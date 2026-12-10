// Midwifery: Learning lessons for the Midwifery site.

import { MID_MATERNAL_NUTRITION_LESSON, MID_LCG_LESSON } from "./genClassNotes.js";
const L = (id, title, summary, minutes, blocks) => ({ id: "mid-" + id, title, summary, minutes, blocks });

export const MID_MAP_LESSON = L("programme-map", "Your Midwifery programme at a glance",
  "The main subject areas of the midwifery council examination, what each covers, and where to study and practise it in this app.", 6, [
  { type: "p", text: "Every area below has its own question set in **Categories** and a lesson in **Learning**." },
  { type: "table", head: ["Area", "Main content"], rows: [
    ["Reproductive Anatomy & Physiology", "Female pelvis, fetal skull, reproductive organs, menstrual cycle, fertilisation, placenta and fetal circulation"],
    ["Normal Pregnancy & Antenatal Care", "Diagnosis of pregnancy, physiological changes, antenatal visits, examination, minor disorders"],
    ["Normal Labour & Delivery", "Onset, stages, mechanism of labour, partograph, management of each stage"],
    ["Puerperium & Breastfeeding", "Normal changes, postnatal care, lactation"],
    ["Care of the Newborn", "Immediate care, APGAR, resuscitation, examination, neonatal problems"],
    ["Complications of Pregnancy", "Bleeding, hypertensive disorders, anaemia, malaria, HIV, diabetes, multiple pregnancy"],
    ["Abnormal Labour & Obstetric Emergencies", "Malpresentations, obstructed labour, PPH, cord prolapse, shoulder dystocia, ruptured uterus"],
    ["Family Planning & Reproductive Health", "Contraceptive methods, counselling, STIs, infertility"],
    ["Pharmacology in Midwifery", "Oxytocics, MgSO₄, antihypertensives, drugs in pregnancy"],
    ["Professional & Ethico-legal", "Midwife's role, records, ethics and law, community midwifery"],
    ["Gynaecology & Reproductive Health (RH I–II)", "Sexuality, gynaecological investigations and conditions, infertility, harmful practices, safe motherhood, abortion and post-abortion care — in Reproductive Health Explained"],
    ["Child Health & Adolescent (RH III–IV)", "Growth and development, GOBI-FFF, immunisation, congenital and neonatal conditions, IMNCI, HIV and TB in children — in Reproductive Health Explained"],
  ] },
  { type: "tip", text: "Read the lesson, do a short Mock Exam in that category, read the explanations, then clear your Wrong Answers the next day." },
]);

export const MID_ANATOMY_LESSON = L("anatomy", "Reproductive anatomy and physiology for midwives",
  "The female pelvis and its diameters, the fetal skull, the uterus, the menstrual cycle, fertilisation and implantation, the placenta, and fetal circulation.", 15, [
  { type: "h", text: "1 · The female (gynaecoid) pelvis" },
  { type: "table", head: ["Diameter", "Inlet", "Cavity", "Outlet"], rows: [
    ["Antero-posterior", "11 cm", "12 cm", "13 cm"],
    ["Oblique", "12 cm", "12 cm", "—"],
    ["Transverse", "13 cm", "12 cm", "11 cm"],
  ] },
  { type: "list", items: [
    "**True conjugate** ≈ 11 cm; **obstetric conjugate** ≈ 10.5–11 cm (narrowest AP of inlet); **diagonal conjugate** ≈ 12–13 cm (measured on vaginal examination; subtract 1.5–2 cm).",
    "Pelvic types: gynaecoid (best for birth), android, anthropoid, platypelloid.",
  ] },
  { type: "h", text: "2 · The fetal skull" },
  { type: "table", head: ["Diameter", "Length", "Presentation"], rows: [
    ["Suboccipitobregmatic", "9.5 cm", "Well-flexed vertex (normal)"],
    ["Suboccipitofrontal", "10 cm", "Partly flexed vertex"],
    ["Occipitofrontal", "11.5 cm", "Deflexed vertex (OP position)"],
    ["Mentovertical", "13.5 cm", "Brow (cannot deliver normally)"],
    ["Submentobregmatic", "9.5 cm", "Face"],
    ["Biparietal (transverse)", "9.5 cm", "Widest transverse"],
  ] },
  { type: "list", items: [
    "**Anterior fontanelle** (bregma): diamond-shaped, closes about 18 months. **Posterior fontanelle**: triangular, closes about 6 weeks.",
    "**Moulding** reduces the presenting diameters; **caput succedaneum** is oedema that crosses suture lines; **cephalhaematoma** is bleeding under the periosteum that does not cross sutures.",
  ] },
  { type: "h", text: "3 · Menstrual cycle, fertilisation and placenta" },
  { type: "list", items: [
    "28-day cycle: menstrual phase (days 1–5), proliferative (oestrogen), **ovulation about day 14 (LH surge)**, secretory (progesterone from corpus luteum).",
    "Fertilisation in the **ampulla** of the fallopian tube; implantation about **day 6–7**; hCG keeps the corpus luteum going.",
    "**Placenta:** at term ≈ 500 g, 1/6 of baby's weight, 20 cm diameter; functions: respiration, nutrition, excretion, protection, hormones (hCG, oestrogen, progesterone, hPL).",
    "**Umbilical cord:** 2 arteries (deoxygenated blood from fetus) and 1 vein (oxygenated blood to fetus) in Wharton's jelly; ≈ 50 cm.",
    "**Fetal circulation shunts:** ductus venosus (bypasses liver), foramen ovale (right to left atrium), ductus arteriosus (pulmonary artery to aorta). They close after birth.",
  ] },
  { type: "qa", items: [
    ["Which skull diameter presents in a well-flexed vertex?", "The suboccipitobregmatic diameter, 9.5 cm."],
    ["How many vessels does the umbilical cord have?", "Three: two arteries and one vein."],
    ["Name the three fetal circulation shunts.", "Ductus venosus, foramen ovale and ductus arteriosus."],
  ] },
]);

