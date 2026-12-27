// Learning modules for the General Nursing and Midwifery sites: their own
// lessons plus Critical Care lessons that are also on their syllabus.
import { GEN_LEARNING_MODULES } from "./genLessons.js";
import { MID_LEARNING_MODULES } from "./midLessons.js";
import { GEN_CLASS_NOTES_MODULE } from "./genClassNotes.js";
import { GEN_COURSES_MODULE } from "./genCurriculumCourses.js";
import { MID_RH_MODULE } from "./midRhLessons.js";
import { MID_POSTNATAL_NOTES_MODULE } from "./midPostnatalNotes.js";
import { GEN_COUNCIL_QA_MODULE, CQA_MIDWIFERY_LESSON } from "./genCouncilQaNotes.js";
import { MID_OSCE_PRACTICALS_MODULE } from "./midOscePracticals.js";
import { GEN_ILLUSTRATED_MODULE } from "./genIllustrated.js";
import { GEN_MENTAL_HEALTH_MODULE } from "./genMentalHealth.js";
import { GEN_MEDSURG_SYSTEMS_MODULE } from "./genMedSurgSystems.js";
import { GEN_ANATOMY_MODULE } from "./genAnatomy.js";
import { GEN_CHILD_HEALTH_MODULE } from "./genChildHealth.js";
import { MID_ILLUSTRATED2_MODULE } from "./midIllustrated2.js";
import { GEN_PHARMACOLOGY_MODULE } from "./genPharmacology.js";
import { GEN_MICROBIOLOGY_MODULE } from "./genMicrobiology.js";
import { GEN_NUTRITION_MODULE } from "./genNutrition.js";
import { GEN_COMMUNITY_MODULE } from "./genCommunity.js";
import { GEN_FOUNDATION_MODULE, GEN_EMERGENCY_MODULE, GEN_MANAGEMENT_MODULE } from "./genFoundations.js";
import { NURSING_THEORIES_LESSON, OBSTETRIC_EMERG_LESSON } from "../lessons/curriculumGaps2.js";
import { BLS_LESSON } from "../lessons/blsExplained.js";
import { SHOCK_LESSON } from "../lessons/shockExplained.js";
import { SEPSIS_LESSON } from "../lessons/sepsisExplained.js";
import { ANAPHYLAXIS_LESSON } from "../lessons/anaphylaxisExplained.js";
import { FLUIDS_LESSON, JUSTICE_LESSON } from "../lessons/cvpFluids.js";
import { HAEM_LESSON } from "../lessons/gapLessons.js";
import { POSTOP_LESSON } from "../lessons/postopComplications.js";
import { HTN_SURGERY_LESSON } from "../lessons/htnSurgery.js";
import { BOWEL_LESSON } from "../lessons/bowelObstruction.js";
import { BURNS_LESSON } from "../lessons/burnsExplained.js";
import { FRACTURE_TETANUS_LESSON } from "../lessons/fracturesTetanusOrtho.js";
import { DIABETES_LESSON } from "../lessons/diabetesIcu.js";
import { THYROID_LESSON } from "../lessons/thyroidDisease.js";
import { SURG_NUTRITION_LESSON } from "../lessons/surgicalNutrition.js";
import { SKIN_LESSON } from "../lessons/skinAnatomy.js";
import { RESEARCH_HYP_LIT_LESSON } from "../lessons/researchHypothesisLiterature.js";
import { RESEARCH_ETHICS_REF_LESSON } from "../lessons/researchEthicsReferences.js";
import { ETHICS_LEGAL_LESSON } from "../lessons/ethicsLegalExplained.js";
import { ICT_LESSON } from "../lessons/ictExplained.js";
import { EMOTIONS_LESSON } from "../lessons/emotionsBehaviour.js";
import { NURSING_PROCESS_LESSON } from "../lessons/nursingProcessPlanning.js";
import { SNL_LESSON, DELEGATION_LESSON } from "../lessons/snlDelegation.js";
import { BARRIER_LESSON, CONFLICT_LESSON } from "../lessons/barrierConflict.js";

const SHARED = "Shared with the Critical Care course and on your syllabus too.";

const MID_SECTION = MID_LEARNING_MODULES.find(m => m.id === "mid-core");

