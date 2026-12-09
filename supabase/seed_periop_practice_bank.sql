-- Perioperative Nursing - practice question bank
-- Run AFTER supabase/schema_programmes.sql. Safe to run more than once.
--
-- The Perioperative Exam Room mocks (about 2,100 questions) are stored as
-- hidden, exam-only questions. This script tags them as programme 'periop'
-- (they stay hidden; the exams keep working) and adds a visible copy of each to
-- the Perioperative app's practice bank, grouped by course. Critical Care and
-- Anaesthesia never see them.

set lock_timeout = '10s';
begin;

update public.questions
   set programme = 'periop'
 where source like 'Perioperative Mock%'
   and programme <> 'periop';

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.first_id),
       d.topic, 'Perioperative Nursing Practice Bank', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from (
    select distinct on (x.q) x.id as first_id, x.topic, x.q, x.opts, x.ans_idx, x.exp, x.category
      from public.questions x
     where x.source like 'Perioperative Mock%'
       and jsonb_typeof(x.opts) = 'array' and jsonb_array_length(x.opts) = 4
       and x.ans_idx between 0 and 3
     order by x.q, x.id
  ) d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.is_active and y.q = d.q
 );

select count(*) as perioperative_practice_questions
  from public.questions
 where programme = 'periop' and is_active;

commit;
