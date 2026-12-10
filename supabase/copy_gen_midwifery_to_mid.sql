-- Midwifery app: copy every midwifery question from the General Nursing & Midwifery bank.
-- Copies all active 'gen' questions in the "Midwifery · ..." categories, plus
-- "GNS 312/321 · Child Health" (Reproductive Health III–IV), into the Midwifery app
-- (programme 'mid'). Child Health is filed under "Midwifery · Child Health & Adolescent".
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Midwifery bank (same wording) is skipped. Questions added to gen later can be copied by running it again.

begin;

with src as (
  select g.*,
         case when g.category = 'GNS 312/321 · Child Health'
              then 'Midwifery · Child Health & Adolescent' else g.category end as new_cat
    from public.questions g
   where g.programme = 'gen'
     and coalesce(g.is_active, true)
     and (g.category like 'Midwifery · %' or g.category = 'GNS 312/321 · Child Health')
     and not exists (
       select 1 from public.questions m
        where m.programme = 'mid' and m.q = g.q
     )
), dedup as (
  select distinct on (q) * from src order by q, id
)
insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.id),
       d.new_cat, d.source, d.q, d.opts, d.ans_idx, d.exp, d.new_cat, coalesce(d.category_icon, ''), true, false, 'mid'
  from dedup d;

select category, count(*) as midwifery_app_questions
  from public.questions
 where programme = 'mid'
 group by category
union all
select 'TOTAL', count(*) from public.questions where programme = 'mid'
 order by 1;

commit;
