// The endocrine pancreas and diabetes mellitus in the ICU, explained line by line
// from the JUTH medicine lectures (The endocrine pancreas; Diabetes mellitus; Diabetes mellitus ICU).
export const DIABETES_LESSON = {
  id: "endocrine-pancreas-diabetes-icu-explained",
  title: "Endocrine pancreas and diabetes mellitus in the ICU explained",
  summary: "Islet cells and their hormones, definition and types of diabetes, type 1 vs type 2, diagnosis, complications, and ICU management of DKA, HHS and the unconscious diabetic (GKI), with the lecture's objective questions.",
  minutes: 24,
  blocks: [
    { type: "p", text: "This combines the three lectures by Dr Odoh. Each line is followed by **what it means in simple words** and **what the nurse does**." },
    { type: "key", items: [["Fasting glucose (DM)", "≥ 7.0 mmol/L (126 mg/dL)"], ["Random / 2-h OGTT (DM)", "≥ 11.1 mmol/L (200 mg/dL)"], ["HbA1c (DM)", "≥ 6.5%"], ["Pre-diabetes HbA1c", "5.7 – 6.4%"], ["Hypoglycaemia", "< 4 mmol/L (< 70 mg/dL)"], ["Type 2 share", "90 – 95%"]] },

    { type: "h", text: "1 · The endocrine system and pancreas" },
    { type: "explain", line: "The endocrine system is a system of communication in which ductless glands secrete hormones that travel to distant target cells (endocrine), neighbouring cells (paracrine) or the same cell type (autocrine).", simple: "Hormones are **chemical messages** carried in the blood. Together with the nervous system they keep the body's internal environment stable (homeostasis), control energy, growth and reproduction, and help us cope with stress (fight or flight)." },
    { type: "image", src: "/learning/hormones-body.jpg", caption: "Endocrine glands and their hormones (from the lecture). The pancreas makes insulin, glucagon and somatostatin." },
    { type: "explain", line: "The pancreas develops from the foregut (ventral and dorsal buds). The exocrine part makes digestive enzymes (lipase, amylase); the endocrine part is the islets of Langerhans: 1–2 million clusters, only 1% of the organ, most numerous in the tail.", simple: "The pancreas has two jobs: **digestive juice** into the gut (exocrine) and **hormones** into the blood (endocrine)." },
    { type: "image", src: "/learning/pancreas-islets.jpg", caption: "The pancreas and an islet of Langerhans (from the lecture), with the share of each cell type." },
    { type: "table", head: ["Cell", "Share of islet", "Hormone", "Action"], rows: [
      ["β (beta)", "65–70%, centre", "Insulin", "Lowers glucose: moves it into liver, fat and muscle; stops the liver releasing glucose; builds tissue (anabolic)"],
      ["α (alpha)", "25%, periphery", "Glucagon", "Raises glucose: breaks down glycogen and makes new glucose when fasting"],
      ["δ (delta)", "10%", "Somatostatin", "Inhibits insulin, glucagon, PP, GH, ACTH and TSH"],
      ["PP (F)", "2%", "Pancreatic polypeptide", "Inhibits insulin and somatostatin; gut functions"],
    ] },
    { type: "figure", name: "glucoseBalance", caption: "Insulin and glucagon keep blood glucose in balance. Diabetes is a failure of insulin." },
    { type: "image", src: "/learning/insulin-miracle.jpg", caption: "\"The miracle of insulin\" (from the lecture): Leonard Thompson, the first person treated with insulin, before (December 1922) and after (February 1923)." },

    { type: "h", text: "2 · Definition and types" },
    { type: "explain", line: "Diabetes mellitus is a metabolic disorder characterised by chronic hyperglycaemia with abnormal carbohydrate, fat and protein metabolism, due to insulin resistance, insulin secretory defect or both.", simple: "The blood sugar stays high because the body either **makes too little insulin** or **cannot use it properly**." },
    { type: "table", head: ["Type", "Key facts"], rows: [
      ["Type 1 (5–10%)", "Autoimmune (with autoantibodies) or idiopathic; β cells destroyed; needs insulin for life"],
      ["Type 2 (90–95%)", "Insulin resistance then β-cell failure; commonest in Nigeria and worldwide"],
      ["Gestational", "Glucose intolerance first found in pregnancy; 4–5% of pregnancies; ~50% develop type 2 within ~10 years; usually needs insulin in pregnancy"],
      ["Other specific types", "Pancreatic disease (pancreatitis, tumour), endocrine disease (Cushing's, thyrotoxicosis, acromegaly), drugs (steroids, thiazides, protease inhibitors), infections (rubella, CMV, Coxsackie), genetic syndromes (Turner's)"],
    ] },
    { type: "explain", line: "Epidemiology: 537 million adults had diabetes in 2021 with 6.7 million deaths; 80% live in low- and middle-income countries; about half are undiagnosed. Nigeria: about 3 million; highest prevalence in Lagos mainland, lowest in rural Mangu, Plateau.", simple: "Someone dies of diabetes every few seconds, and half of people with diabetes do not know they have it. The 40–59 age group has the most cases." },

    { type: "h", text: "3 · How it happens" },
    { type: "explain", line: "Type 1: in genetically susceptible people (HLA DR3, DR4), a trigger (viral infection, ?cow's milk protein) activates lymphocytes; inflammation of the islets (insulitis) destroys β cells. Symptoms appear when 80–85% are lost.", simple: "The immune system attacks the body's own insulin factory. Antibodies (islet cell, anti-GAD, anti-insulin) are markers of type 1." },
    { type: "explain", line: "Type 2: insulin resistance comes first; the pancreas over-secretes insulin to compensate (hyperinsulinaemia) until it is exhausted. Inactivity, unhealthy eating, overweight and obesity are strong causes; glucotoxicity and lipotoxicity damage β cells.", simple: "The cells are \"deaf\" to insulin, so the pancreas shouts louder and louder until it wears out." },
    { type: "table", head: ["", "Type 1", "Type 2"], rows: [
      ["Age of onset", "Usually < 30 (teens, young adults)", "Usually > 30"],
      ["Onset", "Sudden, acute", "Slow, insidious"],
      ["Body build", "Often thin, weight loss", "Often overweight"],
      ["Ketosis/DKA", "Prone", "Rare (HHS instead)"],
      ["HLA link", "DR3, DR4", "None"],
      ["Family history", "~10%", "~40%"],
      ["Treatment", "Insulin for life", "Diet, exercise, oral drugs; insulin later"],
    ] },

    { type: "h", text: "4 · Diagnosis" },
    { type: "explain", line: "With classic symptoms (polyuria, polydipsia, weight loss): fasting venous plasma glucose ≥ 7.0 mmol/L, random ≥ 11.1 mmol/L, or 2-hour OGTT ≥ 11.1 mmol/L. Without symptoms: an abnormal value on two occasions, or HbA1c ≥ 6.5%.", simple: "**A single high glucose without symptoms is not enough** to diagnose diabetes: repeat it." },
    { type: "explain", line: "Pre-diabetes: impaired glucose tolerance (2-h OGTT 7.8–11.0 mmol/L), impaired fasting glycaemia (6.1–6.9 mmol/L), HbA1c 5.7–6.4%.", simple: "These people are on the road to diabetes, but **lifestyle change can stop it**." },
    { type: "tip", text: "**Convert units:** mmol/L × 18 = mg/dL. So 7.0 mmol/L = 126 mg/dL; 11.1 mmol/L = 200 mg/dL." },

    { type: "h", text: "5 · Complications" },
    { type: "table", head: ["Acute (emergencies)", "Chronic"], rows: [
      ["Hypoglycaemia", "Eyes: retinopathy (blindness), cataract, glaucoma"],
      ["Diabetic ketoacidosis (DKA)", "Brain: stroke, TIA; nerves: peripheral neuropathy, amyotrophy"],
      ["Hyperosmolar hyperglycaemic state (HHS)", "Heart: ischaemic heart disease, heart failure, postural hypotension"],
      ["Lactic acidosis", "Kidneys: nephropathy, CKD; gut: gastroparesis, diarrhoea"],
      ["", "Infections: carbuncles, pneumonia, TB, UTI, vaginal candidiasis; foot ulcers and amputation"],
    ] },

    { type: "h", text: "6 · Management" },
    { type: "explain", line: "Type 1: counselling and insulin for life. Type 2: diet and exercise, then oral drugs; insulin for complications, surgery, pregnancy, foot ulcers or failure of oral drugs.", simple: "Prevention and long-term care rest on **health education, diet and exercise**." },
    { type: "h", text: "DKA and HHS in the ICU" },
    { type: "explain", line: "DKA in coma: manage as an unconscious patient; NG tube (gastric stasis, aspiration risk); urinary catheter (monitor urine, prevent renal failure); frequent turning.", simple: "DKA = no insulin → the body burns fat → **ketones** (acid) build up → vomiting, deep sighing breathing (Kussmaul), fruity breath, dehydration, drowsiness.", nurse: "Airway and recovery position, NG tube on free drainage, catheter with hourly urine, 2-hourly turning, GCS, fluid balance chart." },
    { type: "explain", line: "Fluids: normal saline 1 L stat, then 1 L over 1 h, 1 L over 2 h, 1 L over 4 h, then 1 L 6-hourly.", simple: "**Fluid is the first and most important treatment**: these patients may be 5–8 litres dry. The fluid of choice is **normal saline**, not dextrose water. When glucose falls to about 14 mmol/L, dextrose is added so insulin can continue to clear the ketones." },
    { type: "explain", line: "Insulin: IM and IV bolus, then hourly; avoid subcutaneous insulin in shock (poor absorption). Glucose hourly; electrolytes and urea 2-hourly.", simple: "Most units now use a **fixed-rate IV insulin infusion** (about 0.1 unit/kg/hour) by syringe pump. Aim for glucose to fall gradually (about 3 mmol/L per hour), not crash." },
    { type: "explain", line: "Replace potassium when low, especially once insulin starts; consider CVP in shock or heart/kidney disease; treat the cause (e.g. infection) with broad-spectrum antibiotics.", simple: "Insulin drives potassium into the cells, so blood potassium **falls dangerously** during treatment. Potassium is added to the fluids once urine is passing.", nurse: "Hourly glucose, 2-hourly U&E, ECG monitoring for potassium changes, look for the trigger (infection, missed insulin), and educate before discharge." },
    { type: "explain", line: "HHS: same approach, but lower insulin doses (very insulin-sensitive) and more fluid (more dehydrated).", simple: "HHS is usually in older type 2 patients: very high glucose (often > 33 mmol/L), severe dehydration, confusion or coma, **no significant ketones**." },
    { type: "explain", line: "Diabetics unconscious for other reasons (e.g. stroke) or going for surgery: glucose–potassium–insulin (GKI) infusion; glucose 2–4-hourly.", simple: "When a diabetic cannot eat, insulin is given together with glucose and potassium in one drip so the sugar stays steady." },
    { type: "warn", text: "**Hypoglycaemia is the commonest danger during treatment.** Signs: sweating, tremor, confusion, fits, coma. If glucose < 4 mmol/L: conscious → oral sugar; unconscious → IV 10–20% dextrose (or 50 ml of 50% dextrose in adults, via a large vein) or IM glucagon, then recheck in 15 minutes." },

    { type: "h", text: "Test yourself (lecture questions)" },
    { type: "qa", items: [
      ["Which is NOT a type of diabetes: type 1, type 2, gestational, post-partum diabetes?", "Post-partum diabetes."],
      ["Which statement is false: (A) diabetes is a metabolic defect, (B) a single raised glucose without symptoms is diagnostic, (C) type 2 is commonest?", "B: without symptoms an abnormal value is needed on two occasions (or HbA1c ≥ 6.5%)."],
      ["Which is NOT a complication of diabetes: stroke, kidney failure, foot ulcers, peptic ulcer?", "Peptic ulcer."],
      ["Which is NOT part of ICU management of diabetic emergencies: dextrose water as the fluid of choice, normal saline as the fluid of choice, frequent turning, potassium replacement?", "Dextrose water as the initial fluid of choice; normal saline is used."],
      ["Which is false: type 1 is an insulin secretory defect, type 2 involves insulin resistance, obesity contributes, type 2 is triggered by viral infection?", "Type 2 is triggered by viral infection (viral triggers are linked to type 1)."],
      ["Differentiate type 1 from type 2 diabetes.", "Type 1: autoimmune β-cell destruction, young, sudden onset, thin, prone to DKA, HLA DR3/DR4, insulin for life. Type 2: insulin resistance, over 30, insidious, often obese, family history 40%, diet/oral drugs, insulin later."],
      ["Outline the ICU management of DKA.", "ABC and care of the unconscious patient; NG tube and urinary catheter; IV normal saline rapidly then tapering; IV insulin (fixed-rate infusion); potassium replacement once urine flows; hourly glucose and 2-hourly electrolytes; add dextrose when glucose falls; treat precipitating infection; monitor vital signs, GCS, fluid balance; prevent pressure sores; educate."],
      ["Name the hormones of the islets of Langerhans and their cells.", "Insulin (β cells), glucagon (α cells), somatostatin (δ cells), pancreatic polypeptide (PP/F cells)."],
    ] },
  ],
};
