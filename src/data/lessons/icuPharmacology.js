// ICU pharmacology from the JUTH pharmacy lectures: hypertensives/hypotensives, mucolytics,
// bronchodilators, analgesics, sedative-hypnotics and skeletal muscle relaxants.
export const ICU_PHARM_LESSON = {
  id: "icu-pharmacology-explained",
  title: "ICU pharmacology: BP drugs, airway drugs, analgesia, sedation and muscle relaxants",
  summary: "Drugs that raise and lower BP, mucolytics and bronchodilators, opioid and non-opioid analgesics, ICU sedatives and neuromuscular blockers, with doses, side effects and nursing points.",
  minutes: 24,
  blocks: [
    { type: "p", text: "These are the pharmacy lectures for the ICU programme. Each drug group is followed by **what it means in simple words** and **what the nurse does**. Always check doses against the prescription and hospital protocol." },
    { type: "key", items: [["Noradrenaline", "central line, syringe pump"], ["Dobutamine", "2.5 – 10 µg/kg/min"], ["Morphine IV", "0.01 – 0.15 mg/kg"], ["Midazolam", "short term (< 48 – 72 h)"], ["Propofol", "rapid wake-up"], ["Haloperidol", "ICU delirium"]] },

    { type: "h", text: "1 · Drugs that raise blood pressure (\"hypertensives\")" },
    { type: "explain", line: "Hypertensives are agents that raise blood pressure; in the ICU they are used to manage hypotension and are contraindicated in hypertension.", simple: "These are the **vasopressors and inotropes**. Vasopressors tighten the vessels; inotropes make the heart squeeze harder." },
    { type: "table", head: ["Drug", "Main use", "Dose from lecture (check units)"], rows: [
      ["Adrenaline", "Anaphylaxis, cardiac arrest", "Arrest: 1 mg IV (1:10,000). Anaphylaxis: IM 1:1000 first; IV 1:10,000 only by experienced staff with monitoring"],
      ["Noradrenaline", "Acute hypotension, septic shock", "IV infusion via central line, titrated to MAP"],
      ["Dobutamine", "Cardiogenic shock, severe hypotension", "2.5–10 **micrograms**/kg/min"],
      ["Dopamine", "Cardiogenic shock after infarction or cardiac surgery", "2–5 **micrograms**/kg/min initially"],
      ["Milrinone", "Inotropic support (heart failure, low output)", "0.25–0.75 micrograms/kg/min"],
    ] },
    { type: "warn", text: "The lecture handout writes dobutamine and dopamine in **mg**/kg/min: the correct unit is **micrograms (µg)**/kg/min. A mix-up would be a 1000-fold overdose." },
    { type: "explain", line: "These drugs are given by continuous intravenous infusion and titrated to the blood pressure.", simple: "Vasopressors work in seconds and wear off in minutes, so a pause in the infusion drops the BP almost immediately.", nurse: "Dedicated central line, syringe pump, never flush the line, double-pump when changing syringes, continuous arterial BP and ECG, watch the cannula site for leakage (tissue necrosis)." },

    { type: "h", text: "2 · Drugs that lower blood pressure (\"hypotensives\")" },
    { type: "table", head: ["Drug", "Use", "Notes"], rows: [
      ["Glyceryl trinitrate (nitroglycerin)", "Severe hypertension with fluid overload and pulmonary oedema", "IV up to about 60 µg/min; headache common"],
      ["Sodium nitroprusside", "Rapid reduction of pre- and afterload", "0.5–1.5 µg/kg/min; fast onset, short-acting; protect from light; cyanide toxicity with prolonged use; not first-line"],
      ["Calcium channel blockers", "Hypertension (nicardipine, clevidipine IV infusions; nifedipine, amlodipine oral)", "Hazardous in severe heart failure"],
      ["β-blockers", "Hypertension, tachycardia (esmolol, labetalol)", "Avoid in asthma, heart block, cardiogenic shock"],
    ] },
    { type: "tip", text: "**Lecturer's point:** drugs that raise BP are contraindicated in hypertension, and drugs that lower BP are contraindicated in hypotension. Always check the BP before giving either." },

    { type: "h", text: "3 · Airway drugs: mucolytics and bronchodilators" },
    { type: "explain", line: "Mucolytics reduce the viscosity and elasticity of mucus by breaking disulphide bonds in mucin (classic mucolytics) or breaking down DNA in mucus (dornase alfa).", simple: "They make thick sticky sputum **runny** so it can be coughed up or suctioned. Bronchodilators **open the airway**; mucolytics **clear what is in it**." },
    { type: "table", head: ["Mucolytic", "Use"], rows: [
      ["Acetylcysteine", "Reduces sputum viscosity; anti-inflammatory; chronic bronchitis (also the antidote for paracetamol poisoning)"],
      ["Carbocisteine", "Reduces exacerbations of chronic bronchitis"],
      ["Ambroxol, bromhexine", "Productive cough: break down mucus (common cough syrups)"],
      ["Dornase alfa (Pulmozyme)", "Cystic fibrosis: breaks down sticky DNA in mucus"],
    ] },
    { type: "explain", line: "Indications: COPD, bronchiectasis, cystic fibrosis, mucus hypersecretion. Side effects: GI upset, nausea, vomiting, rarely rashes. Expectorants (e.g. guaifenesin) increase the volume of secretions to ease coughing.", simple: "Mucolytics are generally safe; the main problem is stomach upset. They work best when the patient is well hydrated.", nurse: "Combine with humidification, hydration, chest physiotherapy and suction for the best effect in ventilated patients." },
    { type: "table", head: ["Bronchodilator class", "Examples", "How it works"], rows: [
      ["β₂-agonists", "Salbutamol (= albuterol) short-acting; salmeterol long-acting", "Relax airway smooth muscle"],
      ["Anticholinergics (muscarinic antagonists)", "Ipratropium short-acting; tiotropium long-acting", "Block nerve impulses that narrow the airway"],
      ["Methylxanthines", "Theophylline, aminophylline", "Relax bronchial smooth muscle"],
    ] },
    { type: "explain", line: "Short-acting give quick relief (4–6 h); long-acting are for maintenance (12 h or more). Side effects: tachycardia, tremor, nervousness, dry mouth.", simple: "Salbutamol can also **lower potassium**. Theophylline has a narrow safe range: toxicity causes vomiting, arrhythmias and fits." },

    { type: "h", text: "4 · Analgesics" },
    { type: "explain", line: "Analgesics reduce or eliminate pain without loss of consciousness. Non-opioids: aspirin, paracetamol, nefopam, NSAIDs (diclofenac is linked to myocardial infarction). Opioids: morphine, codeine, dihydrocodeine, pentazocine, pethidine, tramadol, fentanyl, hydromorphone.", simple: "NSAIDs and aspirin block **cyclo-oxygenase**, so less prostaglandin is made (less pain and inflammation). Opioids act on receptors in the brain and spinal cord to block pain signals." },
    { type: "table", head: ["Agent", "Dose (lecture)", "Onset", "Duration"], rows: [
      ["Morphine", "0.01–0.15 mg/kg IV 1–2-hourly; 0.07–0.5 mg/kg/h infusion; 5–10 mg IM/SC 4-hourly", "< 1 min IV; 10–30 min IM", "4–5 h"],
      ["Fentanyl", "0.7–10 µg/kg/h IV infusion", "30 s", "30–60 min"],
      ["Hydromorphone", "10–30 µg/kg IV 1–2-hourly; 7–15 µg/kg/h infusion", "5 min", "3–4 h"],
      ["Ketorolac", "15–30 mg IV 6-hourly", "10 min", "6 h"],
    ] },
    { type: "explain", line: "Pethidine (meperidine) is not recommended in the ICU: short-acting with an active metabolite that accumulates and causes CNS excitation (fits). Regional blocks and epidurals reduce respiratory depression, hypotension, sedation, nausea and gut slowing.", simple: "As pain settles, step down to paracetamol and NSAIDs." },
    { type: "explain", line: "Opioid side effects: nausea, vomiting, constipation, drowsiness; large doses cause respiratory depression and hypotension. Contraindications: respiratory depression, paralytic ileus, raised ICP/head injury, phaeochromocytoma.", simple: "Opioids slow breathing, which raises CO₂ and therefore intracranial pressure; they also slow the gut, worsening ileus.", nurse: "Assess pain with a scale, monitor respiratory rate and sedation score, keep naloxone available, give laxatives, watch BP." },
    { type: "explain", line: "NSAIDs: GI irritation, increased bleeding (antiplatelet), bronchospasm, skin reactions. Aspirin is contraindicated under 16 years and in breastfeeding (Reye's syndrome), peptic ulcer, haemophilia and asthma.", simple: "NSAIDs also harm the kidneys: avoid in dehydration, shock and renal impairment." },

    { type: "h", text: "5 · Sedative-hypnotics" },
    { type: "explain", line: "Sedatives reduce anxiety and calm with little effect on motor or mental function; hypnotics produce drowsiness and sleep. Most sedatives become hypnotic at higher doses.", simple: "Same drug, bigger dose = deeper effect: calm → sleep → anaesthesia → coma." },
    { type: "figure", name: "sedationDose", caption: "Dose-response for sedative-hypnotics (redrawn from the lecture). Benzodiazepines level off; barbiturates keep deepening, so they are more dangerous in overdose." },
    { type: "explain", line: "Benzodiazepines modulate GABA at GABA-A receptors (they need GABA to act); barbiturates can activate the receptor directly. Benzodiazepines are used most in the ICU.", simple: "GABA is the brain's natural \"brake\". Benzodiazepines make the brake stronger." },
    { type: "explain", line: "Common ICU problems: pain, anxiety, agitation and delirium. Delirium is an acute, fluctuating change in mental status with inattention and disorganised thinking or altered consciousness.", simple: "**Treat pain first**: an agitated patient may simply be in pain." },
    { type: "table", head: ["Drug", "Use", "Dose (lecture)", "Onset / duration"], rows: [
      ["Midazolam", "Short-term sedation (< 48–72 h)", "0.02–0.08 mg/kg IV 0.5–2-hourly; 0.04–0.2 mg/kg/h infusion", "2–5 min / 15 min–6 h"],
      ["Propofol", "When rapid wake-up is needed", "5–80 µg/kg/min infusion", "1–2 min / 8–10 min"],
      ["Lorazepam", "Intermittent or long-term sedation", "0.02–0.06 mg/kg IV 2–6-hourly", "5–20 min / 4 h"],
      ["Haloperidol", "Delirium (blocks dopamine)", "0.03–0.15 mg/kg IV 0.5–6-hourly", "3–20 min / > 24 h"],
    ] },
    { type: "explain", line: "Contraindications: respiratory depression, marked neuromuscular weakness (unstable myasthenia gravis), acute pulmonary insufficiency, sleep apnoea, severe liver impairment. Side effects: drowsiness, confusion and ataxia (elderly), amnesia, dependence, paradoxical aggression, hypotension, respiratory depression.", simple: "Elderly patients are more sensitive: smaller doses can cause confusion and falls. Over-sedation prolongs ventilation and ICU stay.", nurse: "Use a sedation score (e.g. RASS) and aim for a calm, rousable patient; daily sedation hold where prescribed; watch BP with propofol; change propofol lines and syringes regularly (lipid supports bacterial growth)." },

    { type: "h", text: "6 · Skeletal muscle relaxants" },
    { type: "explain", line: "Two groups: neuromuscular blockers (paralysis for surgery and ICU) and spasmolytics (reduce spasticity, e.g. dantrolene, baclofen).", simple: "Neuromuscular blockers paralyse every muscle, **including the breathing muscles**, so the patient must be ventilated." },
    { type: "explain", line: "Non-depolarising (competitive) relaxants compete with acetylcholine at the neuromuscular junction; reversed by anticholinesterases such as neostigmine. Aminosteroids: pancuronium, rocuronium, vecuronium. Benzylisoquinoliniums: atracurium, cisatracurium, mivacurium.", simple: "Uses: intubation (relax the vocal cords), allow light anaesthesia with a relaxed abdomen, and in the ICU to help ventilation in severe ARDS or tetanus." },
    { type: "table", head: ["Agent", "Bolus dose", "Onset", "Duration"], rows: [
      ["Pancuronium", "0.06–0.1 mg/kg", "2–5 min", "90–100 min"],
      ["Vecuronium", "0.08–0.1 mg/kg IV", "3–5 min", "35–45 min"],
    ] },
    { type: "explain", line: "Side effects: histamine release (flushing), hypotension, tachycardia, bronchospasm, rarely anaphylactoid reactions. Contraindication in the lecture: renal impairment.", simple: "Pancuronium and vecuronium are cleared by the kidneys and liver and build up in failure. Atracurium and cisatracurium break down in the blood, so they are preferred in kidney or liver failure.", nurse: "**A paralysed patient can still feel and hear.** Always give sedation and analgesia with a relaxant; protect the eyes (tape, lubricant); turn and position; keep ventilator alarms on; never leave a paralysed patient unobserved." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Name four drugs used to raise BP in the ICU and one indication each.", "Noradrenaline (septic shock), adrenaline (anaphylaxis/arrest), dobutamine (cardiogenic shock), dopamine (cardiogenic shock after MI or cardiac surgery), milrinone (inotropic support)."],
      ["Name four drugs used to lower BP in the ICU.", "Glyceryl trinitrate, sodium nitroprusside, calcium channel blockers (nicardipine, clevidipine), β-blockers (esmolol, labetalol)."],
      ["Differentiate mucolytics from bronchodilators with examples.", "Mucolytics thin mucus by breaking disulphide bonds or DNA (acetylcysteine, carbocisteine, ambroxol, bromhexine, dornase alfa). Bronchodilators relax bronchial muscle to widen airways (salbutamol, salmeterol, ipratropium, tiotropium, theophylline)."],
      ["Why is pethidine not recommended in the ICU?", "Short duration of action and an active metabolite (norpethidine) that accumulates and causes CNS excitation and seizures."],
      ["State four contraindications to opioid analgesics.", "Acute respiratory depression, paralytic ileus, raised ICP/head injury, phaeochromocytoma."],
      ["Which sedative is preferred when rapid awakening is needed, and which for delirium?", "Propofol for rapid awakening; haloperidol for delirium."],
      ["How do non-depolarising muscle relaxants work and how are they reversed?", "They compete with acetylcholine at nicotinic receptors on the neuromuscular end-plate; reversed by anticholinesterases such as neostigmine."],
      ["What nursing care does a patient on a neuromuscular blocker need?", "Mechanical ventilation with alarms on, adequate sedation and analgesia (awareness risk), eye protection, pressure-area care and positioning, airway suction, continuous monitoring, never left unattended."],
    ] },
  ],
};
