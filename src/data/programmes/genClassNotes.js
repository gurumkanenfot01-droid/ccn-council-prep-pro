// Lessons written from the class notes shared for the General Nursing & Midwifery
// site: maternal nutrition, the National Labour Care Guide, growth monitoring and
// public health nutrition, and digestive nursing. Lesson IDs must never change.

const L = (id, title, summary, minutes, blocks) => ({ id, title, summary, minutes, blocks });

export const MID_MATERNAL_NUTRITION_LESSON = L("mid-maternal-nutrition", "Maternal nutrition: what a pregnant woman needs and why",
  "Energy, protein, iron, folic acid, calcium, iodine and vitamins in pregnancy; the WHO supplements; weight gain by BMI; anaemia; gestational diabetes; and how to counsel a mother in simple words.", 12, [
  { type: "p", text: "A mother's diet before and during pregnancy shapes the baby's growth, brain and lifelong health, and protects her from anaemia and pre-eclampsia. Poor maternal nutrition causes low birth weight (below 2.5 kg), preterm birth, birth defects and maternal death." },
  { type: "h", text: "How much more does she need?" },
  { type: "table", head: ["Nutrient", "Daily need in pregnancy", "Why", "Good local sources"], rows: [
    ["Energy", "Extra 300–500 kcal in the 2nd and 3rd trimesters (+500 kcal when breastfeeding)", "Growth of baby, placenta, breasts, blood", "One extra meal or snack — not \"eating for two\""],
    ["Protein", "60–75 g", "Builds tissues and blood", "Beans, fish, eggs, meat, milk, groundnuts"],
    ["Iron", "27 mg (diet + 30–60 mg supplement)", "Extra red cells; prevents anaemia and low birth weight", "Liver, meat, fish, beans, dark green leaves"],
    ["Folic acid", "400 mcg (4–5 mg if previous NTD or on anti-epileptics)", "Prevents neural tube defects", "Green leaves, beans, oranges"],
    ["Calcium", "1000–1300 mg (supplement 1.5–2 g if intake is low)", "Baby's bones; reduces pre-eclampsia", "Milk, small fish with bones, green leaves"],
    ["Vitamin D", "600 IU", "Calcium absorption", "Sunlight, eggs, oily fish"],
    ["Iodine", "Use iodised salt", "Baby's brain (prevents cretinism)", "Iodised salt, seafood"],
  ] },
  { type: "h", text: "WHO antenatal nutrition package" },
  { type: "list", items: [
    "Daily iron 30–60 mg + folic acid 400 mcg throughout pregnancy; continue iron for 6–12 weeks after delivery where anaemia is common.",
    "Calcium 1.5–2.0 g daily (from about 20 weeks) where dietary calcium is low — take it at a different time from iron, because calcium reduces iron absorption.",
    "Deworming after the first trimester: a single dose of albendazole 400 mg or mebendazole 500 mg where worms are common.",
    "Malaria prevention (IPTp-SP, nets) and nutrition counselling at every contact.",
    "No routine high-dose vitamin A — excess vitamin A can cause birth defects.",
  ] },
  { type: "h", text: "Assessing her nutrition" },
  { type: "table", head: ["Pre-pregnancy BMI", "Class", "Recommended weight gain"], rows: [
    ["Below 18.5", "Underweight", "12.5–18 kg"], ["18.5–24.9", "Normal", "11.5–16 kg"], ["25–29.9", "Overweight", "7–11.5 kg"], ["30 or more", "Obese", "5–9 kg"],
  ] },
  { type: "list", items: [
    "MUAC below 23 cm = undernourished pregnant woman (MUAC hardly changes in pregnancy, unlike weight).",
    "Anaemia in pregnancy: Hb below 11 g/dL (below 10.5 g/dL in the second trimester).",
    "Physiological anaemia: plasma rises 40–50% but red cells only 20–30%, so Hb falls by dilution.",
    "High-risk groups: adolescents (still growing), closely spaced pregnancies, twins, HIV, poverty, heavy workload.",
  ] },
  { type: "h", text: "Common problems and simple advice" },
  { type: "table", head: ["Problem", "Advice"], rows: [
    ["Iron absorption", "Take vitamin C (orange) with iron-rich meals; avoid tea/coffee within an hour of meals"],
    ["Nausea and vomiting", "Small, frequent dry meals; fluids between meals; refer if she cannot keep fluids down (hyperemesis — give thiamine before glucose)"],
    ["Heartburn", "Small meals, do not lie flat after eating, raise the head of the bed"],
    ["Constipation", "Fibre, fruit, vegetables, plenty of water, walking"],
    ["Pica (eating clay or chalk)", "Check for anaemia; explain clay blocks iron and may carry worms"],
    ["Food safety", "Avoid unpasteurised milk, raw eggs and undercooked meat (listeria, toxoplasma); wash fruit and hands"],
  ] },
  { type: "h", text: "Gestational diabetes (GDM)" },
  { type: "list", items: [
    "Cause: placental hormones increase insulin resistance; the pancreas cannot keep up.",
    "Risk factors: obesity, older age, family history, previous GDM or big baby, PCOS. (Smoking is NOT a GDM risk factor.)",
    "Baby: macrosomia, shoulder dystocia, birth injury, neonatal hypoglycaemia (feed early, check glucose). Polyhydramnios = too much liquor.",
    "Mother: up to half develop type 2 diabetes later — screen after delivery, keep a healthy weight, breastfeed.",
  ] },
  { type: "key", items: [["Iron + folic acid", "30–60 mg + 400 mcg daily"], ["Calcium (low intake)", "1.5–2 g, apart from iron"], ["Deworming", "After 1st trimester"], ["MUAC undernourished", "< 23 cm"], ["Anaemia", "Hb < 11 (10.5 in T2)"], ["Gain, normal BMI", "11.5–16 kg"]] },
  { type: "qa", items: [
    ["Why should calcium and iron tablets be taken at different times?", "Calcium reduces iron absorption."],
    ["Why is MUAC better than weight for assessing a pregnant woman's nutrition?", "Weight rises with the baby, fluid and placenta; MUAC hardly changes in pregnancy."],
    ["When is deworming given in pregnancy?", "After the first trimester, as a single dose of albendazole 400 mg or mebendazole 500 mg."],
  ] },
]);

