// Nutrition & Dietetics (GNS 112, 227): illustrated lessons explained point by
// point. Figures are drawn in src/data/nuFigures.jsx.

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "gen-nu-" + id, title, summary, minutes, blocks });

export const NU_NUTRIENTS_LESSON = L("nutrients", "Nutrients, food groups and a balanced diet",
  "The six classes of nutrients, energy per gram, food groups with Nigerian examples, a balanced diet, fibre and water. Drawn diagrams and exam questions.", 12, [
  E("There are six classes of nutrients: carbohydrates, proteins, fats, vitamins, minerals and water.",
    "**Macronutrients** (carbohydrate, protein, fat) are needed in large amounts and give energy. **Micronutrients** (vitamins and minerals) are needed in small amounts but are essential for health. Water is needed every day."),
  { type: "figure", name: "energyPerGram", caption: "Fat gives more than twice as much energy per gram as carbohydrate or protein." },
  E("Carbohydrates are the main source of energy and should provide about half of daily energy.",
    "Complex carbohydrates (whole grains, beans, yam, unripe plantain) release energy slowly; refined sugars give quick energy but little else. **Dietary fibre** prevents constipation and lowers cholesterol and blood sugar."),
  E("Proteins build and repair tissues and make enzymes, hormones and antibodies.",
    "Animal proteins (eggs, fish, meat, milk) contain all essential amino acids. Plant proteins can be combined, e.g. rice and beans, maize and groundnut, to give complete protein."),
  E("Fats provide concentrated energy, carry fat-soluble vitamins (A, D, E, K) and insulate the body.",
    "Unsaturated fats (groundnut oil, fish) are healthier than saturated and trans fats (fatty meat, repeatedly heated oil, margarine) which raise heart disease risk."),
  { type: "figure", name: "foodGroups", caption: "A balanced plate has foods from every group." },
  E("A balanced diet provides all nutrients in the right amounts for the person's age, activity and health.",
    "Practical advice: half the plate vegetables and fruit, a quarter protein, a quarter starchy food; little sugar, salt and fried food; drink water.",
    "Ask what the patient actually eats and give advice using familiar, affordable local foods."),
  { type: "qa", items: [
    ["Name the six classes of nutrients.", "**Carbohydrates, proteins, fats, vitamins, minerals, water**."],
    ["How many kcal does 1 g of fat give?", "**9 kcal**."],
    ["Give a combination that makes complete plant protein.", "**Rice and beans** (or maize and groundnut)."],
    ["Which vitamins are fat-soluble?", "**A, D, E and K**."],
  ] },
]);

export const NU_MICRONUTRIENTS_LESSON = L("micronutrients", "Vitamins, minerals and deficiency diseases",
  "Fat- and water-soluble vitamins, their sources and deficiency diseases, key minerals, and Nigerian micronutrient programmes. Drawn diagrams and exam questions.", 13, [
  { type: "figure", name: "vitaminTable", caption: "Learn each vitamin with its main source and deficiency disease." },
  E("Vitamin A deficiency is a major cause of preventable blindness and child death.",
    "It also weakens immunity, making measles and diarrhoea more severe. Prevented by red palm oil, dark green leaves and orange fruits, and by vitamin A supplements every 6 months for children aged 6–59 months."),
  E("Water-soluble vitamins (B group and C) are not stored much, so they are needed regularly.",
    "They are lost in cooking water and by overcooking. Cook vegetables briefly in little water, and eat fresh fruit."),
  E("Folic acid before and in early pregnancy prevents neural tube defects such as spina bifida.",
    "400 micrograms daily from before conception to 12 weeks (5 mg for women at high risk, e.g. a previous affected baby, epilepsy, sickle cell disease)."),
  { type: "figure", name: "mineralTable", caption: "Iron and iodine deficiencies are especially common in Nigeria." },
  E("Iron-deficiency anaemia is the commonest nutritional deficiency worldwide.",
    "Causes: poor intake, blood loss (menstruation, hookworm), pregnancy and malaria. Haem iron from meat is absorbed best; vitamin C helps absorption of plant iron; tea and coffee reduce it.",
    "Give iron with orange juice, not tea; warn about black stools and constipation."),
  E("Iodine deficiency causes goitre and, in pregnancy, cretinism and lower IQ in the child.",
    "Nigeria's universal salt iodisation programme has greatly reduced it. Advise households to use iodised salt and store it covered, away from heat and light."),
  { type: "qa", items: [
    ["Which vitamin deficiency causes night blindness?", "**Vitamin A**."],
    ["Which vitamin deficiency causes scurvy?", "**Vitamin C**."],
    ["What are the three Ds of pellagra?", "**Dermatitis, diarrhoea, dementia**."],
    ["Which mineral deficiency causes goitre?", "**Iodine**."],
  ] },
]);

