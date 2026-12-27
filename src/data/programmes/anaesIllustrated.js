// Anaesthesia Nursing: illustrated lessons explained point by point.
// Figures are drawn in src/data/anFigures.jsx.

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "anaes-ill-" + id, title, summary, minutes, blocks });

export const AN_PREOP_LESSON = L("pre-assessment", "Pre-anaesthetic assessment, ASA grades and fasting",
  "Why patients are assessed, the history and examination, ASA physical status, airway assessment, investigations, fasting rules and premedication. Drawn diagrams and exam questions.", 12, [
  E("Pre-anaesthetic assessment finds and reduces risks before anaesthesia, plans the anaesthetic and gets informed consent.",
    "It covers previous anaesthetics and problems (including family history of malignant hyperthermia or suxamethonium apnoea), medical conditions, medicines, allergies, smoking and alcohol, and loose teeth or dentures."),
  { type: "figure", name: "asaGrades", caption: "ASA grade describes the patient's fitness, not the risk of the operation itself." },
  E("Airway assessment predicts difficult intubation and mask ventilation.",
    "Look at mouth opening (at least 3 finger-breadths), Mallampati class, neck movement, thyromental distance (more than 6 cm), jaw protrusion, teeth, beard and obesity."),
  E("Investigations are chosen by the patient's age, illness and the operation, not ordered routinely for everyone.",
    "Common ones: haemoglobin and blood group/crossmatch, electrolytes and urea, glucose, ECG in older or cardiac patients, chest X-ray if indicated, pregnancy test, sickling test (genotype) in Nigeria."),
  { type: "figure", name: "fastingRules", caption: "Fasting reduces the risk of aspiration of stomach contents." },
  E("Prolonged fasting is harmful, especially in children and older people.",
    "It causes dehydration, low blood sugar, hypotension at induction and distress. Encourage clear fluids until 2 hours before surgery unless told otherwise.",
    "Check and record fasting times on the checklist; report any patient who has eaten recently."),
  E("Usual medicines are mostly continued on the morning of surgery, with some exceptions.",
    "Continue most antihypertensives, inhalers and anti-epileptics. Diabetes medicines, anticoagulants and some antihypertensives (ACE inhibitors) may be stopped or adjusted according to the anaesthetist's plan."),
  { type: "qa", items: [
    ["What does ASA III mean?", "**Severe systemic disease**."],
    ["How long before surgery should clear fluids stop?", "**2 hours**."],
    ["How long before surgery should solid food stop?", "**6 hours**."],
    ["What does the letter E after an ASA grade mean?", "**Emergency** surgery."],
  ] },
]);

export const AN_MACHINE_LESSON = L("machine-monitoring", "The anaesthetic machine, safety checks and monitoring",
  "Parts of the anaesthetic machine, medical gas safety, the daily and pre-case checks, minimum monitoring standards and capnography. Drawn diagram and exam questions.", 11, [
  E("The anaesthetic machine delivers a controlled mixture of oxygen, air, nitrous oxide and volatile agent to the patient.",
    "Main parts: gas supply (pipeline and cylinders), pressure gauges and regulators, flowmeters, vaporisers, the common gas outlet, breathing system, ventilator and scavenging system."),
  E("Medical gas safety features prevent the wrong gas being given.",
    "Non-interchangeable pipeline connectors (Schrader probes), pin-index systems on cylinders, oxygen failure alarms and hypoxic mixture guards. The oxygen flowmeter is placed so that a leak does not reduce oxygen delivery."),
  { type: "figure", name: "machineCheck", caption: "A full check at the start of each day, and a shorter check before each case." },
  E("Minimum monitoring during anaesthesia includes pulse oximetry, ECG, non-invasive BP, capnography and inspired/expired gas analysis.",
    "A trained anaesthetic practitioner must be present throughout. Temperature, nerve stimulator and urine output are added when needed."),
  E("Capnography (end-tidal CO₂) confirms correct tracheal tube placement and shows ventilation breath by breath.",
    "No CO₂ trace after intubation means the tube is in the oesophagus until proved otherwise (\"no trace, wrong place\"). A sudden fall can mean disconnection, cardiac arrest or massive embolism; a rise can mean hypoventilation or malignant hyperthermia."),
  E("Scavenging removes waste anaesthetic gases from the theatre to protect staff.",
    "Long exposure to anaesthetic gases may cause headaches and fatigue."),
  { type: "qa", items: [
    ["Name four parts of the anaesthetic machine.", "**Gas supply, flowmeters, vaporisers, breathing system** (also ventilator, scavenging)."],
    ["What is the gold standard to confirm tracheal intubation?", "**Capnography** (end-tidal CO₂)."],
    ["What should be available in case of gas failure?", "A **self-inflating bag** and spare oxygen cylinder."],
    ["Name the minimum monitoring during anaesthesia.", "**SpO₂, ECG, NIBP, capnography, gas analysis**."],
  ] },
]);

