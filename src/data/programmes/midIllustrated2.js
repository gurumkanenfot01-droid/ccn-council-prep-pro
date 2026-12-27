// Midwifery Illustrated II: lessons explained point by point.
// Figures are drawn in src/data/mw2Figures.jsx.

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "mid-ill2-" + id, title, summary, minutes, blocks });

export const MW2_PREGNANCY = L("pregnancy-physiology", "Conception, fetal development and changes of pregnancy",
  "Fertilisation and implantation, embryo and fetus, the placenta and its hormones, signs of pregnancy and the body's changes in pregnancy. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "fetalDevelopment", caption: "The embryonic period (weeks 3–8) is the most sensitive time." },
  E("The placenta exchanges oxygen, nutrients and waste, and makes hormones.",
    "**hCG** keeps the corpus luteum going in early pregnancy and is the basis of pregnancy tests. **Progesterone** relaxes the uterus and smooth muscle. **Oestrogen** grows the uterus and breasts. **hPL** raises the mother's blood sugar for the baby."),
  E("Signs of pregnancy are grouped as presumptive, probable and positive.",
    "**Presumptive:** missed period, nausea, breast changes, frequent urination, quickening. **Probable:** positive pregnancy test, enlarged uterus, Hegar's and Chadwick's signs, ballottement. **Positive:** fetal heart heard, fetus seen on scan, fetal movements felt by the examiner."),
  { type: "figure", name: "pregnancyChanges", caption: "Normal changes can look like disease if you do not know them." },
  E("Supine hypotension happens when the heavy uterus presses on the inferior vena cava in late pregnancy.",
    "The woman feels faint and BP falls when lying flat on her back. Turn her onto her left side.",
    "Always use a left lateral tilt for examinations, CTG and in theatre."),
  { type: "qa", items: [
    ["Where does fertilisation normally take place?", "In the **ampulla of the fallopian tube**."],
    ["Which hormone is detected by a pregnancy test?", "**hCG** (human chorionic gonadotrophin)."],
    ["Why does haemoglobin fall in normal pregnancy?", "Plasma volume rises **more than red cells** (haemodilution)."],
    ["Give one positive sign of pregnancy.", "**Fetal heart heard** or fetus seen on ultrasound."],
  ] },
]);

export const MW2_APH = L("aph", "Antepartum haemorrhage: placenta praevia and abruption",
  "Definition of APH, placenta praevia vs abruption, why no vaginal examination, emergency care, and vasa praevia. Drawn diagram and exam questions.", 11, [
  E("Antepartum haemorrhage (APH) is bleeding from the genital tract after 24 weeks of pregnancy and before the birth of the baby.",
    "The main causes are placenta praevia and placental abruption. Others are local causes (cervical lesions) and vasa praevia."),
  { type: "figure", name: "apsCompare", caption: "Painless bleeding suggests praevia; painful bleeding with a hard uterus suggests abruption." },
  E("Never do a vaginal or rectal examination in a woman with APH until placenta praevia has been excluded by scan.",
    "A finger in the cervix can tear the placenta and cause massive bleeding."),
  E("Emergency care of APH follows ABC.",
    "Call for help, lie her on her left side, two large IV cannulas, take blood for Hb, group and crossmatch and clotting, start IV fluids, monitor vital signs, fetal heart and blood loss, catheterise, and prepare for delivery. Give anti-D if she is Rh negative.",
    "In abruption, watch for DIC (oozing from cannula sites, blood that does not clot) and kidney failure (low urine output)."),
  E("Risk factors for abruption include hypertension and pre-eclampsia, trauma to the abdomen, smoking, cocaine, a previous abruption and sudden decompression of the uterus (after twin delivery or rupture of membranes in polyhydramnios).",
    "Risk factors for placenta praevia include previous caesarean section, many previous pregnancies, multiple pregnancy and older age."),
  { type: "qa", items: [
    ["What is the definition of APH?", "Bleeding from the genital tract **after 24 weeks and before birth**."],
    ["What is the typical bleeding in placenta praevia?", "**Painless, bright red** and recurrent."],
    ["What examination is forbidden until praevia is excluded?", "**Vaginal examination**."],
    ["Which clotting complication is linked with abruption?", "**DIC** (disseminated intravascular coagulation)."],
  ] },
]);

