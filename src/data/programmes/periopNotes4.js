// Perioperative Nursing — "Course Notes IV": lessons written from the class
// notes and seminars of the post-basic perioperative programme (hydrocephalus
// and VP shunts, PACU, principles of anaesthesia, introduction to pharmacology,
// safer surgery steps and children, TURP, testicular biopsy, urological
// instruments, ergonomics, personality and health-seeking behaviour).

const L = (id, title, summary, minutes, blocks) => ({ id: "periop-cn4-" + id, title, summary, minutes, blocks });

export const PCN4_HYDROCEPHALUS = L("hydrocephalus-vp-shunt", "Hydrocephalus and ventricular shunts",
  "CSF and pressure, causes, signs in infants, children and older adults, communicating, non-communicating, normal-pressure and ex-vacuo hydrocephalus, VP, VA, ventriculopleural and LP shunts, valves, instruments, the steps of VP shunt insertion, post-operative care, complications, malfunction signs and the EVD.", 15, [
  { type: "p", text: "**Hydrocephalus** (Greek *hydro* = water, *cephalus* = head) is an abnormal build-up of **cerebrospinal fluid (CSF)** in the ventricles when **production and absorption** (by the **arachnoid villi**) are out of balance. The ventricles widen and press on brain tissue." },
  { type: "key", items: [
    ["CSF", "Made mainly by the **choroid plexus** (about 500 ml a day); circulates lateral → third → (aqueduct of Sylvius) → fourth ventricle → subarachnoid space → absorbed by arachnoid villi"],
    ["Normal CSF pressure", "About **10–15 mmHg** in adults (lower in infants); measured with a spinal needle and **manometer** at lumbar puncture"],
  ] },
  { type: "h", text: "1 · Causes" },
  { type: "list", items: [
    "Congenital: **aqueductal stenosis**, **spina bifida/myelomeningocele**, **Chiari malformation**, Dandy-Walker cyst; maternal infection, diabetes or hypertension",
    "Prematurity (intraventricular haemorrhage)",
    "Acquired: **meningitis** or ventriculitis, **subarachnoid or intraventricular haemorrhage**, head injury, **brain tumours**, stroke, after surgery",
  ] },
  { type: "h", text: "2 · Signs" },
  { type: "table", head: ["Infants", "Older children and adults", "Older adults (NPH)"], rows: [
    ["Rapidly enlarging head, **bulging tense fontanelle**, separated sutures, prominent scalp veins", "**Headache** (worse in the morning), vomiting, blurred or double vision, papilloedema", "**Wet, wobbly and wacky**: urinary incontinence, gait disturbance (feet \"stuck\" to the floor), dementia"],
    ["**Sunsetting eyes** (eyes fixed downwards), vomiting, poor feeding, irritability, sleepiness, seizures", "Sleepiness, poor balance, loss of milestones or school performance, personality change, incontinence", "Often mistaken for Alzheimer's disease; may improve with a shunt"],
  ] },
  { type: "h", text: "3 · Types" },
  { type: "table", head: ["Type", "Meaning"], rows: [
    ["**Communicating**", "CSF flows freely between the ventricles but is not absorbed properly (blocked after leaving the ventricles, e.g. after meningitis or SAH)"],
    ["**Non-communicating (obstructive)**", "Flow is blocked **within** the ventricular system, e.g. **aqueductal stenosis** or tumour"],
    ["**Normal pressure hydrocephalus (NPH)**", "Slowly developing communicating hydrocephalus in older adults; pressure is not raised; triad of **gait disturbance, incontinence and dementia**"],
    ["**Hydrocephalus ex vacuo**", "Ventricles look large because brain tissue has **shrunk** (stroke, injury, atrophy) — not true hydrocephalus and not treated with a shunt"],
  ] },
  { type: "h", text: "4 · Shunts" },
  { type: "table", head: ["Shunt", "Drains CSF from → to", "Main contraindications"], rows: [
    ["**VP (ventriculoperitoneal)** — the commonest", "Ventricle → **peritoneal cavity**", "Active infection (bacteraemia, CSF, scalp), peritonitis/abdominal problems, coagulopathy, allergy to components"],
    ["**VA (ventriculoatrial)**", "Ventricle → **right atrium** (via the jugular vein)", "Used when the abdomen cannot be used; avoid in endocarditis, heart failure, pulmonary hypertension, immune-complex nephritis (\"shunt nephritis\")"],
    ["**Ventriculopleural**", "Ventricle → **pleural cavity**", "Lung disease, heart failure, pulmonary hypertension, infection; usually in older children/adults"],
    ["**LP (lumboperitoneal)**", "Lumbar **intrathecal space** → peritoneum (communicating hydrocephalus, NPH, idiopathic intracranial hypertension)", "Obstructive hydrocephalus, infection, morbid obesity"],
  ] },
  { type: "list", items: [
    "Valves: **fixed-pressure** or **adjustable (programmable)** — set with an external **magnetic** tool, so **check the setting after MRI** or strong magnets",
    "**Endoscopic third ventriculostomy (ETV)** is an alternative for obstructive hydrocephalus — no shunt left inside",
    "**External ventricular drain (EVD)**: temporary drainage to a closed bag (and ICP monitoring), e.g. while a shunt infection is treated. Level the drip chamber to the **tragus** (foramen of Monro) as prescribed; **clamp before moving** the patient; record CSF volume and colour",
  ] },
  { type: "h", text: "5 · VP shunt insertion" },
  { type: "key", items: [
    ["Instruments", "Shunt system (ventricular catheter, valve, peritoneal catheter), **Hudson brace and perforator** (or drill) for the burr hole, **shunt passer** (tunneller), ventricular cannula, Penfield dissector, Frazier suction tips, bipolar diathermy, self-retaining retractors (Weitlaner, mastoid, Gelpi), Adson, Gerald and bayonet forceps, **mosquito forceps with rubber shods** (protect the tubing), McIndoe scissors"],
  ] },
  { type: "steps", items: [
    "General anaesthesia; **supine**, head on a ring turned to the opposite side, shoulder roll; shave and prep **from head to abdomen** in one field",
    "Scalp incision behind the ear (or frontal) and **burr hole**; abdominal incision with a purse-string on the peritoneum",
    "Ventricular catheter inserted into the lateral ventricle; **CSF sample** sent",
    "Valve connected and placed under the scalp behind the ear",
    "Peritoneal catheter **tunnelled under the skin** with the shunt passer from head to abdomen and placed in the peritoneal cavity",
    "Check CSF flows from the distal end; close in layers with absorbable sutures (e.g. 2/0, 3/0 Vicryl)",
    "Minimise handling of the shunt (**no-touch technique**, change gloves, antibiotic-soaked) and keep theatre traffic low — infection is the main enemy",
    "**Document the shunt type, batch number and date**; stick the label in the patient's notes",
  ] },
  { type: "h", text: "6 · After surgery" },
  { type: "list", items: [
    "Vital signs and **neurological observations** (GCS, pupils, fontanelle and head circumference in infants)",
    "Position as ordered (often flat at first to avoid over-drainage, then gradually raised); wound care, pain relief",
    "Gradual return to activity; avoid vigorous contact sport; follow-up to check shunt function",
  ] },
  { type: "table", head: ["Complication", "Points"], rows: [
    ["**Blockage** (blood, tissue, debris, bacteria)", "Commonest cause of failure; signs of raised ICP return; needs revision"],
    ["**Infection**", "Usually within months; commonest organism **Staphylococcus epidermidis** (skin flora). Shunt removed, **EVD** and antibiotics, then a new shunt"],
    ["**Over-drainage**", "Headache on standing, dizziness, **subdural haematoma**, slit ventricles"],
    ["**Under-drainage**", "Return of hydrocephalus symptoms"],
    ["Mechanical failure", "Disconnection, fracture, migration, kinking; children **outgrow** the tubing"],
    ["Other", "Peritoneal irritation, pseudocyst, bowel perforation, bleeding, lung or jugular injury at insertion"],
  ] },
  { type: "warn", text: "**Shunt malfunction signs** — report at once: persistent vomiting, headache, drowsiness or difficulty waking, irritability, bulging fontanelle and growing head (infants), sunsetting eyes, seizures, vision problems, return of the original symptoms, fever over 38.5 °C, redness, swelling or fluid leaking along the shunt track." },
]);

