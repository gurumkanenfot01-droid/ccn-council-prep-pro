// "Anaesthesia & Pharmacology Notes": lessons written from the post-basic
// nursing anaesthesia (NAP/PAN) and pharmacology lecture notes — anaesthetic
// machine, general and spinal anaesthesia, pre-anaesthetic assessment, local
// and general anaesthetics, ANS drugs, muscle relaxants, opioids, NSAIDs,
// drug reactions, calculations and IV fluids, antiseptics, substance use,
// national drug policy and the essential medicines list, and behavioural
// science. Shown in both the Anaesthesia and the Perioperative apps.

const L = (id, title, summary, minutes, blocks) => ({ id: "anaes-n1-" + id, title, summary, minutes, blocks });

export const AN1_MACHINE = L("anaesthetic-machine", "The anaesthetic machine",
  "History, definition and types of anaesthetic machine, the main components from vaporiser to scavenging, the safety features, and the daily machine check.", 10, [
  { type: "p", text: "The **anaesthetic machine** delivers a **precisely known but variable mixture** of anaesthetic and life-sustaining gases (oxygen, air, nitrous oxide, volatile vapours) and lets the anaesthetist adjust it to keep the patient stably anaesthetised. Modern **anaesthetic workstations** add ventilators, monitors and alarms." },
  { type: "list", items: [
    "Introduced by **Henry Edmund Gaskin Boyle in 1917** (the \"Boyle's machine\", first built by the firm of Coxeter)",
    "Later additions: vaporiser bottles (1920), **carbon dioxide absorption** (1921), CO₂ flowmeter (1927), plunger device in the vaporiser (1930), dry **bobbin flowmeters** replacing water sight-feed (1933)",
    "Types: **intermittent-flow** (gas flows only on inspiration — e.g. Entonox apparatus) and **continuous-flow** (gas flows throughout — e.g. Boyle's, Dräger machines)",
  ] },
  { type: "h", text: "1 · Main components" },
  { type: "table", head: ["Component", "Function"], rows: [
    ["Gas supply", "**Pipelines** and back-up **cylinders** with pressure gauges and regulators"],
    ["**Flowmeters** (flow regulators)", "Control, measure and display the flow of each gas (bobbin or ball must spin freely)"],
    ["**Vaporiser**", "Converts liquid volatile agent (sevoflurane, isoflurane, halothane) into vapour added to the fresh gas at a set concentration; agent-specific"],
    ["Common gas outlet / fresh gas supply", "Delivers the final gas and vapour mixture to the breathing system"],
    ["**Breathing system**", "Tubing that carries gases to and from the patient (circle system or Mapleson systems)"],
    ["**CO₂ absorber** (soda lime canister)", "Removes exhaled CO₂ in a circle system so low fresh-gas flows can be used — efficient, less pollution; **changes colour when exhausted**"],
    ["**APL (adjustable pressure-limiting) valve**", "Controls pressure in the breathing system and lets excess gas escape"],
    ["**Oxygen flush**", "Delivers **100% oxygen** at high flow directly to the common gas outlet, bypassing flowmeters and vaporisers"],
    ["Ventilator (bellows)", "Breathes for the patient; modern machines have several modes"],
    ["**Scavenging system**", "Removes waste anaesthetic gases from the theatre"],
    ["Monitors", "SpO₂, ECG, BP, capnography, gas analysis — free the anaesthetist's hands for other tasks"],
  ] },
  { type: "h", text: "2 · Safety features" },
  { type: "list", items: [
    "**Colour-coded** pipelines, cylinders, pressure gauges and flowmeters; **non-interchangeable** pipeline connectors",
    "**Pin index system** on cylinder yokes — each gas has a unique pin pattern so the wrong cylinder cannot be fitted",
    "Oxygen flowmeter knob is **distinctively shaped**; oxygen is added **last** (downstream) to the mixture so a leak upstream does not cause a hypoxic mixture",
    "**Oxygen–nitrous oxide interlink** (hypoxic guard) — prevents delivery of less than about 25% oxygen",
    "**Oxygen failure warning alarm**; emergency oxygen flush; pressure-relief valve; **keyed vaporiser fillers**; back-up battery; capnography and agent monitoring; scavenging",
  ] },
  { type: "h", text: "3 · Daily machine check" },
  { type: "steps", items: [
    "Inspect the whole machine; check vaporisers are filled and correctly seated",
    "Check the **colour of the CO₂ absorbent** for exhaustion",
    "Confirm the **oxygen supply** is on; check **pipeline and cylinder pressures**",
    "Check each **flowmeter** bobbin moves and spins freely",
    "**Leak test** the breathing system: close the APL valve and occlude the patient end, then pressurise",
    "Check the **ventilator**, suction, monitors and alarms; have a self-inflating bag ready as back-up",
  ] },
]);

export const AN1_GA = L("general-anaesthesia", "General anaesthesia: history, components, routes and stages",
  "Milestones in the history of anaesthesia, definition and components of general anaesthesia, routes of induction, Guedel's stages and planes, maintenance (inhalational and TIVA), muscle relaxation, reversal and pre-anaesthetic medication.", 12, [
  { type: "p", text: "**General anaesthesia (GA)** is a drug-induced, **reversible** depression of the central nervous system causing loss of perception of and response to stimuli, so that surgery can be done safely and painlessly. Before anaesthesia, pain was thought an unavoidable part of surgery." },
  { type: "table", head: ["Year", "Milestone"], rows: [
    ["1540", "Ether prepared by **Valerius Cordus** (\"sweet oil of vitriol\")"],
    ["1772", "**Joseph Priestley** prepared nitrous oxide"],
    ["1842", "**Crawford Long** used ether for surgery (not published at the time)"],
    ["1844", "**Horace Wells** (dentist) used nitrous oxide for tooth extraction"],
    ["**16 October 1846**", "**William Morton** (Boston dentist) gave the first public demonstration of **ether** anaesthesia at Massachusetts General Hospital (\"ether dome\")"],
    ["1847", "**James Simpson** introduced **chloroform**"],
    ["1853", "**John Snow** gave chloroform to **Queen Victoria** at the birth of Prince Leopold"],
    ["1855", "**Alexander Wood** invented the hypodermic syringe"],
    ["1930s", "Thiopentone introduced into practice (synthesised 1932)"],
    ["1956", "**Halothane** released (developed 1951)"],
    ["1970", "**Ketamine** released"],
  ] },
  { type: "key", items: [
    ["Triad of GA", "**Unconsciousness (hypnosis/amnesia), analgesia and muscle relaxation** — plus abolition of somatic and autonomic reflexes"],
    ["Balanced anaesthesia", "A **combination** of drugs (IV induction, inhalational maintenance, opioid, muscle relaxant), each for one component, so lower doses of each are needed"],
  ] },
  { type: "h", text: "1 · Routes of induction" },
  { type: "table", head: ["Route", "Notes"], rows: [
    ["**Intravenous**", "Fastest and commonest in adults (one arm–brain circulation time); needle may upset small children"],
    ["**Inhalational** (gas induction)", "Popular for **young children**; slower but more easily reversed; preferred with **partial airway obstruction** (spontaneous breathing is kept)"],
    ["**Intramuscular**", "When IV access is impossible and a mask is not tolerated — e.g. extensive burns; **ketamine** is the usual drug"],
    ["Rectal", "Rarely used (some paediatric sedation)"],
  ] },
  { type: "h", text: "2 · Guedel's stages (seen with ether)" },
  { type: "table", head: ["Stage", "From → to", "Features"], rows: [
    ["I · Analgesia", "Start of induction → loss of consciousness", "Analgesia, sedation, amnesia; reflexes and breathing normal"],
    ["II · Excitement (delirium)", "Loss of consciousness → regular breathing", "Struggling, breath-holding, irregular breathing, raised muscle tone, **dilated pupils**, tachycardia, hypertension; risk of **vomiting and laryngospasm** — **do not stimulate**; pass through quickly"],
    ["III · Surgical anaesthesia", "Regular breathing → cessation of spontaneous breathing", "Target stage; 4 planes: 1 roving eyeballs; 2 loss of corneal and laryngeal reflexes; 3 pupils dilating, light reflex lost; 4 intercostal paralysis, diaphragmatic breathing"],
    ["IV · Medullary paralysis (overdose)", "Respiratory arrest → circulatory failure", "Fixed dilated pupils, flaccid muscles, imperceptible pulse — **lethal** without immediate support; lighten anaesthesia"],
  ] },
  { type: "list", items: [
    "Modern fast IV induction, premedication and monitoring mean the stages are seldom seen clearly; depth is judged by vital-sign responses to stimulation (light anaesthesia: BP and heart rate rise on incision)",
    "Maintenance: **inhalational** agents (with oxygen ± nitrous oxide) or **TIVA** (total intravenous anaesthesia), most often a **propofol infusion** with an opioid",
    "**Muscle relaxants** allow surgery in body cavities without very deep anaesthesia and ease intubation. **Non-depolarising** (atracurium, vecuronium, rocuronium, pancuronium) are reversed with **neostigmine + glycopyrrolate/atropine**; **depolarising** (suxamethonium) is not reversed this way",
    "Emergence: volatile agents switched off and **100% oxygen** given until the patient is fully awake and protecting the airway",
  ] },
  { type: "h", text: "3 · Pre-anaesthetic medication" },
  { type: "table", head: ["Aim", "Drugs"], rows: [
    ["Relieve **anxiety**, amnesia, smooth induction", "Benzodiazepines — **midazolam**, diazepam, lorazepam"],
    ["Analgesia, reduce anaesthetic needs", "Opioids — morphine, pethidine"],
    ["Reduce **secretions**, block vagal reflexes", "**Anticholinergics** — atropine, hyoscine, **glycopyrrolate**"],
    ["Prevent nausea and vomiting", "Antiemetics — metoclopramide, promethazine, ondansetron"],
    ["Reduce **gastric acidity and volume** (aspiration)", "**H₂ blockers** (ranitidine) or **PPIs** (omeprazole), sodium citrate"],
  ] },
]);

