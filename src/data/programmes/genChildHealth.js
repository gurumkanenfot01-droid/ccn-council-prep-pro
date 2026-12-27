// Child Health (GNS 312/321): illustrated lessons explained point by point.
// Figures are drawn in src/data/chFigures.jsx (and immunTimeline in midFigures.jsx).

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "gen-ch-" + id, title, summary, minutes, blocks });

export const CH_GROWTH_LESSON = L("growth", "Growth and development of the child",
  "Normal growth in weight, length and head size, the growth chart, developmental milestones, red flags and GOBI-FFF. Drawn diagram and exam questions.", 13, [
  E("A healthy baby regains birth weight by about 10–14 days, doubles it by about 5 months and triples it by 1 year.",
    "Average term birth weight is about 3 kg; birth length about 50 cm; head circumference about 35 cm. For children aged 1–10 years, a rough weight estimate is **(age in years + 4) × 2** kg."),
  E("The growth chart (Road to Health card) shows whether a child is growing well over time.",
    "One weight is less important than the **direction of the line**. A line that is flat or falling (crossing centile lines downwards) is **growth faltering** and needs action.",
    "Weigh monthly under 2 years, plot accurately, explain the chart to the mother, and investigate faltering (feeding, illness, HIV, TB)."),
  E("Stunting (low height-for-age) shows long-term undernutrition; wasting (low weight-for-height) shows recent, acute undernutrition.",
    "Underweight (low weight-for-age) can mean either. Stunting before age 2 harms brain development and is largely permanent."),
  { type: "figure", name: "milestones", caption: "Development follows a set order: head control before sitting, sitting before walking." },
  E("Development is assessed in four areas: gross motor, fine motor and vision, speech and hearing, and social behaviour.",
    "Development proceeds from head to toe (**cephalocaudal**) and from the centre to the limbs (**proximodistal**). Premature babies are assessed using their corrected age until about 2 years."),
  E("Red flags include no social smile by 8 weeks, not sitting by 9 months, not walking by 18 months, no words by 18 months and loss of skills already learned.",
    "These may signal cerebral palsy, hearing loss, autism, malnutrition or other problems.",
    "Refer early; early support makes a big difference."),
  E("GOBI-FFF are the UNICEF child survival strategies.",
    "**G**rowth monitoring, **O**ral rehydration, **B**reastfeeding, **I**mmunisation, **F**amily planning, **F**emale education, **F**ood supplementation."),
  { type: "qa", items: [
    ["By what age does birth weight usually triple?", "**1 year**."],
    ["What does a falling line on the growth chart mean?", "**Growth faltering**: investigate and act."],
    ["By what age should a child walk alone (red flag if not)?", "**18 months**."],
    ["What does GOBI stand for?", "**Growth monitoring, Oral rehydration, Breastfeeding, Immunisation**."],
  ] },
]);

export const CH_IMCI_LESSON = L("imci", "IMCI: assessing the sick child, explained",
  "The IMCI approach for children 2 months to 5 years: general danger signs, the main symptoms, colour-coded classification, treatment and counselling. Drawn diagram and exam questions.", 13, [
  { type: "p", text: "Integrated Management of Childhood Illness (IMCI) is a WHO/UNICEF approach that helps nurses and health workers in primary care find the children who need urgent referral, treat the rest correctly, and teach mothers. In Nigeria it is called **IMNCI** (Integrated Management of Newborn and Childhood Illness)." },
  E("First check every sick child for general danger signs.",
    "**Not able to drink or breastfeed, vomits everything, has had convulsions, is lethargic or unconscious**, or is convulsing now. Any danger sign means the child is very ill.",
    "Give pre-referral treatment (e.g. first dose of antibiotic, treat low sugar, keep warm) and refer urgently."),
  E("Then ask about the main symptoms: cough or difficult breathing, diarrhoea, fever and ear problems.",
    "Also check every child for malnutrition and anaemia, immunisation status, vitamin A and deworming, and the mother's feeding practices."),
  { type: "figure", name: "imciColours", caption: "IMCI sorts each problem into pink, yellow or green." },
  E("Classification uses colours: pink (urgent referral), yellow (specific treatment at the clinic) and green (home care).",
    "A child can have several classifications, for example pneumonia (yellow) and some dehydration (yellow) at the same time; treat all of them."),
  E("Fever in a malaria area: test with an RDT before treating.",
    "Positive: give an ACT (artemether-lumefantrine). Negative: look for another cause. Fever with stiff neck or a danger sign: **very severe febrile disease**, give IM artesunate and an antibiotic and refer."),
  E("Counsel the mother on giving drugs at home, feeding, fluids and when to return.",
    "Return **immediately** if the child cannot drink or breastfeed, becomes sicker, develops fever, fast or difficult breathing, or blood in the stool.",
    "Show her how to give the first dose in the clinic; use simple words and check she understands (teach-back)."),
  { type: "qa", items: [
    ["Name the IMCI general danger signs.", "Cannot drink/breastfeed, vomits everything, convulsions, lethargic/unconscious."],
    ["What does a pink classification mean?", "**Urgent referral**."],
    ["What should be done before treating fever in a malaria area?", "**Test** with an RDT (or microscopy)."],
    ["When must the mother return immediately?", "Child cannot drink, becomes sicker, fever, fast/difficult breathing, blood in stool."],
  ] },
]);

