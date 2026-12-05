// Hepatic failure (fulminant and portosystemic encephalopathy), explained from the JUTH medicine lecture.
export const HEPATIC_LESSON = {
  id: "hepatic-failure-lecture-explained",
  title: "Hepatic failure explained",
  summary: "Fulminant, subfulminant and chronic hepatic failure, causes, features, complications, ICU treatment, portosystemic encephalopathy and its precipitants.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. Liver failure affects almost every organ: brain, blood clotting, kidneys, sugar and infection." },
    { type: "key", items: [["Fulminant", "encephalopathy < 2 weeks, normal liver before"], ["Subfulminant", "2 – 12 weeks"], ["Commonest drug cause", "paracetamol (~50%)"], ["Cerebral oedema", "~80% of fulminant cases"], ["PSE first-line", "lactulose"]] },

    { type: "h", text: "1 · Types" },
    { type: "table", head: ["Type", "Meaning"], rows: [
      ["Fulminant hepatic failure", "Encephalopathy within 2 weeks in a patient whose liver was previously normal"],
      ["Subacute (subfulminant)", "Encephalopathy developing more slowly, over 2–12 weeks (rare)"],
      ["Chronic (portosystemic encephalopathy, PSE)", "In long-standing liver disease (cirrhosis) with portal hypertension"],
    ] },
    { type: "explain", line: "Fulminant failure shows multiacinar necrosis of almost the whole liver; severe fatty change occurs in pregnancy, Reye's syndrome or after IV tetracycline.", simple: "Almost the whole liver dies suddenly. The liver is **small and shrunken**, and the person had no liver disease before." },

    { type: "h", text: "2 · Causes of fulminant failure" },
    { type: "list", items: [
      "**Viruses:** hepatitis A, B (± D), E and others.",
      "**Drugs:** paracetamol (about 50%), imipramine, halothane, isoniazid, valproate.",
      "**Toxins:** Amanita (poisonous mushroom), halogenated hydrocarbons.",
      "**Others:** Wilson's disease, pregnancy (acute fatty liver), Reye's syndrome (aspirin in children).",
    ] },
    { type: "tip", text: "**Paracetamol overdose** is the commonest drug cause and is treatable with **N-acetylcysteine** if given early. Always ask about tablets in a patient with sudden jaundice and confusion." },

    { type: "h", text: "3 · Clinical features and complications" },
    { type: "explain", line: "Fever, vomiting, hypotension and hypoglycaemia; drowsiness and confusion progressing to coma and convulsions; fetor hepaticus; asterixis; shrunken liver; no ascites or splenomegaly.", simple: "• **Fetor hepaticus:** sweet, musty breath.\n• **Asterixis (liver flap):** the outstretched hands flap like a bird's wings.\n• **Hypoglycaemia:** the liver can no longer release glucose.\n• No ascites or big spleen, because there was no time for portal hypertension to develop.", nurse: "Check blood glucose hourly to 2-hourly; GCS and pupils; look for the liver flap; watch for bleeding." },
    { type: "list", items: [
      "**Cerebral oedema (80%)** leading to brain herniation: the main cause of death.",
      "**Bacterial infections** (weak immunity).",
      "**GI bleeding** (no clotting factors).",
      "**Respiratory arrest.**",
      "**Renal failure:** hepatorenal syndrome and acute tubular necrosis.",
      "**Pancreatitis.**",
    ] },
    { type: "explain", line: "Investigations: LFTs (high bilirubin and aminotransferases, low albumin), deranged clotting, EEG to grade encephalopathy, isotope scan (no liver uptake), ultrasound (shrunken liver, cause).", simple: "The **prothrombin time (PT/INR)** is the best guide to how badly the liver is failing, because the liver makes the clotting factors." },

    { type: "h", text: "4 · ICU treatment" },
    { type: "explain", line: "Supportive treatment is necessary as there is no specific therapy; liver transplantation may be needed.", simple: "The aim is to keep the patient alive while the liver regenerates (or until a transplant)." },
    { type: "table", head: ["Problem", "Treatment (lecture)"], rows: [
      ["Cerebral oedema", "IV mannitol 20%, repeated as needed; head up 30°"],
      ["Hypoglycaemia", "IV glucose; frequent checks"],
      ["Electrolytes", "Anticipate and correct low calcium and low potassium"],
      ["Bleeding/clotting", "IV vitamin K, platelets, blood or fresh frozen plasma"],
      ["GI bleeding prevention", "H₂-receptor antagonists (or PPI)"],
      ["Infection", "Suitable antibiotics"],
      ["Renal/respiratory failure", "Treat along usual lines (dialysis, ventilation)"],
      ["Encephalopathy", "Flumazenil may give brief relief"],
      ["General", "Nutrition, pressure-area care, physiotherapy, urinary catheter"],
    ] },
    { type: "explain", line: "Prognosis: two-thirds survive in mild cases; severe cases depend on the cause. Poor prognosis: drug reactions, viral hepatitis, age < 10 or > 40, PT > 50 seconds, bilirubin > 300 µmol/L: consider transplant.", simple: "A very long prothrombin time or very high bilirubin means the liver is unlikely to recover on its own.", nurse: "Avoid sedatives where possible (they worsen encephalopathy and hide changes in GCS); strict fluid balance; protect the airway when GCS falls; gentle care to avoid bleeding (soft toothbrush, minimal punctures, pressure on puncture sites)." },

    { type: "h", text: "5 · Portosystemic encephalopathy (PSE)" },
    { type: "explain", line: "PSE is a chronic neuropsychiatric syndrome in chronic liver disease with portal hypertension, from spontaneous shunting or shunt procedures (e.g. TIPS).", simple: "Blood from the gut **bypasses the liver** through collateral veins, so toxins that the liver should remove go straight to the brain." },
    { type: "explain", line: "Toxins include ammonia, free fatty acids, mercaptans, false neurotransmitters (octopamine) and activation of the GABA inhibitory system.", simple: "**Ammonia** comes from protein broken down by gut bacteria. That is why protein, constipation and GI bleeding (blood is protein in the gut) make PSE worse." },
    { type: "tip", text: "**Precipitants of PSE:** high-protein diet, GI haemorrhage, constipation, infection (especially spontaneous bacterial peritonitis), fluid and electrolyte upset (diuretics, paracentesis), sedative drugs, TIPS, worsening liver damage, liver cancer (HCC)." },
    { type: "explain", line: "Clinical features are similar to fulminant failure, but splenomegaly and ascites are often present. Diagnosis is clinical; investigations: abdominal ultrasound, LFTs, U&E, creatinine, clotting, CT, viral screen.", simple: "The big spleen and ascites come from long-standing portal hypertension, which fulminant failure has no time to develop." },
    { type: "list", items: [
      "**Identify and remove the precipitant** (stop bleeding, treat infection, stop sedatives).",
      "**Bowel enemas** and **lactulose** (aim for 2–3 soft stools a day).",
      "**Protein-restricted diet** with adequate calories in the acute phase; increase protein (20–50 g) as the patient improves.",
      "**Oral neomycin** 1 g 6-hourly if lactulose fails (rifaximin is used today).",
      "**Stop or reduce diuretics**; correct electrolytes and hypoglycaemia.",
      "**Treat infection** (ciprofloxacin, ceftriaxone).",
      "**Salt-poor albumin**; flumazenil; definitive treatment is liver transplant.",
      "**Long term:** lactulose to avoid constipation; avoid narcotics and over-diuresis.",
    ] },
    { type: "warn", text: "Lactulose works by making the gut acidic and loosening the stool so ammonia is passed out. If a PSE patient becomes constipated, encephalopathy returns: chart bowel movements daily." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define fulminant hepatic failure.", "Hepatic encephalopathy developing within 2 weeks of the onset of illness in a patient with a previously normal liver."],
      ["List five causes of fulminant hepatic failure.", "Viral hepatitis (A, B, D, E), paracetamol overdose, halothane, isoniazid, valproate, imipramine, Amanita mushroom poisoning, Wilson's disease, acute fatty liver of pregnancy, Reye's syndrome."],
      ["Mention five complications of fulminant hepatic failure.", "Cerebral oedema and herniation, bacterial infection, GI bleeding, respiratory arrest, renal failure (hepatorenal syndrome/ATN), pancreatitis, hypoglycaemia."],
      ["Outline the ICU management of fulminant hepatic failure.", "Supportive: mannitol for cerebral oedema, IV glucose, correct potassium and calcium, vitamin K/FFP/platelets/blood, H₂ blockers/PPI, antibiotics, renal and respiratory support, nutrition, pressure care, physiotherapy, catheterisation; consider liver transplant."],
      ["What are the precipitants of portosystemic encephalopathy?", "High dietary protein, GI bleeding, constipation, infection (SBP), electrolyte imbalance from diuretics or paracentesis, CNS depressant drugs, TIPS, progressive liver damage, hepatocellular carcinoma."],
      ["How does lactulose help in hepatic encephalopathy?", "It acidifies the colon, trapping ammonia as ammonium, and acts as a laxative to clear nitrogenous waste, reducing ammonia absorption."],
    ] },
  ],
};
