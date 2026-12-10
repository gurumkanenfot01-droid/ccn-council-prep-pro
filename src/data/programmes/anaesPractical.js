// Anaesthesia Nursing practical content: OSCE stations (with marks and the
// reason for every step), viva equipment, oral viva questions and a quick
// topics reference. Shown in the Anaesthesia app instead of the Critical Care
// (ICU) stations and equipment. Marks follow common school checklists; your
// school's checklist may differ slightly.

import { PERIOP_TOPIC_GROUPS } from "./periopTopics.js";

const SRC = "Anaesthesia Nursing practical checklist (standard anaesthetic practice)";
const P411 = "NAP 411 · Fundamentals of Nursing Anaesthesia";
const P413 = "NAP 413 · Applied Pharmacology I";
const P414 = "NAP 414 · Nursing Anaesthesia Practice";
const P421 = "NAP 421 · Applied Pharmacology II";
const P423 = "NAP 423 · General Anaesthesia I";
const P424 = "NAP 424 · Resuscitation & Intensive Care";
const P425 = "NAP 425 · Anaesthesia for Special Surgery I";

function station(practiceCategory, meta, sections) {
  let n = 0, total = 0;
  const out = sections.map(([label, rows]) => ({
    label,
    steps: rows.map(([marks, activity, explanation]) => { n += 1; total += marks; return { no: n, marks, activity, explanation }; }),
  }));
  return { source: SRC, practiceCategory, diagramIds: [], ...meta, totalMarks: total, sections: out };
}