export const CH_RESP_LESSON = L("pneumonia", "Cough, pneumonia and breathing problems in children",
  "Counting the breathing rate, fast-breathing cut-offs, chest indrawing, classifying and treating pneumonia, croup, bronchiolitis and asthma in children. Drawn diagram and exam questions.", 12, [
  { type: "p", text: "Pneumonia is one of the biggest killers of children under 5 in Nigeria. Most deaths can be prevented by early recognition and a simple course of amoxicillin." },
  { type: "figure", name: "fastBreathing", caption: "Normal breathing rates are faster in young children, so the cut-off depends on age." },
  E("Count the breathing rate for one full minute when the child is calm.",
    "Crying and feeding speed breathing up. Look for fast breathing, **chest indrawing** (the lower chest wall goes in when the child breathes in), stridor and wheeze."),
  E("Cough with fast breathing or chest indrawing (without danger signs) is classified as pneumonia and treated with oral amoxicillin.",
    "Amoxicillin dispersible tablets twice daily for 5 days (3 days for fast breathing only in some guidelines). Follow up after 3 days.",
    "Teach the mother to keep breastfeeding, clear the nose, and return if breathing gets faster or the child cannot drink."),
  E("Any danger sign or stridor in a calm child means severe pneumonia or very severe disease.",
    "Give oxygen if SpO₂ is below 90%, the first dose of an antibiotic (e.g. IM ampicillin and gentamicin, or ceftriaxone) and refer urgently."),
  E("Croup causes a barking cough, hoarse voice and stridor, usually in children aged 6 months to 3 years after a cold.",
    "It is viral. A single dose of oral dexamethasone helps; nebulised adrenaline is used for severe stridor.",
    "Keep the child calm on the parent's lap; do not examine the throat with a spatula if epiglottitis is possible."),
  E("Bronchiolitis is a viral infection of the small airways in infants under 1 year (usually RSV).",
    "Runny nose, cough, wheeze, fast breathing and feeding difficulty. Treatment is supportive: oxygen if needed, nasal suction and small frequent feeds."),
  E("Asthma in children causes recurrent wheeze and cough, often at night or with exercise.",
    "Give salbutamol by spacer (with a face mask for young children). A child who cannot talk or feed, has a silent chest or SpO₂ below 92% needs urgent care."),
  { type: "qa", items: [
    ["What is fast breathing for a 6-month-old?", "**50 or more** breaths per minute."],
    ["What is fast breathing for a 3-year-old?", "**40 or more** breaths per minute."],
    ["What is the treatment for pneumonia (no danger signs) in IMCI?", "**Oral amoxicillin**, with follow-up in 3 days."],
    ["Which illness causes a barking cough and stridor?", "**Croup**."],
  ] },
]);

