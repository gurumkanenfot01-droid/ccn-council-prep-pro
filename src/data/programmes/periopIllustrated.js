// Perioperative Nursing: illustrated lessons explained point by point.
// Figures are drawn in src/data/poFigures.jsx.

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "periop-ill-" + id, title, summary, minutes, blocks });

export const PO_ZONES_LESSON = L("zones", "The operating theatre: zones, design and environment",
  "Theatre zones, traffic flow, ventilation, temperature and humidity, theatre attire and environmental cleaning. Drawn diagram and exam questions.", 11, [
  { type: "figure", name: "theatreZones", caption: "Each zone is cleaner than the one outside it." },
  E("The theatre suite is divided into zones of increasing cleanliness: outer, clean, restricted and aseptic.",
    "Controlling who goes where and what they wear reduces the number of germs reaching the open wound."),
  E("Traffic and supplies should flow one way, from clean to dirty, never back.",
    "Sterile supplies enter from the clean side; used instruments and waste leave by a separate dirty route to the decontamination area."),
  E("Theatre ventilation uses positive pressure and frequent air changes (about 20 per hour); ultra-clean laminar flow is used for joint replacement.",
    "Positive pressure pushes air out of the theatre so corridor air does not flow in. Keep doors closed during surgery; every door opening disturbs the airflow."),
  E("Keep theatre temperature at about 20–24 °C and humidity at 50–60%.",
    "Too cold causes patient hypothermia; too warm and humid encourages bacterial growth and staff sweating; too dry increases static (a fire risk).",
    "Use warming blankets and warmed fluids to prevent inadvertent hypothermia, especially in children, older people and long operations."),
  E("Theatre attire includes clean scrub suits, a cap covering all hair, a mask over nose and mouth when sterile items are open, and dedicated footwear.",
    "Jewellery and nail polish are removed; masks are changed between cases and when wet."),
  E("Theatres are cleaned at the start of the day, between cases and terminally at the end of the day.",
    "Between cases: clean surfaces and equipment that touched the patient, remove waste, and mop spills, working from clean to dirty and top to bottom."),
  { type: "qa", items: [
    ["Name the four theatre zones.", "**Outer, clean (semi-restricted), restricted, aseptic**."],
    ["Why is theatre air at positive pressure?", "So air flows **out**, not in from dirtier areas."],
    ["What is the recommended theatre temperature range?", "About **20–24 °C**."],
    ["When is terminal cleaning done?", "At the **end of the day's list**."],
  ] },
]);

export const PO_CHECKLIST_LESSON = L("checklist", "The WHO surgical safety checklist",
  "Why the checklist matters, the three phases (sign in, time out, sign out), each item explained, and the nurse's role in leading it. Drawn diagram and exam questions.", 10, [
  { type: "p", text: "The WHO Surgical Safety Checklist was introduced in 2008. Studies showed it reduced deaths and complications by about a third. It works only if every item is checked aloud by the whole team, every time." },
  { type: "figure", name: "whoChecklist", caption: "Three pauses in every operation." },
  E("Sign in happens before induction of anaesthesia, usually with the nurse and anaesthetist.",
    "Confirm the patient's identity, site, procedure and consent; site marked; anaesthetic machine and drugs checked; pulse oximeter working; known allergies; difficult airway or aspiration risk; risk of blood loss over 500 ml with blood and IV access ready."),
  E("Time out happens before the skin incision, with the whole team present.",
    "Everyone introduces themselves by name and role. The surgeon, anaesthetist and nurse confirm patient, site and procedure, and share anticipated critical events. Antibiotic prophylaxis given within the last 60 minutes is confirmed; essential imaging is displayed; sterility of instruments is confirmed.",
    "Anyone can stop the operation if something is wrong: speak up."),
  E("Sign out happens before the patient leaves the operating room.",
    "The nurse confirms aloud the name of the procedure recorded, that instrument, swab and needle counts are correct, that specimens are labelled correctly (reading the label aloud), any equipment problems, and key concerns for recovery."),
  E("The checklist prevents never events: wrong patient, wrong site, wrong procedure, retained swabs and instruments.",
    "Site marking with an indelible arrow, done by the surgeon with the patient awake, is a key safeguard for operations with a side (left/right) or level."),
  { type: "qa", items: [
    ["Name the three phases of the WHO checklist.", "**Sign in, time out, sign out**."],
    ["When is the time out performed?", "**Before the skin incision**."],
    ["Within how long before incision should prophylactic antibiotics be given?", "Within **60 minutes**."],
    ["At sign out, what must the nurse confirm about counts?", "That **instrument, swab and needle counts are correct**."],
  ] },
]);