export const MID_LCG_LESSON = L("mid-labour-care-guide", "The National Labour Care Guide (LCG)",
  "Nigeria's adaptation of the WHO Labour Care Guide: its 8 sections, the ARCP approach, alert thresholds, abbreviations, symbols and how it differs from the partograph.", 12, [
  { type: "p", text: "The National Labour Care Guide replaces the modified WHO partograph. It is used for every birth in a health facility (primary, secondary and tertiary). Its aims are to monitor and document the wellbeing of the woman and baby and the progress of labour, to promote supportive, respectful care for a positive childbirth experience, and to pick up complications early using clear reference (\"Alert\") values." },
  { type: "h", text: "The 8 sections" },
  { type: "steps", items: [
    "Identifying information and labour characteristics at admission (membrane rupture time; U = unknown).",
    "Supportive care — companion, pain relief, oral fluids, posture (recorded hourly).",
    "Care of the baby — baseline FHR, decelerations, amniotic fluid, position, caput, moulding.",
    "Care of the woman — pulse, BP, temperature, urine (protein, acetone, glucose).",
    "Labour progress — contractions, cervical dilatation, descent.",
    "Medication — oxytocin, other drugs, IV fluids.",
    "Shared decision-making — assessment and plan agreed with the woman.",
    "Delivery outcome and immediate postpartum (national addition): delivery summary, third stage, baby's APGAR and examination, mother and baby observations for the first 6 hours.",
  ] },
  { type: "h", text: "How to use it: ARCP" },
  { type: "list", items: [
    "Assess the woman, the baby and the progress of labour.",
    "Record the observation in the column for that hour (each column = 1 hour; a second form after 12 hours).",
    "Check it against the Alert column — circle any observation that meets an alert value.",
    "Plan what to do with the woman and record it in section 7. If nothing reaches an alert value, labour is normal and no intervention is needed.",
  ] },
  { type: "h", text: "Alert values to know" },
  { type: "table", head: ["Observation", "Alert (needs action)"], rows: [
    ["Baseline fetal heart rate", "Below 110 or 160 and above"],
    ["FHR decelerations", "L (late decelerations)"],
    ["Amniotic fluid", "M+++ (thick meconium), B (blood)"],
    ["Maternal pulse", "Below 60 or 120 and above"],
    ["Systolic BP / diastolic BP", "Below 80 or 140 and above / 90 and above"],
    ["Temperature", "Below 35.0 or 37.5 °C and above"],
    ["Contractions", "2 or fewer, or more than 5 in 10 min; lasting under 20 s or over 60 s (reassess for 10 min first)"],
    ["Second stage", "3 hours or more (nullipara); 2 hours or more (multipara)"],
  ] },
  { type: "h", text: "Labour progress" },
  { type: "list", items: [
    "Active first stage starts at 5 cm (the partograph used 4 cm).",
    "Many women progress slower than 1 cm/hour and still deliver normally; the LCG uses time limits for each centimetre (about 0.5 cm/hour minimum) instead of a fixed alert line.",
    "Vaginal examination every 4 hours if labour is normal.",
    "Contractions (frequency and duration only, not strength): every 30 min in the first stage, at least every 15 min in the second stage.",
    "Symbols: x = cervical dilatation, o = descent by abdominal palpation (before VE), p = when she starts pushing.",
    "Primary health centres refer if there is no progress in the active phase for 4 hours.",
  ] },
  { type: "h", text: "Abbreviations" },
  { type: "table", head: ["Section", "Codes"], rows: [
    ["Supportive care", "Y yes, N no, D woman declines; posture MO mobile, SP supine"],
    ["Decelerations", "N none, E early, L late, V variable"],
    ["Amniotic fluid", "I intact, C clear, M meconium (+, ++, +++), B blood"],
    ["Fetal position", "A any occipito-anterior, P any occipito-posterior, T any occipito-transverse"],
    ["Caput / moulding", "+ mild, ++ moderate, +++ marked"],
    ["Urine", "P protein, A acetone, G glucose (−, trace, 1+ to 3+) — every 4 hours or each void"],
    ["Medication", "Oxytocin N or dose (U/L, drops/min); IV fluids Y/N"],
  ] },
  { type: "warn", text: "Do not give IV fluids routinely in labour — they limit mobility and add cost. Low-risk women should drink and may eat light food." },
  { type: "h", text: "Partograph versus LCG" },
  { type: "table", head: ["Modified WHO partograph", "Labour Care Guide"], rows: [
    ["Active phase from 4 cm", "Active phase from 5 cm"],
    ["Fixed 1 cm/hour alert line; action line 4 hours to the right", "Time limits per centimetre; minimum about 0.5 cm/hour"],
    ["No second-stage section", "Intensified monitoring in the second stage"],
    ["No supportive care recording", "Records companion, pain relief, oral fluids, posture"],
    ["Records strength, frequency and duration of contractions", "Records frequency and duration only"],
    ["Only cervical alert/action lines need a response", "Every deviation must be highlighted and the response recorded"],
  ] },
  { type: "key", items: [["Approach", "Assess · Record · Check · Plan"], ["Sections", "8 (WHO LCG has 7)"], ["Active phase", "≥ 5 cm"], ["VE if normal", "Every 4 hours"], ["2nd stage alert", "≥ 3 h nullipara / ≥ 2 h multipara"], ["PHC referral", "No progress in 4 h"]] },
  { type: "qa", items: [
    ["Which section of the national LCG is not in the WHO LCG?", "Section 8 — delivery outcome and the immediate postpartum period."],
    ["What does \"D\" mean in the supportive care section?", "The woman declines."],
    ["What symbol marks the start of pushing?", "p"],
  ] },
]);

