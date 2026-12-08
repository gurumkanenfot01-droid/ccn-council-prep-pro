// Lessons filling the remaining gaps in the CCN curriculum (from the full
// curriculum booklet): CCN 412 pulmonary, cardiac and neurology units; CCN 413
// nursing theories; CCN 421 family stress, adrenal crisis, obesity, infection
// and emergency procedures; CCN 422 haematological and viral diseases; CCN 423
// obstetric emergencies.

export const PULMONARY_LESSON = {
  id: "pulmonary-disorders-ards-niv-explained",
  title: "Pulmonary disorders, ARDS, BiPAP and capnography explained",
  summary: "CCN 412 Units I–II: pulmonary oedema, pulmonary embolism, pulmonary hypertension, emphysema/COPD, tension pneumothorax and haemothorax, respiratory failure, BiPAP, ARDS, ventilator modes, intubating the trauma patient and end-tidal CO₂ waveforms.",
  minutes: 20,
  blocks: [
    { type: "p", text: "These are the chest emergencies you will nurse most often in ICU. Each one is explained in simple words with **what the nurse does**." },
    { type: "key", items: [["Type 1 failure", "PaO₂ < 8 kPa, normal/low CO₂"], ["Type 2 failure", "PaO₂ < 8 kPa + PaCO₂ > 6.5 kPa"], ["ARDS", "P/F ≤ 300 on PEEP ≥ 5"], ["Normal ETCO₂", "35–45 mmHg"], ["COPD SpO₂", "88–92%"]] },

    { type: "h", text: "1 · Respiratory failure" },
    { type: "table", head: ["Type", "Blood gas", "Typical causes"], rows: [
      ["Type 1 (hypoxaemic)", "Low PaO₂, normal or low PaCO₂", "Pneumonia, pulmonary oedema, ARDS, PE"],
      ["Type 2 (hypercapnic)", "Low PaO₂ and high PaCO₂", "COPD, severe asthma (tiring), opioids, neuromuscular weakness (GBS, myasthenia), chest wall injury"],
    ] },
    { type: "explain", line: "Type 2 failure means the lungs are not moving enough air to blow off CO₂.", simple: "Oxygen alone will not fix a type 2 problem — the patient needs help with **breathing** (BiPAP or ventilation).", nurse: "Watch for drowsiness, flapping tremor, headache and warm hands: signs of rising CO₂." },

    { type: "h", text: "2 · Pulmonary disorders" },
    { type: "table", head: ["Condition", "Key signs", "Main treatment"], rows: [
      ["Pulmonary oedema", "Breathlessness, orthopnoea, crackles, pink frothy sputum", "Sit up, O₂/CPAP, furosemide, nitrates, treat the cause (heart failure, fluid overload)"],
      ["Pulmonary embolism", "Sudden breathlessness, pleuritic chest pain, tachycardia, hypoxia, haemoptysis; collapse if massive", "O₂, anticoagulation (heparin/LMWH), thrombolysis if massive with shock; CT pulmonary angiogram"],
      ["Pulmonary hypertension", "Breathlessness, right heart failure (oedema, raised JVP)", "Treat the cause (COPD, heart disease, chronic PE); avoid hypoxia and acidosis"],
      ["Emphysema / COPD", "Barrel chest, pursed-lip breathing, air trapping", "Controlled O₂ (Venturi), bronchodilators, steroids, antibiotics if infected, BiPAP"],
      ["Tension pneumothorax", "Severe distress, absent breath sounds one side, trachea pushed away, hypotension, distended neck veins", "Immediate needle decompression, then chest drain — do not wait for X-ray"],
      ["Haemothorax", "Dull to percussion, reduced breath sounds, shock", "Chest drain; ≥ 1500 ml at once or continuing bleeding → thoracotomy"],
    ] },
    { type: "explain", line: "Virchow's triad: stasis of blood, damage to the vessel wall, and hypercoagulability.", simple: "These three cause the clots that travel to the lungs (PE) — ICU patients often have all three.", nurse: "Prevent PE: early mobilisation, leg exercises, compression stockings and prophylactic LMWH as prescribed." },

    { type: "h", text: "3 · BiPAP (non-invasive ventilation)" },
    { type: "explain", line: "BiPAP gives a higher pressure when breathing in (IPAP) and a lower pressure when breathing out (EPAP) through a tight mask.", simple: "IPAP helps the patient take a bigger breath and blow off CO₂; EPAP keeps the alveoli open and improves oxygen.", nurse: "Fit the mask well (protect the nose bridge), check ABG after 1 hour, watch for vomiting and gastric distension." },
    { type: "list", items: [
      "**Benefits:** less work of breathing, better CO₂ clearance, can **avoid intubation**, fewer ventilator-associated infections.",
      "**Best for:** COPD exacerbation with respiratory acidosis (pH < 7.35, high CO₂); cardiogenic pulmonary oedema (CPAP).",
      "**Avoid if:** cannot protect the airway (unconscious), vomiting, facial trauma, untreated pneumothorax, severe shock.",
    ] },

    { type: "h", text: "4 · ARDS" },
    { type: "explain", line: "ARDS (Berlin): onset within one week of a known cause, bilateral infiltrates on chest X-ray not fully explained by heart failure, and P/F ratio ≤ 300 mmHg on PEEP ≥ 5.", simple: "The lungs become leaky and stiff from widespread inflammation (sepsis, pneumonia, trauma, pancreatitis, aspiration, massive transfusion). Severity: mild 200–300, moderate 100–200, severe ≤ 100." },
    { type: "list", items: [
      "**Lung-protective ventilation:** tidal volume 6 ml/kg ideal body weight, plateau pressure < 30 cmH₂O, adequate PEEP.",
      "**Prone positioning** for moderate–severe ARDS (P/F < 150) — protect eyes, face, tubes and pressure points.",
      "**Conservative fluids** once shock is controlled; treat the cause; sedation and sometimes muscle relaxants.",
    ] },
    { type: "explain", line: "On pressure-control ventilation (PCV) the pressure is fixed and the tidal volume changes as the lungs change.", simple: "If the lungs get stiffer or secretions build up, the patient receives a **smaller breath without any pressure alarm**.", nurse: "Watch exhaled tidal volume and minute volume alarms closely on PCV; suction and report falling volumes." },

    { type: "h", text: "5 · Ventilator modes and the intubated patient" },
    { type: "table", head: ["Mode", "How it works"], rows: [
      ["AC / CMV (assist-control)", "Every breath — set or triggered by the patient — is a full set breath"],
      ["SIMV", "A set number of mandatory breaths, synchronised with the patient; spontaneous breaths in between (often with pressure support)"],
      ["PCV", "A set pressure for a set time; volume varies with lung compliance"],
    ] },
    { type: "list", items: [
      "**Intubating a trauma patient:** assume a full stomach and a neck injury — rapid sequence induction with **manual in-line stabilisation** of the cervical spine.",
      "**Call the doctor at once** for: falling SpO₂, sudden loss of the ETCO₂ trace, a high-pressure alarm you cannot fix, hypotension, a displaced or blocked tube, or new agitation.",
    ] },

    { type: "h", text: "6 · End-tidal CO₂ (capnography)" },
    { type: "table", head: ["What you see", "Likely cause"], rows: [
      ["Sudden loss of the trace", "Disconnection, extubation, blocked tube, cardiac arrest"],
      ["No trace after intubation", "Oesophageal intubation — remove the tube"],
      ["Gradually rising ETCO₂", "Hypoventilation, fever, malignant hyperthermia"],
      ["Falling ETCO₂", "Hyperventilation, falling cardiac output, pulmonary embolism"],
      ["\"Shark-fin\" upslope", "Bronchospasm, COPD (obstructed airways)"],
      ["Sudden rise during CPR", "Return of spontaneous circulation"],
    ] },
    { type: "tip", text: "Benefits of ETCO₂ monitoring: confirms tube position, detects disconnection and apnoea instantly, guides ventilation, and shows the quality of CPR." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate type 1 and type 2 respiratory failure.", "Type 1: low PaO₂ with normal or low PaCO₂ (oxygenation failure, e.g. pneumonia, oedema). Type 2: low PaO₂ with raised PaCO₂ (ventilatory failure, e.g. COPD, neuromuscular weakness)."],
      ["List the signs and immediate management of tension pneumothorax.", "Severe distress, absent breath sounds on one side, tracheal deviation away, hypotension, distended neck veins; immediate needle decompression then chest drain, without waiting for X-ray."],
      ["State the benefits and contraindications of BiPAP.", "Benefits: reduced work of breathing, CO₂ clearance, avoids intubation and VAP. Contraindications: unprotected airway, vomiting, facial trauma, untreated pneumothorax, haemodynamic instability."],
      ["Define ARDS and outline its ventilation strategy.", "Acute (within a week) bilateral infiltrates not explained by heart failure with P/F ≤ 300 on PEEP ≥ 5. Tidal volume 6 ml/kg IBW, plateau < 30 cmH₂O, adequate PEEP, prone positioning when severe, conservative fluids."],
      ["Interpret a sudden loss of the ETCO₂ waveform in a ventilated patient.", "Disconnection, accidental extubation, complete tube blockage or cardiac arrest — check the patient and circuit immediately."],
    ] },
  ],
};

