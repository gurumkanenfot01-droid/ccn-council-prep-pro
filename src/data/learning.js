// Learning section content: longer, structured lessons (separate from the
// bullet-point Study Notes and the quiz bank).
//
// To add a lesson, add an object to a module's `lessons` array (or add a new
// module). Each lesson is a list of blocks, rendered in order:
//   { type: "h",     text }                 sub-heading
//   { type: "p",     text }                 paragraph
//   { type: "list",  items: [..] }          bullet list
//   { type: "steps", items: [..] }          numbered steps
//   { type: "table", head: [..], rows: [[..], ..] }
//   { type: "key",   items: [[label, value], ..] }   key numbers to remember
//   { type: "tip",   text }                 exam tip (green)
//   { type: "warn",  text }                 caution (red)
//   { type: "qa",    items: [[question, answer], ..] }  tap-to-reveal questions
//   { type: "explain", line, simple, nurse? }  one lecture line + plain-words explanation
//   { type: "figure", name, caption }       drawn diagram from learningFigures.jsx
//   { type: "image", src, caption, alt? }   picture from public/ (e.g. "/learning/kidney-1.jpg")
// Text may use **double asterisks** for bold.
// Lesson ids must stay unchanged once published: students' "done" ticks are saved by id.

import { ASTHMA_ICU_LESSON } from "./lessons/asthmaIcu.js";
import { BLS_LESSON } from "./lessons/blsExplained.js";
import { BURNS_LESSON } from "./lessons/burnsExplained.js";
import { ABG_LESSON } from "./lessons/abgExplained.js";
import { HAEM_LESSON, PAEDS_EMERG_LESSON, AKI_LESSON, MEDSURG_EMERG_LESSON } from "./lessons/gapLessons.js";
import { PULMONARY_LESSON, CARDIAC_LESSON, NEURO_TEN_LESSON, CCN421_EXTRAS_LESSON, OBSTETRIC_EMERG_LESSON, PAEDS_HAEM_VIRAL_LESSON, NURSING_THEORIES_LESSON } from "./lessons/curriculumGaps2.js";
import { SHOCK_LESSON } from "./lessons/shockExplained.js";
import { SEPSIS_LESSON } from "./lessons/sepsisExplained.js";
import { UNCONSCIOUS_LESSON } from "./lessons/unconsciousExplained.js";
import { CURRICULUM_LESSON } from "./lessons/curriculumMap.js";
import { ICT_LESSON } from "./lessons/ictExplained.js";
import { NUTRITION_LESSON } from "./lessons/nutritionExplained.js";
import { KIDNEY_LESSON } from "./lessons/kidneyExplained.js";
import { PAED_DRUGS_LESSON } from "./lessons/paedEmergencyDrugs.js";
import { SAM_LESSON } from "./lessons/samExplained.js";
import { IPPV_LESSON } from "./lessons/ippvExplained.js";
import { WEANING_LESSON } from "./lessons/weaningExplained.js";
import { SHOCK_LECTURE_LESSON } from "./lessons/shockSurgical.js";
import { POSTOP_LESSON } from "./lessons/postopComplications.js";
import { POISONING_LESSON } from "./lessons/poisoningExplained.js";
import { RESEARCH_HYP_LIT_LESSON } from "./lessons/researchHypothesisLiterature.js";
import { ETHICS_LEGAL_LESSON } from "./lessons/ethicsLegalExplained.js";
import { DIABETES_LESSON } from "./lessons/diabetesIcu.js";
import { ANAPHYLAXIS_LESSON } from "./lessons/anaphylaxisExplained.js";
import { ICU_PHARM_LESSON } from "./lessons/icuPharmacology.js";
import { ANTIBIOTIC_LESSON } from "./lessons/antibioticPrinciples.js";
import { VITAMINS_LESSON } from "./lessons/vitaminsTraceElements.js";
import { EMOTIONS_LESSON } from "./lessons/emotionsBehaviour.js";
import { NURSING_PROCESS_LESSON } from "./lessons/nursingProcessPlanning.js";
import { RESEARCH_CH1_LESSON } from "./lessons/researchChapterOne.js";
import { HEPATIC_LESSON } from "./lessons/hepaticFailure.js";
import { FRACTURE_TETANUS_LESSON } from "./lessons/fracturesTetanusOrtho.js";
import { CHEST_INJURY_LESSON } from "./lessons/chestInjuryLecture.js";
import { UROLOGY_LESSON } from "./lessons/urologyIcu.js";
import { SKIN_LESSON } from "./lessons/skinAnatomy.js";
import { THYROID_LESSON } from "./lessons/thyroidDisease.js";
import { RADIOLOGY_LESSON } from "./lessons/radiologyIcu.js";
import { SNL_LESSON, DELEGATION_LESSON } from "./lessons/snlDelegation.js";
import { THORACOTOMY_LESSON } from "./lessons/thoracotomyIcu.js";
import { DELIRIUM_SUICIDE_LESSON } from "./lessons/psychiatryIcu.js";
import { URO_TRAUMA_LESSON } from "./lessons/urologicalTrauma.js";
import { BOWEL_LESSON } from "./lessons/bowelObstruction.js";
import { HTN_SURGERY_LESSON } from "./lessons/htnSurgery.js";
import { SURG_NUTRITION_LESSON } from "./lessons/surgicalNutrition.js";
import { RENAL_TX_LESSON } from "./lessons/renalSurgeryTransplant.js";
import { BARRIER_LESSON, CONFLICT_LESSON } from "./lessons/barrierConflict.js";
import { ANTIMICROBIAL_SURG_LESSON } from "./lessons/antimicrobialSurgery.js";
import { RESEARCH_ETHICS_REF_LESSON } from "./lessons/researchEthicsReferences.js";
import { CVP_LESSON, FLUIDS_LESSON, JUSTICE_LESSON } from "./lessons/cvpFluids.js";