export const AN_GA_LESSON = L("general-anaesthesia", "General anaesthesia: the triad, stages and phases",
  "The triad of anaesthesia, balanced anaesthesia, Guedel's stages, induction, maintenance and emergence, rapid sequence induction and cricoid pressure. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "anaesTriad", caption: "General anaesthesia aims for all three components." },
  E("Balanced anaesthesia combines several drugs, each in smaller doses, to achieve the triad with fewer side effects.",
    "For example, propofol for sleep, fentanyl for analgesia and atracurium for relaxation, then a volatile agent for maintenance."),
  { type: "figure", name: "guedelStages", caption: "Guedel described the stages with ether; they still explain the risks of light anaesthesia." },
  E("General anaesthesia has three phases: induction, maintenance and emergence (recovery).",
    "**Induction:** IV or inhalational. **Maintenance:** volatile agent or total IV anaesthesia (TIVA). **Emergence:** agents stopped, muscle relaxant reversed, extubation when awake and protecting the airway.",
    "Keep the theatre quiet during induction and emergence; stay with the anaesthetist and have suction ready."),
  E("Rapid sequence induction (RSI) is used when the stomach may be full.",
    "Pre-oxygenate, give the induction agent and a fast-acting muscle relaxant (suxamethonium or high-dose rocuronium) without bag-mask ventilation, apply cricoid pressure if used, intubate with a cuffed tube, and confirm with capnography. Used in emergencies, pregnancy, bowel obstruction and trauma."),
  E("Cricoid pressure (Sellick's manoeuvre) is applied with about 10 newtons when awake and 30 newtons after loss of consciousness.",
    "It compresses the oesophagus against the vertebra to reduce regurgitation. Release it if the patient is actively vomiting or if it makes intubation difficult, on the anaesthetist's instruction."),
  { type: "qa", items: [
    ["What are the three parts of the triad of anaesthesia?", "**Hypnosis, analgesia, muscle relaxation**."],
    ["In which Guedel stage is surgery performed?", "**Stage 3**."],
    ["When is rapid sequence induction used?", "When the **stomach may be full** (emergency, pregnancy, obstruction)."],
    ["What force of cricoid pressure is used after loss of consciousness?", "About **30 newtons**."],
  ] },
]);

export const AN_AIRWAY_LESSON = L("airway", "Airway management and the difficult airway",
  "Airway anatomy, simple manoeuvres, oral and nasal airways, supraglottic airways, endotracheal intubation, confirming tube position, difficult airway prediction and the CICO emergency. Drawn diagram and exam questions.", 12, [
  E("Simple airway manoeuvres come first: head tilt–chin lift and jaw thrust.",
    "Use jaw thrust if neck injury is suspected. An oropharyngeal (Guedel) airway is sized from the incisors to the angle of the jaw; a nasopharyngeal airway is avoided in suspected base-of-skull fracture."),
  E("Supraglottic airway devices (e.g. laryngeal mask airway, i-gel) sit above the larynx and are easy to insert.",
    "They do not fully protect against aspiration, so they are avoided when the stomach may be full."),
  E("Endotracheal intubation secures the airway and protects against aspiration.",
    "Equipment: laryngoscope with working light (two handles and blades), tubes of several sizes with checked cuffs, stylet or bougie, syringe, tape or tie, suction, capnography. Typical adult sizes: 7.0–7.5 mm for women and 8.0–8.5 mm for men."),
  E("Confirm tube position with capnography, then chest movement and listening to both sides of the chest and the stomach.",
    "A tube too far in usually enters the right main bronchus, so the left chest moves less."),
  { type: "figure", name: "mallampati", caption: "Mallampati is one part of airway assessment." },
  E("If you cannot intubate and cannot oxygenate (CICO), the patient will die without emergency front-of-neck access.",
    "The difficult airway plan moves from intubation attempts to a supraglottic airway, then face mask, then front-of-neck access (scalpel cricothyroidotomy). Call for help early; oxygenation, not intubation, is the priority.",
    "Know where the difficult airway trolley is and check it daily."),
  { type: "qa", items: [
    ["How is an oropharyngeal airway sized?", "From the **incisors to the angle of the jaw**."],
    ["Which airway is avoided in base-of-skull fracture?", "A **nasopharyngeal** airway."],
    ["Where does a tube that is too deep usually go?", "Into the **right main bronchus**."],
    ["What is the final step in a CICO emergency?", "**Front-of-neck access** (cricothyroidotomy)."],
  ] },
]);

