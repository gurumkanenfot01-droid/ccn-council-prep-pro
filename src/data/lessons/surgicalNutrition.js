// Nutrition in the surgical patient, explained from the JUTH surgery lecture (Dr A. Z. Sule).
export const SURG_NUTRITION_LESSON = {
  id: "nutrition-surgical-patient-explained",
  title: "Nutrition in the surgical patient explained",
  summary: "The nutritional care process, body energy stores, starvation vs injury metabolism, effects of malnutrition, bedside assessment tests, indications and requirements for parenteral nutrition, TPN components, complications and ICU monitoring.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. Malnutrition is present in about half of surgical patients and is often missed." },
    { type: "key", items: [["Adult energy", "40 kcal/kg/day (moderate stress)"], ["Severe catabolism", "50 – 60 kcal/kg/day"], ["Protein", "1 – 1.5 g/kg/day"], ["Water", "40 ml/kg/day"], ["Weight loss danger", "> 10% in 3 months; > 20% = high mortality"]] },

    { type: "h", text: "1 · Why nutrition matters" },
    { type: "explain", line: "Nutrition provides water, electrolytes, vitamins and nutrients to maintain or correct homeostasis and to support recovery from disease, surgery, trauma or infection.", simple: "Two groups of nutrients: **energy providers** (carbohydrate, fat, some protein) and **building materials** (protein, vitamins, electrolytes, trace elements, water)." },
    { type: "steps", items: ["**Recognise** the importance of nutrition.", "**Assess:** history, diet, medications, food security, anthropometry.", "**Evaluate** nutritional status (no single test is enough).", "**Intervene:** refer at-risk patients to the dietitian; enteral or parenteral feeding before and after surgery."] },
    { type: "explain", line: "Malnutrition is severe in 5% and present to some degree in 50% of surgical patients. It is overlooked because nutrition is seen as low priority, patients are repeatedly fasted for procedures, and staff awareness is limited.", simple: "Repeated \"nil by mouth from midnight\" for tests and theatre that are then postponed can starve a patient for days.", nurse: "Avoid unnecessary fasting; if a procedure is cancelled, feed the patient; record food intake." },
    { type: "table", head: ["Syndrome", "Features"], rows: [
      ["Marasmus (protein-energy malnutrition)", "Inadequate intake: weight loss > 10%, normal albumin, \"walking skeleton\""],
      ["Kwashiorkor (adult, stress type)", "Major trauma or sepsis and not eating: low albumin, oedema hides muscle loss, clear metabolic stress"],
    ] },

    { type: "h", text: "2 · Energy stores and metabolism" },
    { type: "table", head: ["Store (73 kg man)", "Mass", "Energy available"], rows: [
      ["Fat", "15 kg", "≈ 110,000 kcal"],
      ["Protein", "12 kg", "≈ 25,000 kcal (but loss = loss of function)"],
      ["Glycogen", "0.6 kg", "≈ 2,500 kcal (less than a day)"],
    ] },
    { type: "explain", line: "In simple starvation, glycogen runs out quickly, then the body switches to burning fat and making ketones for the brain (keto-adaptation), which preserves muscle protein.", simple: "A starving but otherwise healthy person protects their muscles by living on fat." },
    { type: "explain", line: "In sepsis and trauma, keto-adaptation does not occur: muscle protein is broken down (glutamine, alanine) to make glucose, protein synthesis falls, fat breakdown accelerates and energy expenditure rises massively (burns, sepsis), driven by cytokines (TNF-α, IL-1, IL-6, IL-8).", simple: "A septic or injured patient **eats their own muscles** even if they have plenty of fat. This is why critically ill patients waste so fast." },
    { type: "list", items: [
      "Weak immunity (T cells, B cells, macrophages) and poor wound healing.",
      "Weak respiratory muscles: poor cough, chest infection, atelectasis, **difficulty weaning from the ventilator**.",
      "Fatigue (worst at 1 month), DVT, pressure sores, intestinal atrophy.",
      "Weight loss > 20%: morbidity and mortality rise steeply.",
    ] },

    { type: "h", text: "3 · Bedside nutritional assessment" },
    { type: "explain", line: "History: weight loss > 10% in 3 months, reduced exercise tolerance, alcoholism, previous gut surgery, inflammatory bowel disease, cancer, HIV, socio-economic factors, diet history.", simple: "Ask simple questions: Has your weight changed? Are your clothes looser? How much do you eat in a day?" },
    { type: "table", head: ["Test", "How", "Meaning"], rows: [
      ["Finger-thumb test", "Pinch skin over triceps and biceps", "If you can feel the dermis between finger and thumb: body fat < 30%"],
      ["Tendon-bone test", "Look and feel temporalis, deltoid, biceps, triceps, hand muscles", "Tendons palpable or shoulder bones sharp: > 30% of protein stores lost"],
      ["Grip strength", "Patient squeezes your fingers", "Weak grip = physiological impairment"],
      ["Respiratory muscle strength", "Blow a paper strip or lighted match held 10 cm away", "Cannot move paper or blow out match = severe impairment"],
      ["Plasma albumin", "Blood test", "Low in kwashiorkor-type (stress) malnutrition, with oedema"],
    ] },
    { type: "explain", line: "Signs of metabolic stress: temperature > 38 °C, WBC > 12,000 or < 3,000, pulse > 100, RR > 30, positive blood culture, a focus of infection, surgery, trauma, sepsis, active inflammatory bowel disease.", simple: "Weight loss **without** functional impairment matters less; weight loss **with** weak grip, poor cough or stress is dangerous." },

    { type: "h", text: "4 · Nutritional intervention" },
    { type: "explain", line: "Pre-operative intervention only for severely malnourished patients with physiological impairment. Post-operatively, TPN if normal intake is not established in 5–7 days (malnourished) or 7–10 days (well-nourished). Enteral feeding is preferred when the gut works.", simple: "**\"If the gut works, use it.\"**" },
    { type: "list", items: [
      "**GI failure:** prolonged ileus, high enteric fistula, inflammatory bowel disease, short gut (malabsorption).",
      "**To supplement oral intake:** severe burns, massive or prolonged infection.",
      "**Pre-operatively** in debilitated patients (e.g. oesophageal cancer, duodenal atresia).",
    ] },
    { type: "table", head: ["Requirement", "Amount (lecture)"], rows: [
      ["Energy", "Neonates 100 kcal/kg/day; adults 40 (moderate) to 50–60 kcal/kg/day (severe)"],
      ["Split", "Carbohydrate 50%, fat 30–40%, protein 10–15% (1–1.5 g/kg/day)"],
      ["Calorie values", "Carbohydrate 4, protein 4, fat 9, alcohol 7 kcal/g"],
      ["Water", "40 ml/kg/day"],
      ["Daily electrolytes", "Sodium 75 mmol, potassium 50 mmol, calcium 15 mEq, phosphate 40 mmol, magnesium 10 mEq"],
    ] },
    { type: "table", head: ["TPN component", "Products (lecture)", "Notes"], rows: [
      ["Carbohydrate", "Glucose (best); fructose, sorbitol", "Fructose needs good liver; lactic acidosis in children/shock"],
      ["Protein", "Amino acids: Vamin, Aminoplex, Synthamin", ""],
      ["Fat", "Intralipid 10% (1,100 kcal/L), 20% (2,000 kcal/L)", "Wait 6 h before cross-match or electrolyte samples; can cause liver dysfunction and bleeding"],
      ["Vitamins/minerals", "Solvito (B, C), Vitlipid (A, D, E, K), Addamel (trace elements)", ""],
    ] },
    { type: "explain", line: "Peripheral (supplementary) PN: short term (up to 2 weeks), limited by thrombophlebitis. Central (total) PN: subclavian or jugular catheter, ideally ultrasound-guided; chest X-ray to exclude pneumothorax and confirm the tip in the SVC.", simple: "Concentrated TPN damages small veins, so full TPN needs a **central line**." },

    { type: "h", text: "5 · Complications and ICU monitoring" },
    { type: "table", head: ["Group", "Complications"], rows: [
      ["Metabolic", "Fluid overload, hyperglycaemia, abnormal LFTs, vitamin deficiency, high cholesterol, low glucose, calcium, phosphate, magnesium (refeeding)"],
      ["Catheter sepsis (3–14%)", "Skin bacteria along the catheter; confirm by culture of the tip"],
      ["Line insertion", "Pneumothorax, arterial injury, air embolism, thoracic duct injury, cardiac perforation/tamponade, effusion"],
      ["Long-term", "Catheter occlusion, venous thrombosis"],
    ] },
    { type: "list", items: [
      "Input/output chart and vital signs; **weight gain > 1 kg/day = fluid retention**.",
      "U&E, urea, pH and clotting every 48 h; blood glucose daily then twice weekly; urine glucose twice daily.",
      "LFTs, calcium and FBC weekly.",
      "**Change the giving set daily**; dry dressing over the catheter entry; minimise additives (contamination).",
      "Use the TPN line for TPN only (no blood sampling or other drugs).",
    ] },
    { type: "tip", text: "**Speeding recovery (metabolic response modifiers):** minimally invasive surgery, early mobilisation, NSAIDs, epidural anaesthesia, early enteral feeding, glutamine-enriched nutrition, growth hormone in children." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Explain why surgical patients become malnourished.", "Disease and reduced intake, repeated fasting for procedures, low priority given to nutrition, and the catabolic response to surgery, trauma and sepsis that breaks down muscle protein."],
      ["Differentiate the metabolic response to starvation from that to injury/sepsis.", "In starvation, after glycogen is exhausted the body adapts to use ketones from fat, sparing protein. In injury/sepsis, keto-adaptation fails; muscle protein is broken down for gluconeogenesis, energy expenditure rises and fat oxidation increases, driven by cytokines."],
      ["List four complications of malnutrition in surgical patients.", "Immune incompetence and infection, poor wound healing, respiratory muscle weakness (pneumonia, difficult weaning), fatigue, DVT, pressure sores, intestinal atrophy, increased mortality."],
      ["Describe three bedside tests of nutritional status.", "Finger-thumb test (fat stores), tendon-bone test (protein stores), grip strength, respiratory muscle strength (blowing paper or a match 10 cm away)."],
      ["State the indications for parenteral nutrition.", "GI failure (prolonged ileus, high enteric fistula, inflammatory bowel disease, short gut), to supplement oral feeding in severe burns or prolonged infection, and pre-operatively in debilitated patients."],
      ["List the nursing/monitoring responsibilities for a patient on TPN.", "Strict input/output and daily weight; vital signs; glucose monitoring; U&E, clotting every 48 h; weekly LFT, calcium and FBC; aseptic dressing; change giving set daily; dedicated line; watch for catheter sepsis and fluid overload."],
    ] },
  ],
};
