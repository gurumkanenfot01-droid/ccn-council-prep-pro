-- Weekly national mock ranking, referral rewards and the admin school dashboard. Safe to run again.
set lock_timeout = '10s';

-- ---------- 1. Weekly national mock ----------
-- A weekly mock result is a leaderboard entry with kind = 'weekly:<programme>:<ISO week>'.
-- Only the first attempt each week counts (one row per student per week).
alter table public.leaderboard_entries add column if not exists kind text;
alter table public.leaderboard_entries add column if not exists time_sec integer;
create unique index if not exists leaderboard_entries_one_weekly
  on public.leaderboard_entries(user_id, kind) where kind is not null;

-- ---------- 2. Referral rewards ----------
-- When a referred friend pays for a subscription, the person who invited them gets
-- 7 free days in the same app: added to their active subscription straight away, or
-- banked and added to the next subscription they buy. Each friend rewards once per app.
create table if not exists public.referral_rewards (
  id uuid primary key default gen_random_uuid(),
  referrer_id uuid not null references public.profiles(id) on delete cascade,
  referred_id uuid not null references public.profiles(id) on delete cascade,
  programme text not null default 'ccn',
  days integer not null default 7,
  applied_at timestamptz,
  created_at timestamptz not null default now(),
  unique (referred_id, programme)
);
alter table public.referral_rewards enable row level security;
drop policy if exists referral_rewards_own_select on public.referral_rewards;
create policy referral_rewards_own_select on public.referral_rewards
  for select using (referrer_id = auth.uid() or public.is_admin());

create or replace function public.referral_reward_on_subscription() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  ref uuid;
  prog text := coalesce(new.programme, 'ccn');
  banked int;
  target uuid;
begin
  if new.status <> 'active' or coalesce(new.paystack_reference, '') like 'referral-%' then return new; end if;

  -- a) this subscriber may have banked reward days: add them to the new subscription
  select coalesce(sum(days), 0) into banked from referral_rewards
   where referrer_id = new.user_id and programme = prog and applied_at is null;
  if banked > 0 then
    update subscriptions set expires_at = expires_at + make_interval(days => banked) where id = new.id;
    update referral_rewards set applied_at = now()
     where referrer_id = new.user_id and programme = prog and applied_at is null;
  end if;

  -- b) reward whoever invited this subscriber (once per friend per app)
  select referred_by into ref from profiles where id = new.user_id;
  if ref is null or ref = new.user_id then return new; end if;
  insert into referral_rewards(referrer_id, referred_id, programme) values (ref, new.user_id, prog)
  on conflict (referred_id, programme) do nothing;
  if not found then return new; end if;
  select id into target from subscriptions
   where user_id = ref and coalesce(programme, 'ccn') = prog and status = 'active' and expires_at > now()
   order by expires_at desc limit 1;
  if target is not null then
    update subscriptions set expires_at = expires_at + interval '7 days' where id = target;
    update referral_rewards set applied_at = now() where referred_id = new.user_id and programme = prog;
  end if;
  return new;
end; $$;

drop trigger if exists trg_referral_reward on public.subscriptions;
create trigger trg_referral_reward after insert on public.subscriptions
  for each row execute function public.referral_reward_on_subscription();

-- The student's own reward summary for the Invite Friends card.
create or replace function public.my_referral_rewards(p_programme text) returns jsonb
language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'earned_days', coalesce(sum(days) filter (where applied_at is not null), 0),
    'banked_days', coalesce(sum(days) filter (where applied_at is null), 0),
    'friends_paid', count(*))
  from referral_rewards where referrer_id = auth.uid() and programme = coalesce(p_programme, 'ccn');
$$;
revoke all on function public.my_referral_rewards(text) from public, anon;
grant execute on function public.my_referral_rewards(text) to authenticated;

-- ---------- 3. Admin school dashboard ----------
create or replace function public.admin_school_stats(p_programme text) returns table (
  school text, students bigint, active_30d bigint, attempts bigint, avg_pct numeric, subscribers bigint)
language plpgsql stable security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'admins only'; end if;
  return query
  with members as (
    select p.id, coalesce(nullif(trim(p.school), ''), 'School not set') as school
      from profiles p
     where exists (select 1 from attempts a where a.user_id = p.id and coalesce(a.programme, 'ccn') = p_programme)
        or exists (select 1 from subscriptions s where s.user_id = p.id and coalesce(s.programme, 'ccn') = p_programme)
  ), att as (
    select a.user_id, a.pct, a.taken_at from attempts a where coalesce(a.programme, 'ccn') = p_programme
  )
  select m.school,
         count(distinct m.id),
         count(distinct m.id) filter (where exists (select 1 from att where att.user_id = m.id and att.taken_at > now() - interval '30 days')),
         (select count(*) from att join members m2 on m2.id = att.user_id where m2.school = m.school),
         (select round(avg(att.pct), 1) from att join members m2 on m2.id = att.user_id where m2.school = m.school),
         count(distinct m.id) filter (where exists (select 1 from subscriptions s where s.user_id = m.id and coalesce(s.programme, 'ccn') = p_programme and s.status = 'active' and s.expires_at > now()))
    from members m
   group by m.school
   order by 2 desc;
end; $$;
revoke all on function public.admin_school_stats(text) from public, anon;
grant execute on function public.admin_school_stats(text) to authenticated;

select 'weekly mock ranking' as item, 'ready' as value
union all select 'referral rewards', (select count(*) from public.referral_rewards)::text || ' rewards so far'
union all select 'school dashboard', 'ready';
