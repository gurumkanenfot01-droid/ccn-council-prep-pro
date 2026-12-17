-- General Nursing practice bank 2: perioperative care, ward procedures, community health, midwifery, anatomy and physiology, pharmacology, child health, mental health, management, ethics, research, infection control and emergencies
-- (523 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 45
--   GNS 111–221 · Foundation of Nursing: 46
--   GNS 112/227 · Nutrition & Dietetics: 11
--   GNS 122–320 · Medical-Surgical Nursing: 130
--   GNS 123–313 · Primary Health Care & Community Health: 39
--   GNS 124 · Microbiology & Infection Control: 17
--   GNS 125–223 · Pharmacology: 25
--   GNS 312/321 · Child Health: 30
--   GNS 314 · Mental Health Nursing: 17
--   GNS 315 · Emergency & Disaster Nursing: 14
--   GST 110–321 · General Studies: 35
--   GST 310 · Management, Ethics & Professional Practice: 20
--   Midwifery · Antenatal Care: 22
--   Midwifery · Care of the Newborn: 14
--   Midwifery · Complications of Pregnancy: 8
--   Midwifery · Drugs in Midwifery: 4
--   Midwifery · Family Planning & Reproductive Health: 11
--   Midwifery · Labour & Delivery: 26
--   Midwifery · Puerperium & Breastfeeding: 9
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 122–320 · Medical-Surgical Nursing', 'A patient due for elective surgery under general anaesthesia should usually stop eating solid food at least', '["6 hours before induction, with clear fluids allowed until 2 hours before", "24 hours before", "Only on the morning of surgery, any time", "30 minutes before"]'::jsonb, 0, '✔ 6 hours before induction, with clear fluids allowed until 2 hours before: Modern fasting rules reduce aspiration risk without causing dehydration or hypoglycaemia from long fasts.

Why the other options are wrong:
✘ 24 hours before: Fasting this long causes dehydration and discomfort with no extra safety.
✘ 30 minutes before: Food in the stomach at induction risks aspiration.
✘ Only on the morning of surgery, any time: A clear time limit is needed for safety.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main purpose of the preoperative checklist is to', '["Confirm that everything needed for safe surgery is complete before the patient leaves the ward", "Record the patient''s diet for the week", "Replace informed consent", "Show the surgeon''s fees"]'::jsonb, 0, '✔ Confirm that everything needed for safe surgery is complete before the patient leaves the ward: Identity, consent, site marking, fasting, allergies, investigations and removal of jewellery and dentures are checked.

Why the other options are wrong:
✘ Record the patient''s diet for the week: That is not its purpose.
✘ Replace informed consent: Consent is separate and must be obtained by the surgeon.
✘ Show the surgeon''s fees: Fees are not part of clinical safety checks.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Dentures, jewellery and nail varnish are removed before surgery because', '["They are expensive and may be stolen", "They may obstruct the airway, cause burns from diathermy, or hide cyanosis on the nail beds", "The patient will not need them again", "They spread infection to the surgeon only"]'::jsonb, 1, '✔ They may obstruct the airway, cause burns from diathermy, or hide cyanosis on the nail beds: Pulse oximeters also read poorly through dark varnish.

Why the other options are wrong:
✘ They are expensive and may be stolen: Security matters, but the clinical reasons are safety.
✘ They spread infection to the surgeon only: This is not the main reason.
✘ The patient will not need them again: They are returned after recovery.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The WHO Surgical Safety Checklist "sign in" is done', '["The day before surgery on the ward", "Before induction of anaesthesia", "Only after skin closure", "After the patient has gone home"]'::jsonb, 1, '✔ Before induction of anaesthesia: Time out is before skin incision and sign out is before the patient leaves theatre.

Why the other options are wrong:
✘ After the patient has gone home: This is far too late.
✘ Only after skin closure: That is the sign-out stage.
✘ The day before surgery on the ward: The checklist is done in theatre.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In the immediate postoperative period, the nurse''s first priority on receiving a patient from theatre is', '["Completing the fluid chart totals", "Giving the first meal", "Airway, breathing and circulation", "The wound dressing appearance only"]'::jsonb, 2, '✔ Airway, breathing and circulation: Check airway patency, breathing, oxygen saturation, pulse and blood pressure before anything else.

Why the other options are wrong:
✘ The wound dressing appearance only: Important, but airway comes first.
✘ Giving the first meal: The patient may not be able to swallow safely yet.
✘ Completing the fluid chart totals: Documentation follows the ABC checks.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An unconscious postoperative patient whose tongue is falling back is helped first by', '["Lying the patient flat with a high pillow under the head", "A jaw thrust or head tilt–chin lift, and an oropharyngeal airway if needed", "Waiting for the patient to wake up", "Giving oral fluids"]'::jsonb, 1, '✔ A jaw thrust or head tilt–chin lift, and an oropharyngeal airway if needed: These lift the tongue off the back of the throat.

Why the other options are wrong:
✘ Giving oral fluids: An unconscious patient cannot swallow.
✘ Lying the patient flat with a high pillow under the head: Flexing the neck worsens obstruction.
✘ Waiting for the patient to wake up: Airway obstruction kills in minutes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A postoperative patient has a pulse of 124, BP 86/50, pale clammy skin and a soaked dressing. The nurse suspects', '["Normal recovery from anaesthesia", "Haemorrhage causing hypovolaemic shock", "Urinary retention", "Hypertension"]'::jsonb, 1, '✔ Haemorrhage causing hypovolaemic shock: Apply pressure, raise the legs, give oxygen, call the surgeon and prepare fluids or blood.

Why the other options are wrong:
✘ Normal recovery from anaesthesia: These signs are abnormal.
✘ Urinary retention: This causes discomfort and a palpable bladder, not shock with bleeding.
✘ Hypertension: The BP is low.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Reactionary haemorrhage occurs', '["Within about 24 hours of surgery, as blood pressure rises and a vessel or clot gives way", "During the operation itself", "Only years after surgery", "7–10 days after surgery due to infection"]'::jsonb, 0, '✔ Within about 24 hours of surgery, as blood pressure rises and a vessel or clot gives way: Primary haemorrhage is during surgery; secondary is 7–10 days later, usually from infection.

Why the other options are wrong:
✘ During the operation itself: That is primary haemorrhage.
✘ 7–10 days after surgery due to infection: That is secondary haemorrhage.
✘ Only years after surgery: Postoperative haemorrhage is early.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient who has not passed urine 8 hours after surgery and has a palpable bladder should first be helped by', '["Providing privacy, sitting or standing to void if allowed, running water and pain relief, then catheterisation if still unable", "Giving a laxative", "Restricting fluids completely", "Waiting 48 hours"]'::jsonb, 0, '✔ Providing privacy, sitting or standing to void if allowed, running water and pain relief, then catheterisation if still unable: Simple measures often work; a full bladder should not be left.

Why the other options are wrong:
✘ Restricting fluids completely: This does not relieve retention.
✘ Giving a laxative: Laxatives do not empty the bladder.
✘ Waiting 48 hours: Prolonged retention damages the bladder.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Paralytic ileus after abdominal surgery is shown by', '["Passing flatus normally", "Frequent loose stools", "Abdominal distension, absent bowel sounds, vomiting and no flatus", "Loud tinkling bowel sounds with colic"]'::jsonb, 2, '✔ Abdominal distension, absent bowel sounds, vomiting and no flatus: Manage with nil by mouth, nasogastric drainage and IV fluids until bowel activity returns.

Why the other options are wrong:
✘ Frequent loose stools: This suggests the bowel is active.
✘ Loud tinkling bowel sounds with colic: These suggest mechanical obstruction.
✘ Passing flatus normally: This shows bowel activity has returned.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Wound dehiscence is', '["Infection of the urinary tract", "Separation of the layers of a surgical wound", "Swelling of the legs after surgery", "A normal stage of healing"]'::jsonb, 1, '✔ Separation of the layers of a surgical wound: If the bowel protrudes (evisceration), cover it with sterile saline-soaked dressings and call the surgeon.

Why the other options are wrong:
✘ A normal stage of healing: It is a complication.
✘ Infection of the urinary tract: It is a wound complication.
✘ Swelling of the legs after surgery: That may be oedema or DVT.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient''s wound eviscerates when he coughs. The nurse should first', '["Leave the bowel uncovered to air dry", "Push the bowel back into the abdomen", "Ask him to sit up and cough again", "Cover the bowel with sterile saline-soaked gauze, lay him with knees flexed and call the surgeon urgently"]'::jsonb, 3, '✔ Cover the bowel with sterile saline-soaked gauze, lay him with knees flexed and call the surgeon urgently: Moist cover protects the bowel; knee flexion reduces strain.

Why the other options are wrong:
✘ Push the bowel back into the abdomen: This introduces infection and injury.
✘ Leave the bowel uncovered to air dry: Drying damages the bowel.
✘ Ask him to sit up and cough again: This increases the protrusion.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Healing by first (primary) intention occurs when', '["The wound is left open to fill with granulation tissue", "The wound never heals", "The wound edges are brought together neatly, as in a clean sutured incision", "The wound is closed after a few days of being left open"]'::jsonb, 2, '✔ The wound edges are brought together neatly, as in a clean sutured incision: It heals quickly with minimal scarring.

Why the other options are wrong:
✘ The wound is left open to fill with granulation tissue: That is secondary intention.
✘ The wound is closed after a few days of being left open: That is tertiary (delayed primary) intention.
✘ The wound never heals: All three types describe healing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Granulation tissue in a healing wound is normally', '["Green and offensive", "Yellow and stringy", "Red, moist and bumpy", "Black and hard"]'::jsonb, 2, '✔ Red, moist and bumpy: It is new tissue rich in capillaries.

Why the other options are wrong:
✘ Black and hard: This is necrotic eschar.
✘ Yellow and stringy: This is slough.
✘ Green and offensive: This suggests infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Black, dry dead tissue in a wound is called', '["Eschar (necrotic tissue)", "Pus", "Epithelial tissue", "Granulation tissue"]'::jsonb, 0, '✔ Eschar (necrotic tissue): It delays healing and often needs debridement.

Why the other options are wrong:
✘ Granulation tissue: Granulation is healthy red tissue.
✘ Epithelial tissue: This is pink new skin at the wound edge.
✘ Pus: Pus is fluid.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Signs of wound infection usually appear about', '["Only after 6 months", "3–5 days after surgery, with redness, heat, swelling, pain and discharge", "Never in sutured wounds", "Within 1 hour of surgery"]'::jsonb, 1, '✔ 3–5 days after surgery, with redness, heat, swelling, pain and discharge: Fever and rising pain are typical.

Why the other options are wrong:
✘ Within 1 hour of surgery: It takes time for infection to develop.
✘ Only after 6 months: Most surgical site infections occur within 30 days.
✘ Never in sutured wounds: Sutured wounds can become infected.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When cleaning a surgical wound, the nurse should clean', '["From the cleanest area (the incision line) outwards, using each swab once", "From the outer skin towards the incision", "With the same swab for several wounds", "Back and forth with one swab"]'::jsonb, 0, '✔ From the cleanest area (the incision line) outwards, using each swab once: This avoids carrying organisms into the wound.

Why the other options are wrong:
✘ From the outer skin towards the incision: This drags organisms into the wound.
✘ Back and forth with one swab: This spreads contamination.
✘ With the same swab for several wounds: This causes cross-infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Factors that delay wound healing include', '["Keeping the wound moist and clean", "Diabetes, smoking, malnutrition, infection, steroid use and poor blood supply", "Adequate oxygenation", "Good nutrition with protein and vitamin C"]'::jsonb, 1, '✔ Diabetes, smoking, malnutrition, infection, steroid use and poor blood supply: Each reduces oxygen, nutrients or immune response at the wound.

Why the other options are wrong:
✘ Good nutrition with protein and vitamin C: These promote healing.
✘ Adequate oxygenation: Oxygen aids healing.
✘ Keeping the wound moist and clean: Moist clean wounds heal faster.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Surgical sutures on the face are usually removed after about', '["1 day", "3–5 days", "21 days", "Never; they dissolve"]'::jsonb, 1, '✔ 3–5 days: The face heals quickly because of its good blood supply; the trunk and limbs take longer (7–14 days).

Why the other options are wrong:
✘ 21 days: This is far too long and leaves marks.
✘ 1 day: The wound is not yet strong.
✘ Never; they dissolve: Skin sutures are often non-absorbable.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Alternate sutures are sometimes removed first in order to', '["Check that the wound holds before removing the rest", "Make the scar wider", "Reduce pain medication", "Save time"]'::jsonb, 0, '✔ Check that the wound holds before removing the rest: If edges gape, the remaining sutures can stay longer.

Why the other options are wrong:
✘ Save time: Speed is not the reason.
✘ Make the scar wider: The aim is to protect the wound.
✘ Reduce pain medication: This is not the reason.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A Redivac (closed suction) drain is removed when', '["Drainage is increasing", "Drainage has fallen to the level set by the surgeon, usually under about 30–50 ml in 24 hours", "The patient asks, whatever the output", "It is first inserted"]'::jsonb, 1, '✔ Drainage has fallen to the level set by the surgeon, usually under about 30–50 ml in 24 hours: Release the vacuum before removing it to reduce pain and tissue damage.

Why the other options are wrong:
✘ It is first inserted: It is left until drainage falls.
✘ The patient asks, whatever the output: Removal follows the surgeon''s criteria.
✘ Drainage is increasing: Increasing drainage means it is still needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Postoperative pain should be assessed', '["Regularly with a pain scale, and after giving analgesia to judge its effect", "Once a day", "Never, to avoid addiction", "Only when the patient cries"]'::jsonb, 0, '✔ Regularly with a pain scale, and after giving analgesia to judge its effect: Good pain control helps deep breathing and early mobilisation.

Why the other options are wrong:
✘ Only when the patient cries: Many patients under-report pain.
✘ Once a day: Pain changes quickly after surgery.
✘ Never, to avoid addiction: Pain must be treated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Patient-controlled analgesia (PCA) is safe partly because', '["It contains no opioids", "Relatives can press the button when the patient sleeps", "A lockout period and dose limit prevent overdose, and a drowsy patient stops pressing the button", "It never needs monitoring"]'::jsonb, 2, '✔ A lockout period and dose limit prevent overdose, and a drowsy patient stops pressing the button: Only the patient should press it.

Why the other options are wrong:
✘ Relatives can press the button when the patient sleeps: This bypasses the safety mechanism and can cause overdose.
✘ It contains no opioids: Most PCAs deliver opioids.
✘ It never needs monitoring: Sedation and breathing must be monitored.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Early ambulation after surgery helps prevent', '["Deep vein thrombosis, chest infection, pressure ulcers and constipation", "Return of appetite", "Passing urine", "Wound healing"]'::jsonb, 0, '✔ Deep vein thrombosis, chest infection, pressure ulcers and constipation: Moving improves circulation, ventilation and bowel function.

Why the other options are wrong:
✘ Wound healing: Ambulation does not prevent healing.
✘ Return of appetite: It usually improves appetite.
✘ Passing urine: It helps voiding.'),
('GNS 122–320 · Medical-Surgical Nursing', 'To support an abdominal wound when coughing, the patient should', '["Press on the wound with bare fingers only", "Hold a pillow firmly against the wound", "Lie completely flat and hold his breath", "Avoid coughing altogether"]'::jsonb, 1, '✔ Hold a pillow firmly against the wound: Splinting reduces pain and strain on the sutures.

Why the other options are wrong:
✘ Lie completely flat and hold his breath: This prevents effective coughing.
✘ Avoid coughing altogether: Coughing clears secretions and prevents pneumonia.
✘ Press on the wound with bare fingers only: A pillow spreads the support.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Postoperative fever on day 1 is most commonly due to', '["Drug allergy in every case", "Wound infection", "Atelectasis and the inflammatory response to surgery", "Deep vein thrombosis"]'::jsonb, 2, '✔ Atelectasis and the inflammatory response to surgery: Wound infection and UTI tend to cause fever later.

Why the other options are wrong:
✘ Wound infection: This usually appears after day 3.
✘ Deep vein thrombosis: DVT typically causes fever later, around day 5–7.
✘ Drug allergy in every case: Allergy is a less common cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient who had spinal anaesthesia complains of a severe headache when sitting up that eases lying flat. This is most likely', '["Migraine unrelated to the procedure", "Meningitis in all cases", "Hypoglycaemia", "Post-dural puncture headache"]'::jsonb, 3, '✔ Post-dural puncture headache: Leakage of CSF lowers pressure; fluids, caffeine, analgesia and sometimes a blood patch help.

Why the other options are wrong:
✘ Migraine unrelated to the procedure: The positional pattern points to dural puncture.
✘ Hypoglycaemia: Hypoglycaemia is not positional.
✘ Meningitis in all cases: Meningitis causes fever and neck stiffness, and the headache is not relieved by lying down.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Malignant hyperthermia during anaesthesia is treated with', '["Warm blankets", "More volatile anaesthetic", "Dantrolene, stopping the trigger agent, and active cooling", "Paracetamol only"]'::jsonb, 2, '✔ Dantrolene, stopping the trigger agent, and active cooling: It is a rare inherited reaction to volatile agents and suxamethonium.

Why the other options are wrong:
✘ Paracetamol only: Paracetamol does not treat the muscle reaction.
✘ More volatile anaesthetic: The trigger must be stopped.
✘ Warm blankets: The patient must be cooled.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A swab or instrument count in theatre is done', '["Only once a week", "After the patient has left theatre", "Before the operation starts, before closure of a cavity, and before skin closure", "Only if the surgeon asks"]'::jsonb, 2, '✔ Before the operation starts, before closure of a cavity, and before skin closure: It prevents retained swabs and instruments.

Why the other options are wrong:
✘ Only once a week: It is done for every operation.
✘ After the patient has left theatre: It must be done before closure.
✘ Only if the surgeon asks: It is mandatory.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Diathermy burns are prevented by', '["Using alcohol-soaked skin prep under drapes before diathermy", "Placing the plate over a bony prominence", "Correct placement of the patient plate on clean, dry, hairless skin over muscle, and keeping the patient off metal", "Letting the patient touch the metal table"]'::jsonb, 2, '✔ Correct placement of the patient plate on clean, dry, hairless skin over muscle, and keeping the patient off metal: Poor contact concentrates current and burns the skin.

Why the other options are wrong:
✘ Placing the plate over a bony prominence: Bone gives poor contact.
✘ Using alcohol-soaked skin prep under drapes before diathermy: Pooled alcohol can ignite.
✘ Letting the patient touch the metal table: This creates an alternative path for current.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pressure on the common peroneal nerve in the lithotomy position can cause', '["Wrist drop", "Hoarseness", "Foot drop", "Blindness"]'::jsonb, 2, '✔ Foot drop: The nerve winds around the head of the fibula; pad the stirrups.

Why the other options are wrong:
✘ Wrist drop: That is radial nerve injury.
✘ Hoarseness: That is recurrent laryngeal nerve injury.
✘ Blindness: This is not related to the peroneal nerve.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a nasogastric tube on free drainage after surgery should have', '["The tube left untaped", "The tube clamped permanently", "The volume and colour of the aspirate recorded on the fluid chart, with mouth care", "Oral fluids freely"]'::jsonb, 2, '✔ The volume and colour of the aspirate recorded on the fluid chart, with mouth care: NG losses are replaced with IV fluids.

Why the other options are wrong:
✘ The tube clamped permanently: Drainage is the purpose.
✘ Oral fluids freely: The patient is usually nil by mouth.
✘ The tube left untaped: It must be secured to prevent displacement.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Discharge teaching after surgery should include', '["Advice to stay in bed for a month", "Only the date of the next operation", "Wound care, signs of infection, pain control, activity limits, diet and follow-up appointments", "That no follow-up is ever needed"]'::jsonb, 2, '✔ Wound care, signs of infection, pain control, activity limits, diet and follow-up appointments: The patient should know when to seek help.

Why the other options are wrong:
✘ Only the date of the next operation: Teaching must cover self-care.
✘ Advice to stay in bed for a month: Gradual activity is encouraged.
✘ That no follow-up is ever needed: Follow-up is usually arranged.'),
('GNS 111–221 · Foundation of Nursing', 'Before giving any medication, the nurse identifies the patient by', '["Checking at least two identifiers, such as name and hospital number, against the wristband and prescription", "Recognising the patient''s face", "Calling the bed number", "Asking \"Are you Mr Okafor?\""]'::jsonb, 0, '✔ Checking at least two identifiers, such as name and hospital number, against the wristband and prescription: The bed number or room alone is never used.

Why the other options are wrong:
✘ Calling the bed number: Patients move beds; this causes errors.
✘ Asking "Are you Mr Okafor?": A confused patient may say yes to any name; ask him to state his name.
✘ Recognising the patient''s face: Familiarity is not a safe identity check.'),
('GNS 111–221 · Foundation of Nursing', 'A patient refuses his prescribed tablets. The nurse should', '["Hide the tablets in his food", "Explore the reason, give information, respect the decision if he has capacity, document and inform the prescriber", "Force him to swallow them", "Record them as given"]'::jsonb, 1, '✔ Explore the reason, give information, respect the decision if he has capacity, document and inform the prescriber: Competent adults may refuse treatment.

Why the other options are wrong:
✘ Hide the tablets in his food: Covert medication without legal process is unlawful.
✘ Force him to swallow them: This is assault.
✘ Record them as given: This is falsification.'),
('GNS 111–221 · Foundation of Nursing', 'The nurse discovers she gave a patient the wrong drug. Her first action is to', '["Ask a colleague to sign the chart instead", "Say nothing if the patient looks well", "Give another drug to cancel it out without orders", "Assess the patient and inform the doctor at once, then report and document the error"]'::jsonb, 3, '✔ Assess the patient and inform the doctor at once, then report and document the error: Patient safety comes first; honesty is required.

Why the other options are wrong:
✘ Say nothing if the patient looks well: Concealment is unprofessional and unsafe.
✘ Give another drug to cancel it out without orders: Any treatment needs medical direction.
✘ Ask a colleague to sign the chart instead: This is dishonest.'),
('GNS 111–221 · Foundation of Nursing', 'Bed bathing a patient should proceed', '["With the patient fully exposed throughout", "Perineum first, then the face", "With the same water for several patients", "From cleanest to dirtiest areas, beginning with the eyes, wiping from inner to outer canthus"]'::jsonb, 3, '✔ From cleanest to dirtiest areas, beginning with the eyes, wiping from inner to outer canthus: Changing water as needed reduces cross-contamination.

Why the other options are wrong:
✘ Perineum first, then the face: This moves organisms to cleaner areas.
✘ With the same water for several patients: This spreads infection.
✘ With the patient fully exposed throughout: Only the part being washed is exposed, for warmth and dignity.'),
('GNS 111–221 · Foundation of Nursing', 'Mouth care is especially important for patients who are', '["Only children", "Eating a normal diet and brushing well", "Walking about independently", "Unconscious, nil by mouth, on oxygen, or receiving chemotherapy"]'::jsonb, 3, '✔ Unconscious, nil by mouth, on oxygen, or receiving chemotherapy: Dry or damaged mucosa invites infection and discomfort.

Why the other options are wrong:
✘ Eating a normal diet and brushing well: These patients usually manage their own mouth care.
✘ Walking about independently: They can usually care for themselves.
✘ Only children: Adults need mouth care too.'),
('GNS 111–221 · Foundation of Nursing', 'When giving oral care to an unconscious patient, the nurse positions him', '["On his side with the head turned down", "Flat on his back with the head tilted back", "Sitting upright unsupported", "Prone with the face on the pillow"]'::jsonb, 0, '✔ On his side with the head turned down: Fluid drains out of the mouth and is not aspirated.

Why the other options are wrong:
✘ Flat on his back with the head tilted back: Fluid runs into the airway.
✘ Sitting upright unsupported: An unconscious patient cannot maintain this.
✘ Prone with the face on the pillow: This obstructs the airway.'),
('GNS 111–221 · Foundation of Nursing', 'When making an occupied bed, the nurse', '["Asks the patient to stand while confused", "Places dirty linen on the floor", "Rolls the patient to one side, makes that half, then rolls him back over the clean linen", "Shakes the dirty linen in the air"]'::jsonb, 2, '✔ Rolls the patient to one side, makes that half, then rolls him back over the clean linen: Two nurses make it safer; the patient is never left alone near an edge.

Why the other options are wrong:
✘ Asks the patient to stand while confused: This risks falls.
✘ Shakes the dirty linen in the air: This spreads organisms.
✘ Places dirty linen on the floor: Linen goes straight into a linen bag.'),
('GNS 111–221 · Foundation of Nursing', 'The correct technique to lift or move a patient includes', '["Lifting alone whatever the weight", "Twisting while lifting", "Using hoists or slide sheets, a wide base of support, bent knees and keeping the load close", "Bending at the waist with straight legs"]'::jsonb, 2, '✔ Using hoists or slide sheets, a wide base of support, bent knees and keeping the load close: Manual lifting of a whole patient is avoided.

Why the other options are wrong:
✘ Bending at the waist with straight legs: This injures the back.
✘ Twisting while lifting: Twisting injures the spine.
✘ Lifting alone whatever the weight: Assessment and help are needed.'),
('GNS 111–221 · Foundation of Nursing', 'A patient with a fever of 39.4 °C may be made more comfortable by', '["Ice-cold baths", "Restricting fluids", "Antipyretics as prescribed, light clothing, fluids and a fan or tepid sponging", "Wrapping in heavy blankets"]'::jsonb, 2, '✔ Antipyretics as prescribed, light clothing, fluids and a fan or tepid sponging: Cold water or ice causes shivering, which raises temperature.

Why the other options are wrong:
✘ Wrapping in heavy blankets: This traps heat.
✘ Ice-cold baths: These cause shivering and vasoconstriction.
✘ Restricting fluids: Fever increases fluid loss.'),
('GNS 111–221 · Foundation of Nursing', 'A patient''s oxygen saturation by pulse oximetry may read falsely low because of', '["Warm well-perfused fingers", "Normal haemoglobin", "Cold hands, poor perfusion, movement or nail varnish", "A correctly placed probe"]'::jsonb, 2, '✔ Cold hands, poor perfusion, movement or nail varnish: Check the probe site and the patient''s colour and breathing.

Why the other options are wrong:
✘ Warm well-perfused fingers: These give accurate readings.
✘ A correctly placed probe: This gives accurate readings.
✘ Normal haemoglobin: Normal Hb does not cause false lows.'),
('GNS 111–221 · Foundation of Nursing', 'Oxygen delivered by nasal cannula at 2–4 L/min gives approximately', '["80–90% oxygen", "100% oxygen", "10% oxygen", "24–36% oxygen"]'::jsonb, 3, '✔ 24–36% oxygen: Higher concentrations need a face mask or non-rebreather mask.

Why the other options are wrong:
✘ 100% oxygen: Only closed systems approach this.
✘ 10% oxygen: This is less than room air (21%).
✘ 80–90% oxygen: A non-rebreather mask at 15 L/min gives about this.'),
('GNS 111–221 · Foundation of Nursing', 'Safety measures when oxygen is in use include', '["Lighting candles for comfort", "Storing cylinders lying loose on the floor", "Lubricating valves with oil or grease", "No smoking or naked flames near the patient, and keeping cylinders secured upright"]'::jsonb, 3, '✔ No smoking or naked flames near the patient, and keeping cylinders secured upright: Oxygen supports combustion.

Why the other options are wrong:
✘ Lubricating valves with oil or grease: Oil can ignite with high-pressure oxygen.
✘ Lighting candles for comfort: This is a fire risk.
✘ Storing cylinders lying loose on the floor: They can roll or fall.'),
('GNS 111–221 · Foundation of Nursing', 'Humidification of oxygen is important when it is given', '["Never", "Only to fully healthy people", "Only through a nasal cannula at 1 L/min", "At high flow or for long periods, or through a tracheostomy"]'::jsonb, 3, '✔ At high flow or for long periods, or through a tracheostomy: Dry gas dries the airway and thickens secretions.

Why the other options are wrong:
✘ Never: Humidification is needed in these situations.
✘ Only to fully healthy people: Healthy people do not need oxygen.
✘ Only through a nasal cannula at 1 L/min: Low flow briefly rarely needs it.'),
('GNS 111–221 · Foundation of Nursing', 'Collecting a midstream urine specimen requires the patient to', '["Clean the urethral area, pass the first part of the stream into the toilet, then collect the middle portion in a sterile container", "Use any clean jar from home", "Collect the very first drops only", "Leave the specimen in a warm room overnight"]'::jsonb, 0, '✔ Clean the urethral area, pass the first part of the stream into the toilet, then collect the middle portion in a sterile container: This reduces contamination by skin and urethral organisms.

Why the other options are wrong:
✘ Collect the very first drops only: These are most contaminated.
✘ Use any clean jar from home: A sterile container is needed.
✘ Leave the specimen in a warm room overnight: Bacteria multiply; send it promptly or refrigerate.'),
('GNS 111–221 · Foundation of Nursing', 'A 24-hour urine collection starts by', '["Discarding the first morning urine, then collecting all urine for the next 24 hours, including the next morning''s urine at the same time", "Keeping the first morning urine and stopping at night", "Collecting one sample each hour and discarding the rest", "Collecting only when convenient"]'::jsonb, 0, '✔ Discarding the first morning urine, then collecting all urine for the next 24 hours, including the next morning''s urine at the same time: This gives exactly 24 hours of production.

Why the other options are wrong:
✘ Keeping the first morning urine and stopping at night: This does not cover 24 hours correctly.
✘ Collecting only when convenient: All urine must be collected.
✘ Collecting one sample each hour and discarding the rest: All urine is saved.'),
('GNS 111–221 · Foundation of Nursing', 'Sputum for AFB is best collected', '["Early in the morning, from a deep cough, not saliva", "From the nose", "As saliva into a cup", "After brushing teeth with toothpaste only"]'::jsonb, 0, '✔ Early in the morning, from a deep cough, not saliva: Overnight secretions give the best yield.

Why the other options are wrong:
✘ After brushing teeth with toothpaste only: The key is a deep cough sample, not saliva.
✘ As saliva into a cup: Saliva is not a proper sample.
✘ From the nose: A sputum sample comes from the lungs.'),
('GNS 111–221 · Foundation of Nursing', 'A stool specimen for ova and parasites should be', '["Taken from the toilet water", "Mixed with urine", "Sent fresh to the laboratory, while still warm if amoebae are suspected", "Kept in the fridge for a week"]'::jsonb, 2, '✔ Sent fresh to the laboratory, while still warm if amoebae are suspected: Trophozoites die as the specimen cools.

Why the other options are wrong:
✘ Mixed with urine: Urine contaminates and destroys parasites.
✘ Kept in the fridge for a week: Delay ruins the specimen.
✘ Taken from the toilet water: This is contaminated.'),
('GNS 111–221 · Foundation of Nursing', 'A blood culture should ideally be taken', '["Without cleaning the skin", "From the existing drip line", "Before antibiotics are started, using strict aseptic technique", "After three days of antibiotics"]'::jsonb, 2, '✔ Before antibiotics are started, using strict aseptic technique: Antibiotics can stop organisms from growing in the culture.

Why the other options are wrong:
✘ After three days of antibiotics: Results may be falsely negative.
✘ From the existing drip line: This risks contamination and dilution.
✘ Without cleaning the skin: Skin organisms contaminate the sample.'),
('GNS 111–221 · Foundation of Nursing', 'A tepid sponge is used in fever to', '["Clean the wound", "Warm a hypothermic patient", "Make the patient shiver", "Lower temperature through evaporation of water from the skin"]'::jsonb, 3, '✔ Lower temperature through evaporation of water from the skin: The water should be lukewarm, not cold.

Why the other options are wrong:
✘ Make the patient shiver: Shivering raises heat production.
✘ Clean the wound: Wound care is different.
✘ Warm a hypothermic patient: Sponging cools.'),
('GNS 111–221 · Foundation of Nursing', 'The proper way to apply a hot water bottle, if used at all, is', '["Placed under an unconscious patient", "Filled with boiling water and placed against the skin", "Filled with water no hotter than about 50–60 °C, emptied of air, covered and never in contact with unconscious or insensitive patients", "Used for diabetic feet"]'::jsonb, 2, '✔ Filled with water no hotter than about 50–60 °C, emptied of air, covered and never in contact with unconscious or insensitive patients: Burns occur easily in such patients.

Why the other options are wrong:
✘ Filled with boiling water and placed against the skin: This burns.
✘ Placed under an unconscious patient: They cannot feel burns.
✘ Used for diabetic feet: Neuropathy makes burns likely.'),
('GNS 111–221 · Foundation of Nursing', 'The purpose of a cold compress for a fresh sprain is to', '["Reduce swelling, bleeding and pain by vasoconstriction", "Increase blood flow to the area", "Treat infection", "Soften the joint for exercise"]'::jsonb, 0, '✔ Reduce swelling, bleeding and pain by vasoconstriction: Apply wrapped ice for 15–20 minutes at a time in the first 48 hours.

Why the other options are wrong:
✘ Increase blood flow to the area: That is the effect of heat.
✘ Soften the joint for exercise: Cold does not do this.
✘ Treat infection: Cold is not an anti-infective.'),
('GNS 111–221 · Foundation of Nursing', 'The urinary output of a catheterised patient falls to 10 ml in an hour. The nurse should first', '["Remove the catheter immediately", "Increase the IV rate without assessment", "Check the catheter and tubing for kinks or blockage, then assess the patient and report", "Ignore it until the next shift"]'::jsonb, 2, '✔ Check the catheter and tubing for kinks or blockage, then assess the patient and report: A blocked catheter is common and easily corrected.

Why the other options are wrong:
✘ Remove the catheter immediately: Assess first.
✘ Increase the IV rate without assessment: Fluid changes need assessment and orders.
✘ Ignore it until the next shift: Low output may be serious.'),
('GNS 111–221 · Foundation of Nursing', 'The nurse notices a patient''s sacrum is red and does not blanch on pressure. This is', '["A burn", "A category 1 pressure ulcer", "A category 4 ulcer", "Normal skin colour"]'::jsonb, 1, '✔ A category 1 pressure ulcer: Relieve pressure immediately and reassess regularly.

Why the other options are wrong:
✘ Normal skin colour: Non-blanching redness is tissue damage.
✘ A category 4 ulcer: Category 4 exposes muscle or bone.
✘ A burn: It is pressure damage.'),
('GNS 111–221 · Foundation of Nursing', 'Restraints on a confused patient', '["Are a last resort, used only when less restrictive measures fail, with regular checks and documentation", "Need no consent or record", "Should be the first response to wandering", "Can be left on without checks"]'::jsonb, 0, '✔ Are a last resort, used only when less restrictive measures fail, with regular checks and documentation: Restraint can cause injury, distress and death.

Why the other options are wrong:
✘ Should be the first response to wandering: Alternatives such as supervision come first.
✘ Can be left on without checks: Circulation and skin must be checked often.
✘ Need no consent or record: Their use must be justified and recorded.'),
('GNS 111–221 · Foundation of Nursing', 'Documentation in nursing records should be', '["Full of abbreviations only the writer knows", "Completed at the end of the week", "Written in pencil so it can be changed", "Accurate, timely, legible, objective and signed with the date and time"]'::jsonb, 3, '✔ Accurate, timely, legible, objective and signed with the date and time: Records are legal documents.

Why the other options are wrong:
✘ Written in pencil so it can be changed: Ink is used; changes are crossed through and signed.
✘ Full of abbreviations only the writer knows: Records must be understood by others.
✘ Completed at the end of the week: Records are written at the time of care.'),
('GNS 111–221 · Foundation of Nursing', 'A correction in a paper patient record should be made by', '["Tearing out the page", "Using correction fluid", "Drawing a single line through the error, writing the correct entry, and signing and dating it", "Scribbling over it completely"]'::jsonb, 2, '✔ Drawing a single line through the error, writing the correct entry, and signing and dating it: The original remains readable.

Why the other options are wrong:
✘ Using correction fluid: This hides the original and looks like tampering.
✘ Tearing out the page: This is falsifying records.
✘ Scribbling over it completely: The original must stay legible.'),
('GNS 111–221 · Foundation of Nursing', 'The nurse''s handover report should include', '["Only the number of patients on the ward", "Personal gossip about patients", "Nothing about pending results", "Each patient''s condition, changes, treatments due, risks and outstanding tasks"]'::jsonb, 3, '✔ Each patient''s condition, changes, treatments due, risks and outstanding tasks: A structured tool such as SBAR improves safety.

Why the other options are wrong:
✘ Personal gossip about patients: This is unprofessional.
✘ Only the number of patients on the ward: Detail about each patient is needed.
✘ Nothing about pending results: Pending items must be handed over.'),
('GNS 111–221 · Foundation of Nursing', 'SBAR stands for', '["Situation, Background, Assessment, Recommendation", "Sign, Breathe, Assess, Rest", "Symptoms, Blood, Airway, Respiration", "Safety, Bed, Admission, Report"]'::jsonb, 0, '✔ Situation, Background, Assessment, Recommendation: It structures urgent communication, e.g. calling a doctor.

Why the other options are wrong:
✘ Symptoms, Blood, Airway, Respiration: These are not the letters.
✘ Safety, Bed, Admission, Report: These are not the letters.
✘ Sign, Breathe, Assess, Rest: These are not the letters.'),
('GNS 111–221 · Foundation of Nursing', 'An admission assessment should be completed', '["Only if the patient asks", "Soon after the patient arrives, covering history, observations, risks and baseline measurements", "On the day of discharge", "By the patient alone"]'::jsonb, 1, '✔ Soon after the patient arrives, covering history, observations, risks and baseline measurements: It forms the base for the care plan.

Why the other options are wrong:
✘ On the day of discharge: It is too late to guide care.
✘ Only if the patient asks: All patients need assessment.
✘ By the patient alone: The nurse carries out assessment.'),
('GNS 111–221 · Foundation of Nursing', 'Discharge planning should begin', '["After the patient has left", "On admission", "Only for elderly patients", "On the morning of discharge"]'::jsonb, 1, '✔ On admission: Early planning identifies needs such as home support and teaching in time.

Why the other options are wrong:
✘ On the morning of discharge: This is too late to arrange support.
✘ After the patient has left: This is not planning.
✘ Only for elderly patients: All patients benefit.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Koplik''s spots on the buccal mucosa are diagnostic of', '["Measles", "Chickenpox", "Mumps", "Rubella"]'::jsonb, 0, '✔ Measles: They appear before the rash; the rash spreads from behind the ears and face downwards.

Why the other options are wrong:
✘ Chickenpox: Chickenpox has vesicles in crops without Koplik''s spots.
✘ Rubella: Rubella has a mild rash and enlarged neck nodes.
✘ Mumps: Mumps swells the parotid glands.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Children with measles should receive vitamin A because it', '["Cures the virus directly", "Is a vaccine", "Reduces complications such as blindness and death", "Prevents the rash from appearing"]'::jsonb, 2, '✔ Reduces complications such as blindness and death: Two doses are given on consecutive days.

Why the other options are wrong:
✘ Cures the virus directly: It supports immunity and epithelial health; it is not antiviral.
✘ Prevents the rash from appearing: It does not stop the rash.
✘ Is a vaccine: Vitamin A is a nutrient supplement.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The main complication causing death in measles is', '["Baldness", "Arthritis", "Kidney stones", "Pneumonia"]'::jsonb, 3, '✔ Pneumonia: Diarrhoea, malnutrition and encephalitis are other serious complications.

Why the other options are wrong:
✘ Baldness: This is not a measles complication.
✘ Arthritis: This is not typical.
✘ Kidney stones: These are unrelated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Poliomyelitis spreads mainly through the', '["Faecal-oral route", "Bite of mosquitoes", "Sexual contact", "Blood transfusion"]'::jsonb, 0, '✔ Faecal-oral route: The virus multiplies in the gut and may invade the nervous system, causing flaccid paralysis.

Why the other options are wrong:
✘ Bite of mosquitoes: Polio is not vector-borne.
✘ Blood transfusion: This is not the usual route.
✘ Sexual contact: This is not the route.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Acute flaccid paralysis surveillance is carried out to detect', '["Poliomyelitis", "Leprosy", "Tetanus", "Malaria"]'::jsonb, 0, '✔ Poliomyelitis: Every case of AFP in a child under 15 is reported and investigated with stool samples.

Why the other options are wrong:
✘ Tetanus: Tetanus causes spastic, not flaccid, paralysis.
✘ Malaria: Malaria does not cause flaccid paralysis.
✘ Leprosy: Leprosy is not the target of AFP surveillance.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Cerebrospinal meningitis epidemics in northern Nigeria typically occur', '["Only in the rainy season", "In the dry season, in the \"meningitis belt\"", "Never in Nigeria", "Only in coastal areas"]'::jsonb, 1, '✔ In the dry season, in the "meningitis belt": Hot dry dusty conditions and crowding favour spread of Neisseria meningitidis.

Why the other options are wrong:
✘ Only in the rainy season: Epidemics peak in the dry season.
✘ Only in coastal areas: The belt is in the Sahel savannah.
✘ Never in Nigeria: Nigeria has repeated outbreaks.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Yellow fever is transmitted by', '["The Aedes mosquito", "Contaminated water", "The Anopheles mosquito", "The tsetse fly"]'::jsonb, 0, '✔ The Aedes mosquito: It causes fever, jaundice and bleeding; a single vaccine dose gives lifelong protection.

Why the other options are wrong:
✘ The Anopheles mosquito: Anopheles transmits malaria.
✘ The tsetse fly: This transmits sleeping sickness.
✘ Contaminated water: Yellow fever is vector-borne.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Guinea worm disease is prevented by', '["Filtering or boiling drinking water and keeping infected people out of water sources", "Wearing shoes", "Eating well-cooked pork", "Sleeping under nets"]'::jsonb, 0, '✔ Filtering or boiling drinking water and keeping infected people out of water sources: The larvae are carried by tiny water fleas (Cyclops).

Why the other options are wrong:
✘ Wearing shoes: Shoes prevent hookworm.
✘ Sleeping under nets: Nets prevent mosquito-borne diseases.
✘ Eating well-cooked pork: That prevents pork tapeworm.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Lassa fever spread in health facilities is prevented mainly by', '["Closing windows only", "Strict standard precautions, isolation of suspected cases and safe handling of body fluids", "Vaccinating everyone with BCG", "Giving every patient antimalarials"]'::jsonb, 1, '✔ Strict standard precautions, isolation of suspected cases and safe handling of body fluids: Health workers have died from unprotected contact.

Why the other options are wrong:
✘ Giving every patient antimalarials: This does not prevent Lassa.
✘ Closing windows only: Lassa spreads by contact with body fluids.
✘ Vaccinating everyone with BCG: BCG protects against TB.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Notifiable diseases are those that', '["Are not dangerous", "Only affect animals", "Must be reported to public health authorities by law", "Can be kept secret by the hospital"]'::jsonb, 2, '✔ Must be reported to public health authorities by law: Examples are cholera, Lassa fever, measles, meningitis, polio and yellow fever.

Why the other options are wrong:
✘ Are not dangerous: Notifiable diseases are often dangerous.
✘ Only affect animals: Many affect humans.
✘ Can be kept secret by the hospital: Reporting is required.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Isolation of a patient with an infectious disease is meant to', '["Avoid treating the patient", "Separate infected people during the period of communicability to prevent spread", "Restrict healthy contacts only", "Punish the patient"]'::jsonb, 1, '✔ Separate infected people during the period of communicability to prevent spread: Quarantine restricts healthy contacts who may be incubating disease.

Why the other options are wrong:
✘ Restrict healthy contacts only: That is quarantine.
✘ Punish the patient: Isolation is protective, not punitive.
✘ Avoid treating the patient: Treatment continues in isolation.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Quarantine is', '["Isolation of sick patients", "Vaccination of the whole community", "Restriction of the movement of healthy persons exposed to a disease for its longest incubation period", "Destruction of infected materials"]'::jsonb, 2, '✔ Restriction of the movement of healthy persons exposed to a disease for its longest incubation period: It differs from isolation, which applies to cases.

Why the other options are wrong:
✘ Isolation of sick patients: That is isolation.
✘ Destruction of infected materials: That is disinfection or incineration.
✘ Vaccination of the whole community: This is mass immunisation.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The incubation period is the time between', '["Recovery and discharge", "Onset of symptoms and death", "Infection and the appearance of the first symptoms", "Two epidemics"]'::jsonb, 2, '✔ Infection and the appearance of the first symptoms: It guides quarantine and contact follow-up.

Why the other options are wrong:
✘ Onset of symptoms and death: That is the duration of illness.
✘ Recovery and discharge: This is not the incubation period.
✘ Two epidemics: This is the inter-epidemic period.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Herd immunity means', '["Immunity only in the vaccinated person", "Immunity that cattle give to humans", "Indirect protection of unimmunised people when a high proportion of the community is immune", "A type of vaccine"]'::jsonb, 2, '✔ Indirect protection of unimmunised people when a high proportion of the community is immune: Transmission chains are broken.

Why the other options are wrong:
✘ Immunity that cattle give to humans: It is not about animals.
✘ Immunity only in the vaccinated person: That is individual immunity.
✘ A type of vaccine: It is a population effect.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Crude birth rate is the number of live births per', '["1000 pregnancies", "100 women of childbearing age", "100,000 live births", "1000 mid-year population in a year"]'::jsonb, 3, '✔ 1000 mid-year population in a year: It measures fertility simply.

Why the other options are wrong:
✘ 100 women of childbearing age: General fertility rate uses women aged 15–49.
✘ 100,000 live births: This is the denominator for maternal mortality.
✘ 1000 pregnancies: This is not the definition.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which deaths are counted in the perinatal mortality rate?', '["Deaths in adolescents", "Stillbirths and deaths in the first week of life", "Only deaths after one year of age", "Maternal deaths"]'::jsonb, 1, '✔ Stillbirths and deaths in the first week of life: It reflects the quality of antenatal, delivery and newborn care.

Why the other options are wrong:
✘ Only deaths after one year of age: That is outside the perinatal period.
✘ Maternal deaths: Maternal deaths are measured separately.
✘ Deaths in adolescents: Unrelated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Neonatal mortality refers to deaths of babies', '["Before 28 weeks of pregnancy", "Up to 5 years", "In the first 28 days of life", "Between 1 and 12 months"]'::jsonb, 2, '✔ In the first 28 days of life: Most neonatal deaths occur in the first week.

Why the other options are wrong:
✘ Up to 5 years: That is under-five mortality.
✘ Between 1 and 12 months: That is post-neonatal mortality.
✘ Before 28 weeks of pregnancy: These are abortions or miscarriages.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The sanitary method of refuse disposal that covers waste with earth daily is', '["Burning in the open daily", "Controlled tipping (sanitary landfill)", "Throwing into rivers", "Open dumping"]'::jsonb, 1, '✔ Controlled tipping (sanitary landfill): Covering prevents flies, rodents and smell.

Why the other options are wrong:
✘ Open dumping: Open dumps breed flies and rats.
✘ Throwing into rivers: This pollutes water.
✘ Burning in the open daily: Open burning pollutes the air.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The ventilated improved pit (VIP) latrine reduces flies and smell because', '["It is placed inside the kitchen", "It uses large amounts of water", "It has no pit", "Its vent pipe with a fly screen draws air through the pit and traps flies"]'::jsonb, 3, '✔ Its vent pipe with a fly screen draws air through the pit and traps flies: Flies are attracted up the pipe to the light and cannot escape.

Why the other options are wrong:
✘ It uses large amounts of water: It is a dry system.
✘ It has no pit: It has a pit.
✘ It is placed inside the kitchen: Latrines are kept away from kitchens.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Water is described as safe and wholesome when it is', '["Stored uncovered in the open", "Clear, whatever its source", "Free from pathogens and harmful chemicals, and acceptable in taste, colour and smell", "From any running stream"]'::jsonb, 2, '✔ Free from pathogens and harmful chemicals, and acceptable in taste, colour and smell: Clear water can still contain germs.

Why the other options are wrong:
✘ Clear, whatever its source: Clear water may still be contaminated.
✘ From any running stream: Streams are often contaminated.
✘ Stored uncovered in the open: This exposes it to contamination.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Chlorination of water supply is effective because chlorine', '["Kills all parasites'' cysts in seconds", "Removes all dissolved salts", "Kills most bacteria and leaves a residual that protects against later contamination", "Adds fluoride"]'::jsonb, 2, '✔ Kills most bacteria and leaves a residual that protects against later contamination: Turbid water should be filtered first.

Why the other options are wrong:
✘ Removes all dissolved salts: Chlorine does not desalinate.
✘ Kills all parasites'' cysts in seconds: Some cysts, such as Cryptosporidium, resist chlorine.
✘ Adds fluoride: That is fluoridation.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Mosquito breeding near homes is reduced by', '["Clearing stagnant water, covering containers and clearing blocked gutters", "Leaving old tyres outside", "Watering the compound daily to keep it damp", "Keeping water pots uncovered"]'::jsonb, 0, '✔ Clearing stagnant water, covering containers and clearing blocked gutters: Larvae develop in still water.

Why the other options are wrong:
✘ Leaving old tyres outside: Tyres collect water and breed mosquitoes.
✘ Watering the compound daily to keep it damp: This can create pools.
✘ Keeping water pots uncovered: Open pots breed mosquitoes.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Integrated Disease Surveillance and Response (IDSR) strategy aims to', '["Only count deaths in hospitals", "Replace all immunisation programmes", "Detect, report and respond quickly to priority diseases at every level", "Treat only chronic diseases"]'::jsonb, 2, '✔ Detect, report and respond quickly to priority diseases at every level: Early detection allows outbreaks to be controlled.

Why the other options are wrong:
✘ Replace all immunisation programmes: It complements them.
✘ Only count deaths in hospitals: It covers community and facility cases.
✘ Treat only chronic diseases: It focuses on priority communicable and other diseases.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The village health worker or community health extension worker (CHEW) mainly', '["Replaces the need for referral", "Performs major surgery", "Works only in teaching hospitals", "Provides basic preventive, promotive and curative care in the community, using standing orders"]'::jsonb, 3, '✔ Provides basic preventive, promotive and curative care in the community, using standing orders: They form the first contact in the PHC system.

Why the other options are wrong:
✘ Performs major surgery: That is done in hospitals.
✘ Works only in teaching hospitals: They work in communities and PHC centres.
✘ Replaces the need for referral: They refer cases beyond their scope.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A referral system in primary health care means', '["Sending all patients straight to teaching hospitals", "Asking patients to find another clinic themselves", "Refusing to see patients", "Sending patients to a higher level of care when their needs exceed the facility''s capacity, with feedback"]'::jsonb, 3, '✔ Sending patients to a higher level of care when their needs exceed the facility''s capacity, with feedback: Two-way referral links levels of care.

Why the other options are wrong:
✘ Sending all patients straight to teaching hospitals: This overloads tertiary care.
✘ Refusing to see patients: Referral still provides care.
✘ Asking patients to find another clinic themselves: Referral is organised.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Ward Development Committees in PHC exist to', '["Replace health workers", "Collect bribes", "Run tertiary hospitals", "Involve the community in planning, managing and monitoring health services"]'::jsonb, 3, '✔ Involve the community in planning, managing and monitoring health services: This applies community participation.

Why the other options are wrong:
✘ Collect bribes: This is not their role.
✘ Run tertiary hospitals: Tertiary hospitals are managed separately.
✘ Replace health workers: They support, not replace.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The commonest cause of blindness in older adults in Nigeria is', '["Trachoma", "Cataract", "Conjunctivitis", "Myopia"]'::jsonb, 1, '✔ Cataract: It is curable by surgery.

Why the other options are wrong:
✘ Trachoma: Trachoma is important but less common overall.
✘ Conjunctivitis: This rarely causes blindness.
✘ Myopia: Myopia is corrected with glasses.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The growth monitoring chart (Road to Health card) is used to', '["Track a child''s weight over time to detect faltering growth early", "Replace immunisation records only", "Show the mother''s blood pressure", "Record the child''s school grades"]'::jsonb, 0, '✔ Track a child''s weight over time to detect faltering growth early: A flat or falling line is a warning sign.

Why the other options are wrong:
✘ Record the child''s school grades: It is a health record.
✘ Replace immunisation records only: It includes immunisation but its key role is growth.
✘ Show the mother''s blood pressure: It is the child''s chart.'),
('GNS 123–313 · Primary Health Care & Community Health', 'GOBI-FFF was a UNICEF strategy for child survival. G stands for', '["Growth monitoring", "Gonorrhoea treatment", "Glucose", "Germs"]'::jsonb, 0, '✔ Growth monitoring: O is oral rehydration, B breastfeeding, I immunisation, F family planning, female education and food supplementation.

Why the other options are wrong:
✘ Germs: This is not part of the acronym.
✘ Glucose: This is not part of the acronym.
✘ Gonorrhoea treatment: This is not part of the acronym.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Millennium Development Goals were followed in 2015 by the', '["Alma-Ata Declaration", "Health for All 2000", "Sustainable Development Goals (SDGs)", "Bamako Initiative"]'::jsonb, 2, '✔ Sustainable Development Goals (SDGs): SDG 3 is to ensure healthy lives and promote well-being for all at all ages.

Why the other options are wrong:
✘ Alma-Ata Declaration: That was 1978.
✘ Bamako Initiative: That was 1987.
✘ Health for All 2000: This was the older target.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Occupational lung disease from inhaling silica dust is', '["Silicosis", "Farmer''s lung", "Byssinosis", "Asbestosis"]'::jsonb, 0, '✔ Silicosis: It affects miners and quarry workers; prevention is dust control and masks.

Why the other options are wrong:
✘ Asbestosis: This is caused by asbestos fibres.
✘ Byssinosis: This is caused by cotton dust.
✘ Farmer''s lung: This is caused by mouldy hay.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Noise-induced hearing loss in a factory is prevented best by', '["Engineering controls to reduce noise and wearing ear protection", "Working longer hours", "Giving workers vitamin A", "Increasing the noise to get used to it"]'::jsonb, 0, '✔ Engineering controls to reduce noise and wearing ear protection: Hearing tests detect early damage.

Why the other options are wrong:
✘ Increasing the noise to get used to it: Damage accumulates.
✘ Giving workers vitamin A: This does not prevent hearing loss.
✘ Working longer hours: Longer exposure increases damage.'),
('Midwifery · Antenatal Care', 'Naegele''s rule calculates the expected date of delivery by', '["Adding 40 weeks to the date of the first antenatal visit", "Adding 9 months and 7 days to the first day of the last normal menstrual period", "Subtracting 7 days from the date of conception", "Adding 9 months to the last day of the period"]'::jsonb, 1, '✔ Adding 9 months and 7 days to the first day of the last normal menstrual period: It assumes a 28-day cycle; an early ultrasound is more accurate.

Why the other options are wrong:
✘ Adding 9 months to the last day of the period: The first day is used, plus 7 days.
✘ Subtracting 7 days from the date of conception: Conception date is usually unknown.
✘ Adding 40 weeks to the date of the first antenatal visit: The LMP, not the visit, is used.'),
('Midwifery · Antenatal Care', 'A woman''s LMP began on 10 March. Her expected date of delivery is about', '["3 December", "17 January", "17 December", "10 December"]'::jsonb, 2, '✔ 17 December: Add 7 days (17 March) and 9 months (17 December).

Why the other options are wrong:
✘ 10 December: This forgets the 7 days.
✘ 3 December: This subtracts instead of adding days.
✘ 17 January: This adds 10 months.'),
('Midwifery · Antenatal Care', 'At 20 weeks of pregnancy the fundus is usually at the level of', '["The xiphisternum", "Halfway between the symphysis and umbilicus", "The symphysis pubis", "The umbilicus"]'::jsonb, 3, '✔ The umbilicus: At 12 weeks it is just above the symphysis; at 36 weeks near the xiphisternum.

Why the other options are wrong:
✘ The xiphisternum: This is reached at about 36 weeks.
✘ The symphysis pubis: This is about 12 weeks.
✘ Halfway between the symphysis and umbilicus: This is about 16 weeks.'),
('Midwifery · Antenatal Care', 'Quickening (first fetal movements felt by the mother) usually occurs at about', '["36 weeks", "18–20 weeks in a first pregnancy and 16–18 weeks in later pregnancies", "12 weeks in all women", "6 weeks"]'::jsonb, 1, '✔ 18–20 weeks in a first pregnancy and 16–18 weeks in later pregnancies: Multigravidae recognise movements earlier.

Why the other options are wrong:
✘ 6 weeks: The fetus is too small to be felt.
✘ 36 weeks: Movements are felt much earlier.
✘ 12 weeks in all women: This is too early for most.'),
('Midwifery · Antenatal Care', 'A positive sign of pregnancy is', '["A positive urine hCG test", "Amenorrhoea", "Hearing the fetal heart or seeing the fetus on ultrasound", "Morning sickness"]'::jsonb, 2, '✔ Hearing the fetal heart or seeing the fetus on ultrasound: Positive signs can only come from the fetus.

Why the other options are wrong:
✘ Amenorrhoea: This is a presumptive sign with other causes.
✘ Morning sickness: This is a presumptive sign.
✘ A positive urine hCG test: This is a probable sign; other conditions can raise hCG.'),
('Midwifery · Antenatal Care', 'Chadwick''s sign is', '["Bluish discoloration of the vagina and cervix in early pregnancy", "Softening of the lower uterine segment", "Fetal heart sounds", "Softening of the cervix"]'::jsonb, 0, '✔ Bluish discoloration of the vagina and cervix in early pregnancy: It is due to increased blood supply; it is a probable sign.

Why the other options are wrong:
✘ Softening of the lower uterine segment: That is Hegar''s sign.
✘ Softening of the cervix: That is Goodell''s sign.
✘ Fetal heart sounds: These are a positive sign.'),
('Midwifery · Antenatal Care', 'The WHO 2016 model recommends a minimum of', '["Eight antenatal contacts", "Four contacts only", "One antenatal visit", "Twenty contacts"]'::jsonb, 0, '✔ Eight antenatal contacts: The first contact should be in the first 12 weeks.

Why the other options are wrong:
✘ One antenatal visit: This is inadequate.
✘ Four contacts only: Four was the older focused ANC model.
✘ Twenty contacts: This is more than the minimum recommended.'),
('Midwifery · Antenatal Care', 'Routine antenatal blood tests at booking include', '["Haemoglobin, blood group and Rhesus, HIV, syphilis and hepatitis B screening", "Troponin and amylase", "Liver biopsy", "Bone marrow biopsy"]'::jsonb, 0, '✔ Haemoglobin, blood group and Rhesus, HIV, syphilis and hepatitis B screening: Results guide treatment to protect mother and baby.

Why the other options are wrong:
✘ Troponin and amylase: These are not routine in pregnancy.
✘ Bone marrow biopsy: This is not a screening test.
✘ Liver biopsy: This is invasive and not routine.'),
('Midwifery · Antenatal Care', 'A Rhesus-negative mother with a Rhesus-positive partner should receive', '["Nothing at any time", "Anti-D immunoglobulin as per protocol (e.g. at 28 weeks and after delivery of a Rh-positive baby)", "Anti-D only to the baby", "Rh-positive blood transfusion"]'::jsonb, 1, '✔ Anti-D immunoglobulin as per protocol (e.g. at 28 weeks and after delivery of a Rh-positive baby): It prevents her forming antibodies that would harm future babies.

Why the other options are wrong:
✘ Nothing at any time: Sensitisation could cause haemolytic disease in later pregnancies.
✘ Rh-positive blood transfusion: This would sensitise her.
✘ Anti-D only to the baby: Anti-D is given to the mother.'),
('Midwifery · Antenatal Care', 'Tetanus-diphtheria (Td) vaccine in pregnancy protects the newborn against', '["Neonatal tetanus", "Malaria", "Hepatitis A", "Measles"]'::jsonb, 0, '✔ Neonatal tetanus: Maternal antibodies cross the placenta; clean cord care also prevents it.

Why the other options are wrong:
✘ Measles: Measles vaccine is given to the child at 9 months.
✘ Malaria: There is no vaccine given in pregnancy for this.
✘ Hepatitis A: Unrelated.'),
('Midwifery · Antenatal Care', 'Iron and folic acid supplements are given in pregnancy mainly to prevent', '["Twins", "Hypertension", "Gestational diabetes", "Anaemia and neural tube defects"]'::jsonb, 3, '✔ Anaemia and neural tube defects: Iron demand rises sharply in pregnancy.

Why the other options are wrong:
✘ Hypertension: They do not prevent hypertension.
✘ Gestational diabetes: They do not prevent diabetes.
✘ Twins: Supplements do not affect twinning.'),
('Midwifery · Antenatal Care', 'Pre-eclampsia is diagnosed by', '["Oedema of the ankles alone", "Glucose in the urine", "High blood pressure before pregnancy", "New hypertension (140/90 or more) after 20 weeks with proteinuria or other organ involvement"]'::jsonb, 3, '✔ New hypertension (140/90 or more) after 20 weeks with proteinuria or other organ involvement: Oedema alone is no longer required for diagnosis.

Why the other options are wrong:
✘ Oedema of the ankles alone: Ankle oedema is common in normal pregnancy.
✘ High blood pressure before pregnancy: This is chronic hypertension.
✘ Glucose in the urine: Glycosuria suggests diabetes or lowered renal threshold.'),
('Midwifery · Antenatal Care', 'Warning symptoms of severe pre-eclampsia include', '["Mild backache only", "Frequent fetal movements", "Severe headache, visual disturbance, epigastric pain and vomiting", "Increased appetite"]'::jsonb, 2, '✔ Severe headache, visual disturbance, epigastric pain and vomiting: These suggest imminent eclampsia or HELLP syndrome.

Why the other options are wrong:
✘ Mild backache only: This is common in pregnancy.
✘ Increased appetite: Unrelated.
✘ Frequent fetal movements: These are reassuring.'),
('Midwifery · Antenatal Care', 'Gestational diabetes is most often screened for at', '["Never", "6 weeks in all women", "24–28 weeks with an oral glucose tolerance test, or earlier if at high risk", "After delivery only"]'::jsonb, 2, '✔ 24–28 weeks with an oral glucose tolerance test, or earlier if at high risk: Insulin resistance rises in the second half of pregnancy.

Why the other options are wrong:
✘ 6 weeks in all women: Screening is usually later unless risk factors exist.
✘ After delivery only: Screening aims to treat during pregnancy.
✘ Never: Screening reduces complications.'),
('Midwifery · Antenatal Care', 'The main risk to the baby of poorly controlled maternal diabetes is', '["Neonatal jaundice is impossible", "Macrosomia, shoulder dystocia and neonatal hypoglycaemia", "Neonatal hyperglycaemia", "Low birth weight in all cases"]'::jsonb, 1, '✔ Macrosomia, shoulder dystocia and neonatal hypoglycaemia: Maternal glucose crosses the placenta, so the fetus makes extra insulin.

Why the other options are wrong:
✘ Low birth weight in all cases: Macrosomia is more typical, though vascular disease can restrict growth.
✘ Neonatal hyperglycaemia: The baby is at risk of hypoglycaemia after birth.
✘ Neonatal jaundice is impossible: Jaundice is more common.'),
('Midwifery · Antenatal Care', 'Placenta praevia typically presents with', '["No bleeding ever", "Bleeding only in the first trimester", "Painless, recurrent, bright red vaginal bleeding in later pregnancy", "Painful bleeding with a hard tender uterus"]'::jsonb, 2, '✔ Painless, recurrent, bright red vaginal bleeding in later pregnancy: The uterus is soft and non-tender.

Why the other options are wrong:
✘ Painful bleeding with a hard tender uterus: This suggests abruption.
✘ Bleeding only in the first trimester: Praevia bleeding usually occurs after 28 weeks.
✘ No bleeding ever: Bleeding is the classic sign.'),
('Midwifery · Antenatal Care', 'Which presentation is typical of placental abruption?', '["No pain with excessive fetal movement", "Abdominal pain, a tense tender \"woody\" uterus and bleeding that may be concealed", "Painless bright red bleeding with a soft uterus", "Itching of the palms"]'::jsonb, 1, '✔ Abdominal pain, a tense tender "woody" uterus and bleeding that may be concealed: Shock may be out of proportion to visible blood.

Why the other options are wrong:
✘ Painless bright red bleeding with a soft uterus: This suggests placenta praevia.
✘ No pain with excessive fetal movement: This is not abruption.
✘ Itching of the palms: This suggests cholestasis of pregnancy.'),
('Midwifery · Antenatal Care', 'Hyperemesis gravidarum differs from ordinary morning sickness by', '["Increased appetite", "Severe vomiting with dehydration, weight loss and ketosis", "Mild nausea in the first trimester only", "Vomiting that stops by 8 weeks without weight loss"]'::jsonb, 1, '✔ Severe vomiting with dehydration, weight loss and ketosis: It may need admission and IV fluids.

Why the other options are wrong:
✘ Mild nausea in the first trimester only: That is normal morning sickness.
✘ Vomiting that stops by 8 weeks without weight loss: This is normal.
✘ Increased appetite: This is not a feature.'),
('Midwifery · Antenatal Care', 'An ectopic pregnancy most commonly implants in the', '["Fallopian tube (ampulla)", "Ovary", "Fundus of the uterus", "Cervix"]'::jsonb, 0, '✔ Fallopian tube (ampulla): Rupture causes acute abdominal pain and internal bleeding.

Why the other options are wrong:
✘ Ovary: Ovarian ectopic pregnancy is rare.
✘ Cervix: Cervical ectopic pregnancy is rare.
✘ Fundus of the uterus: This is normal implantation.'),
('Midwifery · Antenatal Care', 'A woman at 7 weeks with sudden lower abdominal pain, shoulder-tip pain, fainting and light bleeding most likely has', '["A ruptured ectopic pregnancy", "Normal pregnancy", "Threatened miscarriage", "Urinary tract infection"]'::jsonb, 0, '✔ A ruptured ectopic pregnancy: Shoulder-tip pain comes from blood irritating the diaphragm; this is a surgical emergency.

Why the other options are wrong:
✘ Threatened miscarriage: This has light bleeding without shock.
✘ Normal pregnancy: These signs are abnormal.
✘ Urinary tract infection: UTI does not cause shock.'),
('Midwifery · Antenatal Care', 'A threatened abortion is characterised by', '["Complete passage of all products", "Slight bleeding with a closed cervix and a viable pregnancy", "An open cervix with products passing", "Fever and offensive discharge"]'::jsonb, 1, '✔ Slight bleeding with a closed cervix and a viable pregnancy: Many continue to term.

Why the other options are wrong:
✘ An open cervix with products passing: This is inevitable or incomplete abortion.
✘ Complete passage of all products: This is complete abortion.
✘ Fever and offensive discharge: This suggests septic abortion.'),
('Midwifery · Antenatal Care', 'Cervical incompetence typically causes', '["Ectopic pregnancy", "Painless dilatation and second-trimester miscarriage", "First-trimester vomiting", "Painful contractions at term only"]'::jsonb, 1, '✔ Painless dilatation and second-trimester miscarriage: A cervical cerclage (stitch) may be offered.

Why the other options are wrong:
✘ First-trimester vomiting: Unrelated.
✘ Painful contractions at term only: This is normal labour.
✘ Ectopic pregnancy: Unrelated.'),
('Midwifery · Labour & Delivery', 'True labour differs from false labour because in true labour', '["Contractions stop with rest", "Pain is felt only in the lower abdomen and eases on walking", "The cervix remains closed", "Contractions become regular, stronger and closer, and the cervix dilates"]'::jsonb, 3, '✔ Contractions become regular, stronger and closer, and the cervix dilates: False labour contractions are irregular and do not dilate the cervix.

Why the other options are wrong:
✘ Contractions stop with rest: This suggests false labour.
✘ Pain is felt only in the lower abdomen and eases on walking: This suggests false labour.
✘ The cervix remains closed: The cervix dilates in true labour.'),
('Midwifery · Labour & Delivery', 'The "show" in early labour is', '["A blood-stained mucus discharge from the cervix", "Rupture of the membranes", "Passage of meconium", "Heavy fresh bleeding"]'::jsonb, 0, '✔ A blood-stained mucus discharge from the cervix: The operculum (mucus plug) comes away as the cervix effaces.

Why the other options are wrong:
✘ Rupture of the membranes: That is a gush of liquor.
✘ Heavy fresh bleeding: This is abnormal and must be reported.
✘ Passage of meconium: This comes from the fetus.'),
('Midwifery · Labour & Delivery', 'The second stage of labour begins at', '["Delivery of the placenta", "Full dilatation of the cervix and ends with the birth of the baby", "The onset of regular contractions", "Rupture of membranes"]'::jsonb, 1, '✔ Full dilatation of the cervix and ends with the birth of the baby: The third stage ends with delivery of the placenta and membranes.

Why the other options are wrong:
✘ The onset of regular contractions: That is the first stage.
✘ Delivery of the placenta: That ends the third stage.
✘ Rupture of membranes: Membranes can rupture at any stage.'),
('Midwifery · Labour & Delivery', 'The normal fetal heart rate in labour is', '["180–200", "60–80", "110–160 beats per minute", "40–60"]'::jsonb, 2, '✔ 110–160 beats per minute: Persistent rates outside this range suggest fetal compromise.

Why the other options are wrong:
✘ 60–80: This is fetal bradycardia.
✘ 180–200: This is fetal tachycardia.
✘ 40–60: This is severe bradycardia.'),
('Midwifery · Labour & Delivery', 'Thick green meconium-stained liquor in labour suggests', '["Maternal infection only", "Imminent twins", "Normal liquor", "Possible fetal distress"]'::jsonb, 3, '✔ Possible fetal distress: Monitor the fetal heart closely and prepare for neonatal resuscitation.

Why the other options are wrong:
✘ Normal liquor: Normal liquor is clear or straw-coloured.
✘ Maternal infection only: Meconium comes from the fetus.
✘ Imminent twins: Meconium does not suggest twins.'),
('Midwifery · Labour & Delivery', 'During the third stage, which signs show that the placenta has separated?', '["The uterus becoming soft and boggy", "Severe continuous pain", "Shortening of the cord", "Lengthening of the cord, a small gush of blood, and the uterus rising and becoming firm and globular"]'::jsonb, 3, '✔ Lengthening of the cord, a small gush of blood, and the uterus rising and becoming firm and globular: Controlled cord traction is then applied.

Why the other options are wrong:
✘ The uterus becoming soft and boggy: This suggests atony.
✘ Shortening of the cord: The cord lengthens.
✘ Severe continuous pain: This is not normal separation.'),
('Midwifery · Labour & Delivery', 'After delivery, the placenta is examined to check that', '["Its colour matches the mother''s eyes", "It weighs the same as the baby", "Cotyledons and membranes are complete", "The baby''s sex"]'::jsonb, 2, '✔ Cotyledons and membranes are complete: Retained pieces cause PPH and infection.

Why the other options are wrong:
✘ The baby''s sex: The baby is examined separately.
✘ Its colour matches the mother''s eyes: Unrelated.
✘ It weighs the same as the baby: The placenta weighs about one-sixth of the baby.'),
('Midwifery · Labour & Delivery', 'An episiotomy is cut', '["Routinely for every birth", "Before the cervix is fully dilated", "Mediolaterally, from the midline of the fourchette at about 60° towards the side, during a contraction as the head stretches the perineum", "Straight backwards into the anus"]'::jsonb, 2, '✔ Mediolaterally, from the midline of the fourchette at about 60° towards the side, during a contraction as the head stretches the perineum: Mediolateral cuts reduce extension into the anal sphincter.

Why the other options are wrong:
✘ Straight backwards into the anus: This risks a sphincter injury.
✘ Routinely for every birth: Episiotomy is selective, not routine.
✘ Before the cervix is fully dilated: It is done at crowning.'),
('Midwifery · Labour & Delivery', 'Which structure is torn in a third-degree perineal tear?', '["Anal sphincter", "Cervix only", "Perineal muscles but not the sphincter", "Skin only"]'::jsonb, 0, '✔ Anal sphincter: Fourth degree also involves the anal mucosa; both need repair by a skilled operator.

Why the other options are wrong:
✘ Skin only: That is first degree.
✘ Perineal muscles but not the sphincter: That is second degree.
✘ Cervix only: That is a cervical tear.'),
('Midwifery · Labour & Delivery', 'Cord prolapse is managed first by', '["Pushing the cord back into the uterus forcefully", "Waiting for the cord to return by itself", "Calling for help, relieving pressure on the cord by pushing the presenting part up or positioning (knee-chest), and urgent delivery", "Asking the mother to push hard at 6 cm"]'::jsonb, 2, '✔ Calling for help, relieving pressure on the cord by pushing the presenting part up or positioning (knee-chest), and urgent delivery: Avoid handling the cord to prevent spasm.

Why the other options are wrong:
✘ Pushing the cord back into the uterus forcefully: This causes spasm and is not recommended.
✘ Asking the mother to push hard at 6 cm: Delivery must be expedited safely, usually by caesarean.
✘ Waiting for the cord to return by itself: This risks fetal death.'),
('Midwifery · Labour & Delivery', 'Shoulder dystocia is first managed by the', '["Pulling hard on the baby''s head", "Fundal pressure", "McRoberts manoeuvre with suprapubic pressure", "Waiting 30 minutes"]'::jsonb, 2, '✔ McRoberts manoeuvre with suprapubic pressure: Flexing the mother''s thighs onto her abdomen widens the pelvic outlet.

Why the other options are wrong:
✘ Fundal pressure: Fundal pressure worsens impaction.
✘ Pulling hard on the baby''s head: This causes brachial plexus injury.
✘ Waiting 30 minutes: Delay causes hypoxia.'),
('Midwifery · Labour & Delivery', 'The partograph''s action line is drawn', '["Only after delivery", "At the bottom of the chart", "4 hours to the right of the alert line", "On the alert line itself"]'::jsonb, 2, '✔ 4 hours to the right of the alert line: Crossing it calls for action such as augmentation or caesarean section.

Why the other options are wrong:
✘ On the alert line itself: It is parallel to it, 4 hours later.
✘ At the bottom of the chart: It is part of the cervicograph.
✘ Only after delivery: It is used during labour.'),
('Midwifery · Complications of Pregnancy', 'Which statement correctly defines eclampsia?', '["Fainting in early pregnancy", "Fits due to epilepsy", "High blood pressure without fits", "Generalised convulsions in a woman with pre-eclampsia, not due to another cause"]'::jsonb, 3, '✔ Generalised convulsions in a woman with pre-eclampsia, not due to another cause: It can occur before, during or after labour.

Why the other options are wrong:
✘ High blood pressure without fits: That is pre-eclampsia or hypertension.
✘ Fainting in early pregnancy: This is not eclampsia.
✘ Fits due to epilepsy: Known epilepsy is a different cause.'),
('Midwifery · Complications of Pregnancy', 'The first action for a woman having an eclamptic fit is to', '["Perform an immediate VE", "Call for help, protect her from injury, keep the airway clear and turn her on her left side, then give magnesium sulphate", "Put a spoon between her teeth", "Give oral fluids"]'::jsonb, 1, '✔ Call for help, protect her from injury, keep the airway clear and turn her on her left side, then give magnesium sulphate: Do not leave her alone.

Why the other options are wrong:
✘ Put a spoon between her teeth: This causes injury.
✘ Give oral fluids: She cannot swallow safely.
✘ Perform an immediate VE: Stabilisation comes first.'),
('Midwifery · Complications of Pregnancy', 'HELLP syndrome includes', '["High blood glucose, Low pressure and Pain", "Headache, Eye pain, Leg cramps and Pallor", "Haemolysis, Elevated Liver enzymes and Low Platelets", "Hypertension and Low Lactation"]'::jsonb, 2, '✔ Haemolysis, Elevated Liver enzymes and Low Platelets: It is a severe form of pre-eclampsia with right upper quadrant pain.

Why the other options are wrong:
✘ High blood glucose, Low pressure and Pain: These are not the components.
✘ Headache, Eye pain, Leg cramps and Pallor: These are not the components.
✘ Hypertension and Low Lactation: Unrelated.'),
('Midwifery · Complications of Pregnancy', 'Puerperal sepsis is infection of the genital tract occurring', '["During the first trimester only", "Between rupture of membranes or labour and 42 days after birth", "Only before pregnancy", "Only after caesarean, never after vaginal birth"]'::jsonb, 1, '✔ Between rupture of membranes or labour and 42 days after birth: Signs include fever, offensive lochia and a tender uterus.

Why the other options are wrong:
✘ Only before pregnancy: It is a postpartum condition.
✘ During the first trimester only: Infection in early pregnancy is different.
✘ Only after caesarean, never after vaginal birth: It can follow any birth.'),
('Midwifery · Complications of Pregnancy', 'Obstructed labour may cause', '["Uterine rupture, fistula, sepsis and fetal death", "Improved fetal oxygenation", "Faster delivery", "Lower blood pressure in every case"]'::jsonb, 0, '✔ Uterine rupture, fistula, sepsis and fetal death: Early recognition with a partograph prevents it.

Why the other options are wrong:
✘ Faster delivery: Obstruction prevents delivery.
✘ Lower blood pressure in every case: Not a defining feature.
✘ Improved fetal oxygenation: Fetal hypoxia occurs.'),
('Midwifery · Complications of Pregnancy', 'A vesicovaginal fistula after prolonged obstructed labour causes', '["Painful periods only", "Continuous leakage of urine from the vagina", "Inability to breastfeed", "Leakage of faeces only"]'::jsonb, 1, '✔ Continuous leakage of urine from the vagina: Pressure necrosis creates a hole between bladder and vagina; surgery repairs it.

Why the other options are wrong:
✘ Leakage of faeces only: That is a rectovaginal fistula.
✘ Inability to breastfeed: Unrelated.
✘ Painful periods only: Unrelated.'),
('Midwifery · Complications of Pregnancy', 'Polyhydramnios means', '["Too little amniotic fluid", "Blood in the liquor", "Normal fluid volume", "Excess amniotic fluid (more than about 2 litres)"]'::jsonb, 3, '✔ Excess amniotic fluid (more than about 2 litres): It is linked to diabetes, twins and fetal anomalies such as oesophageal atresia.

Why the other options are wrong:
✘ Too little amniotic fluid: That is oligohydramnios.
✘ Blood in the liquor: This is blood-stained liquor.
✘ Normal fluid volume: It is abnormal.'),
('Midwifery · Complications of Pregnancy', 'Oligohydramnios is associated with', '["Oesophageal atresia", "Fetal renal agenesis, growth restriction and prolonged pregnancy", "Maternal diabetes as the main cause", "Twin pregnancy in all cases"]'::jsonb, 1, '✔ Fetal renal agenesis, growth restriction and prolonged pregnancy: The fetus produces much of the liquor as urine.

Why the other options are wrong:
✘ Maternal diabetes as the main cause: Diabetes causes polyhydramnios.
✘ Oesophageal atresia: This causes polyhydramnios.
✘ Twin pregnancy in all cases: Twins more often cause polyhydramnios.'),
('GNS 110–220 · Anatomy & Physiology', 'The longest bone in the human body is the', '["Femur", "Tibia", "Fibula", "Humerus"]'::jsonb, 0, '✔ Femur: It runs from the hip to the knee.

Why the other options are wrong:
✘ Tibia: The tibia is the main bone of the lower leg, shorter than the femur.
✘ Humerus: This is the upper arm bone.
✘ Fibula: This is the thin lateral bone of the leg.'),
('GNS 110–220 · Anatomy & Physiology', 'The number of bones in the adult human skeleton is', '["206", "106", "156", "300"]'::jsonb, 0, '✔ 206: A newborn has about 270–300, many of which fuse with growth.

Why the other options are wrong:
✘ 106: This is too few.
✘ 300: This is closer to a newborn''s count.
✘ 156: This is incorrect.'),
('GNS 110–220 · Anatomy & Physiology', 'The number of pairs of ribs is', '["14", "24 pairs", "12", "10"]'::jsonb, 2, '✔ 12: Seven true pairs, three false pairs and two floating pairs.

Why the other options are wrong:
✘ 10: This is too few.
✘ 14: This is too many.
✘ 24 pairs: There are 24 ribs, which is 12 pairs.'),
('GNS 110–220 · Anatomy & Physiology', 'The vertebral column has how many cervical vertebrae?', '["7", "12", "5", "4"]'::jsonb, 0, '✔ 7: There are 7 cervical, 12 thoracic, 5 lumbar, 5 fused sacral and about 4 coccygeal.

Why the other options are wrong:
✘ 12: This is the thoracic count.
✘ 5: This is the lumbar count.
✘ 4: This is roughly the coccygeal count.'),
('GNS 110–220 · Anatomy & Physiology', 'The joint between the atlas and axis that allows rotation of the head is a', '["Fibrous joint", "Hinge joint", "Pivot joint", "Ball-and-socket joint"]'::jsonb, 2, '✔ Pivot joint: The dens of the axis acts as a pivot for the atlas.

Why the other options are wrong:
✘ Hinge joint: Hinge joints such as the elbow allow flexion and extension.
✘ Ball-and-socket joint: The hip and shoulder are ball-and-socket.
✘ Fibrous joint: Fibrous joints such as skull sutures are immovable.'),
('GNS 110–220 · Anatomy & Physiology', 'The knee is an example of a', '["Ball-and-socket joint", "Cartilaginous joint", "Hinge (synovial) joint", "Saddle joint"]'::jsonb, 2, '✔ Hinge (synovial) joint: It mainly allows flexion and extension.

Why the other options are wrong:
✘ Ball-and-socket joint: That is the hip.
✘ Saddle joint: That is the thumb''s carpometacarpal joint.
✘ Cartilaginous joint: The pubic symphysis is cartilaginous.'),
('GNS 110–220 · Anatomy & Physiology', 'Tendons connect', '["Nerve to muscle", "Muscle to bone", "Bone to bone", "Skin to bone"]'::jsonb, 1, '✔ Muscle to bone: Ligaments connect bone to bone.

Why the other options are wrong:
✘ Bone to bone: That is a ligament.
✘ Nerve to muscle: That is a neuromuscular junction.
✘ Skin to bone: Not a tendon''s function.'),
('GNS 110–220 · Anatomy & Physiology', 'The muscle that is the main muscle of respiration is the', '["Gluteus maximus", "Deltoid", "Biceps", "Diaphragm"]'::jsonb, 3, '✔ Diaphragm: It contracts and flattens to draw air into the lungs; it is supplied by the phrenic nerve.

Why the other options are wrong:
✘ Biceps: This flexes the elbow.
✘ Deltoid: This abducts the arm.
✘ Gluteus maximus: This extends the hip.'),
('GNS 110–220 · Anatomy & Physiology', 'Cardiac muscle is described as', '["Smooth and voluntary", "Striated, involuntary and branched with intercalated discs", "Striated and voluntary", "Non-contractile"]'::jsonb, 1, '✔ Striated, involuntary and branched with intercalated discs: The discs allow the heart to contract as one unit.

Why the other options are wrong:
✘ Smooth and voluntary: Smooth muscle is involuntary; cardiac muscle is striated.
✘ Striated and voluntary: That is skeletal muscle.
✘ Non-contractile: Cardiac muscle contracts continually.'),
('GNS 110–220 · Anatomy & Physiology', 'The pacemaker of the heart is the', '["Bundle of His", "Atrioventricular node", "Sinoatrial (SA) node", "Purkinje fibres"]'::jsonb, 2, '✔ Sinoatrial (SA) node: It is in the right atrium and sets the normal rate.

Why the other options are wrong:
✘ Atrioventricular node: The AV node delays the impulse before the ventricles.
✘ Bundle of His: This conducts impulses to the ventricles.
✘ Purkinje fibres: These spread the impulse through the ventricles.'),
('GNS 110–220 · Anatomy & Physiology', 'Oxygenated blood returns from the lungs to the heart through the', '["Pulmonary veins into the left atrium", "Aorta", "Superior vena cava", "Pulmonary arteries"]'::jsonb, 0, '✔ Pulmonary veins into the left atrium: They are the only veins carrying oxygenated blood in adults.

Why the other options are wrong:
✘ Pulmonary arteries: These carry deoxygenated blood to the lungs.
✘ Superior vena cava: This brings deoxygenated blood from the upper body.
✘ Aorta: The aorta carries blood out to the body.'),
('GNS 110–220 · Anatomy & Physiology', 'The valve between the left atrium and left ventricle is the', '["Mitral (bicuspid) valve", "Pulmonary valve", "Tricuspid valve", "Aortic valve"]'::jsonb, 0, '✔ Mitral (bicuspid) valve: The tricuspid valve lies on the right side.

Why the other options are wrong:
✘ Tricuspid valve: This is between the right atrium and ventricle.
✘ Aortic valve: This is between the left ventricle and aorta.
✘ Pulmonary valve: This is between the right ventricle and pulmonary artery.'),
('GNS 110–220 · Anatomy & Physiology', 'Which formula gives cardiac output?', '["Blood pressure × heart rate", "Respiratory rate × tidal volume", "Stroke volume ÷ heart rate", "Heart rate × stroke volume"]'::jsonb, 3, '✔ Heart rate × stroke volume: At rest about 70 × 70 ml ≈ 5 litres per minute.

Why the other options are wrong:
✘ Blood pressure × heart rate: This is not cardiac output.
✘ Stroke volume ÷ heart rate: This is incorrect.
✘ Respiratory rate × tidal volume: That is minute ventilation.'),
('GNS 110–220 · Anatomy & Physiology', 'The vessels in which exchange of gases and nutrients with tissues occurs are the', '["Capillaries", "Arteries", "Veins", "Arterioles"]'::jsonb, 0, '✔ Capillaries: Their walls are one cell thick.

Why the other options are wrong:
✘ Arteries: Arteries have thick walls and carry blood away from the heart.
✘ Veins: Veins return blood to the heart.
✘ Arterioles: These regulate flow into capillaries.'),
('GNS 110–220 · Anatomy & Physiology', 'The red blood cells of a healthy adult live for about', '["7 days", "120 days", "1 year", "12 days"]'::jsonb, 1, '✔ 120 days: They are then removed by the spleen and liver.

Why the other options are wrong:
✘ 12 days: This is far too short.
✘ 1 year: This is too long.
✘ 7 days: This is roughly a platelet''s lifespan.'),
('GNS 110–220 · Anatomy & Physiology', 'Erythropoietin, which stimulates red cell production, is produced mainly by the', '["Pancreas", "Kidneys", "Liver", "Spleen"]'::jsonb, 1, '✔ Kidneys: Low oxygen levels trigger its release.

Why the other options are wrong:
✘ Liver: The fetal liver makes some, but the adult kidney is the main source.
✘ Spleen: The spleen removes old cells.
✘ Pancreas: This makes insulin and enzymes.'),
('GNS 110–220 · Anatomy & Physiology', 'Platelets are mainly involved in', '["Blood clotting", "Carrying oxygen", "Carrying carbon dioxide only", "Fighting infection by producing antibodies"]'::jsonb, 0, '✔ Blood clotting: They form a plug at the injured vessel and support coagulation.

Why the other options are wrong:
✘ Carrying oxygen: That is red cells.
✘ Fighting infection by producing antibodies: That is B lymphocytes.
✘ Carrying carbon dioxide only: Red cells and plasma carry CO2.'),
('GNS 110–220 · Anatomy & Physiology', 'The white cells that increase most in acute bacterial infection are', '["Lymphocytes", "Eosinophils", "Basophils", "Neutrophils"]'::jsonb, 3, '✔ Neutrophils: They are the main phagocytes in acute infection.

Why the other options are wrong:
✘ Eosinophils: These rise in allergy and parasitic infection.
✘ Lymphocytes: These rise mainly in viral infection.
✘ Basophils: These are involved in allergic reactions.'),
('GNS 110–220 · Anatomy & Physiology', 'Gas exchange in the lungs takes place in the', '["Alveoli", "Pleura", "Trachea", "Bronchi"]'::jsonb, 0, '✔ Alveoli: Their thin walls lie against capillaries.

Why the other options are wrong:
✘ Trachea: The trachea conducts air.
✘ Bronchi: Bronchi conduct air.
✘ Pleura: The pleura covers the lungs.'),
('GNS 110–220 · Anatomy & Physiology', 'Surfactant in the lungs', '["Kills bacteria in the alveoli", "Carries oxygen in the blood", "Increases surface tension", "Reduces surface tension and stops the alveoli collapsing"]'::jsonb, 3, '✔ Reduces surface tension and stops the alveoli collapsing: Preterm babies lacking it develop respiratory distress syndrome.

Why the other options are wrong:
✘ Increases surface tension: It does the opposite.
✘ Carries oxygen in the blood: That is haemoglobin.
✘ Kills bacteria in the alveoli: This is done by macrophages.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal tidal volume of an adult at rest is about', '["500 ml", "50 ml", "5 litres", "2 litres"]'::jsonb, 0, '✔ 500 ml: This is the air moved in or out with each quiet breath.

Why the other options are wrong:
✘ 50 ml: This is too small.
✘ 5 litres: This is close to total lung capacity.
✘ 2 litres: This is too large for a quiet breath.'),
('GNS 110–220 · Anatomy & Physiology', 'The respiratory centre that controls breathing is in the', '["Cerebellum", "Cerebral cortex only", "Spinal cord", "Medulla oblongata and pons of the brainstem"]'::jsonb, 3, '✔ Medulla oblongata and pons of the brainstem: It responds mainly to rising CO2 levels.

Why the other options are wrong:
✘ Cerebellum: This coordinates movement.
✘ Cerebral cortex only: Voluntary control exists, but automatic breathing is in the brainstem.
✘ Spinal cord: The cord carries the signals but does not generate rhythm.'),
('GNS 110–220 · Anatomy & Physiology', 'The main stimulus for breathing in a healthy person is', '["A rise in sodium", "A fall in blood glucose", "A rise in oxygen", "A rise in carbon dioxide in the blood"]'::jsonb, 3, '✔ A rise in carbon dioxide in the blood: In chronic CO2 retention, low oxygen may become the drive.

Why the other options are wrong:
✘ A fall in blood glucose: Glucose does not drive breathing.
✘ A rise in oxygen: A high oxygen level does not stimulate breathing.
✘ A rise in sodium: Sodium is not the stimulus.'),
('GNS 110–220 · Anatomy & Physiology', 'Bile is produced by the', '["Pancreas", "Stomach", "Liver, and stored and concentrated in the gallbladder", "Gallbladder"]'::jsonb, 2, '✔ Liver, and stored and concentrated in the gallbladder: It emulsifies fats.

Why the other options are wrong:
✘ Gallbladder: The gallbladder stores, not produces, bile.
✘ Pancreas: The pancreas makes digestive enzymes and insulin.
✘ Stomach: The stomach makes acid and pepsin.'),
('GNS 110–220 · Anatomy & Physiology', 'Most absorption of digested food takes place in the', '["Oesophagus", "Large intestine", "Stomach", "Small intestine"]'::jsonb, 3, '✔ Small intestine: Villi and microvilli give a huge surface area.

Why the other options are wrong:
✘ Stomach: Little absorption occurs there apart from water, alcohol and some drugs.
✘ Large intestine: It mainly absorbs water and salts.
✘ Oesophagus: It only transports food.'),
('GNS 110–220 · Anatomy & Physiology', 'Hydrochloric acid in the stomach is secreted by', '["Parietal cells", "Beta cells", "Goblet cells", "Chief cells"]'::jsonb, 0, '✔ Parietal cells: They also secrete intrinsic factor, needed for vitamin B12 absorption.

Why the other options are wrong:
✘ Chief cells: These secrete pepsinogen.
✘ Goblet cells: These secrete mucus.
✘ Beta cells: These secrete insulin in the pancreas.'),
('GNS 110–220 · Anatomy & Physiology', 'Intrinsic factor is needed for absorption of', '["Vitamin B12 in the terminal ileum", "Iron", "Calcium", "Vitamin C"]'::jsonb, 0, '✔ Vitamin B12 in the terminal ileum: Its lack causes pernicious anaemia.

Why the other options are wrong:
✘ Iron: Iron absorption needs acid and vitamin C.
✘ Vitamin C: Vitamin C is absorbed without it.
✘ Calcium: Calcium needs vitamin D.'),
('GNS 110–220 · Anatomy & Physiology', 'Insulin is produced by the', '["Adrenal cortex", "Liver", "Alpha cells", "Beta cells of the islets of Langerhans in the pancreas"]'::jsonb, 3, '✔ Beta cells of the islets of Langerhans in the pancreas: Alpha cells make glucagon.

Why the other options are wrong:
✘ Alpha cells: These make glucagon.
✘ Adrenal cortex: This makes cortisol and aldosterone.
✘ Liver: The liver stores glycogen.'),
('GNS 110–220 · Anatomy & Physiology', 'Antidiuretic hormone (ADH) is released from the', '["Anterior pituitary gland", "Adrenal medulla", "Thyroid gland", "Posterior pituitary gland"]'::jsonb, 3, '✔ Posterior pituitary gland: It makes the kidney collecting ducts reabsorb water.

Why the other options are wrong:
✘ Anterior pituitary gland: The anterior pituitary releases GH, TSH, ACTH, FSH, LH and prolactin.
✘ Thyroid gland: This releases thyroxine and calcitonin.
✘ Adrenal medulla: This releases adrenaline.'),
('GNS 110–220 · Anatomy & Physiology', 'Aldosterone acts on the kidney to', '["Make urine dilute", "Excrete sodium and retain potassium", "Produce erythropoietin", "Retain sodium and water and excrete potassium"]'::jsonb, 3, '✔ Retain sodium and water and excrete potassium: It is released when blood pressure or sodium falls (renin–angiotensin system).

Why the other options are wrong:
✘ Excrete sodium and retain potassium: It does the opposite.
✘ Produce erythropoietin: That is a separate function.
✘ Make urine dilute: ADH controls water concentration; aldosterone acts on sodium.'),
('GNS 110–220 · Anatomy & Physiology', 'The hormone that lowers blood calcium is', '["Thyroxine", "Calcitonin from the thyroid", "Cortisol", "Parathyroid hormone"]'::jsonb, 1, '✔ Calcitonin from the thyroid: Parathyroid hormone raises blood calcium.

Why the other options are wrong:
✘ Parathyroid hormone: This raises calcium.
✘ Thyroxine: This controls metabolic rate.
✘ Cortisol: This is a stress hormone.'),
('GNS 110–220 · Anatomy & Physiology', 'The part of the brain that coordinates balance and fine movement is the', '["Cerebellum", "Frontal lobe", "Medulla", "Occipital lobe"]'::jsonb, 0, '✔ Cerebellum: Damage causes ataxia and an intention tremor.

Why the other options are wrong:
✘ Medulla: This controls vital centres.
✘ Frontal lobe: This controls voluntary movement and personality.
✘ Occipital lobe: This processes vision.'),
('GNS 110–220 · Anatomy & Physiology', 'The visual cortex is located in the', '["Temporal lobe", "Occipital lobe", "Frontal lobe", "Parietal lobe"]'::jsonb, 1, '✔ Occipital lobe: Damage can cause visual field loss.

Why the other options are wrong:
✘ Temporal lobe: This deals with hearing and memory.
✘ Frontal lobe: This deals with movement, planning and personality.
✘ Parietal lobe: This deals with sensation and spatial awareness.'),
('GNS 110–220 · Anatomy & Physiology', 'The number of pairs of cranial nerves is', '["24", "31", "7", "12"]'::jsonb, 3, '✔ 12: There are also 31 pairs of spinal nerves.

Why the other options are wrong:
✘ 31: This is the number of spinal nerve pairs.
✘ 7: This is the number of the facial nerve.
✘ 24: This counts individual nerves, not pairs.'),
('GNS 110–220 · Anatomy & Physiology', 'The cranial nerve that supplies the muscles of facial expression is the', '["Trigeminal nerve (V)", "Vagus nerve (X)", "Facial nerve (VII)", "Oculomotor nerve (III)"]'::jsonb, 2, '✔ Facial nerve (VII): Damage causes Bell''s palsy.

Why the other options are wrong:
✘ Trigeminal nerve (V): This gives facial sensation and chewing.
✘ Vagus nerve (X): This supplies thoracic and abdominal organs.
✘ Oculomotor nerve (III): This moves most eye muscles.'),
('GNS 110–220 · Anatomy & Physiology', 'The sympathetic nervous system during stress causes', '["Slower heart rate and constricted pupils", "Increased digestion and salivation", "Bladder contraction to empty", "Increased heart rate, dilated pupils and bronchodilation"]'::jsonb, 3, '✔ Increased heart rate, dilated pupils and bronchodilation: It prepares for "fight or flight".

Why the other options are wrong:
✘ Slower heart rate and constricted pupils: These are parasympathetic effects.
✘ Increased digestion and salivation: These are parasympathetic effects.
✘ Bladder contraction to empty: The parasympathetic system empties the bladder.'),
('GNS 110–220 · Anatomy & Physiology', 'Cerebrospinal fluid is produced mainly by the', '["Choroid plexus in the ventricles of the brain", "Spinal cord", "Kidneys", "Liver"]'::jsonb, 0, '✔ Choroid plexus in the ventricles of the brain: About 500 ml is made daily and reabsorbed by arachnoid villi.

Why the other options are wrong:
✘ Spinal cord: The cord is bathed by CSF but does not make it.
✘ Liver: The liver does not make CSF.
✘ Kidneys: The kidneys make urine.'),
('GNS 110–220 · Anatomy & Physiology', 'The outermost layer of the meninges is the', '["Pia mater", "Periosteum only", "Dura mater", "Arachnoid mater"]'::jsonb, 2, '✔ Dura mater: Then the arachnoid mater and the innermost pia mater.

Why the other options are wrong:
✘ Pia mater: This is innermost.
✘ Arachnoid mater: This is the middle layer.
✘ Periosteum only: The dura lies beneath the skull bones.'),
('GNS 110–220 · Anatomy & Physiology', 'Which layer of the eye contains the light-sensitive rods and cones?', '["Sclera", "Iris", "Cornea", "Retina"]'::jsonb, 3, '✔ Retina: It contains rods (dim light) and cones (colour).

Why the other options are wrong:
✘ Cornea: The cornea refracts light.
✘ Iris: The iris controls pupil size.
✘ Sclera: The sclera is the white protective coat.'),
('GNS 110–220 · Anatomy & Physiology', 'The organ of hearing in the inner ear is the', '["Pinna", "Semicircular canals", "Tympanic membrane", "Cochlea"]'::jsonb, 3, '✔ Cochlea: The semicircular canals sense balance.

Why the other options are wrong:
✘ Semicircular canals: These detect head movement and balance.
✘ Tympanic membrane: This is the eardrum in the middle ear.
✘ Pinna: This is the external ear.'),
('GNS 110–220 · Anatomy & Physiology', 'The smallest bone in the body is the', '["Incus", "Stapes in the middle ear", "Malleus", "Hyoid"]'::jsonb, 1, '✔ Stapes in the middle ear: It transmits vibrations to the oval window.

Why the other options are wrong:
✘ Malleus: This is attached to the eardrum.
✘ Incus: This lies between the malleus and stapes.
✘ Hyoid: The hyoid is in the neck and much larger.'),
('GNS 110–220 · Anatomy & Physiology', 'The largest organ of the body is the', '["Liver", "Skin", "Brain", "Lungs"]'::jsonb, 1, '✔ Skin: It protects, regulates temperature and makes vitamin D.

Why the other options are wrong:
✘ Liver: The liver is the largest internal organ.
✘ Brain: The brain is smaller than the skin.
✘ Lungs: The lungs are smaller.'),
('GNS 110–220 · Anatomy & Physiology', 'The site of fertilisation is normally the', '["Uterine cavity", "Cervix", "Ampulla of the fallopian tube", "Ovary"]'::jsonb, 2, '✔ Ampulla of the fallopian tube: The zygote then travels to the uterus to implant.

Why the other options are wrong:
✘ Uterine cavity: Implantation, not fertilisation, happens here.
✘ Ovary: Ovulation occurs here.
✘ Cervix: Sperm pass through the cervix.'),
('GNS 110–220 · Anatomy & Physiology', 'Spermatozoa are produced in the', '["Seminiferous tubules of the testes", "Prostate gland", "Seminal vesicles", "Vas deferens"]'::jsonb, 0, '✔ Seminiferous tubules of the testes: They mature in the epididymis.

Why the other options are wrong:
✘ Prostate gland: The prostate adds fluid to semen.
✘ Seminal vesicles: These add fructose-rich fluid.
✘ Vas deferens: This transports sperm.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal range of body temperature is maintained by the', '["Thyroid gland alone", "Cerebellum", "Hypothalamus", "Kidneys"]'::jsonb, 2, '✔ Hypothalamus: It acts as the body''s thermostat.

Why the other options are wrong:
✘ Thyroid gland alone: The thyroid influences metabolic rate but the hypothalamus regulates temperature.
✘ Cerebellum: This controls coordination.
✘ Kidneys: These regulate fluid and electrolytes.'),
('GNS 125–223 · Pharmacology', 'Pharmacokinetics describes', '["How drugs are manufactured", "What the body does to a drug (absorption, distribution, metabolism, excretion)", "What the drug does to the body", "The price of drugs"]'::jsonb, 1, '✔ What the body does to a drug (absorption, distribution, metabolism, excretion): Pharmacodynamics is what the drug does to the body.

Why the other options are wrong:
✘ What the drug does to the body: That is pharmacodynamics.
✘ The price of drugs: That is pharmacoeconomics.
✘ How drugs are manufactured: That is pharmaceutics.'),
('GNS 125–223 · Pharmacology', 'The half-life of a drug is', '["The shelf life of the drug", "The time to full effect", "Half the dose given", "The time taken for its plasma concentration to fall by half"]'::jsonb, 3, '✔ The time taken for its plasma concentration to fall by half: It guides dosing frequency; about 4–5 half-lives reach steady state.

Why the other options are wrong:
✘ Half the dose given: This is not half-life.
✘ The time to full effect: That is onset or peak time.
✘ The shelf life of the drug: That is expiry.'),
('GNS 125–223 · Pharmacology', 'The first-pass effect refers to', '["The first dose of a course", "Metabolism of an oral drug by the liver before it reaches the systemic circulation", "A drug''s first side effect", "Excretion by the kidney"]'::jsonb, 1, '✔ Metabolism of an oral drug by the liver before it reaches the systemic circulation: This is why GTN is given under the tongue and why some oral doses are much higher than IV.

Why the other options are wrong:
✘ The first dose of a course: This is not the meaning.
✘ A drug''s first side effect: Not the meaning.
✘ Excretion by the kidney: Not the meaning.'),
('GNS 125–223 · Pharmacology', 'The main organ for drug metabolism is the', '["Lung", "Skin", "Liver", "Kidney"]'::jsonb, 2, '✔ Liver: Liver disease may require dose reduction.

Why the other options are wrong:
✘ Kidney: The kidney mainly excretes drugs.
✘ Lung: The lungs excrete volatile anaesthetics.
✘ Skin: The skin plays little part.'),
('GNS 125–223 · Pharmacology', 'Elderly patients often need lower drug doses because', '["Kidney and liver function decline, so drugs accumulate", "They absorb drugs faster", "They are always heavier", "Drugs do not work in old age"]'::jsonb, 0, '✔ Kidney and liver function decline, so drugs accumulate: Start low and go slow.

Why the other options are wrong:
✘ They absorb drugs faster: This is not the main reason.
✘ They are always heavier: Many are lighter.
✘ Drugs do not work in old age: Drugs work, but clearance is reduced.'),
('GNS 125–223 · Pharmacology', 'A drug with a narrow therapeutic index', '["Works only at very high doses", "Has a small margin between effective and toxic doses, so levels are monitored", "Is always safe in overdose", "Never needs monitoring"]'::jsonb, 1, '✔ Has a small margin between effective and toxic doses, so levels are monitored: Examples are digoxin, lithium, gentamicin, phenytoin and warfarin.

Why the other options are wrong:
✘ Is always safe in overdose: The opposite.
✘ Works only at very high doses: Not the meaning.
✘ Never needs monitoring: These drugs need careful monitoring.'),
('GNS 125–223 · Pharmacology', 'Tolerance to a drug means', '["The drug works better each time", "The patient is allergic to it", "The drug no longer has side effects", "Increasing doses are needed to produce the same effect"]'::jsonb, 3, '✔ Increasing doses are needed to produce the same effect: It is common with opioids and benzodiazepines.

Why the other options are wrong:
✘ The patient is allergic to it: That is hypersensitivity.
✘ The drug no longer has side effects: Not the meaning.
✘ The drug works better each time: The opposite.'),
('GNS 125–223 · Pharmacology', 'An idiosyncratic drug reaction is', '["An overdose", "The intended therapeutic effect", "An unusual, unexpected reaction, often genetically determined, not related to dose", "A predictable side effect"]'::jsonb, 2, '✔ An unusual, unexpected reaction, often genetically determined, not related to dose: An example is haemolysis with primaquine in G6PD deficiency.

Why the other options are wrong:
✘ A predictable side effect: Predictable effects are dose-related.
✘ An overdose: Overdose is dose-related.
✘ The intended therapeutic effect: Not the meaning.'),
('GNS 125–223 · Pharmacology', 'People with G6PD deficiency should avoid', '["Primaquine, sulphonamides and fava beans", "Oral rehydration solution", "Iron-rich foods", "Paracetamol in normal doses"]'::jsonb, 0, '✔ Primaquine, sulphonamides and fava beans: These can trigger haemolysis.

Why the other options are wrong:
✘ Paracetamol in normal doses: Usually safe.
✘ Iron-rich foods: These are safe.
✘ Oral rehydration solution: This is safe.'),
('GNS 125–223 · Pharmacology', 'Aspirin is avoided in children under 16 because of the risk of', '["Kidney stones", "Gout", "Reye''s syndrome", "Rickets"]'::jsonb, 2, '✔ Reye''s syndrome: It causes liver failure and encephalopathy after viral illnesses.

Why the other options are wrong:
✘ Gout: Unrelated.
✘ Kidney stones: Unrelated.
✘ Rickets: Unrelated.'),
('GNS 125–223 · Pharmacology', 'A common serious side effect of NSAIDs used long term is', '["Increased appetite", "Gastrointestinal bleeding", "Hypoglycaemia", "Hair growth"]'::jsonb, 1, '✔ Gastrointestinal bleeding: They reduce protective prostaglandins in the stomach.

Why the other options are wrong:
✘ Hair growth: Unrelated.
✘ Hypoglycaemia: Unrelated.
✘ Increased appetite: Unrelated.'),
('GNS 125–223 · Pharmacology', 'Morphine overdose is recognised by', '["Pinpoint pupils, slow shallow breathing and drowsiness", "High fever and rash", "Excessive sweating and diarrhoea", "Dilated pupils and fast breathing"]'::jsonb, 0, '✔ Pinpoint pupils, slow shallow breathing and drowsiness: Give naloxone and support breathing.

Why the other options are wrong:
✘ Dilated pupils and fast breathing: These suggest stimulants or other poisons.
✘ Excessive sweating and diarrhoea: These are opioid withdrawal signs.
✘ High fever and rash: Not typical.'),
('GNS 125–223 · Pharmacology', 'A common side effect of opioid analgesics that should be prevented is', '["Weight gain", "Diarrhoea", "Hypertension", "Constipation"]'::jsonb, 3, '✔ Constipation: A laxative is usually prescribed with regular opioids.

Why the other options are wrong:
✘ Diarrhoea: Opioids slow the gut.
✘ Weight gain: Not typical.
✘ Hypertension: Not typical.'),
('GNS 125–223 · Pharmacology', 'Benzodiazepines such as diazepam act by', '["Stimulating the heart directly", "Blocking dopamine receptors", "Killing bacteria", "Enhancing GABA, the main inhibitory neurotransmitter"]'::jsonb, 3, '✔ Enhancing GABA, the main inhibitory neurotransmitter: They sedate, reduce anxiety, relax muscle and stop fits; flumazenil reverses them.

Why the other options are wrong:
✘ Blocking dopamine receptors: That is antipsychotics.
✘ Stimulating the heart directly: They do not.
✘ Killing bacteria: They are not antibiotics.'),
('GNS 125–223 · Pharmacology', 'Phenytoin long term may cause', '["Gum overgrowth (gingival hyperplasia), hairiness and ataxia", "Tooth staining", "Grey baby syndrome", "Orange urine"]'::jsonb, 0, '✔ Gum overgrowth (gingival hyperplasia), hairiness and ataxia: Levels are monitored because of its narrow therapeutic range.

Why the other options are wrong:
✘ Orange urine: That is rifampicin.
✘ Grey baby syndrome: That is chloramphenicol.
✘ Tooth staining: That is tetracycline.'),
('GNS 125–223 · Pharmacology', 'Sodium valproate in women of childbearing age is a concern because it', '["Is ineffective in epilepsy", "Causes infertility in all women", "Turns urine blue", "Causes serious birth defects and developmental problems if taken in pregnancy"]'::jsonb, 3, '✔ Causes serious birth defects and developmental problems if taken in pregnancy: It is avoided unless there is no alternative and effective contraception is used.

Why the other options are wrong:
✘ Causes infertility in all women: Not the main concern.
✘ Is ineffective in epilepsy: It is effective.
✘ Turns urine blue: Not a side effect.'),
('GNS 125–223 · Pharmacology', 'Atropine is useful in', '["Glaucoma", "Tachycardia", "Urinary retention", "Symptomatic bradycardia and organophosphate poisoning"]'::jsonb, 3, '✔ Symptomatic bradycardia and organophosphate poisoning: It blocks muscarinic receptors.

Why the other options are wrong:
✘ Glaucoma: It can worsen angle-closure glaucoma.
✘ Urinary retention: It can cause retention.
✘ Tachycardia: It increases heart rate.'),
('GNS 125–223 · Pharmacology', 'Organophosphate (insecticide) poisoning causes', '["No symptoms at all", "Bright red skin and high temperature only", "Excess secretions, pinpoint pupils, sweating, diarrhoea, bradycardia and muscle twitching", "Dry mouth and dilated pupils"]'::jsonb, 2, '✔ Excess secretions, pinpoint pupils, sweating, diarrhoea, bradycardia and muscle twitching: Treat with atropine and pralidoxime, and decontaminate.

Why the other options are wrong:
✘ Dry mouth and dilated pupils: These are anticholinergic signs.
✘ Bright red skin and high temperature only: Not typical.
✘ No symptoms at all: It is a serious poisoning.'),
('GNS 125–223 · Pharmacology', 'Adrenaline in cardiac arrest is given as', '["10 mg orally", "1 mg IV (1 ml of 1:1000 or 10 ml of 1:10,000) every 3–5 minutes", "0.5 mg IM every 5 minutes", "1 g IV"]'::jsonb, 1, '✔ 1 mg IV (1 ml of 1:1000 or 10 ml of 1:10,000) every 3–5 minutes: In anaphylaxis, 0.5 mg IM is used instead.

Why the other options are wrong:
✘ 0.5 mg IM every 5 minutes: That is the anaphylaxis dose.
✘ 10 mg orally: Oral adrenaline is ineffective.
✘ 1 g IV: This is a thousand times too much.'),
('GNS 125–223 · Pharmacology', 'Hypoglycaemia is a major risk of', '["Metformin alone", "Amoxicillin", "Insulin and sulphonylureas such as glibenclamide", "Paracetamol"]'::jsonb, 2, '✔ Insulin and sulphonylureas such as glibenclamide: Patients should know the symptoms and carry glucose.

Why the other options are wrong:
✘ Metformin alone: Metformin alone rarely causes hypoglycaemia.
✘ Paracetamol: Not a cause.
✘ Amoxicillin: Not a cause.'),
('GNS 125–223 · Pharmacology', 'Metformin should be withheld before', '["Mild exercise", "Meals", "Contrast X-ray studies and major surgery, and in severe kidney impairment", "Brushing the teeth"]'::jsonb, 2, '✔ Contrast X-ray studies and major surgery, and in severe kidney impairment: It can accumulate and cause lactic acidosis.

Why the other options are wrong:
✘ Meals: It is taken with meals.
✘ Brushing the teeth: Irrelevant.
✘ Mild exercise: Not necessary.'),
('GNS 125–223 · Pharmacology', 'Levothyroxine is best taken', '["At random times", "On an empty stomach in the morning, at the same time daily", "With iron tablets", "Only when tired"]'::jsonb, 1, '✔ On an empty stomach in the morning, at the same time daily: Food, calcium and iron reduce absorption.

Why the other options are wrong:
✘ With iron tablets: Iron reduces absorption.
✘ Only when tired: It is taken daily.
✘ At random times: Consistency matters.'),
('GNS 125–223 · Pharmacology', 'Signs of digoxin toxicity include', '["Nausea, vomiting, yellow-green vision, confusion and bradycardia or arrhythmias", "Increased appetite", "High fever", "Hair loss"]'::jsonb, 0, '✔ Nausea, vomiting, yellow-green vision, confusion and bradycardia or arrhythmias: Check levels and potassium.

Why the other options are wrong:
✘ Increased appetite: Not a sign.
✘ High fever: Not a sign.
✘ Hair loss: Not a sign.'),
('GNS 125–223 · Pharmacology', 'Penicillin allergy is important because it may cause', '["Hair growth", "Weight gain", "Anaphylaxis", "Constipation only"]'::jsonb, 2, '✔ Anaphylaxis: Always ask about allergies before giving it and observe after the first dose.

Why the other options are wrong:
✘ Constipation only: Not the main risk.
✘ Hair growth: Unrelated.
✘ Weight gain: Unrelated.'),
('GNS 125–223 · Pharmacology', 'Completing the full course of antibiotics, as prescribed, helps to', '["Clear the infection and reduce the emergence of resistance", "Prevent all future infections", "Treat viral infections", "Increase side effects deliberately"]'::jsonb, 0, '✔ Clear the infection and reduce the emergence of resistance: Current advice is to follow the prescribed duration, which may be short.

Why the other options are wrong:
✘ Increase side effects deliberately: Not the purpose.
✘ Treat viral infections: Antibiotics do not treat viruses.
✘ Prevent all future infections: Not possible.'),
('GNS 312/321 · Child Health', 'The leading causes of death in children under five in Nigeria include', '["Pneumonia, diarrhoea, malaria and newborn conditions, often with malnutrition", "Heart attacks", "Road accidents only", "Cancer only"]'::jsonb, 0, '✔ Pneumonia, diarrhoea, malaria and newborn conditions, often with malnutrition: IMCI targets these.

Why the other options are wrong:
✘ Heart attacks: These are rare in children.
✘ Road accidents only: These are not the leading cause.
✘ Cancer only: Cancer is a smaller cause.'),
('GNS 312/321 · Child Health', 'Chest indrawing in a child with cough means', '["The lower chest wall goes in when the child breathes in, a sign of severe pneumonia", "The child is breathing slowly", "A simple cold", "The chest moves normally"]'::jsonb, 0, '✔ The lower chest wall goes in when the child breathes in, a sign of severe pneumonia: It needs urgent referral and treatment.

Why the other options are wrong:
✘ The chest moves normally: It is abnormal.
✘ The child is breathing slowly: It indicates increased work of breathing.
✘ A simple cold: It is a danger sign.'),
('GNS 312/321 · Child Health', 'The IMCI classification "some dehydration" in a child with diarrhoea is treated with', '["ORS given in the clinic over 4 hours (Plan B)", "Stopping breastfeeding", "Antibiotics for all diarrhoea", "IV fluids immediately in all cases"]'::jsonb, 0, '✔ ORS given in the clinic over 4 hours (Plan B): Severe dehydration needs IV fluids (Plan C).

Why the other options are wrong:
✘ IV fluids immediately in all cases: IV fluids are for severe dehydration.
✘ Antibiotics for all diarrhoea: Antibiotics are only for dysentery or cholera.
✘ Stopping breastfeeding: Breastfeeding should continue.'),
('GNS 312/321 · Child Health', 'Bloody diarrhoea in a young child (dysentery) is treated with', '["Stopping all fluids", "Antimotility drugs", "An antibiotic such as ciprofloxacin, plus fluids and zinc", "No treatment"]'::jsonb, 2, '✔ An antibiotic such as ciprofloxacin, plus fluids and zinc: Shigella is the common cause.

Why the other options are wrong:
✘ Antimotility drugs: These are dangerous in children.
✘ No treatment: Dysentery needs antibiotics.
✘ Stopping all fluids: Fluids are essential.'),
('GNS 312/321 · Child Health', 'Kernicterus is caused by', '["Very high unconjugated bilirubin crossing into the brain", "Vitamin K deficiency", "Infection of the umbilicus", "Low blood glucose"]'::jsonb, 0, '✔ Very high unconjugated bilirubin crossing into the brain: It causes permanent brain damage, deafness and cerebral palsy.

Why the other options are wrong:
✘ Low blood glucose: That is hypoglycaemia.
✘ Vitamin K deficiency: That causes bleeding.
✘ Infection of the umbilicus: That is omphalitis.'),
('GNS 312/321 · Child Health', 'Signs of omphalitis (cord infection) include', '["Redness spreading around the cord, swelling, pus and a foul smell", "The cord darkening as it dries", "A small amount of clear moisture only", "A dry cord stump falling off at day 7"]'::jsonb, 0, '✔ Redness spreading around the cord, swelling, pus and a foul smell: It can spread to cause sepsis.

Why the other options are wrong:
✘ A dry cord stump falling off at day 7: This is normal.
✘ A small amount of clear moisture only: This can be normal.
✘ The cord darkening as it dries: Normal.'),
('GNS 312/321 · Child Health', 'Cord care advice in Nigeria includes', '["Applying hot oil", "Applying cow dung", "Keeping the cord clean and dry, with 7.1% chlorhexidine gel where recommended, and no harmful substances", "Covering it tightly with a bandage"]'::jsonb, 2, '✔ Keeping the cord clean and dry, with 7.1% chlorhexidine gel where recommended, and no harmful substances: Applying ash, dung or herbs causes tetanus and infection.

Why the other options are wrong:
✘ Applying cow dung: This causes tetanus.
✘ Covering it tightly with a bandage: This keeps it moist.
✘ Applying hot oil: This causes burns and infection.'),
('GNS 312/321 · Child Health', 'Rickets in a child may present with', '["Bleeding gums", "Bowed legs, swollen wrists, delayed walking and a rickety rosary on the ribs", "Goitre", "Night blindness"]'::jsonb, 1, '✔ Bowed legs, swollen wrists, delayed walking and a rickety rosary on the ribs: Vitamin D and calcium treat it.

Why the other options are wrong:
✘ Bleeding gums: This suggests scurvy.
✘ Night blindness: This suggests vitamin A deficiency.
✘ Goitre: This suggests iodine deficiency.'),
('GNS 312/321 · Child Health', 'Sickle cell disease in infancy commonly first presents as', '["Painful swelling of the hands and feet (dactylitis) at about 6 months or later", "Jaundice at birth in all cases", "Hearing loss", "Rickets"]'::jsonb, 0, '✔ Painful swelling of the hands and feet (dactylitis) at about 6 months or later: Fetal haemoglobin protects in the first months.

Why the other options are wrong:
✘ Jaundice at birth in all cases: Fetal Hb protects early on.
✘ Rickets: Unrelated.
✘ Hearing loss: Unrelated.'),
('GNS 312/321 · Child Health', 'Children with sickle cell disease should routinely receive', '["Folic acid, malaria prophylaxis, penicillin prophylaxis and full immunisation", "Fluid restriction", "No vaccines", "Iron supplements routinely"]'::jsonb, 0, '✔ Folic acid, malaria prophylaxis, penicillin prophylaxis and full immunisation: These reduce crises and fatal infections.

Why the other options are wrong:
✘ Iron supplements routinely: Iron is not routine unless deficient.
✘ Fluid restriction: Good hydration is advised.
✘ No vaccines: Vaccines are especially important.'),
('GNS 312/321 · Child Health', 'Croup in a child is characterised by', '["Productive cough with blood", "A barking cough, hoarse voice and inspiratory stridor", "Expiratory wheeze only", "A whooping cough with vomiting"]'::jsonb, 1, '✔ A barking cough, hoarse voice and inspiratory stridor: It is usually viral; steroids reduce swelling.

Why the other options are wrong:
✘ A whooping cough with vomiting: That is pertussis.
✘ Expiratory wheeze only: That suggests asthma or bronchiolitis.
✘ Productive cough with blood: Not croup.'),
('GNS 312/321 · Child Health', 'The throat of a child with suspected epiglottitis should NOT be examined with a spatula because', '["It is painless", "It always causes vomiting only", "The tonsils are normal", "It may trigger complete airway obstruction"]'::jsonb, 3, '✔ It may trigger complete airway obstruction: Keep the child calm and upright and call for expert airway help.

Why the other options are wrong:
✘ It is painless: This is not the reason.
✘ The tonsils are normal: This is not the reason.
✘ It always causes vomiting only: The danger is airway obstruction.'),
('GNS 312/321 · Child Health', 'The most common congenital heart disease presenting with cyanosis is', '["Tetralogy of Fallot", "Atrial septal defect", "Patent ductus arteriosus", "Ventricular septal defect"]'::jsonb, 0, '✔ Tetralogy of Fallot: Children may squat to relieve spells.

Why the other options are wrong:
✘ Ventricular septal defect: VSD is commonest overall but usually acyanotic.
✘ Atrial septal defect: ASD is acyanotic.
✘ Patent ductus arteriosus: PDA is usually acyanotic.'),
('GNS 312/321 · Child Health', 'Hydrocephalus in an infant causes', '["Normal head growth", "A small head", "Sunken fontanelle", "Rapidly increasing head circumference, a bulging fontanelle and \"sunset\" eyes"]'::jsonb, 3, '✔ Rapidly increasing head circumference, a bulging fontanelle and "sunset" eyes: A shunt drains the excess CSF.

Why the other options are wrong:
✘ A small head: That is microcephaly.
✘ Sunken fontanelle: That suggests dehydration.
✘ Normal head growth: Head growth is excessive.'),
('GNS 312/321 · Child Health', 'Wilms'' tumour (nephroblastoma) usually presents as', '["Lymph node swelling in the neck", "A white pupil", "A painless abdominal mass in a young child", "Bone pain in a teenager"]'::jsonb, 2, '✔ A painless abdominal mass in a young child: Avoid frequent palpation of the mass.

Why the other options are wrong:
✘ Bone pain in a teenager: That suggests osteosarcoma.
✘ Lymph node swelling in the neck: That suggests lymphoma.
✘ A white pupil: That suggests retinoblastoma.'),
('GNS 312/321 · Child Health', 'Burkitt''s lymphoma in African children commonly presents as', '["A slow-growing skin rash", "A rapidly growing jaw or abdominal tumour", "Chronic cough", "Painful joints only"]'::jsonb, 1, '✔ A rapidly growing jaw or abdominal tumour: It is linked to Epstein-Barr virus and malaria; it responds to chemotherapy.

Why the other options are wrong:
✘ A slow-growing skin rash: Not typical.
✘ Chronic cough: Not typical.
✘ Painful joints only: Not typical.'),
('GNS 312/321 · Child Health', 'Play is important for a hospitalised child because it', '["Is only for healthy children", "Increases infection always", "Reduces anxiety, aids development and helps the child express feelings", "Wastes nursing time"]'::jsonb, 2, '✔ Reduces anxiety, aids development and helps the child express feelings: Therapeutic play can prepare children for procedures.

Why the other options are wrong:
✘ Wastes nursing time: Play is part of care.
✘ Is only for healthy children: Sick children benefit too.
✘ Increases infection always: Infection control can be maintained.'),
('GNS 312/321 · Child Health', 'The best way to give oral medicine to an infant is', '["With an oral syringe, slowly into the side of the mouth, with the baby held semi-upright", "With the baby lying flat", "Squirted quickly to the back of the throat", "Mixed in a full bottle of milk"]'::jsonb, 0, '✔ With an oral syringe, slowly into the side of the mouth, with the baby held semi-upright: This prevents choking and spitting out.

Why the other options are wrong:
✘ Mixed in a full bottle of milk: The dose may not be completed.
✘ Squirted quickly to the back of the throat: This causes choking.
✘ With the baby lying flat: Risk of aspiration.'),
('GNS 312/321 · Child Health', 'Separation anxiety is most marked in children aged about', '["Adults only", "6 months to 3 years", "12–16 years", "Newborns in the first week"]'::jsonb, 1, '✔ 6 months to 3 years: Parents should be encouraged to stay with the child.

Why the other options are wrong:
✘ Newborns in the first week: Newborns do not show separation anxiety.
✘ 12–16 years: Teenagers fear loss of control and privacy more.
✘ Adults only: It is a childhood stage.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a new diagnosis of heart failure should be taught to weigh daily and report a gain of more than', '["About 2 kg in 2–3 days", "Nothing; weight does not matter", "10 kg in a month only", "Any loss of weight"]'::jsonb, 0, '✔ About 2 kg in 2–3 days: Rapid gain signals fluid retention before breathlessness worsens.

Why the other options are wrong:
✘ 10 kg in a month only: This is too late to act.
✘ Any loss of weight: Weight loss is usually not the concern.
✘ Nothing; weight does not matter: Daily weight is key monitoring.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Orthopnoea means', '["Breathlessness when lying flat, relieved by sitting up", "Absence of breathing", "Fast breathing during sleep only", "Breathlessness only on exertion"]'::jsonb, 0, '✔ Breathlessness when lying flat, relieved by sitting up: Patients count how many pillows they need.

Why the other options are wrong:
✘ Breathlessness only on exertion: That is exertional dyspnoea.
✘ Fast breathing during sleep only: Not the definition.
✘ Absence of breathing: That is apnoea.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Paroxysmal nocturnal dyspnoea is', '["A dry cough in the morning only", "Normal breathing at night", "Sudden breathlessness waking the patient at night, relieved by sitting up", "Snoring"]'::jsonb, 2, '✔ Sudden breathlessness waking the patient at night, relieved by sitting up: It suggests left heart failure.

Why the other options are wrong:
✘ Snoring: Not the same.
✘ A dry cough in the morning only: Not the definition.
✘ Normal breathing at night: It is abnormal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on furosemide complains of muscle weakness and cramps. The nurse suspects', '["Hyperkalaemia", "Hypokalaemia", "Hypercalcaemia", "Hypernatraemia"]'::jsonb, 1, '✔ Hypokalaemia: Check potassium; supplements or a potassium-sparing diuretic may be needed.

Why the other options are wrong:
✘ Hyperkalaemia: Loop diuretics lower potassium.
✘ Hypernatraemia: Not the usual cause of cramps here.
✘ Hypercalcaemia: Loop diuretics lower calcium.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on warfarin should avoid', '["Drinking water", "Sudden large changes in intake of green leafy vegetables and starting new drugs without advice", "All fruit", "Wearing a medical alert card"]'::jsonb, 1, '✔ Sudden large changes in intake of green leafy vegetables and starting new drugs without advice: Vitamin K and many drugs change the INR.

Why the other options are wrong:
✘ All fruit: Most fruit is fine.
✘ Drinking water: Water is fine.
✘ Wearing a medical alert card: A card is recommended.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Signs of bleeding to teach a patient on anticoagulants include', '["Improved sleep", "Increased appetite", "Blood in urine or stools, bleeding gums, easy bruising and nosebleeds", "Hair growth"]'::jsonb, 2, '✔ Blood in urine or stools, bleeding gums, easy bruising and nosebleeds: These should be reported promptly.

Why the other options are wrong:
✘ Increased appetite: Not a bleeding sign.
✘ Hair growth: Not a bleeding sign.
✘ Improved sleep: Not a bleeding sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Intermittent claudication is', '["Chest pain on walking", "Calf pain on walking that is relieved by rest, due to peripheral arterial disease", "Pain at rest relieved by walking", "Ankle swelling in the evening"]'::jsonb, 1, '✔ Calf pain on walking that is relieved by rest, due to peripheral arterial disease: Stopping smoking and exercise help.

Why the other options are wrong:
✘ Pain at rest relieved by walking: Not the definition.
✘ Chest pain on walking: That is angina.
✘ Ankle swelling in the evening: That is oedema.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A leg ulcer over the medial malleolus with brown skin staining and oedema is most likely', '["A venous ulcer", "An arterial ulcer", "A burn", "A pressure ulcer"]'::jsonb, 0, '✔ A venous ulcer: Compression bandaging (once arterial disease is excluded) and elevation help healing.

Why the other options are wrong:
✘ An arterial ulcer: Arterial ulcers are punched-out on the toes or feet, with a cold pale foot.
✘ A pressure ulcer: These occur over pressure points.
✘ A burn: The history and appearance suggest venous disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Patients with peripheral arterial disease should avoid', '["Walking exercise", "Stopping smoking", "Foot inspection", "Raising the legs high and applying heat to the feet"]'::jsonb, 3, '✔ Raising the legs high and applying heat to the feet: Elevation reduces flow to the ischaemic limb; heat increases tissue demand and risks burns.

Why the other options are wrong:
✘ Walking exercise: Walking is encouraged.
✘ Stopping smoking: Stopping smoking is essential.
✘ Foot inspection: Daily inspection is advised.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An abdominal aortic aneurysm that is rupturing presents with', '["Sudden severe abdominal or back pain, a pulsatile mass and shock", "Itching over the abdomen", "Fever and rash", "Slow onset of mild indigestion"]'::jsonb, 0, '✔ Sudden severe abdominal or back pain, a pulsatile mass and shock: It is a surgical emergency.

Why the other options are wrong:
✘ Slow onset of mild indigestion: Not the picture of rupture.
✘ Itching over the abdomen: Unrelated.
✘ Fever and rash: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Infective endocarditis is suspected in a patient with a heart murmur who develops', '["Ankle sprain", "Fever, new or changing murmur, splinter haemorrhages and emboli", "Wheeze responding to salbutamol", "Normal temperature and no symptoms"]'::jsonb, 1, '✔ Fever, new or changing murmur, splinter haemorrhages and emboli: Several blood cultures are taken before antibiotics.

Why the other options are wrong:
✘ Normal temperature and no symptoms: Not suggestive.
✘ Ankle sprain: Unrelated.
✘ Wheeze responding to salbutamol: Suggests asthma.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cardiac tamponade is suggested by', '["A strong apex beat and loud heart sounds", "High BP with a bounding pulse", "Low blood pressure, raised jugular venous pressure and muffled heart sounds (Beck''s triad)", "Wheeze and productive cough"]'::jsonb, 2, '✔ Low blood pressure, raised jugular venous pressure and muffled heart sounds (Beck''s triad): Pericardiocentesis is needed.

Why the other options are wrong:
✘ High BP with a bounding pulse: Not tamponade.
✘ Wheeze and productive cough: Not tamponade.
✘ A strong apex beat and loud heart sounds: Sounds are muffled.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An ECG electrode placed incorrectly may cause', '["Improved accuracy", "Electric shock to the patient", "A rise in temperature", "An inaccurate tracing that mimics disease"]'::jsonb, 3, '✔ An inaccurate tracing that mimics disease: Correct placement is essential before interpreting.

Why the other options are wrong:
✘ Electric shock to the patient: ECG electrodes do not shock.
✘ A rise in temperature: Unrelated.
✘ Improved accuracy: The opposite.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before a patient goes for cardiac catheterisation, the nurse checks', '["Nothing, as it is a minor test", "Allergies (especially to contrast or iodine), kidney function, fasting and peripheral pulses", "Visual acuity only", "Only the patient''s diet preferences"]'::jsonb, 1, '✔ Allergies (especially to contrast or iodine), kidney function, fasting and peripheral pulses: After the procedure, the puncture site and distal pulses are watched.

Why the other options are wrong:
✘ Only the patient''s diet preferences: Not the key checks.
✘ Visual acuity only: Not relevant.
✘ Nothing, as it is a minor test: It is invasive.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After femoral cardiac catheterisation, the patient should', '["Remove the pressure dressing himself", "Walk immediately", "Bend the leg repeatedly", "Keep the leg straight for the prescribed time while the site and foot pulses are checked"]'::jsonb, 3, '✔ Keep the leg straight for the prescribed time while the site and foot pulses are checked: This reduces bleeding and haematoma.

Why the other options are wrong:
✘ Walk immediately: This risks bleeding.
✘ Bend the leg repeatedly: This disturbs the puncture.
✘ Remove the pressure dressing himself: The nurse manages the dressing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with COPD has a respiratory rate of 8 and is drowsy on 60% oxygen. The nurse suspects', '["Normal sleep", "Improvement", "Hyperventilation", "CO2 narcosis from too much oxygen"]'::jsonb, 3, '✔ CO2 narcosis from too much oxygen: Reduce to controlled oxygen, check blood gases and call for help.

Why the other options are wrong:
✘ Normal sleep: A slow rate and drowsiness are dangerous here.
✘ Improvement: These are warning signs.
✘ Hyperventilation: The rate is low.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Asbestos exposure is linked to', '["Kidney stones", "Asthma in children only", "Mesothelioma of the pleura", "Tuberculosis only"]'::jsonb, 2, '✔ Mesothelioma of the pleura: It may develop decades after exposure.

Why the other options are wrong:
✘ Tuberculosis only: Silicosis increases TB risk, not asbestos specifically.
✘ Asthma in children only: Not the classic link.
✘ Kidney stones: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haemothorax is', '["Air in the pleural space", "Pus in the pleural space", "Blood in the pleural space", "Fluid in the alveoli"]'::jsonb, 2, '✔ Blood in the pleural space: Large ones need a chest drain and may need surgery.

Why the other options are wrong:
✘ Air in the pleural space: That is pneumothorax.
✘ Pus in the pleural space: That is empyema.
✘ Fluid in the alveoli: That is pulmonary oedema.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Flail chest is caused by', '["A single cracked rib", "Pneumonia", "Asthma", "Several adjacent ribs broken in two places, so a segment moves paradoxically"]'::jsonb, 3, '✔ Several adjacent ribs broken in two places, so a segment moves paradoxically: It impairs breathing and needs analgesia and often ventilation.

Why the other options are wrong:
✘ A single cracked rib: Not flail chest.
✘ Asthma: Unrelated.
✘ Pneumonia: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a head injury who was talking and then becomes drowsy may have', '["Hypoglycaemia only", "A migraine", "An extradural haematoma", "Normal concussion recovery"]'::jsonb, 2, '✔ An extradural haematoma: A "lucid interval" followed by deterioration needs urgent CT and surgery.

Why the other options are wrong:
✘ Normal concussion recovery: Deterioration is not normal.
✘ Hypoglycaemia only: Check glucose, but bleeding must be excluded.
✘ A migraine: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A unilateral fixed dilated pupil in a head-injured patient suggests', '["Normal reaction to light", "Compression of the third cranial nerve from raised intracranial pressure", "Use of pilocarpine drops", "Sleep"]'::jsonb, 1, '✔ Compression of the third cranial nerve from raised intracranial pressure: It is a neurosurgical emergency.

Why the other options are wrong:
✘ Normal reaction to light: A fixed pupil does not react.
✘ Use of pilocarpine drops: These constrict the pupil.
✘ Sleep: Not a feature of sleep.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Epilepsy patients should be advised to', '["Avoid all exercise", "Stop drugs once seizure-free for a week", "Take antiepileptic drugs regularly, avoid sleep deprivation and alcohol excess, and avoid swimming or bathing alone", "Drive straight away after a seizure"]'::jsonb, 2, '✔ Take antiepileptic drugs regularly, avoid sleep deprivation and alcohol excess, and avoid swimming or bathing alone: These reduce risk of seizures and injury.

Why the other options are wrong:
✘ Stop drugs once seizure-free for a week: Stopping suddenly can trigger status epilepticus.
✘ Drive straight away after a seizure: Driving rules restrict this.
✘ Avoid all exercise: Most exercise is safe with precautions.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Guillain–Barré syndrome typically presents with', '["Descending weakness starting in the eyes", "Sudden one-sided weakness", "Tremor at rest", "Ascending weakness starting in the legs after an infection, which can involve breathing muscles"]'::jsonb, 3, '✔ Ascending weakness starting in the legs after an infection, which can involve breathing muscles: Monitor vital capacity closely.

Why the other options are wrong:
✘ Descending weakness starting in the eyes: That suggests botulism or myasthenia.
✘ Tremor at rest: That is Parkinson''s.
✘ Sudden one-sided weakness: That is a stroke.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Bell''s palsy affects the', '["Spinal cord", "Optic nerve", "Trigeminal nerve, causing jaw pain", "Facial nerve, causing sudden one-sided facial weakness including the forehead"]'::jsonb, 3, '✔ Facial nerve, causing sudden one-sided facial weakness including the forehead: The eye on that side must be protected from drying.

Why the other options are wrong:
✘ Trigeminal nerve, causing jaw pain: That is trigeminal neuralgia.
✘ Optic nerve: Unrelated.
✘ Spinal cord: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Meningococcal septicaemia is recognised by', '["A blanching rash only", "Itchy wheals", "Rash only on the palms", "A purpuric rash that does not fade under pressure (glass test), fever and shock"]'::jsonb, 3, '✔ A purpuric rash that does not fade under pressure (glass test), fever and shock: Give antibiotics immediately.

Why the other options are wrong:
✘ A blanching rash only: A non-blanching rash is the warning sign.
✘ Itchy wheals: These suggest urticaria.
✘ Rash only on the palms: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A lumbar puncture is contraindicated when there is', '["Raised intracranial pressure with papilloedema or focal signs, until imaging is done", "Suspected meningitis without raised pressure", "Back pain only", "Normal CT scan"]'::jsonb, 0, '✔ Raised intracranial pressure with papilloedema or focal signs, until imaging is done: Removing CSF can cause brain herniation.

Why the other options are wrong:
✘ Suspected meningitis without raised pressure: LP helps diagnosis.
✘ Normal CT scan: LP can then be done.
✘ Back pain only: Not a contraindication.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with paraplegia needs bladder care because', '["The bladder becomes larger and works better", "The spinal injury interrupts bladder control, causing retention or incontinence", "It prevents eye problems", "It speeds walking recovery"]'::jsonb, 1, '✔ The spinal injury interrupts bladder control, causing retention or incontinence: Intermittent catheterisation is often used.

Why the other options are wrong:
✘ The bladder becomes larger and works better: Not the case.
✘ It prevents eye problems: Unrelated.
✘ It speeds walking recovery: Not the purpose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with glaucoma is prescribed timolol eye drops. The nurse should ask about', '["Food allergies only", "Hair colour", "Shoe size", "Asthma and heart problems"]'::jsonb, 3, '✔ Asthma and heart problems: Timolol is a beta blocker and is absorbed into the body.

Why the other options are wrong:
✘ Food allergies only: Not the main concern.
✘ Hair colour: Irrelevant.
✘ Shoe size: Irrelevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Retinal detachment is described by patients as', '["Itchy red eyes", "Tearing only", "Gradual cloudy vision over years", "Flashes of light, floaters and a curtain coming across the vision"]'::jsonb, 3, '✔ Flashes of light, floaters and a curtain coming across the vision: It needs urgent referral.

Why the other options are wrong:
✘ Itchy red eyes: Suggests conjunctivitis.
✘ Gradual cloudy vision over years: Suggests cataract.
✘ Tearing only: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After cataract surgery, the patient should avoid', '["Using prescribed eye drops", "Bending low, heavy lifting, rubbing the eye and getting water in the eye early on", "Attending follow-up", "Wearing the eye shield at night"]'::jsonb, 1, '✔ Bending low, heavy lifting, rubbing the eye and getting water in the eye early on: These raise eye pressure or risk infection.

Why the other options are wrong:
✘ Using prescribed eye drops: Drops are needed.
✘ Wearing the eye shield at night: The shield protects the eye.
✘ Attending follow-up: Follow-up is essential.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A foreign body in the ear that is an insect should first be', '["Ignored", "Removed with a hairpin at home", "Pushed in with a cotton bud", "Killed by instilling oil, then removed by a trained person"]'::jsonb, 3, '✔ Killed by instilling oil, then removed by a trained person: A live insect causes pain and damage.

Why the other options are wrong:
✘ Pushed in with a cotton bud: This drives it deeper.
✘ Removed with a hairpin at home: This causes injury.
✘ Ignored: It causes damage and pain.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ménière''s disease causes', '["Nosebleeds", "Episodes of vertigo, tinnitus, fluctuating hearing loss and fullness in the ear", "Painful red eye", "Loss of smell only"]'::jsonb, 1, '✔ Episodes of vertigo, tinnitus, fluctuating hearing loss and fullness in the ear: A low-salt diet may help.

Why the other options are wrong:
✘ Painful red eye: Unrelated.
✘ Nosebleeds: Unrelated.
✘ Loss of smell only: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Allergic rhinitis is best treated with', '["Surgery first", "Antibiotics", "Allergen avoidance, antihistamines and nasal steroid sprays", "Nothing"]'::jsonb, 2, '✔ Allergen avoidance, antihistamines and nasal steroid sprays: These reduce sneezing and congestion.

Why the other options are wrong:
✘ Antibiotics: It is not bacterial.
✘ Surgery first: Not first-line.
✘ Nothing: Treatment helps symptoms.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A child with a bead in the nose and unilateral foul nasal discharge should', '["Have the other nostril blocked and sniff hard", "Receive antibiotics only", "Be left alone", "Be referred for removal by a trained person"]'::jsonb, 3, '✔ Be referred for removal by a trained person: Blind attempts push it further back.

Why the other options are wrong:
✘ Have the other nostril blocked and sniff hard: This risks inhalation.
✘ Be left alone: It will cause infection.
✘ Receive antibiotics only: The object must be removed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After laryngectomy, the patient breathes through', '["A nasogastric tube", "The oesophagus", "A permanent tracheostomy (stoma) in the neck", "The nose and mouth as before"]'::jsonb, 2, '✔ A permanent tracheostomy (stoma) in the neck: The stoma must be protected from water and covered loosely.

Why the other options are wrong:
✘ The nose and mouth as before: The airway is separated from the mouth and nose.
✘ A nasogastric tube: That is for feeding.
✘ The oesophagus: Some learn oesophageal speech, but breathing is via the stoma.'),
('GNS 314 · Mental Health Nursing', 'The mental state examination includes', '["Family income", "Blood pressure and pulse only", "Appearance and behaviour, speech, mood and affect, thought, perception, cognition and insight", "Only the diagnosis made last year"]'::jsonb, 2, '✔ Appearance and behaviour, speech, mood and affect, thought, perception, cognition and insight: It is a snapshot of the patient''s mental state at interview.

Why the other options are wrong:
✘ Blood pressure and pulse only: These are physical observations.
✘ Family income: This belongs in the social history.
✘ Only the diagnosis made last year: The MSE describes the present state.'),
('GNS 314 · Mental Health Nursing', 'Insight in psychiatry refers to', '["Memory for recent events", "Intelligence level", "The patient''s awareness that he is ill and needs treatment", "Eyesight"]'::jsonb, 2, '✔ The patient''s awareness that he is ill and needs treatment: Poor insight often reduces adherence.

Why the other options are wrong:
✘ Intelligence level: Insight is not intelligence.
✘ Eyesight: Not the meaning.
✘ Memory for recent events: That is a cognitive function.'),
('GNS 314 · Mental Health Nursing', 'Flight of ideas is', '["Repeating the examiner''s words", "Rapid speech jumping from topic to topic with loose links, typical of mania", "Fixed false beliefs", "Poverty of speech"]'::jsonb, 1, '✔ Rapid speech jumping from topic to topic with loose links, typical of mania: Topics connect by rhymes or puns.

Why the other options are wrong:
✘ Poverty of speech: That is a negative symptom.
✘ Fixed false beliefs: Those are delusions.
✘ Repeating the examiner''s words: That is echolalia.'),
('GNS 314 · Mental Health Nursing', 'Thought blocking is', '["A sudden interruption of the train of thought, so the patient stops mid-sentence", "Remembering too much", "Talking too fast", "Refusing to answer politely"]'::jsonb, 0, '✔ A sudden interruption of the train of thought, so the patient stops mid-sentence: It is seen in schizophrenia.

Why the other options are wrong:
✘ Talking too fast: That is pressure of speech.
✘ Remembering too much: Not the meaning.
✘ Refusing to answer politely: Not the definition.'),
('GNS 314 · Mental Health Nursing', 'A patient who believes the television is talking about him has', '["Delusions of grandeur", "Obsessions", "Hallucinations of smell", "Delusions (or ideas) of reference"]'::jsonb, 3, '✔ Delusions (or ideas) of reference: He believes neutral events refer to him personally.

Why the other options are wrong:
✘ Delusions of grandeur: These are beliefs of special importance or power.
✘ Hallucinations of smell: Not the description.
✘ Obsessions: Not the description.'),
('GNS 314 · Mental Health Nursing', 'Catatonia may present with', '["Stupor, mutism, rigidity and maintaining odd postures (waxy flexibility)", "Excessive appetite", "Pinpoint pupils", "Increased talking and laughing"]'::jsonb, 0, '✔ Stupor, mutism, rigidity and maintaining odd postures (waxy flexibility): Risks include dehydration and pressure sores.

Why the other options are wrong:
✘ Increased talking and laughing: Not typical.
✘ Pinpoint pupils: Suggests opioids.
✘ Excessive appetite: Not typical.'),
('GNS 314 · Mental Health Nursing', 'The nurse caring for a suspicious (paranoid) patient should', '["Touch him suddenly from behind", "Joke about his beliefs", "Hide medication in food without telling him", "Be honest, consistent, and avoid whispering or laughing near him"]'::jsonb, 3, '✔ Be honest, consistent, and avoid whispering or laughing near him: Trust is built through reliability.

Why the other options are wrong:
✘ Joke about his beliefs: This increases suspicion.
✘ Hide medication in food without telling him: This destroys trust and is unlawful without due process.
✘ Touch him suddenly from behind: This may be seen as a threat.'),
('GNS 314 · Mental Health Nursing', 'When a patient becomes aggressive, the nurse should first', '["Shout back louder", "Stay calm, keep a safe distance, speak softly and try de-escalation", "Block the only exit and argue", "Turn her back on him"]'::jsonb, 1, '✔ Stay calm, keep a safe distance, speak softly and try de-escalation: Physical intervention is a last resort.

Why the other options are wrong:
✘ Shout back louder: This escalates the situation.
✘ Turn her back on him: This is unsafe.
✘ Block the only exit and argue: Always keep an exit and avoid confrontation.'),
('GNS 314 · Mental Health Nursing', 'Generalised anxiety disorder is characterised by', '["Sudden attacks lasting minutes only", "Fear of one specific object", "Excessive uncontrollable worry about many things for months, with tension and poor sleep", "Hallucinations"]'::jsonb, 2, '✔ Excessive uncontrollable worry about many things for months, with tension and poor sleep: CBT and SSRIs are used.

Why the other options are wrong:
✘ Sudden attacks lasting minutes only: That describes panic attacks.
✘ Fear of one specific object: That is a specific phobia.
✘ Hallucinations: Not a feature.'),
('GNS 314 · Mental Health Nursing', 'A panic attack is best managed at the time by', '["Leaving the person alone", "Staying with the person, speaking calmly and encouraging slow breathing", "Telling the person they are dying", "Asking rapid complex questions"]'::jsonb, 1, '✔ Staying with the person, speaking calmly and encouraging slow breathing: Symptoms peak within about 10 minutes.

Why the other options are wrong:
✘ Leaving the person alone: This increases fear.
✘ Telling the person they are dying: This worsens panic.
✘ Asking rapid complex questions: This adds to distress.'),
('GNS 314 · Mental Health Nursing', 'Selective serotonin reuptake inhibitors (SSRIs) such as fluoxetine usually begin to lift mood after about', '["1 hour", "6 months", "Never", "2–4 weeks"]'::jsonb, 3, '✔ 2–4 weeks: Patients should be told so they do not stop early.

Why the other options are wrong:
✘ 1 hour: Antidepressants do not work this fast.
✘ 6 months: Benefit usually appears earlier.
✘ Never: They are effective for many.'),
('GNS 314 · Mental Health Nursing', 'Patients on monoamine oxidase inhibitors must avoid tyramine-rich foods because', '["These foods cause hypoglycaemia", "These foods stop the drug working only", "They can cause a dangerous hypertensive crisis", "These foods are fattening"]'::jsonb, 2, '✔ They can cause a dangerous hypertensive crisis: Examples are aged cheese, cured meats and fermented foods.

Why the other options are wrong:
✘ These foods cause hypoglycaemia: Not the reason.
✘ These foods are fattening: Not the reason.
✘ These foods stop the drug working only: The danger is high BP.'),
('GNS 314 · Mental Health Nursing', 'Alcohol dependence is screened for with the CAGE questionnaire, which asks about', '["Cough, Appetite, Gait, Energy", "Cutting down, Annoyance, Guilt and Eye-openers", "Calories, Age, Gender, Exercise", "Cholesterol, Alcohol, Glucose, Eyes"]'::jsonb, 1, '✔ Cutting down, Annoyance, Guilt and Eye-openers: Two or more positive answers suggest dependence.

Why the other options are wrong:
✘ Calories, Age, Gender, Exercise: Not CAGE.
✘ Cough, Appetite, Gait, Energy: Not CAGE.
✘ Cholesterol, Alcohol, Glucose, Eyes: Not CAGE.'),
('GNS 314 · Mental Health Nursing', 'Cannabis use in vulnerable young people is linked to', '["Improved memory", "Better exam results", "Psychosis", "Cure of depression"]'::jsonb, 2, '✔ Psychosis: Heavy use raises the risk of schizophrenia-like illness.

Why the other options are wrong:
✘ Improved memory: It impairs memory.
✘ Better exam results: Not supported.
✘ Cure of depression: Not supported.'),
('GNS 314 · Mental Health Nursing', 'Mental health legislation in Nigeria governing compulsory treatment has long been the', '["Lunacy Act of 1958, now replaced by the National Mental Health Act 2021", "Public Health Act only", "Nursing and Midwifery Act", "Child Rights Act"]'::jsonb, 0, '✔ Lunacy Act of 1958, now replaced by the National Mental Health Act 2021: The new law emphasises rights and community care.

Why the other options are wrong:
✘ Nursing and Midwifery Act: That regulates nurses.
✘ Child Rights Act: That protects children.
✘ Public Health Act only: Not the mental health law.'),
('GNS 314 · Mental Health Nursing', 'Autism spectrum disorder is characterised by', '["Difficulties in social communication and restricted, repetitive behaviours from early childhood", "Hallucinations in adulthood", "High fever", "Memory loss in old age"]'::jsonb, 0, '✔ Difficulties in social communication and restricted, repetitive behaviours from early childhood: Early support helps development.

Why the other options are wrong:
✘ Hallucinations in adulthood: Not a defining feature.
✘ High fever: Not a feature.
✘ Memory loss in old age: Suggests dementia.'),
('GNS 314 · Mental Health Nursing', 'ADHD in children is characterised by', '["Inattention, hyperactivity and impulsivity across settings", "Hallucinations", "Low mood only", "Fear of strangers in infancy"]'::jsonb, 0, '✔ Inattention, hyperactivity and impulsivity across settings: Behaviour support and sometimes methylphenidate help.

Why the other options are wrong:
✘ Low mood only: That suggests depression.
✘ Hallucinations: Not typical.
✘ Fear of strangers in infancy: Normal development.'),
('GST 310 · Management, Ethics & Professional Practice', 'The ethical principle of non-maleficence means', '["Tell the truth", "Do good", "Do no harm", "Be fair to all"]'::jsonb, 2, '✔ Do no harm: For example, checking allergies before giving a drug.

Why the other options are wrong:
✘ Do good: That is beneficence.
✘ Be fair to all: That is justice.
✘ Tell the truth: That is veracity.'),
('GST 310 · Management, Ethics & Professional Practice', 'Veracity in nursing ethics means', '["Keeping promises", "Fair distribution of resources", "Telling the truth", "Respecting choices"]'::jsonb, 2, '✔ Telling the truth: Patients have a right to honest information.

Why the other options are wrong:
✘ Keeping promises: That is fidelity.
✘ Fair distribution of resources: That is justice.
✘ Respecting choices: That is autonomy.'),
('GST 310 · Management, Ethics & Professional Practice', 'Fidelity means', '["Telling the truth", "Doing no harm", "Keeping promises and being faithful to commitments", "Respecting choices"]'::jsonb, 2, '✔ Keeping promises and being faithful to commitments: For example, returning to the patient when you said you would.

Why the other options are wrong:
✘ Telling the truth: That is veracity.
✘ Respecting choices: That is autonomy.
✘ Doing no harm: That is non-maleficence.'),
('GST 310 · Management, Ethics & Professional Practice', 'The nurse''s code of conduct requires nurses to', '["Accept gifts that influence care", "Share patient details online", "Practise without a valid licence", "Act in the best interests of patients, respect dignity and confidentiality, and maintain competence"]'::jsonb, 3, '✔ Act in the best interests of patients, respect dignity and confidentiality, and maintain competence: The code is set by the NMCN.

Why the other options are wrong:
✘ Accept gifts that influence care: This is unethical.
✘ Practise without a valid licence: Registration must be current.
✘ Share patient details online: This breaches confidentiality.'),
('GST 310 · Management, Ethics & Professional Practice', 'Practising nursing without a current NMCN licence', '["Is fine in private hospitals", "Is required by law", "Is allowed for experienced nurses", "Is illegal and can lead to sanctions"]'::jsonb, 3, '✔ Is illegal and can lead to sanctions: Licences must be renewed on time.

Why the other options are wrong:
✘ Is allowed for experienced nurses: No exemption exists.
✘ Is fine in private hospitals: Applies everywhere.
✘ Is required by law: Registration is required, not practice without it.'),
('GST 310 · Management, Ethics & Professional Practice', 'Professional misconduct cases against nurses in Nigeria are heard by the', '["Any police officer", "Nursing and Midwifery Council''s disciplinary tribunal or investigating panel", "The patient''s family", "The hospital cleaner"]'::jsonb, 1, '✔ Nursing and Midwifery Council''s disciplinary tribunal or investigating panel: It can caution, suspend or remove names from the register.

Why the other options are wrong:
✘ The patient''s family: Families may complain but do not judge.
✘ The hospital cleaner: Not appropriate.
✘ Any police officer: Professional discipline is a council matter.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nurse who is unsure about a doctor''s prescription should', '["Change the dose herself", "Ask the patient to decide", "Question it with the prescriber before giving the drug", "Give it because the doctor ordered it"]'::jsonb, 2, '✔ Question it with the prescriber before giving the drug: Nurses are accountable for what they administer.

Why the other options are wrong:
✘ Give it because the doctor ordered it: Following an unsafe order is not a defence.
✘ Change the dose herself: Nurses do not alter prescriptions.
✘ Ask the patient to decide: The prescriber must clarify.'),
('GST 310 · Management, Ethics & Professional Practice', 'Vicarious liability means', '["The employer can be held responsible for the negligent acts of employees done in the course of their work", "No one is responsible", "Only students are liable", "Patients are liable for nurses'' errors"]'::jsonb, 0, '✔ The employer can be held responsible for the negligent acts of employees done in the course of their work: The employee remains personally accountable too.

Why the other options are wrong:
✘ Patients are liable for nurses'' errors: Not the meaning.
✘ No one is responsible: Not the meaning.
✘ Only students are liable: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'Defamation in writing is called', '["Battery", "Assault", "Libel", "Slander"]'::jsonb, 2, '✔ Libel: Spoken defamation is slander.

Why the other options are wrong:
✘ Slander: Slander is spoken.
✘ Battery: Battery is unlawful touching.
✘ Assault: Assault is a threat of harm.'),
('GST 310 · Management, Ethics & Professional Practice', 'Motivation theory by Herzberg describes', '["Hygiene factors (pay, conditions) that prevent dissatisfaction and motivators (recognition, achievement) that increase satisfaction", "Classical conditioning", "Only physiological needs", "Theory X and Theory Y"]'::jsonb, 0, '✔ Hygiene factors (pay, conditions) that prevent dissatisfaction and motivators (recognition, achievement) that increase satisfaction: Managers need both.

Why the other options are wrong:
✘ Only physiological needs: That is part of Maslow.
✘ Theory X and Theory Y: That is McGregor.
✘ Classical conditioning: That is Pavlov.'),
('GST 310 · Management, Ethics & Professional Practice', 'McGregor''s Theory Y manager assumes that workers', '["Enjoy work, seek responsibility and are self-motivated", "Work only for money", "Dislike work and must be forced", "Cannot be trusted at all"]'::jsonb, 0, '✔ Enjoy work, seek responsibility and are self-motivated: Theory X assumes workers dislike work and need control.

Why the other options are wrong:
✘ Dislike work and must be forced: That is Theory X.
✘ Work only for money: Not Theory Y.
✘ Cannot be trusted at all: Theory X view.'),
('GST 310 · Management, Ethics & Professional Practice', 'A duty roster should be', '["Based on favouritism", "Kept secret", "Planned in advance, fair, matched to patient needs and skill mix, and published early", "Changed daily without notice"]'::jsonb, 2, '✔ Planned in advance, fair, matched to patient needs and skill mix, and published early: It reduces conflict and ensures safe staffing.

Why the other options are wrong:
✘ Changed daily without notice: This causes conflict.
✘ Based on favouritism: Unfair.
✘ Kept secret: Staff need to know.'),
('GST 310 · Management, Ethics & Professional Practice', 'Conflict on a ward is best resolved by', '["Gossip", "Always forcing one side to win", "Collaboration, in which both sides work together for a mutually acceptable solution", "Ignoring it"]'::jsonb, 2, '✔ Collaboration, in which both sides work together for a mutually acceptable solution: Avoidance leaves problems unresolved.

Why the other options are wrong:
✘ Ignoring it: Conflict tends to grow.
✘ Always forcing one side to win: This creates resentment.
✘ Gossip: Gossip worsens conflict.'),
('GST 310 · Management, Ethics & Professional Practice', 'Quality assurance in nursing involves', '["Punishing staff for every error", "Doing nothing once standards are written", "Only buying expensive equipment", "Setting standards, measuring care against them and acting on the results"]'::jsonb, 3, '✔ Setting standards, measuring care against them and acting on the results: Audit is a key tool.

Why the other options are wrong:
✘ Doing nothing once standards are written: Measurement and action are needed.
✘ Only buying expensive equipment: Quality is about care processes and outcomes.
✘ Punishing staff for every error: A learning culture improves quality.'),
('GST 310 · Management, Ethics & Professional Practice', 'Clinical audit is', '["Blaming staff", "Reviewing care against agreed standards to improve it, then re-auditing", "A financial check only", "A form of research to create new knowledge"]'::jsonb, 1, '✔ Reviewing care against agreed standards to improve it, then re-auditing: It closes the audit loop.

Why the other options are wrong:
✘ A financial check only: Financial audit is different.
✘ A form of research to create new knowledge: Audit measures practice against existing standards.
✘ Blaming staff: It is about improvement.'),
('GST 310 · Management, Ethics & Professional Practice', 'Continuing professional development for nurses is required to', '["Avoid working", "Maintain and update knowledge and skills, and renew the licence", "Earn extra money only", "Replace basic training"]'::jsonb, 1, '✔ Maintain and update knowledge and skills, and renew the licence: The NMCN requires CPD points for renewal.

Why the other options are wrong:
✘ Avoid working: Not the purpose.
✘ Replace basic training: It builds on it.
✘ Earn extra money only: It is a professional requirement.'),
('GST 310 · Management, Ethics & Professional Practice', 'An effective nurse leader is one who', '["Communicates clearly, supports the team and adapts style to the situation", "Never listens to staff", "Uses one rigid style for every situation", "Avoids decisions"]'::jsonb, 0, '✔ Communicates clearly, supports the team and adapts style to the situation: Situational leadership fits the style to staff readiness.

Why the other options are wrong:
✘ Uses one rigid style for every situation: Flexibility is more effective.
✘ Never listens to staff: Listening builds trust.
✘ Avoids decisions: Leaders must decide.'),
('GST 310 · Management, Ethics & Professional Practice', 'Accountability in nursing means', '["Blaming others for errors", "Being answerable for one''s actions and decisions", "Counting money in the ward", "Following orders without thinking"]'::jsonb, 1, '✔ Being answerable for one''s actions and decisions: Nurses account to patients, employers, the council and the law.

Why the other options are wrong:
✘ Blaming others for errors: The opposite.
✘ Following orders without thinking: Nurses must use judgement.
✘ Counting money in the ward: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'The International Council of Nurses (ICN) is', '["A drug company", "A hospital in Geneva", "The Nigerian licensing body", "A federation of national nurses'' associations that sets the ICN Code of Ethics for Nurses"]'::jsonb, 3, '✔ A federation of national nurses'' associations that sets the ICN Code of Ethics for Nurses: It represents nursing worldwide.

Why the other options are wrong:
✘ The Nigerian licensing body: That is the NMCN.
✘ A hospital in Geneva: It is an organisation, not a hospital.
✘ A drug company: Unrelated.'),
('GST 310 · Management, Ethics & Professional Practice', 'The National Association of Nigeria Nurses and Midwives (NANNM) is', '["The regulatory council", "A government ministry", "A university", "The professional association and union representing nurses and midwives in Nigeria"]'::jsonb, 3, '✔ The professional association and union representing nurses and midwives in Nigeria: It advocates for members'' welfare and standards.

Why the other options are wrong:
✘ The regulatory council: The NMCN regulates.
✘ A university: Not a university.
✘ A government ministry: It is an association.'),
('Midwifery · Care of the Newborn', 'The Apgar score is assessed at', '["At discharge only", "1 minute and 5 minutes after birth, and at 10 minutes if low", "Before birth", "Only at 24 hours"]'::jsonb, 1, '✔ 1 minute and 5 minutes after birth, and at 10 minutes if low: It scores heart rate, breathing, tone, reflex irritability and colour.

Why the other options are wrong:
✘ Only at 24 hours: It is an immediate assessment.
✘ Before birth: It assesses the baby after birth.
✘ At discharge only: Too late to guide resuscitation.'),
('Midwifery · Care of the Newborn', 'The first step in helping a baby who is not breathing at birth is to', '["Hold the baby upside down and slap it", "Dry and stimulate the baby, keep warm and position the airway", "Wait 5 minutes to see if breathing starts", "Give oxygen through a nasal cannula only"]'::jsonb, 1, '✔ Dry and stimulate the baby, keep warm and position the airway: If still not breathing, start bag-and-mask ventilation within the "golden minute".

Why the other options are wrong:
✘ Hold the baby upside down and slap it: This is harmful.
✘ Give oxygen through a nasal cannula only: Ventilation is needed if not breathing.
✘ Wait 5 minutes to see if breathing starts: Delay causes brain injury.'),
('Midwifery · Care of the Newborn', 'Bag-and-mask ventilation of a newborn is given at about', '["40–60 breaths per minute", "10 breaths per minute", "120 breaths per minute", "5 breaths per minute"]'::jsonb, 0, '✔ 40–60 breaths per minute: Watch for the chest to rise and the heart rate to improve.

Why the other options are wrong:
✘ 10 breaths per minute: Too slow.
✘ 120 breaths per minute: Too fast.
✘ 5 breaths per minute: Far too slow.'),
('Midwifery · Care of the Newborn', 'Chest compressions in newborn resuscitation start if the heart rate stays below', '["60 per minute despite 30 seconds of effective ventilation", "100 per minute", "120 per minute", "160 per minute"]'::jsonb, 0, '✔ 60 per minute despite 30 seconds of effective ventilation: The ratio is 3 compressions to 1 breath.

Why the other options are wrong:
✘ 160 per minute: This is normal.
✘ 120 per minute: Ventilation, not compressions, is needed.
✘ 100 per minute: Continue ventilating.'),
('Midwifery · Care of the Newborn', 'Delayed cord clamping in a well baby means waiting', '["At least 1–3 minutes after birth", "30 minutes", "No time at all in every case", "Until the placenta is delivered always"]'::jsonb, 0, '✔ At least 1–3 minutes after birth: It improves the baby''s iron stores.

Why the other options are wrong:
✘ 30 minutes: Not the recommendation.
✘ No time at all in every case: Immediate clamping is only for babies needing resuscitation when delay is not possible.
✘ Until the placenta is delivered always: Not required.'),
('Midwifery · Care of the Newborn', 'Eye prophylaxis at birth with tetracycline ointment prevents', '["Retinoblastoma", "Cataract", "Squint", "Ophthalmia neonatorum from gonorrhoea and chlamydia"]'::jsonb, 3, '✔ Ophthalmia neonatorum from gonorrhoea and chlamydia: It is applied within an hour of birth.

Why the other options are wrong:
✘ Cataract: Unrelated.
✘ Squint: Unrelated.
✘ Retinoblastoma: Unrelated.'),
('Midwifery · Care of the Newborn', 'Hypoglycaemia in a newborn may present with', '["Jitteriness, poor feeding, lethargy, apnoea or fits", "High fever only", "Rash on the cheeks", "Strong cry and vigorous feeding"]'::jsonb, 0, '✔ Jitteriness, poor feeding, lethargy, apnoea or fits: Babies of diabetic mothers and LBW babies are at high risk; feed early.

Why the other options are wrong:
✘ High fever only: Not typical.
✘ Rash on the cheeks: Not typical.
✘ Strong cry and vigorous feeding: These are reassuring.'),
('Midwifery · Care of the Newborn', 'Physiological jaundice in a term baby typically', '["Causes pale stools", "Appears in the first hours of life", "Lasts for 3 months", "Appears after 24 hours, peaks around day 3–5 and fades by about 2 weeks"]'::jsonb, 3, '✔ Appears after 24 hours, peaks around day 3–5 and fades by about 2 weeks: The immature liver handles bilirubin slowly.

Why the other options are wrong:
✘ Appears in the first hours of life: That is pathological.
✘ Lasts for 3 months: Prolonged jaundice needs investigation.
✘ Causes pale stools: Pale stools suggest biliary atresia.'),
('Midwifery · Care of the Newborn', 'A low-birth-weight baby is one weighing less than', '["4 kg", "3.5 kg", "2.5 kg at birth regardless of gestation", "1 kg only"]'::jsonb, 2, '✔ 2.5 kg at birth regardless of gestation: Very low birth weight is under 1.5 kg.

Why the other options are wrong:
✘ 3.5 kg: This is normal.
✘ 4 kg: This is normal or large.
✘ 1 kg only: That is extremely low birth weight.'),
('Midwifery · Care of the Newborn', 'Preterm babies are at particular risk of', '["Early teething", "Excess fat stores", "Overgrowth", "Hypothermia, hypoglycaemia, respiratory distress, infection and jaundice"]'::jsonb, 3, '✔ Hypothermia, hypoglycaemia, respiratory distress, infection and jaundice: They have little fat, immature lungs and weak immunity.

Why the other options are wrong:
✘ Overgrowth: Not a typical risk.
✘ Early teething: Unrelated.
✘ Excess fat stores: They lack fat.'),
('Midwifery · Care of the Newborn', 'Ophthalmia neonatorum is defined as', '["A squint in infancy", "Normal tears", "Conjunctivitis with discharge in the first 28 days of life", "Cataract at birth"]'::jsonb, 2, '✔ Conjunctivitis with discharge in the first 28 days of life: Gonococcal infection can blind within days.

Why the other options are wrong:
✘ Cataract at birth: Unrelated.
✘ A squint in infancy: Unrelated.
✘ Normal tears: Not the definition.'),
('Midwifery · Care of the Newborn', 'Erb''s palsy results from injury to the', '["Facial nerve", "Spinal cord", "Upper brachial plexus (C5–C6), often from shoulder dystocia", "Sciatic nerve"]'::jsonb, 2, '✔ Upper brachial plexus (C5–C6), often from shoulder dystocia: The arm hangs limp in the "waiter''s tip" position.

Why the other options are wrong:
✘ Facial nerve: That causes facial palsy.
✘ Spinal cord: Not the cause.
✘ Sciatic nerve: Affects the leg.'),
('Midwifery · Care of the Newborn', 'A neural tube defect with an exposed sac at birth should be', '["Compressed with a tight bandage", "Left uncovered to dry", "Bathed in hot water", "Covered with a sterile, moist, non-adherent dressing and the baby nursed prone until surgery"]'::jsonb, 3, '✔ Covered with a sterile, moist, non-adherent dressing and the baby nursed prone until surgery: This protects the sac from infection and injury.

Why the other options are wrong:
✘ Left uncovered to dry: Drying damages it.
✘ Bathed in hot water: Harmful.
✘ Compressed with a tight bandage: Pressure damages the sac.'),
('Midwifery · Care of the Newborn', 'A newborn who vomits bile-stained (green) fluid should be', '["Referred urgently, as it suggests intestinal obstruction", "Given formula feeds", "Reassured as normal posseting", "Treated with gripe water"]'::jsonb, 0, '✔ Referred urgently, as it suggests intestinal obstruction: Malrotation with volvulus is an emergency.

Why the other options are wrong:
✘ Given formula feeds: Not appropriate.
✘ Reassured as normal posseting: Green vomit is never normal.
✘ Treated with gripe water: Not appropriate.'),
('Midwifery · Puerperium & Breastfeeding', 'The puerperium lasts', '["About 6 weeks after delivery", "6 months", "1 year", "6 days"]'::jsonb, 0, '✔ About 6 weeks after delivery: The reproductive organs return to the non-pregnant state.

Why the other options are wrong:
✘ 6 months: Too long.
✘ 6 days: Too short.
✘ 1 year: Too long.'),
('Midwifery · Puerperium & Breastfeeding', 'Breast engorgement is relieved by', '["Frequent feeding or expression, correct attachment and warm compresses before feeds", "Restricting fluids", "Binding the breasts tightly", "Stopping breastfeeding"]'::jsonb, 0, '✔ Frequent feeding or expression, correct attachment and warm compresses before feeds: Cold compresses after feeds reduce swelling.

Why the other options are wrong:
✘ Stopping breastfeeding: This worsens engorgement and risks mastitis.
✘ Binding the breasts tightly: This can block ducts.
✘ Restricting fluids: Not helpful.'),
('Midwifery · Puerperium & Breastfeeding', 'Mastitis is managed with', '["Surgery first", "Ice packs alone", "Stopping feeds from that breast completely", "Continued breastfeeding or expressing, antibiotics if infective, analgesia and rest"]'::jsonb, 3, '✔ Continued breastfeeding or expressing, antibiotics if infective, analgesia and rest: Emptying the breast is key.

Why the other options are wrong:
✘ Stopping feeds from that breast completely: Milk stasis worsens it.
✘ Surgery first: Only an abscess needs drainage.
✘ Ice packs alone: Not enough.'),
('Midwifery · Puerperium & Breastfeeding', 'Cracked nipples are mainly caused by', '["Colostrum", "Washing with water", "Poor attachment of the baby at the breast", "Breastfeeding too often"]'::jsonb, 2, '✔ Poor attachment of the baby at the breast: Correcting the position helps healing.

Why the other options are wrong:
✘ Breastfeeding too often: Frequent feeding is normal.
✘ Washing with water: Plain water is fine.
✘ Colostrum: Colostrum does not crack nipples.'),
('Midwifery · Puerperium & Breastfeeding', 'Postpartum "blues" differ from postnatal depression because the blues', '["Are rare", "Involve hallucinations", "Last for months", "Are common, start around day 3–5 and settle within about 2 weeks"]'::jsonb, 3, '✔ Are common, start around day 3–5 and settle within about 2 weeks: Symptoms lasting longer need assessment for depression.

Why the other options are wrong:
✘ Last for months: That suggests depression.
✘ Involve hallucinations: That suggests puerperal psychosis.
✘ Are rare: The blues affect many women.'),
('Midwifery · Puerperium & Breastfeeding', 'Puerperal psychosis is', '["Mild tearfulness for a day", "A breastfeeding problem", "A psychiatric emergency with sudden onset of confusion, mania or psychosis, usually in the first 2 weeks after birth", "Normal tiredness"]'::jsonb, 2, '✔ A psychiatric emergency with sudden onset of confusion, mania or psychosis, usually in the first 2 weeks after birth: Risk to mother and baby needs urgent admission.

Why the other options are wrong:
✘ Normal tiredness: It is severe illness.
✘ Mild tearfulness for a day: That is the blues.
✘ A breastfeeding problem: It is a mental illness.'),
('Midwifery · Puerperium & Breastfeeding', 'Secondary postpartum haemorrhage on day 10 is most often due to', '["Retained products of conception or infection", "Rest", "Normal lochia rubra", "Breastfeeding"]'::jsonb, 0, '✔ Retained products of conception or infection: Assess, give antibiotics and evacuate if needed.

Why the other options are wrong:
✘ Normal lochia rubra: Lochia by day 10 should be serosa or alba.
✘ Breastfeeding: Breastfeeding helps the uterus contract.
✘ Rest: Unrelated.'),
('Midwifery · Puerperium & Breastfeeding', 'Which statement correctly describes exclusive breastfeeding?', '["Giving only breast milk, with no water, other liquids or solids, except medicines, vitamins or ORS", "Breast milk plus herbal teas", "Breast milk plus water in hot weather", "Breast milk plus formula at night"]'::jsonb, 0, '✔ Giving only breast milk, with no water, other liquids or solids, except medicines, vitamins or ORS: It is recommended for the first 6 months.

Why the other options are wrong:
✘ Breast milk plus water in hot weather: Water is not needed.
✘ Breast milk plus formula at night: That is mixed feeding.
✘ Breast milk plus herbal teas: Not exclusive.'),
('Midwifery · Puerperium & Breastfeeding', 'Foremilk and hindmilk differ in that hindmilk', '["Has more water and less fat", "Is richer in fat and comes at the end of a feed", "Has no nutritional value", "Comes only from the left breast"]'::jsonb, 1, '✔ Is richer in fat and comes at the end of a feed: Letting the baby finish the first breast ensures it gets hindmilk.

Why the other options are wrong:
✘ Has more water and less fat: That is foremilk.
✘ Has no nutritional value: Hindmilk is very nutritious.
✘ Comes only from the left breast: Both breasts produce it.'),
('Midwifery · Family Planning & Reproductive Health', 'For best effect, when should levonorgestrel emergency contraception be taken?', '["Two weeks after sex", "Every day as regular contraception", "Only after a missed period", "As soon as possible, within 72 hours of unprotected sex"]'::jsonb, 3, '✔ As soon as possible, within 72 hours of unprotected sex: A copper IUCD inserted within 5 days is even more effective.

Why the other options are wrong:
✘ Only after a missed period: Then it is too late.
✘ Every day as regular contraception: It is not for regular use.
✘ Two weeks after sex: Too late.'),
('Midwifery · Family Planning & Reproductive Health', 'The copper IUCD can be used as emergency contraception if inserted within', '["6 hours only", "30 days", "5 days of unprotected intercourse", "Never; it is not suitable"]'::jsonb, 2, '✔ 5 days of unprotected intercourse: It also provides long-term contraception.

Why the other options are wrong:
✘ 6 hours only: It works much longer.
✘ 30 days: Too late.
✘ Never; it is not suitable: It is the most effective emergency method.'),
('Midwifery · Family Planning & Reproductive Health', 'Depo-Provera (DMPA) injections are given every', '["3 months (12–13 weeks)", "Every month", "Every week", "Every year"]'::jsonb, 0, '✔ 3 months (12–13 weeks): Return of fertility may be delayed by several months.

Why the other options are wrong:
✘ Every month: That is a monthly combined injectable.
✘ Every year: Too long.
✘ Every week: Too often.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman on the combined pill misses two pills in a row. She should', '["Take all missed pills plus double the next day", "Take the most recent missed pill now, continue the pack, and use condoms for 7 days, with emergency contraception if needed per guidance", "Stop the pill altogether", "Do nothing"]'::jsonb, 1, '✔ Take the most recent missed pill now, continue the pack, and use condoms for 7 days, with emergency contraception if needed per guidance: The risk is highest in the first week of the pack.

Why the other options are wrong:
✘ Stop the pill altogether: Not appropriate.
✘ Take all missed pills plus double the next day: Taking only one now is advised.
✘ Do nothing: Protection may be lost.'),
('Midwifery · Family Planning & Reproductive Health', 'Vasectomy involves', '["Cutting and tying the vas deferens", "Blocking the urethra", "Removing the testes", "Removing the prostate"]'::jsonb, 0, '✔ Cutting and tying the vas deferens: Semen is still produced but contains no sperm after clearance.

Why the other options are wrong:
✘ Removing the testes: Testes are not removed.
✘ Blocking the urethra: Not the procedure.
✘ Removing the prostate: Not the procedure.'),
('Midwifery · Family Planning & Reproductive Health', 'Infertility is defined as', '["Any miscarriage", "Failure after one month", "Having many children", "Failure to conceive after 12 months of regular unprotected intercourse"]'::jsonb, 3, '✔ Failure to conceive after 12 months of regular unprotected intercourse: Both partners should be assessed.

Why the other options are wrong:
✘ Failure after one month: Too short.
✘ Any miscarriage: Not infertility.
✘ Having many children: Not infertility.'),
('Midwifery · Family Planning & Reproductive Health', 'A common cause of female infertility in Nigeria is', '["Breastfeeding a previous child for years only", "Too much exercise only", "Eating vegetables", "Tubal blockage from pelvic infection"]'::jsonb, 3, '✔ Tubal blockage from pelvic infection: Prompt treatment of STIs and post-abortion infections prevents it.

Why the other options are wrong:
✘ Too much exercise only: Not the commonest.
✘ Eating vegetables: Unrelated.
✘ Breastfeeding a previous child for years only: Not the commonest.'),
('Midwifery · Family Planning & Reproductive Health', 'Seminal fluid analysis is done after abstaining from sex for about', '["2–5 days", "1 hour", "No abstinence needed", "3 months"]'::jsonb, 0, '✔ 2–5 days: The specimen reaches the lab within an hour, kept at body temperature.

Why the other options are wrong:
✘ 1 hour: Too short.
✘ 3 months: Too long.
✘ No abstinence needed: Abstinence standardises the sample.'),
('Midwifery · Family Planning & Reproductive Health', 'Female genital mutilation is harmful because it causes', '["Better hygiene", "Improved fertility", "Easier childbirth", "Bleeding, infection, painful sex, obstructed labour and fistula"]'::jsonb, 3, '✔ Bleeding, infection, painful sex, obstructed labour and fistula: It is a violation of human rights and illegal in Nigeria.

Why the other options are wrong:
✘ Improved fertility: It does not.
✘ Easier childbirth: It makes childbirth harder.
✘ Better hygiene: It does not.'),
('Midwifery · Family Planning & Reproductive Health', 'Menopause is confirmed when a woman has had no periods for', '["5 years", "1 month", "3 months only", "12 consecutive months"]'::jsonb, 3, '✔ 12 consecutive months: Hot flushes, night sweats and vaginal dryness are common.

Why the other options are wrong:
✘ 1 month: Too short.
✘ 3 months only: Too short.
✘ 5 years: Not required.'),
('Midwifery · Family Planning & Reproductive Health', 'Dysmenorrhoea is', '["Bleeding between periods", "Painful menstruation", "Heavy periods", "Absence of periods"]'::jsonb, 1, '✔ Painful menstruation: NSAIDs and heat help primary dysmenorrhoea.

Why the other options are wrong:
✘ Absence of periods: That is amenorrhoea.
✘ Heavy periods: That is menorrhagia.
✘ Bleeding between periods: That is intermenstrual bleeding.'),
('Midwifery · Drugs in Midwifery', 'Misoprostol is given for PPH prevention where oxytocin is unavailable at a dose of', '["1 g IV", "600 micrograms orally", "4 g IV", "10 IU IM"]'::jsonb, 1, '✔ 600 micrograms orally: It is heat-stable and useful in home or community births.

Why the other options are wrong:
✘ 10 IU IM: That is the oxytocin dose.
✘ 1 g IV: That is tranexamic acid.
✘ 4 g IV: That is the magnesium loading dose.'),
('Midwifery · Drugs in Midwifery', 'The loading dose of magnesium sulphate (Pritchard regimen) is', '["4 g IV slowly plus 10 g IM (5 g in each buttock)", "40 g IV fast", "10 IU IM", "1 g orally"]'::jsonb, 0, '✔ 4 g IV slowly plus 10 g IM (5 g in each buttock): Maintenance is 5 g IM every 4 hours in alternate buttocks, with checks before each dose.

Why the other options are wrong:
✘ 1 g orally: Not the regimen.
✘ 40 g IV fast: Dangerous.
✘ 10 IU IM: That is oxytocin.'),
('Midwifery · Drugs in Midwifery', 'Corticosteroids given to a woman in preterm labour help the baby by', '["Treating maternal malaria", "Maturing the fetal lungs and reducing respiratory distress and brain bleeds", "Stopping contractions", "Increasing birth weight greatly"]'::jsonb, 1, '✔ Maturing the fetal lungs and reducing respiratory distress and brain bleeds: Dexamethasone or betamethasone is given between 24 and 34 weeks.

Why the other options are wrong:
✘ Stopping contractions: Steroids are not tocolytics.
✘ Treating maternal malaria: Not their role.
✘ Increasing birth weight greatly: Not their purpose.'),
('Midwifery · Drugs in Midwifery', 'Nifedipine in preterm labour is used to', '["Induce labour", "Relax the uterus and delay delivery (tocolysis)", "Treat PPH", "Mature the lungs"]'::jsonb, 1, '✔ Relax the uterus and delay delivery (tocolysis): Time is gained for steroids and transfer.

Why the other options are wrong:
✘ Induce labour: The opposite.
✘ Treat PPH: Not used.
✘ Mature the lungs: Steroids do this.'),
('GNS 124 · Microbiology & Infection Control', 'Standard precautions should be applied', '["Only when the patient looks ill", "Only in theatre", "To all patients, regardless of their known infection status", "Only to patients known to have HIV"]'::jsonb, 2, '✔ To all patients, regardless of their known infection status: Blood and body fluids are always treated as potentially infectious.

Why the other options are wrong:
✘ Only to patients known to have HIV: Many infections are undiagnosed.
✘ Only in theatre: They apply everywhere.
✘ Only when the patient looks ill: Appearance does not show infection status.'),
('GNS 124 · Microbiology & Infection Control', 'Airborne precautions, with an N95 respirator and a single room, are required for', '["Tetanus", "Pulmonary tuberculosis, measles and chickenpox", "Malaria", "Urinary tract infection"]'::jsonb, 1, '✔ Pulmonary tuberculosis, measles and chickenpox: These spread by tiny particles that stay in the air.

Why the other options are wrong:
✘ Urinary tract infection: Standard precautions are enough.
✘ Malaria: It is vector-borne.
✘ Tetanus: It is not transmitted between people.'),
('GNS 124 · Microbiology & Infection Control', 'Droplet precautions apply to infections such as', '["Hepatitis B", "Scabies", "Tuberculosis", "Influenza, meningococcal disease and pertussis"]'::jsonb, 3, '✔ Influenza, meningococcal disease and pertussis: Large droplets travel about 1–2 metres; a surgical mask is worn.

Why the other options are wrong:
✘ Tuberculosis: That needs airborne precautions.
✘ Scabies: That needs contact precautions.
✘ Hepatitis B: Blood-borne; standard precautions.'),
('GNS 124 · Microbiology & Infection Control', 'Contact precautions are needed for', '["Diabetes", "Influenza only", "MRSA, scabies and Clostridioides difficile diarrhoea", "Measles"]'::jsonb, 2, '✔ MRSA, scabies and Clostridioides difficile diarrhoea: Gloves and gowns are worn and equipment is dedicated.

Why the other options are wrong:
✘ Measles: That needs airborne precautions.
✘ Influenza only: That needs droplet precautions.
✘ Diabetes: Not infectious.'),
('GNS 124 · Microbiology & Infection Control', 'Clostridioides difficile spores are best removed from hands by', '["Alcohol hand rub alone", "Wiping on clothing", "Cold air drying only", "Washing with soap and water"]'::jsonb, 3, '✔ Washing with soap and water: Alcohol hand rub does not kill the spores.

Why the other options are wrong:
✘ Alcohol hand rub alone: Spores resist alcohol.
✘ Wiping on clothing: Not effective.
✘ Cold air drying only: Not effective.'),
('GNS 124 · Microbiology & Infection Control', 'Sharps should be disposed of by', '["Putting them in a plastic bag", "Recapping needles with two hands", "Placing them immediately into a puncture-resistant sharps container, without recapping needles", "Leaving them on the tray for later"]'::jsonb, 2, '✔ Placing them immediately into a puncture-resistant sharps container, without recapping needles: Containers are closed when three-quarters full.

Why the other options are wrong:
✘ Recapping needles with two hands: This causes needlestick injuries.
✘ Putting them in a plastic bag: Bags can be pierced.
✘ Leaving them on the tray for later: This risks injury.'),
('GNS 124 · Microbiology & Infection Control', 'Clinical waste soaked with blood is placed in a bag coloured, by the usual Nigerian/WHO colour code,', '["Yellow (or red) for infectious waste", "Clear plastic", "Black", "Any colour available"]'::jsonb, 0, '✔ Yellow (or red) for infectious waste: Black is for general non-infectious waste.

Why the other options are wrong:
✘ Black: Black is for general waste.
✘ Clear plastic: Not for infectious waste.
✘ Any colour available: Colour coding guides safe disposal.'),
('GNS 124 · Microbiology & Infection Control', 'The best method to destroy infectious hospital waste is', '["Open dumping behind the hospital", "Burying in shallow pits uncovered", "Throwing into rivers", "Incineration at high temperature or autoclaving before disposal"]'::jsonb, 3, '✔ Incineration at high temperature or autoclaving before disposal: This kills pathogens.

Why the other options are wrong:
✘ Open dumping behind the hospital: This spreads disease.
✘ Burying in shallow pits uncovered: This exposes people and animals.
✘ Throwing into rivers: This pollutes water.'),
('GNS 124 · Microbiology & Infection Control', 'High-level disinfection (not sterilisation) is acceptable for', '["Needles", "Implants", "Surgical instruments entering sterile tissue", "Semi-critical items that touch mucous membranes, such as endoscopes"]'::jsonb, 3, '✔ Semi-critical items that touch mucous membranes, such as endoscopes: Critical items entering sterile tissue must be sterile.

Why the other options are wrong:
✘ Surgical instruments entering sterile tissue: These must be sterilised.
✘ Needles: Needles must be sterile.
✘ Implants: These must be sterile.'),
('GNS 124 · Microbiology & Infection Control', 'Boiling instruments for 20 minutes achieves', '["High-level disinfection, not sterilisation", "Sterilisation", "No effect", "Contamination"]'::jsonb, 0, '✔ High-level disinfection, not sterilisation: Some spores survive boiling.

Why the other options are wrong:
✘ Sterilisation: Boiling does not kill all spores.
✘ No effect: It kills most organisms.
✘ Contamination: It reduces contamination.'),
('GNS 124 · Microbiology & Infection Control', 'The Bowie-Dick test checks that', '["Hands are clean", "Water is safe to drink", "The patient is immune", "Steam is penetrating properly in a vacuum autoclave"]'::jsonb, 3, '✔ Steam is penetrating properly in a vacuum autoclave: It is done daily before the first load.

Why the other options are wrong:
✘ The patient is immune: Not the purpose.
✘ Water is safe to drink: Not the purpose.
✘ Hands are clean: Not the purpose.'),
('GNS 124 · Microbiology & Infection Control', 'Healthcare workers should be vaccinated against', '["Hepatitis B", "Yellow fever only when abroad", "Nothing", "Rabies routinely"]'::jsonb, 0, '✔ Hepatitis B: They are exposed to blood and body fluids.

Why the other options are wrong:
✘ Rabies routinely: Only those at special risk need it.
✘ Yellow fever only when abroad: It is in Nigeria''s routine programme, but hepatitis B is the key occupational vaccine.
✘ Nothing: Vaccination protects staff and patients.'),
('GNS 124 · Microbiology & Infection Control', 'Antimicrobial resistance is promoted by', '["Hand hygiene", "Unnecessary antibiotic use, wrong doses and stopping early without advice", "Vaccination", "Completing prescribed courses"]'::jsonb, 1, '✔ Unnecessary antibiotic use, wrong doses and stopping early without advice: Stewardship programmes help.

Why the other options are wrong:
✘ Hand hygiene: This reduces spread of resistant organisms.
✘ Vaccination: This reduces the need for antibiotics.
✘ Completing prescribed courses: This is good practice.'),
('GNS 124 · Microbiology & Infection Control', 'MRSA is a strain of Staphylococcus aureus resistant to', '["All antibiotics", "Methicillin and most beta-lactam antibiotics", "Soap", "Heat"]'::jsonb, 1, '✔ Methicillin and most beta-lactam antibiotics: Vancomycin is often used.

Why the other options are wrong:
✘ All antibiotics: Some still work.
✘ Soap: Soap and water still remove it.
✘ Heat: It is killed by heat.'),
('GNS 124 · Microbiology & Infection Control', 'A culture and sensitivity test shows', '["The patient''s allergy status", "Which organism is growing and which antibiotics will kill it", "Only the number of white cells", "The patient''s blood group"]'::jsonb, 1, '✔ Which organism is growing and which antibiotics will kill it: This guides targeted treatment.

Why the other options are wrong:
✘ The patient''s blood group: That is a different test.
✘ Only the number of white cells: That is a blood count.
✘ The patient''s allergy status: Not shown.'),
('GNS 124 · Microbiology & Infection Control', 'The Widal test for typhoid is unreliable because', '["It detects malaria parasites", "It is a culture test", "Antibodies may be raised by past infection, vaccination or other infections", "It always gives correct results"]'::jsonb, 2, '✔ Antibodies may be raised by past infection, vaccination or other infections: Blood or stool culture is more reliable.

Why the other options are wrong:
✘ It always gives correct results: It often gives false positives.
✘ It detects malaria parasites: It does not.
✘ It is a culture test: It is an antibody test.'),
('GNS 124 · Microbiology & Infection Control', 'Malaria is best confirmed by', '["Chest X-ray", "Microscopy of a blood film or a rapid diagnostic test (RDT)", "Urine test", "Clinical guess only"]'::jsonb, 1, '✔ Microscopy of a blood film or a rapid diagnostic test (RDT): Treat only confirmed cases where testing is available.

Why the other options are wrong:
✘ Clinical guess only: Testing avoids over-treatment.
✘ Urine test: Not used.
✘ Chest X-ray: Not used.'),
('GNS 112/227 · Nutrition & Dietetics', 'Anthropometry measures', '["Blood pressure", "Blood glucose", "Diet history", "Body size and composition, such as weight, height, MUAC and skinfold thickness"]'::jsonb, 3, '✔ Body size and composition, such as weight, height, MUAC and skinfold thickness: It is used to assess nutritional status.

Why the other options are wrong:
✘ Blood glucose: That is a biochemical test.
✘ Diet history: That is dietary assessment.
✘ Blood pressure: Not anthropometry.'),
('GNS 112/227 · Nutrition & Dietetics', 'A 24-hour dietary recall involves', '["A blood test", "Measuring height", "Asking the person to list everything eaten and drunk in the previous 24 hours", "Weighing all food for a month"]'::jsonb, 2, '✔ Asking the person to list everything eaten and drunk in the previous 24 hours: It is quick but depends on memory.

Why the other options are wrong:
✘ Weighing all food for a month: That is a weighed food record.
✘ A blood test: Not dietary recall.
✘ Measuring height: That is anthropometry.'),
('GNS 112/227 · Nutrition & Dietetics', 'The main nutrient deficiency in a child with marasmus is', '["Vitamin K only", "Fluoride", "Energy (and protein)", "Iodine only"]'::jsonb, 2, '✔ Energy (and protein): There is severe wasting without oedema.

Why the other options are wrong:
✘ Vitamin K only: Not the main problem.
✘ Iodine only: Not the main problem.
✘ Fluoride: Unrelated.'),
('GNS 112/227 · Nutrition & Dietetics', 'Ready-to-use therapeutic food (RUTF) is used to', '["Treat obesity", "Treat diabetes", "Replace breastfeeding in newborns", "Treat uncomplicated severe acute malnutrition at home"]'::jsonb, 3, '✔ Treat uncomplicated severe acute malnutrition at home: Children with complications need inpatient care.

Why the other options are wrong:
✘ Treat obesity: Not its purpose.
✘ Replace breastfeeding in newborns: Not its purpose.
✘ Treat diabetes: Not its purpose.'),
('GNS 112/227 · Nutrition & Dietetics', 'F-75 milk is used in the stabilisation phase of severe malnutrition because', '["It is very high in protein", "It contains iron for immediate use", "It is low in protein and sodium, which the child can tolerate safely", "It is only water"]'::jsonb, 2, '✔ It is low in protein and sodium, which the child can tolerate safely: F-100 or RUTF is used later for catch-up growth.

Why the other options are wrong:
✘ It is very high in protein: That would be F-100.
✘ It contains iron for immediate use: Iron is withheld early.
✘ It is only water: It is a formula.'),
('GNS 112/227 · Nutrition & Dietetics', 'A good source of calcium is', '["Milk and dairy products, small fish eaten with bones, and green vegetables", "White rice", "Sugar", "Palm oil"]'::jsonb, 0, '✔ Milk and dairy products, small fish eaten with bones, and green vegetables: Calcium builds bones and teeth.

Why the other options are wrong:
✘ White rice: Low in calcium.
✘ Sugar: No calcium.
✘ Palm oil: Provides vitamin A, not much calcium.'),
('GNS 112/227 · Nutrition & Dietetics', 'Red palm oil is a rich source of', '["Vitamin C", "Beta-carotene (provitamin A)", "Vitamin B12", "Iron"]'::jsonb, 1, '✔ Beta-carotene (provitamin A): It helps prevent vitamin A deficiency.

Why the other options are wrong:
✘ Vitamin C: Not a significant source.
✘ Vitamin B12: Not a source.
✘ Iron: Not a significant source.'),
('GNS 112/227 · Nutrition & Dietetics', 'Soya beans and other legumes are important in the Nigerian diet because they provide', '["Vitamin B12", "Only fat", "Alcohol", "Cheap plant protein"]'::jsonb, 3, '✔ Cheap plant protein: Combining legumes with cereals improves protein quality.

Why the other options are wrong:
✘ Only fat: They also provide protein and fibre.
✘ Vitamin B12: Plants contain little B12.
✘ Alcohol: Unrelated.'),
('GNS 112/227 · Nutrition & Dietetics', 'Food fortification means', '["Removing nutrients from food", "Cooking food at high temperature", "Adding nutrients to commonly eaten foods to prevent deficiency", "Banning foods"]'::jsonb, 2, '✔ Adding nutrients to commonly eaten foods to prevent deficiency: Examples are iodised salt and vitamin A-fortified flour or oil.

Why the other options are wrong:
✘ Removing nutrients from food: The opposite.
✘ Cooking food at high temperature: Not fortification.
✘ Banning foods: Not fortification.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient after a heart attack should follow a diet that is', '["High in salt", "Low in saturated fat and salt, with fruit, vegetables and whole grains", "Very high in sugar", "High in fried foods"]'::jsonb, 1, '✔ Low in saturated fat and salt, with fruit, vegetables and whole grains: This reduces cardiovascular risk.

Why the other options are wrong:
✘ High in fried foods: Raises risk.
✘ High in salt: Raises BP.
✘ Very high in sugar: Contributes to obesity and diabetes.'),
('GNS 112/227 · Nutrition & Dietetics', 'Nutritional needs of a burns patient are', '["Met by water alone", "Reduced", "Greatly increased, especially for energy and protein", "Unchanged"]'::jsonb, 2, '✔ Greatly increased, especially for energy and protein: Early feeding supports healing.

Why the other options are wrong:
✘ Reduced: Metabolism rises sharply.
✘ Unchanged: They increase.
✘ Met by water alone: Energy and protein are needed.'),
('GNS 315 · Emergency & Disaster Nursing', 'The ABCDE approach to an acutely ill patient means assessing', '["Age, Blood, Cough, Diet and Exercise", "Abdomen first, then breathing", "Allergy, Bones, Chest, Drugs and Eyes", "Airway, Breathing, Circulation, Disability (neurology) and Exposure"]'::jsonb, 3, '✔ Airway, Breathing, Circulation, Disability (neurology) and Exposure: Problems are treated as they are found, in that order.

Why the other options are wrong:
✘ Age, Blood, Cough, Diet and Exercise: Not the approach.
✘ Allergy, Bones, Chest, Drugs and Eyes: Not the approach.
✘ Abdomen first, then breathing: Airway comes first.'),
('GNS 315 · Emergency & Disaster Nursing', 'AVPU is used to assess', '["Breathing rate", "Pain score only", "Blood loss", "Level of consciousness (Alert, Voice, Pain, Unresponsive)"]'::jsonb, 3, '✔ Level of consciousness (Alert, Voice, Pain, Unresponsive): "P" or "U" roughly matches a GCS of 8 or less.

Why the other options are wrong:
✘ Blood loss: Not AVPU.
✘ Breathing rate: Not AVPU.
✘ Pain score only: Not AVPU.'),
('GNS 315 · Emergency & Disaster Nursing', 'The primary survey of a trauma patient begins with', '["Taking a full history", "Airway with cervical spine protection", "Cleaning minor wounds", "Splinting the fractured leg"]'::jsonb, 1, '✔ Airway with cervical spine protection: Then breathing, circulation with haemorrhage control, disability and exposure.

Why the other options are wrong:
✘ Splinting the fractured leg: Life threats come first.
✘ Taking a full history: History follows the primary survey.
✘ Cleaning minor wounds: Minor wounds wait.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a road traffic crash, the first-aider should not remove a motorcyclist''s helmet unless', '["The helmet looks dirty", "It is necessary to manage the airway, and then with two people keeping the neck in line", "The rider asks for water", "The rider is conscious and breathing well"]'::jsonb, 1, '✔ It is necessary to manage the airway, and then with two people keeping the neck in line: Spinal injury is possible.

Why the other options are wrong:
✘ The rider asks for water: Not a reason.
✘ The helmet looks dirty: Not a reason.
✘ The rider is conscious and breathing well: Leave it on.'),
('GNS 315 · Emergency & Disaster Nursing', 'A casualty with an object impaled in the abdomen should have it', '["Cut flush with the skin and pushed in", "Pushed further in", "Left in place and stabilised with padding, and be taken to hospital", "Pulled out immediately"]'::jsonb, 2, '✔ Left in place and stabilised with padding, and be taken to hospital: Removing it can cause severe bleeding.

Why the other options are wrong:
✘ Pulled out immediately: This can cause haemorrhage.
✘ Pushed further in: Harmful.
✘ Cut flush with the skin and pushed in: Harmful.'),
('GNS 315 · Emergency & Disaster Nursing', 'A partly severed finger should be', '["Placed directly in ice water", "Left in the sun", "Wrapped in moist gauze, placed in a sealed bag, and the bag placed on ice (not directly on ice)", "Thrown away"]'::jsonb, 2, '✔ Wrapped in moist gauze, placed in a sealed bag, and the bag placed on ice (not directly on ice): Take it with the patient for possible reattachment.

Why the other options are wrong:
✘ Placed directly in ice water: Direct ice damages tissue.
✘ Thrown away: It may be reattachable.
✘ Left in the sun: Heat damages it.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a fire, the acronym RACE stands for', '["Read, Ask, Check, Exit", "Run, Avoid, Call, Escape", "Rest, Assess, Cool, Eat", "Rescue, Alarm, Contain, Extinguish (or Evacuate)"]'::jsonb, 3, '✔ Rescue, Alarm, Contain, Extinguish (or Evacuate): Patients in danger are rescued first.

Why the other options are wrong:
✘ Run, Avoid, Call, Escape: Not RACE.
✘ Read, Ask, Check, Exit: Not RACE.
✘ Rest, Assess, Cool, Eat: Not RACE.'),
('GNS 315 · Emergency & Disaster Nursing', 'A fire extinguisher is used with the PASS technique, meaning', '["Push, Aim high, Spray, Stop", "Pull the pin, Aim at the base of the fire, Squeeze the handle, Sweep side to side", "Pour water, Add sand, Stand back, Shout", "Pull, Avoid, Stand, Shout"]'::jsonb, 1, '✔ Pull the pin, Aim at the base of the fire, Squeeze the handle, Sweep side to side: Aiming at the flames'' base is most effective.

Why the other options are wrong:
✘ Push, Aim high, Spray, Stop: Not PASS.
✘ Pull, Avoid, Stand, Shout: Not PASS.
✘ Pour water, Add sand, Stand back, Shout: Not PASS.'),
('GNS 315 · Emergency & Disaster Nursing', 'Electrical fires should not be put out with', '["Water", "Dry powder extinguishers", "Switching off the mains first", "CO2 extinguishers"]'::jsonb, 0, '✔ Water: Water conducts electricity; switch off power and use a CO2 or dry powder extinguisher.

Why the other options are wrong:
✘ CO2 extinguishers: These are suitable.
✘ Dry powder extinguishers: These are suitable.
✘ Switching off the mains first: This is the right first step.'),
('GNS 315 · Emergency & Disaster Nursing', 'Electric shock first aid begins with', '["Switching off the power or separating the victim using a dry non-conducting object", "Pouring water on the victim", "Waiting for the victim to let go", "Grabbing the victim with bare hands"]'::jsonb, 0, '✔ Switching off the power or separating the victim using a dry non-conducting object: Touching the victim while live can electrocute the rescuer.

Why the other options are wrong:
✘ Grabbing the victim with bare hands: This electrocutes the rescuer.
✘ Pouring water on the victim: Water conducts.
✘ Waiting for the victim to let go: The victim may be unable to.'),
('GNS 315 · Emergency & Disaster Nursing', 'Carbon monoxide poisoning is dangerous because carbon monoxide', '["Turns the skin blue in all cases", "Is harmless in small rooms", "Binds haemoglobin far more strongly than oxygen, so tissues are starved of oxygen", "Is easily smelled and avoided"]'::jsonb, 2, '✔ Binds haemoglobin far more strongly than oxygen, so tissues are starved of oxygen: Pulse oximetry may read falsely normal; give high-flow oxygen.

Why the other options are wrong:
✘ Is easily smelled and avoided: It is odourless.
✘ Turns the skin blue in all cases: The classic "cherry red" colour is a late sign.
✘ Is harmless in small rooms: Generators in closed rooms kill.'),
('GNS 315 · Emergency & Disaster Nursing', 'A patient bitten by a dog should first have the wound', '["Washed thoroughly with soap and running water for 15 minutes", "Ignored if small", "Sutured tightly at once", "Covered with herbs"]'::jsonb, 0, '✔ Washed thoroughly with soap and running water for 15 minutes: Then assess for rabies vaccine, immunoglobulin and tetanus.

Why the other options are wrong:
✘ Sutured tightly at once: Bite wounds are often left open.
✘ Covered with herbs: Harmful.
✘ Ignored if small: Rabies is fatal once symptoms appear.'),
('GNS 315 · Emergency & Disaster Nursing', 'A person who swallowed a corrosive acid should', '["Drink large amounts of oil", "Be made to vomit", "Be given activated charcoal routinely", "Not be made to vomit, have the mouth rinsed, and be taken urgently to hospital"]'::jsonb, 3, '✔ Not be made to vomit, have the mouth rinsed, and be taken urgently to hospital: Vomiting re-exposes the oesophagus.

Why the other options are wrong:
✘ Be made to vomit: This causes more injury.
✘ Drink large amounts of oil: Not recommended.
✘ Be given activated charcoal routinely: Not effective for corrosives.'),
('GNS 315 · Emergency & Disaster Nursing', 'Hypothermia in a casualty is managed by', '["Putting the person in a hot bath immediately", "Rubbing the limbs vigorously", "Giving alcohol", "Removing wet clothing, insulating the body and rewarming gradually"]'::jsonb, 3, '✔ Removing wet clothing, insulating the body and rewarming gradually: Handle gently; cold hearts are prone to arrhythmia.

Why the other options are wrong:
✘ Rubbing the limbs vigorously: This can cause arrhythmia and tissue damage.
✘ Giving alcohol: Causes heat loss.
✘ Putting the person in a hot bath immediately: Rapid rewarming can cause collapse.'),
('GST 110–321 · General Studies', 'The internet is best described as', '["A single computer in America", "A type of printer", "The same thing as Microsoft Word", "A global network of interconnected computer networks"]'::jsonb, 3, '✔ A global network of interconnected computer networks: The World Wide Web is one service that runs on it.

Why the other options are wrong:
✘ A single computer in America: It is a network of networks.
✘ The same thing as Microsoft Word: Word is an application.
✘ A type of printer: Unrelated.'),
('GST 110–321 · General Studies', 'A URL is', '["An email password", "A type of cable", "The address of a resource on the web, such as a website page", "A computer virus"]'::jsonb, 2, '✔ The address of a resource on the web, such as a website page: Example: https://www.who.int.

Why the other options are wrong:
✘ A computer virus: Not a URL.
✘ A type of cable: Not a URL.
✘ An email password: Not a URL.'),
('GST 110–321 · General Studies', 'Phishing is', '["A method of catching fish with a computer", "Backing up files", "Formatting a hard disk", "Tricking people, often by email or text, into revealing passwords or financial details"]'::jsonb, 3, '✔ Tricking people, often by email or text, into revealing passwords or financial details: Never share a PIN, password or OTP.

Why the other options are wrong:
✘ A method of catching fish with a computer: Not the meaning.
✘ Backing up files: Not the meaning.
✘ Formatting a hard disk: Not the meaning.'),
('GST 110–321 · General Studies', 'Backing up data means', '["Printing one copy of a file only", "Keeping a copy of files on another device or cloud storage so they can be restored if lost", "Moving files to the recycle bin", "Deleting old files"]'::jsonb, 1, '✔ Keeping a copy of files on another device or cloud storage so they can be restored if lost: Regular backups protect against loss and ransomware.

Why the other options are wrong:
✘ Deleting old files: Not backing up.
✘ Moving files to the recycle bin: Not a backup.
✘ Printing one copy of a file only: Not a reliable backup method for data.'),
('GST 110–321 · General Studies', 'Microsoft PowerPoint is mainly used to', '["Edit photographs professionally", "Manage databases of patients", "Create slide presentations", "Browse the internet"]'::jsonb, 2, '✔ Create slide presentations: Useful for health talks and teaching.

Why the other options are wrong:
✘ Manage databases of patients: Database software is used.
✘ Browse the internet: A browser is used.
✘ Edit photographs professionally: Photo editors are used.'),
('GST 110–321 · General Studies', 'A database is', '["An organised collection of data that can be searched and updated easily", "A single printed page", "A type of virus", "A computer screen"]'::jsonb, 0, '✔ An organised collection of data that can be searched and updated easily: Hospital information systems use databases.

Why the other options are wrong:
✘ A single printed page: Not a database.
✘ A computer screen: Hardware, not data.
✘ A type of virus: Not a database.'),
('GST 110–321 · General Studies', 'The unit "gigabyte" equals approximately', '["1000 megabytes (1024 in binary)", "1000 kilobytes", "8 bits", "1000 terabytes"]'::jsonb, 0, '✔ 1000 megabytes (1024 in binary): A terabyte is about 1000 gigabytes.

Why the other options are wrong:
✘ 1000 kilobytes: That is a megabyte.
✘ 8 bits: That is a byte.
✘ 1000 terabytes: That is a petabyte.'),
('GST 110–321 · General Studies', 'Social stratification refers to', '["Social media use", "The layers of the skin", "The ranking of people in society into layers by wealth, power or status", "Division of labour in a hospital only"]'::jsonb, 2, '✔ The ranking of people in society into layers by wealth, power or status: It affects access to health care.

Why the other options are wrong:
✘ The layers of the skin: That is anatomy.
✘ Social media use: Not the meaning.
✘ Division of labour in a hospital only: Not the meaning.'),
('GST 110–321 · General Studies', 'Urbanisation can harm health through', '["Overcrowding, poor sanitation, pollution and stress", "Better access to clean water always", "Reduced spread of infection", "Lower stress for all"]'::jsonb, 0, '✔ Overcrowding, poor sanitation, pollution and stress: Rapid unplanned growth strains services.

Why the other options are wrong:
✘ Better access to clean water always: Not always; slums often lack it.
✘ Reduced spread of infection: Crowding increases spread.
✘ Lower stress for all: Urban stress is common.'),
('GST 110–321 · General Studies', 'Deviance in sociology means', '["Behaviour that violates the norms of a society", "A medical diagnosis", "Normal behaviour", "A type of family"]'::jsonb, 0, '✔ Behaviour that violates the norms of a society: What counts as deviant varies between cultures.

Why the other options are wrong:
✘ Normal behaviour: Not the meaning.
✘ A medical diagnosis: Not the meaning.
✘ A type of family: Not the meaning.'),
('GST 110–321 · General Studies', 'A role conflict occurs when', '["Demands of two roles a person holds clash, such as a nurse who is also a mother on a night shift", "A drug interacts with food", "Two people argue about a role-play", "A person has no roles"]'::jsonb, 0, '✔ Demands of two roles a person holds clash, such as a nurse who is also a mother on a night shift: It causes stress.

Why the other options are wrong:
✘ Two people argue about a role-play: Not the meaning.
✘ A person has no roles: Not the meaning.
✘ A drug interacts with food: Unrelated.'),
('GST 110–321 · General Studies', 'The communication process includes', '["Only feedback", "Only written words", "Only the sender", "A sender, a message, a channel, a receiver and feedback"]'::jsonb, 3, '✔ A sender, a message, a channel, a receiver and feedback: Noise can distort any stage.

Why the other options are wrong:
✘ Only the sender: Communication needs a receiver.
✘ Only written words: Communication includes non-verbal forms.
✘ Only feedback: Feedback is one part.'),
('GST 110–321 · General Studies', 'Non-verbal communication includes', '["Facial expression, eye contact, posture, touch and tone of voice", "Only telephone calls", "Only emails", "Only written reports"]'::jsonb, 0, '✔ Facial expression, eye contact, posture, touch and tone of voice: It often says more than words.

Why the other options are wrong:
✘ Only written reports: These are written verbal communication.
✘ Only telephone calls: These are verbal.
✘ Only emails: These are written.'),
('GST 110–321 · General Studies', 'Barriers to effective communication with patients include', '["Medical jargon, noise, language differences and lack of privacy", "Plain language", "Active listening", "Feedback"]'::jsonb, 0, '✔ Medical jargon, noise, language differences and lack of privacy: Use plain language and check understanding.

Why the other options are wrong:
✘ Active listening: This helps communication.
✘ Plain language: This helps.
✘ Feedback: This helps.'),
('GST 110–321 · General Studies', 'Attitude in psychology is', '["A reflex action", "A type of intelligence test", "A learned tendency to respond positively or negatively to people, objects or ideas", "A physical posture only"]'::jsonb, 2, '✔ A learned tendency to respond positively or negatively to people, objects or ideas: Attitudes can be changed by education and experience.

Why the other options are wrong:
✘ A reflex action: Not learned.
✘ A type of intelligence test: Not the meaning.
✘ A physical posture only: Not the meaning in psychology.'),
('GST 110–321 · General Studies', 'Intelligence quotient (IQ) is calculated classically as', '["Height ÷ weight × 100", "Mental age ÷ chronological age × 100", "Age × 100", "Number of correct answers only"]'::jsonb, 1, '✔ Mental age ÷ chronological age × 100: The average score is 100.

Why the other options are wrong:
✘ Height ÷ weight × 100: Not IQ.
✘ Age × 100: Not IQ.
✘ Number of correct answers only: Modern IQ is standardised, but this is not the formula.'),
('GST 110–321 · General Studies', 'Motivation that comes from within, such as interest in learning, is', '["Negative reinforcement", "Intrinsic motivation", "Punishment", "Extrinsic motivation"]'::jsonb, 1, '✔ Intrinsic motivation: Extrinsic motivation comes from external rewards.

Why the other options are wrong:
✘ Extrinsic motivation: External rewards drive this.
✘ Negative reinforcement: A learning principle, not a type of motivation.
✘ Punishment: Not motivation from within.'),
('GST 110–321 · General Studies', 'Short-term memory holds about', '["1 item only", "7 ± 2 items for a short time", "100 items", "Unlimited information forever"]'::jsonb, 1, '✔ 7 ± 2 items for a short time: Rehearsal helps transfer information to long-term memory.

Why the other options are wrong:
✘ Unlimited information forever: That describes long-term memory capacity, roughly.
✘ 1 item only: Too few.
✘ 100 items: Too many.'),
('GST 110–321 · General Studies', 'Stress that is positive and motivating is called', '["Eustress", "Burnout", "Anxiety disorder", "Distress"]'::jsonb, 0, '✔ Eustress: Distress is harmful stress.

Why the other options are wrong:
✘ Distress: Harmful stress.
✘ Burnout: Chronic exhaustion from prolonged stress.
✘ Anxiety disorder: A clinical condition.'),
('GST 110–321 · General Studies', 'Burnout in nurses is characterised by', '["High energy and enthusiasm", "Improved patient care", "Emotional exhaustion, cynicism towards patients and reduced sense of achievement", "A physical infection"]'::jsonb, 2, '✔ Emotional exhaustion, cynicism towards patients and reduced sense of achievement: Workload, support and rest help prevent it.

Why the other options are wrong:
✘ High energy and enthusiasm: The opposite.
✘ Improved patient care: Burnout worsens care.
✘ A physical infection: It is occupational stress.'),
('GST 110–321 · General Studies', 'A qualitative research study is best for', '["Exploring people''s experiences, feelings and meanings, e.g. by interviews", "Counting hospital admissions", "Testing a new drug''s effect statistically", "Measuring blood pressure in 1000 people"]'::jsonb, 0, '✔ Exploring people''s experiences, feelings and meanings, e.g. by interviews: Quantitative research measures numbers.

Why the other options are wrong:
✘ Measuring blood pressure in 1000 people: That is quantitative.
✘ Testing a new drug''s effect statistically: That is an RCT.
✘ Counting hospital admissions: That is quantitative.'),
('GST 110–321 · General Studies', 'A cross-sectional study measures exposure and outcome', '["At one point in time", "By comparing cases with controls backward in time", "Over many years in the same people", "By randomly assigning treatments"]'::jsonb, 0, '✔ At one point in time: It shows prevalence but cannot prove cause.

Why the other options are wrong:
✘ Over many years in the same people: That is a cohort study.
✘ By comparing cases with controls backward in time: That is a case-control study.
✘ By randomly assigning treatments: That is an RCT.'),
('GST 110–321 · General Studies', 'A cohort study follows', '["Only people who already have the disease", "People at one moment only", "One person in depth", "A group of people over time to see who develops an outcome depending on exposure"]'::jsonb, 3, '✔ A group of people over time to see who develops an outcome depending on exposure: For example, smokers and non-smokers followed for lung cancer.

Why the other options are wrong:
✘ Only people who already have the disease: That is a case series.
✘ One person in depth: That is a case study.
✘ People at one moment only: That is cross-sectional.'),
('GST 110–321 · General Studies', 'A case-control study compares', '["The whole population at one time", "Two drugs given randomly", "One patient''s notes", "People with a disease (cases) and without it (controls) to look back at past exposures"]'::jsonb, 3, '✔ People with a disease (cases) and without it (controls) to look back at past exposures: It suits rare diseases.

Why the other options are wrong:
✘ Two drugs given randomly: That is an RCT.
✘ The whole population at one time: That is cross-sectional.
✘ One patient''s notes: That is a case study.'),
('GST 110–321 · General Studies', 'The population in research is', '["The entire group the researcher wants to draw conclusions about", "Only the people interviewed", "The number of researchers", "The country''s census only"]'::jsonb, 0, '✔ The entire group the researcher wants to draw conclusions about: A sample is the part studied.

Why the other options are wrong:
✘ Only the people interviewed: That is the sample.
✘ The number of researchers: Not the meaning.
✘ The country''s census only: Not the meaning.'),
('GST 110–321 · General Studies', 'Bias in research is', '["The research title", "A correct conclusion", "A systematic error that distorts results in one direction", "A random chance result"]'::jsonb, 2, '✔ A systematic error that distorts results in one direction: Randomisation and blinding reduce bias.

Why the other options are wrong:
✘ A random chance result: That is random error.
✘ A correct conclusion: Not the meaning.
✘ The research title: Not the meaning.'),
('GST 110–321 · General Studies', 'Blinding in a trial means', '["Participants and/or researchers do not know who receives which treatment", "Researchers do not collect data", "The participants cannot see", "The results are hidden forever"]'::jsonb, 0, '✔ Participants and/or researchers do not know who receives which treatment: It reduces bias in reporting outcomes.

Why the other options are wrong:
✘ The participants cannot see: Not the meaning.
✘ The results are hidden forever: Not the meaning.
✘ Researchers do not collect data: Not the meaning.'),
('GST 110–321 · General Studies', 'Standard deviation measures', '["How spread out values are around the mean", "The most common value", "The middle value", "The total of all values"]'::jsonb, 0, '✔ How spread out values are around the mean: A small SD means values cluster closely.

Why the other options are wrong:
✘ The middle value: That is the median.
✘ The most common value: That is the mode.
✘ The total of all values: That is the sum.'),
('GST 110–321 · General Studies', 'A pie chart is most suitable for showing', '["Change over time", "Parts of a whole, such as the proportion of patients by diagnosis", "Individual values in order", "Relationship between two numerical variables"]'::jsonb, 1, '✔ Parts of a whole, such as the proportion of patients by diagnosis: The slices add up to 100%.

Why the other options are wrong:
✘ Change over time: A line graph is better.
✘ Relationship between two numerical variables: A scatter plot is better.
✘ Individual values in order: A table is better.'),
('GST 110–321 · General Studies', 'Referencing in a research report is important because it', '["Acknowledges sources and avoids plagiarism", "Hides where ideas came from", "Makes the report longer", "Is optional decoration"]'::jsonb, 0, '✔ Acknowledges sources and avoids plagiarism: Common styles include APA and Vancouver.

Why the other options are wrong:
✘ Makes the report longer: Not the purpose.
✘ Hides where ideas came from: The opposite.
✘ Is optional decoration: It is required.'),
('GST 110–321 · General Studies', 'Supply and demand in health care means that when the price of a service rises,', '["Supply disappears completely", "Demand always rises", "Demand usually falls, especially among the poor", "Nothing changes"]'::jsonb, 2, '✔ Demand usually falls, especially among the poor: Health services are price-sensitive for low-income households.

Why the other options are wrong:
✘ Demand always rises: Not usually.
✘ Supply disappears completely: Not usually.
✘ Nothing changes: Price usually affects use.'),
('GST 110–321 · General Studies', 'Efficiency in health economics means', '["Closing clinics", "Treating only rich patients", "Getting the greatest health benefit from the resources available", "Spending as much as possible"]'::jsonb, 2, '✔ Getting the greatest health benefit from the resources available: Waste reduces efficiency.

Why the other options are wrong:
✘ Spending as much as possible: Not efficiency.
✘ Treating only rich patients: That is inequity.
✘ Closing clinics: Not efficiency by itself.'),
('GST 110–321 · General Studies', 'Equity in health means', '["Fair distribution of health and access to care according to need", "Giving everyone exactly the same regardless of need", "Free care only for staff", "Profit for hospitals"]'::jsonb, 0, '✔ Fair distribution of health and access to care according to need: The poorest often have the greatest need.

Why the other options are wrong:
✘ Giving everyone exactly the same regardless of need: That is equality, not equity.
✘ Free care only for staff: Not equity.
✘ Profit for hospitals: Not equity.'),
('GST 110–321 · General Studies', 'Capital needed to start a nursing business can come from', '["Taking hospital supplies", "Personal savings, loans, grants or investors", "Patients'' confidential records", "Not needed at all"]'::jsonb, 1, '✔ Personal savings, loans, grants or investors: A business plan helps secure funding.

Why the other options are wrong:
✘ Patients'' confidential records: Unethical and unlawful.
✘ Taking hospital supplies: Theft.
✘ Not needed at all: Most businesses need some capital.'),
('GST 110–321 · General Studies', 'Marketing a health business ethically includes', '["Sharing patient success stories without consent", "Honest information about services and prices, without false claims", "Promising guaranteed cures", "Criticising other nurses falsely"]'::jsonb, 1, '✔ Honest information about services and prices, without false claims: Professional codes forbid misleading advertising.

Why the other options are wrong:
✘ Promising guaranteed cures: Misleading.
✘ Criticising other nurses falsely: Unethical.
✘ Sharing patient success stories without consent: Breaches confidentiality.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Uterine fibroids (leiomyomas) commonly cause', '["Deafness", "Weight loss and night sweats", "Blood in the urine only", "Heavy periods, pelvic pressure, anaemia and sometimes infertility"]'::jsonb, 3, '✔ Heavy periods, pelvic pressure, anaemia and sometimes infertility: They are benign smooth-muscle tumours, very common in African women.

Why the other options are wrong:
✘ Weight loss and night sweats: Not typical.
✘ Blood in the urine only: Not typical.
✘ Deafness: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a total abdominal hysterectomy, a woman will', '["No longer menstruate or be able to carry a pregnancy", "Still menstruate monthly", "Always enter menopause immediately even if ovaries remain", "Be able to become pregnant"]'::jsonb, 0, '✔ No longer menstruate or be able to carry a pregnancy: If ovaries are kept, she does not enter menopause immediately.

Why the other options are wrong:
✘ Still menstruate monthly: The uterus is removed.
✘ Always enter menopause immediately even if ovaries remain: Only if ovaries are removed.
✘ Be able to become pregnant: Not possible without a uterus.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most common early symptom of cervical cancer is', '["Severe pain at the earliest stage", "Increased appetite", "Headache", "Abnormal bleeding, such as after intercourse or between periods"]'::jsonb, 3, '✔ Abnormal bleeding, such as after intercourse or between periods: Early disease may have no symptoms, so screening matters.

Why the other options are wrong:
✘ Headache: Not typical.
✘ Severe pain at the earliest stage: Pain is usually late.
✘ Increased appetite: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Breast cancer is suspected when there is', '["A soft, mobile, tender lump before periods only", "Symmetrical breast tenderness in pregnancy", "Mild breast swelling during breastfeeding", "A hard, painless, irregular lump, skin dimpling or peau d''orange, or bloody nipple discharge"]'::jsonb, 3, '✔ A hard, painless, irregular lump, skin dimpling or peau d''orange, or bloody nipple discharge: Triple assessment confirms: examination, imaging and biopsy.

Why the other options are wrong:
✘ A soft, mobile, tender lump before periods only: Usually benign cyclical change.
✘ Symmetrical breast tenderness in pregnancy: Normal.
✘ Mild breast swelling during breastfeeding: Usually engorgement.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After mastectomy with axillary node clearance, the arm on the operated side should', '["Be used for all blood tests", "Be kept still for months", "Be protected by avoiding injections, blood pressure measurement and tight jewellery, with regular arm exercises", "Be bandaged tightly from the start without advice"]'::jsonb, 2, '✔ Be protected by avoiding injections, blood pressure measurement and tight jewellery, with regular arm exercises: This reduces lymphoedema and infection.

Why the other options are wrong:
✘ Be used for all blood tests: Increases lymphoedema risk.
✘ Be kept still for months: Exercise prevents stiffness.
✘ Be bandaged tightly from the start without advice: Not routine.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Prostate cancer is screened for or monitored with', '["Pap smear", "PSA blood test and digital rectal examination", "Sputum test", "Mammography"]'::jsonb, 1, '✔ PSA blood test and digital rectal examination: A biopsy confirms the diagnosis.

Why the other options are wrong:
✘ Mammography: That is for breast cancer.
✘ Pap smear: That is for cervical cancer.
✘ Sputum test: That is for TB.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Testicular self-examination is best done', '["Monthly after a warm bath or shower, feeling each testis for lumps", "Only after age 70", "Never; it is harmful", "Once in a lifetime"]'::jsonb, 0, '✔ Monthly after a warm bath or shower, feeling each testis for lumps: Testicular cancer is commonest in young men.

Why the other options are wrong:
✘ Once in a lifetime: Monthly is advised.
✘ Only after age 70: Young men are at most risk.
✘ Never; it is harmful: It is safe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Colorectal cancer may present with', '["Hair loss only", "Itchy eyes", "Ear pain", "Change in bowel habit, rectal bleeding, weight loss and iron deficiency anaemia"]'::jsonb, 3, '✔ Change in bowel habit, rectal bleeding, weight loss and iron deficiency anaemia: Screening detects early disease.

Why the other options are wrong:
✘ Hair loss only: Not typical.
✘ Itchy eyes: Unrelated.
✘ Ear pain: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hepatocellular carcinoma in Nigeria is strongly linked to', '["Sunlight", "Eating vegetables", "Drinking boiled water", "Chronic hepatitis B infection and aflatoxin in poorly stored grains"]'::jsonb, 3, '✔ Chronic hepatitis B infection and aflatoxin in poorly stored grains: Vaccination and proper grain storage help prevent it.

Why the other options are wrong:
✘ Eating vegetables: Protective, not causative.
✘ Drinking boiled water: Unrelated.
✘ Sunlight: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Palliative care aims to', '["Stop all medication", "Improve quality of life by relieving pain and other symptoms and supporting the patient and family", "Only give care in the last hour of life", "Hasten death"]'::jsonb, 1, '✔ Improve quality of life by relieving pain and other symptoms and supporting the patient and family: It can begin alongside curative treatment.

Why the other options are wrong:
✘ Hasten death: It neither hastens nor postpones death.
✘ Only give care in the last hour of life: It starts much earlier.
✘ Stop all medication: Symptom relief continues.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The WHO analgesic ladder starts with', '["Surgery", "Strong opioids for all pain", "Only herbal remedies", "Non-opioids such as paracetamol or NSAIDs, then weak opioids, then strong opioids, with adjuvants at any step"]'::jsonb, 3, '✔ Non-opioids such as paracetamol or NSAIDs, then weak opioids, then strong opioids, with adjuvants at any step: Analgesia is given regularly, by mouth where possible.

Why the other options are wrong:
✘ Strong opioids for all pain: Pain is matched to severity.
✘ Surgery: Not the ladder.
✘ Only herbal remedies: Not the ladder.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Breakthrough pain in a patient on regular morphine is managed by', '["Switching to antibiotics", "Telling the patient to wait for the next dose", "Withholding all morphine", "A prescribed extra (rescue) dose, and reviewing the regular dose if needed often"]'::jsonb, 3, '✔ A prescribed extra (rescue) dose, and reviewing the regular dose if needed often: Pain should be reassessed after each dose.

Why the other options are wrong:
✘ Withholding all morphine: Pain would worsen.
✘ Telling the patient to wait for the next dose: Rescue doses are appropriate.
✘ Switching to antibiotics: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'HIV mainly attacks', '["Platelets only", "Nerve cells only", "Red blood cells", "CD4 T-helper lymphocytes"]'::jsonb, 3, '✔ CD4 T-helper lymphocytes: Falling CD4 counts lead to opportunistic infections.

Why the other options are wrong:
✘ Red blood cells: Not the main target.
✘ Platelets only: Not the main target.
✘ Nerve cells only: Not the main target.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most common opportunistic infection and cause of death in people with HIV in Africa is', '["Gout", "Tuberculosis", "Common cold", "Appendicitis"]'::jsonb, 1, '✔ Tuberculosis: TB screening and preventive therapy are part of HIV care.

Why the other options are wrong:
✘ Common cold: Not the main cause of death.
✘ Appendicitis: Not an opportunistic infection.
✘ Gout: Not an infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Co-trimoxazole prophylaxis in HIV helps prevent', '["Pneumocystis pneumonia, toxoplasmosis and some bacterial infections", "HIV transmission to partners", "Pregnancy", "All viral infections"]'::jsonb, 0, '✔ Pneumocystis pneumonia, toxoplasmosis and some bacterial infections: It is given according to national guidelines.

Why the other options are wrong:
✘ All viral infections: It is antibacterial and antiprotozoal.
✘ HIV transmission to partners: ART prevents transmission.
✘ Pregnancy: Not a contraceptive.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Good adherence to antiretroviral therapy means taking at least about', '["Doses only when feeling ill", "50% of doses", "One week each month", "95% of doses, on time, every day"]'::jsonb, 3, '✔ 95% of doses, on time, every day: Poor adherence leads to resistance.

Why the other options are wrong:
✘ 50% of doses: Too low.
✘ Doses only when feeling ill: Treatment is continuous.
✘ One week each month: Not adequate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An undetectable viral load in a person on ART means', '["The person was never infected", "HIV cannot be sexually transmitted to partners (U=U)", "ART can be stopped", "HIV is cured"]'::jsonb, 1, '✔ HIV cannot be sexually transmitted to partners (U=U): ART must continue to keep it undetectable.

Why the other options are wrong:
✘ HIV is cured: It is suppressed, not cured.
✘ ART can be stopped: Stopping causes rebound.
✘ The person was never infected: Not the meaning.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pre-exposure prophylaxis (PrEP) is', '["Antiretroviral drugs taken by HIV-negative people at high risk to prevent infection", "Treatment after exposure", "A vaccine", "Treatment for people with AIDS"]'::jsonb, 0, '✔ Antiretroviral drugs taken by HIV-negative people at high risk to prevent infection: It is highly effective when taken correctly.

Why the other options are wrong:
✘ Treatment for people with AIDS: That is ART.
✘ A vaccine: There is no licensed HIV vaccine.
✘ Treatment after exposure: That is PEP.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Type 1 diabetes is due to', '["Too much insulin", "Vitamin deficiency", "Autoimmune destruction of pancreatic beta cells, so insulin is absent", "Insulin resistance from obesity mainly"]'::jsonb, 2, '✔ Autoimmune destruction of pancreatic beta cells, so insulin is absent: Insulin treatment is always needed.

Why the other options are wrong:
✘ Insulin resistance from obesity mainly: That is type 2.
✘ Too much insulin: Not the cause.
✘ Vitamin deficiency: Not the cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'HbA1c reflects average blood glucose over the previous', '["1 week", "2 years", "24 hours", "2–3 months"]'::jsonb, 3, '✔ 2–3 months: It reflects the life of red blood cells.

Why the other options are wrong:
✘ 24 hours: Too short.
✘ 1 week: Too short.
✘ 2 years: Too long.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A diabetic patient who is unwell and not eating should', '["Continue insulin (doses may be adjusted), check glucose and ketones often, and drink fluids", "Double the insulin automatically", "Stop insulin completely", "Avoid fluids"]'::jsonb, 0, '✔ Continue insulin (doses may be adjusted), check glucose and ketones often, and drink fluids: Stopping insulin risks DKA (the "sick day rules").

Why the other options are wrong:
✘ Stop insulin completely: Risks DKA.
✘ Double the insulin automatically: May cause hypoglycaemia.
✘ Avoid fluids: Dehydration worsens control.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hyperosmolar hyperglycaemic state typically occurs in', '["Healthy athletes", "Older people with type 2 diabetes, with very high glucose and severe dehydration but little ketosis", "People with low glucose", "Children with type 1 diabetes and ketosis"]'::jsonb, 1, '✔ Older people with type 2 diabetes, with very high glucose and severe dehydration but little ketosis: It develops over days.

Why the other options are wrong:
✘ Children with type 1 diabetes and ketosis: That is DKA.
✘ People with low glucose: Opposite.
✘ Healthy athletes: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Signs of hypothyroidism include', '["Tremor and palpitations", "Tiredness, weight gain, cold intolerance, constipation, dry skin and slow pulse", "Bulging eyes with fast pulse", "Heat intolerance and weight loss"]'::jsonb, 1, '✔ Tiredness, weight gain, cold intolerance, constipation, dry skin and slow pulse: Levothyroxine replaces the hormone.

Why the other options are wrong:
✘ Heat intolerance and weight loss: These suggest hyperthyroidism.
✘ Tremor and palpitations: Hyperthyroid signs.
✘ Bulging eyes with fast pulse: Graves'' disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Thyroid storm is a dangerous complication of', '["Addison''s disease", "Uncontrolled hyperthyroidism, often triggered by surgery or infection", "Diabetes insipidus", "Hypothyroidism"]'::jsonb, 1, '✔ Uncontrolled hyperthyroidism, often triggered by surgery or infection: It causes high fever, tachycardia and confusion.

Why the other options are wrong:
✘ Hypothyroidism: That can cause myxoedema coma.
✘ Diabetes insipidus: Unrelated.
✘ Addison''s disease: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Addisonian crisis is treated urgently with', '["IV hydrocortisone, IV fluids and glucose", "Fluid restriction", "Diuretics", "Insulin"]'::jsonb, 0, '✔ IV hydrocortisone, IV fluids and glucose: It causes severe hypotension and shock.

Why the other options are wrong:
✘ Insulin: Not the treatment.
✘ Diuretics: Worsen hypotension.
✘ Fluid restriction: Fluids are needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A pheochromocytoma is a tumour of the', '["Thyroid", "Adrenal medulla that secretes adrenaline and noradrenaline", "Pituitary", "Pancreas"]'::jsonb, 1, '✔ Adrenal medulla that secretes adrenaline and noradrenaline: It causes episodes of severe hypertension, sweating and headache.

Why the other options are wrong:
✘ Thyroid: Unrelated.
✘ Pituitary: Unrelated.
✘ Pancreas: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Acromegaly in adults is caused by', '["Excess cortisol", "Excess insulin", "Excess growth hormone, usually from a pituitary tumour", "Lack of thyroid hormone"]'::jsonb, 2, '✔ Excess growth hormone, usually from a pituitary tumour: Hands, feet and jaw enlarge.

Why the other options are wrong:
✘ Lack of thyroid hormone: Not the cause.
✘ Excess insulin: Not the cause.
✘ Excess cortisol: That is Cushing''s.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before a colonoscopy, the patient usually needs', '["Bowel preparation with laxatives and a clear-fluid diet the day before", "A full bladder", "A heavy meal before the test", "No preparation"]'::jsonb, 0, '✔ Bowel preparation with laxatives and a clear-fluid diet the day before: A clear bowel allows a good view.

Why the other options are wrong:
✘ A heavy meal before the test: The bowel must be empty.
✘ No preparation: Preparation is essential.
✘ A full bladder: Not required.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before an abdominal ultrasound of the pelvis, the patient is often asked to', '["Empty the bladder completely", "Fast for 3 days", "Drink water so the bladder is full", "Take a laxative"]'::jsonb, 2, '✔ Drink water so the bladder is full: A full bladder lifts the bowel and acts as an acoustic window.

Why the other options are wrong:
✘ Empty the bladder completely: The bladder is needed full for pelvic scans.
✘ Fast for 3 days: Not required.
✘ Take a laxative: Not required.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After an upper GI endoscopy with throat spray, the patient should not eat or drink until', '["The doctor goes home", "Immediately after the procedure", "The next day only", "The gag (swallow) reflex returns, usually after about an hour"]'::jsonb, 3, '✔ The gag (swallow) reflex returns, usually after about an hour: Earlier intake risks aspiration.

Why the other options are wrong:
✘ Immediately after the procedure: Risk of aspiration.
✘ The next day only: Usually returns much sooner.
✘ The doctor goes home: Not the criterion.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Gastro-oesophageal reflux disease is improved by', '["Tight belts", "Smoking", "Lying flat after large meals", "Small meals, avoiding late meals, raising the head of the bed and weight loss"]'::jsonb, 3, '✔ Small meals, avoiding late meals, raising the head of the bed and weight loss: Acid suppressants help.

Why the other options are wrong:
✘ Lying flat after large meals: Worsens reflux.
✘ Smoking: Worsens reflux.
✘ Tight belts: Increase abdominal pressure.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Achalasia is a disorder in which', '["The colon is inflamed", "The stomach makes too much acid", "The lower oesophageal sphincter fails to relax, causing difficulty swallowing both solids and liquids", "The appendix is blocked"]'::jsonb, 2, '✔ The lower oesophageal sphincter fails to relax, causing difficulty swallowing both solids and liquids: Treatment includes dilatation or surgery.

Why the other options are wrong:
✘ The stomach makes too much acid: That is hyperacidity.
✘ The colon is inflamed: That is colitis.
✘ The appendix is blocked: That is appendicitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Crohn''s disease differs from ulcerative colitis because Crohn''s', '["Affects only the rectum", "Can affect any part of the gut from mouth to anus, with skip lesions and full-thickness inflammation", "Is caused by bacteria only", "Never causes fistulas"]'::jsonb, 1, '✔ Can affect any part of the gut from mouth to anus, with skip lesions and full-thickness inflammation: Ulcerative colitis affects the colon continuously from the rectum.

Why the other options are wrong:
✘ Affects only the rectum: That fits ulcerative colitis better.
✘ Is caused by bacteria only: The cause is immune-mediated.
✘ Never causes fistulas: Fistulas are common in Crohn''s.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Diverticulitis typically causes', '["Sudden central chest pain", "Painless haematuria", "Left lower abdominal pain, fever and change in bowel habit in an older person", "Right upper quadrant pain after fatty meals"]'::jsonb, 2, '✔ Left lower abdominal pain, fever and change in bowel habit in an older person: A high-fibre diet helps prevent diverticular disease.

Why the other options are wrong:
✘ Right upper quadrant pain after fatty meals: Suggests gallstones.
✘ Sudden central chest pain: Cardiac.
✘ Painless haematuria: Urological.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Anal fissure causes', '["Sharp pain on passing stool and bright red blood on the paper", "Black stools", "Painless massive bleeding", "Jaundice"]'::jsonb, 0, '✔ Sharp pain on passing stool and bright red blood on the paper: Softening stools and topical treatments help it heal.

Why the other options are wrong:
✘ Painless massive bleeding: Not typical.
✘ Black stools: Upper GI bleeding.
✘ Jaundice: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A pilonidal sinus is found', '["In the natal cleft over the sacrum, often containing hair", "On the scalp", "In the armpit", "In the mouth"]'::jsonb, 0, '✔ In the natal cleft over the sacrum, often containing hair: It is common in hairy young men.

Why the other options are wrong:
✘ In the armpit: Not the site.
✘ On the scalp: Not the site.
✘ In the mouth: Not the site.'),
('GNS 111–221 · Foundation of Nursing', 'Pain is best described as', '["Imaginary if no injury is visible", "Always proportional to tissue damage", "Whatever the person experiencing it says it is, existing whenever they say it does", "Only what the nurse can see"]'::jsonb, 2, '✔ Whatever the person experiencing it says it is, existing whenever they say it does: Self-report is the most reliable measure.

Why the other options are wrong:
✘ Only what the nurse can see: Many patients hide pain.
✘ Always proportional to tissue damage: Pain varies between people.
✘ Imaginary if no injury is visible: Pain can exist without visible injury.'),
('GNS 111–221 · Foundation of Nursing', 'A numerical pain rating scale asks the patient to rate pain from', '["0 (no pain) to 10 (worst pain imaginable)", "1 to 3 only", "A to Z", "100 to 1000"]'::jsonb, 0, '✔ 0 (no pain) to 10 (worst pain imaginable): For young children, the faces scale is used.

Why the other options are wrong:
✘ 1 to 3 only: Too narrow.
✘ A to Z: Not used.
✘ 100 to 1000: Not used.'),
('GNS 111–221 · Foundation of Nursing', 'Non-pharmacological pain relief includes', '["Prolonged bed rest in all cases", "Withholding fluids", "Positioning, distraction, relaxation, heat or cold and massage", "Ignoring the patient"]'::jsonb, 2, '✔ Positioning, distraction, relaxation, heat or cold and massage: These complement analgesics.

Why the other options are wrong:
✘ Withholding fluids: Not pain relief.
✘ Prolonged bed rest in all cases: Can worsen pain and complications.
✘ Ignoring the patient: Not pain relief.'),
('GNS 111–221 · Foundation of Nursing', 'Sleep deprivation in hospital is reduced by', '["Doing routine observations every 30 minutes all night unnecessarily", "Bright lights all night", "Giving caffeinated drinks at bedtime", "Reducing noise and light at night, grouping care, and pain relief"]'::jsonb, 3, '✔ Reducing noise and light at night, grouping care, and pain relief: Good sleep aids healing.

Why the other options are wrong:
✘ Doing routine observations every 30 minutes all night unnecessarily: This disrupts sleep.
✘ Bright lights all night: Disrupts sleep.
✘ Giving caffeinated drinks at bedtime: Disrupts sleep.'),
('GNS 111–221 · Foundation of Nursing', 'Constipation in a bedridden patient is prevented by', '["Delaying the call to the toilet", "Adequate fluids, high-fibre diet, mobility as able and privacy for toileting", "Restricting fluids", "Low-fibre diet"]'::jsonb, 1, '✔ Adequate fluids, high-fibre diet, mobility as able and privacy for toileting: Laxatives are used if needed.

Why the other options are wrong:
✘ Restricting fluids: Worsens constipation.
✘ Low-fibre diet: Worsens constipation.
✘ Delaying the call to the toilet: Worsens constipation.'),
('GNS 111–221 · Foundation of Nursing', 'Faecal impaction in an elderly patient may present with', '["Fever only", "Increased appetite", "Normal formed stools daily", "Overflow diarrhoea (liquid stool leaking around hard stool)"]'::jsonb, 3, '✔ Overflow diarrhoea (liquid stool leaking around hard stool): A rectal examination confirms it.

Why the other options are wrong:
✘ Normal formed stools daily: Not impaction.
✘ Increased appetite: Not typical.
✘ Fever only: Not typical.'),
('GNS 111–221 · Foundation of Nursing', 'Incontinence of urine in an older adult should first be', '["Assessed for causes such as infection, constipation, drugs or mobility problems", "Treated by restricting fluids severely", "Accepted as normal ageing", "Managed only with a permanent catheter"]'::jsonb, 0, '✔ Assessed for causes such as infection, constipation, drugs or mobility problems: Many causes are treatable.

Why the other options are wrong:
✘ Accepted as normal ageing: It is not inevitable.
✘ Managed only with a permanent catheter: Catheters are a last resort.
✘ Treated by restricting fluids severely: Causes dehydration and UTI.'),
('GNS 111–221 · Foundation of Nursing', 'Pelvic floor exercises help', '["Stress urinary incontinence, e.g. leakage on coughing or sneezing", "Prostate cancer cure", "Diabetes control", "Kidney stones"]'::jsonb, 0, '✔ Stress urinary incontinence, e.g. leakage on coughing or sneezing: They strengthen the muscles that support the bladder neck.

Why the other options are wrong:
✘ Kidney stones: Unrelated.
✘ Prostate cancer cure: Not a cure.
✘ Diabetes control: Unrelated.'),
('GNS 111–221 · Foundation of Nursing', 'The best way to prevent falls in hospital includes', '["Keeping the bed at its highest level", "Risk assessment, a clear floor, call bell in reach, good lighting, non-slip footwear and a low bed", "Dim lights at night with clutter around", "Restraining all elderly patients"]'::jsonb, 1, '✔ Risk assessment, a clear floor, call bell in reach, good lighting, non-slip footwear and a low bed: Review sedating drugs too.

Why the other options are wrong:
✘ Restraining all elderly patients: Restraint increases harm.
✘ Keeping the bed at its highest level: Increases fall injury.
✘ Dim lights at night with clutter around: Increases falls.'),
('GNS 111–221 · Foundation of Nursing', 'Passive range-of-motion exercises are done', '["Only on healthy people", "By the patient alone without help", "Against strong resistance", "By the nurse moving the patient''s joints when the patient cannot move them"]'::jsonb, 3, '✔ By the nurse moving the patient''s joints when the patient cannot move them: They prevent contractures and stiffness.

Why the other options are wrong:
✘ By the patient alone without help: That is active ROM.
✘ Only on healthy people: They help immobile patients.
✘ Against strong resistance: That is resistive exercise.'),
('GNS 111–221 · Foundation of Nursing', 'Foot drop in a bedridden patient is prevented by', '["Keeping the feet at right angles with a footboard or splint and doing ankle exercises", "Keeping the feet pointed downwards", "Tucking sheets tightly over the toes", "Avoiding all movement"]'::jsonb, 0, '✔ Keeping the feet at right angles with a footboard or splint and doing ankle exercises: Heavy bedclothes pushing the toes down contribute.

Why the other options are wrong:
✘ Tucking sheets tightly over the toes: Causes plantar flexion.
✘ Keeping the feet pointed downwards: Causes foot drop.
✘ Avoiding all movement: Leads to contractures.'),
('GNS 111–221 · Foundation of Nursing', 'A patient with dysphagia after a stroke should', '["Be given food quickly to finish the meal", "Be left to feed himself without supervision", "Have a swallow assessment before eating or drinking, sit upright and receive modified textures as advised", "Drink thin fluids lying flat"]'::jsonb, 2, '✔ Have a swallow assessment before eating or drinking, sit upright and receive modified textures as advised: This prevents aspiration pneumonia.

Why the other options are wrong:
✘ Drink thin fluids lying flat: Risks aspiration.
✘ Be given food quickly to finish the meal: Rushing increases choking.
✘ Be left to feed himself without supervision: Supervision is needed.'),
('GNS 111–221 · Foundation of Nursing', 'The nurse checks capillary refill by', '["Taking the temperature", "Pressing a nail bed or skin for 5 seconds and timing colour return, normally under 2 seconds", "Looking at the tongue", "Counting the pulse"]'::jsonb, 1, '✔ Pressing a nail bed or skin for 5 seconds and timing colour return, normally under 2 seconds: Delay suggests poor perfusion.

Why the other options are wrong:
✘ Counting the pulse: Different measure.
✘ Taking the temperature: Different measure.
✘ Looking at the tongue: Not the method.'),
('GNS 111–221 · Foundation of Nursing', 'Pyrexia of 38.5 °C with a respiratory rate of 26 and a heart rate of 115 in a postoperative patient suggests', '["Dehydration only", "Normal recovery", "Possible sepsis requiring urgent review", "Anxiety only"]'::jsonb, 2, '✔ Possible sepsis requiring urgent review: Early warning scores trigger escalation.

Why the other options are wrong:
✘ Normal recovery: These are abnormal.
✘ Dehydration only: Must exclude sepsis.
✘ Anxiety only: Must exclude serious causes.'),
('GNS 111–221 · Foundation of Nursing', 'An early warning score (e.g. NEWS) is used to', '["Replace clinical judgement", "Diagnose cancer", "Measure pain only", "Detect deterioration early from vital signs and trigger escalation"]'::jsonb, 3, '✔ Detect deterioration early from vital signs and trigger escalation: Higher scores need more urgent review.

Why the other options are wrong:
✘ Diagnose cancer: Not its purpose.
✘ Measure pain only: Not its purpose.
✘ Replace clinical judgement: It supports judgement.'),
('GNS 111–221 · Foundation of Nursing', 'The sepsis "six" actions in the first hour include', '["Wait for culture results before antibiotics", "Give antipyretic only", "Give oxygen, take blood cultures, give IV antibiotics, give IV fluids, check lactate and monitor urine output", "Restrict fluids"]'::jsonb, 2, '✔ Give oxygen, take blood cultures, give IV antibiotics, give IV fluids, check lactate and monitor urine output: Early treatment reduces deaths.

Why the other options are wrong:
✘ Wait for culture results before antibiotics: Delay increases mortality.
✘ Restrict fluids: Fluids are usually needed.
✘ Give antipyretic only: Not enough.'),
('GNS 312/321 · Child Health', 'A child''s normal heart rate at age 1 year is about', '["100–150 beats per minute", "40–60", "60–80", "180–220"]'::jsonb, 0, '✔ 100–150 beats per minute: Rates fall gradually with age towards adult values.

Why the other options are wrong:
✘ 60–80: Adult range.
✘ 180–220: Too fast.
✘ 40–60: Too slow.'),
('GNS 312/321 · Child Health', 'The usual age for first words with meaning is about', '["6 years", "3 months", "3 years", "12 months"]'::jsonb, 3, '✔ 12 months: Two-word phrases follow by about 2 years.

Why the other options are wrong:
✘ 3 months: Too early.
✘ 3 years: Delayed.
✘ 6 years: Very delayed.'),
('GNS 312/321 · Child Health', 'Toilet training is usually achieved by about', '["2–3 years", "1 month", "6 months", "8 years"]'::jsonb, 0, '✔ 2–3 years: Readiness varies between children.

Why the other options are wrong:
✘ 6 months: Too early.
✘ 8 years: Delayed.
✘ 1 month: Far too early.'),
('GNS 312/321 · Child Health', 'Delayed walking beyond 18 months should', '["Always be ignored", "Be assessed for developmental, neurological or muscular problems", "Be treated with vitamins without assessment", "Be considered normal always"]'::jsonb, 1, '✔ Be assessed for developmental, neurological or muscular problems: Early intervention helps.

Why the other options are wrong:
✘ Always be ignored: Needs assessment.
✘ Be treated with vitamins without assessment: Assessment comes first.
✘ Be considered normal always: Beyond 18 months needs review.'),
('GNS 312/321 · Child Health', 'Cerebral palsy is', '["A type of epilepsy only", "A progressive muscle disease", "An infection of the meninges", "A non-progressive disorder of movement and posture from brain injury around birth or early life"]'::jsonb, 3, '✔ A non-progressive disorder of movement and posture from brain injury around birth or early life: Physiotherapy and support help.

Why the other options are wrong:
✘ A progressive muscle disease: That is muscular dystrophy.
✘ An infection of the meninges: That is meningitis.
✘ A type of epilepsy only: Epilepsy may coexist.'),
('GNS 312/321 · Child Health', 'Duchenne muscular dystrophy affects mainly', '["Girls only", "Boys, causing progressive weakness and Gower''s sign", "Adults over 60", "The skin"]'::jsonb, 1, '✔ Boys, causing progressive weakness and Gower''s sign: It is X-linked recessive.

Why the other options are wrong:
✘ Girls only: Boys are mainly affected.
✘ Adults over 60: Childhood onset.
✘ The skin: Affects muscle.'),
('GNS 312/321 · Child Health', 'A child who has swallowed a button battery needs', '["A laxative only", "Reassurance; it will pass", "Urgent referral, as it can burn through the oesophagus within hours", "Induced vomiting"]'::jsonb, 2, '✔ Urgent referral, as it can burn through the oesophagus within hours: Do not induce vomiting.

Why the other options are wrong:
✘ Reassurance; it will pass: It can cause fatal injury.
✘ Induced vomiting: Not recommended.
✘ A laxative only: Not appropriate.'),
('GNS 312/321 · Child Health', 'To prevent accidental poisoning of children at home, parents should', '["Store medicines and chemicals out of reach, in original labelled containers", "Leave tablets on low tables", "Keep kerosene in soft-drink bottles", "Call medicines \"sweets\""]'::jsonb, 0, '✔ Store medicines and chemicals out of reach, in original labelled containers: Kerosene in drink bottles is a common cause of poisoning.

Why the other options are wrong:
✘ Keep kerosene in soft-drink bottles: A common cause of poisoning.
✘ Call medicines "sweets": Encourages ingestion.
✘ Leave tablets on low tables: Within reach.'),
('GNS 312/321 · Child Health', 'Immunisation in a child with a mild cold and no fever should', '["Never be given again", "Be postponed for a month", "Be replaced with antibiotics", "Go ahead as scheduled"]'::jsonb, 3, '✔ Go ahead as scheduled: Minor illness is not a contraindication.

Why the other options are wrong:
✘ Be postponed for a month: Not necessary.
✘ Never be given again: Not appropriate.
✘ Be replaced with antibiotics: Not appropriate.'),
('GNS 312/321 · Child Health', 'A true contraindication to a further dose of a vaccine is', '["A mild cold", "Prematurity alone", "Anaphylaxis after a previous dose of that vaccine", "Breastfeeding"]'::jsonb, 2, '✔ Anaphylaxis after a previous dose of that vaccine: Live vaccines are also avoided in severe immunosuppression.

Why the other options are wrong:
✘ A mild cold: Not a contraindication.
✘ Prematurity alone: Preterm babies are vaccinated by age.
✘ Breastfeeding: Not a contraindication.'),
('GNS 312/321 · Child Health', 'After an injection, a child develops mild fever and soreness at the site. This is', '["A reason to stop all vaccines", "Anaphylaxis", "Proof the vaccine failed", "A common minor reaction managed with comfort measures"]'::jsonb, 3, '✔ A common minor reaction managed with comfort measures: Parents are told to expect it.

Why the other options are wrong:
✘ A reason to stop all vaccines: Not a contraindication.
✘ Anaphylaxis: Anaphylaxis involves breathing or circulation.
✘ Proof the vaccine failed: Not related.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The age group targeted by HPV vaccination in Nigeria is', '["Newborn boys only", "Women over 60", "Pregnant women", "Girls aged about 9–14 years"]'::jsonb, 3, '✔ Girls aged about 9–14 years: Vaccinating before sexual debut gives the best protection.

Why the other options are wrong:
✘ Women over 60: Not the target.
✘ Newborn boys only: Not the target.
✘ Pregnant women: Not given in pregnancy.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Family health in community nursing focuses on', '["The family as a unit, including its structure, functions, coping and health needs", "Only children", "Only hospital care", "Only the sick member"]'::jsonb, 0, '✔ The family as a unit, including its structure, functions, coping and health needs: Families influence health behaviour.

Why the other options are wrong:
✘ Only the sick member: The whole family is considered.
✘ Only children: All members are included.
✘ Only hospital care: It is community-based.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The elderly in the community are at particular risk of', '["Falls, social isolation, malnutrition and multiple chronic diseases", "Neonatal jaundice", "Measles complications only", "Teething problems"]'::jsonb, 0, '✔ Falls, social isolation, malnutrition and multiple chronic diseases: Home visits and support services help.

Why the other options are wrong:
✘ Teething problems: Not relevant.
✘ Neonatal jaundice: Not relevant.
✘ Measles complications only: Not the main risk.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Adolescent health services should be', '["Judgemental about behaviour", "Youth-friendly, confidential, accessible and non-judgemental", "Expensive", "Run only during school hours with parents present"]'::jsonb, 1, '✔ Youth-friendly, confidential, accessible and non-judgemental: This encourages use for sexual and mental health.

Why the other options are wrong:
✘ Run only during school hours with parents present: Reduces confidentiality.
✘ Judgemental about behaviour: Discourages use.
✘ Expensive: Discourages use.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Road traffic accident prevention includes', '["Overloading vehicles", "Seat belts, helmets, speed limits, not drinking and driving, and safe roads", "Driving faster to save time", "Using phones while driving"]'::jsonb, 1, '✔ Seat belts, helmets, speed limits, not drinking and driving, and safe roads: Injuries are a major cause of youth deaths.

Why the other options are wrong:
✘ Driving faster to save time: Increases crashes.
✘ Using phones while driving: Distraction causes crashes.
✘ Overloading vehicles: Increases crashes.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Tobacco control measures include', '["Advertising to youth", "Taxes, bans on advertising and smoking in public places, and support to quit", "Ignoring second-hand smoke", "Free cigarettes"]'::jsonb, 1, '✔ Taxes, bans on advertising and smoking in public places, and support to quit: These reduce smoking rates.

Why the other options are wrong:
✘ Free cigarettes: Increases smoking.
✘ Advertising to youth: Increases smoking.
✘ Ignoring second-hand smoke: Harms others.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Hypertension screening in the community is important because', '["It is rare in Nigeria", "Hypertension always causes headaches", "Most people with high blood pressure have no symptoms until complications occur", "It only affects the elderly"]'::jsonb, 2, '✔ Most people with high blood pressure have no symptoms until complications occur: Early detection prevents stroke and heart disease.

Why the other options are wrong:
✘ Hypertension always causes headaches: Often silent.
✘ It is rare in Nigeria: It is very common.
✘ It only affects the elderly: Younger adults are affected too.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Prerenal acute kidney injury is commonly caused by', '["Kidney stones blocking both ureters", "Glomerulonephritis", "Reduced blood flow to the kidneys, e.g. dehydration, haemorrhage or shock", "Excess fluid intake"]'::jsonb, 2, '✔ Reduced blood flow to the kidneys, e.g. dehydration, haemorrhage or shock: Prompt fluid replacement can reverse it.

Why the other options are wrong:
✘ Kidney stones blocking both ureters: That is postrenal.
✘ Glomerulonephritis: That is intrinsic renal disease.
✘ Excess fluid intake: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Postrenal acute kidney injury is caused by', '["Sepsis", "Nephrotoxic drugs", "Obstruction to urine flow, such as an enlarged prostate", "Dehydration"]'::jsonb, 2, '✔ Obstruction to urine flow, such as an enlarged prostate: Relieving the obstruction restores function.

Why the other options are wrong:
✘ Dehydration: That is prerenal.
✘ Nephrotoxic drugs: Intrinsic.
✘ Sepsis: Usually prerenal or intrinsic.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with hyperkalaemia of 7.0 mmol/L and ECG changes needs, first,', '["Observation only", "Oral potassium", "A banana-rich diet", "IV calcium gluconate to protect the heart, then insulin with glucose to shift potassium into cells"]'::jsonb, 3, '✔ IV calcium gluconate to protect the heart, then insulin with glucose to shift potassium into cells: Then remove potassium from the body.

Why the other options are wrong:
✘ Oral potassium: Worsens it.
✘ Observation only: It is life-threatening.
✘ A banana-rich diet: Bananas are high in potassium.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Uraemic symptoms in kidney failure include', '["Nausea, itching, fatigue, confusion and a uraemic smell on the breath", "Improved concentration", "Excess urine with weight loss only", "Increased appetite and energy"]'::jsonb, 0, '✔ Nausea, itching, fatigue, confusion and a uraemic smell on the breath: Dialysis relieves them.

Why the other options are wrong:
✘ Increased appetite and energy: Not typical.
✘ Excess urine with weight loss only: Not typical.
✘ Improved concentration: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest causes of chronic kidney disease in Nigeria include', '["Asthma", "Appendicitis", "Hypertension, diabetes and chronic glomerulonephritis", "Conjunctivitis"]'::jsonb, 2, '✔ Hypertension, diabetes and chronic glomerulonephritis: Controlling BP and glucose slows progression.

Why the other options are wrong:
✘ Appendicitis: Not a cause.
✘ Asthma: Not a cause.
✘ Conjunctivitis: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haemodialysis removes waste by', '["Diffusion across a semi-permeable membrane into dialysate", "Filtering urine back into the blood", "Surgery on the kidneys", "Giving more fluid orally"]'::jsonb, 0, '✔ Diffusion across a semi-permeable membrane into dialysate: Fluid is removed by ultrafiltration.

Why the other options are wrong:
✘ Surgery on the kidneys: Not dialysis.
✘ Giving more fluid orally: Not dialysis.
✘ Filtering urine back into the blood: Not the process.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Disequilibrium syndrome during early dialysis causes', '["Fever from infection only", "Weight gain", "Headache, nausea, confusion and fits from rapid removal of urea", "Improved alertness"]'::jsonb, 2, '✔ Headache, nausea, confusion and fits from rapid removal of urea: Early sessions are kept short and gentle.

Why the other options are wrong:
✘ Weight gain: Not the syndrome.
✘ Improved alertness: Opposite.
✘ Fever from infection only: Different problem.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Bronchiectasis is characterised by', '["Normal airways", "Sudden chest pain only", "A dry cough only", "Permanently widened bronchi with chronic productive cough of large amounts of sputum"]'::jsonb, 3, '✔ Permanently widened bronchi with chronic productive cough of large amounts of sputum: Daily airway clearance is important.

Why the other options are wrong:
✘ A dry cough only: Usually productive.
✘ Sudden chest pain only: Not typical.
✘ Normal airways: The airways are dilated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Empyema is', '["Air in the pleural space", "Pus in the pleural space", "Blood in the pleural space", "Clear fluid in the pleural space"]'::jsonb, 1, '✔ Pus in the pleural space: It needs drainage and antibiotics.

Why the other options are wrong:
✘ Air in the pleural space: Pneumothorax.
✘ Blood in the pleural space: Haemothorax.
✘ Clear fluid in the pleural space: Simple effusion.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest pulmonary complication after major surgery is', '["Lung cancer", "Atelectasis, which can progress to pneumonia", "Pneumothorax in all cases", "Asthma"]'::jsonb, 1, '✔ Atelectasis, which can progress to pneumonia: Deep breathing and early mobilisation prevent it.

Why the other options are wrong:
✘ Lung cancer: Not a complication.
✘ Asthma: Not a complication.
✘ Pneumothorax in all cases: Uncommon.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Peak expiratory flow rate is used to', '["Diagnose heart attack", "Measure blood sugar", "Monitor asthma control and the severity of an attack", "Check kidney function"]'::jsonb, 2, '✔ Monitor asthma control and the severity of an attack: Patients compare readings with their personal best.

Why the other options are wrong:
✘ Diagnose heart attack: Not used.
✘ Measure blood sugar: Not used.
✘ Check kidney function: Not used.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The spacer device for a metered-dose inhaler helps by', '["Cooling the drug", "Replacing the drug", "Making the drug stronger", "Improving drug delivery to the lungs and reducing deposition in the mouth"]'::jsonb, 3, '✔ Improving drug delivery to the lungs and reducing deposition in the mouth: Especially useful for children and in acute attacks.

Why the other options are wrong:
✘ Making the drug stronger: Not the purpose.
✘ Replacing the drug: Not the purpose.
✘ Cooling the drug: Not the purpose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Polycythaemia means', '["Low red cell count", "Low white cells", "Low platelets", "An abnormally high red cell count or haemoglobin"]'::jsonb, 3, '✔ An abnormally high red cell count or haemoglobin: It thickens blood and increases clot risk.

Why the other options are wrong:
✘ Low red cell count: That is anaemia.
✘ Low platelets: Thrombocytopenia.
✘ Low white cells: Leucopenia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Thrombocytopenia increases the risk of', '["Clotting", "Hypertension", "Bleeding, such as petechiae, bruising and gum bleeding", "High blood glucose"]'::jsonb, 2, '✔ Bleeding, such as petechiae, bruising and gum bleeding: Avoid IM injections and use a soft toothbrush.

Why the other options are wrong:
✘ Clotting: Low platelets cause bleeding.
✘ Hypertension: Not typical.
✘ High blood glucose: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Disseminated intravascular coagulation (DIC) is', '["A type of anaemia from iron loss", "Excess vitamin K", "A normal response to a cut finger", "Widespread activation of clotting that consumes clotting factors and platelets, leading to bleeding"]'::jsonb, 3, '✔ Widespread activation of clotting that consumes clotting factors and platelets, leading to bleeding: It complicates sepsis, abruption and trauma.

Why the other options are wrong:
✘ A normal response to a cut finger: Not DIC.
✘ Excess vitamin K: Not DIC.
✘ A type of anaemia from iron loss: Not DIC.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Aplastic anaemia is due to', '["Excess iron intake", "Vitamin C excess", "Bone marrow failure producing too few of all blood cells", "Normal ageing"]'::jsonb, 2, '✔ Bone marrow failure producing too few of all blood cells: Patients have anaemia, infections and bleeding.

Why the other options are wrong:
✘ Excess iron intake: Not the cause.
✘ Vitamin C excess: Not the cause.
✘ Normal ageing: Not the cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An osteosarcoma most commonly occurs in', '["The skull only", "Teenagers and young adults, around the knee", "Adults over 80 mainly", "Infants only"]'::jsonb, 1, '✔ Teenagers and young adults, around the knee: Bone pain and swelling are typical.

Why the other options are wrong:
✘ Infants only: Not typical.
✘ Adults over 80 mainly: Not typical.
✘ The skull only: Long bones are commonest.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Dislocation of the shoulder most commonly occurs', '["Never in adults", "Upwards through the clavicle", "Anteriorly", "Posteriorly in most cases"]'::jsonb, 2, '✔ Anteriorly: The arm is held away from the body and the shoulder looks squared off.

Why the other options are wrong:
✘ Posteriorly in most cases: Less common.
✘ Upwards through the clavicle: Not possible.
✘ Never in adults: Common in young adults.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The RICE treatment for soft tissue injury stands for', '["Rub, Inject, Cut, Elevate", "Run, Ignore, Cool, Exercise", "Rest, Infection, Cast, Exercise", "Rest, Ice, Compression, Elevation"]'::jsonb, 3, '✔ Rest, Ice, Compression, Elevation: It reduces swelling and pain in the first 48 hours.

Why the other options are wrong:
✘ Run, Ignore, Cool, Exercise: Not RICE.
✘ Rub, Inject, Cut, Elevate: Not RICE.
✘ Rest, Infection, Cast, Exercise: Not RICE.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A Thomas splint is used for', '["Skull fractures", "Wrist fractures", "Rib fractures", "Fractures of the shaft of the femur"]'::jsonb, 3, '✔ Fractures of the shaft of the femur: It provides traction and immobilisation.

Why the other options are wrong:
✘ Wrist fractures: Not used.
✘ Skull fractures: Not used.
✘ Rib fractures: Not used.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Low back pain without red flags is best managed by', '["Opioids long term for all", "Staying active, simple analgesia and gradual return to activity", "Strict bed rest for weeks", "Immediate surgery"]'::jsonb, 1, '✔ Staying active, simple analgesia and gradual return to activity: Prolonged bed rest delays recovery.

Why the other options are wrong:
✘ Strict bed rest for weeks: Delays recovery.
✘ Immediate surgery: Rarely needed.
✘ Opioids long term for all: Not advised.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Red flags in back pain include', '["Pain that eases with movement", "Mild stiffness in the morning only", "Pain after lifting a heavy box without other symptoms", "Loss of bladder or bowel control, saddle numbness, weight loss, fever or history of cancer"]'::jsonb, 3, '✔ Loss of bladder or bowel control, saddle numbness, weight loss, fever or history of cancer: These need urgent assessment.

Why the other options are wrong:
✘ Pain after lifting a heavy box without other symptoms: Usually simple back pain.
✘ Pain that eases with movement: Mechanical.
✘ Mild stiffness in the morning only: Usually benign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Electrical burns are dangerous because', '["They are always superficial", "They only affect hair", "The visible skin wound may be small while deep tissues and the heart are damaged", "They never cause internal injury"]'::jsonb, 2, '✔ The visible skin wound may be small while deep tissues and the heart are damaged: ECG monitoring is required.

Why the other options are wrong:
✘ They never cause internal injury: They often do.
✘ They are always superficial: Not true.
✘ They only affect hair: Not true.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Circumferential full-thickness burns of a limb may need', '["Ice packs for hours", "Tight bandaging", "Escharotomy to relieve constriction and restore circulation", "Nothing"]'::jsonb, 2, '✔ Escharotomy to relieve constriction and restore circulation: The hard eschar acts like a tourniquet.

Why the other options are wrong:
✘ Tight bandaging: Worsens constriction.
✘ Ice packs for hours: Causes hypothermia and damage.
✘ Nothing: Circulation is at risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Inhalation injury in a burns patient is suggested by', '["Burns to the face, singed nasal hair, soot in the mouth, hoarse voice and stridor", "A sunburn on the back", "A burn on the foot only", "Normal voice and breathing"]'::jsonb, 0, '✔ Burns to the face, singed nasal hair, soot in the mouth, hoarse voice and stridor: Early intubation may be needed.

Why the other options are wrong:
✘ A burn on the foot only: Not suggestive.
✘ Normal voice and breathing: Reassuring.
✘ A sunburn on the back: Not suggestive.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A skin graft site should be', '["Massaged hard daily from day one", "Left exposed to dirt", "Soaked in hot water", "Immobilised and protected from shearing so the graft can take"]'::jsonb, 3, '✔ Immobilised and protected from shearing so the graft can take: Movement separates the graft from its bed.

Why the other options are wrong:
✘ Massaged hard daily from day one: Disrupts the graft.
✘ Left exposed to dirt: Risks infection.
✘ Soaked in hot water: Damages the graft.'),
('Midwifery · Labour & Delivery', 'Engagement of the fetal head means', '["The head is still floating above the brim", "The baby has been born", "The membranes have ruptured", "The widest diameter of the head has passed through the pelvic brim"]'::jsonb, 3, '✔ The widest diameter of the head has passed through the pelvic brim: On abdominal palpation, 2/5 or less of the head is palpable.

Why the other options are wrong:
✘ The head is still floating above the brim: Not engaged.
✘ The baby has been born: Not the meaning.
✘ The membranes have ruptured: Not the meaning.'),
('Midwifery · Labour & Delivery', 'In a primigravida, engagement of the fetal head commonly occurs at about', '["Only after delivery", "12 weeks", "36–38 weeks", "20 weeks"]'::jsonb, 2, '✔ 36–38 weeks: In multigravidae it may not engage until labour.

Why the other options are wrong:
✘ 12 weeks: Far too early.
✘ 20 weeks: Too early.
✘ Only after delivery: Not possible.'),
('Midwifery · Labour & Delivery', 'The true pelvis''s smallest anteroposterior diameter at the brim is the', '["Diagonal conjugate of 20 cm", "Obstetric conjugate, about 11 cm", "External conjugate of 3 cm", "Transverse diameter of 5 cm"]'::jsonb, 1, '✔ Obstetric conjugate, about 11 cm: It is the narrowest space the head must pass through.

Why the other options are wrong:
✘ Diagonal conjugate of 20 cm: The diagonal conjugate is about 12–13 cm.
✘ Transverse diameter of 5 cm: Too small; it is about 13 cm.
✘ External conjugate of 3 cm: Not realistic.'),
('Midwifery · Labour & Delivery', 'The gynaecoid pelvis is', '["Long oval anteroposteriorly", "Heart-shaped and narrow", "Flat oval", "The most common female pelvis, with a round brim, best suited for childbirth"]'::jsonb, 3, '✔ The most common female pelvis, with a round brim, best suited for childbirth: Android pelvises are heart-shaped and less favourable.

Why the other options are wrong:
✘ Heart-shaped and narrow: That is android.
✘ Long oval anteroposteriorly: That is anthropoid.
✘ Flat oval: That is platypelloid.'),
('Midwifery · Labour & Delivery', 'Moulding of the fetal skull means', '["Swelling of the scalp", "Bleeding under the periosteum", "Infection of the scalp", "Overlapping of the skull bones at the sutures to reduce head diameters during labour"]'::jsonb, 3, '✔ Overlapping of the skull bones at the sutures to reduce head diameters during labour: Severe moulding suggests obstruction.

Why the other options are wrong:
✘ Swelling of the scalp: That is caput.
✘ Bleeding under the periosteum: That is cephalhaematoma.
✘ Infection of the scalp: Not moulding.'),
('Midwifery · Labour & Delivery', 'The largest transverse diameter of the fetal skull is the', '["Mentovertical, 5 cm", "Biparietal diameter, about 9.5 cm", "Bitemporal, 2 cm", "Occipitofrontal, 15 cm"]'::jsonb, 1, '✔ Biparietal diameter, about 9.5 cm: It is between the two parietal eminences.

Why the other options are wrong:
✘ Bitemporal, 2 cm: Too small; it is about 8 cm.
✘ Occipitofrontal, 15 cm: This is anteroposterior, about 11.5 cm.
✘ Mentovertical, 5 cm: Not realistic.'),
('Midwifery · Labour & Delivery', 'Augmentation of labour with oxytocin requires', '["Bolus injection of 10 IU IV push", "No monitoring", "Use in obstructed labour", "Continuous monitoring of contractions and the fetal heart, with infusion rate titrated carefully"]'::jsonb, 3, '✔ Continuous monitoring of contractions and the fetal heart, with infusion rate titrated carefully: Hyperstimulation can cause fetal distress or rupture.

Why the other options are wrong:
✘ No monitoring: Unsafe.
✘ Bolus injection of 10 IU IV push: Unsafe in labour.
✘ Use in obstructed labour: Contraindicated.'),
('Midwifery · Labour & Delivery', 'Oxytocin infusion should be stopped if', '["The fetal heart is 140", "The mother asks for water", "Contractions are more than 5 in 10 minutes or last longer than 60 seconds, or there is fetal distress", "Contractions are 3 in 10 minutes"]'::jsonb, 2, '✔ Contractions are more than 5 in 10 minutes or last longer than 60 seconds, or there is fetal distress: This prevents hyperstimulation.

Why the other options are wrong:
✘ Contractions are 3 in 10 minutes: That is adequate.
✘ The fetal heart is 140: Normal.
✘ The mother asks for water: Not a reason.'),
('Midwifery · Labour & Delivery', 'Breech presentation at term may be managed by', '["Ignoring it", "Fundal pressure", "Offering external cephalic version from about 36–37 weeks if there are no contraindications", "Pulling the legs during labour"]'::jsonb, 2, '✔ Offering external cephalic version from about 36–37 weeks if there are no contraindications: Otherwise, caesarean or planned vaginal breech by skilled staff.

Why the other options are wrong:
✘ Pulling the legs during labour: Dangerous.
✘ Fundal pressure: Dangerous.
✘ Ignoring it: Needs planning.'),
('Midwifery · Labour & Delivery', 'Twin pregnancy increases the risk of', '["Lower blood pressure only", "Fewer complications", "Preterm labour, anaemia, pre-eclampsia, malpresentation and PPH", "Post-term pregnancy as a rule"]'::jsonb, 2, '✔ Preterm labour, anaemia, pre-eclampsia, malpresentation and PPH: More frequent antenatal care is needed.

Why the other options are wrong:
✘ Post-term pregnancy as a rule: Twins usually deliver earlier.
✘ Lower blood pressure only: Not the main concern.
✘ Fewer complications: More complications.'),
('Midwifery · Labour & Delivery', 'After the birth of the first twin, the midwife should', '["Deliver the placenta first", "Give oxytocin immediately", "Wait 24 hours", "Clamp the cord, check the lie and fetal heart of the second twin, and not give oxytocin until the second twin is born"]'::jsonb, 3, '✔ Clamp the cord, check the lie and fetal heart of the second twin, and not give oxytocin until the second twin is born: Oxytocin before delivery of twin 2 can trap it.

Why the other options are wrong:
✘ Give oxytocin immediately: Can trap the second twin.
✘ Deliver the placenta first: The second twin comes first.
✘ Wait 24 hours: Too long.'),
('Midwifery · Labour & Delivery', 'Prolonged rupture of membranes for more than 18 hours increases the risk of', '["Macrosomia", "Rhesus sensitisation only", "Chorioamnionitis and neonatal sepsis", "Post-term pregnancy"]'::jsonb, 2, '✔ Chorioamnionitis and neonatal sepsis: Antibiotics may be given per protocol.

Why the other options are wrong:
✘ Post-term pregnancy: Unrelated.
✘ Macrosomia: Unrelated.
✘ Rhesus sensitisation only: Not the main risk.'),
('Midwifery · Labour & Delivery', 'Uterine rupture in labour may be suspected when there is', '["Normal progress", "Mild backache only", "Regular painless contractions", "Sudden severe pain, cessation of contractions, maternal shock and fetal distress or absent fetal heart"]'::jsonb, 3, '✔ Sudden severe pain, cessation of contractions, maternal shock and fetal distress or absent fetal heart: Previous caesarean scars increase risk.

Why the other options are wrong:
✘ Regular painless contractions: Not typical.
✘ Normal progress: Not suggestive.
✘ Mild backache only: Not suggestive.'),
('Midwifery · Labour & Delivery', 'Vaginal birth after one previous caesarean section (VBAC) requires', '["Careful selection, delivery in a facility able to do emergency caesarean, and close monitoring", "Use of high-dose oxytocin routinely", "Home delivery", "No monitoring"]'::jsonb, 0, '✔ Careful selection, delivery in a facility able to do emergency caesarean, and close monitoring: Scar rupture is the main risk.

Why the other options are wrong:
✘ Home delivery: Unsafe.
✘ Use of high-dose oxytocin routinely: Increases rupture risk.
✘ No monitoring: Unsafe.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 2 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 2 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 2 (Dec 2026)'
 group by programme order by programme;

commit;