export const NU_ASSESSMENT_LESSON = L("assessment", "Nutritional assessment, BMI and malnutrition in adults",
  "Measuring weight, height and BMI, waist circumference, MUAC in adults, screening tools, signs of malnutrition and obesity. Drawn diagram and exam questions.", 10, [
  E("Nutritional assessment uses the ABCD approach: Anthropometry, Biochemistry, Clinical signs and Dietary history.",
    "**A:** weight, height, BMI, MUAC, waist. **B:** haemoglobin, albumin, glucose. **C:** wasting, oedema, pale conjunctivae, hair and skin changes. **D:** 24-hour recall, food frequency."),
  { type: "figure", name: "bmiBands", caption: "BMI is a quick guide but does not measure body fat directly." },
  E("Weigh patients accurately: same scale, light clothing, same time of day, scale checked to zero.",
    "Unplanned weight loss of more than 5–10% in 3–6 months is significant and needs action."),
  E("Malnutrition in adults is common in hospital and slows recovery.",
    "It increases infections, pressure ulcers, poor wound healing and length of stay. Screening tools such as **MUST** (Malnutrition Universal Screening Tool) score BMI, recent weight loss and acute illness.",
    "Screen on admission and weekly; help patients eat (protected mealtimes, assistance, preferred foods), record food intake, and refer to the dietitian."),
  E("Obesity increases the risk of diabetes, hypertension, heart disease, stroke, some cancers and joint problems.",
    "Abdominal (central) obesity is especially harmful. Weight loss of even 5–10% improves blood pressure and glucose."),
  { type: "qa", items: [
    ["How is BMI calculated?", "**Weight (kg) ÷ height (m)²**."],
    ["What BMI is classed as obese?", "**30 or more**."],
    ["What does the MUST tool screen for?", "**Malnutrition** risk."],
    ["What does ABCD of nutritional assessment stand for?", "**Anthropometry, Biochemistry, Clinical, Dietary**."],
  ] },
]);

