// Primary Health Care & Community Health (GNS 123, 213, 225, 313, 323):
// illustrated lessons explained point by point. Figures in src/data/cmFigures.jsx.

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "gen-cm-" + id, title, summary, minutes, blocks });

export const CM_PHC_LESSON = L("phc", "Primary health care and the Nigerian health system",
  "What PHC is, Alma-Ata and Astana, the components and principles of PHC, the three levels of the health system, the Ward Health System and the community health team. Drawn diagrams and exam questions.", 13, [
  E("Primary health care is essential health care, based on practical, scientifically sound and socially acceptable methods, made universally accessible to individuals and families in the community.",
    "This definition comes from the **Alma-Ata Declaration (1978)**, which aimed for \"Health for All by the year 2000\". The **Astana Declaration (2018)** renewed the commitment, linking PHC to Universal Health Coverage."),
  E("The components of PHC (Alma-Ata) are often remembered with the acronym ELEMENTS.",
    "**E**ducation on health problems, **L**ocally endemic disease control, **E**xpanded programme on immunisation, **M**aternal and child health and family planning, **E**ssential drugs, **N**utrition, **T**reatment of common diseases and injuries, **S**afe water and sanitation. Nigeria added mental health, oral health and others."),
  { type: "figure", name: "phcPrinciples", caption: "These principles guide how PHC is delivered." },
  { type: "figure", name: "healthLevels", caption: "Nigeria's three-tier system, with PHC as the foundation." },
  E("The Ward Health System makes the political ward the basic unit of PHC delivery.",
    "Each ward should have at least one functional PHC centre and a **Ward Development Committee** of community members who help plan, monitor and support services. **Primary Health Care Under One Roof (PHCUOR)** brings PHC management under one agency in each state."),
  E("The community health team includes nurses and midwives, community health officers, CHEWs, JCHEWs, environmental health officers and volunteers.",
    "Village health workers and traditional birth attendants link households to the health facility."),
  { type: "qa", items: [
    ["In what year was the Alma-Ata Declaration?", "**1978**."],
    ["Name three principles of PHC.", "**Equity, community participation, intersectoral collaboration** (also appropriate technology, prevention)."],
    ["Which level of government runs most PHC in Nigeria?", "**Local government (LGA)**, supported by state PHC boards."],
    ["What is the basic unit of the Ward Health System?", "The **political ward**."],
  ] },
]);

export const CM_EPI_LESSON = L("epidemiology", "Epidemiology and disease control",
  "Epidemiology terms, rates and ratios, epidemic, endemic and pandemic, levels of prevention, natural history of disease, surveillance and outbreak investigation. Drawn diagrams and exam questions.", 13, [
  E("Epidemiology is the study of the distribution and determinants of health and disease in populations, and its use to control health problems.",
    "It asks: who gets the disease, where, when, and why? The answers guide prevention."),
  E("Endemic means constantly present in an area; an epidemic is more cases than expected; a pandemic is an epidemic across many countries.",
    "Malaria is endemic in Nigeria; a cholera outbreak in one state is an epidemic; COVID-19 was a pandemic. **Sporadic** means occasional scattered cases."),
  { type: "figure", name: "epiRates", caption: "Know the numerator and denominator for each rate." },
  E("Incidence counts new cases; prevalence counts all existing cases.",
    "Prevalence ≈ incidence × duration. A disease that lasts long (HIV on treatment) has high prevalence even if new cases fall."),
  { type: "figure", name: "preventionLevels", caption: "Prevention can act before disease, early in disease, or after it." },
  E("Disease surveillance is the continuous collection, analysis and use of health data for action.",
    "Nigeria uses **IDSR** (Integrated Disease Surveillance and Response). Health workers report priority diseases to the LGA Disease Surveillance and Notification Officer (DSNO), who reports to the state and NCDC."),
  E("Outbreak investigation follows clear steps.",
    "Confirm the outbreak and diagnosis, define a case, find and count cases, describe them by time, place and person, form and test a hypothesis, put control measures in place, and communicate findings."),
  { type: "qa", items: [
    ["What is the difference between incidence and prevalence?", "Incidence = **new** cases; prevalence = **all existing** cases."],
    ["Define infant mortality rate.", "Deaths under **1 year** per **1,000 live births** in a year."],
    ["Immunisation is which level of prevention?", "**Primary** prevention."],
    ["What surveillance system does Nigeria use?", "**IDSR** (Integrated Disease Surveillance and Response)."],
  ] },
]);