export const AN1_GA_DRUGS = L("general-anaesthetic-drugs", "General anaesthetic drugs: inhalational and intravenous agents",
  "Properties of an ideal anaesthetic, mechanisms, blood:gas and oil:gas partition coefficients, nitrous oxide, ether, halothane, enflurane, isoflurane, sevoflurane and desflurane, and IV agents — thiopentone, propofol, ketamine, etomidate, benzodiazepines and fentanyl.", 14, [
  { type: "key", items: [
    ["Ideal agent — for the patient", "Pleasant, non-irritant, rapid smooth induction and recovery, no nausea"],
    ["For the surgeon", "Analgesia, immobility, muscle relaxation; **non-inflammable and non-explosive**"],
    ["For the anaesthetist", "Potent, wide safety margin, no cardiac or organ toxicity, cheap, stable, no reaction with rubber or **soda lime**, quick control of depth"],
    ["Mechanism", "Most agents enhance **GABA-A** (and glycine) inhibitory receptors; **ketamine, nitrous oxide and xenon block NMDA** receptors"],
  ] },
  { type: "h", text: "1 · Inhalational pharmacokinetics" },
  { type: "list", items: [
    "**Blood:gas partition coefficient** = solubility in blood. **Low** coefficient → blood saturates quickly → **fast induction and recovery** (desflurane 0.42, nitrous oxide 0.47, sevoflurane 0.65). **High** coefficient → slow (halothane 2.4, ether very high)",
    "**Oil:gas partition coefficient** = lipid solubility = **potency**. Higher oil:gas → more potent → lower **MAC** (halothane is very potent; nitrous oxide is weak)",
    "Uptake also depends on inspired concentration, ventilation, cardiac output and cerebral blood flow",
    "Elimination is mainly **unchanged through the lungs** (route in = route out); halothane is the most metabolised (about 20%)",
  ] },
  { type: "table", head: ["Agent", "Key points"], rows: [
    ["**Nitrous oxide** (\"laughing gas\")", "Colourless, sweet-smelling, non-irritant, non-inflammable; **good analgesic, weak anaesthetic** (cannot produce anaesthesia alone without hypoxia); used as a **carrier/adjuvant** and with O₂ (Entonox) in labour and dentistry. Problems: **diffusion hypoxia** at the end (give 100% O₂), **expands gas-filled spaces** (pneumothorax, bowel, middle ear), inhibits **methionine synthase/vitamin B12** with prolonged exposure"],
    ["Diethyl ether", "Pungent, **inflammable and explosive**; good analgesic and relaxant, wide safety margin, respiratory stimulation; slow unpleasant induction, secretions, nausea — no longer used"],
    ["**Halothane**", "Sweet, non-irritant, **amber bottle** (light-sensitive); potent; smooth gas induction in children; **bronchodilator**. Disadvantages: myocardial depression, bradycardia, **sensitises the heart to adrenaline (arrhythmias)**, **halothane hepatitis** (about 1 in 10,000), malignant hyperthermia trigger, uterine relaxation (bleeding)"],
    ["Enflurane", "Can cause **seizure-like EEG**; fluoride-related renal toxicity — largely abandoned"],
    ["**Isoflurane**", "Pungent (not used for induction), good relaxation, **cardiovascular stability**, no sensitisation to adrenaline, preferred in neurosurgery; respiratory depression"],
    ["**Sevoflurane**", "Sweet, non-irritant, **rapid induction and recovery** — the agent of choice for **gas induction** in children and adults"],
    ["**Desflurane**", "Lowest blood:gas coefficient — fastest wake-up; pungent; needs a heated, pressurised vaporiser"],
  ] },
  { type: "h", text: "2 · Intravenous agents" },
  { type: "table", head: ["Drug", "Dose / features", "Cautions"], rows: [
    ["**Thiopentone** (ultra-short barbiturate)", "3–5 mg/kg as **2.5%** alkaline solution; sleep in one arm–brain time; action ends by **redistribution** (brain → muscle → fat); anticonvulsant", "Hypotension, respiratory depression, laryngospasm; **extravasation or intra-arterial injection → necrosis/gangrene**; incompatible with suxamethonium in the syringe; porphyria"],
    ["**Propofol**", "1% white oil-in-water emulsion; induction **1.5–2.5 mg/kg**; rapid smooth recovery, **little nausea**; used for **TIVA** and sedation", "**Pain on injection**, hypotension, apnoea, bradycardia; strict asepsis (lipid supports bacterial growth)"],
    ["**Ketamine**", "**Dissociative anaesthesia** (analgesia, amnesia, eyes open, nystagmus); **IV 1–2 mg/kg, IM 5–10 mg/kg**; keeps airway reflexes and **raises BP and heart rate**; **bronchodilator**", "**Emergence phenomena** (hallucinations, delirium — reduced by benzodiazepine), raised ICP and IOP, secretions (give atropine/glycopyrrolate). Useful in **shock, asthma, burns dressings, field and low-resource settings**"],
    ["Etomidate", "Cardiovascularly stable", "Adrenal suppression, myoclonus, PONV"],
    ["Benzodiazepines", "Midazolam, diazepam — sedation, amnesia, co-induction", "Respiratory depression; reversed by **flumazenil**"],
    ["**Fentanyl**", "Potent short-acting opioid (2–4 mcg/kg in balanced anaesthesia); smooth induction, blunts intubation response", "Respiratory depression, **chest-wall rigidity** at high doses, nausea, itching — reversed by naloxone"],
  ] },
  { type: "list", items: [
    "Typical sequence: pre-assessment → premedication → **IV induction** (propofol/thiopentone) → **muscle relaxant** → intubation → maintenance with O₂ ± N₂O + volatile → stop agents → recovery",
    "Complications during anaesthesia: respiratory depression, secretions, arrhythmias, hypotension, **aspiration**, laryngospasm, **awareness**, fire/explosion. After: nausea and vomiting, prolonged sedation, pneumonia, nerve palsies, emergence delirium, cognitive dysfunction",
  ] },
]);

export const AN1_PREASSESS = L("pre-anaesthetic-assessment", "Pre-anaesthetic assessment and preparation",
  "Purposes and timing, history, examination and systems review, airway assessment (Mallampati, mouth opening, neck), breath-holding test, ASA classification, guideline investigations, informed consent, fasting and patient preparation, and premedication.", 13, [
  { type: "p", text: "Pre-anaesthetic assessment identifies **co-morbidities** that could cause complications, builds **rapport**, reduces anxiety and allows a safe **anaesthetic plan**. **Inadequate pre-operative planning and preparation errors are among the commonest causes of anaesthetic complications.** It is ideally done **24 hours to 4 weeks** before elective surgery." },
  { type: "list", items: [
    "Goals: confirm benefit outweighs risk; educate and reduce anxiety; anticipate problems; history; examination; select tests; **plan the technique**; **informed consent**; give instructions; build a relationship",
    "Introduce yourself, confirm identity, planned surgery and indication; have documentation, stethoscope, BP apparatus and scale ready",
  ] },
  { type: "h", text: "1 · History" },
  { type: "list", items: [
    "Present complaint and other problems; **all medicines** including over-the-counter and **herbal**; alcohol, tobacco and illicit drugs",
    "**Previous anaesthetics**: difficult airway or IV access, prolonged emergence, **PONV**, reactions",
    "Past surgery; **family history** — **malignant hyperthermia**, suxamethonium apnoea (pseudocholinesterase deficiency), porphyria, haemoglobinopathies (sickle cell)",
    "**Allergies** (drugs, foods, adhesives, **latex**) and the reaction",
    "**Smoking**: pack-years; stopping even **12–24 hours** before surgery lowers carbon monoxide and nicotine effects (tachycardia, hypertension); weeks of stopping improves the airways",
    "**Alcohol**: amount and last drink (cardiomyopathy, liver disease, withdrawal)",
    "Systems: **cardiovascular** (hypertension, IHD, arrhythmias), **respiratory** (asthma, COPD, **sleep apnoea**), GI (reflux), **endocrine** (diabetes, thyroid, adrenal/steroids), **haematological** (bleeding, clots, **anticoagulants**), renal, liver, neurological, musculoskeletal and spine",
  ] },
  { type: "h", text: "2 · Examination and airway" },
  { type: "list", items: [
    "Vital signs, weight and height (BMI); heart sounds; lung air entry; GCS in unconscious patients",
    "Airway: teeth (loose, caps, prominent upper incisors), **mouth opening** (interincisor gap), tongue size, beard, **neck length, thickness and movement**, thyromental distance, jaw protrusion",
  ] },
  { type: "table", head: ["Mallampati class", "Structures seen (patient sitting, mouth open, tongue out, no phonation)"], rows: [
    ["I", "Soft palate, fauces, **uvula** and **tonsillar pillars**"],
    ["II", "Soft palate, fauces, uvula (pillars hidden)"],
    ["III", "Soft palate and **base of uvula** only"],
    ["IV", "**Hard palate only** — predicts difficult intubation"],
  ] },
  { type: "key", items: [
    ["Breath-holding test", "After full expiration then deep inspiration, hold the breath: normal **30–90 s**; **15–25 s borderline**; **under 15 s** = severely reduced cardiorespiratory reserve"],
  ] },
  { type: "table", head: ["ASA class", "Description"], rows: [
    ["I", "Normal healthy patient"],
    ["II", "Mild systemic disease (controlled hypertension, smoker, pregnancy, mild obesity)"],
    ["III", "Severe systemic disease that limits activity"],
    ["IV", "Severe systemic disease that is a **constant threat to life**"],
    ["V", "**Moribund** — not expected to survive without the operation"],
    ["VI", "Brain-dead organ donor"],
  ] },
  { type: "p", text: "An **E** is added for emergency surgery (e.g. **ASA 2E**). Risk of complications and death rises with ASA class." },
  { type: "h", text: "3 · Investigations" },
  { type: "p", text: "Order tests only if they will **give new information** or **change management**. Typical guideline:" },
  { type: "table", head: ["Test", "Usually for"], rows: [
    ["Urinalysis", "All patients"],
    ["FBC / Hb", "Adult women, men over 50, expected blood loss, anaemia"],
    ["Urea, creatinine, electrolytes", "Over 65, cardiovascular, renal, liver or metabolic disease, diabetes, diuretics, abnormal urinalysis"],
    ["Blood glucose", "Diabetes, vascular disease, steroids"],
    ["Liver function", "Liver disease, alcohol excess, malnutrition"],
    ["**ECG**", "Over 50 (smokers), heart disease, diuretics, chronic lung disease"],
    ["Chest X-ray", "Cardiorespiratory disease, previous abnormal film, goitre, possible lung tumour"],
  ] },
  { type: "h", text: "4 · Consent and preparation" },
  { type: "list", items: [
    "**Informed consent**: explain options (general, regional, local, sedation), realistic risks, benefits and alternatives to a **competent** patient; treating without consent may be **assault and battery**; written consent is advisable",
    "**Fasting**: establish time of last food and drink — **aspiration of gastric contents** is a leading cause of anaesthetic death (typical: solids 6 h, milk 4–6 h, clear fluids 2 h)",
    "Remove **dentures, prostheses, contact lenses, jewellery, make-up and nail polish** (they hide cyanosis and interfere with oximetry)",
    "Blood group and cross-match if needed; **wide-bore cannula**; oral hygiene; shave if needed; give prescribed **premedication 1–2 hours** before theatre",
  ] },
]);

