-- Study groups and Question of the Day (General Nursing & Midwifery app). Safe to run again.
--
-- 1. leaderboard_entries.school: scores carry the student's school, so the app can show a
--    "My school" leaderboard (study group).
-- 2. qotd_pick(programme): today's question, the same one the app shows (questions in id
--    order, index = days since 1970-01-01 modulo the count).
-- 3. A daily 07:30 Nigeria-time (06:30 UTC) push with today's question for the gen app.
--    It reuses the address and cron secret of the existing 'ccn-daily-reminder' job, so no
--    secret is written in this file. If pg_cron or that job is missing, this step is skipped
--    with a notice and nothing else is affected.
set lock_timeout = '10s';

alter table public.leaderboard_entries add column if not exists school text;

create or replace function public.qotd_pick(p_programme text)
returns table (id int, q text) language sql stable security definer set search_path = public as $$
  with b as (
    select x.id, x.q, row_number() over (order by x.id) - 1 as rn, count(*) over () as n
      from questions x
     where x.programme = p_programme and x.is_active
       and jsonb_typeof(x.opts) = 'array' and jsonb_array_length(x.opts) = 4 and x.ans_idx between 0 and 3
  )
  select b.id, b.q from b where b.rn = ((current_date - date '1970-01-01') % b.n);
$$;
revoke all on function public.qotd_pick(text) from public, anon, authenticated;

do $$
declare
  cmd text; sec text; endpoint text;
begin
  if to_regclass('cron.job') is null then
    raise notice 'Question of the Day push: pg_cron is not installed — skipped';
    return;
  end if;
  execute 'select command from cron.job where jobname = $1' into cmd using 'ccn-daily-reminder';
  if cmd is null then
    raise notice 'Question of the Day push: no ccn-daily-reminder job to copy settings from — skipped';
    return;
  end if;
  sec := substring(cmd from '''x-cron-secret''\s*,\s*''([^'']+)''');
  endpoint := substring(cmd from 'url\s*:=\s*''([^'']+)''');
  if sec is null or endpoint is null or sec like '<%' or endpoint like '%<%' then
    raise notice 'Question of the Day push: reminder job is not fully set up — skipped';
    return;
  end if;
  begin
    perform cron.unschedule('gen-question-of-the-day');
  exception when others then null;
  end;
  perform cron.schedule('gen-question-of-the-day', '30 6 * * *', format($job$
    select net.http_post(
      url := %L,
      headers := jsonb_build_object('Content-Type', 'application/json', 'x-cron-secret', %L),
      body := (select jsonb_build_object(
        'title', '❓ Question of the day',
        'body', left(p.q, 170) || case when length(p.q) > 170 then '…' else '' end,
        'url', '/#qotd/' || p.id,
        'programme', 'gen') from public.qotd_pick('gen') p)
    );
  $job$, endpoint, sec));
  raise notice 'Question of the Day push scheduled daily at 06:30 UTC for the gen app';
exception when others then
  raise notice 'Question of the Day push: could not schedule (%) — skipped', sqlerrm;
end $$;

select 'leaderboard school column' as item, 'ready' as value
union all
select 'question of the day (gen)', coalesce((select left(q, 60) from public.qotd_pick('gen')), 'no questions');
