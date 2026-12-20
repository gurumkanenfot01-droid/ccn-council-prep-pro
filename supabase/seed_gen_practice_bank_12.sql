-- General Nursing practice bank 12: midwifery professional practice, drugs in midwifery, obstetric emergencies, reproductive anatomy and pregnancy complications, micronutrients and food safety, chest and limb trauma first aid, child health and blood-borne infections
-- (62 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 112/227 · Nutrition & Dietetics: 10
--   GNS 124 · Microbiology & Infection Control: 2
--   GNS 312/321 · Child Health: 2
--   GNS 315 · Emergency & Disaster Nursing: 6
--   Midwifery · Complications of Pregnancy: 6
--   Midwifery · Drugs in Midwifery: 10
--   Midwifery · Obstetric Emergencies: 8
--   Midwifery · Professional Practice: 10
--   Midwifery · Reproductive Anatomy & Physiology: 8
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Midwifery · Professional Practice', 'The International Confederation of Midwives defines a midwife as a person who', '["Has completed a recognised midwifery education, is registered, and provides care during pregnancy, birth and the postnatal period, including newborn care", "Only assists doctors in theatre", "Only works in private homes", "Has no formal training"]'::jsonb, 0, '✔ Has completed a recognised midwifery education, is registered, and provides care during pregnancy, birth and the postnatal period, including newborn care: Midwives work in partnership with women.

Why the other options are wrong:
✘ Only assists doctors in theatre: Too narrow.
✘ Has no formal training: Not the definition.
✘ Only works in private homes: Not the definition.'),
('Midwifery · Professional Practice', 'Informed consent in midwifery means the woman', '["Understands the options, benefits and risks, and freely agrees to or refuses care", "Must accept whatever the midwife decides", "Is told only after the procedure", "Is represented by her husband for all decisions"]'::jsonb, 0, '✔ Understands the options, benefits and risks, and freely agrees to or refuses care: Consent can be withdrawn at any time.

Why the other options are wrong:
✘ Must accept whatever the midwife decides: Not consent.
✘ Is told only after the procedure: Not consent.
✘ Is represented by her husband for all decisions: A competent woman consents for herself.'),
('Midwifery · Professional Practice', 'A labouring woman refuses a vaginal examination. The midwife should', '["Examine her anyway", "Respect her decision, explain why it is offered, use other assessments and document", "Stop all care", "Ask her husband to consent instead"]'::jsonb, 1, '✔ Respect her decision, explain why it is offered, use other assessments and document: Never examine without consent.

Why the other options are wrong:
✘ Examine her anyway: Assault.
✘ Ask her husband to consent instead: Not valid.
✘ Stop all care: Care continues.'),
('Midwifery · Professional Practice', 'Confidentiality in midwifery means', '["Hiding records from the woman herself", "Not sharing a woman''s information without her consent, except where law or safety requires", "Discussing cases on social media", "Telling her family everything"]'::jsonb, 1, '✔ Not sharing a woman''s information without her consent, except where law or safety requires: Includes HIV status and pregnancy outcomes.

Why the other options are wrong:
✘ Telling her family everything: Breach.
✘ Discussing cases on social media: Breach.
✘ Hiding records from the woman herself: She has a right to her information.'),
('Midwifery · Professional Practice', 'A midwife delegating care to a student midwife must', '["Refuse to teach", "Hand over all responsibility", "Supervise appropriately and remain accountable for the care given", "Leave the student alone with complex cases"]'::jsonb, 2, '✔ Supervise appropriately and remain accountable for the care given: Students learn under supervision.

Why the other options are wrong:
✘ Leave the student alone with complex cases: Unsafe.
✘ Hand over all responsibility: Accountability remains.
✘ Refuse to teach: Not appropriate.'),
('Midwifery · Professional Practice', 'Reflective practice for midwives means', '["Avoiding thinking about mistakes", "Thinking about experiences to learn and improve future care", "Copying colleagues'' notes", "Looking in a mirror"]'::jsonb, 1, '✔ Thinking about experiences to learn and improve future care: Models such as Gibbs'' cycle are used.

Why the other options are wrong:
✘ Looking in a mirror: Not the meaning.
✘ Avoiding thinking about mistakes: Opposite.
✘ Copying colleagues'' notes: Not the meaning.'),
('Midwifery · Professional Practice', 'Gibbs'' reflective cycle stages are', '["Assessment, planning, implementation", "Description, feelings, evaluation, analysis, conclusion and action plan", "Denial, anger, bargaining", "Plan, do, study, act"]'::jsonb, 1, '✔ Description, feelings, evaluation, analysis, conclusion and action plan: Used for CPD portfolios.

Why the other options are wrong:
✘ Assessment, planning, implementation: Nursing process.
✘ Denial, anger, bargaining: Grief stages.
✘ Plan, do, study, act: PDSA.'),
('Midwifery · Professional Practice', 'Evidence-based midwifery practice means care is based on', '["The best current research, clinical expertise and the woman''s preferences", "Tradition only", "Opinions of relatives", "What is quickest"]'::jsonb, 0, '✔ The best current research, clinical expertise and the woman''s preferences: Not tradition alone.

Why the other options are wrong:
✘ Tradition only: Not evidence-based.
✘ What is quickest: Not the standard.
✘ Opinions of relatives: Not the standard.'),
('Midwifery · Professional Practice', 'A woman''s birth plan should be', '["Discussed, respected where safe, and adapted with her if complications arise", "Followed even when dangerous without discussion", "Ignored entirely", "Kept secret from staff"]'::jsonb, 0, '✔ Discussed, respected where safe, and adapted with her if complications arise: It supports informed choice.

Why the other options are wrong:
✘ Ignored entirely: Disrespectful.
✘ Followed even when dangerous without discussion: Safety must be discussed.
✘ Kept secret from staff: Defeats the purpose.'),
('Midwifery · Professional Practice', 'Midwives contribute to reducing maternal mortality mainly by', '["Focusing only on paperwork", "Encouraging home births without skilled attendants", "Providing skilled antenatal, intrapartum and postnatal care and timely referral", "Avoiding referrals"]'::jsonb, 2, '✔ Providing skilled antenatal, intrapartum and postnatal care and timely referral: Most deaths are preventable.

Why the other options are wrong:
✘ Encouraging home births without skilled attendants: Increases risk.
✘ Avoiding referrals: Delays care.
✘ Focusing only on paperwork: Not enough.'),
('Midwifery · Drugs in Midwifery', 'Before giving any uterotonic, the midwife must confirm that', '["The woman has eaten", "The baby (and any second twin) has been delivered", "The baby is a girl", "The placenta is still inside always"]'::jsonb, 1, '✔ The baby (and any second twin) has been delivered: Uterotonics before delivery can trap a baby or cause rupture.

Why the other options are wrong:
✘ The placenta is still inside always: Not the key check.
✘ The woman has eaten: Not relevant.
✘ The baby is a girl: Not relevant.'),
('Midwifery · Drugs in Midwifery', 'Oxytocin vials should ideally be stored', '["In the freezer", "In direct sunlight", "In a hot car", "In a refrigerator at 2–8 °C (unless a heat-stable form is used)"]'::jsonb, 3, '✔ In a refrigerator at 2–8 °C (unless a heat-stable form is used): Heat reduces potency.

Why the other options are wrong:
✘ In direct sunlight: Destroys it.
✘ In the freezer: Not recommended.
✘ In a hot car: Destroys it.'),
('Midwifery · Drugs in Midwifery', 'Heat-stable carbetocin is useful for preventing PPH because it', '["Must be frozen", "Induces labour", "Does not need refrigeration and has a long-acting uterotonic effect", "Treats malaria"]'::jsonb, 2, '✔ Does not need refrigeration and has a long-acting uterotonic effect: Useful where cold chain is weak.

Why the other options are wrong:
✘ Must be frozen: Not true.
✘ Treats malaria: Not true.
✘ Induces labour: Not used for that.'),
('Midwifery · Drugs in Midwifery', 'Pethidine given close to delivery may cause in the newborn', '["High blood sugar", "Jaundice immediately", "Respiratory depression", "Hyperactivity"]'::jsonb, 2, '✔ Respiratory depression: Naloxone may be needed for the baby.

Why the other options are wrong:
✘ Hyperactivity: Not typical.
✘ Jaundice immediately: Not typical.
✘ High blood sugar: Not typical.'),
('Midwifery · Drugs in Midwifery', 'Magnesium sulphate given by IM injection should be mixed with', '["Lignocaine (lidocaine) 2% to reduce pain, as per protocol", "Water only always", "Ergometrine", "Oxytocin"]'::jsonb, 0, '✔ Lignocaine (lidocaine) 2% to reduce pain, as per protocol: The injection is painful.

Why the other options are wrong:
✘ Oxytocin: Not mixed.
✘ Ergometrine: Not mixed.
✘ Water only always: Protocols add lignocaine.'),
('Midwifery · Drugs in Midwifery', 'The drug used to treat severe hypertension in pregnancy by mouth when IV is not available is', '["Oxytocin", "Nifedipine (immediate-release, as per protocol)", "Misoprostol", "Ergometrine"]'::jsonb, 1, '✔ Nifedipine (immediate-release, as per protocol): Avoid sublingual use, which can drop BP too quickly.

Why the other options are wrong:
✘ Ergometrine: Raises BP.
✘ Oxytocin: Not antihypertensive.
✘ Misoprostol: Not antihypertensive.'),
('Midwifery · Drugs in Midwifery', 'Antenatal corticosteroids for fetal lung maturity are usually given as', '["Dexamethasone 6 mg IM every 12 hours for 4 doses (or betamethasone 12 mg IM 24 hours apart for 2 doses)", "One tablet of prednisolone", "Inhaled steroids", "IV hydrocortisone daily for a month"]'::jsonb, 0, '✔ Dexamethasone 6 mg IM every 12 hours for 4 doses (or betamethasone 12 mg IM 24 hours apart for 2 doses): Between 24 and 34 weeks.

Why the other options are wrong:
✘ One tablet of prednisolone: Not the regimen.
✘ IV hydrocortisone daily for a month: Not the regimen.
✘ Inhaled steroids: Not effective.'),
('Midwifery · Drugs in Midwifery', 'Ferrous sulphate in pregnancy is best taken', '["Only once a month", "With water or orange juice, not with tea or milk", "With antacids", "With tea"]'::jsonb, 1, '✔ With water or orange juice, not with tea or milk: Improves absorption.

Why the other options are wrong:
✘ With tea: Reduces absorption.
✘ With antacids: Reduces absorption.
✘ Only once a month: Not effective.'),
('Midwifery · Drugs in Midwifery', 'A woman on antiretroviral therapy in labour should', '["Double her ART dose", "Continue her ART as usual during labour and delivery", "Stop ART during labour", "Take ART only after delivery"]'::jsonb, 1, '✔ Continue her ART as usual during labour and delivery: The baby receives prophylaxis after birth.

Why the other options are wrong:
✘ Stop ART during labour: Increases transmission risk.
✘ Double her ART dose: Not advised.
✘ Take ART only after delivery: Increases risk.'),
('Midwifery · Drugs in Midwifery', 'Naloxone for a newborn with opioid-related breathing depression is given', '["After effective ventilation is established, in the correct weight-based dose", "Orally", "To every newborn routinely", "Instead of ventilation"]'::jsonb, 0, '✔ After effective ventilation is established, in the correct weight-based dose: Avoid in babies of opioid-dependent mothers.

Why the other options are wrong:
✘ Instead of ventilation: Ventilation comes first.
✘ Orally: Not effective.
✘ To every newborn routinely: Not indicated.'),
('Midwifery · Obstetric Emergencies', 'The HELPERR mnemonic is used to manage', '["Cord prolapse", "Shoulder dystocia", "Eclampsia", "Postpartum haemorrhage"]'::jsonb, 1, '✔ Shoulder dystocia: Help, Evaluate for episiotomy, Legs (McRoberts), Pressure suprapubic, Enter manoeuvres, Remove posterior arm, Roll onto all fours.

Why the other options are wrong:
✘ Postpartum haemorrhage: Uses the 4 Ts.
✘ Eclampsia: Different approach.
✘ Cord prolapse: Different approach.'),
('Midwifery · Obstetric Emergencies', 'After shoulder dystocia, the baby should be checked for', '["Brachial plexus injury, fractured clavicle or humerus, and hypoxia", "Hearing loss only", "Nothing", "Cleft palate caused by dystocia"]'::jsonb, 0, '✔ Brachial plexus injury, fractured clavicle or humerus, and hypoxia: The mother is checked for PPH and tears.

Why the other options are wrong:
✘ Cleft palate caused by dystocia: Not caused by it.
✘ Hearing loss only: Not the main concern.
✘ Nothing: Checks are needed.'),
('Midwifery · Obstetric Emergencies', 'In cord prolapse, if delivery is not immediate, the bladder may be filled with', '["Oxytocin", "Air", "About 500 ml of saline through a catheter to lift the presenting part off the cord", "Nothing ever"]'::jsonb, 2, '✔ About 500 ml of saline through a catheter to lift the presenting part off the cord: Empty it before caesarean.

Why the other options are wrong:
✘ Air: Not used.
✘ Oxytocin: Not appropriate.
✘ Nothing ever: A recognised measure.'),
('Midwifery · Obstetric Emergencies', 'Acute uterine inversion is managed first by', '["Calling for help, treating shock and immediately trying to push the uterus back (manual replacement)", "Giving ergometrine before replacement", "Waiting for it to correct itself", "Pulling the cord harder"]'::jsonb, 0, '✔ Calling for help, treating shock and immediately trying to push the uterus back (manual replacement): Do not remove the placenta first if still attached.

Why the other options are wrong:
✘ Pulling the cord harder: Worsens it.
✘ Giving ergometrine before replacement: Makes replacement harder.
✘ Waiting for it to correct itself: Dangerous.'),
('Midwifery · Obstetric Emergencies', 'Maternal sepsis is suggested by', '["Good appetite", "Fever or low temperature, fast pulse, fast breathing, low blood pressure or confusion in a pregnant or postpartum woman", "Normal observations", "Mild backache only"]'::jsonb, 1, '✔ Fever or low temperature, fast pulse, fast breathing, low blood pressure or confusion in a pregnant or postpartum woman: Act within the hour.

Why the other options are wrong:
✘ Normal observations: Not sepsis.
✘ Mild backache only: Not sepsis.
✘ Good appetite: Not sepsis.'),
('Midwifery · Obstetric Emergencies', 'Uterine rupture is more likely in women with', '["Low birth weight baby only", "A first normal pregnancy only", "A previous caesarean scar, obstructed labour, grand multiparity or misuse of oxytocin", "Short labour always"]'::jsonb, 2, '✔ A previous caesarean scar, obstructed labour, grand multiparity or misuse of oxytocin: Watch closely in labour.

Why the other options are wrong:
✘ A first normal pregnancy only: Low risk.
✘ Short labour always: Not the main risk.
✘ Low birth weight baby only: Not the main risk.'),
('Midwifery · Obstetric Emergencies', 'A massive obstetric haemorrhage protocol includes', '["Giving only oral fluids", "Cooling the woman", "Waiting for lab results before transfusion", "Calling the team, rapid fluids and blood products in ratio, tranexamic acid, keeping the woman warm and treating the cause"]'::jsonb, 3, '✔ Calling the team, rapid fluids and blood products in ratio, tranexamic acid, keeping the woman warm and treating the cause: Communication is key.

Why the other options are wrong:
✘ Giving only oral fluids: Inadequate.
✘ Waiting for lab results before transfusion: Delay can be fatal.
✘ Cooling the woman: Worsens clotting.'),
('Midwifery · Obstetric Emergencies', 'An eclamptic woman who keeps fitting despite magnesium needs', '["Nothing more", "Oral sedatives", "A further bolus of magnesium (2 g) and senior review", "Ergometrine"]'::jsonb, 2, '✔ A further bolus of magnesium (2 g) and senior review: Check for toxicity first.

Why the other options are wrong:
✘ Ergometrine: Contraindicated.
✘ Oral sedatives: Not effective in a fit.
✘ Nothing more: Must act.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The uterus is normally', '["Always retroverted", "Lying in the abdomen above the umbilicus in non-pregnant women", "Anteverted and anteflexed, lying over the bladder", "Lying behind the rectum"]'::jsonb, 2, '✔ Anteverted and anteflexed, lying over the bladder: A retroverted uterus is a normal variant.

Why the other options are wrong:
✘ Always retroverted: Not the norm.
✘ Lying in the abdomen above the umbilicus in non-pregnant women: Not correct.
✘ Lying behind the rectum: Not correct.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The three layers of the uterine wall are', '["Mucosa, cartilage and bone", "Epidermis, dermis and hypodermis", "Endometrium, myometrium and perimetrium", "Amnion, chorion and decidua"]'::jsonb, 2, '✔ Endometrium, myometrium and perimetrium: The myometrium contracts in labour.

Why the other options are wrong:
✘ Epidermis, dermis and hypodermis: Skin.
✘ Mucosa, cartilage and bone: Not correct.
✘ Amnion, chorion and decidua: Fetal membranes and endometrium.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The cervix''s internal os opens into the', '["Bladder", "Fallopian tube", "Uterine cavity, and the external os opens into the vagina", "Rectum"]'::jsonb, 2, '✔ Uterine cavity, and the external os opens into the vagina: The canal between them is the cervical canal.

Why the other options are wrong:
✘ Bladder: Not correct.
✘ Fallopian tube: Not correct.
✘ Rectum: Not correct.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The blood supply of the uterus comes mainly from the', '["Carotid arteries", "Femoral arteries", "Uterine arteries, branches of the internal iliac arteries", "Renal arteries"]'::jsonb, 2, '✔ Uterine arteries, branches of the internal iliac arteries: They can be ligated to control PPH.

Why the other options are wrong:
✘ Femoral arteries: Not correct.
✘ Renal arteries: Not correct.
✘ Carotid arteries: Not correct.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The ureters are at risk during hysterectomy because they', '["Run through the ovaries", "Are inside the uterus", "Pass close to the uterine arteries near the cervix", "Are far from the uterus"]'::jsonb, 2, '✔ Pass close to the uterine arteries near the cervix: "Water under the bridge."

Why the other options are wrong:
✘ Are inside the uterus: Not correct.
✘ Run through the ovaries: Not correct.
✘ Are far from the uterus: They are close.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The female pelvis differs from the male pelvis in having', '["A wider, rounder inlet, wider subpubic arch and shallower cavity", "A deeper funnel-shaped cavity", "A narrower subpubic arch", "A heart-shaped inlet"]'::jsonb, 0, '✔ A wider, rounder inlet, wider subpubic arch and shallower cavity: Adapted for childbirth.

Why the other options are wrong:
✘ A narrower subpubic arch: Male feature.
✘ A heart-shaped inlet: Android (male-type).
✘ A deeper funnel-shaped cavity: Male feature.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The diagonal conjugate measured on vaginal examination is normally about', '["5 cm", "12–13 cm", "20 cm", "8 cm"]'::jsonb, 1, '✔ 12–13 cm: The obstetric conjugate is about 1.5–2 cm less.

Why the other options are wrong:
✘ 5 cm: Too small.
✘ 20 cm: Too large.
✘ 8 cm: Too small.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The ovaries produce', '["Testosterone only", "Insulin", "Prolactin", "Ova and the hormones oestrogen and progesterone"]'::jsonb, 3, '✔ Ova and the hormones oestrogen and progesterone: Under control of FSH and LH.

Why the other options are wrong:
✘ Insulin: Pancreas.
✘ Prolactin: Pituitary.
✘ Testosterone only: Mainly oestrogen and progesterone.'),
('Midwifery · Complications of Pregnancy', 'Multiple pregnancy is confirmed most reliably by', '["Urine test", "Fundal height only", "Maternal weight", "Ultrasound scan"]'::jsonb, 3, '✔ Ultrasound scan: It also shows chorionicity.

Why the other options are wrong:
✘ Fundal height only: Not reliable alone.
✘ Maternal weight: Not reliable.
✘ Urine test: Not reliable.'),
('Midwifery · Complications of Pregnancy', 'Monochorionic twins share one placenta and are at risk of', '["Post-term pregnancy", "Rhesus disease only", "No extra risk", "Twin-to-twin transfusion syndrome"]'::jsonb, 3, '✔ Twin-to-twin transfusion syndrome: Needs specialist monitoring.

Why the other options are wrong:
✘ Rhesus disease only: Not specific.
✘ No extra risk: Higher risk.
✘ Post-term pregnancy: Not typical.'),
('Midwifery · Complications of Pregnancy', 'Placenta accreta is', '["An abnormally adherent placenta that does not separate after birth", "A normal placenta", "Placental abruption", "A twin placenta"]'::jsonb, 0, '✔ An abnormally adherent placenta that does not separate after birth: Risk rises with previous caesarean and placenta praevia.

Why the other options are wrong:
✘ A normal placenta: Not normal.
✘ Placental abruption: Different.
✘ A twin placenta: Different.'),
('Midwifery · Complications of Pregnancy', 'Vasa praevia is dangerous because', '["It causes maternal hypertension", "It only affects the mother", "Fetal vessels cross the membranes over the cervix and can rupture, causing fetal bleeding and death", "It is harmless"]'::jsonb, 2, '✔ Fetal vessels cross the membranes over the cervix and can rupture, causing fetal bleeding and death: Caesarean before labour is advised.

Why the other options are wrong:
✘ It causes maternal hypertension: Not correct.
✘ It is harmless: Very dangerous for the baby.
✘ It only affects the mother: The baby bleeds.'),
('Midwifery · Complications of Pregnancy', 'Sickle cell crisis in pregnancy is managed with', '["No analgesia", "Ice packs", "Hydration, warmth, oxygen if needed, analgesia (avoiding NSAIDs in late pregnancy) and treating infection", "Fluid restriction"]'::jsonb, 2, '✔ Hydration, warmth, oxygen if needed, analgesia (avoiding NSAIDs in late pregnancy) and treating infection: Fetal monitoring too.

Why the other options are wrong:
✘ Fluid restriction: Worsens sickling.
✘ Ice packs: Worsens sickling.
✘ No analgesia: Pain must be treated.'),
('Midwifery · Complications of Pregnancy', 'A pregnant woman with tuberculosis should', '["Receive streptomycin", "Avoid antenatal care", "Receive standard first-line TB treatment, which is safe in pregnancy, plus pyridoxine", "Stop treatment until after delivery"]'::jsonb, 2, '✔ Receive standard first-line TB treatment, which is safe in pregnancy, plus pyridoxine: Untreated TB harms mother and baby.

Why the other options are wrong:
✘ Stop treatment until after delivery: Dangerous.
✘ Receive streptomycin: Avoided in pregnancy (fetal deafness).
✘ Avoid antenatal care: Harmful.'),
('GNS 112/227 · Nutrition & Dietetics', 'Micronutrients include', '["Carbohydrates and fats", "Water only", "Vitamins and minerals, needed in small amounts", "Protein only"]'::jsonb, 2, '✔ Vitamins and minerals, needed in small amounts: Deficiencies cause "hidden hunger".

Why the other options are wrong:
✘ Carbohydrates and fats: Macronutrients.
✘ Protein only: Macronutrient.
✘ Water only: Not a micronutrient.'),
('GNS 112/227 · Nutrition & Dietetics', 'Hidden hunger refers to', '["Obesity only", "Hunger felt at night", "Eating in secret", "Micronutrient deficiency even when energy intake seems adequate"]'::jsonb, 3, '✔ Micronutrient deficiency even when energy intake seems adequate: Common deficiencies are iron, vitamin A, iodine and zinc.

Why the other options are wrong:
✘ Hunger felt at night: Not the meaning.
✘ Eating in secret: Not the meaning.
✘ Obesity only: Not the meaning.'),
('GNS 112/227 · Nutrition & Dietetics', 'Iron deficiency in children can cause', '["Goitre", "Rickets", "Night blindness", "Anaemia, tiredness, poor concentration and delayed development"]'::jsonb, 3, '✔ Anaemia, tiredness, poor concentration and delayed development: Iron-rich foods and supplements help.

Why the other options are wrong:
✘ Night blindness: Vitamin A.
✘ Goitre: Iodine.
✘ Rickets: Vitamin D.'),
('GNS 112/227 · Nutrition & Dietetics', 'Plant sources of iron are absorbed better when eaten with', '["Tea", "Coffee", "Milk", "Vitamin C-rich foods such as oranges or tomatoes"]'::jsonb, 3, '✔ Vitamin C-rich foods such as oranges or tomatoes: Avoid tea with meals.

Why the other options are wrong:
✘ Tea: Reduces absorption.
✘ Coffee: Reduces absorption.
✘ Milk: Reduces absorption.'),
('GNS 112/227 · Nutrition & Dietetics', 'Food sources of iodine include', '["Iodised salt, seafood and fish", "White rice", "Sugar", "Palm oil"]'::jsonb, 0, '✔ Iodised salt, seafood and fish: Iodised salt is the main source.

Why the other options are wrong:
✘ Sugar: No iodine.
✘ White rice: Poor source.
✘ Palm oil: Poor source.'),
('GNS 112/227 · Nutrition & Dietetics', 'Vitamin K is found mainly in', '["Green leafy vegetables, and is also made by gut bacteria", "Citrus fruits", "Milk only", "Sunlight"]'::jsonb, 0, '✔ Green leafy vegetables, and is also made by gut bacteria: Needed for clotting.

Why the other options are wrong:
✘ Citrus fruits: Vitamin C.
✘ Sunlight: Vitamin D.
✘ Milk only: Poor source.'),
('GNS 112/227 · Nutrition & Dietetics', 'Food poisoning from improperly stored rice is often caused by', '["Bacillus cereus", "HIV", "Treponema", "Plasmodium"]'::jsonb, 0, '✔ Bacillus cereus: Cool cooked rice quickly and refrigerate.

Why the other options are wrong:
✘ Plasmodium: Malaria.
✘ Treponema: Syphilis.
✘ HIV: Not foodborne.'),
('GNS 112/227 · Nutrition & Dietetics', 'Botulism from poorly canned food causes', '["Fever only", "Diarrhoea only", "Descending flaccid paralysis, starting with the eyes and face", "Rash only"]'::jsonb, 2, '✔ Descending flaccid paralysis, starting with the eyes and face: It is a medical emergency.

Why the other options are wrong:
✘ Diarrhoea only: Not the main feature.
✘ Rash only: Not typical.
✘ Fever only: Not typical.'),
('GNS 112/227 · Nutrition & Dietetics', 'Exclusive breastfeeding is not recommended to be replaced with', '["Donor breast milk where needed", "Expressed breast milk", "Herbal teas, water or glucose drinks in the first 6 months", "Breast milk"]'::jsonb, 2, '✔ Herbal teas, water or glucose drinks in the first 6 months: These add infection risk and reduce breast milk intake.

Why the other options are wrong:
✘ Breast milk: It is the recommendation.
✘ Expressed breast milk: Acceptable.
✘ Donor breast milk where needed: Acceptable.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with a high stoma output should be advised to', '["Eat a very high-fibre diet", "Stop eating", "Drink only plain water in large amounts", "Limit plain water and use oral rehydration solution, with extra salt"]'::jsonb, 3, '✔ Limit plain water and use oral rehydration solution, with extra salt: Plain water can increase losses.

Why the other options are wrong:
✘ Drink only plain water in large amounts: Increases losses.
✘ Eat a very high-fibre diet: May worsen output.
✘ Stop eating: Harmful.'),
('GNS 315 · Emergency & Disaster Nursing', 'A casualty with a sucking chest wound should have it covered with', '["A tight airtight dressing without monitoring", "Nothing", "A vented (three-sided) or chest-seal dressing and be watched for tension pneumothorax", "Cotton wool pushed into the wound"]'::jsonb, 2, '✔ A vented (three-sided) or chest-seal dressing and be watched for tension pneumothorax: Get urgent help.

Why the other options are wrong:
✘ Nothing: Air keeps entering.
✘ A tight airtight dressing without monitoring: Risks tension pneumothorax.
✘ Cotton wool pushed into the wound: Harmful.'),
('GNS 315 · Emergency & Disaster Nursing', 'Signs of tension pneumothorax after chest trauma include', '["Severe breathlessness, absent breath sounds on one side, tracheal shift and shock", "Normal breathing", "High blood pressure only", "A small bruise only"]'::jsonb, 0, '✔ Severe breathlessness, absent breath sounds on one side, tracheal shift and shock: Needs immediate decompression.

Why the other options are wrong:
✘ Normal breathing: Not tension.
✘ A small bruise only: Not tension.
✘ High blood pressure only: Not typical.'),
('GNS 315 · Emergency & Disaster Nursing', 'A traumatic amputation of a limb is first managed by', '["Washing the stump in a river", "Leaving the bleeding to stop alone", "Controlling bleeding with direct pressure or a tourniquet, treating shock, and preserving the amputated part properly", "Putting the amputated part directly on ice"]'::jsonb, 2, '✔ Controlling bleeding with direct pressure or a tourniquet, treating shock, and preserving the amputated part properly: Call for urgent help.

Why the other options are wrong:
✘ Washing the stump in a river: Infection risk.
✘ Leaving the bleeding to stop alone: Fatal risk.
✘ Putting the amputated part directly on ice: Damages tissue.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a hot climate, a marathon runner who collapses with confusion and very hot skin needs', '["Rest in the sun", "Immediate cooling (e.g. cold water immersion or ice packs and fanning) and emergency help", "Wrapping in blankets", "A hot drink"]'::jsonb, 1, '✔ Immediate cooling (e.g. cold water immersion or ice packs and fanning) and emergency help: Heat stroke.

Why the other options are wrong:
✘ A hot drink: Worsens.
✘ Wrapping in blankets: Traps heat.
✘ Rest in the sun: Worsens.'),
('GNS 315 · Emergency & Disaster Nursing', 'Lightning strike victims who appear dead should', '["Receive CPR promptly, as many can be revived", "Be touched only after an hour", "Be left alone", "Be given water"]'::jsonb, 0, '✔ Receive CPR promptly, as many can be revived: Treat the apparently dead first in lightning injuries.

Why the other options are wrong:
✘ Be left alone: Many can survive.
✘ Be given water: Not the priority.
✘ Be touched only after an hour: Safe to touch immediately.'),
('GNS 315 · Emergency & Disaster Nursing', 'A dislocated joint in first aid should be', '["Massaged", "Used normally", "Pulled back into place by a bystander", "Supported in a comfortable position without trying to put it back, and the casualty taken to hospital"]'::jsonb, 3, '✔ Supported in a comfortable position without trying to put it back, and the casualty taken to hospital: Reduction is done by trained staff.

Why the other options are wrong:
✘ Pulled back into place by a bystander: Can damage nerves and vessels.
✘ Massaged: Harmful.
✘ Used normally: Harmful.'),
('GNS 312/321 · Child Health', 'A child who has had a febrile convulsion should be told to', '["Expect epilepsy always", "Never give fluids again", "Bring the child for assessment of the cause, and parents taught what to do in future fits", "Put spoons in the mouth during fits"]'::jsonb, 2, '✔ Bring the child for assessment of the cause, and parents taught what to do in future fits: Most children recover fully.

Why the other options are wrong:
✘ Never give fluids again: Not appropriate.
✘ Expect epilepsy always: Most do not develop epilepsy.
✘ Put spoons in the mouth during fits: Dangerous.'),
('GNS 312/321 · Child Health', 'Signs of severe pneumonia in an infant include', '["Normal feeding and breathing", "Mild runny nose only", "Single sneeze", "Chest indrawing, grunting, nasal flaring, cyanosis or inability to feed"]'::jsonb, 3, '✔ Chest indrawing, grunting, nasal flaring, cyanosis or inability to feed: Refer urgently.

Why the other options are wrong:
✘ Mild runny nose only: Not severe.
✘ Normal feeding and breathing: Not severe.
✘ Single sneeze: Not severe.'),
('GNS 124 · Microbiology & Infection Control', 'Hepatitis C differs from hepatitis B in that', '["There is no vaccine for hepatitis C, but it can now be cured with antiviral tablets", "Hepatitis C never causes liver disease", "Hepatitis C has a vaccine given at birth", "Hepatitis C is spread by food"]'::jsonb, 0, '✔ There is no vaccine for hepatitis C, but it can now be cured with antiviral tablets: Hepatitis B has a vaccine but is usually controlled, not cured.

Why the other options are wrong:
✘ Hepatitis C has a vaccine given at birth: Not true.
✘ Hepatitis C is spread by food: It is blood-borne.
✘ Hepatitis C never causes liver disease: It does.'),
('GNS 124 · Microbiology & Infection Control', 'The most common route of HIV transmission worldwide is', '["Sharing cups", "Unprotected sexual intercourse", "Mosquito bites", "Shaking hands"]'::jsonb, 1, '✔ Unprotected sexual intercourse: Condoms, PrEP and ART prevent it.

Why the other options are wrong:
✘ Mosquito bites: Not a route.
✘ Sharing cups: Not a route.
✘ Shaking hands: Not a route.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 12 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 12 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 12 (Dec 2026)'
 group by programme order by programme;

commit;
