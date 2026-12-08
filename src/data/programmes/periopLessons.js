// Perioperative Nursing (theatre nursing) lessons, one per main PON/GSM/GSO
// course, in the same "explained" style as the Critical Care lessons. Course
// codes follow the Perioperative Exam Room papers.

export const PERIOP_CURRICULUM_LESSON = {
  id: "periop-curriculum-map",
  title: "Your Perioperative Nursing programme at a glance",
  summary: "Every course in the Perioperative Nursing programme as used in the mock exams, what it covers, and where to study and practise it in this app.",
  minutes: 8,
  blocks: [
    { type: "p", text: "Use this page as a **checklist**. In **Categories** every course below has its own question set with the same name. Courses marked ★ carry the most questions in the mock exams." },
    { type: "key", items: [["Biggest courses", "PON 413, 416, 415, PAN 414"], ["Surgical specialties", "PON 417, 421, 423"], ["Anaesthesia", "PAN 412, 414"], ["Safety", "GSM 402, GSO 410"]] },
    { type: "h", text: "Perioperative and anaesthesia courses" },
    { type: "table", head: ["Course", "Main content", "Study it in"], rows: [
      ["PON 411 Anatomy & Physiology", "Body systems relevant to surgery", "Categories: PON 411; Learning: Basic sciences"],
      ["PON 413 Principles & Practice ★", "Theatre design, team roles, asepsis, scrubbing, counts, positioning, WHO checklist, diathermy", "Learning: PON 413 lesson; Categories: PON 413"],
      ["PAN 412 Pharmacology", "Anaesthetic and theatre drugs, local anaesthetics, emergency drugs", "Learning: Anaesthesia for theatre nurses; Calculators: doses"],
      ["PAN 414 Anaesthesia ★", "Machine and airway, general and regional anaesthesia, RSI, difficult airway", "Learning: Anaesthesia for theatre nurses; Categories: PAN 414"],
      ["PON 415 Post-Anaesthesia Care (PACU) ★", "Recovery-room care, complications, discharge criteria", "Learning: PON 415 PACU lesson"],
      ["PON 415 Otorhinolaryngology (ENT)", "Tonsillectomy, shared airway, nasal surgery", "Learning: PON 417 lesson (ENT section)"],
      ["PON 416 General Surgery ★", "Incisions, instruments, sutures, laparotomy, stomas, drains, wounds", "Learning: PON 416 lesson; Surgical patients module"],
      ["PON 417 Trauma & Orthopaedics, Maxillofacial, Ophthalmic", "Tourniquets, implants, plaster; jaw wiring; eye surgery", "Learning: PON 417 lesson"],
      ["PON 421 Obstetric & Gynaecological Surgery", "Caesarean section, hysterectomy, ectopic, lithotomy", "Learning: PON 421 lesson; Obstetric emergencies"],
      ["PON 423 Paediatric, Urology, Neuro, Cardiothoracic, Plastic", "Specialty theatre nursing", "Learning: PON 423 lesson"],
    ] },
    { type: "h", text: "Supporting courses" },
    { type: "table", head: ["Course", "Study it in"], rows: [
      ["GSM 402 Microbiology & Infection Control", "Learning: Sterilisation and infection control lesson; barrier nursing"],
      ["GSO 410 Occupational Health & Ergonomics", "Learning: Occupational health and radiation safety lesson"],
      ["Radiology & Radiation Safety", "Learning: Occupational health lesson; Radiology in ICU"],
      ["Nursing Process, Nursing Theories, Management", "Learning: General courses module"],
      ["GSE 420 Ethico-legal; GST 403 Research; GST 405 Computers; GST 401 Behavioural Science", "Learning: General courses module"],
    ] },
    { type: "tip", text: "**How to use it:** read the course lesson, do a short Mock Exam in that category, then read the explanations and clear your Wrong Answers the next day." },
  ],
};

