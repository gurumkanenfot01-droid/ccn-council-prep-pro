// Pharmacology (GNS 125, 214, 223): illustrated lessons explained point by
// point. Figures are drawn in src/data/phFigures.jsx (painLadder reused).

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "gen-ph-" + id, title, summary, minutes, blocks });

export const PH_BASICS_LESSON = L("basics", "How drugs work: pharmacokinetics and pharmacodynamics",
  "Drug names and sources, ADME, first-pass effect, half-life, therapeutic index, agonists and antagonists, side effects, allergy, and drugs in pregnancy, children and older people. Drawn diagrams and exam questions.", 15, [
  E("Every drug has a chemical name, a generic (approved) name and one or more brand names.",
    "Paracetamol is the generic name; Panadol and Emzor Paracetamol are brands. Always prescribe and check drugs by the **generic** name to avoid confusion and double dosing."),
  E("Pharmacokinetics is what the body does to the drug; pharmacodynamics is what the drug does to the body.",
    "Kinetics covers absorption, distribution, metabolism and excretion (ADME). Dynamics covers how the drug acts on receptors and its effects."),
  { type: "figure", name: "adme", caption: "A drug's journey through the body." },
  E("First-pass metabolism means some of an oral drug is broken down by the liver before it reaches the circulation.",
    "This is why some drugs are given sublingually (GTN), by injection or rectally instead, and why oral doses can be much higher than IV doses (e.g. morphine)."),
  { type: "figure", name: "halfLife", caption: "Half-life guides how often a drug is given." },
  E("Half-life is the time for the blood level of a drug to fall by half.",
    "A short half-life needs frequent doses; a long half-life allows once-daily dosing. It takes about 4–5 half-lives to reach a steady level, which is why some drugs are started with a **loading dose**."),
  { type: "figure", name: "therapeuticWindow", caption: "The narrower the window, the closer the effective dose is to the toxic dose." },
  E("An agonist activates a receptor; an antagonist blocks it.",
    "Salbutamol is a beta-2 **agonist** (opens airways). Propranolol is a beta **antagonist** (blocker). Naloxone is an opioid antagonist that reverses morphine."),
  E("A side effect is a known unwanted effect at normal doses; an allergic reaction is an immune response that can be life-threatening.",
    "Nausea from metronidazole is a side effect. A rash, wheeze or swelling after penicillin is an allergy; **anaphylaxis** needs IM adrenaline at once.",
    "Ask about allergies before every new drug, record them clearly, and use a red allergy band where available."),
  E("Special care is needed in pregnancy, breastfeeding, children, older people and those with kidney or liver disease.",
    "**Teratogens** (e.g. valproate, warfarin, ACE inhibitors, tetracyclines, isotretinoin) harm the fetus. Children need weight-based doses. Older people clear drugs more slowly and are prone to falls, confusion and interactions from many drugs (polypharmacy)."),
  { type: "qa", items: [
    ["What does ADME stand for?", "**Absorption, Distribution, Metabolism, Excretion**."],
    ["What is first-pass metabolism?", "Breakdown of an oral drug by the **liver** before it reaches the circulation."],
    ["How many half-lives to reach steady state?", "About **4–5**."],
    ["Is naloxone an agonist or antagonist?", "An **antagonist** (opioid)."],
  ] },
]);

