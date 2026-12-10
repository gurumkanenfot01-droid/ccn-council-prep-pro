// Midwifery / Reproductive Health I–IV (GNS 215, 226, 312, 321): lessons for
// curriculum units that had no notes in the app — gynaecology, sexuality,
// infertility, harmful practices, safe motherhood, abortion care and child
// health. Shown in the Midwifery app and the Nursing & Midwifery app.

const L = (id, title, summary, minutes, blocks) => ({ id: "mid-" + id, title, summary, minutes, blocks });

export const MID_SEXUALITY_LESSON = L("human-sexuality", "Human sexuality and family life education (RH I)",
  "Concept of human sexuality, family life education, adolescent sexuality, responsible and safe sex, sexual health promotion and common sexual problems.", 11, [
  { type: "p", text: "**Human sexuality** is a central part of being human throughout life. It includes sex, gender identity and roles, sexual orientation, pleasure, intimacy and reproduction, and is expressed in thoughts, feelings, beliefs, behaviours and relationships (WHO)." },
  { type: "p", text: "**Sexual health** is a state of physical, emotional, mental and social well-being in relation to sexuality — not merely the absence of disease. It needs a positive, respectful approach and the possibility of safe sexual experiences, free of coercion, discrimination and violence." },
  { type: "h", text: "1 · Family life education (FLE)" },
  { type: "list", items: [
    "Teaches young people about growth and puberty, relationships, values, decision-making, reproductive health, STIs/HIV and responsible parenthood",
    "In Nigeria delivered as **Family Life and HIV Education (FLHE)** in schools",
    "Aims: reduce teenage pregnancy, unsafe abortion and STIs; build life skills such as refusal, negotiation and assertiveness",
  ] },
  { type: "h", text: "2 · Adolescent sexuality" },
  { type: "table", head: ["Issue", "Nursing response"], rows: [
    ["Early sexual debut and peer pressure", "Life-skills education; delay of sexual debut; open, non-judgemental talk"],
    ["Teenage pregnancy", "Early antenatal care (higher risk of obstructed labour, eclampsia, VVF, preterm birth)"],
    ["STIs and HIV", "ABC: Abstinence, Be faithful, Condom use correctly and consistently; HIV testing"],
    ["Unsafe abortion", "Contraception counselling; post-abortion care"],
    ["Sexual abuse", "Recognise, support, refer; protect confidentiality"],
  ] },
  { type: "tip", text: "**Youth-friendly services** are accessible, affordable, confidential, non-judgemental and open at convenient hours, with trained, respectful staff." },
  { type: "h", text: "3 · Responsible and safe sex" },
  { type: "list", items: [
    "Mutual consent and respect; no coercion",
    "Correct and consistent condom use for STI and pregnancy prevention",
    "Knowing one's own and partner's HIV status; reducing the number of partners",
    "Planning pregnancies (family planning)",
  ] },
  { type: "h", text: "4 · Common sexual problems" },
  { type: "list", items: [
    "Erectile dysfunction, premature ejaculation, low libido",
    "Dyspareunia (painful intercourse) and vaginismus (involuntary spasm of vaginal muscles)",
    "Sexual deviations (paraphilias) and sexual violence — refer for specialist care",
  ] },
  { type: "qa", items: [
    ["Define sexual health.", "A state of physical, emotional, mental and social well-being in relation to sexuality, not merely the absence of disease; it requires a positive, respectful approach and safe experiences free of coercion, discrimination and violence."],
    ["List five features of youth-friendly reproductive health services.", "Accessible, affordable, confidential, non-judgemental, convenient opening hours, trained respectful staff, privacy."],
  ] },
]);

