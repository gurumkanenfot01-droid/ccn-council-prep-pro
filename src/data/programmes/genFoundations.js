// Foundation of Nursing (GNS 111–221), Emergency & Disaster Nursing (GNS 315)
// and Management, Ethics & Professional Practice (GST 310): illustrated
// lessons explained point by point. New figures in src/data/fnFigures.jsx;
// drcab, shockTypes, ruleOfNines and burnDepth are reused from learningFigures.jsx.

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "gen-fn-" + id, title, summary, minutes, blocks });

// ---------------- Foundation of Nursing ----------------
export const FN_VITALS_LESSON = L("vital-signs", "Vital signs and patient assessment",
  "Normal ranges, how to measure temperature, pulse, respiration, BP, SpO₂ and pain correctly, early warning scores and recording. Drawn diagram and exam questions.", 12, [
  { type: "figure", name: "vitalSigns", caption: "Normal adult ranges. Always compare with the patient's own baseline." },
  E("Temperature can be measured orally, in the axilla, tympanically or rectally; axillary readings are about 0.5 °C lower than oral.",
    "Wait 15–30 minutes after hot or cold drinks or smoking before an oral reading. Use the axilla or tympanic route for children and confused patients; rectal readings are rarely used now."),
  E("Count the pulse for a full minute when it is irregular, and record rate, rhythm and volume.",
    "The radial pulse is used routinely; the apical pulse (5th intercostal space, mid-clavicular line) is counted before digoxin and in infants. A pulse deficit (apical minus radial) suggests atrial fibrillation."),
  E("Count respirations without telling the patient, ideally straight after the pulse while still holding the wrist.",
    "People change their breathing when they know it is being counted. A rising respiratory rate is often the earliest sign that a patient is getting worse."),
  E("Measure BP with the correct cuff size, the arm supported at heart level, after 5 minutes' rest.",
    "A cuff too small gives a falsely high reading; too large gives a falsely low one. Deflate at 2–3 mmHg per second when using a manual sphygmomanometer."),
  E("Early warning scores (e.g. NEWS2, MEOWS in pregnancy) add points for abnormal vital signs to show when a patient is deteriorating.",
    "A high or rising score must be escalated to the nurse in charge and doctor at once.",
    "Record observations on the chart immediately, note trends, and act on abnormal values, not just write them down."),
  { type: "qa", items: [
    ["What is the normal adult respiratory rate?", "**12–20** breaths per minute."],
    ["When should the apical pulse be counted?", "Before giving **digoxin**, in infants, and when the pulse is irregular."],
    ["What happens if the BP cuff is too small?", "The reading is **falsely high**."],
    ["What is the purpose of an early warning score?", "To detect **deterioration** early and trigger escalation."],
  ] },
]);

export const FN_COMFORT_LESSON = L("comfort-positioning", "Hygiene, comfort, positioning and pressure-area care",
  "Personal hygiene, oral and eye care, bed making, patient positions, moving and handling, preventing pressure ulcers and falls. Drawn diagrams and exam questions.", 12, [
  E("Personal hygiene maintains skin integrity, comfort and dignity and allows the nurse to inspect the skin.",
    "Bed bath from clean to dirty areas (face → arms → chest → abdomen → legs → back → perineum), changing water when needed. Keep the patient covered and warm; encourage independence."),
  E("Oral care prevents mouth infections and aspiration pneumonia, especially in unconscious and ventilated patients.",
    "Clean teeth and gums twice daily with a soft brush, moisten lips, check for thrush and ulcers. Position unconscious patients on their side during mouth care to prevent aspiration."),
  { type: "figure", name: "positions", caption: "The right position helps breathing, comfort, procedures and safety." },
  E("Use safe moving and handling techniques to protect patients and staff.",
    "Assess the patient's ability, use equipment (slide sheets, hoists), keep the load close, bend the knees not the back, never lift a patient alone if they cannot help."),
  { type: "figure", name: "pressureStages", caption: "Most pressure ulcers are preventable." },
  E("Pressure ulcers develop over bony prominences when pressure, shear and moisture reduce blood flow.",
    "High-risk sites: sacrum, heels, hips, elbows, back of the head and ears. Risk factors: immobility, incontinence, poor nutrition, low BP, diabetes and old age.",
    "Assess risk on admission (Braden or Waterlow), reposition every 2–4 hours, never massage reddened areas, keep skin clean and dry, ensure good nutrition and fluids."),
  E("Prevent falls by assessing risk and making the environment safe.",
    "Bed at its lowest height, call bell in reach, non-slip footwear, good lighting, regular toileting and review of sedating drugs. Avoid restraints, which increase injury."),
  { type: "qa", items: [
    ["Name three common sites of pressure ulcers.", "**Sacrum, heels, hips** (also elbows, occiput, ears)."],
    ["Should reddened pressure areas be massaged?", "**No**: massage damages tissue."],
    ["Which position is used for an enema?", "**Left lateral (Sims')**."],
    ["How often should a high-risk patient be repositioned?", "Every **2–4 hours**."],
  ] },
]);

