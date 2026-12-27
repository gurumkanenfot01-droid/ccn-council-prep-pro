-- Anaesthesia Nursing: practice questions for the "Anaesthesia Nursing Illustrated II" lessons
-- (49 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Anaesthesia bank (same wording) is skipped. Only the Anaesthesia app sees these.
--   NAP 412 · Applied Physics, Chemistry & Radiology: 10
--   NAP 422 · Chemical Pathology & Haematology: 7
--   NAP 424 · Resuscitation & Intensive Care: 7
--   NAP 425 · Anaesthesia for Special Surgery I: 10
--   NAP 432 · General Anaesthesia II: 7
--   NAP 433 · Anaesthesia for Special Surgery II: 8
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('NAP 412 · Applied Physics, Chemistry & Radiology', 'Which gas law states that at constant temperature, pressure multiplied by volume is constant?', '["Boyle''s law", "Charles'' law", "Henry''s law", "Dalton''s law"]'::jsonb, 0, '✔ Boyle''s law: As volume falls, pressure rises in proportion, for example when gas is compressed into a cylinder.

Why the other options are wrong:
✘ Charles'' law: Charles'' law links volume and temperature at constant pressure.
✘ Dalton''s law: Dalton''s law deals with partial pressures in a mixture.
✘ Henry''s law: Henry''s law deals with gas dissolving in liquids.'),
('NAP 412 · Applied Physics, Chemistry & Radiology', 'Why should gas cylinders be kept away from heat?', '["Pressure rises with temperature at constant volume and may cause an explosion", "Heat makes the gas lighter so it leaks out", "Heat changes the gas into another gas", "Heat makes the colour of the cylinder fade only"]'::jsonb, 0, '✔ Pressure rises with temperature at constant volume and may cause an explosion: This is Gay-Lussac''s (the third gas) law.

Why the other options are wrong:
✘ Heat makes the gas lighter so it leaks out: The risk is pressure, not weight.
✘ Heat changes the gas into another gas: Heat does not change the gas.
✘ Heat makes the colour of the cylinder fade only: Fading is not the danger.'),
('NAP 412 · Applied Physics, Chemistry & Radiology', 'The total pressure of a gas mixture equals the sum of the partial pressures of each gas. This is', '["Boyle''s law", "Dalton''s law of partial pressures", "Graham''s law", "Charles'' law"]'::jsonb, 1, '✔ Dalton''s law of partial pressures: Each gas behaves as if it alone filled the container.

Why the other options are wrong:
✘ Boyle''s law: Boyle''s law relates pressure and volume.
✘ Charles'' law: Charles'' law relates volume and temperature.
✘ Graham''s law: Graham''s law relates diffusion rate to molecular weight.'),
('NAP 412 · Applied Physics, Chemistry & Radiology', 'What colour is a nitrous oxide cylinder?', '["Black and white shoulder with a grey body", "Blue", "Grey", "Black with a white shoulder"]'::jsonb, 1, '✔ Blue: Nitrous oxide cylinders are blue in the international and Nigerian colour code.

Why the other options are wrong:
✘ Black with a white shoulder: This is oxygen.
✘ Grey: Grey is carbon dioxide.
✘ Black and white shoulder with a grey body: This is medical air.'),
('NAP 412 · Applied Physics, Chemistry & Radiology', 'Why does the pressure gauge of a nitrous oxide cylinder not show how much is left?', '["The cylinder is stored empty", "Nitrous oxide has no pressure", "It is stored as a liquid, so the pressure stays constant until the liquid is almost used up", "The gauge is always broken"]'::jsonb, 2, '✔ It is stored as a liquid, so the pressure stays constant until the liquid is almost used up: Weighing the cylinder shows how much remains.

Why the other options are wrong:
✘ The gauge is always broken: The gauge works but measures vapour pressure.
✘ Nitrous oxide has no pressure: It is stored at about 44 bar.
✘ The cylinder is stored empty: The cylinder holds liquid nitrous oxide.'),
('NAP 412 · Applied Physics, Chemistry & Radiology', 'What is the approximate pressure of a full oxygen cylinder?', '["About 1 bar", "About 137 bar", "About 44 bar", "About 4 bar"]'::jsonb, 1, '✔ About 137 bar: Oxygen is stored as a compressed gas, and the gauge falls in proportion to the amount used.

Why the other options are wrong:
✘ About 4 bar: 4 bar is pipeline pressure.
✘ About 1 bar: 1 bar is atmospheric pressure.
✘ About 44 bar: 44 bar is the pressure of a nitrous oxide cylinder.'),
('NAP 412 · Applied Physics, Chemistry & Radiology', 'Critical temperature is the temperature', '["At which a liquid freezes", "Above which a gas cannot be liquefied however much pressure is applied", "At which a patient becomes hypothermic", "At which a vaporiser stops working"]'::jsonb, 1, '✔ Above which a gas cannot be liquefied however much pressure is applied: Oxygen''s critical temperature is very low, so it is stored as a gas.

Why the other options are wrong:
✘ At which a liquid freezes: That is the freezing point.
✘ At which a patient becomes hypothermic: This is clinical, not physical.
✘ At which a vaporiser stops working: Vaporisers are temperature compensated.'),
('NAP 412 · Applied Physics, Chemistry & Radiology', 'At what pressure is oxygen supplied from the hospital pipeline?', '["About 4 bar (400 kPa)", "About 137 bar", "About 44 bar", "About 0.1 bar"]'::jsonb, 0, '✔ About 4 bar (400 kPa): Pipeline gases run at about 4 bar, reduced from cylinder or tank pressure.

Why the other options are wrong:
✘ About 137 bar: This is full cylinder pressure.
✘ About 0.1 bar: This is too low for the machine.
✘ About 44 bar: This is nitrous oxide cylinder pressure.'),
('NAP 412 · Applied Physics, Chemistry & Radiology', 'By which route do anaesthetised patients lose most heat?', '["Radiation", "Breathing out carbon dioxide", "Conduction to the operating table", "Urine output"]'::jsonb, 0, '✔ Radiation: Most heat is lost by radiation to cooler surroundings, then convection and evaporation.

Why the other options are wrong:
✘ Conduction to the operating table: Conduction is a smaller source of loss.
✘ Breathing out carbon dioxide: This is not the main route.
✘ Urine output: Urine causes little heat loss.'),
('NAP 412 · Applied Physics, Chemistry & Radiology', 'What is the purpose of a heat and moisture exchanger (HME) in the breathing system?', '["To give oxygen at a higher pressure", "To absorb carbon dioxide", "To warm and humidify inspired gases and protect the airway from drying", "To measure end-tidal CO₂"]'::jsonb, 2, '✔ To warm and humidify inspired gases and protect the airway from drying: It traps heat and moisture from exhaled gas and returns it on inspiration.

Why the other options are wrong:
✘ To absorb carbon dioxide: Soda lime absorbs CO₂.
✘ To measure end-tidal CO₂: Capnography measures CO₂.
✘ To give oxygen at a higher pressure: HMEs do not change pressure.'),
('NAP 422 · Chemical Pathology & Haematology', 'What is the approximate blood volume of an adult?', '["About 150 ml/kg", "About 70 ml/kg", "About 90 ml/kg", "About 20 ml/kg"]'::jsonb, 1, '✔ About 70 ml/kg: A 70 kg adult has about 5 litres of blood.

Why the other options are wrong:
✘ About 20 ml/kg: This is far too low.
✘ About 150 ml/kg: This is far too high.
✘ About 90 ml/kg: This is nearer the value in neonates.'),
('NAP 422 · Chemical Pathology & Haematology', 'Blood loss in theatre swabs is estimated by', '["Asking the surgeon to guess", "Counting the swabs only", "Measuring the patient''s temperature", "Weighing the swabs, where 1 g of extra weight equals about 1 ml of blood"]'::jsonb, 3, '✔ Weighing the swabs, where 1 g of extra weight equals about 1 ml of blood: Dry swab weight is subtracted from the wet weight.

Why the other options are wrong:
✘ Counting the swabs only: The count does not show volume.
✘ Asking the surgeon to guess: Guessing is inaccurate.
✘ Measuring the patient''s temperature: Temperature does not show blood loss.'),
('NAP 422 · Chemical Pathology & Haematology', 'Which is a crystalloid solution?', '["Albumin", "Packed red cells", "Hartmann''s solution (Ringer''s lactate)", "Gelofusine"]'::jsonb, 2, '✔ Hartmann''s solution (Ringer''s lactate): Crystalloids contain small molecules that pass easily out of the vessels.

Why the other options are wrong:
✘ Albumin: Albumin is a colloid.
✘ Gelofusine: Gelatin solutions are colloids.
✘ Packed red cells: Blood is a blood product.'),
('NAP 422 · Chemical Pathology & Haematology', 'How much crystalloid is roughly needed to replace a given volume of blood loss?', '["Ten times the volume", "Half the volume", "About 3 times the volume lost", "Exactly the same volume"]'::jsonb, 2, '✔ About 3 times the volume lost: Much of the crystalloid leaves the circulation into the tissues.

Why the other options are wrong:
✘ Exactly the same volume: More is needed because crystalloid leaves the vessels.
✘ Half the volume: This would not replace the loss.
✘ Ten times the volume: This would cause fluid overload.'),
('NAP 422 · Chemical Pathology & Haematology', 'What is the most important step to prevent ABO-incompatible transfusion?', '["Careful bedside identity check of patient and blood unit by two people", "Giving chlorphenamine first", "Running the blood quickly", "Warming the blood"]'::jsonb, 0, '✔ Careful bedside identity check of patient and blood unit by two people: Most serious reactions are caused by giving blood to the wrong patient.

Why the other options are wrong:
✘ Warming the blood: Warming prevents hypothermia, not incompatibility.
✘ Running the blood quickly: Speed does not prevent mismatch.
✘ Giving chlorphenamine first: Premedication does not prevent ABO reactions.'),
('NAP 422 · Chemical Pathology & Haematology', 'Under general anaesthesia, which may be the only sign of a haemolytic transfusion reaction?', '["Feeling cold", "Sudden low BP, fast heart rate and oozing from wounds", "Better oxygen saturation", "Complaint of back pain"]'::jsonb, 1, '✔ Sudden low BP, fast heart rate and oozing from wounds: The patient cannot report pain or chills, so circulatory signs and DIC may be the only clues.

Why the other options are wrong:
✘ Complaint of back pain: An anaesthetised patient cannot complain.
✘ Feeling cold: The patient cannot report this.
✘ Better oxygen saturation: A reaction does not improve oxygenation.'),
('NAP 422 · Chemical Pathology & Haematology', 'During massive transfusion, which electrolyte often falls because of the citrate in stored blood?', '["Calcium", "Sodium", "Chloride", "Glucose"]'::jsonb, 0, '✔ Calcium: Citrate binds calcium, so ionised calcium is checked and replaced.

Why the other options are wrong:
✘ Sodium: Sodium is not usually lowered.
✘ Glucose: Glucose is not an electrolyte.
✘ Chloride: Chloride is not the concern here.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'Why is a pregnant woman at term at increased risk of aspiration under general anaesthesia?', '["Pregnancy increases airway reflexes", "Delayed gastric emptying and a relaxed lower oesophageal sphincter", "She always eats just before surgery", "She has a smaller stomach"]'::jsonb, 1, '✔ Delayed gastric emptying and a relaxed lower oesophageal sphincter: Progesterone relaxes the sphincter and labour slows emptying.

Why the other options are wrong:
✘ She has a smaller stomach: The stomach is displaced, not smaller.
✘ She always eats just before surgery: The risk exists even when fasted.
✘ Pregnancy increases airway reflexes: Pregnancy does not protect the airway.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'Why does a pregnant woman desaturate quickly during apnoea at induction?', '["Her lungs are larger", "Reduced functional residual capacity and increased oxygen consumption", "Her haemoglobin is very high", "She breathes too slowly"]'::jsonb, 1, '✔ Reduced functional residual capacity and increased oxygen consumption: There is less oxygen reserve and the mother and baby use more.

Why the other options are wrong:
✘ Her haemoglobin is very high: Haemoglobin is usually lower in pregnancy.
✘ Her lungs are larger: The diaphragm is pushed up, reducing lung volume.
✘ She breathes too slowly: Breathing rate and depth increase in pregnancy.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'What position is used during caesarean section to prevent aortocaval compression?', '["Left uterine displacement or a 15° left lateral tilt", "Head-down tilt of 30°", "Prone position", "Flat supine with no tilt"]'::jsonb, 0, '✔ Left uterine displacement or a 15° left lateral tilt: Moving the uterus off the vena cava and aorta maintains BP and placental blood flow.

Why the other options are wrong:
✘ Flat supine with no tilt: Supine position compresses the great vessels.
✘ Head-down tilt of 30°: This does not relieve compression.
✘ Prone position: This is impossible for caesarean section.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'What block height is needed for spinal anaesthesia for caesarean section?', '["C4", "T4", "L1", "T12"]'::jsonb, 1, '✔ T4: A block to the level of the nipples prevents pain from handling the peritoneum.

Why the other options are wrong:
✘ T12: T12 is too low for caesarean section.
✘ L1: L1 is far too low.
✘ C4: Blocking C4 would affect the diaphragm.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'Which vasopressor is commonly used to treat hypotension during spinal anaesthesia for caesarean section?', '["Phenylephrine", "Labetalol", "Glyceryl trinitrate", "Furosemide"]'::jsonb, 0, '✔ Phenylephrine: It raises BP with less fetal acidosis than ephedrine.

Why the other options are wrong:
✘ Furosemide: Furosemide is a diuretic.
✘ Labetalol: Labetalol lowers BP.
✘ Glyceryl trinitrate: GTN lowers BP.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'Which oral antacid is given just before general anaesthesia for caesarean section?', '["Sodium chloride 0.9%", "Magnesium trisilicate as a thick suspension", "Sodium citrate 0.3 M", "Glucose solution"]'::jsonb, 2, '✔ Sodium citrate 0.3 M: It neutralises stomach acid immediately and reduces the harm of aspiration.

Why the other options are wrong:
✘ Magnesium trisilicate as a thick suspension: Particulate antacids can damage the lungs if aspirated.
✘ Sodium chloride 0.9%: Saline does not neutralise acid.
✘ Glucose solution: This adds volume and does not neutralise acid.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'Which drug is avoided in a woman with pre-eclampsia because it raises blood pressure?', '["Ergometrine", "Magnesium sulphate", "Labetalol", "Oxytocin given slowly"]'::jsonb, 0, '✔ Ergometrine: It causes vasoconstriction and severe hypertension.

Why the other options are wrong:
✘ Oxytocin given slowly: Slow oxytocin is acceptable.
✘ Magnesium sulphate: Magnesium sulphate is used in pre-eclampsia.
✘ Labetalol: Labetalol treats high BP.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'Why is oxytocin given slowly at caesarean section?', '["It must be given before delivery of the baby", "A rapid bolus causes vasodilation, hypotension and tachycardia", "It is ineffective when given slowly", "Fast injection causes the uterus to relax"]'::jsonb, 1, '✔ A rapid bolus causes vasodilation, hypotension and tachycardia: Slow injection or infusion reduces these effects.

Why the other options are wrong:
✘ It is ineffective when given slowly: It works well given slowly.
✘ Fast injection causes the uterus to relax: Oxytocin contracts the uterus.
✘ It must be given before delivery of the baby: It is given after delivery.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'In failed intubation during obstetric general anaesthesia, what is the priority?', '["Removing all monitors to save time", "Making as many intubation attempts as possible", "Maintaining oxygenation with a face mask or supraglottic airway and calling for help", "Giving a second dose of muscle relaxant and trying again for 20 minutes"]'::jsonb, 2, '✔ Maintaining oxygenation with a face mask or supraglottic airway and calling for help: Repeated attempts cause swelling and hypoxia; oxygen comes first.

Why the other options are wrong:
✘ Making as many intubation attempts as possible: Repeated attempts worsen the airway.
✘ Giving a second dose of muscle relaxant and trying again for 20 minutes: This prolongs hypoxia.
✘ Removing all monitors to save time: Monitoring is essential.'),
('NAP 425 · Anaesthesia for Special Surgery I', 'Magnesium sulphate given to a woman with pre-eclampsia affects anaesthesia because it', '["Reverses muscle relaxants", "Causes malignant hyperthermia", "Raises BP dangerously", "Prolongs the action of non-depolarising muscle relaxants"]'::jsonb, 3, '✔ Prolongs the action of non-depolarising muscle relaxants: Magnesium reduces acetylcholine release at the neuromuscular junction.

Why the other options are wrong:
✘ Reverses muscle relaxants: Magnesium potentiates, not reverses, relaxants.
✘ Raises BP dangerously: Magnesium tends to lower BP slightly.
✘ Causes malignant hyperthermia: It is not an MH trigger.'),
('NAP 433 · Anaesthesia for Special Surgery II', 'Where is the narrowest part of the airway in a young child?', '["The carina", "The nasal opening", "The cricoid ring", "The vocal cords"]'::jsonb, 2, '✔ The cricoid ring: In young children the cricoid is the narrowest part, so a tight tube can cause swelling there.

Why the other options are wrong:
✘ The vocal cords: The cords are the narrowest point in adults.
✘ The nasal opening: The nose is not the narrowest point of the airway.
✘ The carina: The carina is the division of the trachea.'),
('NAP 433 · Anaesthesia for Special Surgery II', 'What is the estimated weight of a 5-year-old using the formula (age + 4) × 2?', '["10 kg", "14 kg", "18 kg", "25 kg"]'::jsonb, 2, '✔ 18 kg: (5 + 4) × 2 = 18 kg.

Why the other options are wrong:
✘ 10 kg: This is too low.
✘ 14 kg: This is the estimate for a 3-year-old.
✘ 25 kg: This is too high.'),
('NAP 433 · Anaesthesia for Special Surgery II', 'What uncuffed tracheal tube size is predicted for a 6-year-old using age ÷ 4 + 4?', '["7.5 mm", "3.5 mm", "5.5 mm", "4.0 mm"]'::jsonb, 2, '✔ 5.5 mm: 6 ÷ 4 + 4 = 5.5 mm internal diameter.

Why the other options are wrong:
✘ 3.5 mm: This is a neonatal size.
✘ 7.5 mm: This is an adult size.
✘ 4.0 mm: This is for a much younger child.'),
('NAP 433 · Anaesthesia for Special Surgery II', 'What is the maintenance fluid rate for a 25 kg child using the 4-2-1 rule?', '["25 ml/h", "100 ml/h", "65 ml/h", "250 ml/h"]'::jsonb, 2, '✔ 65 ml/h: 40 ml for the first 10 kg, 20 ml for the next 10 kg, and 5 ml for the last 5 kg.

Why the other options are wrong:
✘ 25 ml/h: This is far too little.
✘ 100 ml/h: This is too much.
✘ 250 ml/h: This would overload the child.'),
('NAP 433 · Anaesthesia for Special Surgery II', 'Which is often the first sign of hypoxia in an infant?', '["Increased urine output", "Hypertension", "Bradycardia", "Sweating"]'::jsonb, 2, '✔ Bradycardia: Infants'' hearts slow quickly when oxygen falls, and cardiac output depends on heart rate.

Why the other options are wrong:
✘ Hypertension: Hypertension is not an early sign.
✘ Sweating: This is not reliable in infants.
✘ Increased urine output: This is not a sign of hypoxia.'),
('NAP 433 · Anaesthesia for Special Surgery II', 'Why do infants lose heat quickly during anaesthesia?', '["They sweat a lot", "Their metabolism stops completely under anaesthesia", "They have a large surface area for their body weight and little fat", "Their skin is thicker than adults''"]'::jsonb, 2, '✔ They have a large surface area for their body weight and little fat: Heat loss is fast, so warming measures are essential.

Why the other options are wrong:
✘ Their metabolism stops completely under anaesthesia: Metabolism slows but does not stop.
✘ They sweat a lot: Infants sweat little.
✘ Their skin is thicker than adults'': Their skin is thinner.'),
('NAP 433 · Anaesthesia for Special Surgery II', 'Which agent is commonly used for inhalational induction in children?', '["Sevoflurane", "Thiopentone", "Desflurane", "Isoflurane"]'::jsonb, 0, '✔ Sevoflurane: It is pleasant to breathe and quick, without irritating the airway.

Why the other options are wrong:
✘ Desflurane: Desflurane irritates the airway.
✘ Isoflurane: Isoflurane is pungent.
✘ Thiopentone: Thiopentone is an IV agent.'),
('NAP 433 · Anaesthesia for Special Surgery II', 'A recent upper respiratory tract infection in a child increases the risk of which complication under anaesthesia?', '["Malignant hyperthermia", "Laryngospasm and bronchospasm", "Hyperglycaemia", "Excess urine output"]'::jsonb, 1, '✔ Laryngospasm and bronchospasm: The irritable airway reacts strongly to stimulation.

Why the other options are wrong:
✘ Malignant hyperthermia: MH is genetic, not caused by a cold.
✘ Hyperglycaemia: A cold does not cause this.
✘ Excess urine output: This is unrelated.'),
('NAP 432 · General Anaesthesia II', 'Why are older patients more likely to become hypotensive at induction?', '["Their heart rate is always very fast", "They have a higher blood volume", "They metabolise drugs faster", "Stiffer blood vessels and reduced heart reserve, so drugs lower BP more"]'::jsonb, 3, '✔ Stiffer blood vessels and reduced heart reserve, so drugs lower BP more: Doses are reduced and given slowly.

Why the other options are wrong:
✘ They have a higher blood volume: Blood volume is not higher with age.
✘ They metabolise drugs faster: Drug clearance is usually slower.
✘ Their heart rate is always very fast: Heart rate response is often blunted.'),
('NAP 432 · General Anaesthesia II', 'Which measure helps prevent post-operative delirium in an older patient?', '["Physical restraints", "Routine benzodiazepine at night", "Keeping the patient in a dark room all day", "Good pain control, glasses and hearing aids, hydration and early mobilisation"]'::jsonb, 3, '✔ Good pain control, glasses and hearing aids, hydration and early mobilisation: These reduce confusion triggers.

Why the other options are wrong:
✘ Routine benzodiazepine at night: Benzodiazepines increase delirium.
✘ Keeping the patient in a dark room all day: Normal day-night patterns help.
✘ Physical restraints: Restraints worsen agitation and injury.'),
('NAP 432 · General Anaesthesia II', 'Which patient is suitable for day-case surgery?', '["A patient for major bowel resection", "An ASA IV patient with unstable heart failure", "A patient living alone with no one to collect them", "An ASA II adult with a responsible adult to take them home and stay overnight"]'::jsonb, 3, '✔ An ASA II adult with a responsible adult to take them home and stay overnight: Fitness, a carer and a low-risk procedure are key criteria.

Why the other options are wrong:
✘ An ASA IV patient with unstable heart failure: Unstable disease needs inpatient care.
✘ A patient living alone with no one to collect them: A responsible adult is required.
✘ A patient for major bowel resection: Major operations need inpatient care.'),
('NAP 432 · General Anaesthesia II', 'How long should a patient avoid driving after general anaesthesia for day surgery?', '["At least 24 hours", "1 hour", "There is no restriction", "Until the next week in every case"]'::jsonb, 0, '✔ At least 24 hours: Reaction time and judgement may still be affected.

Why the other options are wrong:
✘ 1 hour: This is too short.
✘ There is no restriction: Driving soon after anaesthesia is unsafe.
✘ Until the next week in every case: 24 hours is the usual minimum unless the surgery requires longer.'),
('NAP 432 · General Anaesthesia II', 'Which is a risk factor for post-operative nausea and vomiting in the Apfel score?', '["Smoking", "Regional anaesthesia without opioids", "Female sex", "Male sex"]'::jsonb, 2, '✔ Female sex: The four Apfel factors are female sex, non-smoker, history of PONV or motion sickness, and post-operative opioids.

Why the other options are wrong:
✘ Smoking: Smoking reduces the risk.
✘ Male sex: Males have lower risk.
✘ Regional anaesthesia without opioids: This lowers risk.'),
('NAP 432 · General Anaesthesia II', 'Which anaesthetic technique reduces the risk of PONV?', '["Long volatile anaesthetic", "Large doses of opioids", "Total intravenous anaesthesia with propofol", "High-dose nitrous oxide"]'::jsonb, 2, '✔ Total intravenous anaesthesia with propofol: Propofol has an antiemetic effect and avoids volatile agents.

Why the other options are wrong:
✘ High-dose nitrous oxide: Nitrous oxide increases PONV.
✘ Large doses of opioids: Opioids increase PONV.
✘ Long volatile anaesthetic: Volatile agents increase PONV.'),
('NAP 432 · General Anaesthesia II', 'If ondansetron prophylaxis has failed, which approach is recommended for rescue treatment of PONV?', '["Give no treatment", "Give more opioid", "Give an antiemetic from a different class, such as cyclizine", "Repeat ondansetron at double dose at once"]'::jsonb, 2, '✔ Give an antiemetic from a different class, such as cyclizine: Repeating the same class soon after is less effective.

Why the other options are wrong:
✘ Repeat ondansetron at double dose at once: A different class works better.
✘ Give no treatment: PONV should be treated.
✘ Give more opioid: Opioids worsen nausea.'),
('NAP 424 · Resuscitation & Intensive Care', 'Which Aldrete score usually allows discharge from the recovery room?', '["3", "0", "9 or more", "5"]'::jsonb, 2, '✔ 9 or more: The Aldrete score assesses activity, breathing, circulation, consciousness and oxygen saturation, up to 10.

Why the other options are wrong:
✘ 3: A score of 3 means the patient is not ready.
✘ 5: This is too low.
✘ 0: A score of 0 means a very unwell patient.'),
('NAP 424 · Resuscitation & Intensive Care', 'Which is a criterion for discharging a patient from recovery to the ward?', '["Temperature 34 °C", "Still needing an oral airway", "Pain score 9 out of 10 without treatment", "Awake or easily roused and protecting the airway with stable observations"]'::jsonb, 3, '✔ Awake or easily roused and protecting the airway with stable observations: The ward cannot provide one-to-one airway care.

Why the other options are wrong:
✘ Still needing an oral airway: The airway is not yet protected.
✘ Pain score 9 out of 10 without treatment: Pain must be controlled first.
✘ Temperature 34 °C: Hypothermia must be corrected first.'),
('NAP 424 · Resuscitation & Intensive Care', 'A patient responds purposefully to speech or light touch and keeps the airway open. This level of sedation is', '["Deep sedation", "Minimal sedation", "General anaesthesia", "Moderate (conscious) sedation"]'::jsonb, 3, '✔ Moderate (conscious) sedation: This is the target for many procedures under sedation.

Why the other options are wrong:
✘ General anaesthesia: A patient under GA does not respond to pain.
✘ Deep sedation: Deep sedation responds only to repeated or painful stimuli.
✘ Minimal sedation: Minimal sedation responds normally to speech.'),
('NAP 424 · Resuscitation & Intensive Care', 'Which drug reverses midazolam?', '["Naloxone", "Neostigmine", "Sugammadex", "Flumazenil"]'::jsonb, 3, '✔ Flumazenil: Flumazenil blocks benzodiazepine receptors; its effect may wear off before the midazolam.

Why the other options are wrong:
✘ Naloxone: Naloxone reverses opioids.
✘ Neostigmine: Neostigmine reverses non-depolarising relaxants.
✘ Sugammadex: Sugammadex reverses rocuronium.'),
('NAP 424 · Resuscitation & Intensive Care', 'On the Richmond Agitation-Sedation Scale (RASS), a score of 0 means', '["Alert and calm", "Unrousable", "Combative", "Light sedation responding to voice"]'::jsonb, 0, '✔ Alert and calm: Positive scores show agitation and negative scores show sedation.

Why the other options are wrong:
✘ Combative: Combative is +4.
✘ Unrousable: Unrousable is −5.
✘ Light sedation responding to voice: That is −1 to −2.'),
('NAP 424 · Resuscitation & Intensive Care', 'Which nursing measure helps prevent ventilator-associated pneumonia?', '["Nursing the patient head-up 30–45° with regular mouth care", "Lying the patient flat at all times", "Stopping mouth care in sedated patients", "Changing the ventilator tubing every hour"]'::jsonb, 0, '✔ Nursing the patient head-up 30–45° with regular mouth care: These reduce aspiration of mouth and stomach organisms.

Why the other options are wrong:
✘ Lying the patient flat at all times: Lying flat increases aspiration.
✘ Changing the ventilator tubing every hour: Frequent changes increase infection.
✘ Stopping mouth care in sedated patients: Mouth care is more important in ventilated patients.'),
('NAP 424 · Resuscitation & Intensive Care', 'Why is a daily sedation hold (sedation break) used in ICU?', '["To assess the patient and reduce excess sedation, shortening time on the ventilator", "To test the ventilator alarms only", "To increase drug costs", "To make the patient sleep longer"]'::jsonb, 0, '✔ To assess the patient and reduce excess sedation, shortening time on the ventilator: Lighter sedation lowers complications.

Why the other options are wrong:
✘ To make the patient sleep longer: The aim is less sedation.
✘ To increase drug costs: This is not a purpose.
✘ To test the ventilator alarms only: The hold assesses the patient.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Anaesthesia Nursing Illustrated II (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'anaes'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'anaes' and y.q = d.q
 );

select count(*) as new_class_note_questions
  from public.questions
 where programme = 'anaes' and source = 'Anaesthesia Nursing Illustrated II (Dec 2026)';

commit;