export const PCN4_PACU = L("pacu-in-depth", "The post-anaesthesia care unit (PACU) in depth",
  "Purposes and history of the PACU, location and layout, standards, nurse training and staffing ratios, equipment, routine monitoring and oxygen, causes of slow recovery, pain assessment and drugs, opioid toxicity, respiratory and cardiovascular complications, blood glucose, and discharge criteria with the Aldrete score.", 13, [
  { type: "p", text: "**Post-anaesthesia care** is given to **anyone who has received anaesthesia** — general, regional or monitored sedation — not only surgical patients (e.g. endoscopy, ECT). It is given by trained staff in a specially designed and equipped area." },
  { type: "list", items: [
    "Purposes: safe and faster recovery, **lower post-operative mortality**, shorter hospital stay, quality care, lower costs",
    "History: anaesthesia has existed for over 160 years, recovery rooms for about 70; they spread after **World War II** (nurse shortages); a **1947** study showed nearly **half of deaths in the first 24 hours after surgery were preventable**; by **1949** the PACU was a standard of care",
  ] },
  { type: "h", text: "1 · Location, standards and staff" },
  { type: "list", items: [
    "**Close to the operating theatres**, with quick access to X-ray, blood bank and laboratories",
    "About **1.5 PACU beds per operating room**; an **open ward** for easy observation, at least one isolation bay, a central nursing station; piped oxygen, air and suction; good ventilation (waste anaesthetic gases)",
    "Standards: the patient is transported by a member of the anaesthetic team who knows them; on arrival they are re-assessed and a **verbal handover** given; continuous evaluation; a **doctor (anaesthetist) is responsible for discharge**",
    "PACU nurse training: **airway management, BLS and ACLS**, wound care, drains and catheters",
  ] },
  { type: "table", head: ["Nurse : patient", "When"], rows: [
    ["**1:1**", "The first ~15 minutes as the patient emerges; unstable patients or ICU overflow"],
    ["**2:1** (two nurses, one patient)", "Critically ill, unstable, on a ventilator with an artificial airway"],
    ["**1:2**", "One conscious, stable, uncomplicated patient plus one unconscious but stable"],
    ["**1:3 to 1:6**", "All conscious, stable and being considered for discharge"],
  ] },
  { type: "key", items: [
    ["Equipment", "Oxygen masks and cannulae, oral/nasal airways, ET and tracheostomy tubes, laryngoscopes, bag-valve-masks, suction, ventilators, nebulisers, chest drain trays, defibrillator and pacing, ECG, infusion pumps, cutdown trays, a fully stocked **crash trolley** and emergency drugs"],
  ] },
  { type: "h", text: "2 · Routine monitoring" },
  { type: "list", items: [
    "Most patients take **15–30 minutes** to wake fully and become stable",
    "**SpO₂ every 5 minutes for the first 15 minutes**; then BP, pulse and respiratory rate **every 15 minutes**; temperature at least once",
    "Also pain, nausea, bleeding, drains and catheters, intake/output, CVP or ICP when present",
    "Give **30–40% oxygen** during emergence; longer for older adults, lung disease and **thoracic or upper abdominal surgery**",
    "Check **blood glucose at least once** — surgery can unmask undiagnosed diabetes; liver disease can cause hypoglycaemia",
  ] },
  { type: "list", items: [
    "Slower recovery with: **long operations** (anaesthetic stored in tissues), **poor ventilation** (inhaled agents leave through the lungs), **liver or kidney disease**, patient characteristics (age, obesity)",
  ] },
  { type: "h", text: "3 · Complications" },
  { type: "list", items: [
    "**Respiratory** problems cause about two-thirds of major anaesthetic incidents: **airway obstruction**, hypoxaemia, hypoventilation",
    "Airway action: assess and open the airway (jaw thrust, suction), oxygen, bag-mask ventilation, intubate if needed, find the cause",
    "**Failure to wake**: residual anaesthetic or muscle relaxant, hypothermia, low glucose or sodium, stroke",
    "Cardiovascular: hypotension, hypertension, arrhythmias, **myocardial ischaemia** (higher risk with CAD, heart failure, smoking, hypertension, anaemia, hypoxaemia)",
    "Pain, nausea and vomiting, shivering, bleeding, emergence delirium",
  ] },
  { type: "warn", text: "**Opioid toxicity**: unresponsive to stimulation, **respiratory rate below about 8 a minute**, bradycardia, **pinpoint pupils**. Support breathing and give **naloxone** (pure opioid antagonist) as prescribed; watch for re-sedation as naloxone wears off." },
  { type: "h", text: "4 · Pain in PACU" },
  { type: "table", head: ["Scale", "How it works"], rows: [
    ["Simple descriptor (categorical)", "No pain, mild, moderate, severe"],
    ["Numeric rating", "0 (no pain) to 10 (worst pain)"],
    ["**Visual analogue scale (VAS)**", "Patient marks a 10 cm line from \"no pain\" to \"worst possible pain\""],
    ["**Wong-Baker FACES**", "Six faces from \"no hurt\" to \"hurts worst\" — for children and people who cannot describe pain"],
  ] },
  { type: "list", items: [
    "Non-opioids: paracetamol and **NSAIDs** (ibuprofen, diclofenac, ketorolac) — block **prostaglandin** synthesis at the site of injury",
    "Opioids: morphine, fentanyl, pethidine, codeine — act on opioid receptors in the brain and spinal cord; side effects **nausea, sedation, respiratory depression, constipation**, tolerance and dependence",
  ] },
  { type: "h", text: "5 · Discharge from PACU" },
  { type: "list", items: [
    "Typical stay **1–3 hours**; a full handover goes with the patient to the ward; a responsible adult must take day-case patients home",
    "Criteria: **awake and oriented**, clear airway and breathing with good SpO₂, **stable vital signs for 15–30 minutes**, not hypothermic, not bleeding, pain controlled, not vomiting",
    "After regional anaesthesia: sensory and motor block wearing off as per local policy",
  ] },
  { type: "key", items: [
    ["Aldrete score", "Five items — **activity, respiration, circulation, consciousness, oxygen saturation** — each scored 0–2 (maximum **10**); **8–10** (many units require 9) means ready for discharge"],
    ["PADSS", "Post-Anaesthesia Discharge Scoring System for day cases — adds **pain, nausea/vomiting and surgical bleeding**"],
  ] },
]);