export const FN_WOUNDS_LESSON = L("wound-care", "Wound care and the healing process",
  "Types of wounds, phases of healing, primary and secondary intention, factors affecting healing, dressing technique, signs of infection and wound swabs. Drawn diagram and exam questions.", 11, [
  { type: "figure", name: "woundHealing", caption: "Inflammation is a normal part of healing." },
  E("Wounds heal by primary intention (edges brought together) or secondary intention (left open to fill from the base).",
    "Surgical incisions heal by primary intention with a small scar. Pressure ulcers and infected wounds heal by secondary intention, more slowly and with more scarring. Tertiary (delayed primary) closure is used for contaminated wounds."),
  E("Healing is delayed by infection, poor nutrition, diabetes, smoking, anaemia, steroids, old age and pressure.",
    "Protein, vitamin C and zinc are essential for wound repair."),
  E("Clean and dress wounds with aseptic technique, using a clean-to-dirty direction.",
    "Hand hygiene, sterile pack, clean from the cleanest area outwards, use normal saline, choose a dressing that keeps the wound moist but not wet, and document size, appearance and exudate."),
  E("Signs of wound infection are increasing pain, redness, swelling, warmth, pus, bad smell, wound breakdown and fever.",
    "Take a wound swab from the clean base after cleaning (not from pus or the surrounding skin) and report to the doctor."),
  { type: "qa", items: [
    ["Name the four phases of wound healing.", "**Haemostasis, inflammation, proliferation, maturation**."],
    ["How does a surgical incision usually heal?", "By **primary intention**."],
    ["Which nutrients are key for wound healing?", "**Protein, vitamin C and zinc**."],
    ["Give three signs of wound infection.", "**Increasing pain, pus, foul smell** (also redness, swelling, fever)."],
  ] },
]);

export const FN_CARE_LESSON = L("oxygen-elimination-dying", "Oxygen therapy, elimination, admission and care of the dying",
  "Oxygen devices and safety, urinary and bowel elimination, enemas, admission, transfer and discharge, and care of the dying and after death. Drawn diagram and exam questions.", 13, [
  { type: "figure", name: "oxygenDevices", caption: "Choose the device that gives the oxygen the patient needs." },
  E("Oxygen is a drug: it must be prescribed with a target saturation and monitored.",
    "Usual target 94–98%; 88–92% for patients at risk of CO₂ retention (COPD). Too much oxygen can be harmful, and oxygen supports combustion, so no smoking or flames nearby."),
  E("Normal adult urine output is about 1–2 litres a day (at least 0.5 ml/kg/hour).",
    "Record intake and output on a fluid balance chart when ordered. Report output below 30 ml/hour, retention, blood in the urine or pain."),
  E("Constipation is common in hospital because of immobility, low fibre and fluids, opioids and lack of privacy.",
    "Prevent with fluids, fibre, mobility and privacy; give laxatives as prescribed. For an enema, place the patient in the left lateral position and introduce fluid slowly."),
  E("Admission, transfer and discharge are times of risk for the patient.",
    "On admission: welcome, orient, identify, assess, record allergies and observations. On transfer: handover and records go with the patient. **Discharge planning starts on admission**: teaching, medicines, follow-up and support at home."),
  E("Care of the dying focuses on comfort, dignity and support for the family.",
    "Relieve pain, breathlessness and secretions; mouth care; positioning; allow family to be present; respect religious and cultural wishes. Signs of approaching death include reduced intake, mottled skin, changed breathing and reduced consciousness.",
    "After death: confirm death is verified, allow the family time, perform last offices according to policy and the family's faith, label the body and complete records."),
  { type: "qa", items: [
    ["What oxygen percentage does a nasal cannula give at 1–4 L/min?", "About **24–40%**."],
    ["When does discharge planning start?", "On **admission**."],
    ["Which position is used for giving an enema?", "**Left lateral**."],
    ["Give two signs that death is approaching.", "**Mottled skin, changed breathing** (also reduced intake and consciousness)."],
  ] },
]);

