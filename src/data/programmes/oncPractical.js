// OSCE stations, viva equipment, oral questions and quick-reference topics for
// the Oncology Nursing site (programme "onc"). Loaded only by that site.

function station(practiceCategory, meta, sections) {
  let n = 0, total = 0;
  const out = sections.map(([label, rows]) => ({
    label,
    steps: rows.map(([marks, activity, explanation]) => { n += 1; total += marks; return { no: n, marks, activity, explanation }; }),
  }));
  return { source: "Practical checklist (standard oncology nursing practice)", practiceCategory, diagramIds: [], ...meta, totalMarks: total, sections: out };
}

const OPEN = ["Introduction and preparation", [
  [1, "Greet the patient, introduce yourself and confirm identity (name, date of birth, hospital number, ID band)", "Correct identification prevents errors and builds trust."],
  [1, "Explain the procedure and obtain consent", "Patients have the right to understand and agree."],
  [1, "Perform hand hygiene and provide privacy", "Hand hygiene prevents infection — vital in immunosuppressed patients; privacy maintains dignity."],
  [1, "Gather and check equipment", "Prepared equipment saves time and prevents leaving the patient."],
]];
const CLOSE = ["Completion", [
  [1, "Leave the patient comfortable and safe with the call bell in reach", "Comfort and safety are part of every procedure."],
  [1, "Dispose of waste correctly (cytotoxic waste in labelled bins) and perform hand hygiene", "Prevents exposure, injury and infection."],
  [1, "Document the procedure and findings and report abnormalities", "Records are legal evidence and allow continuity of care."],
]];

const SCR = "Oncology · Prevention, Screening & Diagnosis", CHEMO = "Oncology · Chemotherapy & Safe Handling",
  SIDE = "Oncology · Side Effects & Symptom Management", EMERG = "Oncology · Oncologic Emergencies", PALL = "Oncology · Palliative & End-of-Life Care",
  VAN = "Oncology · Vascular Access & Nutrition", GI = "Oncology · Common Cancers", HAEM = "Oncology · Haematological Cancers & Transplant", PSY = "Oncology · Psychosocial Care, Ethics & Research", RAD = "Oncology · Radiotherapy, Surgery & Other Treatments";