export const CARDIAC_LESSON = {
  id: "cardiac-disorders-pac-iabp-explained",
  title: "Cardiac disorders, heart blocks, pacemakers, IABP and the PA catheter explained",
  summary: "CCN 412 Unit III: preload, afterload and contractility, angina and MI, heart failure, heart sounds and murmurs, ECG basics and heart blocks, pacemakers, the intra-aortic balloon pump, the Swan-Ganz catheter and its values, and comparing vasopressors.",
  minutes: 22,
  blocks: [
    { type: "p", text: "Cardiac care in ICU is about keeping enough blood flowing to the organs. These are the facts examiners ask about most." },
    { type: "key", items: [["PR interval", "0.12–0.20 s"], ["QRS", "< 0.12 s"], ["CVP / RA", "2–6 mmHg"], ["PAWP", "6–12 mmHg"], ["Cardiac index", "2.5–4 L/min/m²"]] },

    { type: "h", text: "1 · What sets cardiac output" },
    { type: "table", head: ["Determinant", "Meaning", "Increase with", "Reduce with"], rows: [
      ["Preload", "Stretch of the ventricle before it contracts (filling)", "IV fluids", "Diuretics, nitrates"],
      ["Afterload", "Resistance the ventricle pushes against (SVR)", "Vasopressors", "Vasodilators"],
      ["Contractility", "Strength of contraction", "Inotropes (dobutamine, adrenaline)", "Beta-blockers, acidosis, hypoxia"],
    ] },

    { type: "h", text: "2 · Angina, MI and heart failure" },
    { type: "list", items: [
      "**Stable angina:** chest pain on exertion, relieved by rest/GTN. **Unstable angina:** at rest or worsening — an emergency.",
      "**MI:** ischaemic chest pain with raised **troponin**; STEMI shows ST elevation → urgent reperfusion (PCI or thrombolysis).",
      "**First care:** aspirin 300 mg, oxygen only if SpO₂ < 94%, GTN, morphine for pain, continuous ECG, IV access, reperfusion.",
      "**Left heart failure:** breathlessness, orthopnoea, crackles. **Right heart failure:** leg oedema, raised JVP, enlarged liver.",
      "**Heart failure care:** sit up, O₂, diuretics, fluid restriction, **daily weight**, strict fluid balance.",
    ] },

    { type: "h", text: "3 · Heart sounds and murmurs" },
    { type: "table", head: ["Sound", "Meaning"], rows: [
      ["S1 \"lub\"", "Mitral and tricuspid valves closing (start of systole)"],
      ["S2 \"dub\"", "Aortic and pulmonary valves closing (start of diastole)"],
      ["S3", "Rapid filling of a dilated ventricle — heart failure (normal in the young)"],
      ["S4", "Atrium pushing into a stiff ventricle — hypertension, ischaemia"],
      ["Systolic murmur (between S1 and S2)", "Aortic stenosis, mitral regurgitation"],
      ["Diastolic murmur (after S2)", "Aortic regurgitation, mitral stenosis"],
    ] },

    { type: "h", text: "4 · ECG basics and heart blocks" },
    { type: "explain", line: "Rate = 300 ÷ number of large squares between R waves; normal PR 0.12–0.20 s (3–5 small squares); QRS under 0.12 s.", simple: "A long PR means slow conduction from atria to ventricles; a wide QRS means slow conduction through the ventricles.", nurse: "Always look at the patient first: a strange trace may be a loose lead." },
    { type: "table", head: ["Block", "ECG", "Risk / action"], rows: [
      ["1st degree", "PR > 0.20 s, every P followed by QRS", "Usually benign; observe"],
      ["2nd degree Mobitz I (Wenckebach)", "PR gets longer and longer, then a QRS is dropped", "Often benign; observe"],
      ["2nd degree Mobitz II", "Constant PR with sudden dropped QRS", "Can progress to complete block → prepare pacing"],
      ["3rd degree (complete)", "P waves and QRS complexes unrelated; slow escape rhythm", "Atropine, transcutaneous then transvenous pacing"],
    ] },

    { type: "h", text: "5 · Pacemakers" },
    { type: "list", items: [
      "**Temporary:** transcutaneous (pads) or transvenous wire; **permanent:** implanted.",
      "**Failure to capture:** pacing spike with no QRS after it → check connections, increase output, call the doctor.",
      "**Failure to sense:** spikes fire regardless of the patient's own beats.",
      "Keep wires dry and insulated (microshock), check the box battery and settings each shift; avoid MRI unless the device is compatible.",
    ] },

    { type: "h", text: "6 · Intra-aortic balloon pump (IABP)" },
    { type: "explain", line: "A balloon in the descending aorta inflates in diastole (at the dicrotic notch) and deflates just before systole.", simple: "Inflating in diastole pushes blood back into the **coronary arteries**; deflating just before the heart beats **lowers afterload**, so the weak heart pumps more easily.", nurse: "Check the leg below the insertion site (pulses, colour, warmth), keep the leg straight, watch the left radial pulse and urine output (balloon moving up or down), check timing and anticoagulation." },
    { type: "list", items: [
      "**Indications:** cardiogenic shock, unstable angina before surgery, complications of MI.",
      "**Contraindications:** aortic regurgitation, aortic dissection, severe peripheral vascular disease.",
    ] },

    { type: "h", text: "7 · Pulmonary artery (Swan-Ganz) catheter" },
    { type: "explain", line: "The catheter is floated with its balloon inflated through the right atrium and right ventricle into the pulmonary artery, then wedged to measure left-sided filling.", simple: "Each chamber has its own waveform, so the nurse watches the trace change: RA → RV (tall) → PA (dicrotic notch) → wedge (flat).", nurse: "Have the patient on continuous ECG (ventricular ectopics as it passes the RV), inflate with no more than 1.5 ml air, and **never leave the balloon wedged**." },
    { type: "table", head: ["Measurement", "Normal"], rows: [
      ["Right atrial / CVP", "2–6 mmHg"],
      ["Right ventricle", "15–25 / 0–8 mmHg"],
      ["Pulmonary artery", "15–25 / 8–15 mmHg"],
      ["Wedge (PAWP)", "6–12 mmHg"],
      ["Cardiac output", "4–8 L/min"],
      ["Cardiac index", "2.5–4 L/min/m²"],
      ["SVR", "800–1200 dyn·s·cm⁻⁵"],
    ] },
    { type: "table", head: ["Problem", "Action"], rows: [
      ["Trace looks wedged without inflating (spontaneous wedge)", "Catheter has migrated — pull back as per policy, call the doctor (risk of lung infarction)"],
      ["Damped (flat) trace", "Check for air, clot, kinks; flush; check the transducer level and pressure bag (300 mmHg)"],
      ["Blood in the balloon port or no resistance on inflation", "Balloon rupture — do not reinflate, label and report"],
    ] },
    { type: "tip", text: "**Comparing vasopressors:** noradrenaline (mainly α) raises SVR and MAP — first choice in septic shock; dobutamine (β₁) raises cardiac output and may lower BP — used for a failing heart." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define preload, afterload and contractility.", "Preload: ventricular stretch/filling before contraction; afterload: resistance against which the ventricle ejects (SVR); contractility: the intrinsic strength of contraction."],
      ["Differentiate Mobitz I from Mobitz II heart block.", "Mobitz I: progressive PR lengthening then a dropped beat, usually benign. Mobitz II: constant PR with sudden dropped beats, may progress to complete block and needs pacing."],
      ["Explain how the IABP helps the failing heart.", "Inflation in diastole increases coronary perfusion; deflation just before systole reduces afterload, decreasing cardiac work and increasing output."],
      ["State the normal PA wedge pressure and the danger of a permanently wedged catheter.", "6–12 mmHg; a catheter left wedged can cause pulmonary infarction or artery rupture."],
      ["List the nursing care of a patient with an IABP.", "Limb perfusion checks below the insertion site, keep the leg straight, monitor left radial pulse and urine output for migration, check timing, monitor anticoagulation and bleeding, haemodynamic monitoring."],
    ] },
  ],
};