export const PH_CALC_LESSON = L("calculations", "Drug calculations made simple",
  "Unit conversions, tablets and liquids, injections, weight-based doses, drip rates, infusion pumps and percentage solutions, with worked examples. Drawn diagram and exam questions.", 14, [
  { type: "p", text: "Most medication errors are calculation errors. Use the same method every time, write the working, check that the answer makes sense, and get a second check for high-risk drugs (insulin, heparin, potassium, opioids, children's doses)." },
  { type: "figure", name: "calcFormulas", caption: "Learn these five and you can do almost every exam calculation." },
  E("Always convert to the same units before calculating.",
    "Change grams to milligrams, or milligrams to micrograms, so both numbers match. Example: 0.5 g = 500 mg."),
  E("Tablets and liquids: (what you want ÷ what you have) × volume.",
    "Want 75 mg, tablets are 25 mg → 75 ÷ 25 = **3 tablets**. Want 125 mg, syrup is 250 mg in 5 ml → 125 ÷ 250 × 5 = **2.5 ml**.",
    "If the answer is a strange number (e.g. 9 tablets or 0.1 of a tablet), stop and recheck."),
  E("Injections use the same formula.",
    "Gentamicin 80 mg wanted, ampoule is 40 mg/ml → 80 ÷ 40 × 1 = **2 ml**. Heparin 5,000 units wanted, vial is 25,000 units in 5 ml → 5,000 ÷ 25,000 × 5 = **1 ml**."),
  E("Weight-based doses: mg/kg × weight.",
    "Amoxicillin 40 mg/kg/day in 2 doses for a 10 kg child = 400 mg/day = **200 mg per dose**. Always check the maximum adult dose is not exceeded."),
  E("Drip rate = volume × drop factor ÷ time in minutes.",
    "Standard giving sets are 20 drops/ml (macro); paediatric/burette sets are 60 drops/ml; blood sets 15 drops/ml. Example: 500 ml over 4 h with a 20-drop set → 500 × 20 ÷ 240 ≈ **42 drops/min**."),
  E("Percentage solutions show grams per 100 ml.",
    "5% dextrose = 5 g in 100 ml (50 g per litre). 0.9% saline = 0.9 g sodium chloride in 100 ml. 1:1000 adrenaline = 1 g in 1,000 ml = 1 mg in 1 ml."),
  { type: "qa", items: [
    ["Want 1 g, tablets are 500 mg. How many tablets?", "**2 tablets**."],
    ["Want 300 mg, syrup is 150 mg in 5 ml. How much?", "**10 ml**."],
    ["1 litre over 6 hours with a 20-drop set: drops per minute?", "1,000 × 20 ÷ 360 ≈ **56 drops/min**."],
    ["How many mg of adrenaline are in 1 ml of 1:1000?", "**1 mg**."],
  ] },
]);

export const PH_ADMIN_LESSON = L("administration", "Routes and safe administration of drugs",
  "The rights of administration, routes and their speed, oral, injection and IV safety, controlled drugs, storage, documentation and medication errors. Drawn diagrams and exam questions.", 13, [
  { type: "figure", name: "nineRights", caption: "Check the rights before every drug, every time." },
  E("Identify the patient with at least two identifiers (name and date of birth or hospital number) before giving any drug.",
    "Never rely on the bed number or the patient answering \"yes\" to their name. Check allergies at the same time."),
  { type: "figure", name: "routesOnset", caption: "The faster the route, the quicker both the effect and any harm." },
  E("Oral drugs are the safest and most common route; check the patient can swallow and sits upright.",
    "Do not crush enteric-coated or modified-release (SR, MR, XL) tablets: crushing releases the whole dose at once or destroys the coating.",
    "Stay with the patient until the drug is swallowed; never leave drugs at the bedside."),
  E("IM injections go into large muscles: ventrogluteal or deltoid in adults, the anterolateral thigh in infants.",
    "Avoid the dorsogluteal site because of the sciatic nerve. Use the right needle length; aspirate only for specific drugs per policy; rotate sites."),
  E("IV drugs act at once, so errors cause immediate harm.",
    "Check compatibility and dilution, give at the right rate (some drugs must be given slowly), check the cannula is working, and watch the patient. **Potassium chloride is never given as an IV push.**",
    "Inspect the cannula site each shift for phlebitis (redness, pain, swelling) and remove cannulas that are not needed."),
  E("Controlled drugs (e.g. morphine, pethidine) are stored in a locked cupboard and recorded in the controlled drug register.",
    "Two qualified staff check, give and sign. Stock is counted at handover. Any discrepancy is reported immediately."),
  E("Store drugs correctly: vaccines and insulin at 2–8 °C, others at room temperature away from light and moisture.",
    "Check expiry dates; keep drugs in their original labelled containers; keep oral and injectable drugs apart."),
  E("If a medication error occurs, check the patient first, then inform the nurse in charge and doctor, document honestly and complete an incident report.",
    "Open reporting allows harm to be reduced and the system to be improved. Hiding an error is misconduct."),
  { type: "qa", items: [
    ["How many identifiers should be checked before giving a drug?", "At least **two**."],
    ["Why must modified-release tablets not be crushed?", "The **whole dose** may be released at once."],
    ["What is the preferred IM site for infants?", "The **anterolateral thigh** (vastus lateralis)."],
    ["How many staff check a controlled drug?", "**Two**."],
  ] },
]);