export const ONC_OSCE = [
  station(CHEMO, { slug: "onc-iv-chemo", title: "Safe administration of IV chemotherapy (peripheral vesicant)", category: "Chemotherapy",
    scenario: "Mrs A, 48, is due for cycle 2 of doxorubicin and cyclophosphamide for breast cancer. The pharmacy has delivered her chemotherapy. Give the doxorubicin through a peripheral cannula." }, [
    OPEN,
    ["Pre-treatment checks", [
      [2, "Check today's FBC (neutrophils and platelets), kidney and liver function against the protocol limits; check consent is signed", "Low counts mean delay; consent must be informed and current."],
      [1, "Check height, weight and BSA, and that the dose matches the prescription and protocol", "Dose errors with cytotoxics can be fatal."],
      [1, "Ask about side effects of the last cycle, allergies and possible pregnancy", "Previous toxicity may need dose change."],
      [1, "Confirm pre-medication (antiemetics) has been given as prescribed", "Prevents acute nausea and vomiting."],
    ]],
    ["Two-person drug check", [
      [2, "With a second qualified nurse independently check patient ID, drug, dose, volume, route, rate, expiry and integrity of the bag/syringe", "Independent double-checking catches errors."],
    ]],
    ["Administration", [
      [1, "Put on PPE: chemotherapy gloves, long-sleeved impermeable gown and eye protection", "Protects from absorption and splashes."],
      [2, "Use a newly sited cannula in a large forearm vein (avoid hand, wrist and antecubital fossa); confirm good blood return and a free-flowing saline infusion", "Reduces the risk and damage of extravasation."],
      [2, "Give the vesicant first by slow push into the side arm of a fast-running saline infusion, checking blood return every 2–5 ml", "Early detection of extravasation."],
      [1, "Ask the patient to report any pain, burning or stinging and watch the site throughout", "Patients are often the first to notice extravasation."],
      [1, "Flush the line with saline between drugs and at the end", "Clears the drug from the line and vein."],
    ]],
    ["After", [
      [1, "Remove the cannula, apply pressure and dispose of all equipment in cytotoxic waste", "Prevents exposure of others."],
      [1, "Teach: report fever ≥ 38 °C at once, nadir at 7–14 days, red urine for 1–2 days, mouth care, body fluid precautions for 48 hours", "Early action on febrile neutropenia saves lives."],
    ]],
    CLOSE,
  ]),
  station(CHEMO, { slug: "onc-extravasation", title: "Management of extravasation of a vesicant", category: "Chemotherapy",
    scenario: "During a vincristine push, Mr B complains of burning at the cannula site, which is swollen and pale. Manage the extravasation." }, [
    ["Immediate actions", [
      [2, "Stop the injection/infusion immediately", "Limits the amount of drug in the tissues."],
      [1, "Leave the cannula in place and disconnect the line", "Allows aspiration of the drug."],
      [2, "Aspirate as much drug and blood as possible from the cannula, then remove it", "Removes drug from the tissues."],
      [1, "Do not flush the cannula and do not apply pressure to the site", "Flushing and pressure spread the drug."],
    ]],
    ["Specific treatment", [
      [1, "Inform the doctor and get the extravasation kit", "Prompt treatment reduces necrosis."],
      [2, "Apply the drug-specific measure: for vinca alkaloids (vincristine) a WARM compress and hyaluronidase as prescribed; for anthracyclines a COLD compress (and dexrazoxane)", "Warmth disperses vincas; cold localises anthracyclines."],
      [1, "Elevate the limb and give analgesia", "Reduces swelling and pain."],
      [1, "Mark the edge of the area with a pen and photograph it", "Shows if damage is spreading."],
    ]],
    ["Follow-up", [
      [1, "Explain to the patient what happened and what to watch for (blistering, colour change, increasing pain)", "Honesty and early recognition of necrosis."],
      [1, "Arrange review at 24 hours and 1 week; refer to plastic surgery if necrosis develops", "Severe cases may need debridement."],
      [1, "Complete the extravasation record and incident report; resite the cannula in the other arm to complete treatment", "Documentation and learning."],
    ]],
  ]),
  station(CHEMO, { slug: "onc-cytotoxic-spill", title: "Managing a cytotoxic spill", category: "Chemotherapy",
    scenario: "A bag of cyclophosphamide has burst on the floor of the day unit. Manage the spill." }, [
    ["Make safe", [
      [1, "Warn others and cordon off the area; keep patients and visitors away", "Prevents spread and exposure."],
      [1, "Collect the cytotoxic spill kit", "Contains everything needed."],
      [2, "Put on PPE from the kit: two pairs of chemotherapy gloves, impermeable gown, goggles/face shield, respirator mask and shoe covers", "Protects skin, eyes and lungs."],
    ]],
    ["Contain and clean", [
      [2, "Cover liquid with absorbent pads and wipe from the OUTSIDE towards the centre", "Avoids spreading the drug."],
      [1, "Pick up broken glass with the scoop, never with hands, into a sharps container", "Prevents cuts and contamination."],
      [1, "Clean the area with detergent and water at least three times, then rinse", "Removes remaining drug."],
    ]],
    ["Disposal and reporting", [
      [1, "Place all waste and PPE in the labelled cytotoxic waste bag/bin; remove PPE carefully, gloves last", "Safe disposal by high-temperature incineration."],
      [1, "Wash hands with soap and water", "Removes contamination."],
      [1, "If skin contact: wash with soap and water for 15 minutes; eye contact: irrigate for 15 minutes and seek review", "First aid after exposure."],
      [1, "Report the incident, record staff exposed and restock the spill kit", "Learning and readiness for next time."],
    ]],
  ]),
  station(EMERG, { slug: "onc-febrile-neutropenia", title: "Initial management of febrile neutropenia", category: "Emergencies",
    scenario: "Mr C, 10 days after chemotherapy for lymphoma, phones the ward with a temperature of 38.4 °C and shivering. He arrives on the unit. Carry out initial assessment and management." }, [
    OPEN,
    ["Assessment", [
      [2, "Recognise possible neutropenic sepsis and treat as an emergency; inform the doctor at once", "Mortality rises with every hour of delay."],
      [1, "Full set of observations with an early warning score (temperature, pulse, BP, RR, SpO₂, consciousness)", "Detects sepsis and shock."],
      [1, "Assess possible sources: chest, urine, mouth, skin, perianal area, central line site — no rectal examination", "Signs of infection may be minimal without neutrophils."],
    ]],
    ["Within one hour", [
      [2, "Take blood cultures (peripheral and from each lumen of any central line), FBC, U&E, LFTs, CRP and lactate", "Identify the organism and organ damage."],
      [2, "Give IV broad-spectrum antibiotics as prescribed within 1 hour of arrival (e.g. piperacillin–tazobactam)", "Door-to-needle within 1 hour saves lives."],
      [1, "Give IV fluids if hypotensive or lactate raised; oxygen if SpO₂ low", "Restores perfusion."],
      [1, "Start a fluid balance chart; hourly urine output if unwell", "Monitors kidney perfusion."],
    ]],
    ["Ongoing care", [
      [1, "Nurse in a single room with strict hand hygiene (protective isolation)", "Reduces further infection."],
      [1, "Repeat observations at least hourly; escalate any deterioration", "Early detection of septic shock."],
    ]],
    CLOSE,
  ]),
  station(PALL, { slug: "onc-syringe-driver", title: "Setting up a syringe driver in palliative care", category: "Palliative care",
    scenario: "Mrs D has advanced ovarian cancer and can no longer swallow. Morphine and midazolam have been prescribed over 24 hours by subcutaneous syringe driver. Set it up." }, [
    OPEN,
    ["Checks", [
      [2, "Check the prescription with a second nurse: drugs, doses, diluent, total volume, duration (24 h), compatibility and controlled drug requirements", "Errors with opioids are dangerous."],
      [1, "Check the pump is serviced, the battery is charged and a lock box is available", "Reliable delivery."],
    ]],
    ["Preparation", [
      [1, "Draw up the drugs into a luer-lock syringe, dilute to the required volume, and label with patient name, drugs, doses, diluent, date and time", "Clear labelling prevents errors."],
      [1, "Record controlled drugs in the register with the witness", "Legal requirement."],
      [1, "Prime the line and record the volume used", "Ensures the infusion starts without delay."],
    ]],
    ["Siting and starting", [
      [2, "Choose a site: upper chest, upper arm, abdomen or scapula (if confused); avoid oedema, bony areas, radiotherapy fields and broken skin", "Good absorption and comfort."],
      [1, "Insert a subcutaneous cannula aseptically and cover with a transparent dressing", "Allows the site to be seen."],
      [1, "Fit the syringe, set/confirm the rate, start the pump and lock it", "Correct delivery over 24 hours."],
    ]],
    ["Monitoring", [
      [2, "Check the site, pump function, volume remaining and the patient's symptoms at least 4-hourly; record on the chart", "Detects site reactions, pump failure and uncontrolled symptoms."],
      [1, "Explain to the patient and family what the driver does and that breakthrough doses can still be given", "Reduces fear; comfort remains the aim."],
    ]],
    CLOSE,
  ]),
  station(PALL, { slug: "onc-pain-morphine", title: "Pain assessment and giving oral morphine", category: "Palliative care",
    scenario: "Mr E has bone metastases from prostate cancer and rates his pain 7/10. Oral morphine solution 5 mg 4-hourly has been prescribed. Assess his pain and give the dose." }, [
    OPEN,
    ["Assess pain", [
      [2, "Use a pain scale (0–10) and ask about site, character, onset, timing, radiation, aggravating and relieving factors", "Guides treatment; believe the patient."],
      [1, "Ask about the effect of pain on sleep, mood and movement", "Total pain includes emotional and social effects."],
      [1, "Check previous analgesia, effect and side effects (constipation, drowsiness, nausea)", "Guides titration."],
    ]],
    ["Give the controlled drug", [
      [2, "With a second nurse, check the prescription, the controlled drug stock and the register; measure the dose with an oral syringe", "Legal and safety requirements for opioids."],
      [1, "Confirm the patient's identity and allergies; give the dose and watch it taken", "Safe administration."],
      [1, "Record the dose in the drug chart and controlled drug register, both signing", "Legal record."],
    ]],
    ["After", [
      [1, "Reassess pain after about 30–60 minutes and record", "Shows whether the dose is enough."],
      [1, "Check a regular laxative is prescribed and give advice on fluids and fibre", "Opioid constipation does not wear off."],
      [1, "Watch for toxicity: drowsiness, pinpoint pupils, jerking, slow breathing — naloxone available", "Early detection of opioid toxicity."],
      [1, "Reassure about fears of addiction", "Fear is a barrier to good pain control."],
    ]],
    CLOSE,
  ]),
  station(CHEMO, { slug: "onc-port-access", title: "Accessing and flushing an implanted port", category: "Vascular access",
    scenario: "Miss F has an implanted port in her right upper chest. Access it for blood sampling and chemotherapy and flush it." }, [
    OPEN,
    ["Assessment", [
      [1, "Inspect and palpate the port site for redness, swelling, tenderness or discharge; locate the septum", "Signs of infection or a flipped port."],
      [1, "Apply local anaesthetic cream earlier if the patient wishes", "Reduces pain."],
    ]],
    ["Access (aseptic non-touch technique)", [
      [1, "Clean hands, put on sterile gloves and clean the skin with 2% chlorhexidine in 70% alcohol; allow to dry", "Prevents line infection."],
      [1, "Prime a non-coring (Huber) needle and extension set with saline", "Removes air; non-coring needles protect the septum."],
      [2, "Stabilise the port between thumb and finger and insert the needle at 90° until it touches the back plate", "Correct placement in the reservoir."],
      [1, "Aspirate to confirm blood return; discard the first sample as policy, then take bloods", "Confirms position; first sample may be diluted."],
    ]],
    ["Flushing and securing", [
      [2, "Flush with 10–20 ml 0.9% saline using a 10 ml or larger syringe with a push–pause (pulsatile) technique", "Small syringes create high pressure; turbulence clears the line."],
      [1, "Cover with a sterile transparent dressing; change needle at least every 7 days if left in", "Reduces infection."],
      [1, "When de-accessing, flush and lock as per policy (saline or heparin) with positive pressure, then remove the needle", "Prevents blockage."],
    ]],
    CLOSE,
  ]),
  station(SIDE, { slug: "onc-mouth-care", title: "Oral assessment and mouth care for mucositis", category: "Side effects",
    scenario: "Mr G, day 8 after 5-FU chemotherapy, has a sore mouth and difficulty eating. Assess his mouth and give mouth care." }, [
    OPEN,
    ["Assessment", [
      [2, "Use a light and tongue depressor to inspect lips, tongue, gums, cheeks and palate; grade mucositis (WHO 0–4)", "Grading guides care and dose changes."],
      [1, "Look for white plaques (thrush) or vesicles (herpes)", "Infections need specific treatment."],
      [1, "Ask about pain, swallowing, intake and weight", "Severe mucositis may need IV fluids or feeding."],
    ]],
    ["Mouth care", [
      [1, "Remove and clean dentures; leave out if gums are sore", "Dentures harbour organisms and rub ulcers."],
      [1, "Clean teeth gently with a soft toothbrush or foam stick", "Removes plaque without trauma."],
      [1, "Rinse with saline (or sodium bicarbonate) mouthwash; avoid alcohol-based mouthwash", "Soothes and cleans; alcohol stings and dries."],
      [1, "Apply lip moisturiser", "Prevents cracking."],
    ]],
    ["Treatment and advice", [
      [1, "Give analgesia (including before meals) and antifungal/antiviral as prescribed", "Allows eating and treats infection."],
      [1, "Advise soft, moist, bland, cool foods and plenty of fluids; avoid spicy, acidic and hot foods", "Reduces pain and maintains nutrition."],
      [1, "Teach to repeat mouth care after meals and at bedtime, and to report bleeding, fever or inability to drink", "Self-care and early escalation."],
    ]],
    CLOSE,
  ]),
  station(SCR, { slug: "onc-breast-exam-teaching", title: "Teaching breast self-examination", category: "Screening and education",
    scenario: "A 35-year-old woman at the clinic asks how to examine her breasts. Teach breast self-examination using a model." }, [
    OPEN,
    ["When and why", [
      [1, "Explain breast awareness: most lumps are not cancer, but early detection improves survival", "Reduces fear; motivates."],
      [1, "Best time: about a week after the period starts; same date each month after menopause", "Breasts are least tender and lumpy then."],
    ]],
    ["Look", [
      [2, "Stand before a mirror with arms by the sides, then raised, then hands pressed on hips: look for change in size, shape, skin dimpling, peau d'orange, nipple inversion or rash", "Visual changes can be the first sign."],
    ]],
    ["Feel", [
      [2, "Lying down with a pillow under the shoulder and arm behind the head, use the flat pads of three middle fingers in small circles with light, medium and firm pressure", "Detects lumps at different depths."],
      [1, "Cover the whole breast in a systematic pattern (vertical strips or circles) up to the collarbone and into the armpit", "Nothing is missed; the axillary tail is a common site."],
      [1, "Gently squeeze the nipple to check for discharge", "Bloody discharge needs review."],
    ]],
    ["Action", [
      [1, "Report any lump, skin change, nipple change or discharge to a health worker promptly", "Early referral."],
      [1, "Ask her to demonstrate on the model and answer her questions", "Confirms understanding."],
    ]],
    CLOSE,
  ]),
  station(SCR, { slug: "onc-cervical-screening-talk", title: "Health talk on cervical cancer prevention and screening", category: "Screening and education",
    scenario: "Give a health talk to women at a community clinic on cervical cancer prevention, HPV vaccination and screening." }, [
    ["Introduction", [
      [0.5, "Greet the group, introduce yourself and the topic", "Builds rapport."],
      [0.5, "Ask what they already know about cervical cancer", "Starts from their knowledge."],
    ]],
    ["Content", [
      [1, "Cervical cancer is the second commonest cancer in Nigerian women and is largely preventable", "Shows why it matters."],
      [1, "Cause: persistent infection with high-risk HPV, passed through sexual contact", "Explains prevention."],
      [1, "Risk factors: early sexual activity, many partners, HIV, smoking, many births", "Helps personal risk assessment."],
      [1, "Warning signs: bleeding after sex, between periods or after menopause, offensive discharge", "Prompt care-seeking."],
      [1, "Prevention: HPV vaccine for girls aged 9–14, condoms, not smoking", "Primary prevention."],
      [1, "Screening from age 30 (25 if living with HIV) with VIA or HPV test; treatment of abnormal areas can be done the same day", "Secondary prevention; screen-and-treat."],
    ]],
    ["Conclusion", [
      [0.5, "Use simple language and pictures; allow questions", "Two-way communication."],
      [0.5, "Ask questions to check understanding, summarise and tell them where and when screening is available", "Confirms learning and leads to action."],
    ]],
  ]),
  station(VAN, { slug: "onc-picc-care", title: "PICC dressing change and flush", category: "Vascular access",
    scenario: "Mr H has a PICC in his left arm for chemotherapy. The dressing is due to be changed. Change the dressing and flush the line." }, [
    OPEN,
    ["Assessment", [
      [1, "Inspect the site for redness, swelling, pus, leakage or tenderness; ask about pain, fever or arm swelling", "Detects infection and thrombosis."],
      [1, "Measure the external catheter length and the upper arm circumference and compare with insertion records", "A change suggests migration or thrombosis."],
    ]],
    ["Dressing change (ANTT)", [
      [1, "Remove the old dressing towards the insertion site, holding the catheter to prevent pulling it out", "Prevents dislodgement."],
      [1, "Decontaminate hands and put on sterile gloves", "Asepsis."],
      [2, "Clean the site and catheter with 2% chlorhexidine in 70% alcohol using friction for 30 seconds and allow to dry completely", "Reduces skin organisms; drying lets it work and prevents skin damage."],
      [1, "Secure with a securement device and apply a sterile transparent dressing; date it", "Prevents movement; site remains visible."],
    ]],
    ["Flushing", [
      [1, "Scrub the needle-free connector for 15–30 seconds and let it dry; change the connector weekly", "\"Scrub the hub\" prevents bloodstream infection."],
      [2, "Check blood return, then flush with 10 ml 0.9% saline in a 10 ml syringe using push–pause; clamp with positive pressure", "Confirms patency; turbulence clears the lumen; prevents backflow."],
    ]],
    ["Teaching", [
      [1, "Keep the dressing dry; no BP or tight clothing on that arm; avoid heavy lifting and swimming", "Protects the line."],
      [1, "Report fever, rigors, arm swelling, pain, leaking or a damaged catheter immediately", "Early treatment of complications."],
    ]],
    CLOSE,
  ]),
  station(GI, { slug: "onc-stoma-change", title: "Changing a stoma appliance", category: "Stoma care",
    scenario: "Mrs I had an anterior resection with a colostomy 5 days ago for rectal cancer. Change her stoma bag and begin teaching her." }, [
    OPEN,
    ["Removal and inspection", [
      [1, "Put on gloves and apron; empty the bag if drainable", "Reduces mess and spillage."],
      [1, "Remove the bag gently from top to bottom, supporting the skin (adhesive remover if needed)", "Prevents skin stripping."],
      [2, "Inspect the stoma (pink/red, moist, slightly raised) and surrounding skin; note output", "Dusky or black stoma, retraction or skin damage must be reported."],
    ]],
    ["Cleaning and fitting", [
      [1, "Clean the stoma and skin with warm water and gauze, from outside inwards; dry thoroughly — no soap or antiseptic", "Soap and antiseptics irritate the skin and stop adhesion."],
      [2, "Measure the stoma with a guide and cut the new flange 2–3 mm larger", "Stomas shrink for 6–8 weeks; correct fit protects skin."],
      [1, "Apply the bag from the bottom upwards, smoothing the flange; hold your hand over it for 30 seconds", "Warmth improves adhesion."],
    ]],
    ["Teaching and support", [
      [1, "Involve her: let her look at, touch and gradually do the change herself", "Promotes acceptance and independence."],
      [1, "Teach emptying (when one-third full), disposal, diet, fluids and signs of problems", "Self-care at home."],
      [1, "Discuss body image, intimacy and returning to normal activities; refer to stoma nurse and support group", "Psychological adjustment."],
    ]],
    CLOSE,
  ]),
  station(HAEM, { slug: "onc-blood-transfusion", title: "Blood transfusion for an oncology patient", category: "Haematology",
    scenario: "Mrs J, receiving chemotherapy for leukaemia, has Hb 6.8 g/dl. One unit of irradiated red cells has been prescribed. Administer the transfusion." }, [
    OPEN,
    ["Before", [
      [1, "Check the prescription, indication, special requirements (irradiated) and consent", "Wrong blood and missed special requirements are serious errors."],
      [2, "Record baseline temperature, pulse, BP, RR and SpO₂ within 60 minutes before starting", "Baseline to detect reactions."],
      [1, "Ensure patent IV access and collect the unit only when ready (start within 30 minutes of removal from the fridge)", "Keeps the blood safe."],
    ]],
    ["Bedside check", [
      [2, "At the bedside, with a second checker, ask the patient to state full name and date of birth and match ID band, prescription, compatibility label and unit number, blood group, expiry and bag integrity", "The bedside check is the last chance to prevent ABO-incompatible transfusion."],
    ]],
    ["Administration and monitoring", [
      [1, "Use a blood administration set with filter; prime with the blood (or saline)", "Filters clots and debris."],
      [2, "Observe closely and record observations at 15 minutes after starting and at the end (and as policy)", "Most severe reactions occur early."],
      [1, "Complete the unit within 4 hours", "Reduces bacterial growth."],
      [1, "If fever, rigors, rash, breathlessness, back pain or hypotension occur: STOP, keep the line open with saline, call the doctor, recheck identity and return the bag", "Prompt action in transfusion reactions."],
    ]],
    ["After", [
      [1, "Record the unit number, times, volume and observations; retain the traceability label", "Legal traceability."],
    ]],
    CLOSE,
  ]),
  station(PSY, { slug: "onc-breaking-bad-news", title: "Communication: breaking bad news (SPIKES)", category: "Communication",
    scenario: "Mr K, 52, had a biopsy of a neck lump. The doctor has confirmed lymphoma and asked you to be present and support him. Demonstrate how the news is broken and how you respond." }, [
    ["Setting", [
      [1, "Arrange a private, quiet room; sit down; switch off phones; invite a relative if he wishes; have tissues", "Privacy and time show respect."],
    ]],
    ["Perception and invitation", [
      [1, "Ask what he understands about why the test was done", "Starts from his knowledge."],
      [1, "Ask how much he would like to know about the results", "Respects his wishes."],
    ]],
    ["Knowledge", [
      [1, "Give a warning shot ('I'm afraid the results are more serious than we hoped')", "Prepares him."],
      [2, "Explain the diagnosis in plain words, in small chunks, avoiding jargon, and pause", "Allows understanding."],
      [1, "Check understanding (teach-back)", "Confirms the message was received."],
    ]],
    ["Emotions", [
      [2, "Allow silence and tears; acknowledge emotions ('I can see this is a shock'); avoid false reassurance", "Empathy builds trust."],
    ]],
    ["Strategy and summary", [
      [1, "Explain the next steps (staging tests, treatment options, that lymphoma is often treatable)", "Gives realistic hope and a plan."],
      [1, "Summarise, ask for questions, give written information and a contact number", "Supports him after he leaves."],
      [1, "Document what was said and who was present; inform the team", "Continuity of communication."],
    ]],
  ]),
  station(HAEM, { slug: "onc-monoclonal-infusion", title: "First infusion of a monoclonal antibody (rituximab) and infusion reaction", category: "Chemotherapy",
    scenario: "Mr L with non-Hodgkin lymphoma is due his first rituximab infusion. Prepare, give it and show what you would do if he develops rigors and wheeze." }, [
    OPEN,
    ["Preparation", [
      [1, "Check consent, prescription, protocol, weight/BSA and hepatitis B status", "Rituximab can reactivate hepatitis B."],
      [2, "Give premedication 30–60 minutes before as prescribed: paracetamol, antihistamine and steroid", "Reduces infusion reactions, which are commonest with the first dose."],
      [1, "Record baseline temperature, pulse, BP, RR and SpO₂; ensure emergency drugs and oxygen are ready", "Baseline and readiness for anaphylaxis."],
    ]],
    ["Administration", [
      [1, "Two-nurse check of patient, drug, dose and rate", "Prevents errors."],
      [2, "Start slowly (e.g. 50 mg/h) and increase in steps every 30 minutes as per protocol if no reaction", "Gradual escalation reduces reaction severity."],
      [1, "Record observations before each rate increase and stay close to the patient", "Reactions often occur in the first 1–2 hours."],
    ]],
    ["Managing a reaction", [
      [2, "At fever, rigors, flushing, wheeze or hypotension: STOP the infusion, keep the line open with saline, call for help", "Removes the trigger and maintains IV access."],
      [2, "Assess ABC; give oxygen, and adrenaline 0.5 mg IM for anaphylaxis, plus antihistamine, steroid and fluids as prescribed", "Treats the reaction."],
      [1, "Once fully recovered, restart at half the previous rate if the doctor agrees; document and report", "Many patients complete treatment safely."],
    ]],
    CLOSE,
  ]),
  station(CHEMO, { slug: "onc-discharge-teaching", title: "Discharge teaching after chemotherapy (including oral chemotherapy)", category: "Patient education",
    scenario: "Mrs M is going home after her first cycle of chemotherapy with capecitabine tablets. Give her discharge teaching." }, [
    OPEN,
    ["Medicines", [
      [2, "Explain how and when to take capecitabine (with food, twice daily, 12 hours apart), what to do with missed doses (do not double) and storage away from children", "Correct use is vital for oral chemotherapy."],
      [1, "Handle tablets with clean hands or gloves; do not crush; return unused tablets to pharmacy", "Protects carers."],
      [1, "Take antiemetics regularly as prescribed", "Prevents nausea rather than chasing it."],
    ]],
    ["When to call immediately", [
      [2, "Temperature 38 °C or above, shivering or feeling unwell — call the 24-hour line and come in", "Neutropenic sepsis is an emergency."],
      [1, "Diarrhoea 4 or more times a day, mouth ulcers stopping eating, painful red palms/soles, bleeding, chest pain or breathlessness", "Early dose interruption prevents severe toxicity."],
    ]],
    ["Self-care", [
      [1, "Hand hygiene, food safety, avoid sick contacts, mouth care with soft brush and saline", "Reduces infection."],
      [1, "Use condoms and contraception; body fluid precautions for 48 hours", "Protects partner and prevents pregnancy."],
      [1, "Rest balanced with light activity; good fluids and nutrition", "Reduces fatigue and dehydration."],
    ]],
    ["Check understanding", [
      [1, "Give written information and the emergency phone number; ask her to repeat key points (teach-back)", "Confirms understanding."],
    ]],
    CLOSE,
  ]),
  station(PALL, { slug: "onc-paracentesis", title: "Assisting with abdominal paracentesis for malignant ascites", category: "Procedures",
    scenario: "Mrs N with ovarian cancer has tense ascites causing breathlessness. The doctor will perform paracentesis. Prepare and care for her." }, [
    OPEN,
    ["Before", [
      [1, "Ask her to empty her bladder", "Reduces the risk of bladder puncture."],
      [1, "Check clotting and platelets as requested; measure weight and abdominal girth; record baseline vital signs", "Safety and a baseline for comparison."],
      [1, "Position semi-recumbent or slightly to the side; prepare sterile trolley, local anaesthetic and drainage bag", "Comfort and readiness."],
    ]],
    ["During", [
      [1, "Assist with aseptic technique and support the patient", "Prevents infection; reduces anxiety."],
      [2, "Monitor pulse, BP and how she feels; drain at the rate and maximum volume prescribed", "Large rapid drainage can cause hypotension."],
    ]],
    ["After", [
      [1, "Secure the drain/dressing; observe for leakage, bleeding, pain or fever", "Detects complications."],
      [1, "Record volume and colour of fluid; send samples if requested", "Documentation and diagnosis."],
      [1, "Repeat weight and girth; assess breathing and comfort", "Evaluates benefit."],
    ]],
    CLOSE,
  ]),
  station(HAEM, { slug: "onc-bone-marrow-assist", title: "Assisting with bone marrow aspiration and trephine", category: "Procedures",
    scenario: "Mr O, suspected leukaemia, is having a bone marrow aspirate and trephine. Prepare him and assist the doctor." }, [
    OPEN,
    ["Before", [
      [1, "Explain the procedure, that pressure and brief sharp pain may be felt; check consent", "Reduces anxiety."],
      [1, "Check platelets and clotting; offer analgesia or sedation as prescribed", "Reduces bleeding and pain."],
      [1, "Position on the side with knees drawn up (posterior iliac crest)", "Gives access to the site."],
    ]],
    ["During", [
      [1, "Assist with aseptic preparation and local anaesthetic; hand equipment", "Infection prevention."],
      [1, "Support and talk to the patient; tell him before each step", "Comfort and cooperation."],
      [1, "Label slides and specimen pots correctly at the bedside and send promptly", "Specimen errors delay diagnosis."],
    ]],
    ["After", [
      [2, "Apply firm pressure for 5–10 minutes (longer if platelets low), then a pressure dressing; lie on the back for 30–60 minutes", "Prevents bleeding and haematoma."],
      [1, "Observe the site and vital signs; advise to keep dry for 24 hours and report bleeding, fever or increasing pain", "Detects complications."],
    ]],
    CLOSE,
  ]),
  station(RAD, { slug: "onc-brachytherapy-care", title: "Care of a patient with a sealed radioactive source (brachytherapy)", category: "Radiotherapy",
    scenario: "Mrs P has intracavitary brachytherapy applicators in place for cervical cancer. Plan and give her nursing care safely." }, [
    ["Preparation", [
      [1, "Check the room has a radiation warning sign, lead shield, long-handled forceps and lead container", "Readiness for safe care and source dislodgement."],
      [1, "Wear your dosimeter badge; confirm you are not pregnant", "Monitors exposure; protects a fetus."],
    ]],
    ["Care using time, distance, shielding", [
      [2, "Plan care in advance and work quickly; stand behind the shield or at the foot of the bed where possible", "Reduces dose received."],
      [1, "Maintain flat bed rest; log roll for pressure care; keep catheter draining", "Keeps applicators in place."],
      [1, "Check applicator position and vaginal packing each shift; report displacement", "Displacement changes the dose delivered."],
      [1, "Low-residue diet and analgesia; anti-embolism measures", "Prevents bowel movement and DVT."],
    ]],
    ["Visitors and emergencies", [
      [1, "Restrict visitors' time and distance; no pregnant women or children", "Protects them."],
      [2, "If a source falls out, pick it up only with long-handled forceps into the lead container and inform the physicist", "Never touch with hands."],
    ]],
    ["After removal", [
      [1, "Confirm with a survey that all sources are removed; explain expected discharge and the use of vaginal dilators", "Safety and long-term care."],
      [1, "Document care and any incidents", "Legal record."],
    ]],
  ]),
  station(PALL, { slug: "onc-last-offices", title: "Last offices (care after death)", category: "Palliative care",
    scenario: "Mr Q has died peacefully on the ward with his family present. Perform last offices." }, [
    ["Preparation", [
      [1, "Confirm death has been verified and documented according to policy", "Legal requirement."],
      [1, "Allow the family time with him; ask about religious and cultural wishes (e.g. washing by family, timing of burial)", "Respect for beliefs and dignity."],
      [1, "Wear gloves and apron; use cytotoxic precautions if chemotherapy within 48 hours", "Protects staff."],
    ]],
    ["Care of the body", [
      [1, "Lay the body flat, straighten limbs, close eyes and support the jaw", "Before stiffening occurs."],
      [1, "Remove lines and drains as policy (leave if referred to the coroner/police); cover wounds", "Respect and safety."],
      [1, "Wash and dress as wishes allow; comb hair; replace dentures if possible", "Dignity and appearance for the family."],
      [1, "Label the body with identification as per policy; wrap in a sheet", "Correct identification."],
    ]],
    ["Belongings and documentation", [
      [1, "List valuables and property with a witness and hand to the family or store securely", "Prevents loss and disputes."],
      [1, "Complete documentation and inform relevant staff and services", "Legal record and continuity."],
      [1, "Support the family, give bereavement information and take care of staff wellbeing", "Grief support."],
    ]],
  ]),
];

