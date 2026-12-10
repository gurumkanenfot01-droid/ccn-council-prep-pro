// "Theatre Nursing in Depth" lessons, part 2.

export const LAPAROSCOPY_LESSON = {
  id: "periop-depth-laparoscopy",
  title: "Minimally invasive (laparoscopic and robotic) surgery",
  summary: "Equipment and the laparoscopy tower, setting up and checking, creating the pneumoperitoneum, effects of CO₂, complications, robotic surgery, and care of telescopes and instruments.",
  minutes: 11,
  blocks: [
    { type: "p", text: "Laparoscopy means **smaller wounds, less pain, shorter stay** — but new risks from the gas, the energy devices and the equipment." },
    { type: "h", text: "1 · Equipment (the tower)" },
    { type: "list", items: [
      "**Monitor, camera unit, light source** (xenon/LED) with a fibre-optic light cable, **CO₂ insufflator**, telescope (0° or 30°), suction-irrigation, energy devices, recorder.",
      "Trocars and ports (5, 10, 12 mm), **Veress needle** or open (Hasson) entry, graspers, scissors, clip applier, retrieval bag.",
      "Always have an **open (laparotomy) set** available in case of conversion.",
    ] },
    { type: "h", text: "2 · Setting up and checking" },
    { type: "steps", items: [
      "Check the CO₂ cylinder content (and spare), connect and test the insufflator",
      "Connect light cable and camera; **white balance** against a white swab",
      "Warm or defog the telescope",
      "Place monitors in the surgeon's line of sight; arrange cables so they do not drag",
      "Set insufflation pressure about **12–15 mmHg** in adults (lower in children)",
      "Never place the light cable end on drapes when on — it can burn or start a fire",
    ] },
    { type: "h", text: "3 · CO₂ pneumoperitoneum" },
    { type: "list", items: [
      "CO₂ is used because it is **non-flammable** and **highly soluble** (low embolism risk).",
      "Effects: raised intra-abdominal pressure reduces venous return and lung compliance; absorbed CO₂ causes **hypercarbia** and acidosis; head-down position adds to breathing problems.",
      "Complications: **vascular or bowel injury** at entry, **gas embolism**, **surgical emphysema**, pneumothorax, bradycardia from peritoneal stretch, hypothermia, diathermy burns away from view, **shoulder-tip pain** afterwards.",
      "At the end, release the gas fully to reduce shoulder pain; close ports ≥ 10 mm to prevent hernia.",
    ] },
    { type: "h", text: "4 · Robotic surgery" },
    { type: "list", items: [
      "Surgeon console, patient-side cart with robotic arms, and vision cart giving 3-D images.",
      "Nurses dock and undock the robot, drape the arms sterile, and must know the **emergency undocking** procedure.",
      "Steep Trendelenburg for pelvic cases — protect face and eyes and check positioning.",
    ] },
    { type: "h", text: "5 · Care of scopes" },
    { type: "list", items: [
      "Handle telescopes singly, never in a pile; check the lens and light fibres.",
      "Clean channels with brushes; reprocess as the manufacturer instructs (steam if autoclavable, otherwise low-temperature methods).",
    ] },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Why do patients get shoulder-tip pain after laparoscopy?", "Remaining CO₂ irritates the diaphragm, and pain is referred to the shoulder through the phrenic nerve."],
      ["What is white balancing?", "Calibrating the camera against a white object so the colours on the monitor are true."],
    ] },
  ],
};