export const GEN_FOUNDATION_MODULE = {
  id: "gen-foundation",
  title: "Foundation of Nursing (GNS 111–221) Explained",
  icon: "🩺",
  featured: true,
  description: "Basic nursing care explained point by point with drawn diagrams: vital signs and assessment, hygiene, positioning and pressure care, wound healing and dressings, oxygen, elimination, admission and discharge, and care of the dying.",
  lessons: [FN_VITALS_LESSON, FN_COMFORT_LESSON, FN_WOUNDS_LESSON, FN_CARE_LESSON],
};

// ---------------- Emergency & Disaster ----------------
export const ED_TRIAGE_LESSON = L("triage-abcde", "Triage and the ABCDE primary survey",
  "Triage in the emergency room and in mass casualties, the colour categories, and the ABCDE approach to the critically ill or injured patient. Drawn diagrams and exam questions.", 12, [
  E("Triage means sorting patients by how urgently they need care, so the sickest are treated first.",
    "In the emergency department, triage uses vital signs and key symptoms. In a mass casualty incident, simple systems such as START use walking, breathing, perfusion and mental status."),
  { type: "figure", name: "triageColours", caption: "Colour categories used in mass casualty triage." },
  { type: "figure", name: "abcde", caption: "Assess and treat in this order; reassess after every intervention." },
  E("Always follow the ABCDE order, because airway problems kill fastest.",
    "Fix each problem as you find it before moving on. Catastrophic external bleeding is controlled first (<C>ABCDE)."),
  E("AVPU is a quick check of consciousness: Alert, responds to Voice, responds to Pain, Unresponsive.",
    "A patient who responds only to pain or is unresponsive (roughly GCS 8 or less) may not be able to protect their airway."),
  { type: "qa", items: [
    ["What colour is given to walking wounded in triage?", "**Green**."],
    ["What does AVPU stand for?", "**Alert, Voice, Pain, Unresponsive**."],
    ["Which comes first, airway or circulation?", "**Airway** (except catastrophic bleeding)."],
    ["What must never be forgotten in D of ABCDE?", "**Blood glucose**."],
  ] },
]);

export const ED_BLS_LESSON = L("bls-shock-trauma", "Basic life support, shock, burns and trauma first aid",
  "Adult BLS, recognising and managing shock, burns first aid and the rule of nines, bleeding control, fractures and spinal injury. Drawn diagrams and exam questions.", 14, [
  { type: "figure", name: "drcab", caption: "Basic life support sequence." },
  E("High-quality CPR: 30 compressions to 2 breaths, 100–120 per minute, 5–6 cm deep, full recoil, minimal interruptions.",
    "Use an AED as soon as it arrives and follow its prompts. Switch compressors every 2 minutes to avoid fatigue."),
  { type: "figure", name: "shockTypes", caption: "All shock means the tissues are not getting enough oxygen." },
  E("Shock is recognised by fast pulse, low or falling BP, cold clammy skin, delayed capillary refill, fast breathing, low urine output and confusion.",
    "Lay the patient flat with legs raised, give oxygen, control bleeding, insert IV lines and give fluids, keep warm, and treat the cause."),
  { type: "figure", name: "ruleOfNines", caption: "The rule of nines estimates the burnt area in adults." },
  E("Burns first aid: stop the burning, cool with running water for 20 minutes, remove jewellery, cover with cling film or a clean dressing, and keep the patient warm.",
    "Do not use ice, butter, toothpaste or palm oil. Large burns need IV fluids calculated with the Parkland formula (4 ml × kg × %TBSA, half in the first 8 hours)."),
  E("Control severe bleeding with direct firm pressure; use a tourniquet for life-threatening limb bleeding if pressure fails.",
    "Note the time a tourniquet was applied. Splint suspected fractures in the position found; keep the neck in line in suspected spinal injury and log-roll."),
  { type: "qa", items: [
    ["What is the compression rate in adult CPR?", "**100–120 per minute**."],
    ["How long should a burn be cooled?", "**20 minutes** with cool running water."],
    ["What percentage is each arm in the rule of nines?", "**9%**."],
    ["How is a patient in shock positioned?", "**Flat with legs raised**."],
  ] },
]);

