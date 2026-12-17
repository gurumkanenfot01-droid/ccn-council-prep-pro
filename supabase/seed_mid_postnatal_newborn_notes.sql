-- Midwifery: postnatal complications, perinatal mental health, bereavement, contraception, newborn examination and resuscitation, low birth weight, birth trauma, congenital malformations, significant newborn problems and infant feeding
-- (425 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. Added to both the General Nursing & Midwifery app (gen) and the Midwifery app (mid).
--   Midwifery · Care of the Newborn: 227
--   Midwifery · Family Planning & Reproductive Health: 42
--   Midwifery · Puerperium & Breastfeeding: 156
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Midwifery · Puerperium & Breastfeeding', 'Secondary postpartum haemorrhage is best defined as', '["Excessive or prolonged bleeding from the genital tract from 24 hours after birth up to about 6 weeks (some texts say 12 weeks)", "Blood loss of 500 ml or more within 24 hours of birth", "Blood loss of 1000 ml at caesarean section", "Any bleeding during pregnancy after 24 weeks"]'::jsonb, 0, '✔ Excessive or prolonged bleeding from the genital tract from 24 hours after birth up to about 6 weeks (some texts say 12 weeks): Unlike primary PPH it has no fixed volume; it is judged by the amount and the woman''s condition, and is usually due to retained products and/or infection.

Why the other options are wrong:
✘ Blood loss of 500 ml or more within 24 hours of birth: This defines primary PPH.
✘ Any bleeding during pregnancy after 24 weeks: This is antepartum haemorrhage.
✘ Blood loss of 1000 ml at caesarean section: This describes major primary PPH at operation, not secondary PPH.'),
('Midwifery · Puerperium & Breastfeeding', 'The most common source of postnatal haemorrhage, whatever its timing, is the', '["Placental site", "Ovaries", "Bladder", "Breasts"]'::jsonb, 0, '✔ Placental site: The placental bed is a large raw area of open vessels; if the uterus does not contract well or fragments remain, it bleeds.

Why the other options are wrong:
✘ Ovaries: The ovaries are not a source of postnatal bleeding.
✘ Bladder: Haematuria is not postpartum haemorrhage.
✘ Breasts: Bleeding nipples do not cause PPH.'),
('Midwifery · Puerperium & Breastfeeding', 'The commonest causes of secondary postpartum haemorrhage are', '["Uterine rupture and inversion", "Retained placental fragments or membranes and infection", "Vitamin K deficiency in the mother", "Breast engorgement and mastitis"]'::jsonb, 1, '✔ Retained placental fragments or membranes and infection: Retained tissue stops involution and keeps the placental site open; infection often co-exists and delays healing.

Why the other options are wrong:
✘ Uterine rupture and inversion: These cause sudden primary haemorrhage and collapse.
✘ Breast engorgement and mastitis: These are breast problems, not causes of vaginal bleeding.
✘ Vitamin K deficiency in the mother: This is not a usual cause.'),
('Midwifery · Puerperium & Breastfeeding', 'On postnatal palpation, the uterus feels wide, soft (''boggy''), tender and larger than expected for the day. The most likely explanation is', '["Normal lactation", "Subinvolution, suggesting infection and/or retained products of conception", "A full stomach", "Normal involution"]'::jsonb, 1, '✔ Subinvolution, suggesting infection and/or retained products of conception: Subinvolution means the uterus is not shrinking as expected; it needs referral, and treatment may include antibiotics, uterotonics or evacuation.

Why the other options are wrong:
✘ Normal involution: A normally involuting uterus is firm, central, non-tender and shrinks daily.
✘ A full stomach: The stomach does not change uterine palpation findings.
✘ Normal lactation: Breastfeeding actually helps the uterus contract.'),
('Midwifery · Puerperium & Breastfeeding', 'On day 2 the uterus is found pushed to the right and above the expected level. The midwife should first', '["Ignore it because it is normal on day 2", "Arrange an urgent hysterectomy", "Ask the woman to empty her bladder and re-palpate", "Give ergometrine immediately"]'::jsonb, 2, '✔ Ask the woman to empty her bladder and re-palpate: A full bladder commonly displaces the uterus and prevents it contracting; if she cannot void, urinary retention must be considered and catheterisation may be needed.

Why the other options are wrong:
✘ Give ergometrine immediately: Drugs are not the first step when a full bladder is the likely cause.
✘ Arrange an urgent hysterectomy: There is no indication for surgery.
✘ Ignore it because it is normal on day 2: Deviation of the uterus is not normal and must be explained.'),
('Midwifery · Puerperium & Breastfeeding', 'Urinary retention after birth matters mainly because it', '["Causes jaundice in the baby", "Prevents the uterus contracting well, increasing bleeding and the risk of urinary infection", "Improves milk production", "Has no effect on the uterus"]'::jsonb, 1, '✔ Prevents the uterus contracting well, increasing bleeding and the risk of urinary infection: A distended bladder pushes the uterus up and aside, impairing involution and raising the chance of PPH and UTI with possible long-term bladder damage.

Why the other options are wrong:
✘ Has no effect on the uterus: A full bladder clearly affects uterine contraction.
✘ Causes jaundice in the baby: There is no link.
✘ Improves milk production: There is no link.'),
('Midwifery · Puerperium & Breastfeeding', 'A postnatal woman has a temperature of 38.3 °C. The midwife should', '["Assume it is due to the milk coming in and do nothing", "Treat it as a deviation from normal and look for infection, referring for medical review", "Tell her to stop breastfeeding", "Recheck it in one week"]'::jsonb, 1, '✔ Treat it as a deviation from normal and look for infection, referring for medical review: A temperature above 38 °C is clinically significant; sepsis is a leading cause of maternal death and must not be blamed on the milk coming in.

Why the other options are wrong:
✘ Assume it is due to the milk coming in and do nothing: A mildly raised temperature can be hormonal, but above 38 °C must be investigated.
✘ Tell her to stop breastfeeding: Breastfeeding is not the cause and should continue.
✘ Recheck it in one week: This delay could be fatal if sepsis is present.'),
('Midwifery · Puerperium & Breastfeeding', 'Which organism is most associated with severe and fatal puerperal sepsis, often acquired in the community?', '["Group A beta-haemolytic streptococcus (Streptococcus pyogenes)", "Lactobacillus", "Bifidobacterium", "Candida albicans"]'::jsonb, 0, '✔ Group A beta-haemolytic streptococcus (Streptococcus pyogenes): It spreads by droplets and hands, e.g. from a family member with a sore throat, and can cause rapidly progressive sepsis.

Why the other options are wrong:
✘ Lactobacillus: This is a normal, protective vaginal organism.
✘ Candida albicans: Candida causes thrush, not severe puerperal sepsis.
✘ Bifidobacterium: This is a beneficial gut organism.'),
('Midwifery · Puerperium & Breastfeeding', 'An infection caused by bacteria already living in the woman''s own bowel or vagina, such as E. coli, is described as', '["Endogenous", "Nosocomial only", "Exogenous", "Congenital"]'::jsonb, 0, '✔ Endogenous: Endogenous infection comes from organisms already present in or on the body.

Why the other options are wrong:
✘ Exogenous: Exogenous infection comes from other people or the environment.
✘ Nosocomial only: Nosocomial means hospital-acquired from another source.
✘ Congenital: Congenital refers to infection of the baby before birth.'),
('Midwifery · Puerperium & Breastfeeding', 'The most important single measure to prevent spread of postnatal infection is', '["Wearing a face mask at all times", "Keeping visitors away permanently", "Effective hand washing by staff, the woman and her family", "Routine antibiotics for every woman"]'::jsonb, 2, '✔ Effective hand washing by staff, the woman and her family: Hands are the main route of transfer of organisms; teaching hand hygiene is a key public health role of the midwife.

Why the other options are wrong:
✘ Keeping visitors away permanently: Visitors are important support; hygiene is what matters.
✘ Routine antibiotics for every woman: Routine antibiotics are not recommended for all and promote resistance.
✘ Wearing a face mask at all times: Masks are not the main measure for most postnatal infections.'),
('Midwifery · Puerperium & Breastfeeding', 'The MEOWS chart is used to', '["Score the Apgar of the newborn", "Record observations and trigger early recognition and referral of a pregnant or postnatal woman who is becoming critically ill", "Record contraception choices", "Measure the baby''s growth"]'::jsonb, 1, '✔ Record observations and trigger early recognition and referral of a pregnant or postnatal woman who is becoming critically ill: A Modified Early Obstetric Warning Score highlights abnormal vital signs so that timely treatment is started.

Why the other options are wrong:
✘ Measure the baby''s growth: Growth is plotted on centile charts.
✘ Score the Apgar of the newborn: Apgar is a newborn score.
✘ Record contraception choices: It is not a contraception record.'),
('Midwifery · Puerperium & Breastfeeding', 'A woman 4 hours after a vaginal birth with a sutured tear complains of severe, deep perineal pain. Her pulse is 118/min and BP 88/50 mmHg but vaginal loss is normal. The likely cause is', '["Afterpains", "Normal perineal discomfort", "Postnatal blues", "A perineal or vaginal haematoma"]'::jsonb, 3, '✔ A perineal or vaginal haematoma: A haematoma can contain over a litre of blood hidden in deep tissues, causing severe pain and shock without visible bleeding; it needs urgent evacuation.

Why the other options are wrong:
✘ Normal perineal discomfort: Normal discomfort does not cause tachycardia and hypotension.
✘ Afterpains: Afterpains are uterine cramps, not perineal pain with shock.
✘ Postnatal blues: This is an emotional state, not a cause of shock.'),
('Midwifery · Puerperium & Breastfeeding', 'Treatment of a large perineal haematoma is usually', '["Ice packs only", "Massage of the perineum", "Evacuation of the clot and resuturing under anaesthesia", "Oral iron and rest only"]'::jsonb, 2, '✔ Evacuation of the clot and resuturing under anaesthesia: Removing the blood relieves pain and allows bleeding points to be secured.

Why the other options are wrong:
✘ Ice packs only: Cold helps oedema, not a large haematoma.
✘ Oral iron and rest only: This does not address the haematoma.
✘ Massage of the perineum: This could worsen bleeding and pain.'),
('Midwifery · Puerperium & Breastfeeding', 'Which first-line measure helps relieve perineal pain and swelling in the first days after birth?', '["Stopping fluids to reduce urine", "Talcum powder", "Local cooling, e.g. cold packs, with oral analgesia", "Hot water bottles on the perineum"]'::jsonb, 2, '✔ Local cooling, e.g. cold packs, with oral analgesia: Cooling reduces oedema and inflammation; paracetamol or ibuprofen provide further relief.

Why the other options are wrong:
✘ Hot water bottles on the perineum: Heat increases swelling early on and can burn.
✘ Talcum powder: Talc and perfumed products are discouraged on healing wounds.
✘ Stopping fluids to reduce urine: Fluid restriction is harmful and does not help pain.'),
('Midwifery · Puerperium & Breastfeeding', 'Signs suggesting perineal wound infection include', '["Increasing pain after an initial improvement, moist puffy dull wound edges, offensive smell and pus", "Lochia rubra on day 1", "Mild discomfort when sitting on day 2", "A healing wound that is dry and pink"]'::jsonb, 0, '✔ Increasing pain after an initial improvement, moist puffy dull wound edges, offensive smell and pus: These indicate infection; a swab should be taken and the woman referred.

Why the other options are wrong:
✘ A healing wound that is dry and pink: This is normal healing.
✘ Mild discomfort when sitting on day 2: This is expected.
✘ Lochia rubra on day 1: This is normal lochia.'),
('Midwifery · Puerperium & Breastfeeding', 'Which advice helps a woman with an infected perineum?', '["Change pads once daily", "Wear cotton underwear, change pads frequently, keep the area clean and dry and avoid perfumed bath products", "Apply talcum powder liberally", "Wear tight synthetic tights"]'::jsonb, 1, '✔ Wear cotton underwear, change pads frequently, keep the area clean and dry and avoid perfumed bath products: Reducing heat, moisture and irritants helps healing alongside any antibiotics.

Why the other options are wrong:
✘ Wear tight synthetic tights: These trap heat and moisture.
✘ Change pads once daily: Infrequent changes allow bacteria to multiply.
✘ Apply talcum powder liberally: Talc is discouraged.'),
('Midwifery · Puerperium & Breastfeeding', 'Wound healing proceeds through phases in which order?', '["Haemostasis, inflammation, proliferation, remodelling", "Remodelling, inflammation, haemostasis, proliferation", "Inflammation, remodelling, haemostasis, proliferation", "Proliferation, haemostasis, remodelling, inflammation"]'::jsonb, 0, '✔ Haemostasis, inflammation, proliferation, remodelling: Bleeding is stopped, inflammation clears debris, new tissue forms, then collagen is reorganised; the phases overlap.

Why the other options are wrong:
✘ Remodelling, inflammation, haemostasis, proliferation: This order is wrong.
✘ Proliferation, haemostasis, remodelling, inflammation: This order is wrong.
✘ Inflammation, remodelling, haemostasis, proliferation: This order is wrong.'),
('Midwifery · Puerperium & Breastfeeding', 'Which nutrient is especially important for collagen synthesis and neutrophil function in wound healing?', '["Sodium", "Vitamin C", "Vitamin D", "Vitamin K"]'::jsonb, 1, '✔ Vitamin C: Vitamin C is essential for collagen formation and immune cell function.

Why the other options are wrong:
✘ Vitamin K: Vitamin K is for clotting factors.
✘ Vitamin D: Vitamin D regulates calcium.
✘ Sodium: Sodium is not a key healing nutrient.'),
('Midwifery · Puerperium & Breastfeeding', 'Which factor is associated with poor perineal and wound healing?', '["Early mobilisation", "Smoking", "A balanced high-protein diet", "Good hand hygiene"]'::jsonb, 1, '✔ Smoking: Smoking reduces tissue oxygenation; poor diet, obesity, diabetes and stress also delay healing.

Why the other options are wrong:
✘ A balanced high-protein diet: Good nutrition promotes healing.
✘ Early mobilisation: Mobility improves circulation and recovery.
✘ Good hand hygiene: Hygiene reduces infection.'),
('Midwifery · Puerperium & Breastfeeding', 'About what proportion of women report painful intercourse (dyspareunia) in the first 3 months after birth?', '["About 1 in 4 (around 23%)", "All women", "Only women who had caesarean sections", "Almost none"]'::jsonb, 0, '✔ About 1 in 4 (around 23%): Dyspareunia is common, often linked to perineal trauma; midwives should ask sensitively rather than wait for women to mention it.

Why the other options are wrong:
✘ Almost none: It is common, not rare.
✘ All women: Not every woman experiences it.
✘ Only women who had caesarean sections: It is more often linked with perineal trauma.'),
('Midwifery · Puerperium & Breastfeeding', 'Which caesarean wound finding suggests infection?', '["Clips still in place on day 3", "A hot, red, tender wound with fever", "Mild soreness when coughing on day 1", "A dry dressing removed after 24 hours"]'::jsonb, 1, '✔ A hot, red, tender wound with fever: Together these strongly suggest infection; a swab should be taken and medical advice sought.

Why the other options are wrong:
✘ A dry dressing removed after 24 hours: Removing the dressing at 24 hours is standard and aids healing.
✘ Mild soreness when coughing on day 1: This is expected after surgery.
✘ Clips still in place on day 3: Clips may stay several days.'),
('Midwifery · Puerperium & Breastfeeding', 'Prophylactic antibiotics at caesarean section are given mainly to', '["Reduce wound infection and endometritis", "Prevent postpartum haemorrhage", "Treat the baby''s jaundice", "Stop lactation"]'::jsonb, 0, '✔ Reduce wound infection and endometritis: Evidence shows a significant reduction in postoperative infection.

Why the other options are wrong:
✘ Stop lactation: Antibiotics do not stop lactation.
✘ Prevent postpartum haemorrhage: They do not prevent bleeding.
✘ Treat the baby''s jaundice: They are not for neonatal jaundice.'),
('Midwifery · Puerperium & Breastfeeding', 'Which woman has the highest risk of postnatal venous thromboembolism?', '["A woman who is fully mobile and well hydrated", "A slim woman after a quick normal birth who is walking about", "An obese woman with varicose veins who had an emergency caesarean section after prolonged labour", "A woman who had a home birth with no complications"]'::jsonb, 2, '✔ An obese woman with varicose veins who had an emergency caesarean section after prolonged labour: Obesity, varicose veins, operative birth, prolonged labour and immobility each raise the risk; together the risk is high.

Why the other options are wrong:
✘ A slim woman after a quick normal birth who is walking about: She has few risk factors.
✘ A woman who is fully mobile and well hydrated: Mobility and hydration reduce risk.
✘ A woman who had a home birth with no complications: This is generally low risk.'),
('Midwifery · Puerperium & Breastfeeding', 'Measures to prevent postnatal thromboembolism in at-risk women include', '["Early mobilisation, hydration, graduated compression stockings and prophylactic low molecular weight heparin", "Restricting fluids", "Avoiding all analgesia", "Bed rest for one week"]'::jsonb, 0, '✔ Early mobilisation, hydration, graduated compression stockings and prophylactic low molecular weight heparin: These reduce venous stasis and clotting tendency.

Why the other options are wrong:
✘ Bed rest for one week: Immobility increases the risk.
✘ Restricting fluids: Dehydration increases blood viscosity and risk.
✘ Avoiding all analgesia: Pain relief helps mobilisation.'),
('Midwifery · Puerperium & Breastfeeding', 'A postnatal woman has one swollen, painful, warm calf. The midwife should', '["Reassure her it is normal ankle oedema", "Refer urgently for medical assessment to confirm or exclude deep vein thrombosis", "Massage the calf to relieve pain", "Advise her to rest in bed and review next week"]'::jsonb, 1, '✔ Refer urgently for medical assessment to confirm or exclude deep vein thrombosis: DVT can lead to fatal pulmonary embolism; confirmation by imaging and anticoagulation are needed quickly.

Why the other options are wrong:
✘ Massage the calf to relieve pain: Massage could dislodge a clot.
✘ Advise her to rest in bed and review next week: Delay is dangerous.
✘ Reassure her it is normal ankle oedema: Unilateral calf pain and swelling is not normal oedema.'),
('Midwifery · Puerperium & Breastfeeding', 'The first sign of pulmonary embolism in a postnatal woman may be', '["Itching of the abdomen", "Increased milk supply", "Sudden breathlessness, sometimes with chest pain or collapse", "Slow pulse and calm breathing"]'::jsonb, 2, '✔ Sudden breathlessness, sometimes with chest pain or collapse: PE can occur with little warning and no obvious leg signs, so sudden breathlessness must be treated as an emergency.

Why the other options are wrong:
✘ Increased milk supply: This is unrelated.
✘ Slow pulse and calm breathing: PE usually causes fast breathing and pulse.
✘ Itching of the abdomen: This is unrelated.'),
('Midwifery · Puerperium & Breastfeeding', 'Superficial thrombophlebitis in a varicose vein presents as', '["Sudden collapse and cyanosis", "Headache and visual disturbance", "Painless swelling of both ankles", "A localised red, tender, inflamed vein, sometimes with mild fever"]'::jsonb, 3, '✔ A localised red, tender, inflamed vein, sometimes with mild fever: It is usually managed with support and anti-inflammatory drugs, unlike DVT which needs anticoagulation.

Why the other options are wrong:
✘ Sudden collapse and cyanosis: This suggests PE or other emergencies.
✘ Painless swelling of both ankles: This is usually physiological oedema.
✘ Headache and visual disturbance: These suggest pre-eclampsia.'),
('Midwifery · Puerperium & Breastfeeding', 'Which statement about postnatal eclampsia is correct?', '["It always occurs within one hour of birth", "It only happens in women with known diabetes", "It can occur after birth even in a woman with no previous hypertension or proteinuria", "It can never occur after the placenta is delivered"]'::jsonb, 2, '✔ It can occur after birth even in a woman with no previous hypertension or proteinuria: Postnatal pre-eclampsia may present with vague symptoms such as headache or epigastric pain, so BP and urine must be checked.

Why the other options are wrong:
✘ It can never occur after the placenta is delivered: Eclampsia can occur days after birth.
✘ It only happens in women with known diabetes: Diabetes is not a requirement.
✘ It always occurs within one hour of birth: It can occur days later.'),
('Midwifery · Puerperium & Breastfeeding', 'A postnatal woman complains of headache and epigastric pain on day 4. The midwife''s first action is to', '["Give paracetamol and reassure her", "Advise her to stop breastfeeding", "Check her blood pressure and urine for protein and get medical advice", "Tell her it is normal after birth"]'::jsonb, 2, '✔ Check her blood pressure and urine for protein and get medical advice: These symptoms may indicate postnatal pre-eclampsia, which can progress to eclampsia if missed.

Why the other options are wrong:
✘ Give paracetamol and reassure her: Treating the symptom without assessment could miss a dangerous condition.
✘ Advise her to stop breastfeeding: This is irrelevant.
✘ Tell her it is normal after birth: It must be assessed.'),
('Midwifery · Puerperium & Breastfeeding', 'A woman who had an epidural develops a headache that is severe when she stands up and eases when she lies down. The most likely cause is', '["Dehydration only", "Migraine", "Post-dural puncture headache from leakage of cerebrospinal fluid", "Postnatal blues"]'::jsonb, 2, '✔ Post-dural puncture headache from leakage of cerebrospinal fluid: The postural nature is typical; the definitive treatment is an epidural blood patch.

Why the other options are wrong:
✘ Migraine: Migraine is not typically relieved by lying flat.
✘ Dehydration only: Dehydration does not give this strong postural pattern.
✘ Postnatal blues: The blues do not cause postural headache.'),
('Midwifery · Puerperium & Breastfeeding', 'An epidural blood patch treats post-dural puncture headache by', '["Injecting local anaesthetic into the spinal cord", "Giving a blood transfusion intravenously", "Injecting 10–20 ml of the woman''s own blood into the epidural space to seal the CSF leak", "Removing cerebrospinal fluid"]'::jsonb, 2, '✔ Injecting 10–20 ml of the woman''s own blood into the epidural space to seal the CSF leak: The blood clots over the hole, stopping the leak and relieving the headache.

Why the other options are wrong:
✘ Injecting local anaesthetic into the spinal cord: This is not a blood patch.
✘ Giving a blood transfusion intravenously: A transfusion does not seal a dural leak.
✘ Removing cerebrospinal fluid: Removing more CSF would worsen it.'),
('Midwifery · Puerperium & Breastfeeding', 'The commonest type of urinary incontinence after birth is', '["Nocturnal enuresis", "Overflow from a fistula", "Stress incontinence", "Total incontinence"]'::jsonb, 2, '✔ Stress incontinence: Leaking on coughing, sneezing or exercise is common after pelvic floor stretching; pelvic floor exercises help.

Why the other options are wrong:
✘ Overflow from a fistula: Fistula is rare in developed settings.
✘ Total incontinence: This is rare.
✘ Nocturnal enuresis: This is not the commonest postnatal type.'),
('Midwifery · Puerperium & Breastfeeding', 'A bladder diary for assessing urinary symptoms is recommended for', '["Six months", "One hour", "Three consecutive days", "Only the day of birth"]'::jsonb, 2, '✔ Three consecutive days: Three days captures normal day-to-day variation in drinking and voiding.

Why the other options are wrong:
✘ One hour: Too short.
✘ Six months: Unnecessarily long.
✘ Only the day of birth: This does not reflect usual patterns.'),
('Midwifery · Puerperium & Breastfeeding', 'Women with ongoing urinary incontinence after birth are', '["About twice as likely to develop postnatal depression", "Protected from anaemia", "Less likely to be depressed", "Never affected emotionally"]'::jsonb, 0, '✔ About twice as likely to develop postnatal depression: Continence problems affect quality of life and mental health, so sensitive enquiry and support are important.

Why the other options are wrong:
✘ Less likely to be depressed: The reverse is true.
✘ Never affected emotionally: Many are distressed.
✘ Protected from anaemia: There is no link.'),
('Midwifery · Puerperium & Breastfeeding', 'A woman with a sutured perineum is afraid to open her bowels. The best advice is', '["Avoid opening the bowels for a week", "Eat fibre, drink plenty of fluids, use a gentle stool softener if needed and be reassured that opening the bowels will not tear the stitches", "Restrict fluids to protect the stitches", "Use a strong stimulant laxative daily"]'::jsonb, 1, '✔ Eat fibre, drink plenty of fluids, use a gentle stool softener if needed and be reassured that opening the bowels will not tear the stitches: Constipation is common and painful; softer stools and reassurance prevent straining and anal fissures.

Why the other options are wrong:
✘ Avoid opening the bowels for a week: This worsens constipation and pain.
✘ Restrict fluids to protect the stitches: Dehydration hardens the stool.
✘ Use a strong stimulant laxative daily: A gentle softener such as lactulose is preferred.'),
('Midwifery · Puerperium & Breastfeeding', 'Faecal incontinence after birth is particularly associated with', '["Short labours with intact perineum", "Caesarean section before labour", "Breastfeeding", "First births, instrumental births and severe perineal tears involving the anal sphincter"]'::jsonb, 3, '✔ First births, instrumental births and severe perineal tears involving the anal sphincter: These damage the sphincter or its nerves; women may be embarrassed and must be asked directly.

Why the other options are wrong:
✘ Caesarean section before labour: This is not a main risk factor.
✘ Breastfeeding: There is no link.
✘ Short labours with intact perineum: These are lower risk.'),
('Midwifery · Puerperium & Breastfeeding', 'A postnatal woman''s haemoglobin is 10.2 g/dl and she is mildly tired. The usual management is', '["Stop breastfeeding", "Immediate blood transfusion", "No treatment as it is normal", "Oral iron with dietary advice, continued for about 3 months after the level corrects"]'::jsonb, 3, '✔ Oral iron with dietary advice, continued for about 3 months after the level corrects: Oral iron replenishes stores; transfusion is not needed at this level unless symptoms are severe.

Why the other options are wrong:
✘ Immediate blood transfusion: Transfusion is reserved for lower levels with symptoms or instability.
✘ No treatment as it is normal: Below 11 g/dl warrants treatment.
✘ Stop breastfeeding: Breastfeeding is not the cause.'),
('Midwifery · Puerperium & Breastfeeding', 'Iron tablets are absorbed less well if taken with', '["An empty stomach", "Water", "Orange juice", "Milk or tea"]'::jsonb, 3, '✔ Milk or tea: These reduce iron absorption, so iron should be taken apart from them.

Why the other options are wrong:
✘ Water: Water does not reduce absorption.
✘ Orange juice: Vitamin C may aid absorption.
✘ An empty stomach: Absorption is better on an empty stomach, though side effects may occur.'),
('Midwifery · Puerperium & Breastfeeding', 'A breastfeeding mother asks why her breasts became full and tender on day 3. The best explanation is', '["Hormonal changes are increasing milk production; frequent feeding helps", "She has an infection and must stop feeding", "Her milk is going bad", "She must bind the breasts tightly"]'::jsonb, 0, '✔ Hormonal changes are increasing milk production; frequent feeding helps: Fullness on days 3–4 is normal as copious milk production starts.

Why the other options are wrong:
✘ She has an infection and must stop feeding: Normal fullness is not infection.
✘ Her milk is going bad: Milk does not go bad in the breast.
✘ She must bind the breasts tightly: Tight binding is not advised for breastfeeding women.'),
('Midwifery · Puerperium & Breastfeeding', 'A woman who is not breastfeeding has tender full breasts on day 4. Advice should include', '["Expressing all the milk every few hours", "Applying hot compresses continuously", "A well-fitting supportive bra that is not too tight and regular simple analgesia for 24–48 hours", "Restricting fluids"]'::jsonb, 2, '✔ A well-fitting supportive bra that is not too tight and regular simple analgesia for 24–48 hours: Without stimulation the milk will gradually reduce; support and analgesia relieve discomfort.

Why the other options are wrong:
✘ Expressing all the milk every few hours: Frequent full expression would maintain supply.
✘ Restricting fluids: Fluid restriction does not help and makes her thirsty.
✘ Applying hot compresses continuously: This may increase discomfort.'),
('Midwifery · Puerperium & Breastfeeding', 'After a caesarean section, the best approach to mobility is', '["Avoid getting out of bed until stitches are removed", "Expect every woman to walk the same distance on the same day", "Encourage early mobilisation while recognising when she needs rest", "Strict bed rest for 5 days"]'::jsonb, 2, '✔ Encourage early mobilisation while recognising when she needs rest: Moving early reduces thrombosis and aids recovery; women recover at individual rates.

Why the other options are wrong:
✘ Strict bed rest for 5 days: This increases thrombosis risk.
✘ Expect every woman to walk the same distance on the same day: Recovery is individual.
✘ Avoid getting out of bed until stitches are removed: This delays recovery.'),
('Midwifery · Puerperium & Breastfeeding', 'When doing postnatal home visits after caesarean section, which practical advice is helpful?', '["Never leave the house for 6 weeks", "Lift heavy shopping early to strengthen the wound", "Reduce the need to climb stairs, accept help, and go out with the baby when someone can help carry equipment", "Do all the housework alone to stay fit"]'::jsonb, 2, '✔ Reduce the need to climb stairs, accept help, and go out with the baby when someone can help carry equipment: Practical planning supports recovery from major surgery while caring for a baby.

Why the other options are wrong:
✘ Do all the housework alone to stay fit: Over-exertion hinders recovery.
✘ Never leave the house for 6 weeks: Getting out with help improves wellbeing.
✘ Lift heavy shopping early to strengthen the wound: Heavy lifting should be avoided early.'),
('Midwifery · Puerperium & Breastfeeding', 'A woman says her birth felt traumatic, although the staff thought it was normal. The midwife should', '["Tell her she is wrong because everything was normal", "Arrange compulsory formal debriefing", "Accept her perception, listen and give her time to talk about the birth", "Advise her not to think about it"]'::jsonb, 2, '✔ Accept her perception, listen and give her time to talk about the birth: What matters is how she experienced the birth; talking it through and answering questions can help.

Why the other options are wrong:
✘ Tell her she is wrong because everything was normal: Dismissing her feelings is harmful.
✘ Advise her not to think about it: Avoidance may worsen distress.
✘ Arrange compulsory formal debriefing: Routine single-session debriefing is not recommended.'),
('Midwifery · Puerperium & Breastfeeding', 'Psychiatric causes, especially suicide, are a leading cause of maternal death mainly in', '["Only after the baby is 5 years old", "The first trimester of pregnancy only", "Labour only", "The year after birth, especially the first 3 months"]'::jsonb, 3, '✔ The year after birth, especially the first 3 months: Most maternal suicides occur postnatally; the women were often seriously ill and used violent methods.

Why the other options are wrong:
✘ The first trimester of pregnancy only: Suicide in pregnancy is less common.
✘ Labour only: This is not when most occur.
✘ Only after the baby is 5 years old: These would not be maternal deaths.'),
('Midwifery · Puerperium & Breastfeeding', 'The postnatal ''blues'' typically begin around', '["6 months after birth", "During the first trimester", "The first hour after birth", "Day 3–5 after birth"]'::jsonb, 3, '✔ Day 3–5 after birth: They coincide with the start of milk production and hormone changes, and settle within days.

Why the other options are wrong:
✘ The first hour after birth: Too early.
✘ 6 months after birth: Too late; persistent low mood then suggests depression.
✘ During the first trimester: The blues are postnatal.'),
('Midwifery · Puerperium & Breastfeeding', 'About what proportion of women experience the postnatal blues?', '["Less than 1%", "Exactly 10%", "100%", "50–80%"]'::jsonb, 3, '✔ 50–80%: The blues are so common that they are considered a normal transient state.

Why the other options are wrong:
✘ Less than 1%: That is closer to the rate of puerperal psychosis.
✘ Exactly 10%: About 10% is the rate of postnatal depression.
✘ 100%: Not every woman experiences them.'),
('Midwifery · Puerperium & Breastfeeding', 'Features of the postnatal blues include', '["Tearfulness, labile mood swinging from despair to laughter, irritability and feeling overwhelmed", "Weeks of persistent hopelessness and thoughts of suicide", "Hallucinations and delusions", "Loss of consciousness"]'::jsonb, 0, '✔ Tearfulness, labile mood swinging from despair to laughter, irritability and feeling overwhelmed: These are mild, short-lived and resolve with support.

Why the other options are wrong:
✘ Hallucinations and delusions: These suggest psychosis.
✘ Weeks of persistent hopelessness and thoughts of suicide: This suggests depressive illness.
✘ Loss of consciousness: This is not a feature.'),
('Midwifery · Puerperium & Breastfeeding', 'The main way to distinguish early puerperal psychosis from the blues is that psychosis', '["Steadily worsens over the following 48 hours, whereas the blues resolve spontaneously", "Never starts in the first week", "Only happens to women who had a caesarean section", "Always improves without treatment within a day"]'::jsonb, 0, '✔ Steadily worsens over the following 48 hours, whereas the blues resolve spontaneously: Both can start on days 3–7, but psychosis deteriorates rapidly and needs urgent treatment.

Why the other options are wrong:
✘ Never starts in the first week: Psychosis usually starts between days 3 and 7.
✘ Always improves without treatment within a day: Psychosis is a psychiatric emergency.
✘ Only happens to women who had a caesarean section: It can follow any type of birth.'),
('Midwifery · Puerperium & Breastfeeding', 'Puerperal psychosis usually presents', '["Suddenly between days 3 and 7, almost always within the first 14 days", "Only after the second baby", "Only in the third trimester", "Gradually after 6 months"]'::jsonb, 0, '✔ Suddenly between days 3 and 7, almost always within the first 14 days: It is an early, abrupt-onset condition.

Why the other options are wrong:
✘ Gradually after 6 months: That is not typical.
✘ Only in the third trimester: It is postnatal.
✘ Only after the second baby: It often follows a first birth.'),
('Midwifery · Puerperium & Breastfeeding', 'The strongest predictor of puerperal psychosis is', '["Being a multipara with normal births", "Having a boy", "A previous history of bipolar illness or puerperal psychosis", "Breastfeeding"]'::jsonb, 2, '✔ A previous history of bipolar illness or puerperal psychosis: These women face at least a 50% risk of recurrence after birth and need a written plan made in pregnancy.

Why the other options are wrong:
✘ Having a boy: The baby''s sex is not a risk factor.
✘ Breastfeeding: There is no causal link.
✘ Being a multipara with normal births: Parity alone is not the main predictor.'),
('Midwifery · Puerperium & Breastfeeding', 'Early signs of puerperal psychosis include', '["Sore nipples", "Painless swelling of both ankles", "Perplexity, fear, restlessness, insomnia, uncharacteristic behaviour and rapidly changing mood", "Mild weepiness that settles by day 7"]'::jsonb, 2, '✔ Perplexity, fear, restlessness, insomnia, uncharacteristic behaviour and rapidly changing mood: These may be followed by delusions, hallucinations and mania or depression.

Why the other options are wrong:
✘ Mild weepiness that settles by day 7: This is the blues.
✘ Painless swelling of both ankles: This is physical.
✘ Sore nipples: This is a feeding problem.'),
('Midwifery · Puerperium & Breastfeeding', 'The preferred place of admission for a woman with puerperal psychosis is', '["Home alone with written advice", "A paediatric ward with the baby but without mental health staff", "An adult surgical ward", "A specialist mother and baby unit"]'::jsonb, 3, '✔ A specialist mother and baby unit: It meets the mother''s physical and psychiatric needs while supporting her relationship with her baby.

Why the other options are wrong:
✘ An adult surgical ward: It lacks psychiatric care.
✘ Home alone with written advice: Psychosis needs urgent specialist care.
✘ A paediatric ward with the baby but without mental health staff: Specialist psychiatric nursing is required.'),
('Midwifery · Puerperium & Breastfeeding', 'Women who have had puerperal psychosis face what risk of recurrence after a future birth?', '["About 1%", "Zero", "At least 50%", "100%"]'::jsonb, 2, '✔ At least 50%: Recurrence is common, so planning, specialist referral and close early postnatal monitoring are needed.

Why the other options are wrong:
✘ Zero: Recurrence is common.
✘ About 1%: That underestimates the risk.
✘ 100%: Not every woman relapses.'),
('Midwifery · Puerperium & Breastfeeding', 'The term postnatal depression should strictly be used for', '["A non-psychotic depressive illness of mild to moderate severity arising within 3 months of birth", "All mental illness after childbirth, including psychosis", "Fear of childbirth in pregnancy", "The postnatal blues"]'::jsonb, 0, '✔ A non-psychotic depressive illness of mild to moderate severity arising within 3 months of birth: Using it for all postnatal mental illness can make serious conditions seem less important.

Why the other options are wrong:
✘ All mental illness after childbirth, including psychosis: This generic use is unhelpful.
✘ The postnatal blues: The blues are transient and normal.
✘ Fear of childbirth in pregnancy: That is tocophobia.'),
('Midwifery · Puerperium & Breastfeeding', 'Anhedonia means', '["Fear of the dark", "Excessive appetite", "Loss of pleasure in ordinary everyday activities", "Fixed false beliefs"]'::jsonb, 2, '✔ Loss of pleasure in ordinary everyday activities: It is a core symptom of depression and may make a mother feel she does not love her baby.

Why the other options are wrong:
✘ Fear of the dark: This is not anhedonia.
✘ Excessive appetite: This is not anhedonia.
✘ Fixed false beliefs: These are delusions.'),
('Midwifery · Puerperium & Breastfeeding', 'The Whooley questions ask about the past month', '["Her baby''s weight and feeding pattern", "Whether she has often felt down, depressed or hopeless, and whether she has often had little interest or pleasure in doing things", "Whether she smokes and drinks alcohol", "How many hours she sleeps and what she eats"]'::jsonb, 1, '✔ Whether she has often felt down, depressed or hopeless, and whether she has often had little interest or pleasure in doing things: Two simple questions used antenatally and postnatally to detect possible depression.

Why the other options are wrong:
✘ How many hours she sleeps and what she eats: These are not the Whooley questions.
✘ Whether she smokes and drinks alcohol: These are lifestyle questions.
✘ Her baby''s weight and feeding pattern: These assess the baby.'),
('Midwifery · Puerperium & Breastfeeding', 'The Edinburgh Postnatal Depression Scale (EPDS) is', '["A screening questionnaire; a high score suggests the need for further assessment but is not itself a diagnosis", "A score of the baby''s development", "A blood test for depression", "A diagnostic test that replaces clinical assessment"]'::jsonb, 0, '✔ A screening questionnaire; a high score suggests the need for further assessment but is not itself a diagnosis: Clinical assessment is needed to diagnose depression.

Why the other options are wrong:
✘ A blood test for depression: It is a questionnaire.
✘ A diagnostic test that replaces clinical assessment: A score is not a diagnosis.
✘ A score of the baby''s development: It assesses the mother.'),
('Midwifery · Puerperium & Breastfeeding', 'At the booking visit, every woman should be asked about', '["Nothing, as mental health is not the midwife''s concern", "Only whether she has had the blues before", "Only her husband''s mental health", "Any previous or current mental illness, its severity and treatment, and family history of serious mental illness"]'::jsonb, 3, '✔ Any previous or current mental illness, its severity and treatment, and family history of serious mental illness: Early identification allows referral and planning for women at high risk after birth.

Why the other options are wrong:
✘ Only her husband''s mental health: Her own history is essential.
✘ Nothing, as mental health is not the midwife''s concern: Midwives have a key role in early detection.
✘ Only whether she has had the blues before: Serious illness history is more important.'),
('Midwifery · Puerperium & Breastfeeding', 'A pregnant woman taking an antidepressant for years tells you she has just stopped it because she is pregnant. The correct action is to', '["Tell her to double the dose", "Praise her for stopping", "Arrange an urgent review of her medication with her doctor or psychiatrist, explaining that abrupt stopping can cause relapse or withdrawal", "Ignore it until after the birth"]'::jsonb, 2, '✔ Arrange an urgent review of her medication with her doctor or psychiatrist, explaining that abrupt stopping can cause relapse or withdrawal: Decisions should weigh risks and benefits; abrupt cessation is often harmful.

Why the other options are wrong:
✘ Praise her for stopping: Abrupt cessation may cause relapse.
✘ Tell her to double the dose: Doses should not be changed without review.
✘ Ignore it until after the birth: Delay risks relapse during pregnancy.'),
('Midwifery · Puerperium & Breastfeeding', 'Which antidepressant is generally avoided in pregnancy because of an association with fetal heart defects?', '["Imipramine", "Sertraline", "Amitriptyline", "Paroxetine"]'::jsonb, 3, '✔ Paroxetine: It has been linked with ventricular septal defects after first-trimester exposure.

Why the other options are wrong:
✘ Sertraline: Sertraline is often a preferred choice.
✘ Imipramine: Tricyclics are not associated with an increased malformation rate.
✘ Amitriptyline: This is a tricyclic, not specifically linked to heart defects.'),
('Midwifery · Puerperium & Breastfeeding', 'Lithium taken in early pregnancy is associated with', '["Cardiac malformations, including Ebstein''s anomaly", "No risks at all", "Neural tube defects mainly", "Cleft lip only"]'::jsonb, 0, '✔ Cardiac malformations, including Ebstein''s anomaly: The absolute risk is low but real; lithium also needs close level monitoring in pregnancy and labour.

Why the other options are wrong:
✘ Neural tube defects mainly: Lithium is not associated with an increased NTD risk; valproate is.
✘ Cleft lip only: That is linked with other drugs.
✘ No risks at all: It has known risks.'),
('Midwifery · Puerperium & Breastfeeding', 'Lithium is not recommended during breastfeeding because', '["It is broken down in the stomach", "It passes into breast milk in substantial amounts and can cause toxicity, hypothyroidism and floppiness in the baby", "It stops milk production completely", "It changes the colour of breast milk"]'::jsonb, 1, '✔ It passes into breast milk in substantial amounts and can cause toxicity, hypothyroidism and floppiness in the baby: The infant''s kidneys clear it poorly.

Why the other options are wrong:
✘ It stops milk production completely: That is not the reason.
✘ It is broken down in the stomach: It is absorbed.
✘ It changes the colour of breast milk: This is not the concern.'),
('Midwifery · Puerperium & Breastfeeding', 'Which mood stabiliser carries the highest risk of fetal malformation and neurodevelopmental problems?', '["Folic acid", "Sodium valproate", "Paracetamol", "Sertraline"]'::jsonb, 1, '✔ Sodium valproate: It has the highest risk and is avoided in women who may become pregnant.

Why the other options are wrong:
✘ Sertraline: This is an antidepressant with lower risk.
✘ Folic acid: Folic acid reduces neural tube defect risk.
✘ Paracetamol: This is an analgesic.'),
('Midwifery · Puerperium & Breastfeeding', 'Newborn babies exposed to SSRIs or tricyclic antidepressants at birth may show', '["Withdrawal or toxicity signs such as jitteriness, poor feeding and irritability", "No effects ever", "Excess hair growth", "Instant cyanotic heart disease"]'::jsonb, 0, '✔ Withdrawal or toxicity signs such as jitteriness, poor feeding and irritability: Staff should be aware so the baby can be observed.

Why the other options are wrong:
✘ No effects ever: Some babies are affected.
✘ Instant cyanotic heart disease: This is not a typical effect.
✘ Excess hair growth: This is not a typical effect.'),
('Midwifery · Puerperium & Breastfeeding', 'Obstetric post-traumatic stress disorder is most common after', '["Planned home births with no complications", "Breastfeeding", "Emergency caesarean section or obstetric emergencies, especially with intensive care", "Normal antenatal visits"]'::jsonb, 2, '✔ Emergency caesarean section or obstetric emergencies, especially with intensive care: It follows births in which the woman feared she or her baby might die.

Why the other options are wrong:
✘ Planned home births with no complications: These are lower risk.
✘ Normal antenatal visits: These are not traumatic events.
✘ Breastfeeding: This is not a cause.'),
('Midwifery · Puerperium & Breastfeeding', 'Features of obstetric PTSD include', '["Elation and grandiosity", "Feeling relaxed and refreshed", "Physical bleeding", "Flashbacks or nightmares about the birth, avoidance, hypervigilance and difficulty bonding, lasting more than a month"]'::jsonb, 3, '✔ Flashbacks or nightmares about the birth, avoidance, hypervigilance and difficulty bonding, lasting more than a month: These intrusive and arousal symptoms distinguish PTSD from ordinary distress.

Why the other options are wrong:
✘ Elation and grandiosity: These suggest mania.
✘ Feeling relaxed and refreshed: Not features of PTSD.
✘ Physical bleeding: This is physical.'),
('Midwifery · Puerperium & Breastfeeding', 'After a traumatic birth, the recommended approach is to', '["Support women who want to talk about their experience and draw on family support rather than give routine single-session debriefing", "Give every woman one compulsory formal debriefing session", "Prescribe antipsychotics to all", "Refuse to discuss the birth"]'::jsonb, 0, '✔ Support women who want to talk about their experience and draw on family support rather than give routine single-session debriefing: Formal debriefing has not been shown to reduce psychological illness.

Why the other options are wrong:
✘ Give every woman one compulsory formal debriefing session: This is not recommended.
✘ Refuse to discuss the birth: Women should be able to talk if they wish.
✘ Prescribe antipsychotics to all: Not indicated.'),
('Midwifery · Puerperium & Breastfeeding', 'Tocophobia means', '["A morbid fear of childbirth", "Fear of breastfeeding", "Fear of the newborn baby", "Fear of hospitals in general"]'::jsonb, 0, '✔ A morbid fear of childbirth: It may lead to requests for caesarean section and is linked with previous trauma, abuse and poor support.

Why the other options are wrong:
✘ Fear of the newborn baby: That is not tocophobia.
✘ Fear of hospitals in general: That is not the specific meaning.
✘ Fear of breastfeeding: That is not tocophobia.'),
('Midwifery · Puerperium & Breastfeeding', 'Which is a recognised vulnerability factor for poor maternal mental health?', '["Strong social support", "Domestic abuse", "Good communication with staff", "Continuity of midwife care"]'::jsonb, 1, '✔ Domestic abuse: Abuse, poverty, poor housing, social isolation, language barriers and refugee status all increase risk.

Why the other options are wrong:
✘ Strong social support: Support is protective.
✘ Continuity of midwife care: This is supportive.
✘ Good communication with staff: This is protective.'),
('Midwifery · Puerperium & Breastfeeding', 'Which factors in labour help protect a woman''s emotional wellbeing?', '["Choice, a sense of control, one-to-one support and involvement in decisions", "Frequent changes of carer with no introduction", "Leaving her alone for long periods", "Making decisions without explanation"]'::jsonb, 0, '✔ Choice, a sense of control, one-to-one support and involvement in decisions: Feeling in control is linked with a more satisfying birth experience.

Why the other options are wrong:
✘ Leaving her alone for long periods: This increases fear and distress.
✘ Making decisions without explanation: This reduces her sense of control.
✘ Frequent changes of carer with no introduction: Continuity is helpful.'),
('Midwifery · Puerperium & Breastfeeding', 'The puerperium is sometimes called the ''fourth trimester'' because', '["It is an emotionally complex transition of physical, social and psychological adjustment to motherhood lasting about 6–8 weeks or more", "The baby is still in the uterus", "Women need no support during it", "It lasts exactly 3 months for all women"]'::jsonb, 0, '✔ It is an emotionally complex transition of physical, social and psychological adjustment to motherhood lasting about 6–8 weeks or more: Women commonly feel overwhelmed and oversensitive as they adjust.

Why the other options are wrong:
✘ The baby is still in the uterus: The baby is born.
✘ It lasts exactly 3 months for all women: Recovery varies.
✘ Women need no support during it: Support is very important.'),
('Midwifery · Puerperium & Breastfeeding', 'Which statement about breastfeeding and depression is correct?', '["Breastfeeding is the main cause of postnatal depression", "Breastfeeding does not cause depression, and stopping it does not cure depression", "Stopping breastfeeding cures depression", "All depressed mothers must stop breastfeeding"]'::jsonb, 1, '✔ Breastfeeding does not cause depression, and stopping it does not cure depression: Continuing to breastfeed may help maternal self-esteem and protect the baby.

Why the other options are wrong:
✘ All depressed mothers must stop breastfeeding: This is not true.
✘ Breastfeeding is the main cause of postnatal depression: There is no evidence.
✘ Stopping breastfeeding cures depression: There is no evidence.'),
('Midwifery · Puerperium & Breastfeeding', 'Mild to moderate postnatal depression is often best treated first with', '["Electroconvulsive therapy", "Immediate admission to hospital", "Psychological approaches such as listening visits, cognitive behavioural therapy or interpersonal therapy", "Antipsychotic injections"]'::jsonb, 2, '✔ Psychological approaches such as listening visits, cognitive behavioural therapy or interpersonal therapy: These are as effective as antidepressants for milder illness and avoid drug exposure.

Why the other options are wrong:
✘ Electroconvulsive therapy: This is for severe illness.
✘ Immediate admission to hospital: Not needed for mild illness.
✘ Antipsychotic injections: Not indicated.'),
('Midwifery · Puerperium & Breastfeeding', 'Untreated postnatal depression may affect the baby by', '["Making the baby grow faster", "Disturbing the mother–infant relationship and later social, emotional and cognitive development", "Causing jaundice", "Causing congenital heart disease"]'::jsonb, 1, '✔ Disturbing the mother–infant relationship and later social, emotional and cognitive development: Early detection and treatment protect both mother and child.

Why the other options are wrong:
✘ Causing jaundice: There is no link.
✘ Causing congenital heart disease: There is no link.
✘ Making the baby grow faster: There is no such effect.'),
('Midwifery · Puerperium & Breastfeeding', 'For women at high risk of severe postnatal illness, a good preventive plan includes', '["No contact until the 6-week check", "Routine progesterone injections", "Referral to a perinatal psychiatric team in pregnancy, a written plan shared with all carers and close daily contact in the first two weeks", "Advising her never to have children"]'::jsonb, 2, '✔ Referral to a perinatal psychiatric team in pregnancy, a written plan shared with all carers and close daily contact in the first two weeks: Proactive planning allows early detection and treatment during the period of greatest risk.

Why the other options are wrong:
✘ No contact until the 6-week check: Too late to detect early onset illness.
✘ Advising her never to have children: Not appropriate.
✘ Routine progesterone injections: Progesterone does not prevent postnatal depression or psychosis.'),
('Midwifery · Puerperium & Breastfeeding', 'In Kübler-Ross''s description, the first reaction to a loss is usually', '["Bargaining", "Acceptance", "Shock and denial", "Depression"]'::jsonb, 2, '✔ Shock and denial: This protective response gives the person a ''breathing space'' before the full reality is felt.

Why the other options are wrong:
✘ Acceptance: Acceptance or resolution comes later.
✘ Bargaining: Bargaining comes as awareness grows.
✘ Depression: Depression comes with full realisation.'),
('Midwifery · Puerperium & Breastfeeding', 'Which statement about the stages of grief is correct?', '["Grief always ends within two weeks", "Everyone passes through each stage exactly once in order", "People often move back and forth between stages rather than following a fixed order", "Anger is never part of grief"]'::jsonb, 2, '✔ People often move back and forth between stages rather than following a fixed order: Grief is individual; setbacks and anniversary reactions are common.

Why the other options are wrong:
✘ Everyone passes through each stage exactly once in order: Grief is not so tidy.
✘ Grief always ends within two weeks: It often takes much longer.
✘ Anger is never part of grief: Anger is common.'),
('Midwifery · Puerperium & Breastfeeding', 'A classic study comparing grief after miscarriage, stillbirth and neonatal death found that', '["Grief is greatest after the shortest pregnancies always", "Miscarriage causes no grief", "Only neonatal death causes grief", "There was no significant difference in the severity of the mothers'' grief"]'::jsonb, 3, '✔ There was no significant difference in the severity of the mothers'' grief: The developing mother–baby relationship means every loss may be grieved deeply.

Why the other options are wrong:
✘ Miscarriage causes no grief: Many women grieve miscarriage deeply.
✘ Only neonatal death causes grief: Grief follows all types of loss.
✘ Grief is greatest after the shortest pregnancies always: No such pattern was found.'),
('Midwifery · Puerperium & Breastfeeding', 'When talking to a woman who has had an early pregnancy loss, the preferred term is', '["Products of conception", "Miscarriage", "Spontaneous abortion", "Failed pregnancy"]'::jsonb, 1, '✔ Miscarriage: ''Abortion'' implies deliberate interference and can be hurtful to a grieving mother.

Why the other options are wrong:
✘ Spontaneous abortion: This is accurate medically but may distress parents.
✘ Failed pregnancy: This can sound like blame.
✘ Products of conception: This is impersonal.'),
('Midwifery · Puerperium & Breastfeeding', 'Research on recovery after stillbirth found mothers coped better when they', '["Were discharged immediately without discussion", "Never saw the baby", "Could decide how long to keep their baby with them and had mementoes", "Waited a long time between knowing the baby had died and giving birth"]'::jsonb, 2, '✔ Could decide how long to keep their baby with them and had mementoes: Control and memories support healthy grieving.

Why the other options are wrong:
✘ Never saw the baby: Many later regret not seeing their baby.
✘ Waited a long time between knowing the baby had died and giving birth: A long delay made recovery harder.
✘ Were discharged immediately without discussion: Support and information are important.'),
('Midwifery · Puerperium & Breastfeeding', 'Creating memories for bereaved parents may include', '["Avoiding mention of the baby", "Photographs, footprints, a lock of hair, the name band and cot card, with the parents'' consent", "Telling parents not to name the baby", "Removing all reminders of the baby without asking"]'::jsonb, 1, '✔ Photographs, footprints, a lock of hair, the name band and cot card, with the parents'' consent: These give tangible evidence of the baby''s life and support grieving.

Why the other options are wrong:
✘ Removing all reminders of the baby without asking: This can harm grieving.
✘ Telling parents not to name the baby: Naming emphasises the baby''s reality.
✘ Avoiding mention of the baby: Use the baby''s name.'),
('Midwifery · Puerperium & Breastfeeding', 'Regarding contact with a stillborn baby, midwives should', '["Decide for the parents without asking", "Insist that every parent holds the baby", "Never offer contact", "Offer and gently encourage contact while respecting the parents'' choice"]'::jsonb, 3, '✔ Offer and gently encourage contact while respecting the parents'' choice: Research found a third of mothers wished they had been encouraged more.

Why the other options are wrong:
✘ Insist that every parent holds the baby: Contact should never be forced.
✘ Never offer contact: Many parents value it.
✘ Decide for the parents without asking: Parents should make the decision.'),
('Midwifery · Puerperium & Breastfeeding', 'Fathers who lose a baby often', '["Need no support from midwives", "Do not grieve at all", "Hide their grief, return to work early or use alcohol or tobacco, so their needs may be overlooked", "Always cry openly more than mothers"]'::jsonb, 2, '✔ Hide their grief, return to work early or use alcohol or tobacco, so their needs may be overlooked: Men often feel they must support their partner; they also need care.

Why the other options are wrong:
✘ Do not grieve at all: Fathers grieve too.
✘ Always cry openly more than mothers: Many fathers hide their grief.
✘ Need no support from midwives: They should be offered support.'),
('Midwifery · Puerperium & Breastfeeding', 'Why may grandparents be strongly affected by the loss of a baby?', '["They are responsible for the loss", "They are never affected", "They grieve for the baby and also feel unable to protect their own child from pain", "They have no relationship to the baby"]'::jsonb, 2, '✔ They grieve for the baby and also feel unable to protect their own child from pain: Their sense of family continuity is also threatened.

Why the other options are wrong:
✘ They are never affected: Grandparents often grieve deeply.
✘ They are responsible for the loss: There is no blame.
✘ They have no relationship to the baby: They have a family bond.'),
('Midwifery · Puerperium & Breastfeeding', 'Siblings of a baby who has died should generally be', '["Told the truth in words appropriate to their age", "Never told anything", "Told the baby went on holiday", "Kept away from the family for months"]'::jsonb, 0, '✔ Told the truth in words appropriate to their age: ''Protecting'' them by hiding the truth can lead to unhealthy grieving and family difficulties.

Why the other options are wrong:
✘ Never told anything: Secrecy can cause long-term problems.
✘ Told the baby went on holiday: Such stories confuse children.
✘ Kept away from the family for months: They need family support.'),
('Midwifery · Puerperium & Breastfeeding', 'Grief after relinquishing a baby for adoption is characteristically', '["Always resolved within a month", "Absent because the decision was voluntary", "Delayed and often unresolved because the child may make contact later", "Identical to grief after a death"]'::jsonb, 2, '✔ Delayed and often unresolved because the child may make contact later: The mother cannot fully accept the loss when reunion remains possible.

Why the other options are wrong:
✘ Absent because the decision was voluntary: Many mothers feel they had no real choice and grieve.
✘ Always resolved within a month: It often persists for years.
✘ Identical to grief after a death: It differs in timing and resolution.'),
('Midwifery · Puerperium & Breastfeeding', 'A woman whose baby has an unexpected disability may need to grieve because', '["She did something wrong", "The baby has died", "Disability is always fatal", "She has lost the baby she expected before she can relate to the real baby"]'::jsonb, 3, '✔ She has lost the baby she expected before she can relate to the real baby: Honest, clear communication helps her begin this adjustment.

Why the other options are wrong:
✘ The baby has died: The baby is alive.
✘ Disability is always fatal: Many conditions allow a healthy life.
✘ She did something wrong: There is no blame.'),
('Midwifery · Puerperium & Breastfeeding', 'The term ''inside baby'' refers to', '["A baby who dies in utero", "The placenta", "A twin hidden behind the other twin", "The idealised baby a mother imagines during pregnancy, which differs from the real ''outside baby''"]'::jsonb, 3, '✔ The idealised baby a mother imagines during pregnancy, which differs from the real ''outside baby'': Even in healthy births mothers may briefly grieve the imagined baby.

Why the other options are wrong:
✘ A baby who dies in utero: That is an intrauterine death.
✘ A twin hidden behind the other twin: Not the meaning.
✘ The placenta: Not the meaning.'),
('Midwifery · Puerperium & Breastfeeding', 'A midwife caring for a bereaved family should know that', '["Staff support is unnecessary after a loss", "Professionals should never feel upset", "Crying with parents is always unprofessional", "Caring for bereaved families has an emotional cost, and debriefing, supervision and support for staff are important"]'::jsonb, 3, '✔ Caring for bereaved families has an emotional cost, and debriefing, supervision and support for staff are important: Recognising the costs of caring helps prevent burnout.

Why the other options are wrong:
✘ Professionals should never feel upset: Strong feelings are normal.
✘ Crying with parents is always unprofessional: Many parents appreciate shared emotion as long as care continues.
✘ Staff support is unnecessary after a loss: Support is important.'),
('Midwifery · Puerperium & Breastfeeding', 'Good record keeping is especially important after a perinatal loss because', '["It replaces the need to talk to parents", "Different staff can see what has been discussed and decided, ensuring consistent care", "Parents are not allowed to see records", "It is only needed for statistics"]'::jsonb, 1, '✔ Different staff can see what has been discussed and decided, ensuring consistent care: Consistency avoids distressing parents with repeated questions.

Why the other options are wrong:
✘ It replaces the need to talk to parents: Records support, not replace, communication.
✘ Parents are not allowed to see records: Parents may ask to see records.
✘ It is only needed for statistics: It is essential for care.'),
('Midwifery · Puerperium & Breastfeeding', 'Before a post-mortem examination of a baby, the parents must', '["Receive clear information and give informed consent", "Be pressured into agreeing", "Pay a fee before it can be offered", "Not be told"]'::jsonb, 0, '✔ Receive clear information and give informed consent: Guidelines exist to prevent past abuses such as retention of organs without consent.

Why the other options are wrong:
✘ Not be told: Consent is required.
✘ Be pressured into agreeing: Consent must be voluntary.
✘ Pay a fee before it can be offered: This is not a condition.'),
('Midwifery · Puerperium & Breastfeeding', 'Infertility is described as a form of loss because', '["The couple grieve for the hopes and expectations of a child they have not been able to conceive", "It only affects women", "It never causes distress", "A baby has died"]'::jsonb, 0, '✔ The couple grieve for the hopes and expectations of a child they have not been able to conceive: Repeated treatment cycles can bring a roller-coaster of hope and despair.

Why the other options are wrong:
✘ A baby has died: There may be no pregnancy.
✘ It never causes distress: It often causes deep distress.
✘ It only affects women: Both partners may grieve.'),
('Midwifery · Puerperium & Breastfeeding', 'Termination of pregnancy for fetal abnormality may cause conflicting emotions because', '["Parents always feel only relief", "No grief is possible after a termination", "The pregnancy was usually wanted, and the parents may feel guilt and fear of recurrence", "It is always a minor event"]'::jsonb, 2, '✔ The pregnancy was usually wanted, and the parents may feel guilt and fear of recurrence: These feelings can complicate grieving, so support is needed.

Why the other options are wrong:
✘ Parents always feel only relief: Feelings are usually mixed.
✘ It is always a minor event: It is a major emotional and physical event.
✘ No grief is possible after a termination: Grief is common.'),
('Midwifery · Puerperium & Breastfeeding', 'The universal purpose of mourning rituals across cultures is to', '["Strengthen links and support among those who remain", "Punish the bereaved", "Prevent people from crying", "Make people forget the dead quickly"]'::jsonb, 0, '✔ Strengthen links and support among those who remain: Customs differ, but they bring people together around the bereaved.

Why the other options are wrong:
✘ Make people forget the dead quickly: Remembering is part of healthy grief.
✘ Prevent people from crying: Rituals often allow expression of grief.
✘ Punish the bereaved: This is not their purpose.'),
('Midwifery · Family Planning & Reproductive Health', 'Contraceptive advice after birth should ideally be given', '["Within the first week after birth, and can start in pregnancy", "Never by midwives", "Only if the woman asks", "Only at the 6-month check"]'::jsonb, 0, '✔ Within the first week after birth, and can start in pregnancy: Ovulation can return early, especially in women not breastfeeding, so discussion should not be delayed.

Why the other options are wrong:
✘ Only at the 6-month check: Too late; she may already be pregnant.
✘ Only if the woman asks: Midwives should raise it proactively.
✘ Never by midwives: Giving family planning advice is part of the midwife''s role.'),
('Midwifery · Family Planning & Reproductive Health', 'Out of 100 sexually active women using no contraception, about how many become pregnant within a year?', '["None", "80–90", "10", "1–2"]'::jsonb, 1, '✔ 80–90: This shows how important effective contraception is for women who wish to avoid pregnancy.

Why the other options are wrong:
✘ 1–2: This is closer to failure with effective methods.
✘ 10: Too low.
✘ None: Pregnancy is very likely without contraception.'),
('Midwifery · Family Planning & Reproductive Health', 'The main mode of action of the combined oral contraceptive pill is', '["Blocking the fallopian tubes permanently", "Causing an early miscarriage", "Preventing ovulation by suppressing FSH and LH", "Killing sperm in the vagina"]'::jsonb, 2, '✔ Preventing ovulation by suppressing FSH and LH: Thickened mucus and a thin endometrium add further protection.

Why the other options are wrong:
✘ Killing sperm in the vagina: That is spermicide.
✘ Blocking the fallopian tubes permanently: That is sterilisation.
✘ Causing an early miscarriage: It prevents ovulation.'),
('Midwifery · Family Planning & Reproductive Health', 'Which is a benefit of the combined oral contraceptive pill?', '["Protection against all sexually transmitted infections", "Increased milk supply in breastfeeding mothers", "No risk of venous thrombosis", "Reduced risk of ovarian and endometrial cancer with long-term use"]'::jsonb, 3, '✔ Reduced risk of ovarian and endometrial cancer with long-term use: It also gives lighter, more regular, less painful periods.

Why the other options are wrong:
✘ Protection against all sexually transmitted infections: Only barrier methods protect against STIs.
✘ No risk of venous thrombosis: It slightly raises the risk.
✘ Increased milk supply in breastfeeding mothers: Oestrogen reduces milk supply.'),
('Midwifery · Family Planning & Reproductive Health', 'Which is a contraindication to the combined oral contraceptive pill?', '["Acne", "A history of venous thromboembolism", "Being under 25 years old", "Painful periods"]'::jsonb, 1, '✔ A history of venous thromboembolism: Oestrogen increases clotting risk, so previous VTE makes the combined pill unsuitable.

Why the other options are wrong:
✘ Painful periods: The pill may help painful periods.
✘ Acne: The pill may improve acne.
✘ Being under 25 years old: Age alone is not a contraindication.'),
('Midwifery · Family Planning & Reproductive Health', 'Which combination makes the combined pill unsuitable?', '["Heavy periods", "Non-smoker aged 22", "Smoking in a woman over 35 years old", "Regular exercise"]'::jsonb, 2, '✔ Smoking in a woman over 35 years old: Smoking with age greatly increases the risk of heart attack and stroke with oestrogen.

Why the other options are wrong:
✘ Non-smoker aged 22: No contraindication.
✘ Regular exercise: Not a contraindication.
✘ Heavy periods: The pill can help.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman who is not breastfeeding wants the combined pill after birth. When should it usually be started?', '["From day 21 after birth", "On the day of birth", "Never after a pregnancy", "After 6 months"]'::jsonb, 0, '✔ From day 21 after birth: Waiting allows the very high postnatal clotting risk to fall, while still starting before ovulation returns.

Why the other options are wrong:
✘ On the day of birth: The thrombosis risk is highest immediately after birth.
✘ After 6 months: She may conceive before then.
✘ Never after a pregnancy: It can be used.'),
('Midwifery · Family Planning & Reproductive Health', 'The combined pill is generally not recommended for breastfeeding mothers in the early months because it', '["Reduces milk supply", "Causes the baby to grow too fast", "Is ineffective in breastfeeding women", "Must be taken twice daily"]'::jsonb, 0, '✔ Reduces milk supply: Oestrogen interferes with lactation, especially before it is well established.

Why the other options are wrong:
✘ Is ineffective in breastfeeding women: It is effective.
✘ Causes the baby to grow too fast: Not the reason.
✘ Must be taken twice daily: That is not the reason.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman on the combined pill has missed one pill. She should', '["Take the missed pill as soon as she remembers and continue as normal, with no extra precautions needed", "Stop the pill for a week", "Take three pills at once", "Use emergency contraception immediately in every case"]'::jsonb, 0, '✔ Take the missed pill as soon as she remembers and continue as normal, with no extra precautions needed: A single missed pill does not usually reduce protection.

Why the other options are wrong:
✘ Stop the pill for a week: This would increase pregnancy risk.
✘ Use emergency contraception immediately in every case: Not needed for one missed pill alone.
✘ Take three pills at once: Not needed.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman has missed two or more combined pills. She should take the most recent pill and', '["Do nothing more", "Use condoms or avoid sex until she has taken 7 active pills in a row, and seek advice about emergency contraception", "Take all the missed pills at once and ignore them", "Stop the pack permanently"]'::jsonb, 1, '✔ Use condoms or avoid sex until she has taken 7 active pills in a row, and seek advice about emergency contraception: Ovulation may occur if the pill-free interval is lengthened.

Why the other options are wrong:
✘ Do nothing more: Protection may be lost.
✘ Stop the pack permanently: This increases risk.
✘ Take all the missed pills at once and ignore them: She takes only the most recent one.'),
('Midwifery · Family Planning & Reproductive Health', 'Which drug reduces the effectiveness of the combined pill?', '["Rifampicin", "Amoxicillin", "Folic acid", "Paracetamol"]'::jsonb, 0, '✔ Rifampicin: As a liver enzyme inducer it increases breakdown of the hormones; additional contraception is needed.

Why the other options are wrong:
✘ Paracetamol: It does not interact.
✘ Amoxicillin: Ordinary antibiotics no longer require extra precautions.
✘ Folic acid: No interaction.'),
('Midwifery · Family Planning & Reproductive Health', 'The progestogen-only pill is suitable for breastfeeding mothers because it', '["Increases the baby''s weight gain", "Contains high-dose oestrogen", "Must be stopped during breastfeeding", "Does not reduce milk supply and very little reaches the baby"]'::jsonb, 3, '✔ Does not reduce milk supply and very little reaches the baby: It is safe to start from day 21 after birth.

Why the other options are wrong:
✘ Contains high-dose oestrogen: It contains no oestrogen.
✘ Must be stopped during breastfeeding: It is suitable.
✘ Increases the baby''s weight gain: Not the reason.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman taking a traditional (older) progestogen-only pill is late with a pill. She is considered to have missed it if she is more than', '["24 hours late", "12 hours late", "7 days late", "3 hours late"]'::jsonb, 3, '✔ 3 hours late: Older POPs depend on mucus effects that wear off quickly.

Why the other options are wrong:
✘ 24 hours late: Too long for older POPs.
✘ 7 days late: Far too long.
✘ 12 hours late: This applies to desogestrel POP.'),
('Midwifery · Family Planning & Reproductive Health', 'The desogestrel progestogen-only pill (e.g. Cerazette) differs from older POPs because it', '["Contains oestrogen", "Has no effect on ovulation", "Stops ovulation in most women and allows a 12-hour window for a late pill", "Is taken only once a week"]'::jsonb, 2, '✔ Stops ovulation in most women and allows a 12-hour window for a late pill: Its stronger action gives more leeway.

Why the other options are wrong:
✘ Contains oestrogen: It contains no oestrogen.
✘ Is taken only once a week: It is taken daily.
✘ Has no effect on ovulation: It suppresses ovulation.'),
('Midwifery · Family Planning & Reproductive Health', 'The commonest reason women stop progestogen-only methods is', '["Breast enlargement", "Weight loss", "Irregular or unpredictable bleeding", "Increased fertility"]'::jsonb, 2, '✔ Irregular or unpredictable bleeding: Counselling beforehand helps women continue.

Why the other options are wrong:
✘ Weight loss: Weight loss is not typical.
✘ Increased fertility: Not a side effect.
✘ Breast enlargement: Not the main reason.'),
('Midwifery · Family Planning & Reproductive Health', 'Depot medroxyprogesterone acetate (Depo-Provera) is given', '["As a vaginal ring", "As 150 mg by deep intramuscular injection every 12 weeks", "Once every 5 years", "Orally every day"]'::jsonb, 1, '✔ As 150 mg by deep intramuscular injection every 12 weeks: This long-acting method is more than 99% effective.

Why the other options are wrong:
✘ Orally every day: That describes pills.
✘ Once every 5 years: That is closer to an IUS.
✘ As a vaginal ring: That is a different method.'),
('Midwifery · Family Planning & Reproductive Health', 'A disadvantage of depot medroxyprogesterone acetate for a woman who wants another baby soon is that', '["It must be removed surgically", "It causes twins", "Return of fertility may be delayed for up to 18 months after stopping", "Fertility never returns"]'::jsonb, 2, '✔ Return of fertility may be delayed for up to 18 months after stopping: It is not ideal for women planning a pregnancy soon.

Why the other options are wrong:
✘ Fertility never returns: It does return.
✘ It causes twins: It does not.
✘ It must be removed surgically: It is an injection; nothing is removed.'),
('Midwifery · Family Planning & Reproductive Health', 'Long-term use of depot medroxyprogesterone acetate may cause', '["Heavy periods in all users", "Reduced bone mineral density, which recovers after stopping", "Increased bone density", "Kidney stones"]'::jsonb, 1, '✔ Reduced bone mineral density, which recovers after stopping: Low oestrogen levels cause this, so it is used cautiously in teenagers.

Why the other options are wrong:
✘ Increased bone density: The opposite occurs.
✘ Heavy periods in all users: Amenorrhoea is common with long use.
✘ Kidney stones: Not a recognised effect.'),
('Midwifery · Family Planning & Reproductive Health', 'The contraceptive implant (Nexplanon) is', '["Effective for 3 months only", "A single progestogen rod inserted under the skin of the inner upper arm, effective for 3 years", "A copper device in the uterus", "A monthly injection"]'::jsonb, 1, '✔ A single progestogen rod inserted under the skin of the inner upper arm, effective for 3 years: It is almost 100% effective and fertility returns quickly after removal.

Why the other options are wrong:
✘ A copper device in the uterus: That is an IUD.
✘ A monthly injection: Not an implant.
✘ Effective for 3 months only: It lasts 3 years.'),
('Midwifery · Family Planning & Reproductive Health', 'The most common problem with the progestogen implant is', '["Irregular bleeding", "Pregnancy failure in most users", "Increased milk supply", "Severe weight loss"]'::jsonb, 0, '✔ Irregular bleeding: Only some users become amenorrhoeic; counselling helps continuation.

Why the other options are wrong:
✘ Pregnancy failure in most users: It is highly effective.
✘ Severe weight loss: Not typical.
✘ Increased milk supply: Not a recognised effect.'),
('Midwifery · Family Planning & Reproductive Health', 'How does the copper intrauterine device work?', '["Copper and an inflammatory response are toxic to sperm and ova and make the endometrium hostile to implantation", "It blocks the fallopian tubes", "It releases oestrogen to stop ovulation", "It kills sperm in the vagina only"]'::jsonb, 0, '✔ Copper and an inflammatory response are toxic to sperm and ova and make the endometrium hostile to implantation: It is over 99% effective and lasts 5–10 years.

Why the other options are wrong:
✘ It releases oestrogen to stop ovulation: The copper IUD has no hormones.
✘ It blocks the fallopian tubes: It sits in the uterus.
✘ It kills sperm in the vagina only: It acts in the uterus.'),
('Midwifery · Family Planning & Reproductive Health', 'After birth, an IUD or IUS is usually inserted', '["Only after 1 year", "From 4 weeks after vaginal or caesarean birth (or within 48 hours of birth)", "On day 3 after birth", "Only before the first pregnancy"]'::jsonb, 1, '✔ From 4 weeks after vaginal or caesarean birth (or within 48 hours of birth): Waiting allows the uterus to involute and reduces expulsion and perforation risk.

Why the other options are wrong:
✘ On day 3 after birth: This is in the period usually avoided.
✘ Only after 1 year: Not necessary.
✘ Only before the first pregnancy: It can be used after birth.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman with a copper IUD thinks she may be pregnant. She should seek early advice mainly because', '["She must stop breastfeeding", "There is a higher proportion of ectopic pregnancies and an increased risk of miscarriage", "The IUD always causes birth defects", "Pregnancy is impossible with an IUD"]'::jsonb, 1, '✔ There is a higher proportion of ectopic pregnancies and an increased risk of miscarriage: Early review allows ectopic pregnancy to be excluded and the device to be removed if appropriate.

Why the other options are wrong:
✘ The IUD always causes birth defects: There is no evidence of teratogenicity.
✘ Pregnancy is impossible with an IUD: Failure, though rare, can occur.
✘ She must stop breastfeeding: Irrelevant.'),
('Midwifery · Family Planning & Reproductive Health', 'The levonorgestrel intrauterine system (IUS) commonly causes', '["Heavier, more painful periods than the copper IUD", "Ovarian cysts in all users", "Infertility after removal", "Lighter periods and often amenorrhoea after initial irregular bleeding"]'::jsonb, 3, '✔ Lighter periods and often amenorrhoea after initial irregular bleeding: The progestogen thins the endometrium; it is also used to treat heavy periods.

Why the other options are wrong:
✘ Heavier, more painful periods than the copper IUD: The copper IUD tends to cause heavier periods.
✘ Ovarian cysts in all users: Not typical.
✘ Infertility after removal: Fertility returns.'),
('Midwifery · Family Planning & Reproductive Health', 'Which lubricant should be avoided with latex condoms?', '["Oil-based lubricants", "Water-based lubricants", "Saliva-free lubricant gels", "Silicone-free water gels"]'::jsonb, 0, '✔ Oil-based lubricants: Oils damage latex and can cause the condom to break; water-based lubricants are safe.

Why the other options are wrong:
✘ Water-based lubricants: These are safe.
✘ Silicone-free water gels: These are safe.
✘ Saliva-free lubricant gels: Not the issue.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman using a diaphragm should leave it in place after the last intercourse for at least', '["30 minutes", "6 hours", "5 minutes", "7 days"]'::jsonb, 1, '✔ 6 hours: This allows time for sperm in the vagina to die.

Why the other options are wrong:
✘ 5 minutes: Too short.
✘ 30 minutes: Too short.
✘ 7 days: Too long.'),
('Midwifery · Family Planning & Reproductive Health', 'After childbirth, a diaphragm should be refitted', '["On the day of birth", "Never, the old one will fit", "At about 6 weeks postnatally, as the size may have changed", "Only after the next pregnancy"]'::jsonb, 2, '✔ At about 6 weeks postnatally, as the size may have changed: Vaginal and pelvic floor tone change after birth.

Why the other options are wrong:
✘ Never, the old one will fit: Size may change.
✘ On the day of birth: Too early.
✘ Only after the next pregnancy: It should be checked now.'),
('Midwifery · Family Planning & Reproductive Health', 'Which is the most effective method of emergency contraception?', '["Douching the vagina", "Coitus interruptus", "Levonorgestrel pill taken after 5 days", "A copper IUD inserted within 5 days of unprotected sex"]'::jsonb, 3, '✔ A copper IUD inserted within 5 days of unprotected sex: Its failure rate is under 1%, and it can then be kept as ongoing contraception.

Why the other options are wrong:
✘ Levonorgestrel pill taken after 5 days: Levonorgestrel is licensed up to 72 hours.
✘ Douching the vagina: This is not effective.
✘ Coitus interruptus: This is not emergency contraception.'),
('Midwifery · Family Planning & Reproductive Health', 'Levonorgestrel 1.5 mg emergency contraception should be taken within', '["7 days", "Only before sex", "1 month", "72 hours of unprotected sex, the earlier the better"]'::jsonb, 3, '✔ 72 hours of unprotected sex, the earlier the better: It is about 95% effective if taken within 24 hours, falling with time.

Why the other options are wrong:
✘ 7 days: Too late.
✘ 1 month: Far too late.
✘ Only before sex: It is taken after sex.'),
('Midwifery · Family Planning & Reproductive Health', 'Ulipristal acetate (ellaOne) emergency contraception can be taken up to', '["10 days", "3 weeks", "120 hours (5 days) after unprotected sex", "12 hours"]'::jsonb, 2, '✔ 120 hours (5 days) after unprotected sex: It delays ovulation and is at least as effective as levonorgestrel.

Why the other options are wrong:
✘ 12 hours: Too short.
✘ 10 days: Too long.
✘ 3 weeks: Too long.'),
('Midwifery · Family Planning & Reproductive Health', 'Sperm can survive in the female genital tract for up to about', '["30 days", "6 months", "7 days", "1 hour"]'::jsonb, 2, '✔ 7 days: This is why intercourse several days before ovulation can lead to pregnancy.

Why the other options are wrong:
✘ 1 hour: Too short.
✘ 30 days: Too long.
✘ 6 months: Far too long.'),
('Midwifery · Family Planning & Reproductive Health', 'In the cervical mucus (Billings) method, the fertile mucus near ovulation is', '["Clear, wet, slippery and stretchy like raw egg white", "Blood-stained only", "Absent", "Thick, sticky and opaque"]'::jsonb, 0, '✔ Clear, wet, slippery and stretchy like raw egg white: This mucus helps sperm survive; the last day of it is the peak day.

Why the other options are wrong:
✘ Thick, sticky and opaque: This is less fertile mucus.
✘ Absent: Dryness follows menstruation or ovulation.
✘ Blood-stained only: This is not fertile mucus.'),
('Midwifery · Family Planning & Reproductive Health', 'The rise in basal body temperature used in natural family planning is caused by', '["Oestrogen before ovulation", "Oxytocin", "Progesterone from the corpus luteum after ovulation", "Prolactin"]'::jsonb, 2, '✔ Progesterone from the corpus luteum after ovulation: The temperature rises by about 0.2 °C and stays up until the next period.

Why the other options are wrong:
✘ Oestrogen before ovulation: Oestrogen does not cause this rise.
✘ Prolactin: Not the cause.
✘ Oxytocin: Not the cause.'),
('Midwifery · Family Planning & Reproductive Health', 'Using the calendar method with a shortest cycle of 26 days and longest of 30 days, the fertile time is from', '["Day 14 only", "Day 1 to day 7", "Day 5 to day 19", "Day 20 to day 30"]'::jsonb, 2, '✔ Day 5 to day 19: First fertile day = 26 − 21 = 5; last fertile day = 30 − 11 = 19.

Why the other options are wrong:
✘ Day 1 to day 7: Incorrect calculation.
✘ Day 14 only: Fertility spans several days.
✘ Day 20 to day 30: Incorrect calculation.'),
('Midwifery · Family Planning & Reproductive Health', 'The lactational amenorrhoea method (LAM) is over 98% effective only if', '["Her periods have returned", "She breastfeeds only at night", "The baby is under 6 months, the mother has no periods, and she is fully or nearly fully breastfeeding day and night", "The baby is under 2 years and she gives some formula"]'::jsonb, 2, '✔ The baby is under 6 months, the mother has no periods, and she is fully or nearly fully breastfeeding day and night: If any one condition changes, another method is needed.

Why the other options are wrong:
✘ The baby is under 2 years and she gives some formula: Mixed feeding reduces protection.
✘ She breastfeeds only at night: Frequent day and night feeds are needed.
✘ Her periods have returned: Return of menses means LAM no longer applies.'),
('Midwifery · Family Planning & Reproductive Health', 'Coitus interruptus is not a reliable contraceptive mainly because', '["It causes infertility", "It requires a prescription", "It always prevents pregnancy", "Sperm may be present in fluid released before ejaculation and it depends on great self-control"]'::jsonb, 3, '✔ Sperm may be present in fluid released before ejaculation and it depends on great self-control: Couples using it should know about emergency contraception.

Why the other options are wrong:
✘ It always prevents pregnancy: It often fails.
✘ It causes infertility: It does not.
✘ It requires a prescription: It does not.'),
('Midwifery · Family Planning & Reproductive Health', 'The failure rate of female sterilisation is about', '["1 in 2000", "1 in 200", "1 in 2", "Zero"]'::jsonb, 1, '✔ 1 in 200: Women should be counselled that it is permanent and seek urgent help if pregnancy is suspected because of ectopic risk.

Why the other options are wrong:
✘ 1 in 2: Far too high.
✘ Zero: No method is perfect.
✘ 1 in 2000: That is closer to vasectomy.'),
('Midwifery · Family Planning & Reproductive Health', 'After a vasectomy, a couple should', '["Stop contraception the same day", "Stop contraception after 1 day", "Use other contraception until semen tests confirm there are no sperm, usually about 12 weeks later", "Never use contraception again without testing"]'::jsonb, 2, '✔ Use other contraception until semen tests confirm there are no sperm, usually about 12 weeks later: Sperm remain in the tubes beyond the cut for some time.

Why the other options are wrong:
✘ Stop contraception the same day: Sperm can still be present.
✘ Stop contraception after 1 day: Too early.
✘ Never use contraception again without testing: Testing must confirm success.'),
('Midwifery · Family Planning & Reproductive Health', 'Sterilisation at the time of caesarean section should be considered carefully because', '["It must always be done at caesarean", "The decision is permanent and should be made with counselling well before the operation to avoid later regret", "It is easily reversed on the NHS", "It improves milk supply"]'::jsonb, 1, '✔ The decision is permanent and should be made with counselling well before the operation to avoid later regret: Rushed decisions around birth carry a higher risk of regret.

Why the other options are wrong:
✘ It is easily reversed on the NHS: Reversal is difficult and rarely available.
✘ It must always be done at caesarean: It is optional.
✘ It improves milk supply: No effect.'),
('Midwifery · Family Planning & Reproductive Health', 'Which method protects against sexually transmitted infections as well as pregnancy?', '["The condom", "The copper IUD", "The combined pill", "The contraceptive implant"]'::jsonb, 0, '✔ The condom: Barrier methods reduce STI transmission; hormonal methods and IUDs do not.

Why the other options are wrong:
✘ The combined pill: No STI protection.
✘ The contraceptive implant: No STI protection.
✘ The copper IUD: No STI protection.'),
('Midwifery · Family Planning & Reproductive Health', 'Long-acting reversible contraception (LARC) includes', '["Female sterilisation", "Injections, implants, copper IUDs and the levonorgestrel IUS", "The combined pill", "Condoms and diaphragms"]'::jsonb, 1, '✔ Injections, implants, copper IUDs and the levonorgestrel IUS: These need administering less than once a month and are very effective because they do not depend on daily use.

Why the other options are wrong:
✘ Condoms and diaphragms: These are barrier methods used at each act.
✘ The combined pill: It is taken daily.
✘ Female sterilisation: This is permanent, not reversible.'),
('Midwifery · Family Planning & Reproductive Health', 'The FSH and LH computerised fertility monitor (e.g. Persona) is', '["Ideal from the day of birth", "A form of hormonal pill", "More effective than the implant", "Not recommended as contraception during breastfeeding"]'::jsonb, 3, '✔ Not recommended as contraception during breastfeeding: Hormone patterns are altered during lactation; two normal cycles are advised before use.

Why the other options are wrong:
✘ Ideal from the day of birth: Not recommended in lactation.
✘ A form of hormonal pill: It is a urine-testing device.
✘ More effective than the implant: It is less effective.'),
('Midwifery · Care of the Newborn', 'The main purpose of the midwife''s examination of the newborn is to', '["Replace all later checks", "Distinguish the healthy baby from one who needs referral to a medical practitioner", "Make a final medical diagnosis of every condition", "Decide on surgery"]'::jsonb, 1, '✔ Distinguish the healthy baby from one who needs referral to a medical practitioner: The midwife screens and refers; she does not make medical diagnoses, but must know abnormal findings well.

Why the other options are wrong:
✘ Make a final medical diagnosis of every condition: That is the doctor''s role after referral.
✘ Replace all later checks: Later examinations are still needed.
✘ Decide on surgery: Surgery is a medical decision.'),
('Midwifery · Care of the Newborn', 'Before examining a newborn baby, the midwife should first', '["Read the mother''s records, explain the examination and obtain the mother''s consent", "Remove the baby from the mother without explanation", "Give vitamin K", "Bath the baby"]'::jsonb, 0, '✔ Read the mother''s records, explain the examination and obtain the mother''s consent: Previous pregnancy, birth and scan findings guide the examination, and consent is required.

Why the other options are wrong:
✘ Remove the baby from the mother without explanation: Parents should be present and informed.
✘ Bath the baby: Not needed before examination.
✘ Give vitamin K: Vitamin K is separate and needs consent.'),
('Midwifery · Care of the Newborn', 'Blue hands and feet in an otherwise pink, well baby on the first day indicate', '["Acrocyanosis, a normal finding as blood is diverted to vital organs", "Central cyanosis requiring urgent referral", "Jaundice", "Severe anaemia"]'::jsonb, 0, '✔ Acrocyanosis, a normal finding as blood is diverted to vital organs: It is common and harmless, unlike central cyanosis.

Why the other options are wrong:
✘ Central cyanosis requiring urgent referral: Central cyanosis affects the tongue and lips.
✘ Severe anaemia: Not indicated.
✘ Jaundice: Jaundice is yellow.'),
('Midwifery · Care of the Newborn', 'The most reliable place to look for central cyanosis in a dark-skinned baby is the', '["Hands", "Scalp hair", "Tongue and oral mucous membranes", "Soles of the feet"]'::jsonb, 2, '✔ Tongue and oral mucous membranes: These are not pigmented, so blueness is visible.

Why the other options are wrong:
✘ Soles of the feet: Peripheral areas may be blue normally.
✘ Hands: Peripheral areas may be blue normally.
✘ Scalp hair: Not useful.'),
('Midwifery · Care of the Newborn', 'A capillary refill time longer than 2 seconds in a newborn suggests', '["Poor peripheral perfusion, as from blood loss, cold or infection", "Normal perfusion", "Overhydration", "Excellent cardiac function"]'::jsonb, 0, '✔ Poor peripheral perfusion, as from blood loss, cold or infection: It should prompt further assessment.

Why the other options are wrong:
✘ Normal perfusion: Normal refill is 2 seconds or less.
✘ Overhydration: Not usually.
✘ Excellent cardiac function: Not indicated.'),
('Midwifery · Care of the Newborn', 'Jaundice appearing within the first 24 hours of life should be', '["Reviewed at 6 weeks", "Ignored as physiological", "Reported immediately as it is pathological, usually due to haemolysis", "Treated only with water feeds"]'::jsonb, 2, '✔ Reported immediately as it is pathological, usually due to haemolysis: Early jaundice can rise quickly to dangerous levels.

Why the other options are wrong:
✘ Ignored as physiological: Physiological jaundice appears after 24 hours.
✘ Treated only with water feeds: Not appropriate.
✘ Reviewed at 6 weeks: Far too late.'),
('Midwifery · Care of the Newborn', 'Oxygen saturation in a healthy baby in the first 24 hours should be about', '["70%", "80%", "95% or above", "50%"]'::jsonb, 2, '✔ 95% or above: Lower values may indicate respiratory or cardiac disease.

Why the other options are wrong:
✘ 70%: Too low.
✘ 50%: Far too low.
✘ 80%: Too low.'),
('Midwifery · Care of the Newborn', 'A bluish face with tiny pinpoint haemorrhages but a pink body is usually due to', '["Hypoglycaemia", "Congestion from a tight cord around the neck or rapid birth, causing facial petechiae", "Congenital heart disease", "Normal acrocyanosis"]'::jsonb, 1, '✔ Congestion from a tight cord around the neck or rapid birth, causing facial petechiae: It is bruising, not cyanosis, and fades over days.

Why the other options are wrong:
✘ Congenital heart disease: The body would also be cyanosed.
✘ Hypoglycaemia: Not this sign.
✘ Normal acrocyanosis: Acrocyanosis affects hands and feet.'),
('Midwifery · Care of the Newborn', 'A salmon patch (''stork mark'') on the nape of the neck is', '["A sign of meningitis", "A sign of child abuse", "A malignant growth", "A common harmless capillary mark that blanches and fades without treatment"]'::jsonb, 3, '✔ A common harmless capillary mark that blanches and fades without treatment: About half of babies have them.

Why the other options are wrong:
✘ A malignant growth: It is benign.
✘ A sign of child abuse: It is a birthmark.
✘ A sign of meningitis: It is not a rash of infection.'),
('Midwifery · Care of the Newborn', 'Mongolian blue spots are important to document mainly because', '["They become malignant", "They can resemble bruising and should not later be mistaken for non-accidental injury", "They need laser treatment", "They are a sign of jaundice"]'::jsonb, 1, '✔ They can resemble bruising and should not later be mistaken for non-accidental injury: A drawing and description in the records prevents misunderstanding.

Why the other options are wrong:
✘ They become malignant: They are benign.
✘ They need laser treatment: Not needed.
✘ They are a sign of jaundice: Not related.'),
('Midwifery · Care of the Newborn', 'Mongolian blue spots are most common in', '["Babies with Down syndrome only", "Only preterm babies", "Babies of African and Asian origin", "Babies with jaundice"]'::jsonb, 2, '✔ Babies of African and Asian origin: They are benign collections of pigment cells, usually over the buttocks and back, and fade in childhood.

Why the other options are wrong:
✘ Only preterm babies: Not specific to prematurity.
✘ Babies with Down syndrome only: Not specific.
✘ Babies with jaundice: Not related.'),
('Midwifery · Care of the Newborn', 'A port wine stain following the distribution of the trigeminal nerve may be associated with', '["Sturge–Weber syndrome, with seizures and eye problems such as glaucoma", "Neonatal jaundice", "Cleft palate", "Down syndrome"]'::jsonb, 0, '✔ Sturge–Weber syndrome, with seizures and eye problems such as glaucoma: The abnormal vessels may extend to the meninges and brain.

Why the other options are wrong:
✘ Down syndrome: Not associated.
✘ Cleft palate: Not associated.
✘ Neonatal jaundice: Not associated.'),
('Midwifery · Care of the Newborn', 'Milia on a newborn''s nose and cheeks are', '["Small white retention cysts that disappear within a few weeks", "Chickenpox lesions", "Septic spots needing antibiotics", "Signs of vitamin deficiency"]'::jsonb, 0, '✔ Small white retention cysts that disappear within a few weeks: No treatment is needed.

Why the other options are wrong:
✘ Septic spots needing antibiotics: They are not infected.
✘ Signs of vitamin deficiency: Not deficiency.
✘ Chickenpox lesions: They are not vesicles.'),
('Midwifery · Care of the Newborn', 'A capillary (strawberry) haemangioma typically', '["Is always fully formed at birth and never changes", "Must always be removed surgically at birth", "Is a malignant tumour", "Appears in the first weeks, grows for some months, then shrinks and usually disappears by about 5–6 years"]'::jsonb, 3, '✔ Appears in the first weeks, grows for some months, then shrinks and usually disappears by about 5–6 years: Treatment is only needed if it affects vision, feeding or an orifice.

Why the other options are wrong:
✘ Is always fully formed at birth and never changes: That describes a port wine stain.
✘ Is a malignant tumour: It is benign.
✘ Must always be removed surgically at birth: Most need no treatment.'),
('Midwifery · Care of the Newborn', 'The normal head circumference of a term baby is about', '["32–36 cm", "20–24 cm", "45–50 cm", "60 cm"]'::jsonb, 0, '✔ 32–36 cm: It should be plotted on a centile chart; very large or small heads need assessment.

Why the other options are wrong:
✘ 20–24 cm: Too small.
✘ 45–50 cm: That is about the size at 1 year.
✘ 60 cm: Adult size.'),
('Midwifery · Care of the Newborn', 'A tense, bulging anterior fontanelle in a quiet baby may indicate', '["Hunger", "Raised intracranial pressure from hydrocephalus, haemorrhage or meningitis", "Normal crying", "Dehydration"]'::jsonb, 1, '✔ Raised intracranial pressure from hydrocephalus, haemorrhage or meningitis: It needs urgent medical review.

Why the other options are wrong:
✘ Dehydration: Dehydration causes a sunken fontanelle.
✘ Normal crying: It may bulge with crying, but not when quiet.
✘ Hunger: Not a cause.'),
('Midwifery · Care of the Newborn', 'A sunken anterior fontanelle suggests', '["Normal hydration", "Dehydration", "Meningitis", "Hydrocephalus"]'::jsonb, 1, '✔ Dehydration: Reduced extracellular fluid lowers CSF volume and the fontanelle sinks.

Why the other options are wrong:
✘ Meningitis: That causes bulging.
✘ Hydrocephalus: That causes bulging.
✘ Normal hydration: A normal fontanelle is flat.'),
('Midwifery · Care of the Newborn', 'The anterior fontanelle normally closes at about', '["18 months", "6 weeks", "10 years", "At birth"]'::jsonb, 0, '✔ 18 months: The posterior fontanelle closes much earlier, at about 6 weeks.

Why the other options are wrong:
✘ 6 weeks: That is the posterior fontanelle.
✘ At birth: It is open at birth.
✘ 10 years: Far too late.'),
('Midwifery · Care of the Newborn', 'When the baby cries, one side of the mouth droops and the eye on that side stays open. This is most likely', '["Normal crying", "Erb''s palsy", "Cleft lip", "Facial palsy from pressure on the 7th cranial (facial) nerve, e.g. by forceps"]'::jsonb, 3, '✔ Facial palsy from pressure on the 7th cranial (facial) nerve, e.g. by forceps: Most recover over weeks; the eye may need lubricating drops.

Why the other options are wrong:
✘ Erb''s palsy: That affects the arm.
✘ Normal crying: Asymmetry is not normal.
✘ Cleft lip: A cleft is a structural gap.'),
('Midwifery · Care of the Newborn', 'A newborn is blue when quiet but becomes pink when crying. The midwife should suspect', '["Bilateral choanal atresia", "Tongue-tie", "Cyanotic heart disease", "Normal transition"]'::jsonb, 0, '✔ Bilateral choanal atresia: Babies prefer to breathe through the nose; crying opens the mouth so air enters.

Why the other options are wrong:
✘ Cyanotic heart disease: Crying usually worsens cyanosis in heart disease.
✘ Normal transition: Cyanosis at rest is not normal.
✘ Tongue-tie: Does not cause this.'),
('Midwifery · Care of the Newborn', 'How should the midwife check for a cleft palate?', '["Use an X-ray", "Wait to see if the baby can feed", "Look at the lips only", "Inspect the palate with a light and tongue depressor and feel it with a clean gloved finger"]'::jsonb, 3, '✔ Inspect the palate with a light and tongue depressor and feel it with a clean gloved finger: A cleft of the soft palate can be missed if only the hard palate is felt.

Why the other options are wrong:
✘ Look at the lips only: The palate may be cleft with intact lips.
✘ Wait to see if the baby can feed: Delays diagnosis.
✘ Use an X-ray: Not needed.'),
('Midwifery · Care of the Newborn', 'Small white spots at the junction of the hard and soft palate in the midline are', '["Epstein''s pearls, which are harmless and disappear spontaneously", "Oral thrush needing treatment", "Natal teeth", "A cleft palate"]'::jsonb, 0, '✔ Epstein''s pearls, which are harmless and disappear spontaneously: They are similar to milia.

Why the other options are wrong:
✘ Oral thrush needing treatment: Thrush plaques are on the tongue and cheeks.
✘ Natal teeth: Teeth are on the gums.
✘ A cleft palate: A cleft is a gap.'),
('Midwifery · Care of the Newborn', 'Natal teeth may need to be removed mainly because', '["They always cause infection", "They are cancerous", "They make the baby jaundiced", "They have little root, may loosen and be inhaled, and can ulcerate the tongue"]'::jsonb, 3, '✔ They have little root, may loosen and be inhaled, and can ulcerate the tongue: An orthodontic opinion is sought.

Why the other options are wrong:
✘ They always cause infection: Not always.
✘ They are cancerous: They are not.
✘ They make the baby jaundiced: No link.'),
('Midwifery · Care of the Newborn', 'The newborn umbilical cord normally contains', '["Two veins and no arteries", "One artery and two veins", "Three veins", "Two arteries and one vein"]'::jsonb, 3, '✔ Two arteries and one vein: A single artery slightly increases the chance of other anomalies.

Why the other options are wrong:
✘ One artery and two veins: This is the reverse.
✘ Three veins: Incorrect.
✘ Two veins and no arteries: Incorrect.'),
('Midwifery · Care of the Newborn', 'Exomphalos differs from gastroschisis in that in exomphalos', '["It is always caused by birth trauma", "The defect is always on the back", "The bowel protrudes through the umbilicus covered by a sac and may be associated with other anomalies", "There is never any bowel outside the body"]'::jsonb, 2, '✔ The bowel protrudes through the umbilicus covered by a sac and may be associated with other anomalies: Gastroschisis has no covering sac and bowel emerges beside the cord.

Why the other options are wrong:
✘ There is never any bowel outside the body: Bowel or organs protrude.
✘ It is always caused by birth trauma: It is congenital.
✘ The defect is always on the back: It is on the abdominal wall.'),
('Midwifery · Care of the Newborn', 'Immediate care of a baby born with gastroschisis includes', '["Starting oral feeds immediately", "Leaving the bowel exposed to air", "Pushing the bowel back in by hand", "Covering the exposed bowel with clean cling film or warm moist swabs, passing a gastric tube and arranging surgery"]'::jsonb, 3, '✔ Covering the exposed bowel with clean cling film or warm moist swabs, passing a gastric tube and arranging surgery: This reduces heat and fluid loss and protects the bowel.

Why the other options are wrong:
✘ Pushing the bowel back in by hand: This can damage the bowel and cause respiratory compromise.
✘ Leaving the bowel exposed to air: This causes rapid heat and fluid loss.
✘ Starting oral feeds immediately: Not before surgery.'),
('Midwifery · Care of the Newborn', 'A newborn has passed some meconium. Does this exclude an anorectal malformation?', '["No; meconium may be passed through a fistula, so the anus must still be inspected", "Only if passed within 1 hour", "Yes, if the baby is a boy", "Yes, always"]'::jsonb, 0, '✔ No; meconium may be passed through a fistula, so the anus must still be inspected: A fistula to the vagina or urinary tract can mask imperforate anus.

Why the other options are wrong:
✘ Yes, always: A fistula can allow meconium to pass.
✘ Yes, if the baby is a boy: Not true.
✘ Only if passed within 1 hour: Timing does not exclude it.'),
('Midwifery · Care of the Newborn', 'A boy''s urethral opening is on the underside of the penis. Parents should be advised to', '["Avoid circumcision because the foreskin may be needed for surgical repair", "Have him circumcised immediately", "Stop breastfeeding", "Ignore it as it will correct itself"]'::jsonb, 0, '✔ Avoid circumcision because the foreskin may be needed for surgical repair: This is hypospadias.

Why the other options are wrong:
✘ Have him circumcised immediately: The foreskin may be needed.
✘ Ignore it as it will correct itself: It needs surgical review.
✘ Stop breastfeeding: Irrelevant.'),
('Midwifery · Care of the Newborn', 'A dark, swollen scrotum in a newborn boy requires urgent surgical review because it may be', '["Undescended testis", "Nappy rash", "Normal hydrocele", "Testicular torsion, which can cause loss of the testis"]'::jsonb, 3, '✔ Testicular torsion, which can cause loss of the testis: The twisted testis loses its blood supply.

Why the other options are wrong:
✘ Normal hydrocele: A hydrocele is not usually dark and tender.
✘ Undescended testis: That gives an empty scrotum.
✘ Nappy rash: Not explained by this.'),
('Midwifery · Care of the Newborn', 'When a baby is born with ambiguous genitalia, the midwife should', '["Guess the sex from appearance and tell the parents", "Keep the baby away from the parents", "Tell the parents it is definitely a girl", "Be honest that the sex is not yet clear, avoid guessing, and suggest a neutral name while specialists investigate"]'::jsonb, 3, '✔ Be honest that the sex is not yet clear, avoid guessing, and suggest a neutral name while specialists investigate: Assigning a sex wrongly causes great distress.

Why the other options are wrong:
✘ Guess the sex from appearance and tell the parents: A wrong guess is harmful.
✘ Tell the parents it is definitely a girl: Not known.
✘ Keep the baby away from the parents: Parents need to be with their baby.'),
('Midwifery · Care of the Newborn', 'The commonest cause of ambiguous genitalia in a genetically female baby is', '["Hypothyroidism", "Turner syndrome", "Down syndrome", "Congenital adrenal hyperplasia"]'::jsonb, 3, '✔ Congenital adrenal hyperplasia: An enzyme defect causes excess androgens; it may also cause a dangerous salt-losing crisis.

Why the other options are wrong:
✘ Turner syndrome: Turner girls have normal female genitalia.
✘ Down syndrome: Not a cause.
✘ Hypothyroidism: Not a cause.'),
('Midwifery · Care of the Newborn', 'Extra digits on a newborn''s hand are called', '["Clinodactyly", "Polydactyly", "Brachydactyly", "Syndactyly"]'::jsonb, 1, '✔ Polydactyly: These may be skin tags or include bone; an X-ray guides referral.

Why the other options are wrong:
✘ Syndactyly: Syndactyly is webbing of digits.
✘ Clinodactyly: That is curving of the little finger.
✘ Brachydactyly: That is short digits.'),
('Midwifery · Care of the Newborn', 'A foot that is turned down and inwards and cannot be gently corrected to a normal position is', '["Structural congenital talipes equinovarus (club foot) requiring orthopaedic referral", "Talipes calcaneovalgus", "Positional talipes that needs no treatment", "Normal"]'::jsonb, 0, '✔ Structural congenital talipes equinovarus (club foot) requiring orthopaedic referral: Treatment is usually serial casting by the Ponseti method.

Why the other options are wrong:
✘ Positional talipes that needs no treatment: Positional talipes corrects easily.
✘ Talipes calcaneovalgus: That is turned up and out.
✘ Normal: It is abnormal.'),
('Midwifery · Care of the Newborn', 'When examining the spine, a tuft of hair or a dimple over the lower back may indicate', '["Normal development requiring nothing", "Spina bifida occulta", "Hydrocephalus directly", "Down syndrome"]'::jsonb, 1, '✔ Spina bifida occulta: Further imaging may be needed, especially if a sinus is present.

Why the other options are wrong:
✘ Normal development requiring nothing: It may hide a defect.
✘ Hydrocephalus directly: Not directly.
✘ Down syndrome: Not specific.'),
('Midwifery · Care of the Newborn', 'The normal axillary temperature range of a term newborn is', '["34.0–35.0 °C", "35.0–36.0 °C", "38.0–39.0 °C", "36.5–37.5 °C"]'::jsonb, 3, '✔ 36.5–37.5 °C: Temperatures outside this range need assessment and action.

Why the other options are wrong:
✘ 35.0–36.0 °C: Too low.
✘ 38.0–39.0 °C: Too high.
✘ 34.0–35.0 °C: Hypothermic.'),
('Midwifery · Care of the Newborn', 'Newborn babies cannot shiver, so they produce heat mainly by', '["Sweating", "Crying loudly only", "Non-shivering thermogenesis using brown fat", "Vasodilation of the skin"]'::jsonb, 2, '✔ Non-shivering thermogenesis using brown fat: Burning brown fat uses oxygen and glucose, so a cold baby risks hypoxia and hypoglycaemia.

Why the other options are wrong:
✘ Sweating: Sweating loses heat.
✘ Crying loudly only: Crying is not the main heat source.
✘ Vasodilation of the skin: This increases heat loss.'),
('Midwifery · Care of the Newborn', 'A wet baby left uncovered loses heat mainly by', '["Conduction only", "Radiation only", "Convection only", "Evaporation"]'::jsonb, 3, '✔ Evaporation: Drying the baby thoroughly at birth reduces this major loss.

Why the other options are wrong:
✘ Conduction only: Conduction is to cold surfaces.
✘ Radiation only: Radiation is to cold surroundings.
✘ Convection only: Convection is to moving air.'),
('Midwifery · Care of the Newborn', 'Placing a baby on a cold weighing scale causes heat loss by', '["Conduction", "Evaporation", "Convection", "Radiation"]'::jsonb, 0, '✔ Conduction: Heat moves directly to the cold surface; warm the surface or cover it.

Why the other options are wrong:
✘ Evaporation: That is from wet skin.
✘ Radiation: That is to distant cold objects.
✘ Convection: That is to air currents.'),
('Midwifery · Care of the Newborn', 'A father says his newborn son is making a ''strange noise'' with each breath and the baby feels cool. The likely concern is', '["Normal hiccups", "Hunger only", "Expiratory grunting as an early sign of respiratory distress, possibly from cooling", "Normal sleep sounds"]'::jsonb, 2, '✔ Expiratory grunting as an early sign of respiratory distress, possibly from cooling: Warm the baby, observe closely and seek medical review.

Why the other options are wrong:
✘ Normal hiccups: Not a breath-by-breath grunt.
✘ Normal sleep sounds: Grunting with coolness is concerning.
✘ Hunger only: Hunger does not explain grunting.'),
('Midwifery · Care of the Newborn', 'Vernix caseosa on a newborn''s skin should be', '["Covered with talcum powder", "Removed with alcohol wipes", "Scrubbed off immediately", "Left to be absorbed because it protects the skin with antibacterial and antifungal properties"]'::jsonb, 3, '✔ Left to be absorbed because it protects the skin with antibacterial and antifungal properties: Rubbing it off removes protection.

Why the other options are wrong:
✘ Scrubbed off immediately: This damages the skin barrier.
✘ Removed with alcohol wipes: These irritate the skin.
✘ Covered with talcum powder: Not advised.'),
('Midwifery · Care of the Newborn', 'For the first month, babies are best bathed in', '["Oil-based lotions twice daily", "Perfumed soap daily", "Antiseptic solution daily", "Plain water only, once or twice a week"]'::jsonb, 3, '✔ Plain water only, once or twice a week: Chemicals in skin products can damage the newborn''s skin lipid barrier.

Why the other options are wrong:
✘ Perfumed soap daily: Can harm skin.
✘ Antiseptic solution daily: Unnecessary and irritating.
✘ Oil-based lotions twice daily: Not needed.'),
('Midwifery · Care of the Newborn', 'A red flare spreading from the umbilicus onto the abdominal skin should be', '["Treated with talc", "Reported promptly as it suggests infection needing antibiotics", "Ignored as normal cord separation", "Covered tightly with a bandage"]'::jsonb, 1, '✔ Reported promptly as it suggests infection needing antibiotics: Umbilical infection can spread systemically.

Why the other options are wrong:
✘ Ignored as normal cord separation: Spreading redness is not normal.
✘ Treated with talc: Not appropriate.
✘ Covered tightly with a bandage: This hides and worsens it.'),
('Midwifery · Care of the Newborn', 'The umbilical cord usually separates at about', '["1 day", "7–15 days", "6 weeks", "3 months"]'::jsonb, 1, '✔ 7–15 days: It dries and separates by dry gangrene.

Why the other options are wrong:
✘ 1 day: Too early.
✘ 6 weeks: Too late.
✘ 3 months: Far too late.'),
('Midwifery · Care of the Newborn', 'Almost all healthy babies pass urine by', '["7 days", "2 weeks", "48 hours of age", "1 hour in every case"]'::jsonb, 2, '✔ 48 hours of age: About 90% pass urine by 24 hours and 99% by 48 hours; delay needs assessment.

Why the other options are wrong:
✘ 7 days: Far too late.
✘ 1 hour in every case: Only about 20% void in the birthing room.
✘ 2 weeks: Too late.'),
('Midwifery · Care of the Newborn', 'Normal newborn weight loss is usually regained by', '["10–14 days", "2 days", "3 months", "6 weeks"]'::jsonb, 0, '✔ 10–14 days: Weight loss of more than about 10% needs investigation.

Why the other options are wrong:
✘ 2 days: Too early.
✘ 3 months: Too late.
✘ 6 weeks: Too late.'),
('Midwifery · Care of the Newborn', 'Vitamin K is given to newborn babies to prevent', '["Jaundice", "Rickets", "Vitamin K deficiency bleeding (haemorrhagic disease of the newborn)", "Anaemia of iron deficiency"]'::jsonb, 2, '✔ Vitamin K deficiency bleeding (haemorrhagic disease of the newborn): Newborns have low vitamin K and breast milk contains little.

Why the other options are wrong:
✘ Jaundice: Vitamin K does not prevent jaundice.
✘ Rickets: That is vitamin D.
✘ Anaemia of iron deficiency: Not prevented by vitamin K.'),
('Midwifery · Care of the Newborn', 'Passive immunity in the newborn mainly comes from', '["Vitamin K", "Maternal IgG across the placenta and antibodies in colostrum and breast milk", "Vaccines given at birth only", "The baby''s own IgM made at birth"]'::jsonb, 1, '✔ Maternal IgG across the placenta and antibodies in colostrum and breast milk: IgG crosses the placenta; colostrum provides secretory IgA.

Why the other options are wrong:
✘ Vaccines given at birth only: Vaccines give active immunity.
✘ The baby''s own IgM made at birth: High IgM at birth suggests intrauterine infection.
✘ Vitamin K: Not immunity.'),
('Midwifery · Care of the Newborn', 'A newborn girl has a small blood-stained vaginal discharge on day 4. The midwife should', '["Give a blood transfusion", "Start antibiotics", "Refer urgently for abuse investigation", "Reassure the parents that it is pseudo-menstruation due to withdrawal of maternal hormones"]'::jsonb, 3, '✔ Reassure the parents that it is pseudo-menstruation due to withdrawal of maternal hormones: It is harmless and settles.

Why the other options are wrong:
✘ Refer urgently for abuse investigation: It is a normal finding.
✘ Start antibiotics: Not needed.
✘ Give a blood transfusion: Not needed.'),
('Midwifery · Care of the Newborn', 'In the detailed newborn heart examination, weak or absent femoral pulses with good arm pulses suggest', '["A normal heart", "Coarctation of the aorta", "Patent ductus arteriosus only", "Dehydration only"]'::jsonb, 1, '✔ Coarctation of the aorta: Narrowing of the aorta reduces blood flow to the lower body.

Why the other options are wrong:
✘ A normal heart: Femoral pulses should be palpable.
✘ Patent ductus arteriosus only: PDA usually gives bounding pulses.
✘ Dehydration only: That would affect all pulses.'),
('Midwifery · Care of the Newborn', 'Why can a baby with a serious heart defect appear well at the routine check and become ill a day later?', '["The examination causes the defect", "All heart defects are always detected on scans", "Some defects depend on the ductus arteriosus, and the baby deteriorates when it closes", "Heart defects always develop after birth"]'::jsonb, 2, '✔ Some defects depend on the ductus arteriosus, and the baby deteriorates when it closes: Parents should be told findings reflect only that point in time.

Why the other options are wrong:
✘ Heart defects always develop after birth: They are present from birth.
✘ The examination causes the defect: It does not.
✘ All heart defects are always detected on scans: Many are missed antenatally.'),
('Midwifery · Care of the Newborn', 'An absent or white red reflex on examination of the newborn eye may indicate', '["Congenital cataract or retinoblastoma, needing urgent referral", "Normal eye", "Conjunctivitis only", "Jaundice"]'::jsonb, 0, '✔ Congenital cataract or retinoblastoma, needing urgent referral: Media opacities must be treated early to prevent permanent visual loss.

Why the other options are wrong:
✘ Normal eye: A normal eye shows a red reflex.
✘ Conjunctivitis only: Conjunctivitis does not block the reflex.
✘ Jaundice: Not related.'),
('Midwifery · Care of the Newborn', 'The Ortolani test is used to', '["Check the red reflex", "Relocate a dislocated hip back into the acetabulum (''out to in'') with a clunk", "Test the knee reflex", "Measure the head"]'::jsonb, 1, '✔ Relocate a dislocated hip back into the acetabulum (''out to in'') with a clunk: It detects developmental dysplasia of the hip.

Why the other options are wrong:
✘ Test the knee reflex: Not a reflex test.
✘ Check the red reflex: That is an eye test.
✘ Measure the head: Not a measurement.'),
('Midwifery · Care of the Newborn', 'The Barlow test checks whether', '["The palate is intact", "The baby can see", "The heart has a murmur", "An unstable hip can be pushed out of the acetabulum"]'::jsonb, 3, '✔ An unstable hip can be pushed out of the acetabulum: Gentle backward pressure with the hip adducted dislocates an unstable hip.

Why the other options are wrong:
✘ The baby can see: Not an eye test.
✘ The heart has a murmur: Not a heart test.
✘ The palate is intact: Not related.'),
('Midwifery · Care of the Newborn', 'Which is a recognised risk factor for developmental dysplasia of the hip?', '["Preterm birth", "Vacuum-assisted birth", "Breech presentation", "Male sex"]'::jsonb, 2, '✔ Breech presentation: Breech, female sex, first baby, oligohydramnios and family history increase risk.

Why the other options are wrong:
✘ Male sex: DDH is commoner in girls.
✘ Preterm birth: DDH is less common in preterm babies.
✘ Vacuum-assisted birth: Not a specific risk factor.'),
('Midwifery · Care of the Newborn', 'Jitteriness can be distinguished from a seizure because jitteriness', '["Stops when the limb is gently held or flexed", "Cannot be provoked by stimulation", "Is always accompanied by apnoea", "Never occurs in healthy babies"]'::jsonb, 0, '✔ Stops when the limb is gently held or flexed: Seizure movements cannot be stopped by restraint.

Why the other options are wrong:
✘ Never occurs in healthy babies: It is common in healthy hungry babies.
✘ Is always accompanied by apnoea: Not true.
✘ Cannot be provoked by stimulation: It is often provoked by stimulation.'),
('Midwifery · Care of the Newborn', 'The Moro (startle) reflex is', '["Grasping a finger", "Turning towards a cheek touch", "Symmetrical spreading of the arms followed by bringing them together with a cry when the head drops back suddenly", "Stepping when held upright"]'::jsonb, 2, '✔ Symmetrical spreading of the arms followed by bringing them together with a cry when the head drops back suddenly: An asymmetric response may indicate fractured clavicle or brachial plexus injury.

Why the other options are wrong:
✘ Turning towards a cheek touch: That is rooting.
✘ Grasping a finger: That is palmar grasp.
✘ Stepping when held upright: That is stepping.'),
('Midwifery · Care of the Newborn', 'The rooting reflex helps breastfeeding because', '["It is absent in healthy term babies", "Stroking the cheek or lips makes the baby turn towards the touch and open the mouth", "It closes the baby''s eyes", "It makes the baby stop feeding"]'::jsonb, 1, '✔ Stroking the cheek or lips makes the baby turn towards the touch and open the mouth: It helps the baby find and attach to the breast.

Why the other options are wrong:
✘ It makes the baby stop feeding: It promotes feeding.
✘ It closes the baby''s eyes: Not the reflex.
✘ It is absent in healthy term babies: It is present.'),
('Midwifery · Care of the Newborn', 'What is the first step in managing any baby at birth?', '["Note the time of birth and dry the baby thoroughly", "Start chest compressions", "Give oxygen through a face mask", "Suction the mouth deeply"]'::jsonb, 0, '✔ Note the time of birth and dry the baby thoroughly: Drying prevents heat loss, stimulates breathing and allows assessment.

Why the other options are wrong:
✘ Suction the mouth deeply: Routine suction is not recommended.
✘ Give oxygen through a face mask: Not a first step.
✘ Start chest compressions: Only if needed after breaths.'),
('Midwifery · Care of the Newborn', 'While drying a newborn, the midwife assesses', '["Head circumference only", "Blood glucose only", "Temperature only", "Colour, tone, breathing and heart rate"]'::jsonb, 3, '✔ Colour, tone, breathing and heart rate: These guide whether help is needed.

Why the other options are wrong:
✘ Blood glucose only: Not part of initial assessment.
✘ Head circumference only: Not urgent.
✘ Temperature only: Not sufficient.'),
('Midwifery · Care of the Newborn', 'A newborn baby who is blue but has good muscle tone and a heart rate above 60 is most likely', '["Dead", "Severely asphyxiated", "In need of immediate chest compressions", "Healthy and will usually breathe after drying; carbon dioxide in the blood stimulates breathing"]'::jsonb, 3, '✔ Healthy and will usually breathe after drying; carbon dioxide in the blood stimulates breathing: Most such babies need no resuscitation.

Why the other options are wrong:
✘ Severely asphyxiated: Good tone suggests reasonable condition.
✘ Dead: A heart rate is present.
✘ In need of immediate chest compressions: Not with a heart rate above 60.'),
('Midwifery · Care of the Newborn', 'A white, mottled, floppy baby at birth indicates', '["Peripheral shutdown from hypoxia, requiring urgent help and thorough drying", "Jaundice", "Overheating", "A normal healthy baby"]'::jsonb, 0, '✔ Peripheral shutdown from hypoxia, requiring urgent help and thorough drying: These babies need prompt airway management.

Why the other options are wrong:
✘ A normal healthy baby: Not normal.
✘ Overheating: Not overheating.
✘ Jaundice: Not jaundice.'),
('Midwifery · Care of the Newborn', 'The most important indicator of the newborn''s condition during resuscitation is the', '["Birth weight", "Colour of the hair", "Cry volume only", "Heart rate"]'::jsonb, 3, '✔ Heart rate: A rising heart rate shows that resuscitation is working.

Why the other options are wrong:
✘ Colour of the hair: Irrelevant.
✘ Birth weight: Not an indicator of response.
✘ Cry volume only: The heart rate is more reliable.'),
('Midwifery · Care of the Newborn', 'To open a newborn''s airway, the head should be placed', '["Fully flexed onto the chest", "Turned face down", "Hyperextended backwards", "In the neutral position, with a small towel under the shoulders if needed"]'::jsonb, 3, '✔ In the neutral position, with a small towel under the shoulders if needed: The large occiput tends to flex the head and close the airway.

Why the other options are wrong:
✘ Fully flexed onto the chest: This closes the airway.
✘ Hyperextended backwards: This also obstructs the airway.
✘ Turned face down: Not for resuscitation.'),
('Midwifery · Care of the Newborn', 'Inflation breaths in newborn resuscitation are given as', '["Breaths only after chest compressions", "One short breath", "Five breaths, each held for about 2–3 seconds", "Thirty quick puffs"]'::jsonb, 2, '✔ Five breaths, each held for about 2–3 seconds: Long breaths push lung fluid out of the alveoli.

Why the other options are wrong:
✘ Thirty quick puffs: These do not clear lung fluid.
✘ One short breath: Insufficient.
✘ Breaths only after chest compressions: Breaths come first.'),
('Midwifery · Care of the Newborn', 'During five inflation breaths, the chest may not rise until the fourth or fifth breath because', '["The mask is always the wrong size", "The first breaths replace lung fluid with air before air accumulates to lift the chest", "The baby is already dead", "Air never enters the lungs at birth"]'::jsonb, 1, '✔ The first breaths replace lung fluid with air before air accumulates to lift the chest: Midwives should not assume their technique is wrong too early.

Why the other options are wrong:
✘ The baby is already dead: Not necessarily.
✘ The mask is always the wrong size: Not necessarily.
✘ Air never enters the lungs at birth: It does.'),
('Midwifery · Care of the Newborn', 'After effective inflation breaths, if the heart rate has risen but the baby is not breathing, the midwife gives', '["Nothing and waits", "Immediate adrenaline", "Ventilation breaths at about 30 per minute, reassessing every 30 seconds", "Repeated inflation breaths only"]'::jsonb, 2, '✔ Ventilation breaths at about 30 per minute, reassessing every 30 seconds: These provide oxygen and remove carbon dioxide until the baby breathes.

Why the other options are wrong:
✘ Nothing and waits: Ventilation is needed.
✘ Repeated inflation breaths only: Ventilation breaths are shorter and regular.
✘ Immediate adrenaline: Not indicated.'),
('Midwifery · Care of the Newborn', 'If the chest does not rise after five inflation breaths, the next step is to', '["Give oral glucose", "Start chest compressions immediately", "Reposition the head and use a jaw thrust, then repeat the inflation breaths", "Stop resuscitation"]'::jsonb, 2, '✔ Reposition the head and use a jaw thrust, then repeat the inflation breaths: Most failures are due to airway position; consider suction under direct vision or an airway.

Why the other options are wrong:
✘ Start chest compressions immediately: The airway must be opened first.
✘ Stop resuscitation: Not appropriate.
✘ Give oral glucose: Not appropriate.'),
('Midwifery · Care of the Newborn', 'Blowing oxygen at the face of a non-breathing newborn is inappropriate because it', '["Warms the baby", "Does not open the airway or inflate the lungs and cools the baby", "Is the recommended first step", "Clears lung fluid quickly"]'::jsonb, 1, '✔ Does not open the airway or inflate the lungs and cools the baby: Effective breaths with a mask are needed.

Why the other options are wrong:
✘ Is the recommended first step: It is not.
✘ Clears lung fluid quickly: It does not.
✘ Warms the baby: It cools the baby.'),
('Midwifery · Care of the Newborn', 'The Apgar score should', '["Be recorded at 1, 5 and 10 minutes but never delay starting resuscitation", "Be completed before any resuscitation starts", "Replace assessment of heart rate", "Only be measured at 1 hour"]'::jsonb, 0, '✔ Be recorded at 1, 5 and 10 minutes but never delay starting resuscitation: Act on breathing and heart rate immediately.

Why the other options are wrong:
✘ Be completed before any resuscitation starts: This delays care.
✘ Replace assessment of heart rate: It does not.
✘ Only be measured at 1 hour: Not when it is used.'),
('Midwifery · Care of the Newborn', 'An oropharyngeal (Guedel) airway is sized by', '["The baby''s weight only", "Using the largest available", "Measuring from the middle of the lips to the angle of the jaw", "Measuring from nose to toe"]'::jsonb, 2, '✔ Measuring from the middle of the lips to the angle of the jaw: The correct size holds the tongue forward without pushing it back.

Why the other options are wrong:
✘ Measuring from nose to toe: Incorrect.
✘ The baby''s weight only: Not the method.
✘ Using the largest available: Too large can obstruct.'),
('Midwifery · Care of the Newborn', 'At a home birth, a baby who needs resuscitation should be placed on', '["A firm, flat, warm surface such as a cleared table, not the cold floor", "The mother''s lap without support", "A soft sofa cushion", "The cold floor"]'::jsonb, 0, '✔ A firm, flat, warm surface such as a cleared table, not the cold floor: The floor is cold and draughty, and poor posture hampers the midwife.

Why the other options are wrong:
✘ The cold floor: It cools the baby.
✘ A soft sofa cushion: Not firm enough.
✘ The mother''s lap without support: Not stable for resuscitation.'),
('Midwifery · Care of the Newborn', 'Resuscitation gas for a term newborn is now usually started as', '["Air (21% oxygen)", "100% oxygen in every case", "Nitrous oxide", "Carbon dioxide"]'::jsonb, 0, '✔ Air (21% oxygen): Air is as effective as oxygen for most term babies and avoids hyperoxia.

Why the other options are wrong:
✘ 100% oxygen in every case: Not the standard starting gas.
✘ Nitrous oxide: Not used.
✘ Carbon dioxide: Not used.'),
('Midwifery · Care of the Newborn', 'A preterm baby is one born', '["Before 37 completed weeks of gestation, whatever the weight", "After 42 weeks", "Weighing over 4000 g", "Weighing less than 2500 g"]'::jsonb, 0, '✔ Before 37 completed weeks of gestation, whatever the weight: Gestation, not weight, defines prematurity.

Why the other options are wrong:
✘ Weighing less than 2500 g: That is low birth weight.
✘ After 42 weeks: That is post-term.
✘ Weighing over 4000 g: That is macrosomia.'),
('Midwifery · Care of the Newborn', 'Low birth weight is defined as a birth weight of less than', '["2500 g", "1000 g", "1500 g", "3500 g"]'::jsonb, 0, '✔ 2500 g: Very low birth weight is under 1500 g, extremely low under 1000 g.

Why the other options are wrong:
✘ 3500 g: Too high.
✘ 1500 g: That is very low birth weight.
✘ 1000 g: That is extremely low birth weight.'),
('Midwifery · Care of the Newborn', 'A baby whose weight is below the 10th centile for gestational age is described as', '["Post-mature", "Preterm", "Small for gestational age", "Large for gestational age"]'::jsonb, 2, '✔ Small for gestational age: SGA describes size; not all are growth-restricted.

Why the other options are wrong:
✘ Preterm: Prematurity is about gestation.
✘ Large for gestational age: That is above the 90th centile.
✘ Post-mature: That relates to gestation over 42 weeks.'),
('Midwifery · Care of the Newborn', 'Why is a small baby not always growth-restricted?', '["Some babies are constitutionally small like their parents and are healthy", "Centile charts are never used", "Growth restriction only affects big babies", "All small babies are diseased"]'::jsonb, 0, '✔ Some babies are constitutionally small like their parents and are healthy: IUGR means failing to reach the baby''s own growth potential.

Why the other options are wrong:
✘ All small babies are diseased: Not true.
✘ Centile charts are never used: They are used as guides.
✘ Growth restriction only affects big babies: Not true.'),
('Midwifery · Care of the Newborn', 'Symmetrical intrauterine growth restriction usually begins', '["Early in pregnancy, from intrinsic causes such as chromosomal abnormality or infection", "Only in twins", "After birth", "In the last two weeks only"]'::jsonb, 0, '✔ Early in pregnancy, from intrinsic causes such as chromosomal abnormality or infection: Head, length and weight are all reduced.

Why the other options are wrong:
✘ In the last two weeks only: Late restriction is usually asymmetrical.
✘ After birth: It occurs in utero.
✘ Only in twins: Not only in twins.'),
('Midwifery · Care of the Newborn', 'An asymmetrically growth-restricted baby typically has', '["Generalised oedema", "A small head and a fat body", "A relatively large head with a thin wasted body, loose dry skin and little vernix", "Thick vernix and plump cheeks"]'::jsonb, 2, '✔ A relatively large head with a thin wasted body, loose dry skin and little vernix: Late placental insufficiency spares brain growth at the expense of body stores.

Why the other options are wrong:
✘ A small head and a fat body: The reverse.
✘ Thick vernix and plump cheeks: Not typical.
✘ Generalised oedema: Not typical.'),
('Midwifery · Care of the Newborn', 'Asymmetrically growth-restricted babies are particularly at risk of', '["Hyperglycaemia always", "Hypoglycaemia, because their glycogen stores are poor and energy needs high", "Excess fat stores", "Post-maturity syndrome only"]'::jsonb, 1, '✔ Hypoglycaemia, because their glycogen stores are poor and energy needs high: Early, frequent feeding helps prevent it.

Why the other options are wrong:
✘ Hyperglycaemia always: Not typical.
✘ Post-maturity syndrome only: Not specific.
✘ Excess fat stores: They have few fat stores.'),
('Midwifery · Care of the Newborn', 'Features of a preterm baby include', '["Flat extended posture, thin red skin, abundant lanugo, soft flat ears and absent plantar creases", "Deep plantar creases and thick skin", "Peeling dry skin", "Fully flexed limbs with strong tone"]'::jsonb, 0, '✔ Flat extended posture, thin red skin, abundant lanugo, soft flat ears and absent plantar creases: Flexion and skin maturity develop with gestation.

Why the other options are wrong:
✘ Deep plantar creases and thick skin: Typical of term or post-term babies.
✘ Fully flexed limbs with strong tone: Typical of term babies.
✘ Peeling dry skin: Typical of post-term babies.'),
('Midwifery · Care of the Newborn', 'The neutral thermal environment is', '["The temperature range in which the baby uses the least oxygen and energy to maintain normal body temperature", "Room temperature of 15 °C", "The temperature at which babies sweat", "The coldest temperature a baby can survive"]'::jsonb, 0, '✔ The temperature range in which the baby uses the least oxygen and energy to maintain normal body temperature: Keeping babies in it saves energy for growth.

Why the other options are wrong:
✘ The coldest temperature a baby can survive: Not the definition.
✘ Room temperature of 15 °C: Too cold for newborns.
✘ The temperature at which babies sweat: Not the definition.'),
('Midwifery · Care of the Newborn', 'Feeding a cold preterm baby to warm it up is dangerous because', '["Feeding makes babies colder", "Blood is diverted away from the gut, digestion is reduced and there is a risk of inhaling milk", "Cold babies never feel hungry", "Milk is too hot"]'::jsonb, 1, '✔ Blood is diverted away from the gut, digestion is reduced and there is a risk of inhaling milk: Warm the baby first, then feed.

Why the other options are wrong:
✘ Milk is too hot: Not the reason.
✘ Cold babies never feel hungry: Not the reason.
✘ Feeding makes babies colder: Not the main reason.'),
('Midwifery · Care of the Newborn', 'In at-risk babies, blood glucose should be kept above about', '["0.5 mmol/l", "1.0 mmol/l", "10 mmol/l", "2.6 mmol/l"]'::jsonb, 3, '✔ 2.6 mmol/l: This operational threshold is widely used; healthy term breastfed babies do not need routine checks.

Why the other options are wrong:
✘ 0.5 mmol/l: Far too low.
✘ 10 mmol/l: That would be high.
✘ 1.0 mmol/l: Too low.'),
('Midwifery · Care of the Newborn', 'Which sign alone is NOT a reliable indicator of hypoglycaemia?', '["Jitteriness", "Apnoea", "Reduced consciousness", "Seizures"]'::jsonb, 0, '✔ Jitteriness: Jitteriness is common in healthy babies; poor feeding, floppiness, apnoea, cyanosis and seizures are more concerning.

Why the other options are wrong:
✘ Seizures: A serious sign.
✘ Apnoea: A serious sign.
✘ Reduced consciousness: A serious sign.'),
('Midwifery · Care of the Newborn', 'Which baby does NOT need routine blood glucose monitoring?', '["A preterm baby", "A baby of a diabetic mother", "A small for gestational age baby", "A healthy, appropriately grown term breastfed baby who is feeding"]'::jsonb, 3, '✔ A healthy, appropriately grown term breastfed baby who is feeding: These babies compensate with alternative fuels such as ketones.

Why the other options are wrong:
✘ A baby of a diabetic mother: At risk.
✘ A small for gestational age baby: At risk.
✘ A preterm baby: At risk.'),
('Midwifery · Care of the Newborn', 'A mother on labetalol for hypertension in late pregnancy has a baby. The baby is at risk of', '["Polyhydramnios", "Cleft palate", "Hypoglycaemia", "Hyperthyroidism"]'::jsonb, 2, '✔ Hypoglycaemia: Beta-blockers can impair the baby''s metabolic adaptation.

Why the other options are wrong:
✘ Hyperthyroidism: Not linked.
✘ Polyhydramnios: That is antenatal.
✘ Cleft palate: Not linked.'),
('Midwifery · Care of the Newborn', 'Coordinated sucking, swallowing and breathing for breastfeeding usually develops between', '["20 and 24 weeks", "32 and 36 weeks'' gestation", "40 and 44 weeks only", "After 3 months of age"]'::jsonb, 1, '✔ 32 and 36 weeks'' gestation: Before this, babies usually need tube feeds, with cup feeds as preparation.

Why the other options are wrong:
✘ 20 and 24 weeks: Too early.
✘ 40 and 44 weeks only: It develops earlier.
✘ After 3 months of age: Much earlier.'),
('Midwifery · Care of the Newborn', 'Cup feeding preterm babies is helpful because it', '["Is only used for formula", "Replaces breastfeeding permanently", "Lets the baby control intake, uses less energy than a bottle and prepares the tongue for breastfeeding", "Forces milk into the stomach quickly"]'::jsonb, 2, '✔ Lets the baby control intake, uses less energy than a bottle and prepares the tongue for breastfeeding: It avoids introducing bottle teats.

Why the other options are wrong:
✘ Forces milk into the stomach quickly: The baby laps at their own pace.
✘ Is only used for formula: It is used for expressed breast milk too.
✘ Replaces breastfeeding permanently: It is a bridge to breastfeeding.'),
('Midwifery · Care of the Newborn', 'Kangaroo mother care involves', '["Placing the nappy-clad baby upright skin-to-skin between the mother''s breasts", "Carrying the baby in a pouch on the back", "Swaddling tightly in a cot away from the mother", "Keeping the baby in a separate nursery"]'::jsonb, 0, '✔ Placing the nappy-clad baby upright skin-to-skin between the mother''s breasts: It keeps the baby warm, stabilises breathing and heart rate, and supports breastfeeding.

Why the other options are wrong:
✘ Keeping the baby in a separate nursery: That is separation.
✘ Swaddling tightly in a cot away from the mother: Not kangaroo care.
✘ Carrying the baby in a pouch on the back: Not the method.'),
('Midwifery · Care of the Newborn', 'Benefits of kangaroo care for low birth weight babies include', '["Higher infection rates", "Better temperature control, longer breastfeeding and fewer infections", "Shorter breastfeeding duration", "Increased hypothermia"]'::jsonb, 1, '✔ Better temperature control, longer breastfeeding and fewer infections: Research supports improved stability and breastfeeding.

Why the other options are wrong:
✘ Increased hypothermia: It reduces hypothermia.
✘ Shorter breastfeeding duration: It lengthens breastfeeding.
✘ Higher infection rates: Infection rates are lower.'),
('Midwifery · Care of the Newborn', 'Signs that a preterm baby is overstimulated and needs a break include', '["Splayed fingers, gaze aversion, frowning and yawning", "Steady feeding", "Raised eyebrows and eye contact", "Calm sleep"]'::jsonb, 0, '✔ Splayed fingers, gaze aversion, frowning and yawning: Recognising these cues lets carers pace interaction.

Why the other options are wrong:
✘ Raised eyebrows and eye contact: These are approach signals.
✘ Calm sleep: Not overstimulation.
✘ Steady feeding: Not overstimulation.'),
('Midwifery · Care of the Newborn', 'Healthy low birth weight babies should be put to sleep', '["On their back (supine)", "Sitting upright in a car seat all night", "On a soft pillow", "On their front (prone)"]'::jsonb, 0, '✔ On their back (supine): Supine sleeping reduces the risk of sudden infant death.

Why the other options are wrong:
✘ On their front (prone): Prone sleeping increases risk.
✘ On a soft pillow: Unsafe.
✘ Sitting upright in a car seat all night: Not advised.'),
('Midwifery · Care of the Newborn', 'A mother expressing milk for her preterm baby should be advised to express', '["Only when her breasts leak", "Every 12 hours", "At least 8 times in 24 hours, including once at night", "Once a day"]'::jsonb, 2, '✔ At least 8 times in 24 hours, including once at night: Frequent expression, especially at night when prolactin is high, builds supply.

Why the other options are wrong:
✘ Once a day: Too infrequent.
✘ Only when her breasts leak: Too infrequent.
✘ Every 12 hours: Too infrequent.'),
('Midwifery · Care of the Newborn', 'Caput succedaneum is', '["A collection of blood under the periosteum", "A diffuse oedematous swelling under the scalp, present at birth, that pits on pressure and can cross suture lines", "A swelling that appears only on day 3", "A fracture of the skull"]'::jsonb, 1, '✔ A diffuse oedematous swelling under the scalp, present at birth, that pits on pressure and can cross suture lines: It forms from pressure of the cervix on the presenting part and resolves within about 36 hours.

Why the other options are wrong:
✘ A collection of blood under the periosteum: That is a cephalhaematoma.
✘ A fracture of the skull: Not a fracture.
✘ A swelling that appears only on day 3: Caput is present at birth.'),
('Midwifery · Care of the Newborn', 'A cephalhaematoma is', '["Bleeding into the brain substance", "An effusion of blood under the periosteum of a skull bone that does not cross suture lines", "Oedema of the scalp present at birth", "Always fatal"]'::jsonb, 1, '✔ An effusion of blood under the periosteum of a skull bone that does not cross suture lines: It appears after about 12 hours, may enlarge for days and takes weeks to resolve.

Why the other options are wrong:
✘ Oedema of the scalp present at birth: That is caput succedaneum.
✘ Bleeding into the brain substance: That is intracerebral haemorrhage.
✘ Always fatal: It is usually benign.'),
('Midwifery · Care of the Newborn', 'Why does a cephalhaematoma not cross suture lines?', '["Because sutures are bony at birth", "Because it is oedema, not blood", "The periosteum is attached at the edges of each skull bone, so the bleeding is confined to one bone", "Because it lies inside the brain"]'::jsonb, 2, '✔ The periosteum is attached at the edges of each skull bone, so the bleeding is confined to one bone: Bilateral swellings can occur over two bones.

Why the other options are wrong:
✘ Because it is oedema, not blood: It is blood.
✘ Because it lies inside the brain: It lies outside the skull.
✘ Because sutures are bony at birth: Sutures are membranous at birth.'),
('Midwifery · Care of the Newborn', 'A complication of a large cephalhaematoma in the newborn is', '["Cleft palate", "Jaundice from breakdown of the extravasated blood", "Immediate cardiac arrest", "Talipes"]'::jsonb, 1, '✔ Jaundice from breakdown of the extravasated blood: The red cells are broken down, increasing bilirubin.

Why the other options are wrong:
✘ Immediate cardiac arrest: Not typical.
✘ Cleft palate: Not related.
✘ Talipes: Not related.'),
('Midwifery · Care of the Newborn', 'A subaponeurotic (subgaleal) haemorrhage is dangerous because', '["Blood can collect in a large space between the aponeurosis and periosteum, causing severe shock and DIC", "It is always tiny", "It only occurs after caesarean section", "It never affects the circulation"]'::jsonb, 0, '✔ Blood can collect in a large space between the aponeurosis and periosteum, causing severe shock and DIC: It is a fluctuant swelling that crosses sutures and may spread to the neck and eyelids.

Why the other options are wrong:
✘ It is always tiny: It can be large.
✘ It never affects the circulation: It can cause hypovolaemic shock.
✘ It only occurs after caesarean section: It is linked with instrumental births, especially vacuum.'),
('Midwifery · Care of the Newborn', 'A ''chignon'' is', '["A fracture from forceps", "A cephalhaematoma always", "A birthmark", "The swelling caused by the vacuum extractor cup on the baby''s scalp"]'::jsonb, 3, '✔ The swelling caused by the vacuum extractor cup on the baby''s scalp: It is an artificial caput and usually settles quickly.

Why the other options are wrong:
✘ A fracture from forceps: Not a fracture.
✘ A cephalhaematoma always: It is oedema, though haematoma can co-exist.
✘ A birthmark: It is caused by the cup.'),
('Midwifery · Care of the Newborn', 'Torticollis in the newborn is due to', '["A tight, shortened sternomastoid muscle, often with a small hard lump, turning the neck to one side", "Cleft palate", "Spina bifida", "A fractured clavicle"]'::jsonb, 0, '✔ A tight, shortened sternomastoid muscle, often with a small hard lump, turning the neck to one side: Management is passive stretching exercises guided by a physiotherapist.

Why the other options are wrong:
✘ A fractured clavicle: That causes reduced arm movement.
✘ Cleft palate: Not related.
✘ Spina bifida: Not related.'),
('Midwifery · Care of the Newborn', 'Erb''s palsy results from injury to which brachial plexus roots?', '["L4 and L5", "C5 and C6", "The facial nerve", "C8 and T1"]'::jsonb, 1, '✔ C5 and C6: The arm is limp and internally rotated with the elbow extended and wrist pronated.

Why the other options are wrong:
✘ C8 and T1: That is Klumpke''s palsy.
✘ L4 and L5: These are lumbar roots.
✘ The facial nerve: That causes facial palsy.'),
('Midwifery · Care of the Newborn', 'The ''waiter''s tip'' position of the arm is typical of', '["Normal newborn posture", "Klumpke''s palsy alone", "Erb''s palsy, especially when C7 is also involved", "Fractured femur"]'::jsonb, 2, '✔ Erb''s palsy, especially when C7 is also involved: The wrist and fingers are flexed with the arm internally rotated.

Why the other options are wrong:
✘ Klumpke''s palsy alone: Klumpke''s affects the hand with a claw appearance.
✘ Fractured femur: The leg is involved.
✘ Normal newborn posture: Not normal.'),
('Midwifery · Care of the Newborn', 'Klumpke''s palsy (C8–T1 injury) causes', '["Inability to swallow only", "Paralysis of the whole leg", "Facial drooping", "Paralysis of the hand and wrist (wrist drop, claw hand, no grasp), sometimes with Horner''s syndrome"]'::jsonb, 3, '✔ Paralysis of the hand and wrist (wrist drop, claw hand, no grasp), sometimes with Horner''s syndrome: The shoulder and upper arm move normally.

Why the other options are wrong:
✘ Paralysis of the whole leg: Not affected.
✘ Facial drooping: That is facial palsy.
✘ Inability to swallow only: Not the feature.'),
('Midwifery · Care of the Newborn', 'Brachial plexus injury is most associated with', '["Vitamin K injection", "Shoulder dystocia and difficult breech births with excessive traction or lateral flexion of the neck", "Normal breastfeeding", "Caesarean section before labour"]'::jsonb, 1, '✔ Shoulder dystocia and difficult breech births with excessive traction or lateral flexion of the neck: Large babies are at greater risk.

Why the other options are wrong:
✘ Caesarean section before labour: Uncommon cause.
✘ Normal breastfeeding: Not a cause.
✘ Vitamin K injection: Not a cause.'),
('Midwifery · Care of the Newborn', 'When caring for a baby with Erb''s palsy, the midwife should', '["Splint the arm above the head permanently", "Exercise the arm vigorously from birth", "Lift the baby by the affected arm", "Handle the arm gently, dress the affected arm first and undress it last, and avoid lifting under the arms"]'::jsonb, 3, '✔ Handle the arm gently, dress the affected arm first and undress it last, and avoid lifting under the arms: This prevents further stretching of the nerves; physiotherapy follows.

Why the other options are wrong:
✘ Exercise the arm vigorously from birth: Early vigorous movement may cause further damage.
✘ Lift the baby by the affected arm: Never do this.
✘ Splint the arm above the head permanently: Not current practice.'),
('Midwifery · Care of the Newborn', 'The most common bone fractured during birth is the', '["Femur", "Skull", "Humerus", "Clavicle"]'::jsonb, 3, '✔ Clavicle: It is associated with shoulder dystocia and large babies and usually heals in 7–10 days.

Why the other options are wrong:
✘ Femur: Less common.
✘ Skull: Rare.
✘ Humerus: Less common.'),
('Midwifery · Care of the Newborn', 'A baby with a fractured clavicle usually needs', '["Plaster cast of the whole body", "Traction for 6 weeks", "Gentle handling and simple analgesia only, as it heals quickly", "Major surgery"]'::jsonb, 2, '✔ Gentle handling and simple analgesia only, as it heals quickly: Brachial plexus injury should be excluded.

Why the other options are wrong:
✘ Major surgery: Not needed.
✘ Traction for 6 weeks: Not needed.
✘ Plaster cast of the whole body: Not needed.'),
('Midwifery · Care of the Newborn', 'Subdural haemorrhage in the newborn is most often caused by', '["Vitamin D deficiency", "Breastfeeding", "Excessive or abnormal moulding that tears the tentorium cerebelli or falx and their venous sinuses", "Normal slow moulding"]'::jsonb, 2, '✔ Excessive or abnormal moulding that tears the tentorium cerebelli or falx and their venous sinuses: Precipitate labour, malposition and difficult instrumental birth are risk factors.

Why the other options are wrong:
✘ Vitamin D deficiency: Not a cause.
✘ Breastfeeding: Not a cause.
✘ Normal slow moulding: Normal moulding is tolerated.'),
('Midwifery · Care of the Newborn', 'Germinal matrix and intraventricular haemorrhages mainly affect', '["Post-term babies", "Toddlers", "Babies over 4 kg only", "Babies born before 32 weeks'' gestation"]'::jsonb, 3, '✔ Babies born before 32 weeks'' gestation: The germinal matrix has fragile vessels and preterm babies cannot regulate cerebral blood flow well.

Why the other options are wrong:
✘ Post-term babies: Rare in term babies.
✘ Babies over 4 kg only: Not specific to large babies.
✘ Toddlers: It is a neonatal problem.'),
('Midwifery · Care of the Newborn', 'Measures that help prevent intraventricular haemorrhage in preterm babies include', '["Bright lights and noise", "Rapid infusion of hyperosmolar fluids", "Antenatal steroids, gentle handling, keeping the head in the midline and avoiding swings in blood pressure", "Frequent vigorous suctioning"]'::jsonb, 2, '✔ Antenatal steroids, gentle handling, keeping the head in the midline and avoiding swings in blood pressure: Stable blood flow protects the fragile germinal matrix.

Why the other options are wrong:
✘ Frequent vigorous suctioning: This can cause fluctuations and harm.
✘ Bright lights and noise: These stress the baby.
✘ Rapid infusion of hyperosmolar fluids: This is a risk factor.'),
('Midwifery · Care of the Newborn', 'Periventricular leucomalacia is', '["A skin condition", "Damage to the white matter around the ventricles from poor blood supply, linked with spastic cerebral palsy", "A type of jaundice", "Always harmless"]'::jsonb, 1, '✔ Damage to the white matter around the ventricles from poor blood supply, linked with spastic cerebral palsy: It mainly affects preterm babies between about 27 and 30 weeks.

Why the other options are wrong:
✘ A skin condition: It affects the brain.
✘ A type of jaundice: Not jaundice.
✘ Always harmless: It can cause disability.'),
('Midwifery · Care of the Newborn', 'Late vitamin K deficiency bleeding (from 1 week to 6 months) mostly affects', '["Babies over 1 year", "Formula-fed babies mainly", "Exclusively breastfed babies who did not receive adequate vitamin K prophylaxis, or those with liver disease", "Babies given intramuscular vitamin K at birth"]'::jsonb, 2, '✔ Exclusively breastfed babies who did not receive adequate vitamin K prophylaxis, or those with liver disease: Breast milk is low in vitamin K, so prophylaxis is important.

Why the other options are wrong:
✘ Formula-fed babies mainly: Formula contains added vitamin K.
✘ Babies given intramuscular vitamin K at birth: IM vitamin K is very protective.
✘ Babies over 1 year: It occurs in early infancy.'),
('Midwifery · Care of the Newborn', 'Early vitamin K deficiency bleeding (within 24 hours) is linked mainly to', '["Breastfeeding alone", "Phototherapy", "Cold stress", "Maternal drugs that interfere with vitamin K, such as some anticonvulsants, anti-TB drugs and warfarin"]'::jsonb, 3, '✔ Maternal drugs that interfere with vitamin K, such as some anticonvulsants, anti-TB drugs and warfarin: Giving vitamin K to the mother late in pregnancy and to the baby at birth helps prevent it.

Why the other options are wrong:
✘ Breastfeeding alone: That is more linked to late VKDB.
✘ Cold stress: Not a cause.
✘ Phototherapy: Not a cause.'),
('Midwifery · Care of the Newborn', 'The most effective prophylaxis against vitamin K deficiency bleeding is', '["Phototherapy", "Extra water feeds", "A single oral dose only", "A single intramuscular injection of 1 mg vitamin K soon after birth"]'::jsonb, 3, '✔ A single intramuscular injection of 1 mg vitamin K soon after birth: Some remains in muscle as a depot giving prolonged protection.

Why the other options are wrong:
✘ A single oral dose only: Oral vitamin K needs repeated doses.
✘ Extra water feeds: No effect.
✘ Phototherapy: No effect.'),
('Midwifery · Care of the Newborn', 'Parents decline intramuscular vitamin K. The midwife should', '["Give the injection anyway", "Say no prophylaxis is possible", "Tell them breastfeeding gives enough vitamin K", "Explain that an oral regimen is available but needs several doses, especially if breastfed"]'::jsonb, 3, '✔ Explain that an oral regimen is available but needs several doses, especially if breastfed: Parents must understand the schedule and the signs of bleeding.

Why the other options are wrong:
✘ Give the injection anyway: Consent is required.
✘ Say no prophylaxis is possible: Oral prophylaxis is possible.
✘ Tell them breastfeeding gives enough vitamin K: Breast milk is low in vitamin K.'),
('Midwifery · Care of the Newborn', 'A well newborn vomits fresh blood after a feed; the mother has cracked bleeding nipples. The likely cause is', '["Swallowed maternal blood", "Vitamin K deficiency bleeding only", "Normal posseting", "Pyloric stenosis"]'::jsonb, 0, '✔ Swallowed maternal blood: This is self-limiting; the nipples should be treated and other causes excluded if in doubt.

Why the other options are wrong:
✘ Vitamin K deficiency bleeding only: This must be considered, but swallowed blood is likely here.
✘ Pyloric stenosis: That causes non-bloody projectile vomiting later.
✘ Normal posseting: Blood is not normal posseting.'),
('Midwifery · Care of the Newborn', 'Thrombocytopenia in the newborn is a platelet count below', '["500 × 10⁹/l", "150 × 10⁹/l", "1000 × 10⁹/l", "300 × 10⁹/l"]'::jsonb, 1, '✔ 150 × 10⁹/l: Severe thrombocytopenia is below 50 × 10⁹/l, with risk of serious bleeding.

Why the other options are wrong:
✘ 500 × 10⁹/l: That would be high.
✘ 1000 × 10⁹/l: That would be very high.
✘ 300 × 10⁹/l: Within normal range.'),
('Midwifery · Care of the Newborn', 'In disseminated intravascular coagulation, bleeding occurs because', '["The baby has too many platelets", "Vitamin K is always in excess", "The blood is too thick", "Clotting factors and platelets are used up by widespread abnormal clotting triggered by an underlying illness"]'::jsonb, 3, '✔ Clotting factors and platelets are used up by widespread abnormal clotting triggered by an underlying illness: Treatment targets the cause and replaces clotting factors.

Why the other options are wrong:
✘ The baby has too many platelets: Platelets are consumed.
✘ Vitamin K is always in excess: Not the mechanism.
✘ The blood is too thick: Not the mechanism.'),
('Midwifery · Care of the Newborn', 'Which are recognised causes of neonatal DIC?', '["Normal breastfeeding", "Normal birth weight", "Mongolian spots", "Severe infection, asphyxia, hypothermia and placental abruption"]'::jsonb, 3, '✔ Severe infection, asphyxia, hypothermia and placental abruption: These trigger release of tissue thromboplastin and widespread clotting.

Why the other options are wrong:
✘ Normal breastfeeding: Not a cause.
✘ Mongolian spots: Not a cause.
✘ Normal birth weight: Not a cause.'),
('Midwifery · Care of the Newborn', 'A subtle neonatal seizure may appear as', '["A loud cry when hungry", "Repetitive lip smacking, eye deviation, cycling leg movements or apnoea", "Sneezing", "Hiccups"]'::jsonb, 1, '✔ Repetitive lip smacking, eye deviation, cycling leg movements or apnoea: Subtle seizures are easily missed.

Why the other options are wrong:
✘ A loud cry when hungry: Normal behaviour.
✘ Hiccups: Normal.
✘ Sneezing: Normal.'),
('Midwifery · Care of the Newborn', 'The commonest cause of neonatal seizures is', '["Breastfeeding", "Fever from overheating only", "Teething", "Hypoxic-ischaemic encephalopathy"]'::jsonb, 3, '✔ Hypoxic-ischaemic encephalopathy: Haemorrhage, stroke, infection and metabolic causes are other important causes.

Why the other options are wrong:
✘ Teething: Not in newborns.
✘ Fever from overheating only: Not the commonest.
✘ Breastfeeding: Not a cause.'),
('Midwifery · Care of the Newborn', 'When a newborn has a seizure, a readily treatable cause that must be checked immediately is', '["Weight centile only", "Hypoglycaemia", "Hair colour", "Head circumference only"]'::jsonb, 1, '✔ Hypoglycaemia: A low blood glucose is quickly corrected and can cause brain damage if missed.

Why the other options are wrong:
✘ Hair colour: Irrelevant.
✘ Weight centile only: Not urgent.
✘ Head circumference only: Not the urgent check.'),
('Midwifery · Care of the Newborn', 'Immediate care of a convulsing newborn includes', '["Feeding the baby during the seizure", "Putting something in the mouth to stop tongue biting", "Calling for help, ensuring a clear airway, giving oxygen if needed, checking blood glucose and recording the seizure", "Leaving the baby alone"]'::jsonb, 2, '✔ Calling for help, ensuring a clear airway, giving oxygen if needed, checking blood glucose and recording the seizure: Anticonvulsants such as phenobarbital may then be prescribed.

Why the other options are wrong:
✘ Putting something in the mouth to stop tongue biting: Never do this.
✘ Feeding the baby during the seizure: Risk of aspiration.
✘ Leaving the baby alone: Close observation is needed.'),
('Midwifery · Care of the Newborn', 'The first-line anticonvulsant commonly used for neonatal seizures is', '["Aspirin", "Vitamin K", "Insulin", "Phenobarbital"]'::jsonb, 3, '✔ Phenobarbital: Phenytoin, benzodiazepines and newer drugs are second-line options.

Why the other options are wrong:
✘ Aspirin: Not an anticonvulsant.
✘ Insulin: Not an anticonvulsant.
✘ Vitamin K: Not an anticonvulsant.'),
('Midwifery · Care of the Newborn', 'The overall incidence of major congenital malformations is about', '["0.01%", "15%", "2–3% of births", "30%"]'::jsonb, 2, '✔ 2–3% of births: Every midwife will care for affected families during her career.

Why the other options are wrong:
✘ 30%: Far too high.
✘ 0.01%: Far too low.
✘ 15%: Too high.'),
('Midwifery · Care of the Newborn', 'Who should usually tell the parents when a malformation is noticed at birth?', '["Only the hospital manager", "No one until the baby is discharged", "The midwife present, honestly and sensitively, showing them the anomaly and arranging an early paediatric review", "A relative instead of staff"]'::jsonb, 2, '✔ The midwife present, honestly and sensitively, showing them the anomaly and arranging an early paediatric review: Evasion damages trust; parents usually ask straight away if the baby is all right.

Why the other options are wrong:
✘ No one until the baby is discharged: Delay increases distress.
✘ Only the hospital manager: Not appropriate.
✘ A relative instead of staff: Professionals should tell them.'),
('Midwifery · Care of the Newborn', 'For each pregnancy, the risk of an affected baby when one parent has an autosomal dominant condition is', '["100%", "1 in 4 (25%)", "1 in 2 (50%)", "1 in 100"]'::jsonb, 2, '✔ 1 in 2 (50%): A single copy of the abnormal gene causes the condition.

Why the other options are wrong:
✘ 1 in 4 (25%): That applies to two carrier parents in recessive conditions.
✘ 1 in 100: Too low.
✘ 100%: Not every child inherits it.'),
('Midwifery · Care of the Newborn', 'When both parents carry an autosomal recessive condition such as sickle cell disease, the risk for each pregnancy is', '["100%", "1 in 4 (25%)", "Zero", "1 in 2"]'::jsonb, 1, '✔ 1 in 4 (25%): The child must inherit an abnormal gene from each parent.

Why the other options are wrong:
✘ 1 in 2: That is dominant inheritance.
✘ Zero: There is a risk.
✘ 100%: Not every child.'),
('Midwifery · Care of the Newborn', 'X-linked recessive conditions such as haemophilia mainly affect', '["Boys, with mothers usually being carriers", "Both sexes equally", "Girls only", "Only first-born children"]'::jsonb, 0, '✔ Boys, with mothers usually being carriers: Each son of a carrier mother has a 50% chance of being affected.

Why the other options are wrong:
✘ Girls only: Girls are usually carriers.
✘ Both sexes equally: Males are mainly affected.
✘ Only first-born children: Not related to birth order.'),
('Midwifery · Care of the Newborn', 'Which is a teratogen?', '["Folic acid", "Vitamin K", "Iron", "Sodium valproate"]'::jsonb, 3, '✔ Sodium valproate: Teratogens are agents that increase the incidence of malformations; anticonvulsants, warfarin, alcohol and rubella are examples.

Why the other options are wrong:
✘ Folic acid: Folic acid reduces neural tube defects.
✘ Iron: Not a teratogen.
✘ Vitamin K: Not a teratogen.'),
('Midwifery · Care of the Newborn', 'Which group of features is typical of Down syndrome?', '["Upslanting eyes, flat occiput, single palmar crease, sandal gap and hypotonia", "Cleft lip and palate with extra digits", "Webbed neck in a girl with normal intelligence", "Overlapping fingers and rocker-bottom feet"]'::jsonb, 0, '✔ Upslanting eyes, flat occiput, single palmar crease, sandal gap and hypotonia: Heart defects, duodenal atresia and hypothyroidism are also commoner.

Why the other options are wrong:
✘ Overlapping fingers and rocker-bottom feet: Typical of Edwards syndrome.
✘ Webbed neck in a girl with normal intelligence: Typical of Turner syndrome.
✘ Cleft lip and palate with extra digits: Typical of Patau syndrome.'),
('Midwifery · Care of the Newborn', 'Most cases of Down syndrome arise from', '["Birth trauma", "Maternal infection", "Vitamin deficiency", "Non-disjunction, producing an extra chromosome 21"]'::jsonb, 3, '✔ Non-disjunction, producing an extra chromosome 21: About 95% are sporadic non-disjunction; a few are translocations, which need genetic counselling.

Why the other options are wrong:
✘ Maternal infection: Not the cause.
✘ Vitamin deficiency: Not the cause.
✘ Birth trauma: Not the cause.'),
('Midwifery · Care of the Newborn', 'If a midwife suspects Down syndrome, she should', '["Take the baby to the neonatal unit saying it is cold, without telling the parents", "Be honest with the parents, avoid definite statements and seek their permission for paediatric review and tests", "Say nothing at all", "Diagnose it definitely herself"]'::jsonb, 1, '✔ Be honest with the parents, avoid definite statements and seek their permission for paediatric review and tests: Taking the baby away under a false pretext destroys trust.

Why the other options are wrong:
✘ Take the baby to the neonatal unit saying it is cold, without telling the parents: This is deceptive.
✘ Diagnose it definitely herself: Confirmation needs chromosome analysis.
✘ Say nothing at all: Parents should be involved.'),
('Midwifery · Care of the Newborn', 'Overlapping fingers and rocker-bottom feet suggest', '["Trisomy 21", "Turner syndrome", "Trisomy 18 (Edwards syndrome)", "Achondroplasia"]'::jsonb, 2, '✔ Trisomy 18 (Edwards syndrome): Most affected babies die within the first year.

Why the other options are wrong:
✘ Trisomy 21: Different features.
✘ Turner syndrome: Different features.
✘ Achondroplasia: Different features.'),
('Midwifery · Care of the Newborn', 'Trisomy 13 (Patau syndrome) is characteristically associated with', '["Normal life expectancy", "Midline defects such as cleft lip and palate, microcephaly and extra digits", "Webbed neck in girls", "Short limbs with large head only"]'::jsonb, 1, '✔ Midline defects such as cleft lip and palate, microcephaly and extra digits: Survival is short.

Why the other options are wrong:
✘ Normal life expectancy: Survival is short.
✘ Webbed neck in girls: That is Turner syndrome.
✘ Short limbs with large head only: That is achondroplasia.'),
('Midwifery · Care of the Newborn', 'Turner syndrome (45,XO) presents as', '["A boy with undescended testes", "A baby with learning disability always", "A baby with cleft palate always", "A girl with a webbed neck, widely spaced nipples and puffy feet, usually of normal intelligence"]'::jsonb, 3, '✔ A girl with a webbed neck, widely spaced nipples and puffy feet, usually of normal intelligence: Puberty fails without treatment; heart defects such as coarctation may occur.

Why the other options are wrong:
✘ A boy with undescended testes: It affects girls.
✘ A baby with learning disability always: Intelligence is usually normal.
✘ A baby with cleft palate always: Not typical.'),
('Midwifery · Care of the Newborn', 'Maternal polyhydramnios and a ''mucousy'' newborn who chokes and becomes cyanosed with the first feed suggest', '["Normal transition", "Cleft lip only", "Oesophageal atresia", "Pyloric stenosis"]'::jsonb, 2, '✔ Oesophageal atresia: The fetus could not swallow amniotic fluid, and secretions pool in the blind upper pouch.

Why the other options are wrong:
✘ Normal transition: Not normal.
✘ Pyloric stenosis: That presents at a few weeks.
✘ Cleft lip only: Not typical.'),
('Midwifery · Care of the Newborn', 'If oesophageal atresia is suspected, the baby should be', '["Given oral glucose", "Kept nil by mouth with continuous suction of the upper pouch (e.g. Replogle tube) and transferred for surgery", "Fed formula to test swallowing", "Sent home to feed later"]'::jsonb, 1, '✔ Kept nil by mouth with continuous suction of the upper pouch (e.g. Replogle tube) and transferred for surgery: This prevents aspiration pneumonia.

Why the other options are wrong:
✘ Fed formula to test swallowing: Feeding risks aspiration.
✘ Given oral glucose: Not by mouth.
✘ Sent home to feed later: It is a surgical emergency.'),
('Midwifery · Care of the Newborn', 'VACTERL association includes', '["Only skin birthmarks", "Only eye defects", "Vertebral, anal, cardiac, tracheo-oesophageal, renal and limb anomalies", "Normal findings"]'::jsonb, 2, '✔ Vertebral, anal, cardiac, tracheo-oesophageal, renal and limb anomalies: Babies with one should be checked for the others.

Why the other options are wrong:
✘ Only skin birthmarks: Not the association.
✘ Only eye defects: Not the association.
✘ Normal findings: It is a group of anomalies.'),
('Midwifery · Care of the Newborn', 'A ''double bubble'' on abdominal X-ray of a vomiting newborn indicates', '["Duodenal atresia", "Oesophageal atresia without fistula", "Normal bowel gas", "Hirschsprung''s disease"]'::jsonb, 0, '✔ Duodenal atresia: Gas in the stomach and the duodenum above the blockage forms two bubbles; it is linked with Down syndrome.

Why the other options are wrong:
✘ Normal bowel gas: Not normal.
✘ Hirschsprung''s disease: Different pattern.
✘ Oesophageal atresia without fistula: Usually no abdominal gas then.'),
('Midwifery · Care of the Newborn', 'Green (bile-stained) vomiting in a newborn should be treated as', '["A possible surgical emergency such as malrotation with volvulus until proven otherwise", "Normal possetting", "Overfeeding", "A sign of hunger"]'::jsonb, 0, '✔ A possible surgical emergency such as malrotation with volvulus until proven otherwise: Delay can lead to loss of bowel.

Why the other options are wrong:
✘ Normal possetting: Possets are milky, not green.
✘ Overfeeding: Overfeeding gives milky vomit.
✘ A sign of hunger: Not a sign of hunger.'),
('Midwifery · Care of the Newborn', 'Hirschsprung''s disease is caused by', '["Absence of ganglion (nerve) cells in a segment of bowel, so it cannot relax", "A blocked anus only", "Too many nerve cells", "Infection with E. coli"]'::jsonb, 0, '✔ Absence of ganglion (nerve) cells in a segment of bowel, so it cannot relax: Delayed meconium, distension and vomiting follow; rectal biopsy confirms.

Why the other options are wrong:
✘ Too many nerve cells: Not the cause.
✘ A blocked anus only: Different condition.
✘ Infection with E. coli: Not the cause.'),
('Midwifery · Care of the Newborn', 'Meconium ileus in a newborn should make the midwife think of', '["Neonatal jaundice", "Down syndrome", "Cystic fibrosis", "Hypothyroidism"]'::jsonb, 2, '✔ Cystic fibrosis: Thick, sticky meconium blocks the bowel in about 15% of babies with cystic fibrosis.

Why the other options are wrong:
✘ Down syndrome: More linked to duodenal atresia.
✘ Hypothyroidism: Not typical.
✘ Neonatal jaundice: Not the link.'),
('Midwifery · Care of the Newborn', 'A baby with cleft lip and palate is best fed', '["Lying flat on the back", "Only by intravenous fluids", "In an upright position, using special teats, cups or spoons, with frequent burping", "Never with breast milk"]'::jsonb, 2, '✔ In an upright position, using special teats, cups or spoons, with frequent burping: The baby cannot create suction; patience and support for the mother are vital.

Why the other options are wrong:
✘ Lying flat on the back: Increases choking.
✘ Only by intravenous fluids: Usually unnecessary.
✘ Never with breast milk: Expressed breast milk is valuable.'),
('Midwifery · Care of the Newborn', 'Cleft lip repair is commonly carried out at about', '["10 years", "5 years", "3 months, with the palate repaired at about 6–12 months", "Birth always"]'::jsonb, 2, '✔ 3 months, with the palate repaired at about 6–12 months: Palate repair is done before speech develops.

Why the other options are wrong:
✘ 10 years: Far too late.
✘ Birth always: Usually delayed.
✘ 5 years: Too late for the palate.'),
('Midwifery · Care of the Newborn', 'Pierre Robin sequence consists of', '["Cleft lip only", "Large jaw and small tongue", "Extra digits and heart defect", "A small lower jaw, a tongue that falls back and blocks the airway, and a cleft palate"]'::jsonb, 3, '✔ A small lower jaw, a tongue that falls back and blocks the airway, and a cleft palate: Prone or side positioning and airway support may be needed.

Why the other options are wrong:
✘ Cleft lip only: Not the sequence.
✘ Extra digits and heart defect: Not the sequence.
✘ Large jaw and small tongue: The reverse.'),
('Midwifery · Care of the Newborn', 'Which signs suggest congenital diaphragmatic hernia at birth?', '["Bulging fontanelle", "Extra fingers", "A large distended abdomen and normal breathing", "Cyanosis and difficult resuscitation with a scaphoid (sunken) abdomen and heart sounds displaced to the right"]'::jsonb, 3, '✔ Cyanosis and difficult resuscitation with a scaphoid (sunken) abdomen and heart sounds displaced to the right: Bowel in the chest compresses the lungs; most are left-sided.

Why the other options are wrong:
✘ A large distended abdomen and normal breathing: Not typical.
✘ Bulging fontanelle: Not typical.
✘ Extra fingers: Not related.'),
('Midwifery · Care of the Newborn', 'For a baby with known diaphragmatic hernia, prolonged bag-and-mask ventilation is avoided because', '["It is the treatment of choice", "Air is forced into the stomach and bowel in the chest, further compressing the lungs", "It warms the baby too much", "It cures the hernia"]'::jsonb, 1, '✔ Air is forced into the stomach and bowel in the chest, further compressing the lungs: Early intubation and a large gastric tube are used instead.

Why the other options are wrong:
✘ It warms the baby too much: Not the reason.
✘ It cures the hernia: It does not.
✘ It is the treatment of choice: It is avoided.'),
('Midwifery · Care of the Newborn', 'Laryngomalacia usually presents as', '["Silent apnoea from birth", "Bile-stained vomiting", "Inspiratory stridor that is worse when crying but usually settles with time", "Expiratory wheeze from asthma"]'::jsonb, 2, '✔ Inspiratory stridor that is worse when crying but usually settles with time: It is due to soft laryngeal cartilage; severe or atypical stridor needs investigation.

Why the other options are wrong:
✘ Expiratory wheeze from asthma: Not asthma.
✘ Silent apnoea from birth: Not typical.
✘ Bile-stained vomiting: Not respiratory.'),
('Midwifery · Care of the Newborn', 'The commonest cyanotic congenital heart defect presenting in the newborn period is', '["Transposition of the great arteries", "Atrial septal defect", "Patent ductus arteriosus", "Ventricular septal defect"]'::jsonb, 0, '✔ Transposition of the great arteries: The aorta arises from the right ventricle and the pulmonary artery from the left, so survival depends on mixing.

Why the other options are wrong:
✘ Ventricular septal defect: Usually acyanotic.
✘ Atrial septal defect: Usually acyanotic and silent.
✘ Patent ductus arteriosus: Usually acyanotic.'),
('Midwifery · Care of the Newborn', 'The four parts of tetralogy of Fallot are', '["Coarctation, VSD, ASD and transposition", "Four separate holes in the heart", "Pulmonary stenosis, ventricular septal defect, overriding aorta and right ventricular hypertrophy", "Atrial septal defect, mitral stenosis, aortic stenosis and patent ductus"]'::jsonb, 2, '✔ Pulmonary stenosis, ventricular septal defect, overriding aorta and right ventricular hypertrophy: Cyanosis often develops after the first weeks.

Why the other options are wrong:
✘ Atrial septal defect, mitral stenosis, aortic stenosis and patent ductus: Incorrect.
✘ Coarctation, VSD, ASD and transposition: Incorrect.
✘ Four separate holes in the heart: Incorrect.'),
('Midwifery · Care of the Newborn', 'A prostaglandin infusion is given to a baby with a duct-dependent heart lesion in order to', '["Keep the ductus arteriosus open until definitive treatment", "Lower blood glucose", "Close the ductus arteriosus", "Stop breathing"]'::jsonb, 0, '✔ Keep the ductus arteriosus open until definitive treatment: The baby''s circulation depends on blood flowing through the duct.

Why the other options are wrong:
✘ Close the ductus arteriosus: Indomethacin closes it.
✘ Stop breathing: Apnoea is a side effect, not the aim.
✘ Lower blood glucose: Not the aim.'),
('Midwifery · Care of the Newborn', 'Why must facilities for respiratory support be available when a baby is on a prostaglandin infusion?', '["Prostaglandin can cause apnoea, especially at higher doses", "It makes the baby jaundiced", "It causes hyperglycaemia", "It is given by inhalation"]'::jsonb, 0, '✔ Prostaglandin can cause apnoea, especially at higher doses: The baby may need ventilation.

Why the other options are wrong:
✘ It causes hyperglycaemia: Not the main risk.
✘ It makes the baby jaundiced: Not the main risk.
✘ It is given by inhalation: It is given intravenously.'),
('Midwifery · Care of the Newborn', 'The commonest cause of a heart murmur from a congenital defect in term infants is', '["Hypoplastic left heart", "Tetralogy of Fallot", "Ventricular septal defect", "Transposition of the great arteries"]'::jsonb, 2, '✔ Ventricular septal defect: Many small VSDs close on their own.

Why the other options are wrong:
✘ Transposition of the great arteries: Usually no loud murmur.
✘ Hypoplastic left heart: Less common.
✘ Tetralogy of Fallot: Less common.'),
('Midwifery · Care of the Newborn', 'A baby with anencephaly', '["Has only a small skin defect", "Has a normal life expectancy", "Has no forebrain or skull vault and the condition is not compatible with sustained life", "Can be cured by surgery"]'::jsonb, 2, '✔ Has no forebrain or skull vault and the condition is not compatible with sustained life: Care is palliative; parents should be supported to see and hold their baby, wrapped first.

Why the other options are wrong:
✘ Can be cured by surgery: It cannot.
✘ Has a normal life expectancy: It is fatal.
✘ Has only a small skin defect: It is severe.'),
('Midwifery · Care of the Newborn', 'In a meningomyelocele', '["There is never any disability", "The sac contains only meninges and CSF", "There is no visible lesion", "The sac contains spinal cord and nerves, so there is usually leg paralysis and bladder and bowel dysfunction"]'::jsonb, 3, '✔ The sac contains spinal cord and nerves, so there is usually leg paralysis and bladder and bowel dysfunction: Hydrocephalus is often associated.

Why the other options are wrong:
✘ The sac contains only meninges and CSF: That is a meningocele.
✘ There is no visible lesion: That is spina bifida occulta.
✘ There is never any disability: Disability is common.'),
('Midwifery · Care of the Newborn', 'Immediate care of an open spina bifida lesion includes', '["Applying antiseptic powder", "Covering it with a sterile non-adherent moist dressing, nursing the baby prone and protecting it from pressure and faecal contamination", "Leaving it exposed to dry", "Lying the baby on its back on the lesion"]'::jsonb, 1, '✔ Covering it with a sterile non-adherent moist dressing, nursing the baby prone and protecting it from pressure and faecal contamination: This reduces infection and damage; surgery follows.

Why the other options are wrong:
✘ Leaving it exposed to dry: Increases infection and damage.
✘ Lying the baby on its back on the lesion: Causes pressure damage.
✘ Applying antiseptic powder: Not recommended.'),
('Midwifery · Care of the Newborn', 'Signs of hydrocephalus in a newborn include', '["A small head and sunken fontanelle", "Rapidly increasing head circumference, tense fontanelle, separated sutures and ''setting-sun'' eyes", "Normal head growth", "Overlapping sutures that close early"]'::jsonb, 1, '✔ Rapidly increasing head circumference, tense fontanelle, separated sutures and ''setting-sun'' eyes: Treatment often involves a ventriculoperitoneal shunt.

Why the other options are wrong:
✘ A small head and sunken fontanelle: Opposite findings.
✘ Overlapping sutures that close early: Not hydrocephalus.
✘ Normal head growth: Growth is excessive.'),
('Midwifery · Care of the Newborn', 'Which advice reduces the risk of neural tube defects?', '["Taking folic acid before conception and in early pregnancy", "Avoiding all fruit", "Taking vitamin K in labour", "Taking iron only in the third trimester"]'::jsonb, 0, '✔ Taking folic acid before conception and in early pregnancy: This substantially lowers the incidence of spina bifida and anencephaly.

Why the other options are wrong:
✘ Taking vitamin K in labour: Not related.
✘ Avoiding all fruit: Not related.
✘ Taking iron only in the third trimester: Too late and not the key nutrient.'),
('Midwifery · Care of the Newborn', 'A Pavlik harness is used to treat', '["Club foot", "Developmental dysplasia of the hip, keeping the hips flexed and abducted", "Torticollis", "Fractured clavicle"]'::jsonb, 1, '✔ Developmental dysplasia of the hip, keeping the hips flexed and abducted: It is usually worn continuously, including during nappy changes and bathing.

Why the other options are wrong:
✘ Club foot: Club foot uses casts and boots.
✘ Fractured clavicle: Not the treatment.
✘ Torticollis: Not the treatment.'),
('Midwifery · Care of the Newborn', 'A baby is born with multiple fractures and blue sclerae. The likely condition is', '["Normal birth trauma", "Down syndrome", "Achondroplasia", "Osteogenesis imperfecta (brittle bone disease)"]'::jsonb, 3, '✔ Osteogenesis imperfecta (brittle bone disease): A collagen disorder; handle with great care.

Why the other options are wrong:
✘ Achondroplasia: Short limbs, not multiple fractures.
✘ Down syndrome: Not fractures.
✘ Normal birth trauma: Multiple fractures suggest a bone disorder.'),
('Midwifery · Care of the Newborn', 'Achondroplasia is', '["An infection of the bones", "Caused by maternal diabetes", "A chromosomal trisomy", "An autosomal dominant condition with short limbs and a relatively large head, often arising as a new mutation"]'::jsonb, 3, '✔ An autosomal dominant condition with short limbs and a relatively large head, often arising as a new mutation: Many affected babies are born to parents of normal height.

Why the other options are wrong:
✘ An infection of the bones: Not infection.
✘ A chromosomal trisomy: It is a single-gene disorder.
✘ Caused by maternal diabetes: Not the cause.'),
('Midwifery · Care of the Newborn', 'Potter sequence results from', '["Breech presentation only", "Absent or severely abnormal kidneys causing severe oligohydramnios, which leads to lung hypoplasia, a flattened face and limb deformities", "Maternal anaemia", "Excess amniotic fluid"]'::jsonb, 1, '✔ Absent or severely abnormal kidneys causing severe oligohydramnios, which leads to lung hypoplasia, a flattened face and limb deformities: Adequate amniotic fluid is essential for lung development.

Why the other options are wrong:
✘ Excess amniotic fluid: That is polyhydramnios.
✘ Maternal anaemia: Not the cause.
✘ Breech presentation only: Not the cause.'),
('Midwifery · Care of the Newborn', 'In a baby boy, a poor urinary stream and a distended bladder suggest', '["Normal newborn voiding", "Posterior urethral valves", "Undescended testes", "Hypospadias only"]'::jsonb, 1, '✔ Posterior urethral valves: They obstruct urine outflow and can damage the kidneys.

Why the other options are wrong:
✘ Normal newborn voiding: Not normal.
✘ Hypospadias only: Hypospadias affects meatus position.
✘ Undescended testes: Not related.'),
('Midwifery · Care of the Newborn', 'Undescended testes that have not descended by about one year are usually treated by', '["Orchidopexy (surgical placement in the scrotum)", "Hormone injections at birth always", "No treatment ever", "Circumcision"]'::jsonb, 0, '✔ Orchidopexy (surgical placement in the scrotum): This protects fertility and reduces cancer risk.

Why the other options are wrong:
✘ Hormone injections at birth always: Not standard.
✘ No treatment ever: Surgery is advised.
✘ Circumcision: Not related.'),
('Midwifery · Care of the Newborn', 'A congenital adrenal hyperplasia baby may suddenly become very ill in the first weeks because of', '["A salt-losing crisis with vomiting, dehydration, low sodium, high potassium and collapse", "Excess vitamin K", "Hyperthyroidism", "Too much cortisol"]'::jsonb, 0, '✔ A salt-losing crisis with vomiting, dehydration, low sodium, high potassium and collapse: Aldosterone and cortisol are deficient; urgent fluid and hormone replacement are needed.

Why the other options are wrong:
✘ Too much cortisol: Cortisol is deficient.
✘ Hyperthyroidism: Not related.
✘ Excess vitamin K: Not related.'),
('Midwifery · Care of the Newborn', 'Features of fetal alcohol syndrome include', '["Growth restriction, small head, short eye openings, smooth philtrum and thin upper lip", "Large head and long philtrum", "Extra digits only", "Macrosomia"]'::jsonb, 0, '✔ Growth restriction, small head, short eye openings, smooth philtrum and thin upper lip: Learning and behavioural problems persist.

Why the other options are wrong:
✘ Large head and long philtrum: Not typical.
✘ Extra digits only: Not typical.
✘ Macrosomia: Growth is restricted.'),
('Midwifery · Care of the Newborn', 'The safest advice about alcohol in pregnancy is', '["Alcohol only matters after 30 weeks", "One glass daily is safe", "Only spirits are harmful", "To avoid alcohol completely, as no safe level is known"]'::jsonb, 3, '✔ To avoid alcohol completely, as no safe level is known: Alcohol is a leading preventable cause of learning disability.

Why the other options are wrong:
✘ One glass daily is safe: No safe level is known.
✘ Only spirits are harmful: All alcohol is harmful.
✘ Alcohol only matters after 30 weeks: It can harm throughout pregnancy.'),
('Midwifery · Care of the Newborn', 'A midwife who has cared for a family whose baby had a major malformation may need', '["Debriefing and support from colleagues or a supervisor", "No support, as it is part of the job", "To avoid such families in future", "To hide her feelings always"]'::jsonb, 0, '✔ Debriefing and support from colleagues or a supervisor: The emotional demands of such care are significant.

Why the other options are wrong:
✘ No support, as it is part of the job: Support improves care and wellbeing.
✘ To avoid such families in future: Students and staff should gain experience.
✘ To hide her feelings always: Acknowledging feelings is healthy.'),
('Midwifery · Care of the Newborn', 'A very red (plethoric) newborn may have', '["Normal colour always", "Severe anaemia", "Hypothermia only", "Polycythaemia, for example from twin-to-twin transfusion, delayed cord clamping, growth restriction or a diabetic mother"]'::jsonb, 3, '✔ Polycythaemia, for example from twin-to-twin transfusion, delayed cord clamping, growth restriction or a diabetic mother: A high red cell count can cause jaundice and other problems.

Why the other options are wrong:
✘ Severe anaemia: Anaemia causes pallor.
✘ Hypothermia only: Cold babies are often pale.
✘ Normal colour always: Marked plethora warrants assessment.'),
('Midwifery · Care of the Newborn', 'A newborn''s respiratory rate is consistently above 60 breaths per minute. This is', '["Bradypnoea", "Normal for all newborns", "Tachypnoea, a sign of respiratory distress", "A sign of hunger only"]'::jsonb, 2, '✔ Tachypnoea, a sign of respiratory distress: Normal newborn rates are about 40–60 per minute.

Why the other options are wrong:
✘ Normal for all newborns: Above 60 persistently is abnormal.
✘ Bradypnoea: That is slow breathing.
✘ A sign of hunger only: It needs assessment.'),
('Midwifery · Care of the Newborn', 'Expiratory grunting in a newborn is caused by', '["Teething", "Crying with hunger", "Normal digestion", "Partial closure of the glottis during expiration to keep the airways from collapsing"]'::jsonb, 3, '✔ Partial closure of the glottis during expiration to keep the airways from collapsing: It is a sign of respiratory distress.

Why the other options are wrong:
✘ Normal digestion: Not the cause.
✘ Teething: Not in newborns.
✘ Crying with hunger: Not the mechanism.'),
('Midwifery · Care of the Newborn', 'Apnoea in a newborn is defined as an absence of breathing for more than', '["5 minutes", "1 hour", "20 seconds", "2 seconds"]'::jsonb, 2, '✔ 20 seconds: Shorter pauses are normal in the irregular newborn breathing pattern.

Why the other options are wrong:
✘ 2 seconds: Too short.
✘ 5 minutes: Far too long.
✘ 1 hour: Not compatible with life.'),
('Midwifery · Care of the Newborn', 'Which is NOT usually a cause of hypotonia (floppiness) in a newborn?', '["Maternal sedative drugs", "Infection", "Being well fed and asleep for a short time", "Hypoglycaemia"]'::jsonb, 2, '✔ Being well fed and asleep for a short time: Normal sleep is not hypotonia; drugs, infection, hypoglycaemia, encephalopathy and Down syndrome are causes.

Why the other options are wrong:
✘ Maternal sedative drugs: A cause.
✘ Infection: A cause.
✘ Hypoglycaemia: A cause.'),
('Midwifery · Care of the Newborn', 'About what percentage of term babies pass meconium within 24 hours of birth?', '["0%", "10%", "50%", "About 97%"]'::jsonb, 3, '✔ About 97%: Failure to pass meconium by 48 hours should prompt checks for Hirschsprung''s disease and other obstruction.

Why the other options are wrong:
✘ 10%: Far too low.
✘ 50%: Too low.
✘ 0%: Most do pass meconium.'),
('Midwifery · Care of the Newborn', 'Neonatal encephalopathy describes', '["Abnormal consciousness, tone, reflexes and sometimes seizures in a newborn, most often due to hypoxia-ischaemia around birth", "A normal sleepy baby after a feed", "Neonatal jaundice", "A skin rash"]'::jsonb, 0, '✔ Abnormal consciousness, tone, reflexes and sometimes seizures in a newborn, most often due to hypoxia-ischaemia around birth: It is graded mild, moderate or severe.

Why the other options are wrong:
✘ A normal sleepy baby after a feed: Not encephalopathy.
✘ Neonatal jaundice: Different condition.
✘ A skin rash: Not encephalopathy.'),
('Midwifery · Care of the Newborn', 'Therapeutic cooling for hypoxic-ischaemic encephalopathy involves', '["Lowering core temperature to 33–34 °C for 72 hours, started within 6 hours of birth", "Cooling to 25 °C for 1 week", "Warming the baby to 40 °C", "Cooling only after 3 days"]'::jsonb, 0, '✔ Lowering core temperature to 33–34 °C for 72 hours, started within 6 hours of birth: It reduces death and disability in moderate to severe encephalopathy.

Why the other options are wrong:
✘ Cooling to 25 °C for 1 week: Far too cold and long.
✘ Cooling only after 3 days: Must start within 6 hours.
✘ Warming the baby to 40 °C: That is hyperthermia.'),
('Midwifery · Care of the Newborn', 'Which finding suggests a baby may need assessment for therapeutic cooling?', '["An Apgar score below 5 at 5 minutes with a very low cord pH and abnormal neurology", "Mild acrocyanosis", "Normal Apgar of 9 at 5 minutes", "A loud cry at birth"]'::jsonb, 0, '✔ An Apgar score below 5 at 5 minutes with a very low cord pH and abnormal neurology: These indicate significant hypoxia-ischaemia.

Why the other options are wrong:
✘ A loud cry at birth: Reassuring.
✘ Normal Apgar of 9 at 5 minutes: Reassuring.
✘ Mild acrocyanosis: Normal.'),
('Midwifery · Care of the Newborn', 'A baby with mild neonatal encephalopathy usually', '["Needs intensive care for weeks", "Has a poor long-term outcome", "Has frequent prolonged seizures", "Is hyper-alert with mildly reduced tone and poor feeding for up to 24 hours, then recovers normally"]'::jsonb, 3, '✔ Is hyper-alert with mildly reduced tone and poor feeding for up to 24 hours, then recovers normally: Cooling has not been shown to benefit mild cases.

Why the other options are wrong:
✘ Has frequent prolonged seizures: Severe features.
✘ Needs intensive care for weeks: Not typical of mild cases.
✘ Has a poor long-term outcome: Outcome is usually normal.'),
('Midwifery · Care of the Newborn', 'Early signs of bacterial infection in a newborn may include', '["Rapid weight gain", "Normal stools only", "Temperature instability, poor feeding, lethargy, fast breathing and unexplained heart rate changes", "A strong cry and eager feeding"]'::jsonb, 2, '✔ Temperature instability, poor feeding, lethargy, fast breathing and unexplained heart rate changes: Signs are often subtle, so the baby who seems ''not right'' needs review.

Why the other options are wrong:
✘ A strong cry and eager feeding: Reassuring.
✘ Normal stools only: Not a sign of infection.
✘ Rapid weight gain: Not typical.'),
('Midwifery · Care of the Newborn', 'A septic screen in a newborn usually includes', '["Eye examination only", "Hearing test", "Chest X-ray only", "Blood culture, full blood count, C-reactive protein and lumbar puncture"]'::jsonb, 3, '✔ Blood culture, full blood count, C-reactive protein and lumbar puncture: IV antibiotics are started without waiting for results.

Why the other options are wrong:
✘ Chest X-ray only: Not sufficient.
✘ Hearing test: Not a septic test.
✘ Eye examination only: Not sufficient.'),
('Midwifery · Care of the Newborn', 'The commonest cause of early-onset neonatal sepsis in the UK is', '["Staphylococcus epidermidis in term babies", "Rubella", "Group B streptococcus", "Candida"]'::jsonb, 2, '✔ Group B streptococcus: E. coli is the other common organism.

Why the other options are wrong:
✘ Candida: Not the commonest.
✘ Staphylococcus epidermidis in term babies: Not the commonest early-onset cause.
✘ Rubella: A virus, not the commonest sepsis cause.'),
('Midwifery · Care of the Newborn', 'Which is a risk factor for early-onset Group B streptococcal infection in the baby?', '["Prolonged rupture of membranes for more than 18 hours", "Vitamin K given at birth", "Being born at 40 weeks with intact membranes and no fever", "Breastfeeding"]'::jsonb, 0, '✔ Prolonged rupture of membranes for more than 18 hours: Maternal fever in labour, preterm birth, maternal GBS carriage and a previous affected baby are others.

Why the other options are wrong:
✘ Being born at 40 weeks with intact membranes and no fever: Low risk.
✘ Breastfeeding: Not a risk factor.
✘ Vitamin K given at birth: Not a risk factor.'),
('Midwifery · Care of the Newborn', 'To be most effective, intrapartum antibiotics for GBS prophylaxis should be given at least', '["4 hours before birth", "4 weeks before birth", "4 minutes before birth", "4 days after birth"]'::jsonb, 0, '✔ 4 hours before birth: This allows adequate antibiotic levels in the amniotic fluid and fetus.

Why the other options are wrong:
✘ 4 minutes before birth: Too short.
✘ 4 days after birth: That is treatment, not prophylaxis.
✘ 4 weeks before birth: Not appropriate timing.'),
('Midwifery · Care of the Newborn', 'Most babies with early-onset GBS disease show signs', '["Only after 2 weeks", "Within the first 24 hours of life", "At 6 months", "Never before day 7"]'::jsonb, 1, '✔ Within the first 24 hours of life: A baby who is well at 12–24 hours is unlikely to develop early-onset disease.

Why the other options are wrong:
✘ Only after 2 weeks: That is late-onset.
✘ At 6 months: Too late.
✘ Never before day 7: Most present early.'),
('Midwifery · Care of the Newborn', 'Signs of meningitis in a newborn may include', '["Normal behaviour always", "Increased appetite", "Strong neck stiffness always present", "Irritability, high-pitched cry, poor feeding, bulging fontanelle and seizures"]'::jsonb, 3, '✔ Irritability, high-pitched cry, poor feeding, bulging fontanelle and seizures: Neck stiffness is often absent in infants.

Why the other options are wrong:
✘ Strong neck stiffness always present: Often absent in newborns.
✘ Increased appetite: Not typical.
✘ Normal behaviour always: Signs are present.'),
('Midwifery · Care of the Newborn', 'After neonatal meningitis, follow-up is especially important for', '["Tooth decay", "Hair loss", "Hearing loss and other neurological disability", "Excess height"]'::jsonb, 2, '✔ Hearing loss and other neurological disability: Serious disability affects a significant minority of survivors.

Why the other options are wrong:
✘ Tooth decay: Not the main concern.
✘ Hair loss: Not the main concern.
✘ Excess height: Not the main concern.'),
('Midwifery · Care of the Newborn', 'Maternal rubella in the first 12 weeks of pregnancy may cause', '["Cataracts, deafness, heart defects and microcephaly in the baby", "No effects on the baby", "Extra fingers only", "Only a mild rash in the baby"]'::jsonb, 0, '✔ Cataracts, deafness, heart defects and microcephaly in the baby: Risk is highest in the first trimester.

Why the other options are wrong:
✘ No effects on the baby: Effects can be severe.
✘ Only a mild rash in the baby: More serious effects occur.
✘ Extra fingers only: Not typical.'),
('Midwifery · Care of the Newborn', 'A baby with congenital rubella should be', '["Separated from the mother permanently", "Isolated from other babies and pregnant women but kept with the mother", "Kept with other newborns", "Discharged with no follow-up"]'::jsonb, 1, '✔ Isolated from other babies and pregnant women but kept with the mother: Affected babies are highly infectious.

Why the other options are wrong:
✘ Kept with other newborns: Risk of spread.
✘ Separated from the mother permanently: The mother is immune.
✘ Discharged with no follow-up: Long-term follow-up is needed.'),
('Midwifery · Care of the Newborn', 'Varicella zoster immunoglobulin (VZIG) is offered to a newborn whose mother develops chickenpox', '["From 7 days before to about 28 days after birth (especially the critical days around birth)", "Only if the baby already has a rash", "Only in the first trimester", "Never"]'::jsonb, 0, '✔ From 7 days before to about 28 days after birth (especially the critical days around birth): The baby lacks maternal antibodies and may develop severe neonatal varicella.

Why the other options are wrong:
✘ Only in the first trimester: That concerns fetal varicella syndrome.
✘ Only if the baby already has a rash: Given to prevent disease.
✘ Never: It is recommended.'),
('Midwifery · Care of the Newborn', 'Toxoplasmosis infection in pregnancy is best prevented by advising women to', '["Drink only bottled water", "Avoid all fruit", "Take antibiotics routinely", "Avoid cat faeces and undercooked meat, wash hands and kitchen surfaces after handling raw meat"]'::jsonb, 3, '✔ Avoid cat faeces and undercooked meat, wash hands and kitchen surfaces after handling raw meat: Health education greatly reduces infection.

Why the other options are wrong:
✘ Avoid all fruit: Not the advice.
✘ Drink only bottled water: Not the main advice.
✘ Take antibiotics routinely: Not recommended.'),
('Midwifery · Care of the Newborn', 'Oral thrush in a breastfed baby should be managed by', '["Scraping the white patches off", "Stopping breastfeeding", "Treating the baby only", "Treating both baby and the mother''s nipples with antifungal treatment at the same time"]'::jsonb, 3, '✔ Treating both baby and the mother''s nipples with antifungal treatment at the same time: Otherwise infection passes back and forth.

Why the other options are wrong:
✘ Stopping breastfeeding: Not necessary.
✘ Treating the baby only: Reinfection is likely.
✘ Scraping the white patches off: This causes bleeding.'),
('Midwifery · Care of the Newborn', 'A purulent eye discharge in a baby within 21 days of birth should be', '["Swabbed for culture including chlamydia and gonorrhoea, with prompt medical review", "Ignored as a blocked tear duct", "Treated only after 6 weeks", "Treated with breast milk only"]'::jsonb, 0, '✔ Swabbed for culture including chlamydia and gonorrhoea, with prompt medical review: Ophthalmia neonatorum can damage the cornea and cause blindness.

Why the other options are wrong:
✘ Ignored as a blocked tear duct: Infection must be excluded.
✘ Treated with breast milk only: Not adequate for serious infection.
✘ Treated only after 6 weeks: Too late.'),
('Midwifery · Care of the Newborn', 'Transient tachypnoea of the newborn is most common after', '["Home births only", "Long vaginal births", "Breastfeeding", "Elective caesarean section before labour"]'::jsonb, 3, '✔ Elective caesarean section before labour: Lung fluid is cleared more slowly without labour; it usually resolves within about 24 hours.

Why the other options are wrong:
✘ Long vaginal births: Labour helps clear lung fluid.
✘ Breastfeeding: Not related.
✘ Home births only: Not related.'),
('Midwifery · Care of the Newborn', 'Respiratory distress syndrome in preterm babies is caused by', '["Meconium in the lungs", "Too much surfactant", "Bacterial infection always", "Deficiency of surfactant, so alveoli collapse at the end of each breath"]'::jsonb, 3, '✔ Deficiency of surfactant, so alveoli collapse at the end of each breath: Antenatal steroids and exogenous surfactant reduce its severity.

Why the other options are wrong:
✘ Too much surfactant: Deficiency is the problem.
✘ Bacterial infection always: Not the cause, although infection mimics it.
✘ Meconium in the lungs: That is meconium aspiration.'),
('Midwifery · Care of the Newborn', 'Babies of diabetic mothers may develop respiratory distress syndrome even near term because', '["Diabetes causes pneumonia", "High fetal insulin levels delay surfactant production", "They are always very small", "They have too much surfactant"]'::jsonb, 1, '✔ High fetal insulin levels delay surfactant production: These babies need close observation.

Why the other options are wrong:
✘ They have too much surfactant: Not the case.
✘ They are always very small: Many are large.
✘ Diabetes causes pneumonia: Not the mechanism.'),
('Midwifery · Care of the Newborn', 'Meconium aspiration syndrome usually occurs when', '["The baby swallows milk", "A hypoxic fetus passes meconium and then gasps, drawing it into the lungs", "A preterm baby at 28 weeks normally", "Every baby with meconium-stained liquor"]'::jsonb, 1, '✔ A hypoxic fetus passes meconium and then gasps, drawing it into the lungs: It causes air trapping, pneumothorax and chemical pneumonitis.

Why the other options are wrong:
✘ Every baby with meconium-stained liquor: Most do not develop the syndrome.
✘ The baby swallows milk: Not meconium.
✘ A preterm baby at 28 weeks normally: It typically affects term or post-term babies.'),
('Midwifery · Care of the Newborn', 'All newborn babies presenting with respiratory distress should be', '["Treated with intravenous antibiotics until infection has been excluded", "Left without treatment to recover", "Given only oxygen at the face", "Fed orally to settle them"]'::jsonb, 0, '✔ Treated with intravenous antibiotics until infection has been excluded: Infection, especially GBS, can mimic other causes.

Why the other options are wrong:
✘ Fed orally to settle them: Babies in distress should not feed.
✘ Left without treatment to recover: They need assessment.
✘ Given only oxygen at the face: Full assessment is needed.'),
('Midwifery · Care of the Newborn', 'Bilirubin becomes water-soluble and can be excreted after it is', '["Stored in the skin", "Conjugated in the liver with glucuronic acid by the enzyme UDP-glucuronyl transferase", "Converted to haemoglobin", "Mixed with vitamin K"]'::jsonb, 1, '✔ Conjugated in the liver with glucuronic acid by the enzyme UDP-glucuronyl transferase: Unconjugated bilirubin is fat-soluble and can enter the brain.

Why the other options are wrong:
✘ Converted to haemoglobin: The reverse process.
✘ Stored in the skin: That causes jaundice.
✘ Mixed with vitamin K: Not the process.'),
('Midwifery · Care of the Newborn', 'Physiological jaundice usually', '["Appears within the first 6 hours", "Appears after 24 hours, peaks around day 3–5 and fades by about 2 weeks", "Lasts 3 months in all babies", "Causes pale stools and dark urine"]'::jsonb, 1, '✔ Appears after 24 hours, peaks around day 3–5 and fades by about 2 weeks: It reflects high red cell breakdown and immature liver conjugation.

Why the other options are wrong:
✘ Appears within the first 6 hours: That is pathological.
✘ Lasts 3 months in all babies: Not physiological.
✘ Causes pale stools and dark urine: Suggests obstruction.'),
('Midwifery · Care of the Newborn', 'Why is a high level of unconjugated bilirubin dangerous?', '["It causes hypoglycaemia directly", "It causes bleeding", "It is fat-soluble and can cross into the brain, causing kernicterus", "It is water-soluble and harmless"]'::jsonb, 2, '✔ It is fat-soluble and can cross into the brain, causing kernicterus: Kernicterus can lead to athetoid cerebral palsy, deafness and death.

Why the other options are wrong:
✘ It is water-soluble and harmless: Unconjugated bilirubin is fat-soluble.
✘ It causes bleeding: Not the main danger.
✘ It causes hypoglycaemia directly: Not the main danger.'),
('Midwifery · Care of the Newborn', 'Visible jaundice in a newborn should be assessed by', '["Giving water feeds and observing", "Measuring the bilirubin level and plotting it on a treatment chart", "Waiting until the baby is very yellow", "Looking only at the skin colour in artificial light"]'::jsonb, 1, '✔ Measuring the bilirubin level and plotting it on a treatment chart: Visual estimation alone is unreliable, especially in darker skin.

Why the other options are wrong:
✘ Looking only at the skin colour in artificial light: Unreliable.
✘ Waiting until the baby is very yellow: Delay is dangerous.
✘ Giving water feeds and observing: Water does not help.'),
('Midwifery · Care of the Newborn', 'During phototherapy, the baby should be', '["Given only water instead of milk", "Covered with moisturising oil", "Fully dressed to keep warm", "Naked except for a nappy, with eyes shielded, turned regularly and monitored for temperature and hydration"]'::jsonb, 3, '✔ Naked except for a nappy, with eyes shielded, turned regularly and monitored for temperature and hydration: Maximum skin exposure improves effectiveness.

Why the other options are wrong:
✘ Fully dressed to keep warm: Clothes block the light.
✘ Covered with moisturising oil: Creams can cause burns.
✘ Given only water instead of milk: Milk feeds should continue.'),
('Midwifery · Care of the Newborn', 'Phototherapy works by', '["Increasing red cell production", "Warming the baby", "Changing bilirubin in the skin to water-soluble forms that can be excreted in urine and bile", "Killing bacteria in the gut"]'::jsonb, 2, '✔ Changing bilirubin in the skin to water-soluble forms that can be excreted in urine and bile: Blue light is most effective.

Why the other options are wrong:
✘ Killing bacteria in the gut: Not the mechanism.
✘ Warming the baby: Not the mechanism.
✘ Increasing red cell production: Not the mechanism.'),
('Midwifery · Care of the Newborn', 'An exchange transfusion is used for jaundice when', '["The baby has mild physiological jaundice", "The baby has breastfeeding jaundice at 3 weeks with normal levels", "Jaundice is visible on the face only", "Bilirubin is very high or rising rapidly despite phototherapy, especially in haemolytic disease"]'::jsonb, 3, '✔ Bilirubin is very high or rising rapidly despite phototherapy, especially in haemolytic disease: It removes bilirubin and antibody-coated red cells.

Why the other options are wrong:
✘ The baby has mild physiological jaundice: Not needed.
✘ The baby has breastfeeding jaundice at 3 weeks with normal levels: Not needed.
✘ Jaundice is visible on the face only: Not an indication itself.'),
('Midwifery · Care of the Newborn', 'Prolonged jaundice with pale stools and dark urine in a 3-week-old baby suggests', '["Dehydration only", "Normal breast milk jaundice", "Conjugated hyperbilirubinaemia, possibly biliary atresia, needing urgent investigation", "Normal physiological jaundice"]'::jsonb, 2, '✔ Conjugated hyperbilirubinaemia, possibly biliary atresia, needing urgent investigation: Early surgery greatly improves outcome.

Why the other options are wrong:
✘ Normal breast milk jaundice: Breast milk jaundice has normal-coloured stools.
✘ Dehydration only: Not with pale stools.
✘ Normal physiological jaundice: Physiological jaundice resolves by 2 weeks.'),
('Midwifery · Care of the Newborn', 'G6PD deficiency causes neonatal jaundice because', '["Red cells break down easily under oxidative stress", "The baby lacks vitamin K", "The liver makes too much bilirubin glucuronide", "The baby has too few red cells at birth"]'::jsonb, 0, '✔ Red cells break down easily under oxidative stress: It is an X-linked condition commoner in babies of African, Asian and Mediterranean origin.

Why the other options are wrong:
✘ The liver makes too much bilirubin glucuronide: Not the mechanism.
✘ The baby lacks vitamin K: Not the mechanism.
✘ The baby has too few red cells at birth: Not the mechanism.'),
('Midwifery · Care of the Newborn', 'Rhesus isoimmunisation occurs when', '["A Rhesus-positive mother carries a Rhesus-negative baby", "Both parents are Rhesus-positive", "The baby is breastfed", "A Rhesus-negative mother is exposed to Rhesus-positive fetal blood and makes anti-D antibodies"]'::jsonb, 3, '✔ A Rhesus-negative mother is exposed to Rhesus-positive fetal blood and makes anti-D antibodies: In later pregnancies these can cross the placenta and destroy fetal red cells.

Why the other options are wrong:
✘ A Rhesus-positive mother carries a Rhesus-negative baby: This does not cause anti-D disease.
✘ Both parents are Rhesus-positive: No anti-D sensitisation.
✘ The baby is breastfed: Not the cause.'),
('Midwifery · Care of the Newborn', 'Anti-D immunoglobulin should be given to a non-sensitised Rhesus-negative woman', '["Only if she already has anti-D antibodies", "To the baby instead of the mother", "Only 6 months after birth", "Within 72 hours of birth of a Rhesus-positive baby or any sensitising event"]'::jsonb, 3, '✔ Within 72 hours of birth of a Rhesus-positive baby or any sensitising event: It destroys fetal Rh-positive cells before the mother makes her own antibodies.

Why the other options are wrong:
✘ Only 6 months after birth: Too late.
✘ Only if she already has anti-D antibodies: It is useless once she is sensitised.
✘ To the baby instead of the mother: It is given to the mother.'),
('Midwifery · Care of the Newborn', 'Which is a sensitising event requiring anti-D in a Rhesus-negative woman?', '["Amniocentesis", "A normal antenatal blood pressure check", "Eating a balanced diet", "Taking folic acid"]'::jsonb, 0, '✔ Amniocentesis: Any procedure or event that may allow fetal blood into the maternal circulation qualifies.

Why the other options are wrong:
✘ A normal antenatal blood pressure check: Not sensitising.
✘ Eating a balanced diet: Not sensitising.
✘ Taking folic acid: Not sensitising.'),
('Midwifery · Care of the Newborn', 'Fetal anaemia from Rhesus disease can be monitored non-invasively by', '["Checking the mother''s urine for glucose", "Counting fetal movements alone", "Measuring the mother''s height", "Doppler measurement of the middle cerebral artery peak systolic velocity"]'::jsonb, 3, '✔ Doppler measurement of the middle cerebral artery peak systolic velocity: It predicts anaemia as accurately as amniocentesis with less risk.

Why the other options are wrong:
✘ Measuring the mother''s height: Not useful.
✘ Counting fetal movements alone: Not specific.
✘ Checking the mother''s urine for glucose: Not useful.'),
('Midwifery · Care of the Newborn', 'ABO incompatibility leading to neonatal jaundice usually occurs when', '["The mother is blood group O and the baby is group A or B", "Both are group O", "Only in Rhesus-positive mothers", "The mother is group AB and baby group O"]'::jsonb, 0, '✔ The mother is blood group O and the baby is group A or B: The mother''s anti-A or anti-B antibodies can cross the placenta; it can affect the first baby but is usually mild.

Why the other options are wrong:
✘ The mother is group AB and baby group O: Not the usual pattern.
✘ Both are group O: No incompatibility.
✘ Only in Rhesus-positive mothers: Rhesus status is not the issue.'),
('Midwifery · Care of the Newborn', 'Hypoglycaemia in an infant of a diabetic mother is mainly due to', '["Too little insulin in the baby", "Excess fetal insulin produced in response to high maternal glucose, which continues after birth", "Overfeeding", "Phototherapy"]'::jsonb, 1, '✔ Excess fetal insulin produced in response to high maternal glucose, which continues after birth: Early feeding and monitoring are needed.

Why the other options are wrong:
✘ Too little insulin in the baby: The baby has too much.
✘ Overfeeding: Not the cause.
✘ Phototherapy: Not the cause.'),
('Midwifery · Care of the Newborn', 'If a baby''s blood glucose remains low despite increased oral feeds, the next step is usually', '["50% dextrose IV", "Intravenous 10% dextrose while continuing enteral feeds", "Stopping all feeds", "Waiting until the next day"]'::jsonb, 1, '✔ Intravenous 10% dextrose while continuing enteral feeds: Milk contains more energy than 10% dextrose and promotes metabolic adaptation.

Why the other options are wrong:
✘ 50% dextrose IV: Too concentrated for newborn veins.
✘ Stopping all feeds: Feeds should continue.
✘ Waiting until the next day: Delay risks brain injury.'),
('Midwifery · Care of the Newborn', 'A breastfed baby on day 5 has lost 16% of birth weight and is lethargic and jaundiced. The likely problem is', '["Hyperthyroidism", "Hypernatraemic dehydration from inadequate milk intake", "Overfeeding", "Normal weight loss"]'::jsonb, 1, '✔ Hypernatraemic dehydration from inadequate milk intake: Weigh, assess feeding and refer; rehydration is done gradually.

Why the other options are wrong:
✘ Normal weight loss: Weight loss over about 10% is abnormal.
✘ Overfeeding: Not consistent.
✘ Hyperthyroidism: Not consistent.'),
('Midwifery · Care of the Newborn', 'Phenylketonuria is screened for by', '["Head ultrasound", "Hearing test", "The heel-prick blood spot test, usually taken on day 5–8 after feeding has started", "A urine test at birth only"]'::jsonb, 2, '✔ The heel-prick blood spot test, usually taken on day 5–8 after feeding has started: Early treatment with a low-phenylalanine diet prevents severe learning disability.

Why the other options are wrong:
✘ A urine test at birth only: Blood spot is standard.
✘ Head ultrasound: Not used.
✘ Hearing test: Not related.'),
('Midwifery · Care of the Newborn', 'Women with phenylketonuria planning a pregnancy should', '["Take extra protein", "Return to a strict low-phenylalanine diet before conception", "Avoid breastfeeding forever", "Stop their diet in pregnancy"]'::jsonb, 1, '✔ Return to a strict low-phenylalanine diet before conception: High maternal phenylalanine can cause microcephaly and other fetal damage.

Why the other options are wrong:
✘ Stop their diet in pregnancy: This harms the fetus.
✘ Avoid breastfeeding forever: Not the issue.
✘ Take extra protein: This increases phenylalanine.'),
('Midwifery · Care of the Newborn', 'A newborn who develops vomiting, jaundice, liver failure and E. coli sepsis after starting milk feeds may have', '["Normal physiological jaundice", "Phenylketonuria", "Congenital hypothyroidism", "Galactosaemia"]'::jsonb, 3, '✔ Galactosaemia: Galactose cannot be converted to glucose; a lactose-free milk is needed.

Why the other options are wrong:
✘ Phenylketonuria: PKU does not cause early liver failure.
✘ Congenital hypothyroidism: Different features.
✘ Normal physiological jaundice: Not with these features.'),
('Midwifery · Care of the Newborn', 'Features of congenital hypothyroidism include', '["Small anterior fontanelle only", "Excess crying with diarrhoea", "Large posterior fontanelle, prolonged jaundice, umbilical hernia, coarse features and constipation", "Fast heart rate and weight loss"]'::jsonb, 2, '✔ Large posterior fontanelle, prolonged jaundice, umbilical hernia, coarse features and constipation: Many look normal, so blood-spot TSH screening is vital.

Why the other options are wrong:
✘ Fast heart rate and weight loss: These suggest hyperthyroidism.
✘ Small anterior fontanelle only: Not typical.
✘ Excess crying with diarrhoea: Not typical.'),
('Midwifery · Care of the Newborn', 'Why must congenital hypothyroidism be treated within the first few weeks?', '["It causes immediate death", "It only affects height", "Thyroid hormone is essential for brain development; early thyroxine prevents learning disability", "It cures itself"]'::jsonb, 2, '✔ Thyroid hormone is essential for brain development; early thyroxine prevents learning disability: Late treatment leaves permanent intellectual impairment.

Why the other options are wrong:
✘ It causes immediate death: Not usually.
✘ It cures itself: It needs treatment.
✘ It only affects height: It affects the brain.'),
('Midwifery · Care of the Newborn', 'A baby whose mother has Graves'' disease may develop', '["Hypothyroidism only", "Cleft palate", "Diabetes", "Neonatal thyrotoxicosis from maternal thyroid-stimulating antibodies, possibly up to 4–6 weeks after birth"]'::jsonb, 3, '✔ Neonatal thyrotoxicosis from maternal thyroid-stimulating antibodies, possibly up to 4–6 weeks after birth: The baby needs observation for tachycardia, irritability and poor weight gain.

Why the other options are wrong:
✘ Hypothyroidism only: Thyrotoxicosis is the main risk.
✘ Diabetes: Not related.
✘ Cleft palate: Not related.'),
('Midwifery · Care of the Newborn', 'Signs of neonatal abstinence syndrome include', '["A calm baby who sleeps all day", "Slow breathing and hypotonia only", "Jitteriness, high-pitched crying, not settling between feeds, sneezing, yawning, vomiting and diarrhoea", "Bradycardia only"]'::jsonb, 2, '✔ Jitteriness, high-pitched crying, not settling between feeds, sneezing, yawning, vomiting and diarrhoea: A scoring chart helps decide when treatment is needed.

Why the other options are wrong:
✘ A calm baby who sleeps all day: Not typical.
✘ Slow breathing and hypotonia only: Withdrawal causes irritability.
✘ Bradycardia only: Not typical.'),
('Midwifery · Care of the Newborn', 'Withdrawal from methadone compared with heroin is generally', '["Longer lasting", "Shorter", "Absent", "Identical in every case"]'::jsonb, 0, '✔ Longer lasting: Methadone has a longer half-life, so withdrawal symptoms can persist for longer.

Why the other options are wrong:
✘ Shorter: Heroin withdrawal tends to be shorter.
✘ Absent: Methadone causes withdrawal.
✘ Identical in every case: Patterns differ.'),
('Midwifery · Care of the Newborn', 'General care for a baby withdrawing from opiates includes', '["Bright lights and frequent handling", "Keeping mother and baby together, a quiet dimly lit room, swaddling and frequent feeds", "Separating the baby from the mother routinely", "Withholding feeds"]'::jsonb, 1, '✔ Keeping mother and baby together, a quiet dimly lit room, swaddling and frequent feeds: Pharmacological treatment is added only when scores indicate need.

Why the other options are wrong:
✘ Bright lights and frequent handling: These increase irritability.
✘ Separating the baby from the mother routinely: Togetherness is encouraged.
✘ Withholding feeds: Babies often feed voraciously.'),
('Midwifery · Care of the Newborn', 'Opiate withdrawal in the newborn that needs drug treatment is usually treated with', '["Insulin", "Aspirin", "Antibiotics", "Oral morphine (or methadone) in a gradually reducing dose"]'::jsonb, 3, '✔ Oral morphine (or methadone) in a gradually reducing dose: Treating opiate withdrawal with an opiate controls signs and seizures effectively.

Why the other options are wrong:
✘ Aspirin: Not appropriate.
✘ Insulin: Not appropriate.
✘ Antibiotics: Not appropriate.'),
('Midwifery · Care of the Newborn', 'A mother on a methadone programme with no HIV and no ongoing illicit drug use asks about breastfeeding. She should be told', '["Breastfeeding is always forbidden", "She must stop methadone suddenly to breastfeed", "Breastfeeding is generally encouraged", "Formula is required by law"]'::jsonb, 2, '✔ Breastfeeding is generally encouraged: It supports bonding and may lessen withdrawal; individual review is needed.

Why the other options are wrong:
✘ Breastfeeding is always forbidden: Not always.
✘ She must stop methadone suddenly to breastfeed: Abrupt withdrawal is dangerous.
✘ Formula is required by law: Not true.'),
('Midwifery · Care of the Newborn', 'Cocaine use in pregnancy is particularly associated with', '["No effect on the fetus", "Growth restriction, placental abruption and fetal brain injury", "Improved fetal growth", "Large-for-dates babies"]'::jsonb, 1, '✔ Growth restriction, placental abruption and fetal brain injury: It causes vasoconstriction in the placenta and fetus.

Why the other options are wrong:
✘ Large-for-dates babies: Growth is restricted.
✘ No effect on the fetus: It is harmful.
✘ Improved fetal growth: It restricts growth.'),
('Midwifery · Puerperium & Breastfeeding', 'The WHO recommendation for infant feeding is', '["Breastfeeding for 3 months only", "Exclusive breastfeeding for 6 weeks then formula", "Exclusive breastfeeding for 6 months, then continued breastfeeding with complementary foods to 2 years or beyond", "Mixed feeding from birth"]'::jsonb, 2, '✔ Exclusive breastfeeding for 6 months, then continued breastfeeding with complementary foods to 2 years or beyond: Breast milk alone meets needs for the first 6 months.

Why the other options are wrong:
✘ Exclusive breastfeeding for 6 weeks then formula: Too short.
✘ Mixed feeding from birth: Not recommended.
✘ Breastfeeding for 3 months only: Too short.'),
('Midwifery · Puerperium & Breastfeeding', 'The commonest reasons women give for stopping breastfeeding early are', '["Their milk turning sour", "Breastfeeding causing obesity", "The baby being too intelligent", "Believing they do not have enough milk, pain, and difficulty getting the baby to feed"]'::jsonb, 3, '✔ Believing they do not have enough milk, pain, and difficulty getting the baby to feed: Most of these can be prevented by skilled early help with attachment.

Why the other options are wrong:
✘ Their milk turning sour: Not a real problem.
✘ The baby being too intelligent: Not a reason.
✘ Breastfeeding causing obesity: Not true.'),
('Midwifery · Puerperium & Breastfeeding', 'The milk-producing cells of the breast are located in the', '["Nipple pores only", "Pectoral muscle", "Montgomery''s glands", "Alveoli"]'::jsonb, 3, '✔ Alveoli: The alveoli are surrounded by myoepithelial cells that contract to push milk out.

Why the other options are wrong:
✘ Montgomery''s glands: These lubricate the nipple.
✘ Nipple pores only: These are duct openings.
✘ Pectoral muscle: Not part of the gland.'),
('Midwifery · Puerperium & Breastfeeding', 'Montgomery''s glands in the areola', '["Store breast milk", "Produce a lubricating, protective secretion, so nipple creams are unnecessary", "Cause nipple pain", "Produce breast milk"]'::jsonb, 1, '✔ Produce a lubricating, protective secretion, so nipple creams are unnecessary: Washing with water is enough.

Why the other options are wrong:
✘ Produce breast milk: Milk comes from alveoli.
✘ Store breast milk: Not storage.
✘ Cause nipple pain: They protect the nipple.'),
('Midwifery · Puerperium & Breastfeeding', 'Why does copious milk production begin about 30–40 hours after birth?', '["The mother drinks more water", "Placental hormones (especially progesterone) fall after delivery of the placenta, allowing high prolactin to act", "The baby''s first bath stimulates it", "Oxytocin is no longer produced"]'::jsonb, 1, '✔ Placental hormones (especially progesterone) fall after delivery of the placenta, allowing high prolactin to act: This is lactogenesis II.

Why the other options are wrong:
✘ The baby''s first bath stimulates it: Not related.
✘ The mother drinks more water: Fluids do not trigger it.
✘ Oxytocin is no longer produced: Oxytocin is still needed for let-down.'),
('Midwifery · Puerperium & Breastfeeding', 'Prolactin''s main role in lactation is to', '["Lower milk supply", "Close the milk ducts", "Stimulate the alveolar cells to produce milk", "Eject milk from the breast"]'::jsonb, 2, '✔ Stimulate the alveolar cells to produce milk: Levels are highest at night, which is why night feeds help supply.

Why the other options are wrong:
✘ Eject milk from the breast: That is oxytocin.
✘ Close the milk ducts: Not its role.
✘ Lower milk supply: It increases production.'),
('Midwifery · Puerperium & Breastfeeding', 'The let-down (milk ejection) reflex is caused by', '["Prolactin alone", "Progesterone", "Oxytocin contracting the myoepithelial cells around the alveoli", "Insulin"]'::jsonb, 2, '✔ Oxytocin contracting the myoepithelial cells around the alveoli: It may be triggered by the baby''s cry and can be inhibited by stress.

Why the other options are wrong:
✘ Prolactin alone: Prolactin makes milk.
✘ Insulin: Not involved.
✘ Progesterone: Inhibits milk production.'),
('Midwifery · Puerperium & Breastfeeding', 'Once lactation is established, milk supply is mainly controlled by', '["How much water she drinks", "How much the mother eats", "The size of the breasts", "How often and how well milk is removed from the breast"]'::jsonb, 3, '✔ How often and how well milk is removed from the breast: A whey protein (feedback inhibitor of lactation) accumulates when milk stays in the breast and slows production.

Why the other options are wrong:
✘ How much the mother eats: Diet has little effect on volume.
✘ How much water she drinks: Extra fluid does not increase supply.
✘ The size of the breasts: Size does not determine supply.'),
('Midwifery · Puerperium & Breastfeeding', 'A breastfeeding mother asks if she should drink extra water to make more milk. The best answer is', '["Drink at least 5 litres a day", "Drink to thirst; extra fluid does not increase milk supply", "Drink only milk", "Restrict fluids to make milk richer"]'::jsonb, 1, '✔ Drink to thirst; extra fluid does not increase milk supply: Research shows forcing or restricting fluids does not change milk volume.

Why the other options are wrong:
✘ Drink at least 5 litres a day: Unnecessary.
✘ Restrict fluids to make milk richer: Restricting fluids does not help.
✘ Drink only milk: Not necessary.'),
('Midwifery · Puerperium & Breastfeeding', 'Colostrum is often called the baby''s ''first immunisation'' because it', '["Is rich in secretory IgA, white cells and other protective factors", "Contains antibiotics", "Is very high in fat", "Contains vaccines"]'::jsonb, 0, '✔ Is rich in secretory IgA, white cells and other protective factors: It coats the gut and protects against infection.

Why the other options are wrong:
✘ Contains vaccines: It does not contain vaccines.
✘ Contains antibiotics: Not antibiotics.
✘ Is very high in fat: It is rich in protein and antibodies.'),
('Midwifery · Puerperium & Breastfeeding', 'Colostrum helps reduce jaundice because it', '["Has a laxative effect that helps pass meconium, which contains bilirubin", "Dehydrates the baby", "Blocks the liver", "Contains bilirubin-destroying drugs"]'::jsonb, 0, '✔ Has a laxative effect that helps pass meconium, which contains bilirubin: Early frequent feeding reduces reabsorption of bilirubin.

Why the other options are wrong:
✘ Contains bilirubin-destroying drugs: Not true.
✘ Dehydrates the baby: Not true.
✘ Blocks the liver: Not true.'),
('Midwifery · Puerperium & Breastfeeding', 'Hindmilk, obtained towards the end of a feed, is', '["Identical to foremilk", "Only produced at night", "Richer in fat and calories", "Watery and low in fat"]'::jsonb, 2, '✔ Richer in fat and calories: Letting the baby finish the first breast ensures he gets this energy-rich milk.

Why the other options are wrong:
✘ Watery and low in fat: That describes foremilk.
✘ Identical to foremilk: Composition changes during the feed.
✘ Only produced at night: Produced every feed.'),
('Midwifery · Puerperium & Breastfeeding', 'The length of a breastfeed in a well-attached baby is mainly determined by', '["The rate at which milk transfers from mother to baby", "The baby''s sex", "A strict 10 minutes each side", "The mother''s age"]'::jsonb, 0, '✔ The rate at which milk transfers from mother to baby: Fast transfer means short feeds; feeds should not be timed by the clock.

Why the other options are wrong:
✘ A strict 10 minutes each side: Time limits are not recommended.
✘ The mother''s age: Not relevant.
✘ The baby''s sex: Not relevant.'),
('Midwifery · Puerperium & Breastfeeding', 'Human milk protein is', '["Higher than any other mammal''s milk", "Casein-dominant like cow''s milk", "Absent", "Low in quantity and whey-dominant, forming soft easily digested curds"]'::jsonb, 3, '✔ Low in quantity and whey-dominant, forming soft easily digested curds: Babies digest it easily.

Why the other options are wrong:
✘ Casein-dominant like cow''s milk: Cow''s milk is casein-dominant.
✘ Higher than any other mammal''s milk: It is among the lowest.
✘ Absent: Protein is present.'),
('Midwifery · Puerperium & Breastfeeding', 'Iron from breast milk compared with formula is', '["Toxic to babies", "Not absorbed at all", "Always insufficient from birth", "Better absorbed, so although the amount is lower, breastfed babies absorb more of it"]'::jsonb, 3, '✔ Better absorbed, so although the amount is lower, breastfed babies absorb more of it: A large proportion of breast milk iron is absorbed compared with about 10% from formula.

Why the other options are wrong:
✘ Not absorbed at all: It is well absorbed.
✘ Always insufficient from birth: Term babies have iron stores for months.
✘ Toxic to babies: Not toxic.'),
('Midwifery · Puerperium & Breastfeeding', 'Lactoferrin in breast milk protects the baby by', '["Destroying vitamin D", "Causing jaundice", "Increasing bacterial growth", "Binding iron so that harmful bacteria such as E. coli cannot use it"]'::jsonb, 3, '✔ Binding iron so that harmful bacteria such as E. coli cannot use it: It also has antiviral activity.

Why the other options are wrong:
✘ Destroying vitamin D: Not true.
✘ Increasing bacterial growth: It reduces it.
✘ Causing jaundice: Not true.'),
('Midwifery · Puerperium & Breastfeeding', 'The bifidus factor in breast milk', '["Causes colic", "Breaks down fat", "Promotes growth of Lactobacillus bifidus, making the gut acidic and discouraging pathogens", "Promotes pathogenic bacteria"]'::jsonb, 2, '✔ Promotes growth of Lactobacillus bifidus, making the gut acidic and discouraging pathogens: This is one reason breastfed babies have fewer gut infections.

Why the other options are wrong:
✘ Promotes pathogenic bacteria: The opposite.
✘ Breaks down fat: That is lipase.
✘ Causes colic: Not true.'),
('Midwifery · Puerperium & Breastfeeding', 'Which vitamin is present in only small amounts in breast milk, so the baby is given it at birth?', '["Vitamin C", "Vitamin A", "Vitamin B1", "Vitamin K"]'::jsonb, 3, '✔ Vitamin K: A dose at birth prevents vitamin K deficiency bleeding.

Why the other options are wrong:
✘ Vitamin C: Adequate in breast milk if the mother''s diet is reasonable.
✘ Vitamin A: Present, especially in colostrum.
✘ Vitamin B1: Adequate with normal diet.'),
('Midwifery · Puerperium & Breastfeeding', 'Vitamin D advice for breastfeeding mothers in settings with limited sunlight is', '["Only the baby''s father needs vitamin D", "A daily supplement of 10 micrograms, with supplements for the baby as advised", "Vitamin D stops lactation", "No vitamin D is ever needed"]'::jsonb, 1, '✔ A daily supplement of 10 micrograms, with supplements for the baby as advised: Breast milk vitamin D is low, especially if the mother is deficient.

Why the other options are wrong:
✘ No vitamin D is ever needed: Deficiency is common in some groups.
✘ Vitamin D stops lactation: Not true.
✘ Only the baby''s father needs vitamin D: Not relevant.'),
('Midwifery · Puerperium & Breastfeeding', 'Good positioning for breastfeeding includes', '["Baby held far from the mother", "Baby lying on his back with his head turned sideways", "Baby''s head and body in a straight line, held close, facing the breast with nose opposite the nipple", "Pushing the back of the baby''s head onto the breast"]'::jsonb, 2, '✔ Baby''s head and body in a straight line, held close, facing the breast with nose opposite the nipple: This allows the baby to approach the breast chin first with a wide mouth.

Why the other options are wrong:
✘ Baby lying on his back with his head turned sideways: Makes swallowing difficult.
✘ Pushing the back of the baby''s head onto the breast: This makes the baby pull away.
✘ Baby held far from the mother: He should be close.'),
('Midwifery · Puerperium & Breastfeeding', 'Signs of good attachment at the breast include', '["Wide-open mouth, lower lip turned out, chin touching the breast, and more areola visible above than below the mouth", "Dimpled cheeks and clicking sounds", "Only the nipple in the baby''s mouth", "The mother feeling sharp pain throughout"]'::jsonb, 0, '✔ Wide-open mouth, lower lip turned out, chin touching the breast, and more areola visible above than below the mouth: The baby takes breast tissue as well as nipple.

Why the other options are wrong:
✘ Dimpled cheeks and clicking sounds: These suggest poor attachment.
✘ The mother feeling sharp pain throughout: Pain suggests poor attachment.
✘ Only the nipple in the baby''s mouth: Causes trauma.'),
('Midwifery · Puerperium & Breastfeeding', 'When attaching a baby to the breast, the mother should aim', '["The baby''s lower lip well below the nipple, bringing the baby to the breast quickly when the mouth opens wide", "The nipple at the baby''s lower lip", "The breast to the baby by leaning forward", "The baby''s nose into the breast first"]'::jsonb, 0, '✔ The baby''s lower lip well below the nipple, bringing the baby to the breast quickly when the mouth opens wide: This helps the baby take a large mouthful of breast.

Why the other options are wrong:
✘ The nipple at the baby''s lower lip: The nipple should point towards the palate.
✘ The breast to the baby by leaning forward: Bring the baby to the breast.
✘ The baby''s nose into the breast first: Nose opposite nipple, chin leading.'),
('Midwifery · Puerperium & Breastfeeding', 'A sign that milk is transferring well during a feed is', '["The baby crying at the breast throughout", "Continuous quick sucks without pauses for an hour", "A change from rapid sucks to slow, deep sucks with pauses and audible swallowing", "Nipple appearing flattened and white after feeds"]'::jsonb, 2, '✔ A change from rapid sucks to slow, deep sucks with pauses and audible swallowing: The baby then comes off the breast and seems satisfied.

Why the other options are wrong:
✘ Continuous quick sucks without pauses for an hour: Suggests ineffective feeding.
✘ The baby crying at the breast throughout: Not a good sign.
✘ Nipple appearing flattened and white after feeds: Suggests poor attachment.'),
('Midwifery · Puerperium & Breastfeeding', 'Early feeding cues that a baby is ready to feed include', '["Moving the head, opening the mouth, licking the lips and bringing hands to the mouth", "Crying loudly for a long time", "Sleeping deeply", "Sneezing"]'::jsonb, 0, '✔ Moving the head, opening the mouth, licking the lips and bringing hands to the mouth: Crying is a late cue; responding early makes attachment easier.

Why the other options are wrong:
✘ Crying loudly for a long time: A late sign.
✘ Sleeping deeply: Not a cue.
✘ Sneezing: Not a feeding cue.'),
('Midwifery · Puerperium & Breastfeeding', 'A breastfed baby who is a week old should normally have about how many wet nappies a day?', '["Six or more", "None", "One", "Two"]'::jsonb, 0, '✔ Six or more: Adequate urine output is a good sign of enough milk.

Why the other options are wrong:
✘ One: Too few after the first days.
✘ None: Abnormal.
✘ Two: Too few.'),
('Midwifery · Puerperium & Breastfeeding', 'By about day 4, a breastfed baby''s stools should', '["Have changed from black meconium to yellow", "Be absent", "Still be black meconium", "Be green and watery always"]'::jsonb, 0, '✔ Have changed from black meconium to yellow: A stool still changing after 96 hours may indicate poor feeding.

Why the other options are wrong:
✘ Still be black meconium: Suggests poor intake.
✘ Be green and watery always: Not normal.
✘ Be absent: Babies should pass stools.'),
('Midwifery · Puerperium & Breastfeeding', 'A healthy term breastfed baby should be given extra water or glucose water', '["In hot weather always", "To treat jaundice", "After every breastfeed", "Not at all, unless medically indicated"]'::jsonb, 3, '✔ Not at all, unless medically indicated: Breast milk provides enough water even in hot climates; extra fluids shorten breastfeeding.

Why the other options are wrong:
✘ After every breastfeed: Not recommended.
✘ To treat jaundice: Water does not help.
✘ In hot weather always: Not needed.'),
('Midwifery · Puerperium & Breastfeeding', 'Why should the baby not be taken off the first breast before he finishes?', '["He may miss the high-fat hindmilk, and milk left in the breast can lead to stasis, mastitis and reduced supply", "Because babies must feed 30 minutes per side", "Because it causes jaundice", "Because the second breast is empty"]'::jsonb, 0, '✔ He may miss the high-fat hindmilk, and milk left in the breast can lead to stasis, mastitis and reduced supply: The baby will come off when he has had enough.

Why the other options are wrong:
✘ Because the second breast is empty: It is not.
✘ Because babies must feed 30 minutes per side: Time rules are not recommended.
✘ Because it causes jaundice: Not the reason.'),
('Midwifery · Puerperium & Breastfeeding', 'In the first day of life, a healthy baby', '["May feed infrequently, with gaps of 6–8 hours being within normal limits", "Needs formula top-ups routinely", "Must feed every hour or he is ill", "Never feeds"]'::jsonb, 0, '✔ May feed infrequently, with gaps of 6–8 hours being within normal limits: Feeds become more frequent as milk volume rises.

Why the other options are wrong:
✘ Must feed every hour or he is ill: Not true.
✘ Needs formula top-ups routinely: Not needed.
✘ Never feeds: Babies should show interest in feeding.'),
('Midwifery · Puerperium & Breastfeeding', 'All breastfeeding mothers should be taught', '["To express milk after every feed routinely", "To use nipple shields from the start", "How to hand express breast milk", "To give bottles from day 1"]'::jsonb, 2, '✔ How to hand express breast milk: It helps with engorgement, collecting colostrum and feeding a baby who cannot attach.

Why the other options are wrong:
✘ To express milk after every feed routinely: Not necessary if feeding well.
✘ To use nipple shields from the start: Not recommended.
✘ To give bottles from day 1: Not recommended.'),
('Midwifery · Puerperium & Breastfeeding', 'For a mother of a sick preterm baby, expressing should start', '["After 1 week", "As soon as possible after birth and continue at least 8 times in 24 hours including once at night", "Once a day", "Only when the baby can breastfeed"]'::jsonb, 1, '✔ As soon as possible after birth and continue at least 8 times in 24 hours including once at night: Early, frequent expression establishes a good supply.

Why the other options are wrong:
✘ After 1 week: Too late.
✘ Once a day: Too infrequent.
✘ Only when the baby can breastfeed: The supply would be lost.'),
('Midwifery · Puerperium & Breastfeeding', 'Expressed breast milk can be stored in the main part of a fridge (4 °C or below) for up to', '["1 month", "5 days", "1 year", "1 hour"]'::jsonb, 1, '✔ 5 days: It can be frozen for longer, up to 6 months in a deep freezer.

Why the other options are wrong:
✘ 1 hour: Too short.
✘ 1 month: Too long.
✘ 1 year: Far too long.'),
('Midwifery · Puerperium & Breastfeeding', 'Donor human milk from a milk bank is', '["Paid for by buying from donors", "Screened and pasteurised, and mainly used for preterm and sick babies", "Never used in hospitals", "Given without testing the donor"]'::jsonb, 1, '✔ Screened and pasteurised, and mainly used for preterm and sick babies: It protects against necrotising enterocolitis compared with formula.

Why the other options are wrong:
✘ Given without testing the donor: Donors are screened.
✘ Paid for by buying from donors: Donors give freely.
✘ Never used in hospitals: It is used.'),
('Midwifery · Puerperium & Breastfeeding', 'The commonest cause of sore and cracked nipples is', '["Poor attachment of the baby to the breast", "Washing with water", "Wearing a bra", "Feeding too frequently"]'::jsonb, 0, '✔ Poor attachment of the baby to the breast: Correcting attachment gives immediate relief and allows healing.

Why the other options are wrong:
✘ Feeding too frequently: Frequent feeding is normal.
✘ Washing with water: Not the cause.
✘ Wearing a bra: Not the cause.'),
('Midwifery · Puerperium & Breastfeeding', 'Nipple shields should be used', '["For every mother from birth", "To increase milk supply", "Cautiously and never before lactation starts, with help to stop using them as soon as possible", "To treat engorgement"]'::jsonb, 2, '✔ Cautiously and never before lactation starts, with help to stop using them as soon as possible: They may reduce milk transfer and do not teach good attachment.

Why the other options are wrong:
✘ For every mother from birth: Not recommended.
✘ To increase milk supply: They may reduce it.
✘ To treat engorgement: Not the treatment.'),
('Midwifery · Puerperium & Breastfeeding', 'Breast engorgement on day 3–4 is best managed by', '["Frequent effective feeding and gentle expression to soften the breast so the baby can attach", "Tight binding of the breasts", "Restricting the mother''s fluids", "Stopping breastfeeding"]'::jsonb, 0, '✔ Frequent effective feeding and gentle expression to soften the breast so the baby can attach: Engorgement usually means the baby is not keeping pace with milk production.

Why the other options are wrong:
✘ Stopping breastfeeding: Makes it worse.
✘ Restricting the mother''s fluids: Does not help.
✘ Tight binding of the breasts: Not recommended for breastfeeding women.'),
('Midwifery · Puerperium & Breastfeeding', 'A breastfeeding woman has a red, tender, wedge-shaped area on one breast and a fever. The correct advice is to', '["Continue breastfeeding, including from the affected breast, improve attachment and take rest and analgesia", "Stop all breastfeeding permanently", "Stop feeding from that breast immediately", "Apply a tight bandage"]'::jsonb, 0, '✔ Continue breastfeeding, including from the affected breast, improve attachment and take rest and analgesia: Mastitis usually results from milk stasis; removing milk is the key treatment.

Why the other options are wrong:
✘ Stop feeding from that breast immediately: This worsens stasis and risks an abscess.
✘ Stop all breastfeeding permanently: Not necessary.
✘ Apply a tight bandage: Not appropriate.'),
('Midwifery · Puerperium & Breastfeeding', 'Antibiotics for mastitis are needed when', '["Always before feeding is checked", "Only if the baby has thrush", "Never", "Symptoms do not improve within about 12–24 hours of improving milk removal, or there are signs of infection such as cracked nipples"]'::jsonb, 3, '✔ Symptoms do not improve within about 12–24 hours of improving milk removal, or there are signs of infection such as cracked nipples: Flucloxacillin, cephalexin or erythromycin are commonly used.

Why the other options are wrong:
✘ Always before feeding is checked: Most mastitis is non-infective at first.
✘ Never: They are sometimes needed.
✘ Only if the baby has thrush: Not the indication.'),
('Midwifery · Puerperium & Breastfeeding', 'A breast abscess is managed by', '["Massage of the lump", "Stopping lactation immediately", "Ignoring it", "Aspiration or incision and drainage, with feeding from the other breast and expression of the affected breast"]'::jsonb, 3, '✔ Aspiration or incision and drainage, with feeding from the other breast and expression of the affected breast: Breastfeeding can resume on that side when practical.

Why the other options are wrong:
✘ Stopping lactation immediately: Not necessary.
✘ Massage of the lump: This could spread infection.
✘ Ignoring it: It needs drainage.'),
('Midwifery · Puerperium & Breastfeeding', 'Sudden burning or shooting nipple pain after a period of pain-free feeding, with a shiny pink nipple, suggests', '["Thrush (Candida) infection", "Normal let-down", "Engorgement", "Normal nipple sensitivity of day 1"]'::jsonb, 0, '✔ Thrush (Candida) infection: Treat both the mother''s nipples and the baby''s mouth at the same time.

Why the other options are wrong:
✘ Normal let-down: Let-down sensation is brief.
✘ Engorgement: Engorgement affects the whole breast.
✘ Normal nipple sensitivity of day 1: Occurs after a period of comfortable feeding.'),
('Midwifery · Puerperium & Breastfeeding', 'Most ''blocked ducts'' are actually due to', '["Too much fluid intake", "Cancer", "Uneven milk drainage causing overfull alveoli and inflammation, rather than a physical blockage", "A stone in the duct"]'::jsonb, 2, '✔ Uneven milk drainage causing overfull alveoli and inflammation, rather than a physical blockage: Improving attachment and milk removal is the treatment; vigorous massage may worsen it.

Why the other options are wrong:
✘ A stone in the duct: Not the usual cause.
✘ Cancer: Not the usual cause.
✘ Too much fluid intake: Not the cause.'),
('Midwifery · Puerperium & Breastfeeding', 'Colic in a breastfed baby with frequent feeds, wind and explosive green stools is often due to', '["Lactose overload from too much foremilk, usually because of poor attachment or switching breasts too soon", "Too much fat in the milk", "The mother eating fruit", "Allergy to breast milk itself"]'::jsonb, 0, '✔ Lactose overload from too much foremilk, usually because of poor attachment or switching breasts too soon: Improving attachment allows the baby to get more hindmilk.

Why the other options are wrong:
✘ The mother eating fruit: Not the usual cause.
✘ Allergy to breast milk itself: Very rare.
✘ Too much fat in the milk: The problem is too little fat.'),
('Midwifery · Puerperium & Breastfeeding', 'Tongue-tie may interfere with breastfeeding because', '["A tight frenulum stops the tongue extending over the lower gum to draw in the breast", "It reduces milk production directly", "It blocks the baby''s nose", "It causes cleft palate"]'::jsonb, 0, '✔ A tight frenulum stops the tongue extending over the lower gum to draw in the breast: A frenotomy is simple and can improve feeding.

Why the other options are wrong:
✘ It blocks the baby''s nose: Not related.
✘ It reduces milk production directly: Not directly.
✘ It causes cleft palate: Not related.'),
('Midwifery · Puerperium & Breastfeeding', 'A baby with a cleft palate usually cannot breastfeed effectively because', '["The milk is the wrong type", "He cannot create the vacuum needed to form a teat from the breast", "He cannot swallow at all", "His jaw is too strong"]'::jsonb, 1, '✔ He cannot create the vacuum needed to form a teat from the breast: Expressed breast milk can be given by special methods.

Why the other options are wrong:
✘ The milk is the wrong type: Not the reason.
✘ His jaw is too strong: Not the reason.
✘ He cannot swallow at all: He can swallow.'),
('Midwifery · Puerperium & Breastfeeding', 'Can a mother breastfeed successfully with only one functioning breast?', '["Yes; each breast works independently and will produce enough milk for her baby", "Only for 1 week", "No, two breasts are always needed", "Only with formula top-ups always"]'::jsonb, 0, '✔ Yes; each breast works independently and will produce enough milk for her baby: Women have even fed twins from one breast.

Why the other options are wrong:
✘ No, two breasts are always needed: Not true.
✘ Only for 1 week: Not true.
✘ Only with formula top-ups always: Not necessarily.'),
('Midwifery · Puerperium & Breastfeeding', 'In countries where formula feeding is unsafe, HIV-positive mothers are advised to', '["Never feed the baby", "Mix breast and formula feeds from birth", "Breastfeed exclusively for 6 months while taking antiretroviral therapy, avoiding mixed feeding", "Breastfeed only without ART"]'::jsonb, 2, '✔ Breastfeed exclusively for 6 months while taking antiretroviral therapy, avoiding mixed feeding: Mixed feeding damages the gut and increases transmission; exclusive breastfeeding with ART lowers it.

Why the other options are wrong:
✘ Mix breast and formula feeds from birth: Mixed feeding increases transmission risk.
✘ Never feed the baby: Impossible.
✘ Breastfeed only without ART: ART is essential.'),
('Midwifery · Puerperium & Breastfeeding', 'Which is a contraindication to breastfeeding during treatment?', '["Mild mastitis", "A common cold", "Cytotoxic chemotherapy", "Paracetamol use"]'::jsonb, 2, '✔ Cytotoxic chemotherapy: These drugs can harm the baby; milk may be expressed and discarded during treatment.

Why the other options are wrong:
✘ Paracetamol use: Compatible.
✘ A common cold: Breastfeeding continues.
✘ Mild mastitis: Breastfeeding continues.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother whose baby was stillborn has painful full breasts. Appropriate advice is', '["Wear a supportive bra and express small amounts only for comfort; do not restrict fluids", "Express fully every 3 hours", "Restrict fluids severely", "Bind the breasts very tightly"]'::jsonb, 0, '✔ Wear a supportive bra and express small amounts only for comfort; do not restrict fluids: Without stimulation milk production stops; cabergoline may be offered.

Why the other options are wrong:
✘ Express fully every 3 hours: This maintains supply.
✘ Restrict fluids severely: Ineffective and distressing.
✘ Bind the breasts very tightly: Not helpful.'),
('Midwifery · Puerperium & Breastfeeding', 'The safest way to stop breastfeeding once it is established is to', '["Take a diuretic", "Drop feeds gradually, one at a time over days or weeks", "Stop all feeds suddenly", "Stop drinking water"]'::jsonb, 1, '✔ Drop feeds gradually, one at a time over days or weeks: Abrupt stopping risks engorgement, mastitis and abscess.

Why the other options are wrong:
✘ Stop all feeds suddenly: Risks engorgement and mastitis.
✘ Take a diuretic: Ineffective.
✘ Stop drinking water: Ineffective and harmful.'),
('Midwifery · Puerperium & Breastfeeding', 'The recommended first formula milk for a baby who is not breastfed is', '["Soya formula for all babies", "A whey-dominant first infant formula, suitable from birth", "Ordinary cow''s milk", "Goat''s milk"]'::jsonb, 1, '✔ A whey-dominant first infant formula, suitable from birth: Casein-dominant ''hungry baby'' milks have no proven benefit for settling or sleep.

Why the other options are wrong:
✘ Ordinary cow''s milk: Unsuitable for infants.
✘ Goat''s milk: Not suitable as a home substitute.
✘ Soya formula for all babies: Only in special circumstances.'),
('Midwifery · Puerperium & Breastfeeding', 'Compared with fully breastfed babies, formula-fed babies have higher rates of', '["No difference in health", "Better immunity to infections", "Fewer allergies", "Gastroenteritis, chest infections, ear infections and urinary infections"]'::jsonb, 3, '✔ Gastroenteritis, chest infections, ear infections and urinary infections: Population studies show these increased risks.

Why the other options are wrong:
✘ Better immunity to infections: The reverse.
✘ Fewer allergies: Allergy risk is higher where there is family history.
✘ No difference in health: Differences exist.'),
('Midwifery · Puerperium & Breastfeeding', 'When preparing powdered formula, the water should be', '["Boiled and cooled to no less than 70 °C before adding the powder", "Cold from the tap", "Lukewarm after cooling for hours", "Boiling at 100 °C poured onto the teat"]'::jsonb, 0, '✔ Boiled and cooled to no less than 70 °C before adding the powder: This kills bacteria that may be present in the powder.

Why the other options are wrong:
✘ Cold from the tap: Does not kill bacteria.
✘ Lukewarm after cooling for hours: Too cool to kill bacteria.
✘ Boiling at 100 °C poured onto the teat: Not the method.'),
('Midwifery · Puerperium & Breastfeeding', 'Leftover formula after a feed should be', '["Kept at room temperature for the day", "Reheated and reused", "Saved for the next feed", "Thrown away"]'::jsonb, 3, '✔ Thrown away: Bacteria multiply in leftover milk.

Why the other options are wrong:
✘ Saved for the next feed: Unsafe.
✘ Kept at room temperature for the day: Unsafe.
✘ Reheated and reused: Unsafe.'),
('Midwifery · Puerperium & Breastfeeding', 'Feeding equipment for formula feeding should be', '["Rinsed only with cold water", "Sterilised without washing first", "Shared between babies without cleaning", "Washed in hot soapy water, rinsed, then sterilised by boiling, cold-water sterilant or steam"]'::jsonb, 3, '✔ Washed in hot soapy water, rinsed, then sterilised by boiling, cold-water sterilant or steam: Thorough cleaning must come before sterilising.

Why the other options are wrong:
✘ Rinsed only with cold water: Not enough.
✘ Sterilised without washing first: Milk residue prevents sterilisation.
✘ Shared between babies without cleaning: Unsafe.'),
('Midwifery · Puerperium & Breastfeeding', 'When bottle-feeding, the baby should be', '["Left in the cot with the bottle propped up", "Forced to finish every bottle", "Held close and fairly upright with the feed paced by the baby, never with a propped bottle", "Fed lying flat on his back"]'::jsonb, 2, '✔ Held close and fairly upright with the feed paced by the baby, never with a propped bottle: This mimics breastfeeding and reduces choking risk.

Why the other options are wrong:
✘ Left in the cot with the bottle propped up: Dangerous.
✘ Forced to finish every bottle: The baby should regulate intake.
✘ Fed lying flat on his back: Increases choking risk.'),
('Midwifery · Puerperium & Breastfeeding', 'The International Code of Marketing of Breast-milk Substitutes includes', '["Free formula samples in every maternity ward", "No advertising of formula to the public and no free samples to mothers", "Gifts from formula companies to midwives", "Banning all formula feeding"]'::jsonb, 1, '✔ No advertising of formula to the public and no free samples to mothers: It protects breastfeeding from commercial pressures.

Why the other options are wrong:
✘ Banning all formula feeding: It does not ban formula use.
✘ Free formula samples in every maternity ward: Prohibited.
✘ Gifts from formula companies to midwives: Prohibited.'),
('Midwifery · Puerperium & Breastfeeding', 'The Baby Friendly Hospital Initiative was launched by', '["WHO and UNICEF in 1991", "A single hospital in 2020", "The World Bank", "Formula manufacturers"]'::jsonb, 0, '✔ WHO and UNICEF in 1991: It is based on the Ten Steps to Successful Breastfeeding.

Why the other options are wrong:
✘ Formula manufacturers: Not by industry.
✘ A single hospital in 2020: It is a global initiative from 1991.
✘ The World Bank: Not the founder.'),
('Midwifery · Puerperium & Breastfeeding', 'Which is one of the Ten Steps to Successful Breastfeeding?', '["Give all newborns formula top-ups", "Separate mothers and babies at night", "Give dummies to all breastfed babies", "Help mothers start breastfeeding soon after birth, ideally within the first hour"]'::jsonb, 3, '✔ Help mothers start breastfeeding soon after birth, ideally within the first hour: Early skin-to-skin contact and feeding support success.

Why the other options are wrong:
✘ Give all newborns formula top-ups: Only when medically indicated.
✘ Separate mothers and babies at night: Rooming-in is a step.
✘ Give dummies to all breastfed babies: Avoid teats and dummies.'),
('Midwifery · Puerperium & Breastfeeding', 'Rooming-in means', '["The mother leaves the baby with staff during feeds", "The baby sleeps in a nursery at night", "The baby is roomed with other babies", "Mother and baby stay together 24 hours a day"]'::jsonb, 3, '✔ Mother and baby stay together 24 hours a day: It allows responsive feeding and is one of the Ten Steps.

Why the other options are wrong:
✘ The baby sleeps in a nursery at night: That is separation.
✘ The baby is roomed with other babies: Not the meaning.
✘ The mother leaves the baby with staff during feeds: Not the meaning.'),
('Midwifery · Puerperium & Breastfeeding', 'Removing a baby to the nursery at night so the mother can sleep usually', '["Has no effect", "Reduces breastfeeding success", "Is a Baby Friendly step", "Improves milk supply"]'::jsonb, 1, '✔ Reduces breastfeeding success: Night feeds stimulate prolactin; separation interrupts responsive feeding.

Why the other options are wrong:
✘ Improves milk supply: The opposite.
✘ Is a Baby Friendly step: Rooming-in is the step.
✘ Has no effect: It has a negative effect.'),
('Midwifery · Puerperium & Breastfeeding', 'After a caesarean section, a comfortable position for breastfeeding in the first days is often', '["Standing up", "Sitting with the baby lying on the wound", "Prone (lying on her front)", "Lying on her side, with help to attach the baby"]'::jsonb, 3, '✔ Lying on her side, with help to attach the baby: This avoids pressure on the wound.

Why the other options are wrong:
✘ Sitting with the baby lying on the wound: This is painful.
✘ Standing up: Not practical.
✘ Prone (lying on her front): Not comfortable after surgery.'),
('Midwifery · Puerperium & Breastfeeding', 'Mothers can be reassured that the volume of colostrum a baby takes in the first 24 hours is normally', '["1 litre a day", "Zero, colostrum has no value", "About 150 ml per feed", "Small, around 7 ml per feed, rising on day 2"]'::jsonb, 3, '✔ Small, around 7 ml per feed, rising on day 2: Newborns have glycogen stores and do not need large volumes immediately.

Why the other options are wrong:
✘ About 150 ml per feed: Far too much.
✘ Zero, colostrum has no value: Colostrum is valuable.
✘ 1 litre a day: Far too much.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Midwifery Postnatal & Newborn Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Midwifery Postnatal & Newborn Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as postnatal_newborn_questions
  from public.questions
 where programme in ('gen','mid') and source = 'Midwifery Postnatal & Newborn Notes (Dec 2026)'
 group by programme order by programme;

commit;