export const MID_GYN_INVESTIGATIONS_LESSON = L("gyn-investigations-procedures", "Gynaecological investigations and procedures (RH I)",
  "Gynaecological history and examination, Pap smear and VIA, colposcopy, ultrasound, HSG, laparoscopy, D&C, hysterectomy and their nursing care.", 13, [
  { type: "h", text: "1 · History and examination" },
  { type: "list", items: [
    "History: menstrual history (LMP, cycle, flow, pain), obstetric history, contraception, sexual history, discharge, bleeding, pain, urinary and bowel symptoms",
    "Examination: general, breast, abdominal, speculum (Cusco's) and bimanual pelvic examination",
    "Nurse's role: explain, gain consent, empty bladder, privacy, chaperone, lithotomy or dorsal position, warm lubricated speculum",
  ] },
  { type: "h", text: "2 · Investigations" },
  { type: "table", head: ["Investigation", "Purpose", "Nursing points"], rows: [
    ["Pap smear (cervical cytology)", "Screen for precancerous cervical changes", "Not during menses; no douching 48 h before; Ayre's spatula, fix slide at once"],
    ["VIA / VILI", "Visual inspection with acetic acid (white areas) or Lugol's iodine — cheap screening", "\"Screen and treat\" with cryotherapy or thermal ablation in the same visit"],
    ["HPV DNA test", "Detects high-risk HPV; WHO preferred screening test", "Can be self-collected"],
    ["Colposcopy", "Magnified view of the cervix after an abnormal smear; directed biopsy", "Lithotomy; mild discomfort; avoid sex and tampons briefly after biopsy"],
    ["Pelvic ultrasound", "Fibroids, cysts, pregnancy, endometrial thickness", "Full bladder for transabdominal scan"],
    ["Hysterosalpingography (HSG)", "Uterine cavity and tubal patency (infertility)", "Days 7–10 of cycle (after menses, before ovulation); check iodine allergy"],
    ["Laparoscopy (dye test)", "Direct view of pelvis; tubal patency, endometriosis", "Pre-op fasting; shoulder-tip pain from CO₂ is common after"],
    ["Endometrial biopsy", "Abnormal bleeding, infertility", "Mild cramping; watch bleeding"],
  ] },
  { type: "h", text: "3 · Procedures" },
  { type: "table", head: ["Procedure", "Indications"], rows: [
    ["Dilatation and curettage (D&C)", "Abnormal uterine bleeding, endometrial sampling, retained products"],
    ["Manual vacuum aspiration (MVA)", "Incomplete miscarriage, post-abortion care, endometrial aspiration"],
    ["Myomectomy", "Removal of fibroids keeping the uterus (wants children)"],
    ["Total abdominal hysterectomy (TAH)", "Fibroids, cancer, severe bleeding, prolapse (vaginal hysterectomy)"],
    ["Bilateral salpingo-oophorectomy (BSO)", "Removal of tubes and ovaries (e.g. with TAH for cancer)"],
    ["Cone biopsy / LEEP", "Treatment of cervical intra-epithelial neoplasia"],
    ["Repair operations", "Anterior/posterior colporrhaphy for prolapse; VVF repair"],
  ] },
  { type: "h", text: "4 · Nursing care after hysterectomy" },
  { type: "list", items: [
    "Vital signs, vaginal bleeding and wound; urinary catheter care and fluid balance (bladder may be injured)",
    "Pain relief, early ambulation, deep breathing and leg exercises (prevent DVT)",
    "Watch for paralytic ileus and urinary retention after catheter removal",
    "Emotional support: loss of fertility and body image; surgical menopause if ovaries removed",
    "Discharge: avoid heavy lifting and intercourse for about 6 weeks; report fever, heavy bleeding, offensive discharge",
  ] },
  { type: "qa", items: [
    ["State three instructions to a woman before a Pap smear.", "Book it outside menstruation; avoid intercourse, douching and vaginal creams for 48 hours before; empty the bladder."],
    ["Why is HSG done in the first half of the cycle after menses?", "To avoid irradiating an early pregnancy and to have a thin endometrium for a clear view."],
  ] },
]);

export const MID_GYN_CONDITIONS_LESSON = L("gynaecological-conditions", "Gynaecological conditions (RH I)",
  "Menstrual disorders, pelvic inflammatory disease, uterine fibroids, ovarian cysts, uterine prolapse, vesicovaginal fistula, cervical and breast cancer — features and nursing care.", 16, [
  { type: "h", text: "1 · Menstrual disorders" },
  { type: "table", head: ["Term", "Meaning"], rows: [
    ["Primary amenorrhoea", "No menstruation by age 15 (with secondary sex characteristics) or 13 without"],
    ["Secondary amenorrhoea", "No menses for 3 months (regular cycles) or 6 months previously; pregnancy is the commonest cause"],
    ["Oligomenorrhoea", "Infrequent periods (cycle longer than 35 days)"],
    ["Menorrhagia (heavy menstrual bleeding)", "Excessive bleeding (over 80 ml) or prolonged periods"],
    ["Metrorrhagia", "Bleeding between periods"],
    ["Dysmenorrhoea", "Painful menstruation: primary (no pathology) or secondary (e.g. endometriosis, PID, fibroids)"],
    ["Postmenopausal bleeding", "Bleeding more than 12 months after menopause — exclude endometrial cancer"],
  ] },
  { type: "h", text: "2 · Pelvic inflammatory disease (PID)" },
  { type: "list", items: [
    "Infection of the upper genital tract (uterus, tubes, ovaries), usually from STIs (gonorrhoea, chlamydia) or after abortion/delivery",
    "Features: lower abdominal pain, fever, offensive discharge, cervical motion tenderness, dyspareunia",
    "Complications: **infertility and ectopic pregnancy** (tubal damage), chronic pelvic pain, abscess",
    "Care: antibiotics as prescribed (treat the partner), rest, analgesia, fluids, health education on safe sex",
  ] },
  { type: "h", text: "3 · Uterine fibroids (leiomyomas)" },
  { type: "list", items: [
    "Benign tumours of uterine smooth muscle; very common in Black women aged 30–50; oestrogen-dependent (shrink after menopause)",
    "Types by position: **subserous** (outer), **intramural** (in the wall — commonest), **submucous** (under the lining — most bleeding)",
    "Features: heavy periods (anaemia), pelvic mass, pressure on bladder/bowel, infertility, miscarriage",
    "Treatment: iron and observation, drugs (e.g. GnRH analogues, tranexamic acid), myomectomy or hysterectomy",
    "In pregnancy: may undergo **red degeneration** (pain, fever)",
  ] },
  { type: "h", text: "4 · Ovarian cysts" },
  { type: "p", text: "Most are functional (follicular or corpus luteum) and resolve. Complications: **torsion** (sudden severe pain, vomiting — emergency), rupture and bleeding. Polycystic ovary syndrome causes irregular periods, hirsutism and infertility." },
  { type: "h", text: "5 · Uterovaginal prolapse" },
  { type: "list", items: [
    "Descent of the uterus or vaginal walls (cystocele — bladder; rectocele — rectum)",
    "Causes: many/difficult vaginal deliveries, prolonged bearing down, menopause, chronic cough, constipation, obesity",
    "Features: feeling of something coming down, backache, urinary frequency or incontinence",
    "Management: pelvic floor (Kegel) exercises, ring pessary, surgery (vaginal hysterectomy, repair)",
  ] },
  { type: "h", text: "6 · Vesicovaginal fistula (VVF)" },
  { type: "list", items: [
    "Abnormal opening between bladder and vagina → continuous leakage of urine",
    "Main cause in Nigeria: **prolonged obstructed labour** (pressure necrosis); also early marriage, unskilled delivery, surgery",
    "Effects: stigma, divorce, isolation, skin excoriation, infertility",
    "Prevention: skilled birth attendance, partograph use, timely caesarean, delaying first pregnancy; surgical repair in fistula centres with catheter care",
  ] },
  { type: "h", text: "7 · Cancers" },
  { type: "table", head: ["Cancer", "Risk factors", "Key points"], rows: [
    ["Cervical", "Persistent high-risk HPV (16, 18), early sexual debut, many partners, HIV, smoking", "Post-coital bleeding, offensive discharge; prevent with HPV vaccine (girls 9–14) and screening; WHO 90-70-90 elimination targets"],
    ["Breast", "Age, family history (BRCA), early menarche, late menopause, nulliparity, obesity", "Painless lump, skin dimpling (peau d'orange), nipple retraction or discharge; breast self-examination and clinical breast examination"],
    ["Endometrial", "Obesity, unopposed oestrogen, nulliparity, diabetes", "Postmenopausal bleeding"],
    ["Ovarian", "Family history, nulliparity", "Vague symptoms, abdominal swelling; often late diagnosis"],
  ] },
  { type: "qa", items: [
    ["Name the commonest cause of VVF in Nigeria and two preventive measures.", "Prolonged obstructed labour; prevent by skilled attendance with partograph use and timely caesarean section, and by delaying marriage/first pregnancy."],
    ["List three types of fibroids by position.", "Subserous, intramural and submucous (also pedunculated and cervical)."],
  ] },
]);

