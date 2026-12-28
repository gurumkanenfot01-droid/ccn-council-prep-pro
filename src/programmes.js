// One codebase, one Supabase project, one site per nursing programme.
// Each Vercel project sets VITE_PROGRAMME to one of the ids below (no setting
// means Critical Care, the original app). Questions, study notes,
// subscriptions, results and the leaderboard are all tagged with this id, so
// programmes never mix.
//
// Ids match the Exam Room's specialty codes (ccn, anaes, periop, neph).
// `features` turns on screens that already have content for that programme;
// the rest stay hidden until content is added.

const CCN_FEATURES = { learning: true, osce: true, viva: true, examRoom: true, studyNotes: true, nurseTools: true };
const NEW_FEATURES = { learning: false, osce: false, viva: false, examRoom: false, studyNotes: false };
const OWN_FEATURES = { learning: true, osce: true, viva: true, examRoom: true, studyNotes: true, nurseTools: true };
// General Nursing & Midwifery: one app with its own Midwifery section.
const GEN_FEATURES = { ...OWN_FEATURES, midwifery: true, nurseTools: true };

export const PROGRAMMES = {
  ccn: { name: "Critical Care Nursing", short: "CCN", icon: "🫀", color: "#0B3C5D", bright: "#1479B8", unit: "Critical Care Unit", photos: [["/hero/ccn-2.jpg", "center 40%"], ["/hero/ccn-3.jpg", "center 35%"]], features: CCN_FEATURES },
  // Anaesthesia shares the airway, resuscitation and ICU content of OSCE, Viva and ICU Topics with Critical Care
  // (NAP 414, 423, 424). Its Study Notes come from supabase/seed_anaes_study_notes.sql.
  anaes: { name: "Anaesthesia Nursing", short: "Anaesthesia", icon: "💉", color: "#0E5566", bright: "#1C93A8", unit: "Anaesthetic room", photos: [["/hero/anaes-1.jpg", "center 35%"], ["/hero/anaes-2.jpg", "center 15%"]], features: CCN_FEATURES },
  // Perioperative: same screens as Critical Care; its Study Notes come from supabase/seed_periop_study_notes.sql.
  periop: { name: "Perioperative Nursing", short: "Perioperative", icon: "🏥", color: "#0D5E45", bright: "#1E9C6E", unit: "Operating theatre", photos: [["/hero/periop-1.jpg", "center 30%"], ["/hero/periop-3.jpg", "center 30%"], ["/hero/periop-4.jpg", "center 25%"]], features: CCN_FEATURES },
  neph: { name: "Nephrology Nursing", short: "Nephrology", icon: "🩺", color: "#6E2350", bright: "#B0407F", unit: "Dialysis unit", features: { ...NEW_FEATURES, examRoom: true } },
  onc: { name: "Oncology Nursing", short: "Oncology", icon: "🎗️", color: "#4A2F8A", bright: "#7E5BD0", unit: "Chemotherapy suite", photos: [["/hero/onc-1.jpg", "center 40%"]], features: { ...NEW_FEATURES, learning: true, osce: true, viva: true, examRoom: true, nurseTools: true } },
  // General (Basic) Nursing and Midwifery in one app (Basic Nursing curriculum, GNS codes) with a Midwifery section.
  gen: { name: "General Nursing & Midwifery", short: "Nursing & Midwifery", icon: "👩‍⚕️", color: "#8C2236", bright: "#D0455A", unit: "General ward", photos: [["/hero/gen-1.jpg", "center 30%"], ["/hero/gen-2.jpg", "center 25%"]], features: GEN_FEATURES },
  mid: { name: "Midwifery", short: "Midwifery", icon: "🤰", color: "#8E2A63", bright: "#D1508F", unit: "Labour ward", photos: [["/hero/gen-1.jpg", "center 30%"], ["/hero/gen-2.jpg", "center 25%"]], features: OWN_FEATURES },
  ae: { name: "Accident & Emergency Nursing", short: "A&E", icon: "🚑", color: "#9A2A0F", bright: "#E2582B", unit: "Emergency department", features: NEW_FEATURES },
  phn: { name: "Public Health Nursing", short: "Public Health", icon: "🏘️", color: "#2F5E1E", bright: "#5FA83A", unit: "Community outreach", features: NEW_FEATURES },
  paed: { name: "Paediatric Nursing", short: "Paediatric", icon: "🧸", color: "#A04A10", bright: "#F08A2E", unit: "Children’s ward", photos: [["/hero/paed-1.jpg", "center 30%"]], features: NEW_FEATURES },
  geri: { name: "Gerontology Nursing", short: "Gerontology", icon: "🧓", color: "#5E4426", bright: "#A97C45", unit: "Elderly care", features: NEW_FEATURES },
  psych: { name: "Psychiatric Nursing", short: "Psychiatric", icon: "🧠", color: "#33407A", bright: "#5A6FD0", unit: "Mental health unit", features: NEW_FEATURES },
};