export const GEN_GROWTH_PHN_LESSON = L("gen-growth-public-health-nutrition", "Growth monitoring and public health nutrition",
  "GNS 112: how to monitor a child's growth and read the Road-to-Health chart, what to do about growth failure, and the public health view of malnutrition — stunting, wasting, kwashiorkor, marasmus and nutritional assessment.", 11, [
  { type: "p", text: "Growth monitoring is the regular measuring of a child's weight (and length/height and head circumference) and plotting it on a growth chart, so that faltering growth is detected long before the child becomes visibly malnourished. Start soon after birth and continue to 3–5 years." },
  { type: "h", text: "What affects growth" },
  { type: "list", items: [
    "Nutrition — before and after birth.",
    "Genetic inheritance, age (fastest in fetal life, the first two years and puberty) and sex.",
    "Infection — rubella and syphilis in pregnancy; diarrhoea, measles and worms after birth.",
    "Love, care and a good parent–child relationship; family income; birth spacing; environment and season.",
  ] },
  { type: "h", text: "Steps in growth monitoring" },
  { type: "steps", items: [
    "Determine the child's correct age.",
    "Weigh the child accurately (scale checked, minimal clothing).",
    "Plot the weight on the chart for the correct sex.",
    "Interpret the direction of the growth curve.",
    "Discuss the result and the follow-up action with the mother.",
  ] },
  { type: "h", text: "Reading the Road-to-Health chart" },
  { type: "table", head: ["Line", "Meaning", "Action"], rows: [
    ["Rising", "Good — adequate weight gain", "Congratulate and encourage the mother; give due immunisations"],
    ["Flat", "Danger — no weight gain", "Investigate feeding, illness, family problems"],
    ["Falling", "Very dangerous — weight loss", "Immediate treatment or referral"],
  ] },
  { type: "list", items: [
    "The chart was first designed by David Morley and modified by WHO. It also records immunisations, illnesses and the start of complementary foods.",
    "Under 5: weight-for-age charts; 5–19 years: BMI-for-age. Separate charts for boys and girls.",
  ] },
  { type: "h", text: "Growth failure by age" },
  { type: "table", head: ["Age", "Expected / warning", "Commonest cause", "What to do"], rows: [
    ["0–6 months", "Gain at least 500 g per month; one month without gain is serious", "Not enough breast milk", "Check position and attachment; feed more often day and night (up to 10+ times); mother eats well and drinks more; treat infection; refer if no gain"],
    ["6–12 months", "2–5 months of poor gain is serious", "Too little or too bulky complementary food; frequent infection", "Continue breastfeeding; thicker, more frequent, energy-rich meals; prevent and treat infection"],
    ["After 1 year", "Growth slows naturally; no gain for 3+ months is a problem", "Insufficient food, infection", "Breastfeed to 2 years; family foods; treat infection; follow up"],
  ] },
  { type: "warn", text: "Weight loss is a danger sign at any age, and more serious under 6 months. The child is undernourished or ill." },
  { type: "h", text: "Public health nutrition" },
  { type: "p", text: "Public health nutrition aims to keep the whole population, and especially vulnerable groups (pregnant women, infants, young children, the poor), well nourished — mainly through prevention: education, food availability, fortification (iodised salt, vitamin A, iron and folic acid in flour) and supportive laws such as food labelling." },
  { type: "table", head: ["Indicator", "Shows"], rows: [
    ["Height-for-age (stunting)", "Chronic undernutrition"], ["Weight-for-height (wasting)", "Acute undernutrition"], ["Weight-for-age (underweight)", "Both acute and chronic"],
    ["Child MUAC < 11.5 cm / 11.5–12.5 cm", "Severe / moderate acute malnutrition"],
  ] },
  { type: "table", head: ["", "Kwashiorkor", "Marasmus"], rows: [
    ["Main deficit", "Protein (with infection)", "Energy (calories)"], ["Oedema", "Yes, bilateral pitting", "No"],
    ["Look", "Moon face, flaky skin, pale sparse hair, big fatty liver", "Severe wasting, \"old man\" face, loose skin"], ["Mood", "Miserable, apathetic", "Alert, hungry"],
  ] },
  { type: "list", items: [
    "Nutritional assessment = ABCD: Anthropometric, Biochemical, Clinical, Dietary.",
    "Adult BMI = weight (kg) ÷ height (m)²: below 18.5 underweight, 18.5–24.9 normal, 25–29.9 overweight, 30+ obese.",
    "Consequences of malnutrition: poor immunity and wound healing, weak muscles and breathing, longer hospital stay, higher cost and death rate.",
    "Diet is linked to 5 of the 10 leading causes of death: coronary heart disease, some cancers, stroke, type 2 diabetes and atherosclerosis.",
  ] },
  { type: "qa", items: [
    ["What is the commonest cause of growth failure under 6 months?", "Not enough breast milk."],
    ["What does a flat line on the growth chart mean?", "Danger — the child has not gained weight and needs investigation."],
    ["Which indicator reflects chronic malnutrition?", "Height-for-age (stunting)."],
  ] },
]);