export const NEURO_TEN_LESSON = {
  id: "neuro-emergencies-gbs-myasthenia-ten-explained",
  title: "Head injury, haematomas, GBS, myasthenia and TEN explained",
  summary: "CCN 412 Unit V and TENS: head injury grading and secondary injury, the Monro–Kellie doctrine and Cushing's triad, extradural vs subdural haematoma, ICP monitors, EVD and Licox, meningeal signs, Babinski and reflexes, stroke, Guillain–Barré syndrome, myasthenia gravis, and toxic epidermal necrolysis.",
  minutes: 20,
  blocks: [
    { type: "p", text: "The brain cannot store oxygen, and the skull cannot stretch. Neuro nursing is about **preventing the second injury** — hypoxia, low BP and rising pressure." },
    { type: "key", items: [["Severe head injury", "GCS ≤ 8"], ["Normal ICP", "5–15 mmHg"], ["Treat ICP", "> 20–22 mmHg"], ["CPP target", "60–70 mmHg"], ["GBS ventilate", "VC < 15–20 ml/kg"]] },

    { type: "h", text: "1 · Head injury" },
    { type: "table", head: ["Grade", "GCS"], rows: [["Mild", "13–15"], ["Moderate", "9–12"], ["Severe", "≤ 8 → secure the airway"]] },
    { type: "explain", line: "Primary injury happens at impact; secondary injury follows from hypoxia, hypotension, raised ICP, fever, seizures and abnormal glucose.", simple: "We cannot undo the first injury, but nursing can **prevent the second**.", nurse: "Keep SpO₂ > 94%, MAP up, head up 30° with the neck straight, normal CO₂, normal temperature and glucose; watch pupils and GCS hourly." },
    { type: "explain", line: "Monro–Kellie doctrine: the skull holds a fixed volume of brain (~80%), blood (~10%) and CSF (~10%); if one increases, another must decrease or pressure rises.", simple: "At first CSF and venous blood are squeezed out; once that reserve is used up, a small extra volume makes ICP **shoot up**." },
    { type: "warn", text: "**Cushing's triad** — rising BP with wide pulse pressure, slowing pulse, irregular breathing — is a late sign of brain herniation. Call for help immediately." },

    { type: "h", text: "2 · Haematomas" },
    { type: "table", head: ["", "Extradural (epidural)", "Subdural"], rows: [
      ["Bleeding from", "Middle meningeal artery (temporal fracture)", "Torn bridging veins"],
      ["Who", "Young adults after a blow", "Elderly, alcoholics, anticoagulated; acute or chronic"],
      ["Course", "**Lucid interval** then rapid deterioration", "Gradual confusion, headache, drowsiness"],
      ["CT shape", "Lens-shaped (biconvex)", "Crescent-shaped"],
      ["Treatment", "Urgent surgical evacuation", "Surgery (burr holes/craniotomy) if large or symptomatic"],
    ] },

    { type: "h", text: "3 · Monitoring the brain" },
    { type: "list", items: [
      "**Intraventricular drain (EVD):** gold standard ICP monitor and can drain CSF. Keep the drip chamber at the prescribed height (zero at the tragus), **clamp before moving the patient**, record CSF colour and volume, strict asepsis.",
      "**Intraparenchymal monitor:** a probe in brain tissue (cannot drain CSF).",
      "**Licox:** measures brain tissue oxygen (PbtO₂, normal > 20 mmHg) and temperature.",
      "**Meningeal signs:** neck stiffness, Kernig's sign, Brudzinski's sign, photophobia.",
      "**Babinski sign:** big toe goes up when the sole is stroked = upper motor neurone lesion (normal under 1 year).",
      "**Deep tendon reflexes** graded 0 (absent) to 4+ (clonus); 2+ is normal.",
    ] },
    { type: "explain", line: "Stroke: CT first to separate ischaemic from haemorrhagic stroke.", simple: "Clot-busting thrombolysis helps **only ischaemic** stroke (within about 4.5 hours) and is dangerous in a bleed.", nurse: "Nil by mouth until a swallow screen is passed; monitor BP, glucose, GCS and pupils." },

    { type: "h", text: "4 · Guillain–Barré syndrome and myasthenia gravis" },
    { type: "explain", line: "Guillain–Barré syndrome: an immune attack on peripheral nerves, often after an infection, causing ascending symmetrical weakness and loss of reflexes.", simple: "Weakness climbs from the legs upwards and can reach the breathing muscles.", nurse: "Measure vital capacity regularly — prepare for ventilation if it falls below 15–20 ml/kg; watch for unstable BP and heart rate (autonomic); DVT prevention, pressure care, communication aids. Treatment: IV immunoglobulin or plasma exchange." },
    { type: "explain", line: "Myasthenia gravis: antibodies block acetylcholine receptors at the neuromuscular junction, causing weakness that worsens with use (ptosis, double vision, difficulty swallowing).", simple: "A **myasthenic crisis** (too little drug or infection) and a **cholinergic crisis** (too much pyridostigmine: salivation, sweating, small pupils, diarrhoea) both cause breathing failure.", nurse: "Give pyridostigmine on time, monitor breathing and swallowing, avoid drugs that worsen weakness (aminoglycosides, magnesium; muscle relaxants with care). Crisis: ventilation, IVIG or plasma exchange." },

    { type: "h", text: "5 · Toxic epidermal necrolysis (TEN — the curriculum's \"TENS\")" },
    { type: "explain", line: "TEN is a severe, usually drug-induced reaction in which the skin and mucous membranes die and peel off; Stevens–Johnson syndrome is the milder form.", simple: "Skin detachment: SJS < 10% of body surface, overlap 10–30%, TEN > 30%. **Nikolsky sign:** skin slides off with gentle pressure. Common causes: sulphonamides (co-trimoxazole), anticonvulsants (carbamazepine, phenytoin, lamotrigine), allopurinol, nevirapine.", nurse: "**Stop the drug**, nurse like a major burn: fluids, warmth, non-adherent dressings, strict asepsis, eye and mouth care, nutrition, pain relief, eye specialist review." },
    { type: "list", items: [
      "**NANDA diagnoses for TEN:** impaired skin integrity; risk for infection; deficient fluid volume; acute pain; imbalanced nutrition; risk for hypothermia; impaired oral mucous membrane; disturbed body image.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Explain the Monro–Kellie doctrine.", "The skull contains a fixed volume of brain, blood and CSF; an increase in one must be compensated by a decrease in the others, otherwise intracranial pressure rises."],
      ["Differentiate extradural from subdural haematoma.", "Extradural: arterial (middle meningeal), lucid interval then rapid deterioration, lens-shaped on CT. Subdural: venous (bridging veins), gradual in elderly/alcoholics/anticoagulated, crescent-shaped on CT."],
      ["What is Cushing's triad?", "Hypertension with widened pulse pressure, bradycardia and irregular respiration — a late sign of raised ICP and herniation."],
      ["Which observation guides ventilation in Guillain–Barré syndrome?", "Vital capacity; ventilation is considered when it falls below about 15–20 ml/kg (or with bulbar weakness/hypoxia)."],
      ["Differentiate myasthenic from cholinergic crisis.", "Myasthenic: under-treatment or infection, weakness improves with anticholinesterase. Cholinergic: overdose of anticholinesterase, with salivation, sweating, miosis, diarrhoea and weakness."],
      ["Outline the nursing care of toxic epidermal necrolysis.", "Stop the causative drug; burns-type care: fluids, warmth, non-adherent dressings, asepsis, eye and mouth care, nutrition and analgesia, monitoring for infection."],
    ] },
  ],
};