export const ONC_OSCE_KEY_POINTS = [
  ["Brachytherapy", "Flat bed rest, time-distance-shielding, no pregnant staff or child visitors, forceps and lead pot for a loose source."],
  ["Monoclonal antibody first dose", "Premedicate, start slowly and escalate, stop at first reaction, adrenaline for anaphylaxis."],
  ["Last offices", "Verify death, respect cultural wishes, cytotoxic precautions within 48 h, label, list property, support family."],
  ["Vesicant administration", "Fresh cannula in a large forearm vein, check blood return every 2–5 ml, vesicant first, patient reports any pain, stop at once if suspected."],
  ["Extravasation", "Stop, leave cannula, aspirate, remove; cold for anthracyclines, warm for vincas; elevate, mark, photograph, document, follow up."],
  ["Febrile neutropenia", "Temperature ≥ 38 °C after chemotherapy = emergency; cultures and IV antibiotics within 1 hour."],
  ["Morphine", "Regular plus breakthrough (1/6 of 24-h dose); always a laxative; naloxone for respiratory depression."],
  ["Syringe driver", "24-hour SC infusion; label clearly; check site, rate and volume 4-hourly."],
];
export const ONC_OSCE_TIPS = [
  "Start every chemotherapy station with the checks: consent, blood counts, BSA and dose, two-nurse check, PPE.",
  "Say \"I would stop immediately\" at the first sign of extravasation or an infusion reaction — examiners look for it.",
  "In any patient after chemotherapy, fever means neutropenic sepsis until proven otherwise: antibiotics within 1 hour.",
  "Talk to the patient throughout and give the reason for each step; include patient teaching at the end.",
  "Easy marks: greet, identify, consent, hand hygiene, privacy; at the end comfort, cytotoxic waste, hand hygiene, document and report.",
];

