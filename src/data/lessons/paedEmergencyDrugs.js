// Emergency drugs in paediatrics, explained line by line from the JUTH ICU lecture (CCN 422 / CCN 414).
export const PAED_DRUGS_LESSON = {
  id: "paediatric-emergency-drugs-explained",
  title: "Emergency drugs in paediatrics explained",
  summary: "Furosemide, mannitol, captopril, diazepam, adrenaline/noradrenaline, atropine, aminophylline and salbutamol: uses, doses, side effects and nursing actions.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Each drug from the lecture is explained in simple words, with the **dose**, **what to watch for** and **what the nurse does**. Children's doses are always worked out **per kilogram**, so the weight must be accurate." },
    { type: "warn", text: "Doses here are from the lecture for learning. In practice, always check the prescription against the hospital's paediatric formulary (e.g. BNF for Children) and have a second nurse check every calculation." },
    { type: "key", items: [["Rule 1", "weigh the child (kg)"], ["Rule 2", "dose = mg/kg × weight"], ["Rule 3", "never exceed the adult dose"], ["Rule 4", "double-check with a second nurse"]] },

    { type: "h", text: "1 · Classes of emergency drugs" },
    { type: "table", head: ["Class", "Drugs in the lecture", "Main emergency use"], rows: [
      ["Diuretics", "Furosemide, mannitol", "Heart failure, raised ICP"],
      ["Antihypertensive", "Captopril", "High blood pressure"],
      ["Tranquilisers (sedatives)", "Diazepam", "Convulsions, tetanus"],
      ["Sympathomimetics", "Adrenaline, noradrenaline", "Shock, hypotension"],
      ["Anticholinergic", "Atropine", "Organophosphate poisoning"],
      ["Bronchodilators", "Aminophylline, salbutamol", "Apnoea of prematurity, asthma"],
    ] },
    { type: "tip", text: "**How to calculate:** a 12 kg child needs furosemide 1 mg/kg → 1 × 12 = **12 mg**. If the vial is 10 mg/ml, give 12 ÷ 10 = **1.2 ml**." },

    { type: "h", text: "2 · Diuretics" },
    { type: "explain", line: "Furosemide (Lasix): indications congestive cardiac failure and raised intracranial pressure. Dose 1–2 mg/kg IV/IM every 6–24 h, or 0.05 mg/kg/h infusion.", simple: "Furosemide is a strong \"water tablet\": it makes the kidneys pass a lot of urine quickly, removing excess fluid from the lungs and tissues.", nurse: "Strict input/output chart, daily weight, check potassium (it falls), watch for dehydration and low BP." },
    { type: "explain", line: "Contraindications: hypersensitivity, hepatic coma, anuria, severe electrolyte depletion. Side effect: hearing impairment.", simple: "• **Anuria** – if no urine is being made, a diuretic cannot work.\n• **Hearing loss (ototoxicity)** – happens if it is pushed too fast or the dose is high, especially with gentamicin. Give IV doses slowly." },
    { type: "explain", line: "Mannitol (10% or 20%), an osmotic diuretic, for raised intracranial pressure. Give slowly over 15 minutes.", simple: "Mannitol stays in the blood and **pulls water out of the swollen brain** into the vessels, then out through the urine. (Usual dose 0.25–1 g/kg per dose, repeated as prescribed.)", nurse: "Use a filter (it can crystallise; warm it if crystals form), monitor urine output, BP and electrolytes. Caution in intracranial haemorrhage and heart failure: the fluid shift can overload the circulation." },

    { type: "h", text: "3 · Captopril" },
    { type: "explain", line: "Captopril prevents conversion of angiotensin I to angiotensin II and lowers aldosterone.", simple: "It is an **ACE inhibitor**: it blocks the body's own BP-raising chain (see the kidney lesson). Vessels relax and less salt and water is kept, so BP falls." },
    { type: "explain", line: "Children: 0.3–0.5 mg/kg orally, titrated up; not more than 6 mg/kg/day divided 2–3 times. Contraindicated in hypersensitivity and renal impairment; NSAIDs reduce its effect.", simple: "Start low, go slow.", nurse: "Check BP before each dose and 1–2 hours after the first dose (it can drop sharply); check renal function and potassium (it can rise)." },

    { type: "h", text: "4 · Diazepam" },
    { type: "explain", line: "Diazepam for acute sedation: convulsions and neonatal tetanus. Dose 0.1–0.3 mg/kg.", simple: "A benzodiazepine that calms the overactive brain and relaxes muscles. It stops a fit and reduces the spasms of tetanus. (Rectal dose is higher, about 0.5 mg/kg, when there is no IV access.)", nurse: "Give IV slowly, have a bag-valve-mask and oxygen ready (it can **stop breathing**), monitor respiratory rate and SpO₂, and record seizure time and duration." },
    { type: "warn", text: "Caution in heart failure and in liver or kidney impairment (the drug stays in the body longer). Repeated doses add up: watch for respiratory depression." },

    { type: "h", text: "5 · Adrenaline and noradrenaline" },
    { type: "explain", line: "Adrenergic agonists for hypotension and shock: 0.05–0.1 µg/kg/min, titrated (max 2 µg/kg/min).", simple: "They squeeze the blood vessels and strengthen the heartbeat, raising BP. The dose is in **micrograms per kg per minute**, so it is always given by syringe pump." },
    { type: "explain", line: "Avoid extravasation (tissue necrosis); use a large-bore cannula. Side effects: hypertension, arrhythmias, headache.", simple: "If it leaks out of the vein it narrows the skin vessels so much that the skin dies.", nurse: "Prefer a central line; check the cannula site often; continuous ECG and BP monitoring; never flush the line." },

    { type: "h", text: "6 · Atropine" },
    { type: "explain", line: "Anticholinergic for organophosphate and carbamate (insecticide) poisoning. Dose 0.05 mg/kg IV, repeat every 5–10 minutes as needed.", simple: "Insecticides cause too much acetylcholine: heavy secretions, wheeze, slow heart, small pupils, sweating, vomiting, diarrhoea. Atropine **dries up** the secretions. Keep repeating until the chest is clear and secretions are dry (\"atropinisation\")." },
    { type: "explain", line: "Side effects: dry mouth, blurred vision, fast heart rate, urinary retention.", simple: "These are the opposite of the poisoning signs: \"dry as a bone, red as a beet, blind as a bat, hot as a hare\".", nurse: "Remove contaminated clothing and wash the skin (wear gloves), suction secretions, monitor heart rate and chest, and check the bladder." },

    { type: "h", text: "7 · Bronchodilators" },
    { type: "explain", line: "Aminophylline (a theophylline, phosphodiesterase inhibitor) for apnoea of prematurity: IV loading dose 5 mg/kg, then maintenance as prescribed.", simple: "It stimulates the immature breathing centre so premature babies do not stop breathing, and opens the airways.", nurse: "Monitor heart rate, apnoea episodes and feeding. Side effects (tachycardia, irritability, vomiting, seizures, arrhythmias) mean the level may be too high: hold and report." },
    { type: "explain", line: "Inhaled short-acting bronchodilator: salbutamol (albuterol) nebulised 0.15 mg/kg (minimum 2.5 mg) every 20 minutes for 3 doses, then every 1–4 hours; or by MDI with a spacer.", simple: "Salbutamol relaxes the muscle around the airways within minutes. Note: it is a **short-acting β₂-agonist (SABA)**, a β₂ **stimulant**, not a β-blocker. β-blockers would make asthma worse.", nurse: "Dilute with normal saline to 3 ml, drive the nebuliser with oxygen in acute asthma, watch for tachycardia, tremor and low potassium, and use a spacer and face mask for young children." },
    { type: "tip", text: "**Exam trap:** salbutamol is a β₂-**agonist**. If a question calls it a β-blocker, it is wrong." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["List six classes of emergency drugs used in paediatrics with one example each.", "Diuretics (furosemide), osmotic diuretics (mannitol), antihypertensives (captopril), tranquilisers (diazepam), sympathomimetics (adrenaline), anticholinergics (atropine), bronchodilators (salbutamol, aminophylline)."],
      ["Calculate IV furosemide 1 mg/kg for a 15 kg child; the vial is 10 mg/ml.", "1 × 15 = 15 mg; 15 ÷ 10 = 1.5 ml, given slowly."],
      ["State two indications and two side effects of furosemide.", "Congestive cardiac failure, raised ICP (also pulmonary oedema). Side effects: hypokalaemia, dehydration/hypotension, ototoxicity (hearing loss)."],
      ["What are the nursing responsibilities when giving IV diazepam to a convulsing child?", "Correct dose by weight; give slowly; airway, oxygen and bag-valve-mask ready; monitor respiratory rate, SpO₂ and level of consciousness; record seizure duration; safety during the fit."],
      ["How does atropine work in organophosphate poisoning and how do you know enough has been given?", "It blocks the excess acetylcholine at muscarinic receptors, drying secretions and correcting bradycardia. Enough has been given when the chest is clear, secretions are dry and heart rate is above 80 (atropinisation)."],
      ["How do you prevent extravasation injury with adrenaline infusions?", "Use a central line or large-bore cannula in a large vein, check the site frequently, use a syringe pump, never flush the line, and stop and report at the first sign of swelling or blanching."],
      ["Mention four side effects of aminophylline.", "Tachycardia, irritability, headache, vomiting, seizures, arrhythmias."],
    ] },
  ],
};