export const MW2_EMERG = L("obstetric-emergencies", "Obstetric emergencies: cord prolapse, shoulder dystocia and uterine rupture",
  "Recognising and managing cord prolapse, shoulder dystocia (HELPERR), uterine rupture, amniotic fluid embolism and uterine inversion. Drawn diagrams and exam questions.", 13, [
  { type: "figure", name: "cordProlapse", caption: "The aim is to stop the baby's head pressing on the cord." },
  E("Cord prolapse is more likely when the presenting part does not fill the pelvis.",
    "Risks: breech (especially footling), transverse lie, prematurity, polyhydramnios, multiple pregnancy, a high head with rupture of membranes."),
  { type: "figure", name: "shoulderDystocia", caption: "Avoid pulling hard on the head and never use fundal pressure." },
  E("Shoulder dystocia is when the baby's head is born but the shoulders are stuck behind the mother's pubic bone.",
    "A sign is the \"turtle sign\": the head comes out then pulls back against the perineum. Risks: big baby, diabetes, obesity, prolonged second stage, previous shoulder dystocia."),
  E("Uterine rupture is a tear of the uterine wall, most often through a previous caesarean scar or in obstructed labour.",
    "Signs: sudden severe abdominal pain, contractions stop, fetal heart abnormal or lost, fetal parts felt easily under the skin, shock and vaginal bleeding. Treat with resuscitation and immediate laparotomy.",
    "Use oxytocin very carefully in women with a scarred uterus or many previous births."),
  E("Amniotic fluid embolism is rare but often fatal: sudden breathlessness, low oxygen, collapse and bleeding (DIC) during labour or just after birth.",
    "Start CPR if needed, call the obstetric and anaesthetic teams, give oxygen, fluids and blood products. Uterine inversion (the uterus turns inside out after birth) causes shock; replace it quickly and do not remove the placenta first."),
  { type: "qa", items: [
    ["Which position relieves pressure on a prolapsed cord?", "**Knee-chest** or exaggerated Sims' position."],
    ["What is the first manoeuvre for shoulder dystocia?", "**McRoberts** (after calling for help)."],
    ["Where is suprapubic pressure applied?", "**Above the pubic bone**, behind the anterior shoulder."],
    ["What is the commonest cause of uterine rupture?", "A **previous caesarean scar** (and obstructed labour)."],
  ] },
]);

export const MW2_ABNORMAL = L("malpresentation-obstructed", "Malpresentations, breech and obstructed labour",
  "Lie, presentation and position, breech types and care, face, brow and shoulder presentation, cephalopelvic disproportion, obstructed labour and obstetric fistula. Drawn diagram and exam questions.", 12, [
  E("Lie is the relation of the long axis of the baby to the mother's long axis; presentation is the part of the baby lying over the pelvic brim.",
    "Normal: longitudinal lie, cephalic presentation with vertex, occipito-anterior position. Malpresentations: breech, face, brow, shoulder (transverse lie). Malposition: occipito-posterior."),
  E("Breech presentation can be extended (frank), flexed (complete) or footling.",
    "External cephalic version (ECV) may be offered at 36–37 weeks. In a vaginal breech birth, \"hands off the breech\": let the baby deliver by itself as far as possible and avoid pulling. Footling breech has a higher risk of cord prolapse."),
  E("Brow presentation cannot deliver vaginally in a normal-sized baby because the diameter is too large (mentovertical 13.5 cm). A shoulder presentation (transverse lie) in labour also needs caesarean section.",
    "Face presentation can deliver if the chin is anterior (mento-anterior)."),
  { type: "figure", name: "obstructedLabour", caption: "The partograph helps detect slow labour before obstruction." },
  E("A woman with an obstetric fistula leaks urine (VVF) or faeces (RVF) all the time.",
    "Give respect and support; many are rejected by family. Refer to a fistula centre for repair. Prevent by avoiding child marriage, using the partograph, referring early and catheterising for 2 weeks after a prolonged obstructed labour."),
  { type: "qa", items: [
    ["What is the commonest malpresentation?", "**Breech**."],
    ["Which presentation cannot deliver vaginally in a normal-sized baby?", "**Brow** (and shoulder)."],
    ["When is ECV usually offered?", "At about **36–37 weeks**."],
    ["What is the main cause of VVF in Nigeria?", "**Prolonged obstructed labour**."],
  ] },
]);