export const ANAES_OSCE = [
  station(P411, { slug: "anaes-machine-check", diagramIds: ["laryngoscope_instrument", "yankauer_suction"], title: "Anaesthetic machine and equipment check", category: "Equipment safety",
    scenario: "You are the anaesthetic nurse for the first case of the day. Check the anaesthetic machine and equipment before use and record the check." }, [
    ["A. Gas supplies", [
      [1, "Check the machine is plugged in, switched on and its self-test (if any) has passed", "An electronic fault found before induction can be fixed safely; one found during anaesthesia can be fatal."],
      [1, "Connect the oxygen and nitrous oxide pipelines to the correct wall outlets and do a 'tug test'", "The tug test confirms each probe is locked in; non-interchangeable probes prevent connecting the wrong gas."],
      [1, "Check pipeline pressures read about 4 bar (400 kPa)", "Low pressure means a supply failure; high pressure can damage the machine."],
      [1, "Check reserve oxygen cylinder is fitted (pin-index), full, then turned off", "The cylinder is the back-up if the pipeline fails. Turning it off stops it emptying silently."],
      [1, "Test the oxygen failure alarm and the emergency oxygen flush", "The alarm warns before the patient becomes hypoxic; the flush gives about 35–75 L/min oxygen in an emergency."],
    ]],
    ["B. Flowmeters, vaporizers and breathing system", [
      [1, "Check flowmeters move smoothly and the hypoxic guard prevents delivery of less than about 25% oxygen", "The anti-hypoxic link stops a gas mixture with too little oxygen."],
      [1, "Check vaporizers are filled with the correct agent, seated, locked and turned off; check for leaks", "A loose or tilted vaporizer can leak or give the wrong concentration."],
      [1, "Check the breathing system (e.g. circle) is correctly assembled and do a leak test (two-bag test)", "Leaks reduce delivered volume and pollute theatre; the two-bag test also checks valves work."],
      [1, "Check the CO₂ absorbent (soda lime) colour and that it is not exhausted", "Exhausted soda lime turns colour (e.g. white to violet) and lets CO₂ be rebreathed."],
      [1, "Check the ventilator works with a test lung, and alarms (disconnection, high pressure) are set", "Disconnection is a common critical incident; the alarm detects it."],
      [1, "Check scavenging is connected and working", "Removes waste anaesthetic gases that are harmful to staff."],
    ]],
    ["C. Monitoring and airway equipment", [
      [1, "Check monitors: pulse oximeter, ECG, NIBP, capnography and gas analyser are on with alarm limits set", "Capnography is essential to confirm tracheal intubation and detect disconnection."],
      [1, "Check suction works (pressure checked) with a Yankauer sucker ready", "Vomit or secretions must be cleared immediately to protect the airway."],
      [1, "Prepare airway equipment: face masks, OPAs, laryngoscopes (light working), ETTs of planned size and one smaller, bougie, LMA, self-inflating bag", "Back-up equipment must be ready before induction in case of a difficult airway."],
      [1, "Confirm emergency drugs, difficult airway trolley and defibrillator are available", "Time is critical in emergencies such as anaphylaxis or cardiac arrest."],
      [1, "Record the check in the machine logbook and report any fault", "Documentation provides accountability and an audit trail."],
    ]],
  ]),

  station(P414, { slug: "anaes-preop-assessment", title: "Pre-anaesthetic assessment and preparation", category: "Assessment",
    scenario: "Mrs B, 42 years, is booked for elective abdominal hysterectomy under general anaesthesia. Carry out her pre-anaesthetic assessment and prepare her for theatre." }, [
    ["A. Introduction and history", [
      [1, "Greet, introduce yourself, confirm identity (name, date of birth, wristband) and planned procedure", "Correct patient, correct procedure is the basis of safe anaesthesia."],
      [1, "Confirm signed informed consent for surgery and anaesthesia", "Consent must be valid before any procedure."],
      [1, "Ask about previous anaesthetics and problems, and any family history of anaesthetic problems", "Detects risks such as malignant hyperthermia, suxamethonium apnoea, PONV or difficult airway."],
      [1, "Ask about medical conditions (heart, lungs, diabetes, hypertension, sickle cell) and exercise tolerance", "Guides ASA grading, investigations and choice of anaesthetic."],
      [1, "Ask about medicines, especially anticoagulants, insulin, antihypertensives, and herbal remedies", "Some must be stopped or adjusted (e.g. anticoagulants before spinal); others continued."],
      [1, "Ask about allergies (drugs, latex, plaster, food)", "Prevents anaphylaxis."],
      [1, "Confirm fasting: no solid food 6 hours, clear fluids allowed until 2 hours before", "Reduces the risk of aspiration of stomach contents during induction."],
    ]],
    ["B. Examination and airway", [
      [1, "Record weight, height, vital signs and SpO₂", "Weight is needed for drug doses; baseline values help detect changes."],
      [1, "Assess the airway: mouth opening, Mallampati class, teeth, thyromental distance and neck movement", "Predicts difficult intubation so that extra equipment and help are planned."],
      [1, "Check loose teeth, dentures, crowns and piercings", "Loose teeth can be dislodged and inhaled; dentures are removed before induction."],
      [1, "Check investigations: Hb/FBC, electrolytes, blood group and cross-match, ECG as indicated", "Corrects anaemia or electrolyte problems and ensures blood is available."],
      [1, "Assign/record ASA physical status as agreed with the anaesthetist", "ASA grading communicates overall risk."],
    ]],
    ["C. Preparation", [
      [1, "Remove jewellery, make-up, nail varnish; theatre gown; ID band and allergy band in place", "Nail varnish interferes with pulse oximetry; jewellery can cause diathermy burns."],
      [1, "Give premedication and usual medicines as prescribed (e.g. antacid prophylaxis)", "Reduces anxiety, aspiration risk and controls chronic conditions."],
      [1, "Empty bladder, site an IV cannula if requested, and complete the pre-operative checklist", "A full checklist prevents missed safety steps."],
      [1, "Explain what will happen in the anaesthetic room and recovery, and answer questions", "Reduces anxiety and builds trust."],
    ]],
  ]),

  station(P423, { slug: "anaes-rsi", diagramIds: ["sniffing_position", "laryngoscope_technique", "ett_landmark"], title: "Assisting with rapid sequence induction and intubation", category: "Airway",
    scenario: "Mr K, 30 years, needs an emergency laparotomy for intestinal obstruction and is not fasted. Prepare for and assist the anaesthetist with rapid sequence induction (RSI)." }, [
    ["A. Preparation", [
      [1, "Confirm identity, consent, allergies and WHO 'Sign In'; explain to the patient", "The Sign In before induction catches errors."],
      [1, "Prepare and check equipment: two working laryngoscopes, cuffed ETTs (planned size and one smaller), bougie, stylet, syringe for cuff, tie/tape, capnography", "In RSI there is no time to search for equipment if the first attempt fails."],
      [1, "Turn on suction with a Yankauer sucker placed under the pillow", "Regurgitation can happen at induction; suction must be in reach at once."],
      [1, "Check a tilting trolley/table and position the patient 'sniffing the morning air' (head extended, neck flexed)", "Good position improves the laryngeal view; head-down tilt helps if vomiting occurs."],
      [1, "Attach monitors (SpO₂, ECG, NIBP, capnography) and confirm a working IV line", "Baseline values and immediate detection of problems."],
      [1, "Draw up and label induction drug, muscle relaxant (suxamethonium or high-dose rocuronium) and emergency drugs as prescribed", "Clear labelling prevents drug errors under pressure."],
    ]],
    ["B. Induction", [
      [1, "Pre-oxygenate with 100% oxygen via a tight-fitting mask for about 3 minutes", "Fills the lungs with oxygen so the patient tolerates the apnoea of intubation without desaturation."],
      [1, "Apply cricoid pressure as directed: about 10 N when awake, increased to 30 N as consciousness is lost", "Pressing the cricoid ring against the vertebra can block regurgitation (use and release on the anaesthetist's instruction)."],
      [1, "Hand the laryngoscope in the left hand of the anaesthetist and the ETT (with stylet/bougie ready) into the right hand", "Smooth passing keeps the anaesthetist's eyes on the larynx."],
      [1, "Inflate the cuff with air to 20–30 cmH₂O once the tube is placed", "Seals the trachea against aspiration without damaging the tracheal lining."],
    ]],
    ["C. Confirmation and securing", [
      [2, "Confirm placement: sustained capnography trace, bilateral chest rise and equal breath sounds", "A sustained CO₂ waveform is the most reliable sign of tracheal placement; 'No trace = wrong place'."],
      [1, "Release cricoid pressure only when told by the anaesthetist", "Releasing too early risks aspiration."],
      [1, "Secure the tube, note the length at the teeth, insert a bite block if needed", "Prevents tube movement and biting."],
      [1, "Record times, drugs, tube size and length; continue monitoring", "Documentation and safety."],
    ]],
  ]),

  station(P423, { slug: "anaes-lma", diagramIds: ["sniffing_position"], title: "Assisting with laryngeal mask airway (LMA) insertion", category: "Airway",
    scenario: "A healthy, fasted adult (70 kg) is having a short knee arthroscopy. Prepare and assist with insertion of a laryngeal mask airway." }, [
    ["A. Preparation", [
      [1, "Confirm identity, fasting status and that there is no contraindication (full stomach, high airway pressures)", "An LMA does not protect against aspiration of stomach contents."],
      [1, "Choose the correct size by weight: size 3 (30–50 kg), 4 (50–70 kg), 5 (70–100 kg)", "The right size seals the larynx without leak or trauma."],
      [1, "Check the LMA: cuff inflates and deflates without leak, no damage", "A faulty cuff will not seal."],
      [1, "Fully deflate the cuff into a smooth wedge and lubricate the back (posterior) surface with water-based gel", "A flat leading edge slides behind the tongue without folding the epiglottis."],
    ]],
    ["B. Insertion", [
      [1, "After induction, extend the head and flex the neck; open the mouth", "Gives a clear path to the pharynx."],
      [1, "Hand the LMA held like a pen, aperture facing forwards; it is pressed along the hard palate into the pharynx until resistance is felt", "Following the palate avoids folding the tip."],
      [1, "Inflate the cuff with the recommended air volume (cuff pressure not above 60 cmH₂O)", "Over-inflation causes sore throat and nerve injury."],
      [1, "Note the slight outward movement of the tube as the cuff seals", "A sign of correct seating."],
    ]],
    ["C. Confirmation", [
      [2, "Confirm placement: capnography trace, chest movement, no audible leak, satisfactory SpO₂", "Shows the airway is clear and ventilation adequate."],
      [1, "Insert a bite block (if not built in) and secure with tape", "Prevents biting and displacement."],
      [1, "Monitor continuously and record size and cuff volume", "Problems such as laryngospasm or displacement need quick recognition."],
    ]],
  ]),

  station(P424, { slug: "anaes-bmv", diagramIds: ["head_tilt_chin_lift", "opa_sizing", "opa_insertion_rotation", "bvm_bag"], title: "Airway opening, oropharyngeal airway and bag-mask ventilation", category: "Airway",
    scenario: "A patient in recovery is unresponsive with snoring respirations and falling SpO₂. Open the airway, insert an oropharyngeal airway and ventilate with a bag-valve-mask." }, [
    ["A. Assessment", [
      [1, "Call for help and check responsiveness", "Early help saves time in an airway emergency."],
      [1, "Look, listen and feel for breathing for no more than 10 seconds", "Snoring means partial obstruction; no breathing needs immediate ventilation."],
      [1, "Open the airway with head tilt–chin lift, or jaw thrust if neck injury is suspected", "Lifts the tongue away from the back of the throat."],
      [1, "Suction any visible secretions or vomit with a Yankauer sucker", "Clears the airway before ventilation."],
    ]],
    ["B. Oropharyngeal (Guedel) airway", [
      [1, "Size the airway from the incisors to the angle of the jaw", "Too small pushes the tongue back; too large can cause laryngospasm or trauma."],
      [1, "Insert upside down along the palate, then rotate 180° into place (adults)", "Prevents pushing the tongue backwards."],
      [1, "Do not use if the patient gags or has an intact gag reflex", "May cause vomiting and laryngospasm; consider a nasopharyngeal airway instead."],
    ]],
    ["C. Bag-mask ventilation", [
      [1, "Attach oxygen at 15 L/min to the self-inflating bag with reservoir", "Gives close to 100% oxygen."],
      [1, "Apply the mask with a C-E grip (or two-person technique) to get a tight seal", "A good seal is the most important part of mask ventilation."],
      [1, "Squeeze the bag over about 1 second, just enough to see the chest rise, about 10 breaths per minute", "Over-ventilation inflates the stomach and causes vomiting."],
      [1, "Watch chest rise, SpO₂ and capnography; reassess regularly", "Shows the ventilation is effective."],
      [1, "Hand over and document events, times and observations", "Continuity of care."],
    ]],
  ]),

  station(P425, { slug: "anaes-spinal", diagramIds: ["sterile_field_setup"], title: "Assisting with spinal (subarachnoid) anaesthesia", category: "Regional anaesthesia",
    scenario: "Mrs O, at term, is booked for elective caesarean section under spinal anaesthesia. Prepare her and assist the anaesthetist." }, [
    ["A. Preparation", [
      [1, "Confirm identity, consent, fasting, allergies, platelet count/clotting and no anticoagulant contraindication", "Bleeding risk can cause a spinal haematoma; infection at the site and refusal are contraindications."],
      [1, "Site a large IV cannula and start IV fluid as prescribed", "Spinal block causes vasodilation and hypotension; fluid and vasopressors are needed."],
      [1, "Attach monitors and record baseline BP, pulse and SpO₂", "Comparison for detecting hypotension."],
      [1, "Prepare the spinal pack, chlorhexidine, spinal needle (e.g. 25G pencil-point), local anaesthetic and hyperbaric (heavy) bupivacaine 0.5% as prescribed", "Fine pencil-point needles reduce post-dural puncture headache."],
      [1, "Draw up vasopressor (e.g. phenylephrine or ephedrine) ready for use", "Hypotension after spinal can be sudden."],
    ]],
    ["B. Position and procedure", [
      [1, "Position sitting (or lateral) with back curved outwards, chin down, shoulders relaxed, and support her", "Curving the spine opens the spaces between the lumbar vertebrae."],
      [1, "Anaesthetist scrubs and the skin is prepared with antiseptic, allowed to dry; maintain asepsis", "Prevents meningitis and epidural abscess; wet chlorhexidine must not enter the spinal space."],
      [1, "Injection is below L1–L2 (usually L3–4 or L4–5), where the spinal cord has ended", "Avoids injury to the spinal cord."],
      [1, "Reassure her and ask her to keep still; tell the anaesthetist of any leg pain or tingling", "Movement can cause trauma; pain down a leg may mean nerve contact."],
    ]],
    ["C. After injection", [
      [1, "Lie her supine with left lateral tilt (uterine displacement) and a pillow under the head", "Left tilt prevents aortocaval compression by the uterus, which worsens hypotension."],
      [1, "Check BP every 2–3 minutes initially and give vasopressor as prescribed", "Early treatment of hypotension protects the mother and baby."],
      [1, "Check the block height with cold spray or ice (aim about T4 for caesarean)", "Confirms an adequate block; too high a block can affect breathing."],
      [1, "Watch for nausea, breathlessness, high block or bradycardia; record", "Early signs of complications such as high spinal."],
      [1, "After surgery, monitor return of sensation and movement, and teach about post-dural puncture headache", "Headache worse on sitting up needs reporting."],
    ]],
  ]),

  station(P423, { slug: "anaes-extubation", diagramIds: ["yankauer_suction", "ett_care_check"], title: "Assisting with extubation", category: "Airway",
    scenario: "Surgery has ended for Mr A, who was intubated. Assist the anaesthetist with safe extubation." }, [
    ["A. Before extubation", [
      [1, "Ensure 100% oxygen is being given", "Builds an oxygen reserve in case of breath holding or laryngospasm after extubation."],
      [1, "Ensure neuromuscular block is reversed (nerve stimulator: train-of-four ratio ≥ 0.9) as confirmed by the anaesthetist", "Residual paralysis causes weakness, hypoventilation and aspiration."],
      [1, "Suction the mouth and pharynx under direct vision", "Removes secretions and blood that could be inhaled when the tube comes out."],
      [1, "Check the patient is breathing adequately, opening eyes or obeying commands (awake extubation)", "An awake patient protects their own airway."],
      [1, "Have face mask, OPA, suction and reintubation equipment ready", "Needed if the airway fails after extubation."],
    ]],
    ["B. Extubation", [
      [1, "Sit the patient up (if appropriate), remove ties and the bite block", "Sitting up improves lung function and airway patency."],
      [1, "Deflate the cuff fully and remove the tube smoothly at the end of a positive-pressure breath", "Positive pressure helps blow secretions upwards and prevents laryngospasm."],
      [1, "Apply a face mask with oxygen at once", "Prevents hypoxia."],
    ]],
    ["C. After extubation", [
      [1, "Check airway patency, breathing pattern, SpO₂ and capnography trace", "Detects obstruction early."],
      [1, "Recognise laryngospasm (stridor, no air movement, paradoxical chest movement) and call the anaesthetist", "Treat with 100% oxygen, jaw thrust, CPAP, and drugs if needed."],
      [1, "Transfer to recovery on oxygen with monitoring, in the lateral or sitting position as directed", "Safe transfer and continued observation."],
    ]],
  ]),

  station(P414, { slug: "anaes-recovery", diagramIds: ["oxygen_mask_fit", "head_tilt_chin_lift"], title: "Receiving a patient in the recovery room (PACU)", category: "Recovery",
    scenario: "You are the recovery nurse. A patient arrives after general anaesthesia for laparotomy. Receive the patient and give immediate post-anaesthetic care." }, [
    ["A. Handover and airway", [
      [1, "Receive a structured handover from the anaesthetist (identity, procedure, anaesthetic, drugs, fluids, blood loss, concerns, plan)", "Structured handover prevents loss of information."],
      [1, "Assess and maintain the airway: patency, OPA tolerance, suction as needed", "Airway obstruction is the commonest early complication."],
      [1, "Give oxygen as prescribed and check SpO₂, respiratory rate and pattern", "Residual anaesthesia and opioids depress breathing."],
    ]],
    ["B. Observations", [
      [1, "Record pulse, BP, SpO₂, respiration and consciousness on arrival and every 5 minutes, then as stable", "Frequent observations detect bleeding, hypotension and hypoventilation."],
      [1, "Check temperature and keep the patient warm", "Hypothermia causes shivering, bleeding and slow drug clearance."],
      [1, "Check wound, dressings and drains for bleeding; record drain output", "Early detection of haemorrhage."],
      [1, "Check IV line and fluids, urine output (catheter) and fluid balance", "Maintains circulation and detects hypovolaemia."],
    ]],
    ["C. Comfort and discharge", [
      [1, "Assess pain with a pain score and give analgesia as prescribed", "Untreated pain increases stress, BP and breathing problems."],
      [1, "Assess and treat nausea and vomiting (PONV) as prescribed; keep suction ready", "Vomiting in a drowsy patient risks aspiration."],
      [1, "Reassure and reorient the patient as consciousness returns", "Reduces confusion and emergence agitation."],
      [1, "Use discharge criteria (e.g. Aldrete score 9 or more) before transfer to the ward", "Ensures the patient is stable for less intensive care."],
      [1, "Hand over to the ward nurse and document care and observations", "Continuity of care."],
    ]],
  ]),

  station(P413, { slug: "anaes-drug-prep", title: "Preparation and labelling of anaesthetic drugs", category: "Drug safety",
    scenario: "Prepare the drugs for a general anaesthetic as prescribed by the anaesthetist: propofol, fentanyl, atracurium and atropine." }, [
    ["A. Checking", [
      [1, "Check the prescription/anaesthetist's instruction and patient's allergies and weight", "Correct drug and dose for the right patient."],
      [1, "Check each ampoule: drug name, strength, expiry date and appearance", "Similar-looking ampoules are a common cause of drug errors."],
      [1, "Check controlled drugs (e.g. fentanyl) with a second person and record in the register", "Legal requirement and prevents misuse."],
    ]],
    ["B. Drawing up", [
      [1, "Perform hand hygiene and use aseptic technique; clean ampoule necks/vials with alcohol", "Contaminated propofol (a lipid) supports bacterial growth."],
      [1, "Prepare one drug at a time and label each syringe immediately with drug name and concentration", "Unlabelled syringes cause wrong-drug errors."],
      [1, "Use standard colour-coded labels (e.g. induction agents yellow, opioids blue, muscle relaxants red, anticholinergics green)", "Colour coding helps quick recognition, but the name must always be read."],
      [1, "Dilute to the stated concentration where required and expel air", "Accurate dosing and prevents air embolism."],
      [1, "Draw up propofol last or just before use and discard after the case (or within 6 hours)", "Lipid emulsions support bacterial growth."],
    ]],
    ["C. Safety", [
      [1, "Discard any unlabelled syringe", "Never guess what a syringe contains."],
      [1, "Keep drugs in a tidy, separate tray for each patient", "Prevents mix-ups between patients."],
      [1, "Dispose of sharps and glass in a sharps bin", "Prevents needle-stick injuries."],
    ]],
  ]),

  station(P423, { slug: "anaes-difficult-intubation", diagramIds: ["laryngoscope_technique", "bvm_bag"], title: "Unanticipated difficult intubation", category: "Airway emergency",
    scenario: "After induction of general anaesthesia, the anaesthetist cannot see the larynx and the first intubation attempt has failed. Assist with the difficult airway plan." }, [
    ["A. Immediate actions", [
      [1, "Call for help and bring the difficult airway trolley", "Extra skilled hands and equipment are needed quickly."],
      [1, "Maintain oxygenation with bag-mask ventilation and 100% oxygen between attempts", "Oxygenation, not intubation, is the priority."],
      [1, "Announce SpO₂ and time since the start of attempts", "Keeps the team aware so they do not fixate on intubation."],
    ]],
    ["B. Plan A–B (intubation and supraglottic airway)", [
      [1, "Pass a bougie, a smaller tube and a video laryngoscope as requested; help with external laryngeal manipulation", "These increase the chance of success."],
      [1, "Limit intubation attempts (usually no more than 3 + 1 by a more experienced person)", "Repeated attempts cause swelling and bleeding that make ventilation impossible."],
      [1, "If intubation fails, prepare a (second-generation) supraglottic airway", "An SGA often restores oxygenation."],
    ]],
    ["C. Plan C–D (CICO)", [
      [1, "If oxygenation fails, attempt face-mask ventilation with two people and an airway adjunct; consider waking the patient", "Waking the patient may be the safest option."],
      [1, "Recognise 'can't intubate, can't oxygenate' (CICO) and declare it", "Delay leads to brain injury and death."],
      [1, "Prepare front-of-neck access kit (scalpel, bougie, size 6.0 cuffed tube) and assist with cricothyroidotomy", "Emergency surgical airway restores oxygenation."],
      [1, "Document events and ensure the patient is told and a difficult airway alert is recorded", "Future anaesthetists must know about the difficult airway."],
    ]],
  ]),

  station(P421, { slug: "anaes-malignant-hyperthermia", title: "Management of malignant hyperthermia", category: "Anaesthetic emergency",
    scenario: "During anaesthesia with sevoflurane, the patient shows an unexplained rise in end-tidal CO₂, tachycardia and muscle rigidity. Assist with the management of suspected malignant hyperthermia." }, [
    ["A. Recognition and call", [
      [1, "Recognise early signs: rising end-tidal CO₂ despite more ventilation, tachycardia, masseter or general rigidity", "Rising temperature is a late sign; early signs allow early treatment."],
      [1, "Call for help and announce the emergency; get the MH kit", "Treatment needs several people at once."],
    ]],
    ["B. Treatment", [
      [1, "Stop the volatile agent and suxamethonium; switch to IV anaesthesia (e.g. propofol)", "Volatile agents and suxamethonium trigger MH."],
      [1, "Hyperventilate with 100% oxygen at high flow; use a clean circuit/activated charcoal filters", "Removes CO₂ and residual volatile agent."],
      [2, "Prepare and give dantrolene 2.5 mg/kg IV, repeated 1 mg/kg as needed (up to 10 mg/kg)", "Dantrolene stops excessive calcium release in muscle; each vial needs dissolving in 60 ml sterile water."],
      [1, "Actively cool: cold IV fluids, ice packs to groins and axillae, surface cooling", "Reduces dangerous hyperthermia."],
      [1, "Treat hyperkalaemia and arrhythmias as prescribed (insulin–dextrose, calcium)", "High potassium from muscle breakdown can cause cardiac arrest."],
    ]],
    ["C. Monitoring", [
      [1, "Monitor core temperature, ETCO₂, ECG, arterial blood gases, potassium and CK", "Shows response to treatment."],
      [1, "Insert a urinary catheter; aim for good urine output", "Myoglobin from muscle breakdown can damage the kidneys."],
      [1, "Arrange ICU transfer; counsel the patient and family and refer for MH testing", "Relapse can occur; relatives may also be at risk."],
    ]],
  ]),

  station(P421, { slug: "anaes-last", diagramIds: ["hand_position_compressions"], title: "Local anaesthetic systemic toxicity (LAST)", category: "Anaesthetic emergency",
    scenario: "During a regional block with bupivacaine, the patient complains of tingling around the mouth and a metallic taste, then has a seizure. Manage local anaesthetic toxicity." }, [
    ["A. Recognition", [
      [1, "Recognise early signs: perioral tingling, metallic taste, tinnitus, light-headedness, confusion", "Early recognition allows treatment before seizures and cardiac arrest."],
      [1, "Stop injecting the local anaesthetic at once and call for help", "Limits the dose reaching the circulation."],
    ]],
    ["B. Treatment", [
      [1, "Maintain the airway, give 100% oxygen and ventilate if necessary", "Hypoxia and acidosis increase toxicity."],
      [1, "Control seizures with a benzodiazepine (or small dose of propofol) as prescribed", "Prolonged seizures worsen acidosis."],
      [2, "Give 20% lipid emulsion: 1.5 ml/kg IV bolus over 1 minute, then infusion 15 ml/kg/hour as prescribed", "Lipid binds the local anaesthetic and reverses cardiac toxicity."],
      [1, "Start CPR if cardiac arrest occurs and continue for a prolonged time", "Recovery from LA cardiac arrest may take over an hour."],
    ]],
    ["C. Prevention and follow-up", [
      [1, "Know maximum doses (e.g. lidocaine 3 mg/kg plain, 7 mg/kg with adrenaline; bupivacaine 2 mg/kg)", "Most toxicity is preventable by correct dosing and aspiration before injection."],
      [1, "Monitor in a high-dependency area and document the event", "Toxicity may recur; the event must be reported."],
    ]],
  ]),
];