export const MID_ANTENATAL_LESSON = L("antenatal", "Normal pregnancy and antenatal care",
  "Signs and diagnosis of pregnancy, dating and EDD (Naegele's rule), physiological changes, the antenatal visit, abdominal examination, minor disorders and health education.", 14, [
  { type: "list", items: [
    "**Presumptive signs:** amenorrhoea, nausea, breast changes, frequency. **Probable:** positive hCG test, Hegar's, Chadwick's (bluish vagina), Goodell's (soft cervix), ballottement. **Positive:** fetal heart, fetal movements felt by examiner, ultrasound.",
    "**Naegele's rule:** EDD = first day of LMP **+ 7 days − 3 months + 1 year** (for a 28-day cycle). E.g. LMP 10 March → EDD 17 December.",
    "**Fundal height:** at the umbilicus about **20–22 weeks**, xiphisternum about **36 weeks**; after 20 weeks symphysis–fundal height in cm ≈ weeks of gestation (± 2).",
  ] },
  { type: "h", text: "Physiological changes" },
  { type: "list", items: [
    "Blood volume rises about **40–50%** (plasma more than red cells → physiological anaemia); cardiac output rises; BP falls in the 2nd trimester.",
    "Supine hypotension from aortocaval compression — advise left lateral position.",
    "Kidneys: increased GFR, frequency; GI: heartburn, constipation (progesterone relaxes smooth muscle).",
  ] },
  { type: "h", text: "Antenatal visit" },
  { type: "list", items: [
    "**Booking:** history (obstetric, medical, social), weight, height, BP, urine, Hb, blood group and rhesus, HIV, syphilis, hepatitis B, sickle cell genotype.",
    "**Every visit:** BP, urine (protein, glucose), weight, fundal height, presentation, fetal heart (110–160/min), oedema, danger signs.",
    "**Prophylaxis:** iron and folic acid, tetanus-diphtheria vaccine, IPTp-SP from 13 weeks (monthly) in malaria areas, deworming after the 1st trimester, ITNs.",
  ] },
  { type: "h", text: "Abdominal examination (Leopold's manoeuvres)" },
  { type: "table", head: ["Term", "Meaning"], rows: [
    ["Lie", "Relationship of the long axis of the fetus to the mother (longitudinal, transverse, oblique)"],
    ["Presentation", "The part of the fetus in the lower pole of the uterus (cephalic, breech, shoulder)"],
    ["Position", "Relationship of the denominator (occiput, sacrum, mentum) to the mother's pelvis (e.g. LOA)"],
    ["Attitude", "Relationship of fetal parts to each other (flexion)"],
    ["Engagement", "Widest diameter has passed the pelvic brim — 2/5 or less palpable"],
  ] },
  { type: "table", head: ["Minor disorder", "Advice"], rows: [
    ["Morning sickness", "Small frequent dry meals"], ["Heartburn", "Small meals, avoid lying flat after eating"], ["Constipation", "Fluids, fibre, exercise"],
    ["Backache", "Good posture, low heels"], ["Varicose veins", "Elevate legs, support stockings"], ["Cramps", "Stretch, calcium-rich foods"],
  ] },
  { type: "qa", items: [
    ["Calculate the EDD if the LMP was 5 April.", "12 January of the next year (+7 days, −3 months, +1 year)."],
    ["What is the normal fetal heart rate?", "110–160 beats per minute."],
    ["Define engagement.", "When the widest presenting diameter (biparietal in vertex) has passed through the pelvic brim."],
  ] },
]);