export const PON413_LESSON = {
  id: "periop-pon413-principles-practice",
  title: "PON 413: Principles and practice of perioperative nursing",
  summary: "Theatre design and zones, the theatre team, receiving the patient, surgical hand antisepsis, gowning and gloving, rules of the sterile field, swab and instrument counts, the WHO checklist, positioning and its injuries, diathermy, specimens and documentation.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Perioperative nursing covers the patient **before, during and after** surgery. Safety rests on three habits: **asepsis, counting and checking**." },
    { type: "key", items: [["Theatre temperature", "≈ 20–23 °C"], ["Humidity", "≈ 40–60%"], ["Air pressure", "positive"], ["Counts", "start · before closure · end"], ["Arm abduction", "< 90°"]] },

    { type: "h", text: "1 · Theatre design and the team" },
    { type: "table", head: ["Zone", "Areas", "Dress"], rows: [
      ["Unrestricted (outer)", "Reception, changing rooms, offices", "Street clothes allowed"],
      ["Semi-restricted", "Corridors, scrub and preparation areas, stores", "Theatre attire and hair cover"],
      ["Restricted", "Operating rooms, sterile core", "Full theatre attire and masks"],
    ] },
    { type: "list", items: [
      "Operating rooms have **positive pressure**, many filtered air changes per hour, and controlled temperature and humidity; keep doors closed and traffic low.",
      "**Scrub nurse:** sterile; prepares instruments, assists the surgeon, keeps the sterile field and does the counts.",
      "**Circulating nurse:** not sterile; opens supplies, positions the patient, counts with the scrub nurse, documents, and is the patient's advocate.",
      "**Anaesthetic nurse:** prepares and assists with anaesthesia; **recovery nurse:** cares for the patient in PACU.",
    ] },

    { type: "h", text: "2 · Receiving the patient" },
    { type: "steps", items: [
      "Check **identity** (wristband and verbal), **procedure and site** (marked), **signed consent**.",
      "Check **fasting**, **allergies**, premedication given, investigations and blood available.",
      "Remove jewellery, dentures, prostheses, nail varnish and make-up as per policy; note loose teeth.",
      "Reassure the patient and keep them warm and covered (dignity).",
    ] },

    { type: "h", text: "3 · Scrubbing, gowning and the sterile field" },
    { type: "explain", line: "Surgical hand antisepsis: nails short, no jewellery; wash hands and forearms with an antiseptic for the time the product requires, keeping hands above the elbows.", simple: "Water runs from the cleanest part (fingertips) to the dirtiest (elbows) — never back onto the hands.", nurse: "Dry with a sterile towel from fingertips to elbow, put on the gown, then **closed gloving** so bare hands never touch the outside of the gloves." },
    { type: "list", items: [
      "**Sterile touches sterile only.** If in doubt, it is contaminated — replace it.",
      "A gown is sterile only **in front from chest to table level** and on the sleeves.",
      "Only the **top of a draped table** is sterile; the edges of wrappers are not.",
      "Scrubbed staff pass **face to face or back to back**; never turn your back to the sterile field.",
      "Keep hands above the waist and in sight; do not reach over a sterile field if not scrubbed.",
    ] },

    { type: "h", text: "4 · Counts" },
    { type: "steps", items: [
      "Count **swabs, sharps, needles and instruments** aloud, scrub and circulating nurse together, and record on the count board.",
      "Count at the **start**, **before closing a cavity**, **before skin closure** and at the **end** — and whenever staff change.",
      "If a count is wrong: tell the surgeon at once, search the field, floor and bins, and request an **X-ray** if still missing; document.",
    ] },

    { type: "h", text: "5 · Positioning" },
    { type: "table", head: ["Position", "Use", "Watch for"], rows: [
      ["Supine", "Most abdominal surgery", "Heels, sacrum, occiput; arms < 90°"],
      ["Lithotomy", "Perineal, gynae, urology", "Raise and lower **both legs together**; common peroneal nerve; hips"],
      ["Prone", "Spine, back", "Eyes and face, breasts, genitals, chest movement"],
      ["Lateral", "Kidney, thorax, hip", "Axillary roll, pad between legs, stable support"],
      ["Trendelenburg (head-down)", "Pelvic surgery", "Pressure on the diaphragm, raised ICP"],
      ["Reverse Trendelenburg", "Upper abdomen, obese patients", "Venous pooling, hypotension"],
    ] },
    { type: "warn", text: "Nerve injuries from bad positioning: **brachial plexus** (arm abducted over 90°), **ulnar** (elbow pressure), **common peroneal** (lithotomy, pressure at the knee). Pad, align and check after every position change." },

    { type: "h", text: "6 · Diathermy, specimens and records" },
    { type: "list", items: [
      "**Monopolar diathermy** needs a return plate on clean, dry, hairless, well-perfused muscle away from metal; **bipolar** needs none. Check the skin under the plate afterwards.",
      "Let **alcohol skin preparation dry** before draping (fire risk).",
      "**Specimens:** correct container, fixative if needed, label with patient details, site and date, and record in the specimen book.",
      "**Documentation:** times, positions, counts, implants, diathermy plate site, specimens, drains and any incident.",
      "Follow the **WHO Surgical Safety Checklist**: Sign In, Time Out, Sign Out.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Describe the three zones of the operating theatre.", "Unrestricted (reception, changing, offices), semi-restricted (corridors, scrub and preparation areas; theatre attire), restricted (operating rooms and sterile core; full attire and masks)."],
      ["Differentiate the roles of the scrub and circulating nurse.", "Scrub: sterile, manages instruments, assists the surgeon, maintains the sterile field, counts. Circulating: non-sterile, provides supplies, positions, counts with the scrub nurse, documents, advocates for the patient."],
      ["List five principles of maintaining a sterile field.", "Sterile touches only sterile; if in doubt it is contaminated; gowns sterile only from chest to table level in front; only the table top is sterile; scrubbed staff pass face to face/back to back and never turn their back on the field."],
      ["When are swab and instrument counts done?", "At the start, before closing a cavity, before skin closure, at the end, and whenever scrub or circulating staff change."],
      ["Name three nerves injured by poor positioning and how.", "Brachial plexus (arm abducted > 90°), ulnar (pressure at the elbow), common peroneal (lithotomy/pressure at the fibular head)."],
    ] },
  ],
};