export const CH_DIARRHOEA_LESSON = L("diarrhoea", "Diarrhoea and dehydration in children",
  "Assessing dehydration, Plans A, B and C, ORS and zinc, dysentery, persistent diarrhoea and maintenance fluids. Drawn diagrams and exam questions.", 13, [
  E("Diarrhoea is three or more loose or watery stools in 24 hours.",
    "Most is caused by viruses (rotavirus), bacteria (E. coli, cholera, shigella) or parasites. The danger is **dehydration**, not the diarrhoea itself."),
  E("Assess dehydration by general condition, eyes, thirst and the skin pinch.",
    "**Some dehydration** (two or more): restless or irritable, sunken eyes, drinks eagerly, skin pinch goes back slowly. **Severe dehydration** (two or more): lethargic or unconscious, sunken eyes, not able to drink or drinking poorly, skin pinch goes back very slowly (more than 2 seconds)."),
  { type: "figure", name: "dehydrationPlans", caption: "The plan follows the classification." },
  E("ORS with zinc is the treatment for most diarrhoea.",
    "ORS replaces water and salts; its glucose helps the gut absorb sodium. Zinc (10 mg under 6 months, 20 mg from 6 months, for 10–14 days) shortens the illness and prevents future episodes.",
    "Teach the mother to mix one sachet in the right amount of clean water, give small sips often by cup and spoon, and make fresh ORS every 24 hours."),
  E("Continue breastfeeding and feeding during diarrhoea.",
    "Starving the child worsens malnutrition and slows gut recovery. Avoid sugary drinks and soft drinks, which can worsen diarrhoea."),
  E("Blood in the stool is dysentery and needs an antibiotic (ciprofloxacin).",
    "Shigella is the usual cause. Diarrhoea lasting 14 days or more is **persistent diarrhoea**: check for malnutrition and HIV, and give feeding advice."),
  E("Antidiarrhoeal drugs and antiemetics are not recommended for children.",
    "They do not prevent dehydration and can be dangerous. Antibiotics are only for dysentery and suspected cholera."),
  { type: "figure", name: "maintenanceFluids", caption: "Daily maintenance fluid for a child who cannot drink (Holliday–Segar formula)." },
  { type: "qa", items: [
    ["What is Plan B ORS volume?", "**75 ml/kg over 4 hours**."],
    ["What is the zinc dose for a child over 6 months?", "**20 mg daily for 10–14 days**."],
    ["What is the treatment for bloody diarrhoea?", "An antibiotic (**ciprofloxacin**), plus fluids."],
    ["What is the daily maintenance fluid for a 15 kg child?", "1,000 + (5 × 50) = **1,250 ml/day**."],
  ] },
]);

export const CH_MALNUTRITION_LESSON = L("malnutrition", "Malnutrition in children, explained",
  "MUAC, SAM and MAM, kwashiorkor and marasmus, the 10 steps of inpatient care, F-75, F-100 and RUTF, and community management (CMAM). Drawn diagrams and exam questions.", 14, [
  { type: "figure", name: "muacTape", caption: "MUAC is a quick screening tool for children aged 6–59 months." },
  E("Severe acute malnutrition (SAM) is MUAC below 11.5 cm, weight-for-height below –3 Z-scores, or bilateral pitting oedema.",
    "**Moderate** acute malnutrition is MUAC 11.5–12.4 cm or weight-for-height –3 to –2 Z. Oedema of both feet alone makes it SAM."),
  { type: "figure", name: "kwashMarasmus", caption: "Two classic faces of severe malnutrition. Some children have features of both (marasmic kwashiorkor)." },
  E("Children with SAM and good appetite and no complications are treated at home with RUTF (CMAM).",
    "Ready-to-use therapeutic food is a peanut-based paste that needs no cooking or water. The child attends weekly for weight, MUAC, RUTF and amoxicillin.",
    "Do an appetite test in the clinic: the child must eat the RUTF test portion."),
  E("Children with SAM plus complications (poor appetite, danger signs, severe oedema, infection) need inpatient care.",
    "WHO's **10 steps**: treat or prevent **hypoglycaemia**, **hypothermia**, **dehydration**, correct **electrolytes**, treat **infection**, correct **micronutrients**, start **cautious feeding**, achieve **catch-up growth**, give **sensory stimulation** and **prepare for follow-up**."),
  E("Start feeding with F-75 (stabilisation), then move to F-100 or RUTF (rehabilitation).",
    "F-75 is low in protein and sodium so the weak heart, liver and kidneys are not overloaded. Feed every 2–3 hours day and night. Iron is added only in rehabilitation.",
    "Weigh daily, keep the child warm, give feeds by cup, watch for fast breathing and pulse (signs of heart failure from overfeeding)."),
  E("Be very careful with IV fluids and use ReSoMal for dehydration in SAM.",
    "Malnourished children easily go into heart failure. ReSoMal is a lower-sodium, higher-potassium rehydration solution for SAM; IV fluids are only for shock."),
  E("Prevent malnutrition with exclusive breastfeeding, good complementary feeding, immunisation, deworming, vitamin A and growth monitoring.",
    "Teach families to enrich pap with groundnut paste, crayfish, egg or beans, and to feed frequently."),
  { type: "qa", items: [
    ["What MUAC indicates SAM?", "Below **11.5 cm**."],
    ["Which feature alone classifies a child as SAM?", "**Bilateral pitting oedema**."],
    ["Which formula is used in the stabilisation phase?", "**F-75**."],
    ["Name four of the WHO 10 steps.", "Hypoglycaemia, hypothermia, dehydration, electrolytes (also infection, micronutrients, feeding, catch-up, stimulation, follow-up)."],
  ] },
]);