export const GEN_DIGESTIVE_LESSON = L("gen-digestive-nursing", "Digestive system nursing and nutritional support",
  "Abdominal assessment, mouth care, nutritional screening (BMI and MUST), enteral feeding and NG tube safety, liver biopsy and paracentesis, GI bleeding, haemorrhoids, hepatitis A and diabetes care points.", 11, [
  { type: "h", text: "Assessment" },
  { type: "list", items: [
    "Abdomen: Inspection → Auscultation → Percussion → Palpation (listen before touching).",
    "A patient with nausea and constipation: assess the abdomen first before giving drugs.",
    "Peritonitis: rigid abdomen, guarding, rebound tenderness, absent bowel sounds; the patient lies still.",
    "Gastric ulcer pain is worse after eating (weight loss); duodenal ulcer pain is worse when hungry and at night, relieved by food.",
    "Melaena (black tarry stool) = upper GI bleed; haematochezia (red/maroon blood PR) = lower GI bleed; haematemesis = vomiting blood.",
  ] },
  { type: "h", text: "Mouth care" },
  { type: "list", items: [
    "Gingivitis (bleeding gums) is mostly caused by plaque — brush with a soft brush twice daily and floss.",
    "Denture stomatitis: shiny red patches on the palate and gums under the denture (often Candida) — clean dentures daily, remove at night.",
    "Glycerine and lemon swabs are no longer recommended (they dry the mouth and damage enamel).",
  ] },
  { type: "h", text: "Nutritional screening and referral" },
  { type: "list", items: [
    "MUST score: 0 low risk, 1 medium risk (observe; rescreen weekly in hospital), 2+ high risk (refer to dietitian, treat, monitor).",
    "Low BMI before surgery → dietitian. Swallowing or chewing difficulty → speech and language therapist.",
    "Cannot stand to be weighed → give analgesia, use bed or hoist scales — never guess a weight for a weight-based drug.",
    "Sip feeds are nutritionally complete if the full prescribed volume is taken.",
  ] },
  { type: "h", text: "Enteral (tube) feeding" },
  { type: "steps", items: [
    "Assess the abdomen: bowel sounds, distension, last bowel movement.",
    "Confirm NG tube position before every feed and drug: aspirate pH 5.5 or below and the external length mark unchanged. If in doubt, do not feed — an X-ray may be needed.",
    "Sit the patient up at least 30–45° during and for 30–60 minutes after the feed.",
    "Give feeds at room temperature; flush with water before and after; give each drug separately as a liquid where possible.",
    "Monitor weight, blood glucose, full blood count, electrolytes and the stoma site.",
  ] },
  { type: "warn", text: "Never use the \"whoosh\" (air) test or bubbles in water to check tube position. Never crush modified-release or enteric-coated tablets." },
  { type: "list", items: [
    "Diarrhoea after starting a hyperosmolar feed (no fever): the feed is the likely cause — slow it and involve the dietitian.",
    "Nausea with an NG tube on suction: check the tube is patent first.",
    "Bulky oesophageal tumour: a radiologically inserted gastrostomy (RIG) bypasses the obstruction.",
    "Changing a central line: ask the patient to hold the breath and bear down (Valsalva) to prevent air embolism.",
  ] },
  { type: "h", text: "Procedures" },
  { type: "table", head: ["Procedure", "Key nursing points"], rows: [
    ["Liver biopsy", "Check clotting first; afterwards lie on the RIGHT side; watch for bleeding (rising pulse and breathing, falling BP); risks: pleura, vessel or bile duct puncture"],
    ["Abdominal paracentesis", "Empty the bladder; supine or sitting with the head raised about 45°; monitor BP"],
    ["Gastroscopy", "For dysphagia, dyspepsia, upper GI bleeding"],
    ["Colonoscopy", "Cramps from air are common — walk, eat once sedation wears off; report severe pain, fever or bleeding"],
  ] },
  { type: "h", text: "Other conditions" },
  { type: "list", items: [
    "Haemorrhoids: caused by straining from constipation — high fibre, fluids, don't delay defecation.",
    "Hepatitis A: faecal–oral spread — wash hands, don't share towels, avoid preparing food for others while ill.",
    "Crohn's disease: patchy, can affect mouth to anus; ulcerative colitis: colon and rectum only, bloody diarrhoea with mucus. Track weight and BMI.",
    "Diabetes: check glucose in a trembling, dizzy patient; metformin rarely causes hypos and is held after iodinated contrast; ketones are typical of type 1.",
  ] },
  { type: "qa", items: [
    ["What pH of aspirate confirms gastric placement of an NG tube?", "5.5 or below."],
    ["Which position after a liver biopsy?", "Right side-lying, to compress the puncture site."],
    ["Who do you refer a patient with swallowing difficulty to?", "The speech and language therapist."],
  ] },
]);

export const GEN_CLASS_NOTES_MODULE = {
  id: "gen-class-notes", featured: true, title: "Class Notes Explained", icon: "📝",
  description: "Maternal nutrition, growth monitoring and public health nutrition, digestive nursing and the National Labour Care Guide — written from your class notes, with practice questions in the bank.",
  lessons: [GEN_GROWTH_PHN_LESSON, GEN_DIGESTIVE_LESSON, MID_MATERNAL_NUTRITION_LESSON, MID_LCG_LESSON],
};