export const PCN4_ANAES_PRINCIPLES = L("principles-anaesthesia", "Principles of anaesthesia practice (PAN 414)",
  "What anaesthesia means, and the ten principles: evaluation and preparation, choice of technique, homeostasis, monitoring, drug management, asepsis and safety, pain management, emergence and PACU, complications, and ethical practice.", 9, [
  { type: "p", text: "**Principles** are the basic rules that guide decisions. **Anaesthesia** means absence of sensation; **general anaesthesia** also implies unconsciousness. Surgical anaesthesia is a **harmless, reversible** insensibility that lets major surgery proceed without hindrance to the surgeon or harm to the patient." },
  { type: "table", head: ["Principle", "Key points"], rows: [
    ["1 · Evaluation and preparation", "History, examination, **ASA class**, **airway assessment**, drugs, allergies, fasting; weigh risk against benefit; **optimise** hypertension, diabetes, asthma, anaemia; informed consent for the anaesthetic plan"],
    ["2 · Choice of technique", "**General, regional (spinal, epidural, nerve block), local, or sedation/MAC** — chosen by patient factors, surgery and resources, for maximum safety with minimal disturbance"],
    ["3 · Homeostasis", "Airway and ventilation, oxygenation, circulation, **temperature**, fluids and electrolytes, acid–base balance"],
    ["4 · Monitoring", "**Pulse oximetry** (oxygenation), **capnography** (ventilation), **ECG and BP** (circulation), temperature, **neuromuscular monitoring** with relaxants — matched to patient risk"],
    ["5 · Drug management", "Know the pharmacology; correct dose, timing and route; interactions and contraindications; **titrate to effect** in high-risk patients"],
    ["6 · Asepsis and safety", "Strict asepsis especially for regional blocks; **check the machine, oxygen supply, circuits and suction** before every list; use the **WHO surgical safety checklist**"],
    ["7 · Pain management", "Intra- and post-operative analgesia; **multimodal analgesia** to reduce opioids; prevent pain before it starts"],
    ["8 · Emergence and PACU", "Safe reversal of anaesthesia and neuromuscular block; smooth emergence; PACU monitoring of airway, pain, nausea and haemodynamics"],
    ["9 · Complications", "Recognise and treat early: **airway obstruction, hypoxia, hypo-/hypertension, arrhythmias, anaphylaxis, malignant hyperthermia** — always be prepared"],
    ["10 · Ethics and professionalism", "**Patient safety first**; autonomy and confidentiality; continuing education; clear communication with surgical and nursing teams"],
  ] },
  { type: "tip", text: "Core message: **safety, careful assessment, the right technique, vigilant monitoring, physiological stability, good pain control and ethical professionalism**." },
]);

