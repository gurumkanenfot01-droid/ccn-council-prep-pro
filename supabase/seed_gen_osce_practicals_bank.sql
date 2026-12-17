-- General Nursing practice bank + OSCE practicals: microbiology, nutrition, med-surg systems, community health, foundation, mental health, pharmacology, emergencies, management, research, child health and midwifery OSCE stations
-- (555 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 11
--   GNS 111–221 · Foundation of Nursing: 33
--   GNS 112/227 · Nutrition & Dietetics: 34
--   GNS 122–320 · Medical-Surgical Nursing: 182
--   GNS 123–313 · Primary Health Care & Community Health: 33
--   GNS 124 · Microbiology & Infection Control: 36
--   GNS 125–223 · Pharmacology: 25
--   GNS 312/321 · Child Health: 11
--   GNS 314 · Mental Health Nursing: 23
--   GNS 315 · Emergency & Disaster Nursing: 21
--   GST 110–321 · General Studies: 46
--   GST 310 · Management, Ethics & Professional Practice: 16
--   Midwifery · Care of the Newborn: 18
--   Midwifery · Complications of Pregnancy: 6
--   Midwifery · Drugs in Midwifery: 6
--   Midwifery · Family Planning & Reproductive Health: 21
--   Midwifery · Labour & Delivery: 13
--   Midwifery · Obstetric Emergencies: 9
--   Midwifery · Puerperium & Breastfeeding: 11
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Midwifery · Labour & Delivery', 'In a face presentation, the denominator is the', '["Mentum", "Occiput", "Sacrum", "Sinciput"]'::jsonb, 0, '✔ Mentum: The chin (mentum) is the reference point used to name the position, e.g. left mento-anterior.

Why the other options are wrong:
✘ Occiput: The occiput is the denominator in a well-flexed vertex presentation, not a face.
✘ Sinciput: The sinciput (brow) leads in a brow presentation; it is not the denominator for a face.
✘ Sacrum: The sacrum is the denominator in a breech presentation.'),
('Midwifery · Labour & Delivery', 'The engaging diameter of a face presentation is the', '["Submento-bregmatic, 9.5 cm", "Suboccipito-bregmatic, 9.5 cm", "Mento-vertical, 13.5 cm", "Occipito-frontal, 11.5 cm"]'::jsonb, 0, '✔ Submento-bregmatic, 9.5 cm: With full extension, the diameter from below the chin to the bregma enters the brim, together with the bi-temporal 8.2 cm.

Why the other options are wrong:
✘ Suboccipito-bregmatic, 9.5 cm: This is the engaging diameter of a well-flexed vertex, not a face.
✘ Mento-vertical, 13.5 cm: This is the brow presentation diameter, too large for a normal pelvis.
✘ Occipito-frontal, 11.5 cm: This engages in a deflexed (military) vertex, as in many occipito-posterior positions.'),
('Midwifery · Labour & Delivery', 'During the mechanism of a mento-anterior face presentation, the head is born by', '["Extension", "Flexion", "Restitution", "Lateral flexion"]'::jsonb, 1, '✔ Flexion: The chin escapes under the symphysis, then the sinciput, vertex and occiput sweep the perineum as the head flexes.

Why the other options are wrong:
✘ Extension: Extension is how a flexed vertex is born; the face is already fully extended.
✘ Lateral flexion: Lateral flexion delivers the shoulders and body, not the head.
✘ Restitution: Restitution is the untwisting of the neck after the head is born.'),
('Midwifery · Labour & Delivery', 'In a face presentation, internal rotation brings the chin', '["Nowhere, because a face does not rotate", "Forward one-eighth of a circle to lie under the symphysis pubis", "Three-eighths of a circle to the right", "Backward into the hollow of the sacrum"]'::jsonb, 1, '✔ Forward one-eighth of a circle to lie under the symphysis pubis: The chin meets the pelvic floor first and rotates forward, which allows the head to be born by flexion.

Why the other options are wrong:
✘ Backward into the hollow of the sacrum: A chin that turns backward (persistent mento-posterior) cannot deliver vaginally.
✘ Three-eighths of a circle to the right: A long rotation of three-eighths applies to an occipito-posterior vertex, not an LMA face.
✘ Nowhere, because a face does not rotate: The face does undergo internal rotation as part of its mechanism.'),
('Midwifery · Labour & Delivery', 'A persistent mento-posterior face presentation is managed by', '["Fundal pressure", "Waiting for spontaneous delivery", "Caesarean section", "Vacuum extraction"]'::jsonb, 2, '✔ Caesarean section: The extended head and neck cannot extend further around the symphysis, so vaginal birth is impossible.

Why the other options are wrong:
✘ Vacuum extraction: Ventouse is contraindicated in a face presentation because the cup cannot be applied to the face.
✘ Waiting for spontaneous delivery: Spontaneous delivery cannot occur, and waiting leads to obstructed labour.
✘ Fundal pressure: Fundal pressure is dangerous and cannot overcome the mechanical problem.'),
('Midwifery · Labour & Delivery', 'On vaginal examination, which finding helps distinguish a face from a breech presentation?', '["Absence of fontanelles", "The mouth and malar bones form a triangle and gums may be felt", "Ruptured membranes", "A soft presenting part"]'::jsonb, 1, '✔ The mouth and malar bones form a triangle and gums may be felt: In a breech, the anus and ischial tuberosities lie in a straight line, and meconium may be on the glove.

Why the other options are wrong:
✘ A soft presenting part: Both a face (oedematous) and a breech can feel soft, so this does not distinguish them.
✘ Absence of fontanelles: Fontanelles are not felt in either presentation, so this does not help.
✘ Ruptured membranes: Membranes may be intact or ruptured in either presentation.'),
('Midwifery · Labour & Delivery', 'The feature of an occiput (vertex) presentation normally felt during vaginal examination is the', '["Anterior fontanelle", "Posterior fontanelle", "Orbital ridge", "Mouth"]'::jsonb, 1, '✔ Posterior fontanelle: In a well-flexed vertex the small triangular posterior fontanelle is the landmark felt near the centre of the pelvis.

Why the other options are wrong:
✘ Anterior fontanelle: Feeling the anterior fontanelle easily suggests a deflexed head.
✘ Orbital ridge: Orbital ridges are felt in a brow or face presentation.
✘ Mouth: The mouth is felt in a face presentation.'),
('Midwifery · Labour & Delivery', 'The instrument used for assisted vaginal delivery by traction on the fetal head is', '["Obstetric forceps such as Wrigley''s or Neville-Barnes", "Retractor", "Artery forceps", "Sponge-holding forceps"]'::jsonb, 0, '✔ Obstetric forceps such as Wrigley''s or Neville-Barnes: These are designed to cradle the fetal head for traction. Kielland''s forceps are for rotation by experts.

Why the other options are wrong:
✘ Retractor: A retractor holds tissues apart at operation; it is not used for delivery.
✘ Sponge-holding forceps: These hold swabs for cleaning; they are not for traction on the head.
✘ Artery forceps: These clamp vessels or the cord, not the fetal head.'),
('Midwifery · Labour & Delivery', 'Vaginal examination is contraindicated outside theatre when a woman presents with', '["Antepartum haemorrhage before placenta praevia is excluded", "A desire to push", "Ruptured membranes in labour", "A breech presentation in labour"]'::jsonb, 0, '✔ Antepartum haemorrhage before placenta praevia is excluded: A finger through the os can provoke torrential bleeding from a low-lying placenta.

Why the other options are wrong:
✘ Ruptured membranes in labour: VE is indicated after membranes rupture, to exclude cord prolapse.
✘ A desire to push: VE is indicated to confirm full dilatation.
✘ A breech presentation in labour: VE is safe and useful to assess progress and exclude cord prolapse.'),
('Midwifery · Labour & Delivery', 'During VE in labour, a vagina that feels hot and dry suggests', '["Rupture of membranes", "Normal progress", "Obstructed labour or infection", "Imminent delivery"]'::jsonb, 2, '✔ Obstructed labour or infection: Prolonged pressure, dehydration and infection make the vagina hot and dry; a normal vagina in labour is warm and moist.

Why the other options are wrong:
✘ Normal progress: Normal findings are a warm, moist vagina.
✘ Imminent delivery: Imminent delivery is shown by full dilatation and a descending head, not dryness.
✘ Rupture of membranes: Ruptured membranes make the vagina wet with liquor.'),
('Midwifery · Labour & Delivery', 'The station of the presenting part is judged against the', '["Symphysis pubis", "Ischial spines", "Coccyx", "Sacral promontory"]'::jsonb, 1, '✔ Ischial spines: Station 0 is the level of the ischial spines; −1 to −3 are above them and +1 to +3 below them.

Why the other options are wrong:
✘ Sacral promontory: The promontory is used to assess the diagonal conjugate, not station.
✘ Symphysis pubis: The symphysis is used for fundal height and the subpubic arch, not for station.
✘ Coccyx: The coccyx is assessed for mobility of the pelvic outlet.'),
('Midwifery · Labour & Delivery', 'After a vaginal examination in labour, the findings should be recorded on the', '["Antenatal card only", "Fluid balance chart", "Drug chart", "Partograph or labour care guide"]'::jsonb, 3, '✔ Partograph or labour care guide: The partograph plots dilatation, descent, contractions and fetal condition against time to show progress.

Why the other options are wrong:
✘ Fluid balance chart: That records intake and output, not labour progress.
✘ Antenatal card only: The antenatal card is for pregnancy visits, not monitoring labour.
✘ Drug chart: The drug chart records medicines given.'),
('Midwifery · Labour & Delivery', 'In current WHO guidance, the active first stage of labour begins at a cervical dilatation of', '["2 cm", "10 cm", "5 cm", "8 cm"]'::jsonb, 2, '✔ 5 cm: WHO (2018) moved the start of active labour to 5 cm; the older partograph used 4 cm.

Why the other options are wrong:
✘ 2 cm: At 2 cm labour is in the latent phase.
✘ 8 cm: By 8 cm the woman is well into the active phase.
✘ 10 cm: 10 cm is full dilatation, the start of the second stage.'),
('Midwifery · Obstetric Emergencies', 'The commonest cause of primary postpartum haemorrhage is', '["Uterine inversion", "Clotting disorders", "Uterine atony", "Cervical tears"]'::jsonb, 2, '✔ Uterine atony: Of the 4 Ts (tone, trauma, tissue, thrombin), poor uterine tone causes most primary PPH.

Why the other options are wrong:
✘ Cervical tears: Trauma is the second commonest cause; bleeding with a well-contracted uterus suggests it.
✘ Clotting disorders: Thrombin problems are the least common cause.
✘ Uterine inversion: Inversion is rare, although it causes severe bleeding and shock.'),
('Midwifery · Obstetric Emergencies', 'In external bimanual compression of the uterus, the midwife places one hand', '["Behind the uterus above the symphysis and the other on the front, pressing them together", "Under the mother''s back", "On the perineum to press on tears", "Inside the vagina in the anterior fornix"]'::jsonb, 0, '✔ Behind the uterus above the symphysis and the other on the front, pressing them together: The uterus is compressed between the two hands to squeeze the open vessels of the placental site.

Why the other options are wrong:
✘ Inside the vagina in the anterior fornix: A fist in the anterior fornix is used in internal bimanual compression.
✘ On the perineum to press on tears: Pressure on the perineum controls perineal bleeding, not atony.
✘ Under the mother''s back: A hand under the back does not compress the uterus.'),
('Midwifery · Obstetric Emergencies', 'In internal bimanual compression, the fist inside the vagina is placed in the', '["Cervical canal", "Anterior fornix", "Rectum", "Posterior fornix"]'::jsonb, 1, '✔ Anterior fornix: The fist presses on the front of the uterus while the abdominal hand presses the back of the uterus down onto it.

Why the other options are wrong:
✘ Posterior fornix: The fist must press on the anterior uterine wall, which is reached through the anterior fornix.
✘ Cervical canal: The hand does not enter the cervix in bimanual compression.
✘ Rectum: The rectum is never used for this manoeuvre.'),
('Midwifery · Obstetric Emergencies', 'Which uterotonic is safe to control PPH in a woman with eclampsia?', '["Oxytocin (Syntocinon)", "Ergometrine", "Carboprost only, as first line", "Syntometrine"]'::jsonb, 0, '✔ Oxytocin (Syntocinon): Oxytocin contracts the uterus without raising blood pressure, so it is the drug of choice.

Why the other options are wrong:
✘ Ergometrine: Ergometrine causes vasoconstriction and hypertension, which can precipitate stroke or fits in eclampsia.
✘ Syntometrine: It contains ergometrine, so it carries the same risk of hypertension.
✘ Carboprost only, as first line: Carboprost (a prostaglandin) is a second-line drug and is used with caution; oxytocin comes first.'),
('Midwifery · Obstetric Emergencies', 'Tranexamic acid for postpartum haemorrhage should be given', '["As an IM injection of 10 IU", "1 g IV over 10 minutes within 3 hours of birth", "Only after a hysterectomy", "1 g orally the next morning"]'::jsonb, 1, '✔ 1 g IV over 10 minutes within 3 hours of birth: The WOMAN trial showed benefit when given early; it is less effective and may harm after 3 hours.

Why the other options are wrong:
✘ 1 g orally the next morning: Oral and delayed doses do not stop acute bleeding.
✘ Only after a hysterectomy: It is given early, alongside uterotonics, to reduce bleeding and the need for surgery.
✘ As an IM injection of 10 IU: 10 IU IM is the dose of oxytocin, not tranexamic acid.'),
('Midwifery · Obstetric Emergencies', 'Why is the bladder emptied during the management of PPH?', '["To make bimanual compression painless", "A full bladder prevents the uterus from contracting well", "To prevent urinary tract infection", "To stop bleeding from the bladder"]'::jsonb, 1, '✔ A full bladder prevents the uterus from contracting well: Emptying it lets the uterus contract and also allows urine output to be measured.

Why the other options are wrong:
✘ To prevent urinary tract infection: Infection prevention is not the reason in an emergency.
✘ To make bimanual compression painless: Catheterisation does not relieve pain.
✘ To stop bleeding from the bladder: The bleeding is from the placental site, not the bladder.'),
('Midwifery · Obstetric Emergencies', 'Secondary postpartum haemorrhage is bleeding that occurs', '["From 24 hours to 6 weeks after delivery", "Before the birth of the baby", "More than 3 months after delivery", "Within the first hour after delivery"]'::jsonb, 0, '✔ From 24 hours to 6 weeks after delivery: It is usually caused by retained products of conception or infection.

Why the other options are wrong:
✘ Within the first hour after delivery: This is primary PPH.
✘ Before the birth of the baby: Bleeding before birth after 28 weeks is antepartum haemorrhage.
✘ More than 3 months after delivery: Bleeding then is not classed as puerperal haemorrhage.'),
('Midwifery · Obstetric Emergencies', 'Which set of actions makes up active management of the third stage of labour?', '["Pulling the cord before the uterus contracts", "Oxytocin 10 IU IM within one minute of birth and controlled cord traction by a skilled attendant", "Waiting at least 2 hours before giving any drug", "Fundal pressure to expel the placenta"]'::jsonb, 1, '✔ Oxytocin 10 IU IM within one minute of birth and controlled cord traction by a skilled attendant: These, with checks of uterine tone, reduce PPH; this is the main way to prevent it.

Why the other options are wrong:
✘ Fundal pressure to expel the placenta: Fundal pressure can cause uterine inversion and is not recommended.
✘ Waiting at least 2 hours before giving any drug: Delay increases blood loss.
✘ Pulling the cord before the uterus contracts: Traction without countertraction and before contraction can invert the uterus.'),
('Midwifery · Obstetric Emergencies', 'The minimum blood loss that defines primary PPH after vaginal birth is', '["500 ml within 24 hours", "1500 ml within 1 hour", "100 ml after 6 weeks", "250 ml within 24 hours"]'::jsonb, 0, '✔ 500 ml within 24 hours: Any smaller loss that makes the woman unstable is also treated as PPH.

Why the other options are wrong:
✘ 250 ml within 24 hours: 250 ml is within normal blood loss at delivery.
✘ 1500 ml within 1 hour: 1500 ml is massive PPH, but the definition starts at 500 ml.
✘ 100 ml after 6 weeks: That would be normal menstruation-like bleeding.'),
('Midwifery · Complications of Pregnancy', 'During manual vacuum aspiration, signs that the uterus is empty include', '["The syringe filling with clear fluid", "Bright red blood flowing freely", "Red or pink foam in the cannula and a gritty feel as the uterus contracts on the cannula", "The woman feeling no cramps"]'::jsonb, 2, '✔ Red or pink foam in the cannula and a gritty feel as the uterus contracts on the cannula: These show that the products are out and the uterine wall is being felt.

Why the other options are wrong:
✘ Bright red blood flowing freely: Fresh heavy bleeding may mean incomplete evacuation or injury.
✘ The syringe filling with clear fluid: Clear fluid does not indicate an empty uterus.
✘ The woman feeling no cramps: Cramping is expected as the uterus contracts.'),
('Midwifery · Complications of Pregnancy', 'Before use in MVA, the aspirator syringe is checked to make sure that it', '["Holds the vacuum", "Is filled with saline", "Is heated before use", "Contains antiseptic solution"]'::jsonb, 0, '✔ Holds the vacuum: The valve is closed, the plunger pulled back and locked, and the syringe is checked that it keeps the vacuum before use.

Why the other options are wrong:
✘ Contains antiseptic solution: The syringe is used empty to create negative pressure.
✘ Is filled with saline: Saline is not put in the syringe for aspiration.
✘ Is heated before use: Heat is not part of preparing the syringe.'),
('Midwifery · Complications of Pregnancy', 'After MVA, the evacuated tissue is examined by', '["Mixing it with chlorine before looking", "Floating it in water in a clear container", "Discarding it straight away", "Sending it to the mother''s home"]'::jsonb, 1, '✔ Floating it in water in a clear container: Villi and membranes become visible, confirming that products of conception were removed.

Why the other options are wrong:
✘ Discarding it straight away: The tissue must be inspected to confirm complete evacuation and exclude a molar pregnancy.
✘ Sending it to the mother''s home: This is inappropriate and unsafe disposal.
✘ Mixing it with chlorine before looking: Chlorine destroys the tissue appearance; inspection comes first.'),
('Midwifery · Complications of Pregnancy', 'Which is NOT an element of post-abortion care (PAC)?', '["Community and service-provider partnership", "Emergency treatment of complications", "Routine curettage of every woman who has had a miscarriage", "Family planning counselling and services"]'::jsonb, 2, '✔ Routine curettage of every woman who has had a miscarriage: Uterine evacuation is only for incomplete abortion; PAC elements are treatment, counselling, family planning, links to other services and community partnership.

Why the other options are wrong:
✘ Emergency treatment of complications: This is the first element of PAC.
✘ Family planning counselling and services: This is a core element, as fertility returns within about 2 weeks.
✘ Community and service-provider partnership: This is one of the five elements of PAC.'),
('Midwifery · Complications of Pregnancy', 'After an abortion, ovulation may return within about', '["6 months", "Only after the next period", "1 year", "2 weeks"]'::jsonb, 3, '✔ 2 weeks: Contraception should therefore be offered before discharge.

Why the other options are wrong:
✘ 6 months: This is far too long; waiting risks repeat pregnancy.
✘ 1 year: Fertility returns much sooner.
✘ Only after the next period: Ovulation comes before the first period, so a woman can conceive before she sees one.'),
('Midwifery · Complications of Pregnancy', 'Pain relief for MVA in a treatment room usually includes', '["Spinal anaesthesia", "No pain relief, because it is painless", "An oral or injected analgesic and a paracervical block", "General anaesthesia in every case"]'::jsonb, 2, '✔ An oral or injected analgesic and a paracervical block: These allow MVA to be done safely without general anaesthesia.

Why the other options are wrong:
✘ General anaesthesia in every case: MVA is designed to need only local anaesthesia and analgesia.
✘ No pain relief, because it is painless: MVA causes cramping pain, so analgesia is required.
✘ Spinal anaesthesia: Spinal anaesthesia is not needed for MVA.'),
('Midwifery · Care of the Newborn', 'The safe routine site for taking a newborn''s temperature is the', '["Mouth", "Rectum", "Axilla", "Forehead with the hand"]'::jsonb, 2, '✔ Axilla: It is safe and reliable; normal is 36.5–37.5 °C.

Why the other options are wrong:
✘ Mouth: Newborns cannot hold a thermometer in the mouth safely.
✘ Rectum: Rectal thermometers risk perforating the rectum and are not routine.
✘ Forehead with the hand: Touch is not an accurate measurement.'),
('Midwifery · Care of the Newborn', 'A baby whose body is pink but whose hands and feet are blue scores, for colour in the Apgar score,', '["2", "0", "1", "3"]'::jsonb, 2, '✔ 1: Acrocyanosis scores 1; a completely pink baby scores 2 and a pale or blue baby scores 0.

Why the other options are wrong:
✘ 0: 0 is for a baby who is blue or pale all over.
✘ 2: 2 is for a baby who is pink all over.
✘ 3: The maximum for each Apgar sign is 2.'),
('Midwifery · Care of the Newborn', 'The normal respiratory rate of a term newborn at rest is', '["12–20 breaths per minute", "60–90 breaths per minute", "30–60 breaths per minute", "20–30 breaths per minute"]'::jsonb, 2, '✔ 30–60 breaths per minute: It is counted for a full minute because newborn breathing is irregular.

Why the other options are wrong:
✘ 12–20 breaths per minute: This is the adult rate.
✘ 60–90 breaths per minute: A rate over 60 is tachypnoea, a danger sign.
✘ 20–30 breaths per minute: This is too slow for a newborn.'),
('Midwifery · Care of the Newborn', 'The newborn heart rate is best counted at the', '["Legs", "Radial artery", "Apex of the heart with a stethoscope", "Stomach"]'::jsonb, 2, '✔ Apex of the heart with a stethoscope: The apical rate is accurate; peripheral pulses are hard to feel in newborns.

Why the other options are wrong:
✘ Radial artery: The radial pulse is difficult to feel in a newborn.
✘ Stomach: The heart cannot be heard reliably over the stomach.
✘ Legs: Leg pulses are not used to count the newborn heart rate.'),
('Midwifery · Care of the Newborn', 'The length of a term newborn is measured from the', '["Shoulder to heel", "Head to the buttocks", "Crown of the head to the heel, with the leg extended", "Umbilicus to heel"]'::jsonb, 2, '✔ Crown of the head to the heel, with the leg extended: Normal length is about 48–53 cm.

Why the other options are wrong:
✘ Head to the buttocks: Crown–rump length is a fetal ultrasound measurement, not the newborn length.
✘ Shoulder to heel: The head must be included.
✘ Umbilicus to heel: This leaves out the trunk and head.'),
('Midwifery · Care of the Newborn', 'The average head circumference of a term newborn is about', '["35 cm", "50 cm", "25 cm", "45 cm"]'::jsonb, 0, '✔ 35 cm: The normal range is about 33–37 cm, measured over the occiput and just above the eyebrows.

Why the other options are wrong:
✘ 25 cm: This is microcephaly.
✘ 45 cm: This suggests hydrocephalus.
✘ 50 cm: This is close to the newborn''s length, far too large for the head.'),
('Midwifery · Care of the Newborn', 'A healthy newborn is expected to pass urine within', '["30 minutes of birth", "24 hours of birth", "72 hours of birth", "One week of birth"]'::jsonb, 1, '✔ 24 hours of birth: Failure to void by then needs investigation of the kidneys and urinary tract.

Why the other options are wrong:
✘ 30 minutes of birth: Many babies void at birth, but it is not expected so early.
✘ 72 hours of birth: This delay would be abnormal.
✘ One week of birth: This would be a serious problem.'),
('Midwifery · Care of the Newborn', 'In a full-term female baby, the labia minora are', '["Fused together", "Larger than the labia majora", "Absent", "Almost completely covered by the labia majora"]'::jsonb, 3, '✔ Almost completely covered by the labia majora: In preterm girls the labia minora and clitoris are prominent; covering shows maturity.

Why the other options are wrong:
✘ Larger than the labia majora: This is a sign of prematurity.
✘ Absent: The labia minora are always present.
✘ Fused together: Fusion suggests an abnormality of sexual development.'),
('Midwifery · Care of the Newborn', 'The fine downy hair on a newborn''s skin is called', '["Mongolian spots", "Vernix caseosa", "Milia", "Lanugo"]'::jsonb, 3, '✔ Lanugo: It is abundant in preterm babies and disappears soon after birth.

Why the other options are wrong:
✘ Vernix caseosa: Vernix is the white greasy coating on the skin.
✘ Milia: Milia are tiny white spots from blocked sebaceous glands.
✘ Mongolian spots: These are blue-grey patches over the sacrum.'),
('Midwifery · Care of the Newborn', 'A major site of brown fat in the newborn is NOT', '["Across the clavicles and down the sternum", "Around the neck", "Along the spinal column", "Across the abdominal muscles"]'::jsonb, 3, '✔ Across the abdominal muscles: Brown fat lies around the neck, between the scapulae, along the spine, around the kidneys and along the sternum and clavicles.

Why the other options are wrong:
✘ Around the neck: This is a recognised brown fat site.
✘ Along the spinal column: Brown fat lies between the scapulae and along the spine.
✘ Across the clavicles and down the sternum: This is a recognised site.'),
('Midwifery · Care of the Newborn', 'Which reflex is elicited by stroking the baby''s cheek?', '["Rooting", "Moro", "Palmar grasp", "Babinski"]'::jsonb, 0, '✔ Rooting: The baby turns towards the touch and opens the mouth, which helps find the nipple.

Why the other options are wrong:
✘ Moro: The Moro reflex is elicited by sudden head drop or noise.
✘ Palmar grasp: This is elicited by pressing a finger into the palm.
✘ Babinski: This is elicited by stroking the sole.'),
('Midwifery · Care of the Newborn', 'An asymmetrical Moro reflex in a newborn after a difficult shoulder delivery suggests', '["Normal development", "Neonatal jaundice", "Brachial plexus injury or a fractured clavicle", "Hypoglycaemia"]'::jsonb, 2, '✔ Brachial plexus injury or a fractured clavicle: The affected arm does not fling out fully.

Why the other options are wrong:
✘ Normal development: The Moro reflex should be symmetrical.
✘ Hypoglycaemia: Low glucose causes jitteriness or lethargy, not a one-sided Moro.
✘ Neonatal jaundice: Jaundice does not cause an asymmetrical reflex.'),
('Midwifery · Care of the Newborn', 'A newborn normally regains its birth weight by about', '["3 months", "6 weeks", "10–14 days", "2 days"]'::jsonb, 2, '✔ 10–14 days: Up to about 10% of birth weight is lost in the first days, then regained by about two weeks.

Why the other options are wrong:
✘ 2 days: Babies are still losing weight at 2 days.
✘ 6 weeks: This is too late; it suggests poor feeding.
✘ 3 months: By 3 months a baby should be well above birth weight.'),
('Midwifery · Care of the Newborn', 'A cardinal sign of serious infection in a young infant is', '["Hiccups", "Milia on the nose", "Poor feeding with a temperature below 35.5 °C or above 37.5 °C", "Sneezing"]'::jsonb, 2, '✔ Poor feeding with a temperature below 35.5 °C or above 37.5 °C: Temperature instability and poor feeding are key danger signs of sepsis.

Why the other options are wrong:
✘ Sneezing: Newborns sneeze normally to clear the nose.
✘ Hiccups: Hiccups are common and harmless.
✘ Milia on the nose: These are harmless.'),
('Midwifery · Care of the Newborn', 'Swelling on the newborn''s scalp that crosses the suture lines is most likely', '["Cephalhaematoma", "Encephalocele", "Caput succedaneum", "Hydrocephalus"]'::jsonb, 2, '✔ Caput succedaneum: It is oedema of the scalp from pressure during labour and resolves within a few days.

Why the other options are wrong:
✘ Cephalhaematoma: A cephalhaematoma is bleeding under the periosteum and does not cross sutures.
✘ Hydrocephalus: Hydrocephalus enlarges the whole head and widens the fontanelles.
✘ Encephalocele: This is a midline protrusion of brain tissue through a skull defect.'),
('Midwifery · Care of the Newborn', 'Kangaroo mother care is mainly recommended for', '["Babies with severe respiratory failure needing ventilation", "Babies born by caesarean section only", "Babies over 4 kg", "Low-birth-weight and preterm babies"]'::jsonb, 3, '✔ Low-birth-weight and preterm babies: Skin-to-skin contact keeps them warm, supports breastfeeding and reduces deaths.

Why the other options are wrong:
✘ Babies born by caesarean section only: The mode of delivery is not the criterion.
✘ Babies over 4 kg: Large babies do not need KMC for thermal care.
✘ Babies with severe respiratory failure needing ventilation: Very unstable babies need intensive care first.'),
('Midwifery · Care of the Newborn', 'The two types of kangaroo mother care are', '["Short and long", "Maternal and paternal", "Hospital and home", "Continuous and intermittent"]'::jsonb, 3, '✔ Continuous and intermittent: Continuous KMC is day and night; intermittent KMC is sessions of at least an hour while the baby otherwise stays in a cot or incubator.

Why the other options are wrong:
✘ Hospital and home: KMC can be done in both places, but these are not its types.
✘ Short and long: These are not the recognised terms.
✘ Maternal and paternal: Fathers can give KMC, but these are not the two types.'),
('Midwifery · Care of the Newborn', 'In kangaroo position, the baby is placed', '["Face down with the head flexed onto the chest", "Lying across the mother''s lap in a cot sheet", "Fully clothed on the mother''s dress", "Upright between the mother''s breasts, chest to chest, with the hips flexed in a frog position"]'::jsonb, 3, '✔ Upright between the mother''s breasts, chest to chest, with the hips flexed in a frog position: The head is turned to one side and slightly extended to keep the airway open.

Why the other options are wrong:
✘ Face down with the head flexed onto the chest: Flexing the neck can block the airway.
✘ Lying across the mother''s lap in a cot sheet: This is not skin-to-skin.
✘ Fully clothed on the mother''s dress: KMC needs direct skin-to-skin contact.'),
('Midwifery · Puerperium & Breastfeeding', 'During hand expression of breast milk, the thumb and first finger are placed', '["On opposite sides of the areola, about 2–3 cm from the nipple", "At the base of the breast near the armpit", "On the tip of the nipple", "Wherever is comfortable, sliding along the skin"]'::jsonb, 0, '✔ On opposite sides of the areola, about 2–3 cm from the nipple: The mother presses back towards the chest, compresses and releases to empty the ducts under the areola.

Why the other options are wrong:
✘ On the tip of the nipple: Squeezing the nipple blocks the ducts and bruises the nipple.
✘ At the base of the breast near the armpit: The milk sinuses are near the areola, not the axilla.
✘ Wherever is comfortable, sliding along the skin: Sliding the fingers causes friction burns.'),
('Midwifery · Puerperium & Breastfeeding', 'Which hormone, and from where, produces the milk ejection (let-down) reflex?', '["Oxytocin from the posterior pituitary", "Prolactin from the anterior pituitary", "Insulin", "Oestrogen from the placenta"]'::jsonb, 0, '✔ Oxytocin from the posterior pituitary: It contracts the myoepithelial cells around the alveoli; it also contracts the uterus.

Why the other options are wrong:
✘ Prolactin from the anterior pituitary: Prolactin makes the milk, but does not eject it.
✘ Oestrogen from the placenta: Placental oestrogen actually suppresses milk production in pregnancy.
✘ Insulin: Insulin has no role in let-down.'),
('Midwifery · Puerperium & Breastfeeding', 'Expressed breast milk for a baby who cannot suckle should be fed with a', '["Clean cup", "Dropper of water first", "Spoon of honey", "Feeding bottle and teat"]'::jsonb, 0, '✔ Clean cup: Cup feeding is easy to clean and does not cause nipple confusion.

Why the other options are wrong:
✘ Feeding bottle and teat: Bottles are hard to clean and interfere with breastfeeding.
✘ Spoon of honey: Honey is unsafe in infancy (botulism risk).
✘ Dropper of water first: Water should not be given to young babies.'),
('Midwifery · Puerperium & Breastfeeding', 'Expressed breast milk can be kept at room temperature for about', '["30 seconds", "3 days", "4–6 hours", "6 months"]'::jsonb, 2, '✔ 4–6 hours: After this it should be refrigerated or discarded.

Why the other options are wrong:
✘ 3 days: Three to five days applies in a refrigerator.
✘ 6 months: Several months applies only to frozen milk.
✘ 30 seconds: Milk does not spoil that quickly.'),
('Midwifery · Puerperium & Breastfeeding', 'According to the ten steps to successful breastfeeding, breastfeeding should be started', '["Only after the baby receives water", "After the baby''s first bath", "Within the first hour after birth", "After 24 hours when the milk comes in"]'::jsonb, 2, '✔ Within the first hour after birth: Early initiation with skin-to-skin contact helps the baby latch and stabilises temperature and glucose.

Why the other options are wrong:
✘ After 24 hours when the milk comes in: Colostrum is present from birth and should be given.
✘ After the baby''s first bath: Bathing should be delayed; it should not delay feeding.
✘ Only after the baby receives water: Pre-lacteal feeds are harmful and not recommended.'),
('Midwifery · Puerperium & Breastfeeding', 'While observing a breastfeed, which finding shows the baby is well attached?', '["Pain in the nipple throughout the feed", "Clicking sounds", "Dimpled cheeks while sucking", "More areola visible above the baby''s mouth than below"]'::jsonb, 3, '✔ More areola visible above the baby''s mouth than below: Other signs are a wide-open mouth, lower lip turned out and chin touching the breast.

Why the other options are wrong:
✘ Dimpled cheeks while sucking: Dimpled cheeks suggest poor attachment.
✘ Pain in the nipple throughout the feed: Pain suggests poor attachment.
✘ Clicking sounds: Clicking suggests the baby is losing suction.'),
('Midwifery · Puerperium & Breastfeeding', 'Before measuring fundal height in a postnatal mother, she should', '["Breastfeed her baby for 30 minutes", "Drink a glass of water", "Empty her bladder", "Lie prone"]'::jsonb, 2, '✔ Empty her bladder: A full bladder pushes the uterus up and to one side, giving a falsely high reading.

Why the other options are wrong:
✘ Drink a glass of water: This fills the bladder and distorts the reading.
✘ Breastfeed her baby for 30 minutes: Breastfeeding is not a requirement before measurement.
✘ Lie prone: The fundus is palpated with the mother lying on her back.'),
('Midwifery · Puerperium & Breastfeeding', 'After the first day, the fundus normally decreases by about', '["1 cm (one finger-breadth) each day", "5 cm each day", "Nothing until day 7", "1 cm each week"]'::jsonb, 0, '✔ 1 cm (one finger-breadth) each day: The uterus is usually no longer palpable abdominally by about day 10–14.

Why the other options are wrong:
✘ 5 cm each day: This is too fast for normal involution.
✘ 1 cm each week: This would be subinvolution.
✘ Nothing until day 7: Involution starts straight after delivery.'),
('Midwifery · Puerperium & Breastfeeding', 'Which is NOT a method of measuring postnatal fundal height?', '["A tape measure from the symphysis", "Finger-breadths below the umbilicus", "Routine ultrasound scan", "Palpation of the fundus"]'::jsonb, 2, '✔ Routine ultrasound scan: Fundal height is checked clinically by palpation, finger-breadths or a tape measure.

Why the other options are wrong:
✘ A tape measure from the symphysis: This is a standard method.
✘ Finger-breadths below the umbilicus: This is a common bedside method.
✘ Palpation of the fundus: Palpation is the basis of every bedside method.'),
('Midwifery · Puerperium & Breastfeeding', 'Offensive lochia on the fifth postnatal day most likely indicates', '["Adequate involution", "Puerperal infection", "Breast engorgement", "Normal lochia serosa"]'::jsonb, 1, '✔ Puerperal infection: Foul-smelling lochia with fever and a tender uterus suggests endometritis.

Why the other options are wrong:
✘ Normal lochia serosa: Normal lochia has a mild, not offensive, smell.
✘ Breast engorgement: Engorgement does not affect lochia.
✘ Adequate involution: Infection slows involution.'),
('Midwifery · Puerperium & Breastfeeding', 'After birth, perineal care for a woman with a repaired tear should be given', '["At least three times a day and after every toilet visit, washing front to back", "With hot salt water as hot as she can bear", "Once a week", "Only when there is discharge"]'::jsonb, 0, '✔ At least three times a day and after every toilet visit, washing front to back: This keeps the wound clean and reduces infection.

Why the other options are wrong:
✘ Once a week: This is too infrequent to prevent infection.
✘ Only when there is discharge: Routine care prevents infection rather than waiting for it.
✘ With hot salt water as hot as she can bear: Very hot water scalds; clean warm water is used.'),
('Midwifery · Family Planning & Reproductive Health', 'The combination of basal body temperature and cervical mucus observation to detect ovulation is called the', '["Rhythm (calendar) method", "Lactational amenorrhoea method", "Billings method", "Sympto-thermal method"]'::jsonb, 3, '✔ Sympto-thermal method: It combines BBT (temperature rises after ovulation) with mucus changes, and is more reliable than either alone.

Why the other options are wrong:
✘ Billings method: Billings uses cervical mucus alone.
✘ Rhythm (calendar) method: This uses past cycle lengths only.
✘ Lactational amenorrhoea method: LAM relies on full breastfeeding, not temperature.'),
('Midwifery · Family Planning & Reproductive Health', 'A disadvantage of fertility-awareness methods is that they', '["Are unsafe for most women", "Cause hormonal side effects", "Require high motivation and cooperation of both partners", "Exclude men from family planning"]'::jsonb, 2, '✔ Require high motivation and cooperation of both partners: Daily observation and abstinence in the fertile window are needed, which many couples find hard.

Why the other options are wrong:
✘ Cause hormonal side effects: They use no hormones.
✘ Are unsafe for most women: They are safe, which is an advantage.
✘ Exclude men from family planning: They involve the male partner, which is an advantage.'),
('Midwifery · Family Planning & Reproductive Health', 'An advantage of the combined oral contraceptive pill is', '["Protection against HIV", "An increased risk of ectopic pregnancy", "Suitability in the first 6 weeks of breastfeeding", "Lighter and less painful periods"]'::jsonb, 3, '✔ Lighter and less painful periods: It also reduces ovarian and endometrial cancer and ectopic pregnancy.

Why the other options are wrong:
✘ An increased risk of ectopic pregnancy: The pill reduces ectopic pregnancy because it stops ovulation.
✘ Protection against HIV: Only condoms protect against HIV.
✘ Suitability in the first 6 weeks of breastfeeding: Oestrogen reduces milk supply and raises clot risk; it is avoided early postpartum.'),
('Midwifery · Family Planning & Reproductive Health', 'A diaphragm should be left in place after the last intercourse for at least', '["6 hours", "48 hours", "1 hour", "3 hours"]'::jsonb, 0, '✔ 6 hours: This gives the spermicide time to kill sperm; it is removed within 24 hours.

Why the other options are wrong:
✘ 1 hour: Live sperm may still be present.
✘ 3 hours: This is not long enough.
✘ 48 hours: Leaving it this long risks infection and toxic shock.'),
('Midwifery · Family Planning & Reproductive Health', 'When a diaphragm is correctly placed, its rim lies between the', '["Lateral fornix and the vulva", "Posterior fornix and behind the symphysis pubis", "Anterior fornix and the cervix", "Cervix and the uterus"]'::jsonb, 1, '✔ Posterior fornix and behind the symphysis pubis: It then covers the cervix completely.

Why the other options are wrong:
✘ Anterior fornix and the cervix: This does not cover the cervix.
✘ Lateral fornix and the vulva: The diaphragm sits across the vagina, not sideways.
✘ Cervix and the uterus: It is placed in the vagina, not inside the cervix.'),
('Midwifery · Family Planning & Reproductive Health', 'The Jadelle implant consists of', '["Six capsules for 7 years", "Two rods releasing levonorgestrel, effective for up to 5 years", "A copper device placed in the uterus", "One rod releasing oestrogen for 10 years"]'::jsonb, 1, '✔ Two rods releasing levonorgestrel, effective for up to 5 years: Implanon NXT is a single etonogestrel rod for 3 years.

Why the other options are wrong:
✘ One rod releasing oestrogen for 10 years: Implants contain progestogen only.
✘ Six capsules for 7 years: Six capsules was the old Norplant.
✘ A copper device placed in the uterus: That is an IUCD.'),
('Midwifery · Family Planning & Reproductive Health', 'During removal of a Jadelle implant, local anaesthetic is injected', '["Under the lower ends of the rods", "Directly over the middle of the rods", "Nowhere, because removal is painless", "Into the deltoid muscle"]'::jsonb, 0, '✔ Under the lower ends of the rods: This numbs the incision site without hiding the rods or making them hard to feel.

Why the other options are wrong:
✘ Directly over the middle of the rods: Fluid over the rods makes them difficult to feel and grasp.
✘ Into the deltoid muscle: The rods are in the inner upper arm, under the skin.
✘ Nowhere, because removal is painless: An incision is made, so local anaesthesia is required.'),
('Midwifery · Family Planning & Reproductive Health', 'After removing a Jadelle implant, the midwife should', '["Throw the rods away before she sees them", "Tell her she cannot get pregnant for a year", "Show the client both rods to confirm complete removal", "Leave the incision open to drain"]'::jsonb, 2, '✔ Show the client both rods to confirm complete removal: This reassures her, and a missing rod needs to be located.

Why the other options are wrong:
✘ Throw the rods away before she sees them: The client should see that both have been removed.
✘ Leave the incision open to drain: It is closed with a sterile strip and a pressure bandage.
✘ Tell her she cannot get pregnant for a year: Fertility returns quickly, so she needs another method if she wishes.'),
('Midwifery · Family Planning & Reproductive Health', 'In GATHER counselling, the letter E stands for', '["Examine the client", "Educate the community", "Evaluate the method after a year", "Explain how to use the chosen method"]'::jsonb, 3, '✔ Explain how to use the chosen method: G Greet, A Ask, T Tell, H Help choose, E Explain, R Return visit.

Why the other options are wrong:
✘ Examine the client: Examination is not one of the GATHER steps.
✘ Educate the community: GATHER is for one client.
✘ Evaluate the method after a year: R (return) covers follow-up.'),
('Midwifery · Family Planning & Reproductive Health', 'The ACHES warning signs for a woman on the combined pill include', '["Severe calf pain", "Mild nausea in the first month", "Light spotting between periods", "Breast tenderness in the first cycle"]'::jsonb, 0, '✔ Severe calf pain: ACHES is Abdominal pain, Chest pain, Headache, Eye problems and Severe leg pain, which may signal clots or stroke.

Why the other options are wrong:
✘ Mild nausea in the first month: This is a common minor side effect.
✘ Breast tenderness in the first cycle: This is a minor side effect that usually settles.
✘ Light spotting between periods: This is a common minor side effect early on.'),
('Midwifery · Drugs in Midwifery', 'Which of these is a controlled drug?', '["Pentazocine", "Naloxone", "Chloral hydrate", "Promazine (Sparine)"]'::jsonb, 0, '✔ Pentazocine: It is an opioid analgesic, kept locked and recorded in the controlled-drug register.

Why the other options are wrong:
✘ Chloral hydrate: This is a sedative but is not usually handled as a controlled drug in this setting.
✘ Promazine (Sparine): This is an antipsychotic/sedative, not a controlled opioid.
✘ Naloxone: Naloxone is the opioid antidote and is not controlled.'),
('Midwifery · Drugs in Midwifery', 'Narcotic (opioid) analgesics act by', '["Blocking all motor impulses in the body", "Producing analgesia and depression of the central nervous system", "Causing loss of consciousness without pain relief", "Blocking all sensory impulses in the body"]'::jsonb, 1, '✔ Producing analgesia and depression of the central nervous system: They bind opioid receptors in the brain and spinal cord.

Why the other options are wrong:
✘ Blocking all motor impulses in the body: That describes a neuromuscular blocker.
✘ Blocking all sensory impulses in the body: That describes anaesthesia, not analgesia.
✘ Causing loss of consciousness without pain relief: Opioids relieve pain, and in usual doses do not cause unconsciousness.'),
('Midwifery · Drugs in Midwifery', 'Folic acid alone should NOT be given to a patient with', '["Pernicious anaemia", "A woman planning pregnancy", "Megaloblastic anaemia due to folate deficiency", "Iron deficiency anaemia in pregnancy"]'::jsonb, 0, '✔ Pernicious anaemia: Folic acid can correct the blood picture while B12-deficiency nerve damage continues to worsen.

Why the other options are wrong:
✘ Megaloblastic anaemia due to folate deficiency: This is exactly what folic acid treats.
✘ Iron deficiency anaemia in pregnancy: Folic acid is routinely given with iron in pregnancy.
✘ A woman planning pregnancy: Folic acid before conception prevents neural tube defects.'),
('Midwifery · Drugs in Midwifery', 'Antidiarrhoeal agents', '["Give symptomatic relief only", "Cure the cause of diarrhoea", "Replace lost fluids and electrolytes", "Prevent all future diarrhoea"]'::jsonb, 0, '✔ Give symptomatic relief only: They reduce stool frequency but do not treat the cause, which must be found and managed.

Why the other options are wrong:
✘ Cure the cause of diarrhoea: They do not treat infection or other causes.
✘ Prevent all future diarrhoea: They have no preventive action.
✘ Replace lost fluids and electrolytes: Rehydration is done with ORS or IV fluids.'),
('Midwifery · Drugs in Midwifery', 'Before each dose of magnesium sulphate, the midwife checks', '["Fetal movements only", "Respiratory rate, patellar reflex and urine output", "Haemoglobin", "Blood glucose and temperature"]'::jsonb, 1, '✔ Respiratory rate, patellar reflex and urine output: Toxicity first abolishes the knee jerk, then depresses breathing; poor urine output lets magnesium build up.

Why the other options are wrong:
✘ Blood glucose and temperature: These do not detect magnesium toxicity.
✘ Fetal movements only: Fetal monitoring is important, but these maternal checks are what prevent toxicity.
✘ Haemoglobin: Haemoglobin is not related to magnesium toxicity.'),
('Midwifery · Drugs in Midwifery', 'A woman on magnesium sulphate stops breathing well and loses her knee jerk. Which antidote is given?', '["Naloxone", "Vitamin K", "Calcium gluconate 10%, 10 ml IV slowly", "Protamine sulphate"]'::jsonb, 2, '✔ Calcium gluconate 10%, 10 ml IV slowly: Calcium antagonises magnesium at the neuromuscular junction.

Why the other options are wrong:
✘ Naloxone: Naloxone reverses opioids, not magnesium.
✘ Vitamin K: Vitamin K reverses warfarin.
✘ Protamine sulphate: Protamine reverses heparin.'),
('GNS 124 · Microbiology & Infection Control', 'The scientist who first observed microorganisms with a simple microscope was', '["Joseph Lister", "Antonie van Leeuwenhoek", "Louis Pasteur", "Robert Koch"]'::jsonb, 1, '✔ Antonie van Leeuwenhoek: In the 1670s he described "animalcules" with his hand-made lenses, earning the title father of microbiology.

Why the other options are wrong:
✘ Louis Pasteur: Pasteur later disproved spontaneous generation and developed pasteurisation and vaccines.
✘ Robert Koch: Koch proved specific germs cause specific diseases (Koch''s postulates).
✘ Joseph Lister: Lister introduced antiseptic surgery using carbolic acid.'),
('GNS 124 · Microbiology & Infection Control', 'Koch''s postulates are used to', '["Classify bacteria by Gram stain", "Measure antibiotic sensitivity", "Prove that a specific organism causes a specific disease", "Sterilise surgical instruments"]'::jsonb, 2, '✔ Prove that a specific organism causes a specific disease: The organism must be found in every case, isolated, cause the disease in a healthy host, and be re-isolated.

Why the other options are wrong:
✘ Classify bacteria by Gram stain: Gram staining was developed by Christian Gram.
✘ Sterilise surgical instruments: Sterilisation methods are unrelated to the postulates.
✘ Measure antibiotic sensitivity: Sensitivity testing is done by culture methods such as disc diffusion.'),
('GNS 124 · Microbiology & Infection Control', 'Gram-positive bacteria appear purple after Gram staining because they', '["Contain chlorophyll", "Have no cell wall", "Have a thick peptidoglycan cell wall that retains crystal violet", "Take up safranin only"]'::jsonb, 2, '✔ Have a thick peptidoglycan cell wall that retains crystal violet: Gram-negative bacteria have a thin wall and outer membrane, lose the dye with alcohol and take up the red counterstain.

Why the other options are wrong:
✘ Have no cell wall: Bacteria without walls (Mycoplasma) do not stain well at all.
✘ Contain chlorophyll: Bacteria used in Gram staining do not contain chlorophyll; the colour comes from the dye.
✘ Take up safranin only: Safranin is the counterstain that makes Gram-negatives red.'),
('GNS 124 · Microbiology & Infection Control', 'Spherical bacteria arranged in grape-like clusters are', '["Diplococci", "Streptococci", "Staphylococci", "Bacilli"]'::jsonb, 2, '✔ Staphylococci: "Staphyle" means bunch of grapes; S. aureus causes boils, wound infection and sepsis.

Why the other options are wrong:
✘ Streptococci: Streptococci form chains.
✘ Diplococci: Diplococci occur in pairs, e.g. Neisseria.
✘ Bacilli: Bacilli are rod-shaped.'),
('GNS 124 · Microbiology & Infection Control', 'The causative organism of tuberculosis is', '["Bordetella pertussis", "Mycobacterium leprae", "Corynebacterium diphtheriae", "Mycobacterium tuberculosis"]'::jsonb, 3, '✔ Mycobacterium tuberculosis: It is an acid-fast bacillus identified with the Ziehl-Neelsen stain.

Why the other options are wrong:
✘ Mycobacterium leprae: This causes leprosy.
✘ Corynebacterium diphtheriae: This causes diphtheria.
✘ Bordetella pertussis: This causes whooping cough.'),
('GNS 124 · Microbiology & Infection Control', 'The Ziehl-Neelsen stain is used to identify', '["Gram-negative cocci", "Acid-fast bacilli such as Mycobacterium", "Fungal hyphae", "Malaria parasites"]'::jsonb, 1, '✔ Acid-fast bacilli such as Mycobacterium: Their waxy (mycolic acid) wall holds carbol fuchsin even after acid-alcohol.

Why the other options are wrong:
✘ Fungal hyphae: Fungi are seen with KOH mounts or special fungal stains.
✘ Malaria parasites: Malaria is seen on Giemsa-stained blood films.
✘ Gram-negative cocci: These are identified with the Gram stain.'),
('GNS 124 · Microbiology & Infection Control', 'Which organism causes typhoid fever?', '["Escherichia coli", "Shigella dysenteriae", "Salmonella Typhi", "Vibrio cholerae"]'::jsonb, 2, '✔ Salmonella Typhi: It spreads through food and water contaminated by faeces or urine of a case or carrier.

Why the other options are wrong:
✘ Shigella dysenteriae: Shigella causes bacillary dysentery.
✘ Vibrio cholerae: This causes cholera with rice-water stools.
✘ Escherichia coli: E. coli commonly causes UTI and some diarrhoeas.'),
('GNS 124 · Microbiology & Infection Control', 'Malaria parasites are passed to humans by the bite of the', '["Female Culex mosquito", "Female Anopheles mosquito", "Female Aedes mosquito", "Male Anopheles mosquito"]'::jsonb, 1, '✔ Female Anopheles mosquito: She needs a blood meal for her eggs and transmits Plasmodium sporozoites while feeding.

Why the other options are wrong:
✘ Male Anopheles mosquito: Males feed on plant juices and do not bite.
✘ Female Aedes mosquito: Aedes transmits yellow fever, dengue and Zika.
✘ Female Culex mosquito: Culex transmits filariasis (and some viral encephalitis).'),
('GNS 124 · Microbiology & Infection Control', 'The most dangerous species of malaria parasite is', '["Plasmodium ovale", "Plasmodium vivax", "Plasmodium malariae", "Plasmodium falciparum"]'::jsonb, 3, '✔ Plasmodium falciparum: It causes severe and cerebral malaria and is the commonest species in Nigeria.

Why the other options are wrong:
✘ Plasmodium vivax: Vivax causes relapsing but usually less severe malaria.
✘ Plasmodium malariae: This causes quartan malaria, usually milder.
✘ Plasmodium ovale: Ovale is mild and relapsing.'),
('GNS 124 · Microbiology & Infection Control', 'The causative agent of syphilis is', '["Haemophilus ducreyi", "Neisseria gonorrhoeae", "Treponema pallidum", "Chlamydia trachomatis"]'::jsonb, 2, '✔ Treponema pallidum: A spirochaete; primary syphilis causes a painless chancre.

Why the other options are wrong:
✘ Neisseria gonorrhoeae: This causes gonorrhoea.
✘ Chlamydia trachomatis: This causes chlamydia and trachoma.
✘ Haemophilus ducreyi: This causes chancroid, a painful ulcer.'),
('GNS 124 · Microbiology & Infection Control', 'An organism that can live with or without oxygen is described as', '["Obligate anaerobe", "Obligate aerobe", "Facultative anaerobe", "Microaerophile"]'::jsonb, 2, '✔ Facultative anaerobe: E. coli and staphylococci switch between aerobic and anaerobic metabolism.

Why the other options are wrong:
✘ Obligate aerobe: Obligate aerobes require oxygen, e.g. M. tuberculosis.
✘ Obligate anaerobe: Obligate anaerobes are killed by oxygen, e.g. Clostridium.
✘ Microaerophile: These need low oxygen levels only.'),
('GNS 124 · Microbiology & Infection Control', 'Lockjaw following a dirty puncture wound is caused by', '["Clostridium tetani", "Clostridium perfringens", "Clostridium botulinum", "Bacillus anthracis"]'::jsonb, 0, '✔ Clostridium tetani: Its spores in soil enter wounds; the toxin (tetanospasmin) causes muscle spasm and lockjaw.

Why the other options are wrong:
✘ Clostridium perfringens: This causes gas gangrene.
✘ Clostridium botulinum: This causes botulism with flaccid paralysis.
✘ Bacillus anthracis: This causes anthrax.'),
('GNS 124 · Microbiology & Infection Control', 'The most effective single measure to prevent hospital-acquired infection is', '["Fumigating wards weekly", "Giving all patients antibiotics", "Hand hygiene", "Wearing a cap"]'::jsonb, 2, '✔ Hand hygiene: Hands are the commonest route of cross-infection; wash or rub before and after patient contact.

Why the other options are wrong:
✘ Giving all patients antibiotics: This breeds resistance and does not prevent cross-infection.
✘ Fumigating wards weekly: Fumigation is not effective routine practice.
✘ Wearing a cap: Caps have little role in preventing most infections.'),
('GNS 124 · Microbiology & Infection Control', 'Which statement correctly defines sterilisation?', '["Killing of vegetative bacteria only", "Reduction of microorganisms to a safe level", "Removal of visible dirt", "The destruction of all microorganisms including spores"]'::jsonb, 3, '✔ The destruction of all microorganisms including spores: Methods include autoclaving, dry heat and ethylene oxide.

Why the other options are wrong:
✘ Reduction of microorganisms to a safe level: That is disinfection.
✘ Removal of visible dirt: That is cleaning.
✘ Killing of vegetative bacteria only: This leaves spores alive, so it is not sterilisation.'),
('GNS 124 · Microbiology & Infection Control', 'The standard autoclave cycle for wrapped instruments is about', '["60 °C for 5 minutes", "200 °C for 1 second", "100 °C for 1 minute", "121 °C at 15 psi for 15–30 minutes"]'::jsonb, 3, '✔ 121 °C at 15 psi for 15–30 minutes: Steam under pressure penetrates packs and kills spores.

Why the other options are wrong:
✘ 60 °C for 5 minutes: This is far too low; it is near pasteurisation temperature.
✘ 100 °C for 1 minute: Boiling does not reliably kill spores.
✘ 200 °C for 1 second: Dry heat needs about 160–170 °C for 1–2 hours.'),
('GNS 124 · Microbiology & Infection Control', 'For decontamination, used instruments are soaked in chlorine solution at a strength of', '["10% for 1 hour", "5% for 24 hours", "0.01% for 1 minute", "0.5% for 10 minutes"]'::jsonb, 3, '✔ 0.5% for 10 minutes: This inactivates HBV and HIV and makes instruments safer to clean.

Why the other options are wrong:
✘ 5% for 24 hours: This is far too strong and corrodes instruments.
✘ 0.01% for 1 minute: This is too weak and too short.
✘ 10% for 1 hour: This is too strong and damages instruments.'),
('GNS 124 · Microbiology & Infection Control', 'The chain of infection link broken by immunisation is the', '["Reservoir", "Susceptible host", "Portal of exit", "Mode of transmission"]'::jsonb, 1, '✔ Susceptible host: Vaccination makes the host immune, so the organism cannot establish infection.

Why the other options are wrong:
✘ Reservoir: The reservoir is removed by treating cases or controlling animals and water.
✘ Portal of exit: Covering wounds or coughs blocks the portal of exit.
✘ Mode of transmission: Handwashing and barriers break transmission.'),
('GNS 124 · Microbiology & Infection Control', 'A person who harbours an organism and can spread it without showing signs of disease is a', '["Carrier", "Vector", "Fomite", "Case"]'::jsonb, 0, '✔ Carrier: Typhoid carriers (such as "Typhoid Mary") are a classic example.

Why the other options are wrong:
✘ Case: A case has the disease.
✘ Vector: A vector is an arthropod that carries the organism, e.g. a mosquito.
✘ Fomite: A fomite is an object that carries the organism.'),
('GNS 124 · Microbiology & Infection Control', 'Inanimate objects such as bed linen and towels that transmit infection are called', '["Fomites", "Hosts", "Reservoirs", "Vectors"]'::jsonb, 0, '✔ Fomites: Infection can spread through contaminated objects.

Why the other options are wrong:
✘ Vectors: Vectors are living carriers, usually insects.
✘ Reservoirs: A reservoir is where the organism normally lives and multiplies.
✘ Hosts: A host is a living being that harbours the organism.'),
('GNS 124 · Microbiology & Infection Control', 'Immunity acquired by a baby from antibodies crossing the placenta is', '["Natural active immunity", "Artificial passive immunity", "Natural passive immunity", "Artificial active immunity"]'::jsonb, 2, '✔ Natural passive immunity: The baby receives ready-made maternal IgG; it lasts only a few months.

Why the other options are wrong:
✘ Natural active immunity: This follows recovery from infection.
✘ Artificial active immunity: This follows vaccination.
✘ Artificial passive immunity: This follows injection of antiserum or immunoglobulin.'),
('GNS 124 · Microbiology & Infection Control', 'The only antibody class that crosses the placenta is', '["IgG", "IgE", "IgM", "IgA"]'::jsonb, 0, '✔ IgG: It is the most abundant antibody in serum and protects the newborn.

Why the other options are wrong:
✘ IgA: IgA is in breast milk and secretions; it does not cross the placenta.
✘ IgM: IgM is too large to cross the placenta; IgM in a newborn suggests congenital infection.
✘ IgE: IgE is involved in allergy and parasite defence.'),
('GNS 124 · Microbiology & Infection Control', 'Viruses differ from bacteria in that viruses', '["Can only multiply inside living cells", "Are killed by penicillin", "Are larger than bacteria", "Have a cell wall made of peptidoglycan"]'::jsonb, 0, '✔ Can only multiply inside living cells: They lack their own metabolic machinery, so antibiotics do not kill them.

Why the other options are wrong:
✘ Have a cell wall made of peptidoglycan: That is a bacterial feature.
✘ Are larger than bacteria: Viruses are much smaller.
✘ Are killed by penicillin: Penicillin acts on bacterial cell walls, which viruses lack.'),
('GNS 124 · Microbiology & Infection Control', 'Candida albicans is a', '["Virus", "Yeast-like fungus", "Protozoan", "Gram-negative bacterium"]'::jsonb, 1, '✔ Yeast-like fungus: It causes oral thrush, vaginal candidiasis and infections in immunocompromised people.

Why the other options are wrong:
✘ Gram-negative bacterium: Candida is a fungus, not a bacterium.
✘ Protozoan: Protozoa include Plasmodium and Entamoeba.
✘ Virus: Candida is a eukaryotic fungus.'),
('GNS 124 · Microbiology & Infection Control', 'Amoebic dysentery is caused by', '["Shigella sonnei", "Trichomonas vaginalis", "Entamoeba histolytica", "Giardia lamblia"]'::jsonb, 2, '✔ Entamoeba histolytica: A protozoan spread by faecal-oral route; it can cause liver abscess.

Why the other options are wrong:
✘ Giardia lamblia: Giardia causes fatty, foul diarrhoea without blood.
✘ Shigella sonnei: This causes bacillary (not amoebic) dysentery.
✘ Trichomonas vaginalis: This causes vaginitis.'),
('GNS 124 · Microbiology & Infection Control', 'The infective stage of the roundworm Ascaris lumbricoides to humans is the', '["Larva penetrating the skin", "Mosquito bite", "Cyst in undercooked pork", "Embryonated egg swallowed in contaminated food or soil"]'::jsonb, 3, '✔ Embryonated egg swallowed in contaminated food or soil: The larvae hatch, migrate through the lungs and return to the gut as adults.

Why the other options are wrong:
✘ Larva penetrating the skin: That is hookworm and Strongyloides.
✘ Cyst in undercooked pork: That is Taenia solium (pork tapeworm).
✘ Mosquito bite: Ascaris is not vector-borne.'),
('GNS 124 · Microbiology & Infection Control', 'Hookworm infection commonly causes', '["Perianal itching at night", "Iron deficiency anaemia", "Elephantiasis", "Rectal prolapse"]'::jsonb, 1, '✔ Iron deficiency anaemia: Worms attach to the small bowel and suck blood; larvae enter through bare feet.

Why the other options are wrong:
✘ Rectal prolapse: This is associated with heavy Trichuris (whipworm) infection.
✘ Perianal itching at night: This is typical of threadworm (Enterobius).
✘ Elephantiasis: This is caused by lymphatic filariasis.'),
('GNS 124 · Microbiology & Infection Control', 'Perianal itching worse at night in a child is typical of', '["Schistosoma haematobium", "Ascaris lumbricoides", "Enterobius vermicularis (threadworm)", "Taenia saginata"]'::jsonb, 2, '✔ Enterobius vermicularis (threadworm): Female worms lay eggs around the anus at night; the sellotape test confirms it.

Why the other options are wrong:
✘ Ascaris lumbricoides: Roundworm causes abdominal symptoms, not nocturnal itch.
✘ Taenia saginata: Beef tapeworm causes mild abdominal symptoms and segments in stool.
✘ Schistosoma haematobium: This causes haematuria.'),
('GNS 124 · Microbiology & Infection Control', 'Schistosoma haematobium mainly affects the', '["Urinary bladder, causing terminal haematuria", "Liver only", "Eyes", "Lungs"]'::jsonb, 0, '✔ Urinary bladder, causing terminal haematuria: Larvae from snails in fresh water penetrate the skin; chronic infection is linked to bladder cancer.

Why the other options are wrong:
✘ Liver only: S. mansoni affects the intestines and liver.
✘ Lungs: Lung disease is not the main feature.
✘ Eyes: Onchocerca causes river blindness.'),
('GNS 124 · Microbiology & Infection Control', 'River blindness is caused by', '["Onchocerca volvulus transmitted by the blackfly (Simulium)", "Loa loa transmitted by the tsetse fly", "Chlamydia trachomatis", "Wuchereria bancrofti"]'::jsonb, 0, '✔ Onchocerca volvulus transmitted by the blackfly (Simulium): Microfilariae cause itching skin and eye damage; ivermectin treats it.

Why the other options are wrong:
✘ Chlamydia trachomatis: This causes trachoma, a different blinding disease.
✘ Loa loa transmitted by the tsetse fly: Loa loa is spread by Chrysops flies; the tsetse fly spreads sleeping sickness.
✘ Wuchereria bancrofti: This causes lymphatic filariasis.'),
('GNS 124 · Microbiology & Infection Control', 'Sleeping sickness (African trypanosomiasis) is transmitted by the', '["Tsetse fly", "Sandfly", "Reduviid (kissing) bug", "Housefly"]'::jsonb, 0, '✔ Tsetse fly: It carries Trypanosoma brucei.

Why the other options are wrong:
✘ Sandfly: Sandflies transmit leishmaniasis.
✘ Housefly: Houseflies mechanically carry diarrhoeal germs.
✘ Reduviid (kissing) bug: This transmits Chagas disease in Latin America.'),
('GNS 124 · Microbiology & Infection Control', 'Exotoxins are', '["Part of the Gram-negative cell wall released on death", "Proteins secreted by living bacteria", "Harmless to humans", "Produced only by viruses"]'::jsonb, 1, '✔ Proteins secreted by living bacteria: Examples are tetanus, diphtheria and cholera toxins; they can be made into toxoid vaccines.

Why the other options are wrong:
✘ Part of the Gram-negative cell wall released on death: That describes endotoxin (lipopolysaccharide).
✘ Produced only by viruses: Viruses do not produce exotoxins in this sense.
✘ Harmless to humans: Exotoxins are among the most potent poisons known.'),
('GNS 124 · Microbiology & Infection Control', 'A toxoid is a', '["Toxin made harmless but still able to stimulate immunity", "Ready-made antibody", "Antibiotic", "Live attenuated organism"]'::jsonb, 0, '✔ Toxin made harmless but still able to stimulate immunity: Tetanus and diphtheria vaccines are toxoids.

Why the other options are wrong:
✘ Live attenuated organism: That is a live vaccine such as measles or oral polio.
✘ Ready-made antibody: That is antitoxin or immunoglobulin.
✘ Antibiotic: A toxoid is not a drug that kills bacteria.'),
('GNS 124 · Microbiology & Infection Control', 'The BCG vaccine is given to protect against', '["Measles", "Poliomyelitis", "Hepatitis B", "Severe forms of tuberculosis in children"]'::jsonb, 3, '✔ Severe forms of tuberculosis in children: It is a live attenuated vaccine given intradermally at birth in Nigeria.

Why the other options are wrong:
✘ Poliomyelitis: OPV and IPV protect against polio.
✘ Hepatitis B: Hepatitis B vaccine is a separate vaccine given at birth.
✘ Measles: Measles vaccine is given at 9 months.'),
('GNS 124 · Microbiology & Infection Control', 'The organism commonly causing urinary tract infection in women is', '["Mycobacterium tuberculosis", "Clostridium tetani", "Treponema pallidum", "Escherichia coli"]'::jsonb, 3, '✔ Escherichia coli: Bowel flora ascend the short female urethra.

Why the other options are wrong:
✘ Mycobacterium tuberculosis: Renal TB is uncommon.
✘ Treponema pallidum: This causes syphilis.
✘ Clostridium tetani: This causes tetanus.'),
('GNS 124 · Microbiology & Infection Control', 'Normal flora are', '["Always pathogenic organisms", "Only present in sick people", "Microorganisms that live on the body without causing disease and protect it", "Only found in the blood"]'::jsonb, 2, '✔ Microorganisms that live on the body without causing disease and protect it: They compete with pathogens; antibiotics that kill them can allow overgrowth of Candida or C. difficile.

Why the other options are wrong:
✘ Always pathogenic organisms: Normal flora are usually harmless.
✘ Only found in the blood: Healthy blood is sterile.
✘ Only present in sick people: Everyone carries normal flora.'),
('GNS 124 · Microbiology & Infection Control', 'An infection acquired in hospital that was not present or incubating on admission is called', '["Congenital infection", "Iatrogenic disease", "Nosocomial (healthcare-associated) infection", "Endemic infection"]'::jsonb, 2, '✔ Nosocomial (healthcare-associated) infection: It usually appears 48 hours or more after admission.

Why the other options are wrong:
✘ Iatrogenic disease: Iatrogenic means caused by treatment, which is broader than infection.
✘ Endemic infection: Endemic means constantly present in a community.
✘ Congenital infection: This is acquired before birth.'),
('GNS 112/227 · Nutrition & Dietetics', 'The deficiency of vitamin A first presents as', '["Pellagra", "Night blindness", "Rickets", "Scurvy"]'::jsonb, 1, '✔ Night blindness: Rhodopsin in the rods needs vitamin A; later signs are Bitot''s spots, xerophthalmia and keratomalacia.

Why the other options are wrong:
✘ Scurvy: Scurvy is vitamin C deficiency.
✘ Rickets: Rickets is vitamin D deficiency.
✘ Pellagra: Pellagra is niacin deficiency.'),
('GNS 112/227 · Nutrition & Dietetics', 'Bleeding gums, poor wound healing and perifollicular haemorrhages suggest deficiency of', '["Vitamin E", "Vitamin B1", "Vitamin C", "Vitamin K"]'::jsonb, 2, '✔ Vitamin C: Ascorbic acid is needed for collagen synthesis.

Why the other options are wrong:
✘ Vitamin K: Vitamin K deficiency causes bleeding from clotting failure, not gum swelling and poor healing.
✘ Vitamin B1: Thiamine deficiency causes beriberi.
✘ Vitamin E: Vitamin E deficiency causes neuropathy and haemolysis.'),
('GNS 112/227 · Nutrition & Dietetics', 'The three Ds of pellagra are', '["Dyspnoea, dysphagia and dysuria", "Dermatitis, diarrhoea and dementia", "Dehydration, delirium and diabetes", "Deafness, diplopia and dizziness"]'::jsonb, 1, '✔ Dermatitis, diarrhoea and dementia: Pellagra is niacin (B3) deficiency, seen in maize-dependent diets; untreated it leads to death.

Why the other options are wrong:
✘ Dehydration, delirium and diabetes: These are not the features of pellagra.
✘ Dyspnoea, dysphagia and dysuria: These are unrelated symptoms.
✘ Deafness, diplopia and dizziness: These are not pellagra features.'),
('GNS 112/227 · Nutrition & Dietetics', 'Beriberi is caused by deficiency of', '["Cobalamin (B12)", "Thiamine (vitamin B1)", "Riboflavin (B2)", "Pyridoxine (B6)"]'::jsonb, 1, '✔ Thiamine (vitamin B1): It is common with polished rice and alcoholism; wet beriberi causes heart failure, dry beriberi neuropathy.

Why the other options are wrong:
✘ Riboflavin (B2): Riboflavin deficiency causes angular stomatitis and cheilosis.
✘ Pyridoxine (B6): B6 deficiency causes neuropathy, especially with isoniazid.
✘ Cobalamin (B12): B12 deficiency causes pernicious anaemia.'),
('GNS 112/227 · Nutrition & Dietetics', 'Wernicke''s encephalopathy in alcoholics is prevented by giving', '["Thiamine before glucose", "Folic acid alone", "Iron", "Vitamin K"]'::jsonb, 0, '✔ Thiamine before glucose: Glucose without thiamine can precipitate confusion, ataxia and ophthalmoplegia.

Why the other options are wrong:
✘ Folic acid alone: Folate does not prevent Wernicke''s.
✘ Vitamin K: Vitamin K is for clotting.
✘ Iron: Iron has no role here.'),
('GNS 112/227 · Nutrition & Dietetics', 'Rickets in children is due to deficiency of', '["Vitamin D", "Iodine", "Vitamin A", "Vitamin C"]'::jsonb, 0, '✔ Vitamin D: It causes poor bone mineralisation, bowed legs, rickety rosary and delayed fontanelle closure.

Why the other options are wrong:
✘ Vitamin A: Vitamin A deficiency affects the eyes and immunity.
✘ Iodine: Iodine deficiency causes goitre and cretinism.
✘ Vitamin C: Vitamin C deficiency causes scurvy.'),
('GNS 112/227 · Nutrition & Dietetics', 'The vitamin synthesised in the skin on exposure to sunlight is', '["Vitamin B12", "Vitamin D", "Vitamin C", "Vitamin K"]'::jsonb, 1, '✔ Vitamin D: UVB converts 7-dehydrocholesterol to cholecalciferol, which the liver and kidney activate.

Why the other options are wrong:
✘ Vitamin C: Humans cannot synthesise vitamin C.
✘ Vitamin B12: B12 comes from animal foods.
✘ Vitamin K: Gut bacteria produce some vitamin K, not the skin.'),
('GNS 112/227 · Nutrition & Dietetics', 'The vitamin given to newborns at birth to prevent haemorrhagic disease is', '["Vitamin B6", "Vitamin K", "Vitamin A", "Vitamin D"]'::jsonb, 1, '✔ Vitamin K: Newborns have low stores and a sterile gut.

Why the other options are wrong:
✘ Vitamin A: Vitamin A supplements start at 6 months.
✘ Vitamin D: Vitamin D is not given to prevent bleeding.
✘ Vitamin B6: B6 has no role in clotting.'),
('GNS 112/227 · Nutrition & Dietetics', 'Kwashiorkor differs from marasmus mainly by the presence of', '["Severe wasting with no oedema", "Good appetite", "Normal serum albumin", "Oedema"]'::jsonb, 3, '✔ Oedema: Kwashiorkor is protein deficiency with oedema, flaky-paint skin, hair changes and a fatty liver.

Why the other options are wrong:
✘ Severe wasting with no oedema: That describes marasmus.
✘ Good appetite: Children with kwashiorkor are apathetic with poor appetite.
✘ Normal serum albumin: Albumin is low in kwashiorkor, causing oedema.'),
('GNS 112/227 · Nutrition & Dietetics', 'The first step in managing a child with severe acute malnutrition is to treat or prevent', '["Hypoglycaemia, hypothermia and dehydration", "Anaemia with a blood transfusion", "A high-protein diet immediately", "Iron supplementation from day one"]'::jsonb, 0, '✔ Hypoglycaemia, hypothermia and dehydration: WHO''s 10 steps start with these life-threatening problems before rebuilding.

Why the other options are wrong:
✘ Anaemia with a blood transfusion: Transfusion is only for very severe anaemia, given with care.
✘ Iron supplementation from day one: Iron is withheld until the child starts gaining weight.
✘ A high-protein diet immediately: Rapid high protein in the stabilisation phase can be fatal; F-75 is used first.'),
('GNS 112/227 · Nutrition & Dietetics', 'Iodine deficiency in pregnancy may cause in the baby', '["Spina bifida", "Cretinism", "Phenylketonuria", "Sickle cell disease"]'::jsonb, 1, '✔ Cretinism: Congenital hypothyroidism causes intellectual disability and stunting.

Why the other options are wrong:
✘ Phenylketonuria: This is a genetic enzyme defect.
✘ Spina bifida: This is linked to folate deficiency.
✘ Sickle cell disease: This is inherited.'),
('GNS 112/227 · Nutrition & Dietetics', 'Folic acid taken before conception and in early pregnancy prevents', '["Cleft palate entirely", "Down syndrome", "Neural tube defects", "Congenital syphilis"]'::jsonb, 2, '✔ Neural tube defects: 400 micrograms daily is recommended; higher doses for high-risk women.

Why the other options are wrong:
✘ Down syndrome: Down syndrome is chromosomal.
✘ Cleft palate entirely: Folate may reduce some clefts but its main proven role is NTDs.
✘ Congenital syphilis: Syphilis is prevented by screening and penicillin.'),
('GNS 112/227 · Nutrition & Dietetics', 'The main function of carbohydrates in the diet is to', '["Form hormones of the thyroid", "Provide vitamin C", "Build and repair tissues", "Provide energy"]'::jsonb, 3, '✔ Provide energy: Each gram gives about 4 kcal; glucose is the brain''s main fuel.

Why the other options are wrong:
✘ Build and repair tissues: That is the main role of protein.
✘ Form hormones of the thyroid: Thyroid hormones need iodine and tyrosine.
✘ Provide vitamin C: Some carbohydrate foods contain vitamins, but that is not the role of carbohydrate.'),
('GNS 112/227 · Nutrition & Dietetics', 'One gram of fat provides about', '["4 kcal", "2 kcal", "7 kcal", "9 kcal"]'::jsonb, 3, '✔ 9 kcal: Fat is the most energy-dense nutrient.

Why the other options are wrong:
✘ 4 kcal: This is the value for protein and carbohydrate.
✘ 7 kcal: This is the value for alcohol.
✘ 2 kcal: This is far too low.'),
('GNS 112/227 · Nutrition & Dietetics', 'An essential amino acid is one that', '["Is only needed in old age", "Is found only in plants", "Must be supplied in the diet because the body cannot make it", "Is made in the liver in large amounts"]'::jsonb, 2, '✔ Must be supplied in the diet because the body cannot make it: Examples are lysine, leucine and tryptophan.

Why the other options are wrong:
✘ Is made in the liver in large amounts: That describes a non-essential amino acid.
✘ Is only needed in old age: Essential amino acids are needed throughout life.
✘ Is found only in plants: They are found in both animal and plant foods.'),
('GNS 112/227 · Nutrition & Dietetics', 'Food with high biological value protein is', '["Maize alone", "Yam", "Egg", "Cassava"]'::jsonb, 2, '✔ Egg: Egg protein contains all essential amino acids in good proportions and is the reference protein.

Why the other options are wrong:
✘ Cassava: Cassava is mainly starch and very low in protein.
✘ Maize alone: Maize is low in lysine and tryptophan.
✘ Yam: Yam is mainly carbohydrate.'),
('GNS 112/227 · Nutrition & Dietetics', 'Dietary fibre helps to', '["Prevent constipation", "Increase blood cholesterol", "Provide most of the body''s energy", "Cause diarrhoea in everyone"]'::jsonb, 0, '✔ Prevent constipation: It adds bulk and holds water; it also lowers cholesterol and helps glucose control.

Why the other options are wrong:
✘ Cause diarrhoea in everyone: Fibre normalises bowel habit.
✘ Provide most of the body''s energy: Humans cannot digest most fibre.
✘ Increase blood cholesterol: Soluble fibre lowers cholesterol.'),
('GNS 112/227 · Nutrition & Dietetics', 'A low-sodium diet is mainly prescribed for patients with', '["Hypoglycaemia", "Burns in the acute phase", "Hypertension and heart failure", "Iron deficiency anaemia"]'::jsonb, 2, '✔ Hypertension and heart failure: Sodium retains water, which raises blood pressure and worsens oedema.

Why the other options are wrong:
✘ Hypoglycaemia: Hypoglycaemia needs glucose, not sodium restriction.
✘ Iron deficiency anaemia: This needs iron-rich foods.
✘ Burns in the acute phase: Burns patients need fluids and electrolytes replaced.'),
('GNS 112/227 · Nutrition & Dietetics', 'Patients with chronic kidney disease not on dialysis are usually advised to', '["Drink unlimited fluids", "Eat a high-protein diet", "Limit protein, potassium, phosphate and salt as advised", "Take extra potassium supplements"]'::jsonb, 2, '✔ Limit protein, potassium, phosphate and salt as advised: This reduces uraemia and electrolyte problems while maintaining enough energy.

Why the other options are wrong:
✘ Eat a high-protein diet: Excess protein increases urea load.
✘ Drink unlimited fluids: Fluid may need restriction if output is low.
✘ Take extra potassium supplements: Potassium can accumulate to dangerous levels.'),
('GNS 112/227 · Nutrition & Dietetics', 'Diet for a patient with hepatic encephalopathy should avoid', '["All vitamins", "All fluids", "Excess protein at one time, while still meeting needs", "All carbohydrates"]'::jsonb, 2, '✔ Excess protein at one time, while still meeting needs: Modern practice avoids heavy protein loads but does not starve the patient, as malnutrition worsens outcome.

Why the other options are wrong:
✘ All carbohydrates: Carbohydrates provide energy and spare protein.
✘ All fluids: Fluids are needed unless there is a specific restriction.
✘ All vitamins: Vitamin supplements (especially B vitamins) are often needed.'),
('GNS 112/227 · Nutrition & Dietetics', 'The best first food for a baby is', '["Cow''s milk", "Pap (ogi)", "Glucose water", "Breast milk"]'::jsonb, 3, '✔ Breast milk: It meets all needs for the first 6 months and protects against infection.

Why the other options are wrong:
✘ Glucose water: Pre-lacteal feeds are not recommended.
✘ Cow''s milk: Unmodified cow''s milk is unsuitable before 12 months.
✘ Pap (ogi): Complementary foods start at 6 months.'),
('GNS 112/227 · Nutrition & Dietetics', 'Complementary feeding should begin at', '["3 months", "6 months, with continued breastfeeding to 2 years or beyond", "6 weeks", "12 months"]'::jsonb, 1, '✔ 6 months, with continued breastfeeding to 2 years or beyond: At 6 months breast milk alone no longer meets energy, iron and zinc needs.

Why the other options are wrong:
✘ 6 weeks: Too early; it increases infection risk and shortens breastfeeding.
✘ 12 months: Too late; the baby will become malnourished.
✘ 3 months: Too early for most babies.'),
('GNS 112/227 · Nutrition & Dietetics', 'Obesity in adults is defined as a body mass index of', '["18.5–24.9 kg/m²", "25–29.9 kg/m²", "30 kg/m² or more", "Less than 18.5 kg/m²"]'::jsonb, 2, '✔ 30 kg/m² or more: BMI 25–29.9 is overweight and 18.5–24.9 is normal.

Why the other options are wrong:
✘ 18.5–24.9 kg/m²: This is normal.
✘ 25–29.9 kg/m²: This is overweight.
✘ Less than 18.5 kg/m²: This is underweight.'),
('GNS 112/227 · Nutrition & Dietetics', 'Body mass index is calculated as', '["Weight in pounds times height", "Weight in kg divided by height in metres squared", "Height divided by weight", "Waist divided by hip circumference"]'::jsonb, 1, '✔ Weight in kg divided by height in metres squared: For example, 70 kg ÷ (1.75 × 1.75) = 22.9.

Why the other options are wrong:
✘ Height divided by weight: This is not the formula.
✘ Weight in pounds times height: This is not the formula.
✘ Waist divided by hip circumference: That is the waist-hip ratio.'),
('GNS 112/227 · Nutrition & Dietetics', 'Iron absorption is increased when taken with', '["Vitamin C (e.g. orange juice)", "Antacids", "Tea", "Milk"]'::jsonb, 0, '✔ Vitamin C (e.g. orange juice): Ascorbic acid keeps iron in its ferrous form.

Why the other options are wrong:
✘ Tea: Tannins in tea reduce absorption.
✘ Milk: Calcium in milk reduces absorption.
✘ Antacids: Antacids reduce stomach acid needed for absorption.'),
('GNS 112/227 · Nutrition & Dietetics', 'A clear-fluid diet consists of', '["Rice and stew", "Water, clear broth, clear juice without pulp, and tea without milk", "Pureed meat and vegetables", "Milk, custard and ice cream"]'::jsonb, 1, '✔ Water, clear broth, clear juice without pulp, and tea without milk: It is used before investigations and early after surgery; it leaves little residue.

Why the other options are wrong:
✘ Milk, custard and ice cream: These are full fluids.
✘ Pureed meat and vegetables: These are a pureed diet.
✘ Rice and stew: This is a normal diet.'),
('GNS 112/227 · Nutrition & Dietetics', 'A gluten-free diet is the treatment for', '["Gout", "Peptic ulcer", "Diabetes mellitus", "Coeliac disease"]'::jsonb, 3, '✔ Coeliac disease: Gluten in wheat, barley and rye damages the small bowel villi.

Why the other options are wrong:
✘ Gout: Gout needs a low-purine diet and drugs.
✘ Peptic ulcer: There is no need to avoid gluten.
✘ Diabetes mellitus: Diabetes needs a balanced diet with controlled carbohydrate.'),
('GNS 112/227 · Nutrition & Dietetics', 'A low-purine diet is advised for', '["Phenylketonuria", "Gout", "Coeliac disease", "Rickets"]'::jsonb, 1, '✔ Gout: Purines break down to uric acid; organ meats, some seafood and alcohol are limited.

Why the other options are wrong:
✘ Coeliac disease: This needs a gluten-free diet.
✘ Phenylketonuria: This needs a low-phenylalanine diet.
✘ Rickets: This needs vitamin D and calcium.'),
('GNS 112/227 · Nutrition & Dietetics', 'In a diabetic diet, carbohydrates should be mainly', '["Complex, high-fibre carbohydrates spread through the day", "Simple sugars taken in large amounts", "Taken only once a day", "Avoided completely"]'::jsonb, 0, '✔ Complex, high-fibre carbohydrates spread through the day: They raise blood glucose slowly; refined sugars are limited.

Why the other options are wrong:
✘ Simple sugars taken in large amounts: These cause sharp glucose rises.
✘ Avoided completely: Carbohydrates are still needed for energy.
✘ Taken only once a day: Spreading intake avoids peaks and hypoglycaemia.'),
('GNS 112/227 · Nutrition & Dietetics', 'Enteral nutrition is preferred over parenteral nutrition when', '["The gut is functioning", "The patient has bowel obstruction", "Never; parenteral nutrition is always better", "The patient has paralytic ileus"]'::jsonb, 0, '✔ The gut is functioning: Using the gut keeps the mucosa healthy, has fewer infections and costs less.

Why the other options are wrong:
✘ The patient has bowel obstruction: The gut cannot be used in obstruction.
✘ The patient has paralytic ileus: The gut is not working in ileus.
✘ Never; parenteral nutrition is always better: Parenteral nutrition has more complications.'),
('GNS 112/227 · Nutrition & Dietetics', 'Before giving a nasogastric feed, tube position is best confirmed by', '["Asking the patient to swallow water", "Looking at the tube mark only", "Testing aspirate pH, which should be 5.5 or below", "Injecting air and listening (whoosh test)"]'::jsonb, 2, '✔ Testing aspirate pH, which should be 5.5 or below: The "whoosh" test is unreliable; X-ray is used if pH testing fails.

Why the other options are wrong:
✘ Injecting air and listening (whoosh test): This is no longer recommended as it can give false reassurance.
✘ Asking the patient to swallow water: This does not confirm position.
✘ Looking at the tube mark only: The mark helps but does not confirm gastric placement.'),
('GNS 112/227 · Nutrition & Dietetics', 'Refeeding syndrome is characterised by a dangerous fall in serum', '["Phosphate", "Sodium only", "Glucose", "Albumin"]'::jsonb, 0, '✔ Phosphate: Feeding a starved patient shifts phosphate, potassium and magnesium into cells, causing heart failure and arrhythmia.

Why the other options are wrong:
✘ Sodium only: Sodium and fluid retention occur, but low phosphate is the hallmark.
✘ Glucose: Glucose usually rises with feeding.
✘ Albumin: Albumin changes slowly and is not the problem.'),
('GNS 112/227 · Nutrition & Dietetics', 'The main dietary source of vitamin B12 is', '["Cassava", "Green leafy vegetables", "Animal foods such as meat, fish, eggs and milk", "Citrus fruits"]'::jsonb, 2, '✔ Animal foods such as meat, fish, eggs and milk: Strict vegans need supplements.

Why the other options are wrong:
✘ Green leafy vegetables: These provide folate, not B12.
✘ Citrus fruits: These provide vitamin C.
✘ Cassava: Cassava provides energy, not B12.'),
('GNS 112/227 · Nutrition & Dietetics', 'Goitre due to iodine deficiency is prevented at community level by', '["Fluoridation of water", "Adding vitamin A to sugar", "Iodisation of table salt", "Fortification of flour with iron"]'::jsonb, 2, '✔ Iodisation of table salt: Universal salt iodisation is the main public health measure.

Why the other options are wrong:
✘ Fluoridation of water: Fluoride prevents dental caries.
✘ Fortification of flour with iron: Iron fortification prevents anaemia.
✘ Adding vitamin A to sugar: Vitamin A fortification prevents vitamin A deficiency.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The best position for a patient in respiratory distress who is conscious is', '["Trendelenburg", "High Fowler''s (sitting upright, leaning forward if helpful)", "Supine flat", "Prone without support"]'::jsonb, 1, '✔ High Fowler''s (sitting upright, leaning forward if helpful): Sitting up lowers the diaphragm and increases lung expansion.

Why the other options are wrong:
✘ Supine flat: Lying flat pushes abdominal contents against the diaphragm.
✘ Trendelenburg: Head-down tilt worsens breathing.
✘ Prone without support: This restricts chest movement in a conscious breathless adult.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The classic sign of a tension pneumothorax is', '["Increased breath sounds on the affected side", "Dullness to percussion on the affected side", "Tracheal deviation towards the affected side", "Tracheal deviation away from the affected side with absent breath sounds and shock"]'::jsonb, 3, '✔ Tracheal deviation away from the affected side with absent breath sounds and shock: It needs immediate needle decompression, then a chest drain.

Why the other options are wrong:
✘ Tracheal deviation towards the affected side: Deviation towards occurs in collapse, not tension pneumothorax.
✘ Dullness to percussion on the affected side: Pneumothorax is hyper-resonant; dullness suggests fluid.
✘ Increased breath sounds on the affected side: Breath sounds are reduced or absent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In an underwater-seal chest drain, the bottle should be kept', '["Above the patient''s head", "Below the level of the chest at all times", "At chest level on the bed", "Clamped whenever the patient moves"]'::jsonb, 1, '✔ Below the level of the chest at all times: This stops water and air from siphoning back into the pleural space.

Why the other options are wrong:
✘ Above the patient''s head: Fluid would flow back into the chest.
✘ At chest level on the bed: It must be below chest level.
✘ Clamped whenever the patient moves: Routine clamping risks tension pneumothorax.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Swinging (tidalling) of the fluid in a chest drain tube indicates', '["There is a massive air leak", "The drain is blocked", "The tube is patent and in the pleural space", "The bottle is too full"]'::jsonb, 2, '✔ The tube is patent and in the pleural space: The level rises and falls with breathing; it stops if the lung re-expands or the tube is blocked or kinked.

Why the other options are wrong:
✘ The drain is blocked: A blocked drain stops swinging.
✘ There is a massive air leak: Continuous bubbling, not swinging, shows an air leak.
✘ The bottle is too full: Bottle volume does not cause swinging.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The definitive diagnostic test for pulmonary tuberculosis is', '["Sputum for AFB microscopy or GeneXpert with culture", "Blood glucose", "ECG", "Full blood count"]'::jsonb, 0, '✔ Sputum for AFB microscopy or GeneXpert with culture: Finding M. tuberculosis confirms the diagnosis; GeneXpert also detects rifampicin resistance.

Why the other options are wrong:
✘ Full blood count: This is non-specific.
✘ ECG: The ECG is not used to diagnose TB.
✘ Blood glucose: This screens for diabetes, a TB risk factor.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The intensive phase of treatment for new adult pulmonary TB usually uses', '["Rifampicin, isoniazid, pyrazinamide and ethambutol for 2 months", "Isoniazid alone for 6 months", "Streptomycin alone for a year", "Amoxicillin for one week"]'::jsonb, 0, '✔ Rifampicin, isoniazid, pyrazinamide and ethambutol for 2 months: This is followed by rifampicin and isoniazid for 4 months (2RHZE/4RH).

Why the other options are wrong:
✘ Streptomycin alone for a year: Single-drug therapy breeds resistance.
✘ Amoxicillin for one week: Amoxicillin does not treat TB.
✘ Isoniazid alone for 6 months: Isoniazid alone is preventive therapy, not treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on rifampicin should be told that', '["It causes black stools", "It turns the skin blue", "It must be stopped once cough improves", "Urine, tears and sweat may turn orange-red"]'::jsonb, 3, '✔ Urine, tears and sweat may turn orange-red: This is harmless; it can stain contact lenses. Rifampicin also reduces the effect of the contraceptive pill.

Why the other options are wrong:
✘ It causes black stools: Black stools come from iron or bleeding.
✘ It must be stopped once cough improves: Stopping early causes relapse and resistance.
✘ It turns the skin blue: It does not.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pyridoxine (vitamin B6) is given with isoniazid to prevent', '["Peripheral neuropathy", "Hepatitis", "Optic neuritis", "Orange urine"]'::jsonb, 0, '✔ Peripheral neuropathy: Isoniazid increases B6 excretion; tingling and numbness can follow.

Why the other options are wrong:
✘ Hepatitis: B6 does not prevent liver toxicity.
✘ Optic neuritis: This is a side effect of ethambutol.
✘ Orange urine: This is caused by rifampicin and is harmless.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ethambutol may cause', '["Orange urine", "Optic neuritis with loss of red-green colour vision", "Gout only", "Deafness"]'::jsonb, 1, '✔ Optic neuritis with loss of red-green colour vision: Visual acuity and colour vision should be checked.

Why the other options are wrong:
✘ Deafness: Deafness is caused by streptomycin.
✘ Gout only: Pyrazinamide raises uric acid.
✘ Orange urine: That is rifampicin.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main cause of chronic obstructive pulmonary disease is', '["High salt intake", "Cigarette smoking", "Vitamin C deficiency", "Malaria"]'::jsonb, 1, '✔ Cigarette smoking: Smoke damages airways and alveoli; indoor biomass smoke is another major cause in Nigeria.

Why the other options are wrong:
✘ Vitamin C deficiency: This is not a cause of COPD.
✘ Malaria: Malaria does not cause COPD.
✘ High salt intake: Salt affects blood pressure, not airways.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Oxygen for a patient with COPD and chronic CO2 retention should usually aim for saturations of', '["88–92%", "100% at all costs", "Oxygen is never given in COPD", "70–75%"]'::jsonb, 0, '✔ 88–92%: Over-oxygenation can worsen hypercapnia; controlled oxygen via Venturi mask is used.

Why the other options are wrong:
✘ 100% at all costs: High oxygen can raise CO2 and cause drowsiness.
✘ 70–75%: This is dangerous hypoxaemia.
✘ Oxygen is never given in COPD: Hypoxaemic COPD patients need oxygen, carefully titrated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Why is a COPD patient taught to breathe out through pursed lips?', '["Raising carbon dioxide on purpose", "Increasing the respiratory rate", "Strengthening the biceps", "Keeping airways open and prolonging expiration"]'::jsonb, 3, '✔ Keeping airways open and prolonging expiration: It reduces air trapping and breathlessness.

Why the other options are wrong:
✘ Increasing the respiratory rate: It slows the rate.
✘ Raising carbon dioxide on purpose: It helps exhale CO2.
✘ Strengthening the biceps: It is a breathing technique.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A wheeze is produced by', '["Air flowing through narrowed airways", "Obstruction of the upper airway at the larynx", "Fluid in the alveoli", "Inflamed pleura rubbing together"]'::jsonb, 0, '✔ Air flowing through narrowed airways: It is typical of asthma and COPD; it is usually loudest on expiration.

Why the other options are wrong:
✘ Fluid in the alveoli: This gives crackles (crepitations).
✘ Inflamed pleura rubbing together: This gives a pleural rub.
✘ Obstruction of the upper airway at the larynx: This gives stridor, an inspiratory sound.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In an acute asthma attack, the first-line drug is', '["Cough suppressants", "Propranolol", "Oral antibiotics", "Inhaled short-acting beta-2 agonist (salbutamol)"]'::jsonb, 3, '✔ Inhaled short-acting beta-2 agonist (salbutamol): It relaxes bronchial smooth muscle within minutes; oxygen and steroids are added.

Why the other options are wrong:
✘ Oral antibiotics: Asthma is not primarily infective.
✘ Propranolol: Beta blockers can provoke bronchospasm and are contraindicated.
✘ Cough suppressants: These do not relieve bronchospasm.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A silent chest in a patient with acute severe asthma means', '["Life-threatening asthma with very little air movement", "The attack is resolving", "The patient is asleep", "Pneumothorax only"]'::jsonb, 0, '✔ Life-threatening asthma with very little air movement: It needs urgent senior help; the patient is tiring.

Why the other options are wrong:
✘ The attack is resolving: It is the opposite.
✘ The patient is asleep: It is a danger sign, not rest.
✘ Pneumothorax only: A silent chest is a sign of severe bronchospasm.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Patients using inhaled corticosteroids should rinse the mouth after each dose to prevent', '["Tooth decay from sugar", "Bleeding gums", "Bronchospasm", "Oral candidiasis"]'::jsonb, 3, '✔ Oral candidiasis: Steroid deposited in the mouth encourages thrush and hoarseness.

Why the other options are wrong:
✘ Tooth decay from sugar: Inhalers do not contain sugar.
✘ Bleeding gums: Inhaled steroids do not cause this.
✘ Bronchospasm: Rinsing has no effect on the airways.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pneumonia caused most commonly in the community is due to', '["Neisseria meningitidis", "Mycobacterium leprae", "Clostridium tetani", "Streptococcus pneumoniae"]'::jsonb, 3, '✔ Streptococcus pneumoniae: The pneumococcus is the commonest cause of community-acquired pneumonia.

Why the other options are wrong:
✘ Mycobacterium leprae: This causes leprosy.
✘ Clostridium tetani: This causes tetanus.
✘ Neisseria meningitidis: This causes meningitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Chest physiotherapy with postural drainage is most useful for', '["Tension pneumothorax", "Acute myocardial infarction", "Bronchiectasis and cystic fibrosis", "Pulmonary embolism"]'::jsonb, 2, '✔ Bronchiectasis and cystic fibrosis: It drains thick secretions from dilated airways.

Why the other options are wrong:
✘ Pulmonary embolism: It does not help and may be harmful.
✘ Tension pneumothorax: This needs decompression.
✘ Acute myocardial infarction: It is not indicated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before suctioning a tracheostomy, the nurse should', '["Use a clean but non-sterile catheter for each pass in a fresh tracheostomy", "Suction for at least 30 seconds", "Apply suction while inserting the catheter", "Pre-oxygenate the patient"]'::jsonb, 3, '✔ Pre-oxygenate the patient: Suction removes oxygen; pre-oxygenation prevents hypoxia.

Why the other options are wrong:
✘ Apply suction while inserting the catheter: Suction is applied only on withdrawal.
✘ Suction for at least 30 seconds: Each pass should be no more than 10–15 seconds.
✘ Use a clean but non-sterile catheter for each pass in a fresh tracheostomy: Sterile technique is used.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A spare tracheostomy tube and tracheal dilators are kept at the bedside to', '["Allow rapid reinsertion if the tube is dislodged", "Feed the patient", "Suction the stomach", "Measure urine output"]'::jsonb, 0, '✔ Allow rapid reinsertion if the tube is dislodged: An accidental decannulation can quickly cause airway loss.

Why the other options are wrong:
✘ Measure urine output: They are airway equipment.
✘ Suction the stomach: Tracheostomy tubes are for the airway.
✘ Feed the patient: Feeding uses NG or gastrostomy tubes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haemoptysis means', '["Coughing up blood from the lungs or airways", "Vomiting blood", "Nose bleeding", "Blood in the urine"]'::jsonb, 0, '✔ Coughing up blood from the lungs or airways: It may be bright red and frothy, unlike haematemesis.

Why the other options are wrong:
✘ Vomiting blood: That is haematemesis.
✘ Blood in the urine: That is haematuria.
✘ Nose bleeding: That is epistaxis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The best way to measure oxygen and carbon dioxide levels accurately in a critically ill patient is', '["Counting the respiratory rate", "A chest X-ray", "Pulse oximetry alone", "Arterial blood gas analysis"]'::jsonb, 3, '✔ Arterial blood gas analysis: It measures PaO2, PaCO2, pH and bicarbonate.

Why the other options are wrong:
✘ Pulse oximetry alone: It shows saturation only and nothing about CO2.
✘ Counting the respiratory rate: This is a clinical sign, not a measurement of gases.
✘ A chest X-ray: An X-ray shows structure, not gases.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Normal arterial pH is', '["6.8–7.0", "7.5–7.6", "7.0–7.2", "7.35–7.45"]'::jsonb, 3, '✔ 7.35–7.45: Below 7.35 is acidosis; above 7.45 is alkalosis.

Why the other options are wrong:
✘ 6.8–7.0: This is incompatible with life.
✘ 7.0–7.2: This is severe acidosis.
✘ 7.5–7.6: This is alkalosis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with pH 7.28, PaCO2 high and normal bicarbonate has', '["Respiratory alkalosis", "Metabolic alkalosis", "Metabolic acidosis", "Uncompensated respiratory acidosis"]'::jsonb, 3, '✔ Uncompensated respiratory acidosis: Low pH with high CO2 means CO2 retention, e.g. from hypoventilation.

Why the other options are wrong:
✘ Metabolic alkalosis: Alkalosis has a high pH.
✘ Metabolic acidosis: The primary problem would be low bicarbonate.
✘ Respiratory alkalosis: That is high pH with low CO2.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Incentive spirometry after abdominal surgery mainly prevents', '["Deep vein thrombosis", "Atelectasis and chest infection", "Urinary retention", "Wound dehiscence"]'::jsonb, 1, '✔ Atelectasis and chest infection: Deep breaths re-expand alveoli that collapse with pain and shallow breathing.

Why the other options are wrong:
✘ Wound dehiscence: Supporting the wound helps that.
✘ Deep vein thrombosis: Leg exercises and anticoagulants prevent DVT.
✘ Urinary retention: Ambulation and catheter care help that.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pleural effusion on percussion gives a', '["Stony dull note", "Resonant note", "Hyper-resonant note", "Tympanic note"]'::jsonb, 0, '✔ Stony dull note: Fluid makes the note very dull; breath sounds are reduced.

Why the other options are wrong:
✘ Hyper-resonant note: That is pneumothorax.
✘ Resonant note: That is normal lung.
✘ Tympanic note: That is over a gas-filled bowel.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest presenting symptom of lung cancer is', '["Jaundice", "A persistent cough", "Polyuria", "Bone pain at diagnosis in most cases"]'::jsonb, 1, '✔ A persistent cough: Haemoptysis, weight loss and breathlessness may follow; smoking is the main cause.

Why the other options are wrong:
✘ Jaundice: Jaundice is not typical unless there is liver spread.
✘ Polyuria: This is not a feature.
✘ Bone pain at diagnosis in most cases: Bone metastases cause pain, but cough is commoner.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a nosebleed should be positioned', '["Standing on one leg", "Lying flat with the head tilted back", "Head between the knees", "Sitting up, leaning forward, pinching the soft part of the nose for 10–15 minutes"]'::jsonb, 3, '✔ Sitting up, leaning forward, pinching the soft part of the nose for 10–15 minutes: Leaning forward stops blood going down the throat.

Why the other options are wrong:
✘ Lying flat with the head tilted back: Blood is swallowed or aspirated.
✘ Head between the knees: This raises venous pressure.
✘ Standing on one leg: This has no benefit.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Diphtheria is suspected when a child has a sore throat with', '["White patches that wipe off easily", "Copious watery nasal discharge only", "A grey adherent membrane on the tonsils and a bull neck", "A strawberry tongue only"]'::jsonb, 2, '✔ A grey adherent membrane on the tonsils and a bull neck: Removing the membrane causes bleeding; antitoxin and antibiotics are needed.

Why the other options are wrong:
✘ White patches that wipe off easily: That suggests thrush.
✘ Copious watery nasal discharge only: This is a common cold.
✘ A strawberry tongue only: This occurs in scarlet fever and Kawasaki disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pertussis (whooping cough) is characterised by', '["A barking cough with stridor", "Painless rusty sputum", "Wheeze that responds to salbutamol", "Paroxysms of coughing ending in an inspiratory whoop and vomiting"]'::jsonb, 3, '✔ Paroxysms of coughing ending in an inspiratory whoop and vomiting: The pentavalent vaccine protects against it.

Why the other options are wrong:
✘ A barking cough with stridor: That is croup.
✘ Painless rusty sputum: Rusty sputum suggests pneumococcal pneumonia.
✘ Wheeze that responds to salbutamol: That suggests asthma.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Alma-Ata Declaration on primary health care was made in', '["1978", "1948", "2000", "1988"]'::jsonb, 0, '✔ 1978: It declared "Health for All by the year 2000" through primary health care.

Why the other options are wrong:
✘ 1948: This was the year WHO was founded.
✘ 1988: This was the year of Nigeria''s national health policy and the Bamako Initiative.
✘ 2000: This was the year of the Millennium Development Goals.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A core principle of primary health care is', '["Hospital-centred specialist care", "Expensive imported technology", "Community participation", "Free care only for the rich"]'::jsonb, 2, '✔ Community participation: Others are equity, intersectoral collaboration, appropriate technology and a focus on prevention.

Why the other options are wrong:
✘ Hospital-centred specialist care: PHC is community-based and first contact.
✘ Free care only for the rich: PHC is for everyone, with priority for the poor.
✘ Expensive imported technology: PHC uses appropriate, affordable technology.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is NOT an element of primary health care?', '["Safe water and basic sanitation", "Provision of essential drugs", "Immunisation against major infectious diseases", "Open-heart surgery"]'::jsonb, 3, '✔ Open-heart surgery: Elements include health education, food and nutrition, safe water and sanitation, MCH and family planning, immunisation, endemic disease control, treatment of common illness and essential drugs.

Why the other options are wrong:
✘ Immunisation against major infectious diseases: This is an element.
✘ Provision of essential drugs: This is an element.
✘ Safe water and basic sanitation: This is an element.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Bamako Initiative (1987) aimed to', '["Close rural health centres", "Eradicate smallpox", "Make all health care free", "Revitalise PHC through community financing and a revolving fund for essential drugs"]'::jsonb, 3, '✔ Revitalise PHC through community financing and a revolving fund for essential drugs: Communities co-manage and contribute so drugs remain available.

Why the other options are wrong:
✘ Eradicate smallpox: Smallpox was eradicated by 1980.
✘ Make all health care free: It introduced community cost-sharing.
✘ Close rural health centres: It aimed to strengthen them.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Incidence refers to', '["Deaths from a disease divided by cases", "The number of new cases occurring in a population during a given period", "All existing cases at a point in time", "Total population size"]'::jsonb, 1, '✔ The number of new cases occurring in a population during a given period: Prevalence counts all existing cases at a time.

Why the other options are wrong:
✘ All existing cases at a point in time: That is prevalence.
✘ Deaths from a disease divided by cases: That is the case fatality rate.
✘ Total population size: This is the denominator, not incidence.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Infant mortality rate is the number of deaths of babies under one year per', '["100,000 live births", "1000 live births in the same year", "1000 population", "100 pregnancies"]'::jsonb, 1, '✔ 1000 live births in the same year: It is a sensitive indicator of a community''s health.

Why the other options are wrong:
✘ 100,000 live births: This denominator is used for maternal mortality ratio.
✘ 1000 population: This is the crude death rate.
✘ 100 pregnancies: This is not the definition.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Maternal mortality ratio is expressed per', '["1000 live births", "100 deliveries", "100,000 live births", "1000 women of reproductive age"]'::jsonb, 2, '✔ 100,000 live births: It counts deaths in pregnancy or within 42 days after it from pregnancy-related causes.

Why the other options are wrong:
✘ 1000 live births: This is for infant mortality.
✘ 1000 women of reproductive age: This is the maternal mortality rate, a different measure.
✘ 100 deliveries: This is not used.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which statement best defines an epidemic?', '["The occurrence of cases clearly in excess of normal expectancy in a community", "Constant presence of a disease in an area", "Occasional scattered cases", "A disease in animals"]'::jsonb, 0, '✔ The occurrence of cases clearly in excess of normal expectancy in a community: An epidemic across countries or continents is a pandemic.

Why the other options are wrong:
✘ Constant presence of a disease in an area: That is endemic.
✘ Occasional scattered cases: That is sporadic.
✘ A disease in animals: That is an epizootic.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Diseases transmitted from animals to humans are called', '["Nosocomial infections", "Iatrogenic diseases", "Zoonoses", "Congenital diseases"]'::jsonb, 2, '✔ Zoonoses: Examples are rabies, Lassa fever and anthrax.

Why the other options are wrong:
✘ Nosocomial infections: These are hospital-acquired.
✘ Iatrogenic diseases: These are caused by treatment.
✘ Congenital diseases: These are present from birth.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The reservoir of Lassa fever is the', '["Bat only", "Multimammate rat (Mastomys natalensis)", "Dog", "Mosquito"]'::jsonb, 1, '✔ Multimammate rat (Mastomys natalensis): Humans are infected by food or dust contaminated with rat urine or droppings, and person to person by body fluids.

Why the other options are wrong:
✘ Dog: Dogs transmit rabies.
✘ Mosquito: Mosquitoes do not carry Lassa virus.
✘ Bat only: Bats are linked to Ebola, not Lassa.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The drug used to treat Lassa fever early is', '["Metronidazole", "Penicillin", "Chloroquine", "Ribavirin"]'::jsonb, 3, '✔ Ribavirin: It is most effective when started within 6 days of illness onset.

Why the other options are wrong:
✘ Chloroquine: This is an antimalarial.
✘ Penicillin: Penicillin does not act on viruses.
✘ Metronidazole: This treats anaerobes and protozoa.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The cold chain is', '["A method of cooling patients with fever", "The system of keeping vaccines at the correct temperature from manufacture to use", "A refrigerator for food", "Storage of vaccines in direct sunlight"]'::jsonb, 1, '✔ The system of keeping vaccines at the correct temperature from manufacture to use: Most vaccines are stored at +2 to +8 °C.

Why the other options are wrong:
✘ A method of cooling patients with fever: This is tepid sponging or cooling.
✘ A refrigerator for food: The cold chain refers to vaccines.
✘ Storage of vaccines in direct sunlight: Heat and light destroy vaccines.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Most vaccines in the health facility refrigerator are stored at', '["Room temperature", "+15 to +25 °C", "+2 to +8 °C", "−20 °C for all vaccines"]'::jsonb, 2, '✔ +2 to +8 °C: Freezing damages vaccines such as pentavalent, hepatitis B, tetanus toxoid and IPV.

Why the other options are wrong:
✘ −20 °C for all vaccines: Only some vaccines (e.g. OPV at higher levels) are kept frozen.
✘ Room temperature: This destroys potency.
✘ +15 to +25 °C: This is too warm.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The shake test is used to check whether a vaccine has been', '["Damaged by freezing", "Exposed to heat", "Mixed with the wrong diluent", "Contaminated by bacteria"]'::jsonb, 0, '✔ Damaged by freezing: A frozen vaccine forms sediment that settles faster than a control.

Why the other options are wrong:
✘ Exposed to heat: The vaccine vial monitor shows heat exposure.
✘ Mixed with the wrong diluent: This is not what the shake test detects.
✘ Contaminated by bacteria: The shake test does not detect contamination.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The vaccine vial monitor (VVM) indicates', '["The expiry date only", "Cumulative heat exposure of the vaccine", "Freezing damage", "The number of doses given"]'::jsonb, 1, '✔ Cumulative heat exposure of the vaccine: If the inner square matches or is darker than the outer circle, do not use the vaccine.

Why the other options are wrong:
✘ Freezing damage: The shake test detects freezing.
✘ The expiry date only: Expiry dates are printed separately.
✘ The number of doses given: It does not count doses.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In Nigeria''s routine schedule, the vaccines given at birth are', '["Tetanus toxoid", "Measles and yellow fever", "Pentavalent and PCV", "BCG, OPV0 and hepatitis B birth dose"]'::jsonb, 3, '✔ BCG, OPV0 and hepatitis B birth dose: Pentavalent, PCV, OPV and rotavirus start at 6 weeks.

Why the other options are wrong:
✘ Measles and yellow fever: These are given at 9 months.
✘ Pentavalent and PCV: These start at 6 weeks.
✘ Tetanus toxoid: TT/Td is given to women of childbearing age.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Measles and yellow fever vaccines are given at', '["6 weeks", "5 years", "9 months", "Birth"]'::jsonb, 2, '✔ 9 months: Maternal antibodies interfere with measles vaccine before this; a second measles dose is given at 15 months.

Why the other options are wrong:
✘ Birth: These are not given at birth.
✘ 6 weeks: Pentavalent, PCV and OPV are given at 6 weeks.
✘ 5 years: These are given in infancy.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The pentavalent vaccine protects against', '["Diphtheria, pertussis, tetanus, hepatitis B and Haemophilus influenzae type b", "Yellow fever and meningitis", "Malaria, typhoid and cholera", "Measles, mumps, rubella, polio and TB"]'::jsonb, 0, '✔ Diphtheria, pertussis, tetanus, hepatitis B and Haemophilus influenzae type b: It is given at 6, 10 and 14 weeks.

Why the other options are wrong:
✘ Measles, mumps, rubella, polio and TB: These are other vaccines.
✘ Malaria, typhoid and cholera: These are not in pentavalent.
✘ Yellow fever and meningitis: These are separate vaccines.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Oral rehydration solution is used to', '["Kill bacteria in the gut", "Stop diarrhoea immediately", "Prevent and treat dehydration from diarrhoea", "Replace blood after haemorrhage"]'::jsonb, 2, '✔ Prevent and treat dehydration from diarrhoea: Glucose helps sodium and water absorption in the gut.

Why the other options are wrong:
✘ Stop diarrhoea immediately: ORS replaces losses; zinc helps shorten the episode.
✘ Kill bacteria in the gut: ORS has no antibacterial action.
✘ Replace blood after haemorrhage: Blood loss needs blood or IV fluids.'),
('GNS 123–313 · Primary Health Care & Community Health', 'For how long is zinc given to a child with acute diarrhoea?', '["Never; zinc worsens diarrhoea", "10–14 days", "Six months", "One day only"]'::jsonb, 1, '✔ 10–14 days: It shortens the episode and reduces recurrence over the next months.

Why the other options are wrong:
✘ One day only: One dose is not enough.
✘ Six months: This is far too long.
✘ Never; zinc worsens diarrhoea: Zinc is recommended by WHO.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Home-made salt–sugar solution is prepared with', '["Half a level teaspoon of salt and six level teaspoons of sugar in one litre of clean water", "Salt only in milk", "Sugar only in water", "Two tablespoons of salt and one of sugar in a cup of water"]'::jsonb, 0, '✔ Half a level teaspoon of salt and six level teaspoons of sugar in one litre of clean water: Too much salt is dangerous, so accurate measures are taught.

Why the other options are wrong:
✘ Two tablespoons of salt and one of sugar in a cup of water: This is dangerously salty.
✘ Sugar only in water: Sodium is needed for absorption.
✘ Salt only in milk: This is not ORS.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The most effective way to control malaria at community level includes', '["Keeping water in uncovered containers", "Giving everyone chloroquine weekly", "Burning all bushes yearly", "Sleeping under long-lasting insecticidal nets and prompt treatment with ACTs"]'::jsonb, 3, '✔ Sleeping under long-lasting insecticidal nets and prompt treatment with ACTs: These, with IPTp in pregnancy and environmental control, reduce transmission.

Why the other options are wrong:
✘ Giving everyone chloroquine weekly: Chloroquine resistance is widespread.
✘ Keeping water in uncovered containers: This breeds mosquitoes.
✘ Burning all bushes yearly: This is not effective control.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The safe distance between a pit latrine and a well should be at least', '["1 metre", "3 metres", "It does not matter", "30 metres"]'::jsonb, 3, '✔ 30 metres: This reduces faecal contamination of groundwater; the latrine should also be downhill.

Why the other options are wrong:
✘ 3 metres: This is far too close.
✘ 1 metre: This is far too close.
✘ It does not matter: Proximity contaminates the water supply.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The simplest household method of making water safe to drink is', '["Boiling it for at least one minute (rolling boil)", "Stirring it", "Adding salt", "Leaving it in the sun for an hour in a dark bottle"]'::jsonb, 0, '✔ Boiling it for at least one minute (rolling boil): Boiling kills most pathogens.

Why the other options are wrong:
✘ Leaving it in the sun for an hour in a dark bottle: Solar disinfection needs clear bottles and about six hours.
✘ Adding salt: Salt does not disinfect water.
✘ Stirring it: Stirring does nothing to germs.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Health education is most effective when it', '["Blames people for their illness", "Uses only technical medical language", "Is given once only", "Involves the community and builds on their beliefs and needs"]'::jsonb, 3, '✔ Involves the community and builds on their beliefs and needs: People adopt behaviour they understand and help to design.

Why the other options are wrong:
✘ Uses only technical medical language: This confuses people.
✘ Blames people for their illness: Blame causes resistance.
✘ Is given once only: Repetition and follow-up reinforce learning.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The home visit in community nursing is mainly to', '["Inspect the family''s wealth", "Replace hospital admission in every case", "Collect fees", "Assess the family in its own setting and give care and education"]'::jsonb, 3, '✔ Assess the family in its own setting and give care and education: It shows the real living conditions that affect health.

Why the other options are wrong:
✘ Inspect the family''s wealth: This is not the purpose.
✘ Collect fees: This is not the purpose.
✘ Replace hospital admission in every case: Some patients need hospital care.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The level of prevention that aims to stop disease before it starts is', '["Quaternary prevention", "Tertiary prevention", "Primary prevention", "Secondary prevention"]'::jsonb, 2, '✔ Primary prevention: Examples are immunisation, health education and safe water.

Why the other options are wrong:
✘ Secondary prevention: This is early detection and prompt treatment, e.g. screening.
✘ Tertiary prevention: This limits disability and rehabilitates.
✘ Quaternary prevention: This protects patients from over-medicalisation.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Screening for cervical cancer with a Pap smear is an example of', '["Tertiary prevention", "Secondary prevention", "Primary prevention", "Health promotion only"]'::jsonb, 1, '✔ Secondary prevention: It detects pre-cancer early so it can be treated.

Why the other options are wrong:
✘ Primary prevention: HPV vaccination is the primary prevention.
✘ Tertiary prevention: This would be rehabilitation after treatment.
✘ Health promotion only: Screening is early detection, not general promotion.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A community diagnosis is', '["The diagnosis of one patient at home", "Treating everyone with antibiotics", "An assessment of a community''s health needs, problems and resources", "A laboratory test done in the village"]'::jsonb, 2, '✔ An assessment of a community''s health needs, problems and resources: It guides planning of community health programmes.

Why the other options are wrong:
✘ The diagnosis of one patient at home: This is individual diagnosis.
✘ A laboratory test done in the village: Lab tests may contribute but are not the definition.
✘ Treating everyone with antibiotics: This is not diagnosis.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Expanded Programme on Immunisation was launched by WHO in', '["2010", "1990", "1974", "1950"]'::jsonb, 2, '✔ 1974: Nigeria later launched the National Programme on Immunisation (NPI).

Why the other options are wrong:
✘ 1990: This is too late.
✘ 1950: This is too early.
✘ 2010: This is far too late.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The causative organism of cholera is', '["Entamoeba histolytica", "Vibrio cholerae", "Salmonella Typhi", "Rotavirus"]'::jsonb, 1, '✔ Vibrio cholerae: It causes profuse "rice-water" stools and rapid dehydration; spread through contaminated water.

Why the other options are wrong:
✘ Salmonella Typhi: This causes typhoid.
✘ Rotavirus: This causes watery diarrhoea in infants, not rice-water stools.
✘ Entamoeba histolytica: This causes amoebic dysentery.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An occupational health nurse in a factory would promote', '["Use of personal protective equipment and safe work practices", "Long working hours without breaks", "Skipping pre-employment medicals", "Exposure to noise without ear protection"]'::jsonb, 0, '✔ Use of personal protective equipment and safe work practices: The aim is to prevent work-related injury and disease.

Why the other options are wrong:
✘ Long working hours without breaks: This causes fatigue and accidents.
✘ Skipping pre-employment medicals: Pre-employment checks are part of occupational health.
✘ Exposure to noise without ear protection: Noise causes hearing loss.'),
('GNS 123–313 · Primary Health Care & Community Health', 'School health services include', '["Only treating teachers", "Replacing parents'' role completely", "Health appraisal, healthful school environment and health instruction", "Selling drugs to pupils"]'::jsonb, 2, '✔ Health appraisal, healthful school environment and health instruction: These three are the classic components.

Why the other options are wrong:
✘ Selling drugs to pupils: This is not a school health service.
✘ Only treating teachers: Pupils are the main focus.
✘ Replacing parents'' role completely: Parents are partners, not replaced.'),
('GST 110–321 · General Studies', 'The central processing unit (CPU) of a computer is often called its', '["Brain", "Keyboard", "Monitor", "Memory"]'::jsonb, 0, '✔ Brain: It carries out instructions and controls the other parts.

Why the other options are wrong:
✘ Memory: Memory (RAM) stores data temporarily.
✘ Monitor: The monitor is an output device.
✘ Keyboard: The keyboard is an input device.'),
('GST 110–321 · General Studies', 'Which computer device sends data INTO the computer?', '["Keyboard", "Printer", "Monitor", "Speaker"]'::jsonb, 0, '✔ Keyboard: Input devices send data into the computer, e.g. keyboard, mouse, scanner, microphone.

Why the other options are wrong:
✘ Printer: A printer is an output device.
✘ Monitor: A monitor is an output device.
✘ Speaker: Speakers are output devices.'),
('GST 110–321 · General Studies', 'RAM is described as volatile because', '["Its contents are lost when power is switched off", "It can only be read, never written", "It stores data permanently", "It explodes easily"]'::jsonb, 0, '✔ Its contents are lost when power is switched off: ROM and storage drives keep data without power.

Why the other options are wrong:
✘ It explodes easily: Volatile here means the data does not persist.
✘ It can only be read, never written: That describes ROM.
✘ It stores data permanently: That is non-volatile storage.'),
('GST 110–321 · General Studies', 'One byte is made up of', '["8 bits", "1024 bits", "16 bits", "2 bits"]'::jsonb, 0, '✔ 8 bits: A bit is a single 0 or 1.

Why the other options are wrong:
✘ 2 bits: This is too few.
✘ 16 bits: 16 bits is two bytes.
✘ 1024 bits: 1024 bytes make a kilobyte.'),
('GST 110–321 · General Studies', 'Software that controls the hardware and runs other programs is the', '["Antivirus only", "Word processor", "Operating system", "Spreadsheet"]'::jsonb, 2, '✔ Operating system: Examples are Windows, Android, macOS and Linux.

Why the other options are wrong:
✘ Word processor: A word processor is application software.
✘ Spreadsheet: A spreadsheet is application software.
✘ Antivirus only: Antivirus is a utility, not the operating system.'),
('GST 110–321 · General Studies', 'A spreadsheet program is most useful for', '["Calculating and analysing numerical data such as ward statistics", "Drawing anatomical pictures", "Browsing the internet", "Writing a letter"]'::jsonb, 0, '✔ Calculating and analysing numerical data such as ward statistics: Examples are Microsoft Excel and Google Sheets.

Why the other options are wrong:
✘ Writing a letter: A word processor is better.
✘ Drawing anatomical pictures: Graphics software is better.
✘ Browsing the internet: A web browser is used.'),
('GST 110–321 · General Studies', 'An electronic health record mainly improves care by', '["Making accurate patient information available to the team when needed", "Removing the need for passwords", "Allowing anyone to read patient files", "Replacing the need for nursing assessment"]'::jsonb, 0, '✔ Making accurate patient information available to the team when needed: It reduces errors from illegible notes and supports decisions.

Why the other options are wrong:
✘ Replacing the need for nursing assessment: Records support, not replace, assessment.
✘ Allowing anyone to read patient files: Access must be restricted to protect confidentiality.
✘ Removing the need for passwords: Security is essential.'),
('GST 110–321 · General Studies', 'The best protection for patient data on a ward computer is', '["Leaving the screen open for colleagues", "Writing the password on the monitor", "A strong personal password, logging off when leaving, and not sharing log-ins", "Sharing one log-in among all staff"]'::jsonb, 2, '✔ A strong personal password, logging off when leaving, and not sharing log-ins: Each user must be accountable for their access.

Why the other options are wrong:
✘ Writing the password on the monitor: This allows misuse.
✘ Sharing one log-in among all staff: This removes accountability.
✘ Leaving the screen open for colleagues: Unattended open screens breach confidentiality.'),
('GST 110–321 · General Studies', 'Telemedicine means', '["Treating patients only with telephones as medicine", "Providing health care at a distance using telecommunication technology", "Surgery done by robots only", "Television health programmes only"]'::jsonb, 1, '✔ Providing health care at a distance using telecommunication technology: It links patients and specialists by phone, video or data.

Why the other options are wrong:
✘ Treating patients only with telephones as medicine: Telephones are a tool, not a medicine.
✘ Television health programmes only: Broadcast education is not telemedicine itself.
✘ Surgery done by robots only: Telemedicine is broader.'),
('GST 110–321 · General Studies', 'Which statement best describes a computer virus?', '["A malicious program that copies itself and damages data or systems", "A bacterium living in the keyboard", "A spelling error", "A type of hardware"]'::jsonb, 0, '✔ A malicious program that copies itself and damages data or systems: Antivirus software and careful downloading protect against it.

Why the other options are wrong:
✘ A bacterium living in the keyboard: That is a hygiene issue, not a computer virus.
✘ A type of hardware: It is software.
✘ A spelling error: It is malicious code.'),
('GST 110–321 · General Studies', 'Sociology is the study of', '["Human society, social relationships and institutions", "Body structure", "Drugs and their actions", "The mind and behaviour of an individual only"]'::jsonb, 0, '✔ Human society, social relationships and institutions: It helps nurses understand how society shapes health.

Why the other options are wrong:
✘ The mind and behaviour of an individual only: That is psychology.
✘ Body structure: That is anatomy.
✘ Drugs and their actions: That is pharmacology.'),
('GST 110–321 · General Studies', 'The basic unit of society is the', '["School", "Family", "Government", "Hospital"]'::jsonb, 1, '✔ Family: It provides care, socialisation and support for its members.

Why the other options are wrong:
✘ Hospital: A hospital is an institution, not the basic unit.
✘ Government: Government is a larger institution.
✘ School: School is a secondary agent of socialisation.'),
('GST 110–321 · General Studies', 'Socialisation is the process by which', '["People become ill", "A nurse is registered", "Society punishes offenders", "Individuals learn the norms, values and roles of their society"]'::jsonb, 3, '✔ Individuals learn the norms, values and roles of their society: The family is the primary agent; school, peers and media follow.

Why the other options are wrong:
✘ People become ill: That is pathogenesis.
✘ Society punishes offenders: That is social control.
✘ A nurse is registered: That is professional regulation.'),
('GST 110–321 · General Studies', 'A family consisting of parents and their children only is a', '["Nuclear family", "Polygamous family", "Single-parent family", "Extended family"]'::jsonb, 0, '✔ Nuclear family: An extended family includes grandparents, uncles, aunts and cousins.

Why the other options are wrong:
✘ Extended family: This includes other relatives.
✘ Polygamous family: This has one husband with more than one wife.
✘ Single-parent family: This has one parent.'),
('GST 110–321 · General Studies', 'Culture is best defined as', '["The laws of a country only", "The level of education of a person", "A person''s genetic make-up", "The shared beliefs, values, customs and way of life of a group"]'::jsonb, 3, '✔ The shared beliefs, values, customs and way of life of a group: It affects how people view illness and accept care.

Why the other options are wrong:
✘ The level of education of a person: Education is only one part of social life.
✘ A person''s genetic make-up: Culture is learned, not inherited genetically.
✘ The laws of a country only: Laws are only one part.'),
('GST 110–321 · General Studies', 'Psychology is the scientific study of', '["Diseases of the mind only", "Body chemistry", "Behaviour and mental processes", "Societies and institutions"]'::jsonb, 2, '✔ Behaviour and mental processes: It helps nurses understand patients'' feelings, learning and responses to illness.

Why the other options are wrong:
✘ Societies and institutions: That is sociology.
✘ Diseases of the mind only: That is psychiatry.
✘ Body chemistry: That is biochemistry.'),
('GST 110–321 · General Studies', 'According to Maslow''s hierarchy, the most basic needs are', '["Self-actualisation", "Physiological needs such as air, food, water and sleep", "Esteem", "Love and belonging"]'::jsonb, 1, '✔ Physiological needs such as air, food, water and sleep: Safety, love and belonging, esteem and self-actualisation follow.

Why the other options are wrong:
✘ Self-actualisation: This is the highest level.
✘ Esteem: This comes after love and belonging.
✘ Love and belonging: This follows safety.'),
('GST 110–321 · General Studies', 'In Freud''s theory, the part of the personality that seeks immediate pleasure is the', '["Superego", "Libido", "Id", "Ego"]'::jsonb, 2, '✔ Id: It works on the pleasure principle.

Why the other options are wrong:
✘ Ego: The ego works on the reality principle.
✘ Superego: The superego is the conscience.
✘ Libido: Libido is the drive energy, not a part of the personality structure.'),
('GST 110–321 · General Studies', 'A defence mechanism in which a person refuses to accept a painful reality is', '["Denial", "Regression", "Sublimation", "Projection"]'::jsonb, 0, '✔ Denial: For example, a patient told of a serious diagnosis says the test must be wrong.

Why the other options are wrong:
✘ Projection: Projection attributes one''s own feelings to others.
✘ Sublimation: Sublimation channels impulses into acceptable activities.
✘ Regression: Regression is a return to earlier childlike behaviour.'),
('GST 110–321 · General Studies', 'A patient angry with the doctor shouts at the nurse instead. This defence mechanism is', '["Identification", "Displacement", "Repression", "Rationalisation"]'::jsonb, 1, '✔ Displacement: Feelings are shifted to a safer target.

Why the other options are wrong:
✘ Rationalisation: This gives acceptable reasons for behaviour.
✘ Repression: This pushes thoughts out of awareness.
✘ Identification: This takes on the qualities of someone admired.'),
('GST 110–321 · General Studies', 'Erikson''s stage for adolescents is', '["Identity versus role confusion", "Industry versus inferiority", "Trust versus mistrust", "Integrity versus despair"]'::jsonb, 0, '✔ Identity versus role confusion: Teenagers try to form a clear sense of who they are.

Why the other options are wrong:
✘ Trust versus mistrust: This is infancy.
✘ Integrity versus despair: This is old age.
✘ Industry versus inferiority: This is school age.'),
('GST 110–321 · General Studies', 'Piaget''s stage in which a child understands conservation and thinks logically about concrete objects is', '["Concrete operational (about 7–11 years)", "Formal operational", "Preoperational", "Sensorimotor"]'::jsonb, 0, '✔ Concrete operational (about 7–11 years): Abstract thinking develops later in the formal operational stage.

Why the other options are wrong:
✘ Sensorimotor: This is birth to 2 years.
✘ Preoperational: This is 2–7 years, with egocentric thinking.
✘ Formal operational: This begins around 11–12 years.'),
('GST 110–321 · General Studies', 'Learning by being rewarded for a behaviour is called', '["Insight learning", "Imprinting", "Operant conditioning", "Classical conditioning"]'::jsonb, 2, '✔ Operant conditioning: Skinner showed reinforced behaviour is repeated.

Why the other options are wrong:
✘ Classical conditioning: Pavlov paired a stimulus with a reflex response.
✘ Insight learning: This is a sudden understanding.
✘ Imprinting: This is rapid early attachment learning in animals.'),
('GST 110–321 · General Studies', 'Pavlov''s experiment with dogs demonstrated', '["Operant conditioning", "Classical conditioning", "Psychoanalysis", "Observational learning"]'::jsonb, 1, '✔ Classical conditioning: A neutral bell paired with food came to produce salivation on its own.

Why the other options are wrong:
✘ Operant conditioning: That is Skinner''s work.
✘ Observational learning: That is Bandura''s work.
✘ Psychoanalysis: That is Freud''s work.'),
('GST 110–321 · General Studies', 'Stigma attached to illnesses such as HIV and mental illness leads to', '["Better treatment adherence", "Delay in seeking care and social isolation", "Faster diagnosis", "Improved family support"]'::jsonb, 1, '✔ Delay in seeking care and social isolation: Nurses reduce stigma by respectful care and education.

Why the other options are wrong:
✘ Faster diagnosis: Stigma delays diagnosis.
✘ Better treatment adherence: It worsens adherence.
✘ Improved family support: It often reduces support.'),
('GST 110–321 · General Studies', 'A sick role, as described by Parsons, gives the patient the right to', '["Never return to work", "Refuse all treatment forever without consequence", "Be exempt from normal duties, with the obligation to seek help and try to get well", "Blame the nurse for the illness"]'::jsonb, 2, '✔ Be exempt from normal duties, with the obligation to seek help and try to get well: It is a social role with rights and duties.

Why the other options are wrong:
✘ Refuse all treatment forever without consequence: The sick role includes an obligation to cooperate.
✘ Blame the nurse for the illness: This is not part of the concept.
✘ Never return to work: The aim is recovery.'),
('GNS 111–221 · Foundation of Nursing', 'The first step of the nursing process is', '["Implementation", "Assessment", "Planning", "Evaluation"]'::jsonb, 1, '✔ Assessment: Data are collected before problems can be identified; the steps are assessment, diagnosis, planning, implementation and evaluation.

Why the other options are wrong:
✘ Planning: Planning follows the nursing diagnosis.
✘ Implementation: Implementation is carrying out the plan.
✘ Evaluation: Evaluation is the final step.'),
('GNS 111–221 · Foundation of Nursing', 'Information the patient tells you, such as "I feel dizzy", is', '["Subjective data", "Objective data", "A nursing diagnosis", "Secondary data"]'::jsonb, 0, '✔ Subjective data: Only the patient can describe it.

Why the other options are wrong:
✘ Objective data: Objective data are observed or measured, e.g. BP.
✘ Secondary data: Secondary data come from other sources such as relatives or records.
✘ A nursing diagnosis: A diagnosis is a judgment made from the data.'),
('GNS 111–221 · Foundation of Nursing', 'Which is an example of objective data?', '["The patient says she has a headache", "The patient feels anxious", "The patient reports nausea", "A blood pressure of 150/95 mmHg"]'::jsonb, 3, '✔ A blood pressure of 150/95 mmHg: It is measured and can be verified.

Why the other options are wrong:
✘ The patient says she has a headache: This is subjective.
✘ The patient feels anxious: This is subjective unless signs are observed.
✘ The patient reports nausea: This is subjective.'),
('GNS 111–221 · Foundation of Nursing', 'A correctly written nursing goal is', '["The patient will walk 20 metres with a frame by day 3 after surgery", "Improve mobility", "The patient will feel better soon", "The nurse will help the patient walk"]'::jsonb, 0, '✔ The patient will walk 20 metres with a frame by day 3 after surgery: It is specific, measurable, achievable, realistic and time-bound (SMART) and patient-centred.

Why the other options are wrong:
✘ The nurse will help the patient walk: Goals are written for the patient, not the nurse.
✘ Improve mobility: This is vague and not measurable.
✘ The patient will feel better soon: This is not measurable.'),
('GNS 111–221 · Foundation of Nursing', 'How does a nursing diagnosis differ from a medical diagnosis?', '["Is made only by doctors", "Describes the patient''s response to a health problem that nurses can treat", "Never changes", "Names the disease"]'::jsonb, 1, '✔ Describes the patient''s response to a health problem that nurses can treat: For example, "impaired skin integrity" rather than "diabetes".

Why the other options are wrong:
✘ Names the disease: That is a medical diagnosis.
✘ Is made only by doctors: Nursing diagnoses are made by nurses.
✘ Never changes: It changes as the patient''s responses change.'),
('GNS 111–221 · Foundation of Nursing', 'Evaluation in the nursing process means', '["Writing the nursing diagnosis", "Taking the first set of vital signs", "Judging whether the goals have been met and revising the plan if needed", "Giving medications"]'::jsonb, 2, '✔ Judging whether the goals have been met and revising the plan if needed: It closes the cycle and starts reassessment.

Why the other options are wrong:
✘ Taking the first set of vital signs: That is assessment.
✘ Giving medications: That is implementation.
✘ Writing the nursing diagnosis: That is diagnosis.'),
('GNS 111–221 · Foundation of Nursing', 'The PES format of a nursing diagnosis stands for', '["Pulse, ECG, saturation", "Plan, evaluate, summarise", "Patient, environment, staff", "Problem, aetiology and signs/symptoms"]'::jsonb, 3, '✔ Problem, aetiology and signs/symptoms: For example, acute pain related to surgical incision as evidenced by grimacing.

Why the other options are wrong:
✘ Plan, evaluate, summarise: This is not the format.
✘ Patient, environment, staff: This is not the format.
✘ Pulse, ECG, saturation: These are observations.'),
('GNS 111–221 · Foundation of Nursing', 'Florence Nightingale is best known for', '["Founding the Red Cross", "Improving sanitation and nursing care during the Crimean War and founding modern nursing education", "Developing the smallpox vaccine", "Discovering penicillin"]'::jsonb, 1, '✔ Improving sanitation and nursing care during the Crimean War and founding modern nursing education: She opened the Nightingale School at St Thomas'' Hospital in 1860.

Why the other options are wrong:
✘ Discovering penicillin: That was Alexander Fleming.
✘ Developing the smallpox vaccine: That was Edward Jenner.
✘ Founding the Red Cross: That was Henry Dunant.'),
('GNS 111–221 · Foundation of Nursing', 'Nightingale''s nursing theory focuses mainly on the', '["Interpersonal relations", "Self-care deficits", "Adaptation modes", "Environment"]'::jsonb, 3, '✔ Environment: Fresh air, light, warmth, cleanliness and quiet help nature heal the patient.

Why the other options are wrong:
✘ Self-care deficits: That is Orem.
✘ Adaptation modes: That is Roy.
✘ Interpersonal relations: That is Peplau.'),
('GNS 111–221 · Foundation of Nursing', 'Orem''s theory of nursing is centred on', '["The environment", "Fourteen basic needs", "Transcultural care", "Self-care"]'::jsonb, 3, '✔ Self-care: Nursing is needed when there is a self-care deficit.

Why the other options are wrong:
✘ The environment: That is Nightingale.
✘ Fourteen basic needs: That is Henderson.
✘ Transcultural care: That is Leininger.'),
('GNS 111–221 · Foundation of Nursing', 'Virginia Henderson described nursing in terms of', '["Caring as the essence", "The interpersonal process with four phases", "Fourteen basic needs, assisting the person to independence", "Adaptation to stimuli"]'::jsonb, 2, '✔ Fourteen basic needs, assisting the person to independence: Her definition is widely quoted.

Why the other options are wrong:
✘ Adaptation to stimuli: That is Roy.
✘ The interpersonal process with four phases: That is Peplau.
✘ Caring as the essence: That is Watson and Leininger.'),
('GNS 111–221 · Foundation of Nursing', 'The correct order for hand hygiene with soap and water takes about', '["5 seconds", "5 minutes for routine care", "40–60 seconds", "2 seconds"]'::jsonb, 2, '✔ 40–60 seconds: Alcohol hand rub takes about 20–30 seconds.

Why the other options are wrong:
✘ 5 seconds: This is too short.
✘ 5 minutes for routine care: A surgical scrub takes several minutes, not routine handwashing.
✘ 2 seconds: This is far too short.'),
('GNS 111–221 · Foundation of Nursing', 'The WHO "five moments" for hand hygiene include', '["Only after going to the toilet", "Only after removing gloves at the end of the day", "Only at the start of the shift", "Before touching a patient and after touching a patient''s surroundings"]'::jsonb, 3, '✔ Before touching a patient and after touching a patient''s surroundings: The others are before a clean or aseptic procedure, after body fluid exposure risk and after touching a patient.

Why the other options are wrong:
✘ Only after going to the toilet: This is personal hygiene, not one of the five.
✘ Only at the start of the shift: Hand hygiene is needed at every moment of contact.
✘ Only after removing gloves at the end of the day: Hands are cleaned after each glove removal.'),
('GNS 111–221 · Foundation of Nursing', 'The normal adult oral temperature is about', '["38.0–39.0 °C", "39.5–40.5 °C", "36.5–37.5 °C", "35.0–35.5 °C"]'::jsonb, 2, '✔ 36.5–37.5 °C: Above 37.5 °C is fever; below 35 °C is hypothermia.

Why the other options are wrong:
✘ 35.0–35.5 °C: This is low.
✘ 38.0–39.0 °C: This is fever.
✘ 39.5–40.5 °C: This is high fever.'),
('GNS 111–221 · Foundation of Nursing', 'Which range is a normal resting pulse for an adult?', '["40–50", "60–100 beats per minute", "100–140", "140–160"]'::jsonb, 1, '✔ 60–100 beats per minute: Below 60 is bradycardia; above 100 is tachycardia.

Why the other options are wrong:
✘ 40–50: This is bradycardia unless the person is very fit.
✘ 100–140: This is tachycardia in an adult.
✘ 140–160: This is normal for a newborn.'),
('GNS 111–221 · Foundation of Nursing', 'The site most commonly used to count the pulse in adults is the', '["Dorsalis pedis", "Femoral artery", "Radial artery", "Popliteal artery"]'::jsonb, 2, '✔ Radial artery: It is easy to reach at the wrist; the carotid is used in emergencies.

Why the other options are wrong:
✘ Femoral artery: This is used in emergencies or for checking circulation.
✘ Popliteal artery: This is behind the knee and harder to feel.
✘ Dorsalis pedis: This checks foot circulation.'),
('GNS 111–221 · Foundation of Nursing', 'Korotkoff sounds are heard when measuring', '["Temperature", "Bowel sounds", "Respiratory rate", "Blood pressure by auscultation"]'::jsonb, 3, '✔ Blood pressure by auscultation: The first sound is systolic; the disappearance of sounds (phase 5) is diastolic.

Why the other options are wrong:
✘ Temperature: Temperature uses a thermometer.
✘ Respiratory rate: Respiration is counted by observation.
✘ Bowel sounds: These are heard over the abdomen.'),
('GNS 111–221 · Foundation of Nursing', 'A blood pressure cuff that is too small for the patient''s arm will give', '["No reading at all", "An accurate reading always", "A falsely low reading", "A falsely high reading"]'::jsonb, 3, '✔ A falsely high reading: The bladder should encircle about 80% of the arm.

Why the other options are wrong:
✘ A falsely low reading: A cuff that is too large gives a low reading.
✘ An accurate reading always: Cuff size affects accuracy.
✘ No reading at all: A reading is obtained, but it is wrong.'),
('GNS 111–221 · Foundation of Nursing', 'Cheyne-Stokes respiration is', '["Deep rapid breathing in ketoacidosis", "Normal quiet breathing", "Slow shallow breathing from opioids", "Cycles of gradually deepening then shallowing breaths followed by apnoea"]'::jsonb, 3, '✔ Cycles of gradually deepening then shallowing breaths followed by apnoea: It is seen in heart failure, brain injury and near death.

Why the other options are wrong:
✘ Deep rapid breathing in ketoacidosis: That is Kussmaul breathing.
✘ Normal quiet breathing: That is eupnoea.
✘ Slow shallow breathing from opioids: That is bradypnoea.'),
('GNS 111–221 · Foundation of Nursing', 'The pressure ulcer risk assessment scale commonly used is', '["Braden or Waterlow scale", "Glasgow Coma Scale", "Visual analogue scale", "Apgar score"]'::jsonb, 0, '✔ Braden or Waterlow scale: They score mobility, nutrition, continence and other risk factors.

Why the other options are wrong:
✘ Glasgow Coma Scale: This assesses consciousness.
✘ Apgar score: This assesses the newborn.
✘ Visual analogue scale: This measures pain.'),
('GNS 111–221 · Foundation of Nursing', 'To prevent pressure ulcers in a bedridden patient, the nurse should reposition him at least every', '["12 hours", "2 hours (or as the risk assessment directs)", "24 hours", "Only when he complains"]'::jsonb, 1, '✔ 2 hours (or as the risk assessment directs): Relieving pressure restores blood flow to the skin.

Why the other options are wrong:
✘ 12 hours: This is far too long.
✘ 24 hours: This is far too long.
✘ Only when he complains: Many at-risk patients cannot feel or report pressure.'),
('GNS 111–221 · Foundation of Nursing', 'The commonest site of pressure ulcers in a patient lying on the back is the', '["Abdomen", "Front of the knee", "Ear", "Sacrum"]'::jsonb, 3, '✔ Sacrum: Others are the heels, elbows, scapulae and occiput.

Why the other options are wrong:
✘ Abdomen: The abdomen does not bear weight lying supine.
✘ Front of the knee: This is a site in the prone position.
✘ Ear: The ear is a site in side-lying.'),
('GNS 111–221 · Foundation of Nursing', 'The position used for a patient after a lumbar puncture in many units is', '["Trendelenburg", "Prone with legs raised", "High Fowler''s immediately", "Lying flat as per local protocol"]'::jsonb, 3, '✔ Lying flat as per local protocol: Lying flat was traditionally used to reduce post-puncture headache, although evidence is weak.

Why the other options are wrong:
✘ Trendelenburg: Head-down tilt is not used.
✘ High Fowler''s immediately: Sitting up is not the traditional advice.
✘ Prone with legs raised: This is not used.'),
('GNS 111–221 · Foundation of Nursing', 'The Sims (left lateral) position is used for', '["Chest X-ray", "Rectal examination and giving enemas or suppositories", "Feeding the patient", "Measuring height"]'::jsonb, 1, '✔ Rectal examination and giving enemas or suppositories: It follows the anatomy of the rectum and sigmoid colon.

Why the other options are wrong:
✘ Chest X-ray: This is upright or supine.
✘ Measuring height: This is standing.
✘ Feeding the patient: Upright is used for feeding.'),
('GNS 111–221 · Foundation of Nursing', 'The Trendelenburg position is', '["Lying face down", "Lying on the left side", "Sitting upright at 90°", "Lying supine with the head lower than the feet"]'::jsonb, 3, '✔ Lying supine with the head lower than the feet: It has a limited role; legs raised is preferred for simple faints.

Why the other options are wrong:
✘ Sitting upright at 90°: This is high Fowler''s.
✘ Lying on the left side: This is the left lateral position.
✘ Lying face down: This is prone.'),
('GNS 111–221 · Foundation of Nursing', 'A patient''s right to make decisions about his own care is the ethical principle of', '["Non-maleficence", "Autonomy", "Beneficence", "Justice"]'::jsonb, 1, '✔ Autonomy: Respecting informed consent and refusal is part of autonomy.

Why the other options are wrong:
✘ Beneficence: This means doing good.
✘ Non-maleficence: This means doing no harm.
✘ Justice: This means fairness.'),
('GNS 111–221 · Foundation of Nursing', 'Informed consent is valid only when the patient', '["Is threatened into agreeing", "Signs a blank form", "Has capacity, is given adequate information and agrees voluntarily", "Is unconscious and alone"]'::jsonb, 2, '✔ Has capacity, is given adequate information and agrees voluntarily: Consent can be withdrawn at any time.

Why the other options are wrong:
✘ Signs a blank form: A form does not replace understanding.
✘ Is threatened into agreeing: Coercion makes consent invalid.
✘ Is unconscious and alone: An unconscious patient cannot consent; emergency care is given in their best interests.'),
('GNS 111–221 · Foundation of Nursing', 'Medical asepsis aims to', '["Eliminate all microorganisms including spores from an area", "Increase infection", "Kill only viruses", "Reduce the number and spread of microorganisms"]'::jsonb, 3, '✔ Reduce the number and spread of microorganisms: Surgical asepsis aims to keep an area free of all microorganisms.

Why the other options are wrong:
✘ Eliminate all microorganisms including spores from an area: That is surgical asepsis (sterile technique).
✘ Kill only viruses: Asepsis targets all microorganisms.
✘ Increase infection: This is the opposite.'),
('GNS 111–221 · Foundation of Nursing', 'The correct order for donning personal protective equipment is usually', '["Mask after gloves", "Goggles before handwashing", "Gown, mask or respirator, goggles or face shield, then gloves", "Gloves first, then gown"]'::jsonb, 2, '✔ Gown, mask or respirator, goggles or face shield, then gloves: Gloves go last so they cover the gown cuffs.

Why the other options are wrong:
✘ Gloves first, then gown: The gown cuff would then sit over the gloves.
✘ Mask after gloves: Touching the face with gloved hands contaminates them.
✘ Goggles before handwashing: Hand hygiene comes first.'),
('GNS 111–221 · Foundation of Nursing', 'When removing PPE, the item usually removed first is', '["Goggles", "Mask", "Gloves", "Shoes"]'::jsonb, 2, '✔ Gloves: They are the most contaminated; the gown and eye protection follow, then the mask, with hand hygiene.

Why the other options are wrong:
✘ Mask: The mask is removed last, by the straps.
✘ Goggles: Goggles come after gloves and gown.
✘ Shoes: Shoes are not part of standard PPE removal order.'),
('GNS 111–221 · Foundation of Nursing', 'Last offices (care after death) include', '["Telling the family by text message only", "Leaving the body as it is for the porter", "Respectful washing, straightening the body, labelling, and respecting cultural and religious wishes", "Removing identification bands"]'::jsonb, 2, '✔ Respectful washing, straightening the body, labelling, and respecting cultural and religious wishes: The family''s wishes are followed where possible.

Why the other options are wrong:
✘ Leaving the body as it is for the porter: The nurse cares for the body with dignity.
✘ Removing identification bands: Identification must be secure.
✘ Telling the family by text message only: News should be given sensitively, usually face to face.'),
('GNS 111–221 · Foundation of Nursing', 'Rigor mortis usually starts', '["Never in hot climates", "About 2–6 hours after death", "After 3 days", "Immediately at the moment of death"]'::jsonb, 1, '✔ About 2–6 hours after death: The body is straightened and positioned before it sets.

Why the other options are wrong:
✘ Immediately at the moment of death: It takes some hours to begin.
✘ After 3 days: It has usually passed by then.
✘ Never in hot climates: Heat speeds it up.'),
('GNS 111–221 · Foundation of Nursing', 'The nurse''s first action when a patient falls in the ward is to', '["Assess the patient for injury before moving him", "Write the incident report first", "Lift him back to bed immediately", "Scold the patient for getting up"]'::jsonb, 0, '✔ Assess the patient for injury before moving him: Check airway, consciousness and injuries, then get help and move safely.

Why the other options are wrong:
✘ Lift him back to bed immediately: This may worsen a fracture or spinal injury.
✘ Write the incident report first: The patient comes first.
✘ Scold the patient for getting up: This is unprofessional.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The bacterium strongly linked to peptic ulcer disease is', '["Escherichia coli", "Clostridium difficile", "Salmonella Typhi", "Helicobacter pylori"]'::jsonb, 3, '✔ Helicobacter pylori: Eradication with a PPI plus two antibiotics heals most ulcers and prevents recurrence.

Why the other options are wrong:
✘ Escherichia coli: E. coli is a bowel organism, not an ulcer cause.
✘ Salmonella Typhi: This causes typhoid, which can perforate the ileum, not peptic ulcer.
✘ Clostridium difficile: This causes antibiotic-associated colitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pain of a duodenal ulcer is typically', '["Relieved by food and worse when the stomach is empty, often waking the patient at night", "Relieved by lying flat after meals", "Felt only in the left leg", "Always worse immediately after eating"]'::jsonb, 0, '✔ Relieved by food and worse when the stomach is empty, often waking the patient at night: Gastric ulcer pain is often worse after meals.

Why the other options are wrong:
✘ Always worse immediately after eating: This is more typical of a gastric ulcer.
✘ Felt only in the left leg: Ulcer pain is epigastric.
✘ Relieved by lying flat after meals: Lying flat does not relieve ulcer pain.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sudden severe epigastric pain with a rigid, board-like abdomen in a patient with a known ulcer suggests', '["Constipation", "Simple indigestion", "Gastritis", "Perforation"]'::jsonb, 3, '✔ Perforation: Gastric contents leak into the peritoneum causing peritonitis; free air under the diaphragm on erect chest X-ray.

Why the other options are wrong:
✘ Simple indigestion: Indigestion does not cause rigidity.
✘ Gastritis: Gastritis causes discomfort, not peritonitis.
✘ Constipation: Constipation does not cause a rigid abdomen.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Coffee-ground vomit indicates', '["Lower GI bleeding", "Upper GI bleeding where blood has been altered by stomach acid", "Normal digestion of coffee", "Bowel obstruction only"]'::jsonb, 1, '✔ Upper GI bleeding where blood has been altered by stomach acid: Fresh bright red vomit suggests brisk bleeding.

Why the other options are wrong:
✘ Lower GI bleeding: Lower bleeding shows as fresh blood per rectum.
✘ Bowel obstruction only: Faeculent vomit suggests low obstruction.
✘ Normal digestion of coffee: It indicates bleeding, not coffee.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Melaena means', '["Bright red blood in the stool", "Pale clay-coloured stools", "Black, tarry, offensive stools from upper GI bleeding", "Mucus in the stool"]'::jsonb, 2, '✔ Black, tarry, offensive stools from upper GI bleeding: Blood digested in the gut becomes black.

Why the other options are wrong:
✘ Bright red blood in the stool: That is haematochezia.
✘ Pale clay-coloured stools: These suggest obstructive jaundice.
✘ Mucus in the stool: This suggests inflammation or IBS.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The earliest sign of appendicitis is usually', '["Jaundice", "Central (periumbilical) pain that moves to the right iliac fossa", "Haematuria", "Diarrhoea with blood"]'::jsonb, 1, '✔ Central (periumbilical) pain that moves to the right iliac fossa: Fever, nausea and tenderness at McBurney''s point follow.

Why the other options are wrong:
✘ Jaundice: Jaundice is not a feature.
✘ Haematuria: This suggests urinary stones.
✘ Diarrhoea with blood: This suggests dysentery or colitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before appendicectomy, the patient should not be given', '["IV fluids", "Analgesia", "Explanation and consent", "A laxative or enema"]'::jsonb, 3, '✔ A laxative or enema: These increase bowel movement and may cause rupture.

Why the other options are wrong:
✘ IV fluids: IV fluids are needed while nil by mouth.
✘ Analgesia: Analgesia is given and does not mask signs dangerously.
✘ Explanation and consent: These are essential.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The classic triad of intestinal obstruction is', '["Fever, rash and joint pain", "Cough, sputum and wheeze", "Colicky abdominal pain, vomiting and absolute constipation with distension", "Haematuria, frequency and dysuria"]'::jsonb, 2, '✔ Colicky abdominal pain, vomiting and absolute constipation with distension: High obstruction vomits early; low obstruction distends more.

Why the other options are wrong:
✘ Fever, rash and joint pain: These are not obstruction signs.
✘ Haematuria, frequency and dysuria: These are urinary symptoms.
✘ Cough, sputum and wheeze: These are respiratory symptoms.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Management of intestinal obstruction commonly begins with "drip and suck", meaning', '["Giving a strong laxative", "IV fluids and nasogastric decompression", "Giving a large oral meal", "Giving morphine only"]'::jsonb, 1, '✔ IV fluids and nasogastric decompression: The patient is kept nil by mouth while the cause is found.

Why the other options are wrong:
✘ Giving a large oral meal: Food worsens vomiting.
✘ Giving a strong laxative: Laxatives are dangerous in mechanical obstruction.
✘ Giving morphine only: Analgesia is given but is not the meaning of "drip and suck".'),
('GNS 122–320 · Medical-Surgical Nursing', 'On inspecting a new colostomy, a healthy stoma looks', '["Black and dry", "Pale white", "Pink to red and moist", "Covered with dry crusts"]'::jsonb, 2, '✔ Pink to red and moist: A dark, dusky or black stoma suggests poor blood supply.

Why the other options are wrong:
✘ Black and dry: This is necrosis.
✘ Pale white: This suggests poor perfusion or anaemia.
✘ Covered with dry crusts: It should be moist.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Output from an ileostomy is usually', '["Liquid and frequent, rich in enzymes that irritate the skin", "Pure blood", "Firm and formed like normal stool", "Absent for days"]'::jsonb, 0, '✔ Liquid and frequent, rich in enzymes that irritate the skin: Good appliance fit protects the skin; fluid and salt needs are high.

Why the other options are wrong:
✘ Firm and formed like normal stool: That is typical of a sigmoid colostomy.
✘ Absent for days: This suggests obstruction.
✘ Pure blood: Blood is abnormal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Jaundice becomes visible when serum bilirubin exceeds about', '["35–50 µmol/L (2–3 mg/dl)", "5 µmol/L", "10 µmol/L", "1000 µmol/L"]'::jsonb, 0, '✔ 35–50 µmol/L (2–3 mg/dl): It is seen first in the sclera.

Why the other options are wrong:
✘ 5 µmol/L: This is normal.
✘ 10 µmol/L: This is within normal.
✘ 1000 µmol/L: Jaundice appears long before this.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Dark urine and pale stools with jaundice and itching suggest', '["Obstructive (post-hepatic) jaundice", "Normal physiological jaundice of the newborn", "Haemolytic jaundice", "Gilbert syndrome"]'::jsonb, 0, '✔ Obstructive (post-hepatic) jaundice: Conjugated bilirubin cannot reach the gut, so it passes into the urine; bile salts cause itching.

Why the other options are wrong:
✘ Haemolytic jaundice: In haemolysis the urine is not dark with bilirubin and stools are normal or dark.
✘ Normal physiological jaundice of the newborn: This is unconjugated and does not cause pale stools.
✘ Gilbert syndrome: This causes mild unconjugated jaundice.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cause of liver cirrhosis worldwide includes', '["Asthma", "Vitamin C excess", "Chronic hepatitis B or C and alcohol", "Appendicitis"]'::jsonb, 2, '✔ Chronic hepatitis B or C and alcohol: In Nigeria hepatitis B is a major cause.

Why the other options are wrong:
✘ Vitamin C excess: This does not cause cirrhosis.
✘ Appendicitis: This does not affect the liver.
✘ Asthma: This does not cause cirrhosis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ascites in cirrhosis is managed with', '["High-salt diet", "Unrestricted alcohol", "Salt restriction, diuretics such as spironolactone, and paracentesis when tense", "Lying flat at all times"]'::jsonb, 2, '✔ Salt restriction, diuretics such as spironolactone, and paracentesis when tense: Daily weight and girth monitor response.

Why the other options are wrong:
✘ High-salt diet: Salt worsens fluid retention.
✘ Unrestricted alcohol: Alcohol worsens cirrhosis.
✘ Lying flat at all times: Semi-Fowler''s eases breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hepatic encephalopathy is treated with lactulose because it', '["Increases protein absorption", "Raises blood glucose", "Reduces ammonia absorption from the gut", "Stops variceal bleeding"]'::jsonb, 2, '✔ Reduces ammonia absorption from the gut: It acidifies the colon and speeds transit, so less ammonia reaches the brain.

Why the other options are wrong:
✘ Increases protein absorption: It does not.
✘ Stops variceal bleeding: Bleeding needs other treatment.
✘ Raises blood glucose: It is not used for that.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Bleeding oesophageal varices are caused by', '["Peptic ulcer", "Hypothyroidism", "Asthma", "Portal hypertension, usually from cirrhosis"]'::jsonb, 3, '✔ Portal hypertension, usually from cirrhosis: Blood is diverted through fragile veins at the lower oesophagus.

Why the other options are wrong:
✘ Peptic ulcer: Ulcers bleed from the stomach or duodenum.
✘ Asthma: Asthma is unrelated.
✘ Hypothyroidism: This does not cause varices.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hepatitis B is mainly transmitted through', '["Mosquito bites", "Casual touch", "Contaminated food and water", "Blood and body fluids, sexual contact, and mother to child at birth"]'::jsonb, 3, '✔ Blood and body fluids, sexual contact, and mother to child at birth: Vaccination at birth prevents perinatal infection.

Why the other options are wrong:
✘ Contaminated food and water: That is hepatitis A and E.
✘ Mosquito bites: Mosquitoes do not transmit hepatitis B.
✘ Casual touch: Hepatitis B is not spread by touch.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hepatitis A is mainly transmitted by', '["Insect bites", "The faecal-oral route", "Blood transfusion mainly", "Sexual contact mainly"]'::jsonb, 1, '✔ The faecal-oral route: Good sanitation, handwashing and vaccination prevent it.

Why the other options are wrong:
✘ Blood transfusion mainly: That is hepatitis B and C.
✘ Sexual contact mainly: This is uncommon for hepatitis A.
✘ Insect bites: It is not vector-borne.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pain of gallstones (biliary colic) is often felt in the', '["Suprapubic region", "Left arm only", "Right upper quadrant, radiating to the right shoulder tip", "Left iliac fossa"]'::jsonb, 2, '✔ Right upper quadrant, radiating to the right shoulder tip: It often follows a fatty meal.

Why the other options are wrong:
✘ Left iliac fossa: This suggests diverticulitis.
✘ Suprapubic region: This suggests bladder problems.
✘ Left arm only: This suggests cardiac pain.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Murphy''s sign is positive in', '["Acute cholecystitis", "Pancreatitis", "Hernia", "Appendicitis"]'::jsonb, 0, '✔ Acute cholecystitis: The patient catches the breath on inspiration as the inflamed gallbladder meets the examiner''s hand.

Why the other options are wrong:
✘ Appendicitis: McBurney''s and Rovsing''s signs are used in appendicitis.
✘ Pancreatitis: Pancreatitis has other signs such as Cullen''s.
✘ Hernia: Hernias have a cough impulse.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A raised serum amylase or lipase with severe epigastric pain radiating to the back suggests', '["Myocardial infarction", "Renal colic", "Acute pancreatitis", "Peptic ulcer"]'::jsonb, 2, '✔ Acute pancreatitis: Common causes are gallstones and alcohol.

Why the other options are wrong:
✘ Peptic ulcer: Amylase is usually normal or only mildly raised.
✘ Myocardial infarction: This raises troponin.
✘ Renal colic: This causes loin pain and haematuria.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A T-tube after bile duct exploration drains', '["Bile", "Gastric juice", "Urine", "Pus from an abscess only"]'::jsonb, 0, '✔ Bile: The drainage bag is kept below the level of the wound; output is measured.

Why the other options are wrong:
✘ Urine: Urine is drained by a urinary catheter.
✘ Pus from an abscess only: It drains bile.
✘ Gastric juice: A nasogastric tube drains gastric juice.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haemorrhoids are', '["Dilated veins of the anal canal", "A type of hernia of the groin", "A cancer of the rectum", "Infection of the appendix"]'::jsonb, 0, '✔ Dilated veins of the anal canal: Constipation and straining are major causes; a high-fibre diet helps.

Why the other options are wrong:
✘ A cancer of the rectum: They are not cancerous, but bleeding must be investigated.
✘ A type of hernia of the groin: That is inguinal hernia.
✘ Infection of the appendix: That is appendicitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A hernia that cannot be pushed back and has lost its blood supply is', '["Incarcerated without ischaemia only", "Hiatus", "Strangulated", "Reducible"]'::jsonb, 2, '✔ Strangulated: It is a surgical emergency.

Why the other options are wrong:
✘ Reducible: A reducible hernia goes back.
✘ Incarcerated without ischaemia only: Incarcerated means irreducible; strangulated adds ischaemia.
✘ Hiatus: A hiatus hernia is in the diaphragm.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Dumping syndrome after gastrectomy is reduced by', '["Exercising straight after meals", "Sugary drinks with meals", "Small, dry meals, low in simple sugars, with fluids between meals and lying down after eating", "Large meals with lots of fluid"]'::jsonb, 2, '✔ Small, dry meals, low in simple sugars, with fluids between meals and lying down after eating: Rapid emptying of food into the jejunum causes it.

Why the other options are wrong:
✘ Large meals with lots of fluid: This worsens dumping.
✘ Sugary drinks with meals: Sugar worsens it.
✘ Exercising straight after meals: Lying down slows emptying.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which range is the normal serum potassium?', '["8–10 mmol/L", "135–145 mmol/L", "1.0–2.0 mmol/L", "3.5–5.0 mmol/L"]'::jsonb, 3, '✔ 3.5–5.0 mmol/L: Both low and high potassium can cause dangerous arrhythmias.

Why the other options are wrong:
✘ 135–145 mmol/L: This is the normal sodium range.
✘ 1.0–2.0 mmol/L: This is dangerous hypokalaemia.
✘ 8–10 mmol/L: This is life-threatening hyperkalaemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The normal serum sodium level is', '["2.2–2.6 mmol/L", "135–145 mmol/L", "3.5–5.0 mmol/L", "95–105 mmol/L"]'::jsonb, 1, '✔ 135–145 mmol/L: Low sodium causes confusion and fits; high sodium causes thirst and confusion.

Why the other options are wrong:
✘ 3.5–5.0 mmol/L: This is the potassium range.
✘ 95–105 mmol/L: This is the chloride range.
✘ 2.2–2.6 mmol/L: This is the calcium range.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Tall tented T waves on the ECG suggest', '["Hypokalaemia", "Hyperkalaemia", "Hypothermia", "Hypercalcaemia"]'::jsonb, 1, '✔ Hyperkalaemia: Very high potassium can cause cardiac arrest; calcium gluconate protects the heart.

Why the other options are wrong:
✘ Hypokalaemia: This shows flat T waves and U waves.
✘ Hypercalcaemia: This shortens the QT interval.
✘ Hypothermia: This shows J waves.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Potassium chloride must never be given', '["As an undiluted IV push", "In a diluted infusion", "Orally with food", "With a pump"]'::jsonb, 0, '✔ As an undiluted IV push: A bolus can cause cardiac arrest; it is diluted and infused slowly.

Why the other options are wrong:
✘ Orally with food: Oral potassium with food is safe.
✘ In a diluted infusion: This is the correct way.
✘ With a pump: Pumps make infusions safer.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hypokalaemia is commonly caused by', '["Kidney failure with no urine", "Diuretics, vomiting and diarrhoea", "Tissue crush injury", "Too much potassium supplement"]'::jsonb, 1, '✔ Diuretics, vomiting and diarrhoea: Potassium is lost in urine and gut fluids.

Why the other options are wrong:
✘ Kidney failure with no urine: This causes hyperkalaemia.
✘ Too much potassium supplement: This causes hyperkalaemia.
✘ Tissue crush injury: This releases potassium and causes hyperkalaemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Chvostek''s and Trousseau''s signs indicate', '["Hypokalaemia", "Hypernatraemia", "Hypercalcaemia", "Hypocalcaemia"]'::jsonb, 3, '✔ Hypocalcaemia: Low calcium causes neuromuscular irritability, tingling and tetany; it can follow thyroid surgery.

Why the other options are wrong:
✘ Hypercalcaemia: High calcium causes weakness and constipation.
✘ Hypernatraemia: This causes thirst and confusion.
✘ Hypokalaemia: This causes weakness and cramps without these signs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Normal saline (0.9% sodium chloride) is described as', '["Hypotonic", "Colloid", "Hypertonic", "Isotonic"]'::jsonb, 3, '✔ Isotonic: It has about the same osmolality as plasma, so it stays in the extracellular space.

Why the other options are wrong:
✘ Hypotonic: 0.45% saline is hypotonic.
✘ Hypertonic: 3% saline is hypertonic.
✘ Colloid: Saline is a crystalloid.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A sign of fluid overload during IV therapy is', '["Weight loss", "Breathlessness with crackles in the lungs and raised jugular venous pressure", "Low urine output with thirst", "Dry mouth and sunken eyes"]'::jsonb, 1, '✔ Breathlessness with crackles in the lungs and raised jugular venous pressure: Stop or slow the infusion, sit the patient up and inform the doctor.

Why the other options are wrong:
✘ Dry mouth and sunken eyes: These are dehydration signs.
✘ Low urine output with thirst: These suggest dehydration.
✘ Weight loss: Overload causes weight gain.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most accurate bedside indicator of fluid balance over days is', '["Thirst", "Daily weight at the same time with the same scale", "Pulse once a week", "Skin colour"]'::jsonb, 1, '✔ Daily weight at the same time with the same scale: One kilogram is about one litre of fluid.

Why the other options are wrong:
✘ Thirst: Thirst is subjective and late.
✘ Skin colour: This is not accurate.
✘ Pulse once a week: This is too infrequent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Minimum acceptable urine output in an adult is about', '["0.5 ml/kg/hour", "5 ml per day", "50 ml/kg/hour", "10 ml per day"]'::jsonb, 0, '✔ 0.5 ml/kg/hour: Less suggests poor kidney perfusion or failure.

Why the other options are wrong:
✘ 5 ml per day: This is anuria.
✘ 50 ml/kg/hour: This is far too high.
✘ 10 ml per day: This is far too low.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Infiltration at an IV site is recognised by', '["Swelling, coolness and pallor around the cannula with slowed flow", "Bleeding from the nose", "Increased drip rate", "Redness and warmth along the vein"]'::jsonb, 0, '✔ Swelling, coolness and pallor around the cannula with slowed flow: Fluid leaks into tissues; stop the infusion and re-site.

Why the other options are wrong:
✘ Redness and warmth along the vein: That is phlebitis.
✘ Increased drip rate: Flow usually slows.
✘ Bleeding from the nose: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a drip set delivering 20 drops/ml needs 1 litre over 8 hours. The rate is about', '["42 drops per minute", "21 drops per minute", "125 drops per minute", "60 drops per minute"]'::jsonb, 0, '✔ 42 drops per minute: 1000 × 20 ÷ (8 × 60) = 41.7, so about 42.

Why the other options are wrong:
✘ 21 drops per minute: This would take 16 hours.
✘ 125 drops per minute: 125 is the ml per hour, not drops per minute.
✘ 60 drops per minute: This is too fast.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Metabolic acidosis with Kussmaul breathing occurs in', '["Opioid overdose", "Hyperventilation from anxiety", "Prolonged vomiting of gastric juice", "Diabetic ketoacidosis"]'::jsonb, 3, '✔ Diabetic ketoacidosis: Deep rapid breaths blow off CO2 to compensate for the acid.

Why the other options are wrong:
✘ Hyperventilation from anxiety: This causes respiratory alkalosis.
✘ Prolonged vomiting of gastric juice: This causes metabolic alkalosis.
✘ Opioid overdose: This causes respiratory acidosis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Dehydration in a child is shown by', '["Sunken eyes, dry mouth, slow skin pinch, irritability or lethargy", "A bulging fontanelle", "Increased urine output", "Weight gain"]'::jsonb, 0, '✔ Sunken eyes, dry mouth, slow skin pinch, irritability or lethargy: Severe dehydration needs IV fluids.

Why the other options are wrong:
✘ A bulging fontanelle: A sunken fontanelle shows dehydration.
✘ Increased urine output: Urine output falls.
✘ Weight gain: Weight falls.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The functional unit of the kidney is the', '["Hepatocyte", "Neuron", "Alveolus", "Nephron"]'::jsonb, 3, '✔ Nephron: Each kidney has about one million; filtration takes place at the glomerulus.

Why the other options are wrong:
✘ Neuron: The neuron is the unit of the nervous system.
✘ Alveolus: The alveolus is the unit of gas exchange.
✘ Hepatocyte: The hepatocyte is a liver cell.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Oliguria in an adult means a urine output of less than about', '["1 litre in 24 hours", "2 litres in 24 hours", "400 ml in 24 hours (or under 0.5 ml/kg/hour)", "3 litres in 24 hours"]'::jsonb, 2, '✔ 400 ml in 24 hours (or under 0.5 ml/kg/hour): Anuria is less than about 100 ml a day.

Why the other options are wrong:
✘ 2 litres in 24 hours: This is normal.
✘ 1 litre in 24 hours: This may be low-normal, not oliguria.
✘ 3 litres in 24 hours: This could be polyuria.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with acute post-streptococcal glomerulonephritis typically has', '["Painful passage of stones", "Increased urine output", "Massive proteinuria with very low albumin as the main feature", "Smoky (cola-coloured) urine, facial oedema and hypertension"]'::jsonb, 3, '✔ Smoky (cola-coloured) urine, facial oedema and hypertension: It follows a throat or skin infection by 1–3 weeks.

Why the other options are wrong:
✘ Massive proteinuria with very low albumin as the main feature: That is nephrotic syndrome.
✘ Painful passage of stones: That is urolithiasis.
✘ Increased urine output: Output falls.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Nephrotic syndrome is characterised by', '["Kidney stones", "Polyuria and thirst only", "Heavy proteinuria, low serum albumin, oedema and high cholesterol", "Haematuria with hypertension as the main features"]'::jsonb, 2, '✔ Heavy proteinuria, low serum albumin, oedema and high cholesterol: Children often have minimal change disease responding to steroids.

Why the other options are wrong:
✘ Haematuria with hypertension as the main features: That is nephritic syndrome.
✘ Kidney stones: Stones are a different condition.
✘ Polyuria and thirst only: That suggests diabetes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Renal colic pain typically', '["Is relieved by lying still", "Is felt only in the chest", "Radiates from the loin to the groin and comes in waves", "Is painless"]'::jsonb, 2, '✔ Radiates from the loin to the groin and comes in waves: The patient is restless; haematuria is common.

Why the other options are wrong:
✘ Is relieved by lying still: Patients with colic cannot keep still.
✘ Is felt only in the chest: Chest pain suggests cardiac or lung causes.
✘ Is painless: It is one of the most painful conditions.'),
('GNS 122–320 · Medical-Surgical Nursing', 'To help prevent recurrence of most kidney stones, the patient should', '["Avoid all exercise", "Restrict fluid to 500 ml a day", "Take high doses of vitamin C", "Drink plenty of fluid to pass 2–2.5 litres of urine a day"]'::jsonb, 3, '✔ Drink plenty of fluid to pass 2–2.5 litres of urine a day: Dilute urine reduces crystal formation.

Why the other options are wrong:
✘ Restrict fluid to 500 ml a day: This concentrates urine and promotes stones.
✘ Take high doses of vitamin C: This can increase oxalate stones.
✘ Avoid all exercise: Exercise does not cause stones.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The urine output in acute kidney injury is monitored most accurately by', '["Hourly measurement through a urinary catheter with a urometer", "Asking the patient how often he passes urine", "Weighing once a month", "Checking urine colour only"]'::jsonb, 0, '✔ Hourly measurement through a urinary catheter with a urometer: This allows early detection of falling output.

Why the other options are wrong:
✘ Asking the patient how often he passes urine: This is inaccurate.
✘ Weighing once a month: This is far too infrequent.
✘ Checking urine colour only: Colour does not measure volume.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A diet in end-stage kidney disease commonly limits', '["Potassium, phosphate, sodium and fluid", "Calories to under 500 a day", "Iron to zero", "Vitamin C entirely"]'::jsonb, 0, '✔ Potassium, phosphate, sodium and fluid: These accumulate when the kidneys fail.

Why the other options are wrong:
✘ Calories to under 500 a day: Enough energy is needed to prevent muscle breakdown.
✘ Vitamin C entirely: Supplements may be needed with dialysis.
✘ Iron to zero: Anaemia is common and iron is often needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The anaemia of chronic kidney disease is mainly due to', '["Reduced erythropoietin production by the kidneys", "Increased red cell production", "Excess vitamin B12", "Too much iron"]'::jsonb, 0, '✔ Reduced erythropoietin production by the kidneys: It is treated with erythropoietin and iron.

Why the other options are wrong:
✘ Too much iron: Iron overload does not cause it.
✘ Excess vitamin B12: This does not cause anaemia.
✘ Increased red cell production: Production is reduced.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An arteriovenous fistula arm for haemodialysis should NOT be used for', '["Normal light activity", "Dialysis needles by trained staff", "Feeling for a thrill", "Blood pressure measurement or venepuncture"]'::jsonb, 3, '✔ Blood pressure measurement or venepuncture: Pressure and needles can damage or clot the fistula.

Why the other options are wrong:
✘ Feeling for a thrill: Checking the thrill daily is correct care.
✘ Normal light activity: Light use is fine.
✘ Dialysis needles by trained staff: That is its purpose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A palpable thrill and audible bruit over an AV fistula indicate', '["Fluid overload", "Blockage", "The fistula is patent", "Infection"]'::jsonb, 2, '✔ The fistula is patent: Loss of the thrill suggests clotting and must be reported at once.

Why the other options are wrong:
✘ Infection: Infection shows redness, swelling and pus.
✘ Blockage: Blockage removes the thrill.
✘ Fluid overload: These signs relate to fistula flow.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cloudy peritoneal dialysis effluent suggests', '["Too much potassium", "Dehydration", "Normal dialysis", "Peritonitis"]'::jsonb, 3, '✔ Peritonitis: It is sent for cell count and culture; antibiotics are added to the dialysate.

Why the other options are wrong:
✘ Normal dialysis: Effluent should be clear and straw-coloured.
✘ Dehydration: Dehydration does not cloud the fluid.
✘ Too much potassium: This does not affect appearance.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Benign prostatic hyperplasia commonly causes', '["Diarrhoea", "Increased stream force", "Hesitancy, poor stream, frequency, nocturia and retention", "Haematemesis"]'::jsonb, 2, '✔ Hesitancy, poor stream, frequency, nocturia and retention: The enlarged gland narrows the urethra in older men.

Why the other options are wrong:
✘ Haematemesis: This is vomiting blood.
✘ Diarrhoea: This is not a feature.
✘ Increased stream force: The stream is weak.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After transurethral resection of the prostate, continuous bladder irrigation is given to', '["Prevent clots from blocking the catheter", "Increase blood loss", "Feed the patient", "Treat hypertension"]'::jsonb, 0, '✔ Prevent clots from blocking the catheter: The irrigation rate is adjusted to keep the urine light pink.

Why the other options are wrong:
✘ Feed the patient: It does not provide nutrition.
✘ Treat hypertension: It has no such effect.
✘ Increase blood loss: Its aim is to keep drainage clear.'),
('GNS 122–320 · Medical-Surgical Nursing', 'During urinary catheterisation the nurse should', '["Use strict aseptic technique and a closed drainage system", "Disconnect the bag daily to empty it", "Reuse the same catheter on another patient", "Keep the bag above the bladder"]'::jsonb, 0, '✔ Use strict aseptic technique and a closed drainage system: Catheters are the commonest cause of healthcare-associated UTI.

Why the other options are wrong:
✘ Reuse the same catheter on another patient: Catheters are single-use.
✘ Keep the bag above the bladder: This causes backflow.
✘ Disconnect the bag daily to empty it: The closed system should not be broken.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A urinary catheter balloon should be inflated with', '["Air", "Sterile water, using the volume stated on the catheter", "Tap water", "Antiseptic solution"]'::jsonb, 1, '✔ Sterile water, using the volume stated on the catheter: Saline can crystallise and air can float the catheter.

Why the other options are wrong:
✘ Air: Air allows the balloon to float and the catheter to fall out.
✘ Tap water: Tap water is not sterile.
✘ Antiseptic solution: This may damage the balloon and irritate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Signs of urinary tract infection include', '["Loss of taste", "Clear urine with no symptoms in all cases", "Bradycardia and weight gain", "Frequency, urgency, dysuria and cloudy offensive urine"]'::jsonb, 3, '✔ Frequency, urgency, dysuria and cloudy offensive urine: Older adults may present with confusion only.

Why the other options are wrong:
✘ Bradycardia and weight gain: These are not typical.
✘ Clear urine with no symptoms in all cases: Many have symptoms.
✘ Loss of taste: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The rule of nines for an adult gives each arm', '["18%", "1%", "9% of the body surface area", "36%"]'::jsonb, 2, '✔ 9% of the body surface area: Head 9%, each arm 9%, each leg 18%, front and back of trunk 18% each, perineum 1%.

Why the other options are wrong:
✘ 18%: Each leg is 18%.
✘ 1%: The perineum is 1%.
✘ 36%: The whole trunk front and back is 36%.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Burns that involve the full thickness of the skin are often', '["Painless with a white, leathery or charred surface", "Very painful with blisters", "Healed in 3 days", "Red without blisters like sunburn"]'::jsonb, 0, '✔ Painless with a white, leathery or charred surface: Nerve endings are destroyed; grafting is usually needed.

Why the other options are wrong:
✘ Very painful with blisters: That is a partial thickness burn.
✘ Red without blisters like sunburn: That is superficial.
✘ Healed in 3 days: Full thickness burns do not heal quickly.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The Parkland formula for burns fluid resuscitation is', '["10 ml × weight in the first hour only", "4 ml × body weight (kg) × % burn in the first 24 hours, half in the first 8 hours", "1 ml × weight × % burn over a week", "4 ml per kg per hour for a day only"]'::jsonb, 1, '✔ 4 ml × body weight (kg) × % burn in the first 24 hours, half in the first 8 hours: Ringer''s lactate is used; time is counted from the burn, not admission.

Why the other options are wrong:
✘ 1 ml × weight × % burn over a week: This is too little and too slow.
✘ 10 ml × weight in the first hour only: This is not the formula.
✘ 4 ml per kg per hour for a day only: This is maintenance, not burns resuscitation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most reliable guide to adequate fluid resuscitation in burns is', '["Urine output of at least 0.5 ml/kg/hour in adults (1 ml/kg/hour in children)", "The colour of the burn", "Thirst", "The patient''s appetite"]'::jsonb, 0, '✔ Urine output of at least 0.5 ml/kg/hour in adults (1 ml/kg/hour in children): Fluids are adjusted to urine output.

Why the other options are wrong:
✘ Thirst: Thirst is unreliable.
✘ The colour of the burn: This does not show fluid status.
✘ The patient''s appetite: Appetite does not reflect perfusion.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The best immediate first aid for a hot-water scald is to', '["Apply ice directly for an hour", "Apply butter or oil", "Burst all blisters", "Cool the burn under cool running water for 20 minutes"]'::jsonb, 3, '✔ Cool the burn under cool running water for 20 minutes: Remove jewellery, cover with cling film or a clean non-fluffy dressing.

Why the other options are wrong:
✘ Apply butter or oil: These trap heat and introduce infection.
✘ Apply ice directly for an hour: Ice causes further tissue damage and hypothermia.
✘ Burst all blisters: Blisters should be left for professionals.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Scabies is caused by', '["Lice", "A fungus", "A virus", "Sarcoptes scabiei, a mite"]'::jsonb, 3, '✔ Sarcoptes scabiei, a mite: Intense itching is worse at night, with burrows in finger webs and wrists.

Why the other options are wrong:
✘ A fungus: Fungal infections are tinea or candida.
✘ A virus: Viral rashes include measles and chickenpox.
✘ Lice: Lice cause pediculosis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When treating scabies with permethrin cream, the nurse should advise that', '["All household contacts are treated at the same time and clothing and bedding are washed hot", "Only the patient is treated", "Itching stops immediately", "The cream is applied to the face only"]'::jsonb, 0, '✔ All household contacts are treated at the same time and clothing and bedding are washed hot: Otherwise reinfestation occurs.

Why the other options are wrong:
✘ Only the patient is treated: Contacts often carry mites without symptoms.
✘ The cream is applied to the face only: It is applied from the neck down (whole body in infants).
✘ Itching stops immediately: Itching can persist for weeks after treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ringworm (tinea) is caused by', '["Viruses", "Worms", "Bacteria", "Dermatophyte fungi"]'::jsonb, 3, '✔ Dermatophyte fungi: It causes ring-shaped scaly patches and is treated with antifungals.

Why the other options are wrong:
✘ Worms: Despite the name, it is not caused by a worm.
✘ Bacteria: It is not bacterial.
✘ Viruses: It is not viral.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Impetigo is characterised by', '["A butterfly rash", "Silvery scales on elbows and knees", "Target lesions", "Honey-coloured crusts around the nose and mouth"]'::jsonb, 3, '✔ Honey-coloured crusts around the nose and mouth: It is a contagious staphylococcal or streptococcal skin infection.

Why the other options are wrong:
✘ Silvery scales on elbows and knees: That is psoriasis.
✘ Target lesions: That is erythema multiforme.
✘ A butterfly rash: That suggests lupus.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Psoriasis typically presents as', '["Blisters along one dermatome", "Well-defined red plaques with silvery scales on extensor surfaces", "Burrows between the fingers", "Honey-coloured crusts"]'::jsonb, 1, '✔ Well-defined red plaques with silvery scales on extensor surfaces: It is a chronic, non-infectious autoimmune condition.

Why the other options are wrong:
✘ Honey-coloured crusts: That is impetigo.
✘ Burrows between the fingers: That is scabies.
✘ Blisters along one dermatome: That is shingles.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Shingles (herpes zoster) is caused by', '["Measles virus", "Reactivation of the varicella-zoster virus", "Staphylococcus aureus", "Herpes simplex type 2"]'::jsonb, 1, '✔ Reactivation of the varicella-zoster virus: A painful blistering rash follows a dermatome on one side.

Why the other options are wrong:
✘ Herpes simplex type 2: This causes genital herpes.
✘ Measles virus: This causes measles.
✘ Staphylococcus aureus: This causes boils and impetigo.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A boil (furuncle) is an infection of a', '["Hair follicle, usually by Staphylococcus aureus", "Muscle", "Bone", "Sweat gland only"]'::jsonb, 0, '✔ Hair follicle, usually by Staphylococcus aureus: A carbuncle is several connected boils.

Why the other options are wrong:
✘ Sweat gland only: Hidradenitis affects apocrine sweat glands.
✘ Muscle: Muscle infection is pyomyositis.
✘ Bone: Bone infection is osteomyelitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Leprosy affects mainly the', '["Liver only", "Skin and peripheral nerves", "Lungs only", "Heart"]'::jsonb, 1, '✔ Skin and peripheral nerves: It causes anaesthetic patches; multidrug therapy cures it.

Why the other options are wrong:
✘ Lungs only: That is more typical of TB.
✘ Liver only: Leprosy is not mainly liver disease.
✘ Heart: The heart is not mainly affected.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A fracture in which the bone breaks through the skin is', '["Closed (simple) fracture", "Open (compound) fracture", "Greenstick fracture", "Stress fracture"]'::jsonb, 1, '✔ Open (compound) fracture: It carries a high risk of infection and needs antibiotics, tetanus cover and surgical cleaning.

Why the other options are wrong:
✘ Closed (simple) fracture: The skin is intact.
✘ Greenstick fracture: This is an incomplete fracture in children.
✘ Stress fracture: This is from repeated loading.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A greenstick fracture is common in children because their bones are', '["Without periosteum", "Fully calcified", "Soft and flexible", "Very brittle"]'::jsonb, 2, '✔ Soft and flexible: One side bends while the other side breaks.

Why the other options are wrong:
✘ Very brittle: Brittle bones break completely, as in osteoporosis.
✘ Fully calcified: Children''s bones are less calcified.
✘ Without periosteum: Children have a thick periosteum.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The earliest and most important sign of compartment syndrome is', '["Itching under the cast only", "Pain out of proportion to the injury, worse on passive stretch", "A cold red limb", "Absence of pulse as the first sign"]'::jsonb, 1, '✔ Pain out of proportion to the injury, worse on passive stretch: Pulses may still be present; urgent fasciotomy may be needed.

Why the other options are wrong:
✘ Absence of pulse as the first sign: Loss of pulse is a late sign.
✘ A cold red limb: This is not the earliest sign.
✘ Itching under the cast only: Itching is common and not specific.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A newly applied plaster of Paris cast should be', '["Rested on a hard edge", "Covered with a plastic bag for 48 hours", "Dried with a hot hair dryer", "Left uncovered to dry and elevated, handled with palms not fingertips"]'::jsonb, 3, '✔ Left uncovered to dry and elevated, handled with palms not fingertips: Fingertips leave dents that cause pressure sores.

Why the other options are wrong:
✘ Dried with a hot hair dryer: Heat can burn the skin.
✘ Covered with a plastic bag for 48 hours: This delays drying.
✘ Rested on a hard edge: This dents the cast.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Neurovascular observations of a limb in a cast include', '["Pupil size", "Bowel sounds", "Colour, warmth, capillary refill, pulses, sensation and movement of the fingers or toes", "Blood glucose only"]'::jsonb, 2, '✔ Colour, warmth, capillary refill, pulses, sensation and movement of the fingers or toes: Changes suggest compression and must be reported.

Why the other options are wrong:
✘ Blood glucose only: This does not assess the limb.
✘ Bowel sounds: These are abdominal.
✘ Pupil size: These are neurological, not limb checks.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Fat embolism syndrome classically follows', '["Fractures of the fingers", "Sprained ankles", "Tooth extraction", "Fractures of long bones such as the femur"]'::jsonb, 3, '✔ Fractures of long bones such as the femur: It presents with breathlessness, confusion and a petechial rash 24–72 hours later.

Why the other options are wrong:
✘ Fractures of the fingers: Small bones rarely cause it.
✘ Sprained ankles: Sprains do not release marrow fat.
✘ Tooth extraction: This is not associated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In skin traction, the nurse should check that', '["The patient''s feet press against the end of the bed", "The weights are removed at night", "The weights hang freely and are not resting on the floor or bed", "The ropes are knotted around the pulleys"]'::jsonb, 2, '✔ The weights hang freely and are not resting on the floor or bed: Traction is lost if weights rest on something.

Why the other options are wrong:
✘ The weights are removed at night: Traction must be continuous unless ordered.
✘ The patient''s feet press against the end of the bed: This cancels the traction.
✘ The ropes are knotted around the pulleys: Ropes must run freely.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which statement best describes osteoporosis?', '["Reduced bone mass that makes bones fragile and easy to fracture", "Soft bones due to vitamin D deficiency in adults", "Infection of bone", "Inflammation of joints"]'::jsonb, 0, '✔ Reduced bone mass that makes bones fragile and easy to fracture: It is common in post-menopausal women.

Why the other options are wrong:
✘ Infection of bone: That is osteomyelitis.
✘ Soft bones due to vitamin D deficiency in adults: That is osteomalacia.
✘ Inflammation of joints: That is arthritis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which joint pattern is typical of rheumatoid arthritis?', '["One large weight-bearing joint after wear and tear", "The big toe suddenly at night", "Only the spine in young men", "The small joints of the hands and feet symmetrically, with morning stiffness over an hour"]'::jsonb, 3, '✔ The small joints of the hands and feet symmetrically, with morning stiffness over an hour: It is an autoimmune disease.

Why the other options are wrong:
✘ One large weight-bearing joint after wear and tear: That is osteoarthritis.
✘ The big toe suddenly at night: That is gout.
✘ Only the spine in young men: That suggests ankylosing spondylitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Gout is caused by deposition of', '["Cholesterol", "Iron", "Calcium oxalate", "Uric acid (urate) crystals in the joints"]'::jsonb, 3, '✔ Uric acid (urate) crystals in the joints: It typically affects the big toe; allopurinol prevents attacks.

Why the other options are wrong:
✘ Calcium oxalate: This forms many kidney stones.
✘ Cholesterol: This forms gallstones.
✘ Iron: Iron deposition is haemochromatosis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Osteomyelitis in children with sickle cell disease is often due to', '["Salmonella species", "Plasmodium", "Candida", "Treponema"]'::jsonb, 0, '✔ Salmonella species: Staphylococcus aureus is still the commonest overall.

Why the other options are wrong:
✘ Plasmodium: Malaria does not cause osteomyelitis.
✘ Candida: Fungal osteomyelitis is rare.
✘ Treponema: This is not a common cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a total hip replacement, the patient should avoid', '["Deep-breathing exercises", "Using an abduction pillow", "Walking at all for 6 months", "Bending the hip beyond 90°, crossing the legs and turning the leg inwards"]'::jsonb, 3, '✔ Bending the hip beyond 90°, crossing the legs and turning the leg inwards: These positions risk dislocation.

Why the other options are wrong:
✘ Walking at all for 6 months: Early mobilisation is encouraged.
✘ Using an abduction pillow: An abduction pillow keeps the legs apart and is helpful.
✘ Deep-breathing exercises: These prevent chest complications.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient using crutches should bear weight on the', '["Hands and wrists, not the armpits", "Elbows on the crutch tops", "Shoulders only", "Armpits"]'::jsonb, 0, '✔ Hands and wrists, not the armpits: Pressure in the axilla can damage the brachial plexus (crutch palsy).

Why the other options are wrong:
✘ Armpits: This injures nerves.
✘ Elbows on the crutch tops: This is incorrect.
✘ Shoulders only: Weight goes through the hands.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Tetanus prophylaxis for a dirty wound in a person with unknown immunisation includes', '["Penicillin alone", "Tetanus toxoid vaccine and tetanus immunoglobulin, with wound cleaning", "Nothing if the wound is small", "BCG vaccine"]'::jsonb, 1, '✔ Tetanus toxoid vaccine and tetanus immunoglobulin, with wound cleaning: The immunoglobulin gives immediate passive protection.

Why the other options are wrong:
✘ Penicillin alone: Antibiotics alone do not neutralise toxin.
✘ Nothing if the wound is small: Small dirty wounds can cause tetanus.
✘ BCG vaccine: BCG protects against TB.'),
('GNS 315 · Emergency & Disaster Nursing', 'In adult basic life support, chest compressions are given at a rate of', '["60–80 per minute", "100–120 per minute", "140–160 per minute", "30–40 per minute"]'::jsonb, 1, '✔ 100–120 per minute: Push hard (5–6 cm) and fast, allowing full recoil.

Why the other options are wrong:
✘ 60–80 per minute: This is too slow.
✘ 140–160 per minute: This is too fast for effective filling.
✘ 30–40 per minute: This is far too slow.'),
('GNS 315 · Emergency & Disaster Nursing', 'The compression-to-ventilation ratio for adult CPR by a lone rescuer is', '["3:1", "30:2", "5:1", "15:2"]'::jsonb, 1, '✔ 30:2: Thirty compressions then two breaths, repeated.

Why the other options are wrong:
✘ 15:2: This is used by two rescuers for children.
✘ 5:1: This old ratio is no longer used.
✘ 3:1: This is the newborn ratio.'),
('GNS 315 · Emergency & Disaster Nursing', 'The correct depth of chest compressions in an adult is', '["8–10 cm", "Just enough to move the clothes", "5–6 cm", "1–2 cm"]'::jsonb, 2, '✔ 5–6 cm: Shallower compressions do not generate enough blood flow.

Why the other options are wrong:
✘ 1–2 cm: This is too shallow.
✘ 8–10 cm: This is too deep and causes injury.
✘ Just enough to move the clothes: This is ineffective.'),
('GNS 315 · Emergency & Disaster Nursing', 'The first step when you find a collapsed person is to', '["Move the person far away before checking anything", "Check for danger to yourself and the casualty", "Give the person water", "Start rescue breaths immediately"]'::jsonb, 1, '✔ Check for danger to yourself and the casualty: Then check response, open the airway and check breathing (DRSABC).

Why the other options are wrong:
✘ Start rescue breaths immediately: Safety and assessment come first.
✘ Give the person water: An unresponsive person must not be given fluids.
✘ Move the person far away before checking anything: Move only if the scene is unsafe.'),
('GNS 315 · Emergency & Disaster Nursing', 'After checking that an unconscious casualty is breathing normally, the first-aider places them in the', '["Prone without turning the head", "Supine position with a pillow under the head", "Sitting position", "Recovery position"]'::jsonb, 3, '✔ Recovery position: This keeps the airway open and lets vomit drain.

Why the other options are wrong:
✘ Supine position with a pillow under the head: The tongue may block the airway.
✘ Sitting position: An unconscious person cannot maintain this.
✘ Prone without turning the head: This restricts breathing.'),
('GNS 315 · Emergency & Disaster Nursing', 'The universal sign of choking is', '["Holding the chest", "Pointing to the head", "Clutching the throat with the hands", "Waving both arms"]'::jsonb, 2, '✔ Clutching the throat with the hands: If the person cannot speak or cough, give back blows then abdominal thrusts.

Why the other options are wrong:
✘ Waving both arms: This is not the recognised sign.
✘ Holding the chest: This suggests chest pain.
✘ Pointing to the head: This is not a choking sign.'),
('GNS 315 · Emergency & Disaster Nursing', 'For a conscious adult with severe choking, the nurse gives', '["Water to drink", "Chest compressions while the person is still conscious", "Up to 5 back blows, then up to 5 abdominal thrusts, repeated", "A finger sweep without seeing the object"]'::jsonb, 2, '✔ Up to 5 back blows, then up to 5 abdominal thrusts, repeated: If the person becomes unconscious, start CPR.

Why the other options are wrong:
✘ Water to drink: This may worsen obstruction.
✘ A finger sweep without seeing the object: Blind finger sweeps push the object deeper.
✘ Chest compressions while the person is still conscious: These are used when unconscious.'),
('GNS 315 · Emergency & Disaster Nursing', 'In triage at a mass casualty incident, the patient with an obstructed airway who breathes once it is opened is tagged', '["Green (minor)", "Black (dead or expectant)", "Yellow (delayed)", "Red (immediate)"]'::jsonb, 3, '✔ Red (immediate): Immediate life-threats that can be helped are treated first.

Why the other options are wrong:
✘ Green (minor): Green is for the walking wounded.
✘ Yellow (delayed): Yellow is serious but stable.
✘ Black (dead or expectant): Black is for those not breathing after airway opening.'),
('GNS 315 · Emergency & Disaster Nursing', 'The walking wounded in START triage are labelled', '["Red", "Black", "Green", "Yellow"]'::jsonb, 2, '✔ Green: They have minor injuries and can wait.

Why the other options are wrong:
✘ Red: Red is immediate.
✘ Black: Black is dead or expectant.
✘ Yellow: Yellow is delayed but needs treatment.'),
('GNS 315 · Emergency & Disaster Nursing', 'Which list gives the phases of the disaster management cycle?', '["Mitigation, preparedness, response and recovery", "Panic, blame and silence", "Only response", "Diagnosis and surgery"]'::jsonb, 0, '✔ Mitigation, preparedness, response and recovery: Each phase reduces loss and builds resilience.

Why the other options are wrong:
✘ Panic, blame and silence: These are not management phases.
✘ Only response: Response is just one phase.
✘ Diagnosis and surgery: These are clinical activities.'),
('GNS 315 · Emergency & Disaster Nursing', 'A disaster plan should be', '["Made up on the day of the disaster", "Written in advance, known to staff and rehearsed in drills", "Kept secret from staff", "Used once and discarded"]'::jsonb, 1, '✔ Written in advance, known to staff and rehearsed in drills: Practice exposes weaknesses before a real event.

Why the other options are wrong:
✘ Made up on the day of the disaster: This causes confusion.
✘ Kept secret from staff: Staff must know their roles.
✘ Used once and discarded: Plans are reviewed and updated.'),
('GNS 315 · Emergency & Disaster Nursing', 'The first aid for a snake bite includes', '["Applying a tight tourniquet", "Cutting and sucking the wound", "Giving alcohol to drink", "Keeping the person calm and still, immobilising the limb, removing rings, and getting to hospital quickly"]'::jsonb, 3, '✔ Keeping the person calm and still, immobilising the limb, removing rings, and getting to hospital quickly: Antivenom is the specific treatment.

Why the other options are wrong:
✘ Cutting and sucking the wound: This causes harm and does not remove venom.
✘ Applying a tight tourniquet: Tight tourniquets cause ischaemia and limb loss.
✘ Giving alcohol to drink: Alcohol is harmful.'),
('GNS 315 · Emergency & Disaster Nursing', 'In kerosene (paraffin) poisoning, the first-aider should NOT', '["Seek medical help quickly", "Keep the airway clear", "Induce vomiting", "Remove contaminated clothing"]'::jsonb, 2, '✔ Induce vomiting: Vomiting causes aspiration into the lungs and chemical pneumonitis.

Why the other options are wrong:
✘ Seek medical help quickly: This is correct.
✘ Keep the airway clear: This is correct.
✘ Remove contaminated clothing: This is correct.'),
('GNS 315 · Emergency & Disaster Nursing', 'First aid for a chemical splash in the eye is to', '["Apply an eye pad immediately without washing", "Irrigate the eye with large amounts of clean water for at least 15–20 minutes", "Neutralise with vinegar", "Rub the eye"]'::jsonb, 1, '✔ Irrigate the eye with large amounts of clean water for at least 15–20 minutes: Then seek medical help.

Why the other options are wrong:
✘ Rub the eye: This spreads the chemical and causes injury.
✘ Apply an eye pad immediately without washing: Washing comes first.
✘ Neutralise with vinegar: Neutralising agents cause further heat and damage.'),
('GNS 315 · Emergency & Disaster Nursing', 'During an epileptic seizure, the first-aider should', '["Give water during the fit", "Put a spoon in the mouth", "Protect the head, remove harmful objects and time the seizure", "Restrain the limbs"]'::jsonb, 2, '✔ Protect the head, remove harmful objects and time the seizure: Turn the person into the recovery position when the jerking stops.

Why the other options are wrong:
✘ Put a spoon in the mouth: This can break teeth and block the airway.
✘ Restrain the limbs: This can cause injury.
✘ Give water during the fit: This causes choking.'),
('GNS 315 · Emergency & Disaster Nursing', 'A seizure lasting more than 5 minutes needs', '["Waiting for 30 minutes before acting", "Pouring cold water on the face", "Holding the person tightly", "Emergency treatment as status epilepticus, e.g. buccal midazolam or rectal diazepam"]'::jsonb, 3, '✔ Emergency treatment as status epilepticus, e.g. buccal midazolam or rectal diazepam: Prolonged fits cause brain damage.

Why the other options are wrong:
✘ Waiting for 30 minutes before acting: Delay worsens outcome.
✘ Holding the person tightly: Restraint does not stop a fit.
✘ Pouring cold water on the face: This is not effective.'),
('GNS 315 · Emergency & Disaster Nursing', 'A person rescued from drowning who is not breathing should', '["Have abdominal thrusts to remove water", "Be warmed before any CPR", "Be turned upside down to drain water", "Receive 5 initial rescue breaths and then CPR"]'::jsonb, 3, '✔ Receive 5 initial rescue breaths and then CPR: Hypoxia is the main problem in drowning.

Why the other options are wrong:
✘ Be turned upside down to drain water: This wastes time and is not effective.
✘ Have abdominal thrusts to remove water: This delays ventilation and risks vomiting.
✘ Be warmed before any CPR: CPR comes first.'),
('GNS 315 · Emergency & Disaster Nursing', 'Heat stroke differs from heat exhaustion by', '["Normal temperature and sweating", "A core temperature over 40 °C with confusion or altered consciousness", "Low body temperature", "Mild thirst only"]'::jsonb, 1, '✔ A core temperature over 40 °C with confusion or altered consciousness: Rapid cooling is life-saving.

Why the other options are wrong:
✘ Mild thirst only: That is mild dehydration.
✘ Normal temperature and sweating: That is heat exhaustion at most.
✘ Low body temperature: That is hypothermia.'),
('GNS 315 · Emergency & Disaster Nursing', 'A tourniquet in first aid is acceptable for', '["Snake bites", "Life-threatening limb bleeding that direct pressure cannot control", "All minor cuts", "Nosebleeds"]'::jsonb, 1, '✔ Life-threatening limb bleeding that direct pressure cannot control: Note the time it was applied.

Why the other options are wrong:
✘ All minor cuts: Direct pressure is enough.
✘ Snake bites: Tourniquets are not used for snake bites.
✘ Nosebleeds: Pinching the nose is used.'),
('GNS 315 · Emergency & Disaster Nursing', 'Signs of shock include', '["Normal colour and alertness", "High blood pressure and bradycardia", "Pale cold clammy skin, rapid weak pulse, low blood pressure and confusion", "Flushed hot dry skin with slow pulse"]'::jsonb, 2, '✔ Pale cold clammy skin, rapid weak pulse, low blood pressure and confusion: Lay the person flat, raise the legs, keep warm and get help.

Why the other options are wrong:
✘ Flushed hot dry skin with slow pulse: This is not the usual shock picture.
✘ High blood pressure and bradycardia: This suggests raised intracranial pressure.
✘ Normal colour and alertness: These are normal findings.'),
('GNS 315 · Emergency & Disaster Nursing', 'Anaphylaxis is treated first with', '["Oral antihistamine alone", "Paracetamol", "Intramuscular adrenaline 0.5 mg (0.5 ml of 1:1000) into the outer thigh in adults", "IV adrenaline 1:1000 push by any nurse"]'::jsonb, 2, '✔ Intramuscular adrenaline 0.5 mg (0.5 ml of 1:1000) into the outer thigh in adults: Repeat after 5 minutes if needed; then oxygen, fluids, antihistamine and steroids.

Why the other options are wrong:
✘ Oral antihistamine alone: Antihistamines are too slow and do not reverse airway or circulatory collapse.
✘ IV adrenaline 1:1000 push by any nurse: IV adrenaline is used only by experienced staff with monitoring and in diluted form.
✘ Paracetamol: Paracetamol has no role.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The classic symptoms of diabetes mellitus are', '["Constipation and hair loss", "Oliguria and weight gain", "Fever and rash", "Polyuria, polydipsia and polyphagia with weight loss"]'::jsonb, 3, '✔ Polyuria, polydipsia and polyphagia with weight loss: Glucose spills into the urine and draws water with it.

Why the other options are wrong:
✘ Oliguria and weight gain: These are not classic diabetic symptoms.
✘ Constipation and hair loss: These suggest hypothyroidism.
✘ Fever and rash: These suggest infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A fasting plasma glucose diagnostic of diabetes is', '["4.0 mmol/L", "7.0 mmol/L or more", "6.0 mmol/L", "5.5 mmol/L"]'::jsonb, 1, '✔ 7.0 mmol/L or more: A random glucose of 11.1 mmol/L or more with symptoms is also diagnostic; HbA1c 48 mmol/mol (6.5%) or more.

Why the other options are wrong:
✘ 4.0 mmol/L: This is normal.
✘ 5.5 mmol/L: This is normal.
✘ 6.0 mmol/L: This is impaired fasting glucose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A diabetic patient on insulin who becomes sweaty, shaky and confused should be treated first with', '["Fast-acting sugar if conscious (e.g. glucose tablets or sweet drink), then a starchy snack", "A cold shower", "Nothing until the next meal", "Extra insulin"]'::jsonb, 0, '✔ Fast-acting sugar if conscious (e.g. glucose tablets or sweet drink), then a starchy snack: If unconscious, give IV glucose or IM glucagon.

Why the other options are wrong:
✘ Extra insulin: Insulin worsens hypoglycaemia.
✘ A cold shower: This does not treat low glucose.
✘ Nothing until the next meal: Hypoglycaemia can cause fits and death.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Diabetic ketoacidosis is treated with', '["IV fluids, IV insulin infusion and potassium replacement with close monitoring", "Withholding insulin", "Fluid restriction", "Oral glucose"]'::jsonb, 0, '✔ IV fluids, IV insulin infusion and potassium replacement with close monitoring: Fluids come first; potassium falls as insulin drives it into cells.

Why the other options are wrong:
✘ Oral glucose: The glucose is already high.
✘ Withholding insulin: DKA is caused by insulin lack.
✘ Fluid restriction: Patients are severely dehydrated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Insulin is best stored', '["In direct sunlight", "In a hot car", "In a refrigerator at 2–8 °C, not frozen; the in-use pen can stay at room temperature for about 4 weeks", "In the freezer"]'::jsonb, 2, '✔ In a refrigerator at 2–8 °C, not frozen; the in-use pen can stay at room temperature for about 4 weeks: Heat and freezing damage insulin.

Why the other options are wrong:
✘ In the freezer: Freezing destroys it.
✘ In direct sunlight: Heat destroys it.
✘ In a hot car: Heat destroys it.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Diabetic foot care advice includes', '["Daily inspection of the feet, never walking barefoot, and well-fitting shoes", "Walking barefoot to toughen the skin", "Soaking the feet in hot water daily", "Cutting corns with a razor blade at home"]'::jsonb, 0, '✔ Daily inspection of the feet, never walking barefoot, and well-fitting shoes: Neuropathy means injuries go unnoticed.

Why the other options are wrong:
✘ Soaking the feet in hot water daily: Loss of sensation risks burns.
✘ Cutting corns with a razor blade at home: This causes infection.
✘ Walking barefoot to toughen the skin: This causes injury.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Graves'' disease commonly presents with', '["Bradycardia and dry coarse skin", "Weight gain and cold intolerance", "Low blood glucose", "Weight loss, heat intolerance, tremor, tachycardia and exophthalmos"]'::jsonb, 3, '✔ Weight loss, heat intolerance, tremor, tachycardia and exophthalmos: It is autoimmune hyperthyroidism.

Why the other options are wrong:
✘ Weight gain and cold intolerance: These suggest hypothyroidism.
✘ Bradycardia and dry coarse skin: These suggest hypothyroidism.
✘ Low blood glucose: This is not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After thyroidectomy, the nurse keeps at the bedside', '["A urinary catheter set only", "A plaster of Paris kit", "Insulin infusion", "A tracheostomy set, suction and calcium gluconate"]'::jsonb, 3, '✔ A tracheostomy set, suction and calcium gluconate: Haemorrhage can compress the airway and parathyroid damage causes hypocalcaemia.

Why the other options are wrong:
✘ A plaster of Paris kit: This is not needed.
✘ Insulin infusion: This is not routine after thyroid surgery.
✘ A urinary catheter set only: This is not the key concern.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hoarseness after thyroidectomy may indicate injury to the', '["Facial nerve", "Phrenic nerve", "Vagus at the abdomen", "Recurrent laryngeal nerve"]'::jsonb, 3, '✔ Recurrent laryngeal nerve: Ask the patient to speak at intervals to check the voice.

Why the other options are wrong:
✘ Facial nerve: This controls facial muscles.
✘ Vagus at the abdomen: The relevant branch is in the neck.
✘ Phrenic nerve: This supplies the diaphragm.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Addison''s disease is caused by', '["Excess thyroid hormone", "Excess growth hormone", "Failure of the adrenal cortex", "Excess cortisol"]'::jsonb, 2, '✔ Failure of the adrenal cortex: It leads to low cortisol and aldosterone, with weakness, hypotension and pigmentation.

Why the other options are wrong:
✘ Excess cortisol: That is Cushing''s syndrome.
✘ Excess growth hormone: That is acromegaly or gigantism.
✘ Excess thyroid hormone: That is hyperthyroidism.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Moon face, central obesity, purple striae and thin skin suggest', '["Addison''s disease", "Hypothyroidism", "Diabetes insipidus", "Cushing''s syndrome"]'::jsonb, 3, '✔ Cushing''s syndrome: It is due to excess cortisol, often from long-term steroid use.

Why the other options are wrong:
✘ Addison''s disease: This is cortisol deficiency.
✘ Hypothyroidism: This causes puffy face but not striae and central obesity in this pattern.
✘ Diabetes insipidus: This causes polyuria with dilute urine.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Diabetes insipidus is caused by', '["Excess ADH", "Lack of antidiuretic hormone or kidney resistance to it", "Excess sugar intake", "Lack of insulin"]'::jsonb, 1, '✔ Lack of antidiuretic hormone or kidney resistance to it: Large volumes of dilute urine are passed; it is treated with desmopressin.

Why the other options are wrong:
✘ Lack of insulin: That is diabetes mellitus.
✘ Excess sugar intake: Sugar does not cause DI.
✘ Excess ADH: That causes SIADH with water retention.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Long-term steroid therapy must not be stopped suddenly because', '["It causes hypoglycaemia always", "It causes immediate weight gain", "It can cause an adrenal crisis", "It causes hair growth overnight"]'::jsonb, 2, '✔ It can cause an adrenal crisis: Steroids suppress the body''s own cortisol, so doses are tapered.

Why the other options are wrong:
✘ It causes immediate weight gain: This is not the danger.
✘ It causes hair growth overnight: This is not the reason.
✘ It causes hypoglycaemia always: Adrenal crisis is the danger.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which three responses are scored in the Glasgow Coma Scale?', '["Eye opening, verbal response and motor response", "Pulse, blood pressure and temperature", "Pain, nausea and appetite", "Pupils, reflexes and power only"]'::jsonb, 0, '✔ Eye opening, verbal response and motor response: The score ranges from 3 to 15; 8 or less usually needs airway protection.

Why the other options are wrong:
✘ Pulse, blood pressure and temperature: These are vital signs.
✘ Pupils, reflexes and power only: Pupils are recorded alongside the GCS but are not part of the score.
✘ Pain, nausea and appetite: These are not part of the GCS.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The lowest possible GCS score is', '["3", "0", "1", "8"]'::jsonb, 0, '✔ 3: Each of the three parts has a minimum score of 1.

Why the other options are wrong:
✘ 0: There is no zero score.
✘ 1: The minimum is 1 per component.
✘ 8: 8 indicates coma, not the lowest score.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cushing''s triad of raised intracranial pressure is', '["Fever, rash and stiff neck", "Low BP, fast pulse and fast breathing", "Rising blood pressure with wide pulse pressure, slowing pulse and irregular breathing", "Hypoglycaemia, sweating and tremor"]'::jsonb, 2, '✔ Rising blood pressure with wide pulse pressure, slowing pulse and irregular breathing: It is a late sign of brainstem compression.

Why the other options are wrong:
✘ Low BP, fast pulse and fast breathing: This is shock.
✘ Fever, rash and stiff neck: These suggest meningitis.
✘ Hypoglycaemia, sweating and tremor: These are hypoglycaemia signs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with raised intracranial pressure is positioned with the head', '["Raised about 30° with the neck straight", "Flat and turned sharply to the side", "Lower than the feet", "Flexed onto the chest"]'::jsonb, 0, '✔ Raised about 30° with the neck straight: This helps venous drainage from the brain.

Why the other options are wrong:
✘ Flat and turned sharply to the side: This impedes venous drainage.
✘ Lower than the feet: This raises intracranial pressure.
✘ Flexed onto the chest: This compresses the neck veins.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Kernig''s sign and neck stiffness are signs of', '["Meningeal irritation, as in meningitis", "Peripheral neuropathy", "Stroke", "Hypoglycaemia"]'::jsonb, 0, '✔ Meningeal irritation, as in meningitis: A purpuric non-blanching rash suggests meningococcal disease.

Why the other options are wrong:
✘ Stroke: Stroke causes focal weakness.
✘ Peripheral neuropathy: This causes numbness in a glove-and-stocking pattern.
✘ Hypoglycaemia: This causes sweating and confusion.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The FAST test for stroke stands for', '["Face, Arms, Speech, Time", "Feet, Ankles, Shins, Toes", "Fever, Abdomen, Skin, Temperature", "Fluids, Antibiotics, Sugar, Thrombolysis"]'::jsonb, 0, '✔ Face, Arms, Speech, Time: Facial droop, arm weakness or speech problems mean call for help immediately.

Why the other options are wrong:
✘ Fever, Abdomen, Skin, Temperature: These are not the FAST letters.
✘ Fluids, Antibiotics, Sugar, Thrombolysis: These are not FAST.
✘ Feet, Ankles, Shins, Toes: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A right-sided brain stroke usually causes weakness of the', '["Face only on the right", "Both legs only", "Right side of the body", "Left side of the body"]'::jsonb, 3, '✔ Left side of the body: Motor pathways cross in the medulla.

Why the other options are wrong:
✘ Right side of the body: That follows a left hemisphere stroke.
✘ Both legs only: This suggests spinal cord problems.
✘ Face only on the right: The face is usually affected on the same side as the body.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Aphasia commonly follows a stroke in the', '["Left (dominant) hemisphere", "Cerebellum", "Spinal cord", "Right hemisphere in most people"]'::jsonb, 0, '✔ Left (dominant) hemisphere: Speech centres (Broca and Wernicke) are in the dominant hemisphere in most people.

Why the other options are wrong:
✘ Right hemisphere in most people: The right is usually non-dominant for language.
✘ Cerebellum: The cerebellum affects coordination.
✘ Spinal cord: The spinal cord does not control language.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Parkinson''s disease is due to loss of', '["Dopamine-producing cells in the substantia nigra", "Myelin in the peripheral nerves", "Insulin-producing cells", "Acetylcholine receptors at the muscle"]'::jsonb, 0, '✔ Dopamine-producing cells in the substantia nigra: Features are tremor at rest, rigidity and slow movement.

Why the other options are wrong:
✘ Insulin-producing cells: That is diabetes.
✘ Myelin in the peripheral nerves: That is Guillain-Barré syndrome.
✘ Acetylcholine receptors at the muscle: That is myasthenia gravis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Myasthenia gravis typically causes', '["Constant rigidity", "Sensory loss in a glove distribution", "Muscle weakness that worsens with activity and improves with rest, often ptosis and double vision", "Seizures"]'::jsonb, 2, '✔ Muscle weakness that worsens with activity and improves with rest, often ptosis and double vision: It is autoimmune damage to acetylcholine receptors.

Why the other options are wrong:
✘ Constant rigidity: That suggests Parkinson''s.
✘ Sensory loss in a glove distribution: That is neuropathy.
✘ Seizures: These are not a feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a cervical spine injury should be moved by', '["Sitting him up quickly", "Log-rolling with in-line immobilisation of the head and neck", "Lifting by the arms and legs only", "Turning the head first"]'::jsonb, 1, '✔ Log-rolling with in-line immobilisation of the head and neck: The spine is kept straight to avoid further cord damage.

Why the other options are wrong:
✘ Sitting him up quickly: This risks cord injury.
✘ Lifting by the arms and legs only: The spine is not protected.
✘ Turning the head first: The head must move with the body.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Autonomic dysreflexia in a patient with a high spinal injury is often triggered by', '["Cold drinks", "A full bladder or constipation", "Too much sleep", "Low blood glucose"]'::jsonb, 1, '✔ A full bladder or constipation: Remove the cause and sit the patient up; severe hypertension can cause stroke.

Why the other options are wrong:
✘ Low blood glucose: This is not the usual trigger.
✘ Cold drinks: These are not triggers.
✘ Too much sleep: This is not a trigger.'),
('GNS 122–320 · Medical-Surgical Nursing', 'What is the pattern of inheritance of sickle cell disease?', '["Autosomal dominant", "Autosomal recessive", "Not inherited", "X-linked recessive"]'::jsonb, 1, '✔ Autosomal recessive: Two carrier (AS) parents have a 1 in 4 chance with each pregnancy of an SS child.

Why the other options are wrong:
✘ X-linked recessive: That is haemophilia.
✘ Autosomal dominant: One affected parent would pass it to half of children.
✘ Not inherited: It is genetic.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Down syndrome is caused by', '["An extra chromosome 21 (trisomy 21)", "An extra X chromosome in a male", "Folic acid deficiency", "A missing X chromosome"]'::jsonb, 0, '✔ An extra chromosome 21 (trisomy 21): The risk rises with maternal age.

Why the other options are wrong:
✘ A missing X chromosome: That is Turner syndrome.
✘ An extra X chromosome in a male: That is Klinefelter syndrome.
✘ Folic acid deficiency: This causes neural tube defects.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A cerebrospinal fluid leak from the nose after head injury should be managed by', '["Packing the nose firmly", "Nasal suction", "Not packing the nose or blowing it, and reporting it", "Asking the patient to blow hard"]'::jsonb, 2, '✔ Not packing the nose or blowing it, and reporting it: It indicates a base-of-skull fracture with risk of meningitis.

Why the other options are wrong:
✘ Packing the nose firmly: This traps infection.
✘ Nasal suction: This risks brain injury.
✘ Asking the patient to blow hard: This forces air and organisms into the skull.'),
('GNS 314 · Mental Health Nursing', 'A false fixed belief that is not shared by the person''s culture is a', '["Delusion", "Obsession", "Illusion", "Hallucination"]'::jsonb, 0, '✔ Delusion: It is held despite evidence against it, e.g. believing one is being poisoned.

Why the other options are wrong:
✘ Hallucination: A hallucination is a perception without a stimulus.
✘ Illusion: An illusion is a misinterpretation of a real stimulus.
✘ Obsession: An obsession is an unwanted intrusive thought the person recognises as their own.'),
('GNS 314 · Mental Health Nursing', 'Hearing voices when no one is speaking is a', '["Auditory hallucination", "Illusion", "Delusion of grandeur", "Flight of ideas"]'::jsonb, 0, '✔ Auditory hallucination: It is common in schizophrenia.

Why the other options are wrong:
✘ Delusion of grandeur: This is a false belief of special importance.
✘ Illusion: An illusion needs a real stimulus.
✘ Flight of ideas: This is a thought disorder seen in mania.'),
('GNS 314 · Mental Health Nursing', 'When a patient reports hearing voices, the nurse should', '["Argue that the voices are not real", "Ignore the patient", "Pretend to hear the voices too", "Acknowledge the patient''s experience without agreeing that the voices are real, and focus on reality"]'::jsonb, 3, '✔ Acknowledge the patient''s experience without agreeing that the voices are real, and focus on reality: Ask what the voices say, especially commands to harm.

Why the other options are wrong:
✘ Argue that the voices are not real: Arguing breaks trust.
✘ Pretend to hear the voices too: This reinforces the hallucination.
✘ Ignore the patient: This misses risk.'),
('GNS 314 · Mental Health Nursing', 'The positive symptoms of schizophrenia include', '["Low mood and guilt", "Social withdrawal and flat affect", "Elevated mood and grandiosity", "Hallucinations, delusions and disorganised speech"]'::jsonb, 3, '✔ Hallucinations, delusions and disorganised speech: Negative symptoms are withdrawal, flat affect and poor motivation.

Why the other options are wrong:
✘ Social withdrawal and flat affect: These are negative symptoms.
✘ Low mood and guilt: These are depressive symptoms.
✘ Elevated mood and grandiosity: These suggest mania.'),
('GNS 314 · Mental Health Nursing', 'A common side effect of typical antipsychotics such as haloperidol is', '["Extrapyramidal effects such as tremor, rigidity and dystonia", "Weight loss in every patient", "Hypoglycaemia", "Increased hearing"]'::jsonb, 0, '✔ Extrapyramidal effects such as tremor, rigidity and dystonia: Acute dystonia is treated with an anticholinergic such as procyclidine or benzhexol.

Why the other options are wrong:
✘ Weight loss in every patient: Weight gain is more common with many antipsychotics.
✘ Hypoglycaemia: This is not typical.
✘ Increased hearing: This is not a side effect.'),
('GNS 314 · Mental Health Nursing', 'Neuroleptic malignant syndrome presents with', '["Excessive saliva only", "Mild drowsiness only", "High fever, muscle rigidity, confusion and unstable blood pressure", "Low temperature and floppy muscles"]'::jsonb, 2, '✔ High fever, muscle rigidity, confusion and unstable blood pressure: It is an emergency; stop the antipsychotic.

Why the other options are wrong:
✘ Low temperature and floppy muscles: This is not NMS.
✘ Mild drowsiness only: This is a common minor effect.
✘ Excessive saliva only: This is clozapine hypersalivation.'),
('GNS 314 · Mental Health Nursing', 'Clozapine requires regular blood monitoring because it can cause', '["Agranulocytosis", "Kidney stones", "Hyperkalaemia", "Hypothyroidism"]'::jsonb, 0, '✔ Agranulocytosis: A low neutrophil count can cause fatal infection.

Why the other options are wrong:
✘ Hyperkalaemia: This is not the concern.
✘ Hypothyroidism: That is a lithium effect.
✘ Kidney stones: These are not the concern.'),
('GNS 314 · Mental Health Nursing', 'Lithium toxicity is suggested by', '["Coarse tremor, vomiting, diarrhoea, confusion and unsteadiness", "Weight loss and hunger", "Fine tremor only at a normal level", "Hair growth"]'::jsonb, 0, '✔ Coarse tremor, vomiting, diarrhoea, confusion and unsteadiness: Levels are kept around 0.4–1.0 mmol/L; dehydration raises levels.

Why the other options are wrong:
✘ Fine tremor only at a normal level: A fine tremor is common at therapeutic levels.
✘ Weight loss and hunger: These are not toxicity signs.
✘ Hair growth: This is not a sign.'),
('GNS 314 · Mental Health Nursing', 'A patient on lithium should be told to', '["Stop eating salt completely", "Keep a steady salt and fluid intake and avoid dehydration", "Skip blood tests if well", "Take ibuprofen freely for pain"]'::jsonb, 1, '✔ Keep a steady salt and fluid intake and avoid dehydration: Low salt or fluid loss raises lithium levels.

Why the other options are wrong:
✘ Stop eating salt completely: This raises lithium levels dangerously.
✘ Take ibuprofen freely for pain: NSAIDs raise lithium levels.
✘ Skip blood tests if well: Regular levels are essential.'),
('GNS 314 · Mental Health Nursing', 'The most important nursing priority for a severely depressed patient is', '["Assessing and managing the risk of suicide", "Leaving the patient alone to rest", "Encouraging competitive group games", "Telling the patient to cheer up"]'::jsonb, 0, '✔ Assessing and managing the risk of suicide: Ask directly about suicidal thoughts and plans; asking does not put the idea in the mind.

Why the other options are wrong:
✘ Encouraging competitive group games: These may increase feelings of failure.
✘ Leaving the patient alone to rest: Isolation increases risk.
✘ Telling the patient to cheer up: This dismisses feelings.'),
('GNS 314 · Mental Health Nursing', 'Suicide risk may increase when a depressed patient', '["Is sleeping well", "Is still in bed all day", "Suddenly appears calm and more energetic after starting treatment", "Asks about discharge plans for the family"]'::jsonb, 2, '✔ Suddenly appears calm and more energetic after starting treatment: Energy may return before mood improves, giving the means to act.

Why the other options are wrong:
✘ Is still in bed all day: This is not when risk peaks.
✘ Is sleeping well: Better sleep is usually a good sign.
✘ Asks about discharge plans for the family: This alone is not a sign.'),
('GNS 314 · Mental Health Nursing', 'Mania is characterised by', '["Repeated handwashing to relieve anxiety", "Fear of open spaces", "Elevated or irritable mood, pressured speech, flight of ideas, reduced need for sleep and grandiosity", "Low mood and hopelessness"]'::jsonb, 2, '✔ Elevated or irritable mood, pressured speech, flight of ideas, reduced need for sleep and grandiosity: Provide a calm, low-stimulus environment.

Why the other options are wrong:
✘ Low mood and hopelessness: These are depressive features.
✘ Fear of open spaces: That is agoraphobia.
✘ Repeated handwashing to relieve anxiety: That is OCD.'),
('GNS 314 · Mental Health Nursing', 'A patient with mania should be given', '["High-calorie finger foods and drinks they can take while moving", "A noisy group activity", "Long debates to correct grandiose ideas", "Nothing to eat until calm"]'::jsonb, 0, '✔ High-calorie finger foods and drinks they can take while moving: Manic patients are too busy to sit for meals.

Why the other options are wrong:
✘ A noisy group activity: Stimulation worsens mania.
✘ Long debates to correct grandiose ideas: These increase agitation.
✘ Nothing to eat until calm: Patients risk exhaustion and dehydration.'),
('GNS 314 · Mental Health Nursing', 'Delirium differs from dementia because delirium', '["Never affects attention", "Has a sudden onset, fluctuates and is usually reversible", "Develops slowly over years", "Is always permanent"]'::jsonb, 1, '✔ Has a sudden onset, fluctuates and is usually reversible: It has a medical cause such as infection, drugs or dehydration.

Why the other options are wrong:
✘ Develops slowly over years: That describes dementia.
✘ Never affects attention: Inattention is the hallmark of delirium.
✘ Is always permanent: Delirium usually resolves when the cause is treated.'),
('GNS 314 · Mental Health Nursing', 'Which condition causes most cases of dementia?', '["Depression", "Alzheimer''s disease", "Delirium", "Schizophrenia"]'::jsonb, 1, '✔ Alzheimer''s disease: Vascular dementia is the second commonest.

Why the other options are wrong:
✘ Delirium: Delirium is acute, not dementia.
✘ Schizophrenia: This is a psychotic disorder.
✘ Depression: Depression can mimic dementia (pseudodementia) but is not its commonest cause.'),
('GNS 314 · Mental Health Nursing', 'Delirium tremens occurs', '["Only in people who never drink", "During heavy drinking only", "After one glass of wine", "About 2–3 days after stopping heavy alcohol use"]'::jsonb, 3, '✔ About 2–3 days after stopping heavy alcohol use: It causes confusion, tremor, hallucinations and fits; benzodiazepines treat it.

Why the other options are wrong:
✘ During heavy drinking only: It is a withdrawal state.
✘ After one glass of wine: It follows prolonged heavy use.
✘ Only in people who never drink: It is linked to alcohol dependence.'),
('GNS 314 · Mental Health Nursing', 'A patient performs the same ritual many times to relieve anxiety. This is', '["A compulsion in obsessive-compulsive disorder", "A delusion", "A hallucination", "Mania"]'::jsonb, 0, '✔ A compulsion in obsessive-compulsive disorder: Resisting increases anxiety; CBT with exposure and response prevention helps.

Why the other options are wrong:
✘ A delusion: Compulsions are acts, not beliefs.
✘ A hallucination: This is not a perceptual disturbance.
✘ Mania: Mania is a mood disorder.'),
('GNS 314 · Mental Health Nursing', 'Therapeutic communication includes', '["Asking \"why\" questions repeatedly", "Changing the subject when the patient cries", "Giving false reassurance", "Active listening, open questions and reflecting feelings"]'::jsonb, 3, '✔ Active listening, open questions and reflecting feelings: These encourage the patient to express concerns.

Why the other options are wrong:
✘ Giving false reassurance: "Everything will be fine" blocks expression.
✘ Asking "why" questions repeatedly: These sound judgemental.
✘ Changing the subject when the patient cries: This avoids the patient''s feelings.'),
('GNS 314 · Mental Health Nursing', 'Before electroconvulsive therapy the patient should', '["Eat a heavy meal", "Not be told about the procedure", "Have no anaesthetic", "Be fasted, give informed consent, and remove dentures and metal items"]'::jsonb, 3, '✔ Be fasted, give informed consent, and remove dentures and metal items: A general anaesthetic and muscle relaxant are given.

Why the other options are wrong:
✘ Eat a heavy meal: This risks aspiration under anaesthesia.
✘ Not be told about the procedure: Consent is essential.
✘ Have no anaesthetic: Modern ECT is given under anaesthesia.'),
('GNS 314 · Mental Health Nursing', 'A common short-term side effect after ECT is', '["Permanent blindness", "Fractured long bones in every case", "Temporary confusion and memory loss", "Diabetes"]'::jsonb, 2, '✔ Temporary confusion and memory loss: These usually improve over days to weeks.

Why the other options are wrong:
✘ Permanent blindness: This is not a side effect.
✘ Fractured long bones in every case: Muscle relaxants prevent fractures.
✘ Diabetes: ECT does not cause diabetes.'),
('GNS 314 · Mental Health Nursing', 'Seclusion or restraint of a psychiatric patient should be used', '["For staff convenience", "Only as a last resort to prevent harm, for the shortest time, with close observation and documentation", "Without telling anyone", "As punishment for bad behaviour"]'::jsonb, 1, '✔ Only as a last resort to prevent harm, for the shortest time, with close observation and documentation: Less restrictive measures are tried first.

Why the other options are wrong:
✘ As punishment for bad behaviour: Punishment is unethical.
✘ For staff convenience: This is abuse.
✘ Without telling anyone: It must be authorised and recorded.'),
('GNS 314 · Mental Health Nursing', 'Which description fits anorexia nervosa?', '["Restriction of food intake, intense fear of weight gain and low body weight", "Eating non-food items", "Overeating with obesity only", "Binge eating with normal weight and purging"]'::jsonb, 0, '✔ Restriction of food intake, intense fear of weight gain and low body weight: Refeeding syndrome is a risk when feeding begins.

Why the other options are wrong:
✘ Binge eating with normal weight and purging: That describes bulimia nervosa.
✘ Eating non-food items: That is pica.
✘ Overeating with obesity only: That is binge eating disorder.'),
('GNS 314 · Mental Health Nursing', 'Post-traumatic stress disorder is characterised by', '["Hallucinations from alcohol withdrawal", "Elevated mood for a week", "Memory loss from old age", "Flashbacks, nightmares, avoidance and hyperarousal after a traumatic event"]'::jsonb, 3, '✔ Flashbacks, nightmares, avoidance and hyperarousal after a traumatic event: Trauma-focused therapy helps.

Why the other options are wrong:
✘ Hallucinations from alcohol withdrawal: That is alcoholic hallucinosis.
✘ Elevated mood for a week: That is mania.
✘ Memory loss from old age: That suggests dementia.'),
('GST 110–321 · General Studies', 'The mean of 4, 6, 8, 10 and 12 is', '["40", "6", "10", "8"]'::jsonb, 3, '✔ 8: The sum is 40, divided by 5 numbers.

Why the other options are wrong:
✘ 6: This is not the average.
✘ 10: This is not the average.
✘ 40: This is the sum, not the mean.'),
('GST 110–321 · General Studies', 'The median of 3, 9, 5, 7 and 11 is', '["35", "7", "9", "5"]'::jsonb, 1, '✔ 7: Ordered, the values are 3, 5, 7, 9, 11; the middle value is 7.

Why the other options are wrong:
✘ 5: This is the second value.
✘ 9: This is the fourth value.
✘ 35: This is the sum.'),
('GST 110–321 · General Studies', 'The value that occurs most frequently in a set of data is the', '["Median", "Mean", "Range", "Mode"]'::jsonb, 3, '✔ Mode: A set can have more than one mode.

Why the other options are wrong:
✘ Mean: The mean is the arithmetic average.
✘ Median: The median is the middle value.
✘ Range: The range is the highest minus the lowest.'),
('GST 110–321 · General Studies', 'The range of 2, 5, 9 and 14 is', '["30", "7", "7.5", "12"]'::jsonb, 3, '✔ 12: Range = highest minus lowest = 14 − 2.

Why the other options are wrong:
✘ 7.5: This is the mean.
✘ 7: This is the median.
✘ 30: This is the sum.'),
('GST 110–321 · General Studies', 'A statement predicting the relationship between variables, to be tested in research, is a', '["Literature review", "Abstract", "Conclusion", "Hypothesis"]'::jsonb, 3, '✔ Hypothesis: For example, "Patients who receive preoperative teaching have less pain."

Why the other options are wrong:
✘ Conclusion: The conclusion comes after analysis.
✘ Literature review: This reviews previous work.
✘ Abstract: This is a summary of the study.'),
('GST 110–321 · General Studies', 'The independent variable in a study is the one that', '["Is unrelated to the study", "The researcher manipulates or that is presumed to cause the effect", "Is measured as the outcome", "Never changes"]'::jsonb, 1, '✔ The researcher manipulates or that is presumed to cause the effect: The dependent variable is the outcome measured.

Why the other options are wrong:
✘ Is measured as the outcome: That is the dependent variable.
✘ Never changes: A constant is not a variable.
✘ Is unrelated to the study: Variables are central to the study.'),
('GST 110–321 · General Studies', 'Selecting participants so that every member of the population has an equal chance is', '["Simple random sampling", "Purposive sampling", "Snowball sampling", "Convenience sampling"]'::jsonb, 0, '✔ Simple random sampling: It reduces selection bias.

Why the other options are wrong:
✘ Convenience sampling: This uses whoever is easily available.
✘ Purposive sampling: This deliberately selects certain people.
✘ Snowball sampling: Participants recruit others.'),
('GST 110–321 · General Studies', 'The research design that tests cause and effect with random allocation to groups is the', '["Cross-sectional survey", "Case study", "Phenomenology", "Randomised controlled trial"]'::jsonb, 3, '✔ Randomised controlled trial: It is the strongest single design for testing treatments.

Why the other options are wrong:
✘ Case study: This describes one case.
✘ Cross-sectional survey: This measures at one point in time.
✘ Phenomenology: This explores lived experience qualitatively.'),
('GST 110–321 · General Studies', 'Ethical principles in nursing research require', '["Skipping ethical approval for small studies", "Informed consent, confidentiality, and protection from harm", "Publishing participants'' names without permission", "Forcing patients to participate"]'::jsonb, 1, '✔ Informed consent, confidentiality, and protection from harm: Ethical approval is obtained before data collection.

Why the other options are wrong:
✘ Forcing patients to participate: Participation must be voluntary.
✘ Publishing participants'' names without permission: This breaches confidentiality.
✘ Skipping ethical approval for small studies: All research needs approval.'),
('GST 110–321 · General Studies', 'Reliability of a research instrument means', '["It gives consistent results when repeated", "It is long", "It is expensive", "It measures what it is meant to measure"]'::jsonb, 0, '✔ It gives consistent results when repeated: Validity means it measures what it claims to measure.

Why the other options are wrong:
✘ It measures what it is meant to measure: That is validity.
✘ It is expensive: Cost is not reliability.
✘ It is long: Length is not reliability.'),
('GST 110–321 · General Studies', 'A p-value below 0.05 usually means', '["The study had no participants", "The result is not significant", "The result is statistically significant at the 5% level", "The result is certainly true"]'::jsonb, 2, '✔ The result is statistically significant at the 5% level: It is unlikely to be due to chance alone, though it does not prove importance.

Why the other options are wrong:
✘ The result is certainly true: Statistics never give certainty.
✘ The study had no participants: It says nothing about sample size alone.
✘ The result is not significant: Below 0.05 is usually called significant.'),
('GST 110–321 · General Studies', 'A bar chart is most suitable for showing', '["The change in temperature over time", "The proportion of a whole only", "Continuous data distribution", "Frequencies of categories, such as the number of patients in each ward"]'::jsonb, 3, '✔ Frequencies of categories, such as the number of patients in each ward: Bars are separated because the categories are distinct.

Why the other options are wrong:
✘ Continuous data distribution: A histogram is used for that.
✘ The change in temperature over time: A line graph is better.
✘ The proportion of a whole only: A pie chart shows parts of a whole.'),
('GST 110–321 · General Studies', 'The section of a research report that summarises previous studies on the topic is the', '["Literature review", "Methodology", "Results", "Appendix"]'::jsonb, 0, '✔ Literature review: It shows what is known and the gap the study fills.

Why the other options are wrong:
✘ Results: This presents the findings.
✘ Methodology: This describes how the study was done.
✘ Appendix: This holds supporting documents.'),
('GNS 125–223 · Pharmacology', 'The "rights" of medication administration include the right', '["Nurse''s preference", "Patient, drug, dose, route and time", "Price, colour and shape", "Doctor, ward and bed"]'::jsonb, 1, '✔ Patient, drug, dose, route and time: Many lists add right documentation, reason and response.

Why the other options are wrong:
✘ Doctor, ward and bed: These are not part of the rights.
✘ Price, colour and shape: These do not ensure safety.
✘ Nurse''s preference: Medicines are given as prescribed.'),
('GNS 125–223 · Pharmacology', 'A drug ordered "stat" should be given', '["When needed", "Immediately, as a single dose", "At night", "Twice a day"]'::jsonb, 1, '✔ Immediately, as a single dose: PRN means as needed; OD means once daily.

Why the other options are wrong:
✘ Twice a day: That is BD.
✘ When needed: That is PRN.
✘ At night: That is nocte.'),
('GNS 125–223 · Pharmacology', 'The abbreviation "TDS" means', '["Once at night", "Three times a day", "Four times a day", "Twice a day"]'::jsonb, 1, '✔ Three times a day: QDS is four times a day; BD is twice a day.

Why the other options are wrong:
✘ Twice a day: That is BD.
✘ Four times a day: That is QDS or QID.
✘ Once at night: That is nocte.'),
('GNS 125–223 · Pharmacology', 'A patient needs 500 mg of a drug available as 250 mg per 5 ml. The volume to give is', '["10 ml", "20 ml", "2 ml", "5 ml"]'::jsonb, 0, '✔ 10 ml: Volume = (dose wanted ÷ stock strength) × volume = 500 ÷ 250 × 5.

Why the other options are wrong:
✘ 5 ml: This gives only 250 mg.
✘ 2 ml: This is far too little.
✘ 20 ml: This gives 1000 mg.'),
('GNS 125–223 · Pharmacology', 'The antidote for paracetamol overdose is', '["Naloxone", "N-acetylcysteine", "Flumazenil", "Vitamin K"]'::jsonb, 1, '✔ N-acetylcysteine: It replenishes glutathione to protect the liver; it is most effective within 8 hours.

Why the other options are wrong:
✘ Naloxone: This reverses opioids.
✘ Flumazenil: This reverses benzodiazepines.
✘ Vitamin K: This reverses warfarin.'),
('GNS 125–223 · Pharmacology', 'A patient with pinpoint pupils and slow breathing after morphine should receive', '["Desferrioxamine", "Protamine", "Naloxone", "Atropine"]'::jsonb, 2, '✔ Naloxone: It reverses respiratory depression; its effect may wear off before the opioid''s, so monitor closely.

Why the other options are wrong:
✘ Atropine: This treats bradycardia and organophosphate poisoning.
✘ Protamine: This reverses heparin.
✘ Desferrioxamine: This treats iron poisoning.'),
('GNS 125–223 · Pharmacology', 'The antidote for heparin is', '["Protamine sulphate", "Glucagon", "Vitamin K", "Calcium gluconate"]'::jsonb, 0, '✔ Protamine sulphate: It binds heparin and neutralises it.

Why the other options are wrong:
✘ Vitamin K: This reverses warfarin.
✘ Calcium gluconate: This reverses magnesium toxicity.
✘ Glucagon: This treats hypoglycaemia and beta-blocker overdose.'),
('GNS 125–223 · Pharmacology', 'Warfarin therapy is monitored with the', '["APTT", "Blood glucose", "INR (international normalised ratio)", "Serum potassium"]'::jsonb, 2, '✔ INR (international normalised ratio): The usual target is 2–3 for most indications.

Why the other options are wrong:
✘ APTT: This monitors unfractionated heparin.
✘ Blood glucose: This monitors diabetes.
✘ Serum potassium: This is not used for warfarin.'),
('GNS 125–223 · Pharmacology', 'Before giving digoxin, the nurse checks the', '["Respiratory rate only", "Temperature only", "Blood glucose", "Apical pulse for a full minute and withholds if below 60 in adults (or as ordered)"]'::jsonb, 3, '✔ Apical pulse for a full minute and withholds if below 60 in adults (or as ordered): Signs of toxicity include nausea, visual disturbance and bradycardia.

Why the other options are wrong:
✘ Temperature only: Temperature does not guide digoxin.
✘ Blood glucose: This is not relevant.
✘ Respiratory rate only: The heart rate is the key check.'),
('GNS 125–223 · Pharmacology', 'Hypokalaemia increases the risk of toxicity from', '["Insulin toxicity directly", "Amoxicillin", "Paracetamol", "Digoxin"]'::jsonb, 3, '✔ Digoxin: Low potassium makes the heart more sensitive to digoxin.

Why the other options are wrong:
✘ Paracetamol: This is not affected by potassium.
✘ Amoxicillin: This is not affected.
✘ Insulin toxicity directly: Insulin lowers potassium, but digoxin is the drug whose toxicity increases.'),
('GNS 125–223 · Pharmacology', 'Furosemide is a', '["Beta blocker", "Potassium-sparing diuretic", "Loop diuretic that can cause hypokalaemia", "Antibiotic"]'::jsonb, 2, '✔ Loop diuretic that can cause hypokalaemia: Monitor potassium, fluid balance and blood pressure.

Why the other options are wrong:
✘ Potassium-sparing diuretic: Spironolactone is potassium-sparing.
✘ Beta blocker: Furosemide is a diuretic.
✘ Antibiotic: It is not an antibiotic.'),
('GNS 125–223 · Pharmacology', 'Which organs are mainly at risk from gentamicin toxicity?', '["Teeth only", "Kidneys and the inner ear", "Liver mainly", "Skin colour"]'::jsonb, 1, '✔ Kidneys and the inner ear: Levels are monitored to avoid nephrotoxicity and ototoxicity.

Why the other options are wrong:
✘ Teeth only: Tetracyclines stain teeth.
✘ Liver mainly: The main toxicities are kidney and ear.
✘ Skin colour: This is not a typical effect.'),
('GNS 125–223 · Pharmacology', 'Tetracyclines should be avoided in pregnancy and young children because they', '["Cause grey baby syndrome", "Are too weak to work", "Stain developing teeth and affect bone growth", "Cause deafness"]'::jsonb, 2, '✔ Stain developing teeth and affect bone growth: They bind to calcium in growing teeth and bone.

Why the other options are wrong:
✘ Cause deafness: That is aminoglycosides.
✘ Cause grey baby syndrome: That is chloramphenicol.
✘ Are too weak to work: They are effective but unsafe for these groups.'),
('GNS 125–223 · Pharmacology', 'Grey baby syndrome is caused by', '["Chloramphenicol in newborns", "Paracetamol in normal doses", "Penicillin", "Vitamin K"]'::jsonb, 0, '✔ Chloramphenicol in newborns: The immature liver cannot metabolise it, causing circulatory collapse.

Why the other options are wrong:
✘ Penicillin: Penicillin is safe in newborns.
✘ Paracetamol in normal doses: Normal doses are safe.
✘ Vitamin K: Vitamin K prevents bleeding.'),
('GNS 125–223 · Pharmacology', 'The first thing a nurse should do if a patient develops a rash and wheeze after a drug is', '["Stop the drug and call for help, preparing to treat anaphylaxis", "Ignore it as a normal side effect", "Give the next dose faster", "Wait until the next ward round"]'::jsonb, 0, '✔ Stop the drug and call for help, preparing to treat anaphylaxis: Then record the allergy clearly.

Why the other options are wrong:
✘ Give the next dose faster: This worsens the reaction.
✘ Ignore it as a normal side effect: These are signs of allergy.
✘ Wait until the next ward round: This delays life-saving treatment.'),
('GNS 125–223 · Pharmacology', 'Metronidazole patients should avoid', '["Sleep", "Bread", "Alcohol during and for 48 hours after the course", "Water"]'::jsonb, 2, '✔ Alcohol during and for 48 hours after the course: It causes a disulfiram-like reaction with vomiting and flushing.

Why the other options are wrong:
✘ Water: Water is safe.
✘ Bread: Bread is safe.
✘ Sleep: This is unrelated.'),
('GNS 125–223 · Pharmacology', 'Artemisinin-based combination therapy (ACT) is the first-line treatment for', '["Uncomplicated falciparum malaria", "Typhoid fever", "Tuberculosis", "Amoebiasis"]'::jsonb, 0, '✔ Uncomplicated falciparum malaria: An example is artemether-lumefantrine; severe malaria needs IV artesunate.

Why the other options are wrong:
✘ Typhoid fever: Typhoid needs antibiotics such as ceftriaxone or azithromycin.
✘ Tuberculosis: TB needs combination anti-TB drugs.
✘ Amoebiasis: This needs metronidazole.'),
('GNS 125–223 · Pharmacology', 'The first-line drug for severe malaria in an adult or child is', '["Oral paracetamol only", "Oral chloroquine", "IV or IM artesunate", "Amoxicillin"]'::jsonb, 2, '✔ IV or IM artesunate: It is more effective than quinine and reduces deaths.

Why the other options are wrong:
✘ Oral chloroquine: Chloroquine resistance is widespread and oral drugs are unsuitable.
✘ Oral paracetamol only: This treats fever, not the parasite.
✘ Amoxicillin: This does not treat malaria.'),
('GNS 125–223 · Pharmacology', 'A drug that should be taken on an empty stomach for best absorption is', '["NSAIDs such as ibuprofen", "Metformin", "Prednisolone", "Rifampicin"]'::jsonb, 3, '✔ Rifampicin: Food reduces its absorption.

Why the other options are wrong:
✘ NSAIDs such as ibuprofen: These are taken with food to protect the stomach.
✘ Metformin: This is taken with meals.
✘ Prednisolone: This is taken with food.'),
('GNS 125–223 · Pharmacology', 'NSAIDs such as ibuprofen should be used with caution in patients with', '["Period pain", "Peptic ulcer, kidney disease and asthma", "A simple headache", "Sprained ankle"]'::jsonb, 1, '✔ Peptic ulcer, kidney disease and asthma: They can cause GI bleeding, kidney injury and bronchospasm in sensitive people.

Why the other options are wrong:
✘ A simple headache: NSAIDs are often used for this.
✘ Sprained ankle: NSAIDs are often used for this.
✘ Period pain: NSAIDs are effective for this.'),
('GNS 125–223 · Pharmacology', 'The route with the fastest onset of action is', '["Topical", "Subcutaneous", "Oral", "Intravenous"]'::jsonb, 3, '✔ Intravenous: The drug enters the circulation directly.

Why the other options are wrong:
✘ Oral: The drug must be absorbed first.
✘ Subcutaneous: Absorption from fat is slower.
✘ Topical: Absorption through skin is slow.'),
('GNS 125–223 · Pharmacology', 'Insulin is usually given', '["Subcutaneously, rotating sites", "Intradermally", "Orally", "Intramuscularly as routine"]'::jsonb, 0, '✔ Subcutaneously, rotating sites: Rotation prevents lipohypertrophy; regular insulin can also be given IV.

Why the other options are wrong:
✘ Orally: It is digested in the gut.
✘ Intramuscularly as routine: IM is not the routine route.
✘ Intradermally: This is used for BCG and skin tests.'),
('GNS 125–223 · Pharmacology', 'An intradermal injection is given at an angle of about', '["10–15°", "45°", "180°", "90°"]'::jsonb, 0, '✔ 10–15°: It raises a small bleb, as in the Mantoux test and BCG.

Why the other options are wrong:
✘ 90°: This is for IM injections.
✘ 45°: This is for many subcutaneous injections.
✘ 180°: This is not an injection angle.'),
('GNS 125–223 · Pharmacology', 'The Z-track technique for IM injection', '["Is used for intradermal tests", "Prevents the drug leaking back into subcutaneous tissue", "Is only for children under one year", "Makes the injection faster"]'::jsonb, 1, '✔ Prevents the drug leaking back into subcutaneous tissue: It is used for irritant drugs such as iron.

Why the other options are wrong:
✘ Makes the injection faster: It does not speed delivery.
✘ Is used for intradermal tests: It is for IM injections.
✘ Is only for children under one year: It is used in adults too.'),
('GNS 125–223 · Pharmacology', 'The vastus lateralis is the preferred IM site in', '["No one", "Adults for large volumes only", "Only elderly patients", "Infants"]'::jsonb, 3, '✔ Infants: It is well developed and away from major nerves.

Why the other options are wrong:
✘ Adults for large volumes only: The ventrogluteal site is preferred in adults.
✘ No one: It is a recommended site.
✘ Only elderly patients: Age alone does not decide.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The typical pain of myocardial infarction is', '["Crushing central chest pain lasting over 20 minutes, not relieved by rest or GTN, often spreading to the arm or jaw", "Pain relieved within 2 minutes of rest", "Sharp pain only on deep breathing", "Pain reproduced by pressing the chest wall"]'::jsonb, 0, '✔ Crushing central chest pain lasting over 20 minutes, not relieved by rest or GTN, often spreading to the arm or jaw: Sweating, nausea and breathlessness are common; diabetics and the elderly may have little pain.

Why the other options are wrong:
✘ Sharp pain only on deep breathing: This suggests pleurisy or pericarditis.
✘ Pain relieved within 2 minutes of rest: This suggests stable angina.
✘ Pain reproduced by pressing the chest wall: This suggests musculoskeletal pain.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The blood test most specific for heart muscle damage is', '["Serum bilirubin", "Blood glucose", "Troponin", "Amylase"]'::jsonb, 2, '✔ Troponin: It rises within hours and stays raised for days.

Why the other options are wrong:
✘ Amylase: This rises in pancreatitis.
✘ Serum bilirubin: This reflects liver function.
✘ Blood glucose: This does not diagnose MI.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Glyceryl trinitrate (GTN) relieves angina by', '["Thinning the blood", "Dilating veins and coronary arteries, reducing the heart''s workload", "Removing fluid via the kidneys", "Increasing heart rate"]'::jsonb, 1, '✔ Dilating veins and coronary arteries, reducing the heart''s workload: It is given under the tongue; headache and low blood pressure are common.

Why the other options are wrong:
✘ Increasing heart rate: It may cause reflex tachycardia, but that is not how it works.
✘ Thinning the blood: That is aspirin''s role.
✘ Removing fluid via the kidneys: That is diuretics.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient taking GTN should be told', '["That it never expires once opened", "To swallow the tablet with water", "To sit down before taking it and to seek help if pain persists after 3 doses 5 minutes apart", "To take sildenafil with it"]'::jsonb, 2, '✔ To sit down before taking it and to seek help if pain persists after 3 doses 5 minutes apart: It can cause dizziness from low BP.

Why the other options are wrong:
✘ To swallow the tablet with water: Sublingual tablets are dissolved under the tongue.
✘ That it never expires once opened: GTN tablets lose potency after opening.
✘ To take sildenafil with it: The combination can cause severe hypotension.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The first-line drug given early for suspected MI if not contraindicated is', '["Insulin", "Paracetamol 1 g", "Furosemide", "Aspirin 300 mg chewed"]'::jsonb, 3, '✔ Aspirin 300 mg chewed: It inhibits platelets and reduces death.

Why the other options are wrong:
✘ Paracetamol 1 g: This does not treat the clot.
✘ Furosemide: This is for fluid overload.
✘ Insulin: This is not for MI itself.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Left-sided heart failure mainly causes', '["Ankle oedema and raised jugular venous pressure only", "Jaundice", "Breathlessness, orthopnoea and pulmonary oedema", "Ascites without breathlessness"]'::jsonb, 2, '✔ Breathlessness, orthopnoea and pulmonary oedema: Blood backs up into the lungs.

Why the other options are wrong:
✘ Ankle oedema and raised jugular venous pressure only: These suggest right-sided failure.
✘ Ascites without breathlessness: This suggests right-sided failure or liver disease.
✘ Jaundice: This is not a primary feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pink frothy sputum with severe breathlessness suggests', '["Acute pulmonary oedema", "Tuberculosis", "Asthma", "Pneumothorax"]'::jsonb, 0, '✔ Acute pulmonary oedema: Sit the patient up, give oxygen, IV furosemide and get urgent help.

Why the other options are wrong:
✘ Asthma: Asthma does not usually cause pink froth.
✘ Pneumothorax: This causes sudden breathlessness without froth.
✘ Tuberculosis: TB causes chronic cough and haemoptysis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hypertension in adults is generally diagnosed at a blood pressure of', '["90/60 mmHg", "110/70 mmHg", "120/80 mmHg", "140/90 mmHg or higher on repeated readings"]'::jsonb, 3, '✔ 140/90 mmHg or higher on repeated readings: Some guidelines use 130/80; one reading is not enough.

Why the other options are wrong:
✘ 110/70 mmHg: This is normal.
✘ 120/80 mmHg: This is normal or elevated.
✘ 90/60 mmHg: This is low.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Lifestyle measures for hypertension include', '["Reducing salt, losing weight, regular exercise, stopping smoking and limiting alcohol", "Avoiding all physical activity", "Increasing salt intake", "Taking more alcohol to relax"]'::jsonb, 0, '✔ Reducing salt, losing weight, regular exercise, stopping smoking and limiting alcohol: These lower BP and cardiovascular risk.

Why the other options are wrong:
✘ Increasing salt intake: Salt raises BP.
✘ Taking more alcohol to relax: Alcohol raises BP.
✘ Avoiding all physical activity: Exercise lowers BP.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A common side effect of ACE inhibitors such as lisinopril is', '["Hair growth", "A dry persistent cough", "Bradycardia always", "Hypoglycaemia"]'::jsonb, 1, '✔ A dry persistent cough: Bradykinin build-up causes it; angioedema is rare but serious.

Why the other options are wrong:
✘ Hair growth: This is a minoxidil effect.
✘ Bradycardia always: This is a beta-blocker effect.
✘ Hypoglycaemia: This is not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Beta blockers should be used with caution in patients with', '["Anxiety tremor", "Hypertension", "Angina", "Asthma"]'::jsonb, 3, '✔ Asthma: Non-selective beta blockade can cause bronchospasm.

Why the other options are wrong:
✘ Hypertension: They are used to treat it.
✘ Angina: They are used to treat it.
✘ Anxiety tremor: They are used to treat it.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Deep vein thrombosis is suggested by', '["Bilateral ankle swelling in the evening only", "A swollen, warm, tender calf on one side", "Cold white painful leg with no pulse", "Varicose veins with no pain"]'::jsonb, 1, '✔ A swollen, warm, tender calf on one side: It can embolise to the lungs.

Why the other options are wrong:
✘ Bilateral ankle swelling in the evening only: This suggests dependent oedema.
✘ Cold white painful leg with no pulse: This suggests acute arterial occlusion.
✘ Varicose veins with no pain: These are not DVT.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sudden breathlessness and pleuritic chest pain after surgery should raise suspicion of', '["Urinary retention", "Appendicitis", "Pulmonary embolism", "Constipation"]'::jsonb, 2, '✔ Pulmonary embolism: A clot from the leg veins lodges in the pulmonary arteries.

Why the other options are wrong:
✘ Appendicitis: This causes abdominal pain.
✘ Constipation: This is unrelated.
✘ Urinary retention: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Measures to prevent DVT after surgery include', '["Early mobilisation, leg exercises, compression stockings and prophylactic heparin", "Massaging the calves vigorously", "Bed rest for two weeks", "Dehydration"]'::jsonb, 0, '✔ Early mobilisation, leg exercises, compression stockings and prophylactic heparin: They reduce venous stasis and clotting.

Why the other options are wrong:
✘ Bed rest for two weeks: Immobility increases risk.
✘ Dehydration: Dehydration raises risk.
✘ Massaging the calves vigorously: This may dislodge a clot.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Rheumatic heart disease follows', '["Malaria", "Viral hepatitis", "Kidney stones", "Group A streptococcal throat infection with rheumatic fever"]'::jsonb, 3, '✔ Group A streptococcal throat infection with rheumatic fever: It damages heart valves, especially the mitral valve; penicillin prophylaxis prevents recurrence.

Why the other options are wrong:
✘ Viral hepatitis: This affects the liver.
✘ Malaria: Malaria does not cause rheumatic heart disease.
✘ Kidney stones: These are unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A normal adult ECG PR interval is about', '["0.40–0.60 seconds", "0.01 seconds", "0.12–0.20 seconds", "1 second"]'::jsonb, 2, '✔ 0.12–0.20 seconds: A longer PR interval is first-degree heart block.

Why the other options are wrong:
✘ 0.40–0.60 seconds: This is too long.
✘ 0.01 seconds: This is too short.
✘ 1 second: This is far too long.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ventricular fibrillation is treated with', '["Oral aspirin", "Observation only", "A cold drink", "Immediate defibrillation and CPR"]'::jsonb, 3, '✔ Immediate defibrillation and CPR: It is a shockable cardiac arrest rhythm.

Why the other options are wrong:
✘ Oral aspirin: This does not restore rhythm.
✘ Observation only: VF is fatal without treatment.
✘ A cold drink: This has no effect.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The normal adult haemoglobin in women is about', '["20–25 g/dl", "5–7 g/dl", "2–3 g/dl", "12–16 g/dl"]'::jsonb, 3, '✔ 12–16 g/dl: In men it is about 13–17 g/dl.

Why the other options are wrong:
✘ 5–7 g/dl: This is severe anaemia.
✘ 20–25 g/dl: This is polycythaemia.
✘ 2–3 g/dl: This is incompatible with normal life.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cause of anaemia worldwide is', '["Iron deficiency", "Sickle cell disease", "Leukaemia", "Vitamin B12 deficiency"]'::jsonb, 0, '✔ Iron deficiency: Causes include poor diet, blood loss, hookworm and pregnancy.

Why the other options are wrong:
✘ Vitamin B12 deficiency: This is less common.
✘ Sickle cell disease: This is common in Nigeria but not the commonest cause worldwide.
✘ Leukaemia: This is a rare cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Iron deficiency anaemia produces red cells that are', '["Microcytic and hypochromic", "Sickle-shaped", "Normal", "Macrocytic"]'::jsonb, 0, '✔ Microcytic and hypochromic: Small, pale cells; B12 and folate deficiency produce large (macrocytic) cells.

Why the other options are wrong:
✘ Macrocytic: Large cells suggest B12 or folate deficiency.
✘ Sickle-shaped: This is sickle cell disease.
✘ Normal: Iron deficiency changes the cells.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Oral iron may cause', '["Blue skin", "Black stools and constipation", "Weight loss", "Red urine always"]'::jsonb, 1, '✔ Black stools and constipation: Patients should be warned; taking it with vitamin C helps absorption.

Why the other options are wrong:
✘ Red urine always: This is a rifampicin effect.
✘ Blue skin: This is not an iron effect.
✘ Weight loss: This is not a recognised effect.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A sickle cell crisis is commonly precipitated by', '["Taking folic acid", "Infection, dehydration, cold and hypoxia", "Drinking plenty of water", "Keeping warm"]'::jsonb, 1, '✔ Infection, dehydration, cold and hypoxia: These promote sickling and vaso-occlusion.

Why the other options are wrong:
✘ Drinking plenty of water: Hydration helps prevent crises.
✘ Keeping warm: Warmth helps prevent crises.
✘ Taking folic acid: Folic acid supports red cell production.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Management of a painful sickle cell crisis includes', '["Cold compresses on painful joints", "Adequate analgesia (often opioids), IV fluids, warmth and oxygen if hypoxic", "Withholding analgesia to avoid addiction", "Fluid restriction"]'::jsonb, 1, '✔ Adequate analgesia (often opioids), IV fluids, warmth and oxygen if hypoxic: Pain is severe and must be treated promptly.

Why the other options are wrong:
✘ Fluid restriction: Dehydration worsens sickling.
✘ Cold compresses on painful joints: Cold promotes sickling.
✘ Withholding analgesia to avoid addiction: Pain must be adequately treated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before a blood transfusion, two nurses must check', '["The patient''s diet", "Only the bag colour", "Patient identity, blood group, unit number and expiry against the prescription and compatibility label at the bedside", "Nothing if the doctor ordered it"]'::jsonb, 2, '✔ Patient identity, blood group, unit number and expiry against the prescription and compatibility label at the bedside: Most serious transfusion errors are wrong-patient errors.

Why the other options are wrong:
✘ Only the bag colour: Colour does not confirm compatibility.
✘ The patient''s diet: This is not relevant.
✘ Nothing if the doctor ordered it: Checks are mandatory.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient develops fever, back pain, low blood pressure and dark urine 10 minutes into a transfusion. The nurse should first', '["Slow it and continue", "Give paracetamol and carry on", "Stop the transfusion, keep the line open with normal saline and call the doctor", "Remove the cannula immediately"]'::jsonb, 2, '✔ Stop the transfusion, keep the line open with normal saline and call the doctor: This suggests an acute haemolytic reaction from ABO incompatibility.

Why the other options are wrong:
✘ Slow it and continue: Every drop worsens the reaction.
✘ Give paracetamol and carry on: This hides a dangerous reaction.
✘ Remove the cannula immediately: The IV access is needed for treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The universal red cell donor blood group is', '["B negative", "A positive", "O negative", "AB positive"]'::jsonb, 2, '✔ O negative: It lacks A, B and RhD antigens.

Why the other options are wrong:
✘ AB positive: AB positive is the universal recipient.
✘ A positive: This contains A and RhD antigens.
✘ B negative: This contains B antigen.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which clotting factor is missing in haemophilia A?', '["Platelets", "Factor IX", "Vitamin C", "Factor VIII"]'::jsonb, 3, '✔ Factor VIII: It is X-linked recessive and mainly affects males.

Why the other options are wrong:
✘ Factor IX: That is haemophilia B (Christmas disease).
✘ Platelets: That is thrombocytopenia.
✘ Vitamin C: This causes scurvy.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with very low neutrophils after chemotherapy should be protected by', '["Strict hand hygiene, avoiding sick contacts and reporting fever immediately", "Rectal temperatures", "Raw salads and unpasteurised milk freely", "Visits from anyone with a cold"]'::jsonb, 0, '✔ Strict hand hygiene, avoiding sick contacts and reporting fever immediately: Neutropenic sepsis is an emergency needing antibiotics within an hour.

Why the other options are wrong:
✘ Visits from anyone with a cold: This exposes him to infection.
✘ Raw salads and unpasteurised milk freely: These carry infection risk.
✘ Rectal temperatures: These can cause trauma and infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Leukaemia is a malignant disease of the', '["Bones only", "Skin", "White blood cell-forming tissues of the bone marrow", "Kidneys"]'::jsonb, 2, '✔ White blood cell-forming tissues of the bone marrow: It causes anaemia, infection and bleeding as normal cells are crowded out.

Why the other options are wrong:
✘ Skin: Skin cancers are melanoma and carcinomas.
✘ Bones only: Bone tumours are sarcomas.
✘ Kidneys: Kidney cancer is renal cell carcinoma or Wilms'' tumour.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Lymph nodes that are painless, rubbery and enlarged with fever and night sweats suggest', '["Lymphoma", "Normal ageing", "Acute tonsillitis", "Mumps"]'::jsonb, 0, '✔ Lymphoma: A biopsy confirms the diagnosis.

Why the other options are wrong:
✘ Acute tonsillitis: This gives tender nodes with a sore throat.
✘ Mumps: Mumps affects the parotid glands.
✘ Normal ageing: This is not normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Glaucoma is a condition of', '["Short-sightedness", "Clouding of the lens", "Raised intraocular pressure damaging the optic nerve", "Inflammation of the conjunctiva"]'::jsonb, 2, '✔ Raised intraocular pressure damaging the optic nerve: It causes gradual loss of peripheral vision and can lead to blindness.

Why the other options are wrong:
✘ Clouding of the lens: That is cataract.
✘ Inflammation of the conjunctiva: That is conjunctivitis.
✘ Short-sightedness: That is myopia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which presentation suggests acute angle-closure glaucoma?', '["Painless floaters only", "Itchy eyes in spring", "Gradual painless loss of vision over years", "Sudden severe eye pain, red eye, blurred vision with haloes, nausea and a fixed mid-dilated pupil"]'::jsonb, 3, '✔ Sudden severe eye pain, red eye, blurred vision with haloes, nausea and a fixed mid-dilated pupil: It is an emergency.

Why the other options are wrong:
✘ Gradual painless loss of vision over years: This describes chronic open-angle glaucoma or cataract.
✘ Itchy eyes in spring: This is allergic conjunctivitis.
✘ Painless floaters only: These suggest vitreous changes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Atropine eye drops are contraindicated in', '["Iritis", "Angle-closure glaucoma", "Eye examination of children", "Corneal ulcers"]'::jsonb, 1, '✔ Angle-closure glaucoma: They dilate the pupil, closing the drainage angle further.

Why the other options are wrong:
✘ Iritis: Atropine is used to rest the iris.
✘ Eye examination of children: Cycloplegics are used in refraction.
✘ Corneal ulcers: Cycloplegics may be used for comfort.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which statement correctly defines a cataract?', '["Raised eye pressure", "Opacity of the lens", "Inflammation of the eyelid", "Detachment of the retina"]'::jsonb, 1, '✔ Opacity of the lens: It is treated by removing the lens and inserting an artificial one.

Why the other options are wrong:
✘ Raised eye pressure: That is glaucoma.
✘ Detachment of the retina: That is retinal detachment.
✘ Inflammation of the eyelid: That is blepharitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Trachoma, a leading infectious cause of blindness, is caused by', '["Onchocerca volvulus", "Vitamin A excess", "Chlamydia trachomatis", "Staphylococcus aureus"]'::jsonb, 2, '✔ Chlamydia trachomatis: The SAFE strategy controls it (Surgery, Antibiotics, Facial cleanliness, Environmental improvement).

Why the other options are wrong:
✘ Onchocerca volvulus: This causes river blindness.
✘ Vitamin A excess: Vitamin A deficiency, not excess, damages the eye.
✘ Staphylococcus aureus: This causes styes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When instilling eye drops, the nurse places the drop', '["Onto the eyelashes", "Into the inner canthus only", "Directly onto the cornea", "Into the lower conjunctival sac while the patient looks up"]'::jsonb, 3, '✔ Into the lower conjunctival sac while the patient looks up: Avoid touching the eye with the dropper.

Why the other options are wrong:
✘ Directly onto the cornea: This is uncomfortable and causes blinking out.
✘ Into the inner canthus only: The drop should go into the lower fornix.
✘ Onto the eyelashes: This wastes the drug.'),
('GNS 122–320 · Medical-Surgical Nursing', 'To straighten the ear canal for ear drops in an adult, the pinna is pulled', '["Downwards and forwards", "Not at all", "Straight forwards", "Upwards and backwards"]'::jsonb, 3, '✔ Upwards and backwards: In children under 3, it is pulled downwards and backwards.

Why the other options are wrong:
✘ Downwards and forwards: This is not correct.
✘ Straight forwards: This does not straighten the canal.
✘ Not at all: Straightening helps the drops reach the ear canal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Otitis media is commonest in children because the Eustachian tube is', '["Absent", "Longer and narrower", "Shorter, wider and more horizontal", "Fully blocked at birth"]'::jsonb, 2, '✔ Shorter, wider and more horizontal: Infection spreads easily from the throat.

Why the other options are wrong:
✘ Absent: It is present.
✘ Longer and narrower: The opposite is true.
✘ Fully blocked at birth: It is open.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ear syringing is contraindicated when there is', '["An old healed scar on the pinna", "Normal hearing", "Hard wax in a healthy ear", "A perforated eardrum or ear infection"]'::jsonb, 3, '✔ A perforated eardrum or ear infection: Water can enter the middle ear.

Why the other options are wrong:
✘ Hard wax in a healthy ear: This may be an indication after softening.
✘ Normal hearing: Hearing alone does not contraindicate it.
✘ An old healed scar on the pinna: This is irrelevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After tonsillectomy, frequent swallowing in a sleeping child suggests', '["Normal sleep", "Thirst only", "Bleeding from the tonsil bed", "Fever"]'::jsonb, 2, '✔ Bleeding from the tonsil bed: Check the throat and pulse and report.

Why the other options are wrong:
✘ Normal sleep: Frequent swallowing is a warning sign.
✘ Thirst only: Bleeding must be excluded.
✘ Fever: Swallowing is not a fever sign.'),
('GNS 110–220 · Anatomy & Physiology', 'The powerhouse of the cell is the', '["Golgi apparatus", "Mitochondrion", "Ribosome", "Nucleus"]'::jsonb, 1, '✔ Mitochondrion: It produces ATP by aerobic respiration.

Why the other options are wrong:
✘ Nucleus: The nucleus contains genetic material.
✘ Ribosome: Ribosomes make proteins.
✘ Golgi apparatus: This packages and modifies proteins.'),
('GNS 110–220 · Anatomy & Physiology', 'Protein synthesis in the cell takes place on the', '["Cell membrane", "Mitochondria", "Ribosomes", "Lysosomes"]'::jsonb, 2, '✔ Ribosomes: They translate messenger RNA into proteins.

Why the other options are wrong:
✘ Lysosomes: Lysosomes digest waste.
✘ Mitochondria: These make energy.
✘ Cell membrane: The membrane controls what enters and leaves.'),
('GNS 110–220 · Anatomy & Physiology', 'Cell division that produces gametes with half the chromosome number is', '["Binary fission", "Mitosis", "Osmosis", "Meiosis"]'::jsonb, 3, '✔ Meiosis: It produces four haploid cells with 23 chromosomes each in humans.

Why the other options are wrong:
✘ Mitosis: Mitosis produces two identical diploid cells.
✘ Binary fission: This is how bacteria divide.
✘ Osmosis: Osmosis is water movement.'),
('GNS 110–220 · Anatomy & Physiology', 'The four basic tissue types are', '["Heart, lung, liver and kidney", "Bone, blood, skin and hair", "Fat, water, salt and sugar", "Epithelial, connective, muscle and nervous"]'::jsonb, 3, '✔ Epithelial, connective, muscle and nervous: All organs are made of these tissues.

Why the other options are wrong:
✘ Bone, blood, skin and hair: These are examples, not the four types.
✘ Heart, lung, liver and kidney: These are organs.
✘ Fat, water, salt and sugar: These are chemicals.'),
('GNS 110–220 · Anatomy & Physiology', 'The movement of water across a semi-permeable membrane from low to high solute concentration is', '["Filtration", "Osmosis", "Diffusion", "Active transport"]'::jsonb, 1, '✔ Osmosis: Water moves towards the more concentrated solution.

Why the other options are wrong:
✘ Diffusion: Diffusion moves solutes from high to low concentration.
✘ Active transport: This uses energy to move substances against a gradient.
✘ Filtration: This is pressure-driven.'),
('GNS 110–220 · Anatomy & Physiology', 'A benign tumour differs from a malignant tumour because it', '["Invades surrounding tissues", "Is never removed surgically", "Always spreads through the blood", "Grows slowly, is encapsulated and does not spread to distant sites"]'::jsonb, 3, '✔ Grows slowly, is encapsulated and does not spread to distant sites: Malignant tumours invade and metastasise.

Why the other options are wrong:
✘ Always spreads through the blood: That describes malignancy.
✘ Invades surrounding tissues: That describes malignancy.
✘ Is never removed surgically: Benign tumours are often removed.'),
('GNS 110–220 · Anatomy & Physiology', 'A malignant tumour arising from epithelial tissue is called a', '["Lymphoma", "Leukaemia", "Carcinoma", "Sarcoma"]'::jsonb, 2, '✔ Carcinoma: Examples are breast, lung and cervical carcinoma.

Why the other options are wrong:
✘ Sarcoma: A sarcoma arises from connective tissue.
✘ Lymphoma: This arises from lymphoid tissue.
✘ Leukaemia: This arises from blood-forming cells.'),
('GNS 110–220 · Anatomy & Physiology', 'The warning signs of cancer (CAUTION) include', '["Normal monthly periods", "A cold that clears in 3 days", "A sore that does not heal and an unusual bleeding or discharge", "Occasional mild headache after poor sleep"]'::jsonb, 2, '✔ A sore that does not heal and an unusual bleeding or discharge: Others are change in bowel or bladder habit, a lump, indigestion or difficulty swallowing, change in a mole and nagging cough.

Why the other options are wrong:
✘ A cold that clears in 3 days: This is a normal self-limiting illness.
✘ Normal monthly periods: These are normal.
✘ Occasional mild headache after poor sleep: This is not a warning sign.'),
('GNS 110–220 · Anatomy & Physiology', 'Staff handling cytotoxic drugs should', '["Wear gloves and gowns and dispose of waste in labelled cytotoxic containers", "Throw waste in the general bin", "Crush tablets in the open ward", "Use their bare hands"]'::jsonb, 0, '✔ Wear gloves and gowns and dispose of waste in labelled cytotoxic containers: These drugs can harm healthy cells of staff.

Why the other options are wrong:
✘ Crush tablets in the open ward: This releases particles.
✘ Use their bare hands: This exposes the skin.
✘ Throw waste in the general bin: Cytotoxic waste needs special disposal.'),
('GNS 110–220 · Anatomy & Physiology', 'Extravasation of a vesicant chemotherapy drug requires the nurse to', '["Continue the infusion faster", "Massage the area vigorously", "Ignore it unless there is pain", "Stop the infusion immediately, leave the cannula to aspirate, and follow the extravasation protocol"]'::jsonb, 3, '✔ Stop the infusion immediately, leave the cannula to aspirate, and follow the extravasation protocol: Delay increases tissue necrosis.

Why the other options are wrong:
✘ Continue the infusion faster: This worsens damage.
✘ Massage the area vigorously: This spreads the drug.
✘ Ignore it unless there is pain: Damage can occur without pain at first.'),
('GNS 110–220 · Anatomy & Physiology', 'Radiotherapy skin care includes', '["Applying hot water bottles to the area", "Removing skin markings", "Scrubbing the area hard", "Washing gently with water and mild soap, patting dry and avoiding perfumes and sun exposure"]'::jsonb, 3, '✔ Washing gently with water and mild soap, patting dry and avoiding perfumes and sun exposure: The skin in the field is fragile.

Why the other options are wrong:
✘ Applying hot water bottles to the area: Heat damages irradiated skin.
✘ Removing skin markings: Markings guide treatment.
✘ Scrubbing the area hard: This breaks the skin.'),
('GST 310 · Management, Ethics & Professional Practice', 'The management functions described by Henri Fayol include', '["Buying, selling and saving", "Eating, sleeping and resting", "Planning, organising, commanding, coordinating and controlling", "Assessment, diagnosis and evaluation"]'::jsonb, 2, '✔ Planning, organising, commanding, coordinating and controlling: These form the basis of classical management theory.

Why the other options are wrong:
✘ Eating, sleeping and resting: These are basic needs.
✘ Assessment, diagnosis and evaluation: These are steps of the nursing process.
✘ Buying, selling and saving: These are business activities.'),
('GST 310 · Management, Ethics & Professional Practice', 'The leadership style in which the leader makes all decisions alone is', '["Democratic", "Autocratic", "Transformational", "Laissez-faire"]'::jsonb, 1, '✔ Autocratic: It is useful in emergencies but lowers morale if overused.

Why the other options are wrong:
✘ Democratic: Democratic leaders involve staff in decisions.
✘ Laissez-faire: Laissez-faire leaders give little direction.
✘ Transformational: Transformational leaders inspire and develop followers.'),
('GST 310 · Management, Ethics & Professional Practice', 'A laissez-faire leadership style works best with', '["A team in a cardiac arrest", "Newly qualified staff in a crisis", "Students on their first day", "Highly skilled, motivated, experienced staff"]'::jsonb, 3, '✔ Highly skilled, motivated, experienced staff: Inexperienced teams lack direction under this style.

Why the other options are wrong:
✘ Newly qualified staff in a crisis: They need clear direction.
✘ A team in a cardiac arrest: Emergencies need clear command.
✘ Students on their first day: They need guidance.'),
('GST 310 · Management, Ethics & Professional Practice', 'Delegation means', '["Getting rid of responsibility entirely", "Asking an untrained person to do anything", "Doing every task yourself", "Transferring the authority to perform a task to a competent person while the delegator remains accountable"]'::jsonb, 3, '✔ Transferring the authority to perform a task to a competent person while the delegator remains accountable: The right task, person, circumstances, direction and supervision apply.

Why the other options are wrong:
✘ Getting rid of responsibility entirely: Accountability is retained.
✘ Asking an untrained person to do anything: Delegation must be to a competent person.
✘ Doing every task yourself: That is not delegation.'),
('GST 310 · Management, Ethics & Professional Practice', 'The nursing care delivery model in which one nurse is responsible for a patient''s care throughout the stay is', '["Case method only for one shift", "Primary nursing", "Functional nursing", "Team nursing"]'::jsonb, 1, '✔ Primary nursing: It promotes continuity and accountability.

Why the other options are wrong:
✘ Functional nursing: Tasks are divided among staff by function.
✘ Team nursing: A team shares care of a group of patients.
✘ Case method only for one shift: Primary nursing covers the whole stay.'),
('GST 310 · Management, Ethics & Professional Practice', 'Functional nursing assigns staff by', '["Teams with a leader", "Patient, for the whole stay", "Shift preference", "Task, such as one nurse giving all the drugs"]'::jsonb, 3, '✔ Task, such as one nurse giving all the drugs: It is efficient but fragments care.

Why the other options are wrong:
✘ Patient, for the whole stay: That is primary nursing.
✘ Teams with a leader: That is team nursing.
✘ Shift preference: This is not a model of care.'),
('GST 310 · Management, Ethics & Professional Practice', 'SWOT analysis examines', '["Salary, workload, overtime and training", "Sleep, work, outcome and time", "Strengths, weaknesses, opportunities and threats", "Staff, wards, operations and theatres"]'::jsonb, 2, '✔ Strengths, weaknesses, opportunities and threats: It is used in planning services.

Why the other options are wrong:
✘ Staff, wards, operations and theatres: These are not the letters.
✘ Salary, workload, overtime and training: These are not SWOT.
✘ Sleep, work, outcome and time: These are not SWOT.'),
('GST 310 · Management, Ethics & Professional Practice', 'A budget in a nursing unit is', '["A report of accidents", "A list of staff duties", "A financial plan of expected income and expenditure for a period", "A record of patient diets"]'::jsonb, 2, '✔ A financial plan of expected income and expenditure for a period: It guides spending on staff, supplies and equipment.

Why the other options are wrong:
✘ A record of patient diets: That is a diet sheet.
✘ A list of staff duties: That is an allocation or roster.
✘ A report of accidents: That is an incident report.'),
('GST 310 · Management, Ethics & Professional Practice', 'An incident report should be', '["Written days later from memory", "Kept in the patient''s case notes as a disciplinary record", "Factual, objective and completed promptly after the event", "Written with opinions and blame"]'::jsonb, 2, '✔ Factual, objective and completed promptly after the event: It is used to improve safety, not to blame.

Why the other options are wrong:
✘ Written with opinions and blame: Reports should state facts.
✘ Written days later from memory: Prompt reporting is more accurate.
✘ Kept in the patient''s case notes as a disciplinary record: It is a separate quality document.'),
('GST 310 · Management, Ethics & Professional Practice', 'Which body registers, licenses and regulates nurses and midwives in Nigeria?', '["National Agency for Food and Drug Administration and Control", "Nigerian Medical Association", "National Universities Commission", "Nursing and Midwifery Council of Nigeria (NMCN)"]'::jsonb, 3, '✔ Nursing and Midwifery Council of Nigeria (NMCN): It registers and licenses nurses and midwives and sets standards.

Why the other options are wrong:
✘ Nigerian Medical Association: This is the doctors'' professional association.
✘ National Agency for Food and Drug Administration and Control: NAFDAC regulates drugs and food.
✘ National Universities Commission: NUC regulates universities.'),
('GST 310 · Management, Ethics & Professional Practice', 'Negligence in nursing means', '["Giving correct care in an emergency", "Refusing to work overtime", "Failure to provide the standard of care a reasonable nurse would provide, causing harm", "Any mistake with no harm"]'::jsonb, 2, '✔ Failure to provide the standard of care a reasonable nurse would provide, causing harm: Duty, breach, causation and harm must all be shown.

Why the other options are wrong:
✘ Any mistake with no harm: Negligence requires harm.
✘ Giving correct care in an emergency: This is not negligence.
✘ Refusing to work overtime: This is not negligence.'),
('GST 310 · Management, Ethics & Professional Practice', 'Battery in nursing law means', '["Keeping a patient in hospital unlawfully", "Damaging a patient''s reputation in writing", "Threatening to harm a patient", "Touching or treating a patient without consent"]'::jsonb, 3, '✔ Touching or treating a patient without consent: For example, giving an injection against a competent patient''s refusal.

Why the other options are wrong:
✘ Threatening to harm a patient: Assault is a threat of harm.
✘ Keeping a patient in hospital unlawfully: That is false imprisonment.
✘ Damaging a patient''s reputation in writing: That is libel.'),
('GST 310 · Management, Ethics & Professional Practice', 'Confidentiality may be broken without consent when', '["Required by law or to protect others from serious harm", "A journalist asks", "A friend of the patient asks", "A nurse wants to share an interesting case on social media"]'::jsonb, 0, '✔ Required by law or to protect others from serious harm: Examples are notifiable diseases and court orders.

Why the other options are wrong:
✘ A friend of the patient asks: Friends have no right to information.
✘ A journalist asks: The press has no right to information.
✘ A nurse wants to share an interesting case on social media: This is a breach.'),
('GST 310 · Management, Ethics & Professional Practice', 'The best teaching method for a practical skill such as insulin injection is', '["A long lecture only", "Demonstration followed by return demonstration", "Giving a leaflet only", "Telling the patient to watch a video once without practice"]'::jsonb, 1, '✔ Demonstration followed by return demonstration: The learner practises while the nurse observes and corrects.

Why the other options are wrong:
✘ A long lecture only: Lectures do not build manual skills.
✘ Giving a leaflet only: A leaflet alone does not teach the skill.
✘ Telling the patient to watch a video once without practice: Practice is needed.'),
('GST 310 · Management, Ethics & Professional Practice', 'The domain of learning concerned with attitudes and values is the', '["Affective domain", "Psychomotor domain", "Sensory domain", "Cognitive domain"]'::jsonb, 0, '✔ Affective domain: The cognitive domain is knowledge; the psychomotor domain is skills.

Why the other options are wrong:
✘ Cognitive domain: This is knowledge and thinking.
✘ Psychomotor domain: This is physical skills.
✘ Sensory domain: This is not one of Bloom''s domains.'),
('GST 310 · Management, Ethics & Professional Practice', 'A good behavioural objective for teaching should be', '["Specific and measurable, e.g. \"The patient will demonstrate drawing up 10 units of insulin correctly\"", "\"Learning will happen\"", "\"The patient will understand diabetes\"", "\"The nurse will teach well\""]'::jsonb, 0, '✔ Specific and measurable, e.g. "The patient will demonstrate drawing up 10 units of insulin correctly": Measurable objectives allow evaluation.

Why the other options are wrong:
✘ "The patient will understand diabetes": "Understand" is vague and not measurable.
✘ "The nurse will teach well": Objectives are written for the learner.
✘ "Learning will happen": This is not measurable.'),
('GST 110–321 · General Studies', 'Health economics studies', '["The anatomy of the heart", "Only the salaries of doctors", "How scarce health resources are allocated to meet health needs", "How to make hospitals profitable only"]'::jsonb, 2, '✔ How scarce health resources are allocated to meet health needs: It helps decide how to get the most health from limited money.

Why the other options are wrong:
✘ Only the salaries of doctors: This is a small part.
✘ How to make hospitals profitable only: The focus is efficient use for health.
✘ The anatomy of the heart: This is not economics.'),
('GST 110–321 · General Studies', 'Opportunity cost is', '["The cost of a hospital opportunity programme", "Free services", "The price written on a drug", "The value of the next best alternative given up when a choice is made"]'::jsonb, 3, '✔ The value of the next best alternative given up when a choice is made: Spending on one service means not spending on another.

Why the other options are wrong:
✘ The price written on a drug: This is the money cost.
✘ The cost of a hospital opportunity programme: This is not the concept.
✘ Free services: Even free services have an opportunity cost.'),
('GST 110–321 · General Studies', 'The National Health Insurance Authority (formerly NHIS) in Nigeria aims to', '["Train nurses", "Make all drugs free without funding", "Provide financial protection and access to health care through pooled contributions", "Close private hospitals"]'::jsonb, 2, '✔ Provide financial protection and access to health care through pooled contributions: It reduces out-of-pocket spending.

Why the other options are wrong:
✘ Close private hospitals: This is not its aim.
✘ Train nurses: Training is done by schools and universities.
✘ Make all drugs free without funding: Insurance is funded by contributions.'),
('GST 110–321 · General Studies', 'Out-of-pocket payment for health care tends to', '["Push poor households into poverty and delay care", "Improve equity", "Remove financial barriers", "Encourage early care-seeking among the poor"]'::jsonb, 0, '✔ Push poor households into poverty and delay care: Prepayment and risk pooling protect households.

Why the other options are wrong:
✘ Improve equity: It worsens inequity.
✘ Encourage early care-seeking among the poor: It discourages care-seeking.
✘ Remove financial barriers: It creates barriers.'),
('GST 110–321 · General Studies', 'An entrepreneur is a person who', '["Avoids all risk", "Never plans", "Identifies an opportunity, takes risks and organises resources to create a business or service", "Only works for government"]'::jsonb, 2, '✔ Identifies an opportunity, takes risks and organises resources to create a business or service: Nurse entrepreneurs may run clinics, home care or training services.

Why the other options are wrong:
✘ Only works for government: Entrepreneurs create their own ventures.
✘ Avoids all risk: Entrepreneurship involves calculated risk.
✘ Never plans: Planning is essential.'),
('GST 110–321 · General Studies', 'A business plan is important because it', '["Guarantees profit", "Sets out goals, market, finance and strategy, and helps obtain funding", "Replaces the need for registration", "Is only needed after the business fails"]'::jsonb, 1, '✔ Sets out goals, market, finance and strategy, and helps obtain funding: Lenders and partners use it to judge the venture.

Why the other options are wrong:
✘ Guarantees profit: No plan guarantees profit.
✘ Replaces the need for registration: Legal registration is still required.
✘ Is only needed after the business fails: It is needed from the start.'),
('GST 110–321 · General Studies', 'Cost-effectiveness analysis compares', '["Only the price of drugs between pharmacies", "Staff popularity", "The costs of interventions with their health outcomes, e.g. cost per life saved", "Patient satisfaction alone"]'::jsonb, 2, '✔ The costs of interventions with their health outcomes, e.g. cost per life saved: It helps choose the best value option.

Why the other options are wrong:
✘ Only the price of drugs between pharmacies: This is price comparison.
✘ Staff popularity: This is not an economic measure.
✘ Patient satisfaction alone: Satisfaction is not the health outcome measure used.'),
('Midwifery · Family Planning & Reproductive Health', 'Gonorrhoea in men typically presents with', '["Painful vesicles in clusters", "A purulent urethral discharge and painful urination", "A painless ulcer on the penis", "Warty growths"]'::jsonb, 1, '✔ A purulent urethral discharge and painful urination: It is caused by Neisseria gonorrhoeae; partners must be treated.

Why the other options are wrong:
✘ A painless ulcer on the penis: This suggests primary syphilis.
✘ Painful vesicles in clusters: This suggests genital herpes.
✘ Warty growths: These are genital warts (HPV).'),
('Midwifery · Family Planning & Reproductive Health', 'Syndromic management of sexually transmitted infections means', '["Treating only the partner", "Treating based on a recognised group of symptoms and signs without waiting for laboratory results", "Referring every case to a specialist", "Waiting for culture results before any treatment"]'::jsonb, 1, '✔ Treating based on a recognised group of symptoms and signs without waiting for laboratory results: It allows same-day treatment in resource-limited settings.

Why the other options are wrong:
✘ Waiting for culture results before any treatment: This delays treatment and loses patients.
✘ Treating only the partner: The patient must be treated.
✘ Referring every case to a specialist: Most are treated at primary level.'),
('Midwifery · Family Planning & Reproductive Health', 'A painless genital ulcer with firm edges suggests', '["Candidiasis", "Genital herpes", "Primary syphilis (chancre)", "Chancroid"]'::jsonb, 2, '✔ Primary syphilis (chancre): It heals without treatment, but the disease progresses unless treated with penicillin.

Why the other options are wrong:
✘ Chancroid: Chancroid ulcers are painful and soft.
✘ Genital herpes: Herpes ulcers are painful and multiple.
✘ Candidiasis: Candida causes itching and white discharge.'),
('Midwifery · Family Planning & Reproductive Health', 'Thick white curd-like vaginal discharge with itching suggests', '["Trichomoniasis", "Vaginal candidiasis", "Gonorrhoea", "Bacterial vaginosis"]'::jsonb, 1, '✔ Vaginal candidiasis: It is common in pregnancy, diabetes and after antibiotics.

Why the other options are wrong:
✘ Trichomoniasis: This causes frothy green-yellow offensive discharge.
✘ Bacterial vaginosis: This causes thin grey fishy-smelling discharge.
✘ Gonorrhoea: This often causes purulent discharge or no symptoms.'),
('Midwifery · Family Planning & Reproductive Health', 'Frothy, yellow-green, offensive vaginal discharge with a "strawberry cervix" suggests', '["Trichomoniasis", "Normal discharge", "Cervical cancer only", "Candidiasis"]'::jsonb, 0, '✔ Trichomoniasis: It is treated with metronidazole for both partners.

Why the other options are wrong:
✘ Candidiasis: Candida gives white curd-like discharge.
✘ Normal discharge: Normal discharge is clear or white and not offensive.
✘ Cervical cancer only: Cancer may cause bloody discharge.'),
('Midwifery · Family Planning & Reproductive Health', 'The test-and-treat approach for HIV means', '["Testing without consent", "Starting antiretroviral therapy for everyone diagnosed with HIV regardless of CD4 count", "Waiting until AIDS develops", "Treating only pregnant women"]'::jsonb, 1, '✔ Starting antiretroviral therapy for everyone diagnosed with HIV regardless of CD4 count: Early treatment improves health and prevents transmission (U=U).

Why the other options are wrong:
✘ Waiting until AIDS develops: This is outdated.
✘ Treating only pregnant women: All people with HIV are treated.
✘ Testing without consent: Testing requires consent and counselling.'),
('Midwifery · Family Planning & Reproductive Health', 'Prevention of mother-to-child transmission of HIV includes', '["Mixed feeding from birth", "Lifelong ART for the mother, infant prophylaxis and safer infant feeding support", "Stopping all treatment in pregnancy", "Avoiding antenatal care"]'::jsonb, 1, '✔ Lifelong ART for the mother, infant prophylaxis and safer infant feeding support: With these, transmission can fall below 2%.

Why the other options are wrong:
✘ Avoiding antenatal care: Antenatal care is essential.
✘ Stopping all treatment in pregnancy: Treatment must continue.
✘ Mixed feeding from birth: Mixed feeding increases transmission risk.'),
('Midwifery · Family Planning & Reproductive Health', 'Post-exposure prophylaxis after a needlestick injury from an HIV-positive source should begin', '["After one week", "Only if symptoms appear", "Never; nothing helps", "As soon as possible, ideally within 2 hours and no later than 72 hours"]'::jsonb, 3, '✔ As soon as possible, ideally within 2 hours and no later than 72 hours: It is taken for 28 days.

Why the other options are wrong:
✘ After one week: It is unlikely to work after 72 hours.
✘ Only if symptoms appear: Waiting allows infection to establish.
✘ Never; nothing helps: PEP is effective.'),
('Midwifery · Family Planning & Reproductive Health', 'The first action after a needlestick injury is to', '["Suck the wound", "Ignore it if the needle looked clean", "Apply bleach to the skin", "Let the wound bleed gently and wash it with soap and running water"]'::jsonb, 3, '✔ Let the wound bleed gently and wash it with soap and running water: Do not squeeze hard or suck it; then report and assess for PEP.

Why the other options are wrong:
✘ Suck the wound: This is not recommended.
✘ Ignore it if the needle looked clean: All injuries must be reported.
✘ Apply bleach to the skin: Bleach damages skin.'),
('Midwifery · Family Planning & Reproductive Health', 'Cervical cancer is strongly linked to infection with', '["Human papillomavirus (high-risk types 16 and 18)", "Candida albicans", "Streptococcus pneumoniae", "Hepatitis A virus"]'::jsonb, 0, '✔ Human papillomavirus (high-risk types 16 and 18): HPV vaccination of girls and screening prevent it.

Why the other options are wrong:
✘ Hepatitis A virus: This affects the liver.
✘ Candida albicans: This causes thrush.
✘ Streptococcus pneumoniae: This causes pneumonia.'),
('Midwifery · Family Planning & Reproductive Health', 'Visual inspection with acetic acid (VIA) for cervical screening shows a positive result as', '["An acetowhite area near the transformation zone", "Bleeding on touch only", "A pink cervix", "Clear mucus"]'::jsonb, 0, '✔ An acetowhite area near the transformation zone: It allows "screen and treat" in one visit.

Why the other options are wrong:
✘ A pink cervix: Normal cervix appears pink.
✘ Bleeding on touch only: This is a different finding.
✘ Clear mucus: This is normal.'),
('GNS 312/321 · Child Health', 'At about what age does the anterior fontanelle normally close?', '["Birth", "2 weeks", "12–18 months", "6 years"]'::jsonb, 2, '✔ 12–18 months: The posterior fontanelle closes by about 6–8 weeks.

Why the other options are wrong:
✘ 2 weeks: This is far too early.
✘ 6 years: This is far too late.
✘ Birth: It is open at birth.'),
('GNS 312/321 · Child Health', 'A baby normally doubles the birth weight by about', '["3 weeks", "5–6 months", "2 years", "1 month"]'::jsonb, 1, '✔ 5–6 months: It triples by about 12 months.

Why the other options are wrong:
✘ 1 month: This is too early.
✘ 2 years: The weight has more than tripled by then.
✘ 3 weeks: This is too early.'),
('GNS 312/321 · Child Health', 'A child usually sits without support at about', '["3 weeks", "2 years", "1 month", "6–8 months"]'::jsonb, 3, '✔ 6–8 months: Walking alone usually starts around 12–15 months.

Why the other options are wrong:
✘ 1 month: Head control is still developing.
✘ 2 years: This would be delayed.
✘ 3 weeks: This is far too early.'),
('GNS 312/321 · Child Health', 'The social smile normally appears at about', '["6 weeks", "1 year", "Birth", "6 months"]'::jsonb, 0, '✔ 6 weeks: Absence by 8 weeks should prompt assessment.

Why the other options are wrong:
✘ 6 months: This is late.
✘ Birth: Newborn smiles are reflex, not social.
✘ 1 year: This is very delayed.'),
('GNS 312/321 · Child Health', 'Integrated Management of Childhood Illness (IMCI) general danger signs include', '["Teething", "A runny nose", "Inability to drink or breastfeed, vomiting everything, convulsions, and lethargy or unconsciousness", "Mild cough for one day"]'::jsonb, 2, '✔ Inability to drink or breastfeed, vomiting everything, convulsions, and lethargy or unconsciousness: Any one needs urgent referral.

Why the other options are wrong:
✘ Mild cough for one day: This is not a danger sign.
✘ Teething: This is not a danger sign.
✘ A runny nose: This is not a danger sign.'),
('GNS 312/321 · Child Health', 'Fast breathing in a child aged 12 months to 5 years is a rate of', '["40 breaths per minute or more", "20 or more", "60 or more only", "30 or more"]'::jsonb, 0, '✔ 40 breaths per minute or more: In infants 2–12 months, it is 50 or more.

Why the other options are wrong:
✘ 20 or more: This is normal for this age.
✘ 30 or more: This may be normal.
✘ 60 or more only: The cut-off for this age is 40.'),
('GNS 312/321 · Child Health', 'Mid-upper arm circumference below 11.5 cm in a child aged 6–59 months indicates', '["Severe acute malnutrition", "Obesity", "Dehydration", "Normal nutrition"]'::jsonb, 0, '✔ Severe acute malnutrition: A MUAC of 11.5–12.5 cm indicates moderate acute malnutrition.

Why the other options are wrong:
✘ Normal nutrition: Normal is 12.5 cm or more.
✘ Obesity: MUAC is not used for obesity here.
✘ Dehydration: MUAC measures nutrition.'),
('GNS 312/321 · Child Health', 'Febrile convulsions typically occur in children aged', '["Under 1 week", "Over 12 years", "Only adults", "6 months to 5 years"]'::jsonb, 3, '✔ 6 months to 5 years: They are linked to fever and usually brief; most children grow out of them.

Why the other options are wrong:
✘ Under 1 week: Fits in newborns have other causes.
✘ Over 12 years: This is beyond the usual age.
✘ Only adults: They are a childhood condition.'),
('GNS 312/321 · Child Health', 'Neonatal jaundice appearing within the first 24 hours of life is', '["Not important", "Caused by breastfeeding only", "Always pathological and needs urgent assessment", "Normal physiological jaundice"]'::jsonb, 2, '✔ Always pathological and needs urgent assessment: Haemolysis (e.g. ABO or Rh incompatibility) or infection are common causes.

Why the other options are wrong:
✘ Normal physiological jaundice: Physiological jaundice appears after 24 hours.
✘ Caused by breastfeeding only: Breast milk jaundice appears later.
✘ Not important: It can cause kernicterus.'),
('GNS 312/321 · Child Health', 'Phototherapy treats neonatal jaundice by', '["Warming the baby", "Converting bilirubin in the skin to water-soluble forms that are excreted", "Increasing red cell production", "Killing bacteria"]'::jsonb, 1, '✔ Converting bilirubin in the skin to water-soluble forms that are excreted: Cover the eyes, turn the baby and maintain hydration.

Why the other options are wrong:
✘ Warming the baby: It is not for warmth.
✘ Killing bacteria: It does not treat infection.
✘ Increasing red cell production: It acts on bilirubin.'),
('GNS 312/321 · Child Health', 'Hypothermia in a newborn is a temperature below', '["39 °C", "37.5 °C", "36.5 °C", "38 °C"]'::jsonb, 2, '✔ 36.5 °C: Below 32 °C is severe; KMC, drying and wrapping prevent it.

Why the other options are wrong:
✘ 37.5 °C: This is the upper limit of normal.
✘ 38 °C: This is fever.
✘ 39 °C: This is high fever.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank & OSCE Practicals (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank & OSCE Practicals (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank & OSCE Practicals (Dec 2026)'
 group by programme order by programme;

commit;
