-- Perioperative Nursing: questions matched to the new illustrated lessons (theatre zones, WHO checklist, scrubbing and sterile field, positioning, diathermy, fire, counts, specimens, PACU and Aldrete)
-- (37 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative app sees these.
--   PON 413 · Principles & Practice of Perioperative Nursing: 30
--   PON 415 · Post-Anaesthesia Care (PACU): 7
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 413 · Principles & Practice of Perioperative Nursing', 'The aseptic zone of the theatre suite is', '["The operating room and sterile field, entered only by the scrubbed team in full theatre attire", "The reception and changing rooms", "The recovery room", "The corridor to the wards"]'::jsonb, 0, '✔ The operating room and sterile field, entered only by the scrubbed team in full theatre attire: Zones become cleaner from outer to clean to restricted to aseptic.

Why the other options are wrong:
✘ The reception and changing rooms: That is the outer (unrestricted) zone.
✘ The corridor to the wards: Not the aseptic zone.
✘ The recovery room: That is in the clean zone.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Traffic and supplies in the theatre suite should flow', '["One way, from clean to dirty, with used items leaving by a separate route", "Freely in both directions", "From dirty to clean", "Only through the operating room"]'::jsonb, 0, '✔ One way, from clean to dirty, with used items leaving by a separate route: This prevents contamination of sterile areas.

Why the other options are wrong:
✘ Freely in both directions: Increases contamination.
✘ From dirty to clean: Unsafe.
✘ Only through the operating room: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Theatre air is kept at positive pressure so that', '["Air flows into the theatre from the corridor", "Air flows out of the operating room, preventing less clean air entering from corridors", "Anaesthetic gases build up", "The room stays cold"]'::jsonb, 1, '✔ Air flows out of the operating room, preventing less clean air entering from corridors: Keep doors closed during surgery.

Why the other options are wrong:
✘ Air flows into the theatre from the corridor: That would contaminate the room.
✘ The room stays cold: Not the purpose.
✘ Anaesthetic gases build up: Scavenging removes them.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Ultra-clean laminar air flow is especially used for', '["Changing rooms", "Joint replacement and implant surgery, where infection is disastrous", "Recovery rooms", "Minor skin surgery only"]'::jsonb, 1, '✔ Joint replacement and implant surgery, where infection is disastrous: It delivers filtered air in one direction over the field.

Why the other options are wrong:
✘ Minor skin surgery only: Not necessary.
✘ Recovery rooms: Not typical.
✘ Changing rooms: Not used there.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The recommended theatre temperature is about', '["Any temperature is acceptable", "30–35 °C", "20–24 °C, with humidity around 50–60%", "10–12 °C"]'::jsonb, 2, '✔ 20–24 °C, with humidity around 50–60%: Patients are kept warm with warming blankets and warmed fluids.

Why the other options are wrong:
✘ 10–12 °C: Too cold; causes hypothermia.
✘ 30–35 °C: Too warm; encourages bacterial growth.
✘ Any temperature is acceptable: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Inadvertent perioperative hypothermia is prevented by', '["Using cold irrigation fluid", "Warming blankets or forced-air warmers, warmed IV and irrigation fluids, and covering the patient", "Lowering the theatre temperature to 15 °C", "Leaving the patient uncovered throughout"]'::jsonb, 1, '✔ Warming blankets or forced-air warmers, warmed IV and irrigation fluids, and covering the patient: Hypothermia increases bleeding, infection and cardiac problems.

Why the other options are wrong:
✘ Leaving the patient uncovered throughout: Causes heat loss.
✘ Using cold irrigation fluid: Causes heat loss.
✘ Lowering the theatre temperature to 15 °C: Causes heat loss.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Terminal cleaning of the theatre is done', '["Only once a month", "At the end of the day''s operating list", "Before every incision", "Never"]'::jsonb, 1, '✔ At the end of the day''s operating list: Between-case cleaning is done after each patient.

Why the other options are wrong:
✘ Only once a month: Too infrequent.
✘ Before every incision: Not terminal cleaning.
✘ Never: Required daily.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The WHO surgical safety checklist "sign in" is done', '["Before induction of anaesthesia", "After the skin incision", "Only for emergency cases", "After the patient leaves theatre"]'::jsonb, 0, '✔ Before induction of anaesthesia: It confirms identity, site, procedure, consent, site marking, anaesthesia safety check, oximeter, allergies, airway and blood loss risk.

Why the other options are wrong:
✘ After the skin incision: That is too late.
✘ After the patient leaves theatre: That is after sign out.
✘ Only for emergency cases: It is for every operation.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The "time out" of the WHO checklist takes place', '["Immediately before the skin incision, with the whole team", "After wound closure", "In the ward the night before", "Only if the surgeon requests it"]'::jsonb, 0, '✔ Immediately before the skin incision, with the whole team: Everyone introduces themselves and confirms patient, site and procedure.

Why the other options are wrong:
✘ In the ward the night before: Not the time out.
✘ After wound closure: That is sign out.
✘ Only if the surgeon requests it: It is mandatory.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'During the time out, antibiotic prophylaxis should be confirmed as given', '["It is never required", "24 hours before surgery", "Within the last 60 minutes before incision", "After the operation only"]'::jsonb, 2, '✔ Within the last 60 minutes before incision: Correct timing reduces surgical site infection.

Why the other options are wrong:
✘ 24 hours before surgery: Too early.
✘ After the operation only: Too late for prophylaxis.
✘ It is never required: It is required for many operations.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'At "sign out", the nurse verbally confirms', '["The surgeon''s preferred music", "The procedure recorded, correct instrument, swab and needle counts, specimen labelling and equipment problems", "Nothing, as it is done in recovery", "Only the patient''s name"]'::jsonb, 1, '✔ The procedure recorded, correct instrument, swab and needle counts, specimen labelling and equipment problems: Key concerns for recovery are then discussed.

Why the other options are wrong:
✘ Only the patient''s name: Incomplete.
✘ The surgeon''s preferred music: Not part of the checklist.
✘ Nothing, as it is done in recovery: It is done before leaving theatre.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Operative site marking should be done', '["After induction of anaesthesia", "By the patient alone at home", "Only on the consent form", "By the surgeon (or a delegated team member) before the patient goes to theatre, with the patient awake and involved, using an indelible arrow"]'::jsonb, 3, '✔ By the surgeon (or a delegated team member) before the patient goes to theatre, with the patient awake and involved, using an indelible arrow: It prevents wrong-site surgery.

Why the other options are wrong:
✘ By the patient alone at home: Not appropriate.
✘ After induction of anaesthesia: The patient cannot confirm.
✘ Only on the consent form: The skin must be marked.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The purpose of surgical hand antisepsis is to', '["Sterilise the skin completely", "Replace the need for gloves", "Remove transient micro-organisms and reduce resident flora on the hands and forearms", "Warm the hands"]'::jsonb, 2, '✔ Remove transient micro-organisms and reduce resident flora on the hands and forearms: Sterile gloves can develop holes, so hands must be as clean as possible.

Why the other options are wrong:
✘ Sterilise the skin completely: Skin cannot be sterilised.
✘ Warm the hands: Not the purpose.
✘ Replace the need for gloves: Gloves are still required.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'During the surgical scrub, the hands are kept', '["In the pockets", "At the sides", "Above the level of the elbows", "Below the waist"]'::jsonb, 2, '✔ Above the level of the elbows: Water runs from the cleanest area (fingertips) towards the elbows.

Why the other options are wrong:
✘ Below the waist: Contaminates the hands.
✘ At the sides: Water runs onto the hands.
✘ In the pockets: Contaminates the hands.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Closed gloving is preferred after gowning because', '["The hands never touch the outside of the gown or gloves", "It needs no sterile gloves", "It allows bare hands to adjust the gown", "It is faster than any other method"]'::jsonb, 0, '✔ The hands never touch the outside of the gown or gloves: It reduces contamination of the sterile surfaces.

Why the other options are wrong:
✘ It is faster than any other method: Speed is not the main reason.
✘ It allows bare hands to adjust the gown: That would contaminate it.
✘ It needs no sterile gloves: Sterile gloves are used.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which part of a sterile gown is considered sterile?', '["Only the collar", "The front from chest to table level and the sleeves from cuff to about 5 cm above the elbow", "Below the waist", "The whole gown including the back"]'::jsonb, 1, '✔ The front from chest to table level and the sleeves from cuff to about 5 cm above the elbow: The back, below the waist and the neckline are not sterile.

Why the other options are wrong:
✘ The whole gown including the back: The back is not sterile.
✘ Only the collar: Not sterile.
✘ Below the waist: Not sterile.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Only the top of a draped instrument trolley is considered sterile because', '["Anything below the table edge is out of sight and easily contaminated", "The legs are sterilised separately", "The trolley wheels are sterile", "Drapes hanging over the edge are always sterile"]'::jsonb, 0, '✔ Anything below the table edge is out of sight and easily contaminated: Items falling over the edge are discarded.

Why the other options are wrong:
✘ The legs are sterilised separately: Not correct.
✘ Drapes hanging over the edge are always sterile: Not correct.
✘ The trolley wheels are sterile: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'If a sterile drape becomes wet through (strike-through), it should be', '["Turned over", "Considered contaminated and covered or replaced", "Dried with a towel and reused", "Left as it is"]'::jsonb, 1, '✔ Considered contaminated and covered or replaced: Moisture carries germs through the drape.

Why the other options are wrong:
✘ Left as it is: Not safe.
✘ Dried with a towel and reused: Still contaminated.
✘ Turned over: Still contaminated.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Skin preparation of the operation site is applied', '["In random directions", "From the incision site outwards to the periphery", "From the periphery towards the incision", "Only around the edges of the drape"]'::jsonb, 1, '✔ From the incision site outwards to the periphery: Moving back to the centre with a used swab would carry germs to the incision.

Why the other options are wrong:
✘ From the periphery towards the incision: Brings germs to the incision.
✘ In random directions: Not correct.
✘ Only around the edges of the drape: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Alcohol-based skin preparation is a fire risk in theatre if', '["It is not allowed to dry completely or pools under the patient before diathermy is used", "It is used with bipolar diathermy only", "It is stored in the cupboard", "It dries completely"]'::jsonb, 0, '✔ It is not allowed to dry completely or pools under the patient before diathermy is used: Allow full drying time and remove soaked linen.

Why the other options are wrong:
✘ It dries completely: Then the risk is low.
✘ It is used with bipolar diathermy only: Pooling is the risk regardless.
✘ It is stored in the cupboard: Not the theatre risk.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Abducting the arm more than 90° on an arm board can cause', '["Sciatic nerve injury", "Brachial plexus injury", "Corneal abrasion", "Common peroneal nerve injury"]'::jsonb, 1, '✔ Brachial plexus injury: Keep arm boards at less than 90° and level with the table.

Why the other options are wrong:
✘ Common peroneal nerve injury: That occurs in lithotomy.
✘ Corneal abrasion: That is an eye injury.
✘ Sciatic nerve injury: Not from arm position.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In the lithotomy position, the nurse should', '["Raise and lower both legs together slowly and pad the stirrups to protect the common peroneal nerve", "Leave the knees resting on unpadded metal", "Keep the legs up after surgery for hours", "Lift one leg at a time quickly"]'::jsonb, 0, '✔ Raise and lower both legs together slowly and pad the stirrups to protect the common peroneal nerve: Lowering the legs can cause a sudden fall in BP.

Why the other options are wrong:
✘ Lift one leg at a time quickly: Causes hip injury.
✘ Leave the knees resting on unpadded metal: Risk of nerve damage.
✘ Keep the legs up after surgery for hours: Not necessary.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The eyes of an anaesthetised patient are taped closed to prevent', '["Conjunctivitis from bacteria only", "Seeing the operation", "Corneal abrasion from drying and accidental injury", "Pupil dilation"]'::jsonb, 2, '✔ Corneal abrasion from drying and accidental injury: Blinking and tear production stop under anaesthesia.

Why the other options are wrong:
✘ Seeing the operation: Not the reason.
✘ Conjunctivitis from bacteria only: Not the main reason.
✘ Pupil dilation: Not the reason.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'To prevent pressure injury during long operations, the theatre nurse should', '["Pad bony prominences with gel pads, keep sheets dry and wrinkle-free, and check the skin before and after surgery", "Leave equipment resting on the patient", "Skip the skin check", "Use rolled-up towels under bony areas"]'::jsonb, 0, '✔ Pad bony prominences with gel pads, keep sheets dry and wrinkle-free, and check the skin before and after surgery: Pressure ulcers can start in theatre.

Why the other options are wrong:
✘ Use rolled-up towels under bony areas: Creates pressure points.
✘ Leave equipment resting on the patient: Causes pressure injury.
✘ Skip the skin check: Injuries may be missed.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In monopolar diathermy, the return electrode (plate) should be placed', '["As far from the operative site as possible", "On a clean, dry, hairless, well-perfused muscle mass close to the operative site, away from bony prominences and metal implants", "Over a bony prominence", "Over a metal hip prosthesis"]'::jsonb, 1, '✔ On a clean, dry, hairless, well-perfused muscle mass close to the operative site, away from bony prominences and metal implants: Poor contact causes burns at the plate site.

Why the other options are wrong:
✘ Over a bony prominence: Risk of burns.
✘ Over a metal hip prosthesis: Risk of burns.
✘ As far from the operative site as possible: Increases the current path.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Bipolar diathermy is preferred near pacemakers and in surgery on fingers because', '["It cuts faster", "It uses higher power", "The current flows only between the two tips of the forceps and does not pass through the body", "It needs a large return plate"]'::jsonb, 2, '✔ The current flows only between the two tips of the forceps and does not pass through the body: No return plate is needed.

Why the other options are wrong:
✘ It uses higher power: Not the reason.
✘ It needs a large return plate: It needs none.
✘ It cuts faster: Not the reason.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'If a fire breaks out on the surgical field, the first action is to', '["Increase the oxygen flow", "Pour alcohol on it", "Leave the room immediately without acting", "Stop the flow of oxygen and other gases to the patient, remove burning drapes and extinguish the fire"]'::jsonb, 3, '✔ Stop the flow of oxygen and other gases to the patient, remove burning drapes and extinguish the fire: Then assess and care for the patient.

Why the other options are wrong:
✘ Increase the oxygen flow: Feeds the fire.
✘ Leave the room immediately without acting: The patient must be protected.
✘ Pour alcohol on it: Feeds the fire.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Swab, sharps and instrument counts are performed', '["Only if an item is missing", "Only by the surgeon", "Before surgery starts, before closing a cavity, before skin closure and whenever staff change", "Only at the end of the day"]'::jsonb, 2, '✔ Before surgery starts, before closing a cavity, before skin closure and whenever staff change: Counts are done by two people aloud and recorded.

Why the other options are wrong:
✘ Only at the end of the day: Too late.
✘ Only by the surgeon: Done by the scrub and circulating nurses.
✘ Only if an item is missing: Counts are routine.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'If the count is incorrect at closure, the team should', '["Close the wound anyway", "Change the count sheet to match", "Inform the surgeon, stop closure, search the field, floor and bins, and arrange an X-ray if the item is not found", "Ignore a small swab"]'::jsonb, 2, '✔ Inform the surgeon, stop closure, search the field, floor and bins, and arrange an X-ray if the item is not found: Document and report the incident.

Why the other options are wrong:
✘ Close the wound anyway: Risk of retained item.
✘ Change the count sheet to match: Falsification.
✘ Ignore a small swab: Every item matters.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Histology specimens are usually placed in', '["Alcohol hand rub", "Tap water", "Formalin (10% buffered formalin), correctly labelled and recorded in the specimen register", "Any unlabelled container"]'::jsonb, 2, '✔ Formalin (10% buffered formalin), correctly labelled and recorded in the specimen register: Specimens for frozen section or some cultures are sent fresh.

Why the other options are wrong:
✘ Tap water: Does not preserve tissue.
✘ Alcohol hand rub: Not appropriate.
✘ Any unlabelled container: Labelling is essential.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The first priority for an unconscious patient arriving in the recovery room is', '["Measuring height and weight", "Removing all drains", "Maintaining a clear airway with oxygen and suction ready", "Giving oral fluids"]'::jsonb, 2, '✔ Maintaining a clear airway with oxygen and suction ready: Airway obstruction is the commonest immediate danger.

Why the other options are wrong:
✘ Measuring height and weight: Not a priority.
✘ Removing all drains: Not appropriate.
✘ Giving oral fluids: Unsafe.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Handover from theatre to the recovery nurse should include', '["Only the surgeon''s name", "Only the patient''s name", "The procedure, anaesthetic given, airway issues, drugs, fluids and blood loss, drains, analgesia and antiemetics prescribed, and concerns", "Nothing, as the notes are enough"]'::jsonb, 2, '✔ The procedure, anaesthetic given, airway issues, drugs, fluids and blood loss, drains, analgesia and antiemetics prescribed, and concerns: A structured handover (e.g. SBAR) reduces errors.

Why the other options are wrong:
✘ Only the patient''s name: Incomplete.
✘ Nothing, as the notes are enough: Verbal handover is needed.
✘ Only the surgeon''s name: Incomplete.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The modified Aldrete score assesses', '["Blood sugar and urine output", "Pain, nausea and temperature only", "Activity, respiration, circulation, consciousness and oxygen saturation (colour)", "Height and weight"]'::jsonb, 2, '✔ Activity, respiration, circulation, consciousness and oxygen saturation (colour): Each scores 0–2, giving a maximum of 10.

Why the other options are wrong:
✘ Pain, nausea and temperature only: Not the Aldrete parameters.
✘ Blood sugar and urine output: Not included.
✘ Height and weight: Not included.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A patient is usually ready for discharge from PACU when the Aldrete score is', '["9 or more, with stable vital signs and controlled pain and nausea", "Any score, if the bed is needed", "3 or more", "5"]'::jsonb, 0, '✔ 9 or more, with stable vital signs and controlled pain and nausea: The patient must also maintain their airway.

Why the other options are wrong:
✘ 3 or more: Too low.
✘ 5: Too low.
✘ Any score, if the bed is needed: Unsafe.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Laryngospasm in the recovery room presents with', '["A productive cough only", "Stridor or silent obstruction, with paradoxical chest movement and falling SpO₂ after extubation", "Increased urine output", "Slow, deep comfortable breathing"]'::jsonb, 1, '✔ Stridor or silent obstruction, with paradoxical chest movement and falling SpO₂ after extubation: Give 100% oxygen, jaw thrust with CPAP, and call the anaesthetist.

Why the other options are wrong:
✘ A productive cough only: Not laryngospasm.
✘ Increased urine output: Not related.
✘ Slow, deep comfortable breathing: Not consistent.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Shivering after anaesthesia is important because it', '["Has no effect on the body", "Lowers oxygen demand", "Is a sign of cure", "Greatly increases oxygen consumption and discomfort"]'::jsonb, 3, '✔ Greatly increases oxygen consumption and discomfort: Warm the patient and give oxygen.

Why the other options are wrong:
✘ Lowers oxygen demand: It raises demand.
✘ Is a sign of cure: Not correct.
✘ Has no effect on the body: Not correct.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Postoperative nausea and vomiting (PONV) is more common in', '["Children under 1 week only", "Male smokers only", "Patients given no opioids", "Women, non-smokers, patients with a history of PONV or motion sickness, and those given opioids"]'::jsonb, 3, '✔ Women, non-smokers, patients with a history of PONV or motion sickness, and those given opioids: Prophylactic antiemetics are given to high-risk patients.

Why the other options are wrong:
✘ Male smokers only: Smoking is protective.
✘ Patients given no opioids: Opioids increase risk.
✘ Children under 1 week only: Not the main risk group.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Perioperative Illustrated Lessons Bank (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );

select count(*) as new_class_note_questions
  from public.questions
 where programme = 'periop' and source = 'Perioperative Illustrated Lessons Bank (Dec 2026)';

commit;