export const MID_INFERTILITY_LESSON = L("infertility", "Infertility (RH I)",
  "Definition and types, causes in the woman and man, investigations of the couple, management options and the nurse's counselling role.", 11, [
  { type: "p", text: "**Infertility** is failure to achieve pregnancy after **12 months** of regular unprotected intercourse (6 months if the woman is over 35). **Primary infertility:** never conceived. **Secondary infertility:** has conceived before (even if the pregnancy did not continue)." },
  { type: "h", text: "1 · Causes" },
  { type: "table", head: ["Female factors", "Male factors"], rows: [
    ["Tubal blockage from PID, post-abortion or postpartum infection (very common in Nigeria)", "Low or no sperm (oligospermia, azoospermia)"],
    ["Ovulation problems: PCOS, thyroid disease, high prolactin, obesity, underweight", "Poor sperm motility or shape"],
    ["Uterine: fibroids, adhesions (Asherman syndrome), congenital anomalies", "Varicocele, mumps orchitis, STIs blocking ducts"],
    ["Endometriosis; cervical factors", "Erectile/ejaculatory problems, smoking, alcohol, heat, drugs"],
  ] },
  { type: "tip", text: "Male factors contribute to about **40%** of cases — always investigate **both partners**, starting with semen analysis, which is simple and cheap." },
  { type: "h", text: "2 · Investigations" },
  { type: "list", items: [
    "**Couple:** history (duration, coital frequency, previous pregnancies, STIs, surgery), examination",
    "**Man:** semen analysis after 2–5 days' abstinence; delivered to the lab within 1 hour, kept at body temperature",
    "**Woman:** ovulation tests (day-21 progesterone, basal body temperature, ultrasound tracking), hormone tests (FSH, LH, prolactin, thyroid), HSG or laparoscopy dye test for tubes, pelvic ultrasound",
  ] },
  { type: "h", text: "3 · Management" },
  { type: "list", items: [
    "Treat the cause: antibiotics for infection, weight correction, thyroid treatment",
    "Ovulation induction: **clomiphene citrate** or letrozole",
    "Surgery: tubal surgery, myomectomy, varicocelectomy",
    "Assisted reproduction: intrauterine insemination (IUI), in vitro fertilisation (IVF), ICSI, donor gametes",
  ] },
  { type: "h", text: "4 · Nurse's role" },
  { type: "list", items: [
    "Counselling and emotional support — infertility causes stress, stigma, marital conflict and blame of the woman",
    "Teach the fertile period (ovulation about 14 days before the next period) and timing of intercourse",
    "Prevention: safe sex, early treatment of STIs, safe delivery and abortion care",
    "Correct the myth that infertility is always the woman's fault",
  ] },
  { type: "qa", items: [
    ["Differentiate primary from secondary infertility.", "Primary: the couple has never achieved a pregnancy. Secondary: infertility after at least one previous pregnancy."],
    ["Give instructions for collecting a semen sample.", "Abstain 2–5 days, collect by masturbation into a clean sterile container (no condom), keep at body temperature, deliver to the lab within 1 hour."],
  ] },
]);