export const MID_LABOUR_LESSON = L("labour", "Normal labour and delivery",
  "Onset and signs of labour, the stages, the mechanism of labour, the partograph, care in each stage including active management of the third stage, and the fourth stage.", 16, [
  { type: "list", items: [
    "**True labour:** regular painful contractions increasing in strength and frequency, with **progressive cervical dilatation**; show and rupture of membranes may occur. False labour: irregular, no cervical change, relieved by rest.",
    "**First stage:** latent (to 4–5 cm) and active (5 cm to full dilatation, about 1 cm/h in primigravidae). **Second stage:** full dilatation to birth. **Third stage:** birth to delivery of placenta and membranes. **Fourth stage:** first hour after.",
  ] },
  { type: "h", text: "Mechanism of labour (vertex, LOA)" },
  { type: "steps", items: ["Descent (throughout)", "Flexion", "Internal rotation of the head (occiput to the front)", "Crowning and extension (head born)", "Restitution", "External rotation (shoulders rotate)", "Expulsion (lateral flexion of the body)"] },
  { type: "h", text: "The partograph" },
  { type: "list", items: [
    "Records **fetal condition** (FHR every 30 min in 1st stage, liquor, moulding), **progress** (cervical dilatation, descent, contractions in 10 minutes) and **maternal condition** (pulse, BP, temperature, urine, drugs).",
    "**Alert line** starts at active phase; crossing the **action line** (4 hours to the right) requires action — refer or intervene.",
    "Liquor: I intact, C clear, M meconium-stained, B blood-stained, A absent.",
  ] },
  { type: "h", text: "Care in labour" },
  { type: "list", items: [
    "1st stage: support and companionship, mobility, oral fluids, empty bladder, pain relief, observations.",
    "2nd stage: FHR every 5–15 minutes (after contractions), encourage pushing with contractions, **control the head** to prevent tears, check for cord around the neck, deliver shoulders, dry and keep the baby warm.",
    "**Active management of the third stage (AMTSL):** oxytocin **10 IU IM** within 1 minute of birth, **controlled cord traction** with counter-traction, **uterine massage** after the placenta. Check placenta and membranes complete.",
    "4th stage: fundus firm, bleeding, BP and pulse every 15 min; start breastfeeding; examine and repair the perineum.",
  ] },
  { type: "table", head: ["Perineal tear", "Involves"], rows: [
    ["1st degree", "Skin/vaginal mucosa"], ["2nd degree", "Perineal muscles"], ["3rd degree", "Anal sphincter"], ["4th degree", "Anal sphincter and rectal mucosa"],
  ] },
  { type: "qa", items: [
    ["List the three components of active management of the third stage.", "Oxytocin 10 IU IM within a minute of birth, controlled cord traction, and uterine massage after delivery of the placenta."],
    ["What happens when the partograph crosses the action line?", "Labour is prolonged; the midwife must act — refer or call the doctor for intervention."],
  ] },
]);

