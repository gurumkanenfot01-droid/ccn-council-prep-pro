// Learning for the Anaesthesia Nursing (Nurse Anaesthetist) site: a map of the
// programme's courses, plus the explained lessons already in the app that are
// also on the anaesthesia syllabus, grouped by the NAP course they support.
// Course codes and titles match the Anaesthesia Exam Room papers.
import { ANAES_COURSE_LESSONS } from "./anaesLessons.js";
import { ANAES_NOTES1_MODULE } from "./anaesNotes1.js";
import { ANAES_ILLUSTRATED_MODULE } from "./anaesIllustrated.js";
import { ANAES_ILLUSTRATED2_MODULE } from "./anaesIllustrated2.js";
import { BEHAV_NOTES1_MODULE } from "./behaviourNotes1.js";
import { PULMONARY_LESSON, CARDIAC_LESSON, NEURO_TEN_LESSON, CCN421_EXTRAS_LESSON, OBSTETRIC_EMERG_LESSON } from "../lessons/curriculumGaps2.js";
import { BLS_LESSON } from "../lessons/blsExplained.js";
import { SHOCK_LESSON } from "../lessons/shockExplained.js";
import { SEPSIS_LESSON } from "../lessons/sepsisExplained.js";
import { ANAPHYLAXIS_LESSON } from "../lessons/anaphylaxisExplained.js";
import { ABG_LESSON } from "../lessons/abgExplained.js";
import { IPPV_LESSON } from "../lessons/ippvExplained.js";
import { WEANING_LESSON } from "../lessons/weaningExplained.js";
import { CVP_LESSON, FLUIDS_LESSON, JUSTICE_LESSON } from "../lessons/cvpFluids.js";
import { UNCONSCIOUS_LESSON } from "../lessons/unconsciousExplained.js";
import { ASTHMA_ICU_LESSON } from "../lessons/asthmaIcu.js";
import { HAEM_LESSON, AKI_LESSON, PAEDS_EMERG_LESSON, MEDSURG_EMERG_LESSON } from "../lessons/gapLessons.js";
import { POISONING_LESSON } from "../lessons/poisoningExplained.js";
import { PAED_DRUGS_LESSON } from "../lessons/paedEmergencyDrugs.js";
import { ICU_PHARM_LESSON } from "../lessons/icuPharmacology.js";
import { ANTIBIOTIC_LESSON } from "../lessons/antibioticPrinciples.js";
import { ANTIMICROBIAL_SURG_LESSON } from "../lessons/antimicrobialSurgery.js";
import { POSTOP_LESSON } from "../lessons/postopComplications.js";
import { CHEST_INJURY_LESSON } from "../lessons/chestInjuryLecture.js";
import { THORACOTOMY_LESSON } from "../lessons/thoracotomyIcu.js";
import { HTN_SURGERY_LESSON } from "../lessons/htnSurgery.js";
import { BOWEL_LESSON } from "../lessons/bowelObstruction.js";
import { BURNS_LESSON } from "../lessons/burnsExplained.js";
import { FRACTURE_TETANUS_LESSON } from "../lessons/fracturesTetanusOrtho.js";
import { UROLOGY_LESSON } from "../lessons/urologyIcu.js";
import { RENAL_TX_LESSON } from "../lessons/renalSurgeryTransplant.js";
import { DIABETES_LESSON } from "../lessons/diabetesIcu.js";
import { THYROID_LESSON } from "../lessons/thyroidDisease.js";
import { HEPATIC_LESSON } from "../lessons/hepaticFailure.js";
import { SURG_NUTRITION_LESSON } from "../lessons/surgicalNutrition.js";
import { KIDNEY_LESSON } from "../lessons/kidneyExplained.js";
import { SKIN_LESSON } from "../lessons/skinAnatomy.js";
import { RADIOLOGY_LESSON } from "../lessons/radiologyIcu.js";
import { RESEARCH_HYP_LIT_LESSON } from "../lessons/researchHypothesisLiterature.js";
import { RESEARCH_ETHICS_REF_LESSON } from "../lessons/researchEthicsReferences.js";
import { ETHICS_LEGAL_LESSON } from "../lessons/ethicsLegalExplained.js";
import { ICT_LESSON } from "../lessons/ictExplained.js";
import { EMOTIONS_LESSON } from "../lessons/emotionsBehaviour.js";
import { NURSING_PROCESS_LESSON } from "../lessons/nursingProcessPlanning.js";
import { SNL_LESSON, DELEGATION_LESSON } from "../lessons/snlDelegation.js";
import { BARRIER_LESSON, CONFLICT_LESSON } from "../lessons/barrierConflict.js";