export const OBSTETRIC_EMERG_LESSON = {
  id: "obstetric-emergencies-critical-care-explained",
  title: "Obstetric emergencies in critical care explained",
  summary: "CCN 423: hyperemesis gravidarum, ectopic pregnancy, maternal collapse, polyhydramnios, growth restriction, hypotension in pregnancy, placenta praevia vs abruption, premature rupture of membranes, cervical incompetence, rhesus incompatibility and puerperal sepsis.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Two patients are at risk in every obstetric emergency. **Resuscitate the mother** — it is the best treatment for the baby too. (Pre-eclampsia/eclampsia and postpartum haemorrhage are in the library topics 13 and 16.)" },
    { type: "key", items: [["Left tilt", "from ≈ 20 weeks"], ["Anti-D", "within 72 h"], ["Perimortem CS", "within 4–5 min of arrest"], ["Steroids for baby", "< 34–35 weeks"]] },

    { type: "h", text: "1 · Pregnancy" },
    { type: "table", head: ["Condition", "Key features", "Management"], rows: [
      ["Hyperemesis gravidarum", "Severe vomiting, > 5% weight loss, dehydration, ketones", "IV fluids, antiemetics, **thiamine before glucose** (prevents Wernicke's), electrolytes, VTE prophylaxis"],
      ["Ectopic pregnancy", "Missed period, lower abdominal pain, vaginal bleeding, shoulder-tip pain; collapse if ruptured", "βhCG + transvaginal scan; ruptured = resuscitate and theatre; anti-D if Rh-negative"],
      ["Polyhydramnios", "Too much amniotic fluid (deepest pool ≥ 8 cm); diabetes, twins, fetal anomalies (oesophageal atresia)", "Watch for cord prolapse, preterm labour, malpresentation, PPH"],
      ["Growth restriction (IUGR)", "Estimated fetal weight < 10th centile; placental insufficiency, pre-eclampsia, smoking, infection", "Doppler and growth monitoring; timing of delivery"],
      ["Hypotension in pregnancy", "Supine (aortocaval compression), haemorrhage, sepsis, anaphylaxis, spinal anaesthesia", "Left lateral tilt first, then treat the cause"],
    ] },
    { type: "explain", line: "Maternal collapse: think of the usual 4 Hs and 4 Ts plus eclampsia, amniotic fluid embolism, haemorrhage and intracranial bleed.", simple: "From about 20 weeks the uterus squashes the big vessels, so CPR works poorly unless the uterus is pushed to the left.", nurse: "Call the obstetric and resuscitation teams, **manual left uterine displacement**, CPR, and prepare for **perimortem caesarean within 4–5 minutes** of arrest if > 20 weeks." },

    { type: "h", text: "2 · Labour" },
    { type: "table", head: ["", "Placenta praevia", "Placental abruption"], rows: [
      ["Bleeding", "Painless, bright red, recurrent", "Painful; dark blood, may be hidden (concealed)"],
      ["Uterus", "Soft, non-tender", "Tense, tender, \"woody\""],
      ["Shock", "In proportion to visible loss", "Out of proportion to visible loss"],
      ["Baby", "Often malpresentation; fetus usually fine at first", "Fetal distress common"],
      ["Danger", "**No vaginal examination** (can cause torrential bleeding)", "DIC, renal failure"],
    ] },
    { type: "list", items: [
      "**Premature rupture of membranes (PROM / PPROM < 37 weeks):** risk of infection (chorioamnionitis), cord prolapse and preterm birth — antibiotics (erythromycin), steroids if < 34–35 weeks, check temperature and pulse, avoid digital vaginal examination.",
      "**Cervical incompetence:** painless dilatation in mid-pregnancy → cervical cerclage (stitch).",
      "**Eclampsia and DIC:** see the library topic on pre-eclampsia and the transfusion/DIC lesson.",
    ] },

    { type: "h", text: "3 · Delivery and after" },
    { type: "explain", line: "Rhesus incompatibility: a Rh-negative mother carrying a Rh-positive baby can make antibodies that destroy the baby's red cells in later pregnancies.", simple: "Anti-D injection stops her immune system from becoming sensitised.", nurse: "Give anti-D within 72 hours of any sensitising event (delivery of a Rh-positive baby, miscarriage, ectopic, bleeding, trauma) and routinely around 28 weeks as per protocol." },
    { type: "explain", line: "Puerperal sepsis: infection of the genital tract after birth — fever, foul-smelling lochia, tender uterus, tachycardia, low BP.", simple: "It is a leading cause of maternal death and can turn into septic shock quickly.", nurse: "Sepsis bundle: cultures, broad-spectrum antibiotics within an hour, fluids, lactate, monitor urine output." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate placenta praevia from abruptio placentae.", "Praevia: painless bright red bleeding, soft uterus, shock proportional to loss, no VE. Abruption: painful bleeding (may be concealed), tense tender uterus, shock out of proportion, fetal distress, DIC risk."],
      ["Why is thiamine given before dextrose in hyperemesis gravidarum?", "Glucose increases thiamine use and can precipitate Wernicke's encephalopathy in a thiamine-deficient patient."],
      ["Describe the management of maternal cardiac arrest after 20 weeks.", "Call obstetric and arrest teams, CPR with manual left uterine displacement, standard ALS, and perimortem caesarean within 4–5 minutes if no response."],
      ["When is anti-D given?", "Within 72 hours of any sensitising event in a Rh-negative woman (delivery of a Rh-positive baby, miscarriage, ectopic, bleeding, trauma) and routinely in pregnancy as per protocol."],
      ["List the risks of premature rupture of membranes.", "Chorioamnionitis/infection, cord prolapse, preterm labour and birth, neonatal sepsis."],
    ] },
  ],
};