export const PROGRAMME_ID = (() => {
  const id = String((import.meta.env && import.meta.env.VITE_PROGRAMME) || "ccn").trim().toLowerCase();
  return PROGRAMMES[id] ? id : "ccn";
})();

// Brand colours. Each programme has its own colour, picked for its field
// (Critical Care blue, theatre green, midwifery pink, ...). `color` is the
// deep shade used for text, buttons and highlights; `bright` is the lighter
// shade at the top of gradients. `photos` are real photos for the home
// banner ([file in public/hero, crop position]); one is shown per day, and
// programmes without photos show an illustration instead.
const hex = c => [1, 3, 5].map(i => parseInt(c.slice(i, i + 2), 16));
const mix = (a, b, t) => "#" + hex(a).map((v, i) => Math.round(v + (hex(b)[i] - v) * t).toString(16).padStart(2, "0")).join("").toUpperCase();
export function brandFor(id) {
  const p = PROGRAMMES[id] || PROGRAMMES.ccn;
  if (id === "ccn") return { main: "#0B3C5D", bright: "#1479B8", dark: "#082C45", deep: "#061F33", soft: "#EAF2F8", chip: "#9FD0FF", darkMain: "#4A9CD6", darkSoft: "#132B3E" };
  const { color: main, bright } = p;
  return {
    main, bright,
    dark: mix(main, "#000000", 0.28), deep: mix(main, "#000000", 0.55),
    soft: mix(main, "#FFFFFF", 0.91), chip: mix(bright, "#FFFFFF", 0.55),
    darkMain: mix(bright, "#FFFFFF", 0.22), darkSoft: mix(main, "#0B1420", 0.72),
  };
}

const base = PROGRAMMES[PROGRAMME_ID];
export const PROGRAMME = {
  id: PROGRAMME_ID,
  ...base,
  isCcn: PROGRAMME_ID === "ccn",
  brand: brandFor(PROGRAMME_ID),
  appName: `${base.short} Prep Pro`,          // header, e.g. "CCN Prep Pro", "Midwifery Prep Pro"
  fullName: `${base.short} Council Prep Pro`, // e.g. "CCN Council Prep Pro"
};

// Screens that need programme content stay hidden until that programme has it.
const VIEW_FEATURE = { midwifery: "midwifery", learning: "learning", notes: "studyNotes", osce: "osce", viva: "viva", topics: "osce", examroom: "examRoom", readiness: "nurseTools", drugs: "nurseTools", labs: "nurseTools", careplan: "nurseTools", glossary: "nurseTools", logbook: "nurseTools", badges: "nurseTools", focus: "nurseTools", drugcalc: "nurseTools", sbar: "nurseTools", qotd: "nurseTools", past: "nurseTools", certificate: "nurseTools", offline: "nurseTools", review: "nurseTools", weekly: "nurseTools", picquiz: "nurseTools", report: "nurseTools" };
export const viewEnabled = id => !VIEW_FEATURE[id] || PROGRAMME.features[VIEW_FEATURE[id]];