export const PCN4_PHARMACOLOGY = L("intro-pharmacology", "Introduction to pharmacology: pharmacokinetics and pharmacodynamics",
  "Definitions, sources of drugs, drug transport, absorption, first-pass metabolism and bioavailability, distribution and protein binding, metabolism, excretion and half-life, drug actions and mechanisms, receptors, agonists and antagonists, synergism, and factors that modify drug action.", 15, [
  { type: "key", items: [
    ["Pharmacology", "Study of drugs and their interaction with living systems (Greek *pharmakon* = drug, *logos* = study)"],
    ["Drug", "A substance used to diagnose, prevent or treat disease"],
    ["**Pharmacokinetics**", "**What the body does to the drug** — absorption, distribution, metabolism, excretion (ADME)"],
    ["**Pharmacodynamics**", "**What the drug does to the body** — effects and mechanism of action"],
    ["Therapeutics / toxicology / chemotherapy", "Use of drugs to prevent and treat disease / poisons and adverse effects / chemicals against infection and cancer"],
  ] },
  { type: "h", text: "1 · Sources of drugs" },
  { type: "table", head: ["Source", "Examples"], rows: [
    ["Plants", "Atropine, **morphine**, quinine, **digoxin**, pilocarpine"],
    ["Animals", "Insulin (originally), **heparin**, antitoxic sera"],
    ["Minerals", "Magnesium sulphate, aluminium hydroxide, iron, radioactive isotopes"],
    ["Micro-organisms", "**Penicillins**, cephalosporins, tetracyclines"],
    ["Humans", "Immunoglobulins, growth hormone, chorionic gonadotrophin"],
    ["Synthetic / biotechnology", "Quinolones, omeprazole, neostigmine; **recombinant DNA** (human insulin, tPA); hybridoma (**monoclonal antibodies**)"],
  ] },
  { type: "h", text: "2 · Pharmacokinetics" },
  { type: "list", items: [
    "Transport: **passive diffusion** (no energy, down a gradient — most drugs) or **active transport** (carrier, energy, against a gradient — levodopa, iron, penicillin)",
    "**Absorption** = passage from the site of giving into the blood (not needed with **IV**). Faster with liquids, small particles, **lipid-soluble and un-ionised** drugs, large vascular surfaces (small intestine), quick gastric emptying. Slower with food chelation (**tetracycline + calcium**), diarrhoea, gut disease",
    "Acidic drugs (aspirin) are un-ionised and absorbed in the stomach; basic drugs (pethidine) in the intestine; highly ionised drugs (**heparin**, streptomycin) are poorly absorbed orally",
    "**First-pass metabolism**: oral drugs are partly destroyed in the gut wall and liver before reaching the circulation (e.g. **glyceryl trinitrate** — hence given sublingually)",
    "**Bioavailability** = fraction reaching the systemic circulation — **IV = 100%**. **Bioequivalence** compares formulations of the same drug",
  ] },
  { type: "list", items: [
    "**Distribution** depends on lipid solubility, ionisation, blood flow and **protein binding**. Acidic drugs bind **albumin**; basic drugs bind α1-acid glycoprotein. Only the **free (unbound) drug** acts and is eliminated; the bound drug is a reservoir",
    "**Displacement**: warfarin is about 99% bound — another drug that displaces it raises free warfarin and causes **bleeding**",
    "Tissue binding: thiopentone in fat, tetracycline in bone and teeth, chloroquine in the retina, iodine in the thyroid",
    "**Blood–brain barrier**: only lipid-soluble, un-ionised drugs cross easily. **Penicillin crosses poorly** — it reaches the CSF mainly when the meninges are inflamed",
    "**Placenta**: lipid-soluble drugs cross readily — think of the fetus when prescribing",
  ] },
  { type: "list", items: [
    "**Metabolism (biotransformation)** — mainly in the **liver** — makes drugs more water-soluble. **Phase I**: oxidation, reduction, hydrolysis. **Phase II**: **conjugation** (glucuronide, sulphate, amino acids). Some drugs leave unchanged (furosemide, atenolol)",
    "**Excretion**: mainly the **kidneys**; also bile/faeces, **lungs** (anaesthetic gases, alcohol), saliva, sweat and **breast milk**",
    "**Plasma half-life (t½)**: time for the plasma concentration to fall by half. Steady state is reached after about 4–5 half-lives",
    "Doses: minimum (smallest effective), maximum (largest safe), toxic, lethal",
  ] },
  { type: "h", text: "3 · Pharmacodynamics" },
  { type: "list", items: [
    "Drugs **modify** the rate of existing functions — they cannot create new ones",
    "Types of action: **stimulation** (adrenaline on the heart), **depression** (quinidine), irritation, **replacement** (insulin, iron, vitamin C), anti-infective/cytotoxic, immune modification (vaccines, steroids)",
    "Mechanisms: **receptors**, **enzymes** (allopurinol inhibits xanthine oxidase; acetazolamide inhibits carbonic anhydrase), **ion channels** (calcium-channel blockers), **physical action** (activated charcoal adsorbs poisons), **chemical action** (antacids neutralise acid), altering metabolism (penicillin blocks bacterial cell wall)",
  ] },
  { type: "key", items: [
    ["Receptor", "A protein on or in the cell that a drug binds to bring about a change"],
    ["Agonist", "Binds and **produces a response**"],
    ["Antagonist", "Binds and **blocks** the agonist (no response itself)"],
    ["Partial agonist", "Binds but gives only a partial response"],
  ] },
  { type: "table", head: ["Interaction", "Meaning", "Example"], rows: [
    ["Additive", "Total = sum of the two effects", "Ephedrine + theophylline in asthma"],
    ["**Synergism (potentiation)**", "Total **greater than** the sum", "Acetylcholine + physostigmine"],
    ["Chemical antagonism", "Drugs react together and inactivate", "Antacid neutralises gastric acid"],
    ["Physiological antagonism", "Opposite effects at different sites", "**Insulin vs glucagon**"],
    ["**Competitive (reversible)** antagonism", "Same receptor — overcome by more agonist", "**Atropine vs acetylcholine** at muscarinic receptors"],
    ["Irreversible antagonism", "Binds covalently — not overcome by more agonist", "Phenoxybenzamine at α-receptors"],
  ] },
  { type: "h", text: "4 · Factors that modify drug action" },
  { type: "list", items: [
    "**Body weight**: dose = (weight in kg ÷ 70) × adult dose",
    "**Age**: neonates have immature liver and kidneys; elderly clear drugs slowly. **Young's formula**: child's dose = **age ÷ (age + 12) × adult dose**",
    "Sex, pregnancy and lactation; race (β-blockers less effective in some Africans); diet (food reduces tetracycline absorption)",
    "**Route** — e.g. **magnesium sulphate**: oral = purgative, IV = anticonvulsant/CNS depressant, topical = reduces oedema",
    "Genetics: **slow and fast acetylators** (isoniazid, hydralazine); **G6PD deficiency** → haemolysis with primaquine, sulphonamides, quinolones",
    "Dose (neostigmine improves myasthenia at normal doses, causes weakness at high doses), disease (liver, kidney, malabsorption)",
    "Repeated dosing: **cumulation** (digoxin), **tolerance** (opioids), **tachyphylaxis** (rapid tolerance with doses close together)",
    "Psychological factors and the **placebo** effect; other drugs given at the same time (interactions)",
  ] },
]);