export const ANAES_CURRICULUM_LESSON = {
  id: "anaes-curriculum-map",
  title: "Your Anaesthesia Nursing curriculum at a glance",
  summary: "Every course in the Nurse Anaesthetist programme, what it covers, and where to practise it in this app.",
  minutes: 8,
  blocks: [
    { type: "p", text: "The council and school exams are set from these courses. Use this page as a **checklist**. In **Categories**, every course below has its own question set, named with the same course code. Courses marked ★ carry the most questions in the mock exams." },
    { type: "key", items: [["Biggest courses", "NAP 424, 423, 414, 425, 433"], ["Pharmacology", "NAP 413 → 421 → 431"], ["General anaesthesia", "NAP 423 → 432"], ["Special surgery", "NAP 425 → 433"]] },

    { type: "h", text: "Foundation courses (NAP 410–414)" },
    { type: "table", head: ["Course", "Main content", "Study it in"], rows: [
      ["NAP 410 Applied Anatomy & Physiology I", "Body systems relevant to anaesthesia: airway, lungs, heart and circulation, nerves", "Learning: NAP 410 lesson; Categories: NAP 410; Learning: kidney, skin"],
      ["NAP 411 Fundamentals of Nursing Anaesthesia ★", "The nurse anaesthetist's role and regulation, pre-anaesthetic assessment, theatre safety, monitoring, records", "Learning: NAP 411 lesson; Categories: NAP 411"],
      ["NAP 412 Applied Physics, Chemistry & Radiology", "Gas laws, pressure and flow, gases and cylinders, theatre fire and electrical safety; X-rays, contrast media and imaging", "Learning: NAP 412 lesson; Categories: NAP 412; Learning: radiology"],
      ["NAP 413 Applied Pharmacology I", "Principles of pharmacology, drug actions, routes and calculations", "Learning: NAP 413 lesson; Categories: NAP 413; Learning: pharmacology; Calculators: doses, infusions"],
      ["NAP 414 Nursing Anaesthesia Practice ★", "Anaesthetic machine checks, airway equipment, induction, maintenance, recovery and handover", "Learning: NAP 414 lesson; Categories: NAP 414"],
    ] },

    { type: "h", text: "Clinical courses (NAP 421–425)" },
    { type: "table", head: ["Course", "Main content", "Study it in"], rows: [
      ["NAP 421 Applied Pharmacology II", "Induction agents, inhalational agents, opioids, muscle relaxants and reversal, local anaesthetics", "Learning: NAP 421 lesson; Categories: NAP 421; Learning: ICU pharmacology"],
      ["NAP 422 Chemical Pathology & Haematology", "Electrolytes, acid–base, blood tests, blood groups and transfusion, clotting", "Learning: NAP 422 lesson; Categories: NAP 422; Learning: ABG, transfusion/DIC; Calculators: ABG"],
      ["NAP 423 General Anaesthesia I ★", "Stages of anaesthesia, airway management, induction and maintenance, complications", "Learning: NAP 423 lesson; Categories: NAP 423"],
      ["NAP 424 Resuscitation & Intensive Care ★", "BLS/ALS, shock, sepsis, anaphylaxis, ventilation, fluids, ICU care", "Categories: NAP 424; Learning: Resuscitation & ICU lessons; Calculators"],
      ["NAP 425 Anaesthesia for Special Surgery I ★", "Emergency, obstetric and paediatric anaesthesia, with the medical conditions these patients bring", "Learning: NAP 425 lesson; Categories: NAP 425; Learning: Surgery lessons"],
    ] },

    { type: "h", text: "Advanced courses (NAP 430–433)" },
    { type: "table", head: ["Course", "Main content", "Study it in"], rows: [
      ["NAP 430 Applied Anatomy & Physiology II", "Further systems: kidney, liver, endocrine, nervous system", "Learning: NAP 430 lesson; Categories: NAP 430; Learning: kidney, liver, thyroid, diabetes"],
      ["NAP 431 Applied Pharmacology III", "Drugs in special situations, interactions, emergency drugs", "Learning: NAP 431 lesson; Categories: NAP 431; Learning: pharmacology"],
      ["NAP 432 General Anaesthesia II ★", "Difficult airway, regional anaesthesia, high-risk patients, critical incidents", "Learning: NAP 432 lesson; Categories: NAP 432"],
      ["NAP 433 Anaesthesia for Special Surgery II ★", "Anaesthesia for maxillofacial and dental, ENT (shared airway), neurosurgery and head injury, and other specialties", "Learning: NAP 433 lesson; Categories: NAP 433; Learning: Surgery lessons"],
    ] },

    { type: "h", text: "General courses" },
    { type: "table", head: ["Course", "Study it in"], rows: [
      ["GSM 410 Applied Microbiology", "Categories: GSM 410; Learning: infection control, antibiotics"],
      ["GSB 410 Applied Behavioural Science", "Categories: GSB 410; Learning: emotions and behaviour"],
      ["GSR 410 Research Methodology & Statistics", "Categories: GSR 410; Learning: Research lessons"],
      ["GSE 410 Ethico-Legal Issues", "Categories: GSE 410; Learning: ethics and law"],
      ["GSC 410 ICT & Nursing Informatics", "Categories: GSC 410; Learning: ICT"],
      ["GST 420 Principles of Management & Teaching", "Categories: GST 420; Learning: management lessons"],
    ] },

    { type: "tip", text: "**How to use it:** do a short Mock Exam in one course's category, read the explanations, then open the matching Learning lesson for the topics you missed. Clear your Wrong Answers list every day." },
    { type: "warn", text: "Pharmacology is spread over three courses (NAP 413, 421, 431) and comes up in almost every paper. Revise drug groups, doses and reversal agents regularly, not only before the exam." },
  ],
};