export const CCN421_EXTRAS_LESSON = {
  id: "family-stress-adrenal-obesity-hai-procedures-explained",
  title: "Family stress, adrenal crisis, the obese patient, infection control and emergency procedures explained",
  summary: "CCN 421: family needs and the General Adaptation Syndrome, adrenal insufficiency and the cosyntropin (Synacthen) test, the critically ill obese patient, hospital-acquired infection and the VAP and line bundles, and the nurse's role in chest drains, pericardiocentesis, central lines, DPL/FAST and bladder scanning.",
  minutes: 20,
  blocks: [
    { type: "p", text: "These topics from Medical-Surgical Emergencies I and II complete CCN 421 alongside the sepsis, burns, unconscious-patient and other-emergencies lessons." },
    { type: "key", items: [["GAS stages", "alarm · resistance · exhaustion"], ["Synacthen", "250 mcg, cortisol at 0, 30, 60 min"], ["Morbid obesity", "BMI ≥ 40"], ["Head of bed", "30–45°"], ["Chest drain site", "5th ICS, mid-axillary"]] },

    { type: "h", text: "1 · The family in crisis" },
    { type: "explain", line: "Selye's General Adaptation Syndrome: alarm reaction, then resistance, then exhaustion if stress continues.", simple: "Families of ICU patients go through the same stages — shock, coping, then burnout if no one supports them." },
    { type: "list", items: [
      "**Family needs:** honest information, assurance (hope), being near the patient, comfort, support.",
      "**Signs of severe stress:** crying, anger, denial, poor sleep and eating, inability to take in information, conflict with staff.",
      "**Nursing diagnoses:** compromised family coping; anxiety; interrupted family processes.",
      "**Interventions:** daily updates in simple words, one consistent contact person, flexible visiting, involve them in simple care, chaplain/counsellor referral, written information.",
      "**Evaluate** the coping plan: family understands the situation, asks fewer repeated questions, takes rest and food, makes decisions together.",
    ] },

    { type: "h", text: "2 · Adrenal insufficiency in ICU" },
    { type: "explain", line: "Suspect adrenal insufficiency when hypotension does not respond to fluids and vasopressors, especially with low sodium, high potassium and low glucose, or in patients on long-term steroids.", simple: "Without enough cortisol, blood vessels do not respond to adrenaline-type drugs and BP stays low." },
    { type: "steps", items: [
      "**Cosyntropin (Synacthen) stimulation test:** take a baseline blood cortisol.",
      "Give **cosyntropin 250 mcg IV or IM**.",
      "Take cortisol again at **30 and 60 minutes**; a poor rise suggests adrenal insufficiency (interpret with the lab's cut-off).",
      "In a crisis **do not wait**: take the cortisol sample, then give **hydrocortisone 100 mg IV**, fluids and glucose.",
    ] },
    { type: "tip", text: "Goals of treatment: restore blood pressure, correct glucose and sodium, wean vasopressors, find the cause (sepsis, stopped steroids, adrenal haemorrhage)." },

    { type: "h", text: "3 · The critically ill obese patient" },
    { type: "list", items: [
      "**BMI = weight (kg) ÷ height (m)²**; ≥ 30 obese, ≥ 40 morbidly obese.",
      "**Effects:** small FRC (rapid desaturation), sleep apnoea, difficult airway and IV access, hypertension, diabetes, DVT, pressure injuries, fatty liver.",
      "**Common ICU reasons:** respiratory failure, sepsis, post-operative care, heart failure.",
      "**Equipment:** bariatric bed and mattress, large BP cuffs, hoists, slide sheets, wide chairs and wheelchairs.",
      "**Safety:** head-up or reverse Trendelenburg position, enough staff for moving, check skin folds, drug doses by ideal or adjusted weight as prescribed.",
      "**Caregivers:** manual-handling injuries — always use equipment and plan moves.",
    ] },

    { type: "h", text: "4 · Hospital-acquired infection (HAI)" },
    { type: "steps", items: [
      "**Chain of infection:** infectious agent → reservoir → portal of exit → mode of transmission → portal of entry → susceptible host. Break any link to stop the spread.",
    ] },
    { type: "list", items: [
      "**Risk factors:** invasive devices, long stay, broad-spectrum antibiotics, immunosuppression, poor hand hygiene, overcrowding.",
      "**Common HAIs:** ventilator-associated pneumonia (VAP), central line bloodstream infection, catheter UTI, surgical site infection.",
      "**VAP bundle:** head of bed 30–45°, daily sedation hold and readiness-to-wean check, oral care, subglottic suction, cuff pressure 20–30 cmH₂O, hand hygiene; plus DVT and stress-ulcer prophylaxis as prescribed.",
      "**Line sepsis prevention:** hand hygiene, full barrier precautions at insertion, chlorhexidine skin prep, avoid the femoral site, clean dressings, scrub the hub, remove lines not needed.",
      "**Barrier nursing** for infectious patients — see the barrier nursing lesson.",
    ] },

    { type: "h", text: "5 · Emergency procedures: the nurse's role" },
    { type: "table", head: ["Procedure", "Before", "During and after"], rows: [
      ["Chest drain + underwater seal", "Consent, analgesia, position (arm up), sterile pack, drain bottle filled to the line", "Site: 5th ICS mid-axillary (triangle of safety). Bottle **below chest level**, tube under 2 cm of water; watch swinging and bubbling; **never clamp routinely**; if disconnected, put the tube end in sterile water"],
      ["Pericardiocentesis", "ECG monitoring, emergency drugs, echo if available", "Beck's triad (low BP, muffled heart sounds, raised JVP) suggests tamponade; subxiphoid needle; watch for arrhythmias and recurrence"],
      ["Central line placement", "Consent, head-down position for neck lines (prevents air embolism), full asepsis", "Chest X-ray to check position and exclude pneumothorax before use; record the length"],
      ["Diagnostic peritoneal lavage / FAST", "Empty the bladder (catheter) and stomach (NG tube)", "FAST ultrasound has largely replaced DPL; DPL positive if frank blood is aspirated"],
      ["Bladder scanning", "Explain, gel on the lower abdomen", "Measures residual urine non-invasively; avoids unnecessary catheterisation"],
      ["Intraventricular pressure monitor", "Assist with asepsis, shave and prep", "Zero and level at the tragus; clamp when moving; watch CSF"],
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["List five needs of families of critically ill patients.", "Information, assurance/hope, proximity to the patient, comfort, and support."],
      ["Describe the cosyntropin stimulation test.", "Baseline cortisol, cosyntropin 250 mcg IV/IM, cortisol repeated at 30 and 60 minutes; an inadequate rise suggests adrenal insufficiency."],
      ["State the components of the VAP bundle.", "Head of bed 30–45°, daily sedation interruption and weaning assessment, oral care, subglottic secretion drainage, cuff pressure 20–30 cmH₂O, hand hygiene, plus DVT and stress-ulcer prophylaxis."],
      ["Outline the nursing care of a patient with an underwater seal drain.", "Keep the bottle below chest level and upright, water seal maintained, observe swinging/bubbling/drainage, keep tubing free of kinks, do not clamp routinely, encourage deep breathing, monitor the site and respiratory status."],
      ["What is Beck's triad?", "Hypotension, muffled heart sounds and raised jugular venous pressure — signs of cardiac tamponade."],
    ] },
  ],
};