export const THEATRE_EMERGENCIES_LESSON = {
  id: "periop-depth-theatre-emergencies",
  title: "Emergencies in the operating theatre",
  summary: "Cardiac arrest in theatre, anaphylaxis, malignant hyperthermia, local anaesthetic toxicity, massive haemorrhage, difficult airway and laryngospasm, venous air embolism, and the nurse's role in each.",
  minutes: 15,
  blocks: [
    { type: "p", text: "In every emergency: **call for help, start the right algorithm, give the drugs, record times**. Know where the emergency trolley, defibrillator, difficult-airway trolley, MH box and lipid emulsion are kept." },
    { type: "table", head: ["Emergency", "Early signs", "Immediate actions"], rows: [
      ["Cardiac arrest", "No pulse, flat or VF trace, no ETCO₂", "CPR 30:2 or continuous with tube, defibrillate VF/pVT, adrenaline 1 mg every 3–5 min, treat causes (4 Hs, 4 Ts), stop surgery or pack"],
      ["Anaphylaxis", "Hypotension, bronchospasm, rash, swelling (often after antibiotics, relaxants, latex, chlorhexidine)", "Remove trigger, 100% O₂, **adrenaline 0.5 mg IM** (or IV titrated by anaesthetist), fluids, hydrocortisone/antihistamine, tryptase samples"],
      ["Malignant hyperthermia", "**Rising ETCO₂**, tachycardia, masseter or general rigidity, later high temperature, high K⁺", "Stop volatiles and suxamethonium, 100% O₂ high flow, **dantrolene 2.5 mg/kg**, cool, treat K⁺ and arrhythmias, call MH team"],
      ["Local anaesthetic toxicity", "Tingling lips, metallic taste, tinnitus, confusion, fits, arrhythmia", "Stop injecting, ABC, treat fits, **20% lipid emulsion 1.5 ml/kg**, CPR if needed"],
      ["Massive haemorrhage", "Fast bleeding, hypotension, tachycardia", "Call major haemorrhage protocol, pressure/packs, warm blood and fluids, tranexamic acid, cell salvage, keep counts and weigh swabs"],
      ["Laryngospasm", "Stridor, no air movement, desaturation (often at extubation)", "Remove stimulus, 100% O₂ with CPAP, jaw thrust, deepen anaesthesia, suxamethonium if needed"],
      ["Venous air embolism", "Sudden fall in ETCO₂ and BP, millwheel murmur (sitting craniotomy, caesarean)", "Flood the field with saline, lower the head, left lateral, 100% O₂, aspirate via central line"],
      ["Can't intubate, can't oxygenate", "Falling SpO₂ despite attempts", "Follow the difficult airway plan: supraglottic airway, face mask, then **front-of-neck access**"],
    ] },
    { type: "h", text: "The nurse's role" },
    { type: "list", items: [
      "Raise the alarm and bring equipment; assign roles (compressions, drugs, scribe).",
      "Scrub nurse: keep the field sterile if possible, control bleeding with packs, **keep the count**, prepare for rapid closure.",
      "Record events and drug times; support the family afterwards; take part in debriefing and incident reporting.",
      "Check the emergency trolley **daily** and after use; know the expiry dates of dantrolene and lipid emulsion.",
    ] },
    { type: "warn", text: "Malignant hyperthermia is inherited: ask about family members who had problems with anaesthesia. Volatile agents and suxamethonium are the triggers." },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["What is usually the earliest sign of malignant hyperthermia?", "An unexplained rise in end-tidal CO₂ (with tachycardia)."],
      ["Give the dose of lipid emulsion for local anaesthetic toxicity.", "20% lipid emulsion 1.5 ml/kg bolus, then an infusion."],
      ["Name three common causes of anaphylaxis in theatre.", "Muscle relaxants, antibiotics, latex, chlorhexidine, colloids."],
    ] },
  ],
};