export const AN1_SPINAL = L("spinal-anaesthesia", "Spinal (subarachnoid) anaesthesia",
  "History, applied anatomy of the spine and spinal cord, structures crossed by the needle, indications, equipment, preparation, the technique step by step, drugs and baricity, block height, needles, contraindications, complications and advantages.", 15, [
  { type: "p", text: "**Spinal anaesthesia** (subarachnoid, intrathecal or intradural block) is injection of local anaesthetic (± opioid) into the **CSF in the subarachnoid space**, usually below where the spinal cord ends, giving dense sensory, motor and autonomic block of the lower body." },
  { type: "list", items: [
    "**1885** — **J. Leonard Corning** gave the first (accidental) neuraxial injection",
    "**1898** — **August Bier** performed the first **planned spinal anaesthetic** for surgery (and suffered the first post-dural puncture headache)",
    "Hingson (USA) developed **continuous caudal** anaesthesia; **bupivacaine** was synthesised in **1957** (Ekenstam)",
  ] },
  { type: "h", text: "1 · Applied anatomy" },
  { type: "list", items: [
    "**33 vertebrae**: 7 cervical, 12 thoracic, 5 lumbar, 5 fused sacral, 4 fused coccygeal; **31 pairs** of spinal nerves",
    "Curves: cervical and lumbar **lordosis**, thoracic and sacral **kyphosis** — affect where hyperbaric solution settles",
    "Spinal cord ends at **L1–L2 in adults** and about **L3 in newborns**; below this lies the **cauda equina** — so puncture at **L3–L4 or L4–L5**",
    "**Tuffier's line** (joining the top of the iliac crests) crosses about **L4** or the L4–L5 space",
    "**Dural sac** ends at **S2 in adults** (about S3–S4 in infants); the subarachnoid space contains **CSF**",
    "Meninges from inside out: **pia, arachnoid, dura** mater",
  ] },
  { type: "table", head: ["Order", "Structures crossed by a midline spinal needle"], rows: [
    ["1–2", "Skin, subcutaneous tissue"],
    ["3", "**Supraspinous ligament** (joins tips of spinous processes)"],
    ["4", "**Interspinous ligament**"],
    ["5", "**Ligamentum flavum** (yellow elastic ligament — the \"give\")"],
    ["6", "**Epidural space** (end-point for an epidural)"],
    ["7–8", "**Dura** and **arachnoid** (\"pop\")"],
    ["9", "**Subarachnoid space** — CSF flows back"],
  ] },
  { type: "h", text: "2 · Indications" },
  { type: "list", items: [
    "Lower limb and pelvic orthopaedics; hernia, hydrocele, perineal and anal surgery, appendicectomy",
    "Obstetrics and gynaecology — **caesarean section**, hysterectomy, myomectomy",
    "Urology — TURP, bladder and ureteric stones",
    "Patients at higher risk from GA — chronic lung disease, diabetes, renal or liver disease, many elderly patients",
  ] },
  { type: "h", text: "3 · Preparation and technique" },
  { type: "list", items: [
    "**Consent**; resuscitation drugs and equipment ready; **wide-bore IV cannula (16–18G)**; monitoring (ECG, BP, SpO₂)",
    "**Preload/co-load** with crystalloid (about 500–1,000 ml as indicated) and vasopressors (ephedrine, phenylephrine) ready for hypotension",
    "Position: **sitting** or **lateral** (flexed — \"curl like a prawn\", chin to chest, knees up) to open the spaces; approach midline (commonest), paramedian or lumbosacral (Taylor)",
    "Sterile trolley: spinal needle and **introducer**, 5 ml and 2 ml syringes, needles, gallipots, gauze, antiseptic, sponge-holding forceps, sterile gloves, dressing",
  ] },
  { type: "steps", items: [
    "Scrub, gown and glove; clean the back with antiseptic in widening circles and **let it dry** (chlorhexidine on the needle is neurotoxic); drape",
    "**Read the label** and draw up the exact dose of spinal local anaesthetic (e.g. **0.5% hyperbaric bupivacaine**); separately draw up 1–2% lidocaine for the skin",
    "Identify the space (Tuffier's line); raise a skin wheal with local anaesthetic",
    "Insert the introducer, then the spinal needle with **stylet in place**, in the midline, slightly cephalad, until the \"**pop**\" of the dura (about 4–6 cm)",
    "Remove the stylet and wait for **free flow of clear CSF** (may take 20–30 s with a 25G needle)",
    "Steady the needle hub with the back of the non-dominant hand against the patient; attach the syringe, **aspirate gently** to confirm CSF, then inject slowly",
    "Withdraw needle and introducer together; apply a dressing; position the patient; **check the block level** (cold, pinprick) and motor block; monitor BP closely; document",
  ] },
  { type: "h", text: "4 · Drugs, block height and needles" },
  { type: "list", items: [
    "Local anaesthetic blocks **sodium channels** in the nerve roots: **autonomic** fibres block first, then sensory, then motor (recovery in reverse)",
    "**Bupivacaine 0.5% heavy** (hyperbaric, with **8% glucose**) is most used; lidocaine 5% heavy is now rarely used (transient neurological symptoms); also levobupivacaine, ropivacaine, tetracaine",
    "**Hyperbaric** solutions (heavier than CSF, contain dextrose) **sink** with gravity — position guides spread. Adjuvants: **opioids** (fentanyl, morphine) for longer analgesia",
    "Block height affected by: **dose, volume, concentration, baricity**, patient **position**, height, age, pregnancy and raised intra-abdominal pressure, site and speed of injection. For caesarean section a block to **T4** is needed",
    "Needles: **cutting** (Quincke, Babcock) or **pencil-point** (Whitacre, Sprotte, Pitkin) — pencil-point and finer gauges (25–27G) cause **fewer post-dural puncture headaches**",
  ] },
  { type: "h", text: "5 · Contraindications and complications" },
  { type: "table", head: ["Absolute contraindications", "Relative contraindications"], rows: [
    ["**Patient refusal**; **raised intracranial pressure**; severe **hypovolaemia/shock**; **coagulopathy** or full anticoagulation/thrombolysis; **local infection** at the site; septicaemia", "Severe anaemia, fixed cardiac output (severe aortic stenosis), uncontrolled hypertension, recent MI, spinal deformity or previous spinal surgery, some neurological disease, uncooperative patient, psychiatric disorder, unwilling surgeon"],
  ] },
  { type: "list", items: [
    "**Hypotension** (sympathetic block — vasodilatation) and **bradycardia** (block above T4 affects cardiac accelerator fibres) — fluids, vasopressors (ephedrine/phenylephrine), atropine, left uterine tilt in pregnancy",
    "**High or total spinal**: breathlessness, weak hands, apnoea, unconsciousness, cardiac arrest — airway, ventilation, circulatory support",
    "Nausea and vomiting (often a sign of hypotension), shivering, **urinary retention**, **post-dural puncture headache** (worse sitting/standing — fluids, analgesia, caffeine, epidural blood patch)",
    "Rare: **spinal/epidural haematoma**, infection (meningitis, abscess), nerve injury, arachnoiditis, back pain",
  ] },
  { type: "key", items: [
    ["Advantages over GA", "Cheap; **patient awake** with own airway — **less aspiration**, no intubation problems; fewer respiratory complications; less blood loss; **less DVT**; good relaxation; **post-operative analgesia**; mother awake at caesarean section"],
  ] },
]);

export const AN1_LOCAL = L("local-anaesthetics", "Local anaesthetics",
  "General vs local anaesthesia, properties of an ideal local anaesthetic, ester and amide groups, mechanism and order of block, pharmacokinetics, techniques, adrenaline, individual agents, toxicity (LAST), allergy and safe practice.", 13, [
  { type: "p", text: "**Local anaesthetics** are drugs that, applied to nerve tissue, **reversibly block nerve conduction** and abolish sensation in the area supplied — **without loss of consciousness**." },
  { type: "table", head: ["", "General anaesthesia", "Local anaesthesia"], rows: [
    ["Site of action", "CNS", "Peripheral nerves"],
    ["Area", "Whole body", "Restricted area"],
    ["Consciousness", "Lost", "Kept"],
    ["Vital function support", "Essential", "Usually not needed"],
    ["Poor-health patients", "Riskier", "Safer"],
    ["Uncooperative patients", "Possible", "Not possible"],
    ["Use", "Major surgery", "Minor surgery and regional blocks"],
  ] },
  { type: "h", text: "1 · Classification" },
  { type: "table", head: ["Esters", "Amides"], rows: [
    ["**Cocaine, procaine, chloroprocaine, tetracaine (amethocaine), benzocaine**", "**Lidocaine (lignocaine), bupivacaine, levobupivacaine, ropivacaine, prilocaine, mepivacaine, articaine**"],
    ["Broken down by **plasma pseudocholinesterase** — short half-life", "Metabolised in the **liver** — caution in liver disease and heart failure"],
    ["More **allergy** (metabolite **PABA**); allergy to one ester excludes all esters", "True allergy **very rare**; more intense, longer-lasting block"],
  ] },
  { type: "tip", text: "Memory trick: amides have an **extra \"i\"** before \"-caine\" (l**i**doca**i**ne, bup**i**vaca**i**ne, pr**i**locaine); esters do not (procaine, cocaine, tetracaine)." },
  { type: "list", items: [
    "Duration: **short** — procaine; **medium** — lidocaine, prilocaine, mepivacaine, cocaine; **long** — bupivacaine, ropivacaine, tetracaine",
    "Mechanism: block **voltage-gated sodium channels** from inside the nerve, stopping depolarisation and impulse conduction; they enter the nerve in the **un-ionised** form — so they work poorly in **acidic, infected tissue**",
    "Order of block: **autonomic → pain → temperature → touch → deep pressure → motor** (small fibres first); recovery in reverse",
    "**Adrenaline (1:200,000)** causes vasoconstriction → **slower absorption, longer action, lower toxicity, less bleeding**. **Never use adrenaline-containing solutions in end-artery areas** (fingers, toes, penis, ears, nose tip); caution in ischaemic heart disease, arrhythmias, uncontrolled hypertension",
  ] },
  { type: "h", text: "2 · Techniques" },
  { type: "table", head: ["Technique", "What it is"], rows: [
    ["**Surface (topical)**", "On mucous membranes — nose, mouth, throat, eye, urethra (lidocaine gel/spray, tetracaine, cocaine, benzocaine)"],
    ["**Infiltration**", "Injected into the tissue to be cut (lidocaine 1%, bupivacaine 0.25%)"],
    ["**Field block**", "Injected around the area so all nerves entering it are blocked (hernia, scalp) — larger area with less drug"],
    ["**Nerve block**", "Around a named nerve or plexus (digital, ulnar, femoral, brachial plexus) — lasts longer"],
    ["**IV regional (Bier's block)**", "Lidocaine (prilocaine) injected IV into a limb isolated by a **tourniquet**; **never bupivacaine** (cardiotoxic); tourniquet must not be released early (risk of toxicity)"],
    ["**Epidural**", "Into the epidural space (thoracic, lumbar or **caudal**) — acts on nerve roots; used for surgery and **labour analgesia**"],
    ["**Spinal**", "Into the CSF of the subarachnoid space below L2"],
  ] },
  { type: "h", text: "3 · Individual agents" },
  { type: "list", items: [
    "**Lidocaine**: most widely used; fast onset, intermediate duration; all routes; also an **antiarrhythmic**; max about **3 mg/kg plain, 7 mg/kg with adrenaline**",
    "**Bupivacaine**: slow onset, **long** duration; **sensory–motor separation** at low concentrations (labour epidurals — mother can still push); the **most cardiotoxic** local anaesthetic; max about **2 mg/kg**; never for Bier's block",
    "**Ropivacaine / levobupivacaine**: similar to bupivacaine with **less cardiotoxicity**",
    "**Cocaine**: topical only (nose), **intrinsic vasoconstrictor** — never add adrenaline; arrhythmias, hyperpyrexia",
    "**Benzocaine**: topical only; can cause **methaemoglobinaemia** (so can prilocaine)",
    "**EMLA** (eutectic mixture of lidocaine 2.5% + prilocaine 2.5%) — anaesthetises **intact skin** before cannulation in children (apply 45–60 min before)",
    "**Oxethazaine** — stays un-ionised in stomach acid, used for gastritis pain",
  ] },
  { type: "warn", text: "**Local anaesthetic systemic toxicity (LAST)**: early **circumoral numbness, metallic taste, tinnitus, light-headedness, twitching**, then **seizures**, coma, arrhythmias and **cardiac arrest**. Stop injecting, call for help, airway and oxygen, control seizures (benzodiazepine), CPR if needed, and give **20% lipid emulsion (1.5 ml/kg bolus, then infusion)**." },
  { type: "list", items: [
    "Prevention: ask about allergy; calculate the **maximum safe dose** by weight (especially children); **aspirate before injecting**; inject slowly in small increments; watch face, speech and pulse; caution in liver and heart disease",
    "Allergy: true amide allergy is rare; reactions are often to **preservatives** (methylparaben) in multi-dose vials or are vasovagal or adrenaline effects",
  ] },
]);

