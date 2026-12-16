-- Perioperative Nursing: gap-fill practice questions for sections of the older Learning modules that had few or no questions (sterile field, caesarean section, day-case surgery, robotic surgery, fluids, pain, anaesthesia, drugs, ICU topics, general courses)
-- (138 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative Nursing app sees these.
--   GSE 420 · Ethico-legal Aspects: 5
--   GSM 402 · Microbiology & Infection Control: 8
--   GST 401 · Behavioural Science: 7
--   GST 403 · Research & Statistics: 5
--   GST 405 · Computer Studies: 5
--   PAN 412 · Pharmacology: 10
--   PAN 414 · Anaesthesia: 19
--   PON 411 · Anatomy & Physiology: 10
--   PON 413 · Principles & Practice of Perioperative Nursing: 11
--   PON 415 · Post-Anaesthesia Care (PACU): 25
--   PON 416 · General Surgery: 13
--   PON 417 · Trauma & Orthopaedics: 1
--   PON 421 · Obstetric & Gynaecological Surgery: 4
--   PON 423 · Cardiothoracic Surgery: 6
--   PON 423 · Paediatric Surgery: 3
--   PON 423 · Urology: 6
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which part of a sterile surgical gown is considered sterile?', '["The front from chest to table level, and the sleeves from cuff to just above the elbow", "The whole gown, front and back", "The area below the waist down to the knees", "Only the sleeves"]'::jsonb, 0, '✔ The front from chest to table level, and the sleeves from cuff to just above the elbow: The back, the area below the table and the shoulders cannot be watched by the wearer, so they are treated as unsterile.

Why the other options are wrong:
✘ The whole gown, front and back: The back is out of the wearer''s sight and can touch unsterile surfaces. A wraparound gown still does not make the back fully sterile.
✘ Only the sleeves: The front from chest to table level is also sterile and is used to work in front of the field.
✘ The area below the waist down to the knees: Anything below the table level is unsterile because it cannot be seen and may touch unsterile surfaces.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A sterile drape is hanging over the edge of the instrument table. Which part is sterile?', '["Only the top surface of the table", "The whole drape, including the part hanging down", "Only the part hanging over the edge", "None of it once the table is opened"]'::jsonb, 0, '✔ Only the top surface of the table: Anything hanging below the table top is considered unsterile because it is out of sight and may touch unsterile things.

Why the other options are wrong:
✘ The whole drape, including the part hanging down: The hanging part is below the sterile level and is treated as contaminated.
✘ Only the part hanging over the edge: This is the reverse of the rule. The top is sterile, the overhang is not.
✘ None of it once the table is opened: A correctly opened table top stays sterile until contaminated.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Two scrubbed team members need to pass each other in theatre. They should pass', '["Front to back, so they can see where they are going", "Face to face or back to back", "Only after leaving the theatre", "Side by side with arms raised above the head"]'::jsonb, 1, '✔ Face to face or back to back: This keeps sterile fronts away from unsterile backs. Passing front to back risks contaminating a sterile gown.

Why the other options are wrong:
✘ Front to back, so they can see where they are going: A sterile front brushing an unsterile back contaminates the gown.
✘ Side by side with arms raised above the head: Hands must stay between waist and chest level, not above the head.
✘ Only after leaving the theatre: Scrubbed staff can pass each other safely using the correct rule.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A scrub nurse is unsure whether an instrument tip touched the unsterile part of the table. What should be done?', '["Dip it in sterile water and continue", "Consider it contaminated and replace it", "Use it only if the surgeon agrees", "Wipe it with a sterile swab and continue"]'::jsonb, 1, '✔ Consider it contaminated and replace it: The rule is "if in doubt, it is contaminated". The patient''s safety outweighs the small cost of replacing an item.

Why the other options are wrong:
✘ Wipe it with a sterile swab and continue: Wiping does not re-sterilise an instrument.
✘ Use it only if the surgeon agrees: The rule is not a matter of opinion. Doubt means contamination.
✘ Dip it in sterile water and continue: Rinsing does not sterilise an instrument.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'During caesarean section, the patient is tilted to the left on the operating table to', '["Help the baby turn to cephalic position", "Reduce the risk of wound infection", "Prevent aortocaval compression by the pregnant uterus", "Make it easier for the surgeon to reach the bladder"]'::jsonb, 2, '✔ Prevent aortocaval compression by the pregnant uterus: The heavy uterus can press on the inferior vena cava and aorta when the woman lies flat, causing hypotension and fetal distress.

Why the other options are wrong:
✘ Make it easier for the surgeon to reach the bladder: The tilt is not for surgical access.
✘ Reduce the risk of wound infection: Tilt does not affect infection risk.
✘ Help the baby turn to cephalic position: The tilt does not change the baby''s position.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Before a caesarean section, the theatre nurse should prepare a neonatal resuscitaire because', '["It replaces the need for a paediatrician", "The theatre must be ready to receive and resuscitate a second patient, the baby", "It is only needed for twin births", "It is used to warm the mother after surgery"]'::jsonb, 1, '✔ The theatre must be ready to receive and resuscitate a second patient, the baby: The resuscitaire gives warmth, suction, oxygen and a bag-mask. A person trained in neonatal resuscitation should be ready to receive the baby.

Why the other options are wrong:
✘ It is used to warm the mother after surgery: The resuscitaire is designed for the newborn.
✘ It replaces the need for a paediatrician: Equipment does not replace a skilled person to resuscitate the baby.
✘ It is only needed for twin births: Every caesarean needs neonatal resuscitation equipment ready.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'After the baby is delivered at caesarean section, which drug is usually given to contract the uterus?', '["Magnesium sulphate", "Oxytocin", "Salbutamol", "Atropine"]'::jsonb, 1, '✔ Oxytocin: Oxytocin makes the uterus contract and reduces blood loss. Its timing and dose follow the anaesthetist''s or obstetrician''s prescription.

Why the other options are wrong:
✘ Magnesium sulphate: Magnesium is used to prevent eclamptic fits. It relaxes muscle and does not contract the uterus.
✘ Salbutamol: Salbutamol relaxes smooth muscle and would reduce uterine tone.
✘ Atropine: Atropine increases heart rate and dries secretions. It does not contract the uterus.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Why must large abdominal swabs be counted before the uterus and abdomen are closed at caesarean section?', '["Large swabs are often packed into the abdomen and can easily be left behind", "The count is only needed if the surgeon asks", "Large swabs dissolve and so do not need counting", "Swabs are counted only at the end of the day"]'::jsonb, 0, '✔ Large swabs are often packed into the abdomen and can easily be left behind: A retained swab causes infection and fistula, and is a legal "never event". Counting before closing each layer prevents this.

Why the other options are wrong:
✘ The count is only needed if the surgeon asks: Counts are compulsory, not optional.
✘ Swabs are counted only at the end of the day: Counts are done before closure of each cavity and at the end of the operation.
✘ Large swabs dissolve and so do not need counting: Swabs do not dissolve. A retained swab causes serious harm.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which patient is suitable for day-case surgery?', '["An ASA II patient having a short, low-risk procedure, with a responsible adult to stay with them for 24 hours", "A patient who lives alone and has no escort home", "An ASA IV patient with unstable heart disease", "A patient having major bowel resection"]'::jsonb, 0, '✔ An ASA II patient having a short, low-risk procedure, with a responsible adult to stay with them for 24 hours: Day-case patients need stable health, a low-risk operation, an escort home and an adult at home overnight.

Why the other options are wrong:
✘ An ASA IV patient with unstable heart disease: This patient needs inpatient care and close monitoring.
✘ A patient who lives alone and has no escort home: Without a responsible adult the patient cannot be safely discharged on the same day.
✘ A patient having major bowel resection: Major operations need inpatient stay.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'After a general anaesthetic as a day case, the patient should be advised for 24 hours not to', '["Take prescribed pain relief", "Drink any fluids", "Drive, operate machines, drink alcohol or sign legal documents", "Walk or move around"]'::jsonb, 2, '✔ Drive, operate machines, drink alcohol or sign legal documents: Anaesthetic drugs can affect judgement and reaction time for up to 24 hours, even when the patient feels normal.

Why the other options are wrong:
✘ Drink any fluids: Fluids are encouraged once the patient is awake and not nauseated.
✘ Walk or move around: Early walking is encouraged to prevent DVT.
✘ Take prescribed pain relief: Pain relief should be taken as prescribed.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which is a discharge criterion after day-case surgery?', '["The patient has eaten a full meal", "Stable vital signs, awake and oriented, pain and nausea controlled, and able to walk", "All stitches have been removed", "The patient has slept for at least 8 hours in hospital"]'::jsonb, 1, '✔ Stable vital signs, awake and oriented, pain and nausea controlled, and able to walk: The patient must also have a dry wound, pass urine where required, and receive written instructions and a contact number.

Why the other options are wrong:
✘ The patient has slept for at least 8 hours in hospital: Sleep is not a discharge criterion.
✘ The patient has eaten a full meal: Eating a full meal is not required.
✘ All stitches have been removed: Stitches are usually removed later in the clinic or community.'),
('PON 416 · General Surgery', 'Skin staples are usually removed after about', '["6 weeks", "24 hours", "They never need removing because they dissolve", "7–10 days, using a staple remover"]'::jsonb, 3, '✔ 7–10 days, using a staple remover: Staples are quick to place and suit long wounds and the scalp. A special remover bends the staple so it lifts out easily.

Why the other options are wrong:
✘ 24 hours: The wound would not have healed enough and could open.
✘ 6 weeks: Staples left this long cause marks, infection and discomfort.
✘ They never need removing because they dissolve: Skin staples are metal and must be removed.'),
('PON 416 · General Surgery', 'Skin adhesive strips (Steri-Strips) and tissue glue are best for', '["Deep wounds under high tension", "Closing the abdominal fascia", "Small, low-tension wounds and wounds in children", "Bowel anastomosis"]'::jsonb, 2, '✔ Small, low-tension wounds and wounds in children: They avoid needles and stitch removal, but cannot hold wounds under tension.

Why the other options are wrong:
✘ Deep wounds under high tension: These need sutures or staples to hold the edges together.
✘ Bowel anastomosis: Bowel joins use sutures or internal staplers.
✘ Closing the abdominal fascia: Fascia needs strong sutures.'),
('PON 416 · General Surgery', 'Why must cartridges used with internal staplers be counted and recorded?', '["Because staplers are radioactive", "To charge the patient the correct fee only", "Each cartridge must be accounted for, and records allow traceability if a device fails", "Because cartridges can be reused on another patient"]'::jsonb, 2, '✔ Each cartridge must be accounted for, and records allow traceability if a device fails: Linear and circular staplers are used for bowel anastomosis. Recording batch numbers helps if a recall or complication occurs.

Why the other options are wrong:
✘ Because cartridges can be reused on another patient: Cartridges are single-use.
✘ To charge the patient the correct fee only: Cost recording happens, but the main reason is safety and traceability.
✘ Because staplers are radioactive: Staplers are not radioactive.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In robotic surgery, the theatre nurse''s key responsibility includes', '["Draping the robotic arms sterile, docking and undocking the robot, and knowing the emergency undocking procedure", "Sterilising the surgeon console with steam", "Leaving the theatre once the robot is docked", "Operating the surgeon console during the procedure"]'::jsonb, 0, '✔ Draping the robotic arms sterile, docking and undocking the robot, and knowing the emergency undocking procedure: If the patient arrests or bleeds heavily, the robot must be removed quickly so the team can reach the patient.

Why the other options are wrong:
✘ Operating the surgeon console during the procedure: The surgeon operates the console.
✘ Leaving the theatre once the robot is docked: The nurse remains in the room throughout.
✘ Sterilising the surgeon console with steam: The console is not sterile and is not sterilised. The arms are covered with sterile drapes.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Robotic pelvic surgery often uses steep Trendelenburg position. The nurse must', '["Avoid securing the patient so that they can move freely", "Protect the face and eyes and check that the patient cannot slide on the table", "Use head-up tilt instead without asking the surgeon", "Remove all padding to prevent the patient slipping"]'::jsonb, 1, '✔ Protect the face and eyes and check that the patient cannot slide on the table: Head-down tilt raises pressure in the head and eyes, and the patient can slip. Padding, anti-slip supports and eye protection are needed.

Why the other options are wrong:
✘ Remove all padding to prevent the patient slipping: Padding protects pressure areas and should not be removed.
✘ Avoid securing the patient so that they can move freely: The patient must be secured to prevent sliding.
✘ Use head-up tilt instead without asking the surgeon: The position is chosen by the surgical team for access.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The three main parts of a surgical robot system are', '["The surgeon console, the patient-side cart with robotic arms, and the vision cart", "The anaesthetic machine, the diathermy and the suction", "The laser, the smoke evacuator and the goggles", "The X-ray tube, the image intensifier and the monitor"]'::jsonb, 0, '✔ The surgeon console, the patient-side cart with robotic arms, and the vision cart: The vision cart gives the surgeon 3-D images. The patient-side cart holds the instruments and camera.

Why the other options are wrong:
✘ The anaesthetic machine, the diathermy and the suction: These are standard theatre equipment, not robot components.
✘ The X-ray tube, the image intensifier and the monitor: This describes a C-arm fluoroscopy unit.
✘ The laser, the smoke evacuator and the goggles: These are laser equipment.'),
('PAN 414 · Anaesthesia', 'The minimum target urine output for an adult during and after surgery is', '["Any amount, as long as the patient passed urine before surgery", "At least 0.5 ml/kg/hour", "At least 0.05 ml/kg/hour", "At least 5 ml/kg/hour"]'::jsonb, 1, '✔ At least 0.5 ml/kg/hour: For a 70 kg adult this is about 35 ml/hour. Lower output may mean hypovolaemia or kidney injury.

Why the other options are wrong:
✘ At least 5 ml/kg/hour: This is far too high and would be a sign of polyuria.
✘ At least 0.05 ml/kg/hour: This is far too low and would mean almost no urine.
✘ Any amount, as long as the patient passed urine before surgery: Urine output must be watched throughout.'),
('PAN 414 · Anaesthesia', 'Which is an example of a crystalloid?', '["Albumin", "Hartmann''s solution (Ringer''s lactate)", "Gelatin solution", "Packed red cells"]'::jsonb, 1, '✔ Hartmann''s solution (Ringer''s lactate): Crystalloids contain small molecules that pass easily out of vessels. Normal saline and dextrose solutions are other crystalloids.

Why the other options are wrong:
✘ Gelatin solution: Gelatins are colloids, containing large molecules that stay longer in the vessels.
✘ Albumin: Albumin is a colloid made from plasma.
✘ Packed red cells: Packed red cells are a blood product.'),
('PAN 414 · Anaesthesia', 'Which is NOT a way surgical patients lose fluid?', '["Breathing oxygen through a nasal cannula at a normal rate", "Evaporation from an open abdomen", "Third-space fluid shift into tissues and gut", "Pre-operative fasting"]'::jsonb, 0, '✔ Breathing oxygen through a nasal cannula at a normal rate: The other options are real losses. Fasting, bleeding, evaporation from open wounds and third-space shifts all reduce circulating volume.

Why the other options are wrong:
✘ Pre-operative fasting: Fasting means no intake, so a deficit builds up.
✘ Evaporation from an open abdomen: Large open wounds lose a lot of water by evaporation.
✘ Third-space fluid shift into tissues and gut: Fluid moves out of the circulation into tissues during major surgery.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Why is pain sometimes called the fifth vital sign?', '["Because it is the least important observation", "Because it should be assessed and recorded as regularly as pulse, BP, respiration and temperature", "Because it is only checked once a day", "Because it is measured with a thermometer"]'::jsonb, 1, '✔ Because it should be assessed and recorded as regularly as pulse, BP, respiration and temperature: Uncontrolled pain prevents deep breathing, coughing and walking, leading to chest infection, DVT and slower recovery.

Why the other options are wrong:
✘ Because it is measured with a thermometer: Pain is measured with pain scales, not a thermometer.
✘ Because it is only checked once a day: It should be checked regularly, especially after every dose of pain relief.
✘ Because it is the least important observation: It is just as important as the other vital signs.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which pain assessment tool is suitable for a baby or a non-verbal patient?', '["FLACC scale (face, legs, activity, cry, consolability)", "Verbal rating scale (none, mild, moderate, severe)", "Glasgow Coma Scale", "Numeric rating scale 0–10"]'::jsonb, 0, '✔ FLACC scale (face, legs, activity, cry, consolability): FLACC uses behaviour because the patient cannot report pain. Faces scales are for young children who can point.

Why the other options are wrong:
✘ Numeric rating scale 0–10: This needs the patient to understand and say a number.
✘ Verbal rating scale (none, mild, moderate, severe): This needs the patient to speak.
✘ Glasgow Coma Scale: The GCS measures consciousness, not pain.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'After a dose of IV morphine in PACU, the nurse should', '["Only reassess if the patient complains", "Wait until the next shift to reassess", "Reassess pain and sedation and breathing after the dose", "Assess pain only at rest"]'::jsonb, 2, '✔ Reassess pain and sedation and breathing after the dose: Every dose is followed by reassessment to check it worked and has not caused oversedation or slow breathing.

Why the other options are wrong:
✘ Wait until the next shift to reassess: Reassessment must happen soon after each dose.
✘ Only reassess if the patient complains: Patients may be too sleepy to complain if they are oversedated.
✘ Assess pain only at rest: Pain should also be assessed on movement and coughing.'),
('PON 423 · Paediatric Surgery', 'Hirschsprung''s disease is a congenital anomaly of the', '["Gut, where part of the bowel lacks nerve cells and cannot push stool along", "Central nervous system", "Limbs", "Urinary tract"]'::jsonb, 0, '✔ Gut, where part of the bowel lacks nerve cells and cannot push stool along: Babies present with delayed passage of meconium, abdominal swelling and vomiting.

Why the other options are wrong:
✘ Urinary tract: Urinary anomalies include hypospadias and posterior urethral valves.
✘ Central nervous system: CNS anomalies include hydrocephalus and spina bifida.
✘ Limbs: Limb anomalies include club foot and polydactyly.'),
('PON 423 · Paediatric Surgery', 'Posterior urethral valves are a congenital anomaly that causes', '["Fluid build-up in the brain", "Obstruction of urine flow from the bladder in boys", "Absence of nerve cells in the bowel", "Extra fingers"]'::jsonb, 1, '✔ Obstruction of urine flow from the bladder in boys: They can damage the bladder and kidneys before and after birth. Early diagnosis and surgery protect kidney function.

Why the other options are wrong:
✘ Absence of nerve cells in the bowel: This is Hirschsprung''s disease.
✘ Extra fingers: This is polydactyly.
✘ Fluid build-up in the brain: This is hydrocephalus.'),
('PON 423 · Paediatric Surgery', 'Which congenital anomaly involves fused fingers or toes?', '["Talipes (club foot)", "Polydactyly", "Syndactyly", "Torticollis"]'::jsonb, 2, '✔ Syndactyly: Polydactyly means extra digits. Syndactyly means joined digits.

Why the other options are wrong:
✘ Polydactyly: This means extra fingers or toes.
✘ Torticollis: This is a twisted neck from a tight sternomastoid muscle.
✘ Talipes (club foot): This is a foot turned inwards and downwards.'),
('PAN 412 · Pharmacology', 'A 1% lidocaine solution contains', '["1 mg per ml", "0.1 mg per ml", "100 mg per ml", "10 mg per ml"]'::jsonb, 3, '✔ 10 mg per ml: 1% means 1 g in 100 ml, which is 1,000 mg in 100 ml, or 10 mg/ml. A 2% solution has 20 mg/ml.

Why the other options are wrong:
✘ 1 mg per ml: This is 0.1%.
✘ 100 mg per ml: This is 10%.
✘ 0.1 mg per ml: This is 0.01%.'),
('PAN 412 · Pharmacology', 'Adrenaline 1 in 1,000 contains', '["0.01 mg per ml", "10 mg per ml", "1 mg per ml", "0.1 mg per ml"]'::jsonb, 2, '✔ 1 mg per ml: 1 in 1,000 means 1 g in 1,000 ml, which is 1 mg/ml. This strength is used IM for anaphylaxis.

Why the other options are wrong:
✘ 0.1 mg per ml: This is 1 in 10,000, the strength often used IV in cardiac arrest.
✘ 10 mg per ml: This is far too concentrated.
✘ 0.01 mg per ml: This is 1 in 100,000.'),
('PAN 412 · Pharmacology', 'The maximum safe dose of plain lidocaine (without adrenaline) is about', '["7 mg/kg", "20 mg/kg", "3 mg/kg", "0.5 mg/kg"]'::jsonb, 2, '✔ 3 mg/kg: With adrenaline it rises to about 7 mg/kg, because adrenaline slows absorption into the blood.

Why the other options are wrong:
✘ 7 mg/kg: This is the limit with adrenaline, not plain lidocaine.
✘ 20 mg/kg: This would cause severe toxicity.
✘ 0.5 mg/kg: This is well below the safe maximum.'),
('PAN 412 · Pharmacology', 'For a 60 kg adult, what is the maximum dose of bupivacaine at 2 mg/kg?', '["180 mg", "30 mg", "120 mg", "420 mg"]'::jsonb, 2, '✔ 120 mg: 2 × 60 = 120 mg. Bupivacaine is more cardiotoxic than lidocaine, so its maximum dose is lower.

Why the other options are wrong:
✘ 30 mg: This uses 0.5 mg/kg.
✘ 180 mg: This uses 3 mg/kg (the lidocaine figure).
✘ 420 mg: This uses 7 mg/kg, which would be dangerous.'),
('PAN 412 · Pharmacology', 'Local anaesthetic systemic toxicity (LAST) causing cardiac arrest is treated with', '["More local anaesthetic to stabilise the heart", "Naloxone", "20% lipid emulsion, 1.5 ml/kg IV bolus, with CPR", "Flumazenil"]'::jsonb, 2, '✔ 20% lipid emulsion, 1.5 ml/kg IV bolus, with CPR: Lipid absorbs the drug out of the heart tissue. Continue CPR, as recovery may take a long time.

Why the other options are wrong:
✘ More local anaesthetic to stabilise the heart: More drug would worsen the toxicity.
✘ Naloxone: Naloxone reverses opioids, not local anaesthetics.
✘ Flumazenil: Flumazenil reverses benzodiazepines.'),
('PAN 414 · Anaesthesia', 'In Guedel''s stages of anaesthesia, the stage of excitement is', '["Stage 4", "Stage 1", "Stage 2, with irregular breathing, movement and risk of laryngospasm and vomiting", "Stage 3"]'::jsonb, 2, '✔ Stage 2, with irregular breathing, movement and risk of laryngospasm and vomiting: Modern IV induction passes through this stage quickly. The team avoids stimulating the patient during it.

Why the other options are wrong:
✘ Stage 1: Stage 1 is analgesia, when the patient is still conscious.
✘ Stage 3: Stage 3 is surgical anaesthesia, with regular breathing.
✘ Stage 4: Stage 4 is medullary paralysis from overdose.'),
('PAN 414 · Anaesthesia', 'Guedel stage 4 (medullary paralysis) means', '["Light anaesthesia with the patient awake", "The ideal depth for surgery", "Overdose, with failure of breathing and circulation", "The excitement stage"]'::jsonb, 2, '✔ Overdose, with failure of breathing and circulation: It is an emergency. Anaesthetic depth is reduced and breathing and circulation supported.

Why the other options are wrong:
✘ The ideal depth for surgery: The ideal surgical depth is stage 3.
✘ Light anaesthesia with the patient awake: That is stage 1.
✘ The excitement stage: That is stage 2.'),
('PAN 414 · Anaesthesia', 'Surgery is normally performed in which Guedel stage?', '["Stage 3 (surgical anaesthesia)", "Stage 4", "Stage 1", "Stage 2"]'::jsonb, 0, '✔ Stage 3 (surgical anaesthesia): Breathing is regular and the eyes central. Stage 3 is divided into four planes.

Why the other options are wrong:
✘ Stage 1: The patient is still conscious.
✘ Stage 2: Excitement causes movement and airway problems.
✘ Stage 4: This is overdose.'),
('PAN 414 · Anaesthesia', 'From about how many weeks of pregnancy should a woman be placed with left lateral tilt when lying on her back?', '["About 8 weeks", "About 20 weeks", "Only after 40 weeks", "Tilt is never needed in pregnancy"]'::jsonb, 1, '✔ About 20 weeks: From about 20 weeks the uterus is large enough to compress the aorta and vena cava.

Why the other options are wrong:
✘ About 8 weeks: The uterus is still small and in the pelvis.
✘ Only after 40 weeks: Compression begins much earlier.
✘ Tilt is never needed in pregnancy: Tilt prevents supine hypotension.'),
('PAN 414 · Anaesthesia', 'For spinal anaesthesia for caesarean section, the block usually needs to reach', '["C4", "L1", "S2", "T4 (nipple level)"]'::jsonb, 3, '✔ T4 (nipple level): The peritoneum is handled during the operation, so a high block is needed for comfort.

Why the other options are wrong:
✘ L1: This is too low and the woman would feel pain.
✘ S2: This would cover only the perineum.
✘ C4: A block this high would paralyse the diaphragm.'),
('PAN 414 · Anaesthesia', 'A common formula to estimate the weight of a child aged 1–10 years is', '["3 × age + 20 kg", "Age × 10 kg", "(Age ÷ 2) + 4 kg", "2 × (age + 4) kg"]'::jsonb, 3, '✔ 2 × (age + 4) kg: For a 5-year-old, 2 × (5 + 4) = 18 kg. Weigh the child where possible.

Why the other options are wrong:
✘ Age × 10 kg: This gives far too high a weight.
✘ (Age ÷ 2) + 4 kg: This underestimates weight.
✘ 3 × age + 20 kg: This is not the standard formula.'),
('PAN 414 · Anaesthesia', 'The magnesium sulphate loading dose for severe pre-eclampsia or eclampsia is', '["4 mg IV once", "40 g IV, then 10 g/hour", "0.4 g IV only", "4 g IV, then 1 g/hour infusion"]'::jsonb, 3, '✔ 4 g IV, then 1 g/hour infusion: Watch reflexes, breathing and urine output for toxicity. Calcium gluconate is the antidote.

Why the other options are wrong:
✘ 40 g IV, then 10 g/hour: This is ten times too much.
✘ 0.4 g IV only: This is far too little.
✘ 4 mg IV once: Magnesium is given in grams, not milligrams.'),
('PAN 414 · Anaesthesia', 'A patient for emergency laparotomy is treated as having a full stomach, so before induction the team should', '["Aspirate the nasogastric tube and use rapid sequence induction", "Wait until the patient has fasted for 6 hours", "Give a large drink of water", "Use a laryngeal mask airway to protect the airway"]'::jsonb, 0, '✔ Aspirate the nasogastric tube and use rapid sequence induction: Emptying the stomach and securing the airway quickly lowers the risk of aspiration.

Why the other options are wrong:
✘ Wait until the patient has fasted for 6 hours: Emergency surgery cannot wait.
✘ Give a large drink of water: This increases the risk of aspiration.
✘ Use a laryngeal mask airway to protect the airway: An LMA does not protect against aspiration.'),
('PAN 414 · Anaesthesia', 'In suspected meningitis in a child, antibiotics should be given', '["Only after the lumbar puncture result returns", "After the fever settles", "Immediately, without waiting for a lumbar puncture", "Only after a CT scan"]'::jsonb, 2, '✔ Immediately, without waiting for a lumbar puncture: Delaying antibiotics increases death and disability. A lumbar puncture can be done later if safe.

Why the other options are wrong:
✘ Only after the lumbar puncture result returns: This delay can be fatal.
✘ Only after a CT scan: Antibiotics come first.
✘ After the fever settles: Fever may not settle without treatment.'),
('PON 416 · General Surgery', 'Under the ASA classification, a patient with severe systemic disease that is a constant threat to life is', '["ASA III", "ASA II", "ASA IV", "ASA I"]'::jsonb, 2, '✔ ASA IV: ASA III is severe disease limiting activity. ASA V is moribund, not expected to survive 24 hours.

Why the other options are wrong:
✘ ASA I: ASA I is a normal healthy patient.
✘ ASA II: ASA II is mild systemic disease without limitation.
✘ ASA III: ASA III is severe disease that limits activity but is not a constant threat to life.'),
('PON 416 · General Surgery', 'Which is a surgical (not patient) risk factor for post-operative complications?', '["Diabetes", "Advanced age", "Emergency surgery with large blood loss", "Smoking"]'::jsonb, 2, '✔ Emergency surgery with large blood loss: Surgical risk factors include emergency, major, body-cavity or long operations with large blood loss.

Why the other options are wrong:
✘ Smoking: This is a patient factor.
✘ Diabetes: This is a patient factor.
✘ Advanced age: This is a patient factor.'),
('PON 416 · General Surgery', 'Critical care outreach is best described as', '["A team that transports patients between hospitals only", "The theatre team that prepares the ICU bed", "A nurse-led team that reviews deteriorating patients on the wards", "An outpatient follow-up clinic"]'::jsonb, 2, '✔ A nurse-led team that reviews deteriorating patients on the wards: It is "critical care without walls", spotting problems early to prevent cardiac arrest or late ICU admission.

Why the other options are wrong:
✘ A team that transports patients between hospitals only: Transfer teams are different.
✘ An outpatient follow-up clinic: Outreach works with inpatients on the wards.
✘ The theatre team that prepares the ICU bed: Outreach is a ward-based review team.'),
('PON 416 · General Surgery', 'In bowel obstruction, which cause is located inside the lumen of the bowel?', '["Colon cancer stricture", "Adhesions", "Strangulated hernia", "Gallstone, bezoar or worm bolus (Ascaris)"]'::jsonb, 3, '✔ Gallstone, bezoar or worm bolus (Ascaris): Intraluminal causes block from inside. Hernias and adhesions are outside the wall, and tumours or strictures are in the wall.

Why the other options are wrong:
✘ Adhesions: Adhesions are outside the wall (extramural).
✘ Strangulated hernia: A hernia compresses the bowel from outside.
✘ Colon cancer stricture: A tumour or stricture is in the wall (intramural).'),
('PON 416 · General Surgery', 'Paralytic ileus is an example of', '["Strangulated obstruction from a hernia", "Intraluminal obstruction from a foreign body", "Mechanical obstruction from a band adhesion", "Adynamic obstruction, where peristalsis is absent but there is no physical blockage"]'::jsonb, 3, '✔ Adynamic obstruction, where peristalsis is absent but there is no physical blockage: It often follows abdominal surgery. Treatment is supportive with NG decompression and fluids.

Why the other options are wrong:
✘ Mechanical obstruction from a band adhesion: Adhesions cause mechanical obstruction.
✘ Strangulated obstruction from a hernia: Strangulation means blood supply is cut off.
✘ Intraluminal obstruction from a foreign body: This is a mechanical cause.'),
('PON 416 · General Surgery', 'Strangulated bowel obstruction means', '["Obstruction that is only partial", "Obstruction caused by worms", "Obstruction with no blockage", "The blood supply to the obstructed bowel is cut off, risking gangrene"]'::jsonb, 3, '✔ The blood supply to the obstructed bowel is cut off, risking gangrene: It is a surgical emergency. Fever, constant pain, tachycardia and tenderness suggest strangulation.

Why the other options are wrong:
✘ Obstruction that is only partial: Partial obstruction is called incomplete.
✘ Obstruction caused by worms: Worms cause intraluminal obstruction.
✘ Obstruction with no blockage: This describes adynamic ileus.'),
('PON 423 · Cardiothoracic Surgery', 'Which chest injury is suggested by unequal blood pressures in the arms and a widened mediastinum after a high-speed crash?', '["Thoracic aortic disruption", "Pulmonary contusion", "Simple rib fracture", "Diaphragmatic injury"]'::jsonb, 0, '✔ Thoracic aortic disruption: Confirm with CT. Keep systolic BP below about 100 mmHg until repair to reduce the risk of rupture.

Why the other options are wrong:
✘ Simple rib fracture: A rib fracture does not widen the mediastinum.
✘ Pulmonary contusion: Contusion causes worsening hypoxia, not unequal arm pressures.
✘ Diaphragmatic injury: This shows bowel or stomach in the chest on X-ray.'),
('PON 423 · Cardiothoracic Surgery', 'Bowel or stomach seen in the chest on X-ray after a penetrating wound below the 5th intercostal space suggests', '["Diaphragmatic injury", "Tension pneumothorax", "Aortic disruption", "Oesophageal injury"]'::jsonb, 0, '✔ Diaphragmatic injury: The diaphragm is torn, letting abdominal organs move into the chest. It is repaired surgically.

Why the other options are wrong:
✘ Tension pneumothorax: This shows a collapsed lung and shifted trachea, not bowel in the chest.
✘ Oesophageal injury: This shows mediastinal air and causes painful swallowing.
✘ Aortic disruption: This shows a widened mediastinum.'),
('PON 423 · Cardiothoracic Surgery', 'Pulmonary contusion under a flail segment typically causes', '["Hypoxia that worsens over 24–48 hours", "Unequal arm blood pressures", "Bowel sounds in the chest", "Immediate death in every case"]'::jsonb, 0, '✔ Hypoxia that worsens over 24–48 hours: The bruised lung fills with blood and fluid. Avoid fluid overload and give oxygen, pain relief and physiotherapy.

Why the other options are wrong:
✘ Immediate death in every case: Many patients recover with good care.
✘ Bowel sounds in the chest: This suggests diaphragmatic injury.
✘ Unequal arm blood pressures: This suggests aortic injury.'),
('PON 423 · Cardiothoracic Surgery', 'After blunt chest trauma, a patient with ECG changes should have', '["Only a chest X-ray, as ECG changes are expected", "No monitoring if the patient feels well", "ECG monitoring for at least 24 hours, as blunt myocardial injury can cause arrhythmias", "Immediate discharge home"]'::jsonb, 2, '✔ ECG monitoring for at least 24 hours, as blunt myocardial injury can cause arrhythmias: Most arrhythmias occur early. Close monitoring allows quick treatment.

Why the other options are wrong:
✘ No monitoring if the patient feels well: Arrhythmias may appear without warning.
✘ Immediate discharge home: The patient needs observation.
✘ Only a chest X-ray, as ECG changes are expected: ECG changes need monitoring.'),
('PON 423 · Cardiothoracic Surgery', 'When should an underwater-seal chest drain tube be clamped?', '["When the water level is swinging", "Every night to rest the lung", "Only briefly when moving the bottle, changing it, or if the bottle breaks", "Whenever the patient walks to the toilet"]'::jsonb, 2, '✔ Only briefly when moving the bottle, changing it, or if the bottle breaks: Routine clamping can cause tension pneumothorax. Two clamps are kept at the bedside for these situations.

Why the other options are wrong:
✘ Whenever the patient walks to the toilet: The bottle is carried below chest level without clamping.
✘ Every night to rest the lung: Clamping does not rest the lung and is dangerous.
✘ When the water level is swinging: Swinging is normal and shows the tube is open.'),
('PON 423 · Cardiothoracic Surgery', 'The water column in an underwater-seal bottle stops swinging suddenly. This may mean', '["The patient needs the drain removed at once", "The bottle needs more antiseptic added", "The system is working perfectly", "The tube is blocked, kinked or displaced, or the lung has fully re-expanded"]'::jsonb, 3, '✔ The tube is blocked, kinked or displaced, or the lung has fully re-expanded: Check the tubing and the patient. A sudden stop with breathlessness suggests a problem.

Why the other options are wrong:
✘ The system is working perfectly: Swinging shows the system is open. Its sudden loss needs checking.
✘ The patient needs the drain removed at once: Removal depends on assessment and a chest X-ray.
✘ The bottle needs more antiseptic added: The bottle contains sterile water, not antiseptic.'),
('PON 417 · Trauma & Orthopaedics', 'Which orthopaedic complication may need ICU admission because of sudden breathlessness, confusion and a petechial rash 24–72 hours after a long-bone fracture?', '["Malunion", "Simple wound infection", "Fat embolism syndrome", "Compartment syndrome only"]'::jsonb, 2, '✔ Fat embolism syndrome: Fat droplets enter the circulation from the marrow and block small vessels in the lungs, brain and skin.

Why the other options are wrong:
✘ Simple wound infection: This does not cause sudden breathlessness and petechiae.
✘ Malunion: Malunion is a late healing problem.
✘ Compartment syndrome only: Compartment syndrome causes limb pain, not breathlessness and rash.'),
('PON 416 · General Surgery', 'Using the Parkland formula, a 70 kg patient with 40% burns needs how much fluid in the first 24 hours?', '["11,200 ml", "2,800 ml", "28,000 ml", "5,600 ml"]'::jsonb, 0, '✔ 11,200 ml: 4 ml × 70 kg × 40% = 11,200 ml. Half (5,600 ml) is given in the first 8 hours from the time of the burn, and the rest over the next 16 hours.

Why the other options are wrong:
✘ 2,800 ml: This uses 1 ml instead of 4 ml.
✘ 5,600 ml: This is only the first 8-hour portion.
✘ 28,000 ml: This is too much and would cause fluid overload.'),
('PON 416 · General Surgery', 'In the Parkland formula, the first half of the fluid is given over', '["The first 24 hours", "The first 2 hours", "The first 8 hours from the time of the burn, not from arrival at hospital", "The first 8 hours from arrival in hospital"]'::jsonb, 2, '✔ The first 8 hours from the time of the burn, not from arrival at hospital: If the patient arrives late, the remaining fluid of the first half is given faster to catch up.

Why the other options are wrong:
✘ The first 24 hours: The first half is given in 8 hours, the second half in 16 hours.
✘ The first 2 hours: This is too fast.
✘ The first 8 hours from arrival in hospital: Timing starts from the burn itself.'),
('PON 423 · Urology', 'Which is a voiding (obstructive) symptom of benign prostatic enlargement?', '["Urgency", "Hesitancy and poor stream", "Nocturia", "Frequency"]'::jsonb, 1, '✔ Hesitancy and poor stream: Others include straining, intermittency, incomplete emptying and terminal dribbling.

Why the other options are wrong:
✘ Frequency: This is a storage (irritative) symptom.
✘ Nocturia: This is a storage symptom.
✘ Urgency: This is a storage symptom.'),
('PON 423 · Urology', 'Which is an indication for prostatectomy in benign prostatic enlargement?', '["Recurrent urinary retention", "Any man over 50 years", "A single mild episode of nocturia", "Normal flow with no symptoms"]'::jsonb, 0, '✔ Recurrent urinary retention: Other indications include renal insufficiency, recurrent UTI, gross haematuria and bladder stones.

Why the other options are wrong:
✘ A single mild episode of nocturia: Mild symptoms are treated with lifestyle changes or drugs first.
✘ Normal flow with no symptoms: No treatment is needed.
✘ Any man over 50 years: Age alone is not an indication.'),
('PON 423 · Urology', 'An extraperitoneal bladder rupture is usually treated with', '["No treatment", "Nephrectomy", "Immediate open repair in all cases", "A urethral catheter for about 10 days"]'::jsonb, 3, '✔ A urethral catheter for about 10 days: Surgery is needed only if the bladder neck is injured, bone fragments are present, or there is a rectal or vaginal tear.

Why the other options are wrong:
✘ Immediate open repair in all cases: Most extraperitoneal ruptures heal with catheter drainage.
✘ No treatment: The bladder must be drained to heal.
✘ Nephrectomy: The kidney is not involved.'),
('PON 423 · Urology', 'An intraperitoneal bladder rupture is usually treated with', '["Antibiotics only", "A catheter alone for 10 days", "Surgical repair in two layers with a drain and catheter", "Bed rest only"]'::jsonb, 2, '✔ Surgical repair in two layers with a drain and catheter: Urine leaking into the peritoneal cavity causes peritonitis, so surgical repair is needed.

Why the other options are wrong:
✘ A catheter alone for 10 days: This is enough for most extraperitoneal ruptures but not intraperitoneal ones.
✘ Antibiotics only: The tear must be repaired.
✘ Bed rest only: The leak will not close by itself.'),
('PON 423 · Urology', 'Which is an absolute contraindication to renal transplantation?', '["Being over 40 years of age", "Well-controlled hypertension", "Being on dialysis", "Active cancer"]'::jsonb, 3, '✔ Active cancer: Immunosuppression after transplant would let the cancer spread. Active infection and irreversible heart, lung or liver failure are also absolute contraindications.

Why the other options are wrong:
✘ Well-controlled hypertension: Hypertension is common in kidney failure and is not a contraindication if controlled.
✘ Being over 40 years of age: Age alone is not a contraindication.
✘ Being on dialysis: Most transplant recipients are on dialysis.'),
('PON 423 · Urology', 'Which kidney donor type gives the best transplant results?', '["Living related donor, especially an identical twin", "Animal donor", "Deceased donor after cardiac death", "Any donor, because results are all the same"]'::jsonb, 0, '✔ Living related donor, especially an identical twin: Close tissue matching reduces rejection. Deceased donors include donation after brain death or cardiac death.

Why the other options are wrong:
✘ Deceased donor after cardiac death: These kidneys have more early dysfunction.
✘ Any donor, because results are all the same: Results differ by donor type and matching.
✘ Animal donor: Animal organ transplant is experimental and not standard.'),
('PAN 412 · Pharmacology', 'How many days before thyroidectomy is Lugol''s iodine usually given?', '["3 months", "About 10–15 days", "1 day", "Only after surgery"]'::jsonb, 1, '✔ About 10–15 days: It reduces gland vascularity and hormone release, making surgery safer.

Why the other options are wrong:
✘ 1 day: One day is too short.
✘ 3 months: Its effect does not last this long.
✘ Only after surgery: It is given before surgery.'),
('PON 416 · General Surgery', 'The commonest type of thyroid cancer is', '["Medullary carcinoma", "Papillary carcinoma, about 85% of cases", "Follicular carcinoma", "Anaplastic carcinoma"]'::jsonb, 1, '✔ Papillary carcinoma, about 85% of cases: It usually has a good prognosis. Anaplastic carcinoma is the most aggressive.

Why the other options are wrong:
✘ Anaplastic carcinoma: This is rare but the most aggressive.
✘ Medullary carcinoma: This is less common and arises from C-cells.
✘ Follicular carcinoma: This is the second commonest.'),
('PON 416 · General Surgery', 'Graves'' disease causes about what proportion of hyperthyroidism?', '["About 75%", "About 5%", "100%", "About 25%"]'::jsonb, 0, '✔ About 75%: It is an autoimmune disease where antibodies stimulate the thyroid.

Why the other options are wrong:
✘ About 5%: This underestimates it.
✘ About 25%: This underestimates it.
✘ 100%: Other causes include toxic nodular goitre and thyroiditis.'),
('PON 411 · Anatomy & Physiology', 'A blood glucose of 7.0 mmol/L is equal to about', '["70 mg/dL", "700 mg/dL", "126 mg/dL", "39 mg/dL"]'::jsonb, 2, '✔ 126 mg/dL: Multiply mmol/L by 18 to get mg/dL. 7.0 × 18 = 126.

Why the other options are wrong:
✘ 70 mg/dL: This multiplies by 10.
✘ 39 mg/dL: This divides by 18 instead of multiplying.
✘ 700 mg/dL: This multiplies by 100.'),
('PON 411 · Anatomy & Physiology', 'In the bedside finger-thumb test, if you can feel the dermis between finger and thumb over the triceps, it suggests', '["Excellent nutritional state", "Dehydration only", "Overweight", "Body fat below about 30%"]'::jsonb, 3, '✔ Body fat below about 30%: It is a quick bedside sign of fat loss in malnutrition.

Why the other options are wrong:
✘ Excellent nutritional state: Feeling the dermis means little fat remains.
✘ Dehydration only: The test measures fat stores, not hydration.
✘ Overweight: An overweight patient would have thick fat.'),
('PON 411 · Anatomy & Physiology', 'In the bedside tendon-bone test, palpable tendons and sharp shoulder bones suggest', '["Loss of more than 30% of protein stores", "Normal muscle bulk", "Fluid overload", "Obesity"]'::jsonb, 0, '✔ Loss of more than 30% of protein stores: Muscle wasting shows severe protein loss.

Why the other options are wrong:
✘ Normal muscle bulk: Normal bulk covers tendons and bones.
✘ Obesity: Obesity hides tendons and bones.
✘ Fluid overload: Oedema does not show tendons.'),
('PON 411 · Anatomy & Physiology', 'Which skin cells make melanin?', '["Melanocytes in the basal layer", "Merkel cells", "Keratinocytes", "Langerhans cells"]'::jsonb, 0, '✔ Melanocytes in the basal layer: Melanin protects against UV light. Eumelanin gives darker skin and pheomelanin lighter skin.

Why the other options are wrong:
✘ Keratinocytes: These make keratin and form most of the epidermis.
✘ Langerhans cells: These are immune cells.
✘ Merkel cells: These sense light touch.'),
('PON 411 · Anatomy & Physiology', 'Langerhans cells in the epidermis are', '["Pigment-producing cells", "Immune (antigen-presenting) cells", "Insulin-producing cells", "Touch receptors"]'::jsonb, 1, '✔ Immune (antigen-presenting) cells: They come from bone marrow and help defend the skin against microbes.

Why the other options are wrong:
✘ Pigment-producing cells: These are melanocytes.
✘ Touch receptors: These are Merkel cells.
✘ Insulin-producing cells: These are beta cells in the pancreas, not the skin.'),
('PON 411 · Anatomy & Physiology', 'Keratinocytes form about what proportion of the epidermis?', '["About 95%", "None, as the epidermis has no keratinocytes", "About 5%", "About 50%"]'::jsonb, 0, '✔ About 95%: They form in the basal layer and rise to the surface in 28–42 days, making the waterproof barrier.

Why the other options are wrong:
✘ About 5%: This is too low.
✘ About 50%: This is too low.
✘ None, as the epidermis has no keratinocytes: Keratinocytes are the main epidermal cell.'),
('PON 411 · Anatomy & Physiology', 'When removing adhesive tape from an elderly patient''s skin, the nurse should', '["Remove it gently, low and slow, to prevent skin tears", "Pull it off quickly in one movement", "Use extra-strong tape for every dressing", "Leave it on permanently"]'::jsonb, 0, '✔ Remove it gently, low and slow, to prevent skin tears: Ageing skin is thin with poor blood supply and tears easily.

Why the other options are wrong:
✘ Pull it off quickly in one movement: This can tear fragile skin.
✘ Leave it on permanently: Tape must be changed to check the skin.
✘ Use extra-strong tape for every dressing: Strong adhesives increase the risk of skin tears.'),
('GSM 402 · Microbiology & Infection Control', 'Surgical antibiotic prophylaxis is best given', '["Only after the wound becomes infected", "IV within the hour or two before the incision, usually as a single dose", "The day before admission by mouth", "For 2 weeks after every operation"]'::jsonb, 1, '✔ IV within the hour or two before the incision, usually as a single dose: Tissue levels should be high when the skin is cut. Long courses add side effects and resistance without extra benefit.

Why the other options are wrong:
✘ For 2 weeks after every operation: Prolonged prophylaxis increases resistance and side effects.
✘ Only after the wound becomes infected: That is treatment, not prophylaxis.
✘ The day before admission by mouth: Levels may not be high enough at incision time.'),
('GSM 402 · Microbiology & Infection Control', 'The commonest organism in clean surgical wound infections is', '["Escherichia coli", "Clostridium tetani", "Staphylococcus aureus", "Candida albicans"]'::jsonb, 2, '✔ Staphylococcus aureus: It lives on skin. Clean wounds have an infection rate of about 1–5%, lowered to about 0–1% with prophylaxis.

Why the other options are wrong:
✘ Escherichia coli: E. coli is common in contaminated bowel surgery.
✘ Clostridium tetani: This causes tetanus, not routine wound infection.
✘ Candida albicans: This is a fungus, less common in clean wounds.'),
('GSM 402 · Microbiology & Infection Control', 'Penicillins and aminoglycosides are examples of', '["Antiviral drugs", "Bactericidal antibiotics, which kill bacteria", "Bacteriostatic antibiotics", "Antifungal drugs"]'::jsonb, 1, '✔ Bactericidal antibiotics, which kill bacteria: Bacteriostatic drugs such as tetracyclines and macrolides stop bacterial growth.

Why the other options are wrong:
✘ Bacteriostatic antibiotics: These stop growth without killing.
✘ Antifungal drugs: Penicillins and aminoglycosides act on bacteria.
✘ Antiviral drugs: They do not act on viruses.'),
('GSM 402 · Microbiology & Infection Control', 'Ciprofloxacin works by', '["Blocking cell-wall cross-linking", "Disrupting the cell membrane", "Blocking bacterial DNA gyrase (topoisomerase)", "Blocking folic acid synthesis"]'::jsonb, 2, '✔ Blocking bacterial DNA gyrase (topoisomerase): It is a quinolone. Beta-lactams block cell-wall building, and aminoglycosides block protein synthesis.

Why the other options are wrong:
✘ Blocking cell-wall cross-linking: This is how beta-lactams work.
✘ Blocking folic acid synthesis: This is how trimethoprim and sulphonamides work.
✘ Disrupting the cell membrane: This is how polymyxins work.'),
('GSM 402 · Microbiology & Infection Control', 'Why are antibiotics described as an adjunct, not a substitute, for surgery?', '["Because surgery always cures infection without drugs", "Because antibiotics never work in surgical patients", "Because collections such as abscesses must still be drained", "Because antibiotics should only be given after discharge"]'::jsonb, 2, '✔ Because collections such as abscesses must still be drained: Antibiotics cannot reach pus well. Source control is essential.

Why the other options are wrong:
✘ Because antibiotics never work in surgical patients: They work well when used correctly.
✘ Because surgery always cures infection without drugs: Many infections need both.
✘ Because antibiotics should only be given after discharge: They are given as needed during admission.'),
('GSM 402 · Microbiology & Infection Control', 'Antimicrobial stewardship means', '["Never giving antibiotics in ICU", "Giving the broadest antibiotic to every patient", "Using the best drug, dose and duration with the least toxicity and resistance", "Storing antibiotics in a locked cupboard only"]'::jsonb, 2, '✔ Using the best drug, dose and duration with the least toxicity and resistance: It includes narrowing therapy when results return and setting clear stop dates.

Why the other options are wrong:
✘ Giving the broadest antibiotic to every patient: Overuse of broad-spectrum drugs increases resistance.
✘ Never giving antibiotics in ICU: Antibiotics are vital when indicated.
✘ Storing antibiotics in a locked cupboard only: Safe storage is important but is not stewardship.'),
('GSM 402 · Microbiology & Infection Control', 'Reverse barrier nursing (protective isolation) is used to', '["Allow visitors without restriction", "Protect staff from a patient with Lassa fever", "Protect other patients from a patient with MRSA", "Protect an immunocompromised patient from infection carried by others"]'::jsonb, 3, '✔ Protect an immunocompromised patient from infection carried by others: It is used for patients with neutropenia, chemotherapy, transplants or severe burns.

Why the other options are wrong:
✘ Protect staff from a patient with Lassa fever: This is strict barrier nursing.
✘ Protect other patients from a patient with MRSA: This is barrier (source) isolation.
✘ Allow visitors without restriction: Visitors and staff follow strict precautions.'),
('GSM 402 · Microbiology & Infection Control', 'Strict (rigid) barrier nursing is needed for', '["Every post-operative patient", "Highly dangerous pathogens such as Ebola or Lassa fever", "A patient with a common cold", "A neutropenic patient after chemotherapy"]'::jsonb, 1, '✔ Highly dangerous pathogens such as Ebola or Lassa fever: These need maximum isolation and enhanced PPE.

Why the other options are wrong:
✘ A patient with a common cold: Standard precautions are enough.
✘ A neutropenic patient after chemotherapy: They need reverse barrier nursing.
✘ Every post-operative patient: Most need standard precautions only.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Agonal breathing (occasional gasping) in an unresponsive patient should be treated as', '["A reason to wait for the pupils to dilate", "Normal breathing, so place the patient in the recovery position", "A sign of cardiac arrest, so start CPR", "A sign the patient is waking up"]'::jsonb, 2, '✔ A sign of cardiac arrest, so start CPR: Gasping is not normal breathing. Waiting wastes vital time.

Why the other options are wrong:
✘ Normal breathing, so place the patient in the recovery position: Gasping is not effective breathing.
✘ A sign the patient is waking up: Gasping is a sign of a dying brain.
✘ A reason to wait for the pupils to dilate: Dilated pupils are a late sign. Do not wait.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'In cardiogenic shock, fluid boluses should be', '["Given only through a central line", "Small (about 250 ml) and given only if the lungs are clear", "Never given in any circumstances", "Large (2 litres) as in haemorrhagic shock"]'::jsonb, 1, '✔ Small (about 250 ml) and given only if the lungs are clear: Large boluses can worsen pulmonary oedema because the heart cannot pump extra volume.

Why the other options are wrong:
✘ Large (2 litres) as in haemorrhagic shock: This may flood the lungs.
✘ Never given in any circumstances: Small boluses may help if the patient is underfilled.
✘ Given only through a central line: Peripheral lines can be used.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'In the sepsis 1-hour bundle, blood cultures should be taken', '["Never, as antibiotics are given blindly", "After the first dose of antibiotics", "Only if the patient does not improve after 3 days", "Before antibiotics, ideally two sets from two sites, without delaying antibiotics"]'::jsonb, 3, '✔ Before antibiotics, ideally two sets from two sites, without delaying antibiotics: Antibiotics given first may sterilise the cultures and hide the organism.

Why the other options are wrong:
✘ After the first dose of antibiotics: Cultures may then grow nothing.
✘ Only if the patient does not improve after 3 days: Cultures are taken at once.
✘ Never, as antibiotics are given blindly: Cultures guide later therapy.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'In sepsis with low BP, how much crystalloid is given to a 70 kg adult in the first 3 hours?', '["No fluid, vasopressors only", "About 700 ml (10 ml/kg)", "About 2,100 ml (30 ml/kg)", "About 7,000 ml (100 ml/kg)"]'::jsonb, 2, '✔ About 2,100 ml (30 ml/kg): Reassess after each 500 ml bolus for response and signs of fluid overload.

Why the other options are wrong:
✘ About 700 ml (10 ml/kg): This is too little for the initial resuscitation.
✘ About 7,000 ml (100 ml/kg): This is far too much.
✘ No fluid, vasopressors only: Fluids come first unless the patient is overloaded.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'In septic shock, vasopressors (noradrenaline) are started when', '["Before any fluid is given in every case", "The MAP is above 100 mmHg", "The mean arterial pressure stays below 65 mmHg during or after fluid resuscitation", "Only after 24 hours of low BP"]'::jsonb, 2, '✔ The mean arterial pressure stays below 65 mmHg during or after fluid resuscitation: The target MAP of 65 mmHg protects organ blood flow.

Why the other options are wrong:
✘ The MAP is above 100 mmHg: This is not low.
✘ Before any fluid is given in every case: Fluids are given first unless the patient is overloaded.
✘ Only after 24 hours of low BP: Delay increases organ damage.'),
('PON 411 · Anatomy & Physiology', 'In a 70 kg adult man, total body water is about', '["42 litres (60% of body weight)", "14 litres", "70 litres", "3.5 litres"]'::jsonb, 0, '✔ 42 litres (60% of body weight): Two-thirds is inside cells (28 L) and one-third outside cells (14 L).

Why the other options are wrong:
✘ 14 litres: This is extracellular fluid only.
✘ 70 litres: This would be 100% of body weight.
✘ 3.5 litres: This is plasma volume only.'),
('PON 411 · Anatomy & Physiology', 'Plasma volume in a 70 kg adult is about', '["9.5 litres", "28 litres", "3.5 litres", "14 litres"]'::jsonb, 2, '✔ 3.5 litres: Plasma is about 5% of body weight. Blood volume (plasma plus cells) is about 5 litres.

Why the other options are wrong:
✘ 28 litres: This is intracellular fluid.
✘ 9.5 litres: This is interstitial fluid.
✘ 14 litres: This is total extracellular fluid.'),
('PON 411 · Anatomy & Physiology', 'Insensible losses from skin and lungs in an adult are about', '["0.1 litres a day", "None, as only urine is lost", "5 litres a day", "0.9 litres a day in temperate climates, rising to about 1.5 litres in the tropics"]'::jsonb, 3, '✔ 0.9 litres a day in temperate climates, rising to about 1.5 litres in the tropics: Heat and fever increase evaporation, so fluid needs rise.

Why the other options are wrong:
✘ None, as only urine is lost: Water is always lost from skin and lungs.
✘ 5 litres a day: This is far too high for normal conditions.
✘ 0.1 litres a day: This is the faecal loss.'),
('PAN 414 · Anaesthesia', 'Current fasting guidance allows clear fluids up to', '["12 hours before surgery", "The morning of surgery with no limit", "30 minutes before surgery", "2 hours before elective surgery"]'::jsonb, 3, '✔ 2 hours before elective surgery: Milk is allowed up to about 4 hours (infants), and solids up to 6 hours. Long fasts cause dehydration.

Why the other options are wrong:
✘ 12 hours before surgery: This is outdated and causes harm.
✘ 30 minutes before surgery: This is too short.
✘ The morning of surgery with no limit: Fluids stop 2 hours before.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A low CVP with a fast pulse and low urine output usually means', '["Cardiac tamponade", "Right heart failure", "Fluid overload", "Hypovolaemia, treated with fluid challenges"]'::jsonb, 3, '✔ Hypovolaemia, treated with fluid challenges: Give 250–500 ml quickly and watch CVP, BP and urine. If CVP rises but BP does not, consider inotropes.

Why the other options are wrong:
✘ Right heart failure: This raises CVP.
✘ Fluid overload: This raises CVP.
✘ Cardiac tamponade: This raises CVP.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which condition raises the CVP reading?', '["Haemorrhage", "Tension pneumothorax or cardiac tamponade", "Dehydration", "Vasodilatation from sepsis"]'::jsonb, 1, '✔ Tension pneumothorax or cardiac tamponade: Both obstruct blood returning to the heart, raising venous pressure.

Why the other options are wrong:
✘ Haemorrhage: This lowers CVP.
✘ Dehydration: This lowers CVP.
✘ Vasodilatation from sepsis: This lowers CVP.'),
('PAN 414 · Anaesthesia', 'A unit of red cells should be started within about', '["30 minutes of leaving the fridge, and finished within 4 hours", "24 hours of leaving the fridge", "Any time, as long as it is cold", "4 hours of leaving the fridge"]'::jsonb, 0, '✔ 30 minutes of leaving the fridge, and finished within 4 hours: Longer times allow bacterial growth.

Why the other options are wrong:
✘ 4 hours of leaving the fridge: It must be started within 30 minutes.
✘ 24 hours of leaving the fridge: This is unsafe.
✘ Any time, as long as it is cold: Time limits apply once out of the fridge.'),
('PAN 414 · Anaesthesia', 'The universal donor for red cells is', '["O negative", "B negative", "A positive", "AB positive"]'::jsonb, 0, '✔ O negative: O negative cells have no A, B or RhD antigens. AB is the universal plasma donor.

Why the other options are wrong:
✘ AB positive: AB positive is the universal red cell recipient.
✘ A positive: This would react with group B and O recipients.
✘ B negative: This would react with group A and O recipients.'),
('PAN 414 · Anaesthesia', 'Which is the only fluid that should be run through the same line as blood?', '["5% dextrose", "Any IV drug", "0.9% sodium chloride (normal saline)", "Hartmann''s solution"]'::jsonb, 2, '✔ 0.9% sodium chloride (normal saline): Dextrose makes red cells clump and burst, and calcium-containing fluids can cause clotting.

Why the other options are wrong:
✘ 5% dextrose: This damages red cells.
✘ Hartmann''s solution: Its calcium may cause clotting in the line.
✘ Any IV drug: Drugs must never be added to blood.'),
('PAN 414 · Anaesthesia', 'The commonest fatal error in blood transfusion is', '["Wrong blood in tube or wrong patient identification", "Taking baseline observations", "Checking the expiry date", "Using a blood filter"]'::jsonb, 0, '✔ Wrong blood in tube or wrong patient identification: Careful bedside labelling of samples and two-person checks prevent this.

Why the other options are wrong:
✘ Using a blood filter: A filter is required.
✘ Checking the expiry date: Checking is a safety step.
✘ Taking baseline observations: Observations are part of safe practice.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Type 2 respiratory failure is defined as', '["Low PaO₂ with high PaCO₂ (above about 6.5 kPa)", "Normal gases with high respiratory rate", "High PaO₂ with low PaCO₂", "Low PaO₂ with normal or low PaCO₂"]'::jsonb, 0, '✔ Low PaO₂ with high PaCO₂ (above about 6.5 kPa): It is caused by COPD, tired asthma, opioids and neuromuscular weakness.

Why the other options are wrong:
✘ Low PaO₂ with normal or low PaCO₂: This is type 1 failure.
✘ High PaO₂ with low PaCO₂: This is hyperventilation on oxygen.
✘ Normal gases with high respiratory rate: This is not respiratory failure.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Lung-protective ventilation in ARDS uses a tidal volume of about', '["Whatever volume keeps the patient comfortable", "6 ml/kg ideal body weight, with plateau pressure below 30 cmH₂O", "2 ml/kg", "15 ml/kg actual body weight"]'::jsonb, 1, '✔ 6 ml/kg ideal body weight, with plateau pressure below 30 cmH₂O: Small breaths reduce ventilator damage to the lungs.

Why the other options are wrong:
✘ 15 ml/kg actual body weight: This over-stretches the lungs.
✘ 2 ml/kg: This is too small to ventilate.
✘ Whatever volume keeps the patient comfortable: Settings follow strict limits.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Prone positioning in ARDS is used for', '["Patients after cardiac surgery only", "Patients who are awake and walking", "Moderate to severe ARDS (P/F ratio below 150)", "Every patient with mild breathlessness"]'::jsonb, 2, '✔ Moderate to severe ARDS (P/F ratio below 150): Lying face down improves oxygenation. Protect the eyes, face, tubes and pressure points.

Why the other options are wrong:
✘ Every patient with mild breathlessness: It is for moderate to severe ARDS.
✘ Patients after cardiac surgery only: It is used in ARDS from many causes.
✘ Patients who are awake and walking: It is used in ventilated patients.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Normal end-tidal CO₂ is about', '["5–10 mmHg", "120–140 mmHg", "80–100 mmHg", "35–45 mmHg"]'::jsonb, 3, '✔ 35–45 mmHg: Higher values suggest hypoventilation or fever. Lower values suggest hyperventilation or low cardiac output.

Why the other options are wrong:
✘ 5–10 mmHg: This is very low.
✘ 80–100 mmHg: This is the normal PaO₂ range, not ETCO₂.
✘ 120–140 mmHg: This is very high.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'No ETCO₂ trace after intubation most likely means', '["The patient is hyperventilating", "Oesophageal intubation, so the tube must be removed", "Normal finding in the first hour", "The patient is well ventilated"]'::jsonb, 1, '✔ Oesophageal intubation, so the tube must be removed: No CO₂ means the tube is not in the lungs. This is a life-threatening error.

Why the other options are wrong:
✘ The patient is well ventilated: A trace confirms tube position.
✘ The patient is hyperventilating: That lowers ETCO₂ but does not remove the trace.
✘ Normal finding in the first hour: A trace should appear at once.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A gradually rising ETCO₂ in theatre with rising temperature and heart rate should raise suspicion of', '["Hyperventilation", "Pulmonary embolism", "Malignant hyperthermia", "Disconnection"]'::jsonb, 2, '✔ Malignant hyperthermia: Muscle metabolism increases dramatically. Stop triggers and give dantrolene.

Why the other options are wrong:
✘ Pulmonary embolism: This causes a falling ETCO₂.
✘ Disconnection: This causes a sudden loss of trace.
✘ Hyperventilation: This lowers ETCO₂.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A sudden rise in ETCO₂ during CPR suggests', '["Return of spontaneous circulation (ROSC)", "The tube has come out", "Oesophageal intubation", "Poor quality compressions"]'::jsonb, 0, '✔ Return of spontaneous circulation (ROSC): More blood flows to the lungs when the heart restarts, carrying more CO₂.

Why the other options are wrong:
✘ The tube has come out: This causes loss of the trace.
✘ Poor quality compressions: Poor compressions lower ETCO₂.
✘ Oesophageal intubation: This gives no trace.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A "shark-fin" shape on the capnograph suggests', '["Bronchospasm or obstructed airways (e.g. COPD)", "Disconnection", "Normal lungs", "Return of circulation"]'::jsonb, 0, '✔ Bronchospasm or obstructed airways (e.g. COPD): Slow emptying of the lungs gives a sloping upstroke.

Why the other options are wrong:
✘ Normal lungs: A normal trace has a square shape.
✘ Disconnection: This gives no trace.
✘ Return of circulation: This gives a sudden rise in ETCO₂.'),
('PAN 414 · Anaesthesia', 'In assist-control (AC/CMV) ventilation', '["Every breath, set or triggered by the patient, is a full set breath", "The patient breathes completely alone", "No breaths are given unless the alarm sounds", "Only a set pressure is given and volume varies"]'::jsonb, 0, '✔ Every breath, set or triggered by the patient, is a full set breath: This rests the breathing muscles. SIMV allows spontaneous breaths between mandatory ones.

Why the other options are wrong:
✘ The patient breathes completely alone: That is spontaneous breathing.
✘ Only a set pressure is given and volume varies: This describes pressure-controlled ventilation.
✘ No breaths are given unless the alarm sounds: This is not a ventilation mode.'),
('PAN 414 · Anaesthesia', 'When intubating a trauma patient, the team should assume', '["An empty stomach and a normal neck", "A full stomach and a possible neck injury, using RSI with manual in-line stabilisation", "The neck should be fully extended for a better view", "The patient needs no oxygen before intubation"]'::jsonb, 1, '✔ A full stomach and a possible neck injury, using RSI with manual in-line stabilisation: This protects the airway from aspiration and the spinal cord from further injury.

Why the other options are wrong:
✘ An empty stomach and a normal neck: Trauma patients are treated as high risk until cleared.
✘ The patient needs no oxygen before intubation: Preoxygenation is essential.
✘ The neck should be fully extended for a better view: Extension could harm an injured spinal cord.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The normal PR interval on an ECG is', '["0.12–0.20 seconds (3–5 small squares)", "Below 0.04 seconds", "Exactly 1 second", "0.40–0.60 seconds"]'::jsonb, 0, '✔ 0.12–0.20 seconds (3–5 small squares): A PR longer than 0.20 s means first-degree heart block.

Why the other options are wrong:
✘ 0.40–0.60 seconds: This is too long.
✘ Below 0.04 seconds: This is too short.
✘ Exactly 1 second: This is too long.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'In second-degree Mobitz I (Wenckebach) heart block', '["Every P is followed by QRS with PR above 0.20 s", "The PR is constant and a QRS is suddenly dropped", "P waves and QRS are completely unrelated", "The PR gets longer and longer until a QRS is dropped"]'::jsonb, 3, '✔ The PR gets longer and longer until a QRS is dropped: It is often benign and observed.

Why the other options are wrong:
✘ The PR is constant and a QRS is suddenly dropped: This is Mobitz II, which is more dangerous.
✘ P waves and QRS are completely unrelated: This is third-degree (complete) block.
✘ Every P is followed by QRS with PR above 0.20 s: This is first-degree block.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which heart block can progress suddenly to complete heart block, so pacing should be prepared?', '["First-degree block", "Sinus arrhythmia", "Mobitz I (Wenckebach)", "Mobitz II second-degree block"]'::jsonb, 3, '✔ Mobitz II second-degree block: Constant PR with sudden dropped beats is unstable.

Why the other options are wrong:
✘ First-degree block: This is usually benign.
✘ Mobitz I (Wenckebach): This is usually benign.
✘ Sinus arrhythmia: This is normal in the young.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'An S3 heart sound in an older adult usually indicates', '["Normal valve closure", "Aortic stenosis", "Heart failure with rapid filling of a dilated ventricle", "Atrial contraction into a stiff ventricle"]'::jsonb, 2, '✔ Heart failure with rapid filling of a dilated ventricle: S3 can be normal in the young but is abnormal in older adults.

Why the other options are wrong:
✘ Normal valve closure: S1 and S2 are normal valve sounds.
✘ Atrial contraction into a stiff ventricle: This is S4.
✘ Aortic stenosis: This causes a systolic murmur.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A systolic murmur (between S1 and S2) is heard in', '["Normal hearts only", "Mitral stenosis", "Aortic stenosis and mitral regurgitation", "Aortic regurgitation"]'::jsonb, 2, '✔ Aortic stenosis and mitral regurgitation: Diastolic murmurs occur in aortic regurgitation and mitral stenosis.

Why the other options are wrong:
✘ Mitral stenosis: This gives a diastolic murmur.
✘ Aortic regurgitation: This gives a diastolic murmur.
✘ Normal hearts only: These murmurs are abnormal.'),
('PAN 412 · Pharmacology', 'In suspected adrenal crisis, the nurse should expect', '["Fluid restriction", "A cortisol sample, then hydrocortisone 100 mg IV, fluids and glucose without waiting for results", "Insulin infusion", "Waiting for the Synacthen test result before giving steroids"]'::jsonb, 1, '✔ A cortisol sample, then hydrocortisone 100 mg IV, fluids and glucose without waiting for results: Delay can be fatal. Test results can be interpreted later.

Why the other options are wrong:
✘ Waiting for the Synacthen test result before giving steroids: This delay is dangerous.
✘ Insulin infusion: Adrenal crisis causes low glucose, not high.
✘ Fluid restriction: Patients are usually dehydrated and need fluids.'),
('PAN 412 · Pharmacology', 'In the Synacthen (cosyntropin) test, cortisol is measured', '["At baseline only", "Before and after a meal", "At baseline and at 30 and 60 minutes after 250 mcg cosyntropin", "Only once, 24 hours later"]'::jsonb, 2, '✔ At baseline and at 30 and 60 minutes after 250 mcg cosyntropin: A poor rise suggests adrenal insufficiency.

Why the other options are wrong:
✘ Only once, 24 hours later: The test needs timed samples.
✘ Before and after a meal: Food is not part of the test.
✘ At baseline only: A single baseline sample cannot show the response.'),
('PAN 412 · Pharmacology', 'Sodium nitroprusside infusions must be', '["Used first-line in all hypertension", "Protected from light, and watched for cyanide toxicity with prolonged use", "Given only orally", "Mixed with blood"]'::jsonb, 1, '✔ Protected from light, and watched for cyanide toxicity with prolonged use: It is fast-acting and short-lived, used for rapid BP reduction.

Why the other options are wrong:
✘ Given only orally: It is given IV only.
✘ Used first-line in all hypertension: It is not first-line.
✘ Mixed with blood: Drugs must never be mixed with blood.'),
('PAN 412 · Pharmacology', 'Beta-blockers such as labetalol should be avoided in', '["Patients with normal lungs", "Asthma, heart block and cardiogenic shock", "Uncomplicated hypertension", "Tachycardia"]'::jsonb, 1, '✔ Asthma, heart block and cardiogenic shock: They can cause bronchospasm and worsen slow rhythms or pump failure.

Why the other options are wrong:
✘ Uncomplicated hypertension: They are used to treat hypertension.
✘ Tachycardia: They slow the heart.
✘ Patients with normal lungs: These patients can usually take them.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Beck''s triad, suggesting cardiac tamponade, is', '["Low blood pressure, muffled heart sounds and raised JVP", "High blood pressure, slow pulse and irregular breathing", "Haematuria, flank pain and a mass", "Fever, jaundice and right upper abdominal pain"]'::jsonb, 0, '✔ Low blood pressure, muffled heart sounds and raised JVP: Blood in the pericardium stops the heart filling. Pericardiocentesis or surgery relieves it.

Why the other options are wrong:
✘ High blood pressure, slow pulse and irregular breathing: This is Cushing''s triad (raised intracranial pressure).
✘ Fever, jaundice and right upper abdominal pain: This is Charcot''s triad (cholangitis).
✘ Haematuria, flank pain and a mass: This is a classic triad of kidney cancer.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The safe site for chest drain insertion is the', '["5th intercostal space in the mid-axillary line (triangle of safety)", "Below the 8th rib at the back", "2nd intercostal space in the mid-clavicular line for all drains", "Directly over the sternum"]'::jsonb, 0, '✔ 5th intercostal space in the mid-axillary line (triangle of safety): This avoids major vessels, the heart and the diaphragm.

Why the other options are wrong:
✘ 2nd intercostal space in the mid-clavicular line for all drains: This site is used for needle decompression, not routine drains.
✘ Below the 8th rib at the back: This risks injury to the liver or spleen.
✘ Directly over the sternum: This is not a pleural site.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Before a central line is put into the neck, the patient is placed head-down to', '["Reduce bleeding at the site", "Prevent air embolism and fill the veins", "Help the patient breathe more easily", "Prevent infection"]'::jsonb, 1, '✔ Prevent air embolism and fill the veins: A chest X-ray is needed afterwards to check position and exclude pneumothorax.

Why the other options are wrong:
✘ Help the patient breathe more easily: Head-down may make breathing harder.
✘ Reduce bleeding at the site: Head-down increases venous pressure.
✘ Prevent infection: Asepsis prevents infection.'),
('GST 401 · Behavioural Science', 'Which statement is a well-written nursing goal?', '["\"Patient will understand oxygen therapy\"", "\"The client will maintain SpO₂ ≥ 94% within 2 hours of intervention\"", "\"Improve breathing\"", "\"Nurse will give oxygen\""]'::jsonb, 1, '✔ "The client will maintain SpO₂ ≥ 94% within 2 hours of intervention": Good goals are patient-centred, measurable and time-limited.

Why the other options are wrong:
✘ "Improve breathing": This is vague and not measurable.
✘ "Nurse will give oxygen": This is a nursing action, not a patient goal.
✘ "Patient will understand oxygen therapy": "Understand" cannot be measured.'),
('GST 401 · Behavioural Science', 'A goal states that the patient will gain 2 kg in 4 weeks. After 4 weeks, the patient gained 1 kg. The goal is', '["Met", "Not met", "Cancelled", "Partially met"]'::jsonb, 3, '✔ Partially met: Evaluation compares results with the goal. Partly achieved goals may need revised interventions.

Why the other options are wrong:
✘ Met: Only 2 kg or more would be met.
✘ Not met: Some progress was made.
✘ Cancelled: The goal is evaluated, not cancelled.'),
('GST 401 · Behavioural Science', 'In Gibbs'' reflective cycle, which stage comes after "feelings"?', '["Evaluation", "Action plan", "Conclusion", "Description"]'::jsonb, 0, '✔ Evaluation: The order is description, feelings, evaluation, analysis, conclusion, action plan.

Why the other options are wrong:
✘ Action plan: This is the final stage.
✘ Description: This is the first stage.
✘ Conclusion: This comes after analysis.'),
('GST 401 · Behavioural Science', 'Which verb is best for writing a measurable patient outcome?', '["Understand", "Demonstrate", "Know", "Appreciate"]'::jsonb, 1, '✔ Demonstrate: Observable verbs such as perform, identify, demonstrate or state can be measured. "Know" and "understand" cannot.

Why the other options are wrong:
✘ Know: Cannot be observed directly.
✘ Understand: Cannot be observed directly.
✘ Appreciate: Cannot be measured.'),
('GST 401 · Behavioural Science', 'A ward manager refuses to delegate because "it is quicker to do it myself". This is', '["A subordinate''s barrier", "A benefit of delegation", "A barrier to delegation on the manager''s side", "Good management practice"]'::jsonb, 2, '✔ A barrier to delegation on the manager''s side: Other manager barriers include lack of trust and fear of losing credit or position.

Why the other options are wrong:
✘ A benefit of delegation: This prevents delegation.
✘ A subordinate''s barrier: This is the manager''s attitude.
✘ Good management practice: It overloads the manager and stops staff development.'),
('GST 401 · Behavioural Science', 'When should a task NOT be delegated?', '["When the manager is unavailable", "When it will develop the staff member''s skills", "When the staff member has the skills and ability", "When it is too sensitive, such as confidential disciplinary matters, or outside the staff member''s scope"]'::jsonb, 3, '✔ When it is too sensitive, such as confidential disciplinary matters, or outside the staff member''s scope: Delegation must match competence and role.

Why the other options are wrong:
✘ When the staff member has the skills and ability: This is when delegation is appropriate.
✘ When the manager is unavailable: This is a reason to delegate.
✘ When it will develop the staff member''s skills: This is a benefit of delegation.'),
('GST 401 · Behavioural Science', 'Conflict about ideas and approaches, not personal, is called', '["Affective conflict", "Manifest conflict", "Felt conflict", "Cognitive conflict"]'::jsonb, 3, '✔ Cognitive conflict: It is issue-focused and common in high-performing teams. Affective conflict is personal and destructive.

Why the other options are wrong:
✘ Affective conflict: This is personal antagonism.
✘ Felt conflict: This is the emotional stage of conflict.
✘ Manifest conflict: This is the behaviour stage.'),
('GST 403 · Research & Statistics', '"There is no difference in compliance between counselled and non-counselled patients" is an example of', '["A non-directional hypothesis", "A research objective", "A null hypothesis", "A directional hypothesis"]'::jsonb, 2, '✔ A null hypothesis: The null hypothesis states no difference or relationship. Research tests whether it can be rejected.

Why the other options are wrong:
✘ A directional hypothesis: This would state which group does better.
✘ A non-directional hypothesis: This states a relationship exists without direction.
✘ A research objective: Objectives state what the study aims to do.'),
('GST 403 · Research & Statistics', '"Patients who receive counselling will comply better than those who do not" is', '["A non-directional hypothesis", "A literature review", "A directional hypothesis", "A null hypothesis"]'::jsonb, 2, '✔ A directional hypothesis: It predicts which way the relationship goes.

Why the other options are wrong:
✘ A null hypothesis: The null states no difference.
✘ A non-directional hypothesis: This would only say a relationship exists.
✘ A literature review: A review summarises past studies.'),
('GST 403 · Research & Statistics', 'The difference between a reference list and a bibliography is that', '["A reference list includes only works cited in the text, while a bibliography includes all works consulted", "A reference list is placed at the start of the project", "A bibliography includes only journal articles", "They are exactly the same"]'::jsonb, 0, '✔ A reference list includes only works cited in the text, while a bibliography includes all works consulted: NMCN project formats often require one or both.

Why the other options are wrong:
✘ They are exactly the same: They differ in what is included.
✘ A bibliography includes only journal articles: It includes all types of sources consulted.
✘ A reference list is placed at the start of the project: It is placed after the conclusion.'),
('GST 403 · Research & Statistics', 'Under APA 7, a source with three or more authors is cited in the text as', '["All authors'' surnames every time", "The title of the article", "First author''s surname et al. (year), from the first citation", "Only the year"]'::jsonb, 2, '✔ First author''s surname et al. (year), from the first citation: For example, Okoro et al. (2022).

Why the other options are wrong:
✘ All authors'' surnames every time: APA 7 uses et al. from the first citation for three or more authors.
✘ Only the year: The author must be named.
✘ The title of the article: Author-date systems use the author''s name.'),
('GST 403 · Research & Statistics', 'A quotation of 40 words or more in APA style is written', '["In capital letters", "In double quotation marks in the paragraph", "As an indented block quotation without quotation marks", "As a footnote only"]'::jsonb, 2, '✔ As an indented block quotation without quotation marks: Shorter quotations go in double quotation marks with the page number.

Why the other options are wrong:
✘ In double quotation marks in the paragraph: This is for quotations under 40 words.
✘ In capital letters: This is not APA style.
✘ As a footnote only: APA uses in-text citations, not footnotes.'),
('GSE 420 · Ethico-legal Aspects', 'The four fundamental responsibilities of the nurse, according to the ICN, are', '["Teach, research, manage and audit", "Admit, feed, bathe and discharge", "Promote health, prevent illness, restore health and alleviate suffering", "Diagnose, prescribe, operate and discharge"]'::jsonb, 2, '✔ Promote health, prevent illness, restore health and alleviate suffering: These are stated in the ICN Code of Ethics for Nurses.

Why the other options are wrong:
✘ Diagnose, prescribe, operate and discharge: These are mainly medical roles.
✘ Admit, feed, bathe and discharge: These are tasks, not the ICN''s responsibilities.
✘ Teach, research, manage and audit: These are roles, but not the four ICN responsibilities.'),
('GSE 420 · Ethico-legal Aspects', 'The age at which a person can legally give consent for treatment in Nigeria is generally', '["21 years", "16 years in all cases", "12 years", "18 years"]'::jsonb, 3, '✔ 18 years: Below this age, consent usually comes from a parent or legal guardian, except in emergencies.

Why the other options are wrong:
✘ 12 years: This is too young under the general rule.
✘ 21 years: The age of majority is 18.
✘ 16 years in all cases: The general legal age is 18.'),
('GSE 420 · Ethico-legal Aspects', 'A disciplinary hearing where a nurse is heard before any decision is made reflects', '["Beneficence", "Procedural justice", "Distributive justice", "Corrective justice"]'::jsonb, 1, '✔ Procedural justice: It is about fair processes. Distributive justice concerns fair sharing of resources, and corrective justice concerns putting right past wrongs.

Why the other options are wrong:
✘ Distributive justice: This concerns allocation of resources.
✘ Corrective justice: This concerns compensation for wrongs.
✘ Beneficence: This means doing good.'),
('GSE 420 · Ethico-legal Aspects', 'Providing free emergency care so that the poor can access treatment reflects', '["Procedural justice", "Corrective justice", "Distributive justice", "Veracity"]'::jsonb, 2, '✔ Distributive justice: It is about fair allocation of resources in society, as described by John Rawls.

Why the other options are wrong:
✘ Procedural justice: This concerns fair processes.
✘ Corrective justice: This concerns redress for past wrongs.
✘ Veracity: This means truthfulness.'),
('GSE 420 · Ethico-legal Aspects', 'Prioritising patients in triage by clinical need rather than who they know reflects', '["Fidelity", "Justice and fairness", "Autonomy", "Confidentiality"]'::jsonb, 1, '✔ Justice and fairness: Care must not depend on wealth, status, tribe, religion or connections.

Why the other options are wrong:
✘ Autonomy: Autonomy is about the patient''s own decisions.
✘ Fidelity: Fidelity is about keeping promises.
✘ Confidentiality: Confidentiality is about protecting information.'),
('GST 405 · Computer Studies', 'How many bits make one byte?', '["8 bits", "16 bits", "4 bits", "2 bits"]'::jsonb, 0, '✔ 8 bits: A nibble is 4 bits. A byte can store one letter or character.

Why the other options are wrong:
✘ 4 bits: This is a nibble.
✘ 2 bits: This is too few for a byte.
✘ 16 bits: This is two bytes.'),
('GST 405 · Computer Studies', 'A network linking hospitals across one city is called a', '["PAN (Personal Area Network)", "MAN (Metropolitan Area Network)", "WAN (Wide Area Network)", "LAN (Local Area Network)"]'::jsonb, 1, '✔ MAN (Metropolitan Area Network): A LAN covers a building and a WAN covers countries.

Why the other options are wrong:
✘ LAN (Local Area Network): A LAN covers a room, building or campus.
✘ WAN (Wide Area Network): A WAN covers very large areas, such as countries.
✘ PAN (Personal Area Network): A PAN links devices around one person.'),
('GST 405 · Computer Studies', 'The largest WAN in the world is', '["A hospital ward network", "A Bluetooth headset link", "A city hospital network", "The Internet"]'::jsonb, 3, '✔ The Internet: It links networks across all countries.

Why the other options are wrong:
✘ A hospital ward network: This is a LAN.
✘ A Bluetooth headset link: This is a personal area network.
✘ A city hospital network: This is a MAN.'),
('GST 405 · Computer Studies', 'A disadvantage of a client-server network is', '["All computers are equal", "If the server fails, the whole network may stop working", "It has no security", "It is used only in homes"]'::jsonb, 1, '✔ If the server fails, the whole network may stop working: The server is a single point of failure. Client-server networks offer central security and backups.

Why the other options are wrong:
✘ It has no security: Client-server networks have central security.
✘ All computers are equal: This describes peer-to-peer.
✘ It is used only in homes: Client-server is used in hospitals, banks and the Internet.'),
('GST 405 · Computer Studies', 'A computer system is made up of hardware, software and', '["Liveware (the people who use it)", "Firmware only", "Electricity", "Paper records"]'::jsonb, 0, '✔ Liveware (the people who use it): Hardware is the physical parts, software is the programs, and liveware is the users.

Why the other options are wrong:
✘ Firmware only: Firmware is software built into hardware.
✘ Paper records: These are not part of the computer system definition.
✘ Electricity: Power is needed but is not one of the three parts.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Perioperative gap-fill (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );

select count(*) as periop_gap_fill_questions
  from public.questions
 where programme = 'periop' and source = 'Perioperative gap-fill (Dec 2026)';

commit;