export const FLUIDS_BLOOD_LESSON = {
  id: "periop-depth-fluids-blood-temperature",
  title: "Fluids, blood loss, transfusion and temperature in theatre",
  summary: "Fluid needs during surgery, crystalloids and colloids, estimating blood loss, safe blood transfusion and reactions, cell salvage, and preventing inadvertent hypothermia.",
  minutes: 11,
  blocks: [
    { type: "h", text: "1 · Fluids" },
    { type: "list", items: [
      "Surgical patients lose fluid from fasting, bleeding, evaporation from open wounds and third-space shifts.",
      "**Crystalloids:** Hartmann's (Ringer's lactate), normal saline; dextrose for maintenance in children. **Colloids:** gelatins, albumin.",
      "Monitor: pulse, BP, capillary refill, **urine output ≥ 0.5 ml/kg/h**, CVP where used, blood loss.",
      "Use the **Calculators** tab for maintenance fluids and drip rates.",
    ] },
    { type: "h", text: "2 · Estimating blood loss" },
    { type: "list", items: [
      "Weigh swabs and packs (**1 g ≈ 1 ml**, minus their dry weight), measure suction bottles **minus irrigation fluid**, add visual estimate from drapes and floor.",
      "Adult blood volume ≈ **70 ml/kg** (children ≈ 80 ml/kg). Tell the anaesthetist early when loss is high.",
    ] },
    { type: "h", text: "3 · Blood transfusion" },
    { type: "steps", items: [
      "Valid prescription and consent; correct sample labelled at the bedside",
      "Two-person check at the bedside: patient identity, blood group, unit number, expiry, compatibility label",
      "Baseline observations; start slowly for the first 15 minutes and observe",
      "Use a blood giving set with a filter; warm blood with a blood warmer in rapid transfusion",
      "Complete a red cell unit within 4 hours of leaving storage; document",
    ] },
    { type: "table", head: ["Reaction", "Signs", "Action"], rows: [
      ["Acute haemolytic (ABO incompatibility)", "Fever, loin pain, hypotension, red urine, bleeding (under anaesthesia: hypotension and oozing)", "**Stop the transfusion**, keep the line open with saline, inform doctor and blood bank, return the unit and samples"],
      ["Allergic / anaphylaxis", "Urticaria, wheeze, hypotension", "Stop, treat as anaphylaxis"],
      ["Circulatory overload (TACO)", "Breathlessness, raised BP, crackles", "Stop, sit up, oxygen, diuretic"],
      ["Febrile non-haemolytic", "Fever, rigors", "Slow or stop, paracetamol, monitor"],
    ] },
    { type: "list", items: [
      "**Cell salvage:** the patient's own blood is collected, washed and returned — useful in major orthopaedic, vascular and obstetric bleeding; avoid with bowel contamination or cancer cells unless the policy allows.",
      "**Massive transfusion:** red cells, plasma and platelets in ratio as per protocol; watch for low calcium, high potassium, hypothermia and clotting problems.",
    ] },
    { type: "h", text: "4 · Preventing hypothermia" },
    { type: "list", items: [
      "Anaesthesia stops shivering and causes heat loss; hypothermia (< 36 °C) increases bleeding, infection, cardiac events and slow recovery.",
      "Measure temperature before, during and after surgery; **forced-air warming**, warmed IV and irrigation fluids, cover exposed areas, theatre at a suitable temperature, especially for children, the elderly and long cases.",
    ] },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["How do you estimate blood loss from swabs?", "Weigh the used swabs, subtract the dry weight; 1 g of extra weight is about 1 ml of blood."],
      ["What is the first action in a suspected haemolytic transfusion reaction?", "Stop the transfusion immediately and keep the vein open with normal saline, then call for help."],
    ] },
  ],
};

