-- General Nursing Practice Bank 25: Primary Health Care & Community Health (GNS 123–313), matched to the new illustrated lessons
-- (22 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 123–313 · Primary Health Care & Community Health: 22
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 123–313 · Primary Health Care & Community Health', 'The Astana Declaration of 2018 linked primary health care to', '["Universal health coverage and the Sustainable Development Goals", "Only hospital building", "Ending immunisation", "Abolishing community participation"]'::jsonb, 0, '✔ Universal health coverage and the Sustainable Development Goals: It renewed the Alma-Ata commitments.

Why the other options are wrong:
✘ Only hospital building: Not correct.
✘ Abolishing community participation: Not correct.
✘ Ending immunisation: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In the PHC acronym ELEMENTS, the "E" for immunisation stands for', '["Expanded Programme on Immunisation", "Emergency surgery", "Electricity", "Eye transplant"]'::jsonb, 0, '✔ Expanded Programme on Immunisation: Other components include health education, maternal and child health, essential drugs, nutrition and safe water.

Why the other options are wrong:
✘ Emergency surgery: Not a PHC component.
✘ Electricity: Not a PHC component.
✘ Eye transplant: Not a PHC component.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Equity in primary health care means', '["Everyone pays the same high fee", "Fair distribution of health services, with priority to those in greatest need", "Equal salaries for health workers", "Only the rich receive care"]'::jsonb, 1, '✔ Fair distribution of health services, with priority to those in greatest need: It aims to close gaps between rich and poor, urban and rural.

Why the other options are wrong:
✘ Everyone pays the same high fee: Not correct.
✘ Only the rich receive care: Not correct.
✘ Equal salaries for health workers: Not the meaning.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Intersectoral collaboration in PHC means', '["Closing other sectors", "Health working together with other sectors such as water, education, agriculture and housing", "Hospitals competing with each other", "Doctors working only with nurses"]'::jsonb, 1, '✔ Health working together with other sectors such as water, education, agriculture and housing: Many causes of ill health lie outside the health sector.

Why the other options are wrong:
✘ Doctors working only with nurses: Too narrow.
✘ Hospitals competing with each other: Not correct.
✘ Closing other sectors: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In Nigeria, primary health care is mainly the responsibility of', '["International agencies only", "Private hospitals only", "Local governments, coordinated by state PHC boards and NPHCDA", "The federal teaching hospitals"]'::jsonb, 2, '✔ Local governments, coordinated by state PHC boards and NPHCDA: Secondary care is mainly state and tertiary care mainly federal.

Why the other options are wrong:
✘ The federal teaching hospitals: They provide tertiary care.
✘ Private hospitals only: Not correct.
✘ International agencies only: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Primary Health Care Under One Roof (PHCUOR) aims to', '["Close all PHC centres", "Bring the management of all PHC services in a state under one agency to reduce fragmentation", "Put all patients in one room", "Build one hospital for the whole country"]'::jsonb, 1, '✔ Bring the management of all PHC services in a state under one agency to reduce fragmentation: It improves coordination, funding and accountability.

Why the other options are wrong:
✘ Build one hospital for the whole country: Not correct.
✘ Close all PHC centres: Not correct.
✘ Put all patients in one room: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A Ward Development Committee is made up of', '["Only doctors from teaching hospitals", "Community members who help plan, monitor and support PHC services in their ward", "Only government ministers", "Patients admitted to hospital"]'::jsonb, 1, '✔ Community members who help plan, monitor and support PHC services in their ward: It promotes community participation and ownership.

Why the other options are wrong:
✘ Only doctors from teaching hospitals: Not correct.
✘ Only government ministers: Not correct.
✘ Patients admitted to hospital: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An endemic disease is one that', '["Is constantly present at a usual level in a particular area, such as malaria in Nigeria", "Spreads across continents", "Has disappeared from the world", "Occurs suddenly above the expected level"]'::jsonb, 0, '✔ Is constantly present at a usual level in a particular area, such as malaria in Nigeria: An epidemic is an increase above the expected level.

Why the other options are wrong:
✘ Spreads across continents: That is a pandemic.
✘ Occurs suddenly above the expected level: That is an epidemic.
✘ Has disappeared from the world: That is eradicated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Prevalence of a disease is', '["The total number of existing cases in a population at a given time", "The number of deaths", "The number of new cases in a year", "The number of recovered patients"]'::jsonb, 0, '✔ The total number of existing cases in a population at a given time: Incidence counts new cases over a period.

Why the other options are wrong:
✘ The number of new cases in a year: That is incidence.
✘ The number of deaths: That is mortality.
✘ The number of recovered patients: Not prevalence.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The infant mortality rate is expressed per', '["1 million people", "100,000 live births", "1,000 live births", "100 people"]'::jsonb, 2, '✔ 1,000 live births: It counts deaths of babies under 1 year of age.

Why the other options are wrong:
✘ 100,000 live births: That is used for maternal mortality ratio.
✘ 100 people: Not standard.
✘ 1 million people: Not standard.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Screening for high blood pressure in the community is an example of', '["Tertiary prevention", "Secondary prevention", "Rehabilitation", "Primary prevention"]'::jsonb, 1, '✔ Secondary prevention: It detects disease early to treat it before complications.

Why the other options are wrong:
✘ Primary prevention: That prevents disease starting.
✘ Tertiary prevention: That limits disability.
✘ Rehabilitation: That is tertiary.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Physiotherapy after a stroke is an example of', '["Secondary prevention", "Primary prevention", "Primordial prevention", "Tertiary prevention"]'::jsonb, 3, '✔ Tertiary prevention: It limits disability and restores function.

Why the other options are wrong:
✘ Primary prevention: Prevents disease starting.
✘ Secondary prevention: Early detection.
✘ Primordial prevention: Prevents risk factors.'),
('GNS 123–313 · Primary Health Care & Community Health', 'IDSR in Nigeria stands for', '["International Drug Supply Register", "Infant Death and Stillbirth Record", "Integrated Disease Surveillance and Response", "Immunisation Data and Statistics Report"]'::jsonb, 2, '✔ Integrated Disease Surveillance and Response: Health facilities report priority diseases weekly and immediately for epidemic-prone diseases.

Why the other options are wrong:
✘ International Drug Supply Register: Not correct.
✘ Immunisation Data and Statistics Report: Not correct.
✘ Infant Death and Stillbirth Record: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The first step in investigating a suspected outbreak is to', '["Publish results before investigation", "Ignore it until it ends", "Confirm that an outbreak exists and verify the diagnosis", "Close all schools immediately"]'::jsonb, 2, '✔ Confirm that an outbreak exists and verify the diagnosis: Then define cases, find them, describe them and implement control measures.

Why the other options are wrong:
✘ Close all schools immediately: Not the first step.
✘ Ignore it until it ends: Not appropriate.
✘ Publish results before investigation: Not appropriate.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A ventilated improved pit (VIP) latrine reduces flies and smell because', '["Its vent pipe with a fly screen draws air through the pit and traps flies", "It is emptied daily", "It is built inside the kitchen", "It has no roof"]'::jsonb, 0, '✔ Its vent pipe with a fly screen draws air through the pit and traps flies: It is a low-cost safe sanitation option.

Why the other options are wrong:
✘ It has no roof: Not correct.
✘ It is built inside the kitchen: Unsafe.
✘ It is emptied daily: Not the reason.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Water can be made safe at home by boiling it', '["Only until it is warm", "At a rolling boil for at least 1 minute, then storing it covered", "After adding salt only", "For 5 seconds"]'::jsonb, 1, '✔ At a rolling boil for at least 1 minute, then storing it covered: Chlorination and filtration are alternatives.

Why the other options are wrong:
✘ For 5 seconds: Not enough.
✘ Only until it is warm: Not enough.
✘ After adding salt only: Salt does not disinfect.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Solar disinfection of water (SODIS) involves', '["Filling clear plastic bottles with clear water and leaving them in full sunlight for about 6 hours", "Leaving water in a dark room for a week", "Adding sugar", "Freezing water"]'::jsonb, 0, '✔ Filling clear plastic bottles with clear water and leaving them in full sunlight for about 6 hours: UV light and heat kill most germs.

Why the other options are wrong:
✘ Leaving water in a dark room for a week: Not effective.
✘ Freezing water: Not disinfection.
✘ Adding sugar: Not disinfection.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Lassa fever can be prevented in households by', '["Taking antimalarials", "Storing food in rat-proof containers, keeping the home clean, and not drying food openly where rats can reach it", "Drinking more water", "Sleeping under a mosquito net only"]'::jsonb, 1, '✔ Storing food in rat-proof containers, keeping the home clean, and not drying food openly where rats can reach it: The Mastomys rat spreads the virus in its urine and droppings.

Why the other options are wrong:
✘ Sleeping under a mosquito net only: Mosquitoes do not spread Lassa.
✘ Drinking more water: Not prevention.
✘ Taking antimalarials: Not effective against Lassa.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The five components of the school health programme include', '["Only examinations", "Healthful school environment, school health services, health education, school feeding and school–community relationships", "Only sports competitions", "Only building classrooms"]'::jsonb, 1, '✔ Healthful school environment, school health services, health education, school feeding and school–community relationships: These keep pupils healthy and ready to learn.

Why the other options are wrong:
✘ Only sports competitions: Too narrow.
✘ Only examinations: Not health.
✘ Only building classrooms: Too narrow.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Repeated heavy lifting causing back injury in nurses is an example of which occupational hazard?', '["Ergonomic hazard", "Chemical hazard", "Radiation hazard", "Biological hazard"]'::jsonb, 0, '✔ Ergonomic hazard: Safe handling techniques and equipment reduce back injuries.

Why the other options are wrong:
✘ Biological hazard: Infections such as hepatitis B.
✘ Chemical hazard: Disinfectants, drugs.
✘ Radiation hazard: X-rays.'),
('GNS 123–313 · Primary Health Care & Community Health', 'When carrying out a home visit, the nursing bag should be', '["Left with the family", "Placed on a clean surface covered with paper, with hands washed before taking items out and used items kept separate", "Opened with dirty hands", "Placed on the floor anywhere"]'::jsonb, 1, '✔ Placed on a clean surface covered with paper, with hands washed before taking items out and used items kept separate: This bag technique prevents cross-infection between homes.

Why the other options are wrong:
✘ Placed on the floor anywhere: Risk of contamination.
✘ Opened with dirty hands: Spreads infection.
✘ Left with the family: Not appropriate.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The basic unit of care in community health nursing is', '["The family", "The government ministry", "The pharmacy", "The hospital ward"]'::jsonb, 0, '✔ The family: Family health affects each member; the nurse assesses family structure, resources and practices.

Why the other options are wrong:
✘ The hospital ward: Not community care.
✘ The government ministry: Not the unit of care.
✘ The pharmacy: Not the unit of care.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 25 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 25 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 25 (Dec 2026)'
 group by programme order by programme;

commit;