export const PAEDS_HAEM_VIRAL_LESSON = {
  id: "paediatric-haematology-viral-infections-explained",
  title: "Leukaemia, HIV, Lassa fever, Ebola and SIDS in children explained",
  summary: "CCN 422 Unit VI and V: childhood leukaemia and neutropenic care, HIV in children and PMTCT, Lassa fever and Ebola (isolation, notification, treatment), and sudden infant death syndrome. Sickle cell and DIC are in the transfusion lesson.",
  minutes: 14,
  blocks: [
    { type: "p", text: "These conditions need strict infection control, early notification and family support. Sickle cell disease and DIC are covered in the transfusion/sickle cell/DIC lesson." },
    { type: "key", items: [["Commonest childhood cancer", "ALL"], ["Lassa reservoir", "Mastomys rat"], ["Lassa drug", "ribavirin (early)"], ["Report to", "NCDC"], ["Safe sleep", "on the back"]] },

    { type: "h", text: "1 · Leukaemia" },
    { type: "explain", line: "Acute lymphoblastic leukaemia (ALL) is the commonest childhood cancer; the bone marrow fills with immature white cells.", simple: "The marrow stops making normal cells: low red cells (pallor, tiredness), low platelets (bruising, bleeding) and few working white cells (infections), plus bone pain.", nurse: "**Neutropenic (reverse barrier) care:** hand hygiene, single room, no sick visitors, safe food, temperature checks; fever in a neutropenic child is an emergency — cultures and antibiotics within an hour. Protect from bleeding; support the family through chemotherapy." },

    { type: "h", text: "2 · HIV in children" },
    { type: "list", items: [
      "Most children are infected from the mother (pregnancy, delivery, breastfeeding) — **PMTCT** (antiretrovirals for mother and baby, safe delivery and feeding) prevents most infections.",
      "**Signs:** failure to thrive, recurrent infections, oral thrush, chronic diarrhoea, enlarged nodes.",
      "**Care:** lifelong antiretroviral therapy (adherence is key), co-trimoxazole prophylaxis as indicated, nutrition, immunisation, treatment of opportunistic infections (e.g. PCP).",
      "Standard precautions for every patient; confidentiality and non-judgemental support.",
    ] },

    { type: "h", text: "3 · Viral haemorrhagic fevers" },
    { type: "table", head: ["", "Lassa fever", "Ebola"], rows: [
      ["Source", "Multimammate rat (Mastomys) urine/droppings; person to person via body fluids", "Bats/primates; person to person via blood and body fluids, including dead bodies"],
      ["Features", "Gradual fever, sore throat, chest pain, vomiting, facial swelling, bleeding, deafness", "Sudden fever, weakness, vomiting, diarrhoea, bleeding"],
      ["Treatment", "Early ribavirin, fluids, supportive care", "Supportive care, fluids; vaccine for contacts and health workers"],
      ["Control", "Strict barrier nursing, full PPE, safe waste and burial, **notify NCDC**", "Strict isolation, full PPE, contact tracing, safe burial, **notify NCDC**"],
    ] },
    { type: "warn", text: "Any febrile patient with bleeding and possible exposure: **isolate first, then investigate**. Health workers are at high risk — never handle blood or body fluids without full PPE." },

    { type: "h", text: "4 · Sudden infant death syndrome (SIDS)" },
    { type: "explain", line: "SIDS is the sudden, unexplained death of an apparently healthy infant during sleep, usually under 6 months.", simple: "We cannot always prevent it, but the risk falls sharply with safe sleep.", nurse: "Teach parents: **back to sleep**, firm flat mattress, no pillows or soft toys, feet at the foot of the cot, no smoking, avoid overheating, room-sharing, breastfeeding. Support the grieving family." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["List the clinical features of acute leukaemia in a child.", "Pallor and fatigue (anaemia), bruising and bleeding (low platelets), recurrent infections and fever (neutropenia), bone pain, enlarged liver, spleen or nodes."],
      ["Outline the nursing care of a neutropenic child.", "Protective isolation, strict hand hygiene, no sick visitors, safe food, regular temperature, urgent cultures and antibiotics for fever, bleeding precautions, family support."],
      ["Describe the infection control measures for Lassa fever.", "Isolation, full PPE, barrier nursing, safe sharps and waste handling, safe burial, contact tracing, and immediate notification to NCDC."],
      ["What advice reduces the risk of SIDS?", "Back to sleep on a firm flat surface, no soft bedding, feet to foot of the cot, no smoking, avoid overheating, room-sharing and breastfeeding."],
    ] },
  ],
};