export const MID_PUERPERIUM_LESSON = L("puerperium", "The puerperium and breastfeeding",
  "Normal changes after birth (involution, lochia), postnatal care and danger signs, breastfeeding and common problems, and postnatal visits.", 10, [
  { type: "list", items: [
    "**Puerperium** = 6 weeks after delivery. **Involution:** fundus at the umbilicus after birth, descends about 1 cm/day, not palpable abdominally by day 10–14.",
    "**Lochia:** rubra (red, days 1–3), serosa (pink/brown, days 4–10), alba (white/yellow, to about 6 weeks). Offensive lochia = infection.",
    "**Postnatal visits:** within 24–48 hours, day 3, 1–2 weeks, 6 weeks (and family planning).",
  ] },
  { type: "warn", text: "**Postnatal danger signs:** heavy bleeding, fever, foul lochia, severe headache or fits, calf pain/swelling, breathlessness, severe abdominal pain, depression or thoughts of harming self or baby." },
  { type: "list", items: [
    "**Breastfeeding:** start within 1 hour; colostrum is rich in antibodies; **exclusive for 6 months**; on demand, day and night.",
    "Good attachment: mouth wide open, lower lip turned out, more areola above than below, chin touching breast.",
    "Problems: sore nipples (correct attachment), engorgement (frequent feeding, warm compress), mastitis (continue feeding, antibiotics), breast abscess (drainage).",
    "**Puerperal infection** (sepsis): fever, tachycardia, uterine tenderness, offensive lochia — antibiotics, fluids, refer.",
    "Postnatal blues (days 3–5, mild, passes) vs **postnatal depression** (persistent) vs puerperal psychosis (emergency).",
  ] },
  { type: "qa", items: [["Describe the three types of lochia.", "Rubra (red, days 1–3), serosa (pink-brown, days 4–10), alba (yellowish-white, to about 6 weeks)."], ["How long is the puerperium?", "Six weeks after delivery."]] },
]);

export const MID_NEWBORN_LESSON = L("newborn", "Care of the newborn",
  "Immediate care at birth, APGAR, neonatal resuscitation (Helping Babies Breathe), examination of the newborn, thermal care, jaundice, neonatal sepsis and low birth weight.", 13, [
  { type: "list", items: [
    "**Immediate care:** dry and stimulate, keep warm (skin-to-skin), assess breathing; clamp and cut the cord after 1–3 minutes if the baby is well; breastfeed within 1 hour; vitamin K 1 mg IM; tetracycline eye ointment; BCG, OPV0, Hep B0.",
    "**APGAR** at 1 and 5 minutes: appearance, pulse, grimace, activity, respiration — 7–10 normal.",
  ] },
  { type: "h", text: "Neonatal resuscitation (Helping Babies Breathe)" },
  { type: "steps", items: [
    "Dry thoroughly and keep warm — most babies breathe",
    "If not breathing: clear the airway if needed, stimulate",
    "**Golden minute:** start bag-and-mask ventilation within 1 minute of birth (40 breaths/min) if still not breathing",
    "Check heart rate; if < 60/min after effective ventilation, start chest compressions (3:1) and call for help",
  ] },
  { type: "list", items: [
    "**Normal newborn:** weight 2.5–4 kg, HR 120–160, RR 40–60, temperature 36.5–37.5 °C.",
    "**Low birth weight** < 2.5 kg; very low < 1.5 kg. Kangaroo mother care for stable small babies.",
    "**Hypothermia** < 36.5 °C: skin-to-skin, warm room, cap.",
    "**Jaundice:** physiological appears after 24 hours and fades by 2 weeks; **jaundice in the first 24 hours is pathological** (haemolysis, e.g. ABO/Rh) — refer; phototherapy or exchange transfusion.",
    "**Neonatal sepsis:** poor feeding, lethargy, temperature instability, fast breathing, convulsions — refer, antibiotics (ampicillin + gentamicin).",
    "**Ophthalmia neonatorum:** discharge from the eyes in the first 28 days (gonococcus, chlamydia) — eye care and treatment.",
  ] },
  { type: "qa", items: [["When is newborn jaundice pathological?", "When it appears in the first 24 hours, lasts beyond 2 weeks, or is deep/rising rapidly."], ["What is the golden minute?", "Starting ventilation within one minute of birth for a baby who is not breathing after drying and stimulation."]] },
]);

