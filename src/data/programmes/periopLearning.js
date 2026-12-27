// Learning for the Perioperative Nursing site: the programme map, new theatre
// nursing lessons (periopLessons.js), and existing Anaesthesia and Critical
// Care lessons that are also on the perioperative syllabus.
import { PERIOP_CURRICULUM_LESSON, PERIOP_COURSE_LESSONS } from "./periopLessons.js";
import { PERIOP_CLASS_NOTES_LESSONS } from "./periopClassNotes.js";
import { PERIOP_NOTES2_MODULE } from "./periopNotes2.js";
import { PERIOP_NOTES3_MODULE } from "./periopNotes3.js";
import { PERIOP_NOTES4_MODULE } from "./periopNotes4.js";
import { PERIOP_ILLUSTRATED_MODULE } from "./periopIllustrated.js";
import { PERIOP_ILLUSTRATED2_MODULE } from "./periopIllustrated2.js";
import { ANAES_NOTES1_MODULE } from "./anaesNotes1.js";
import { BEHAV_NOTES1_MODULE } from "./behaviourNotes1.js";
import { PREOP_PREP_LESSON, THEATRE_MGMT_LESSON, INSTRUMENTS_DECON_LESSON, SUTURES_HAEMOSTASIS_LESSON, POSITIONING_LESSON, DIATHERMY_FIRE_LESSON } from "./periopDepth1.js";
import { LAPAROSCOPY_LESSON, THEATRE_EMERGENCIES_LESSON, FLUIDS_BLOOD_LESSON, PAIN_PONV_LESSON, SPECIALTY_DEPTH_LESSON, LEGAL_DOC_LESSON } from "./periopDepth2.js";
import { NAP410_430_LESSON, NAP413_431_LESSON, NAP414_LESSON, NAP421_LESSON, NAP422_LESSON, NAP423_LESSON, NAP432_LESSON, NAP425_LESSON, NAP433_LESSON } from "./anaesLessons.js";
import { PULMONARY_LESSON, CARDIAC_LESSON, CCN421_EXTRAS_LESSON, OBSTETRIC_EMERG_LESSON, NURSING_THEORIES_LESSON } from "../lessons/curriculumGaps2.js";
import { BLS_LESSON } from "../lessons/blsExplained.js";
import { SHOCK_LESSON } from "../lessons/shockExplained.js";
import { SEPSIS_LESSON } from "../lessons/sepsisExplained.js";
import { ANAPHYLAXIS_LESSON } from "../lessons/anaphylaxisExplained.js";
import { CVP_LESSON, FLUIDS_LESSON, JUSTICE_LESSON } from "../lessons/cvpFluids.js";
import { HAEM_LESSON } from "../lessons/gapLessons.js";
import { ICU_PHARM_LESSON } from "../lessons/icuPharmacology.js";
import { ANTIMICROBIAL_SURG_LESSON } from "../lessons/antimicrobialSurgery.js";
import { POSTOP_LESSON } from "../lessons/postopComplications.js";
import { CHEST_INJURY_LESSON } from "../lessons/chestInjuryLecture.js";
import { THORACOTOMY_LESSON } from "../lessons/thoracotomyIcu.js";
import { HTN_SURGERY_LESSON } from "../lessons/htnSurgery.js";
import { BOWEL_LESSON } from "../lessons/bowelObstruction.js";
import { BURNS_LESSON } from "../lessons/burnsExplained.js";
import { FRACTURE_TETANUS_LESSON } from "../lessons/fracturesTetanusOrtho.js";
import { UROLOGY_LESSON } from "../lessons/urologyIcu.js";
import { URO_TRAUMA_LESSON } from "../lessons/urologicalTrauma.js";
import { RENAL_TX_LESSON } from "../lessons/renalSurgeryTransplant.js";
import { DIABETES_LESSON } from "../lessons/diabetesIcu.js";
import { THYROID_LESSON } from "../lessons/thyroidDisease.js";
import { SURG_NUTRITION_LESSON } from "../lessons/surgicalNutrition.js";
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

const SHARED = "Shared with the Critical Care and Anaesthesia courses and on your syllabus too.";

