-- General Nursing Practice Bank 27: Emergency & Disaster Nursing (GNS 315), matched to the new illustrated lessons
-- (19 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 315 · Emergency & Disaster Nursing: 19
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 315 · Emergency & Disaster Nursing', 'Triage is best defined as', '["Sorting patients according to the urgency of their need for care", "Treating patients in order of arrival", "Treating only children first", "Discharging all patients quickly"]'::jsonb, 0, '✔ Sorting patients according to the urgency of their need for care: In mass casualties it aims to do the greatest good for the greatest number.

Why the other options are wrong:
✘ Treating patients in order of arrival: Not triage.
✘ Discharging all patients quickly: Not triage.
✘ Treating only children first: Not the rule.'),
('GNS 315 · Emergency & Disaster Nursing', 'In mass casualty triage, a yellow tag means', '["Delayed, meaning serious but stable injuries, unable to walk", "Immediate", "Minor injuries, walking", "Dead"]'::jsonb, 0, '✔ Delayed, meaning serious but stable injuries, unable to walk: Red is immediate, green is minor, black is dead or expectant.

Why the other options are wrong:
✘ Immediate: That is red.
✘ Minor injuries, walking: That is green.
✘ Dead: That is black.'),
('GNS 315 · Emergency & Disaster Nursing', 'In the primary survey, catastrophic external bleeding is controlled', '["Last, after exposure", "First, before airway, as <C>ABCDE", "Never in the field", "Only after X-rays"]'::jsonb, 1, '✔ First, before airway, as <C>ABCDE: Massive bleeding can kill within minutes.

Why the other options are wrong:
✘ Last, after exposure: Too late.
✘ Only after X-rays: Too late.
✘ Never in the field: It must be controlled at once.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a patient with suspected neck injury, the airway is opened with', '["Sitting the patient up quickly", "The jaw thrust manoeuvre with manual in-line stabilisation", "Turning the head sharply to the side", "Maximum head tilt"]'::jsonb, 1, '✔ The jaw thrust manoeuvre with manual in-line stabilisation: Head tilt–chin lift may worsen spinal cord injury.

Why the other options are wrong:
✘ Maximum head tilt: Risks spinal injury.
✘ Turning the head sharply to the side: Risks injury.
✘ Sitting the patient up quickly: Risks injury.'),
('GNS 315 · Emergency & Disaster Nursing', '"Don''t Ever Forget Glucose" is a reminder in the', '["B (Breathing) step", "E (Exposure) step", "D (Disability) step of ABCDE", "A (Airway) step"]'::jsonb, 2, '✔ D (Disability) step of ABCDE: Low blood sugar can cause confusion, fits and coma and is easily treated.

Why the other options are wrong:
✘ A (Airway) step: Not the reminder.
✘ E (Exposure) step: Not the reminder.
✘ B (Breathing) step: Not the reminder.'),
('GNS 315 · Emergency & Disaster Nursing', 'In AVPU, "P" means the patient', '["Responds to voice", "Responds only to a painful stimulus", "Is unresponsive", "Is alert"]'::jsonb, 1, '✔ Responds only to a painful stimulus: A patient at P or U may not protect their airway.

Why the other options are wrong:
✘ Is alert: That is A.
✘ Responds to voice: That is V.
✘ Is unresponsive: That is U.'),
('GNS 315 · Emergency & Disaster Nursing', 'During the Exposure step of ABCDE, the nurse should', '["Leave the patient uncovered in a cold room", "Examine the whole body while preventing hypothermia and protecting dignity", "Skip the examination of the back", "Only look at the face"]'::jsonb, 1, '✔ Examine the whole body while preventing hypothermia and protecting dignity: Cover the patient again after examination.

Why the other options are wrong:
✘ Leave the patient uncovered in a cold room: Causes hypothermia.
✘ Skip the examination of the back: Injuries may be missed.
✘ Only look at the face: Incomplete.'),
('GNS 315 · Emergency & Disaster Nursing', 'Adult CPR compressions should be', '["5–6 cm deep at 100–120 per minute, allowing full recoil, in the centre of the chest", "1 cm deep at 60 per minute", "On the abdomen", "10 cm deep at 200 per minute"]'::jsonb, 0, '✔ 5–6 cm deep at 100–120 per minute, allowing full recoil, in the centre of the chest: Minimise pauses; switch compressors every 2 minutes.

Why the other options are wrong:
✘ 1 cm deep at 60 per minute: Too shallow and slow.
✘ 10 cm deep at 200 per minute: Too deep and fast.
✘ On the abdomen: Wrong position.'),
('GNS 315 · Emergency & Disaster Nursing', 'An AED should be used', '["As soon as it is available, following its voice prompts, while CPR continues between shocks", "Only by doctors", "Only after 20 minutes of CPR", "On a conscious patient"]'::jsonb, 0, '✔ As soon as it is available, following its voice prompts, while CPR continues between shocks: Early defibrillation greatly improves survival.

Why the other options are wrong:
✘ Only after 20 minutes of CPR: Delay reduces survival.
✘ Only by doctors: Anyone can use an AED.
✘ On a conscious patient: Only for cardiac arrest.'),
('GNS 315 · Emergency & Disaster Nursing', 'A trauma patient with pulse 128, BP 84/50, cold clammy skin and confusion most likely has', '["Normal stress response", "A simple faint", "Hypovolaemic shock from blood loss", "Hypertensive crisis"]'::jsonb, 2, '✔ Hypovolaemic shock from blood loss: Control bleeding, give oxygen, insert two large IV cannulae, give fluids and blood, and look for the bleeding source.

Why the other options are wrong:
✘ A simple faint: Not consistent.
✘ Hypertensive crisis: BP is low.
✘ Normal stress response: Signs of shock.'),
('GNS 315 · Emergency & Disaster Nursing', 'The first aid for a burn is to', '["Apply toothpaste", "Stop the burning and cool the burn with cool running water for 20 minutes, then cover with cling film or a clean dressing", "Burst blisters immediately", "Apply ice directly for an hour"]'::jsonb, 1, '✔ Stop the burning and cool the burn with cool running water for 20 minutes, then cover with cling film or a clean dressing: Do not apply ice, butter, toothpaste or palm oil.

Why the other options are wrong:
✘ Apply ice directly for an hour: Causes further damage and hypothermia.
✘ Apply toothpaste: Traps heat, causes infection.
✘ Burst blisters immediately: Increases infection risk.'),
('GNS 315 · Emergency & Disaster Nursing', 'By the rule of nines, burns to the whole front and back of the trunk in an adult cover', '["18%", "9%", "50%", "36%"]'::jsonb, 3, '✔ 36%: The front trunk is 18% and the back trunk 18%.

Why the other options are wrong:
✘ 9%: That is one arm.
✘ 18%: That is one side only.
✘ 50%: Not correct.'),
('GNS 315 · Emergency & Disaster Nursing', 'The Parkland formula for burns fluid in 24 hours is', '["1 ml × weight only", "4 ml × weight, all in 1 hour", "4 ml × body weight (kg) × % TBSA, half in the first 8 hours from the time of burn", "10 ml × %TBSA only"]'::jsonb, 2, '✔ 4 ml × body weight (kg) × % TBSA, half in the first 8 hours from the time of burn: Adjust to urine output.

Why the other options are wrong:
✘ 1 ml × weight only: Not correct.
✘ 10 ml × %TBSA only: Not correct.
✘ 4 ml × weight, all in 1 hour: Not correct.'),
('GNS 315 · Emergency & Disaster Nursing', 'A tourniquet applied for life-threatening limb bleeding should', '["Be hidden under clothing without noting the time", "Be placed below the wound", "Be placed above the wound, tightened until bleeding stops, and have the time of application recorded", "Be loosened every 5 minutes routinely"]'::jsonb, 2, '✔ Be placed above the wound, tightened until bleeding stops, and have the time of application recorded: Use only when direct pressure fails.

Why the other options are wrong:
✘ Be loosened every 5 minutes routinely: Not recommended.
✘ Be placed below the wound: Ineffective.
✘ Be hidden under clothing without noting the time: Time must be recorded.'),
('GNS 315 · Emergency & Disaster Nursing', 'A suspected long bone fracture should be', '["Splinted in the position found, including the joints above and below, with circulation checked below the injury", "Left unsupported", "Massaged", "Straightened forcefully at the scene"]'::jsonb, 0, '✔ Splinted in the position found, including the joints above and below, with circulation checked below the injury: Splinting reduces pain and further damage.

Why the other options are wrong:
✘ Straightened forcefully at the scene: Causes damage.
✘ Massaged: Harmful.
✘ Left unsupported: Increases damage.'),
('GNS 315 · Emergency & Disaster Nursing', 'A disaster is an event that', '["Is always caused by weather", "Overwhelms the ability of the affected community to cope using its own resources", "Never needs outside help", "Affects only one person"]'::jsonb, 1, '✔ Overwhelms the ability of the affected community to cope using its own resources: It may be natural or man-made.

Why the other options are wrong:
✘ Affects only one person: Not a disaster.
✘ Is always caused by weather: Many are man-made.
✘ Never needs outside help: Disasters often need outside help.'),
('GNS 315 · Emergency & Disaster Nursing', 'Stockpiling supplies and conducting drills belong to which phase of the disaster cycle?', '["Preparedness", "Response", "Mitigation only", "Recovery"]'::jsonb, 0, '✔ Preparedness: Mitigation reduces risk; response is during the event; recovery is after.

Why the other options are wrong:
✘ Response: During the event.
✘ Recovery: After the event.
✘ Mitigation only: Mitigation reduces hazards.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a hospital disaster plan, the incident commander is responsible for', '["Only informing the media", "Overall coordination of the response, deciding priorities and communication", "Cleaning the emergency room", "Treating every patient personally"]'::jsonb, 1, '✔ Overall coordination of the response, deciding priorities and communication: Clear command prevents confusion.

Why the other options are wrong:
✘ Treating every patient personally: Not their role.
✘ Cleaning the emergency room: Not their role.
✘ Only informing the media: Not their main role.'),
('GNS 315 · Emergency & Disaster Nursing', 'Psychological first aid after a disaster involves', '["Giving sedatives to everyone", "Look (safety and needs), Listen (calmly, without forcing people to talk) and Link (to services and loved ones)", "Forcing survivors to describe every detail immediately", "Ignoring emotional needs"]'::jsonb, 1, '✔ Look (safety and needs), Listen (calmly, without forcing people to talk) and Link (to services and loved ones): Forcing detailed retelling of trauma is not recommended.

Why the other options are wrong:
✘ Forcing survivors to describe every detail immediately: Can cause harm.
✘ Giving sedatives to everyone: Not appropriate.
✘ Ignoring emotional needs: Harmful.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 27 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 27 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 27 (Dec 2026)'
 group by programme order by programme;

commit;