const item = (category, icon, name, sayFirst, description, uses, howTo, nursing, qa) =>
  ({ category, icon, name, sayFirst, description, uses, howTo, nursing, qa, photos: [], drawing: null, diagrams: [], ten: {}, complications: [], precautions: [] });
const number = list => list.map((x, i) => ({ ...x, num: i + 1, slug: x.name.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "") }));

export const ONC_VIVA = number([
  item("Safe handling", "🧰", "Cytotoxic spill kit", "“This is a cytotoxic spill kit, used to clean up spills of chemotherapy drugs safely.”", "A labelled container holding PPE (gloves, gown, goggles, mask, overshoes), absorbent pads, scoop, cytotoxic waste bags, warning sign and instructions.", ["Any spill of cytotoxic drug or contaminated body fluid"], ["Cordon off the area, put on all PPE, absorb from the outside in, clean three times, bag everything as cytotoxic waste, report"], ["Keep one wherever cytotoxics are stored, given or transported; restock after use"], [["Why wipe from the outside in?", "To avoid spreading the drug over a larger area."], ["What do you do after skin contact?", "Wash with soap and water for 15 minutes and report."]]),
  item("Safe handling", "🗑️", "Cytotoxic waste bin", "“This is a cytotoxic waste bin, used for disposing of chemotherapy waste.”", "Rigid, leak-proof container with a purple (or locally designated) lid and cytotoxic hazard label.", ["Empty chemotherapy bags, lines, syringes, gloves and gowns"], ["Place waste in directly; do not overfill (close at three-quarters); seal and label for high-temperature incineration"], ["Never put cytotoxic waste in general or ordinary clinical waste"], [["How is cytotoxic waste destroyed?", "By high-temperature incineration."]]),
  item("Safe handling", "🧤", "Chemotherapy PPE (gloves and gown)", "“These are chemotherapy-tested gloves and an impermeable gown, used to protect staff from cytotoxic drugs.”", "Powder-free nitrile gloves tested against cytotoxics; long-sleeved, back-fastening, low-permeability gown with tight cuffs.", ["Preparing, giving and disposing of cytotoxics; handling body fluids for 48 hours"], ["Wear two pairs of gloves, inner under the cuff and outer over it; change gloves every 30 minutes or if damaged"], ["Add eye/face protection where splashing is possible; pregnant staff should not handle cytotoxics"], [["How often should chemotherapy gloves be changed?", "About every 30 minutes, or immediately if torn or contaminated."]]),
  item("Safe handling", "🔬", "Biological safety cabinet (cytotoxic cabinet)", "“This is a biological safety cabinet, used for preparing cytotoxic drugs.”", "An enclosed work area with filtered (HEPA) downward air flow that protects the operator, the product and the room.", ["Reconstitution and preparation of chemotherapy"], ["Switch on in advance, work well inside the cabinet, use aseptic technique, clean before and after use"], ["Serviced regularly; preparation only by trained staff"], [["What does the HEPA filter do?", "Removes drug aerosols and micro-organisms from the air, protecting the worker and keeping the product sterile."]]),
  item("Safe handling", "🔒", "Closed-system transfer device (CSTD)", "“This is a closed-system transfer device, used to transfer cytotoxic drugs without leaks or aerosols.”", "Connectors and adaptors that lock between the vial, syringe and line so drug cannot escape.", ["Drawing up and giving cytotoxic drugs"], ["Attach the vial adaptor, syringe adaptor and line connector so the system stays sealed throughout"], ["Reduces staff exposure; still wear PPE"], [["Why use a CSTD?", "It prevents drug escaping as liquid or vapour, reducing exposure of staff."]]),
  item("Vascular access", "⭕", "Implanted port and non-coring (Huber) needle", "“This is an implanted port with a non-coring Huber needle, used for long-term venous access.”", "A small reservoir with a silicone septum placed under the skin of the chest, joined to a catheter in a central vein; accessed with a bent non-coring needle.", ["Repeated chemotherapy, especially vesicants; blood sampling; long-term IV therapy"], ["Aseptic access at 90° with a Huber needle, confirm blood return, flush with 10 ml+ syringe using push–pause"], ["Flush/lock monthly when not in use; watch for infection, blockage, thrombosis"], [["Why use a non-coring needle?", "An ordinary needle cuts out pieces of the septum, damaging the port."], ["Why use a 10 ml or larger syringe?", "Smaller syringes generate high pressure that can rupture the catheter."]]),
  item("Vascular access", "🩹", "Peripherally inserted central catheter (PICC)", "“This is a PICC line, a central venous catheter inserted through an arm vein.”", "A long thin catheter inserted in the upper arm with its tip in the lower superior vena cava.", ["Chemotherapy over weeks to months, vesicants, TPN, blood tests"], ["Weekly dressing and needleless connector change; flush with saline push–pause before and after use"], ["Measure arm circumference and external length; watch for infection, thrombosis (arm swelling), blockage and migration"], [["How is the PICC tip position confirmed?", "By chest X-ray or ECG tip location before use."]]),
  item("Palliative care", "💉", "Syringe driver", "“This is a syringe driver, used to give a continuous subcutaneous infusion over 24 hours.”", "A small battery-powered pump that pushes a syringe plunger at a set rate, with a lock box.", ["Symptom control when patients cannot swallow: pain, nausea, agitation, secretions"], ["Prepare and label the syringe, prime the line, site a SC cannula (chest, arm, abdomen), start and lock"], ["Check site, rate, volume and symptoms 4-hourly; breakthrough doses given separately"], [["Name four drugs often used in a syringe driver.", "Morphine, midazolam, haloperidol and hyoscine butylbromide."]]),
  item("Chemotherapy", "📟", "Volumetric infusion pump", "“This is a volumetric infusion pump, used to give IV fluids and drugs at an accurate rate.”", "Electronic pump with a dedicated administration set and pressure alarms.", ["Chemotherapy infusions, hydration, antibiotics"], ["Load the set, set volume and rate, double-check with a second nurse for chemotherapy, monitor the site"], ["Pumps keep pushing even after extravasation — observe the site, not just the pump"], [["Does an occlusion alarm detect extravasation?", "No. Pumps may continue to infuse into tissue; the site must be watched."]]),
  item("Chemotherapy", "🧊", "Extravasation kit", "“This is an extravasation kit, used to treat leakage of chemotherapy into the tissues.”", "Contains syringes, gauze, cold and warm packs, marker pen, antidotes such as hyaluronidase (and dexrazoxane where available), documentation forms and the policy.", ["Suspected or confirmed extravasation of vesicants and irritants"], ["Stop, aspirate, remove cannula, apply cold (anthracyclines) or warm (vincas) compress, give antidote as prescribed"], ["Check the kit is complete and in date; know where it is in every area giving chemotherapy"], [["Which drugs need a warm compress?", "Vinca alkaloids (vincristine, vinblastine) and oxaliplatin."]]),
  item("Radiotherapy", "🧲", "Lead container and long-handled forceps", "“This is a lead container with long-handled forceps, used if a radioactive source is dislodged.”", "A heavy lead-lined pot and long forceps kept in the room of a patient with a sealed radioactive implant.", ["Retrieving a dislodged brachytherapy source"], ["Pick up the source with the forceps — never by hand — place it in the container, close it and call the physicist"], ["Apply time, distance and shielding; no pregnant staff or child visitors"], [["What are the three principles of radiation protection?", "Time, distance and shielding."]]),
  item("Palliative care", "📒", "Controlled drug register", "“This is the controlled drug register, used to record opioids such as morphine.”", "A bound book with pages for each drug and strength, recording receipt, administration and stock balance.", ["Recording every controlled drug given or received"], ["Two nurses check stock, dose and patient; both sign after giving; balance checked"], ["Errors are reported; no erasing — cross out with a single line and sign"], [["Who signs the register when morphine is given?", "The nurse giving it and a second checking nurse (witness)."]]),
  item("Vascular access", "🧷", "Skin-tunnelled central catheter (Hickman line)", "“This is a skin-tunnelled central venous catheter, also called a Hickman line.”", "A silicone catheter tunnelled under the chest skin with a Dacron cuff that anchors it; one to three external lumens with clamps.", ["Months of chemotherapy, stem cell transplant, blood products, TPN, frequent blood samples"], ["Aseptic access, scrub the hub, flush each lumen with saline push–pause, clamp; weekly dressing and connector change"], ["Watch for exit-site and tunnel infection, blockage, thrombosis and catheter damage; keep clamps closed when not in use"], [["What is the cuff for?", "Tissue grows into it, anchoring the line and forming a barrier to infection."], ["What do you do if the catheter cracks?", "Clamp it between the damage and the patient, cover with sterile gauze and inform the doctor."]]),
  item("Stoma care", "👝", "Stoma appliances (colostomy, ileostomy and urostomy bags)", "“These are stoma appliances, used to collect output from a colostomy, ileostomy or urostomy.”", "One-piece or two-piece bags with an adhesive flange; closed (colostomy), drainable (ileostomy) or with a tap (urostomy).", ["Collecting stool or urine after bowel or bladder surgery"], ["Measure the stoma, cut the flange 2–3 mm larger, clean with warm water, dry and apply from the bottom up"], ["Empty when one-third full; protect skin; report a dusky stoma, retraction or high output"], [["Which stoma needs a bag with a tap?", "A urostomy (ileal conduit)."], ["Which stoma has the highest risk of dehydration?", "An ileostomy."]]),
  item("Palliative care", "🍼", "Gastrostomy (PEG) tube", "“This is a percutaneous endoscopic gastrostomy (PEG) tube, used for long-term feeding.”", "A tube passing through the abdominal wall into the stomach, held by an internal bumper and external fixation plate.", ["Feeding patients who cannot swallow safely, e.g. head and neck or oesophageal cancer"], ["Check position, flush with water before and after feeds and drugs, feed with the patient sitting up at 30–45°"], ["Rotate and advance the tube daily once healed (if allowed), clean the site, watch for infection, leakage and blockage"], [["Why sit the patient up during feeds?", "To reduce the risk of reflux and aspiration pneumonia."]]),
  item("Chemotherapy", "🎈", "Elastomeric infusion pump", "“This is an elastomeric pump, a disposable balloon pump used to give continuous infusions at home.”", "A balloon reservoir inside a protective shell that pushes fluid through a flow restrictor at a set rate; no electricity needed.", ["46-hour 5-FU infusions in colorectal cancer; continuous antibiotics"], ["Fill and connect in the unit; keep close to body temperature; the balloon shrinks as it empties"], ["Teach patients not to cool or squeeze it, to keep the line unkinked and what to do if it leaks; disconnect when empty"], [["Why must it stay at body temperature?", "Temperature changes the flow rate — cold slows it, heat speeds it."]]),
  item("Procedures", "🦴", "Bone marrow aspiration and trephine needles", "“These are bone marrow aspiration and trephine needles, used to sample bone marrow.”", "Strong hollow needles with an inner stylet: the aspiration needle draws liquid marrow; the trephine (e.g. Jamshidi) removes a core of bone.", ["Diagnosing leukaemia, lymphoma and myeloma; staging; checking response"], ["Posterior iliac crest under local anaesthetic, patient on the side; slides made at the bedside"], ["Check platelets and clotting; firm pressure afterwards; observe for bleeding"], [["What is the usual site in adults?", "The posterior iliac crest."]]),
  item("Radiotherapy", "🪪", "Personal dosimeter badge", "“This is a personal dosimeter badge, used to measure a worker's radiation exposure.”", "A small badge (film, TLD or electronic) worn on the trunk, read monthly or quarterly.", ["Staff working with sealed or unsealed sources and in radiotherapy units"], ["Wear on the chest or waist, under any lead apron; do not share or leave it in radiation areas"], ["Results are reviewed against dose limits; high readings are investigated"], [["Does the badge protect the wearer?", "No. It only measures exposure; protection comes from time, distance and shielding."]]),
  item("Side effects", "🧊", "Scalp cooling cap", "“This is a scalp cooling cap, used to reduce hair loss during some chemotherapy.”", "A cap through which cold coolant circulates, connected to a refrigeration unit.", ["Reducing alopecia with drugs such as taxanes and anthracyclines in solid tumours"], ["Wet the hair, fit snugly, start before the infusion, continue during and for a set time after"], ["Not used in blood cancers or scalp metastases; may cause headache and cold discomfort"], [["Why is it not used in leukaemia?", "Cancer cells may be circulating in the scalp and would be protected from the drug."]]),
  item("Procedures", "🫁", "Underwater seal chest drain", "“This is an underwater seal chest drainage system, used to drain air or fluid from the pleural space.”", "Chest tube connected to a collection bottle with a water seal that lets air and fluid out but not back in.", ["Malignant pleural effusion, pneumothorax; before pleurodesis"], ["Keep the bottle below chest level and upright; check swinging, bubbling and drainage; do not clamp routinely"], ["Record drainage; watch for re-expansion pulmonary oedema with fast drainage; analgesia"], [["Why keep the bottle below the chest?", "To prevent fluid and air flowing back into the pleural space."]]),
  item("Palliative care", "🩹", "Fentanyl transdermal patch", "“This is a fentanyl patch, a strong opioid absorbed through the skin over 72 hours.”", "An adhesive patch releasing fentanyl at a steady rate (micrograms per hour).", ["Stable cancer pain in patients who cannot swallow or have constipation from morphine"], ["Apply to clean, dry, hairless skin; rotate sites; change every 72 hours; fold and dispose safely"], ["Takes 12–24 hours to work; heat (fever, hot water bottles) increases absorption; not for unstable pain"], [["How often is the patch changed?", "Every 72 hours (3 days)."]]),
  item("Palliative care", "🔘", "Patient-controlled analgesia (PCA) pump", "“This is a PCA pump, which lets the patient give himself small doses of opioid by pressing a button.”", "A programmable pump with a bolus dose, lockout time and hourly limit, and a patient handset.", ["Severe pain after surgery, mucositis after stem cell transplant"], ["Program with two-nurse check; only the patient presses the button; monitor pain, sedation and RR"], ["Watch for respiratory depression; naloxone available; family must not press the button"], [["Why must relatives not press the button?", "Only an awake patient pressing it prevents overdose — sedation stops further doses."]]),
  item("Procedures", "🧪", "Paracentesis (ascitic drain) set", "“This is an abdominal paracentesis set, used to drain ascitic fluid.”", "A sterile pack with a cannula or pigtail drain, connector, three-way tap and drainage bag.", ["Relieving tense malignant ascites causing pain and breathlessness"], ["Empty bladder, aseptic insertion under local anaesthetic, drain at the prescribed rate"], ["Monitor BP and pulse, record volume, watch for leakage and infection"], [["What must the patient do before the procedure?", "Empty the bladder to avoid puncturing it."]]),
]);

