// Anaesthesia Nursing Illustrated II: lessons explained point by point.
// Figures are drawn in src/data/an2Figures.jsx.

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "anaes-ill2-" + id, title, summary, minutes, blocks });

export const AN2_PHYSICS = L("physics", "Physics for anaesthesia: gases, cylinders and humidity",
  "The gas laws, units of pressure, medical gas cylinders and their colours, critical temperature, humidification and heat loss in theatre. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "gasLaws", caption: "These laws explain cylinders, vaporisers and uptake of anaesthetic gases." },
  E("Pressure is measured in kilopascals (kPa), bar, mmHg or cmH₂O.",
    "1 atmosphere is about 101 kPa, 1 bar or 760 mmHg. Pipeline gases are supplied at about 4 bar (400 kPa)."),
  { type: "figure", name: "gasCylinders", caption: "Check the label, not just the colour." },
  E("Critical temperature is the temperature above which a gas cannot be liquefied however much pressure is applied.",
    "Oxygen's critical temperature is −119 °C, so it is stored as a gas and the gauge shows how much is left. Nitrous oxide's is 36.5 °C, so it is stored as a liquid; its gauge stays the same until almost all the liquid has gone, so the cylinder is weighed to know what is left."),
  E("Dry anaesthetic gases and bypassing the nose dry the airway and cool the patient.",
    "Heat and moisture exchangers (HME filters) and warmed humidifiers protect the airway. Heat is lost mainly by radiation, then convection, evaporation and conduction.",
    "Prevent hypothermia: warm the theatre, use forced-air warmers, warm IV fluids and cover the patient."),
  { type: "qa", items: [
    ["Which gas law explains the fall of an oxygen cylinder gauge as gas is used?", "**Boyle's law**."],
    ["What colour is a nitrous oxide cylinder?", "**Blue**."],
    ["Why must a nitrous oxide cylinder be weighed to know its contents?", "It is a **liquid**; the gauge stays the same until it is nearly empty."],
    ["What is the main way patients lose heat in theatre?", "**Radiation**."],
  ] },
]);

export const AN2_FLUIDS = L("fluids-blood", "IV fluids and blood transfusion in theatre",
  "Body fluid compartments, crystalloids vs colloids, estimating blood loss, maximum allowable blood loss, safe blood transfusion and transfusion reactions under anaesthesia. Drawn diagrams and exam questions.", 12, [
  E("About 60% of adult body weight is water: two-thirds inside cells and one-third outside (interstitial fluid and plasma).",
    "Blood volume is about 70 ml/kg in adults, 80 ml/kg in children and 90 ml/kg in neonates."),
  { type: "figure", name: "fluidsCompare", caption: "Choose the fluid for the job: maintenance, replacement or volume." },
  E("Blood loss is estimated by weighing swabs (1 g = 1 ml), measuring suction and watching the field and the patient.",
    "Subtract any washing fluid in the suction bottle. Signs of hypovolaemia: rising heart rate, falling BP, low urine output, cold peripheries."),
  { type: "figure", name: "theatreTransfusion", caption: "Most transfusion errors are identity errors." },
  E("Haemolytic (ABO incompatible) reaction is the most dangerous transfusion reaction.",
    "Under anaesthesia it may show only as low BP, fast heart rate, bleeding from wounds (DIC) and dark urine. Stop the blood, give fluids, keep the line open and send samples."),
  { type: "qa", items: [
    ["What is the blood volume of an adult per kg?", "About **70 ml/kg**."],
    ["How is blood loss in swabs estimated?", "By **weighing** them: 1 g = 1 ml."],
    ["Name a colloid.", "**Gelatin** (Gelofusine), albumin or blood."],
    ["What is the first action in a suspected transfusion reaction?", "**Stop the transfusion**."],
  ] },
]);