export const ANAES_OSCE_KEY_POINTS = [
  ["ASA grades", "I healthy; II mild systemic disease; III severe systemic disease; IV severe disease that is a constant threat to life; V moribund; VI brain-dead organ donor; 'E' for emergency."],
  ["Fasting", "6 hours solid food, 4 hours breast milk, 2 hours clear fluids (elective cases)."],
  ["Mallampati", "Class I: soft palate, fauces, uvula, pillars seen; II: soft palate, fauces, uvula; III: soft palate, base of uvula; IV: hard palate only (difficult intubation likely)."],
  ["Confirming intubation", "Sustained capnography waveform is the gold standard: 'No trace = wrong place'."],
  ["Cuff pressures", "ETT cuff 20–30 cmH₂O; LMA cuff not above 60 cmH₂O."],
  ["Laryngospasm", "100% O₂, jaw thrust, CPAP; deepen anaesthesia (propofol); small dose suxamethonium if persistent."],
  ["Anaphylaxis under anaesthesia", "Stop the trigger, 100% O₂, adrenaline 50 micrograms IV boluses (or 0.5 mg IM), fluids, then hydrocortisone and chlorphenamine."],
  ["Cylinder colours (Nigeria/ISO)", "Oxygen: black body, white shoulder; nitrous oxide: blue; Entonox: blue body, blue/white shoulder; medical air: grey body, black/white shoulder."],
];