export const PAIN_PONV_LESSON = {
  id: "periop-depth-pain-ponv",
  title: "Post-operative pain, nausea and vomiting",
  summary: "Why pain control matters, pain assessment, the analgesic ladder and multimodal analgesia, opioids and PCA, regional techniques, PONV risk factors, prevention and treatment.",
  minutes: 10,
  blocks: [
    { type: "p", text: "Uncontrolled pain stops deep breathing, coughing and walking, leading to **chest infection, DVT and delayed recovery**. Treat pain as the **fifth vital sign**." },
    { type: "h", text: "1 · Assessment" },
    { type: "list", items: [
      "Ask the patient: **numeric scale 0–10**, verbal scale (none, mild, moderate, severe), faces scale for children; FLACC for babies and non-verbal patients.",
      "Assess at rest and on movement/coughing; reassess after every dose.",
    ] },
    { type: "h", text: "2 · Treatment" },
    { type: "list", items: [
      "**Multimodal analgesia:** combine paracetamol, NSAIDs (if no contraindication), opioids and local/regional techniques — better relief with fewer side effects.",
      "**Opioids:** morphine, pethidine, fentanyl, tramadol. Watch sedation and **respiratory rate**; naloxone available.",
      "**PCA (patient-controlled analgesia):** the patient presses the button; only the patient should press it; monitor sedation, RR, SpO₂ and pain hourly at first.",
      "**Regional:** wound infiltration, nerve blocks, spinal and epidural — check motor and sensory block, BP, and the catheter site.",
      "Non-drug measures: positioning, splinting the wound when coughing, reassurance and information.",
    ] },
    { type: "warn", text: "Sedation is the earliest warning of opioid overdose — a falling respiratory rate comes later. A drowsy patient with a slow RR needs oxygen, stopping the opioid and naloxone." },
    { type: "h", text: "3 · PONV" },
    { type: "list", items: [
      "**Risk factors (Apfel):** female, non-smoker, history of PONV or motion sickness, post-operative opioids. Also volatile agents, nitrous oxide, long surgery, gynaecological/ENT/laparoscopic surgery.",
      "**Prevention:** reduce risk factors (TIVA, regional techniques), give prophylactic antiemetics to high-risk patients, adequate hydration.",
      "**Treatment:** ondansetron, cyclizine, dexamethasone, metoclopramide (not in bowel obstruction); position on the side if drowsy; suction ready.",
    ] },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["What is multimodal analgesia?", "Using drugs and techniques that act in different ways together (e.g. paracetamol, NSAID, opioid, local anaesthetic) for better relief with fewer side effects."],
      ["Give four risk factors for PONV.", "Female sex, non-smoker, previous PONV or motion sickness, post-operative opioids."],
    ] },
  ],
};

export const SPECIALTY_DEPTH_LESSON = {
  id: "periop-depth-specialty-surgery",
  title: "Urology, cardiothoracic, neurosurgery and plastic surgery: theatre nursing",
  summary: "Cystoscopy and TURP, nephrectomy and stones; thoracotomy, one-lung ventilation and cardiac bypass; craniotomy and spinal surgery; skin grafts, flaps and burns surgery.",
  minutes: 14,
  blocks: [
    { type: "h", text: "1 · Urology" },
    { type: "list", items: [
      "**Cystoscopy and TURP:** lithotomy; irrigation with glycine or saline (bipolar). Watch for **TURP syndrome** (fluid absorption → hyponatraemia, confusion, bradycardia, BP change, fits) and bleeding; three-way catheter with **continuous bladder irrigation** to keep urine light pink.",
      "**Stones:** ureteroscopy with laser (holmium), PCNL (prone), ESWL; X-ray protection.",
      "**Nephrectomy:** lateral (kidney) position with bridge; large vessels — cross-match blood; lower the bridge before closure.",
    ] },
    { type: "h", text: "2 · Cardiothoracic" },
    { type: "list", items: [
      "**Thoracotomy:** lateral position; **double-lumen tube** for one-lung ventilation; rib spreaders; **chest drains** to an underwater seal at the end.",
      "**Cardiac surgery:** median sternotomy (sternal saw), cardiopulmonary bypass (heparin, then protamine), cardioplegia, internal defibrillator paddles, sternal wires; very strict counts and infection control.",
      "Post-operative: chest drain care, pain control for breathing, ICU.",
    ] },
    { type: "h", text: "3 · Neurosurgery" },
    { type: "list", items: [
      "**Craniotomy:** head in a Mayfield clamp (pins), burr holes, Gigli saw or craniotome, bipolar diathermy, microscope, haemostatic agents (bone wax, Surgicel); keep head up 15–30° to reduce ICP.",
      "**Sitting position** → risk of venous air embolism. **Prone** for spine → protect eyes and face.",
      "Mannitol and steroids may be given; neurological observations (GCS, pupils) after surgery; watch for CSF leak and seizures.",
      "**VP shunt:** strict asepsis — infection is a disaster; often first on the list.",
    ] },
    { type: "h", text: "4 · Plastic and reconstructive surgery and burns" },
    { type: "list", items: [
      "**Split-thickness grafts:** taken with a dermatome or Humby knife; donor site dressed; graft may be meshed. **Full-thickness grafts:** donor site closed directly.",
      "**Flaps** carry their own blood supply: check **colour, temperature, capillary refill and Doppler** hourly — pale and cool = arterial problem; blue and swollen = venous problem.",
      "Keep the patient warm and well filled; avoid pressure on the flap pedicle.",
      "**Burns surgery:** early excision and grafting; large blood loss; keep the room warm; strict asepsis; Parkland formula for resuscitation (see Calculators).",
    ] },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["What colour should urine be during continuous bladder irrigation?", "Light pink (rosé); darker red or clots means increase the flow or report bleeding."],
      ["Why is a double-lumen tube used in thoracic surgery?", "To ventilate one lung while the other is collapsed, giving the surgeon a still, deflated lung to operate on."],
      ["How would you recognise venous congestion of a flap?", "Blue or purple colour, swelling and very brisk capillary refill."],
    ] },
  ],
};

