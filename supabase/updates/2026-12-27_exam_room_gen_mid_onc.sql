-- Exam Room for every app: General Nursing & Midwifery (gen), Midwifery (mid) and Oncology (onc)
-- join Critical Care, Perioperative, Anaesthesia and Nephrology. Safe to run again.
--
-- 1. exam_self_register accepts the new programmes (this file runs after 2026-12-04, so it wins).
-- 2. Five 100-question mock exams for each new programme, drawn from that app's own practice bank.
--    Days 1–3 are FREE for everyone; Days 4–5 need an active subscription. Each day uses different
--    questions. An exam is created once and never changed afterwards, so re-running does not
--    disturb anyone who has started it. Times can be changed on the admin page.
set lock_timeout = '10s';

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
  if coalesce(p_specialty, '') not in ('ccn', 'periop', 'anaes', 'neph', 'gen', 'mid', 'onc') then return jsonb_build_object('error', 'bad_programme'); end if;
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

do $$
declare
  p record;
  d int;
  t text;
  ids int[];
begin
  for p in select * from (values ('gen', 'General Nursing'), ('mid', 'Midwifery'), ('onc', 'Oncology Nursing')) v(code, label) loop
    for d in 1..5 loop
      t := p.label || ' Mock — Day ' || d || ' (100 Questions)';
      continue when exists (select 1 from exam_exams where title = t);
      select array_agg(id order by rn) into ids from (
        select id, row_number() over (order by md5(id::text || p.code || '-mock')) as rn
          from questions where programme = p.code and is_active and jsonb_array_length(opts) >= 2
      ) x where rn > (d - 1) * 100 and rn <= d * 100;
      if coalesce(array_length(ids, 1), 0) < 100 then
        raise notice '% has too few questions for day % — skipped', p.label, d;
        continue;
      end if;
      insert into exam_exams (title, instructions, starts_at, ends_at, duration_minutes, question_ids, show_answers, show_score,
                              max_warnings, shuffle, all_candidates, attempts_allowed, proctor_level, specialty, free)
      values (t,
              p.label || ' — Day ' || d || '. ' || array_length(ids, 1) || ' questions from across your curriculum. Choose the ONE best answer for each question. Each correct answer carries 1 mark. You have ' || array_length(ids, 1) || ' minutes.',
              timestamptz '2026-12-28 00:00:00+01', timestamptz '2027-12-31 23:55:00+01', array_length(ids, 1), ids,
              true, true, 100, true, true, 1, 'relaxed', p.code, d <= 3);
      raise notice 'created %', t;
    end loop;
  end loop;
end $$;

select specialty, count(*)::text || ' exams, ' || sum(cardinality(question_ids))::text || ' questions' as value
  from exam_exams where specialty in ('gen', 'mid', 'onc') group by specialty order by specialty;