export const AN1_ANS = L("autonomic-drugs", "Autonomic nervous system and its drugs",
  "Sympathetic and parasympathetic systems, neurotransmitters and receptors (α1, α2, β1, β2, dopaminergic, muscarinic, nicotinic), adrenergic agonists and blockers, cholinergic drugs and anticholinergics with uses, side effects and anaesthetic relevance.", 12, [
  { type: "p", text: "The **autonomic nervous system (ANS)** controls involuntary functions — heart, blood vessels, airways, gut, bladder, eyes and glands. It has **sympathetic** (\"fight or flight\") and **parasympathetic** (\"rest and digest\") divisions. The somatic system controls voluntary skeletal muscle." },
  { type: "table", head: ["", "Sympathetic (adrenergic)", "Parasympathetic (cholinergic)"], rows: [
    ["Main transmitter at organ", "**Noradrenaline** (norepinephrine)", "**Acetylcholine**"],
    ["Heart", "↑ rate and force", "↓ rate (vagus)"],
    ["Pupil", "**Dilates** (mydriasis)", "**Constricts** (miosis)"],
    ["Airways", "Bronchodilate (β2)", "Bronchoconstrict, ↑ secretions"],
    ["Gut and bladder", "↓ motility, retention", "↑ motility, voiding"],
    ["Drugs that mimic", "**Sympathomimetics / adrenergic agonists**", "**Parasympathomimetics / cholinergic agonists**"],
    ["Drugs that block", "**Sympatholytics / adrenergic blockers**", "**Parasympatholytics / anticholinergics**"],
  ] },
  { type: "h", text: "1 · Adrenergic receptors" },
  { type: "table", head: ["Receptor", "Main effect"], rows: [
    ["**α1**", "**Vasoconstriction** → ↑ BP; pupil dilation"],
    ["α2", "Inhibits noradrenaline release (presynaptic) → ↓ sympathetic tone, ↓ BP (clonidine)"],
    ["**β1**", "**Heart**: ↑ rate and force of contraction"],
    ["**β2**", "**Relaxes smooth muscle** — bronchi, uterus, some blood vessels"],
    ["Dopaminergic", "Dilates renal and mesenteric vessels"],
  ] },
  { type: "list", items: [
    "Sympathomimetics: **direct** (adrenaline, noradrenaline — act on receptors), **indirect** (amphetamine — release noradrenaline), **mixed** (**ephedrine** — both; used for spinal hypotension)",
    "**Adrenaline**: α and β — anaphylaxis, cardiac arrest, added to local anaesthetic. **Salbutamol (albuterol)**: β2 — bronchospasm, asthma; side effects tremor, tachycardia. **Dopamine**: α1, β1 and dopaminergic — shock, low cardiac output",
    "β-blockers: **non-selective** (propranolol — avoid in **asthma** and heart block) vs **cardioselective β1** (atenolol, metoprolol, esmolol — safer in asthma); uses hypertension, angina, arrhythmias; side effects bradycardia, heart failure, bronchospasm, **masked hypoglycaemia**",
    "α-blockers: **prazosin** (first-dose postural hypotension), phentolamine",
  ] },
  { type: "h", text: "2 · Cholinergic system" },
  { type: "list", items: [
    "Receptors: **muscarinic** (smooth muscle, heart, glands) and **nicotinic** (**skeletal muscle** neuromuscular junction, autonomic ganglia)",
    "Direct cholinergic drugs: **bethanechol** (urinary retention — oral or SC only, **never IM/IV**: collapse), **pilocarpine** (glaucoma, miosis)",
    "Indirect (anticholinesterases): **neostigmine** (reverses non-depolarising relaxants, myasthenia), physostigmine, edrophonium",
    "**Anticholinergics** block muscarinic receptors: **atropine** (bradycardia, **reduce secretions**, organophosphate poisoning), **glycopyrrolate** (does not cross the BBB — less confusion; given with neostigmine), **hyoscine** (motion sickness patch, antisecretory, sedation)",
    "Anticholinergic effects: **dry mouth, tachycardia, dilated pupils and blurred vision, urinary retention, constipation, hot dry skin**, confusion in the elderly",
  ] },
  { type: "tip", text: "Anaesthetic relevance: **atropine/glycopyrrolate** treat bradycardia and dry secretions (ketamine); **ephedrine/phenylephrine** treat spinal hypotension; **neostigmine** must be given **with** an anticholinergic to prevent bradycardia and secretions." },
]);

export const AN1_RELAXANTS = L("muscle-relaxants", "Skeletal muscle relaxants and ganglion blockers",
  "Neuromuscular blockers vs spasmolytics, how acetylcholine works at the neuromuscular junction, non-depolarising (competitive) agents, suxamethonium (depolarising) and its adverse effects, reversal, dantrolene and malignant hyperthermia, interactions and ganglion blockers.", 12, [
  { type: "table", head: ["Group", "Examples", "Use"], rows: [
    ["**Neuromuscular blockers** (peripheral)", "Non-depolarising and depolarising agents", "Relaxation during **general anaesthesia**, intubation, ventilation — **no effect on consciousness or pain**"],
    ["**Spasmolytics** — central", "Diazepam, baclofen, tizanidine, chlorzoxazone", "Spasticity (cerebral palsy, MS, spinal injury)"],
    ["Spasmolytic — direct-acting", "**Dantrolene**", "**Malignant hyperthermia**, spasticity"],
  ] },
  { type: "p", text: "At the **neuromuscular junction**, the nerve impulse releases **acetylcholine (ACh)**, which binds **nicotinic receptors** on the motor end-plate → depolarisation → contraction. **Acetylcholinesterase** rapidly breaks ACh down." },
  { type: "h", text: "1 · Non-depolarising (competitive) blockers" },
  { type: "list", items: [
    "**Compete with ACh** for the receptor (affinity but no intrinsic activity) → **flaccid paralysis without fasciculation**",
    "Long-acting: **pancuronium**, tubocurarine. Intermediate: **atracurium, cisatracurium, vecuronium, rocuronium**. Short: mivacurium",
    "**Rocuronium** has rapid onset (used for **rapid sequence** induction; reversed rapidly by **sugammadex**). **Atracurium** breaks down by **Hofmann elimination** (independent of liver and kidney) — good in organ failure",
    "Order of paralysis: small fast muscles (**eyes, fingers**) → face, neck (swallowing, phonation) → limbs → trunk → **intercostals and diaphragm last**; recovery in reverse",
    "Older agents (tubocurarine) release **histamine** (hypotension, bronchospasm) and block ganglia; newer ones have little effect on BP",
    "**Reversal**: anticholinesterase **neostigmine** (increases ACh to out-compete the blocker) **with glycopyrrolate or atropine**; **sugammadex** encapsulates rocuronium/vecuronium",
    "Potentiated by **volatile agents**, **aminoglycosides** (gentamicin), **magnesium**, calcium-channel blockers, hypothermia, acidosis",
  ] },
  { type: "h", text: "2 · Depolarising blocker — suxamethonium (succinylcholine)" },
  { type: "list", items: [
    "Two ACh molecules joined; **agonist** at the nicotinic receptor → persistent depolarisation → **fasciculations** then flaccid paralysis (**phase I block**; prolonged use → phase II, \"dual block\")",
    "**Fastest onset (under 1 min) and shortest duration (about 5 min)** — ideal for **rapid sequence intubation**, ECT, short procedures",
    "Broken down by **plasma pseudocholinesterase**; **not reversed by neostigmine** (which prolongs it)",
  ] },
  { type: "table", head: ["Adverse effect", "Notes"], rows: [
    ["**Hyperkalaemia**", "K⁺ rises about 0.5 mmol/L — dangerous in **burns (after 24–48 h), crush injury, spinal cord injury, neuromuscular disease, renal failure**"],
    ["**Suxamethonium apnoea**", "Prolonged paralysis with **pseudocholinesterase deficiency** (inherited); **no antidote** — keep the patient **sedated and ventilated** until it wears off (fresh frozen plasma can supply the enzyme)"],
    ["**Malignant hyperthermia**", "Triggered by suxamethonium and **volatile agents** in susceptible patients"],
    ["Others", "**Muscle pains** (fasciculation), bradycardia (especially repeat doses and children), **raised intraocular**, intragastric and intracranial pressure"],
  ] },
  { type: "table", head: ["Competitive (non-depolarising)", "Suxamethonium (depolarising)"], rows: [
    ["Competitive antagonist", "Agonist — persistent depolarisation"],
    ["No fasciculations", "Fasciculations first"],
    ["Slower onset, longer duration", "Rapid onset, short duration"],
    ["**Reversed by neostigmine**", "Not reversed (neostigmine prolongs it)"],
    ["Some release histamine", "Little histamine release"],
  ] },
  { type: "warn", text: "**Malignant hyperthermia**: inherited abnormality of the **ryanodine receptor** causing uncontrolled **calcium release** in muscle. Signs: **rising end-tidal CO₂**, tachycardia, masseter spasm, rigidity, rising temperature, hyperkalaemia, acidosis. Stop triggers, 100% O₂ at high flow, **dantrolene 2.5 mg/kg IV** (repeat), active cooling, treat hyperkalaemia and acidosis." },
  { type: "list", items: [
    "**Ganglion blockers** (hexamethonium, trimethaphan, mecamylamine) block both sympathetic and parasympathetic ganglia — effect depends on the **dominant tone**: **hypotension** (vessels — sympathetic), **tachycardia**, mydriasis, blurred vision, dry mouth, constipation, urinary retention, impotence. Rarely used now (trimethaphan was used for controlled hypotension)",
  ] },
]);