export const ED_DISASTER_LESSON = L("disaster", "Disaster nursing and mass casualty management",
  "Types of disasters, the disaster management cycle, hospital disaster plans, incident command, the nurse's role, psychological first aid and common emergencies in Nigeria. Drawn diagram and exam questions.", 11, [
  E("A disaster is an event that overwhelms the ability of the local community to cope using its own resources.",
    "**Natural:** floods, droughts, epidemics. **Man-made:** road crashes with many victims, building collapse, fires, explosions, conflict and displacement. In Nigeria, flooding, tanker explosions and communal conflict are common."),
  { type: "figure", name: "disasterCycle", caption: "Disaster work happens before, during and after the event." },
  E("A hospital disaster plan sets out who does what when many casualties arrive at once.",
    "It includes an incident commander, a triage area, treatment areas by colour, communication, extra staff call-in, supplies, a family information point and record keeping. Regular drills keep it working."),
  E("In a mass casualty event the aim is to do the greatest good for the greatest number.",
    "Resources go first to those who are seriously injured but can be saved (red), not to those who cannot survive."),
  E("Psychological first aid supports people after a disaster: Look, Listen, Link.",
    "Look for safety and urgent needs, listen calmly without forcing people to talk, and link them to services and loved ones. Staff also need debriefing and support."),
  { type: "qa", items: [
    ["Name the four phases of the disaster cycle.", "**Mitigation, preparedness, response, recovery**."],
    ["What is the aim of mass casualty triage?", "The **greatest good for the greatest number**."],
    ["What are the three actions of psychological first aid?", "**Look, Listen, Link**."],
    ["Who leads the hospital response in a disaster?", "The **incident commander**."],
  ] },
]);

export const GEN_EMERGENCY_MODULE = {
  id: "gen-emergency-disaster",
  title: "Emergency & Disaster Nursing (GNS 315) Explained",
  icon: "🚑",
  featured: true,
  description: "Emergency care explained point by point with drawn diagrams: triage and the ABCDE survey, basic life support, shock, burns and trauma first aid, and disaster and mass casualty management.",
  lessons: [ED_TRIAGE_LESSON, ED_BLS_LESSON, ED_DISASTER_LESSON],
};

// ---------------- Management, ethics & professional practice ----------------
export const MG_ETHICS_LESSON = L("ethics-law", "Ethics, law, consent and records",
  "Ethical principles, ethical dilemmas, informed consent, confidentiality, negligence, assault and battery, and good record keeping. Drawn diagrams and exam questions.", 13, [
  { type: "figure", name: "ethicsPrinciples", caption: "These principles help nurses decide what is right." },
  E("Informed consent is valid only if the patient is competent, informed, and agrees voluntarily.",
    "The patient must understand the procedure, benefits, risks and alternatives. Consent can be verbal, written or implied (holding out an arm for BP) and can be withdrawn at any time. In an emergency, life-saving treatment can be given without consent if the patient cannot consent."),
  E("Confidentiality means not sharing patient information without consent, except when required by law or to prevent serious harm.",
    "Do not discuss patients in public places or on social media. Share information only with those involved in care who need to know."),
  { type: "figure", name: "negligence", caption: "All four must be proved in a negligence claim." },
  E("Assault is threatening to touch a person without consent; battery is actually touching them without consent.",
    "Giving an injection to a competent patient who has refused is battery. False imprisonment is restraining a person without legal authority."),
  E("Good records are clear, accurate, factual, dated, timed and signed, and written as soon as possible.",
    "Records are legal documents: \"if it was not written, it was not done\". Correct errors with a single line, date and signature; never use correction fluid or tear out pages."),
  { type: "qa", items: [
    ["Name the four main ethical principles.", "**Autonomy, beneficence, non-maleficence, justice**."],
    ["What makes consent valid?", "The patient is **competent, informed and agrees voluntarily**."],
    ["Name the four elements of negligence.", "**Duty, breach, causation, harm**."],
    ["How should an error in the notes be corrected?", "A **single line**, dated and signed; no correction fluid."],
  ] },
]);

