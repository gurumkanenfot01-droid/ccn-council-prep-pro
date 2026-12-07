-- Prep Pro — several nursing programmes in one project
-- Run this once in the Supabase SQL Editor. Safe to run more than once.
--
-- Every existing row becomes 'ccn' (Critical Care Nursing), so the current app
-- keeps working exactly as before. Each programme's site only reads and writes
-- its own questions, notes, subscriptions, results and leaderboard.
--
-- Programme codes (same as the Exam Room's specialty codes):
--   ccn Critical Care · anaes Anaesthesia · periop Perioperative · neph Nephrology
--   onc Oncology · gen Basic/General Nursing · mid Midwifery · ae Accident & Emergency
--   phn Public Health · paed Paediatric · geri Gerontology · psych Psychiatric

set lock_timeout = '10s';

alter table public.questions           add column if not exists programme text not null default 'ccn';
alter table public.study_notes         add column if not exists programme text not null default 'ccn';
alter table public.subscriptions       add column if not exists programme text not null default 'ccn';
alter table public.attempts            add column if not exists programme text not null default 'ccn';
alter table public.leaderboard_entries add column if not exists programme text not null default 'ccn';

create index if not exists questions_programme_idx      on public.questions (programme, id) where is_active;
create index if not exists study_notes_programme_idx    on public.study_notes (programme);
create index if not exists subscriptions_programme_idx  on public.subscriptions (user_id, programme, expires_at desc);
create index if not exists attempts_programme_idx       on public.attempts (user_id, programme, taken_at desc);
create index if not exists leaderboard_programme_idx    on public.leaderboard_entries (programme, pct desc);

-- Content fingerprint for one programme (the app caches the question bank on
-- the device and only re-downloads when this changes). The old no-argument
-- version stays for phones still running an older copy of the app.
create or replace function public.content_version(p_programme text)
returns jsonb
language sql stable security invoker set search_path = public as $$
  select jsonb_build_object(
    'questions', (select md5(coalesce(string_agg(md5(q::text), '' order by q.id), '')) from public.questions q where q.is_active and q.programme = p_programme),
    'notes',     (select md5(coalesce(string_agg(md5(n::text), '' order by n.id), '')) from public.study_notes n where n.programme = p_programme)
  );
$$;
revoke all on function public.content_version(text) from public, anon;
grant execute on function public.content_version(text) to authenticated;

-- Admin grant/revoke now name the programme. The old two-argument versions are
-- replaced (keeping both would make two-argument calls ambiguous).
drop function if exists public.admin_grant_subscription(uuid, text);
create or replace function public.admin_grant_subscription(p_user_id uuid, p_plan text, p_programme text default 'ccn')
returns timestamptz
language plpgsql security definer set search_path = public as $$
declare
  v_days integer;
  v_base timestamptz;
  v_expires timestamptz;
begin
  if not public.is_admin() then
    raise exception 'Only admins can grant subscriptions';
  end if;
  v_days := case p_plan when '6month' then 182 when '1year' then 365 end;
  if v_days is null then
    raise exception 'Unknown plan: %', p_plan;
  end if;
  if p_programme is null or p_programme !~ '^[a-z]{2,8}$' then
    raise exception 'Unknown programme: %', p_programme;
  end if;
  if not exists (select 1 from public.profiles where id = p_user_id) then
    raise exception 'User not found';
  end if;
  select max(expires_at) into v_base
  from public.subscriptions
  where user_id = p_user_id and programme = p_programme and status = 'active' and expires_at > now();
  v_expires := coalesce(v_base, now()) + make_interval(days => v_days);
  insert into public.subscriptions (user_id, plan, status, paystack_reference, amount_kobo, starts_at, expires_at, programme)
  values (p_user_id, p_plan, 'active', 'admin-grant-' || gen_random_uuid(), 0, now(), v_expires, p_programme);
  return v_expires;
end; $$;

drop function if exists public.admin_revoke_subscription(uuid);
create or replace function public.admin_revoke_subscription(p_user_id uuid, p_programme text default 'ccn')
returns void
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then
    raise exception 'Only admins can revoke subscriptions';
  end if;
  update public.subscriptions set status = 'expired'
  where user_id = p_user_id and programme = p_programme and status = 'active';
end; $$;

revoke all on function public.admin_grant_subscription(uuid, text, text) from public, anon;
revoke all on function public.admin_revoke_subscription(uuid, text) from public, anon;
grant execute on function public.admin_grant_subscription(uuid, text, text) to authenticated;
grant execute on function public.admin_revoke_subscription(uuid, text) to authenticated;