export const PH_ANTIMICROBIALS_LESSON = L("antimicrobials", "Antibiotics, antimalarials and antimicrobial resistance",
  "The main antibiotic groups and their cautions, antimalarials, antifungals and antivirals, giving antibiotics safely, and antimicrobial stewardship. Drawn diagram and exam questions.", 13, [
  E("Antibiotics treat bacterial infections; they do not work against viruses such as colds and flu.",
    "Bactericidal antibiotics kill bacteria (penicillins); bacteriostatic ones stop them multiplying (tetracyclines). Broad-spectrum drugs cover many organisms but disturb normal flora more."),
  { type: "figure", name: "antibioticClasses", caption: "Know one example and one caution for each group." },
  E("Take cultures before starting antibiotics where possible, but never delay antibiotics in sepsis.",
    "In sepsis, IV antibiotics should be given within 1 hour.",
    "Give doses on time to keep blood levels steady; complete the course as prescribed; watch for allergy, especially with the first dose."),
  E("Antimalarials: artemisinin-based combinations (ACTs) treat uncomplicated malaria; artesunate treats severe malaria.",
    "Artemether-lumefantrine is taken with fatty food or milk for better absorption. SP is used for prevention in pregnancy (IPTp). Chloroquine is no longer used for falciparum malaria because of resistance."),
  E("Antifungals and antivirals treat fungal and viral infections.",
    "**Antifungals:** nystatin (oral thrush), fluconazole, clotrimazole. **Antivirals:** aciclovir (herpes, chickenpox), antiretrovirals for HIV (e.g. tenofovir, lamivudine, dolutegravir)."),
  E("Antimicrobial resistance is driven by misuse of antibiotics.",
    "Buying antibiotics without prescription, stopping early, using them for viral illness and using them in animal feed all help bacteria become resistant, leaving infections that cannot be treated.",
    "Practise **stewardship**: right drug, dose, route and duration only when needed; review antibiotics at 48–72 hours; teach patients not to share or keep leftovers."),
  { type: "qa", items: [
    ["Do antibiotics treat the common cold?", "**No**; colds are viral."],
    ["Which antibiotic must not be taken with alcohol?", "**Metronidazole**."],
    ["Which antibiotic group can cause deafness and kidney damage?", "**Aminoglycosides** (gentamicin)."],
    ["How should artemether-lumefantrine be taken?", "With **fatty food or milk**."],
  ] },
]);

export const PH_ANALGESIA_LESSON = L("analgesia", "Analgesics and pain management",
  "Assessing pain, paracetamol, NSAIDs, opioids and adjuvants, the WHO ladder, opioid safety and naloxone. Drawn diagrams and exam questions.", 11, [
  E("Pain is what the patient says it is; assess it with a pain scale and reassess after treatment.",
    "Use a 0–10 numerical scale for adults, faces scales for children, and behaviour scales for those who cannot speak. Ask about site, type, onset, what makes it better or worse.",
    "Reassess 30–60 minutes after analgesia and record the score."),
  { type: "figure", name: "analgesicCompare", caption: "Different drugs for different types and levels of pain." },
  E("Paracetamol is safe at normal doses but dangerous in overdose.",
    "Adult maximum is 4 g a day (lower in low body weight and liver disease). Many cold remedies also contain paracetamol, so check for double dosing."),
  E("Opioids are the most powerful analgesics but can stop breathing.",
    "Monitor respiratory rate and sedation. A respiratory rate below 8–10 per minute or a very drowsy patient needs urgent review and naloxone. Give a laxative with regular opioids.",
    "Keep naloxone available wherever opioids are given."),
  { type: "figure", name: "painLadder", caption: "Step up the ladder as pain increases; step down as it settles." },
  { type: "qa", items: [
    ["What is the maximum daily dose of paracetamol for an adult?", "**4 g**."],
    ["Which group of analgesics can cause stomach ulcers?", "**NSAIDs**."],
    ["What is the antidote for opioid overdose?", "**Naloxone**."],
    ["Name an adjuvant for nerve pain.", "**Amitriptyline** or gabapentin."],
  ] },
]);