export const GSM402_LESSON = {
  id: "periop-gsm402-sterilisation-infection",
  title: "GSM 402: Sterilisation and infection control in theatre",
  summary: "Cleaning, disinfection and sterilisation; the Spaulding classification; autoclave settings and other methods; chemical, Bowie-Dick and biological indicators; wound classes; surgical site infection prevention and antibiotic prophylaxis.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Every surgical wound is a door for infection. Theatre nurses keep it shut by **clean instruments, clean skin and clean practice**." },
    { type: "key", items: [["Autoclave", "121 °C 15 min / 134 °C 3 min"], ["Dry heat", "160 °C for 2 h"], ["Biological indicator", "Geobacillus spores"], ["Antibiotic prophylaxis", "within 60 min before incision"]] },

    { type: "h", text: "1 · Levels of decontamination" },
    { type: "list", items: [
      "**Cleaning** removes dirt and organic matter — always the first step; nothing is sterilised properly if it is still dirty.",
      "**Disinfection** kills most organisms but not all spores.",
      "**Sterilisation** kills all organisms, including spores.",
    ] },
    { type: "table", head: ["Spaulding class", "Item contacts", "Needs", "Example"], rows: [
      ["Critical", "Sterile tissue or blood", "Sterilisation", "Surgical instruments, implants"],
      ["Semi-critical", "Mucous membranes", "High-level disinfection (or sterilisation)", "Laryngoscope blades, endoscopes"],
      ["Non-critical", "Intact skin", "Cleaning / low-level disinfection", "BP cuffs, bed rails"],
    ] },

    { type: "h", text: "2 · Sterilisation methods" },
    { type: "table", head: ["Method", "Conditions / use", "Notes"], rows: [
      ["Steam autoclave (moist heat)", "121 °C for 15 min or 134 °C for 3 min under pressure", "First choice for heat-stable items"],
      ["Dry heat (hot-air oven)", "160 °C for 2 h", "Glassware, powders, oils"],
      ["Ethylene oxide gas", "Low temperature", "Heat-sensitive items; toxic — needs aeration"],
      ["Hydrogen peroxide plasma", "Low temperature, fast", "Heat- and moisture-sensitive items"],
      ["Glutaraldehyde 2%", "High-level disinfection (sterilant with long contact)", "Irritant — ventilation and PPE"],
      ["Gamma irradiation", "Industrial", "Single-use items"],
    ] },
    { type: "list", items: [
      "**Chemical indicators** (autoclave tape) show an item went through a cycle — **not** that it is sterile.",
      "**Bowie-Dick test** daily checks air removal in pre-vacuum autoclaves.",
      "**Biological indicators** (Geobacillus stearothermophilus spores for steam) prove the cycle kills spores — the gold standard.",
      "A sterile pack is **not used** if wet, torn, dropped or past its date; record batch numbers for tracing.",
    ] },

    { type: "h", text: "3 · Wound classes and SSI prevention" },
    { type: "table", head: ["Class", "Meaning", "Example"], rows: [
      ["I Clean", "No inflammation; respiratory, GI and urinary tracts not entered", "Hernia repair, thyroidectomy"],
      ["II Clean-contaminated", "Tract entered under control", "Cholecystectomy, elective bowel surgery"],
      ["III Contaminated", "Gross spillage, fresh traumatic wound", "Spillage from bowel, open fracture"],
      ["IV Dirty / infected", "Pus or perforated viscus", "Perforated appendix, abscess"],
    ] },
    { type: "list", items: [
      "Do not shave; **clip** hair only if needed, just before surgery.",
      "**Antibiotic prophylaxis within 60 minutes before incision**; repeat in long operations or heavy blood loss.",
      "Skin prep with **chlorhexidine–alcohol**, allowed to dry.",
      "Keep the patient **warm** and blood glucose controlled.",
      "Minimise traffic and door opening; strict asepsis; sterile dressing for 48 h.",
      "Common theatre pathogens: **Staphylococcus aureus (MRSA)**, Pseudomonas, gut organisms; Clostridia (tetanus, gas gangrene) in dirty wounds.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate cleaning, disinfection and sterilisation.", "Cleaning removes dirt and organic matter; disinfection kills most organisms but not all spores; sterilisation destroys all organisms including spores."],
      ["Describe the Spaulding classification.", "Critical items (enter sterile tissue) need sterilisation; semi-critical (mucous membranes) need high-level disinfection; non-critical (intact skin) need cleaning/low-level disinfection."],
      ["State the autoclave settings and the indicators used to check it.", "121 °C for 15 min or 134 °C for 3 min; chemical indicators, daily Bowie-Dick test, biological spore indicators."],
      ["Classify surgical wounds with examples.", "Clean (hernia), clean-contaminated (cholecystectomy), contaminated (bowel spillage, open fracture), dirty (perforated appendix, abscess)."],
      ["List five measures to prevent surgical site infection.", "No shaving (clip just before), prophylactic antibiotics within 60 min before incision, chlorhexidine–alcohol skin prep, normothermia and glucose control, minimal traffic and strict asepsis."],
    ] },
  ],
};