export const PO_SCRUB_LESSON = L("scrub", "Scrubbing, gowning, gloving and the sterile field",
  "Surgical hand antisepsis, drying, gowning, closed and open gloving, rules of the sterile field, skin preparation and draping. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "scrubSteps", caption: "Hands are kept above the elbows so water runs away from the clean fingertips." },
  E("Surgical hand antisepsis removes transient flora and reduces resident flora on the hands and forearms.",
    "Use an antiseptic scrub (chlorhexidine or povidone-iodine) or an alcohol-based surgical rub for the time recommended by the manufacturer. The first scrub of the day starts with a wash and nail clean."),
  E("Closed gloving is preferred because bare hands never touch the outside of the gown or gloves.",
    "Open gloving is used when only gloves are needed (e.g. catheterisation) or to change a glove during surgery with help."),
  { type: "figure", name: "sterileFieldRules", caption: "Breaking any of these rules means the item is no longer sterile." },
  E("The front of the gown from chest to table level and the sleeves are considered sterile; the back is not.",
    "Scrubbed staff keep their hands above the waist and in front, pass each other back to back or front to front, and never fold arms under the armpits."),
  E("Skin preparation is done from the incision site outwards, from clean to dirty.",
    "Chlorhexidine in alcohol is usually preferred. Let alcohol preparations dry completely and avoid pooling under the patient because of the fire risk with diathermy."),
  E("Drapes create a sterile field around the incision; once placed, they are not moved towards the wound.",
    "Moving a drape from a non-sterile area onto the incision carries germs into the wound."),
  { type: "qa", items: [
    ["Why are hands kept above the elbows during scrubbing?", "So water runs **from the clean fingertips** towards the elbows."],
    ["Which part of the sterile gown is considered sterile?", "The **front from chest to table level** and the sleeves."],
    ["Which gloving technique is preferred after gowning?", "**Closed** gloving."],
    ["In which direction is skin preparation applied?", "From the **incision site outwards** (clean to dirty)."],
  ] },
]);

export const PO_POSITION_LESSON = L("positioning", "Patient positioning and preventing injury in theatre",
  "Principles of safe positioning, common positions, nerve injuries, pressure injuries, eye protection and transferring the anaesthetised patient. Drawn diagram and exam questions.", 11, [
  E("Anaesthetised patients cannot move or complain, so the team must protect them.",
    "Safe positioning gives the surgeon access while protecting the airway, breathing, circulation, nerves, skin and eyes."),
  { type: "figure", name: "positionInjury", caption: "Each position has its own risks." },
  E("Brachial plexus injury is caused by abducting the arm more than 90° on an arm board.",
    "Keep arm boards level with the table and below 90°. The ulnar nerve is protected by padding the elbow and keeping the palm up or neutral."),
  E("The common peroneal nerve is at risk in lithotomy from pressure of the stirrup on the side of the knee.",
    "Damage causes foot drop. Pad the stirrups; lift and lower both legs together slowly to prevent hip injury and sudden falls in BP."),
  E("Pressure injuries can start in theatre during long operations.",
    "Use gel pads on bony prominences (heels, sacrum, occiput, elbows), keep sheets dry and wrinkle-free, avoid pressure from equipment and tubing, and record the skin check before and after surgery."),
  E("Protect the eyes of anaesthetised patients by taping them closed.",
    "Corneal abrasion occurs because blinking and tear production stop. In the prone position, avoid any pressure on the eyes."),
  E("Transfer anaesthetised patients with enough staff and a slide sheet, with the anaesthetist controlling the head and airway.",
    "Move slowly, keep lines and catheters secure, and check the patient after each move."),
  { type: "qa", items: [
    ["What injury is caused by abducting the arm more than 90°?", "**Brachial plexus** injury."],
    ["Which nerve is at risk in lithotomy?", "The **common peroneal** nerve (foot drop)."],
    ["Why are the eyes taped shut during anaesthesia?", "To prevent **corneal abrasion**."],
    ["How should legs be lowered from lithotomy?", "**Together and slowly**."],
  ] },
]);

