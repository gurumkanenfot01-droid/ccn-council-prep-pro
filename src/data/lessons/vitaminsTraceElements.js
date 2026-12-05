// Nutrition 2: nutrition, physiology and energy; adequate diet; vitamins and trace elements.
export const VITAMINS_LESSON = {
  id: "nutrition-energy-vitamins-trace-elements-explained",
  title: "Nutrition and energy, vitamins and trace elements explained",
  summary: "How nutrition, physiology and energy production link together, the adequate diet, every fat- and water-soluble vitamin, and nine trace elements with functions, sources and deficiencies.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Each part of your nutrition note is followed by **what it means in simple words**, with Nigerian food examples, ending with the two assignment questions answered." },
    { type: "key", items: [["Fat-soluble", "A, D, E, K (stored, can be toxic)"], ["Water-soluble", "B complex, C (not stored)"], ["Energy currency", "ATP, made in mitochondria"], ["Trace elements", "Fe, Zn, Cu, I, Se, Mn, F, Cr, Mo"]] },

    { type: "h", text: "1 · Nutrition, physiology and energy" },
    { type: "explain", line: "Nutrition provides macronutrients (fuel) and micronutrients (needed for enzymes in energy metabolism).", simple: "• **Carbohydrates** → glucose for immediate energy.\n• **Fats** → long-term stored energy.\n• **Proteins** → tissue repair; used for energy only when needed.\n• **Vitamins and minerals** (iron, B vitamins) → help the enzymes that release energy." },
    { type: "explain", line: "The digestive, circulatory and respiratory systems process and distribute nutrients. Cells make ATP in the mitochondria from glucose and fatty acids via pathways such as glycolysis; oxygen and nutrients are essential.", simple: "**ATP** is the body's energy \"cash\". Without oxygen (shock, hypoxia), cells make far less ATP and produce lactic acid instead." },
    { type: "explain", line: "ATP is used for muscle contraction, nerve signals, homeostasis (temperature, pH) and cell repair. Excess calories are stored as fat; too few cause energy deficits.", simple: "Good nutrition = energy, immunity and performance. Poor nutrition = obesity, malnutrition, diabetes, tiredness." },

    { type: "h", text: "2 · The adequate diet" },
    { type: "explain", line: "An adequate diet provides all essential nutrients and energy in the right amounts for age, sex, activity and health. Features: variety, nutrient density, appropriate calories, proportionality.", simple: "Components: carbohydrates (energy), proteins (growth and repair), fats (energy and fat-soluble vitamins), vitamins and minerals, and water. It prevents malnutrition, supports physical and mental health, growth, and immunity." },

    { type: "h", text: "3 · Fat-soluble vitamins (A, D, E, K)" },
    { type: "table", head: ["Vitamin", "Function", "Sources", "Deficiency"], rows: [
      ["A (retinol, β-carotene)", "Vision, immunity, skin, growth, reproduction", "Liver, fish oil, eggs, milk; carrots, sweet potato, spinach, red palm oil, orange fruits", "Night blindness, xerophthalmia (blindness), infections"],
      ["D (D3 cholecalciferol, D2 ergocalciferol)", "Calcium and phosphate balance, bones, immunity", "Sunlight, fatty fish, fortified milk, egg yolk", "Rickets (children), osteomalacia (adults)"],
      ["E (tocopherols)", "Antioxidant, immunity, skin repair", "Nuts, seeds, vegetable oils, green leafy vegetables", "Rare: nerve and muscle damage, weak immunity"],
      ["K (K1 phylloquinone, K2 menaquinone)", "Blood clotting, bone metabolism", "Green leafy vegetables, broccoli, fermented foods, meat", "Bleeding, easy bruising"],
    ] },
    { type: "tip", text: "**Memory aid: \"ADEK are fat cats\"** – stored in fat and liver, absorbed with fat, so too much can be toxic. Patients with fat malabsorption (jaundice, pancreatitis) can become deficient." },
    { type: "explain", line: "Vitamin K is essential for blood clotting.", simple: "That is why newborns get vitamin K at birth, and why vitamin K reverses warfarin.", nurse: "Patients on long courses of antibiotics or TPN can become vitamin K deficient: watch for bleeding." },

    { type: "h", text: "4 · Water-soluble vitamins (B complex, C)" },
    { type: "table", head: ["Vitamin", "Function", "Deficiency"], rows: [
      ["B1 thiamine", "Carbohydrate → energy; nerves", "Beriberi; Wernicke–Korsakoff (alcoholics)"],
      ["B2 riboflavin", "Energy; skin and eyes", "Cracks at mouth corners, sore throat, skin problems"],
      ["B3 niacin", "Metabolism, DNA repair, skin", "Pellagra: diarrhoea, dermatitis, dementia (3 Ds)"],
      ["B5 pantothenic acid", "Coenzyme A, fat metabolism", "Rare: fatigue, irritability"],
      ["B6 pyridoxine", "Haemoglobin, neurotransmitters", "Anaemia, depression, confusion (also with isoniazid)"],
      ["B7 biotin", "Fat, carbohydrate, protein metabolism", "Hair loss, skin rash"],
      ["B9 folate (folic acid)", "DNA synthesis, red cells", "Neural tube defects in pregnancy, megaloblastic anaemia"],
      ["B12 cobalamin", "Nerves, DNA", "Pernicious anaemia, nerve damage"],
      ["C ascorbic acid", "Antioxidant, collagen, wound healing, iron absorption", "Scurvy: bleeding gums, weakness, joint pain, poor healing"],
    ] },
    { type: "explain", line: "Water-soluble vitamins are not stored; excess is passed in urine; they must be eaten regularly.", simple: "Because the body cannot store them, deficiency appears quickly in starving, vomiting or alcoholic patients. Excess is usually harmless because it leaves in the urine.", nurse: "In the ICU: give **thiamine before glucose** to malnourished or alcoholic patients (prevents Wernicke's); vitamin C and zinc support wound healing; folic acid in pregnancy prevents spina bifida." },

    { type: "h", text: "5 · Trace elements" },
    { type: "explain", line: "Trace elements are essential minerals needed in very small amounts for physiological and biochemical functions, growth and health.", simple: "They are called \"trace\" because the body needs only **tiny amounts** (milligrams or micrograms a day), but lack of them causes disease." },
    { type: "table", head: ["Element", "Function", "Sources"], rows: [
      ["Iron (Fe)", "Haemoglobin, oxygen transport", "Red meat, poultry, fish, beans, lentils, spinach"],
      ["Zinc (Zn)", "Immunity, wound healing, cell division", "Meat, shellfish, seeds, nuts, whole grains"],
      ["Copper (Cu)", "Iron metabolism, energy, connective tissue", "Shellfish, nuts, seeds, organ meats"],
      ["Iodine (I)", "Thyroid hormones, metabolism", "Iodised salt, seafood, dairy, eggs"],
      ["Selenium (Se)", "Antioxidant, thyroid function", "Brazil nuts, fish, eggs, whole grains"],
      ["Manganese (Mn)", "Bone formation, metabolism, antioxidant", "Nuts, whole grains, leafy vegetables, tea"],
      ["Fluoride (F)", "Strong teeth, prevents caries", "Fluoridated water, fish, tea"],
      ["Chromium (Cr)", "Improves insulin action, glucose metabolism", "Whole grains, broccoli, nuts, meat"],
      ["Molybdenum (Mo)", "Enzymes for amino acid metabolism", "Legumes, nuts, grains, dairy"],
    ] },
    { type: "explain", line: "Importance: maintain metabolic and enzyme function, prevent deficiency diseases (anaemia from iron lack, goitre from iodine lack), support immunity. A varied diet usually provides enough; supplements under medical supervision.", simple: "Patients on long-term TPN need trace elements added to the feed, or they develop deficiencies." },

    { type: "h", text: "Assignment questions answered" },
    { type: "qa", items: [
      ["Identify the vitamins required in an adequate diet, stating their functions, food sources and deficiency effects.", "Fat-soluble: A (vision, immunity; liver, carrots, red palm oil; night blindness, xerophthalmia), D (bones/calcium; sunlight, fish, eggs; rickets, osteomalacia), E (antioxidant; nuts, oils; nerve/muscle damage), K (clotting; leafy greens; bleeding). Water-soluble: B1 (energy, nerves; grains; beriberi, Wernicke–Korsakoff), B2 (energy, skin; milk, eggs; angular cheilitis), B3 (metabolism; meat, groundnuts; pellagra), B5 (coenzyme A; rare deficiency), B6 (haemoglobin; bananas, fish; anaemia, confusion), B7 (metabolism; eggs; hair loss), B9 (DNA; greens, beans; neural tube defects, megaloblastic anaemia), B12 (nerves, DNA; meat, dairy; pernicious anaemia), C (collagen, iron absorption; citrus; scurvy)."],
      ["Give two functions each of iron, zinc, iodine, manganese and fluoride, and say why they are called trace elements.", "Iron: forms haemoglobin, oxygen transport. Zinc: immunity, wound healing (and cell division). Iodine: thyroid hormone production, regulates metabolism. Manganese: bone formation, metabolism/antioxidant enzymes. Fluoride: strengthens teeth, prevents caries. They are trace elements because they are needed in very small amounts (mg or µg per day), yet are essential."],
      ["Why should thiamine be given before glucose to a malnourished alcoholic patient?", "Glucose metabolism uses up thiamine; giving glucose first can precipitate Wernicke's encephalopathy."],
      ["What is ATP and where is it made?", "Adenosine triphosphate, the cell's energy currency, made mainly in the mitochondria from glucose and fatty acids using oxygen."],
    ] },
  ],
};