export const ANAES_OSCE_TIPS = [
  "Read the scenario twice. Marks are given only for steps the examiner sees or hears.",
  "Talk as you work: \"I am pre-oxygenating for 3 minutes because…\".",
  "Easy marks every time: greet, identify, check consent, fasting and allergies, hand hygiene; at the end dispose of sharps safely, document and hand over.",
  "Airway first, always: oxygenation is more important than intubation.",
  "Quote numbers: pre-oxygenate 3 min, cuff 20–30 cmH₂O, SpO₂ ≥ 94%, TOF ratio ≥ 0.9, Aldrete ≥ 9, dantrolene 2.5 mg/kg, lipid 1.5 ml/kg.",
  "If you make a mistake, say so and correct it: \"That syringe is unlabelled; I will discard it.\"",
];

let num = 0;
function eq(category, icon, name, sayFirst, description, uses, howTo, nursing, qa) {
  num += 1;
  const slug = "anaes-" + name.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
  return { num, slug, name, category, icon, sayFirst, photos: [], drawing: null, diagrams: [], description, uses, howTo, nursing, ten: {}, complications: [], precautions: [], qa };
}

const MACH = "Anaesthetic machine & gases", AIR = "Airway equipment", MON = "Monitoring", REG = "Regional anaesthesia", EMG = "Emergency & suction";

