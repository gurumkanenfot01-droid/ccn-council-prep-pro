-- General Nursing Practice Bank 26: Foundation of Nursing (GNS 111–221), matched to the new illustrated lessons
-- (18 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 111–221 · Foundation of Nursing: 18
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 111–221 · Foundation of Nursing', 'Axillary temperature readings are usually', '["About 0.5 °C lower than oral readings", "2 °C higher than oral readings", "Unreliable in all patients", "Exactly the same as rectal readings"]'::jsonb, 0, '✔ About 0.5 °C lower than oral readings: Always record the route used so readings can be compared.

Why the other options are wrong:
✘ 2 °C higher than oral readings: Not correct.
✘ Exactly the same as rectal readings: Rectal is higher.
✘ Unreliable in all patients: Useful when oral is not possible.'),
('GNS 111–221 · Foundation of Nursing', 'Before taking an oral temperature after the patient has had a hot drink, the nurse should wait', '["15–30 minutes", "1 minute", "4 hours", "No wait is needed"]'::jsonb, 0, '✔ 15–30 minutes: Hot or cold drinks and smoking change mouth temperature.

Why the other options are wrong:
✘ 1 minute: Too short.
✘ 4 hours: Unnecessarily long.
✘ No wait is needed: Reading would be falsely high.'),
('GNS 111–221 · Foundation of Nursing', 'A pulse deficit (apical rate higher than radial rate) suggests', '["Normal heart function", "An irregular rhythm such as atrial fibrillation, where some beats are too weak to reach the wrist", "Correct BP cuff size", "Fever only"]'::jsonb, 1, '✔ An irregular rhythm such as atrial fibrillation, where some beats are too weak to reach the wrist: Count apical and radial pulses at the same time with two nurses.

Why the other options are wrong:
✘ Normal heart function: Not normal.
✘ Fever only: Not the cause.
✘ Correct BP cuff size: Not related.'),
('GNS 111–221 · Foundation of Nursing', 'Respirations should be counted', '["Only when the patient is asleep", "Without the patient knowing, for a full minute, often while appearing to count the pulse", "After telling the patient to breathe deeply", "Only for 5 seconds and multiplied"]'::jsonb, 1, '✔ Without the patient knowing, for a full minute, often while appearing to count the pulse: Awareness changes the breathing pattern.

Why the other options are wrong:
✘ Only for 5 seconds and multiplied: Inaccurate.
✘ After telling the patient to breathe deeply: Alters the result.
✘ Only when the patient is asleep: Not required.'),
('GNS 111–221 · Foundation of Nursing', 'When measuring BP, the patient''s arm should be', '["Across the chest unsupported", "Hanging down by the side", "Supported at heart level", "Raised above the head"]'::jsonb, 2, '✔ Supported at heart level: An arm below heart level gives a falsely high reading.

Why the other options are wrong:
✘ Raised above the head: Gives a false reading.
✘ Hanging down by the side: Gives a falsely high reading.
✘ Across the chest unsupported: Inaccurate.'),
('GNS 111–221 · Foundation of Nursing', 'A rising early warning score (e.g. NEWS2) should lead the nurse to', '["Give paracetamol and ignore the score", "Escalate to the nurse in charge and doctor and increase the frequency of observations", "Stop taking observations", "Record it and wait for the next ward round"]'::jsonb, 1, '✔ Escalate to the nurse in charge and doctor and increase the frequency of observations: Early action prevents cardiac arrest and death.

Why the other options are wrong:
✘ Record it and wait for the next ward round: Delay is dangerous.
✘ Give paracetamol and ignore the score: Not appropriate.
✘ Stop taking observations: Unsafe.'),
('GNS 111–221 · Foundation of Nursing', 'The correct order for a bed bath is', '["Perineum first, then face", "From the cleanest areas to the dirtiest, i.e. face, arms, chest, abdomen, legs, back, then perineum", "Feet first, then face", "Back only"]'::jsonb, 1, '✔ From the cleanest areas to the dirtiest, i.e. face, arms, chest, abdomen, legs, back, then perineum: Change water when it becomes dirty or cold.

Why the other options are wrong:
✘ Perineum first, then face: Spreads germs.
✘ Feet first, then face: Not correct.
✘ Back only: Incomplete.'),
('GNS 111–221 · Foundation of Nursing', 'Oral care for an unconscious patient is performed with the patient', '["On their side, with the head turned, to prevent aspiration", "Flat on the back pouring water into the mouth", "Prone with no suction available", "Sitting upright drinking water"]'::jsonb, 0, '✔ On their side, with the head turned, to prevent aspiration: Use a soft toothbrush or swabs; check for thrush and ulcers.

Why the other options are wrong:
✘ Flat on the back pouring water into the mouth: Risk of aspiration.
✘ Sitting upright drinking water: Not possible when unconscious.
✘ Prone with no suction available: Unsafe.'),
('GNS 111–221 · Foundation of Nursing', 'The best position for a patient with severe breathlessness is', '["High Fowler''s (sitting upright)", "Trendelenburg", "Flat supine", "Prone without support"]'::jsonb, 0, '✔ High Fowler''s (sitting upright): It lets the diaphragm descend and improves lung expansion.

Why the other options are wrong:
✘ Flat supine: Worsens breathing.
✘ Trendelenburg: Worsens breathing.
✘ Prone without support: Not routine.'),
('GNS 111–221 · Foundation of Nursing', 'When moving a patient, the nurse should', '["Pull the patient by the arms", "Lift the patient under the armpits alone", "Use equipment such as slide sheets or hoists, keep the load close and bend the knees, not the back", "Twist the back while lifting"]'::jsonb, 2, '✔ Use equipment such as slide sheets or hoists, keep the load close and bend the knees, not the back: Never lift a dependent patient alone.

Why the other options are wrong:
✘ Lift the patient under the armpits alone: Causes injury to both.
✘ Twist the back while lifting: Causes back injury.
✘ Pull the patient by the arms: Causes shoulder injury.'),
('GNS 111–221 · Foundation of Nursing', 'Reddened pressure areas should be', '["Covered with a ring cushion", "Relieved of pressure, not massaged", "Ignored until they break", "Massaged vigorously with spirit"]'::jsonb, 1, '✔ Relieved of pressure, not massaged: Massage damages fragile tissue.

Why the other options are wrong:
✘ Massaged vigorously with spirit: Causes damage.
✘ Covered with a ring cushion: Rings reduce blood flow.
✘ Ignored until they break: They should be treated early.'),
('GNS 111–221 · Foundation of Nursing', 'A surgical incision closed with sutures heals by', '["Tertiary intention as routine", "Secondary intention", "It never heals", "Primary intention"]'::jsonb, 3, '✔ Primary intention: The edges are brought together, healing is quick with little scarring.

Why the other options are wrong:
✘ Secondary intention: That is for open wounds.
✘ Tertiary intention as routine: Used for contaminated wounds.
✘ It never heals: Not correct.'),
('GNS 111–221 · Foundation of Nursing', 'Redness and warmth around a wound on day 2 after surgery is most likely', '["Always infection needing antibiotics", "A pressure ulcer", "The normal inflammatory phase of healing, unless pain increases or pus appears", "A sign the wound has healed"]'::jsonb, 2, '✔ The normal inflammatory phase of healing, unless pain increases or pus appears: Infection usually appears from day 3–5 with increasing pain, swelling, pus and fever.

Why the other options are wrong:
✘ Always infection needing antibiotics: Inflammation is normal early.
✘ A sign the wound has healed: Not yet.
✘ A pressure ulcer: Not related.'),
('GNS 111–221 · Foundation of Nursing', 'A wound swab should be taken', '["Before cleaning, from the pus only", "From the patient''s mouth", "From the clean wound base after cleaning, not from pus or surrounding skin", "From the dressing"]'::jsonb, 2, '✔ From the clean wound base after cleaning, not from pus or surrounding skin: This gives a more accurate result.

Why the other options are wrong:
✘ From the dressing: Not accurate.
✘ From the patient''s mouth: Not relevant.
✘ Before cleaning, from the pus only: Less accurate.'),
('GNS 111–221 · Foundation of Nursing', 'A nasal cannula at 2 L/min delivers approximately', '["28% oxygen", "10% oxygen", "60% oxygen", "100% oxygen"]'::jsonb, 0, '✔ 28% oxygen: Each litre above room air adds about 4%; flows above 4 L/min dry the nose.

Why the other options are wrong:
✘ 100% oxygen: Not possible.
✘ 60% oxygen: Too high.
✘ 10% oxygen: Below room air.'),
('GNS 111–221 · Foundation of Nursing', 'The device that delivers a precise, fixed oxygen concentration is the', '["Non-rebreather mask", "Venturi mask", "Simple face mask", "Nasal cannula"]'::jsonb, 1, '✔ Venturi mask: It is preferred for patients at risk of CO₂ retention such as COPD.

Why the other options are wrong:
✘ Nasal cannula: Concentration varies with breathing.
✘ Non-rebreather mask: Gives high but variable oxygen.
✘ Simple face mask: Concentration varies.'),
('GNS 111–221 · Foundation of Nursing', 'When a patient is on oxygen, the nurse must ensure', '["No smoking or naked flames nearby, oxygen is prescribed with a target saturation, and SpO₂ is monitored", "The flow is always at maximum", "The tubing is kinked to save oxygen", "Oxygen is given without a prescription"]'::jsonb, 0, '✔ No smoking or naked flames nearby, oxygen is prescribed with a target saturation, and SpO₂ is monitored: Oxygen supports combustion.

Why the other options are wrong:
✘ The flow is always at maximum: Not appropriate.
✘ Oxygen is given without a prescription: It is a drug.
✘ The tubing is kinked to save oxygen: Unsafe.'),
('GNS 111–221 · Foundation of Nursing', 'Last offices include', '["Leaving the body unattended in the ward for hours", "Confirming death has been verified, allowing family time, performing care according to policy and the family''s faith, and labelling the body", "Ignoring religious customs", "Removing the body immediately without informing relatives"]'::jsonb, 1, '✔ Confirming death has been verified, allowing family time, performing care according to policy and the family''s faith, and labelling the body: Respect and dignity continue after death.

Why the other options are wrong:
✘ Removing the body immediately without informing relatives: Unacceptable.
✘ Ignoring religious customs: Not respectful.
✘ Leaving the body unattended in the ward for hours: Not appropriate.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 26 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 26 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 26 (Dec 2026)'
 group by programme order by programme;

commit;