export const AN_REGIONAL_LESSON = L("regional", "Spinal, epidural and local anaesthesia",
  "How local anaesthetics work, spinal vs epidural anaesthesia, contraindications, complications, nursing care and local anaesthetic systemic toxicity. Drawn diagrams and exam questions.", 12, [
  E("Local anaesthetics block sodium channels in nerve fibres, stopping the conduction of pain signals.",
    "Small fibres (pain, temperature, sympathetic) are blocked before large motor fibres. Adrenaline added to lidocaine reduces bleeding and prolongs the block but must not be used in end arteries such as fingers, toes and penis."),
  { type: "figure", name: "spinalEpidural", caption: "Both are given in the lower back but into different spaces." },
  E("Contraindications to spinal or epidural anaesthesia include patient refusal, infection at the site, clotting problems or anticoagulants, severe hypovolaemia and raised intracranial pressure.",
    "Always check platelets and anticoagulant timing before the block."),
  E("Hypotension is the commonest complication of spinal anaesthesia because the sympathetic nerves are blocked.",
    "Treat with IV fluids, a vasopressor (ephedrine or phenylephrine) and left uterine displacement in pregnancy. Other complications: bradycardia, nausea, urinary retention, post-dural puncture headache, and high or total spinal block.",
    "Monitor BP every 2–5 minutes after the block; check the level of block; protect numb limbs from injury."),
  E("Post-dural puncture headache is worse on sitting or standing and better lying flat.",
    "Caused by CSF leaking through the hole in the dura. Treat with fluids, simple analgesia and caffeine; a blood patch is used if severe."),
  { type: "figure", name: "laToxicity", caption: "Know the maximum doses and keep lipid emulsion in theatre." },
  { type: "qa", items: [
    ["Into which space is a spinal anaesthetic injected?", "The **subarachnoid space** (CSF)."],
    ["What is the commonest complication of spinal anaesthesia?", "**Hypotension**."],
    ["What is the maximum dose of plain lidocaine?", "**3 mg/kg**."],
    ["What is the specific treatment for LA toxicity?", "**20% lipid emulsion** IV."],
  ] },
]);