export const MG_PROFESSION_LESSON = L("profession", "Professional practice and the NMCN",
  "The role of the Nursing and Midwifery Council of Nigeria, registration and licence renewal, the code of conduct, professional misconduct, accountability and continuing professional development. Exam questions.", 9, [
  E("The Nursing and Midwifery Council of Nigeria (NMCN) regulates nursing and midwifery education and practice.",
    "It approves training schools, conducts professional examinations, registers and licenses nurses and midwives, renews licences, and disciplines practitioners for misconduct."),
  E("Nurses must renew their practising licence regularly and earn continuing professional development (MCPD) credits.",
    "Practising with an expired licence is illegal. CPD keeps knowledge and skills up to date."),
  E("The code of conduct requires nurses to put patients first, act with integrity, maintain competence and respect confidentiality.",
    "Professional misconduct includes negligence, abuse of patients, falsifying records, practising under the influence of alcohol or drugs, breach of confidentiality and improper relationships with patients."),
  E("Accountability means being answerable for one's own actions and omissions.",
    "Nurses are accountable to the patient, the employer, the profession (NMCN) and the law. Practise within your competence and ask for help when unsure."),
  { type: "qa", items: [
    ["Which body licenses nurses and midwives in Nigeria?", "The **NMCN**."],
    ["What are MCPD credits for?", "**Continuing professional development** for licence renewal."],
    ["Give two examples of professional misconduct.", "**Falsifying records, practising under the influence** (also abuse, breach of confidentiality)."],
    ["To whom is a nurse accountable?", "The **patient, employer, profession and the law**."],
  ] },
]);

export const MG_MANAGEMENT_LESSON = L("management-leadership", "Management, leadership, delegation and quality improvement",
  "Management functions, leadership styles, models of nursing care, delegation, conflict management, staffing and quality improvement with PDSA. Drawn diagrams and exam questions.", 13, [
  { type: "figure", name: "mgmtFunctions", caption: "Management is getting work done through people and resources." },
  E("Management functions are often described as planning, organising, staffing, directing and controlling.",
    "Gulick's POSDCORB adds coordinating, reporting and budgeting. On a ward, the nurse in charge plans the shift, allocates staff, directs care and checks standards."),
  { type: "figure", name: "leadershipStyles", caption: "Good leaders change style to fit the situation." },
  E("Models of nursing care include functional, team, primary and total patient care.",
    "**Functional:** tasks divided (one nurse does all drugs). **Team:** a leader directs a small team for a group of patients. **Primary:** one nurse responsible for a patient's care throughout the stay. **Total patient care:** one nurse gives all care to assigned patients for a shift."),
  { type: "figure", name: "delegationRights", caption: "Delegate safely; you remain accountable." },
  E("Conflict is best managed early by collaboration: focusing on the problem, listening to both sides and finding a shared solution.",
    "Other approaches are avoiding, accommodating, competing and compromising; each fits some situations."),
  { type: "figure", name: "pdsa", caption: "Test small changes before spreading them." },
  E("Quality improvement uses audit and small tests of change to make care safer and better.",
    "For example: audit hand hygiene compliance, plan a change (alcohol rub at every bed), test it, measure again, then adopt it across the hospital."),
  { type: "qa", items: [
    ["Name three functions of management.", "**Planning, organising, directing** (also staffing, controlling)."],
    ["Which leadership style fits a cardiac arrest?", "**Autocratic**."],
    ["What are the five rights of delegation?", "Right **task, circumstances, person, direction, supervision**."],
    ["What does PDSA stand for?", "**Plan, Do, Study, Act**."],
  ] },
]);

export const GEN_MANAGEMENT_MODULE = {
  id: "gen-management-ethics",
  title: "Management, Ethics & Professional Practice (GST 310) Explained",
  icon: "⚖️",
  featured: true,
  description: "Professional practice explained point by point with drawn diagrams: ethical principles, consent, confidentiality, negligence and records, the NMCN and the code of conduct, and management, leadership, delegation and quality improvement.",
  lessons: [MG_ETHICS_LESSON, MG_PROFESSION_LESSON, MG_MANAGEMENT_LESSON],
};