export const PERIOP_LEARNING_MODULES = [
  { id: "periop-programme", featured: true, title: "Perioperative Nursing Programme", icon: "🏥",
    description: "Start here: every course in your programme and where to practise it.", lessons: [PERIOP_CURRICULUM_LESSON] },
  PERIOP_ILLUSTRATED_MODULE,
  PERIOP_ILLUSTRATED2_MODULE,
  { id: "periop-courses-explained", featured: true, title: "Theatre Nursing Explained", icon: "🧑‍🏫",
    description: "Principles and practice, sterilisation, PACU, general surgery, orthopaedic/maxillofacial/eye/ENT, obstetric and gynaecological, specialty surgery, and occupational health — every point in simple words with exam questions.",
    lessons: PERIOP_COURSE_LESSONS },
  { id: "periop-in-depth", featured: true, title: "Theatre Nursing in Depth", icon: "🔎",
    description: "Pre-operative preparation, theatre management, instruments and decontamination, sutures and haemostasis, positioning, diathermy and fire, laparoscopy, theatre emergencies, fluids and blood, pain and PONV, specialty surgery, and documentation and law.",
    lessons: [PREOP_PREP_LESSON, THEATRE_EMERGENCIES_LESSON, POSITIONING_LESSON, INSTRUMENTS_DECON_LESSON, SUTURES_HAEMOSTASIS_LESSON, DIATHERMY_FIRE_LESSON, LAPAROSCOPY_LESSON, FLUIDS_BLOOD_LESSON, PAIN_PONV_LESSON, SPECIALTY_DEPTH_LESSON, THEATRE_MGMT_LESSON, LEGAL_DOC_LESSON] },
  { id: "periop-class-notes", featured: true, title: "Class Notes Explained", icon: "📝",
    description: "ENT, gynaecological and obstetric surgery, neurosurgery, paediatric surgery and spina bifida, cleft lip/palate and the eye, orthopaedics, colour coding and ergonomics, written from your class notes. Practise them in Categories.",
    lessons: PERIOP_CLASS_NOTES_LESSONS },
  { ...PERIOP_NOTES2_MODULE, featured: true },
  { ...PERIOP_NOTES3_MODULE, featured: true },
  { ...PERIOP_NOTES4_MODULE, featured: true },
  { ...ANAES_NOTES1_MODULE, featured: true },
  { ...BEHAV_NOTES1_MODULE, featured: true },
  { id: "periop-anaesthesia", featured: true, title: "Anaesthesia for Theatre Nurses (PAN 412, 414)", icon: "💉",
    description: `Anaesthetic drugs, machine and airway, general and regional anaesthesia, RSI, difficult airway, special surgery. ${SHARED}`,
    lessons: [NAP414_LESSON, NAP421_LESSON, NAP413_431_LESSON, NAP423_LESSON, NAP432_LESSON, NAP425_LESSON, NAP433_LESSON] },
  { id: "periop-surgical", title: "Surgical Patients", icon: "🩺",
    description: `Post-operative complications and the surgical conditions you will nurse. ${SHARED}`,
    lessons: [POSTOP_LESSON, BOWEL_LESSON, HTN_SURGERY_LESSON, CHEST_INJURY_LESSON, THORACOTOMY_LESSON, FRACTURE_TETANUS_LESSON, BURNS_LESSON, UROLOGY_LESSON, URO_TRAUMA_LESSON, RENAL_TX_LESSON, THYROID_LESSON, DIABETES_LESSON, SURG_NUTRITION_LESSON, OBSTETRIC_EMERG_LESSON] },
  { id: "periop-emergencies", title: "Emergencies in Theatre", icon: "🚨",
    description: `Resuscitation, shock, sepsis, anaphylaxis, fluids, blood transfusion, chest and heart problems, emergency procedures. ${SHARED}`,
    lessons: [BLS_LESSON, SHOCK_LESSON, ANAPHYLAXIS_LESSON, SEPSIS_LESSON, FLUIDS_LESSON, CVP_LESSON, HAEM_LESSON, PULMONARY_LESSON, CARDIAC_LESSON, CCN421_EXTRAS_LESSON, ICU_PHARM_LESSON] },
  { id: "periop-sciences", title: "Basic Sciences & Infection (PON 411, GSM 402)", icon: "🔬",
    description: `Anatomy and physiology, chemical pathology, skin, radiology, antibiotics and barrier nursing. ${SHARED}`,
    lessons: [NAP410_430_LESSON, NAP422_LESSON, SKIN_LESSON, RADIOLOGY_LESSON, ANTIMICROBIAL_SURG_LESSON, BARRIER_LESSON] },
  { id: "periop-general", title: "General Courses", icon: "📚",
    description: `Nursing process and theories, management, research, ethics and law, computers and behavioural science. ${SHARED}`,
    lessons: [NURSING_PROCESS_LESSON, NURSING_THEORIES_LESSON, SNL_LESSON, DELEGATION_LESSON, CONFLICT_LESSON, RESEARCH_HYP_LIT_LESSON, RESEARCH_ETHICS_REF_LESSON, ETHICS_LEGAL_LESSON, JUSTICE_LESSON, ICT_LESSON, EMOTIONS_LESSON] },
];
