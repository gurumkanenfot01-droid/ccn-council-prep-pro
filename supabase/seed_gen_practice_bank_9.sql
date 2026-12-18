-- General Nursing practice bank 9: drug, drip, BMI, energy and vital-statistics calculations, contraceptive eligibility, newborn resuscitation, breastfeeding problems, med-surg nursing care, patient teaching, mental health, infant feeding, first aid, device-related infection and data protection
-- (81 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 111–221 · Foundation of Nursing: 5
--   GNS 112/227 · Nutrition & Dietetics: 4
--   GNS 122–320 · Medical-Surgical Nursing: 20
--   GNS 123–313 · Primary Health Care & Community Health: 5
--   GNS 124 · Microbiology & Infection Control: 3
--   GNS 125–223 · Pharmacology: 10
--   GNS 312/321 · Child Health: 4
--   GNS 314 · Mental Health Nursing: 4
--   GNS 315 · Emergency & Disaster Nursing: 3
--   GST 110–321 · General Studies: 5
--   Midwifery · Care of the Newborn: 7
--   Midwifery · Family Planning & Reproductive Health: 7
--   Midwifery · Puerperium & Breastfeeding: 4
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 125–223 · Pharmacology', 'Ordered: ceftriaxone 1 g IV. Available: 500 mg vials. How many vials are needed?', '["2 vials", "1 vial", "Half a vial", "5 vials"]'::jsonb, 0, '✔ 2 vials: 1 g = 1000 mg; 1000 ÷ 500 = 2.

Why the other options are wrong:
✘ 1 vial: Only 500 mg.
✘ 5 vials: Too many.
✘ Half a vial: Too little.'),
('GNS 125–223 · Pharmacology', 'Ordered: morphine 2.5 mg IV. Available: 10 mg in 1 ml. The volume to give is', '["0.25 ml", "2.5 ml", "0.5 ml", "4 ml"]'::jsonb, 0, '✔ 0.25 ml: 2.5 ÷ 10 × 1 = 0.25 ml; dilute as per policy.

Why the other options are wrong:
✘ 2.5 ml: Ten times too much.
✘ 0.5 ml: Double the dose.
✘ 4 ml: Far too much.'),
('GNS 125–223 · Pharmacology', 'Ordered: gentamicin 80 mg IM. Available: 40 mg/ml. The volume to give is', '["0.5 ml", "2 ml", "1 ml", "4 ml"]'::jsonb, 1, '✔ 2 ml: 80 ÷ 40 = 2 ml.

Why the other options are wrong:
✘ 0.5 ml: Too little.
✘ 4 ml: Too much.
✘ 1 ml: Only 40 mg.'),
('GNS 125–223 · Pharmacology', 'Ordered: paracetamol 1 g orally. Available: 500 mg tablets. Give', '["Half a tablet", "2 tablets", "4 tablets", "1 tablet"]'::jsonb, 1, '✔ 2 tablets: 1000 ÷ 500 = 2.

Why the other options are wrong:
✘ 1 tablet: Half the dose.
✘ 4 tablets: Double the dose.
✘ Half a tablet: Too little.'),
('GNS 125–223 · Pharmacology', 'An infusion of 1500 ml must run over 12 hours with a 15 drops/ml set. The drip rate is about', '["62 drops per minute", "15 drops per minute", "31 drops per minute", "125 drops per minute"]'::jsonb, 2, '✔ 31 drops per minute: 1500 × 15 ÷ 720 = 31.25.

Why the other options are wrong:
✘ 125 drops per minute: That is ml per hour.
✘ 15 drops per minute: Too slow.
✘ 62 drops per minute: Double.'),
('GNS 125–223 · Pharmacology', 'An infusion of 1 litre runs at 125 ml per hour. It will take', '["4 hours", "8 hours", "125 hours", "12 hours"]'::jsonb, 1, '✔ 8 hours: 1000 ÷ 125 = 8.

Why the other options are wrong:
✘ 12 hours: Not correct.
✘ 4 hours: Not correct.
✘ 125 hours: Not correct.'),
('GNS 125–223 · Pharmacology', 'A child of 20 kg needs amoxicillin 25 mg/kg twice daily. Each dose is', '["25 mg", "500 mg", "1000 mg", "250 mg"]'::jsonb, 1, '✔ 500 mg: 20 × 25 = 500 mg per dose.

Why the other options are wrong:
✘ 25 mg: Per-kg value only.
✘ 1000 mg: Total daily.
✘ 250 mg: Half the dose.'),
('GNS 125–223 · Pharmacology', 'Heparin infusion: 25,000 units in 50 ml. To give 1,000 units per hour, the rate is', '["2 ml per hour", "1 ml per hour", "0.5 ml per hour", "20 ml per hour"]'::jsonb, 0, '✔ 2 ml per hour: 25,000 ÷ 50 = 500 units/ml; 1,000 ÷ 500 = 2.

Why the other options are wrong:
✘ 1 ml per hour: Only 500 units.
✘ 20 ml per hour: Far too much.
✘ 0.5 ml per hour: Too little.'),
('GNS 125–223 · Pharmacology', 'A 2% lidocaine solution contains', '["20 mg per ml", "200 mg per ml", "2 mg per ml", "0.2 mg per ml"]'::jsonb, 0, '✔ 20 mg per ml: 2% means 2 g in 100 ml = 2000 mg ÷ 100.

Why the other options are wrong:
✘ 2 mg per ml: That is 0.2%.
✘ 200 mg per ml: That is 20%.
✘ 0.2 mg per ml: Far too low.'),
('GNS 125–223 · Pharmacology', 'Insulin is supplied as U-100, meaning', '["1 unit per ml", "100 mg per ml", "100 units per ml", "10 units per ml"]'::jsonb, 2, '✔ 100 units per ml: Use insulin syringes or pens marked in units.

Why the other options are wrong:
✘ 100 mg per ml: Not the meaning.
✘ 10 units per ml: Not correct.
✘ 1 unit per ml: Not correct.'),
('GNS 112/227 · Nutrition & Dietetics', 'A woman weighs 81 kg and is 1.80 m tall. Her BMI is', '["18", "25 kg/m²", "30", "45"]'::jsonb, 1, '✔ 25 kg/m²: 81 ÷ (1.8 × 1.8) = 81 ÷ 3.24 = 25.

Why the other options are wrong:
✘ 45: Not correct.
✘ 18: Not correct.
✘ 30: Not correct.'),
('GNS 112/227 · Nutrition & Dietetics', 'A man weighs 108 kg and is 1.80 m tall. His BMI category is', '["Underweight", "Normal", "Overweight only (25–29.9)", "Obese (BMI about 33)"]'::jsonb, 3, '✔ Obese (BMI about 33): 108 ÷ 3.24 = 33.3.

Why the other options are wrong:
✘ Normal: Above 25.
✘ Underweight: Not correct.
✘ Overweight only (25–29.9): Above 30.'),
('GNS 112/227 · Nutrition & Dietetics', 'One gram of protein provides about', '["9 kcal", "1 kcal", "4 kcal", "7 kcal"]'::jsonb, 2, '✔ 4 kcal: Same as carbohydrate; fat gives 9 kcal.

Why the other options are wrong:
✘ 9 kcal: Fat.
✘ 7 kcal: Alcohol.
✘ 1 kcal: Too low.'),
('GNS 112/227 · Nutrition & Dietetics', 'A meal contains 50 g carbohydrate, 20 g protein and 10 g fat. Its energy is about', '["280 kcal", "800 kcal", "370 kcal", "80 kcal"]'::jsonb, 2, '✔ 370 kcal: 50 × 4 + 20 × 4 + 10 × 9 = 200 + 80 + 90.

Why the other options are wrong:
✘ 80 kcal: Not correct.
✘ 800 kcal: Not correct.
✘ 280 kcal: Leaves out the fat.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In a village of 2,000 people, 40 new cases of TB were found in a year. The incidence is', '["20 per 1,000 per year", "200 per 1,000", "40 per 1,000", "2 per 1,000"]'::jsonb, 0, '✔ 20 per 1,000 per year: 40 ÷ 2000 × 1000.

Why the other options are wrong:
✘ 2 per 1,000: Not correct.
✘ 40 per 1,000: Not correct.
✘ 200 per 1,000: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In a year there were 300 neonatal deaths among 10,000 live births. The neonatal mortality rate is', '["300 per 1,000", "30 per 1,000 live births", "0.3 per 1,000", "3 per 1,000"]'::jsonb, 1, '✔ 30 per 1,000 live births: 300 ÷ 10,000 × 1,000.

Why the other options are wrong:
✘ 3 per 1,000: Not correct.
✘ 300 per 1,000: Not correct.
✘ 0.3 per 1,000: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A district had 25,000 people and 250 deaths in a year. The crude death rate is', '["10 per 1,000 population", "1 per 1,000", "25 per 1,000", "100 per 1,000"]'::jsonb, 0, '✔ 10 per 1,000 population: 250 ÷ 25,000 × 1,000.

Why the other options are wrong:
✘ 1 per 1,000: Not correct.
✘ 100 per 1,000: Not correct.
✘ 25 per 1,000: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Of 400 eligible children, 360 received measles vaccine. Coverage is', '["110%", "90%", "36%", "40%"]'::jsonb, 1, '✔ 90%: 360 ÷ 400 × 100.

Why the other options are wrong:
✘ 40%: Not correct.
✘ 36%: Not correct.
✘ 110%: Not possible.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The dropout rate between Pentavalent 1 (500 children) and Pentavalent 3 (400 children) is', '["25%", "20%", "10%", "80%"]'::jsonb, 1, '✔ 20%: (500 − 400) ÷ 500 × 100; a rate over 10% suggests a problem.

Why the other options are wrong:
✘ 10%: Not correct.
✘ 25%: Divides by the wrong number.
✘ 80%: That is completion.'),
('GST 110–321 · General Studies', 'The mean of 12, 15, 18, 20 and 35 is', '["20", "35", "100", "18"]'::jsonb, 0, '✔ 20: The sum is 100, divided by 5.

Why the other options are wrong:
✘ 18: That is the median.
✘ 35: The maximum.
✘ 100: The sum.'),
('GST 110–321 · General Studies', 'An outlier such as 35 in the data 12, 15, 18, 20, 35 most affects the', '["Sample size", "Mean", "Mode", "Median"]'::jsonb, 1, '✔ Mean: The median is less affected by extreme values.

Why the other options are wrong:
✘ Median: Less affected.
✘ Mode: Not affected here.
✘ Sample size: Not affected.'),
('GST 110–321 · General Studies', 'The median of 4, 8, 6, 10 is', '["7", "8", "28", "6"]'::jsonb, 0, '✔ 7: Ordered 4, 6, 8, 10; the average of the middle two (6 and 8) is 7.

Why the other options are wrong:
✘ 6: Not correct.
✘ 8: Not correct.
✘ 28: The sum.'),
('Midwifery · Family Planning & Reproductive Health', 'The WHO Medical Eligibility Criteria (MEC) for contraceptive use help providers to', '["Refuse contraception to all women with illness", "Choose the cheapest method only", "Decide whether a method is safe for a woman with particular health conditions", "Decide the baby''s sex"]'::jsonb, 2, '✔ Decide whether a method is safe for a woman with particular health conditions: Categories run from 1 (no restriction) to 4 (unacceptable risk).

Why the other options are wrong:
✘ Choose the cheapest method only: Not the purpose.
✘ Refuse contraception to all women with illness: Not the purpose.
✘ Decide the baby''s sex: Unrelated.'),
('Midwifery · Family Planning & Reproductive Health', 'Combined hormonal contraception is MEC category 4 (do not use) for a woman who', '["Smokes heavily and is over 35, or has a history of DVT or migraine with aura", "Is aged 25 and healthy", "Has regular periods", "Has had one child"]'::jsonb, 0, '✔ Smokes heavily and is over 35, or has a history of DVT or migraine with aura: Oestrogen raises clot and stroke risk.

Why the other options are wrong:
✘ Has had one child: No restriction.
✘ Is aged 25 and healthy: No restriction.
✘ Has regular periods: No restriction.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman with sickle cell disease wanting hormonal contraception is often well suited to', '["Only sterilisation", "DMPA (injectable) or implants, which may reduce crises", "No method at all", "Only the combined pill as first choice"]'::jsonb, 1, '✔ DMPA (injectable) or implants, which may reduce crises: Progestogen-only methods are generally preferred.

Why the other options are wrong:
✘ No method at all: Not true.
✘ Only the combined pill as first choice: Oestrogen raises clot risk.
✘ Only sterilisation: Not necessary.'),
('Midwifery · Family Planning & Reproductive Health', 'The copper IUCD should NOT be inserted when the woman has', '["Is breastfeeding", "Had a baby 6 weeks ago", "Current pelvic inflammatory disease or untreated cervical infection", "Never been pregnant"]'::jsonb, 2, '✔ Current pelvic inflammatory disease or untreated cervical infection: Treat first.

Why the other options are wrong:
✘ Had a baby 6 weeks ago: Can be inserted.
✘ Never been pregnant: Can be used.
✘ Is breastfeeding: Can be used.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman on an implant asks if she can breastfeed. The nurse answers', '["No, implants stop milk entirely", "She must remove it to breastfeed", "Only after 2 years", "Yes, progestogen-only implants are safe during breastfeeding"]'::jsonb, 3, '✔ Yes, progestogen-only implants are safe during breastfeeding: They do not reduce milk supply.

Why the other options are wrong:
✘ No, implants stop milk entirely: Not true.
✘ Only after 2 years: Not true.
✘ She must remove it to breastfeed: Not true.'),
('Midwifery · Family Planning & Reproductive Health', 'The standard days method uses', '["Breastfeeding only", "Measuring blood pressure", "A cycle of coloured beads (CycleBeads) to avoid sex on days 8–19 for women with 26–32 day cycles", "A daily hormone pill"]'::jsonb, 2, '✔ A cycle of coloured beads (CycleBeads) to avoid sex on days 8–19 for women with 26–32 day cycles: It suits women with regular cycles.

Why the other options are wrong:
✘ A daily hormone pill: Different method.
✘ Measuring blood pressure: Not the method.
✘ Breastfeeding only: That is LAM.'),
('Midwifery · Family Planning & Reproductive Health', 'Counselling about condoms should include', '["Reusing condoms after washing", "Using two male condoms together for extra safety", "Using a new condom every time, checking the expiry date, and correct putting on and removal", "Using oil-based lubricant with latex"]'::jsonb, 2, '✔ Using a new condom every time, checking the expiry date, and correct putting on and removal: Use water-based lubricant with latex.

Why the other options are wrong:
✘ Reusing condoms after washing: Unsafe.
✘ Using two male condoms together for extra safety: Increases breakage.
✘ Using oil-based lubricant with latex: Damages latex.'),
('Midwifery · Care of the Newborn', 'In newborn resuscitation, the first step after birth for a baby who is not crying is to', '["Give oxygen through a tube immediately", "Bath the baby", "Dry thoroughly and stimulate while keeping warm", "Hold the baby upside down"]'::jsonb, 2, '✔ Dry thoroughly and stimulate while keeping warm: Most babies start breathing with this.

Why the other options are wrong:
✘ Bath the baby: Delays care.
✘ Give oxygen through a tube immediately: Ventilation follows if breathing does not start.
✘ Hold the baby upside down: Not recommended.'),
('Midwifery · Care of the Newborn', 'During bag-and-mask ventilation, the most important sign of effective ventilation is', '["Crying of the mother", "A pink nappy area", "Visible chest rise and a rising heart rate", "The baby''s temperature"]'::jsonb, 2, '✔ Visible chest rise and a rising heart rate: If not, reposition and check the seal.

Why the other options are wrong:
✘ Crying of the mother: Not relevant.
✘ A pink nappy area: Not relevant.
✘ The baby''s temperature: Not the key sign.'),
('Midwifery · Care of the Newborn', 'Term babies should be resuscitated initially with', '["Nitrogen", "100% oxygen always", "Room air (21% oxygen)", "No ventilation"]'::jsonb, 2, '✔ Room air (21% oxygen): Oxygen is added if not improving and guided by saturation.

Why the other options are wrong:
✘ 100% oxygen always: Can harm the baby.
✘ No ventilation: Ventilation is key.
✘ Nitrogen: Never.'),
('Midwifery · Care of the Newborn', 'The "golden minute" means that', '["The baby must be weighed in one minute", "The cord must be cut within one minute always", "Ventilation should start within one minute of birth if the baby is not breathing", "The mother must push for one minute only"]'::jsonb, 2, '✔ Ventilation should start within one minute of birth if the baby is not breathing: Delay increases death and brain injury.

Why the other options are wrong:
✘ The cord must be cut within one minute always: Not the meaning.
✘ The baby must be weighed in one minute: Not the meaning.
✘ The mother must push for one minute only: Not the meaning.'),
('Midwifery · Care of the Newborn', 'Meconium-stained liquor in a vigorous baby requires', '["Routine care, without routine suctioning", "Leaving the baby wet", "Immediate deep tracheal suction in all babies", "Bathing in cold water"]'::jsonb, 0, '✔ Routine care, without routine suctioning: Suction only if the airway is blocked.

Why the other options are wrong:
✘ Immediate deep tracheal suction in all babies: No longer recommended routinely.
✘ Bathing in cold water: Harmful.
✘ Leaving the baby wet: Causes hypothermia.'),
('Midwifery · Care of the Newborn', 'A newborn heart rate is best checked quickly during resuscitation by', '["Feeling the radial pulse", "Listening with a stethoscope at the chest or feeling the base of the cord", "Counting breaths", "Checking the temperature"]'::jsonb, 1, '✔ Listening with a stethoscope at the chest or feeling the base of the cord: Pulse oximetry or ECG are more accurate where available.

Why the other options are wrong:
✘ Feeling the radial pulse: Hard in newborns.
✘ Counting breaths: Not the heart rate.
✘ Checking the temperature: Not the heart rate.'),
('Midwifery · Care of the Newborn', 'After successful resuscitation, the baby should be', '["Bathed immediately", "Sent home immediately", "Separated from the mother without explanation", "Kept warm, monitored closely and assessed for complications such as hypoglycaemia and encephalopathy"]'::jsonb, 3, '✔ Kept warm, monitored closely and assessed for complications such as hypoglycaemia and encephalopathy: Explain to the mother.

Why the other options are wrong:
✘ Sent home immediately: Needs monitoring.
✘ Separated from the mother without explanation: Not appropriate.
✘ Bathed immediately: Causes hypothermia.'),
('Midwifery · Puerperium & Breastfeeding', 'Insufficient milk supply is best improved by', '["Drinking alcohol", "Giving formula top-ups routinely", "Feeding only every 6 hours", "More frequent feeding, correct attachment and night feeds"]'::jsonb, 3, '✔ More frequent feeding, correct attachment and night feeds: Supply follows demand.

Why the other options are wrong:
✘ Giving formula top-ups routinely: Reduces demand and supply.
✘ Feeding only every 6 hours: Reduces supply.
✘ Drinking alcohol: Reduces let-down.'),
('Midwifery · Puerperium & Breastfeeding', 'Nipple confusion may occur when a baby is given', '["Exclusive breastfeeding", "Breast milk by cup", "Skin-to-skin care", "Bottles and teats early"]'::jsonb, 3, '✔ Bottles and teats early: Cups are preferred if supplementation is needed.

Why the other options are wrong:
✘ Breast milk by cup: Does not cause confusion.
✘ Skin-to-skin care: Helps breastfeeding.
✘ Exclusive breastfeeding: Not a cause.'),
('Midwifery · Puerperium & Breastfeeding', 'Inverted nipples can be helped by', '["Good attachment technique with the baby taking a large mouthful of breast, and gentle stretching before feeds", "Stopping breastfeeding immediately", "Surgery in pregnancy", "Applying alcohol"]'::jsonb, 0, '✔ Good attachment technique with the baby taking a large mouthful of breast, and gentle stretching before feeds: Most babies feed successfully.

Why the other options are wrong:
✘ Stopping breastfeeding immediately: Not necessary.
✘ Surgery in pregnancy: Not needed.
✘ Applying alcohol: Irritating.'),
('Midwifery · Puerperium & Breastfeeding', 'A baby who is breastfed and passes yellow seedy stools several times a day', '["Has diarrhoea and needs antibiotics", "Is dehydrated", "Is normal", "Must stop breastfeeding"]'::jsonb, 2, '✔ Is normal: Breastfed stools are often frequent and loose.

Why the other options are wrong:
✘ Has diarrhoea and needs antibiotics: Normal.
✘ Must stop breastfeeding: Not necessary.
✘ Is dehydrated: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a bronchoscopy, the patient should not eat or drink until', '["The sputum is clear", "The next week", "The gag reflex returns (about 2 hours)", "Immediately after the procedure"]'::jsonb, 2, '✔ The gag reflex returns (about 2 hours): The throat is anaesthetised.

Why the other options are wrong:
✘ Immediately after the procedure: Aspiration risk.
✘ The next week: Too long.
✘ The sputum is clear: Not the criterion.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haemoptysis after a bronchoscopy biopsy that is more than streaky should be', '["Treated by lying flat on the back", "Treated with a cough suppressant only", "Reported promptly", "Ignored completely"]'::jsonb, 2, '✔ Reported promptly: Minor streaking is expected.

Why the other options are wrong:
✘ Ignored completely: Must report significant bleeding.
✘ Treated by lying flat on the back: Not helpful.
✘ Treated with a cough suppressant only: Not enough.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a chest drain should be encouraged to', '["Stay completely still in bed", "Clamp the tube when walking", "Breathe deeply, cough and move as able, keeping the bottle below chest level", "Lift the bottle above the chest"]'::jsonb, 2, '✔ Breathe deeply, cough and move as able, keeping the bottle below chest level: Helps lung re-expansion.

Why the other options are wrong:
✘ Stay completely still in bed: Slows recovery.
✘ Lift the bottle above the chest: Backflow.
✘ Clamp the tube when walking: Risky.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before chest drain removal, the patient is usually asked to', '["Lie prone", "Breathe in deeply while it is pulled slowly", "Laugh loudly", "Take a breath in and hold it, or perform a Valsalva, as the tube is pulled out"]'::jsonb, 3, '✔ Take a breath in and hold it, or perform a Valsalva, as the tube is pulled out: Prevents air entering.

Why the other options are wrong:
✘ Breathe in deeply while it is pulled slowly: Air may enter.
✘ Laugh loudly: Not appropriate.
✘ Lie prone: Not the position.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Spirometry showing reduced FEV1/FVC ratio indicates', '["Normal lungs", "Heart failure only", "Restrictive disease only", "Obstructive lung disease such as asthma or COPD"]'::jsonb, 3, '✔ Obstructive lung disease such as asthma or COPD: Reversibility testing helps distinguish them.

Why the other options are wrong:
✘ Restrictive disease only: Ratio is normal or high.
✘ Normal lungs: Not normal.
✘ Heart failure only: Not specific.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with nephrotic syndrome is at increased risk of', '["Hair growth only", "Hypoglycaemia", "Improved immunity", "Infection and blood clots"]'::jsonb, 3, '✔ Infection and blood clots: Loss of protective proteins in urine.

Why the other options are wrong:
✘ Hair growth only: Not the main risk.
✘ Hypoglycaemia: Not typical.
✘ Improved immunity: Opposite.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Peritoneal dialysis exchanges should be done using', '["Strict aseptic technique to prevent peritonitis", "Any warm water", "Unwashed hands", "Shared bags between patients"]'::jsonb, 0, '✔ Strict aseptic technique to prevent peritonitis: Hand hygiene and masks are part of training.

Why the other options are wrong:
✘ Unwashed hands: Infection risk.
✘ Any warm water: Dialysate is prepared sterile.
✘ Shared bags between patients: Never.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A kidney transplant patient must', '["Take immunosuppressant drugs exactly as prescribed for life and report fever or reduced urine", "Stop drugs once well", "Skip clinic visits", "Avoid all fluids"]'::jsonb, 0, '✔ Take immunosuppressant drugs exactly as prescribed for life and report fever or reduced urine: Rejection and infection are risks.

Why the other options are wrong:
✘ Stop drugs once well: Causes rejection.
✘ Avoid all fluids: Not advised.
✘ Skip clinic visits: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Glaucoma eye drops should be', '["Used every day as prescribed, even without symptoms", "Shared with family members", "Stopped once vision seems fine", "Used only when the eye hurts"]'::jsonb, 0, '✔ Used every day as prescribed, even without symptoms: Glaucoma is often painless until vision is lost.

Why the other options are wrong:
✘ Used only when the eye hurts: Wrong.
✘ Stopped once vision seems fine: Vision loss is silent.
✘ Shared with family members: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After eye surgery, the patient should report', '["Slight watering", "Mild scratchiness on day 1", "Increasing pain, reduced vision, or discharge", "Wearing the shield at night"]'::jsonb, 2, '✔ Increasing pain, reduced vision, or discharge: Signs of infection or raised pressure.

Why the other options are wrong:
✘ Mild scratchiness on day 1: Common.
✘ Wearing the shield at night: Advised.
✘ Slight watering: Common.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a hearing aid should be taught to', '["Turn volume to maximum always", "Share it", "Keep it dry, clean it, check batteries and remove it at night", "Wear it in the shower"]'::jsonb, 2, '✔ Keep it dry, clean it, check batteries and remove it at night: Proper care keeps it working.

Why the other options are wrong:
✘ Wear it in the shower: Damages it.
✘ Share it: Unhygienic and unsuitable.
✘ Turn volume to maximum always: Causes feedback and discomfort.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a nasal fracture should first be assessed for', '["Hearing only", "Visual acuity only", "Hair loss", "Airway, bleeding and a septal haematoma"]'::jsonb, 3, '✔ Airway, bleeding and a septal haematoma: A septal haematoma needs urgent drainage.

Why the other options are wrong:
✘ Hair loss: Not relevant.
✘ Hearing only: Not the priority.
✘ Visual acuity only: Not the priority.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Peptic ulcer triple therapy for H. pylori usually includes', '["Paracetamol and vitamin C", "Antacid only", "A proton pump inhibitor plus two antibiotics such as amoxicillin and clarithromycin for 7–14 days", "Steroids"]'::jsonb, 2, '✔ A proton pump inhibitor plus two antibiotics such as amoxicillin and clarithromycin for 7–14 days: Completing it is important.

Why the other options are wrong:
✘ Antacid only: Not eradication.
✘ Paracetamol and vitamin C: Not treatment.
✘ Steroids: Not treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a colostomy irrigation should use', '["Lukewarm water, the correct volume, and the cone tip to avoid perforation", "Very hot water", "A sharp rigid tube forced in", "Very cold water"]'::jsonb, 0, '✔ Lukewarm water, the correct volume, and the cone tip to avoid perforation: Done at the same time daily.

Why the other options are wrong:
✘ Very hot water: Burns.
✘ Very cold water: Cramps.
✘ A sharp rigid tube forced in: Perforation risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A diabetic patient with a foot ulcer needs', '["Walking barefoot to toughen the skin", "Soaking in hot water daily", "Offloading pressure, wound care, glucose control, infection treatment and podiatry review", "Herbs only"]'::jsonb, 2, '✔ Offloading pressure, wound care, glucose control, infection treatment and podiatry review: Prevents amputation.

Why the other options are wrong:
✘ Walking barefoot to toughen the skin: Harmful.
✘ Soaking in hot water daily: Burns risk.
✘ Herbs only: Not effective.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after a stroke with hemiplegia should be positioned to prevent', '["Hypertension directly", "Shoulder subluxation, contractures and pressure ulcers", "Hunger", "Fever"]'::jsonb, 1, '✔ Shoulder subluxation, contractures and pressure ulcers: Support the affected arm.

Why the other options are wrong:
✘ Fever: Not related.
✘ Hunger: Not related.
✘ Hypertension directly: Not positioning.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Dressing a hemiplegic patient should start with', '["The affected (weak) limb first, and undress the unaffected limb first", "Leaving the weak limb undressed", "The unaffected limb first when dressing", "Both limbs at once"]'::jsonb, 0, '✔ The affected (weak) limb first, and undress the unaffected limb first: Makes dressing easier.

Why the other options are wrong:
✘ The unaffected limb first when dressing: Harder.
✘ Both limbs at once: Not practical.
✘ Leaving the weak limb undressed: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with Parkinson''s disease is at high risk of', '["Excess weight gain always", "Hearing loss", "Hyperactivity", "Falls, swallowing problems and constipation"]'::jsonb, 3, '✔ Falls, swallowing problems and constipation: Physiotherapy and speech therapy help.

Why the other options are wrong:
✘ Hyperactivity: Not typical.
✘ Excess weight gain always: Not typical.
✘ Hearing loss: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a seizure disorder who is a woman of childbearing age needs counselling on', '["Never marrying", "Avoiding all medicines in pregnancy without advice", "Contraception interactions and preconception planning with folic acid", "Stopping drugs before conception without advice"]'::jsonb, 2, '✔ Contraception interactions and preconception planning with folic acid: Some antiepileptics reduce pill effectiveness.

Why the other options are wrong:
✘ Avoiding all medicines in pregnancy without advice: Risky.
✘ Never marrying: Not appropriate.
✘ Stopping drugs before conception without advice: Risky.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Raised intracranial pressure nursing care avoids', '["Keeping the head in line", "Raising the head of the bed", "Monitoring GCS", "Neck flexion, straining, coughing and tight endotracheal tube ties"]'::jsonb, 3, '✔ Neck flexion, straining, coughing and tight endotracheal tube ties: These raise pressure.

Why the other options are wrong:
✘ Raising the head of the bed: This helps.
✘ Keeping the head in line: This helps.
✘ Monitoring GCS: Required.'),
('GNS 111–221 · Foundation of Nursing', 'The best way to give a patient bad news about test results is for the doctor and nurse to', '["Use a private quiet room, check what the patient knows, give information in small amounts and allow emotions", "Avoid telling them at all", "Tell them in the corridor quickly", "Leave a note on the bed"]'::jsonb, 0, '✔ Use a private quiet room, check what the patient knows, give information in small amounts and allow emotions: SPIKES is one framework.

Why the other options are wrong:
✘ Tell them in the corridor quickly: Insensitive.
✘ Leave a note on the bed: Inappropriate.
✘ Avoid telling them at all: Undermines autonomy.'),
('GNS 111–221 · Foundation of Nursing', 'Preparing a patient for discharge with new medicines includes', '["Assuming they can read the labels", "Explaining each drug''s purpose, dose, timing and side effects, and checking understanding", "Giving the drugs with no explanation", "Telling them to stop drugs when well"]'::jsonb, 1, '✔ Explaining each drug''s purpose, dose, timing and side effects, and checking understanding: Teach-back confirms learning.

Why the other options are wrong:
✘ Giving the drugs with no explanation: Unsafe.
✘ Assuming they can read the labels: May not.
✘ Telling them to stop drugs when well: Unsafe for many drugs.'),
('GNS 111–221 · Foundation of Nursing', 'The teach-back method means', '["The patient teaching other patients", "Asking the patient to explain in their own words what they have been taught", "Giving a written test only", "The nurse repeating the lecture twice"]'::jsonb, 1, '✔ Asking the patient to explain in their own words what they have been taught: It checks understanding.

Why the other options are wrong:
✘ The nurse repeating the lecture twice: Not teach-back.
✘ The patient teaching other patients: Not the meaning.
✘ Giving a written test only: Not the meaning.'),
('GNS 111–221 · Foundation of Nursing', 'Health literacy refers to', '["A person''s ability to find, understand and use health information", "The ability to read novels", "Library membership", "Medical school training"]'::jsonb, 0, '✔ A person''s ability to find, understand and use health information: Low literacy needs simpler communication.

Why the other options are wrong:
✘ The ability to read novels: Not the meaning.
✘ Medical school training: Not the meaning.
✘ Library membership: Not the meaning.'),
('GNS 111–221 · Foundation of Nursing', 'Pressure ulcers on the heels are prevented by', '["Resting heels on a hard surface", "Tight socks", "Offloading the heels with pillows under the calves or heel protectors", "Massaging red heels"]'::jsonb, 2, '✔ Offloading the heels with pillows under the calves or heel protectors: Heels should float off the bed.

Why the other options are wrong:
✘ Resting heels on a hard surface: Increases pressure.
✘ Massaging red heels: Damages tissue.
✘ Tight socks: Restrict circulation.'),
('GNS 314 · Mental Health Nursing', 'A patient with schizophrenia who stopped taking medication because of weight gain should be', '["Scolded", "Forced to take more", "Discharged from care", "Listened to, offered review of the medication and support with diet and exercise"]'::jsonb, 3, '✔ Listened to, offered review of the medication and support with diet and exercise: Side effects often drive non-adherence.

Why the other options are wrong:
✘ Scolded: Damages trust.
✘ Forced to take more: Not appropriate.
✘ Discharged from care: Not appropriate.'),
('GNS 314 · Mental Health Nursing', 'Metabolic monitoring for patients on atypical antipsychotics includes', '["Weight, waist, blood pressure, glucose and lipids", "Hearing tests only", "Nothing", "Eye tests only"]'::jsonb, 0, '✔ Weight, waist, blood pressure, glucose and lipids: These drugs raise metabolic risk.

Why the other options are wrong:
✘ Hearing tests only: Not relevant.
✘ Eye tests only: Not the main need.
✘ Nothing: Monitoring is needed.'),
('GNS 314 · Mental Health Nursing', 'A nurse notices a colleague showing signs of burnout. A supportive response is to', '["Talk privately, listen and encourage them to seek support or occupational health help", "Joke about it publicly", "Report them for laziness", "Ignore it"]'::jsonb, 0, '✔ Talk privately, listen and encourage them to seek support or occupational health help: Peer support matters.

Why the other options are wrong:
✘ Report them for laziness: Unhelpful.
✘ Ignore it: Unsupportive.
✘ Joke about it publicly: Harmful.'),
('GNS 314 · Mental Health Nursing', 'Grounding techniques for a patient having a panic attack include', '["Shouting instructions", "Naming things they can see, hear and touch (e.g. 5-4-3-2-1) and slow breathing", "Giving caffeine", "Leaving them alone"]'::jsonb, 1, '✔ Naming things they can see, hear and touch (e.g. 5-4-3-2-1) and slow breathing: They bring attention to the present.

Why the other options are wrong:
✘ Shouting instructions: Increases fear.
✘ Leaving them alone: Increases fear.
✘ Giving caffeine: May worsen anxiety.'),
('GNS 312/321 · Child Health', 'A breastfed baby of 3 months who is gaining weight well needs', '["Continued exclusive breastfeeding and routine immunisation", "Cow''s milk", "Water and glucose added", "Cereal porridge"]'::jsonb, 0, '✔ Continued exclusive breastfeeding and routine immunisation: No other food or drink is needed.

Why the other options are wrong:
✘ Water and glucose added: Not needed.
✘ Cereal porridge: Too early.
✘ Cow''s milk: Unsuitable.'),
('GNS 312/321 · Child Health', 'Signs that a baby is ready for complementary foods at about 6 months include', '["Good head control, sitting with support and interest in food", "Crying at night only", "Having a cold", "Being 2 months old"]'::jsonb, 0, '✔ Good head control, sitting with support and interest in food: Also loss of the tongue-thrust reflex.

Why the other options are wrong:
✘ Crying at night only: Not a reliable sign.
✘ Being 2 months old: Too early.
✘ Having a cold: Not a sign.'),
('GNS 312/321 · Child Health', 'Iron-rich complementary foods for infants include', '["Sugar water", "Liver, meat, fish, egg yolk, beans and dark green vegetables", "Tea", "Plain pap only"]'::jsonb, 1, '✔ Liver, meat, fish, egg yolk, beans and dark green vegetables: Iron needs rise at 6 months.

Why the other options are wrong:
✘ Plain pap only: Low in iron.
✘ Sugar water: No nutrients.
✘ Tea: Reduces iron absorption.'),
('GNS 312/321 · Child Health', 'A child who swallowed a coin and is breathing normally should', '["Be given a laxative at home", "Have vomiting induced", "Be taken to hospital for assessment and X-ray", "Be ignored"]'::jsonb, 2, '✔ Be taken to hospital for assessment and X-ray: Coins in the oesophagus may need removal.

Why the other options are wrong:
✘ Be given a laxative at home: Not appropriate.
✘ Have vomiting induced: Not recommended.
✘ Be ignored: May need treatment.'),
('GNS 315 · Emergency & Disaster Nursing', 'The recovery position should NOT be used for a casualty who', '["Is drowsy from alcohol and breathing", "Is not breathing normally", "Is unconscious but breathing normally", "Has vomited and is breathing"]'::jsonb, 1, '✔ Is not breathing normally: Start CPR instead.

Why the other options are wrong:
✘ Is unconscious but breathing normally: This is when it is used.
✘ Has vomited and is breathing: Recovery position helps.
✘ Is drowsy from alcohol and breathing: Recovery position helps.'),
('GNS 315 · Emergency & Disaster Nursing', 'Hands-only CPR by untrained bystanders means', '["Rescue breaths only", "Waiting for an ambulance without action", "Continuous chest compressions without rescue breaths until help arrives", "Checking the pulse for 5 minutes"]'::jsonb, 2, '✔ Continuous chest compressions without rescue breaths until help arrives: Better than doing nothing.

Why the other options are wrong:
✘ Rescue breaths only: Not effective alone.
✘ Checking the pulse for 5 minutes: Delays CPR.
✘ Waiting for an ambulance without action: Reduces survival.'),
('GNS 315 · Emergency & Disaster Nursing', 'Signs of a stroke in the community should prompt', '["Waiting until the next day", "Giving food and water", "Calling for emergency help immediately and noting the time symptoms started", "Giving aspirin before assessment always"]'::jsonb, 2, '✔ Calling for emergency help immediately and noting the time symptoms started: Treatment is time-critical.

Why the other options are wrong:
✘ Giving food and water: Swallow may be unsafe.
✘ Waiting until the next day: Too late.
✘ Giving aspirin before assessment always: Not if it may be a bleed.'),
('GNS 124 · Microbiology & Infection Control', 'The best way to prevent catheter-associated urinary tract infection is', '["Giving antibiotics to all catheterised patients", "Changing catheters daily", "Avoiding unnecessary catheters and removing them as soon as possible", "Disconnecting the bag frequently"]'::jsonb, 2, '✔ Avoiding unnecessary catheters and removing them as soon as possible: Duration is the main risk.

Why the other options are wrong:
✘ Changing catheters daily: Not recommended.
✘ Giving antibiotics to all catheterised patients: Promotes resistance.
✘ Disconnecting the bag frequently: Increases infection.'),
('GNS 124 · Microbiology & Infection Control', 'Peripheral IV cannulas should be', '["Covered with non-sterile tape only", "Left in for weeks unchecked", "Re-sited every hour", "Inspected at least daily, dated, and removed when not needed or if phlebitis appears"]'::jsonb, 3, '✔ Inspected at least daily, dated, and removed when not needed or if phlebitis appears: Reduces infection.

Why the other options are wrong:
✘ Left in for weeks unchecked: Infection risk.
✘ Re-sited every hour: Not needed.
✘ Covered with non-sterile tape only: Not best practice.'),
('GNS 124 · Microbiology & Infection Control', 'Central line infections are reduced by', '["Never reviewing the need", "Insertion bundles (hand hygiene, full barrier precautions, chlorhexidine skin prep) and daily review of need", "Using the line for blood samples frequently without care", "Leaving dressings wet"]'::jsonb, 1, '✔ Insertion bundles (hand hygiene, full barrier precautions, chlorhexidine skin prep) and daily review of need: Care bundles save lives.

Why the other options are wrong:
✘ Using the line for blood samples frequently without care: Increases risk.
✘ Leaving dressings wet: Increases risk.
✘ Never reviewing the need: Increases risk.'),
('GST 110–321 · General Studies', 'A strong password for hospital systems should be', '["Written on a sticky note on the screen", "The word \"password\"", "Long, unique and hard to guess, not shared with anyone", "Your birthday"]'::jsonb, 2, '✔ Long, unique and hard to guess, not shared with anyone: Use passphrases.

Why the other options are wrong:
✘ The word "password": Easily guessed.
✘ Your birthday: Easily guessed.
✘ Written on a sticky note on the screen: Insecure.'),
('GST 110–321 · General Studies', 'Data protection laws in Nigeria (such as the Nigeria Data Protection Act 2023) require health workers to', '["Ignore data security", "Collect only needed personal data, keep it secure and use it only for its purpose", "Sell patient data", "Share patient data freely"]'::jsonb, 1, '✔ Collect only needed personal data, keep it secure and use it only for its purpose: Breaches can be penalised.

Why the other options are wrong:
✘ Share patient data freely: Unlawful.
✘ Sell patient data: Unlawful.
✘ Ignore data security: Unlawful.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 9 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 9 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 9 (Dec 2026)'
 group by programme order by programme;

commit;