export const PCN4_SAFE_SURGERY_CHILDREN = L("safer-surgery-children", "Safer surgery steps and special considerations in children",
  "Why safety checks matter, the evidence for the WHO surgical safety checklist, principles and pillars of safe surgery, the Five Steps to Safer Surgery and what is discussed at each step, and the special considerations when operating on children.", 11, [
  { type: "p", text: "Surgery saves lives, but **unsafe surgical care causes substantial harm**. The **WHO Surgical Safety Checklist (2008)**, adopted in England through a **National Patient Safety Agency alert in January 2009**, reduced deaths from **1.5% to 0.8%** and serious complications from **11% to 7%** (Haynes et al., 2009 — falls of about 47% and 36%)." },
  { type: "list", items: [
    "Principles of safe surgery: **aseptic technique, gentle tissue handling, appropriate anaesthesia and monitoring, post-operative care, readiness for unexpected complications**",
    "Key pillars: **availability, safety, affordability, timeliness**",
  ] },
  { type: "h", text: "1 · Five Steps to Safer Surgery (NPSA, 2010)" },
  { type: "table", head: ["Step", "When", "What is discussed"], rows: [
    ["**Briefing**", "Before the list starts", "Introduce team members and roles; concerns about staff, equipment, surgery and anaesthesia for each patient"],
    ["**Sign in**", "**Before induction** of anaesthesia", "Confirm identity, procedure, **consent**, **site marking**, **allergies**, **airway risk**, expected blood loss; anaesthetic machine and drug check"],
    ["**Time out**", "**Before the skin incision**", "Team introductions; verbal confirmation of patient, procedure and site; anticipated critical events (surgical, anaesthetic, nursing); **antibiotic prophylaxis**, **thromboprophylaxis**, imaging displayed"],
    ["**Sign out**", "Before the patient leaves the theatre", "Procedure recorded; **instrument, swab and sharps counts correct**; **specimens labelled**; equipment problems; post-operative plan"],
    ["**Debriefing**", "At the end of the list", "What went well, what did not, **learning from incidents**, fixing problems (e.g. equipment failure)"],
  ] },
  { type: "list", items: [
    "The briefing flags problems at the **start of the day** so they can be solved early; it also plans **normothermia**, staff rotation and breaks",
    "The order of items may be adapted for local practice — but the checks must not be skipped",
  ] },
  { type: "h", text: "2 · Children are not miniature adults" },
  { type: "p", text: "Children differ **anatomically, physiologically, psychologically and developmentally**, and these differences change with age." },
  { type: "table", head: ["Area", "What is different"], rows: [
    ["Blood volume", "About **80–90 ml/kg** in neonates and **70–75 ml/kg** in older children (adult ≈ 70) — a small loss is a large share; measure swabs and suction carefully"],
    ["Fluids and nutrition", "Higher water turnover and calorie needs; little glycogen — **hypoglycaemia** with fasting; weight-based maintenance fluids"],
    ["Drug dosing", "Always **per kg** (or body surface area); double-check calculations"],
    ["Temperature", "Large surface area, little fat — lose heat fast; warm the theatre, fluids and the child"],
    ["Pain", "Age-appropriate scales (FLACC, faces); children feel pain as much as adults"],
    ["Stress response", "Metabolic response to surgery and trauma uses up reserves quickly"],
    ["Psychology", "Fear of separation; involve parents; play preparation"],
  ] },
  { type: "list", items: [
    "Approach: careful history (often from parents), examination, investigations, diagnosis and differentials, then medical or surgical treatment and **evaluation of care**",
    "Pre-op: **fasting (NPO)**, catheter and urine output, **correct shock**, drug doses and oxygen, imaging, **consent from parents**",
    "Intra-op: **paediatric instruments and finer sutures**, warmth, anaesthesia, incisions, careful **blood-loss** measurement",
    "Post-op: pain assessment and treatment, **early return to enteral feeding**",
  ] },
]);

export const PCN4_TURP = L("turp", "Transurethral resection of the prostate (TURP)",
  "BPH and why TURP is done, risk factors, storage and voiding symptoms, investigations, medical treatment, the steps of TURP, irrigation fluids, continuous bladder irrigation, TUR syndrome, nursing care and complications.", 12, [
  { type: "p", text: "**TURP** removes obstructing prostate tissue **through the urethra** with a **resectoscope**, without an external incision. It is the long-standing **gold-standard operation** for moderate to severe **benign prostatic hyperplasia (BPH)** when medicines fail." },
  { type: "list", items: [
    "The prostate lies **below the bladder** and surrounds the upper (prostatic) urethra; enlargement compresses the urethra",
    "Risk factors: **age over 50**, family history, hormonal changes, obesity, diabetes, hypertension, metabolic syndrome, inactivity, smoking",
  ] },
  { type: "table", head: ["Storage symptoms", "Voiding symptoms", "Complications of BPH"], rows: [
    ["Frequency, **urgency**, **nocturia**, urge incontinence", "**Hesitancy**, weak stream, intermittency, straining, prolonged voiding, incomplete emptying, terminal dribbling", "Acute or chronic **retention**, recurrent UTI, haematuria, **bladder stones**, kidney damage"],
  ] },
  { type: "list", items: [
    "Investigations: urinalysis and culture, FBC, **U&E and creatinine**, **PSA** (to look for cancer), **digital rectal examination**, ultrasound with **post-void residual**, **uroflowmetry**, cystoscopy; ECG and chest X-ray for anaesthesia",
    "Medical treatment: **α-blockers** (tamsulosin, alfuzosin — relax the prostate and bladder neck, quick effect) and **5α-reductase inhibitors** (finasteride, dutasteride — shrink the gland over months)",
  ] },
  { type: "h", text: "1 · The operation" },
  { type: "steps", items: [
    "**Lithotomy** position under **spinal** (allows early detection of TUR syndrome — the patient stays awake) or general anaesthesia",
    "Resectoscope passed through the urethra into the bladder; bladder and prostate inspected",
    "An electrically heated **wire loop** removes prostate tissue in **chips**, usually the **median lobe first, then the lateral lobes**",
    "Bleeding vessels coagulated with diathermy",
    "Chips washed out (Ellik evacuator) and **sent for histology**",
    "A **3-way Foley catheter** (large balloon, often 30 ml) inserted; **continuous bladder irrigation** started",
  ] },
  { type: "table", head: ["Irrigation fluid", "Used with"], rows: [
    ["**Glycine 1.5%** (non-conducting)", "**Monopolar** resection — absorption causes **TUR syndrome**"],
    ["**Normal saline**", "**Bipolar** resection (and after surgery for bladder irrigation) — much lower TUR syndrome risk"],
  ] },
  { type: "warn", text: "**TUR syndrome**: irrigation fluid absorbed through open prostatic veins → **fluid overload and dilutional hyponatraemia**. Signs: **confusion, restlessness, nausea**, visual disturbance, **bradycardia, hypertension then hypotension**, seizures. Prevent by limiting resection time (about 60 minutes) and the bag height; treat by stopping surgery, diuretics, and correcting sodium carefully." },
  { type: "h", text: "2 · Nursing care" },
  { type: "list", items: [
    "Pre-op: assess symptoms and health, vital signs, explanation and **consent** (including risk of retrograde ejaculation), investigations done, fasting, psychological preparation",
    "Post-op: vital signs; **continuous bladder irrigation** adjusted to keep the outflow **light pink** and free of clots; record **input and output** (true urine = output − irrigation)",
    "Watch for **haemorrhage** (bright red output, clots, falling BP), **catheter blockage** (pain, no drainage, distended bladder — check and wash out per policy), **bladder spasms** (anticholinergics such as oxybutynin), infection",
    "Keep catheter **traction** only as ordered; analgesia; encourage **2–3 litres of fluid** a day once irrigation stops; early mobilisation; avoid straining (stool softeners), heavy lifting and sex for a few weeks",
    "Catheter usually removed after **1–3 days**, then a **trial without catheter (TWOC)**",
  ] },
  { type: "table", head: ["Early complications", "Late complications"], rows: [
    ["Haemorrhage, clot retention, catheter blockage, bladder spasms, infection, **TUR syndrome**, retention after catheter removal", "**Retrograde ejaculation** (commonest — semen goes into the bladder), erectile dysfunction, **urethral stricture**, bladder neck contracture, incontinence, regrowth needing repeat surgery"],
  ] },
  { type: "tip", text: "Prevention and follow-up: screening after 50, healthy weight, exercise, stop smoking, limit alcohol, control diabetes and hypertension, treat urinary symptoms early." },
]);

