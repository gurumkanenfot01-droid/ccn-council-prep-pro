-- Exam Room sign-up from the CCN Council Prep app, free Days 1–3, paid access
-- for everything else. Safe to run again.
--
-- 1. ONCE: every student is removed (asked by the administrator on 4 Dec 2026).
--    A full copy is kept first in exam_backup_*_20261204 tables (admin-only),
--    and the student site is opened. The older update files that added paid
--    Council students check for that backup and no longer add them again.
-- 2. A signed-in app user picks their programme, types their name and gets an
--    access code straight away (exam_self_register). They can take any exam
--    anytime; exams marked FREE (Days 1–3) are open to everyone, the rest need
--    an active CCN Council Prep subscription (₦4,000 / ₦8,000 via Paystack).
-- 3. Students see the paid exams too, with a lock, so they know what they get.
set lock_timeout = '10s';

-- ---------- 1. Reset students (once) ----------
alter table public.exam_settings add column if not exists students_reset_at timestamptz;
insert into public.exam_settings(id) values (1) on conflict (id) do nothing;

do $$
declare n int;
begin
  if (select students_reset_at from exam_settings where id = 1) is not null then
    raise notice 'students were already reset once — nothing deleted';
    return;
  end if;
  create table if not exists public.exam_backup_candidates_20261204 as select * from public.exam_candidates;
  create table if not exists public.exam_backup_sessions_20261204 as select * from public.exam_sessions;
  create table if not exists public.exam_backup_answers_20261204 as select * from public.exam_answers;
  create table if not exists public.exam_backup_events_20261204 as select * from public.exam_events;
  alter table public.exam_backup_candidates_20261204 enable row level security;
  alter table public.exam_backup_sessions_20261204 enable row level security;
  alter table public.exam_backup_answers_20261204 enable row level security;
  alter table public.exam_backup_events_20261204 enable row level security;
  delete from public.exam_candidates;          -- sessions, answers, events and access lists go with them
  get diagnostics n = row_count;
  update exam_settings set students_reset_at = now(), site_closed = false where id = 1;
  raise notice 'removed % student(s); backup kept in exam_backup_*_20261204; student site opened', n;
end $$;

-- ---------- 2. New columns ----------
alter table public.exam_candidates add column if not exists user_id uuid references auth.users(id) on delete set null;
create unique index if not exists exam_candidates_user_id_key on public.exam_candidates(user_id) where user_id is not null;

alter table public.exam_exams add column if not exists free boolean not null default false;
-- Mark Day 1, Day 2 and Day 3 as free once (the admin can change it afterwards on the Exams page).
alter table public.exam_settings add column if not exists free_days_marked_at timestamptz;
do $$
declare n int;
begin
  if (select free_days_marked_at from exam_settings where id = 1) is not null then return; end if;
  update exam_exams set free = true
   where coalesce(specialty, 'ccn') <> 'council' and title ~* '\mday\s*0?[1-3]\M';
  get diagnostics n = row_count;
  update exam_settings set free_days_marked_at = now() where id = 1;
  raise notice 'marked % exam(s) as free (Days 1–3)', n;
end $$;

