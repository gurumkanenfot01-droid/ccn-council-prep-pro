-- Each app on its own: which Prep Pro app(s) each account belongs to.
-- All apps share one login system, so a profile alone does not say which app
-- someone uses. This table records it, and every app's admin pages (Overview,
-- Users) and push notifications count only that app's members.
-- Run once in the Supabase SQL editor. Safe to run more than once.

create table if not exists public.programme_members (
  user_id uuid not null references auth.users(id) on delete cascade,
  programme text not null,
  joined_at timestamptz not null default now(),
  last_seen_at timestamptz not null default now(),
  primary key (user_id, programme)
);
create index if not exists programme_members_programme_idx on public.programme_members(programme);

alter table public.programme_members enable row level security;
drop policy if exists "programme_members_own_select" on public.programme_members;
create policy "programme_members_own_select" on public.programme_members
  for select using (user_id = auth.uid() or public.is_admin());
drop policy if exists "programme_members_own_insert" on public.programme_members;
create policy "programme_members_own_insert" on public.programme_members
  for insert with check (user_id = auth.uid());
drop policy if exists "programme_members_own_update" on public.programme_members;
create policy "programme_members_own_update" on public.programme_members
  for update using (user_id = auth.uid()) with check (user_id = auth.uid());
drop policy if exists "programme_members_admin_delete" on public.programme_members;
create policy "programme_members_admin_delete" on public.programme_members
  for delete using (public.is_admin());

-- New sign-ups: the app sends its id in the sign-up data; record it.
create or replace function public.add_programme_member_on_signup()
returns trigger language plpgsql security definer set search_path = public as $$
declare p text := new.raw_user_meta_data->>'programme';
begin
  if p in ('ccn','anaes','periop','neph','onc','gen','mid','ae','phn','paed','geri','psych') then
    insert into public.programme_members (user_id, programme, joined_at, last_seen_at)
    values (new.id, p, now(), now())
    on conflict do nothing;
  end if;
  return new;
end; $$;
drop trigger if exists on_auth_user_created_programme on auth.users;
create trigger on_auth_user_created_programme
  after insert on auth.users
  for each row execute function public.add_programme_member_on_signup();

-- Backfill existing accounts.
-- 1. Everyone who joined before the other apps existed (6 Dec 2026) is a Critical Care member.
insert into public.programme_members (user_id, programme, joined_at, last_seen_at)
select p.id, 'ccn', coalesce(p.created_at, now()), coalesce(p.created_at, now())
  from public.profiles p
  join auth.users u on u.id = p.id
 where p.created_at < '2026-12-06T12:00:00Z'
on conflict do nothing;

-- 2. Anyone who has used an app (payments, exams, leaderboard) is a member of that app.
insert into public.programme_members (user_id, programme, joined_at, last_seen_at)
select x.user_id, x.programme, min(x.at), max(x.at)
  from (
    select user_id, programme, created_at as at from public.subscriptions
    union all
    select user_id, programme, taken_at from public.attempts
    union all
    select user_id, programme, created_at from public.leaderboard_entries
  ) x
  join auth.users u on u.id = x.user_id
 group by x.user_id, x.programme
on conflict do nothing;

-- Accounts made after 6 Dec 2026 that have not used any app yet are added
-- automatically the next time they open the app they use.

-- Push notifications: remember which app each device subscribed from.
alter table public.push_subscriptions add column if not exists programme text not null default 'ccn';
create index if not exists push_subscriptions_programme_idx on public.push_subscriptions(programme);

select programme, count(*) as members
  from public.programme_members
 group by programme
 order by programme;