export const ANAES_VIVA_ITEMS = [
  eq(MACH, "🏥", "Anaesthetic machine (continuous-flow, Boyle's type)", "“This is a continuous-flow anaesthetic machine, used to deliver a precise mixture of oxygen, air, nitrous oxide and volatile agent to the patient.”",
    "Gas supplies (pipelines and cylinders with pin-index), pressure gauges and regulators, flowmeters with anti-hypoxic link, vaporizers on the back bar, common gas outlet, oxygen flush, oxygen failure alarm, ventilator and scavenging.",
    ["Delivering general anaesthesia", "Providing oxygen and ventilation", "Delivering accurate volatile concentrations"],
    ["Check fully before each list (gas supply, leaks, vaporizers, breathing system, ventilator, monitors, suction)", "Record the check in the logbook"],
    ["Never use without a pre-use check", "Know how to switch to a self-inflating bag and cylinder oxygen in pipeline failure"],
    [["What safety features prevent delivery of a hypoxic mixture?", "Oxygen failure alarm, anti-hypoxic (proportioning) link between O₂ and N₂O flowmeters, oxygen flowmeter positioned last (downstream), oxygen analyser, and colour-coded non-interchangeable connections."], ["What is the pin-index safety system?", "Pins on the yoke match holes on the cylinder valve, so only the correct gas cylinder can be fitted."]]),
  eq(MACH, "🧴", "Vaporizer (e.g. sevoflurane, isoflurane)", "“This is a calibrated plenum vaporizer, used to add a precise concentration of volatile anaesthetic agent to the fresh gas.”",
    "Agent-specific, colour-coded, temperature-compensated vaporizer with a dial in %, a filling port (keyed filler) and interlock so only one vaporizer can be on at a time.",
    ["Maintenance of general anaesthesia", "Inhalational induction (sevoflurane), especially in children"],
    ["Fill with the correct agent using the keyed filler", "Keep upright, seated and locked; turn off when not in use"],
    ["Check level before each case", "Scavenging must be working to protect staff"],
    [["Why are vaporizers agent-specific?", "Each agent has a different vapour pressure; the wrong agent gives a wrong, possibly dangerous concentration."], ["Which colour is sevoflurane?", "Yellow (isoflurane purple, halothane red, desflurane blue)."]]),
  eq(MACH, "🟢", "Medical gas cylinders", "“These are medical gas cylinders; I identify them by colour and label: oxygen has a black body and white shoulder; nitrous oxide is blue.”",
    "Steel or alloy cylinders with a valve, pin-index yoke fitting and colour coding. Entonox (50% O₂/50% N₂O): blue body with blue and white shoulder. Medical air: grey body with black and white shoulder.",
    ["Back-up supply on the anaesthetic machine", "Transport and emergency oxygen"],
    ["Check label, colour, content gauge and expiry; open slowly", "Turn off the reserve cylinder after checking"],
    ["Store upright, secured, away from heat and oil", "Never use grease on valves (fire risk with oxygen)"],
    [["What is the pressure in a full oxygen cylinder?", "About 137 bar (13,700 kPa)."], ["Why does a nitrous oxide gauge not show contents accurately?", "N₂O is stored as liquid; pressure stays about 44 bar until almost all liquid has vaporised, so weight shows contents."]]),
  eq(MACH, "♻️", "Circle breathing system with CO₂ absorber (soda lime)", "“This is a circle breathing system with a soda lime canister, which lets exhaled gas be rebreathed after carbon dioxide is removed.”",
    "Inspiratory and expiratory limbs with one-way valves, reservoir bag, APL valve, Y-piece and canister of soda lime (calcium hydroxide with sodium hydroxide and indicator dye).",
    ["Low-flow anaesthesia (saves agent and keeps heat and humidity)", "Controlled and spontaneous ventilation"],
    ["Check valves and leaks before use", "Change soda lime when the colour indicator changes (e.g. white to violet)"],
    ["Monitor inspired CO₂; rising FiCO₂ means exhausted absorbent", "Do not let soda lime dry out with high flows overnight"],
    [["What happens if soda lime is exhausted?", "CO₂ is rebreathed, causing rising inspired and end-tidal CO₂, tachycardia and hypertension."]]),
  eq(MACH, "🔁", "Bain circuit (Mapleson D, coaxial)", "“This is a Bain circuit, a coaxial Mapleson D breathing system.”",
    "Fresh gas flows through an inner tube to the patient end; exhaled gas returns through the outer tube to the reservoir bag and APL valve.",
    ["Controlled ventilation during transfer or in children", "Spontaneous breathing (with high fresh gas flow)"],
    ["Check the inner tube is intact and connected (Pethick test)", "Use adequate fresh gas flow to prevent rebreathing"],
    ["A disconnected inner tube causes massive rebreathing", "Watch capnography"],
    [["What fresh gas flow is needed for spontaneous breathing with a Bain circuit?", "About 2–3 times minute volume (around 150–200 ml/kg/min)."]]),
  eq(AIR, "🔦", "Laryngoscope (Macintosh and Miller blades)", "“This is a laryngoscope with a curved Macintosh blade, used to view the larynx for tracheal intubation.”",
    "Handle with batteries and a detachable blade with light. Macintosh: curved, tip placed in the vallecula (adults). Miller: straight, lifts the epiglottis directly (infants).",
    ["Endotracheal intubation", "Removing foreign bodies with Magill forceps", "Inserting nasogastric tubes under vision"],
    ["Check the light is bright and the blade locks", "Pass handle into the anaesthetist's left hand"],
    ["Clean/decontaminate or use disposable blades", "Have a spare laryngoscope and blade"],
    [["Why is a straight blade preferred in infants?", "Their epiglottis is large and floppy and the larynx higher, so lifting the epiglottis directly gives a better view."]]),
  eq(AIR, "🫁", "Cuffed endotracheal tube", "“This is a cuffed endotracheal tube, used to secure and protect the airway and ventilate the lungs.”",
    "PVC tube with 15 mm connector, length markings, radio-opaque line, high-volume low-pressure cuff, pilot balloon with valve, Murphy eye.",
    ["General anaesthesia with risk of aspiration", "Prolonged ventilation", "Airway protection in unconscious patients"],
    ["Adult women about 7.0–7.5 mm, men 8.0–8.5 mm; check cuff before use", "Inflate cuff to 20–30 cmH₂O; confirm with capnography; secure and note length"],
    ["Monitor cuff pressure", "Suction as needed; watch for displacement"],
    [["What is the Murphy eye?", "A side hole near the tip that allows ventilation if the end opening is blocked."], ["How do you calculate ETT size in a child over 1 year?", "Internal diameter (mm) = age/4 + 4 (uncuffed) or age/4 + 3.5 (cuffed)."]]),
  eq(AIR, "🎭", "Laryngeal mask airway (LMA)", "“This is a laryngeal mask airway, a supraglottic airway device that sits over the larynx.”",
    "Tube with an elliptical inflatable mask; second-generation types (e.g. ProSeal, i-gel) have a gastric drain channel.",
    ["Short elective procedures in fasted patients", "Rescue airway in failed intubation", "Resuscitation"],
    ["Size by weight (3: 30–50 kg, 4: 50–70 kg, 5: 70–100 kg)", "Deflate and lubricate the back; cuff not above 60 cmH₂O"],
    ["Does not fully protect from aspiration", "Remove when the patient is awake or deeply anaesthetised, not in between"],
    [["Name two contraindications to LMA.", "Full stomach/high aspiration risk and high airway pressures (e.g. obesity, poor lung compliance)."]]),
  eq(AIR, "〰️", "Oropharyngeal (Guedel) and nasopharyngeal airways", "“These are a Guedel oropharyngeal airway and a nasopharyngeal airway, used to keep the tongue from blocking the airway.”",
    "OPA: curved plastic with a bite block and flange, colour-coded sizes. NPA: soft tube with a bevel and flange.",
    ["Relieve upper airway obstruction in unconscious patients", "Help bag-mask ventilation"],
    ["OPA size: incisors to angle of jaw; NPA: nostril to tragus of ear", "Lubricate the NPA and insert along the floor of the nose"],
    ["OPA not tolerated if gag reflex is present", "NPA avoided in suspected base of skull fracture"],
    [["How do you insert an OPA in an adult?", "Upside down along the hard palate then rotate 180° into position (in children, insert the right way up with a tongue depressor)."]]),
  eq(AIR, "➰", "Gum elastic bougie and stylet", "“This is a gum elastic bougie, an introducer used to guide the tracheal tube in difficult intubation.”",
    "About 60 cm flexible introducer with an angled (coudé) tip. A stylet is a malleable wire placed inside the tube to shape it.",
    ["Difficult intubation when only the epiglottis is seen", "Changing tubes", "Front-of-neck access (scalpel–bougie–tube)"],
    ["Pass the bougie, feel 'clicks' on tracheal rings and hold-up at small bronchi, then railroad the tube over it", "Stylet tip must not go beyond the end of the tube"],
    ["Check for damage before use", "Remove gently to avoid dislodging the tube"],
    [["How do you know the bougie is in the trachea?", "Clicks as the tip rubs the tracheal rings and hold-up (resistance) at the small airways."]]),
  eq(AIR, "🪝", "Magill forceps", "“These are Magill forceps, angled forceps used in the mouth and pharynx.”",
    "Angled forceps with ring handles and blunt, serrated tips, so the hand stays out of the line of sight.",
    ["Guiding a nasotracheal tube into the larynx", "Placing a throat pack", "Removing foreign bodies from the pharynx"],
    ["Used with a laryngoscope under direct vision", "Grasp the tube above the cuff"],
    ["Avoid grasping the cuff (it may tear)", "Clean and sterilise after use"],
    [["Why are Magill forceps angled?", "So the operator's hand does not block the view of the larynx through the mouth."]]),
  eq(AIR, "📺", "Video laryngoscope", "“This is a video laryngoscope, which shows the larynx on a screen via a camera on the blade.”",
    "Handle with a screen and a blade with a camera; standard or hyperangulated blades.",
    ["Predicted or unexpected difficult intubation", "Teaching", "Limited neck movement"],
    ["Charge and check the screen before the list", "Hyperangulated blades need a shaped stylet"],
    ["Fogging and secretions can block the view", "Clean according to the manufacturer's instructions"],
    [["What is an advantage of video laryngoscopy?", "Better view of the larynx without aligning the axes, useful in difficult airways, and the team can see the view."]]),
  eq(AIR, "🎈", "Self-inflating bag-valve-mask with reservoir", "“This is a self-inflating bag with valve, mask and oxygen reservoir, used for manual ventilation.”",
    "Adult bag about 1.5 litres, non-rebreathing valve, mask, reservoir bag and oxygen tubing; may have a PEEP valve.",
    ["Ventilation in apnoea or hypoventilation", "Pre-oxygenation", "Back-up if machine or oxygen supply fails"],
    ["Connect oxygen at 15 L/min with reservoir for near 100% O₂", "C-E grip; squeeze over 1 second, 10 breaths per minute"],
    ["Check valves before use", "Avoid excessive volumes (gastric inflation)"],
    [["Why keep a self-inflating bag on every anaesthetic machine?", "It ventilates the patient with room air even if the oxygen and machine fail."]]),
  eq(MON, "📈", "Capnograph (end-tidal CO₂ monitor)", "“This is a capnograph, which measures and displays carbon dioxide in exhaled gas.”",
    "Sidestream or mainstream sensor showing a waveform and numerical end-tidal CO₂ (normal about 4.5–6.0 kPa / 35–45 mmHg).",
    ["Confirming tracheal intubation", "Detecting disconnection, apnoea, rebreathing", "Monitoring CPR quality and ROSC", "Early sign of malignant hyperthermia"],
    ["Connect the sampling line close to the patient; calibrate as required", "Watch both the number and the shape of the wave"],
    ["No trace = wrong place (oesophageal intubation or disconnection)", "Drain water from the sampling line trap"],
    [["What does a sudden fall of ETCO₂ to zero mean?", "Disconnection, tube displacement, complete obstruction or cardiac arrest."], ["What causes a rising ETCO₂?", "Hypoventilation, exhausted soda lime/rebreathing, fever, malignant hyperthermia, CO₂ insufflation."]]),
  eq(MON, "🔴", "Pulse oximeter", "“This is a pulse oximeter, which measures arterial oxygen saturation (SpO₂) and pulse rate non-invasively.”",
    "Probe with red and infrared light-emitting diodes and a detector; display of SpO₂, pulse rate and plethysmograph wave.",
    ["Continuous monitoring during anaesthesia, recovery and transfer", "Detecting hypoxaemia early"],
    ["Place on a warm finger or earlobe without nail varnish", "Look at the waveform to judge signal quality"],
    ["Readings are unreliable with poor perfusion, movement, carbon monoxide or dark nail varnish", "SpO₂ falls late after hypoventilation, especially on oxygen"],
    [["Give three causes of a falsely low SpO₂ reading.", "Poor peripheral perfusion (cold, shock), movement, nail varnish or ambient light."]]),
  eq(MON, "⚡", "Peripheral nerve stimulator", "“This is a peripheral nerve stimulator, used to monitor neuromuscular block.”",
    "Battery device with two electrodes giving patterns such as train-of-four (TOF), tetanic and double-burst stimulation.",
    ["Monitoring depth of muscle relaxation", "Confirming adequate reversal before extubation (TOF ratio ≥ 0.9)"],
    ["Electrodes over the ulnar nerve at the wrist; watch thumb adduction", "Use before and after giving relaxant"],
    ["Avoid placing over damaged skin", "Interpret with the anaesthetist"],
    [["What does 'fade' on train-of-four indicate?", "Non-depolarising neuromuscular block is still present."]]),
  eq(REG, "📍", "Spinal needles (Quincke and Whitacre)", "“These are spinal needles; this is a pencil-point Whitacre and this is a cutting-tip Quincke.”",
    "Fine needles (e.g. 25–27G) with a stylet and an introducer. Pencil-point needles separate dural fibres; cutting-tip needles cut them.",
    ["Spinal (subarachnoid) anaesthesia", "Lumbar puncture"],
    ["Strict asepsis; insert below L1–L2 (usually L3–4)", "Free flow of CSF confirms the subarachnoid space"],
    ["Monitor BP closely afterwards", "Teach about post-dural puncture headache"],
    [["Why are pencil-point needles preferred?", "They cause fewer post-dural puncture headaches than cutting needles."]]),
  eq(REG, "🧵", "Epidural (Tuohy) needle and catheter set", "“This is an epidural set with a Tuohy needle, catheter, filter and loss-of-resistance syringe.”",
    "16–18G Tuohy needle with a curved (Huber) tip and centimetre markings; epidural catheter; bacterial filter; low-resistance syringe.",
    ["Labour analgesia", "Surgical anaesthesia and post-operative pain relief"],
    ["Loss-of-resistance to saline or air identifies the epidural space", "Give a test dose; secure catheter and label the line"],
    ["Monitor BP, block height, motor block and sedation; check site for infection", "Never give IV drugs into the epidural line"],
    [["What is the purpose of the curved Tuohy tip?", "It directs the catheter along the epidural space and reduces the chance of puncturing the dura."]]),
  eq(EMG, "🧽", "Suction apparatus with Yankauer sucker", "“This is a suction apparatus with a rigid Yankauer sucker, used to clear the mouth and pharynx.”",
    "Vacuum source (wall or portable), collection canister, tubing, rigid Yankauer and soft catheters.",
    ["Clearing vomit, blood and secretions at induction and extubation", "Airway emergencies"],
    ["Check working before every case; keep within reach under the pillow at induction", "Adult pressure about 150–200 mmHg for oropharyngeal suction"],
    ["Avoid deep suction that triggers laryngospasm", "Change canister and tubing between patients"],
    [["Why must suction be checked before induction?", "Regurgitation can occur suddenly; suction must work immediately to prevent aspiration."]]),
  eq(EMG, "💉", "Malignant hyperthermia (dantrolene) kit", "“This is the malignant hyperthermia kit with dantrolene, kept in every theatre where triggering agents are used.”",
    "Vials of dantrolene (20 mg each, mixed with 60 ml sterile water), sterile water, syringes, cold fluids, protocol and charcoal filters.",
    ["Treatment of malignant hyperthermia"],
    ["Dose 2.5 mg/kg IV, repeated 1 mg/kg as needed up to 10 mg/kg", "Several staff are needed to mix vials quickly"],
    ["Check stock and expiry regularly", "Know where the kit is kept"],
    [["Which drugs trigger malignant hyperthermia?", "Volatile anaesthetic agents (sevoflurane, isoflurane, halothane, desflurane) and suxamethonium."]]),
];