export const NURSING_THEORIES_LESSON = {
  id: "nursing-theories-critical-care-explained",
  title: "Nursing theories and concepts in critical care explained",
  summary: "CCN 413 Units I–II: the health–illness continuum, systems theory, Nightingale, Henderson, Orem, Rogers, Neuman, Roy, Gordon's functional health patterns, Maslow, pain, critical thinking, reflective practice and problem solving.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Nursing theories explain **what nursing is for** and guide assessment. Examiners usually ask you to name the theorist, the main idea and how it applies to an ICU patient." },

    { type: "h", text: "1 · The theories" },
    { type: "table", head: ["Theorist / model", "Main idea", "ICU example"], rows: [
      ["Florence Nightingale — environment", "Health is restored by a good environment: air, light, warmth, cleanliness, quiet, nutrition", "Noise and light control, infection prevention"],
      ["Virginia Henderson — 14 needs", "Nursing helps the patient do what they would do unaided if they had the strength, will or knowledge", "Meeting breathing, eating, hygiene and communication needs of a ventilated patient"],
      ["Dorothea Orem — self-care", "Nursing fills a self-care deficit: wholly compensatory, partly compensatory, supportive-educative", "Wholly compensatory for the sedated patient; supportive-educative before discharge"],
      ["Martha Rogers — unitary human beings", "The person and environment are inseparable energy fields", "Holistic care, therapeutic touch, calm environment"],
      ["Betty Neuman — systems model", "The client is protected by lines of defence against stressors; prevention is primary, secondary, tertiary", "Reducing ICU stressors, early detection of complications"],
      ["Sister Callista Roy — adaptation", "People adapt through four modes: physiological, self-concept, role function, interdependence", "Helping a patient adapt to a tracheostomy or amputation"],
      ["Marjory Gordon — 11 functional health patterns", "A framework for assessment (e.g. nutrition, elimination, activity, sleep, cognition, coping)", "Structured admission assessment"],
      ["Maslow — hierarchy of needs", "Physiological → safety → love/belonging → esteem → self-actualisation", "Airway, breathing and circulation come first"],
    ] },
    { type: "list", items: [
      "**Health–illness continuum:** health is a moving point between high-level wellness and death, not a fixed state.",
      "**Systems theory:** the person is a whole made of interacting parts and interacts with the environment; a change in one part affects the whole.",
      "**Pain:** \"whatever the person says it is, existing whenever they say it does\" (McCaffery); assess with scales (0–10, faces, behavioural scales for ventilated patients) and reassess after treatment.",
    ] },

    { type: "h", text: "2 · Thinking skills" },
    { type: "list", items: [
      "**Critical thinking:** questioning, analysing and judging information before acting — the basis of the nursing process.",
      "**Reflective practice:** learning from experience, e.g. Gibbs' cycle: description → feelings → evaluation → analysis → conclusion → action plan.",
      "**Problem solving and decision making:** identify the problem, gather data, consider options, decide, act and evaluate.",
    ] },
    { type: "tip", text: "See also: Standardized nursing language (NANDA-I, NIC, NOC) and the Nursing process lesson in Course Notes Explained — they complete CCN 413." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Explain Orem's self-care deficit theory with ICU examples.", "Nursing is needed when self-care demands exceed the person's ability. Systems: wholly compensatory (sedated ventilated patient), partly compensatory (patient who can do some care), supportive-educative (teaching before discharge)."],
      ["Name the four adaptive modes in Roy's model.", "Physiological, self-concept, role function and interdependence."],
      ["What is Nightingale's environmental theory?", "Nursing puts the patient in the best condition for nature to heal, by managing air, light, warmth, cleanliness, quiet and nutrition."],
      ["List the stages of Gibbs' reflective cycle.", "Description, feelings, evaluation, analysis, conclusion, action plan."],
    ] },
  ],
};

export const CURRICULUM_GAP_LESSONS_2 = [
  PULMONARY_LESSON, CARDIAC_LESSON, NEURO_TEN_LESSON, CCN421_EXTRAS_LESSON,
  OBSTETRIC_EMERG_LESSON, PAEDS_HAEM_VIRAL_LESSON, NURSING_THEORIES_LESSON,
];
