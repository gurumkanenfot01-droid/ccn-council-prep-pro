// Map of the Post-Basic Critical Care Nursing curriculum and where each part is covered in the app.
export const CURRICULUM_LESSON = {
  id: "ccn-curriculum-map",
  title: "Your CCN curriculum at a glance",
  summary: "Every course in the post-basic Critical Care Nursing curriculum, what it covers, and where to study it in this app.",
  minutes: 8,
  blocks: [
    { type: "p", text: "The council exam is set from this curriculum. Use this page as a **checklist**: tick off each area once you have studied it. Topics marked ★ are examined most often." },

    { type: "h", text: "First semester" },
    { type: "table", head: ["Course", "Main content", "Study it in"], rows: [
      ["CCN 410 Applied Anatomy & Physiology", "Heart, lungs, kidneys, brain, skin, fluids and electrolytes", "Learning library; Study Notes"],
      ["CCN 411 ICT / Nursing Informatics", "Computers in nursing, records, telemedicine", "Study Notes"],
      ["CCN 412 Fundamentals of CCN I ★", "Respiratory failure, ABG, ventilation; haemodynamics, PAC, IABP, shock; renal failure and dialysis; neuro, delirium, TENS", "Lectures Explained: ABG, asthma, shock, unconscious patient, AKI and dialysis; Calculators: infusions, MAP, urine output; OSCE stations"],
      ["CCN 413 Principles & Practice of CCN", "ICU design, admission/discharge, infection control, team, equipment", "Library: asepsis, barrier nursing"],
      ["CCN 414 Pharmacology", "Inotropes, vasopressors, sedatives, antibiotics, drug calculations", "Shock lesson (drug table); library: antimicrobials"],
      ["CCN 415 Anaesthesia", "Airway, intubation, anaesthetic agents, recovery", "Viva photo booklet (equipment)"],
      ["CCN 416 Research", "Research process, references, ethics", "Library: Research module"],
      ["CCN 417 Nutrition", "Enteral and parenteral feeding in the critically ill", "Library: Topic 17 nutrition"],
      ["CCN 418 Clinical Practice", "Supervised ICU practice and procedures", "OSCE & Viva"],
      ["GST 420 Management & Teaching", "Ward management, supervision, teaching", "Study Notes"],
    ] },

    { type: "h", text: "Second semester" },
    { type: "table", head: ["Course", "Main content", "Study it in"], rows: [
      ["CCN 421 Medical-Surgical Emergencies ★", "Sepsis and MOF, burns, pressure ulcer, unconscious patient, abdominal compartment syndrome, stress ulcer, pancreatitis, necrotising fasciitis, golden hour, hypothermia, chest and aortic trauma, VAP", "Lectures Explained: sepsis, burns, BLS, unconscious patient, other medical-surgical emergencies; Calculators: burns (Parkland)"],
      ["CCN 422 Neonatology / Paediatrics", "Neonatal CPR, jaundice, exchange transfusion, croup, epiglottitis, convulsions, dehydration and fluids, sickle cell crisis, surgical emergencies (pyloric stenosis, intussusception, TOF)", "Lectures Explained: paediatric emergencies; BLS lesson (infant CPR); Calculators: paediatric doses, fluids"],
      ["CCN 423 Obstetrics & Gynaecology", "Pre-eclampsia/eclampsia, PPH, amniotic fluid embolism, DIC", "Library: Topics 13 and 16"],
      ["CCN 424 Ethico-legal Issues", "Consent, end-of-life care, brain death, documentation", "Library: ethics topics"],
      ["CCN 425 Physiotherapy", "Chest physiotherapy, postural drainage, ICU-acquired weakness", "Library: Topics 23–26"],
      ["CCN 426 Laboratory Sciences ★", "Acid-base, ABG and Allen's test, electrolytes, transfusion reactions, sickle cell, DIC, ICU pathogens, culture and sensitivity", "Lectures Explained: ABG, transfusion/sickle cell/DIC; Calculators: ABG, blood loss"],
      ["CCN 427 Radiology", "Chest X-ray: pneumothorax, haemothorax; intestinal obstruction; contrast media", "Library: Topics 18 and 19"],
    ] },

    { type: "tip", text: "**How to use it:** read the explained lesson first, then the library topic, then do the quiz and a mock paper for the same topic. Finish with the OSCE station or viva card if there is one." },
    { type: "warn", text: "Paediatrics (CCN 422) and laboratory sciences (blood transfusion, sickle cell, DIC) are often neglected. Plan time for them: both now have their own explained lessons." },
    { type: "tip", text: "**Calculators** (bottom bar) cover fluids, burns, drips, doses, infusions, paediatric doses, blood loss, MAP, GCS, ABG, urine output and conversions: practise the exam calculations there." },
  ],
};