export const MID_HARMFUL_PRACTICES_LESSON = L("harmful-practices-gbv", "Harmful practices, gender-based violence and IEC (RH I)",
  "Female genital mutilation, early and forced marriage, other harmful traditional practices, domestic and sexual violence, and information, education and communication (IEC) for reproductive health.", 12, [
  { type: "h", text: "1 · Harmful traditional practices" },
  { type: "list", items: [
    "**Female genital mutilation (FGM):** partial or total removal of external female genitalia for non-medical reasons",
    "**Early and forced marriage:** marriage before 18 (Child Rights Act 2003) or without consent",
    "Food taboos in pregnancy (e.g. denying eggs or meat), forced feeding of infants, uvulectomy, scarification",
    "Wife inheritance, widowhood rites, son preference",
    "Hot water baths and putting substances on the cord or in the vagina after delivery",
  ] },
  { type: "table", head: ["WHO type of FGM", "Description"], rows: [
    ["Type I (clitoridectomy)", "Partial/total removal of the clitoris and/or prepuce"],
    ["Type II (excision)", "Removal of the clitoris and labia minora, with or without labia majora"],
    ["Type III (infibulation)", "Narrowing of the vaginal opening by cutting and joining the labia — most severe"],
    ["Type IV", "All other harmful procedures: pricking, piercing, cauterising, scraping"],
  ] },
  { type: "warn", text: "**Complications of FGM:** immediate — severe pain, bleeding, shock, infection, urinary retention, tetanus, HIV/hepatitis; long-term — keloid, cysts, painful intercourse, recurrent infections, infertility, **obstructed labour, perineal tears, VVF**, psychological trauma. FGM is banned in Nigeria under the **VAPP Act 2015**." },
  { type: "h", text: "2 · Gender-based and domestic violence" },
  { type: "list", items: [
    "Physical, sexual, emotional/psychological and economic abuse; rape; harmful widowhood practices",
    "Violence often starts or worsens in pregnancy — causes miscarriage, preterm labour, abruption and maternal death",
    "Signs: unexplained injuries, delay in seeking care, frequent visits, a partner who will not leave her alone",
    "Nurse's role: ask privately, believe and support, treat injuries, document carefully, ensure safety, refer (legal, social, shelter)",
    "After rape (within 72 hours): emergency contraception, HIV post-exposure prophylaxis, STI prophylaxis, hepatitis B vaccine, counselling, forensic evidence with consent",
  ] },
  { type: "h", text: "3 · Information, education and communication (IEC)" },
  { type: "list", items: [
    "**Advocacy:** winning the support of policy makers and opinion leaders (traditional and religious leaders) for RH services and laws",
    "**Community mobilisation:** involving community groups, women's and youth groups in planning and action",
    "**IEC materials:** posters, leaflets, flip charts, radio jingles — simple, culturally appropriate, local language, pre-tested",
    "**Behaviour change communication (BCC):** targets specific behaviours (e.g. ANC attendance, facility delivery, ending FGM)",
    "Counselling on RH services, respecting choice and confidentiality",
  ] },
  { type: "qa", items: [
    ["Classify FGM according to WHO.", "Type I clitoridectomy; Type II excision; Type III infibulation; Type IV other harmful procedures (pricking, piercing, cauterisation, scraping)."],
    ["List four obstetric complications of FGM.", "Obstructed or prolonged labour, perineal tears, need for episiotomy/defibulation, postpartum haemorrhage, VVF, fetal distress."],
  ] },
]);