export const CM_ENV_LESSON = L("environmental", "Environmental health: water, sanitation, waste and vectors",
  "Safe water supply and household treatment, excreta disposal and latrines, refuse disposal, housing, food hygiene and vector control. Drawn diagrams and exam questions.", 13, [
  E("Unsafe water, poor sanitation and poor hygiene cause most diarrhoeal disease, cholera, typhoid and worm infections.",
    "Hand washing with soap at critical times (after the toilet, before eating and preparing food, after changing a baby) is one of the most effective health actions."),
  { type: "figure", name: "waterTreatment", caption: "Safe water at home needs a safe source, treatment and safe storage." },
  E("Safe excreta disposal stops the faecal–oral spread of disease.",
    "Ventilated improved pit (VIP) latrines and pour-flush toilets reduce flies and smell. Latrines should be at least 30 metres from water sources and downhill. **Open defecation** spreads cholera, typhoid and worms.",
    "Support community-led total sanitation and help families build and use latrines."),
  E("Refuse should be stored in covered bins, collected regularly and disposed of by burial, burning or sanitary landfill.",
    "Open dumps breed flies and rats and block drains, causing flooding and mosquito breeding."),
  E("Food hygiene prevents food poisoning.",
    "Wash hands and utensils, cook food thoroughly, keep raw and cooked foods apart, keep food covered, eat food while hot, and use safe water. Food handlers should be screened and trained."),
  { type: "figure", name: "vectorControl", caption: "Breaking the vector's life cycle stops the disease." },
  { type: "qa", items: [
    ["How far should a latrine be from a water source?", "At least **30 metres**."],
    ["Name three ways to make water safe at home.", "**Boiling, chlorination, filtration** (also solar disinfection)."],
    ["Which vector spreads malaria?", "The female **Anopheles** mosquito."],
    ["What animal spreads Lassa fever?", "The **Mastomys** rat."],
  ] },
]);

export const CM_SPECIAL_LESSON = L("school-occupational-home", "School health, occupational health and home visiting",
  "The school health programme, occupational hazards and their prevention, home visiting and the nursing bag technique, and family health. Drawn diagram and exam questions.", 12, [
  E("The school health programme has five components: healthful school environment, school health services, health education, school feeding, and school–community relationships.",
    "Services include screening (vision, hearing, growth), first aid, immunisation, deworming and referral. Healthy schools need safe water, toilets for boys and girls, and a safe building."),
  E("Occupational health protects workers from hazards at work.",
    "Hazards are **physical** (noise, heat, radiation), **chemical** (pesticides, dust, solvents), **biological** (needlesticks, TB), **ergonomic** (lifting, poor posture) and **psychosocial** (stress, violence). Health workers are at risk of needlestick injuries, back injuries and burnout.",
    "Use PPE, safe lifting techniques, vaccination (hepatitis B), and report injuries."),
  { type: "figure", name: "homeVisit", caption: "Planning and good bag technique make home visits safe and useful." },
  E("The nursing bag technique prevents carrying infection from one home to another.",
    "Place the bag on a clean surface (paper or cloth), wash hands before taking items out, keep clean items separate from used ones, and clean the items before returning them to the bag."),
  E("The family is the basic unit of community care.",
    "Assess family structure, roles, resources, health practices and stress. Family health care includes antenatal and child care, family planning, care of the elderly and those with chronic illness."),
  { type: "qa", items: [
    ["Name three components of the school health programme.", "Healthful environment, health services, health education (also feeding, school–community links)."],
    ["Give an example of a biological occupational hazard for nurses.", "**Needlestick injury** (or TB exposure)."],
    ["Where should the nursing bag be placed in a home?", "On a **clean surface** covered with paper or cloth."],
    ["What is the basic unit of community health care?", "The **family**."],
  ] },
]);

export const GEN_COMMUNITY_MODULE = {
  id: "gen-community",
  title: "Primary Health Care & Community Health Explained",
  icon: "🏘️",
  featured: true,
  description: "Community health explained point by point with drawn diagrams: PHC and the Nigerian health system, epidemiology and disease control, environmental health, and school, occupational and home health care.",
  lessons: [CM_PHC_LESSON, CM_EPI_LESSON, CM_ENV_LESSON, CM_SPECIAL_LESSON],
};