export const PON415_LESSON = {
  id: "periop-pon415-pacu",
  title: "PON 415: Post-anaesthesia care unit (PACU) nursing",
  summary: "Receiving the patient and handover, airway first, monitoring, the common recovery problems — airway obstruction, hypoxia, hypotension, pain, PONV, hypothermia, emergence delirium, bleeding — and discharge criteria with the Aldrete score.",
  minutes: 13,
  blocks: [
    { type: "p", text: "Recovery is one of the most dangerous times after surgery: the patient is waking, reflexes are weak and bleeding may begin. **One nurse per patient** until the airway is safe." },
    { type: "key", items: [["First check", "airway"], ["Position if drowsy", "lateral"], ["Discharge", "Aldrete ≥ 9"], ["Urine", "≥ 0.5 ml/kg/h"]] },

    { type: "h", text: "1 · Receiving the patient" },
    { type: "steps", items: [
      "**Airway and breathing first:** oxygen, chin lift/jaw thrust, airway adjunct if needed, suction ready.",
      "Attach monitors: SpO₂, ECG, BP, respiratory rate; check temperature.",
      "**Handover** from the anaesthetist and scrub nurse: procedure, anaesthetic, drugs, fluids, blood loss, drains, problems, analgesia plan.",
      "Check the wound, drains and catheter; record observations every 5–15 minutes.",
    ] },

    { type: "h", text: "2 · Common problems" },
    { type: "table", head: ["Problem", "Clues", "Action"], rows: [
      ["Airway obstruction", "Snoring, see-saw breathing, falling SpO₂", "Jaw thrust, airway adjunct, lateral position, call the anaesthetist"],
      ["Laryngospasm", "Stridor or silent chest with effort", "100% O₂ with CPAP, call for help"],
      ["Hypoventilation", "Slow shallow breathing, drowsy", "Stimulate, O₂; residual opioid (naloxone) or relaxant (reversal) as prescribed"],
      ["Hypotension", "Low BP, fast pulse, cold, low urine", "Check bleeding and drains, fluids, inform"],
      ["Pain", "Restless, raised HR/BP", "Assess with a pain score, give prescribed analgesia, reassess"],
      ["Nausea and vomiting", "Retching", "Lateral position, suction, antiemetic"],
      ["Hypothermia / shivering", "Low temperature, shivering", "Warm blankets, warm-air blanket, warm fluids; O₂"],
      ["Emergence delirium", "Agitation, confusion", "Protect from injury, exclude hypoxia, pain, full bladder"],
    ] },
    { type: "warn", text: "A restless, confused patient in recovery is **hypoxic until proven otherwise** — check SpO₂ and the airway before giving sedation." },

    { type: "h", text: "3 · Discharge to the ward" },
    { type: "table", head: ["Aldrete score (0–2 each)", "Scores 2 when"], rows: [
      ["Activity", "Moves all 4 limbs"],
      ["Respiration", "Breathes deeply and coughs freely"],
      ["Circulation", "BP within 20% of pre-operative value"],
      ["Consciousness", "Fully awake"],
      ["Oxygen saturation", "SpO₂ > 92% on room air"],
    ] },
    { type: "list", items: [
      "Discharge when the score is **≥ 9**, airway reflexes are back, pain and nausea are controlled, the patient is warm and the wound and drains are satisfactory.",
      "Hand over to the ward nurse with the observation chart, prescriptions and instructions.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Outline the immediate care of a patient arriving in PACU.", "Secure the airway and give oxygen, attach monitors, receive a full handover, check wound/drains/catheter, and record observations every 5–15 minutes."],
      ["List six common complications in the recovery room.", "Airway obstruction, laryngospasm, hypoventilation, hypotension/bleeding, pain, nausea and vomiting, hypothermia, emergence delirium."],
      ["State the five items of the Aldrete score.", "Activity, respiration, circulation, consciousness and oxygen saturation."],
    ] },
  ],
};