export const MID_SAFE_MOTHERHOOD_LESSON = L("safe-motherhood-quality", "Safe motherhood and quality of care (RH II)",
  "The Safe Motherhood Initiative, its pillars, the three delays model, maternal mortality, respectful maternity care and quality of care in reproductive health services.", 12, [
  { type: "p", text: "The **Safe Motherhood Initiative** was launched in **1987 in Nairobi** to reduce maternal deaths and illness. Safe motherhood means ensuring all women receive the care they need to be safe and healthy throughout pregnancy and childbirth." },
  { type: "h", text: "1 · The pillars of safe motherhood" },
  { type: "steps", items: [
    "**Family planning** — every pregnancy wanted and well spaced",
    "**Antenatal care** — at least 8 contacts (WHO 2016), screening and prevention",
    "**Clean and safe delivery** — skilled birth attendance",
    "**Essential (emergency) obstetric care** — access to treatment of complications",
    "Supported by: post-abortion care, postnatal care, STI/HIV services, and equity for women (education, status)",
  ] },
  { type: "h", text: "2 · Maternal mortality" },
  { type: "list", items: [
    "**Maternal death:** death of a woman while pregnant or within 42 days of the end of pregnancy, from any cause related to or aggravated by the pregnancy, but not from accidental causes",
    "**Maternal mortality ratio (MMR):** maternal deaths per 100,000 live births; Nigeria has one of the highest burdens in the world",
    "Main direct causes: **haemorrhage (PPH)**, hypertensive disorders (eclampsia), sepsis, unsafe abortion, obstructed labour",
    "SDG target 3.1: reduce global MMR to below 70 per 100,000 live births by 2030",
  ] },
  { type: "h", text: "3 · The three delays model" },
  { type: "table", head: ["Delay", "Examples", "Solutions"], rows: [
    ["1 · Deciding to seek care", "Not recognising danger signs, cost, husband's permission, cultural beliefs", "Health education on danger signs, birth preparedness and complication readiness"],
    ["2 · Reaching the facility", "Distance, transport, bad roads, cost", "Emergency transport schemes, community savings, maternity waiting homes"],
    ["3 · Receiving adequate care", "No staff, drugs, blood or theatre; poor skills; delays in the facility", "Trained staff, EmONC equipment and drugs, blood banks, referral systems"],
  ] },
  { type: "h", text: "4 · Emergency obstetric and newborn care (EmONC)" },
  { type: "p", text: "**Basic EmONC** has 7 signal functions: parenteral antibiotics, uterotonics (oxytocin), parenteral anticonvulsants (MgSO₄), manual removal of placenta, removal of retained products (MVA), assisted vaginal delivery (vacuum), and newborn resuscitation. **Comprehensive EmONC** adds caesarean section and blood transfusion." },
  { type: "h", text: "5 · Quality of care and respectful maternity care" },
  { type: "list", items: [
    "Quality care is safe, effective, timely, efficient, equitable and people-centred",
    "Bruce's elements for family planning: choice of methods, information to clients, technical competence, interpersonal relations, follow-up, appropriate range of services",
    "**Respectful maternity care:** dignity, privacy, confidentiality, informed consent, freedom from abuse and discrimination, a companion of choice in labour",
    "Improve quality through audits (maternal death reviews), protocols, supervision and client feedback",
  ] },
  { type: "qa", items: [
    ["Explain the three delays that contribute to maternal death.", "Delay in deciding to seek care; delay in reaching the health facility; delay in receiving adequate care at the facility."],
    ["List the four pillars of safe motherhood.", "Family planning, antenatal care, clean and safe delivery, and essential obstetric care."],
  ] },
]);

export const MID_ABORTION_LESSON = L("abortion-pac", "Abortion and post-abortion care (RH II)",
  "Definition and types of abortion, clinical features, management including MVA and misoprostol, complications of unsafe abortion and the post-abortion care package.", 13, [
  { type: "p", text: "**Abortion** is the termination of pregnancy before the fetus is viable — in Nigeria usually taken as before **28 weeks** (WHO uses 20–22 weeks or 500 g). **Miscarriage** is spontaneous abortion." },
  { type: "h", text: "1 · Types of spontaneous abortion" },
  { type: "table", head: ["Type", "Bleeding/pain", "Cervical os", "Uterus"], rows: [
    ["Threatened", "Slight bleeding, little or no pain", "Closed", "Size = dates; pregnancy may continue"],
    ["Inevitable", "Heavier bleeding, painful contractions", "Open", "Products not yet passed"],
    ["Incomplete", "Heavy bleeding, cramps; some products passed", "Open", "Smaller than dates; products in os"],
    ["Complete", "Bleeding and pain settle", "Closed", "Small, empty"],
    ["Missed", "Little or no bleeding; symptoms of pregnancy go", "Closed", "Smaller than dates; no fetal heart"],
    ["Septic", "Fever, offensive discharge, tenderness", "Variable", "Infection (often after unsafe abortion)"],
  ] },
  { type: "p", text: "**Recurrent (habitual) miscarriage:** 3 or more consecutive miscarriages — causes include chromosomal problems, antiphospholipid syndrome, cervical incompetence (cerclage) and uterine anomalies." },
  { type: "h", text: "2 · Management" },
  { type: "list", items: [
    "Threatened: rest, reassurance, ultrasound; avoid intercourse; follow up",
    "Inevitable/incomplete: IV line, assess bleeding and vital signs, **misoprostol** or **manual vacuum aspiration (MVA)**; oxytocin for bleeding; blood if needed",
    "Septic: resuscitate, broad-spectrum antibiotics, evacuate the uterus; watch for septic shock and peritonitis",
    "Missed: misoprostol or surgical evacuation; check clotting if retained long",
    "Rh-negative women: **anti-D immunoglobulin**",
  ] },
  { type: "warn", text: "**Complications of unsafe abortion:** haemorrhage, sepsis, uterine perforation, bowel injury, tetanus, renal failure, infertility (tubal damage, Asherman syndrome), ectopic pregnancy and death. Unsafe abortion is a leading cause of maternal death in Nigeria." },
  { type: "h", text: "3 · Post-abortion care (PAC) package" },
  { type: "steps", items: [
    "**Emergency treatment** of complications (MVA, misoprostol, resuscitation, antibiotics)",
    "**Family planning counselling and services** — fertility returns within about 2 weeks; most methods can start immediately",
    "**Community and service provider partnerships** — prevention, mobilisation, referral",
    "**Counselling** for emotional and physical health needs",
    "**Links to other reproductive health services** (STI/HIV testing, cervical screening, nutrition)",
  ] },
  { type: "qa", items: [
    ["Differentiate threatened from inevitable abortion.", "Threatened: slight bleeding, little pain, closed os, pregnancy may continue. Inevitable: heavier bleeding, painful contractions, open os, pregnancy cannot continue."],
    ["List the elements of post-abortion care.", "Emergency treatment, family planning counselling and services, community–provider partnership, counselling, and links to other RH services."],
  ] },
]);