export const LEGAL_DOC_LESSON = {
  id: "periop-depth-legal-documentation",
  title: "Documentation, legal and ethical aspects of theatre nursing",
  summary: "The perioperative record, consent and capacity, negligence and common theatre claims, accountability and advocacy, confidentiality, incident reporting, drug records and the nurse's code of conduct.",
  minutes: 10,
  blocks: [
    { type: "p", text: "In law, **\"if it was not written down, it was not done\"**. Theatre records are legal documents and the main evidence if anything goes wrong." },
    { type: "h", text: "1 · What to document" },
    { type: "list", items: [
      "Checklist completion (Sign In, Time Out, Sign Out), staff present, times.",
      "Position, supports, skin condition, diathermy plate site and skin after removal, tourniquet times and pressure.",
      "Counts (initial, additional, final) signed by both nurses; any discrepancy and actions.",
      "Implants with **batch/lot numbers**, specimens, drains, catheters and packs left in, dressings.",
      "Drugs given by nurses; controlled drugs in the register with two signatures.",
      "Write clearly, in ink or the electronic system, with date, time and signature; correct errors with a single line, never erase.",
    ] },
    { type: "h", text: "2 · Consent and capacity" },
    { type: "list", items: [
      "Valid consent: **informed, voluntary, by a competent person**, for the specific procedure.",
      "Treating without consent can be **battery (assault)**; extra procedures not consented to should not be done unless life-saving.",
      "Patients may withdraw consent at any time before the procedure.",
    ] },
    { type: "h", text: "3 · Negligence" },
    { type: "list", items: [
      "Needs **duty of care, breach of that duty, harm, and causation** (the breach caused the harm).",
      "Common theatre claims: retained swabs or instruments, wrong-site surgery, diathermy burns, positioning injuries, falls, wrong blood.",
      "**Res ipsa loquitur** (\"the thing speaks for itself\"): a retained swab shows negligence without further proof.",
      "**Vicarious liability:** the employer is responsible for staff acting within their role, but each nurse is still **accountable** for their own practice.",
    ] },
    { type: "h", text: "4 · Professional practice" },
    { type: "list", items: [
      "**Advocacy:** the unconscious patient cannot speak — the nurse protects dignity, privacy and safety and speaks up about unsafe practice.",
      "**Confidentiality:** do not discuss patients outside the team or post anything on social media; theatre photographs only with consent and for care.",
      "**Incident reporting:** report errors and near misses promptly and honestly — the aim is learning, not blame.",
      "Work within your **competence**; refuse to do what you are not trained for; follow the nursing council's code of conduct.",
    ] },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["List the four elements needed to prove negligence.", "Duty of care, breach of duty, harm and causation."],
      ["How do you correct an error in a written theatre record?", "Draw a single line through it so it can still be read, write the correction, and sign, date and time it; never erase or use correction fluid."],
    ] },
  ],
};