export const ONC_ORAL = [
  { title: "Chemotherapy and safe handling", qa: [
    ["What is a vesicant? Give two examples.", "A drug that causes blistering and tissue necrosis if it leaks out of the vein, e.g. doxorubicin and vincristine."],
    ["What blood results are checked before chemotherapy?", "Full blood count (neutrophils, platelets, Hb), kidney and liver function, and drug-specific tests."],
    ["When is the nadir?", "About 7–14 days after most chemotherapy, when blood counts are lowest."],
    ["Why must vincristine never be given intrathecally?", "It is fatal by that route; it is given IV only, usually in a small bag, and labelled accordingly."],
    ["How long are body fluids handled with precautions after chemotherapy?", "Usually 48 hours (longer for some drugs)."],
  ] },
  { title: "Emergencies and side effects", qa: [
    ["Define febrile neutropenia.", "Temperature of 38 °C or more with a neutrophil count below 0.5 × 10⁹/L (or expected to fall)."],
    ["What is tumour lysis syndrome?", "Rapid tumour cell death releasing potassium, phosphate and uric acid with low calcium, causing kidney failure and arrhythmias."],
    ["What is the earliest sign of spinal cord compression?", "Back pain, often worse lying down or on coughing."],
    ["How is hypercalcaemia of malignancy treated?", "IV normal saline rehydration and a bisphosphonate such as zoledronic acid."],
    ["How would you care for a patient with mucositis?", "Assess and grade the mouth, soft toothbrush, saline mouthwashes, avoid alcohol mouthwash and irritating food, analgesia and treat infection."],
  ] },
  { title: "Palliative care", qa: [
    ["State the WHO principles of cancer pain management.", "By the mouth, by the clock, by the ladder, for the individual, with attention to detail."],
    ["How is the breakthrough dose of morphine calculated?", "About one-sixth of the total 24-hour regular dose."],
    ["What must always be prescribed with regular opioids?", "A laxative."],
    ["What is total pain?", "Pain with physical, psychological, social and spiritual parts (Cicely Saunders)."],
    ["How do you manage noisy secretions in a dying patient?", "Reposition, explain to the family, give hyoscine butylbromide; avoid deep suction."],
  ] },
  { title: "Pharmacology and calculations", qa: [
    ["How do vinca alkaloids and taxanes work?", "Both act on microtubules in M phase — vincas stop them forming, taxanes freeze them — so the cell cannot divide."],
    ["State the Calvert formula.", "Carboplatin dose (mg) = target AUC × (GFR + 25)."],
    ["Calculate the dose for BSA 1.7 m² at 100 mg/m².", "1.7 × 100 = 170 mg."],
    ["Convert 60 mg oral morphine per day to SC.", "About 30 mg SC over 24 hours (divide by 2)."],
  ] },
  { title: "Radiotherapy and safety", qa: [
    ["What are the principles of radiation protection?", "Time, distance and shielding — ALARA."],
    ["What is the unit of absorbed dose?", "The gray (Gy): 1 joule per kg."],
    ["Is a patient radioactive after external beam radiotherapy?", "No. Only sealed sources in place or unsealed sources (e.g. iodine-131) make the patient a source."],
    ["What do you do if a brachytherapy source falls out?", "Do not touch it; pick it up with long-handled forceps, place it in the lead container and inform the physicist."],
  ] },
  { title: "Specific cancers", qa: [
    ["What is triple assessment?", "Clinical examination, imaging and tissue biopsy of a breast lump."],
    ["Name three AIDS-defining cancers.", "Kaposi sarcoma, non-Hodgkin lymphoma and invasive cervical cancer."],
    ["Which tumour marker follows a molar pregnancy?", "β-hCG."],
    ["What are the CRAB features of myeloma?", "High calcium, renal failure, anaemia and bone lesions."],
  ] },
];