export const MID_COMPLICATIONS_LESSON = L("complications", "Complications of pregnancy",
  "Bleeding in early pregnancy (abortion, ectopic, molar pregnancy), antepartum haemorrhage (placenta praevia and abruption), hypertensive disorders, anaemia, malaria, HIV/PMTCT, diabetes, multiple pregnancy and Rh isoimmunisation.", 16, [
  { type: "table", head: ["Type of abortion", "Features"], rows: [
    ["Threatened", "Bleeding, closed cervix, pregnancy continues"], ["Inevitable", "Bleeding, open cervix, products not yet passed"],
    ["Incomplete", "Some products passed, open cervix — evacuation (MVA)"], ["Complete", "All products passed, cervix closes"],
    ["Missed", "Fetus dead but retained"], ["Septic", "Infected — fever, offensive discharge, antibiotics, evacuation"],
  ] },
  { type: "table", head: ["", "Placenta praevia", "Placental abruption"], rows: [
    ["Bleeding", "Painless, bright red, recurrent", "Painful, dark; may be concealed"],
    ["Uterus", "Soft, non-tender", "Hard, tender, woody"],
    ["Fetus", "Malpresentation common, FH usually present", "Fetal distress or death common"],
    ["Key point", "**No vaginal examination** (risk of torrential bleeding)", "Shock out of proportion to visible bleeding; DIC risk"],
  ] },
  { type: "h", text: "Hypertensive disorders" },
  { type: "list", items: [
    "**Pre-eclampsia:** BP ≥ 140/90 after 20 weeks with proteinuria (or organ involvement). Severe: BP ≥ 160/110, headache, visual disturbance, epigastric pain, low platelets.",
    "**Eclampsia:** convulsions. Management: call for help, left lateral, airway, **magnesium sulphate** (loading 4 g IV + 10 g IM in Pritchard regimen), control BP (labetalol, nifedipine, hydralazine), deliver the baby.",
    "MgSO₄ monitoring: knee reflexes present, RR ≥ 16, urine ≥ 30 ml/h; antidote **calcium gluconate 10% 10 ml IV**.",
  ] },
  { type: "list", items: [
    "**Anaemia** (Hb < 11 g/dl): iron and folic acid, deworming, malaria prevention, diet.",
    "**Malaria in pregnancy:** IPTp-SP, ITNs; treat with ACT (artemether-lumefantrine) in 2nd/3rd trimester; severe — IV artesunate.",
    "**HIV/PMTCT:** test all women, lifelong ART for positive mothers, infant prophylaxis (nevirapine), safe feeding counselling.",
    "**Gestational diabetes:** big babies, polyhydramnios, shoulder dystocia, neonatal hypoglycaemia.",
    "**Multiple pregnancy:** large-for-dates, anaemia, preterm labour, PPH.",
    "**Rh-negative mother:** anti-D within 72 hours after delivery of a Rh-positive baby or after sensitising events.",
  ] },
  { type: "qa", items: [
    ["Why is vaginal examination contraindicated in placenta praevia?", "It may disturb the low-lying placenta and cause torrential bleeding."],
    ["What are the monitoring checks before each dose of magnesium sulphate?", "Knee reflexes present, respiratory rate at least 16/min and urine output at least 30 ml/h."],
  ] },
]);

export const MID_EMERGENCIES_LESSON = L("emergencies", "Abnormal labour and obstetric emergencies",
  "Malpresentations and malpositions, obstructed and prolonged labour, ruptured uterus, cord prolapse, shoulder dystocia, postpartum haemorrhage, retained placenta, uterine inversion and amniotic fluid embolism.", 16, [
  { type: "list", items: [
    "**Malpresentations:** breech, face, brow (cannot deliver vaginally), shoulder (transverse lie — caesarean). **Malposition:** occipito-posterior (long labour, backache).",
    "**Obstructed labour:** no progress despite good contractions — moulding +3, caput, Bandl's ring, haematuria; risk of ruptured uterus and fistula. Catheterise, IV fluids, antibiotics, refer for caesarean.",
    "**Ruptured uterus:** sudden pain, contractions stop, shock, fetal parts easily felt — resuscitate and emergency laparotomy.",
  ] },
  { type: "h", text: "Cord prolapse" },
  { type: "steps", items: [
    "Call for help; note time", "Do not handle the cord (spasm); keep it moist and inside the vagina if possible",
    "Relieve pressure: knee-chest or exaggerated Sims position, push the presenting part up with fingers, fill the bladder (500 ml saline)",
    "Deliver quickly: caesarean, or assisted vaginal birth if fully dilated",
  ] },
  { type: "h", text: "Shoulder dystocia (HELPERR)" },
  { type: "list", items: [
    "**H**elp, **E**valuate for episiotomy, **L**egs (McRoberts), **P**ressure suprapubic, **E**nter manoeuvres (internal rotation), **R**emove posterior arm, **R**oll onto all fours. **Never pull hard on the head or apply fundal pressure.**",
  ] },
  { type: "h", text: "Postpartum haemorrhage" },
  { type: "list", items: [
    "**Primary PPH:** blood loss ≥ **500 ml** within 24 hours of vaginal birth (≥ 1000 ml at caesarean). **Secondary:** after 24 hours to 6 weeks (often retained products or infection).",
    "Causes — **4 Ts:** Tone (atony, commonest), Trauma (tears), Tissue (retained placenta), Thrombin (clotting).",
    "Management: call for help, **rub up the uterus**, oxytocin infusion, ergometrine (not in hypertension) or misoprostol, empty the bladder, IV fluids and blood, **tranexamic acid 1 g IV within 3 hours**, check placenta and tears, bimanual compression, non-pneumatic anti-shock garment, surgery if needed.",
    "**Retained placenta** (not delivered 30 min after birth with AMTSL): empty bladder, oxytocin, manual removal under anaesthesia.",
    "**Uterine inversion:** shock with a mass at the vulva — call for help, replace immediately, treat shock.",
  ] },
  { type: "qa", items: [
    ["List the 4 Ts of postpartum haemorrhage.", "Tone, Trauma, Tissue and Thrombin."],
    ["Give the first manoeuvre for shoulder dystocia.", "McRoberts manoeuvre (hyperflexing the mother's legs onto her abdomen), with suprapubic pressure."],
    ["How do you relieve pressure on a prolapsed cord?", "Knee-chest or exaggerated Sims position, push up the presenting part, fill the bladder, and arrange urgent delivery."],
  ] },
]);