-- ---------- 3. Who may see / take an exam ----------
-- Paid = given full access by the admin, or an active app subscription.
create or replace function public.exam__paid(p_candidate uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce((
    select c.full_access
        or (c.user_id is not null and exists (
              select 1 from subscriptions s
               where s.user_id = c.user_id and s.status = 'active' and s.expires_at > now()))
      from exam_candidates c where c.id = p_candidate), true)
$$;
revoke all on function public.exam__paid(uuid) from public, anon, authenticated;

-- Can see the exam in their list (right programme, not taken off it).
create or replace function public.exam__can_see(e public.exam_exams, p_candidate uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select (e.all_candidates or exists (select 1 from exam_allowed a where a.exam_id = e.id and a.candidate_id = p_candidate))
     and not exists (select 1 from exam_blocked b where b.exam_id = e.id and b.candidate_id = p_candidate)
     and coalesce(e.specialty, 'ccn') = coalesce((select c.specialty from exam_candidates c where c.id = p_candidate), 'ccn')
$$;
revoke all on function public.exam__can_see(public.exam_exams, uuid) from public, anon, authenticated;

-- Can take it: free / test-run exams for everyone, the rest for paid students.
create or replace function public.exam__can_access(e public.exam_exams, p_candidate uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exam__can_see(e, p_candidate) and (e.is_test or e.free or exam__paid(p_candidate))
$$;
revoke all on function public.exam__can_access(public.exam_exams, uuid) from public, anon, authenticated;

-- Student's exam list: now also shows locked (paid) exams, and whether the student has paid.
create or replace function public.exam_login(p_code text) returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  c public.exam_candidates;
  paid boolean;
begin
  if exam__throttled() then return exam__err('too_many_attempts'); end if;
  c := exam__candidate(p_code);
  if c.id is null then return exam__err('invalid_code'); end if;
  paid := exam__paid(c.id);
  return jsonb_build_object(
    'name', case when c.name_pending then '' else c.full_name end,
    'name_needed', c.name_pending,
    'face_status', c.face_status,
    'face_mode', exam__face_mode(c.id),
    'require_app', coalesce((select require_app from exam_settings where id = 1), false),
    'specialty', c.specialty,
    'full_access', paid,
    'app_signup', c.user_id is not null,
    'require_desktop_app', coalesce((select require_desktop_app from exam_settings where id = 1), false),
    'server_time', now(),
    'exams', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', e.id, 'title', e.title, 'instructions', e.instructions,
        'starts_at', e.starts_at, 'ends_at', e.ends_at,
        'duration_minutes', (select minutes from exam__plan(e, c.id)),
        'question_count', (select n from exam__plan(e, c.id)),
        'per_question_seconds', e.per_question_seconds,
        'show_answers', e.show_answers, 'max_warnings', e.max_warnings, 'proctor_level', e.proctor_level,
        'paused', e.paused,
        'free', e.free or e.is_test,
        'locked', not (e.is_test or e.free or paid),
        'session_status', s.status,
        'result', case when s.status is not null and s.status <> 'in_progress' then exam__result(s) end,
        'attempts_allowed', e.attempts_allowed,
        'anytime', c.anytime,
        'attempts_used', (select count(*) from exam_sessions x where x.exam_id = e.id and x.candidate_id = c.id),
        'can_retake', exam__can_self_retake(e, s)
      ) order by (e.is_test or e.free) desc, e.starts_at)
      from exam_exams e
      left join exam_sessions s on s.exam_id = e.id and s.candidate_id = c.id and not s.archived
      where exam__can_see(e, c.id)
        and (c.anytime
             or (((not e.closed and e.ends_at > now()) or s.id is not null)
                 and e.ends_at > now() - interval '7 days'))
    ), '[]'::jsonb));
end; $$;
grant execute on function public.exam_login(text) to anon, authenticated;

-- ---------- 4. Sign up from the app ----------
create or replace function public.exam__my_signup(c public.exam_candidates) returns jsonb
language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'code', c.access_code, 'name', c.full_name, 'specialty', c.specialty,
    'active', c.active, 'paid', exam__paid(c.id),
    'free_exams', (select count(*) from exam_exams e where (e.free or e.is_test) and exam__can_see(e, c.id)),
    'all_exams', (select count(*) from exam_exams e where exam__can_see(e, c.id)))
$$;
revoke all on function public.exam__my_signup(public.exam_candidates) from public, anon, authenticated;

-- The signed-in user's Exam Room registration, or null if they have none yet.
create or replace function public.exam_my_signup() returns jsonb
language plpgsql stable security definer set search_path = public as $$
declare c public.exam_candidates;
begin
  if auth.uid() is null then return null; end if;
  select * into c from exam_candidates where user_id = auth.uid();
  if c.id is null then return null; end if;
  return exam__my_signup(c);
end; $$;
revoke all on function public.exam_my_signup() from public, anon;
grant execute on function public.exam_my_signup() to authenticated;

-- Register: programme + full name → an access code at once. One per app account.
create or replace function public.exam_self_register(p_name text, p_specialty text) returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  uid uuid := auth.uid();
  nm text := initcap(lower(regexp_replace(trim(coalesce(p_name, '')), '\s+', ' ', 'g')));
  c public.exam_candidates;
  code text;
  alphabet constant text := 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
begin
  if uid is null then return jsonb_build_object('error', 'not_signed_in'); end if;
  if coalesce(p_specialty, '') not in ('ccn', 'periop', 'anaes', 'neph') then return jsonb_build_object('error', 'bad_programme'); end if;
  if char_length(nm) not between 3 and 80 or nm !~ '[[:alpha:]].*[[:space:]].*[[:alpha:]]' then
    return jsonb_build_object('error', 'need_full_name');
  end if;
  select * into c from exam_candidates where user_id = uid;
  if c.id is null then
    loop
      code := (select string_agg(substr(alphabet, 1 + floor(random() * length(alphabet))::int, 1), '') from generate_series(1, 8));
      exit when not exists (select 1 from exam_candidates where access_code = code);
    end loop;
    insert into exam_candidates(full_name, access_code, specialty, full_access, anytime, user_id, batch)
    values (nm, code, p_specialty, false, true, uid, 'App sign-up')
    returning * into c;
  end if;
  return exam__my_signup(c);
end; $$;
revoke all on function public.exam_self_register(text, text) from public, anon;
grant execute on function public.exam_self_register(text, text) to authenticated;

select 'students' as item, (select count(*) from public.exam_candidates)::text as value
union all
select 'free exams (Days 1–3)', (select count(*) from public.exam_exams where free)::text
union all
select 'student site', (select case when site_closed then 'CLOSED' else 'open' end from public.exam_settings where id = 1);