export const CH_COMMON_LESSON = L("common-illnesses", "Common childhood illnesses: malaria, measles, sickle cell and febrile convulsions",
  "Malaria in children, measles and vitamin A, sickle cell disease and its crises, febrile convulsions, and the immunisation schedule. Drawn diagrams and exam questions.", 15, [
  E("Children under 5 are at greatest risk of severe malaria.",
    "Signs of severe malaria: convulsions, coma, not able to drink, repeated vomiting, severe anaemia, breathing difficulty, dark urine, low blood sugar.",
    "Give IV or IM artesunate (then a full ACT course), treat low glucose, give paracetamol, sponge for fever, and refer. Insecticide-treated nets every night prevent malaria."),
  E("Measles starts with fever, cough, runny nose and red eyes, then a rash spreading from behind the ears downwards; Koplik spots appear inside the cheeks.",
    "Complications include pneumonia, diarrhoea, mouth ulcers, blindness and encephalitis, especially in malnourished children.",
    "Give **vitamin A** on two consecutive days (a third dose after 2–4 weeks if eye signs), isolate, keep eyes clean with tetracycline ointment, and continue feeding."),
  { type: "figure", name: "sickleCrises", caption: "Sickle cell disease (HbSS) is common in Nigeria. Know the crises and how to prevent them." },
  E("Children with sickle cell disease need lifelong preventive care.",
    "Daily folic acid, malaria prophylaxis, penicillin prophylaxis and pneumococcal vaccines (the spleen stops working early), good fluids, warmth, and regular clinic review; hydroxyurea reduces crises.",
    "In a painful crisis: give analgesia promptly (including opioids), fluids, warmth and oxygen if SpO₂ is low; never wait for pain to become severe."),
  E("Febrile convulsions occur in children aged 6 months to 5 years with a rising temperature.",
    "Simple febrile convulsions are brief (under 15 minutes), generalised and do not recur within 24 hours. They do not cause brain damage, but meningitis must be excluded.",
    "During a fit: place on the side, protect from injury, nothing in the mouth, time it; give buccal midazolam or rectal diazepam if over 5 minutes. Treat the fever and its cause."),
  { type: "figure", name: "immunTimeline", caption: "Check the immunisation card at every visit and catch up missed doses." },
  { type: "qa", items: [
    ["What is the treatment of severe malaria in a child?", "**IV or IM artesunate**, then a full ACT course."],
    ["Which vitamin is given to children with measles?", "**Vitamin A**."],
    ["Name three types of sickle cell crisis.", "**Vaso-occlusive, splenic sequestration, aplastic** (also acute chest syndrome)."],
    ["At what age do febrile convulsions occur?", "**6 months to 5 years**."],
  ] },
]);

export const GEN_CHILD_HEALTH_MODULE = {
  id: "gen-child-health",
  title: "Child Health (GNS 312/321) Explained",
  icon: "🧒",
  featured: true,
  description: "Child health explained point by point with drawn diagrams: growth and milestones, IMCI, pneumonia and breathing problems, diarrhoea and dehydration plans, malnutrition and RUTF, and malaria, measles, sickle cell and febrile convulsions.",
  lessons: [CH_GROWTH_LESSON, CH_IMCI_LESSON, CH_RESP_LESSON, CH_DIARRHOEA_LESSON, CH_MALNUTRITION_LESSON, CH_COMMON_LESSON],
};