export const LEARNING_MODULES = [
  {
    id: "lectures-explained",
    featured: true,
    title: "Lectures Explained Line by Line",
    icon: "🧑‍🏫",
    description: "BLS, shock, sepsis, unconscious patient, burns, asthma, ABG, AKI and dialysis, transfusion, sickle cell, DIC, paediatric and other emergencies, pulmonary and cardiac disorders, PA catheter and IABP, head injury, GBS, myasthenia, obstetric emergencies, Lassa and Ebola, nursing theories: every line explained in simple words, with diagrams, nursing roles and exam questions. Start with the curriculum map.",
    lessons: [CURRICULUM_LESSON, BLS_LESSON, SHOCK_LESSON, SEPSIS_LESSON, UNCONSCIOUS_LESSON, BURNS_LESSON, ASTHMA_ICU_LESSON, ABG_LESSON, AKI_LESSON, HAEM_LESSON, PAEDS_EMERG_LESSON, MEDSURG_EMERG_LESSON, PULMONARY_LESSON, CARDIAC_LESSON, NEURO_TEN_LESSON, CCN421_EXTRAS_LESSON, OBSTETRIC_EMERG_LESSON, PAEDS_HAEM_VIRAL_LESSON, NURSING_THEORIES_LESSON],
  },
  {
    id: "course-notes-explained",
    featured: true,
    title: "Course Notes Explained",
    icon: "📒",
    description: "Your course notes (ventilation, chest injury, shock, liver, diabetes, thyroid, surgery, fractures, urology, radiology, pharmacology, paediatrics, nutrition, nursing process, management, ethics, research and more) explained line by line in simple words, with diagrams and exam questions.",
    lessons: [IPPV_LESSON, WEANING_LESSON, CHEST_INJURY_LESSON, THORACOTOMY_LESSON, CVP_LESSON, FLUIDS_LESSON, SHOCK_LECTURE_LESSON, ANAPHYLAXIS_LESSON, HEPATIC_LESSON, DIABETES_LESSON, THYROID_LESSON, HTN_SURGERY_LESSON, POSTOP_LESSON, BOWEL_LESSON, SURG_NUTRITION_LESSON, FRACTURE_TETANUS_LESSON, UROLOGY_LESSON, URO_TRAUMA_LESSON, RENAL_TX_LESSON, POISONING_LESSON, DELIRIUM_SUICIDE_LESSON, ICU_PHARM_LESSON, ANTIBIOTIC_LESSON, ANTIMICROBIAL_SURG_LESSON, BARRIER_LESSON, RADIOLOGY_LESSON, KIDNEY_LESSON, SKIN_LESSON, PAED_DRUGS_LESSON, SAM_LESSON, NUTRITION_LESSON, VITAMINS_LESSON, NURSING_PROCESS_LESSON, SNL_LESSON, DELEGATION_LESSON, CONFLICT_LESSON, EMOTIONS_LESSON, ETHICS_LEGAL_LESSON, JUSTICE_LESSON, RESEARCH_HYP_LIT_LESSON, RESEARCH_CH1_LESSON, RESEARCH_ETHICS_REF_LESSON, ICT_LESSON],
  },
  {
    id: "respiratory",
    title: "Respiratory & Ventilation",
    icon: "🫁",
    description: "Blood gases, oxygen therapy and the mechanical ventilator.",
    lessons: [
      {
        id: "abg-six-steps",
        title: "Reading an ABG in 6 steps",
        summary: "A fixed order that works for every arterial blood gas question.",
        minutes: 6,
        blocks: [
          { type: "p", text: "Examiners give you a set of numbers and ask for the disorder. Read them in the **same order every time** and you will not get lost." },
          { type: "key", items: [["pH", "7.35 – 7.45"], ["PaCO₂", "35 – 45 mmHg (4.7 – 6.0 kPa)"], ["HCO₃⁻", "22 – 26 mmol/L"], ["PaO₂", "80 – 100 mmHg (10.7 – 13.3 kPa)"], ["Base excess", "−2 to +2"]] },
          { type: "h", text: "The six steps" },
          { type: "steps", items: [
            "**pH:** below 7.35 is acidosis; above 7.45 is alkalosis.",
            "**PaCO₂:** the respiratory value. High CO₂ makes blood acidic.",
            "**HCO₃⁻:** the metabolic value. Low bicarbonate makes blood acidic.",
            "**Which one matches the pH?** That one is the cause.",
            "**Is the other one moving the opposite way?** Then the body is compensating. If pH is back in the normal range, it is fully compensated.",
            "**PaO₂:** below 80 mmHg is hypoxaemia; below 60 mmHg is respiratory failure.",
          ] },
          { type: "tip", text: "**ROME:** Respiratory = Opposite (pH falls as CO₂ rises), Metabolic = Equal (pH and HCO₃⁻ move the same way)." },
          { type: "h", text: "Worked examples" },
          { type: "table", head: ["pH", "PaCO₂", "HCO₃⁻", "Answer"], rows: [
            ["7.25", "60", "25", "Uncompensated respiratory acidosis"],
            ["7.30", "30", "15", "Metabolic acidosis, partly compensated (e.g. DKA)"],
            ["7.50", "28", "24", "Respiratory alkalosis (e.g. anxiety, over-ventilation)"],
            ["7.48", "46", "33", "Metabolic alkalosis (e.g. vomiting, NG suction)"],
          ] },
          { type: "warn", text: "Always check the sample was arterial and analysed quickly. Air bubbles and delay change PaO₂ and PaCO₂." },
          { type: "qa", items: [
            ["pH 7.32, PaCO₂ 55, HCO₃⁻ 30. What is it?", "Respiratory acidosis, partly compensated: pH is low, CO₂ is high (matches), and HCO₃⁻ has risen to compensate but pH is still abnormal."],
            ["What does ROME stand for?", "Respiratory Opposite, Metabolic Equal."],
          ] },
        ],
      },
      {
        id: "ventilator-settings",
        title: "Starting ventilator settings",
        summary: "The numbers to quote when setting up a ventilator, and what to change after the blood gas.",
        minutes: 5,
        blocks: [
          { type: "key", items: [["Tidal volume", "6 – 8 ml/kg ideal body weight"], ["Rate", "12 – 20 breaths/min"], ["FiO₂", "Start 1.0, reduce to keep SpO₂ 92 – 96%"], ["PEEP", "5 cmH₂O"], ["I:E ratio", "1:2"], ["Plateau pressure", "below 30 cmH₂O"]] },
          { type: "h", text: "Common modes" },
          { type: "list", items: [
            "**CMV / Assist-control:** every breath is a full machine breath.",
            "**SIMV:** set number of machine breaths; the patient can breathe in between. Used for weaning.",
            "**Pressure support (PSV):** the patient starts every breath and the machine helps. Needs a working breathing drive.",
            "**CPAP:** constant pressure; all breaths are the patient's own.",
          ] },
          { type: "h", text: "After the blood gas" },
          { type: "table", head: ["Problem", "Change"], rows: [
            ["PaCO₂ too high", "Increase rate or tidal volume"],
            ["PaCO₂ too low", "Decrease rate or tidal volume"],
            ["PaO₂ too low", "Increase FiO₂ or PEEP"],
            ["PaO₂ high on FiO₂ above 0.6", "Reduce FiO₂ first"],
          ] },
          { type: "tip", text: "Minute volume = tidal volume × rate. 450 ml × 14 = 6.3 L/min (normal 5 – 8 L/min)." },
          { type: "warn", text: "If the patient is distressed or an alarm will not settle: disconnect, bag with 100% oxygen, then check **DOPE** (Displacement, Obstruction, Pneumothorax, Equipment)." },
        ],
      },
    ],
  },
  {
    id: "cardiac",
    title: "Cardiac & Resuscitation",
    icon: "🫀",
    description: "Rhythms, defibrillation and cardioversion.",
    lessons: [
      {
        id: "defib-vs-cardioversion",
        title: "Defibrillation vs cardioversion",
        summary: "Two shocks that look alike but are used for different patients.",
        minutes: 4,
        blocks: [
          { type: "table", head: ["", "Defibrillation", "Synchronised cardioversion"], rows: [
            ["Patient", "No pulse", "Has a pulse"],
            ["Rhythms", "VF, pulseless VT", "Unstable SVT, AF, flutter, VT with pulse"],
            ["SYNC button", "Off", "On, marker on every R wave"],
            ["Energy (biphasic)", "150 – 200 J", "70 – 150 J, escalating"],
            ["Sedation", "No", "Yes"],
          ] },
          { type: "p", text: "Cardioversion is **timed to the R wave** so the shock does not land on the T wave. A shock on the T wave (R-on-T) can cause ventricular fibrillation." },
          { type: "tip", text: "Many defibrillators switch SYNC off after each shock. Press SYNC again before a second cardioversion shock." },
          { type: "warn", text: "If the patient goes into VF during cardioversion: SYNC off, start CPR and defibrillate straight away." },
          { type: "qa", items: [
            ["Name the four adverse features that call for cardioversion.", "Shock, syncope, myocardial ischaemia (chest pain) and heart failure."],
            ["Can you defibrillate asystole?", "No. Asystole is not shockable: give CPR and adrenaline 1 mg."],
          ] },
        ],
      },
    ],
  },
];