export const AN_DRUGS_LESSON = L("drugs", "Anaesthetic drugs: induction agents, relaxants and inhalational agents",
  "Propofol, thiopentone, ketamine and etomidate, muscle relaxants and reversal, volatile agents and nitrous oxide, opioids and antiemetics. Drawn diagram and exam questions.", 13, [
  E("Propofol is the commonest IV induction agent: smooth induction, quick recovery and less nausea.",
    "Dose about 1.5–2.5 mg/kg. Side effects: pain on injection, low BP and apnoea. It is a white emulsion and supports bacterial growth, so use strict asepsis and discard after 6 hours."),
  E("Ketamine produces dissociative anaesthesia and keeps BP and airway reflexes better than other agents.",
    "Useful in shock, asthma (bronchodilator), and where monitoring is limited. Side effects: emergence hallucinations and nightmares (reduced with a benzodiazepine), salivation, raised BP and intracranial pressure."),
  E("Thiopentone is a barbiturate induction agent that must never be injected into an artery.",
    "Accidental intra-arterial injection causes severe pain and gangrene. It also causes hypotension and is a porphyria trigger. Etomidate is cardiostable but suppresses the adrenal glands."),
  { type: "figure", name: "muscleRelaxants", caption: "Muscle relaxants paralyse breathing, so the patient must be ventilated." },
  E("Volatile agents (sevoflurane, isoflurane, halothane) maintain anaesthesia; sevoflurane is pleasant to breathe and used for gas induction in children.",
    "MAC (minimum alveolar concentration) measures potency: the lower the MAC, the more potent the agent. Halothane can cause liver damage (halothane hepatitis) and arrhythmias."),
  E("Nitrous oxide adds analgesia and reduces the volatile dose but can cause diffusion hypoxia at the end of anaesthesia.",
    "When nitrous oxide is stopped, it floods out into the alveoli and dilutes oxygen, so give 100% oxygen for a few minutes. It also expands air-filled spaces (avoid in pneumothorax and bowel obstruction)."),
  { type: "qa", items: [
    ["What is the usual induction dose of propofol?", "About **1.5–2.5 mg/kg**."],
    ["Which induction agent keeps BP best in shock?", "**Ketamine**."],
    ["Which drug reverses rocuronium?", "**Sugammadex**."],
    ["Why is 100% oxygen given when nitrous oxide is stopped?", "To prevent **diffusion hypoxia**."],
  ] },
]);

export const AN_EMERG_LESSON = L("emergencies", "Anaesthetic emergencies",
  "Malignant hyperthermia, anaphylaxis under anaesthesia, aspiration, laryngospasm and bronchospasm, total spinal, and local anaesthetic toxicity. Drawn diagram and exam questions.", 12, [
  { type: "figure", name: "mhSigns", caption: "Early recognition and dantrolene save lives." },
  E("Anaphylaxis under anaesthesia often presents as sudden severe hypotension, bronchospasm or rash after a drug.",
    "Common causes are muscle relaxants, antibiotics, chlorhexidine and latex. Stop the trigger, call for help, 100% oxygen, IV adrenaline in small titrated doses (50 micrograms in adults, by the anaesthetist) or 0.5 mg IM, IV fluids; then steroids and antihistamine. Send tryptase samples."),
  E("Aspiration of stomach contents (Mendelson's syndrome) causes chemical pneumonitis.",
    "Signs: gastric contents in the airway, wheeze, low oxygen. Prevent with fasting, antacids/H₂-blockers in pregnancy, RSI and cricoid pressure. Treat with head-down tilt, suction, oxygen and intubation if needed."),
  E("Laryngospasm is reflex closure of the vocal cords, often at light anaesthesia or after extubation.",
    "Treat with 100% oxygen, jaw thrust with CPAP via a tight-fitting mask, removing the stimulus, and if needed a small dose of propofol or suxamethonium."),
  E("Total (high) spinal occurs when local anaesthetic spreads too high, usually from an epidural dose entering the CSF.",
    "Signs: severe hypotension, bradycardia, arm weakness, difficulty breathing, loss of consciousness. Treat with airway support, ventilation, fluids, vasopressors and atropine; in pregnancy, left uterine displacement."),
  { type: "qa", items: [
    ["What is the specific drug for malignant hyperthermia?", "**Dantrolene** (2.5 mg/kg IV)."],
    ["Name two triggers of malignant hyperthermia.", "**Volatile agents** and **suxamethonium**."],
    ["What is Mendelson's syndrome?", "**Aspiration pneumonitis** from stomach contents."],
    ["Give the first treatment of laryngospasm.", "**100% oxygen with jaw thrust and CPAP**."],
  ] },
]);

export const ANAES_ILLUSTRATED_MODULE = {
  id: "anaes-illustrated",
  title: "Anaesthesia Nursing Illustrated: Explained Point by Point",
  icon: "🖼️",
  featured: true,
  description: "Core anaesthesia nursing explained point by point with drawn diagrams: pre-assessment, ASA and fasting, the anaesthetic machine and monitoring, general anaesthesia, airway management, spinal and epidural anaesthesia, anaesthetic drugs and anaesthetic emergencies.",
  lessons: [AN_PREOP_LESSON, AN_MACHINE_LESSON, AN_GA_LESSON, AN_AIRWAY_LESSON, AN_REGIONAL_LESSON, AN_DRUGS_LESSON, AN_EMERG_LESSON],
};