export const PON416_LESSON = {
  id: "periop-pon416-general-surgery",
  title: "PON 416: General surgery — incisions, instruments, sutures, stomas and wounds",
  summary: "Common abdominal incisions, instrument groups, sutures and needles, theatre nursing for laparotomy, hernia, appendicectomy and cholecystectomy, stomas, drains, wound healing and wound dehiscence.",
  minutes: 16,
  blocks: [
    { type: "p", text: "General surgery is the backbone of theatre work. The scrub nurse must know **which incision, which instruments and which sutures** each operation needs." },

    { type: "h", text: "1 · Incisions" },
    { type: "table", head: ["Incision", "Used for"], rows: [
      ["Midline (laparotomy)", "Emergency laparotomy — quick, good access"],
      ["Kocher's (right subcostal)", "Open cholecystectomy, liver"],
      ["McBurney's (gridiron) / Lanz", "Appendicectomy"],
      ["Pfannenstiel (low transverse)", "Caesarean section, gynaecological surgery"],
      ["Inguinal", "Hernia repair"],
    ] },

    { type: "h", text: "2 · Instruments, sutures and needles" },
    { type: "table", head: ["Group", "Examples"], rows: [
      ["Cutting", "Scalpel (blades 10, 11, 15, 20–23), scissors (Mayo, Metzenbaum)"],
      ["Grasping / holding", "Dissecting forceps, Allis, Babcock (bowel)"],
      ["Clamping", "Artery forceps, Kocher's"],
      ["Retracting", "Langenbeck, Deaver, Morris; self-retaining (Balfour)"],
      ["Suturing", "Needle holders"],
      ["Suction", "Yankauer, Poole"],
    ] },
    { type: "list", items: [
      "**Absorbable sutures:** polyglactin (Vicryl), polydioxanone (PDS) — internal layers. **Non-absorbable:** nylon, polypropylene (Prolene), silk — skin and permanent repairs.",
      "**Monofilament** (smooth, less infection) vs **braided** (easier to tie, can harbour bacteria).",
      "**Round-bodied needles** for soft tissue and bowel; **cutting needles** for skin and tough tissue.",
    ] },

    { type: "h", text: "3 · Common operations" },
    { type: "list", items: [
      "**Laparotomy:** NG tube and urinary catheter, warm the patient, full counts, packs and large swabs counted carefully.",
      "**Hernia repair:** mesh as implant (record batch); watch for urinary retention after.",
      "**Appendicectomy:** contaminated or dirty case — antibiotics, specimen to histology.",
      "**Laparoscopic cholecystectomy:** CO₂ insufflation, camera and stack checked, convert-to-open set ready; shoulder-tip pain after.",
      "**Bowel resection and anastomosis:** separate \"dirty\" instruments after the bowel is opened; change gloves before closure.",
    ] },

    { type: "h", text: "4 · Stomas, drains and wounds" },
    { type: "table", head: ["", "Ileostomy", "Colostomy"], rows: [
      ["Usual site", "Right iliac fossa", "Left iliac fossa"],
      ["Output", "Liquid, high volume — risk of dehydration and skin damage", "Formed stool"],
    ] },
    { type: "list", items: [
      "A healthy stoma is **pink/red and moist**; **dusky or black** = poor blood supply → report at once.",
      "**Drains:** open (corrugated, Penrose) or closed suction (Redivac); record type, site and output; watch for sudden heavy blood loss.",
      "**Wound healing:** primary intention (edges closed), secondary (left open to granulate), tertiary (delayed closure).",
    ] },
    { type: "warn", text: "**Wound dehiscence** (often day 5–8; salmon-pink fluid first): lie the patient down with knees bent, cover with sterile moist dressing, nil by mouth, call the surgeon — do not push bowel back." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Name four abdominal incisions and their uses.", "Midline (laparotomy), Kocher's/right subcostal (open cholecystectomy), McBurney's/gridiron (appendicectomy), Pfannenstiel (caesarean section/gynaecology)."],
      ["Classify surgical instruments with examples.", "Cutting (scalpels, scissors), grasping (forceps, Allis, Babcock), clamping (artery forceps), retracting (Langenbeck, Deaver, Balfour), suturing (needle holders), suction (Yankauer)."],
      ["Differentiate absorbable from non-absorbable sutures.", "Absorbable (Vicryl, PDS) are broken down and used internally; non-absorbable (nylon, Prolene, silk) remain and are used for skin or permanent support."],
      ["Describe the immediate management of wound dehiscence.", "Reassure, lie flat with knees flexed, cover with sterile saline-soaked dressing, nil by mouth, monitor vital signs and inform the surgeon urgently."],
    ] },
  ],
};