export const ONC_TOPICS = [
  { id: "onc-chemo-drugs", title: "Chemotherapy Drugs", icon: "💊", kind: "drugs", drugs: [
    { name: "Doxorubicin", class: "Anthracycline", use: "Breast, lymphoma, sarcoma", points: ["Vesicant — cold compress, dexrazoxane", "Cardiotoxic — lifetime limit, echo", "Red urine 1–2 days"] },
    { name: "Cyclophosphamide", class: "Alkylating agent", use: "Breast, lymphoma, leukaemia", points: ["Haemorrhagic cystitis — fluids, mesna at high dose", "Nausea, alopecia, myelosuppression"] },
    { name: "Cisplatin", class: "Platinum", use: "Cervix, head and neck, lung, testis", points: ["Nephrotoxic — pre/post-hydration", "Ototoxic, neuropathy, low Mg", "Highly emetogenic"] },
    { name: "Carboplatin", class: "Platinum", use: "Ovary, lung", points: ["Dose by kidney function (AUC)", "Low platelets", "Hypersensitivity after many cycles"] },
    { name: "Vincristine", class: "Vinca alkaloid", use: "Leukaemia, lymphoma", points: ["IV ONLY — fatal intrathecally", "Neuropathy, constipation", "Vesicant — warm compress, hyaluronidase"] },
    { name: "Paclitaxel / Docetaxel", class: "Taxanes", use: "Breast, ovary, lung, prostate", points: ["Premedicate (steroid, antihistamine)", "Hypersensitivity in first minutes", "Neuropathy, neutropenia, fluid retention (docetaxel)"] },
    { name: "5-Fluorouracil / Capecitabine", class: "Antimetabolite", use: "Colorectal, breast, head and neck", points: ["Mucositis, diarrhoea", "Hand–foot syndrome", "Capecitabine is oral — handle with gloves"] },
    { name: "Methotrexate", class: "Antimetabolite", use: "ALL, choriocarcinoma, breast", points: ["Folinic acid rescue", "Avoid NSAIDs, co-trimoxazole", "Mucositis, kidney and liver toxicity"] },
    { name: "Bleomycin", class: "Antitumour antibiotic", use: "Hodgkin lymphoma, testis", points: ["Lung fibrosis — lifetime limit", "Fever, skin pigmentation"] },
    { name: "Tamoxifen", class: "Anti-oestrogen", use: "ER-positive breast cancer", points: ["Hot flushes", "DVT risk", "Report abnormal vaginal bleeding"] },
    { name: "Imatinib", class: "Tyrosine kinase inhibitor", use: "Chronic myeloid leukaemia", points: ["Daily oral with food", "Oedema, cramps, rash"] },
    { name: "Trastuzumab", class: "Monoclonal antibody", use: "HER2-positive breast cancer", points: ["Infusion reactions", "Monitor heart function"] },
  ] },
  { id: "onc-supportive-drugs", title: "Supportive & Palliative Drugs", icon: "🩹", kind: "drugs", drugs: [
    { name: "Ondansetron", class: "5-HT3 antagonist", use: "Chemotherapy nausea", points: ["Before chemotherapy", "Constipation, headache"] },
    { name: "Dexamethasone", class: "Corticosteroid", use: "Nausea, spinal cord compression, raised ICP, appetite", points: ["16 mg for MSCC", "Hyperglycaemia, insomnia — give in the morning"] },
    { name: "Aprepitant", class: "NK1 antagonist", use: "Highly emetogenic chemotherapy", points: ["Prevents delayed vomiting (cisplatin)"] },
    { name: "Allopurinol / Rasburicase", class: "Uric acid lowering", use: "Prevent tumour lysis syndrome", points: ["Start before chemotherapy with hydration", "Rasburicase for high risk"] },
    { name: "Mesna", class: "Uroprotectant", use: "With ifosfamide, high-dose cyclophosphamide", points: ["Prevents haemorrhagic cystitis"] },
    { name: "Folinic acid (leucovorin)", class: "Rescue agent", use: "After high-dose methotrexate; with 5-FU", points: ["Timing is critical"] },
    { name: "Zoledronic acid", class: "Bisphosphonate", use: "Hypercalcaemia, bone metastases", points: ["Check kidney function and teeth", "Osteonecrosis of the jaw (rare)"] },
    { name: "Filgrastim (G-CSF)", class: "Growth factor", use: "Shorten neutropenia", points: ["SC injection", "Bone pain"] },
    { name: "Morphine", class: "Strong opioid", use: "Moderate–severe cancer pain, breathlessness", points: ["Breakthrough = 1/6 of 24-h dose", "Oral → SC: halve the dose", "Always with a laxative; naloxone for toxicity"] },
    { name: "Midazolam", class: "Benzodiazepine", use: "Terminal agitation, seizures", points: ["Syringe driver or SC PRN"] },
    { name: "Hyoscine butylbromide", class: "Antimuscarinic", use: "Noisy secretions, colic", points: ["SC; does not cross into the brain"] },
    { name: "Haloperidol", class: "Antipsychotic", use: "Nausea (chemical), delirium", points: ["Low doses; watch for movement side effects"] },
  ] },
  { id: "onc-numbers", title: "Numbers to Know", icon: "🔢", kind: "topics", topics: [
    { title: "Blood counts", summary: "Before and after chemotherapy.", points: ["Neutrophils usually ≥ 1.0–1.5 × 10⁹/L to treat", "Neutropenia < 1.0; severe < 0.5 × 10⁹/L", "Platelets usually ≥ 100 to treat; bleeding risk < 20 × 10⁹/L", "Nadir about 7–14 days"] },
    { title: "Emergencies", summary: "Act fast.", points: ["Febrile neutropenia: T ≥ 38 °C — antibiotics within 1 hour", "MSCC: dexamethasone 16 mg, MRI within 24 hours", "TLS: ↑K, ↑urate, ↑phosphate, ↓Ca"] },
    { title: "Screening", summary: "Who and when.", points: ["HPV vaccine: girls 9–14", "Cervical screening from 30 (25 if HIV-positive)", "Breast self-exam: a week after the period starts", "Liver: ultrasound + AFP 6-monthly in hepatitis B"] },
    { title: "Palliative care", summary: "Doses and rules.", points: ["Breakthrough morphine ≈ 1/6 of 24-h dose", "Oral to SC morphine: divide by 2", "Syringe driver over 24 hours; check 4-hourly", "Respiratory depression: RR < 8/min → naloxone"] },
    { title: "Safe handling", summary: "Protect yourself.", points: ["Body fluid precautions for 48 hours", "Change chemo gloves about every 30 minutes", "Skin/eye exposure: wash or irrigate 15 minutes"] },
  ] },
  { id: "onc-regimens", title: "Common Regimens", icon: "🧪", kind: "topics", topics: [
    { title: "AC → T (breast)", summary: "Doxorubicin + cyclophosphamide, then a taxane.", points: ["Every 2–3 weeks × 4, then paclitaxel/docetaxel", "Watch: heart, neutropenia, neuropathy, alopecia"] },
    { title: "R-CHOP (non-Hodgkin lymphoma)", summary: "Rituximab, cyclophosphamide, doxorubicin, vincristine, prednisolone.", points: ["Every 21 days × 6", "Watch: infusion reactions, TLS, neuropathy, hepatitis B reactivation"] },
    { title: "ABVD (Hodgkin lymphoma)", summary: "Doxorubicin, bleomycin, vinblastine, dacarbazine.", points: ["Days 1 and 15 every 28 days", "Watch: lung toxicity (bleomycin), heart, nausea"] },
    { title: "BEP (testicular cancer)", summary: "Bleomycin, etoposide, cisplatin.", points: ["Very high cure rate", "Hydration, magnesium, hearing, lung checks; sperm banking first"] },
    { title: "FOLFOX / CAPOX (colorectal)", summary: "5-FU or capecitabine with oxaliplatin and folinic acid.", points: ["46-hour pump for 5-FU", "Watch: cold-induced neuropathy, diarrhoea, hand–foot syndrome"] },
    { title: "Weekly cisplatin + radiotherapy (cervix, head and neck)", summary: "Chemoradiation.", points: ["Cisplatin 40 mg/m² weekly", "Hydration, kidney function, antiemetics, mucositis/skin care"] },
    { title: "Carboplatin + paclitaxel (ovary, lung)", summary: "Every 21 days.", points: ["Carboplatin by Calvert formula", "Watch: hypersensitivity, neuropathy, low platelets"] },
  ] },
  { id: "onc-markers-labs", title: "Tumour Markers & Blood Results", icon: "🩸", kind: "topics", topics: [
    { title: "Tumour markers", summary: "Mainly for monitoring.", points: ["PSA — prostate", "CA-125 — ovary", "AFP — liver, germ cell", "β-hCG — GTD, germ cell", "CEA — colorectal", "CA 19-9 — pancreas", "CA 15-3 — breast"] },
    { title: "Full blood count", summary: "Before every cycle.", points: ["Hb men 13–17, women 12–15 g/dl", "WCC 4–11 × 10⁹/L", "Neutrophils 2–7.5 × 10⁹/L", "Platelets 150–400 × 10⁹/L", "ANC = WCC × (% neutrophils + % bands)"] },
    { title: "Electrolytes", summary: "Emergencies show here first.", points: ["K 3.5–5.0 (high in TLS)", "Na 135–145 (low in SIADH)", "Corrected Ca 2.2–2.6 (high in bone metastases)", "Mg 0.7–1.0 (low after cisplatin)", "Phosphate high and Ca low in TLS"] },
  ] },
  { id: "onc-toxicity-organ", title: "Toxicity by Organ", icon: "🫀", kind: "topics", topics: [
    { title: "Heart", summary: "Monitor with echo.", points: ["Doxorubicin and other anthracyclines (lifetime limit)", "Trastuzumab", "5-FU (coronary spasm, chest pain)"] },
    { title: "Lungs", summary: "Report cough and breathlessness.", points: ["Bleomycin (fibrosis)", "Methotrexate (pneumonitis)", "Checkpoint inhibitors (pneumonitis)", "Chest radiotherapy"] },
    { title: "Kidneys and bladder", summary: "Hydrate and measure output.", points: ["Cisplatin, methotrexate, ifosfamide (kidney)", "Cyclophosphamide/ifosfamide — haemorrhagic cystitis (mesna)"] },
    { title: "Nerves and ears", summary: "Assess before each dose.", points: ["Vincristine, vinblastine", "Paclitaxel, docetaxel", "Oxaliplatin (cold-induced)", "Cisplatin (neuropathy and hearing loss)"] },
    { title: "Skin, mouth and gut", summary: "Daily checks.", points: ["5-FU, capecitabine — mucositis, diarrhoea, hand–foot syndrome", "Irinotecan — early and delayed diarrhoea", "Methotrexate — mucositis"] },
  ] },
  { id: "onc-prevention-schedule", title: "Prevention & Screening Schedule", icon: "🛡️", kind: "topics", topics: [
    { title: "Vaccines that prevent cancer", summary: "Primary prevention.", points: ["Hepatitis B — birth dose within 24 hours + infant series", "HPV — girls 9–14 years (single dose in Nigeria's programme)"] },
    { title: "Screening", summary: "Secondary prevention.", points: ["Cervix — from 30 (25 if HIV), VIA/HPV test", "Breast — monthly breast awareness, clinical breast exam, mammography where available", "Colorectal — from about 45–50; FAP from 10–12", "Liver — 6-monthly ultrasound + AFP in hepatitis B/cirrhosis", "Prostate — PSA after counselling"] },
    { title: "WHO cervical cancer elimination 90-70-90", summary: "Targets for 2030.", points: ["90% of girls HPV-vaccinated by 15", "70% of women screened at 35 and 45", "90% of women with disease treated"] },
    { title: "Awareness days", summary: "Health education campaigns.", points: ["World Cancer Day — 4 February", "Breast Cancer Awareness Month — October", "Cervical Cancer Elimination Day of Action — 17 November", "World Hospice and Palliative Care Day — second Saturday of October"] },
  ] },
];
