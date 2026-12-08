// The full Post-Basic Critical Care Nursing curriculum (NMCN), course by course
// and unit by unit as printed, with where each part is covered in the app.
// Transcribed from the curriculum booklet; pages missing from the scan are marked.
const unitTable = rows => ({ type: "table", head: ["Unit", "What it covers"], rows });
const studyIn = text => ({ type: "tip", text: `**Study it in:** ${text}` });

export const CURRICULUM_LESSON = {
  id: "ccn-curriculum-map",
  title: "Your CCN curriculum: every course and unit",
  summary: "The complete post-basic Critical Care Nursing curriculum: all 18 courses with hours, credit units and every unit's topics, plus where to study each one in this app.",
  minutes: 25,
  blocks: [
    { type: "p", text: "The council exam is set from this curriculum. Use this page as a **checklist**: work through each unit and tick it off once you have studied it, done the questions and reviewed your wrong answers. Courses marked ★ carry the most marks." },
    { type: "key", items: [["First semester", "CCN 410–418"], ["Second semester", "CCN 421–427 + GST 420"], ["Biggest courses", "CCN 412, 415, 421, 422"], ["Clinical", "CCN 418: 180 h practical"]] },
    { type: "table", head: ["Course", "Title", "Semester", "Hours", "Credit units"], rows: [
      ["CCN 410", "Applied Human Anatomy & Physiology", "1st", "45", "3"],
      ["CCN 411", "ICT & Nursing Informatics", "1st", "—", "—"],
      ["CCN 412 ★", "Fundamentals of Critical Care Nursing I", "1st", "45", "3"],
      ["CCN 413", "Principles & Practice of Critical Care Nursing", "1st", "15", "1"],
      ["CCN 414", "Applied Pharmacology", "1st", "15", "1"],
      ["CCN 415 ★", "Anaesthesia", "1st", "75 (45 practical)", "3"],
      ["CCN 416", "Applied Research Methodology", "1st", "30", "2"],
      ["CCN 417", "Applied Nutrition", "1st", "30", "2"],
      ["CCN 418", "Hospital-Based Clinical Practice I", "1st", "180 practical", "4"],
      ["GST 420", "Principles of Management & Teaching", "2nd", "30", "2"],
      ["CCN 421 ★", "Medical-Surgical Emergencies I & II", "2nd", "—", "—"],
      ["CCN 422 ★", "Neonatology / Paediatrics", "2nd", "75 (45 practical)", "3"],
      ["CCN 423", "Obstetrics & Gynaecology", "2nd", "30", "2"],
      ["CCN 424", "Ethico-Legal Issues", "2nd", "30", "2"],
      ["CCN 425", "Physiotherapy", "2nd", "15", "1"],
      ["CCN 426", "Laboratory Sciences", "2nd", "15", "1"],
      ["CCN 427", "Radiology", "2nd", "15", "1"],
    ] },
    { type: "warn", text: "A few pages are missing from the scanned booklet: the title page of CCN 411 (ICT), the first page of CCN 421 (its Unit I and the start of Unit II), and CCN 422 Unit IV. Ask your school for those pages and send them in so this list can be completed." },

    { type: "h", text: "First semester" },

    { type: "h", text: "CCN 410 · Applied Human Anatomy & Physiology (45 h, 3 units)" },
    unitTable([
      ["I Respiratory system", "Structures and functions of the respiratory organs; respiratory physiology and regulation; factors affecting respiration; gaseous exchange; lung volumes and capacities (normal and abnormal)"],
      ["II Cardiovascular system", "Blood composition and formation; grouping and cross-matching; clotting factors; structure and functions of the heart and blood vessels; lymph, lymph vessels and lymph nodes"],
      ["IV Renal system", "Gross anatomy of the kidney; microscopic anatomy of the nephron; urinary bladder; functions of the kidney; regulation of body fluids (counter-current mechanism); regulation of acid–base balance"],
      ["V Integumentary & GIT", "Skin and its appendages; structure and functions of the GIT; GI glands and secretions; digestion, absorption and transport"],
      ["VII Central nervous system", "Nervous tissue (development, organisation, structure, functions); brain and cranial nerves; spinal cord and reflex action"],
      ["VIII Endocrine system", "Endocrine glands: structure, hormonal secretions, mechanism of action and control, hormonal functions"],
    ]),
    studyIn("Learning: Kidney A&P, Skin, Nutrition (digestion), Thyroid, Diabetes, ABG; library A&P topics; Study Notes."),

    { type: "h", text: "CCN 411 · ICT & Nursing Informatics" },
    unitTable([
      ["(Earlier unit — first page not in the scan)", "Introduction to computers"],
      ["II Hardware & software (part)", "Video display units; the processor (types, generation, speed, CPU, control unit and ALU); storage — main memory (ROM, RAM), functions, secondary storage (magnetic, optical, hard disk, flash drives, CDs), capacities; software types (system, application, utility); networking; internet and e-mail"],
      ["III Computer files", "File types (logical, physical, master, reference); file arrangement (random, sequential, index-sequential); file processing (batch, online, real-time, multi-user)"],
      ["IV Nursing informatics", "Data management; nursing and hospital information systems; data standardisation and classification; electronic access to client data; computer-based patient records; effects of ICT on quality nursing care"],
      ["V ICT in critical care", "Diagnostic devices (ultrasound, CT, fluoroscopy); monitoring devices (oximeter, cardiac monitor); treatment devices (radiotherapy, physiotherapy, surgery, chemotherapy); telemedicine; effects of ICT on care"],
    ]),
    studyIn("Learning: ICT explained (Course Notes Explained)."),

    { type: "h", text: "CCN 412 · Fundamentals of Critical Care Nursing I ★ (45 h, 3 units)" },
    { type: "p", text: "Each condition is studied under: definition, causes, clinical features, diagnosis, pathophysiology, medical-surgical management, complications, nursing assessment and intervention, nursing diagnoses and patient education. Objectives also include **reading ECGs**, **electrolyte emergencies** and **shifts of the oxyhaemoglobin dissociation curve**." },
    unitTable([
      ["I Pulmonary disorders", "Pulmonary oedema; pulmonary embolism; pulmonary hypertension; emphysema; asthma/status asthmaticus; tension pneumothorax; haemothorax; respiratory failure; benefits of BiPAP"],
      ["II Respiratory management", "ARDS (goals, drugs, mechanical ventilation, nursing on pressure-control ventilation); airway management and mechanical ventilation; intubating the trauma patient; modes (SIMV, AC, PCV); nursing assessment; when to notify the doctor; end-tidal CO₂ monitoring and waveform troubleshooting"],
      ["III Cardiac disorders", "Preload, afterload, contractility; angina; myocardial infarction; heart failure; extra heart sounds, murmurs, heart blocks, pacemakers; IABP; haemodynamic monitoring; pulmonary artery (Swan-Ganz) catheter — indications, parts, nursing care, floating, normal values, troubleshooting; comparing two vasopressors; hypovolaemic shock — stages and classes of haemorrhage"],
      ["IV Renal disorders", "Kidney A&P review; acute and chronic renal failure (risk factors); renal function tests; haemodialysis; complications of CRRT; apheresis; electrolyte abnormalities; nephrectomy; renal transplant"],
      ["V Neurology", "Head injury; raised ICP and ICP monitoring; the unconscious patient; GCS; Babinski sign; deep tendon reflexes; brain death; ischaemic and haemorrhagic stroke; subdural and epidural haematomas; Monro–Kellie doctrine; drains; Licox (brain oxygen) monitoring; meningeal signs; status epilepticus; Guillain–Barré syndrome; myasthenia gravis; tetanus; seizures and convulsions in ICU"],
      ["Delirium & TENS", "Delirium in ICU: types, severity, risk groups, NANDA diagnoses, assessment tools for ventilated patients (e.g. CAM-ICU), non-drug and drug treatment, older patients; toxic epidermal necrolysis (TENS) and its nursing diagnoses"],
    ]),
    studyIn("Lectures Explained: pulmonary disorders/ARDS/BiPAP, cardiac disorders/PA catheter/IABP, head injury/GBS/myasthenia/TEN, asthma, shock, unconscious patient, ABG, AKI and dialysis; Course Notes Explained: IPPV, weaning, CVP, chest injury, renal transplant, delirium; library: respiratory and cardiac modules; Calculators: infusions, MAP, GCS, urine output; OSCE stations."),
    { type: "tip", text: "The booklet prints \"Toxic Epidural Necrosis Syndrome\"; the condition meant is **toxic epidermal necrolysis (TEN)**, a severe drug reaction where the skin peels off." },

    { type: "h", text: "CCN 413 · Principles & Practice of Critical Care Nursing (15 h, 1 unit)" },
    unitTable([
      ["I Concepts & theories", "Health–illness continuum; systems theory; Nightingale; Henderson; Orem's self-care; Rogers; Neuman's systems model; Roy's adaptation model; Gordon's functional health patterns; Maslow's hierarchy; pain"],
      ["II Nursing process concepts", "Critical thinking; reflective nursing; problem solving and decision making"],
      ["III Standardised nursing language", "NANDA-I; NIC; NOC; use in the clinical setting, education, research and administration"],
      ["IV Nursing process", "Definition, history, purpose, characteristics, phases; assessment (data types, methods, sources); nursing diagnosis; outcome identification (SMART); planning and priorities; implementation; evaluation"],
      ["V Quality assurance & audit", "Quality assurance and standard setting; nursing audit (types, steps, committee); risk management (concepts, common risks, elements, hospital programmes); incident reporting"],
    ]),
    studyIn("Lectures Explained: Nursing theories; Course Notes Explained: Standardized nursing language, Nursing process; library: asepsis and barrier nursing."),

    { type: "h", text: "CCN 414 · Applied Pharmacology (15 h, 1 unit)" },
    unitTable([
      ["I Classes of drugs", "Resuscitative drugs; antibiotics/prophylaxis; antihypertensives and drugs for hypotension; vasodilators; mucolytics; bronchodilators; sedatives; muscle relaxants; anxiolytics; hypnotics; analgesics"],
      ["II Drug administration", "Drug calculations; drug overdose — diagnosis and management; poisoning"],
    ]),
    studyIn("Course Notes Explained: ICU pharmacology, antibiotic principles, poisoning; Lectures Explained: shock (drug table); Calculators: dose, infusion, drip."),

    { type: "h", text: "CCN 415 · Anaesthesia ★ (75 h: 30 lectures + 45 practical, 3 units)" },
    unitTable([
      ["I Ventilators", "Types, indications, parameters and operation; care of ventilators; care of ventilated patients; risks and complications; recognising a blocked tube; weaning"],
      ["II Anaesthesia & gases", "Anaesthetic gases (types, uses); care of devices and anaesthetised patients; side effects and risks; hypoxia; hypercarbia; blood volume; CVP measurement; pulmonary blood flow; ventilation–perfusion disturbance; intubation in ICU (indications, technique, complications)"],
      ["III Post-operative care", "Pain management (analgesics, complications); hypothermia and hyperthermia; induced hypothermia (cooling); fluid therapy and infusion pumps; cardiac arrest; CPR and complications; defibrillator"],
      ["V Complications of anaesthesia", "Anaesthetic death; brain death (causes, religious and medico-legal aspects)"],
      ["VI Pulmonary complications", "Mendelson's syndrome; COPD; pulmonary oedema; respiratory insufficiency; respiratory regulation; care after transplant and of poly-trauma patients; oxygen therapy (methods, toxicity); cardio-respiratory monitoring; acute pulmonary infection; patient education"],
    ]),
    studyIn("Course Notes Explained: IPPV, weaning, CVP, fluids, post-op complications; Lectures Explained: BLS, ABG, other emergencies (oxygen therapy, hypothermia); Viva booklet: anaesthetic and airway equipment."),

    { type: "h", text: "CCN 416 · Applied Research Methodology (30 h, 2 units)" },
    unitTable([
      ["I Introduction", "Definition, types and purpose of research; significance and history of critical care nursing research"],
      ["II Research process", "Terms; steps; problem identification; literature review; theoretical/conceptual framework; variables; hypotheses/research questions; design; population and sampling; data collection, analysis and interpretation; reporting; discussion; summary, conclusion, recommendations; references; appendices; writing a proposal"],
      ["III Statistics", "Statistical terms; scales of measurement; organising data; descriptive and inferential statistics; testing significance; role of statistics in critical care"],
      ["IV Research communication", "Ethical issues; critiquing a report; applying research in practice; acknowledgement and references; communicating and using findings"],
    ]),
    studyIn("Course Notes Explained: Research — hypothesis and literature, chapter one, ethics and references (NMCN format)."),

    { type: "h", text: "CCN 417 · Applied Nutrition (30 h, 2 units)" },
    unitTable([
      ["I Introduction", "Definition and classes of nutrients; digestion and absorption; nutrition and energy; adequate diet including vitamins and trace elements"],
      ["II Assessment & support", "Good nutritional assessment; tools (Subjective Global Assessment); early support in trauma; carbohydrate, fat and protein needs; risks and benefits of TPN and enteral feeding; nursing assessment and interventions; outcomes; malnourished critically ill patients"],
      ["III Feeding methods", "Feeding in diabetes, liver and kidney failure; TPN and enteral nutrition (indications, complications, nursing); planning and adapting feeding; patient and family education"],
    ]),
    studyIn("Course Notes Explained: Nutrition, Vitamins & trace elements, Surgical nutrition; library: nutrition topic."),

    { type: "h", text: "CCN 418 · Hospital-Based Clinical Practice I (180 h practical, 4 units)" },
    { type: "p", text: "Supervised practice in the clinical area, mentored by preceptors and assessed in the **oral/practical examination** by school tutors and NMCN examiners." },
    studyIn("OSCE Prep (procedures with marking points) and Viva / Instruments."),

    { type: "h", text: "Second semester" },

    { type: "h", text: "GST 420 · Principles of Management & Teaching (30 h, 2 units)" },
    unitTable([
      ["I Philosophy of management", "Elements and functions of management; management theories"],
      ["II Components of management", "Planning (types); decision making; organising and structure; interdepartmental communication; staffing; directing; leadership; delegation; authority and accountability; motivation; communication; controlling; accounting and budgeting; discipline; performance appraisal"],
      ["III Management in the specialty", "Unit organisation; the nurse's role in managing the unit; politics of health care"],
      ["IV Risk management", "Basic concepts; common risks for nurses; elements; hospital and departmental programmes; incident reporting"],
      ["V Teaching & learning", "Learning environment; teaching methods; principles of adult learning; health talks; evaluating teaching and learning"],
    ]),
    studyIn("Course Notes Explained: Shared leadership, Delegation, Conflict, Barrier/communication lessons."),

    { type: "h", text: "CCN 421 · Medical-Surgical Emergencies ★" },
    { type: "p", text: "**Part A — Medical-Surgical Emergency I**" },
    unitTable([
      ["I (page not in the scan)", "—"],
      ["II (from the scan)", "Sepsis (sepsis syndrome, prevention, management); multiple organ failure; shock lung (ARDS)"],
      ["III Urological disorders/injuries", "Urological trauma; pelvic fracture complications; polyneuritis; polynephropathy; enlarged prostate and post-prostatectomy care; bladder injuries; urinary tract obstruction"],
      ["IV Skin problems", "Skin A&P; burns (classification, size, depth, management, complications); physiotherapy; decubitus (pressure) ulcer — prevention and management"],
      ["V Family & special patients", "Family stress and General Adaptation Syndrome; family needs and coping; the unconscious and immobile patient; cosyntropin (Synacthen) test for adrenal insufficiency; abdominal compartment syndrome (grades of intra-abdominal hypertension, measuring bladder pressure, nurse's role); stress ulcer; the critically ill obese patient (BMI, effects, equipment, safety)"],
    ]),
    { type: "p", text: "**Part B — Medical-Surgical Emergency II**" },
    unitTable([
      ["I Acute conditions", "Acute pancreatitis (causes, severity, Cullen's and Grey Turner's signs, laboratory values, Ransom's criteria, fluid resuscitation, surgery, discharge); necrotising fasciitis; golden hour of trauma (six pre-hospital phases, ABCDE primary survey); hypothermia (thermoregulation, spontaneous and induced)"],
      ["II Traumatic conditions", "Blunt aortic trauma; emergency procedures and the nurse's role — diagnostic peritoneal lavage, chest tube insertion, underwater seal drainage, intraventricular pressure monitor, bladder scanning, central line placement, pericardiocentesis"],
      ["III Hospital-acquired infection", "Definition; chain of transmission; risk factors and causes; sepsis in the critically ill; prevention and asepsis; VAP bundle; preventing line sepsis; barrier nursing"],
    ]),
    studyIn("Lectures Explained: sepsis, burns, unconscious patient, family stress/adrenal crisis/obese patient/infection control/emergency procedures, other medical-surgical emergencies (pancreatitis, ACS, necrotising fasciitis, golden hour, hypothermia, stress ulcer, pressure ulcers); Course Notes Explained: urology, urological trauma, chest injury, barrier nursing; Calculators: burns (Parkland)."),

    { type: "h", text: "CCN 422 · Neonatology / Paediatrics ★ (75 h: 30 lectures + 45 practical, 3 units)" },
    unitTable([
      ["I Neonatal emergencies & procedures", "Definitions (neonate, infant, growth restriction); the premature neonate; neonatal CPR; severe neonatal jaundice; oxygen therapy (toxicity); exchange blood transfusion; feeding and fluids in neonates"],
      ["II Paediatric surgical emergencies", "Appendicitis; intussusception; pyloric stenosis; incarcerated inguinal hernia; Hirschsprung's disease/enterocolitis; malrotation with volvulus; oesophageal atresia; tracheo-oesophageal fistula"],
      ["III Dehydration", "Definition, classification, signs, causes and complications; paediatric fluid therapy; feeding and fluids in very ill children"],
      ["IV (page not in the scan)", "—"],
      ["V Paediatric medical emergencies", "Airway obstruction; croup; epiglottitis; asthma; seizures and convulsions; meningitis; neonatal distress and sepsis; severe neonatal jaundice; fever; SIDS; poisoning; discharge advice"],
      ["VI Haematological & viral", "Sickle cell anaemia and crisis; leukaemia; DIC; HIV/AIDS in children; Lassa fever; Ebola"],
    ]),
    studyIn("Lectures Explained: paediatric emergencies, leukaemia/HIV/Lassa/Ebola/SIDS, transfusion/sickle cell/DIC, BLS (infant CPR); Course Notes Explained: paediatric emergency drugs, severe malnutrition; Calculators: paediatric doses, fluids."),

    { type: "h", text: "CCN 423 · Obstetrics & Gynaecology (30 h, 2 units)" },
    unitTable([
      ["I Pregnancy", "Hyperemesis; ectopic pregnancy; maternal collapse; polyhydramnios; intra-uterine growth restriction; severe pre-eclampsia; hypotension in pregnancy"],
      ["II Labour", "Placenta praevia; placental abruption; premature rupture of membranes; cervical incompetence; eclampsia; DIC"],
      ["III Delivery", "Rhesus incompatibility; postnatal infections; postpartum emergencies (causes, features, management, complications)"],
    ]),
    studyIn("Lectures Explained: Obstetric emergencies, transfusion and DIC; library: pre-eclampsia/eclampsia and postpartum emergencies topics."),

    { type: "h", text: "CCN 424 · Ethico-Legal Issues (30 h, 2 units)" },
    unitTable([
      ["I Ethics & standards", "NMCN structure and functions; national and international nursing organisations; code and standards of practice"],
      ["II Ethical principles", "Values; autonomy and human rights; justice; confidentiality and privacy; freedom; veracity; personal belief; non-maleficence; beneficence; fidelity; ethical dilemmas"],
      ["III Medico-legal aspects", "Confidentiality; informed consent; litigation; dying declarations; advance directives and DNR; euthanasia; res ipsa loquitur; negligence; patient's bill of rights; malpractice; battery and assault; damages; the nurse and the law; mentally disturbed, substance-abuse, attempted-suicide and animal-bite patients; telephone advice; dispensing; police and evidence; felony cases; the non-responsive doctor; care of the deceased"],
      ["IV Emergencies & the law", "The off-duty nurse; the emergency team; Good Samaritan laws; consent to treat; reportable cases; refusal of treatment / leaving against advice"],
      ["V Documentation", "Documenting care; report writing; responding at the scene of an accident; handing over; incident reports"],
    ]),
    studyIn("Course Notes Explained: Ethics and the law, Justice; Lectures Explained: unconscious patient (brain death)."),

    { type: "h", text: "CCN 425 · Physiotherapy (15 h, 1 unit)" },
    unitTable([
      ["I Introduction", "A&P of the cardiopulmonary, musculoskeletal and neuromuscular systems; conditions managed with physiotherapy in ICU"],
      ["II Physiotherapy", "Chest physiotherapy; postural drainage; suctioning; therapeutic exercises; electrotherapy (optional); dangers, contraindications and precautions; practical demonstrations"],
      ["III Therapeutic exercises", "Manual hyperinflation; respiratory muscle training; airway clearance; hyper-oxygenation; outcome measures; ICU-acquired weakness; the morbidly obese patient; cough techniques; transcutaneous electrical nerve stimulation (TENS)"],
    ]),
    studyIn("Library: physiotherapy topics (airway clearance, ICU-acquired weakness, postural drainage); Study Notes."),

    { type: "h", text: "CCN 426 · Laboratory Sciences ★ (15 h, 1 unit)" },
    unitTable([
      ["I Introduction", "Common biochemical, haematological and blood-gas investigations and their indications"],
      ["II Acid–base & fluids", "Acidosis vs alkalosis; respiratory vs metabolic; fluid and electrolyte imbalance; dehydration and over-hydration; roles of kidneys and lungs; multi-organ failure; ABG analysis, normal values, modified Allen's test, step-by-step interpretation"],
      ["III Haemoglobinopathy", "Blood transfusion (indications, reactions, complications, management); sickle cell crisis; DIC"],
      ["IV Pathogens in ICU", "Common ICU pathogens; sterilisation; disinfectants; culture and sensitivity; antibiotic prophylaxis"],
    ]),
    studyIn("Lectures Explained: ABG, transfusion/sickle cell/DIC; Course Notes Explained: CVP and fluids, antibiotics, barrier nursing; Calculators: ABG, blood loss."),

    { type: "h", text: "CCN 427 · Radiology (15 h, 1 unit)" },
    unitTable([
      ["I Introduction", "Basic radiological principles in the critically ill: types, indications, management"],
      ["II Interpretation", "Pneumothorax; haemothorax; haemopneumothorax; intestinal obstruction; contrast studies (IVU/IVP) and CVP line position"],
    ]),
    studyIn("Course Notes Explained: Radiology in ICU, Bowel obstruction, Chest injury."),

    { type: "h", text: "How to use this checklist" },
    { type: "steps", items: [
      "Pick one unit. Read the matching Learning lesson first.",
      "Answer questions on that category, and read every explanation.",
      "Review your Wrong Answers the next day.",
      "Tick the unit off here, then move to the next.",
      "Finish each course with a timed Mock Paper and the OSCE/viva practice where it applies.",
    ] },
    { type: "warn", text: "Paediatrics (CCN 422) and laboratory sciences (CCN 426) are often neglected but carry real marks. Plan time for them early." },
    { type: "tip", text: "**Calculators** (bottom bar) cover fluids, burns, drips, doses, infusions, paediatric doses, blood loss, MAP, GCS, ABG, urine output and conversions: practise the exam calculations there." },
  ],
};