export const AN1_OPIOIDS = L("opioid-analgesics", "Opioid analgesics and antagonists",
  "Terms (opioid, opiate, narcotic), opium alkaloids, receptors and mechanism, pure, partial and mixed agonists and antagonists, morphine's actions, kinetics, uses, adverse effects, poisoning and contraindications, other opioids, the WHO ladder, naloxone and withdrawal.", 14, [
  { type: "key", items: [
    ["Analgesic", "A drug that relieves pain without significantly altering consciousness (opioids and NSAIDs)"],
    ["Opiate", "Natural or semi-synthetic drug derived from **opium** (morphine, codeine, heroin)"],
    ["Opioid", "**Any** substance (natural, semi-synthetic, synthetic or endogenous) that acts on opioid receptors and is **reversed by naloxone**"],
    ["Narcotic", "Opioid-like drug with potent analgesia, mood change and potential for **dependence and tolerance** (also a legal term)"],
  ] },
  { type: "list", items: [
    "**Opium** is the dried latex of the poppy *Papaver somniferum*: **morphine (about 10%)**, codeine, thebaine (phenanthrenes); papaverine, noscapine (benzylisoquinolines)",
    "Morphine was isolated in **1803 by Friedrich Sertürner**, named after **Morpheus**, Greek god of dreams",
    "Endogenous opioids: **endorphins, enkephalins, dynorphins**",
  ] },
  { type: "table", head: ["Receptor", "Main effects"], rows: [
    ["**μ (mu)**", "**Supraspinal analgesia, respiratory depression, euphoria, miosis, constipation, dependence**"],
    ["κ (kappa)", "Spinal analgesia, sedation, miosis, dysphoria"],
    ["δ (delta)", "Analgesia, modulates μ effects"],
  ] },
  { type: "p", text: "(The old \"σ receptor\", blamed for dysphoria and hallucinations, is no longer counted as an opioid receptor.) Opioid receptors are coupled to **inhibitory G-proteins**: they reduce cAMP, close calcium channels and open potassium channels, so nerve cells release less transmitter and are hyperpolarised — at the **spinal dorsal horn** (substantia gelatinosa) and in the **brain** (descending inhibitory pathways, limbic system)." },
  { type: "table", head: ["Class", "Examples"], rows: [
    ["Pure (full) agonists", "**Morphine, fentanyl, pethidine, codeine, tramadol, methadone, heroin**"],
    ["**Partial agonist**", "**Buprenorphine** — ceiling effect; very strong receptor binding so **only partly reversed by naloxone**"],
    ["**Mixed agonist–antagonists**", "**Pentazocine**, nalbuphine, butorphanol — κ agonist, μ antagonist; can **precipitate withdrawal** in morphine-dependent people"],
    ["**Pure antagonists**", "**Naloxone**, naltrexone, nalmefene"],
  ] },
  { type: "h", text: "1 · Morphine" },
  { type: "list", items: [
    "**CNS**: strong analgesia (visceral and dull pain better than sharp; relieves the anxiety of pain), sedation, **euphoria** (or dysphoria), **respiratory depression** (↓ sensitivity to CO₂ — dangerous in head injury), **cough suppression**, **miosis** (pinpoint pupils — Edinger-Westphal nucleus), **nausea and vomiting** (CTZ), bradycardia, ↑ ADH",
    "**CVS**: no direct effect on the heart; **vasodilatation** and histamine release → postural hypotension; reduces cardiac work (useful in **acute LVF/pulmonary oedema** and MI)",
    "**Smooth muscle**: **constipation**, **biliary spasm** (sphincter of Oddi), **urinary retention**, bronchoconstriction (histamine), **itch**",
    "Kinetics: high first-pass (oral bioavailability low); liver glucuronidation → **morphine-6-glucuronide (active, accumulates in renal failure)** and morphine-3-glucuronide; t½ 2–3 h, action 4–6 h; crosses the **placenta** (neonatal respiratory depression)",
    "Uses: severe acute pain (fractures, burns, post-operative), **MI**, **cancer pain**, **acute pulmonary oedema**, premedication and balanced anaesthesia, palliative breathlessness",
    "Contraindications/cautions: **head injury**, raised ICP, **asthma** and respiratory failure, hypotension/shock, undiagnosed acute abdomen, extremes of age, liver and **renal failure**, hypothyroidism, biliary colic (relative)",
  ] },
  { type: "warn", text: "**Opioid overdose triad**: **coma, pinpoint pupils, respiratory depression** (rate may fall to 2–4/min). Support breathing (bag-mask), then **naloxone 0.4 mg IV** (titrate in small doses after surgery; repeat every 2–3 min, maximum about 10 mg). Naloxone lasts only **30–90 minutes** — watch for **re-narcotisation**." },
  { type: "h", text: "2 · Other opioids" },
  { type: "table", head: ["Drug", "Key points"], rows: [
    ["**Codeine**", "Weak (about 0.1 × morphine); **cough suppressant**; constipation; converted to morphine by the liver"],
    ["**Tramadol**", "Weak μ agonist plus noradrenaline/serotonin reuptake inhibition; **nausea** common; seizures; less respiratory depression"],
    ["**Pethidine (meperidine)**", "Short-acting; toxic metabolite **norpethidine → seizures**; less miosis; used in labour (declining)"],
    ["**Fentanyl** (and alfentanil, sufentanil, **remifentanil**)", "Very potent, short-acting; intra-operative and TIVA; **chest-wall rigidity**; transdermal patches for chronic pain"],
    ["**Pentazocine**", "Mixed agonist–antagonist (oral or IM 30–60 mg); ↑ BP and heart rate (avoid in MI); hallucinations; precipitates withdrawal in addicts"],
    ["**Buprenorphine**", "Partial agonist, about 25–40 × morphine; sublingual or transdermal; long action; maintenance in opioid dependence"],
    ["**Methadone**", "Long t½ (24–48 h) — no \"rush\"; **opioid replacement therapy**"],
    ["**Loperamide**", "Peripheral only (does not cross the BBB) — **antidiarrhoeal**"],
  ] },
  { type: "list", items: [
    "**WHO analgesic ladder** (originally for cancer pain): step 1 **non-opioid** ± adjuvant → step 2 **weak opioid** (codeine, tramadol) + non-opioid → step 3 **strong opioid** (morphine) + non-opioid; give **regularly by the clock**, by mouth where possible, with breakthrough doses",
    "**Tolerance and dependence** develop with repeated use. **Withdrawal**: yawning, sweating, lacrimation, rhinorrhoea, **dilated pupils**, goose-flesh, abdominal cramps, diarrhoea, muscle and bone pain, tachycardia, restlessness, insomnia",
    "Interactions: **alcohol, benzodiazepines**, sedating antihistamines and other CNS depressants → profound sedation and respiratory depression",
  ] },
]);

export const AN1_NSAIDS = L("nsaids", "Non-steroidal anti-inflammatory drugs (NSAIDs) and paracetamol",
  "Classification, COX-1 and COX-2 and how NSAIDs relieve pain, fever and inflammation, aspirin's actions, uses, toxicity and Reye's syndrome, other NSAIDs (ibuprofen, diclofenac, ketorolac, piroxicam, indomethacin, mefenamic acid), selective COX-2 inhibitors, adverse effects and interactions.", 13, [
  { type: "p", text: "NSAIDs are **analgesic, antipyretic and anti-inflammatory** drugs. They inhibit **cyclo-oxygenase (COX)**, which converts **arachidonic acid** into **prostaglandins, prostacyclin and thromboxane A₂**." },
  { type: "table", head: ["Isoform", "Role"], rows: [
    ["**COX-1** (constitutive)", "Always present — **protects the stomach lining**, supports **kidney blood flow** and **platelet** thromboxane (clotting)"],
    ["**COX-2** (inducible)", "Switched on in **inflammation** — produces prostaglandins that cause pain, swelling and fever"],
  ] },
  { type: "list", items: [
    "Analgesia: mainly **peripheral** — prevent prostaglandins sensitising nerve endings to bradykinin and other mediators; best for **inflammatory, musculoskeletal, dental, dysmenorrhoea and post-operative** pain, weak for severe visceral pain",
    "Antipyresis: block prostaglandins made in the **hypothalamus** (from IL-1, IL-6) and **reset the thermostat** — heat loss increases; no effect on normal temperature",
    "**Aspirin acetylates COX irreversibly**; other NSAIDs inhibit it **reversibly**",
  ] },
  { type: "table", head: ["Group", "Examples"], rows: [
    ["Non-selective COX inhibitors", "**Aspirin** (salicylate), **ibuprofen**, naproxen (propionic acids), **diclofenac** (aryl-acetic), mefenamic acid, **piroxicam** (oxicam), **ketorolac**, **indomethacin**"],
    ["Preferential COX-2", "Meloxicam, nimesulide, nabumetone"],
    ["**Selective COX-2** (coxibs)", "**Celecoxib, etoricoxib, parecoxib** (injectable)"],
    ["Analgesic–antipyretics with little anti-inflammatory action", "**Paracetamol (acetaminophen)**, metamizole, nefopam"],
  ] },
  { type: "h", text: "1 · Aspirin" },
  { type: "list", items: [
    "Doses: **antiplatelet 75–150 mg daily** (MI, stroke prevention); **analgesic/antipyretic 300–600 mg 6–8 hourly**; anti-inflammatory **3–6 g/day** (rheumatic fever)",
    "**Irreversibly blocks platelet thromboxane A₂** for the platelet's life (7–10 days) → prolonged bleeding time — **stop about 7 days before major surgery** if advised",
    "Toxicity (salicylism): **tinnitus**, deafness, vertigo, hyperventilation (**respiratory alkalosis** first, then **metabolic acidosis**), hyperthermia, hypoglycaemia",
    "GI irritation, peptic ulcer and bleeding; **bronchospasm** in aspirin-sensitive asthma (with nasal polyps); urate retention at low doses",
  ] },
  { type: "warn", text: "**Reye's syndrome**: aspirin given to children with viral illness (influenza, chickenpox) can cause acute **liver failure with encephalopathy**. Do not give aspirin to children under 16 unless specifically indicated (e.g. Kawasaki disease) — use **paracetamol**." },
  { type: "h", text: "2 · Other NSAIDs" },
  { type: "table", head: ["Drug", "Key points"], rows: [
    ["**Ibuprofen**", "Best-tolerated non-selective NSAID; analgesic at ≤ 1.2 g/day, anti-inflammatory at higher doses; dysmenorrhoea; can close **patent ductus arteriosus** in preterm babies"],
    ["**Diclofenac**", "Widely used (oral, IM, suppository, gel); somewhat COX-2 preferential; post-operative and **renal colic** pain; can raise liver enzymes"],
    ["**Ketorolac**", "Potent analgesic (post-operative pain comparable to morphine) without opioid effects; IM/IV **15–30 mg** 6-hourly, **max 90 mg/day, no longer than 5 days**"],
    ["Mefenamic acid", "Dysmenorrhoea; **diarrhoea** is the main dose-related side effect; rare haemolytic anaemia"],
    ["Piroxicam", "Long t½ (~2 days) — once daily; more GI effects than ibuprofen"],
    ["**Indomethacin**", "Potent anti-inflammatory (gout, ductus closure); **high side-effect rate** — frontal headache, confusion, GI bleeding"],
    ["**Celecoxib / etoricoxib**", "Less GI ulceration and **no antiplatelet effect**, but **raised cardiovascular (MI, stroke) risk** — lowest dose, shortest time"],
    ["Parecoxib", "Injectable COX-2 prodrug for post-operative pain"],
    ["**Paracetamol**", "Analgesic and antipyretic, little anti-inflammatory or antiplatelet effect; safe in pregnancy and children; **overdose → liver necrosis** (antidote **acetylcysteine**)"],
  ] },
  { type: "h", text: "3 · Adverse effects and cautions" },
  { type: "list", items: [
    "**GI**: dyspepsia, **peptic ulcer, bleeding, perforation** — take with food; consider a PPI or misoprostol (prostaglandin analogue)",
    "**Kidney**: reduced renal blood flow and GFR, sodium and water retention, hyperkalaemia, **acute kidney injury** (especially with dehydration, ACE inhibitors, diuretics); **analgesic nephropathy** with long use",
    "**Bleeding** (antiplatelet), **bronchospasm** in sensitive asthmatics, fluid retention and **heart failure**, hypertension, rashes",
    "**Pregnancy**: avoid, especially in the third trimester — **premature closure of the ductus arteriosus**, prolonged labour, bleeding",
    "Interactions: ↑ bleeding with **warfarin**, other anticoagulants, steroids and alcohol; ↓ effect of **diuretics, ACE inhibitors and β-blockers**; ↑ toxicity of lithium and methotrexate; ↑ nephrotoxicity with ciclosporin",
  ] },
]);