export const NU_DIETS_LESSON = L("therapeutic-diets", "Therapeutic diets and feeding methods",
  "Diets for diabetes, hypertension and heart disease, kidney disease, liver disease, burns and surgery; enteral tube feeding and parenteral nutrition; refeeding syndrome. Drawn diagrams and exam questions.", 14, [
  { type: "figure", name: "therapeuticDiets", caption: "A therapeutic diet modifies a normal diet to treat or manage disease." },
  E("Patients with liver cirrhosis need adequate energy and protein, salt restriction for ascites, and small frequent meals.",
    "Protein should not be routinely restricted; a late-evening snack helps. Alcohol must be avoided."),
  E("Patients with burns, major surgery or sepsis need much more energy and protein.",
    "Healing tissue and fighting infection use a lot of protein. Early feeding (within 24–48 hours) speeds recovery.",
    "Offer high-protein snacks and supplements; record intake and weight."),
  { type: "figure", name: "enteralParenteral", caption: "Use the gut whenever it works." },
  E("Nasogastric feeding needs the tube position checked before every feed and medication.",
    "Feed with the patient sitting up at least 30–45° and keep them up for 30–60 minutes afterwards to prevent aspiration. Flush the tube with water before and after feeds and drugs."),
  { type: "figure", name: "ngCheck", caption: "Never feed if you are not sure the tube is in the stomach." },
  E("Refeeding syndrome can occur when feeding restarts in a severely malnourished patient.",
    "Phosphate, potassium and magnesium shift into cells, causing heart failure, arrhythmias, confusion and death. Start feeds slowly, give thiamine, and monitor electrolytes daily."),
  { type: "qa", items: [
    ["Which minerals are restricted in a renal diet?", "**Potassium and phosphate** (and salt)."],
    ["What pH confirms NG tube position in the stomach?", "**5.5 or less** (1–5.5)."],
    ["When is parenteral nutrition used?", "When the **gut cannot be used**."],
    ["Name the electrolyte that typically falls in refeeding syndrome.", "**Phosphate** (also potassium, magnesium)."],
  ] },
]);

export const NU_LIFESPAN_LESSON = L("lifespan", "Nutrition in pregnancy, infancy, childhood and old age",
  "Changing needs through life, nutrition in pregnancy and breastfeeding, infant and young child feeding, school-age and adolescent nutrition, and older adults. Drawn diagram and exam questions.", 11, [
  { type: "figure", name: "lifeStages", caption: "Nutrient needs change with age and life events." },
  E("A pregnant woman needs extra energy (about 300 kcal/day in later pregnancy), protein, iron, folic acid, calcium and iodine.",
    "Daily iron and folic acid, deworming after the first trimester, malaria prevention and a varied diet prevent anaemia and low birth weight. Avoid alcohol and limit very high vitamin A supplements."),
  E("Exclusive breastfeeding for 6 months, then complementary foods with continued breastfeeding to 2 years or beyond.",
    "Early complementary foods (water, pap) before 6 months increase diarrhoea and reduce breast milk intake. After 6 months, breast milk alone is not enough."),
  E("Complementary foods should be thick, varied and enriched.",
    "Enrich pap (ogi) with groundnut paste, crayfish, egg, soya or milk; add a little oil; give animal-source food daily if possible; feed actively and patiently."),
  E("School-age children and adolescents need energy and nutrients for growth and learning.",
    "School meals, deworming and iron-folate supplements for adolescent girls improve attention and growth. Limit sugary drinks and snacks."),
  E("Older adults need fewer calories but the same or more protein, calcium, vitamin D and fibre.",
    "Problems with teeth, swallowing, appetite, memory, money and loneliness can cause malnutrition.",
    "Check dentures and swallowing, offer soft nutritious foods, encourage fluids, and involve family and community support."),
  { type: "qa", items: [
    ["For how long should babies be exclusively breastfed?", "**6 months**."],
    ["Give two ways to enrich pap for a baby.", "Add **groundnut paste, crayfish**, egg, soya or milk."],
    ["Which two supplements are routine in pregnancy?", "**Iron and folic acid**."],
    ["Why are older adults at risk of malnutrition?", "Poor teeth, swallowing problems, low appetite, memory problems, poverty, loneliness."],
  ] },
]);

export const GEN_NUTRITION_MODULE = {
  id: "gen-nutrition",
  title: "Nutrition & Dietetics (GNS 112/227) Explained",
  icon: "🥗",
  featured: true,
  description: "Nutrition explained point by point with drawn diagrams: nutrients and food groups, vitamins and minerals, nutritional assessment and BMI, therapeutic diets and tube feeding, and nutrition from pregnancy to old age.",
  lessons: [NU_NUTRIENTS_LESSON, NU_MICRONUTRIENTS_LESSON, NU_ASSESSMENT_LESSON, NU_DIETS_LESSON, NU_LIFESPAN_LESSON],
};