export const PH_SYSTEMS_LESSON = L("system-drugs", "Drugs for the heart, lungs, gut and hormones",
  "Cardiovascular drugs, respiratory drugs, gastrointestinal drugs, diabetes and thyroid drugs, steroids and their nursing checks. Drawn diagram and exam questions.", 15, [
  { type: "figure", name: "cvsDrugs", caption: "Check pulse, BP and potassium before many heart drugs." },
  E("Respiratory drugs include relievers, preventers and others.",
    "**Relievers:** salbutamol (beta-2 agonist), ipratropium. **Preventers:** inhaled steroids (beclometasone, budesonide). Aminophylline/theophylline has a narrow therapeutic window. Oral prednisolone treats acute attacks."),
  E("Gastrointestinal drugs treat acid, nausea, constipation and diarrhoea.",
    "**Antacids** and **PPIs** (omeprazole) reduce acid. **Antiemetics:** metoclopramide, ondansetron, promethazine. **Laxatives:** lactulose, senna, bisacodyl. **ORS and zinc** for diarrhoea in children (antidiarrhoeals are avoided)."),
  E("Diabetes drugs include metformin, sulphonylureas and insulin.",
    "Metformin rarely causes hypoglycaemia; sulphonylureas (glibenclamide, gliclazide) and insulin can. Check blood glucose before insulin and make sure the patient will eat."),
  E("Thyroid drugs replace or block thyroid hormone.",
    "**Levothyroxine** for hypothyroidism: take on an empty stomach in the morning. **Carbimazole** for hyperthyroidism: report sore throat or fever (agranulocytosis)."),
  E("Corticosteroids (prednisolone, hydrocortisone, dexamethasone) reduce inflammation and suppress immunity.",
    "Long-term side effects: high glucose, weight gain, thin skin, osteoporosis, stomach ulcers, infection, mood change and adrenal suppression.",
    "Give in the morning with food; never stop long-term steroids suddenly; patients should carry a steroid card."),
  { type: "qa", items: [
    ["Which pulse rate means digoxin should be withheld?", "Below **60** per minute."],
    ["Which electrolyte falls with furosemide?", "**Potassium**."],
    ["When should levothyroxine be taken?", "On an **empty stomach in the morning**."],
    ["Why must long-term steroids not be stopped suddenly?", "**Adrenal suppression** can cause adrenal crisis."],
  ] },
]);

export const PH_EMERGENCY_LESSON = L("emergency-antidotes", "Emergency drugs and antidotes",
  "Adrenaline in anaphylaxis and cardiac arrest, atropine, IV glucose, emergency drugs in obstetrics, and the common poisons and their antidotes. Drawn diagram and exam questions.", 10, [
  E("Adrenaline is the first drug in anaphylaxis: 0.5 mg IM (0.5 ml of 1:1000) in adults, into the anterolateral thigh, repeated after 5 minutes if needed.",
    "Children: 6 months–6 years 0.15 mg, 6–12 years 0.3 mg. In cardiac arrest, adrenaline 1 mg IV (1:10,000) is given every 3–5 minutes during CPR.",
    "Know where the emergency trolley is and check it every day."),
  E("Atropine increases heart rate and dries secretions.",
    "It is used for symptomatic bradycardia and organophosphate poisoning (large repeated doses until secretions dry)."),
  E("Emergency obstetric drugs include oxytocin, misoprostol, tranexamic acid and magnesium sulphate.",
    "Oxytocin 10 IU IM after birth prevents PPH; tranexamic acid 1 g IV within 3 hours treats PPH; magnesium sulphate prevents and treats eclamptic fits; its antidote is calcium gluconate."),
  { type: "figure", name: "antidotes", caption: "Learn these pairs: they are favourite exam questions." },
  E("In any poisoning, treat the patient first (ABC), then the poison.",
    "Find out what, how much and when. Activated charcoal helps only within about 1 hour for some poisons and is not used for kerosene, acids or alkalis. Do **not** make the patient vomit.",
    "Keep the container or tablets to show the doctor; call the poison information centre if available."),
  { type: "qa", items: [
    ["What is the adult IM dose of adrenaline in anaphylaxis?", "**0.5 mg** (0.5 ml of 1:1000)."],
    ["What is the antidote for paracetamol overdose?", "**N-acetylcysteine**."],
    ["What is the antidote for heparin?", "**Protamine sulphate**."],
    ["Should you induce vomiting after kerosene ingestion?", "**No**: risk of aspiration pneumonitis."],
  ] },
]);

export const GEN_PHARMACOLOGY_MODULE = {
  id: "gen-pharmacology",
  title: "Pharmacology (GNS 125–223) Explained",
  icon: "💊",
  featured: true,
  description: "Pharmacology explained point by point with drawn diagrams: how drugs work, drug calculations, safe administration, antibiotics and antimalarials, pain relief, drugs for the heart, lungs, gut and hormones, and emergency drugs and antidotes.",
  lessons: [PH_BASICS_LESSON, PH_CALC_LESSON, PH_ADMIN_LESSON, PH_ANTIMICROBIALS_LESSON, PH_ANALGESIA_LESSON, PH_SYSTEMS_LESSON, PH_EMERGENCY_LESSON],
};