export const MID_GROWTH_ADOLESCENT_LESSON = L("growth-development-adolescent", "Growth, development, child survival and the adolescent (RH III)",
  "Stages and milestones of child development, nutrition of the child, child survival strategies (GOBI-FFF), the immunisation schedule and adolescent health.", 15, [
  { type: "p", text: "**Growth** is an increase in size (weight, length, head circumference). **Development** is an increase in skill and function (motor, language, social, cognitive). Both follow predictable patterns: **cephalocaudal** (head to toe) and **proximodistal** (centre to periphery)." },
  { type: "h", text: "1 · Growth facts" },
  { type: "table", head: ["Measure", "Normal pattern"], rows: [
    ["Weight", "About 3 kg at birth; doubles by 5 months, triples by 1 year"],
    ["Length", "About 50 cm at birth; 75 cm at 1 year (increase by half)"],
    ["Head circumference", "About 35 cm at birth; 45–47 cm at 1 year"],
    ["Fontanelles", "Posterior closes by 6–8 weeks; anterior by 12–18 months"],
    ["Teeth", "First tooth about 6 months; 20 milk teeth by 2–2½ years"],
  ] },
  { type: "h", text: "2 · Developmental milestones" },
  { type: "table", head: ["Age", "Milestones"], rows: [
    ["6 weeks", "Social smile"],
    ["3 months", "Holds head steady, follows objects"],
    ["6 months", "Sits with support, rolls over, transfers objects hand to hand, babbles"],
    ["9 months", "Sits without support, crawls, pincer grasp begins, stranger anxiety"],
    ["12 months", "Stands, walks with support or alone, says 1–2 words"],
    ["18 months", "Walks well, 10 or more words, feeds self with spoon"],
    ["2 years", "Runs, 2-word phrases, kicks a ball"],
    ["3 years", "Rides a tricycle, speaks in sentences, knows name and sex"],
  ] },
  { type: "h", text: "3 · Nutrition of the child" },
  { type: "list", items: [
    "**Exclusive breastfeeding for 6 months**, starting within 1 hour of birth; continue to 2 years or beyond",
    "**Complementary feeding from 6 months:** adequate, safe, responsive, with animal foods, fruits and vegetables; enrich pap with groundnut, crayfish, soya",
    "Vitamin A supplementation from 6 months; deworming from 1 year; iron-rich foods",
  ] },
  { type: "h", text: "4 · Child survival strategies — GOBI-FFF" },
  { type: "table", head: ["Letter", "Strategy"], rows: [
    ["G", "Growth monitoring"],
    ["O", "Oral rehydration therapy"],
    ["B", "Breastfeeding"],
    ["I", "Immunisation"],
    ["F", "Family planning"],
    ["F", "Female education"],
    ["F", "Food supplementation"],
  ] },
  { type: "h", text: "5 · Routine immunisation schedule (Nigeria)" },
  { type: "table", head: ["Age", "Vaccines"], rows: [
    ["Birth", "BCG, OPV0, Hepatitis B birth dose"],
    ["6 weeks", "OPV1, Pentavalent 1, PCV1, Rota 1, IPV1"],
    ["10 weeks", "OPV2, Pentavalent 2, PCV2, Rota 2"],
    ["14 weeks", "OPV3, Pentavalent 3, PCV3, IPV2 (and Rota 3 where used)"],
    ["9 months", "Measles 1, Yellow fever, (Men A), Vitamin A"],
    ["15 months", "Measles 2 (MR)"],
    ["9–14 years (girls)", "HPV vaccine"],
  ] },
  { type: "h", text: "6 · The adolescent and youth" },
  { type: "list", items: [
    "WHO: **adolescents 10–19 years**, **youth 15–24 years**, young people 10–24 years",
    "Puberty: girls begin about 8–13 years (breast budding, growth spurt, menarche); boys about 9–14 (testicular enlargement, voice change)",
    "Problems: teenage pregnancy, unsafe abortion, STIs/HIV, substance use, mental health problems, accidents, malnutrition and anaemia",
    "Care: youth-friendly services, life-skills and family life education, HPV vaccination, counselling",
  ] },
  { type: "qa", items: [
    ["State the meaning of GOBI-FFF.", "Growth monitoring, Oral rehydration, Breastfeeding, Immunisation, Family planning, Female education, Food supplementation."],
    ["At what ages does a baby normally sit without support and walk?", "Sits without support at about 6–9 months; walks at about 12 months (range 9–18)."],
  ] },
]);