export const ANAES_VIVA_ORAL = [
  { title: "Pre-anaesthetic assessment", qa: [
    ["State the ASA classification.", "ASA I healthy; II mild systemic disease; III severe systemic disease; IV severe systemic disease that is a constant threat to life; V moribund, not expected to survive without surgery; VI brain-dead donor. Add 'E' for emergency."],
    ["What are the current fasting guidelines for elective adults?", "Solids 6 hours, breast milk 4 hours, clear fluids 2 hours before anaesthesia."],
    ["How do you predict a difficult airway?", "Mallampati class III–IV, mouth opening under 3 fingers, thyromental distance under 6.5 cm, limited neck movement, receding jaw, obesity, previous difficulty."],
    ["Why is a family history of anaesthesia problems important?", "It may reveal inherited conditions such as malignant hyperthermia or suxamethonium (pseudocholinesterase) deficiency."],
  ] },
  { title: "General anaesthesia and drugs", qa: [
    ["What are the components (triad) of general anaesthesia?", "Hypnosis (unconsciousness), analgesia and muscle relaxation."],
    ["Name Guedel's stages of anaesthesia.", "Stage 1 analgesia, stage 2 excitement (delirium), stage 3 surgical anaesthesia, stage 4 medullary depression (overdose)."],
    ["Differentiate depolarising from non-depolarising muscle relaxants.", "Depolarising (suxamethonium) cause fasciculations, act in under a minute and cannot be reversed by neostigmine. Non-depolarising (atracurium, rocuronium, vecuronium) compete with acetylcholine and are reversed by neostigmine (with glycopyrrolate) or, for rocuronium, sugammadex."],
    ["Why is glycopyrrolate given with neostigmine?", "To block the muscarinic effects of neostigmine (bradycardia, secretions, bronchospasm)."],
    ["Give two advantages of ketamine in an emergency.", "It maintains blood pressure and airway reflexes and gives strong analgesia."],
  ] },
  { title: "Regional anaesthesia", qa: [
    ["Differentiate spinal from epidural anaesthesia.", "Spinal: small dose injected into CSF in the subarachnoid space, fast dense block, single shot. Epidural: larger volume into the epidural space, slower onset, can be topped up via a catheter."],
    ["List complications of spinal anaesthesia.", "Hypotension, bradycardia, nausea, high or total spinal, post-dural puncture headache, urinary retention, and rarely infection or haematoma."],
    ["What are the maximum doses of lidocaine and bupivacaine?", "Lidocaine 3 mg/kg plain (7 mg/kg with adrenaline); bupivacaine 2 mg/kg."],
    ["How is local anaesthetic toxicity treated?", "Stop injecting, call help, airway and 100% O₂, control seizures, CPR if needed, and 20% lipid emulsion 1.5 ml/kg bolus then infusion."],
  ] },
  { title: "Recovery and emergencies", qa: [
    ["What criteria allow discharge from recovery?", "Awake and oriented, protecting airway, stable vital signs, SpO₂ adequate, pain and nausea controlled, no active bleeding, normal temperature; e.g. Aldrete score 9 or more."],
    ["How is laryngospasm managed?", "Call for help, 100% oxygen with CPAP and jaw thrust, deepen anaesthesia (propofol), and small dose suxamethonium with intubation if it persists."],
    ["List early signs of malignant hyperthermia.", "Unexplained rise in end-tidal CO₂, tachycardia, masseter or generalised rigidity, then hyperthermia, acidosis and hyperkalaemia."],
    ["What does 'can't intubate, can't oxygenate' require?", "Immediate front-of-neck access (scalpel cricothyroidotomy) to restore oxygenation."],
  ] },
];

