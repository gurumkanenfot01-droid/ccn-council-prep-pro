-- Anaesthesia Nursing — practice question bank
-- Run AFTER supabase/schema_programmes.sql. Safe to run more than once.
--
-- The Anaesthesia Exam Room mocks (Days 1–7, about 2,100 questions) are stored
-- as hidden, exam-only questions. This script:
--   1. tags those hidden exam questions as programme 'anaes' (they stay hidden
--      and the exams keep working exactly as before);
--   2. adds a visible COPY of each one to the Anaesthesia app's practice bank,
--      grouped by course (category = "NAP 424 · Resuscitation & Intensive Care", …).
-- The Critical Care app never sees any of them.
--
-- Note: students who still have an Exam Room mock to sit could see these
-- questions in practice first. Run this when that no longer matters.

set lock_timeout = '10s';
begin;

update public.questions
   set programme = 'anaes'
 where source like 'Anaesthesia Nursing Mock — Day %'
   and programme <> 'anaes';

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.first_id),
       d.topic, 'Anaesthesia Nursing — Practice Bank', d.q, d.opts, d.ans_idx, d.exp, d.category, '💉', true, false, 'anaes'
  from (
    -- one copy per distinct question text, keeping the earliest version
    select distinct on (x.q) x.id as first_id, x.topic, x.q, x.opts, x.ans_idx, x.exp, x.category
      from public.questions x
     where x.source like 'Anaesthesia Nursing Mock — Day %'
       and jsonb_typeof(x.opts) = 'array' and jsonb_array_length(x.opts) = 4
       and x.ans_idx between 0 and 3
     order by x.q, x.id
  ) d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'anaes' and y.source = 'Anaesthesia Nursing — Practice Bank' and y.q = d.q
 );

-- What the Anaesthesia app will show, by course
select category, count(*) as questions
  from public.questions
 where programme = 'anaes' and is_active
 group by category order by category;

commit;