export const PCN4_TESTICULAR_BIOPSY = L("testicular-biopsy", "Testicular biopsy",
  "Testis function, diagnostic and therapeutic indications (azoospermia, sperm retrieval), types of biopsy, investigations, equipment, the steps of open and needle biopsy, specimen handling and findings, post-operative care, complications and contraindications.", 9, [
  { type: "p", text: "A **testicular biopsy** removes a small piece of testis for microscopy — to assess **sperm production**, find the cause of **male infertility**, or **retrieve sperm** for assisted reproduction. The testes make **sperm** (in the **seminiferous tubules**) and **testosterone**." },
  { type: "list", items: [
    "Main indication: **azoospermia** (no sperm in semen) or severe **oligospermia** — to tell **obstructive azoospermia** (normal production, blocked ducts) from **non-obstructive** (production failure)",
    "Therapeutic: sperm retrieval for **ICSI/IVF** — **TESE** (testicular sperm extraction), micro-TESE",
    "Other: testicular atrophy, evaluation of spermatogenesis in hormonal disorders",
  ] },
  { type: "warn", text: "A **suspected testicular cancer must not be biopsied through the scrotum** — this can spread tumour to the scrotal lymphatics. It is diagnosed by ultrasound and tumour markers and removed by **inguinal orchidectomy**." },
  { type: "table", head: ["Type", "Advantages", "Disadvantages"], rows: [
    ["**Open biopsy**", "Larger sample, best diagnostic accuracy", "More invasive, more complications"],
    ["Needle (percutaneous) biopsy", "Less invasive, faster recovery", "Smaller sample, lower yield"],
    ["**Fine needle aspiration (FNA)**", "Minimally invasive, quick", "Cells only — no tissue architecture"],
    ["**TESE**", "Retrieves sperm for IVF/ICSI", "Needs embryology lab coordination"],
  ] },
  { type: "list", items: [
    "Pre-op: infertility, surgical, trauma and infection history; examine testes and secondary sexual characteristics; FBC, **clotting**, hormones (**testosterone, FSH, LH, prolactin**), **semen analysis**, urinalysis; **scrotal ultrasound**; consent",
    "Equipment: sterile gloves and drapes, scalpel, fine forceps and scissors, biopsy needle set, **lidocaine** (plain), fine absorbable sutures, specimen containers with the correct medium, dressings, scrotal support",
  ] },
  { type: "steps", items: [
    "Supine, scrotum exposed, antiseptic prep and drapes",
    "Local anaesthesia — lidocaine to the scrotal skin and a **spermatic cord block** (GA if more extensive)",
    "Small (1–2 cm) scrotal incision; layers opened; testis exposed",
    "The **tunica albuginea** is incised; a small piece of tissue is excised **without crushing it** (no-touch)",
    "Haemostasis by pressure, fine diathermy or sutures",
    "Close the tunica albuginea with fine absorbable sutures, then the scrotal layers; dressing and **scrotal support**",
  ] },
  { type: "list", items: [
    "Specimen: histology in a fixative suitable for testis (**Bouin's or Davidson's** is preferred — formalin distorts the tubules; follow the laboratory's instructions); sperm retrieval samples go in **special culture medium** to the embryology lab promptly",
    "Findings: normal spermatogenesis, **Sertoli cell-only syndrome**, **maturation arrest**, hypospermatogenesis, tubular sclerosis",
    "Post-op: vital signs, pain (paracetamol, NSAIDs), bleeding; **scrotal support** for several days, no strenuous activity for 1–2 weeks, no intercourse for about a week, keep the wound clean",
    "Complications: **pain** (commonest), bleeding and **haematoma**, infection, scrotal oedema; late — atrophy, scarring, chronic pain, low testosterone (rare)",
    "Contraindications: refusal, **uncontrolled bleeding disorder**; relative — active scrotal infection, severe illness, anticoagulants",
  ] },
]);