export const MID_CONGENITAL_NEONATAL_LESSON = L("congenital-neonatal-conditions", "Congenital abnormalities and neonatal conditions (RH IV)",
  "Common congenital abnormalities and their nursing care, and neonatal conditions: jaundice, sepsis, prematurity and low birth weight, hypothermia, hypoglycaemia, birth asphyxia and birth injuries.", 15, [
  { type: "h", text: "1 · Congenital abnormalities" },
  { type: "table", head: ["Condition", "Key points", "Nursing care"], rows: [
    ["Cleft lip and palate", "Feeding difficulty, aspiration, speech problems later", "Feed upright with special teats or cup/spoon; burp often; lip repair about 3 months, palate 9–12 months"],
    ["Spina bifida / myelomeningocele", "Neural tube defect; sac on the back; leg weakness, incontinence, hydrocephalus", "Prone position, cover sac with sterile moist dressing, prevent infection; folic acid before conception prevents it"],
    ["Hydrocephalus", "Large head, bulging fontanelle, 'sunset' eyes", "Measure head circumference daily; care of VP shunt; watch for raised ICP"],
    ["Oesophageal atresia / TOF", "Frothing, drooling, choking and cyanosis with feeds", "Nil by mouth, continuous suction of the upper pouch, prop up, urgent surgery"],
    ["Imperforate anus", "No anal opening; no meconium", "Check anus at birth; nil by mouth; surgery (colostomy)"],
    ["Hirschsprung's disease", "No ganglion cells in bowel; delayed meconium (beyond 48 h), distension", "Rectal washouts; surgery"],
    ["Talipes (club foot)", "Foot turned in and down", "Ponseti casting soon after birth"],
    ["Down syndrome (trisomy 21)", "Flat face, upslanting eyes, single palmar crease, hypotonia; heart defects", "Support family, screen heart and thyroid, developmental stimulation"],
    ["Developmental dysplasia of the hip", "Barlow and Ortolani tests at birth", "Pavlik harness"],
  ] },
  { type: "h", text: "2 · Neonatal jaundice" },
  { type: "list", items: [
    "**Physiological:** appears after 24 hours, peaks day 3–5, gone by about day 10–14 (term)",
    "**Pathological:** appears **within 24 hours**, rises fast, lasts beyond 2 weeks, or conjugated (dark urine, pale stools)",
    "Causes of pathological jaundice: ABO or Rh incompatibility, **G6PD deficiency** (common in Nigeria), sepsis, prematurity",
    "Danger: **kernicterus** (bilirubin encephalopathy) — poor feeding, lethargy, high-pitched cry, arching",
    "Treatment: frequent breastfeeding, **phototherapy** (cover eyes and genitals, turn 2–3 hourly, extra fluids, monitor temperature), exchange transfusion for very high levels",
  ] },
  { type: "h", text: "3 · Other neonatal conditions" },
  { type: "table", head: ["Condition", "Features", "Care"], rows: [
    ["Neonatal sepsis", "Poor feeding, lethargy, temperature instability, fast breathing, convulsions", "Antibiotics (ampicillin + gentamicin), warmth, feeding, cord care"],
    ["Low birth weight / prematurity", "Under 2.5 kg / born before 37 weeks", "Kangaroo mother care, warmth, expressed breast milk, prevent infection and hypoglycaemia"],
    ["Hypothermia", "Temperature below 36.5 °C; cold feet, poor feeding", "Skin-to-skin, warm room, cover head, delay bathing at least 24 hours"],
    ["Hypoglycaemia", "Blood glucose below 2.6 mmol/L; jitteriness, apnoea, fits", "Early and frequent feeds; IV 10% dextrose if severe"],
    ["Birth asphyxia", "Failure to breathe at birth; low APGAR", "Resuscitation (Helping Babies Breathe); later watch for HIE (fits)"],
    ["Ophthalmia neonatorum", "Eye discharge in first 28 days (gonococcal, chlamydial)", "Prevent with tetracycline eye ointment at birth; treat mother and partner"],
    ["Neonatal tetanus", "Unable to suck after day 3, spasms, trismus", "Prevent with maternal Td vaccine and clean cord care"],
  ] },
  { type: "h", text: "4 · Birth injuries" },
  { type: "list", items: [
    "**Caput succedaneum:** soft oedema of the scalp, crosses suture lines, present at birth, resolves in days",
    "**Cephalhaematoma:** bleeding under the periosteum, does **not** cross sutures, appears hours after birth, takes weeks to resolve, may cause jaundice",
    "**Erb's palsy:** upper brachial plexus (C5–C6) injury — arm limp, 'waiter's tip' position (often after shoulder dystocia)",
    "Fractured clavicle, facial nerve palsy",
  ] },
  { type: "qa", items: [
    ["Differentiate caput succedaneum from cephalhaematoma.", "Caput: oedema, present at birth, crosses suture lines, resolves within days. Cephalhaematoma: bleeding under the periosteum, appears after hours, limited by sutures, lasts weeks."],
    ["List four nursing responsibilities for a baby on phototherapy.", "Cover the eyes and genitals, turn 2–3 hourly, monitor temperature and hydration (extra feeds), check bilirubin and skin, keep the baby naked under the light."],
  ] },
]);