const ANAES_ESSENTIALS = {
  id: "anaes-essentials",
  title: "Anaesthesia Essentials",
  icon: "😴",
  kind: "topics",
  topics: [
    { title: "ASA physical status", summary: "Overall risk grading before anaesthesia.", points: ["I healthy", "II mild systemic disease (controlled hypertension)", "III severe systemic disease", "IV constant threat to life", "V moribund", "VI brain-dead organ donor; add E for emergency"] },
    { title: "Airway assessment", summary: "Predict the difficult airway.", points: ["Mallampati I–IV (IV = only hard palate seen)", "Mouth opening ≥ 3 fingers", "Thyromental distance > 6.5 cm", "Neck extension, jaw protrusion, dentition, obesity, beard"] },
    { title: "Fasting rules", summary: "Reduce aspiration risk.", points: ["Solids 6 h", "Breast milk 4 h", "Clear fluids 2 h", "Emergency, full stomach: rapid sequence induction"] },
    { title: "Stages of anaesthesia (Guedel)", summary: "Seen with ether; still useful for depth.", points: ["1: analgesia", "2: excitement (laryngospasm, vomiting risk)", "3: surgical anaesthesia (planes 1–4)", "4: medullary paralysis (overdose)"] },
    { title: "Machine and gas safety", summary: "Prevent hypoxic mixtures.", points: ["Pipeline 4 bar; tug test", "Pin-index and non-interchangeable connections", "Anti-hypoxic link, O₂ failure alarm, O₂ analyser", "Cylinders: O₂ black/white shoulder, N₂O blue"] },
    { title: "Regional anaesthesia doses", summary: "Know the maximum safe doses.", points: ["Lidocaine 3 mg/kg (7 mg/kg with adrenaline)", "Bupivacaine 2 mg/kg", "Spinal: heavy bupivacaine 0.5%, below L1–L2", "LAST: lipid emulsion 20%, 1.5 ml/kg bolus"] },
    { title: "Recovery room", summary: "Safe emergence and discharge.", points: ["Airway, breathing, circulation first", "Obs every 5 min initially", "Pain, PONV, temperature, wound and drains", "Discharge with Aldrete ≥ 9"] },
  ],
};

