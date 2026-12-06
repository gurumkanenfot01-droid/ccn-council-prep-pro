// Delirium in CCU and attempted suicide: CCU management, explained from the JUTH psychiatry lectures.
export const DELIRIUM_SUICIDE_LESSON = {
  id: "delirium-attempted-suicide-ccu-explained",
  title: "Delirium and attempted suicide in the CCU explained",
  summary: "Types, risk factors, features, causes and nursing care of delirium; definitions, epidemiology, risk factors and triggers of suicide, and CCU care after an attempt, with dignity and respect.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Both lectures are by the JUTH consultant psychiatrist. The slides are brief, so each point is explained in simple words with what the ICU nurse does." },
    { type: "key", items: [["Delirium onset", "sudden (hours to days)"], ["Delirium course", "fluctuates"], ["Suicide", "1 death every 40 seconds"], ["Attempts per suicide", "≥ 25"], ["Peak suicide age", "15 – 44 years"]] },

    { type: "h", text: "1 · Delirium" },
    { type: "explain", line: "Delirium is an acute, fluctuating disturbance of attention and awareness with disorganised thinking, caused by a medical condition.", simple: "The brain is temporarily \"failing\" because the body is sick. Unlike dementia, it starts **suddenly**, **comes and goes** during the day, and is usually **reversible** if the cause is treated." },
    { type: "table", head: ["Type", "What you see"], rows: [
      ["Hyperactive", "Agitated, restless, pulling at lines and tubes, shouting, hallucinating"],
      ["Hypoactive", "Quiet, drowsy, withdrawn: the **most often missed** and has the worst outcome"],
      ["Mixed", "Swings between the two"],
    ] },
    { type: "explain", line: "Delirium is very common in ICU patients and is linked to longer stay, more complications, later cognitive problems and higher mortality.", simple: "Every day of delirium in the ICU increases the risk of death and of long-term memory problems." },
    { type: "explain", line: "Risk factors: bladder catheter, iatrogenic events, three or more medications, malnutrition, physical restraints (plus old age, dementia, severe illness, sedatives, sleep loss).", simple: "**Causes (\"I WATCH DEATH\"):** Infection, Withdrawal (alcohol, drugs), Acute metabolic (sodium, glucose, kidney, liver), Trauma, CNS disease, Hypoxia, Deficiencies (thiamine), Endocrine, Acute vascular (stroke, shock), Toxins/drugs (sedatives, anticholinergics, opioids), Heavy metals." },
    { type: "explain", line: "Features: sudden change in behaviour; difficulty focusing, sustaining or shifting attention; disorientation; memory problems; illusions; transient hallucinations; agitation; violence; self-harm; mood changes.", simple: "**Inattention** is the key sign: the patient cannot keep their attention on you (e.g. cannot count backwards from 10)." },
    { type: "explain", line: "Pathophysiology: reversible impairment of brain oxidative metabolism, neurotransmitter imbalance (dopamine excess, acetylcholine deficiency, GABA, noradrenaline) and inflammatory markers (CRP, IL-1, TNF).", simple: "Too much dopamine and too little acetylcholine: this is why **haloperidol** (blocks dopamine) can help and **anticholinergic** drugs make it worse." },
    { type: "explain", line: "Assessment uses a structured tool such as the CAM-ICU (Confusion Assessment Method for the ICU).", simple: "CAM-ICU: delirium if there is (1) acute change or fluctuation **and** (2) inattention **plus** either (3) disorganised thinking or (4) altered level of consciousness." },
    { type: "list", items: [
      "**Treat the cause:** check oxygen, glucose, electrolytes, infection, pain, urinary retention, constipation, drug list.",
      "**Quiet environment;** avoid sudden and frequent changes of caregivers.",
      "**Reorientation:** clocks, calendars, family pictures; glasses and hearing aids; daylight by day, darkness and quiet at night.",
      "**Fluid and nutrition management;** early mobilisation; remove catheters and lines as soon as possible.",
      "**Avoid physical restraints** (they worsen delirium and cause injury).",
      "**Explain every procedure gently and patiently**, even if the patient seems not to understand.",
      "**Drugs only if needed** for safety (e.g. low-dose haloperidol as prescribed); minimise benzodiazepines (except in alcohol withdrawal).",
    ] },

    { type: "h", text: "2 · Attempted suicide" },
    { type: "table", head: ["Term", "Meaning"], rows: [
      ["Suicide", "From Latin \"self-murder\": an act with a fatal outcome carried out by a person expecting that outcome"],
      ["Suicidal behaviour", "A continuum from thoughts to plans to attempts"],
      ["Suicide attempt", "A \"failed suicide\": self-injury with intent to die"],
      ["Deliberate self-harm", "Self-injury without intent to die"],
      ["Chronic/indirect suicide", "Slow self-destruction, e.g. heavy drinking, refusing treatment"],
    ] },
    { type: "explain", line: "Every 40 seconds a person dies by suicide; it is under-reported; a leading cause of death at 14–29 years; at least 25 attempts for every suicide; up to 50% saw their doctor in the month before.", simple: "Many people give warning signs. **Asking directly about suicidal thoughts does not put the idea in their head**; it can save a life." },
    { type: "explain", line: "Risk factors: gender (men complete more, women attempt more), age 15–44 (rare before puberty), less common in strongly religious communities, single, widowed or divorced; previous attempt, mental illness (depression, schizophrenia), substance use, chronic illness, hopelessness.", simple: "Triggers: relationship break-up, financial loss, exam failure, bereavement, shame, conflict, abuse." },
    { type: "image", src: "/learning/suicide-stress-diathesis.jpg", caption: "Stress-diathesis model (from the lecture): a vulnerable person (genes, childhood trauma, psychiatric disorder) plus stress (financial, marital, illness) leads to suicidal behaviour." },
    { type: "explain", line: "In Nigeria, attempted suicide has been treated as a crime, and suicide carries strong stigma.", simple: "Families may hide attempts; patients feel shame. The nurse's attitude must be **non-judgemental**." },

    { type: "h", text: "3 · CCU management after an attempt" },
    { type: "explain", line: "Drug overdose/poisoning: treatment depends on the drug, dose and timing; gastric lavage and activated charcoal within about an hour (up to 2–4 h); not in corrosive poisoning; avoid in infants.", simple: "See the **Drug overdose and poisoning** lesson for antidotes and decontamination." },
    { type: "table", head: ["Drug", "Management (lecture)"], rows: [
      ["Paracetamol (acetaminophen)", "N-acetylcysteine"],
      ["Barbiturates", "Drowsy but breathing and swallowing: observe. Not breathing: ventilate, monitor vitals, activated charcoal"],
      ["Benzodiazepines", "Gastric lavage/charcoal; flumazenil reverses sedation in severe cases (can cause withdrawal and seizures)"],
      ["Insecticides (organophosphates)", "Atropine and pralidoxime"],
    ] },
    { type: "list", items: [
      "**ABCDE first;** treat the physical injury or poisoning.",
      "**Safety:** remove sharps, belts, cords and medicines from the bedside; close observation (one-to-one if high risk); never leave alone in the bathroom.",
      "**Dignity and respect:** no blame, gossip or jokes; privacy; listen.",
      "**Psychiatric review** before discharge for every patient; assess ongoing risk.",
      "**Involve family** (with consent) and plan follow-up and support.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define delirium and name its three types.", "An acute, fluctuating disturbance of attention and awareness with disorganised thinking due to a medical cause. Types: hyperactive, hypoactive, mixed."],
      ["List five risk factors for delirium in the ICU.", "Bladder catheter, iatrogenic events, three or more medications, malnutrition, physical restraints; also old age, dementia, sedatives, sleep deprivation, severe illness."],
      ["Describe the nursing care of a delirious ICU patient.", "Treat the cause; quiet environment; consistent caregivers; reorientation with clocks, calendars, family photos; glasses and hearing aids; sleep-wake cycle; fluids and nutrition; early mobilisation; avoid restraints; explain procedures gently; medication only as prescribed for safety."],
      ["Differentiate suicide attempt from deliberate self-harm.", "A suicide attempt is self-injury with intent to die (a failed suicide); deliberate self-harm is self-injury without intent to die."],
      ["State five risk factors for suicide.", "Previous attempt, depression or other mental illness, substance misuse, age 15–44, being single/widowed/divorced, male sex (completed suicide), chronic illness, hopelessness, recent loss or stress."],
      ["Outline the CCU care of a patient after a suicide attempt by overdose.", "ABCDE resuscitation, decontamination (lavage/charcoal within time limits, not for corrosives), specific antidotes, monitoring and organ support; a safe environment and close observation; non-judgemental care with dignity; psychiatric assessment and family involvement before discharge."],
    ] },
  ],
};