export const AN2_OBSTETRIC = L("obstetric", "Obstetric anaesthesia",
  "Changes in pregnancy that matter to the anaesthetist, spinal for caesarean section, general anaesthesia and failed intubation, aspiration prophylaxis and drugs in obstetrics. Drawn diagram and exam questions.", 12, [
  { type: "figure", name: "obstetricAnaes", caption: "Every change makes the airway and the circulation more fragile." },
  E("Spinal anaesthesia for caesarean section usually uses heavy bupivacaine 0.5% with an opioid, aiming for a block up to T4.",
    "Give IV fluid co-load and phenylephrine to prevent hypotension, keep left uterine displacement, test the block (cold or touch) before incision.",
    "Monitor BP every 1–2 minutes until the baby is delivered; nausea and faintness are early signs of low BP."),
  E("Aspiration prophylaxis before obstetric surgery reduces the volume and acidity of stomach contents.",
    "An H₂-blocker or proton pump inhibitor (ranitidine is now withdrawn in many countries; omeprazole is used), oral sodium citrate 0.3 M before GA, and metoclopramide."),
  E("Failed intubation is more common in pregnancy; follow the obstetric difficult airway guideline.",
    "Maintain oxygenation with a face mask or supraglottic airway, call for help, and decide with the obstetrician whether to wake the mother or proceed. Do not keep trying to intubate."),
  E("Oxytocin is given slowly after the baby is delivered (e.g. 5 units slowly IV) to contract the uterus; fast boluses cause low BP.",
    "Ergometrine is avoided in pre-eclampsia and heart disease because it raises BP. Magnesium sulphate prolongs the action of non-depolarising muscle relaxants."),
  { type: "qa", items: [
    ["What block height is needed for caesarean section?", "**T4**."],
    ["Why is left uterine displacement used?", "To prevent **aortocaval compression**."],
    ["Which drug is avoided in pre-eclampsia because it raises BP?", "**Ergometrine**."],
    ["What antacid is given just before GA for caesarean?", "**Sodium citrate 0.3 M**."],
  ] },
]);

export const AN2_PAED = L("paediatric", "Paediatric anaesthesia",
  "Airway and physiological differences, useful formulas, fasting, induction, fluids and glucose, temperature and care in recovery. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "paedAirway", caption: "A small swelling narrows a child's airway a great deal." },
  E("Children use more oxygen per kg and have a smaller reserve, so they become hypoxic quickly; bradycardia is often the first sign of hypoxia in infants.",
    "Cardiac output depends on heart rate, so treat bradycardia promptly (oxygen first, then atropine)."),
  { type: "figure", name: "paedFormulas", caption: "Always check the weight on a scale when possible." },
  E("Children lose heat quickly because of a large surface area for their weight.",
    "Warm the theatre, cover the head, use warmers and warm fluids. Check blood glucose in neonates, sick children and long cases."),
  E("Induction may be inhalational (sevoflurane in oxygen) or intravenous after a numbing cream.",
    "A parent may stay until the child is asleep. Laryngospasm is more common in children, especially with a recent cold; keep oxygen, suction and suxamethonium or propofol ready."),
  { type: "qa", items: [
    ["What tube size (uncuffed) suits a 4-year-old?", "**5.0 mm** (4 ÷ 4 + 4)."],
    ["What is the estimated weight of a 3-year-old?", "**14 kg** ((3 + 4) × 2)."],
    ["What is the maintenance fluid of a 15 kg child per hour?", "**50 ml/h** (40 + 10)."],
    ["What is the first sign of hypoxia in an infant?", "Often **bradycardia**."],
  ] },
]);