export const PO_SAFETY_LESSON = L("diathermy-counts", "Diathermy, fire safety, counts and specimens",
  "Monopolar and bipolar diathermy, return electrode placement, burns, the fire triangle, surgical smoke, swab and instrument counts, and safe specimen handling. Drawn diagrams and exam questions.", 13, [
  { type: "figure", name: "diathermyTypes", caption: "Bipolar diathermy does not need a return electrode." },
  E("Diathermy burns usually happen where the current leaves the body through a small contact area.",
    "Place the return plate on a clean, dry, hairless, well-perfused muscle mass close to the operation, away from bony areas and metal implants. Make sure the patient is not touching metal parts of the table."),
  E("Patients with pacemakers or implanted defibrillators need special precautions.",
    "Use bipolar diathermy where possible, keep the return plate away from the device, have a cardiologist reprogram it if needed, and have a defibrillator available."),
  { type: "figure", name: "fireTriangle", caption: "Theatre fires need all three sides of the triangle." },
  E("If a fire occurs, stop the flow of oxygen, remove burning materials, extinguish with saline or a fire extinguisher, and care for the patient.",
    "Know where the extinguishers and gas shut-off valves are. Raise the alarm; evacuate according to the fire plan if needed."),
  E("Surgical smoke from diathermy and lasers contains harmful chemicals and particles.",
    "Use smoke evacuation systems and appropriate masks."),
  { type: "figure", name: "countTimes", caption: "Counts are done together, aloud, and recorded." },
  E("Specimens must be correctly labelled, placed in the right container and fixative, and recorded in the register.",
    "Formalin for histology; fresh (dry) specimens for frozen section and some microbiology. Label with patient details, specimen type and site; read the label aloud at sign out; hand over with the request form."),
  { type: "qa", items: [
    ["Where should the diathermy return plate be placed?", "On a **clean, dry, hairless, fleshy area** near the site, away from bone and metal implants."],
    ["Name the three parts of the fire triangle.", "**Fuel, oxidiser, ignition source**."],
    ["When are counts performed?", "**Before starting, before closing a cavity, before skin closure** and when staff change."],
    ["Which fixative is used for histology specimens?", "**Formalin**."],
  ] },
]);

export const PO_PACU_LESSON = L("pacu", "Recovery room (PACU) care and the Aldrete score",
  "Handover from theatre, airway and breathing care, common PACU problems, pain and PONV, the modified Aldrete score and discharge criteria. Drawn diagrams and exam questions.", 12, [
  E("The anaesthetist and scrub/anaesthetic nurse give a structured handover when the patient arrives in recovery.",
    "Patient and procedure, anaesthetic given, airway issues, drugs, fluids and blood loss, drains and catheters, analgesia and antiemetics prescribed, and any concerns (use SBAR)."),
  E("The first priority in PACU is the airway.",
    "The unconscious patient is nursed on the side or with the head tilted and jaw supported, with oxygen, suction and airway adjuncts ready. Never leave an unconscious patient alone."),
  { type: "figure", name: "pacuProblems", caption: "Most problems are recognised by close observation." },
  E("Observe and record vital signs, SpO₂, level of consciousness, pain, wound and drains every 5–15 minutes at first.",
    "Report falling SpO₂, rising pulse with falling BP, excessive drainage or bleeding, and severe pain at once."),
  { type: "figure", name: "aldrete", caption: "The score helps decide when a patient is safe to leave recovery." },
  E("Discharge from PACU requires a stable patient: awake or easily rousable, airway maintained, stable vital signs, pain and nausea controlled, and an Aldrete score of 9 or more.",
    "Hand over to the ward nurse with the operation notes, prescriptions and any special instructions."),
  { type: "qa", items: [
    ["What is the first priority in PACU?", "The **airway**."],
    ["What is the maximum Aldrete score?", "**10**."],
    ["What Aldrete score is usually needed for discharge?", "**9 or more**."],
    ["Name two common problems in the recovery room.", "**Airway obstruction, hypoxia** (also hypotension, pain, PONV, hypothermia)."],
  ] },
]);

export const PERIOP_ILLUSTRATED_MODULE = {
  id: "periop-illustrated",
  title: "Perioperative Nursing Illustrated: Explained Point by Point",
  icon: "🖼️",
  featured: true,
  description: "Core theatre nursing explained point by point with drawn diagrams: theatre zones and environment, the WHO surgical safety checklist, scrubbing, gowning and the sterile field, positioning injuries, diathermy, fire, counts and specimens, and PACU care with the Aldrete score.",
  lessons: [PO_ZONES_LESSON, PO_CHECKLIST_LESSON, PO_SCRUB_LESSON, PO_POSITION_LESSON, PO_SAFETY_LESSON, PO_PACU_LESSON],
};