export const MW2_PUERPERIUM = L("puerperium-sepsis", "The puerperium and puerperal sepsis",
  "Involution and lochia, postnatal checks, puerperal pyrexia and sepsis, breast problems, thromboembolism and postnatal mental health. Drawn diagram and exam questions.", 11, [
  E("The puerperium is the 6 weeks (42 days) after birth when the body returns to its non-pregnant state.",
    "The uterus involutes about 1 cm (one finger-breadth) a day and is no longer felt abdominally by about day 10–14. Lochia changes from rubra (red, days 1–3) to serosa (pink-brown, days 4–10) to alba (yellow-white, up to 6 weeks)."),
  E("Postnatal checks use BUBBLE-HE.",
    "**B**reasts, **U**terus, **B**ladder, **B**owels, **L**ochia, **E**pisiotomy/perineum, **H**omans' sign (legs) and **E**motions; also vital signs, pain, rest and baby care."),
  { type: "figure", name: "puerperalSepsis", caption: "A leading cause of maternal death that is mostly preventable." },
  E("Offensive lochia, a uterus that is not getting smaller, and fever suggest infection or retained products.",
    "Heavy bleeding after the first 24 hours up to 12 weeks is secondary PPH, often from retained products or infection."),
  E("Postnatal mood changes range from the \"baby blues\" to puerperal psychosis.",
    "**Baby blues:** days 3–5, tearfulness, settles in 2 weeks; reassure. **Postnatal depression:** lasting low mood, poor sleep, guilt; screen and refer. **Puerperal psychosis:** sudden confusion, hallucinations, risk to mother and baby; an emergency needing urgent psychiatric care."),
  { type: "qa", items: [
    ["How long is the puerperium?", "**6 weeks** (42 days)."],
    ["What colour is lochia serosa?", "**Pink-brown**."],
    ["How fast does the uterus involute?", "About **1 cm a day**."],
    ["Which postnatal mental illness is an emergency?", "**Puerperal psychosis**."],
  ] },
]);