export const AN2_ELDERLY_DAY = L("elderly-daycase", "Anaesthesia for older people and day-case surgery",
  "Changes with age that affect anaesthesia, delirium prevention, day-case selection criteria, discharge after day surgery, and PONV. Drawn diagram and exam questions.", 11, [
  E("Older people have less physiological reserve.",
    "Stiffer heart and vessels (BP falls more at induction), lower lung function, slower kidney and liver clearance, thinner skin and fragile bones. They need smaller doses given slowly."),
  E("Post-operative delirium is common in older people and is often missed.",
    "Prevent with good pain relief, avoiding benzodiazepines and anticholinergics where possible, glasses and hearing aids, hydration, early mobility, normal sleep and frequent reorientation. Screen with a tool such as the 4AT."),
  E("Day-case surgery means the patient is admitted and discharged on the same day.",
    "Selection: ASA I–II (or stable ASA III), a responsible adult to take them home and stay overnight, a telephone, living within reasonable distance, and a procedure with low risk of bleeding and manageable pain."),
  { type: "figure", name: "ponvRisk", caption: "PONV is a common reason for unplanned overnight stay." },
  E("Before discharge after day surgery the patient should be fully awake, with stable vital signs, pain and nausea controlled, able to drink and walk (and pass urine if needed), and wound checked.",
    "Give written advice: no driving, operating machinery, signing legal documents or drinking alcohol for 24 hours after general anaesthesia, and who to call if there is a problem."),
  { type: "qa", items: [
    ["Name a drug group that increases delirium risk in older people.", "**Benzodiazepines** (and anticholinergics)."],
    ["Who must accompany a day-case patient home?", "A **responsible adult**."],
    ["For how long should a patient not drive after GA?", "At least **24 hours**."],
    ["Name two Apfel risk factors for PONV.", "**Female, non-smoker** (also PONV history, opioids)."],
  ] },
]);

export const AN2_RECOVERY_SEDATION = L("pacu-sedation-icu", "Recovery room discharge, sedation and ICU basics",
  "Handover to recovery, discharge criteria, the sedation continuum, safe sedation outside theatre, ICU sedation scoring and ventilator basics. Drawn diagrams and exam questions.", 12, [
  E("Handover to the recovery nurse includes the patient, the operation, the anaesthetic, drugs given, fluids and blood loss, airway problems, and the plan for pain, fluids and observations.",
    "The anaesthetist stays until the recovery nurse is happy to take over. One nurse per patient until the patient is awake and protecting the airway."),
  { type: "figure", name: "pacuDischarge", caption: "Never discharge a patient who is not safe on the ward." },
  { type: "figure", name: "sedationLevels", caption: "Sedation can slip into anaesthesia; be ready to rescue the airway." },
  E("Safe sedation needs a trained person whose only job is to monitor the patient, plus oxygen, suction, monitoring and reversal drugs.",
    "Midazolam is reversed by flumazenil; opioids by naloxone. Monitor SpO₂, BP, respiratory rate and capnography if sedation is deep."),
  E("In ICU, sedation is scored, often with the Richmond Agitation-Sedation Scale (RASS) from +4 (combative) to −5 (unrousable).",
    "The usual target is light sedation (RASS 0 to −2) with daily sedation holds, good analgesia and delirium screening (CAM-ICU). Ventilated patients need head-up 30–45°, mouth care, and pressure area care to prevent ventilator-associated pneumonia and sores."),
  { type: "qa", items: [
    ["What Aldrete score allows discharge from recovery?", "**9 or more**."],
    ["What reverses midazolam?", "**Flumazenil**."],
    ["What does RASS 0 mean?", "**Alert and calm**."],
    ["What head position helps prevent ventilator-associated pneumonia?", "**Head up 30–45°**."],
  ] },
]);

export const ANAES_ILLUSTRATED2_MODULE = {
  id: "anaes-illustrated-2",
  title: "Anaesthesia Nursing Illustrated II: Explained Point by Point",
  icon: "🧪",
  featured: true,
  description: "More anaesthesia nursing explained point by point with drawn diagrams: physics and gas cylinders, fluids and blood transfusion, obstetric and paediatric anaesthesia, older people and day surgery, recovery discharge, sedation and ICU basics.",
  lessons: [AN2_PHYSICS, AN2_FLUIDS, AN2_OBSTETRIC, AN2_PAED, AN2_ELDERLY_DAY, AN2_RECOVERY_SEDATION],
};
