// One codebase, one Supabase project, one site per nursing programme.
// Each Vercel project sets VITE_PROGRAMME to one of the ids below (no setting
// means Critical Care, the original app). Questions, study notes,
// subscriptions, results and the leaderboard are all tagged with this id, so
// programmes never mix.
//
// Ids match the Exam Room's specialty codes (ccn, anaes, periop, neph).
// `features` turns on screens that already have content for that programme;
// the rest stay hidden until content is added.

const CCN_FEATURES = { learning: true, osce: true, viva: true, examRoom: true, studyNotes: true };
const NEW_FEATURES = { learning: false, osce: false, viva: false, examRoom: false, studyNotes: false };
const OWN_FEATURES = { learning: true, osce: true, viva: true, examRoom: false, studyNotes: true };
// General Nursing & Midwifery: one app with its own Midwifery section.
const GEN_FEATURES = { ...OWN_FEATURES, midwifery: true };

export const PROGRAMMES = {
  ccn: { name: "Critical Care Nursing", short: "CCN", icon: "🫀", features: CCN_FEATURES },
  // Anaesthesia shares the airway, resuscitation and ICU content of OSCE, Viva and ICU Topics with Critical Care
  // (NAP 414, 423, 424). Its Study Notes come from supabase/seed_anaes_study_notes.sql.
  anaes: { name: "Anaesthesia Nursing", short: "Anaesthesia", icon: "💉", features: CCN_FEATURES },
  // Perioperative: same screens as Critical Care; its Study Notes come from supabase/seed_periop_study_notes.sql.
  periop: { name: "Perioperative Nursing", short: "Perioperative", icon: "🏥", features: CCN_FEATURES },
  neph: { name: "Nephrology Nursing", short: "Nephrology", icon: "🩺", features: { ...NEW_FEATURES, examRoom: true } },
  onc: { name: "Oncology Nursing", short: "Oncology", icon: "🎗️", features: NEW_FEATURES },
  // General (Basic) Nursing and Midwifery in one app (Basic Nursing curriculum, GNS codes) with a Midwifery section.
  gen: { name: "General Nursing & Midwifery", short: "Nursing & Midwifery", icon: "👩‍⚕️", features: GEN_FEATURES },
  mid: { name: "Midwifery", short: "Midwifery", icon: "🤰", features: OWN_FEATURES },
  ae: { name: "Accident & Emergency Nursing", short: "A&E", icon: "🚑", features: NEW_FEATURES },
  phn: { name: "Public Health Nursing", short: "Public Health", icon: "🏘️", features: NEW_FEATURES },
  paed: { name: "Paediatric Nursing", short: "Paediatric", icon: "🧸", features: NEW_FEATURES },
  geri: { name: "Gerontology Nursing", short: "Gerontology", icon: "🧓", features: NEW_FEATURES },
  psych: { name: "Psychiatric Nursing", short: "Psychiatric", icon: "🧠", features: NEW_FEATURES },
};

export const PROGRAMME_ID = (() => {
  const id = String((import.meta.env && import.meta.env.VITE_PROGRAMME) || "ccn").trim().toLowerCase();
  return PROGRAMMES[id] ? id : "ccn";
})();

const base = PROGRAMMES[PROGRAMME_ID];
export const PROGRAMME = {
  id: PROGRAMME_ID,
  ...base,
  isCcn: PROGRAMME_ID === "ccn",
  appName: `${base.short} Prep Pro`,          // header, e.g. "CCN Prep Pro", "Midwifery Prep Pro"
  fullName: `${base.short} Council Prep Pro`, // e.g. "CCN Council Prep Pro"
};

// Screens that need programme content stay hidden until that programme has it.
const VIEW_FEATURE = { midwifery: "midwifery", learning: "learning", notes: "studyNotes", osce: "osce", viva: "viva", topics: "osce", examroom: "examRoom" };
export const viewEnabled = id => !VIEW_FEATURE[id] || PROGRAMME.features[VIEW_FEATURE[id]];