export const MW2_MEDICAL = L("hiv-diabetes", "HIV and diabetes in pregnancy",
  "Preventing mother-to-child transmission of HIV, infant feeding and follow-up, gestational diabetes screening and care, and effects of diabetes on mother and baby. Drawn diagram and exam questions.", 11, [
  { type: "figure", name: "pmtct", caption: "With treatment, transmission falls from about 30–45% to below 2%." },
  E("HIV can pass from mother to child during pregnancy, labour and delivery, and breastfeeding.",
    "Viral load is the main risk factor. Others: prolonged rupture of membranes, invasive procedures, mixed feeding, mastitis and cracked nipples."),
  E("Gestational diabetes is high blood sugar first found in pregnancy, usually after 24 weeks.",
    "Risks: obesity, family history, previous big baby (over 4 kg), previous GDM, polycystic ovaries, older age. Screen with an oral glucose tolerance test at 24–28 weeks (or earlier in high-risk women)."),
  E("Diabetes affects both mother and baby.",
    "**Baby:** macrosomia, shoulder dystocia, congenital abnormalities (pre-existing diabetes), stillbirth, neonatal hypoglycaemia, jaundice and breathing problems. **Mother:** pre-eclampsia, infections, polyhydramnios, caesarean section.",
    "Feed the baby within 1 hour of birth and check blood glucose before feeds; neonatal hypoglycaemia is below about 2.6 mmol/L."),
  E("Treatment starts with diet and exercise, then metformin or insulin.",
    "Self-monitor blood glucose. After birth, GDM treatment usually stops; check glucose at 6–13 weeks and yearly because type 2 diabetes is more likely later."),
  { type: "qa", items: [
    ["When should ART be started in a pregnant woman with HIV?", "**At once**, whatever the CD4 count, for life."],
    ["What prophylaxis does an HIV-exposed baby receive?", "**Nevirapine** (with or without zidovudine)."],
    ["When is the OGTT for gestational diabetes done?", "At **24–28 weeks**."],
    ["Name a neonatal complication of maternal diabetes.", "**Hypoglycaemia** (also macrosomia, jaundice)."],
  ] },
]);

export const MW2_INDUCTION_CS = L("induction-caesarean", "Induction of labour and caesarean section",
  "Indications and methods of induction, the Bishop score, oxytocin safety, uterine hyperstimulation, caesarean section indications and pre- and post-operative care. Drawn diagrams and exam questions.", 12, [
  E("Induction of labour is starting labour artificially when continuing the pregnancy is riskier than delivery.",
    "Indications: post-term pregnancy (over 41 weeks), pre-eclampsia, prelabour rupture of membranes, diabetes, poor fetal growth, intrauterine fetal death. Contraindications: placenta praevia, transverse lie, cord presentation, previous classical caesarean scar."),
  { type: "figure", name: "bishopScore", caption: "A low score means the cervix needs ripening first." },
  E("Methods of induction include membrane sweep, prostaglandins (dinoprostone, misoprostol), balloon catheter, artificial rupture of membranes and oxytocin infusion.",
    "Oxytocin is given by infusion pump, started low and increased slowly until there are 3–4 contractions in 10 minutes, each lasting 40–60 seconds.",
    "If there are more than 5 contractions in 10 minutes or the fetal heart becomes abnormal, stop the oxytocin, turn her on her left side, give oxygen and call the doctor."),
  E("Caesarean section is delivery of the baby through cuts in the abdomen and uterus.",
    "Indications include obstructed labour, cephalopelvic disproportion, fetal distress, placenta praevia, cord prolapse, malpresentation, previous two caesareans, severe pre-eclampsia, failed induction."),
  { type: "figure", name: "caesareanCare", caption: "Care before and after caesarean prevents infection, clots and bleeding." },
  { type: "qa", items: [
    ["What Bishop score means the cervix is favourable?", "**8 or more**."],
    ["What contraction pattern is aimed for with oxytocin?", "**3–4 in 10 minutes**, lasting 40–60 seconds."],
    ["What is the first action in uterine hyperstimulation?", "**Stop the oxytocin**."],
    ["Name a contraindication to induction of labour.", "**Placenta praevia** (or transverse lie)."],
  ] },
]);

export const MID_ILLUSTRATED2_MODULE = {
  id: "mid-illustrated-2",
  title: "Midwifery Illustrated II: Explained Point by Point",
  icon: "🤰",
  featured: true,
  description: "More midwifery explained point by point with drawn diagrams: conception and changes of pregnancy, antepartum haemorrhage, obstetric emergencies, malpresentations and obstructed labour, the puerperium and puerperal sepsis, HIV and diabetes in pregnancy, induction and caesarean section.",
  lessons: [MW2_PREGNANCY, MW2_APH, MW2_EMERG, MW2_ABNORMAL, MW2_PUERPERIUM, MW2_MEDICAL, MW2_INDUCTION_CS],
};
