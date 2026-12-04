// Food, nutrients and malnutrition, explained line by line from the course notes (CCN 417 Nutrition).
export const NUTRITION_LESSON = {
  id: "nutrition-food-explained",
  title: "Food, nutrients and malnutrition explained",
  summary: "Nutrition and malnutrition, the six classes of nutrients, classification of food by function, a balanced diet and nutrition in the critically ill.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Each line from your nutrition notes is followed by **what it means in simple words** and, where it matters, **what the nurse does**, with local food examples." },
    { type: "key", items: [["Carbohydrate", "4 kcal/g"], ["Protein", "4 kcal/g"], ["Fat", "9 kcal/g"], ["Balance", "carbs 45–65% · fat 20–35% · protein 10–35%"], ["Fat-soluble vitamins", "A, D, E, K"]] },

    { type: "h", text: "1 · Nutrition and malnutrition" },
    { type: "explain", line: "Nutrition is the study of how food affects the body's health and growth, and the process of obtaining and using the nutrients the body needs.", simple: "Nutrition covers the whole journey: **eating** the food, **digesting** it, **absorbing** it and **using** it to grow, repair and get energy." },
    { type: "explain", line: "Malnutrition occurs when the body does not get the right amount of nutrients: a deficiency, excess or imbalance.", simple: "Malnutrition does **not** only mean being thin. An obese person can be malnourished too: too many calories but too few vitamins." },
    { type: "explain", line: "Three main types: undernutrition, micronutrient-related malnutrition and overnutrition.", simple: "• **Undernutrition** – too little food or nutrients.\n• **Micronutrient malnutrition** – too little (or too much) of a vitamin or mineral, e.g. iron-deficiency anaemia, vitamin A deficiency (night blindness), iodine deficiency (goitre).\n• **Overnutrition** – too much food, leading to overweight, obesity, diabetes and hypertension." },
    { type: "table", head: ["Form of undernutrition", "Measure", "What it shows"], rows: [
      ["Wasting", "Low weight-for-height", "Recent, severe weight loss (acute)"],
      ["Stunting", "Low height-for-age", "Long-term (chronic) undernutrition"],
      ["Underweight", "Low weight-for-age", "Either or both of the above"],
    ] },
    { type: "explain", line: "Causes: not eating enough, poor access to nutritious food, inadequate breastfeeding, and illnesses that prevent absorption.", simple: "In the ICU the commonest causes are **illness itself** (stress raises the body's needs), being nil by mouth, vomiting or diarrhoea, and poor absorption (e.g. pancreatitis, gut surgery)." },
    { type: "explain", line: "Signs: weight loss, poor appetite, tiredness, poor concentration, always feeling cold, depression, loss of muscle and fat, frequent illness and slow healing.", simple: "The most important ICU signs are **muscle wasting**, **pressure ulcers and wounds that will not heal**, and **frequent infections**, because the immune system needs protein to work.", nurse: "Weigh the patient, measure mid-upper arm circumference (MUAC), check albumin and do a nutrition screen (e.g. MUST or NUTRIC score) on admission." },

    { type: "h", text: "2 · The six classes of nutrients" },
    { type: "explain", line: "Nutrients are substances in food that the body uses to grow, reproduce and survive.", simple: "**Macronutrients** are needed in large amounts and give energy: carbohydrates, proteins, fats. **Micronutrients** are needed in small amounts and support body functions: vitamins and minerals. **Water** is needed in large amounts but gives no energy." },
    { type: "table", head: ["Nutrient", "Main job", "Sources"], rows: [
      ["Carbohydrates", "Main source of energy", "Rice, yam, garri, bread, potatoes, fruits"],
      ["Proteins", "Build and repair tissues; make enzymes, hormones, antibodies", "Meat, fish, eggs, beans, milk, groundnuts"],
      ["Fats (lipids)", "Stored energy; protect organs; absorb vitamins A, D, E, K", "Palm oil, groundnut oil, butter, avocado, fish"],
      ["Vitamins", "Metabolism, immunity, vision, clotting", "Fruits, vegetables, liver, eggs"],
      ["Minerals", "Bones (calcium), oxygen transport (iron), fluid balance (potassium), immunity (zinc)", "Milk, leafy vegetables, meat, beans"],
      ["Water", "Hydration, temperature control, digestion, removing waste", "Drinks, fruits, soups"],
    ] },
    { type: "explain", line: "Simple carbohydrates are digested quickly and cause sugar spikes; complex carbohydrates are digested slowly.", simple: "**Simple:** sugar, sweets, soft drinks: quick energy, then a crash. **Complex:** whole grains, beans, vegetables: slow, steady energy and fibre. Complex carbs are better, especially for diabetics." },
    { type: "explain", line: "Proteins are made of amino acids, essential and non-essential.", simple: "**Essential** amino acids must come from food because the body cannot make them. Animal proteins and a mix such as rice and beans together supply all of them." },
    { type: "explain", line: "Fats: unsaturated (healthy), saturated (limit), trans fats (avoid).", simple: "Unsaturated fats are liquid at room temperature (vegetable oils, fish oil). Saturated fats are solid (butter, animal fat). Trans fats are in many fried, processed snacks and raise heart disease risk." },
    { type: "tip", text: "**Vitamins:** fat-soluble **A, D, E, K** are stored in the body, so too much can be toxic. Water-soluble **B-complex and C** are not stored and must be taken daily." },

    { type: "h", text: "3 · Classification of food by function" },
    { type: "figure", name: "foodFunctions", caption: "A balanced meal has something from each of the three groups." },
    { type: "explain", line: "Energy-giving foods, body-building foods, and protective/regulatory foods.", simple: "Example of a balanced Nigerian plate: **rice** (energy) + **fish or beans** (body-building) + **vegetable soup and an orange** (protective) + **water**." },

    { type: "h", text: "4 · A balanced diet" },
    { type: "explain", line: "Principles: variety, moderation, balance, and limiting added sugar, salt and unhealthy fats.", simple: "• **Variety** – eat from all the food groups.\n• **Moderation** – the right portion sizes.\n• **Balance** – carbs 45–65%, fat 20–35%, protein 10–35% of calories.\n• **Limit** – sugar, salt and processed foods." },
    { type: "explain", line: "Needs vary with age, sex, pregnancy, activity level and health conditions.", simple: "Pregnant women need more iron and folic acid; athletes need more calories and protein; diabetics need controlled carbohydrates; hypertensives need less salt; renal patients need controlled protein, potassium and fluid." },

    { type: "h", text: "5 · Nutrition in the critically ill" },
    { type: "explain", line: "Critical illness raises energy and protein needs (hypermetabolism) and breaks down muscle (catabolism).", simple: "A septic, burnt or injured patient burns their own muscle for energy. Without feeding they lose muscle quickly, heal slowly, wean from the ventilator late and get more infections." },
    { type: "table", head: ["Route", "When", "Nursing points"], rows: [
      ["Oral", "Awake, can swallow safely", "Swallow assessment; help with feeding; record intake"],
      ["Enteral (NG/OG, PEG)", "Gut works but cannot eat (e.g. ventilated)", "Start within 24–48 h; confirm tube position; head up 30–45°; check gastric residual as per protocol"],
      ["Parenteral (TPN)", "Gut not working or not usable", "Central line, strict asepsis; check glucose and electrolytes; risk of line sepsis"],
    ] },
    { type: "tip", text: "**\"If the gut works, use it.\"** Enteral feeding keeps the gut lining healthy, stops germs crossing into the blood and is cheaper and safer than TPN." },
    { type: "warn", text: "**Refeeding syndrome:** feeding a starved patient too fast causes a dangerous fall in phosphate, potassium and magnesium (heart failure, arrhythmias). Start slowly and check electrolytes daily." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define nutrition and malnutrition.", "Nutrition: the study of how food affects health and growth, and the process of obtaining and using nutrients. Malnutrition: a condition in which the body gets a deficiency, excess or imbalance of nutrients."],
      ["List the three types of malnutrition and the forms of undernutrition.", "Undernutrition, micronutrient-related malnutrition and overnutrition. Undernutrition shows as wasting (low weight-for-height), stunting (low height-for-age) and underweight (low weight-for-age)."],
      ["Name the six classes of nutrients and state one function of each.", "Carbohydrates (energy), proteins (growth and repair), fats (stored energy, vitamin absorption), vitamins (metabolism, immunity), minerals (bones, oxygen transport, fluid balance), water (hydration, temperature control)."],
      ["Classify food by function, with examples.", "Energy-giving (rice, yam, oil), body-building (meat, fish, beans, eggs) and protective/regulatory (fruits and vegetables)."],
      ["Differentiate fat-soluble from water-soluble vitamins.", "Fat-soluble (A, D, E, K) are absorbed with fat and stored in the body; excess can be toxic. Water-soluble (B-complex, C) are not stored and must be replaced regularly."],
      ["Why is enteral feeding preferred to parenteral nutrition in the ICU?", "It maintains the gut lining and immunity, reduces infection (no central line), is more physiological and cheaper."],
      ["What is refeeding syndrome and how is it prevented?", "A dangerous shift of electrolytes (low phosphate, potassium, magnesium) when a starved patient is fed too quickly; prevent by starting feeds slowly, monitoring and replacing electrolytes."],
    ] },
  ],
};
