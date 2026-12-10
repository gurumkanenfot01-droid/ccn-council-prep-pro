-- Midwifery: Reproductive Health I–IV practice questions (sexuality, gynaecology, infertility, FGM/GBV, safe motherhood, abortion/PAC, newborn conditions, child health & IMNCI)
-- (73 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. Added to both the General Nursing & Midwifery app (gen) and the Midwifery app (mid).
--   Midwifery · Care of the Newborn: 12
--   Midwifery · Child Health & Adolescent: 16
--   Midwifery · Complications of Pregnancy: 9
--   Midwifery · Family Planning & Reproductive Health: 29
--   Midwifery · Professional Practice: 7
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Midwifery · Family Planning & Reproductive Health', 'According to WHO, sexual health is best described as', '["A state of physical, emotional, mental and social well-being related to sexuality, not merely the absence of disease", "The absence of sexually transmitted infections only", "Sexual activity after marriage only", "The ability to have many children"]'::jsonb, 0, '✔ A state of physical, emotional, mental and social well-being related to sexuality, not merely the absence of disease: It requires a respectful approach and the possibility of safe sexual experiences free of coercion, discrimination and violence.

Why the other options are wrong:
✘ The absence of sexually transmitted infections only: Too narrow.
✘ The ability to have many children: Not the definition.
✘ Sexual activity after marriage only: Not the definition.'),
('Midwifery · Family Planning & Reproductive Health', 'Which feature is ESSENTIAL for youth-friendly reproductive health services?', '["Confidentiality and a non-judgemental attitude", "Requiring parents'' presence at every visit", "Opening only during school hours", "Lecturing young people about morals"]'::jsonb, 0, '✔ Confidentiality and a non-judgemental attitude: Young people avoid services where they fear being judged or reported. Services should also be affordable and open at convenient times.

Why the other options are wrong:
✘ Requiring parents'' presence at every visit: Deters young people.
✘ Opening only during school hours: Inconvenient for students.
✘ Lecturing young people about morals: Judgemental attitudes drive youth away.'),
('Midwifery · Family Planning & Reproductive Health', 'Involuntary spasm of the vaginal muscles that makes intercourse painful or impossible is', '["Dysmenorrhoea", "Vaginismus", "Vaginitis", "Menorrhagia"]'::jsonb, 1, '✔ Vaginismus: Dyspareunia is the general term for painful intercourse.

Why the other options are wrong:
✘ Dysmenorrhoea: Painful menstruation.
✘ Menorrhagia: Heavy menstrual bleeding.
✘ Vaginitis: Inflammation of the vagina.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman has not menstruated for 4 months after previously regular cycles. The FIRST condition to exclude is', '["Uterine fibroids", "Pregnancy", "Ovarian cancer", "Menopause in all women"]'::jsonb, 1, '✔ Pregnancy: Pregnancy is the commonest cause of secondary amenorrhoea; do a pregnancy test first.

Why the other options are wrong:
✘ Menopause in all women: Depends on age; exclude pregnancy first.
✘ Ovarian cancer: Rare as a cause.
✘ Uterine fibroids: Fibroids usually cause heavy bleeding, not amenorrhoea.'),
('Midwifery · Family Planning & Reproductive Health', 'Bleeding between menstrual periods is called', '["Amenorrhoea", "Oligomenorrhoea", "Metrorrhagia", "Menorrhagia"]'::jsonb, 2, '✔ Metrorrhagia: Menorrhagia is heavy or prolonged periods; oligomenorrhoea is infrequent periods.

Why the other options are wrong:
✘ Menorrhagia: Heavy menstrual bleeding.
✘ Oligomenorrhoea: Infrequent periods.
✘ Amenorrhoea: Absence of periods.'),
('Midwifery · Family Planning & Reproductive Health', 'Any vaginal bleeding more than 12 months after the menopause must be investigated mainly to exclude', '["Ectopic pregnancy", "Endometrial (uterine) cancer", "Dysmenorrhoea", "Normal menstruation"]'::jsonb, 1, '✔ Endometrial (uterine) cancer: Postmenopausal bleeding is a warning sign; ultrasound and endometrial biopsy are done.

Why the other options are wrong:
✘ Normal menstruation: Menses have stopped.
✘ Ectopic pregnancy: Not after menopause.
✘ Dysmenorrhoea: Painful periods.'),
('Midwifery · Family Planning & Reproductive Health', 'A major long-term complication of pelvic inflammatory disease is', '["Hypertension", "Infertility and ectopic pregnancy from damaged fallopian tubes", "Cataract", "Diabetes"]'::jsonb, 1, '✔ Infertility and ectopic pregnancy from damaged fallopian tubes: Prompt antibiotic treatment of the woman and her partner, and safe-sex education, help prevent it.

Why the other options are wrong:
✘ Hypertension: Not related.
✘ Cataract: Not related.
✘ Diabetes: Not related.'),
('Midwifery · Family Planning & Reproductive Health', 'The most common type of uterine fibroid is', '["Intramural (within the muscle wall)", "Submucous", "Cervical", "Subserous"]'::jsonb, 0, '✔ Intramural (within the muscle wall): Submucous fibroids, under the lining, cause the most bleeding; subserous fibroids grow outwards.

Why the other options are wrong:
✘ Submucous: Fewer but cause heavy bleeding.
✘ Subserous: Under the outer surface.
✘ Cervical: Uncommon.'),
('Midwifery · Family Planning & Reproductive Health', 'During pregnancy, a woman with a known fibroid develops severe localised abdominal pain, fever and tenderness over the mass. The likely cause is', '["Red degeneration of the fibroid", "Cervical cancer", "Normal labour", "Vesicovaginal fistula"]'::jsonb, 0, '✔ Red degeneration of the fibroid: The fibroid outgrows its blood supply; treat with rest and analgesia. It usually settles.

Why the other options are wrong:
✘ Normal labour: Labour pains are not localised over a mass.
✘ Cervical cancer: Does not present this way.
✘ Vesicovaginal fistula: Causes urine leakage.'),
('Midwifery · Family Planning & Reproductive Health', 'Sudden severe one-sided lower abdominal pain with vomiting in a woman with a known ovarian cyst suggests', '["Dysmenorrhoea", "Normal ovulation", "Torsion of the ovarian cyst", "Uterine prolapse"]'::jsonb, 2, '✔ Torsion of the ovarian cyst: It is a surgical emergency, as the ovary can lose its blood supply.

Why the other options are wrong:
✘ Normal ovulation: Ovulation pain is mild.
✘ Uterine prolapse: Causes a dragging feeling.
✘ Dysmenorrhoea: Pain with menstruation.'),
('Midwifery · Family Planning & Reproductive Health', 'The most common cause of vesicovaginal fistula (VVF) in Nigeria is', '["Use of family planning", "Prolonged obstructed labour causing pressure necrosis of the bladder and vagina", "Urinary tract infection", "Cervical cancer only"]'::jsonb, 1, '✔ Prolonged obstructed labour causing pressure necrosis of the bladder and vagina: Prevention: skilled birth attendance, partograph use, timely caesarean section, and delaying marriage and first pregnancy.

Why the other options are wrong:
✘ Cervical cancer only: A less common cause.
✘ Use of family planning: Not a cause.
✘ Urinary tract infection: Not a cause.'),
('Midwifery · Family Planning & Reproductive Health', 'Kegel (pelvic floor) exercises are taught mainly to', '["Increase breast milk", "Induce labour", "Treat fibroids", "Strengthen the pelvic floor muscles to prevent or improve prolapse and stress incontinence"]'::jsonb, 3, '✔ Strengthen the pelvic floor muscles to prevent or improve prolapse and stress incontinence: They are taught antenatally and after delivery.

Why the other options are wrong:
✘ Induce labour: Not their purpose.
✘ Increase breast milk: Not their purpose.
✘ Treat fibroids: Not their purpose.'),
('Midwifery · Family Planning & Reproductive Health', 'The main cause of cervical cancer is persistent infection with', '["Herpes simplex virus", "Trichomonas vaginalis", "High-risk human papillomavirus (HPV types 16 and 18)", "Candida albicans"]'::jsonb, 2, '✔ High-risk human papillomavirus (HPV types 16 and 18): HPV vaccination of girls aged 9–14 and regular screening prevent most cervical cancers.

Why the other options are wrong:
✘ Herpes simplex virus: Causes genital ulcers.
✘ Candida albicans: Causes thrush.
✘ Trichomonas vaginalis: Causes vaginitis.'),
('Midwifery · Family Planning & Reproductive Health', 'A classic symptom of early cervical cancer is', '["Excess hair growth", "Painful urination only", "Bleeding after sexual intercourse (post-coital bleeding)", "Severe headache"]'::jsonb, 2, '✔ Bleeding after sexual intercourse (post-coital bleeding): Others are intermenstrual or postmenopausal bleeding and offensive discharge. Early disease is often silent, so screening is vital.

Why the other options are wrong:
✘ Severe headache: Not typical.
✘ Painful urination only: Not typical.
✘ Excess hair growth: Linked to PCOS.'),
('Midwifery · Family Planning & Reproductive Health', 'VIA in cervical cancer screening means', '["Visual inspection of the cervix with acetic acid, where abnormal areas turn white", "Viral load of HIV assessment", "Virus identification by antibody", "Vaginal infection assessment"]'::jsonb, 0, '✔ Visual inspection of the cervix with acetic acid, where abnormal areas turn white: It is cheap and allows "screen and treat" with cryotherapy or thermal ablation at the same visit.

Why the other options are wrong:
✘ Vaginal infection assessment: Incorrect.
✘ Virus identification by antibody: Incorrect.
✘ Viral load of HIV assessment: Incorrect.'),
('Midwifery · Family Planning & Reproductive Health', 'Which sign suggests breast cancer?', '["Milk secretion during breastfeeding", "Peau d''orange (orange-peel) skin, a painless hard lump and nipple retraction", "Soft mobile lump in a young woman only", "Bilateral tender breasts before menstruation"]'::jsonb, 1, '✔ Peau d''orange (orange-peel) skin, a painless hard lump and nipple retraction: Teach breast self-awareness and refer any lump early.

Why the other options are wrong:
✘ Bilateral tender breasts before menstruation: Normal cyclical change.
✘ Milk secretion during breastfeeding: Normal.
✘ Soft mobile lump in a young woman only: Often a fibroadenoma (benign), though it still needs assessment.'),
('Midwifery · Family Planning & Reproductive Health', 'Before a Pap smear, the woman is advised to', '["Avoid intercourse, douching and vaginal creams for about 48 hours and book outside menstruation", "Have a full meal", "Come during menstruation for best results", "Fill her bladder completely"]'::jsonb, 0, '✔ Avoid intercourse, douching and vaginal creams for about 48 hours and book outside menstruation: These can obscure the cells and give an unsatisfactory smear.

Why the other options are wrong:
✘ Have a full meal: Not relevant.
✘ Fill her bladder completely: Not needed (that is for pelvic ultrasound).
✘ Come during menstruation for best results: Blood obscures the cells.'),
('Midwifery · Family Planning & Reproductive Health', 'Hysterosalpingography (HSG) is best done', '["At any time without regard to the cycle", "In the first half of the cycle after menstruation stops and before ovulation (about days 7–10)", "Just before the next period", "During menstruation"]'::jsonb, 1, '✔ In the first half of the cycle after menstruation stops and before ovulation (about days 7–10): This avoids exposing an early pregnancy and gives a clear view.

Why the other options are wrong:
✘ During menstruation: Risk of spreading endometrium and poor view.
✘ Just before the next period: A pregnancy may already be present.
✘ At any time without regard to the cycle: Timing matters.'),
('Midwifery · Family Planning & Reproductive Health', 'After an abdominal hysterectomy, an important nursing observation is', '["Fetal heart rate", "Urine output and catheter drainage, because the bladder and ureters lie close to the uterus", "Breast milk production", "Visual acuity"]'::jsonb, 1, '✔ Urine output and catheter drainage, because the bladder and ureters lie close to the uterus: Also watch for bleeding, ileus, DVT and emotional reactions to loss of fertility.

Why the other options are wrong:
✘ Breast milk production: Not relevant.
✘ Fetal heart rate: Not relevant.
✘ Visual acuity: Not relevant.'),
('Midwifery · Family Planning & Reproductive Health', 'Infertility is defined as failure to conceive after', '["12 months of regular unprotected intercourse (6 months if the woman is over 35)", "5 years of marriage", "One failed IVF cycle", "1 month of trying"]'::jsonb, 0, '✔ 12 months of regular unprotected intercourse (6 months if the woman is over 35): Primary infertility means never having conceived; secondary means infertility after a previous pregnancy.

Why the other options are wrong:
✘ 1 month of trying: Too short.
✘ 5 years of marriage: Too long.
✘ One failed IVF cycle: Not the definition.'),
('Midwifery · Family Planning & Reproductive Health', 'The first and simplest investigation for an infertile couple is often', '["Hysterectomy", "Semen analysis of the male partner", "IVF", "Laparoscopy for the woman"]'::jsonb, 1, '✔ Semen analysis of the male partner: Male factors contribute to about 40% of infertility; it is quick, cheap and avoids blaming the woman alone.

Why the other options are wrong:
✘ Laparoscopy for the woman: Invasive; done later.
✘ IVF: A treatment, not an investigation.
✘ Hysterectomy: Not an investigation.'),
('Midwifery · Family Planning & Reproductive Health', 'A semen sample for analysis should be', '["Collected after 2–5 days'' abstinence into a sterile container and delivered to the laboratory within 1 hour at body temperature", "Collected after 2 weeks'' abstinence", "Mixed with saline before delivery", "Collected in a condom and refrigerated overnight"]'::jsonb, 0, '✔ Collected after 2–5 days'' abstinence into a sterile container and delivered to the laboratory within 1 hour at body temperature: Condoms (which may contain spermicide) are not used for collection.

Why the other options are wrong:
✘ Collected in a condom and refrigerated overnight: Damages the sperm.
✘ Collected after 2 weeks'' abstinence: Too long; quality changes.
✘ Mixed with saline before delivery: Not appropriate.'),
('Midwifery · Family Planning & Reproductive Health', 'The drug commonly used to induce ovulation in anovulatory infertility is', '["Misoprostol", "Oxytocin", "Clomiphene citrate (or letrozole)", "Methyldopa"]'::jsonb, 2, '✔ Clomiphene citrate (or letrozole): It stimulates the release of FSH and LH. Monitor for multiple pregnancy and ovarian hyperstimulation.

Why the other options are wrong:
✘ Oxytocin: Causes uterine contractions.
✘ Misoprostol: Used for abortion and PPH.
✘ Methyldopa: An antihypertensive.'),
('Midwifery · Family Planning & Reproductive Health', 'The most common cause of female infertility in Nigeria is', '["Tubal blockage from pelvic infection (STIs, post-abortion and postpartum sepsis)", "High blood pressure", "Breastfeeding", "Too much exercise"]'::jsonb, 0, '✔ Tubal blockage from pelvic infection (STIs, post-abortion and postpartum sepsis): Prevention includes safe sex, early STI treatment, safe abortion care and clean delivery.

Why the other options are wrong:
✘ Too much exercise: Rarely a cause.
✘ High blood pressure: Not a common cause.
✘ Breastfeeding: Delays ovulation temporarily only.'),
('Midwifery · Family Planning & Reproductive Health', 'WHO Type III female genital mutilation (infibulation) involves', '["Removal of the clitoris and labia minora only", "Narrowing the vaginal opening by cutting and joining the labia", "Pricking of the clitoris only", "Removal of the clitoral hood only"]'::jsonb, 1, '✔ Narrowing the vaginal opening by cutting and joining the labia: It is the most severe type and causes obstructed menstruation, urinary problems and severe obstetric complications.

Why the other options are wrong:
✘ Pricking of the clitoris only: That is Type IV.
✘ Removal of the clitoral hood only: That is Type I.
✘ Removal of the clitoris and labia minora only: That is Type II.'),
('Midwifery · Family Planning & Reproductive Health', 'Which law prohibits female genital mutilation in Nigeria?', '["The Land Use Act", "The Nursing and Midwifery Act", "The Violence Against Persons (Prohibition) Act 2015", "The NAFDAC Act"]'::jsonb, 2, '✔ The Violence Against Persons (Prohibition) Act 2015: The Child Rights Act 2003 sets 18 as the minimum age of marriage.

Why the other options are wrong:
✘ The Nursing and Midwifery Act: Regulates nursing and midwifery practice.
✘ The NAFDAC Act: Regulates food and drugs.
✘ The Land Use Act: Not related.'),
('Midwifery · Family Planning & Reproductive Health', 'An obstetric complication of female genital mutilation is', '["Twin pregnancy", "Gestational diabetes", "Placenta praevia", "Obstructed labour with perineal tears and risk of VVF"]'::jsonb, 3, '✔ Obstructed labour with perineal tears and risk of VVF: Scar tissue does not stretch; defibulation or episiotomy may be needed.

Why the other options are wrong:
✘ Twin pregnancy: Not related.
✘ Placenta praevia: Not related.
✘ Gestational diabetes: Not related.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman reports rape 24 hours ago. In addition to examination and counselling, she should be offered', '["Advice to bathe and forget the incident", "An HIV test only, without other treatment", "Emergency contraception, HIV post-exposure prophylaxis, STI prophylaxis and hepatitis B vaccination", "Only a pain killer and discharge"]'::jsonb, 2, '✔ Emergency contraception, HIV post-exposure prophylaxis, STI prophylaxis and hepatitis B vaccination: These work best when started as early as possible (PEP within 72 hours). Document carefully and refer for legal and social support.

Why the other options are wrong:
✘ Only a pain killer and discharge: Inadequate care.
✘ An HIV test only, without other treatment: Prevention is needed.
✘ Advice to bathe and forget the incident: Does not meet her needs.'),
('Midwifery · Family Planning & Reproductive Health', 'Winning the support of policy makers and traditional or religious leaders for reproductive health programmes is called', '["Counselling", "Surveillance", "Advocacy", "Triage"]'::jsonb, 2, '✔ Advocacy: Community mobilisation involves community members themselves; IEC provides information and education.

Why the other options are wrong:
✘ Counselling: One-to-one help for a client.
✘ Surveillance: Collecting disease data.
✘ Triage: Sorting patients by urgency.'),
('Midwifery · Professional Practice', 'The Safe Motherhood Initiative was launched in', '["1994 in Cairo", "1978 in Alma-Ata", "1987 in Nairobi, Kenya", "2015 in New York"]'::jsonb, 2, '✔ 1987 in Nairobi, Kenya: It aimed to reduce maternal deaths and illness worldwide.

Why the other options are wrong:
✘ 1978 in Alma-Ata: That was the PHC conference.
✘ 1994 in Cairo: That was the International Conference on Population and Development.
✘ 2015 in New York: The SDGs were adopted then.'),
('Midwifery · Professional Practice', 'The four pillars of safe motherhood are', '["Immunisation, nutrition, sanitation and water", "Surgery, drugs, blood and theatre", "Family planning, antenatal care, clean and safe delivery, and essential obstetric care", "Breastfeeding, ORS, growth monitoring and immunisation"]'::jsonb, 2, '✔ Family planning, antenatal care, clean and safe delivery, and essential obstetric care: They are supported by equity for women, post-abortion care and postnatal care.

Why the other options are wrong:
✘ Immunisation, nutrition, sanitation and water: Elements of PHC.
✘ Surgery, drugs, blood and theatre: Too narrow.
✘ Breastfeeding, ORS, growth monitoring and immunisation: GOBI child survival strategies.'),
('Midwifery · Professional Practice', 'A woman with eclampsia dies at home because the family waited for her husband''s permission before going to hospital. This is an example of', '["No delay", "The second delay", "The first delay — delay in deciding to seek care", "The third delay"]'::jsonb, 2, '✔ The first delay — delay in deciding to seek care: The second delay is reaching the facility; the third is receiving adequate care at the facility.

Why the other options are wrong:
✘ The second delay: Reaching the facility.
✘ The third delay: Receiving care at the facility.
✘ No delay: There was a delay in deciding.'),
('Midwifery · Professional Practice', 'A maternal death is defined as death of a woman while pregnant or within', '["1 year of delivery from any cause", "7 days of delivery only", "42 days of the end of pregnancy, from causes related to or aggravated by the pregnancy, but not from accidental causes", "The first trimester only"]'::jsonb, 2, '✔ 42 days of the end of pregnancy, from causes related to or aggravated by the pregnancy, but not from accidental causes: Late maternal deaths occur from 42 days to 1 year.

Why the other options are wrong:
✘ 7 days of delivery only: Too short.
✘ 1 year of delivery from any cause: That would include late and accidental deaths.
✘ The first trimester only: Too narrow.'),
('Midwifery · Professional Practice', 'The leading direct cause of maternal death in Nigeria is', '["Obstetric haemorrhage, especially postpartum haemorrhage", "Twin pregnancy", "Malaria in pregnancy only", "Road traffic accidents"]'::jsonb, 0, '✔ Obstetric haemorrhage, especially postpartum haemorrhage: Others include hypertensive disorders, sepsis, unsafe abortion and obstructed labour.

Why the other options are wrong:
✘ Malaria in pregnancy only: An indirect cause.
✘ Road traffic accidents: Excluded from maternal deaths.
✘ Twin pregnancy: A risk factor, not a cause of death.'),
('Midwifery · Professional Practice', 'Which function distinguishes comprehensive EmONC from basic EmONC?', '["Giving parenteral oxytocin", "Caesarean section and blood transfusion", "Newborn resuscitation", "Manual removal of the placenta"]'::jsonb, 1, '✔ Caesarean section and blood transfusion: Basic EmONC includes parenteral antibiotics, oxytocics and anticonvulsants, manual removal of placenta, removal of retained products, assisted vaginal delivery and newborn resuscitation.

Why the other options are wrong:
✘ Giving parenteral oxytocin: A basic function.
✘ Newborn resuscitation: A basic function.
✘ Manual removal of the placenta: A basic function.'),
('Midwifery · Professional Practice', 'Respectful maternity care includes', '["Performing procedures without explanation", "Shouting at women to push harder", "Detaining women who cannot pay", "Dignity, privacy, informed consent, freedom from abuse and allowing a companion of choice in labour"]'::jsonb, 3, '✔ Dignity, privacy, informed consent, freedom from abuse and allowing a companion of choice in labour: Disrespect and abuse discourage women from facility delivery.

Why the other options are wrong:
✘ Shouting at women to push harder: Abusive.
✘ Detaining women who cannot pay: A violation of rights.
✘ Performing procedures without explanation: Violates informed consent.'),
('Midwifery · Complications of Pregnancy', 'A woman at 10 weeks has slight vaginal bleeding, mild cramping and a closed cervical os. The uterus is the size of the dates. This is', '["Missed abortion", "Inevitable abortion", "Complete abortion", "Threatened abortion"]'::jsonb, 3, '✔ Threatened abortion: The pregnancy may continue; advise rest, scan and follow-up.

Why the other options are wrong:
✘ Inevitable abortion: The os is open.
✘ Complete abortion: The uterus would be small and empty.
✘ Missed abortion: Symptoms of pregnancy fade and the uterus is smaller than dates.'),
('Midwifery · Complications of Pregnancy', 'Heavy bleeding with painful contractions and an OPEN cervical os, with no products yet passed, indicates', '["Missed abortion", "Threatened abortion", "Complete abortion", "Inevitable abortion"]'::jsonb, 3, '✔ Inevitable abortion: The pregnancy cannot continue; evacuate the uterus (misoprostol or MVA).

Why the other options are wrong:
✘ Threatened abortion: The os is closed.
✘ Complete abortion: All products have passed and the os closes.
✘ Missed abortion: Little bleeding; the os is closed.'),
('Midwifery · Complications of Pregnancy', 'A fetus that has died in the uterus but has been retained, with a closed os and fading pregnancy symptoms, is', '["Missed abortion", "Threatened abortion", "Septic abortion", "Incomplete abortion"]'::jsonb, 0, '✔ Missed abortion: Ultrasound shows no fetal heart; check clotting if retained for weeks.

Why the other options are wrong:
✘ Threatened abortion: The fetus is alive.
✘ Septic abortion: Infection is present.
✘ Incomplete abortion: Products are partly passed.'),
('Midwifery · Complications of Pregnancy', 'Recurrent (habitual) miscarriage is defined as', '["One miscarriage", "Any induced abortion", "Three or more consecutive spontaneous miscarriages", "Two abortions years apart"]'::jsonb, 2, '✔ Three or more consecutive spontaneous miscarriages: Causes include chromosomal problems, antiphospholipid syndrome, cervical incompetence and uterine anomalies.

Why the other options are wrong:
✘ One miscarriage: Not recurrent.
✘ Two abortions years apart: Not the definition.
✘ Any induced abortion: Not the definition.'),
('Midwifery · Complications of Pregnancy', 'The recommended method for emptying the uterus in incomplete abortion in the first trimester is', '["Hysterectomy", "Waiting without treatment while bleeding is heavy", "Manual vacuum aspiration (MVA) or misoprostol", "Sharp curettage under general anaesthesia as first choice"]'::jsonb, 2, '✔ Manual vacuum aspiration (MVA) or misoprostol: MVA is safer than sharp curettage and can be done under local anaesthesia.

Why the other options are wrong:
✘ Sharp curettage under general anaesthesia as first choice: Higher risk of perforation and bleeding.
✘ Waiting without treatment while bleeding is heavy: Dangerous.
✘ Hysterectomy: Not appropriate.'),
('Midwifery · Complications of Pregnancy', 'A Rhesus-negative woman who has a miscarriage should receive', '["Vitamin K", "Iron injection only", "Anti-D immunoglobulin", "Oxytocin only"]'::jsonb, 2, '✔ Anti-D immunoglobulin: It prevents Rh sensitisation that could cause haemolytic disease in a future baby.

Why the other options are wrong:
✘ Oxytocin only: Does not prevent sensitisation.
✘ Vitamin K: For the newborn.
✘ Iron injection only: Does not prevent sensitisation.'),
('Midwifery · Complications of Pregnancy', 'Fever, offensive vaginal discharge, lower abdominal tenderness and tachycardia after an abortion performed by an untrained person suggest', '["Threatened abortion", "Ectopic pregnancy", "Septic abortion", "Normal recovery"]'::jsonb, 2, '✔ Septic abortion: Resuscitate, start broad-spectrum antibiotics and evacuate the uterus; watch for septic shock.

Why the other options are wrong:
✘ Threatened abortion: No infection.
✘ Normal recovery: Not normal.
✘ Ectopic pregnancy: Different presentation.'),
('Midwifery · Complications of Pregnancy', 'Which is NOT one of the elements of post-abortion care (PAC)?', '["Links to other reproductive health services", "Emergency treatment of complications", "Family planning counselling and services", "Reporting every woman to the police"]'::jsonb, 3, '✔ Reporting every woman to the police: PAC elements are emergency treatment, family planning counselling and services, community–provider partnership, counselling, and links to other RH services.

Why the other options are wrong:
✘ Emergency treatment of complications: A PAC element.
✘ Family planning counselling and services: A PAC element.
✘ Links to other reproductive health services: A PAC element.'),
('Midwifery · Complications of Pregnancy', 'After an abortion, fertility can return within about', '["1 year", "Never", "6 months", "2 weeks, so contraception should be offered immediately"]'::jsonb, 3, '✔ 2 weeks, so contraception should be offered immediately: Most methods, including implants and injectables, can be started at once.

Why the other options are wrong:
✘ 6 months: Far too late.
✘ 1 year: Far too late.
✘ Never: Fertility returns.'),
('Midwifery · Care of the Newborn', 'The most important nursing care for a baby with cleft lip and palate before surgery is', '["Keeping the baby nil by mouth until surgery", "Lying the baby flat to feed", "Giving only water", "Safe feeding — upright position, special teat or cup/spoon, frequent burping — to prevent aspiration and promote weight gain"]'::jsonb, 3, '✔ Safe feeding — upright position, special teat or cup/spoon, frequent burping — to prevent aspiration and promote weight gain: Lip repair is usually done at about 3 months, palate at 9–12 months.

Why the other options are wrong:
✘ Keeping the baby nil by mouth until surgery: The baby needs nutrition.
✘ Lying the baby flat to feed: Increases aspiration.
✘ Giving only water: Inadequate nutrition.'),
('Midwifery · Care of the Newborn', 'A newborn with a myelomeningocele should be nursed', '["Prone or on the side, with the sac covered by a sterile moist non-adherent dressing", "With the sac left uncovered and dry", "Supine with pressure on the sac", "Sitting upright"]'::jsonb, 0, '✔ Prone or on the side, with the sac covered by a sterile moist non-adherent dressing: This protects the sac from rupture and infection before surgery.

Why the other options are wrong:
✘ Supine with pressure on the sac: Damages the sac.
✘ With the sac left uncovered and dry: Risk of infection and rupture.
✘ Sitting upright: Puts pressure on the sac.'),
('Midwifery · Care of the Newborn', 'Neural tube defects such as spina bifida are largely prevented by', '["Folic acid supplements before conception and in early pregnancy", "Vitamin C after delivery", "Calcium supplements", "Iron in the third trimester only"]'::jsonb, 0, '✔ Folic acid supplements before conception and in early pregnancy: 0.4 mg daily (higher dose if a previous child was affected).

Why the other options are wrong:
✘ Vitamin C after delivery: Not preventive.
✘ Iron in the third trimester only: Too late for neural tube closure.
✘ Calcium supplements: Not preventive.'),
('Midwifery · Care of the Newborn', 'A newborn froths at the mouth, drools excessively and coughs and turns blue with the first feed. The nurse suspects', '["Oesophageal atresia (often with tracheo-oesophageal fistula)", "Hirschsprung''s disease", "Normal mucus", "Pyloric stenosis"]'::jsonb, 0, '✔ Oesophageal atresia (often with tracheo-oesophageal fistula): Keep nil by mouth, suction the upper pouch continuously, nurse propped up and refer urgently.

Why the other options are wrong:
✘ Pyloric stenosis: Presents at 3–6 weeks with projectile vomiting.
✘ Normal mucus: The pattern with feeding is abnormal.
✘ Hirschsprung''s disease: Presents with delayed meconium.'),
('Midwifery · Care of the Newborn', 'Failure to pass meconium within 48 hours with abdominal distension suggests', '["Cleft palate", "Normal transition", "Hirschsprung''s disease (or another bowel obstruction such as imperforate anus)", "Neonatal jaundice"]'::jsonb, 2, '✔ Hirschsprung''s disease (or another bowel obstruction such as imperforate anus): Always check that the anus is present at the newborn examination.

Why the other options are wrong:
✘ Normal transition: Most babies pass meconium within 24–48 hours.
✘ Neonatal jaundice: Different problem.
✘ Cleft palate: Different problem.'),
('Midwifery · Care of the Newborn', 'Neonatal jaundice is considered pathological when it', '["Occurs in a breastfed baby", "Is mild and only on the face on day 4", "Appears within the first 24 hours of life", "Appears on day 3 and fades by day 10 in a term baby"]'::jsonb, 2, '✔ Appears within the first 24 hours of life: Physiological jaundice appears after 24 hours and fades by about 2 weeks.

Why the other options are wrong:
✘ Appears on day 3 and fades by day 10 in a term baby: Typical physiological jaundice.
✘ Is mild and only on the face on day 4: Usually physiological.
✘ Occurs in a breastfed baby: Breastfeeding itself is not pathological.'),
('Midwifery · Care of the Newborn', 'A common cause of severe neonatal jaundice in Nigeria is', '["Normal saline infusion", "Vitamin K injection at birth", "Too much breast milk", "G6PD deficiency (with exposure to triggers such as naphthalene/camphor)"]'::jsonb, 3, '✔ G6PD deficiency (with exposure to triggers such as naphthalene/camphor): ABO and Rh incompatibility, sepsis and prematurity are other causes.

Why the other options are wrong:
✘ Too much breast milk: Not a cause of severe jaundice.
✘ Normal saline infusion: Not a cause.
✘ Vitamin K injection at birth: Not a usual cause.'),
('Midwifery · Care of the Newborn', 'During phototherapy, the nurse should', '["Stop breastfeeding", "Dress the baby fully to keep warm", "Cover the baby''s eyes and genitals, turn the baby regularly, keep the baby naked under the light and give extra feeds", "Keep the eyes uncovered to watch for jaundice"]'::jsonb, 2, '✔ Cover the baby''s eyes and genitals, turn the baby regularly, keep the baby naked under the light and give extra feeds: Monitor temperature, hydration and bilirubin levels.

Why the other options are wrong:
✘ Dress the baby fully to keep warm: Clothes block the light.
✘ Stop breastfeeding: Feeding helps clear bilirubin.
✘ Keep the eyes uncovered to watch for jaundice: The eyes must be protected.'),
('Midwifery · Care of the Newborn', 'Kernicterus in a newborn is', '["Brain damage from very high unconjugated bilirubin", "A type of skin rash", "Normal jaundice", "A congenital heart defect"]'::jsonb, 0, '✔ Brain damage from very high unconjugated bilirubin: Signs include poor feeding, lethargy, high-pitched cry and arching; it causes cerebral palsy and deafness.

Why the other options are wrong:
✘ A type of skin rash: Not the meaning.
✘ A congenital heart defect: Not the meaning.
✘ Normal jaundice: It is a serious complication.'),
('Midwifery · Care of the Newborn', 'A swelling on a newborn''s scalp that is limited by suture lines, appears a few hours after birth and takes weeks to resolve is', '["Caput succedaneum", "Hydrocephalus", "Cephalhaematoma", "Moulding"]'::jsonb, 2, '✔ Cephalhaematoma: Caput succedaneum is present at birth, crosses suture lines and resolves in days.

Why the other options are wrong:
✘ Caput succedaneum: Crosses sutures, present at birth.
✘ Hydrocephalus: Enlarged head from CSF.
✘ Moulding: Overlapping of skull bones.'),
('Midwifery · Care of the Newborn', 'After a difficult delivery with shoulder dystocia, the baby''s arm hangs limp and is turned inward in a "waiter''s tip" position. This is', '["Talipes", "Erb''s palsy (upper brachial plexus injury, C5–C6)", "Facial palsy", "Fractured femur"]'::jsonb, 1, '✔ Erb''s palsy (upper brachial plexus injury, C5–C6): Most recover with gentle physiotherapy; refer for follow-up.

Why the other options are wrong:
✘ Fractured femur: Affects the leg.
✘ Facial palsy: Affects the face.
✘ Talipes: Affects the foot.'),
('Midwifery · Care of the Newborn', 'The recommended way to keep a stable low-birth-weight baby warm and promote breastfeeding is', '["Kangaroo mother care (continuous skin-to-skin contact)", "Feeding only water", "Placing the baby alone in a cold room", "Bathing the baby immediately after birth"]'::jsonb, 0, '✔ Kangaroo mother care (continuous skin-to-skin contact): It reduces hypothermia, infection and death in small babies.

Why the other options are wrong:
✘ Placing the baby alone in a cold room: Causes hypothermia.
✘ Bathing the baby immediately after birth: Causes heat loss.
✘ Feeding only water: Inadequate nutrition.'),
('Midwifery · Child Health & Adolescent', 'A healthy baby normally doubles the birth weight by about', '["2 years", "3 years", "1 month", "5 months, and triples it by 1 year"]'::jsonb, 3, '✔ 5 months, and triples it by 1 year: Plotting weight on the growth chart monthly shows whether growth is adequate.

Why the other options are wrong:
✘ 1 month: Too early.
✘ 2 years: Too late.
✘ 3 years: Too late.'),
('Midwifery · Child Health & Adolescent', 'The anterior fontanelle normally closes by about', '["5 years", "6 weeks", "12–18 months", "Birth"]'::jsonb, 2, '✔ 12–18 months: The posterior fontanelle closes by about 6–8 weeks. Early or late closure may signal problems.

Why the other options are wrong:
✘ 6 weeks: That is the posterior fontanelle.
✘ 5 years: Too late.
✘ Birth: It is open at birth.'),
('Midwifery · Child Health & Adolescent', 'At what age does a baby usually sit without support?', '["3 months", "6 weeks", "18 months", "About 6–9 months"]'::jsonb, 3, '✔ About 6–9 months: Social smile is at 6 weeks, head control by 3 months and walking at about 12 months.

Why the other options are wrong:
✘ 6 weeks: Social smile.
✘ 3 months: Head control.
✘ 18 months: Walking well and running begin.'),
('Midwifery · Child Health & Adolescent', 'In the child survival strategy GOBI-FFF, the letter "O" stands for', '["Oral rehydration therapy", "Orphan care", "Oxygen therapy", "Obstetric care"]'::jsonb, 0, '✔ Oral rehydration therapy: G = growth monitoring, B = breastfeeding, I = immunisation, and the three Fs are family planning, female education and food supplementation.

Why the other options are wrong:
✘ Oxygen therapy: Not part of GOBI.
✘ Obstetric care: Not part of GOBI.
✘ Orphan care: Not part of GOBI.'),
('Midwifery · Child Health & Adolescent', 'Complementary foods should be introduced at', '["2 months", "6 months, while continuing breastfeeding to 2 years or beyond", "1 month", "12 months"]'::jsonb, 1, '✔ 6 months, while continuing breastfeeding to 2 years or beyond: Earlier introduction increases diarrhoea; later introduction causes malnutrition.

Why the other options are wrong:
✘ 1 month: Too early.
✘ 2 months: Too early.
✘ 12 months: Too late.'),
('Midwifery · Child Health & Adolescent', 'Measles vaccine is first given in Nigeria at', '["6 weeks", "9 months, with a second dose at 15 months", "5 years", "Birth"]'::jsonb, 1, '✔ 9 months, with a second dose at 15 months: Yellow fever vaccine and vitamin A are also given at 9 months.

Why the other options are wrong:
✘ Birth: BCG, OPV0 and Hepatitis B are given at birth.
✘ 6 weeks: Pentavalent, PCV, OPV and Rota begin.
✘ 5 years: Too late.'),
('Midwifery · Child Health & Adolescent', 'According to WHO, adolescents are people aged', '["10–19 years", "15–24 years", "20–30 years", "5–12 years"]'::jsonb, 0, '✔ 10–19 years: Youth are 15–24 years; young people are 10–24 years.

Why the other options are wrong:
✘ 15–24 years: That is youth.
✘ 5–12 years: Children of school age.
✘ 20–30 years: Young adults.'),
('Midwifery · Child Health & Adolescent', 'The stage of separation anxiety in a hospitalised toddler in which the child cries loudly and searches for the parent is', '["Despair", "Acceptance", "Protest", "Detachment"]'::jsonb, 2, '✔ Protest: It is followed by despair and then detachment. Encouraging parents to stay reduces it.

Why the other options are wrong:
✘ Despair: Quiet, withdrawn, sad.
✘ Detachment: The child appears to settle but has given up.
✘ Acceptance: Not one of the stages.'),
('Midwifery · Child Health & Adolescent', 'In IMNCI, which is a general danger sign in a child aged 2 months to 5 years?', '["Runny nose", "Mild cough for 2 days", "Teething", "Unable to drink or breastfeed"]'::jsonb, 3, '✔ Unable to drink or breastfeed: Others are vomiting everything, convulsions, and being lethargic or unconscious. Any one needs urgent referral.

Why the other options are wrong:
✘ Runny nose: Not a danger sign.
✘ Mild cough for 2 days: Not a danger sign.
✘ Teething: Not a danger sign.'),
('Midwifery · Child Health & Adolescent', 'A child aged 2 years has a cough and a respiratory rate of 46 breaths per minute without chest indrawing. Using IMNCI, this is classified as', '["Pneumonia (fast breathing, 40 or more per minute at 12 months to 5 years) — treat with oral amoxicillin", "No pneumonia, cough or cold", "Asthma only", "Severe pneumonia"]'::jsonb, 0, '✔ Pneumonia (fast breathing, 40 or more per minute at 12 months to 5 years) — treat with oral amoxicillin: Chest indrawing or danger signs would make it severe pneumonia needing referral.

Why the other options are wrong:
✘ No pneumonia, cough or cold: The breathing is fast for age.
✘ Severe pneumonia: No chest indrawing or danger signs.
✘ Asthma only: IMNCI classifies by breathing rate.'),
('Midwifery · Child Health & Adolescent', 'A child with some dehydration (IMNCI Plan B) is given', '["About 75 ml/kg of ORS over 4 hours in the clinic, plus zinc, then reassessed", "Antibiotics for all diarrhoea", "IV fluids immediately in all cases", "No fluids until the diarrhoea stops"]'::jsonb, 0, '✔ About 75 ml/kg of ORS over 4 hours in the clinic, plus zinc, then reassessed: Plan A is home care; Plan C (severe) needs IV fluids.

Why the other options are wrong:
✘ IV fluids immediately in all cases: Plan C is for severe dehydration.
✘ No fluids until the diarrhoea stops: Dangerous.
✘ Antibiotics for all diarrhoea: Only for dysentery or cholera.'),
('Midwifery · Child Health & Adolescent', 'Zinc is given to a child with diarrhoea for', '["1 day only", "10–14 days", "Only if the child is over 5 years", "2 months"]'::jsonb, 1, '✔ 10–14 days: It shortens the episode, reduces severity and prevents recurrence.

Why the other options are wrong:
✘ 1 day only: Too short.
✘ 2 months: Too long.
✘ Only if the child is over 5 years: It is given to under-fives.'),
('Midwifery · Child Health & Adolescent', 'A child aged 6 months to 5 years with a mid-upper arm circumference (MUAC) below 11.5 cm has', '["Severe acute malnutrition", "Obesity", "Normal nutrition", "Moderate malnutrition"]'::jsonb, 0, '✔ Severe acute malnutrition: Treat with ready-to-use therapeutic food (RUTF), or as an inpatient if complicated (oedema, danger signs, no appetite).

Why the other options are wrong:
✘ Normal nutrition: Normal MUAC is 12.5 cm or more.
✘ Moderate malnutrition: 11.5–12.4 cm.
✘ Obesity: Not measured this way.'),
('Midwifery · Child Health & Adolescent', 'HIV infection in an infant under 18 months is diagnosed with', '["HIV DNA PCR (early infant diagnosis), first at 6 weeks", "A rapid antibody test only", "Full blood count only", "Chest X-ray"]'::jsonb, 0, '✔ HIV DNA PCR (early infant diagnosis), first at 6 weeks: Antibody tests may be positive because of maternal antibodies that persist up to 18 months.

Why the other options are wrong:
✘ A rapid antibody test only: May detect maternal antibodies.
✘ Chest X-ray: Not diagnostic for HIV.
✘ Full blood count only: Not diagnostic.'),
('Midwifery · Child Health & Adolescent', 'Most HIV infections in children occur through', '["Sharing food", "Mother-to-child transmission during pregnancy, delivery or breastfeeding", "Hugging", "Mosquito bites"]'::jsonb, 1, '✔ Mother-to-child transmission during pregnancy, delivery or breastfeeding: PMTCT (maternal ART, infant prophylaxis, safe delivery and feeding) can reduce transmission to below 5%.

Why the other options are wrong:
✘ Mosquito bites: HIV is not spread by mosquitoes.
✘ Sharing food: Not a route.
✘ Hugging: Not a route.'),
('Midwifery · Child Health & Adolescent', 'A child contact under 5 years of an adult with infectious TB who has no signs of active disease should receive', '["No action", "Full TB treatment immediately without assessment", "TB preventive therapy (e.g. isoniazid)", "BCG revaccination only"]'::jsonb, 2, '✔ TB preventive therapy (e.g. isoniazid): Active TB in children is treated with RHZE for 2 months, then RH for 4 months.

Why the other options are wrong:
✘ No action: Young children are at high risk of severe TB.
✘ Full TB treatment immediately without assessment: Only if active TB is diagnosed.
✘ BCG revaccination only: Not recommended.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Midwifery Reproductive Health Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Midwifery Reproductive Health Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as reproductive_health_questions
  from public.questions
 where programme in ('gen','mid') and source = 'Midwifery Reproductive Health Notes (Dec 2026)'
 group by programme order by programme;

commit;