export const PON417_LESSON = {
  id: "periop-pon417-ortho-maxfac-eye-ent",
  title: "PON 417 & ENT: Orthopaedic, maxillofacial, ophthalmic and ENT surgery",
  summary: "Tourniquets, image intensifier and implants, plaster and compartment syndrome, fat embolism; jaw wiring and throat packs; eye surgery and the oculocardiac reflex; tonsillectomy, nasal surgery and the shared airway.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Specialty theatres each have their own equipment and dangers. Learn the **one or two killer complications** of each." },

    { type: "h", text: "1 · Trauma and orthopaedics" },
    { type: "list", items: [
      "**Tourniquet:** check the machine and cuff, pad under the cuff, record pressure and **inflation time**; tell the surgeon at 1 hour; release as soon as possible (keep under about 2 hours).",
      "**Image intensifier (X-ray):** lead aprons and thyroid shields for staff, minimum exposure, pregnant staff informed.",
      "**Implants** (plates, screws, nails, joint replacements): strict asepsis, record batch numbers, laminar-flow theatres for joint replacements.",
      "**Bone cement:** watch for hypotension and hypoxia when inserted (bone cement implantation syndrome).",
      "**Plaster/cast care:** check circulation, sensation and movement; **5 Ps** of compartment syndrome — pain (especially on passive stretch), pallor, paraesthesia, pulselessness, paralysis.",
      "**Fat embolism** after long-bone fractures: hypoxia, confusion, petechial rash.",
    ] },

    { type: "h", text: "2 · Maxillofacial" },
    { type: "list", items: [
      "Shared airway — nasal intubation often used (not in basal skull fracture).",
      "**Throat pack:** count it in and out and document.",
      "After intermaxillary fixation (jaw wiring): **wire cutters with the patient** at all times; suction ready; antiemetic.",
    ] },

    { type: "h", text: "3 · Ophthalmic" },
    { type: "list", items: [
      "Many operations under **local anaesthesia** (peribulbar/sub-Tenon) — a calm, still patient is essential; explain everything.",
      "**Oculocardiac reflex:** traction on the eye muscles → bradycardia; stop traction, atropine.",
      "Avoid coughing, straining and vomiting after surgery (raise intraocular pressure); eye shield; correct eye marked.",
    ] },

    { type: "h", text: "4 · ENT" },
    { type: "list", items: [
      "**Tonsillectomy:** shared airway, head extended with a mouth gag; afterwards lateral (tonsillar) position, watch for **frequent swallowing** (hidden bleeding), pulse and vomiting of blood.",
      "**Nasal surgery:** nasal packs — breathe through the mouth, ice pack, watch for bleeding down the throat.",
      "**Post-tonsillectomy bleeding** is an emergency: suction, resuscitate, return to theatre.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["State the nursing responsibilities when a tourniquet is used.", "Check equipment, pad the limb, record pressure and inflation time, inform the surgeon at intervals (first at 1 hour), minimise duration, check the limb after release."],
      ["List the 5 Ps of compartment syndrome.", "Pain (especially on passive stretch), pallor, paraesthesia, pulselessness and paralysis."],
      ["What must accompany a patient with jaw wiring?", "Wire cutters (and suction) at all times."],
      ["How do you detect bleeding after tonsillectomy?", "Frequent swallowing, rising pulse, vomiting fresh or altered blood, pallor and restlessness."],
    ] },
  ],
};