export const MID_SICK_CHILD_LESSON = L("sick-child-imnci", "The hospitalised and sick child: IMNCI, HIV and TB (RH IV)",
  "Effects of hospitalisation on children, the IMNCI approach (danger signs, assess–classify–treat), management of common childhood illnesses, HIV and TB in children.", 15, [
  { type: "h", text: "1 · The hospitalised child" },
  { type: "list", items: [
    "**Separation anxiety** (6 months–3 years): protest → despair → detachment",
    "Fear of pain, strange places and procedures; regression (bed-wetting, thumb-sucking)",
    "Nursing care: encourage parents to stay (family-centred care), keep routines, play and toys, explain simply, honest preparation for procedures, pain control",
  ] },
  { type: "h", text: "2 · IMNCI — Integrated Management of Neonatal and Childhood Illness" },
  { type: "p", text: "A WHO/UNICEF approach for children **under 5 years** that combines care of the commonest killers (pneumonia, diarrhoea, malaria, measles, malnutrition, HIV) using **assess → classify (colour coded) → treat → counsel → follow up**." },
  { type: "table", head: ["Colour", "Meaning", "Action"], rows: [
    ["Pink", "Severe classification", "Urgent pre-referral treatment and referral"],
    ["Yellow", "Moderate", "Specific treatment at the clinic, counsel, follow up"],
    ["Green", "Mild", "Home care and advice"],
  ] },
  { type: "warn", text: "**General danger signs (2 months–5 years):** unable to drink or breastfeed, vomits everything, has had convulsions, lethargic or unconscious, convulsing now. Any one sign → urgent referral." },
  { type: "h", text: "3 · Common illnesses" },
  { type: "table", head: ["Illness", "Key assessment", "Treatment"], rows: [
    ["Pneumonia", "Fast breathing: ≥ 60/min under 2 months, ≥ 50 at 2–12 months, ≥ 40 at 1–5 years; chest indrawing", "Oral amoxicillin; severe → refer, injectable antibiotics, oxygen"],
    ["Diarrhoea", "Dehydration: Plan A (none), B (some — ORS 75 ml/kg over 4 h), C (severe — IV fluids)", "ORS and **zinc for 10–14 days**, continue feeding"],
    ["Malaria", "Fever in endemic area; RDT test", "Artemisinin combination therapy (e.g. artemether–lumefantrine); severe → artesunate injection"],
    ["Measles", "Fever, rash, cough, runny nose, red eyes", "Vitamin A, treat complications, nutrition"],
    ["Malnutrition", "MUAC < 11.5 cm or oedema of both feet = severe acute malnutrition", "Ready-to-use therapeutic food (RUTF); complicated → inpatient (F-75, F-100)"],
  ] },
  { type: "h", text: "4 · HIV in children" },
  { type: "list", items: [
    "Most infections are by **mother-to-child transmission** (pregnancy, delivery, breastfeeding)",
    "**PMTCT:** test all pregnant women, lifelong ART for HIV-positive mothers, infant prophylaxis (nevirapine/AZT), safe delivery and breastfeeding with maternal ART",
    "Early infant diagnosis: **DNA PCR at 6 weeks** (antibody tests are unreliable before 18 months because of maternal antibodies)",
    "Features: failure to thrive, recurrent infections, oral thrush, chronic diarrhoea, lymphadenopathy",
    "Care: start ART early, co-trimoxazole prophylaxis, immunisation, nutrition, adherence counselling, disclosure support",
  ] },
  { type: "h", text: "5 · Tuberculosis in children" },
  { type: "list", items: [
    "Suspect in a child with cough over 2 weeks, fever, weight loss/failure to thrive, contact with an adult with TB",
    "Diagnosis is harder: GeneXpert on gastric aspirate/sputum/stool, chest X-ray, Mantoux test, contact history",
    "Treatment: child-friendly fixed-dose combinations — 2 months RHZE, then 4 months RH",
    "Prevention: BCG at birth; TB preventive therapy (isoniazid) for child contacts under 5 without active TB",
  ] },
  { type: "qa", items: [
    ["List the general danger signs in IMNCI.", "Unable to drink or breastfeed, vomits everything, convulsions (now or during this illness), lethargic or unconscious."],
    ["Why is DNA PCR used to diagnose HIV in infants under 18 months?", "Maternal HIV antibodies cross the placenta and can persist up to 18 months, so antibody tests may be falsely positive."],
  ] },
]);

export const MID_RH_MODULE = {
  id: "mid-reproductive-health", featured: true, title: "Reproductive Health Explained", icon: "🌸",
  description: "Human sexuality, gynaecological investigations and conditions, infertility, harmful practices and gender-based violence, safe motherhood, abortion and post-abortion care, child growth and development, congenital and neonatal conditions, and the sick child (IMNCI) — Reproductive Health I–IV explained.",
  lessons: [MID_GYN_CONDITIONS_LESSON, MID_SAFE_MOTHERHOOD_LESSON, MID_ABORTION_LESSON, MID_INFERTILITY_LESSON, MID_GYN_INVESTIGATIONS_LESSON,
    MID_SEXUALITY_LESSON, MID_HARMFUL_PRACTICES_LESSON, MID_GROWTH_ADOLESCENT_LESSON, MID_CONGENITAL_NEONATAL_LESSON, MID_SICK_CHILD_LESSON],
};