export const MID_FP_LESSON = L("family-planning", "Family planning and reproductive health",
  "Contraceptive methods with how they work, effectiveness, side effects and counselling, emergency contraception, STIs and syndromic management, and infertility basics.", 12, [
  { type: "table", head: ["Method", "How it works", "Key points"], rows: [
    ["Combined oral pill", "Stops ovulation", "Not with breastfeeding < 6 months, smokers > 35, hypertension, history of clots"],
    ["Progestogen-only pill", "Thickens cervical mucus", "Take at the same time daily; safe in breastfeeding"],
    ["Injectable (DMPA, 3-monthly)", "Stops ovulation", "Irregular bleeding, delayed return of fertility"],
    ["Implant (Jadelle 5 yrs, Implanon 3 yrs)", "Progestogen, stops ovulation", "Very effective, rapid return of fertility"],
    ["Copper IUD", "Toxic to sperm, prevents implantation", "Up to 10–12 years; heavier periods; also emergency contraception"],
    ["Condoms", "Barrier", "Also protect against STIs/HIV"],
    ["Lactational amenorrhoea (LAM)", "Breastfeeding suppresses ovulation", "Only if exclusive breastfeeding, amenorrhoeic and baby < 6 months"],
    ["Tubal ligation / vasectomy", "Permanent", "Counsel as irreversible; vasectomy needs condoms until semen is clear"],
  ] },
  { type: "list", items: [
    "**Counselling — GATHER:** Greet, Ask, Tell, Help choose, Explain, Return visit.",
    "**Emergency contraception:** levonorgestrel 1.5 mg within 72 hours (best within 24 h), or copper IUD within 5 days.",
    "**STIs (syndromic management):** urethral discharge, vaginal discharge, genital ulcer, lower abdominal pain — treat partner, condoms, test for HIV and syphilis.",
    "**Infertility:** no pregnancy after 1 year of regular unprotected intercourse; investigate both partners (semen analysis, ovulation, tubal patency).",
  ] },
  { type: "qa", items: [["What are the three conditions for LAM?", "Exclusive breastfeeding, no return of periods, and baby under 6 months."], ["When can emergency pills be taken?", "Within 72 hours of unprotected intercourse (most effective within 24 hours)."]] },
]);