export const PON421_LESSON = {
  id: "periop-pon421-obstetric-gynae-surgery",
  title: "PON 421: Obstetric and gynaecological surgery",
  summary: "Theatre nursing for caesarean section, hysterectomy, myomectomy, ectopic pregnancy, evacuation and cervical cerclage; the lithotomy position; preparing for the baby and for haemorrhage.",
  minutes: 12,
  blocks: [
    { type: "p", text: "In obstetric theatre the nurse prepares for **two patients** and for **sudden bleeding**." },

    { type: "h", text: "1 · Caesarean section" },
    { type: "steps", items: [
      "Check consent, blood group and cross-match, fasting and antacid prophylaxis; insert urinary catheter.",
      "**Left lateral tilt** on the table to prevent aortocaval compression.",
      "Prepare the **neonatal resuscitaire** (warm, suction, bag-mask, oxygen) and someone to receive the baby.",
      "Pfannenstiel incision usually; count swabs — including extra large swabs — before uterus and abdomen are closed.",
      "After delivery: oxytocin as prescribed, cord clamping, identify and label the baby, record the time of birth.",
      "Watch blood loss, uterine tone and lochia after surgery (PPH risk).",
    ] },

    { type: "h", text: "2 · Gynaecological operations" },
    { type: "table", head: ["Operation", "Key nursing points"], rows: [
      ["Abdominal / vaginal hysterectomy", "Catheter, lithotomy for vaginal route, vaginal pack (count), bleeding"],
      ["Myomectomy (fibroids)", "Heavy bleeding risk — blood ready, tourniquet/vasopressin per surgeon"],
      ["Ruptured ectopic pregnancy", "Emergency: resuscitation running, rapid laparotomy, anti-D if Rh-negative"],
      ["Evacuation / D&C", "Lithotomy, specimen to histology, bleeding"],
      ["Cervical cerclage", "Lithotomy, gentle handling; record suture for later removal"],
    ] },
    { type: "warn", text: "**Lithotomy position:** lift and lower **both legs together** to avoid hip and back injury, pad the knees (common peroneal nerve), and watch BP when the legs come down." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Outline the theatre preparation for an emergency caesarean section.", "Consent, group and cross-match, antacid, catheter, left lateral tilt, neonatal resuscitaire and receiver, instruments and swabs counted, oxytocin ready, PPH drugs and blood available."],
      ["What are the nursing precautions in the lithotomy position?", "Move both legs together, pad pressure points and the knee (peroneal nerve), avoid excessive hip flexion, watch for hypotension when legs are lowered."],
    ] },
  ],
};

