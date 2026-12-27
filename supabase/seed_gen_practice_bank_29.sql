-- General Nursing Practice Bank 29: Midwifery (pregnancy physiology, APH, obstetric emergencies, malpresentation and obstructed labour, puerperium, HIV and diabetes in pregnancy, induction and caesarean), matched to the Midwifery Illustrated II lessons
-- (58 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   Midwifery · Antenatal Care: 9
--   Midwifery · Complications of Pregnancy: 7
--   Midwifery · Drugs in Midwifery: 6
--   Midwifery · Labour & Delivery: 8
--   Midwifery · Obstetric Emergencies: 10
--   Midwifery · Professional Practice: 2
--   Midwifery · Puerperium & Breastfeeding: 9
--   Midwifery · Reproductive Anatomy & Physiology: 7
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Midwifery · Reproductive Anatomy & Physiology', 'During which period of development are drugs, infections and radiation most likely to cause major birth defects?', '["The embryonic period, weeks 3–8", "The last 4 weeks of pregnancy", "Only during labour", "The first 2 weeks after fertilisation"]'::jsonb, 0, '✔ The embryonic period, weeks 3–8: All major organs form during this time, so damage causes structural abnormalities.

Why the other options are wrong:
✘ The last 4 weeks of pregnancy: Organs are already formed; later damage affects growth and function.
✘ The first 2 weeks after fertilisation: Damage at this stage usually causes loss of the pregnancy or none at all ("all or nothing").
✘ Only during labour: Birth defects arise during organ formation, not labour.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Which hormone maintains the corpus luteum in early pregnancy and is detected by pregnancy tests?', '["Human chorionic gonadotrophin (hCG)", "Oxytocin", "Prolactin", "Follicle-stimulating hormone"]'::jsonb, 0, '✔ Human chorionic gonadotrophin (hCG): hCG from the trophoblast keeps the corpus luteum producing progesterone until the placenta takes over.

Why the other options are wrong:
✘ Oxytocin: Oxytocin causes contractions and milk ejection.
✘ Prolactin: Prolactin stimulates milk production.
✘ Follicle-stimulating hormone: FSH stimulates follicle growth before pregnancy.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Which of the following is a positive sign of pregnancy?', '["Amenorrhoea", "Fetal heart sounds heard by the examiner", "Morning sickness", "Positive urine pregnancy test"]'::jsonb, 1, '✔ Fetal heart sounds heard by the examiner: Positive signs can only be caused by a fetus.

Why the other options are wrong:
✘ Amenorrhoea: A missed period is presumptive; it has many causes.
✘ Positive urine pregnancy test: A positive test is a probable sign; it can occur in molar pregnancy.
✘ Morning sickness: Nausea is a presumptive sign.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Why does haemoglobin fall in normal pregnancy?', '["Bone marrow stops working in pregnancy", "Plasma volume rises more than red cell mass, diluting the blood", "The baby takes all the iron in the first trimester", "Red cells are destroyed by the placenta"]'::jsonb, 1, '✔ Plasma volume rises more than red cell mass, diluting the blood: This physiological anaemia (haemodilution) lowers the haemoglobin concentration.

Why the other options are wrong:
✘ Red cells are destroyed by the placenta: The placenta does not destroy red cells.
✘ The baby takes all the iron in the first trimester: Iron demand is highest in late pregnancy.
✘ Bone marrow stops working in pregnancy: The bone marrow increases red cell production.'),
('Midwifery · Reproductive Anatomy & Physiology', 'A woman at 36 weeks feels faint and her BP falls when lying flat on her back. What should the midwife do?', '["Put her in Trendelenburg position on her back", "Give oral glucose and leave her flat", "Turn her onto her left side", "Raise her head on three pillows while she stays on her back"]'::jsonb, 2, '✔ Turn her onto her left side: The pregnant uterus compresses the inferior vena cava; left lateral position relieves it.

Why the other options are wrong:
✘ Raise her head on three pillows while she stays on her back: She is still supine, so compression continues.
✘ Give oral glucose and leave her flat: Hypoglycaemia is not the cause.
✘ Put her in Trendelenburg position on her back: Head-down on the back does not remove the compression.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Quickening, the first fetal movements felt by the mother, is usually felt at', '["30–32 weeks", "16–20 weeks", "38–40 weeks", "6–8 weeks"]'::jsonb, 1, '✔ 16–20 weeks: Women who have had a baby before often notice it earlier, around 16 weeks.

Why the other options are wrong:
✘ 6–8 weeks: The fetus is too small to be felt then.
✘ 30–32 weeks: Movements are normally felt well before this.
✘ 38–40 weeks: This is term.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Progesterone in pregnancy causes heartburn and constipation because it', '["Increases stomach acid production greatly", "Relaxes smooth muscle, including the gut and the lower oesophageal sphincter", "Causes bowel obstruction", "Stimulates the bowel to contract strongly"]'::jsonb, 1, '✔ Relaxes smooth muscle, including the gut and the lower oesophageal sphincter: Slow gut movement and a loose sphincter lead to constipation and reflux.

Why the other options are wrong:
✘ Increases stomach acid production greatly: The main mechanism is smooth muscle relaxation.
✘ Causes bowel obstruction: Progesterone does not cause obstruction.
✘ Stimulates the bowel to contract strongly: It does the opposite.'),
('Midwifery · Complications of Pregnancy', 'A woman at 34 weeks has painless, bright red vaginal bleeding and a soft, non-tender uterus. The most likely cause is', '["Placenta praevia", "Placental abruption", "Normal show", "Uterine rupture"]'::jsonb, 0, '✔ Placenta praevia: A low-lying placenta bleeds painlessly as the lower segment forms.

Why the other options are wrong:
✘ Placental abruption: Abruption usually causes pain and a hard, tender uterus.
✘ Uterine rupture: Rupture causes severe pain and shock, usually in labour.
✘ Normal show: A show is a small amount of blood-stained mucus.'),
('Midwifery · Complications of Pregnancy', 'A woman with pre-eclampsia develops severe abdominal pain, dark vaginal bleeding and a hard, tender uterus. The most likely diagnosis is', '["Placental abruption", "Vasa praevia", "Placenta praevia", "Cervical ectropion"]'::jsonb, 0, '✔ Placental abruption: Hypertension is a major risk factor; blood behind the placenta makes the uterus woody and painful.

Why the other options are wrong:
✘ Placenta praevia: Praevia is painless with a soft uterus.
✘ Vasa praevia: Vasa praevia causes bleeding at membrane rupture with fetal distress.
✘ Cervical ectropion: An ectropion causes light spotting, not pain or shock.'),
('Midwifery · Complications of Pregnancy', 'Why must a vaginal examination not be done in a woman with APH until a scan has excluded placenta praevia?', '["It is too painful for the mother", "It will cause premature rupture of membranes every time", "The examining finger may disturb the placenta and cause massive bleeding", "It spreads infection to the baby''s lungs"]'::jsonb, 2, '✔ The examining finger may disturb the placenta and cause massive bleeding: A placenta over the cervix can tear with a vaginal examination.

Why the other options are wrong:
✘ It will cause premature rupture of membranes every time: The main risk is haemorrhage.
✘ It spreads infection to the baby''s lungs: This is not the main reason.
✘ It is too painful for the mother: Pain is not the reason it is forbidden.'),
('Midwifery · Complications of Pregnancy', 'In placental abruption, the mother''s shock may be worse than the visible blood loss because', '["Abruption never causes bleeding", "Blood can be concealed behind the placenta", "Shock is caused only by pain", "The baby is bleeding instead of the mother"]'::jsonb, 1, '✔ Blood can be concealed behind the placenta: In concealed abruption much of the blood stays inside the uterus.

Why the other options are wrong:
✘ The baby is bleeding instead of the mother: The bleeding is maternal.
✘ Abruption never causes bleeding: It causes revealed, concealed or mixed bleeding.
✘ Shock is caused only by pain: Hypovolaemia is the main cause of shock.'),
('Midwifery · Complications of Pregnancy', 'Which complication should the midwife watch for in a woman with severe placental abruption?', '["Hypertension resolving permanently", "Hyperthyroidism", "Polyhydramnios", "Disseminated intravascular coagulation (DIC)"]'::jsonb, 3, '✔ Disseminated intravascular coagulation (DIC): Placental tissue releases thromboplastin, using up clotting factors.

Why the other options are wrong:
✘ Hyperthyroidism: This is not linked with abruption.
✘ Hypertension resolving permanently: Abruption does not cure hypertension.
✘ Polyhydramnios: Polyhydramnios is a risk factor, not a complication.'),
('Midwifery · Complications of Pregnancy', 'Which is a risk factor for placenta praevia?', '["First pregnancy at age 20", "Being underweight", "A previous caesarean section", "Small baby"]'::jsonb, 2, '✔ A previous caesarean section: A uterine scar makes low implantation more likely.

Why the other options are wrong:
✘ First pregnancy at age 20: Young first-time mothers are lower risk.
✘ Small baby: Fetal size does not cause praevia.
✘ Being underweight: This is not a recognised risk factor.'),
('Midwifery · Complications of Pregnancy', 'What is given to a Rhesus-negative woman with antepartum haemorrhage?', '["Oxytocin to stop the bleeding", "Iron injection only", "Anti-D immunoglobulin", "Vitamin K"]'::jsonb, 2, '✔ Anti-D immunoglobulin: Bleeding can allow fetal Rh-positive cells into her blood, so anti-D prevents sensitisation.

Why the other options are wrong:
✘ Vitamin K: Vitamin K is given to the newborn.
✘ Iron injection only: Iron does not prevent Rh sensitisation.
✘ Oxytocin to stop the bleeding: Oxytocin is not given before the baby is born to stop APH.'),
('Midwifery · Obstetric Emergencies', 'After the membranes rupture, the midwife sees the umbilical cord at the vulva and the fetal heart slows. What is the first action?', '["Call for help and relieve pressure on the cord with knee-chest position or by pushing up the presenting part", "Wait for the next contraction before acting", "Encourage the woman to walk around", "Push the cord back into the uterus"]'::jsonb, 0, '✔ Call for help and relieve pressure on the cord with knee-chest position or by pushing up the presenting part: Pressure on the cord stops blood flow to the baby, so it must be relieved while delivery is arranged.

Why the other options are wrong:
✘ Push the cord back into the uterus: Handling causes the cord vessels to spasm; it is not replaced.
✘ Encourage the woman to walk around: Walking increases pressure on the cord.
✘ Wait for the next contraction before acting: Delay can cause death or brain damage.'),
('Midwifery · Obstetric Emergencies', 'How can the bladder be used to help in cord prolapse while waiting for caesarean section?', '["Insert a catheter to measure urine output only", "Fill it with about 500 ml of saline through a catheter to lift the presenting part", "Bladder management does not matter", "Empty it completely to make space for the cord"]'::jsonb, 1, '✔ Fill it with about 500 ml of saline through a catheter to lift the presenting part: A full bladder pushes the head up off the cord.

Why the other options are wrong:
✘ Empty it completely to make space for the cord: An empty bladder does not lift the head.
✘ Insert a catheter to measure urine output only: The aim is to lift the presenting part.
✘ Bladder management does not matter: Bladder filling is a recognised method.'),
('Midwifery · Obstetric Emergencies', 'Which presentation carries the highest risk of cord prolapse?', '["Footling breech", "Vertex with a well-engaged head", "Frank breech with the buttocks engaged", "Occipito-anterior position"]'::jsonb, 0, '✔ Footling breech: The small feet do not fill the pelvis, leaving room for the cord to slip down.

Why the other options are wrong:
✘ Vertex with a well-engaged head: An engaged head fills the pelvis.
✘ Occipito-anterior position: This is the normal position.
✘ Frank breech with the buttocks engaged: Buttocks fill the pelvis better than feet.'),
('Midwifery · Obstetric Emergencies', 'The "turtle sign" during the second stage of labour suggests', '["Uterine inversion", "Shoulder dystocia", "Normal restitution", "Cord prolapse"]'::jsonb, 1, '✔ Shoulder dystocia: The head delivers and then retracts against the perineum because the shoulders are stuck.

Why the other options are wrong:
✘ Cord prolapse: Cord prolapse is seen or felt as the cord.
✘ Normal restitution: Restitution is a normal turn of the head after birth.
✘ Uterine inversion: Inversion happens in the third stage.'),
('Midwifery · Obstetric Emergencies', 'What is the first manoeuvre for shoulder dystocia after calling for help?', '["Strong pulling on the baby''s head", "McRoberts manoeuvre, flexing and abducting the mother''s legs onto her abdomen", "Fundal pressure", "Pushing the head back for caesarean section first"]'::jsonb, 1, '✔ McRoberts manoeuvre, flexing and abducting the mother''s legs onto her abdomen: This flattens the sacrum and frees many impacted shoulders.

Why the other options are wrong:
✘ Fundal pressure: Fundal pressure worsens the impaction and can rupture the uterus.
✘ Strong pulling on the baby''s head: This causes brachial plexus injury.
✘ Pushing the head back for caesarean section first: The Zavanelli manoeuvre is a last resort.'),
('Midwifery · Obstetric Emergencies', 'Where is suprapubic pressure applied in shoulder dystocia?', '["Just above the pubic bone, behind the baby''s anterior shoulder", "On the mother''s lower back", "On the baby''s head", "On the top of the fundus"]'::jsonb, 0, '✔ Just above the pubic bone, behind the baby''s anterior shoulder: This pushes the anterior shoulder under the pubic bone.

Why the other options are wrong:
✘ On the top of the fundus: Fundal pressure is dangerous.
✘ On the mother''s lower back: This does not move the shoulder.
✘ On the baby''s head: Pressure on the head does not free the shoulder.'),
('Midwifery · Obstetric Emergencies', 'A baby born after shoulder dystocia cannot move one arm, which lies limp and turned inwards. This is most likely', '["Cerebral palsy", "Erb''s palsy (brachial plexus injury)", "Normal newborn behaviour", "Fractured skull"]'::jsonb, 1, '✔ Erb''s palsy (brachial plexus injury): Traction on the neck damages the C5–C6 nerve roots ("waiter''s tip" position).

Why the other options are wrong:
✘ Fractured skull: Skull fracture does not cause this arm posture.
✘ Normal newborn behaviour: A limp arm is not normal.
✘ Cerebral palsy: Cerebral palsy shows later and is not caused this way.'),
('Midwifery · Obstetric Emergencies', 'A woman with a previous caesarean section in labour suddenly has severe abdominal pain, contractions stop and fetal parts are easily felt. What is suspected?', '["Uterine rupture", "Placenta praevia", "Urinary tract infection", "Normal progress in labour"]'::jsonb, 0, '✔ Uterine rupture: Scar rupture lets the baby move into the abdomen; this is an emergency needing laparotomy.

Why the other options are wrong:
✘ Normal progress in labour: Contractions do not stop in normal labour.
✘ Placenta praevia: Praevia is painless bleeding before labour.
✘ Urinary tract infection: A UTI does not cause these signs.'),
('Midwifery · Obstetric Emergencies', 'Sudden breathlessness, cyanosis, collapse and bleeding during labour suggest', '["Hyperemesis gravidarum", "Pre-eclampsia", "Amniotic fluid embolism", "Normal transition in labour"]'::jsonb, 2, '✔ Amniotic fluid embolism: Amniotic fluid enters the mother''s circulation, causing cardiorespiratory collapse and DIC.

Why the other options are wrong:
✘ Pre-eclampsia: Pre-eclampsia develops over time with high BP and proteinuria.
✘ Hyperemesis gravidarum: Hyperemesis is severe vomiting in early pregnancy.
✘ Normal transition in labour: Collapse is never normal.'),
('Midwifery · Obstetric Emergencies', 'In acute uterine inversion with the placenta still attached, the midwife should', '["Call for help, treat shock and replace the uterus quickly without removing the placenta first", "Give oxytocin before replacing the uterus", "Wait an hour to see if it returns by itself", "Pull the placenta off at once"]'::jsonb, 0, '✔ Call for help, treat shock and replace the uterus quickly without removing the placenta first: Removing the placenta first increases bleeding; quick replacement prevents the cervix tightening.

Why the other options are wrong:
✘ Pull the placenta off at once: This causes massive haemorrhage.
✘ Give oxytocin before replacing the uterus: Oxytocin makes replacement harder; it is given after.
✘ Wait an hour to see if it returns by itself: Delay worsens shock.'),
('Midwifery · Labour & Delivery', 'Which presentation cannot usually deliver vaginally in a normal-sized baby?', '["Frank breech in a woman with an adequate pelvis", "Brow presentation", "Vertex presentation", "Face presentation with the chin anterior"]'::jsonb, 1, '✔ Brow presentation: The mentovertical diameter of about 13.5 cm is too big for the pelvis.

Why the other options are wrong:
✘ Vertex presentation: Vertex is the normal presentation.
✘ Face presentation with the chin anterior: Mento-anterior face presentation can deliver vaginally.
✘ Frank breech in a woman with an adequate pelvis: This may deliver vaginally with skilled care.'),
('Midwifery · Labour & Delivery', '"Lie" in obstetrics describes', '["How far the head has descended", "The part of the fetus over the pelvic brim", "The relationship of the long axis of the fetus to the long axis of the mother", "The position of the occiput in relation to the pelvis"]'::jsonb, 2, '✔ The relationship of the long axis of the fetus to the long axis of the mother: Lie can be longitudinal, transverse or oblique.

Why the other options are wrong:
✘ The part of the fetus over the pelvic brim: That is presentation.
✘ The position of the occiput in relation to the pelvis: That is position.
✘ How far the head has descended: That is station or engagement.'),
('Midwifery · Labour & Delivery', 'When is external cephalic version (ECV) usually offered for breech presentation?', '["At 20 weeks", "After the baby''s head has delivered", "During the second stage of labour", "At about 36–37 weeks"]'::jsonb, 3, '✔ At about 36–37 weeks: Earlier the baby may turn by itself; later there is less room to turn it.

Why the other options are wrong:
✘ At 20 weeks: Many breech babies turn spontaneously after this.
✘ During the second stage of labour: ECV is not done in labour.
✘ After the baby''s head has delivered: This makes no sense for a breech.'),
('Midwifery · Labour & Delivery', 'During a vaginal breech birth, what is the general principle?', '["Perform the delivery with the woman standing on one leg", "Push the fundus hard throughout", "\"Hands off the breech\", letting the baby deliver by itself as far as possible", "Pull firmly on the legs to speed delivery"]'::jsonb, 2, '✔ "Hands off the breech", letting the baby deliver by itself as far as possible: Pulling can cause the arms to extend and the head to become trapped.

Why the other options are wrong:
✘ Pull firmly on the legs to speed delivery: Traction causes arm extension and head entrapment.
✘ Push the fundus hard throughout: Fundal pressure is not the principle.
✘ Perform the delivery with the woman standing on one leg: This is not a recognised position.'),
('Midwifery · Labour & Delivery', 'Which sign suggests obstructed labour?', '["Regular contractions with steady cervical dilatation", "A head that is 1/5 palpable abdominally with full dilatation", "Bandl''s ring with a long labour and no descent of the head", "Clear liquor with a normal fetal heart"]'::jsonb, 2, '✔ Bandl''s ring with a long labour and no descent of the head: A visible ring between the upper and lower segments warns of impending rupture.

Why the other options are wrong:
✘ Regular contractions with steady cervical dilatation: This is normal progress.
✘ A head that is 1/5 palpable abdominally with full dilatation: This shows good descent.
✘ Clear liquor with a normal fetal heart: These are reassuring.'),
('Midwifery · Labour & Delivery', 'The main cause of vesicovaginal fistula (VVF) in low-resource settings is', '["Normal short labour", "Caesarean section done on time", "Prolonged obstructed labour", "Breastfeeding"]'::jsonb, 2, '✔ Prolonged obstructed labour: The fetal head presses the bladder against the pubic bone, causing tissue death.

Why the other options are wrong:
✘ Caesarean section done on time: Timely caesarean prevents fistula.
✘ Normal short labour: A short normal labour does not cause fistula.
✘ Breastfeeding: Breastfeeding has no link with fistula.'),
('Midwifery · Labour & Delivery', 'What is the main symptom of vesicovaginal fistula?', '["Painful bowel movements only", "Heavy menstrual bleeding", "Constant leaking of urine through the vagina", "Breast discharge"]'::jsonb, 2, '✔ Constant leaking of urine through the vagina: Urine passes through the hole between bladder and vagina.

Why the other options are wrong:
✘ Painful bowel movements only: This is not VVF.
✘ Heavy menstrual bleeding: VVF does not cause heavy periods.
✘ Breast discharge: This is unrelated.'),
('Midwifery · Labour & Delivery', 'How can VVF be prevented after a prolonged obstructed labour?', '["Remove the catheter immediately after birth", "Restrict all fluids", "Continuous bladder catheterisation for about 2 weeks", "Insist on squatting exercises at once"]'::jsonb, 2, '✔ Continuous bladder catheterisation for about 2 weeks: Keeping the bladder empty lets damaged tissue heal and may prevent a fistula.

Why the other options are wrong:
✘ Restrict all fluids: Fluid restriction concentrates urine and does not help healing.
✘ Insist on squatting exercises at once: This does not prevent fistula.
✘ Remove the catheter immediately after birth: Early removal loses the protective effect.'),
('Midwifery · Puerperium & Breastfeeding', 'How long is the puerperium?', '["3 months", "24 hours", "6 weeks (42 days) after the birth", "1 year"]'::jsonb, 2, '✔ 6 weeks (42 days) after the birth: In this time the reproductive organs return to their non-pregnant state.

Why the other options are wrong:
✘ 24 hours: 24 hours is the period of primary PPH.
✘ 3 months: The puerperium is defined as 6 weeks.
✘ 1 year: One year is far beyond the puerperium.'),
('Midwifery · Puerperium & Breastfeeding', 'Lochia serosa is usually seen', '["About days 4–10 and is pink-brown in colour", "Only after a caesarean section", "Days 1–3 and is bright red", "From week 2 to 6 and is yellow-white"]'::jsonb, 0, '✔ About days 4–10 and is pink-brown in colour: Lochia changes from rubra to serosa to alba.

Why the other options are wrong:
✘ Days 1–3 and is bright red: That is lochia rubra.
✘ From week 2 to 6 and is yellow-white: That is lochia alba.
✘ Only after a caesarean section: Lochia occurs after every birth.'),
('Midwifery · Puerperium & Breastfeeding', 'Normally the uterus involutes at about', '["5 cm per day", "1 cm (one finger-breadth) per day", "It stays the same size for 6 weeks", "1 cm per week"]'::jsonb, 1, '✔ 1 cm (one finger-breadth) per day: It is usually no longer felt abdominally by about day 10–14.

Why the other options are wrong:
✘ 5 cm per day: This is far too fast.
✘ It stays the same size for 6 weeks: The uterus shrinks steadily.
✘ 1 cm per week: This is too slow and suggests subinvolution.'),
('Midwifery · Puerperium & Breastfeeding', 'Which sign suggests puerperal sepsis?', '["Breast fullness on day 3", "Pink-brown lochia on day 6", "A uterus at the umbilicus on day 1", "Fever with offensive lochia and a tender, poorly involuted uterus"]'::jsonb, 3, '✔ Fever with offensive lochia and a tender, poorly involuted uterus: These point to endometritis or retained products.

Why the other options are wrong:
✘ Pink-brown lochia on day 6: This is normal lochia serosa.
✘ A uterus at the umbilicus on day 1: This is normal immediately after birth.
✘ Breast fullness on day 3: This is normal milk coming in.'),
('Midwifery · Puerperium & Breastfeeding', 'What is the treatment priority for a woman with suspected puerperal sepsis and low BP?', '["Encourage more breastfeeding only", "Oral antibiotics after a week of observation", "Wait for the culture result before treatment", "IV broad-spectrum antibiotics within 1 hour with IV fluids and blood cultures"]'::jsonb, 3, '✔ IV broad-spectrum antibiotics within 1 hour with IV fluids and blood cultures: Sepsis is a medical emergency; early antibiotics save lives.

Why the other options are wrong:
✘ Oral antibiotics after a week of observation: Delay increases mortality.
✘ Wait for the culture result before treatment: Treatment should not wait for results.
✘ Encourage more breastfeeding only: This does not treat sepsis.'),
('Midwifery · Puerperium & Breastfeeding', 'A risk factor for puerperal sepsis is', '["A normal haemoglobin", "Short labour with intact membranes", "Exclusive breastfeeding", "Prolonged rupture of membranes with many vaginal examinations"]'::jsonb, 3, '✔ Prolonged rupture of membranes with many vaginal examinations: These let organisms ascend into the uterus.

Why the other options are wrong:
✘ Short labour with intact membranes: This lowers the risk.
✘ Exclusive breastfeeding: Breastfeeding does not cause sepsis.
✘ A normal haemoglobin: Anaemia, not a normal Hb, is a risk.'),
('Midwifery · Puerperium & Breastfeeding', 'In BUBBLE-HE postnatal assessment, what does "H" stand for?', '["Homans'' sign, checking the legs for deep vein thrombosis", "Hair loss", "Heart murmur in the baby", "Height of the mother"]'::jsonb, 0, '✔ Homans'' sign, checking the legs for deep vein thrombosis: Calf pain, swelling and warmth may indicate DVT.

Why the other options are wrong:
✘ Hair loss: This is not part of BUBBLE-HE.
✘ Heart murmur in the baby: BUBBLE-HE assesses the mother.
✘ Height of the mother: Height is not reassessed.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother on day 4 is tearful and anxious but still cares for her baby. Symptoms settle within a few days. This is most likely', '["Puerperal psychosis", "Schizophrenia", "Baby blues", "Postnatal depression"]'::jsonb, 2, '✔ Baby blues: Baby blues affect most mothers around days 3–5 and settle within 2 weeks with support.

Why the other options are wrong:
✘ Puerperal psychosis: Psychosis includes hallucinations, confusion and risk.
✘ Postnatal depression: PND lasts longer and is more severe.
✘ Schizophrenia: There are no psychotic features.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother on day 7 is confused, hears voices and says her baby is evil. What is the priority?', '["Leave her alone with the baby to bond", "Send her home and review in 6 weeks", "Treat it as a psychiatric emergency, keeping mother and baby safe and arranging urgent psychiatric review", "Reassure her that it is baby blues"]'::jsonb, 2, '✔ Treat it as a psychiatric emergency, keeping mother and baby safe and arranging urgent psychiatric review: Puerperal psychosis carries a risk of suicide and harm to the baby.

Why the other options are wrong:
✘ Reassure her that it is baby blues: This is not baby blues.
✘ Send her home and review in 6 weeks: Delay can be fatal.
✘ Leave her alone with the baby to bond: The baby may be at risk.'),
('Midwifery · Antenatal Care', 'What is the main factor that determines the risk of HIV transmission from mother to baby?', '["The mother''s age", "The colour of the liquor", "The mother''s viral load", "The baby''s weight"]'::jsonb, 2, '✔ The mother''s viral load: A high viral load greatly increases the risk; effective ART reduces it to below 2%.

Why the other options are wrong:
✘ The baby''s weight: Birth weight is not the main factor.
✘ The mother''s age: Age is not the main factor.
✘ The colour of the liquor: Liquor colour is unrelated.'),
('Midwifery · Antenatal Care', 'When should a pregnant woman newly diagnosed with HIV start antiretroviral therapy?', '["Only after delivery", "Only during labour", "Immediately, and continue for life", "Only if the CD4 count is below 200"]'::jsonb, 2, '✔ Immediately, and continue for life: Current guidelines recommend lifelong ART for all, regardless of CD4 count.

Why the other options are wrong:
✘ Only after delivery: This misses the chance to prevent transmission in pregnancy and birth.
✘ Only if the CD4 count is below 200: Treatment is no longer based on CD4 count.
✘ Only during labour: Starting this late is far less effective.'),
('Midwifery · Antenatal Care', 'Which labour practice increases the risk of HIV transmission to the baby?', '["Avoiding episiotomy", "Keeping the membranes intact as long as possible", "Giving the mother ART", "Artificial rupture of membranes early in labour"]'::jsonb, 3, '✔ Artificial rupture of membranes early in labour: Prolonged rupture of membranes exposes the baby to the virus longer.

Why the other options are wrong:
✘ Keeping the membranes intact as long as possible: This lowers risk.
✘ Giving the mother ART: ART reduces transmission.
✘ Avoiding episiotomy: Avoiding it lowers risk.'),
('Midwifery · Antenatal Care', 'Which feeding advice is correct for an HIV-positive mother taking ART, according to WHO guidance?', '["Never breastfeed under any circumstance", "Breastfeed only when the baby has diarrhoea", "Mixed feeding with water and porridge from birth", "Exclusive breastfeeding for 6 months, avoiding mixed feeding"]'::jsonb, 3, '✔ Exclusive breastfeeding for 6 months, avoiding mixed feeding: Mixed feeding damages the baby''s gut lining and increases transmission.

Why the other options are wrong:
✘ Mixed feeding with water and porridge from birth: Mixed feeding raises the risk.
✘ Never breastfeed under any circumstance: Where safe replacement feeding is not available, breastfeeding on ART is recommended.
✘ Breastfeed only when the baby has diarrhoea: Feeding is not based on illness.'),
('Midwifery · Antenatal Care', 'When is early infant diagnosis of HIV usually done in an exposed baby?', '["By antibody test at birth", "Only at 5 years", "It is never needed if the mother took ART", "By DNA PCR at about 6 weeks"]'::jsonb, 3, '✔ By DNA PCR at about 6 weeks: Antibody tests are unreliable because maternal antibodies remain until about 18 months.

Why the other options are wrong:
✘ By antibody test at birth: Maternal antibodies make this positive in all exposed babies.
✘ Only at 5 years: This is far too late.
✘ It is never needed if the mother took ART: Testing is still required.'),
('Midwifery · Antenatal Care', 'When is screening for gestational diabetes with an oral glucose tolerance test usually done?', '["At 24–28 weeks", "At 40 weeks", "At 6 weeks", "Only after delivery"]'::jsonb, 0, '✔ At 24–28 weeks: Insulin resistance increases in the second half of pregnancy.

Why the other options are wrong:
✘ At 6 weeks: It is too early for most cases.
✘ At 40 weeks: This is too late to change outcomes.
✘ Only after delivery: Diagnosis after birth misses the pregnancy risks.'),
('Midwifery · Antenatal Care', 'Which is a risk factor for gestational diabetes?', '["A previous baby weighing more than 4 kg", "Being underweight", "Having had a small baby before", "First pregnancy at 18 years"]'::jsonb, 0, '✔ A previous baby weighing more than 4 kg: Macrosomia in a past pregnancy suggests previous undiagnosed GDM.

Why the other options are wrong:
✘ Being underweight: Obesity, not underweight, is a risk factor.
✘ First pregnancy at 18 years: Young age is lower risk.
✘ Having had a small baby before: Small babies are not a GDM risk factor.'),
('Midwifery · Antenatal Care', 'A baby of a mother with diabetes is at risk of low blood sugar after birth because', '["The baby''s own insulin production is high after exposure to high maternal glucose", "Hypoglycaemia is caused by the placenta after birth", "Breast milk contains no sugar", "The baby cannot make insulin"]'::jsonb, 0, '✔ The baby''s own insulin production is high after exposure to high maternal glucose: When the cord is cut, the glucose supply stops but the high insulin continues.

Why the other options are wrong:
✘ The baby cannot make insulin: The baby makes too much, not too little.
✘ Breast milk contains no sugar: Breast milk contains lactose.
✘ Hypoglycaemia is caused by the placenta after birth: The placenta has been delivered.'),
('Midwifery · Antenatal Care', 'Which is a complication of diabetes in pregnancy for the baby?', '["Better lung maturity", "Low birth weight in every case", "Macrosomia leading to shoulder dystocia", "Post-term pregnancy is prevented"]'::jsonb, 2, '✔ Macrosomia leading to shoulder dystocia: High glucose makes the baby grow large, especially the shoulders.

Why the other options are wrong:
✘ Low birth weight in every case: Babies are more often large.
✘ Post-term pregnancy is prevented: Diabetes does not prevent post-term pregnancy.
✘ Better lung maturity: Lung maturity is often delayed.'),
('Midwifery · Drugs in Midwifery', 'Which Bishop score means the cervix is favourable for induction of labour?', '["Exactly 13", "4", "8 or more", "0–2"]'::jsonb, 2, '✔ 8 or more: A score of 8 or more predicts that induction is likely to succeed.

Why the other options are wrong:
✘ 0–2: A very low score means the cervix is unripe.
✘ 4: This is unfavourable and needs ripening.
✘ Exactly 13: The maximum score is 13, but 8 or more is favourable.'),
('Midwifery · Drugs in Midwifery', 'Which is a contraindication to induction of labour?', '["Pre-eclampsia at term", "Prelabour rupture of membranes at term", "Post-term pregnancy at 41 weeks", "Placenta praevia"]'::jsonb, 3, '✔ Placenta praevia: Labour would cause massive bleeding; caesarean section is needed.

Why the other options are wrong:
✘ Post-term pregnancy at 41 weeks: This is a common indication.
✘ Pre-eclampsia at term: This is an indication.
✘ Prelabour rupture of membranes at term: This is an indication.'),
('Midwifery · Drugs in Midwifery', 'During an oxytocin infusion, the woman has 6 contractions in 10 minutes and the fetal heart rate drops. What is the first action?', '["Encourage her to push", "Increase the oxytocin rate", "Stop the oxytocin infusion", "Give a second dose of misoprostol"]'::jsonb, 2, '✔ Stop the oxytocin infusion: Hyperstimulation reduces blood flow to the baby; stopping the drug is the first step.

Why the other options are wrong:
✘ Increase the oxytocin rate: This worsens hyperstimulation.
✘ Encourage her to push: Pushing is not appropriate before full dilatation.
✘ Give a second dose of misoprostol: More uterotonic worsens the problem.'),
('Midwifery · Drugs in Midwifery', 'What contraction pattern is the aim when an oxytocin infusion is used in labour?', '["3–4 contractions in 10 minutes, each lasting 40–60 seconds", "8 contractions in 10 minutes", "One continuous contraction", "1 contraction every 30 minutes"]'::jsonb, 0, '✔ 3–4 contractions in 10 minutes, each lasting 40–60 seconds: This gives good progress without hyperstimulation.

Why the other options are wrong:
✘ 8 contractions in 10 minutes: This is hyperstimulation.
✘ 1 contraction every 30 minutes: This is too weak.
✘ One continuous contraction: A tetanic contraction is dangerous.'),
('Midwifery · Drugs in Midwifery', 'Which drug is given before caesarean section to reduce the danger of acid aspiration?', '["Oxytocin", "Vitamin K", "An antacid or acid-reducing drug such as omeprazole or sodium citrate", "Magnesium sulphate"]'::jsonb, 2, '✔ An antacid or acid-reducing drug such as omeprazole or sodium citrate: These raise the pH of the stomach contents, reducing the risk of Mendelson''s syndrome.

Why the other options are wrong:
✘ Oxytocin: Oxytocin is given after delivery of the baby.
✘ Vitamin K: Vitamin K is for the newborn.
✘ Magnesium sulphate: Magnesium sulphate is for eclampsia.'),
('Midwifery · Drugs in Midwifery', 'When is the prophylactic antibiotic given for caesarean section?', '["Only to the baby", "Before the skin incision", "One week after surgery", "Only if the wound becomes infected"]'::jsonb, 1, '✔ Before the skin incision: Giving it before incision gives better protection against wound and uterine infection.

Why the other options are wrong:
✘ Only if the wound becomes infected: This is treatment, not prophylaxis.
✘ One week after surgery: This is too late.
✘ Only to the baby: The mother needs prophylaxis.'),
('Midwifery · Professional Practice', 'What is important for a woman after caesarean section to prevent deep vein thrombosis?', '["Early mobilisation and thromboprophylaxis as prescribed", "Tight bandages on the abdomen only", "Strict bed rest for 5 days", "Restricting fluids"]'::jsonb, 0, '✔ Early mobilisation and thromboprophylaxis as prescribed: Pregnancy and surgery both raise clotting risk.

Why the other options are wrong:
✘ Strict bed rest for 5 days: Bed rest increases clot risk.
✘ Restricting fluids: Dehydration increases clot risk.
✘ Tight bandages on the abdomen only: This does not prevent DVT.'),
('Midwifery · Professional Practice', 'Which advice is given to a woman going home after caesarean section?', '["Do not breastfeed for 6 weeks", "No family planning is needed after caesarean", "Return to heavy farm work the next day", "Avoid heavy lifting for about 6 weeks and report fever, wound discharge or heavy bleeding"]'::jsonb, 3, '✔ Avoid heavy lifting for about 6 weeks and report fever, wound discharge or heavy bleeding: These protect the wound and pick up complications early.

Why the other options are wrong:
✘ Return to heavy farm work the next day: This risks wound breakdown.
✘ Do not breastfeed for 6 weeks: Breastfeeding is encouraged.
✘ No family planning is needed after caesarean: Spacing pregnancies is especially important after caesarean.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 29 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 29 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 29 (Dec 2026)'
 group by programme order by programme;

commit;