export const AN1_DRUG_REACTIONS = L("drug-reactions-interactions", "Factors modifying drug action, drug interactions and adverse drug reactions",
  "Physiological, pathological, genetic and environmental factors; pharmacokinetic and pharmacodynamic interactions and incompatibilities in syringes; fixed-dose combinations; side effects, secondary effects and ADR types A–F; hypersensitivity types I–IV and anaphylaxis treatment; photosensitivity.", 13, [
  { type: "h", text: "1 · Factors modifying drug action" },
  { type: "table", head: ["Factor", "Examples"], rows: [
    ["**Newborn**", "Low gastric acid, immature liver enzymes (glucuronidation), low protein binding, low GFR, immature BBB. **Chloramphenicol → grey baby syndrome**; **sulphonamides → kernicterus**"],
    ["Children", "**Tetracyclines stain teeth and bones** (avoid under 8 years); steroids slow growth; antihistamines cause hyperactivity"],
    ["**Elderly**", "Reduced liver and kidney function and protein binding; **more sensitive to CNS depressants** (diazepam, morphine) — start low, go slow; care with gentamicin, digoxin"],
    ["Sex and pregnancy", "Pregnancy ↑ cardiac output, GFR and volume of distribution; lipid-soluble drugs cross the placenta"],
    ["Disease", "**Liver disease** ↓ metabolism (diazepam, morphine); **renal disease** ↓ excretion (**digoxin, lithium, gentamicin**); malnutrition ↓ albumin → more free warfarin"],
    ["**Genetics**", "**Slow acetylators** (isoniazid neuropathy; hydralazine, procainamide lupus); **pseudocholinesterase deficiency** (suxamethonium apnoea); **malignant hyperthermia**; **G6PD deficiency** (haemolysis with primaquine, sulphonamides, dapsone)"],
    ["Environment", "**Smoking** induces liver enzymes — faster metabolism of some drugs (theophylline)"],
  ] },
  { type: "h", text: "2 · Drug interactions" },
  { type: "list", items: [
    "**Pharmacokinetic**: one drug changes another's absorption, distribution (protein-binding displacement), metabolism (enzyme induction — rifampicin, carbamazepine; inhibition — cimetidine, erythromycin) or excretion",
    "**Pharmacodynamic**: additive or opposing effects — e.g. benzodiazepine + opioid + alcohol → **respiratory depression**; **β-blocker masks hypoglycaemia** in diabetics; **aspirin/clopidogrel + warfarin → bleeding**; **ACE inhibitor + potassium-sparing diuretic → hyperkalaemia**; **aminoglycoside + furosemide → ototoxicity**; bactericidal β-lactam weakened by a bacteriostatic drug",
    "**Physical/chemical incompatibility** before administration: **penicillin + gentamicin**, **thiopentone + suxamethonium or morphine**, heparin + penicillin/gentamicin/hydrocortisone, noradrenaline + sodium bicarbonate — **do not mix drugs in one syringe or bag** unless known to be compatible",
    "Fixed-dose combinations: convenient and improve adherence (co-trimoxazole, levodopa + carbidopa, TB and HIV regimens) but doses cannot be adjusted separately, side effects are harder to attribute, and an allergy to one part rules out the whole product",
  ] },
  { type: "h", text: "3 · Unwanted effects" },
  { type: "key", items: [
    ["Side effect", "Unwanted effect from the drug's other normal actions — e.g. morphine constipation"],
    ["Secondary effect", "Results from the wanted action — e.g. **superinfection** (pseudomembranous colitis) after broad-spectrum antibiotics"],
    ["Adverse drug reaction", "Harmful effect at normal doses needing dose reduction or withdrawal"],
  ] },
  { type: "table", head: ["Type", "Meaning", "Examples"], rows: [
    ["**A — Augmented**", "Exaggerated normal pharmacology; **common (~75%), predictable, dose-related**", "Bleeding with warfarin, hypoglycaemia with insulin, hypotension with antihypertensives"],
    ["**B — Bizarre**", "**Unpredictable, not dose-related**, rare: **allergy** and **idiosyncrasy** (genetic)", "Penicillin anaphylaxis; suxamethonium apnoea; malignant hyperthermia"],
    ["C — Chronic", "Long-term use", "Steroid osteoporosis and adrenal suppression; analgesic nephropathy"],
    ["D — Delayed", "Appear long after", "**Teratogenesis** (thalidomide → phocomelia); carcinogenesis (diethylstilboestrol → vaginal cancer in daughters)"],
    ["E — End of use", "Withdrawal", "**Adrenal crisis after stopping steroids**; rebound hypertension; seizures"],
    ["F — Failure", "Unexpected therapeutic failure", "Antimicrobial resistance; enzyme-inducer interactions; contraceptive failure"],
  ] },
  { type: "table", head: ["Hypersensitivity", "Mechanism", "Example"], rows: [
    ["**Type I** (immediate)", "**IgE**, mast cells", "**Anaphylaxis**, urticaria, angioedema, bronchospasm — penicillin"],
    ["Type II (cytotoxic)", "Antibody against cells", "Haemolytic anaemia (methyldopa, penicillin)"],
    ["Type III (immune complex)", "Complexes deposit", "Serum sickness, vasculitis, nephritis"],
    ["**Type IV** (delayed)", "**T-cells**, 2–3 days", "**Contact dermatitis**, some rashes"],
  ] },
  { type: "warn", text: "**Anaphylaxis**: stop the drug, call for help, lie flat (legs raised), high-flow oxygen, **adrenaline 0.5 mg IM (0.5 ml of 1:1,000)** into the thigh, repeat every 5 minutes if needed; IV fluids; then antihistamine (chlorphenamine 10 mg) and hydrocortisone 200 mg as second line. **IV adrenaline** only by experienced staff with monitoring (1:10,000 or more dilute)." },
  { type: "list", items: [
    "Photosensitivity: **phototoxic** (sunburn-like; tetracyclines, especially doxycycline/demeclocycline) or **photoallergic** (eczematous; sulphonamides, chlorpromazine, griseofulvin)",
    "Drug dependence: **psychological** (craving) and **physical** (withdrawal syndrome) — see the substance-use lesson",
  ] },
]);

export const AN1_CALCULATIONS = L("drug-calculations-iv-fluids", "Drug calculations, IV fluids and infusions",
  "Why calculation errors happen, unit conversions, percentages and ratio strengths, the \"what you want over what you've got\" formula, tablets, injections, weight-based doses, flow rates and drip rates, types and composition of IV fluids, mannitol and complications of IV therapy.", 15, [
  { type: "list", items: [
    "Errors come from illegible prescriptions, workload and staffing, long shifts, distractions, unfamiliar drugs and weak arithmetic",
    "Safe practice: work it out yourself, then **check independently with a second person**; do not defer to status; use a calculator; avoid interruptions; **an answer that looks wrong usually is** — if unsure, **do not give**",
  ] },
  { type: "h", text: "1 · Units, percentages and ratios" },
  { type: "key", items: [
    ["Larger → smaller unit", "**× 1,000** (kg → g → mg → microgram → nanogram)"],
    ["Smaller → larger unit", "**÷ 1,000** (e.g. 8,500 micrograms = 8.5 mg; 650 mg = 0.65 g)"],
    ["% (w/v)", "**Grams per 100 ml**: 1% = 1 g/100 ml = **10 mg/ml**; 5% dextrose = 5 g/100 ml; 0.9% saline = 0.9 g/100 ml"],
    ["Ratio strength", "**1:1,000 = 1 g in 1,000 ml = 1 mg/ml**; **1:10,000 = 1 mg in 10 ml**; 1:200,000 = 5 micrograms/ml"],
  ] },
  { type: "p", text: "Example: magnesium sulphate **50%** = 50 g/100 ml = **0.5 g/ml**, so a **4 g** dose = **8 ml** (1 g magnesium sulphate ≈ 4 mmol Mg²⁺). Adrenaline infusion 4 mg in 50 ml: draw **4 ml of 1:1,000** and add 46 ml of diluent." },
  { type: "h", text: "2 · The formulas" },
  { type: "table", head: ["Purpose", "Formula", "Example"], rows: [
    ["Tablets", "**Dose wanted ÷ tablet strength**", "750 mg ciprofloxacin with 500 mg tablets = **1.5 tablets**; 0.05 g codeine with 20 mg tablets = 50 ÷ 20 = **2.5 tablets**"],
    ["Liquids and injections", "**(Dose wanted ÷ stock strength) × stock volume**", "Pethidine 80 mg from 100 mg/1 ml = **0.8 ml**; furosemide 80 mg from 100 mg/2 ml = **1.6 ml**; gentamicin 500 mg from 40 mg/ml = **12.5 ml**"],
    ["Weight-based", "**Dose per kg × weight**", "Paracetamol 15 mg/kg for 18 kg = 270 mg; with 125 mg/5 ml → **10.8 ml**"],
    ["Divided daily dose", "**(Dose/kg/day × weight) ÷ number of doses**", "Erythromycin 40 mg/kg/day, 16 kg, 4 doses = 640 ÷ 4 = **160 mg per dose**"],
    ["Pump rate", "**Volume (ml) ÷ time (h)**", "1,000 ml over 8 h = **125 ml/h**; 600 ml over 4 h = 150 ml/h"],
    ["**Drip rate**", "**Volume (ml) × drop factor ÷ time (minutes)**", "1,000 ml over 8 h with a 20 drop/ml set = 1,000 × 20 ÷ 480 ≈ **42 drops/min**"],
    ["Infusion time", "**Volume ÷ rate**", "1 litre at 100 ml/h = **10 hours**"],
  ] },
  { type: "list", items: [
    "Drop factor is printed on the giving set: standard crystalloid sets usually **20 drops/ml** (some **15**), **blood sets 15 drops/ml**, **paediatric burette (micro-drip) 60 drops/ml** — always check the packet",
    "With a 60 drops/ml micro-drip set, **drops per minute = ml per hour**",
  ] },
  { type: "h", text: "3 · IV fluids" },
  { type: "list", items: [
    "Aims: correct or prevent fluid and electrolyte imbalance (dehydration, bleeding, burns, surgery), give nutrition, give IV drugs",
    "**Maintenance** replaces normal ongoing losses (about **2–3 litres a day** in adults); **replacement** corrects existing deficits and ongoing abnormal losses",
    "Equipment: sterile fluid (bag/bottle), **giving set** (spike, drip chamber, roller clamp, injection port, tubing, adaptor), cannula, pump where available",
  ] },
  { type: "table", head: ["Fluid", "Type and notes"], rows: [
    ["**0.9% sodium chloride**", "Isotonic crystalloid (Na⁺ and Cl⁻ 154 mmol/L); large volumes → hyperchloraemic acidosis"],
    ["**Hartmann's / Ringer's lactate**", "Isotonic, balanced: **Na⁺ 131, K⁺ 5, Ca²⁺ 2, Cl⁻ 111, lactate 29 mmol/L** (Ringer's lactate similar); lactate is converted to bicarbonate — **alkalinising**"],
    ["**5% dextrose**", "Isotonic in the bag but the glucose is used up → effectively **free water**; not for resuscitation; risk of **hyponatraemia**"],
    ["Dextrose–saline (e.g. 0.18% NaCl + 4% dextrose)", "Maintenance (use with care in children — hyponatraemia)"],
    ["Hypertonic dextrose 10%, 20%, 50%", "Hypoglycaemia; irritant to veins (central line for strong solutions)"],
    ["**Colloids**", "Gelatins, starches, **albumin** — large molecules stay in the vessels longer (\"plasma expanders\")"],
    ["Blood and products", "Red cells, plasma, platelets"],
    ["Parenteral nutrition", "When the gut cannot be used"],
  ] },
  { type: "list", items: [
    "**Mannitol** (10%, 20%): osmotic diuretic, filtered but not reabsorbed — used to **reduce raised intracranial and intraocular pressure** and promote diuresis; watch fluid and electrolyte balance; crystals form in cold — warm and use a filter",
    "Isotonic = about **275–295 mOsm/kg** (same as plasma); hypertonic higher; hypotonic lower",
  ] },
  { type: "table", head: ["Complication", "Prevention / action"], rows: [
    ["**Phlebitis / thrombophlebitis**", "Check the site each shift (VIP score); re-site if red, hot, tender; remove cannulas no longer needed (often reviewed at 72 hours)"],
    ["**Extravasation / infiltration**", "Stop the infusion, elevate, follow the antidote policy (vesicants)"],
    ["Infection, **septicaemia**", "Asepsis, dated dressings, closed systems"],
    ["**Air embolism**", "Prime lines fully, Luer locks, never leave lines open"],
    ["**Fluid overload** (pulmonary oedema, hypertension)", "Careful rates, especially **children, elderly, heart and renal failure**; fluid balance chart"],
    ["Electrolyte and glucose upset", "Hypo-/hypernatraemia, hypo-/hyperkalaemia, hypo-/hyperglycaemia — monitor bloods"],
  ] },
]);