export const PON423_LESSON = {
  id: "periop-pon423-specialty-surgery",
  title: "PON 423: Paediatric, urological, neuro, cardiothoracic and plastic surgery",
  summary: "Theatre nursing for children; TURP syndrome and bladder irrigation; neurosurgical positioning and air embolism; cardiothoracic surgery, bypass and chest drains; flap and skin-graft care in plastic surgery.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Each specialty has its own equipment and complications. The table below holds what examiners ask most." },
    { type: "table", head: ["Specialty", "Key points"], rows: [
      ["Paediatric surgery", "Weight-based drugs and fluids; children lose heat fast (warm theatre, cover head); parents present at induction where allowed; small swabs counted carefully"],
      ["Urology", "Lithotomy; **TURP syndrome** (irrigation fluid absorbed → low sodium, confusion, bradycardia, BP changes, seizures); continuous bladder irrigation — keep urine light pink and watch for clot retention"],
      ["Neurosurgery", "Head clamp and careful positioning; sitting position risks venous air embolism; avoid raised ICP; microscope and diathermy settings"],
      ["Cardiothoracic", "Cardiopulmonary bypass; double-lumen tube for one-lung ventilation; sternotomy or thoracotomy; chest drains to underwater seal; large blood loss possible"],
      ["Plastic / reconstructive", "Flap observations hourly (colour, temperature, capillary refill, Doppler); keep warm, well hydrated, no pressure or tight dressings on the flap; split-thickness grafts leave a painful donor site"],
    ] },
    { type: "warn", text: "A **pale, cool flap** suggests arterial failure; a **blue, swollen flap** suggests venous congestion — both need the surgeon **immediately**." },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["What is TURP syndrome and how does it present?", "Absorption of large volumes of irrigation fluid during transurethral resection, causing fluid overload and hyponatraemia: confusion, nausea, bradycardia, hypertension then hypotension, seizures."],
      ["How do you monitor a free flap after plastic surgery?", "Hourly colour, temperature, capillary refill and Doppler signal; keep warm and well filled; avoid pressure; report pallor or congestion at once."],
      ["List special considerations for children in theatre.", "Weight-based doses and fluids, prevention of heat loss, careful airway management, parental presence at induction, accurate counts of small swabs."],
    ] },
  ],
};

export const GSO410_LESSON = {
  id: "periop-gso410-occupational-health-radiation",
  title: "GSO 410: Occupational health, ergonomics and radiation safety in theatre",
  summary: "Sharps and needlestick injuries, hepatitis B and PEP, latex allergy, anaesthetic gases and surgical smoke, chemicals, manual handling and standing, stress and fatigue, and radiation safety with lead, distance and dosimeters.",
  minutes: 12,
  blocks: [
    { type: "p", text: "Theatre staff face their own risks every day. A safe nurse protects **the patient and themself**." },
    { type: "key", items: [["HIV PEP", "as soon as possible, within 72 h"], ["Radiation", "time · distance · shielding"], ["Lead apron", "0.25–0.5 mm Pb"], ["Lifting", "use aids and enough staff"]] },
    { type: "list", items: [
      "**Sharps injury:** let it bleed, wash with soap and water, report at once, risk-assess the source, **PEP as soon as possible** (HIV within 72 h, ideally within hours); never re-sheath needles; use a neutral zone to pass sharps.",
      "**Hepatitis B vaccination** for all theatre staff; check antibody response.",
      "**Latex allergy:** from skin rash to anaphylaxis; latex-free gloves and equipment for allergic staff and patients.",
      "**Anaesthetic gases:** scavenging systems, well-ventilated theatres.",
      "**Surgical smoke** from diathermy and lasers: smoke evacuators, good masks.",
      "**Chemicals** (glutaraldehyde, formalin, cleaning agents): ventilation, gloves, eye protection, safe storage.",
      "**Ergonomics:** correct table height, anti-fatigue mats, breaks; **manual handling** with slide sheets, hoists and enough staff.",
      "**Stress and fatigue:** long cases and night calls — rest breaks, rota planning, support.",
    ] },
    { type: "h", text: "Radiation safety" },
    { type: "list", items: [
      "**ALARA:** keep exposure as low as reasonably achievable — **less time, more distance, shielding**.",
      "Doubling the distance from the source cuts the dose to a quarter (inverse square law).",
      "Wear a **lead apron and thyroid shield**; wear your **dosimeter badge** to measure your dose.",
      "Pregnant staff should declare their pregnancy and avoid unnecessary exposure.",
    ] },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Describe the first aid and reporting after a needlestick injury.", "Encourage bleeding, wash with soap and water, report immediately, assess the source, and start post-exposure prophylaxis as soon as possible (HIV within 72 hours)."],
      ["State the three principles of radiation protection.", "Minimise time, maximise distance (inverse square law), and use shielding (lead apron, thyroid shield)."],
      ["List four occupational hazards in the operating theatre.", "Sharps injuries and blood-borne infection, anaesthetic gas exposure, surgical smoke, latex allergy, chemicals, radiation, manual-handling injuries, stress and fatigue."],
    ] },
  ],
};

export const PERIOP_COURSE_LESSONS = [PON413_LESSON, GSM402_LESSON, PON415_LESSON, PON416_LESSON, PON417_LESSON, PON421_LESSON, PON423_LESSON, GSO410_LESSON];