export const GEN_ALL_MODULES = [
  ...GEN_LEARNING_MODULES,
  GEN_ILLUSTRATED_MODULE,
  GEN_MENTAL_HEALTH_MODULE,
  GEN_MEDSURG_SYSTEMS_MODULE,
  GEN_ANATOMY_MODULE,
  GEN_CHILD_HEALTH_MODULE,
  { ...MID_ILLUSTRATED2_MODULE, id: "gen-mid-illustrated-2" },
  GEN_PHARMACOLOGY_MODULE,
  GEN_MICROBIOLOGY_MODULE,
  GEN_NUTRITION_MODULE,
  GEN_COMMUNITY_MODULE,
  GEN_FOUNDATION_MODULE,
  GEN_EMERGENCY_MODULE,
  GEN_MANAGEMENT_MODULE,
  { ...MID_SECTION, title: "Midwifery Section", icon: "🤰", featured: true,
    description: "Reproductive anatomy, antenatal care, labour, puerperium and breastfeeding, the newborn, complications, obstetric emergencies, family planning, drugs, maternal nutrition, the Labour Care Guide and the midwife's role." },
  MID_RH_MODULE,
  { ...MID_POSTNATAL_NOTES_MODULE, featured: true },
  { ...GEN_COUNCIL_QA_MODULE, featured: true },
  { ...MID_OSCE_PRACTICALS_MODULE, id: "gen-osce-practicals", featured: true },
  GEN_CLASS_NOTES_MODULE,
  GEN_COURSES_MODULE,
  { id: "gen-emergencies", title: "Emergencies & Acute Care", icon: "🚨",
    description: `Resuscitation, shock, sepsis, anaphylaxis, fluids and blood. ${SHARED}`,
    lessons: [BLS_LESSON, SHOCK_LESSON, SEPSIS_LESSON, ANAPHYLAXIS_LESSON, FLUIDS_LESSON, HAEM_LESSON, OBSTETRIC_EMERG_LESSON] },
  { id: "gen-medsurg-more", title: "Medical-Surgical Conditions in Depth", icon: "🩺",
    description: `Post-operative complications, hypertension, bowel obstruction, burns, fractures, diabetes, thyroid, nutrition and skin. ${SHARED}`,
    lessons: [POSTOP_LESSON, HTN_SURGERY_LESSON, BOWEL_LESSON, BURNS_LESSON, FRACTURE_TETANUS_LESSON, DIABETES_LESSON, THYROID_LESSON, SURG_NUTRITION_LESSON, SKIN_LESSON, BARRIER_LESSON] },
  { id: "gen-general", title: "Professional & General Courses", icon: "📚",
    description: `Nursing process and theories, management, research, ethics and law, computers and behavioural science. ${SHARED}`,
    lessons: [NURSING_PROCESS_LESSON, NURSING_THEORIES_LESSON, SNL_LESSON, DELEGATION_LESSON, CONFLICT_LESSON, RESEARCH_HYP_LIT_LESSON, RESEARCH_ETHICS_REF_LESSON, ETHICS_LEGAL_LESSON, JUSTICE_LESSON, ICT_LESSON, EMOTIONS_LESSON] },
];

export const MID_ALL_MODULES = [
  ...MID_LEARNING_MODULES,
  { ...GEN_ILLUSTRATED_MODULE, id: "mid-illustrated" },
  MID_ILLUSTRATED2_MODULE,
  { ...GEN_CHILD_HEALTH_MODULE, id: "mid-child-health" },
  MID_RH_MODULE,
  { ...MID_POSTNATAL_NOTES_MODULE, featured: true },
  { ...MID_OSCE_PRACTICALS_MODULE, id: "mid-osce-practicals", featured: true },
  { id: "mid-council-qa-review", title: "Midwifery Exam Q&A Review", icon: "📝", featured: true,
    description: "From your past-question books: high-yield midwifery facts for objective questions — pelvis and skull, pregnancy diagnosis, antenatal care, labour and the partograph, malpresentations, puerperium, the newborn, PPH, PAC and family planning.",
    lessons: [CQA_MIDWIFERY_LESSON] },
  { id: "mid-emergencies", title: "Emergencies & Acute Care", icon: "🚨",
    description: `Obstetric emergencies in critical care, resuscitation, shock, sepsis, anaphylaxis, fluids, blood transfusion and DIC. ${SHARED}`,
    lessons: [OBSTETRIC_EMERG_LESSON, BLS_LESSON, SHOCK_LESSON, SEPSIS_LESSON, ANAPHYLAXIS_LESSON, FLUIDS_LESSON, HAEM_LESSON] },
  { id: "mid-general", title: "Professional & General Courses", icon: "📚",
    description: `Nursing process, management, research, ethics and law, computers and behavioural science. ${SHARED}`,
    lessons: [NURSING_PROCESS_LESSON, SNL_LESSON, DELEGATION_LESSON, CONFLICT_LESSON, RESEARCH_HYP_LIT_LESSON, RESEARCH_ETHICS_REF_LESSON, ETHICS_LEGAL_LESSON, JUSTICE_LESSON, ICT_LESSON, EMOTIONS_LESSON, BARRIER_LESSON] },
];