export const MID_PROFESSIONAL_LESSON = L("professional", "The midwife's role, records, ethics and law",
  "Definition and scope of the midwife, community midwifery and referral, record keeping, maternal mortality, respectful maternity care, consent, confidentiality and negligence.", 9, [
  { type: "list", items: [
    "A **midwife** is trained and registered to give care, support and advice during pregnancy, labour and the postnatal period, conduct births on her own responsibility and care for the newborn — and to recognise complications and refer.",
    "**Maternal death:** death during pregnancy or within 42 days of its end from pregnancy-related causes. Main causes: **haemorrhage**, hypertensive disorders, sepsis, unsafe abortion, obstructed labour.",
    "**Three delays:** deciding to seek care, reaching the facility, receiving care at the facility.",
    "**Respectful maternity care:** dignity, privacy, consent, companion of choice, no abuse or detention.",
    "**Records:** antenatal card, partograph, delivery register, birth notification — clear, timely, legal documents.",
    "Ethics: autonomy, beneficence, non-maleficence, justice, confidentiality. Negligence: duty, breach, harm, causation.",
    "Registered by the **Nursing and Midwifery Council of Nigeria (NMCN)**; follow the code of conduct and keep licence current.",
  ] },
  { type: "qa", items: [["Name the three delays in maternal mortality.", "Delay in deciding to seek care, delay in reaching a facility, and delay in receiving adequate care."], ["What is the commonest cause of maternal death?", "Haemorrhage, especially postpartum haemorrhage."]] },
]);

export const MID_PHARM_LESSON = L("pharmacology", "Drugs in midwifery",
  "Oxytocics (oxytocin, ergometrine, misoprostol), magnesium sulphate, antihypertensives in pregnancy, tocolytics, antimalarials, iron and folate, anti-D, vitamin K and drugs to avoid in pregnancy.", 10, [
  { type: "table", head: ["Drug", "Use", "Key points"], rows: [
    ["Oxytocin", "AMTSL (10 IU IM), induction/augmentation, PPH", "Store cool; overdose → hyperstimulation, fetal distress, water intoxication"],
    ["Ergometrine", "PPH", "**Avoid in hypertension/pre-eclampsia** and heart disease; nausea"],
    ["Misoprostol", "PPH (600–800 mcg), induction (low dose)", "Shivering, fever; avoid high doses in a scarred uterus"],
    ["Magnesium sulphate", "Prevent/treat eclampsia", "Check reflexes, RR, urine; antidote calcium gluconate"],
    ["Labetalol, nifedipine, hydralazine, methyldopa", "Hypertension in pregnancy", "ACE inhibitors are contraindicated in pregnancy"],
    ["Nifedipine", "Tocolysis (delay preterm labour)", "Give steroids (dexamethasone) for fetal lungs 24–34 weeks"],
    ["Sulfadoxine-pyrimethamine", "IPTp for malaria", "From 13 weeks, monthly; not with cotrimoxazole"],
    ["Ferrous sulphate + folic acid", "Prevent anaemia and NTDs", "Black stools, constipation; take with vitamin C"],
    ["Anti-D immunoglobulin", "Rh-negative mother", "Within 72 hours of sensitising events or delivery"],
    ["Vitamin K", "Newborn", "1 mg IM (0.5 mg preterm) to prevent bleeding"],
  ] },
  { type: "warn", text: "**Avoid in pregnancy:** warfarin (1st trimester), tetracyclines (teeth), ACE inhibitors, misoprostol except as indicated, valproate, isotretinoin, high-dose vitamin A, live vaccines." },
  { type: "qa", items: [["Why is ergometrine avoided in pre-eclampsia?", "It causes vasoconstriction and can raise blood pressure dangerously."], ["What dose of oxytocin is given in AMTSL?", "10 IU intramuscularly within one minute of birth."]] },
]);

const MID_CORE = [MID_ANATOMY_LESSON, MID_ANTENATAL_LESSON, MID_LABOUR_LESSON, MID_PUERPERIUM_LESSON, MID_NEWBORN_LESSON, MID_COMPLICATIONS_LESSON, MID_EMERGENCIES_LESSON, MID_FP_LESSON, MID_PHARM_LESSON, MID_PROFESSIONAL_LESSON, MID_MATERNAL_NUTRITION_LESSON, MID_LCG_LESSON];

export const MID_LEARNING_MODULES = [
  { id: "mid-programme", featured: true, title: "Midwifery Programme", icon: "🤰", description: "Start here: every subject area and where to practise it.", lessons: [MID_MAP_LESSON] },
  { id: "mid-core", featured: true, title: "Midwifery Explained", icon: "🧑‍🏫", description: "Anatomy, antenatal care, labour, puerperium, the newborn, complications, emergencies, family planning, drugs and professional practice — in simple words with exam questions.", lessons: MID_CORE },
];