export const PCN4_URO_INSTRUMENTS = L("urology-instruments", "Urological instruments: types, uses, care and nursing responsibilities",
  "Classification of urological instruments; catheters, cystoscope, resectoscope, ureteroscope, nephroscope, urethral sounds, stone forceps, lithotrite, guidewires and suction; cleaning, disinfection, sterilisation and storage; nursing roles and complications of misuse.", 11, [
  { type: "p", text: "**Urology** covers the urinary tract of both sexes (kidneys, ureters, bladder, urethra) and the **male reproductive organs** (testes, epididymis, vas, seminal vesicles, prostate). Many problems lie deep inside the body, so specialised instruments allow **minimally invasive** diagnosis and treatment." },
  { type: "table", head: ["Group", "Examples"], rows: [
    ["Diagnostic", "Endoscopes, biopsy needles"],
    ["Catheterisation", "Urethral and suprapubic catheters, ureteric catheters and stents, guidewires"],
    ["Endoscopic", "Cystoscope, resectoscope, ureteroscope, nephroscope"],
    ["Surgical", "Stone forceps, lithotrite, sounds, open and laparoscopic instruments"],
  ] },
  { type: "table", head: ["Instrument", "Description", "Use"], rows: [
    ["**Foley catheter**", "Latex or silicone tube with a balloon (filled with **sterile water**); **2-way** (drainage + balloon) or **3-way** (+ irrigation channel); size in **Charrière/French (Ch = circumference in mm = 3 × diameter)**", "Drainage, measuring output, **bladder irrigation** (3-way after TURP)"],
    ["**Cystoscope**", "Rigid or flexible endoscope with lens, light and fibre-optics", "Look at the urethra and bladder; biopsy; stent insertion"],
    ["**Resectoscope**", "Endoscope with an electrical **cutting loop**", "**TURP**, **TURBT**"],
    ["**Ureteroscope**", "Very thin semi-rigid or flexible scope", "Ureter and renal pelvis — stones (with laser), strictures, tumours"],
    ["**Nephroscope**", "Rigid scope passed **through a small back incision** into the kidney", "**PCNL** — removing large kidney stones"],
    ["**Urethral sounds** (dilators)", "Smooth, solid, curved metal rods of increasing size (e.g. Clutton's, Lister's)", "**Dilating urethral strictures** — passed gently in sequence"],
    ["**Stone forceps** (e.g. Randall's)", "Long forceps with cupped jaws in different curves (¼, ½, ¾, full)", "Grasp and remove stones at open or endoscopic surgery"],
    ["**Lithotrite**", "Heavy instrument with crushing jaws", "Crush large **bladder stones** (litholapaxy) so fragments can be washed out"],
    ["**Guidewire**", "Long, thin, flexible (often hydrophilic) wire", "A **safety pathway** for passing catheters, stents and scopes"],
    ["Suction apparatus", "Vacuum pump with collection jars and tubing", "Clear blood, urine, irrigation fluid and debris"],
  ] },
  { type: "h", text: "Care of instruments" },
  { type: "list", items: [
    "**Clean immediately**: remove blood, tissue and urine with **enzymatic detergent**, brushes for channels, and water; thorough cleaning must come **before** disinfection or sterilisation",
    "Flexible scopes: **leak test** before immersion; **high-level disinfection** (e.g. glutaraldehyde, peracetic acid) or low-temperature sterilisation (**ethylene oxide, hydrogen peroxide plasma**) — **never autoclave** heat-sensitive scopes",
    "Heat-tolerant instruments: **steam sterilisation** (autoclave)",
    "Store clean, dry and temperature-controlled; **hang flexible scopes** straight in ventilated cabinets; protect lenses and fibre-optic cables (no tight coiling)",
  ] },
  { type: "h", text: "Nursing responsibilities" },
  { type: "list", items: [
    "**Before**: consent, check every instrument **works** (light, camera, irrigation, diathermy), prepare the sterile field, position (usually **lithotomy**), patient teaching",
    "**During**: pass instruments, monitor vital signs, **manage irrigation fluid** (type, volume in and out), strict asepsis",
    "**After**: safe decontamination of instruments; watch for bleeding and pain; catheter and drainage-bag care; clear discharge instructions",
  ] },
  { type: "table", head: ["Misuse", "Result"], rows: [
    ["Poor sterilisation", "**UTI and urosepsis**"],
    ["Rough insertion of scopes, sounds or catheters", "Mucosal tears, **false passage**, perforation of urethra or bladder, later **strictures**"],
    ["Aggressive manipulation or faulty equipment", "Haematuria and bleeding"],
    ["Ignoring manufacturer's instructions (e.g. autoclaving a flexible scope)", "Damaged fibre-optics, lens pitting, instrument failure"],
  ] },
]);

export const PCN4_ERGONOMICS = L("ergonomics-in-depth", "Ergonomics in depth: domains, risk factors and physical factors of workers",
  "Meaning and disciplines of ergonomics, physical, cognitive and organisational domains, benefits, high-risk occupations, the three main stressors, safe lifting, environmental factors, CTDs, RSIs and MSDs, the eight risk factors and their control, Nigerian evidence, anthropometry, age, sex, strength and physical fitness.", 14, [
  { type: "p", text: "**Ergonomics** (Greek *ergon* = work, *nomos* = laws — \"the laws of work\") is the science of **fitting the work to the worker, not the worker to the work**. It designs products, equipment, tasks and systems around people's sizes, abilities and limits so they stay **safe, comfortable and productive**." },
  { type: "list", items: [
    "Draws on anthropometry, **biomechanics**, engineering, industrial and information design, **kinesiology**, physiology, psychology, sociology and medicine",
    "Main goal: prevent **soft-tissue injuries and musculoskeletal disorders (MSDs)** caused by force, vibration, repetition and awkward posture",
  ] },
  { type: "table", head: ["Domain (International Ergonomics Association)", "Concerned with"], rows: [
    ["**Physical**", "Anatomy, **anthropometry**, physiology and biomechanics in physical work — posture, lifting, repetitive movement, workplace layout"],
    ["**Cognitive**", "Mental processes — perception, **memory**, reasoning, **mental workload**, decision-making, human reliability, work stress"],
    ["**Organisational**", "Sociotechnical systems — communication, **teamwork**, work and shift design, crew resource management, participatory design"],
  ] },
  { type: "list", items: [
    "Ergonomics process: **assess risk → plan improvement** (prioritise jobs, find ideas, cost-justify) → implement → review",
    "Benefits: lower costs, **higher productivity**, better quality, less pain and strain, fewer injuries, **less absenteeism**, better morale and safety culture",
    "High-risk occupations include **nurses**, fire-fighters, labourers and material movers, cleaners, drivers, refuse collectors, police, plumbers and maintenance workers",
  ] },
  { type: "h", text: "1 · Job evaluation and lifting" },
  { type: "list", items: [
    "Three main ergonomic stressors: **force**, **awkward or static posture**, **repetition** — alone or combined",
    "Lifting is a leading cause of workplace injury; **bending followed by twisting** is the most common movement in back injuries",
    "Limit a one-person lift to about **23 kg (50 lb)**; use **two or more people** or mechanical aids (hoists, slide sheets, trolleys) for heavier loads — in nursing, **avoid manual lifting of patients** wherever equipment exists",
    "Keep the load **close to the body**, bend the knees, keep the back straight, **do not twist**; carry loads evenly, not on one shoulder",
    "Environment: cold reduces flexibility, heat causes fatigue and heat stress, poor light causes trips — adjust schedules, clothing, water and lighting",
  ] },
  { type: "h", text: "2 · Workplace injuries and risk factors" },
  { type: "key", items: [
    ["CTDs", "**Cumulative trauma disorders** — strain that builds up over time"],
    ["RSIs", "**Repetitive strain injuries** — from the same movement over and over (e.g. typing)"],
    ["MSDs", "**Musculoskeletal disorders** — injuries to muscles, bones, tendons, nerves and soft tissue"],
    ["Symptoms", "Pain, stiffness, swelling, **numbness, tingling**, unexplained weakness — back, neck, shoulders, arms, hands"],
    ["Examples", "**Carpal tunnel syndrome**, tendinitis, **rotator cuff injury**, epicondylitis, trigger finger, low back injury"],
  ] },
  { type: "table", head: ["Risk factor", "Meaning"], rows: [
    ["Repetition", "Same motion over and over"],
    ["Awkward posture", "Prolonged bending, reaching, kneeling, squatting, twisting"],
    ["Forceful motion", "Pulling, pushing, pounding, lifting"],
    ["**Stationary (static) position**", "Staying in one position too long — e.g. standing at the operating table"],
    ["Direct (contact) pressure", "Body pressing on a hard edge"],
    ["**Vibration**", "Vibrating tools and equipment"],
    ["Extreme temperature", "Cold reduces feeling, blood flow and strength; heat increases fatigue"],
    ["Work stress", "Machine-paced work, few breaks, monotony, deadlines, poor organisation or supervision"],
  ] },
  { type: "list", items: [
    "**The more risk factors and the longer the exposure, the greater the chance of injury**",
    "Control: identify and **eliminate** hazards, **administrative controls** (rotation, breaks, policies), safe lifting, PPE, a full ergonomics programme with inspection checklists, **training**, a **workplace clinic** for early treatment; do not send injured staff back to the same conditions unchanged",
    "Nigerian evidence: WMSDs are common among bankers, teachers, call-centre and health workers; among nurses in Ibadan, those with **over 20 years' experience were about 4 times more likely** to have WMSDs — coping included **getting help with heavy patients** and modifying procedures and positions",
  ] },
  { type: "h", text: "3 · Physical factors of workers" },
  { type: "list", items: [
    "**Human factors engineering** studies the worker–equipment relationship; ergonomics is holistic (physical, cognitive, organisational)",
    "**Anthropometry**: measurement of body size, shape, strength and working capacity — used to design chairs, desks and workspaces for the **5th to 95th percentile** of users; wheelchair users need extra reach and clearance",
    "**Age**: discs lose elasticity, bones become brittle, height falls; muscle strength peaks at **20–30 years** then declines; older workers bring **experience, judgement, planning and responsibility**",
    "**Sex**: women's grip strength is typically **60–67% of men's**; grip strength is measured with a **dynamometer** and declines after 50",
    "Physical activity (any movement using energy) > **exercise** (planned, structured, repetitive) > aim of **physical fitness**",
    "Health-related fitness (5): **cardiovascular endurance, muscular strength, muscular endurance, flexibility, body composition**. Skill-related (6): agility, balance, coordination, power, speed, reaction time",
    "About 1.4 billion adults are insufficiently active; the WHO plan aims to **cut inactivity by 15% by 2030**. Daily activity improves sleep, focus and next-day work performance — \"resting means rusting\"",
  ] },
]);