export const AN1_ANTISEPTICS = L("antiseptics-disinfectants", "Antiseptics and disinfectants",
  "Sterilisation, disinfection, antiseptics and chemotherapy; Lister and Semmelweis; properties of an ideal agent; nosocomial infection; alcohols, chlorhexidine, iodine and povidone-iodine, chlorine compounds, aldehydes, phenols, hydrogen peroxide, quaternary ammonium compounds and others; nursing considerations.", 11, [
  { type: "table", head: ["Term", "Meaning"], rows: [
    ["**Sterilisation**", "Kills **all** micro-organisms including **spores** (steam, dry heat, ethylene oxide, radiation)"],
    ["**Disinfectant**", "Kills most organisms on **non-living** objects (instruments, surfaces) — too harsh for tissue"],
    ["**Antiseptic**", "Milder agent applied to **living tissue** (skin, mucosa, wounds) to reduce organisms"],
    ["Chemotherapeutic agent", "Drug taken into the body to kill or inhibit organisms (antibiotics)"],
  ] },
  { type: "list", items: [
    "**Ignaz Semmelweis** reduced puerperal fever with **hand washing** (chlorinated lime); **Joseph Lister** (1827–1912) introduced **carbolic acid (phenol)** antisepsis in surgery in the 1860s",
    "Agents may be **bactericidal** (kill) or bacteriostatic (inhibit); narrow- or broad-spectrum; the same chemical may be an antiseptic at low strength and a disinfectant at high strength",
    "Ideal agent: broad spectrum, rapid action, active in organic matter, stable, cheap, non-irritant, non-allergenic, minimal absorption, low toxicity",
    "**Nosocomial (hospital-acquired) infections** are absent or not incubating on admission — often **resistant and virulent** organisms",
  ] },
  { type: "table", head: ["Agent", "Uses and points"], rows: [
    ["**Alcohol** (ethanol, isopropyl)", "Most effective at **60–90% (70%)** — water is needed to denature proteins; less effective above 95%; fast hand rub and skin prep; **flammable — let it dry** before diathermy; not sporicidal"],
    ["**Chlorhexidine** (gluconate)", "**Surgical scrub, hand wash, skin prep** (2% in 70% alcohol), mouthwash, wound cleansing; persistent action; avoid eyes, ears (middle ear) and meninges"],
    ["**Iodine / povidone-iodine** (Betadine)", "Broad spectrum (kills bacteria, viruses, fungi, some spores); **skin prep, surgical scrub**, wound and mucosal use; may stain and irritate; **thyroid** effects with prolonged use in neonates. A **seafood allergy is not a reason to avoid iodine** — but avoid in true iodine/povidone allergy"],
    ["**Sodium hypochlorite** (bleach, Dakin's)", "Powerful oxidant; **0.5% (5,000 ppm)** for blood spills; 0.05–0.1% for general surfaces; household bleach is about 5%; corrodes metal; inactivated by organic matter"],
    ["**Glutaraldehyde** (Cidex), formaldehyde", "**High-level disinfection/chemical sterilisation** of heat-sensitive instruments (endoscopes); irritant to skin, eyes and airways — use with ventilation and PPE"],
    ["**Phenols** (carbolic acid, cresol/Lysol, chloroxylenol/Dettol)", "Disinfect floors, sanitary ware, excreta; can burn and blister skin"],
    ["**Hydrogen peroxide**", "Bactericidal, virucidal, foaming; wound use controversial — **may damage healing tissue**"],
    ["**Benzalkonium chloride** (quaternary ammonium)", "Skin cleanser and instrument storage; inactivated by soap"],
    ["Gentian violet, potassium permanganate", "Topical antifungal/antibacterial; potassium permanganate soaks for weeping skin"],
    ["Acetic acid 1–5%", "Wound and ear irrigation (Pseudomonas)"],
    ["Halazone / chlorine tablets", "Drinking-water purification"],
    ["Mercurials (thiomersal)", "Old bacteriostatic antiseptics — now rarely used"],
  ] },
  { type: "list", items: [
    "Nursing: ask about allergies; check **concentration and contact time**, skin condition, size of area; follow the manufacturer's instructions; protect patients and staff from exposure to disinfectants; monitor healing and adverse reactions; **never use flammable preps pooled under drapes** with diathermy",
  ] },
]);

export const AN1_SUBSTANCE = L("substance-use-disorders", "Drug abuse and substance use disorders",
  "Definitions (misuse, abuse, dependence, tolerance, intoxication, withdrawal), classes of psychoactive substances, the Nigerian picture, causes, alcohol (types, effects, stages, treatment), sedatives, stimulants, inhalants, opioids, cannabis, hallucinogens, assessment, nursing diagnoses and harm reduction; anaesthetic relevance.", 14, [
  { type: "key", items: [
    ["Misuse", "Wrong indication, dose or duration — often by prescribers"],
    ["**Abuse**", "Non-medical use, usually to alter consciousness, **despite harm** (social, work, legal problems)"],
    ["**Dependence**", "Compulsive use with **tolerance, withdrawal** and failed attempts to stop"],
    ["**Tolerance**", "Needing **more** of the drug for the same effect"],
    ["Psychological dependence", "Craving and compulsive drug-seeking for pleasure or relief"],
    ["Physical dependence", "Body adapted — stopping causes a **withdrawal syndrome**, usually the **opposite** of the drug's effects"],
    ["Intoxication", "Reversible substance-specific syndrome from recent use"],
  ] },
  { type: "list", items: [
    "Classes: **alcohol**, amphetamines, caffeine, **cannabis**, cocaine, hallucinogens, **inhalants**, nicotine, **opioids**, phencyclidine, **sedatives/hypnotics/anxiolytics**",
    "Nigeria: about **14.4% (≈ 14.3 million)** of people aged 15–64 used drugs in the past year — almost 3 times the global average; highest at **25–39 years**; poly-drug use is the norm; women about 25%; treatment access is low",
    "Common substances: alcohol, tobacco, **cannabis**, **tramadol and codeine** (cough syrup) misuse, sedatives, inhalants",
    "Causes: **biological** (family history, twin studies, **dopamine reward pathway**), **psychological** (poor role models, using alcohol to cope, antisocial or borderline personality), **social** (peer pressure, availability, cost, culture, family breakdown)",
  ] },
  { type: "h", text: "1 · Alcohol" },
  { type: "list", items: [
    "CNS depressant: relaxation and disinhibition, then slurred speech, ataxia, impaired judgement; aggression",
    "Types: habitual excessive, symptomatic excessive, **periodic (dipsomania)** and **alcohol addiction** (physical dependence)",
    "Stages: pre-alcoholic → prodromal → **crucial** (loss of control) → **chronic** (ethical deterioration, loss of tolerance from liver damage)",
    "Effects: gastritis, **pancreatitis, hepatitis, cirrhosis**, cardiomyopathy, low platelets; **delirium tremens**, hallucinosis, depression, suicide, **Wernicke–Korsakoff** (thiamine deficiency), dementia; domestic violence, accidents, job loss",
    "Treatment: **detoxification** with a reducing **benzodiazepine** (chlordiazepoxide) and **thiamine**; **disulfiram** (Antabuse — reaction with alcohol), acamprosate, naltrexone; psychotherapy, **Alcoholics Anonymous**, rehabilitation",
  ] },
  { type: "table", head: ["Substance", "Effects", "Management points"], rows: [
    ["**Sedatives** (benzodiazepines, barbiturates)", "Drowsiness, slurred speech, ataxia; benzodiazepine overdose alone rarely fatal; **barbiturates** → coma, respiratory arrest", "Supportive; flumazenil only with care (seizures); **gradual withdrawal** to avoid seizures"],
    ["**Stimulants** (cocaine, amphetamines; caffeine, nicotine)", "Euphoria, energy, **dilated pupils**, tachycardia, hypertension, paranoia, hallucinations, \"cocaine bugs\" (formication), **arrhythmia, MI, stroke**, seizures, nasal septal perforation", "Benzodiazepines for agitation; avoid β-blockers alone in cocaine toxicity"],
    ["**Inhalants** (glue, petrol, solvents, aerosols)", "Cheap, legal — used by poor and young people; \"huffing\" (soaked rag) and \"bagging\"; dizziness, nystagmus, ataxia, slurred speech; **sudden death from arrhythmia**", "Education, supportive care"],
    ["**Opioids** (heroin, morphine, codeine, tramadol, pethidine)", "Euphoria, **pinpoint pupils**, drowsiness; overdose → coma and respiratory depression", "**Naloxone**; detox; **methadone** or buprenorphine maintenance; naltrexone"],
    ["**Cannabis** (THC)", "Mood exaggeration, distorted time, red eyes, hunger, dry mouth; anxiety, paranoia, **psychosis**, **amotivational syndrome**", "Abstinence, CBT, antipsychotic if psychotic"],
    ["**Hallucinogens** (LSD, mescaline, psilocybin, PCP)", "Perceptual distortion, anxiety, paranoia, dangerous behaviour; tachycardia, sweating", "Calm environment, benzodiazepines; psychological dependence"],
  ] },
  { type: "list", items: [
    "**Harm reduction**: reduce harm without insisting on abstinence — safer routes, **needle and syringe programmes**, safe sex, opioid maintenance, treating physical and mental illness, social support",
    "Assessment: drug history (each drug in the last 4 weeks, amount, route, injecting and sharing), complications (abscesses, **HIV, hepatitis B/C**), mental state, physical signs (needle tracks), forensic and social history, **urine drug screen**",
    "Nursing diagnoses: ineffective denial, ineffective coping, imbalanced nutrition, **risk for injury**, **risk for suicide**, dysfunctional family processes, low self-esteem, deficient knowledge",
    "Interventions: health teaching for patient and family, dispel myths, reduce co-dependency, refer families, teach coping skills, role-play, realistic short-term goals (\"sober today\")",
  ] },
  { type: "tip", text: "Anaesthetic relevance: heavy drinkers and sedative users may need **more anaesthetic** (cross-tolerance) and can go into **withdrawal** after surgery; opioid-dependent patients need their maintenance dose continued and **multimodal analgesia**; acute cocaine or amphetamine users are at risk of **arrhythmias and hypertensive crisis**; ask every patient honestly and without judgement." },
]);

