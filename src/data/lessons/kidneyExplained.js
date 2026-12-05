// Review of the anatomy and physiology of the kidneys and risk factors for kidney disease,
// explained line by line from the JUTH renal unit lecture notes.
export const KIDNEY_LESSON = {
  id: "kidney-anatomy-physiology-explained",
  title: "Kidneys: anatomy, physiology and risk factors explained",
  summary: "Structure of the kidney and nephron, how urine is made, blood pressure control (RAAS), hormones, and risk factors for kidney disease, with diagrams.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Each line from the renal lecture is followed by **what it means in simple words** and **why it matters to the ICU nurse**. Kidney problems are very common in critically ill patients." },
    { type: "key", items: [["Nephrons", "≈ 1 million per kidney"], ["Blood flow", "≈ 20–25% of cardiac output"], ["GFR (normal)", "≈ 125 ml/min (180 L/day)"], ["Urine (normal)", "≈ 1–2 L/day; ≥ 0.5 ml/kg/h"], ["Hormones made", "renin, erythropoietin, calcitriol"]] },

    { type: "h", text: "1 · Anatomy vs physiology" },
    { type: "explain", line: "What is anatomy? What is physiology?", simple: "**Anatomy** is the **structure**: what the organ looks like and where it is. **Physiology** is the **function**: how it works. You need both to understand what goes wrong in disease." },

    { type: "h", text: "2 · Structure of the kidney" },
    { type: "explain", line: "The kidneys are a pair of bean-shaped organs located in the lumbar region.", simple: "They sit at the back of the abdomen on either side of the spine, at about the level of T12–L3, behind the peritoneum (retroperitoneal). The right kidney is slightly lower because the liver sits above it. Each is about the size of a fist (10–12 cm)." },
    { type: "image", src: "/learning/kidney-structure.jpg", caption: "Inside the kidney (from the lecture): outer **cortex**, inner **medulla** with its pyramids, the **renal pelvis** collecting urine into the **ureter**, and the renal artery and vein at the hilus." },
    { type: "explain", line: "The renal artery supplies the kidney with blood; the renal vein drains blood from it.", simple: "The kidneys receive about **a quarter of all the blood the heart pumps** every minute. That is why they are so sensitive to **low blood pressure**: in shock they are among the first organs to suffer.", nurse: "A falling urine output is often the earliest sign that a patient's circulation is failing. Measure it hourly in every unstable patient." },
    { type: "explain", line: "The ureter is a muscular tube that pushes urine from the kidney to the urinary bladder.", simple: "The ureter does not just let urine fall by gravity: its muscle squeezes in waves (peristalsis). A stone stuck in it causes severe colicky pain." },
    { type: "explain", line: "The nephron is the functional unit of the kidney; there are about one million per kidney.", simple: "A nephron is a tiny filter-and-tube unit that makes urine. You can lose many nephrons before blood tests become abnormal, so kidney disease is often **silent** until it is advanced." },

    { type: "h", text: "3 · The nephron" },
    { type: "figure", name: "nephron", caption: "Blood is filtered at the glomerulus; the tubules then take back what the body needs and leave the waste as urine." },
    { type: "image", src: "/learning/nephron-simple.jpg", caption: "The nephron from the lecture: glomerulus and Bowman's capsule in the cortex, the loop of Henle dipping into the medulla, and the collecting tubule carrying urine to the ureter." },
    { type: "explain", line: "Parts: Bowman's capsule, glomerulus, proximal convoluted tubule, loop of Henle, distal convoluted tubule and collecting duct.", simple: "Follow the fluid: **filtered** in the glomerulus → caught by **Bowman's capsule** → most useful substances taken back in the **PCT** → urine concentrated in the **loop of Henle** → salt adjusted in the **DCT** → water adjusted in the **collecting duct** → urine." },
    { type: "image", src: "/learning/nephron-detailed.jpg", caption: "Detailed nephron (from the lecture). Note the **macula densa** (7), where the distal tubule touches the glomerulus: this is part of the juxtaglomerular apparatus." },
    { type: "explain", line: "The juxtaglomerular apparatus (JGA): macula densa (DCT), afferent arteriole and lacis cells.", simple: "The JGA is the kidney's **blood-pressure sensor**. Where the distal tubule touches the arteriole entering the glomerulus, special cells sense low pressure or low salt and release **renin**." },

    { type: "h", text: "4 · Functions of the kidney" },
    { type: "tip", text: "**Memory aid: A WET BED** = Acid-base balance, Water balance, Electrolytes, Toxin (waste) removal, Blood pressure, Erythropoietin, vitamin D." },
    { type: "explain", line: "1. Production of urine: filtering small molecules (water, salt, glucose, urea); large molecules like proteins are not filtered.", simple: "The glomerulus is a sieve with very small holes. Water, salts, glucose and urea pass; **proteins and blood cells are too big**. So **protein or blood in the urine** means the filter is damaged." },
    { type: "explain", line: "Reabsorption returns useful solutes to the blood; surplus and waste leave as urine.", simple: "About **180 litres** are filtered every day but only **1–2 litres** leave as urine: over 99% is taken back. All the glucose is normally reabsorbed; glucose in the urine means blood sugar is so high that the tubules cannot keep up (diabetes)." },
    { type: "explain", line: "2. Regulation of blood pressure: renin from the JGA acts through the renin–angiotensin–aldosterone axis.", simple: "When blood pressure falls, the kidney starts a chain reaction that squeezes the blood vessels and holds on to salt and water, pushing the pressure back up." },
    { type: "figure", name: "raas", caption: "The renin–angiotensin–aldosterone system. ACE inhibitors such as captopril block step 4." },
    { type: "image", src: "/learning/raas-kinin.jpg", caption: "Lecture chart: the renin–angiotensin–aldosterone system (left) raises BP; the kallikrein–kinin system (right) lowers it. **ACE** both makes angiotensin II and breaks down bradykinin, which is why ACE inhibitors such as captopril can cause a dry cough." },
    { type: "explain", line: "3. Regulation of water: conserving water when the body needs it and excreting it when in excess.", simple: "Dehydrated → **ADH** makes the collecting duct hold water → small amount of dark urine. Too much water → less ADH → lots of pale urine." },
    { type: "explain", line: "4. Regulation of electrolytes and 5. acid-base balance.", simple: "The kidneys keep sodium, potassium, calcium and phosphate in the normal range, and get rid of acid while keeping bicarbonate. In kidney failure **potassium rises** (dangerous for the heart) and the blood becomes **acidic** (metabolic acidosis)." },
    { type: "explain", line: "6. Endocrine functions: erythropoietin and calcitriol (active vitamin D).", simple: "• **Erythropoietin** tells the bone marrow to make red cells, so chronic kidney disease causes **anaemia**.\n• **Calcitriol** helps absorb calcium from food and keeps bones strong, so kidney disease causes **low calcium and weak bones** (renal bone disease)." },

    { type: "h", text: "5 · Risk factors for kidney disease" },
    { type: "table", head: ["Group", "Risk factors"], rows: [
      ["Non-modifiable (cannot change)", "Older age; family history; genetic disorders such as polycystic kidney disease; race (people of African descent are at higher risk)"],
      ["Modifiable (can change)", "Diabetes; hypertension; obesity; smoking; physical inactivity"],
      ["Other", "Long-term NSAIDs and some antibiotics; recurrent kidney stones; urinary tract obstruction (e.g. enlarged prostate); infections such as pyelonephritis"],
    ] },
    { type: "explain", line: "Diabetes and hypertension damage the kidney's blood vessels.", simple: "These two are the **commonest causes** of chronic kidney disease. High sugar and high pressure slowly scar the tiny glomerular vessels. Good control of sugar and BP protects the kidneys." },
    { type: "explain", line: "Some medications, such as NSAIDs and certain antibiotics, increase the risk.", simple: "**Nephrotoxic drugs** in the ICU include NSAIDs (ibuprofen, diclofenac), aminoglycosides (gentamicin), vancomycin, amphotericin and IV contrast.", nurse: "Check renal function before and during these drugs, give gentamicin and vancomycin at the right time for drug-level monitoring, keep the patient well hydrated, and report a falling urine output." },
    { type: "warn", text: "**Acute kidney injury (AKI) in the ICU** is usually caused by low blood pressure, sepsis and nephrotoxic drugs together. Signs: urine below 0.5 ml/kg/h for 6 hours, rising creatinine and urea, high potassium, fluid overload." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Describe the location and blood supply of the kidneys.", "Paired bean-shaped retroperitoneal organs in the lumbar region (about T12–L3), the right slightly lower than the left. Supplied by the renal arteries and drained by the renal veins; they receive about 20–25% of cardiac output."],
      ["Name the parts of a nephron in order.", "Glomerulus within Bowman's capsule, proximal convoluted tubule, loop of Henle, distal convoluted tubule, collecting duct (plus the juxtaglomerular apparatus)."],
      ["List six functions of the kidney.", "Urine formation and excretion of waste; regulation of blood pressure (renin); water balance; electrolyte balance; acid-base balance; production of erythropoietin and calcitriol (active vitamin D)."],
      ["Explain how the kidney raises blood pressure.", "Low pressure is sensed at the JGA, which releases renin. Renin converts angiotensinogen to angiotensin I; ACE converts it to angiotensin II, which constricts vessels and releases aldosterone, causing sodium and water retention, so BP rises."],
      ["Why do patients with chronic kidney disease become anaemic?", "The damaged kidney produces less erythropoietin, so the bone marrow makes fewer red blood cells."],
      ["Classify the risk factors for kidney disease.", "Non-modifiable: age, family history, genetic disease (polycystic kidney disease), race. Modifiable: diabetes, hypertension, obesity, smoking, inactivity. Others: nephrotoxic drugs (NSAIDs, some antibiotics), stones, obstruction, infections."],
      ["Why is protein in the urine abnormal?", "Proteins are too large to pass through a healthy glomerulus; proteinuria indicates damage to the glomerular filter."],
    ] },
  ],
};