export const PCN4_HEALTH_SEEKING = L("personality-health-seeking", "Personality and health-seeking behaviour",
  "What personality is, its components and theories (Big Five, psychodynamic, social learning, humanistic), types of health-seeking behaviour and influencing factors, health locus of control, Type A, B and C personalities, coping styles and nursing strategies.", 10, [
  { type: "p", text: "**Personality** is a person's relatively stable pattern of **thinking, feeling and behaving**, shaped by genetics, environment, culture and experience. It is neither good nor bad, but it shapes how people **perceive illness, seek care, follow treatment** and talk to health workers." },
  { type: "list", items: [
    "Components: **temperament, character, attitudes and beliefs, values and coping styles**",
    "Two patients with the same illness may react very differently because of these",
  ] },
  { type: "table", head: ["Theory", "Key idea", "Health example"], rows: [
    ["**Trait — the Big Five (OCEAN)**", "Openness, **Conscientiousness**, Extraversion, Agreeableness, **Neuroticism**", "Conscientious → better adherence; neurotic → more health anxiety; extravert → seeks social support; agreeable → cooperative"],
    ["Psychodynamic", "Unconscious processes and **defence mechanisms** (denial, repression, projection)", "**Denial** of a diagnosis is a coping mechanism, not stubbornness"],
    ["Behavioural / social learning", "Behaviour learned by **observation and reinforcement**", "A patient whose parents avoided hospitals may delay care"],
    ["Humanistic", "Self-concept and **self-actualisation**", "Illness threatens identity and self-esteem"],
  ] },
  { type: "h", text: "1 · Health-seeking behaviour" },
  { type: "list", items: [
    "Actions taken to **maintain health** and when illness is **perceived**, using formal and informal services — it begins **before** illness is severe",
    "Types: **preventive** (screening, immunisation), **curative** (treatment after symptoms), **rehabilitative** (restoring ability), **palliative** (relief of pain and suffering, not cure)",
    "Influences: personality, **culture and beliefs**, **socioeconomic status**, education, **access** to care",
    "Anxious people report symptoms early; **stoic** people minimise and delay",
  ] },
  { type: "key", items: [
    ["**Internal health locus of control**", "\"My health depends on what **I** do\" — e.g. \"I recovered because I took my drugs correctly\" — usually **better adherence**"],
    ["**External health locus of control**", "\"My health depends on **fate, luck, God or others**\" — needs different motivation and teaching"],
  ] },
  { type: "table", head: ["Type", "Traits", "Health tendency"], rows: [
    ["**Type A**", "Competitive, impatient, time-pressured", "Stress-related illness (e.g. heart disease)"],
    ["Type B", "Relaxed, easy-going", "Less stress"],
    ["**Type C**", "Passive, **suppresses emotions**", "**Delays seeking care**"],
  ] },
  { type: "list", items: [
    "Coping: **problem-focused** (tackle the problem), **emotion-focused** (manage feelings), **avoidance** (often maladaptive)",
    "Communication: assertive vs passive patients, trust vs suspicion, how pain and emotion are expressed",
  ] },
  { type: "h", text: "2 · Nursing strategies" },
  { type: "list", items: [
    "Identify behaviour patterns early; build a **therapeutic relationship**; **individualise** care — care is not one size fits all",
    "Anxious patients: reassurance and calm explanation. Overwhelmed patients: **simple instructions in small steps**. Independent patients: encourage **autonomy**",
    "Be culturally sensitive: **ask rather than assume**, avoid stereotyping, respect beliefs while promoting health",
    "Ethics: respect autonomy, **avoid labelling** patients, maintain dignity and confidentiality",
  ] },
  { type: "tip", text: "Case: a 45-year-old man delays seeking care for chest pain — consider stoicism, denial, external locus of control or Type C traits; respond with calm, non-judgemental explanation of the danger and clear steps to get help." },
]);

export const PERIOP_NOTES4_MODULE = {
  id: "periop-class-notes-4", title: "Course Notes IV", icon: "📘",
  description: "Hydrocephalus and shunts, PACU, principles of anaesthesia, pharmacology, safer surgery steps and children, TURP, testicular biopsy, urological instruments, ergonomics and health-seeking behaviour.",
  lessons: [PCN4_HYDROCEPHALUS, PCN4_PACU, PCN4_ANAES_PRINCIPLES, PCN4_PHARMACOLOGY, PCN4_SAFE_SURGERY_CHILDREN, PCN4_TURP, PCN4_TESTICULAR_BIOPSY, PCN4_URO_INSTRUMENTS, PCN4_ERGONOMICS, PCN4_HEALTH_SEEKING],
};