const SHARED_NOTE = "These lessons are shared with the Critical Care course and are on your syllabus too.";

export const ANAES_LEARNING_MODULES = [
  {
    id: "anaes-programme",
    featured: true,
    title: "Anaesthesia Nursing Programme",
    icon: "💉",
    description: "Start here: every course in your programme and where to practise it.",
    lessons: [ANAES_CURRICULUM_LESSON],
  },
  ANAES_ILLUSTRATED_MODULE,
  ANAES_ILLUSTRATED2_MODULE,
  {
    id: "anaes-courses-explained",
    featured: true,
    title: "Anaesthesia Courses Explained",
    icon: "🧑‍🏫",
    description: "One lesson for each NAP course: anatomy, fundamentals, physics, pharmacology, practice, chemical pathology, general anaesthesia I and II, and special surgery — every point in simple words with exam questions.",
    lessons: ANAES_COURSE_LESSONS,
  },
  { ...ANAES_NOTES1_MODULE, featured: true },
  { ...BEHAV_NOTES1_MODULE, featured: true },
  {
    id: "anaes-resus-icu",
    featured: true,
    title: "Resuscitation & Intensive Care (NAP 424)",
    icon: "🫀",
    description: `BLS, shock, sepsis, anaphylaxis, ABG, ventilation, fluids and emergencies. ${SHARED_NOTE}`,
    lessons: [BLS_LESSON, SHOCK_LESSON, SEPSIS_LESSON, ANAPHYLAXIS_LESSON, ABG_LESSON, IPPV_LESSON, WEANING_LESSON, CVP_LESSON, FLUIDS_LESSON, ASTHMA_ICU_LESSON, UNCONSCIOUS_LESSON, HAEM_LESSON, AKI_LESSON, POISONING_LESSON, PAEDS_EMERG_LESSON, PAED_DRUGS_LESSON, MEDSURG_EMERG_LESSON, PULMONARY_LESSON, CARDIAC_LESSON, NEURO_TEN_LESSON, CCN421_EXTRAS_LESSON],
  },
  {
    id: "anaes-pharmacology",
    title: "Pharmacology (NAP 413, 421, 431)",
    icon: "💊",
    description: `ICU drugs, inotropes, sedation, antibiotics. ${SHARED_NOTE}`,
    lessons: [ICU_PHARM_LESSON, ANTIBIOTIC_LESSON, ANTIMICROBIAL_SURG_LESSON],
  },
  {
    id: "anaes-surgery",
    title: "Surgical Patients (NAP 425, 433)",
    icon: "🏥",
    description: `Post-operative care and the surgical conditions you will anaesthetise for. ${SHARED_NOTE}`,
    lessons: [POSTOP_LESSON, CHEST_INJURY_LESSON, THORACOTOMY_LESSON, HTN_SURGERY_LESSON, BOWEL_LESSON, BURNS_LESSON, FRACTURE_TETANUS_LESSON, UROLOGY_LESSON, RENAL_TX_LESSON, DIABETES_LESSON, THYROID_LESSON, HEPATIC_LESSON, SURG_NUTRITION_LESSON, OBSTETRIC_EMERG_LESSON],
  },
  {
    id: "anaes-sciences",
    title: "Basic Sciences (NAP 410, 412, 430)",
    icon: "🔬",
    description: `Anatomy and physiology, and radiology. ${SHARED_NOTE}`,
    lessons: [KIDNEY_LESSON, SKIN_LESSON, RADIOLOGY_LESSON],
  },
  {
    id: "anaes-general",
    title: "General Courses (GS / GST)",
    icon: "📚",
    description: `Research, ethics and law, ICT, behaviour, infection control, management and teaching. ${SHARED_NOTE}`,
    lessons: [RESEARCH_HYP_LIT_LESSON, RESEARCH_ETHICS_REF_LESSON, ETHICS_LEGAL_LESSON, JUSTICE_LESSON, ICT_LESSON, EMOTIONS_LESSON, BARRIER_LESSON, NURSING_PROCESS_LESSON, SNL_LESSON, DELEGATION_LESSON, CONFLICT_LESSON],
  },
];