export const AN1_DRUG_POLICY = L("drug-policy-eml", "National Drug Policy, the Bamako Initiative and the Essential Medicines List",
  "What a drug policy is, the Nigerian National Drug Policy (goals, components, regulators, challenges), the Bamako Initiative and drug revolving funds, the essential medicines concept and selection criteria, the Nigeria Essential Medicines List 2020 and the nurse's role.", 11, [
  { type: "p", text: "A **national drug policy** is a government framework for the **production, regulation, procurement, distribution and rational use** of medicines, so that safe, effective, good-quality and affordable medicines reach everyone and the public is protected from **fake and substandard drugs**." },
  { type: "list", items: [
    "**Nigerian National Drug Policy (NNDP)**: introduced in **1990** by the Federal Ministry of Health, revised (2005, 2021); covers **public and private sectors**; supports Universal Health Coverage",
    "Goals: availability of safe, effective, quality medicines; **affordability and access**; **rational drug use**; **local manufacturing**; strong regulation and supply management; research",
    "Components: regulation and quality control; selection and procurement; distribution and storage; rational use; human resources",
    "Regulators: **NAFDAC** (registration, quality, counterfeit control), **Pharmacists Council of Nigeria (PCN)**, Federal and State Ministries of Health, State **Drug Management Agencies**",
    "Challenges: **counterfeit and substandard drugs**, weak enforcement, open drug markets, poor rural supply chains and storage, poor funding, high costs, **substance abuse**, weak data",
  ] },
  { type: "h", text: "1 · The Bamako Initiative" },
  { type: "list", items: [
    "Launched in **1987** by **WHO and UNICEF** at Bamako, Mali, adopted by Nigeria to strengthen **primary health care**",
    "Core strategy: **Drug Revolving Fund (DRF)** — the community pays a **small fee**, the money **buys new stock**, so medicines stay available; funds managed transparently by community committees",
    "Benefits: better drug availability, fewer stock-outs, **community participation and ownership**, accountability, more use of services",
    "Limitations: poor fund management, **cost barrier for the very poor**, weak supervision, inflation, supply chain problems",
  ] },
  { type: "h", text: "2 · Essential medicines" },
  { type: "p", text: "**Essential medicines** are those that satisfy the **priority health-care needs** of the population — chosen for **public-health relevance, proven efficacy and safety, and comparative cost-effectiveness** — and should be available at all times, in adequate amounts and appropriate dosage forms, at affordable prices." },
  { type: "list", items: [
    "Objectives of an essential medicines list: rational prescribing, better access, lower costs, guide **procurement and supply**, training, quality care",
    "Selection criteria: disease **prevalence**, **efficacy and safety**, **cost-effectiveness**, quality, stability and availability, suitable dosage forms; **single compounds preferred** over combinations unless the combination is better; consistent with **standard treatment guidelines**",
    "Levels: primary, secondary and tertiary care — more medicines at higher levels",
  ] },
  { type: "key", items: [
    ["Nigeria Essential Medicines List (NEML)", "**7th edition, 2020**, Federal Ministry of Health; first edition **1989**; reviewed by the statutory **National Drug Formulary/Essential Medicines List Review Committee** (with the National Drug Formulary and Standard Treatment Guidelines)"],
    ["Core vs complementary list", "**Complementary (restricted)** medicines should be prescribed only by **specialists** after full assessment"],
    ["Section 1", "Anaesthetics, preoperative medicines and medical gases — e.g. halothane, isoflurane, sevoflurane, nitrous oxide, oxygen; ketamine, propofol; bupivacaine (including **0.5% heavy for spinal**), lidocaine (± adrenaline); atropine, midazolam, morphine; atracurium, vecuronium, pancuronium, **suxamethonium**, **neostigmine**"],
    ["Antidotes (section 4)", "Activated charcoal, **naloxone**, **flumazenil**, atropine, acetylcysteine, calcium gluconate, protamine, vitamin K, methylene blue (complementary: dimercaprol, desferrioxamine, pralidoxime)"],
  ] },
  { type: "list", items: [
    "Nurse's role: **correct administration**, patient education and counselling, **storage and stock control** (FEFO, cold chain), **reporting adverse drug reactions** (pharmacovigilance — NAFDAC), reporting suspected fake drugs, supply management, advocacy for rational use",
  ] },
]);

export const AN1_BEHAVIOURAL = L("personality-society-health", "Personality, social institutions, social change and social basic health",
  "Allport's definition and characteristics of personality, factors in its development, the main theories (Freud, trait, behavioural, humanistic, type) and Maslow's hierarchy; social institutions and socialisation; social change and socio-economic status; social basic health; health-seeking behaviour models.", 12, [
  { type: "p", text: "**Gordon Allport**: personality is \"the **dynamic organisation** within the individual of those **psychophysical systems** that determine his **unique adjustment to the environment**\". It is unique, dynamic, organised, shaped by **heredity and environment**, and shown in behaviour." },
  { type: "list", items: [
    "Influences: **heredity** (genes, physique, intelligence, temperament), **environment** (home, parenting style, peers, socio-economic status, experiences), **culture**, school, social experience, health",
    "The first years of life are especially important",
  ] },
  { type: "table", head: ["Theory", "Key ideas"], rows: [
    ["**Psychoanalytic (Freud)**", "**Id** (pleasure principle), **ego** (reality principle), **superego** (moral principle); unconscious mind; early childhood"],
    ["**Trait (Allport; Big Five)**", "Stable traits — introversion/extraversion, emotional stability"],
    ["**Behavioural (Skinner, Watson)**", "Personality is **learned** by conditioning, reinforcement and observation"],
    ["**Humanistic (Maslow, Rogers)**", "Free will, **self-concept**, growth towards **self-actualisation**"],
    ["**Type**", "Introvert/extrovert (**Jung**); Type A and Type B"],
  ] },
  { type: "key", items: [
    ["**Maslow's hierarchy** (bottom → top)", "**Physiological → safety → love and belonging → esteem → self-actualisation** — lower needs first (airway, pain relief and safety before teaching)"],
  ] },
  { type: "h", text: "1 · Social institutions" },
  { type: "list", items: [
    "A **social institution** is an organised system of relationships meeting basic needs and regulating behaviour through norms, values and laws: **family** (the **first and most important**), school, religion, economy, state, health system, mass media",
    "**Socialisation** is learning the norms and values of society — from birth, through family, school, peers, media and work",
    "Nursing relevance: family background shapes coping; respect **religious beliefs**; understand health policy and law; use media for health education",
  ] },
  { type: "h", text: "2 · Social change and socio-economic status" },
  { type: "list", items: [
    "**Social change**: lasting alteration in structure, behaviour and institutions — urbanisation, industrialisation, education, technology, changing families; gradual, rapid, **planned** (health programmes) or unplanned (pandemics, migration)",
    "**Socio-economic status (SES)**: position based on **income, education, occupation** and living conditions — **low SES → poorer health** (access, nutrition, housing)",
    "Effects: joint → **nuclear families** (less support, eldercare problems), **lifestyle diseases** (diabetes, hypertension), mental health and substance problems, job insecurity and occupational stress, women's double burden, **urban slums** (overcrowding, poor sanitation, communicable disease), screen time and obesity in children, more elderly people",
  ] },
  { type: "h", text: "3 · Social basic health" },
  { type: "p", text: "The minimum **social conditions** needed for good health: **adequate nutrition, safe water, sanitation and hygiene, housing, education, employment and income, health services, social security and support, a safe environment, gender equality and social justice**. Barriers: poverty, illiteracy, unemployment, rapid urbanisation, pollution." },
  { type: "list", items: [
    "Health-seeking behaviour types: **preventive, curative, promotive, rehabilitative**",
    "**Health Belief Model**: perceived **susceptibility, severity, benefits and barriers** (plus cues to action, self-efficacy)",
    "**Andersen's model** of service use: **predisposing** (age, beliefs), **enabling** (income, access, insurance) and **need** factors",
    "Barriers: poverty, illiteracy, cultural beliefs, gender inequality, **fear of diagnosis**, distance, lack of facilities; consequences — late diagnosis, complications, death, spread of infection",
  ] },
]);

export const ANAES_NOTES1_MODULE = {
  id: "anaes-pharm-notes-1", title: "Anaesthesia & Pharmacology Notes", icon: "💉",
  description: "Anaesthetic machine, general and spinal anaesthesia, pre-anaesthetic assessment, local and general anaesthetic drugs, ANS drugs, muscle relaxants, opioids, NSAIDs, drug reactions, calculations and IV fluids, antiseptics, substance use, drug policy and behavioural science.",
  lessons: [AN1_MACHINE, AN1_GA, AN1_GA_DRUGS, AN1_PREASSESS, AN1_SPINAL, AN1_LOCAL, AN1_ANS, AN1_RELAXANTS, AN1_OPIOIDS, AN1_NSAIDS, AN1_DRUG_REACTIONS, AN1_CALCULATIONS, AN1_ANTISEPTICS, AN1_SUBSTANCE, AN1_DRUG_POLICY, AN1_BEHAVIOURAL],
};