export const ANAES_TOPIC_GROUPS = [ANAES_ESSENTIALS, ...PERIOP_TOPIC_GROUPS.filter(g => g.id !== "sutures-dressings")];

// Photos, labelled drawings, diagrams and 10-point answers are shared with the
// ICU viva booklet (src/data/vivaBooklet.js) where the equipment is the same.
// Keys are the start of the anaesthesia item name; values are ICU item numbers.
const FROM_ICU = [
  ["Laryngoscope", [56]],
  ["Cuffed endotracheal tube", [4]],
  ["Laryngeal mask airway", [5]],
  ["Oropharyngeal (Guedel)", [7, 8]],
  ["Self-inflating bag-valve-mask", [1, 2]],
  ["Pulse oximeter", [27]],
  ["Spinal needles", [43]],
  ["Suction apparatus", [14, 13]],
];
// Whole ICU items that anaesthetic nurses also use, with the anaesthesia category.
const EXTRA_ICU = [[3, AIR], [57, MACH], [11, MACH], [26, MON], [32, EMG], [33, "IV & infusion"], [35, "IV & infusion"], [36, "IV & infusion"], [37, "IV & infusion"]];

// Called by the Viva screen with the ICU booklet items once both have loaded.
export function anaesVivaWithIcuMedia(icuItems) {
  const byNum = new Map(icuItems.map(x => [x.num, x]));
  const merged = ANAES_VIVA_ITEMS.map(item => {
    const match = FROM_ICU.find(([prefix]) => item.name.startsWith(prefix));
    const src = match ? match[1].map(n => byNum.get(n)).filter(Boolean) : [];
    if (!src.length) return item;
    return {
      ...item,
      photos: src.flatMap(s => s.photos || []),
      drawing: src.find(s => s.drawing)?.drawing || null,
      diagrams: src.flatMap(s => s.diagrams || []),
      ten: src[0].ten || {},
      complications: src[0].complications || [],
      precautions: src[0].precautions || [],
    };
  });
  const extra = EXTRA_ICU.map(([n, category]) => byNum.get(n) && { ...byNum.get(n), category, slug: "anaes-icu-" + byNum.get(n).slug }).filter(Boolean);
  // Keep each category together so the numbers run in order on screen.
  const all = [...merged, ...extra];
  const order = [...new Set(all.map(x => x.category))];
  return all.map((x, i) => [x, i]).sort((p, q) => order.indexOf(p[0].category) - order.indexOf(q[0].category) || p[1] - q[1]).map(([x], i) => ({ ...x, num: i + 1 }));
}

// Critical Care stations that anaesthesia students are also examined on. The
// OSCE screen adds these (with their diagrams) after the anaesthesia stations.
export const ANAES_SHARED_ICU_STATIONS = ["bls-cpr", "central-line", "syringe-pump", "oxygen-therapy", "pain-assessment"];
export const ANAES_SHARED_PRACTICE = P424;
