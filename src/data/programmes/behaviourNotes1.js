// "Behaviour, Crisis & Clinical Teaching": lessons written from the general
// course lecture notes — crisis intervention and the concepts of behaviour,
// emotion, attitude, motivation and intelligence; health and illness
// behaviour; and clinical teaching. Shown in the Perioperative and Anaesthesia apps.

const L = (id, title, summary, minutes, blocks) => ({ id: "behav-n1-" + id, title, summary, minutes, blocks });

export const BH1_CRISIS = L("crisis-intervention", "Crisis and crisis intervention",
  "What a crisis is and how it differs from stress, characteristics, maturational, situational and adventitious crises, phases, signs, goals, principles and steps of crisis intervention, techniques and the nurse's role.", 11, [
  { type: "p", text: "A **crisis** (Greek *krisis* — a decisive turning point) is a sudden event or situation that **upsets a person's psychological balance and exceeds their usual coping ability**. Taylor (1982) described it as a state of **disequilibrium** when an event meets coping mechanisms that are **inadequate** for its demands." },
  { type: "list", items: [
    "**Crisis vs stress**: stress is ongoing pressure that people usually cope with; a crisis is a period of **severe disorganisation** because usual coping or resources have **failed**",
    "The final event may be **minor** — \"the last straw\" after a series of stressors",
    "A crisis is **self-limiting**, usually resolving (well or badly) within about **4–6 weeks** — a window when people are most open to help",
    "Characteristics: **sudden onset**, perceived as **threatening**, anxiety or fear, **helplessness**, coping overwhelmed",
  ] },
  { type: "table", head: ["Type", "Meaning", "Examples"], rows: [
    ["**Maturational (developmental)**", "Normal **transition points** in growth and development that need new roles and behaviour", "Adolescence, marriage, **parenthood**, **retirement**, ageing"],
    ["**Situational (accidental)**", "Sudden, unexpected **personal** traumatic event affecting identity and roles", "**Job loss**, serious accident, **death of a spouse**, exam failure, birth of a child with a disability, **diagnosis of a serious illness**, emergency surgery"],
    ["**Adventitious (social)**", "Rare, unanticipated events **outside** the person affecting many people, with multiple losses", "**Natural disasters, fires, floods, war**, terrorism, epidemics"],
  ] },
  { type: "list", items: [
    "Phases (crisis theory): **exposure to a stressor → rising anxiety → attempts to cope → breakdown in functioning** if unresolved",
    "Without help: **depression, substance abuse, suicidal behaviour**, post-traumatic stress",
    "Signs — emotional: anxiety, anger, hopelessness; behavioural: withdrawal, aggression, crying; physical: insomnia, palpitations, fatigue",
  ] },
  { type: "h", text: "Crisis intervention" },
  { type: "p", text: "A **short-term, goal-directed** process that helps the person regain emotional balance and coping. **Goal: return to at least the pre-crisis level of functioning** and prevent long-term harm." },
  { type: "list", items: [
    "Goals: reduce anxiety, **ensure safety**, support problem-solving, strengthen coping",
    "Principles: **immediate action**, **active listening**, empathy, non-judgemental attitude, **focus on the present problem** (here and now), encourage expression of feelings",
  ] },
  { type: "steps", items: [
    "**Assessment** — identify the precipitating event, **assess risk of suicide or violence**, the person's perception, support systems and usual coping",
    "**Planning** — realistic goals; **safety first**",
    "**Intervention** — emotional support, explore solutions, **mobilise resources** (family, friends, community)",
    "**Evaluation** — check improvement; refer if needed",
  ] },
  { type: "list", items: [
    "Techniques: therapeutic communication, **clarification**, reality orientation, relaxation, referral to support systems",
    "Nurse's role: early identification, emotional support, **patient safety**, communicating with the family, **referral** to mental health professionals, documentation. In theatre: relatives of trauma victims, patients told of cancer or amputation, staff after a death on the table",
  ] },
]);

export const BH1_BEHAVIOUR = L("behaviour-emotion-motivation", "Human behaviour, emotion, attitude, motivation and intelligence",
  "Behaviour and its types, instinct, emotion and its theories (James-Lange, Cannon-Bard, Schachter-Singer), attitude and its components, motivation (intrinsic and extrinsic, Maslow), intelligence including emotional intelligence, and why they matter in nursing.", 9, [
  { type: "key", items: [
    ["**Human behaviour**", "The way a person acts or responds to internal and external stimuli — shaped by biological, psychological, social and cultural factors"],
    ["Instinct and behaviour", "Instinct gives the basic drive; environment and learning shape how it is expressed (fear → running or seeking help)"],
  ] },
  { type: "table", head: ["Type of behaviour", "Meaning"], rows: [
    ["**Overt**", "Observable actions — crying, shouting, speaking"],
    ["**Covert**", "Internal — thinking, feeling"],
    ["Conscious", "Intentional actions"],
    ["Unconscious", "Automatic or reflex responses"],
  ] },
  { type: "h", text: "1 · Emotion" },
  { type: "p", text: "**Emotion** is a complex state with a **subjective feeling**, **physical changes** (heart rate, sweating) and a **behavioural reaction** (crying, smiling). Positive: happiness, love, hope. Negative: anger, fear, anxiety, sadness. Emotional balance supports mental health." },
  { type: "table", head: ["Theory", "Idea"], rows: [
    ["**James-Lange**", "The **body reacts first**; emotion is our perception of that reaction (\"we are afraid because we tremble\")"],
    ["**Cannon-Bard**", "Emotion and bodily response happen **at the same time**, both triggered by the thalamus"],
    ["**Schachter-Singer** (two-factor)", "Emotion = **physical arousal + cognitive label** (interpretation of the situation)"],
  ] },
  { type: "h", text: "2 · Attitude" },
  { type: "list", items: [
    "A **learned** tendency to respond **positively or negatively** to a person, object or situation",
    "Three components (**ABC**): **affective** (feelings), **behavioural** (actions), **cognitive** (beliefs)",
    "Formed by family, culture, education, experience and media — and can be **changed** by education and awareness",
  ] },
  { type: "h", text: "3 · Motivation" },
  { type: "list", items: [
    "The **internal drive** that directs behaviour towards a goal — it answers \"**why** do people behave as they do?\"",
    "**Intrinsic**: from within (studying out of interest). **Extrinsic**: external rewards (studying to pass exams, salary, praise)",
    "**Maslow's hierarchy**: physiological → safety → love and belonging → esteem → **self-actualisation**; lower needs first",
  ] },
  { type: "h", text: "4 · Intelligence" },
  { type: "list", items: [
    "The ability to **learn, reason, solve problems and adapt** to new situations",
    "Types: intellectual (**IQ**), **emotional (EQ)** — understanding and managing one's own and others' emotions, social, practical",
    "**Emotional intelligence** is especially valuable in nursing — calming anxious patients, managing difficult behaviour, teamwork and conflict",
  ] },
]);

export const BH1_HEALTH_BEHAVIOUR = L("health-illness-behaviour", "Health behaviour and illness behaviour",
  "Health behaviour and its types (preventive, promotive, protective), illness behaviour, influencing factors and culture, the Health Belief Model with examples, Suchman's stages of illness, Parsons' sick role, and nursing implications.", 9, [
  { type: "p", text: "**Health behaviour** is action taken **while feeling well** to maintain health, prevent illness or detect it early — it is **proactive** (exercise, balanced diet, vaccination, screening)." },
  { type: "table", head: ["Type", "Meaning", "Examples"], rows: [
    ["**Preventive**", "Avoid disease or detect it early", "Vaccination, cancer screening, handwashing"],
    ["**Promotive**", "Enhance health and quality of life", "Exercise, adequate sleep, balanced diet"],
    ["**Protective**", "Reduce exposure to harm", "Seatbelts, condoms, not smoking, helmets"],
  ] },
  { type: "p", text: "**Illness behaviour** is how people respond when they **notice symptoms** — how they interpret them, decide whether they are ill and whether to seek care: ignoring symptoms, **self-treatment**, asking family, **traditional healers**, or professional care. It varies widely even with the same symptoms." },
  { type: "list", items: [
    "Influences: **culture and beliefs** (biomedical vs spiritual causes, traditional remedies, attitudes to pain, trust in health workers), **education and health literacy**, **socio-economic status**, family and social support, past experiences, **access and cost**",
    "Understanding these helps nurses **avoid judgement** and give patient-centred, culturally sensitive care, which improves adherence",
  ] },
  { type: "h", text: "1 · Health Belief Model" },
  { type: "table", head: ["Component", "Meaning", "Example"], rows: [
    ["**Perceived susceptibility**", "Belief about one's **risk**", "\"I could get diabetes — it runs in my family\""],
    ["**Perceived severity**", "Belief about how **serious** it is", "Uncontrolled diabetes can cause stroke or kidney failure"],
    ["**Perceived benefits**", "Belief that the action **will help**", "Taking medicine will control blood sugar"],
    ["**Perceived barriers**", "Obstacles — cost, pain, side effects, distance, fear", "\"The clinic is too far and expensive\""],
    ["**Cues to action**", "Triggers", "Symptoms, a nurse's advice, a relative's illness, a campaign"],
    ["**Self-efficacy**", "Confidence in one's ability to act", "A recovering drug user believing they can resist triggers"],
  ] },
  { type: "h", text: "2 · Models of illness behaviour" },
  { type: "steps", items: [
    "**Suchman's stages**: 1 experiencing symptoms",
    "2 assuming the **sick role**",
    "3 **seeking professional care** (medical care contact)",
    "4 becoming a **dependent patient**",
    "5 **recovery or rehabilitation** — not everyone follows these stages in order",
  ] },
  { type: "table", head: ["Parsons' sick role — rights", "Responsibilities"], rows: [
    ["**Exemption from normal social roles** (work, duties)", "**Want to get well**"],
    ["**Not held responsible** for being ill", "**Seek competent medical help** and **cooperate with treatment**"],
  ] },
  { type: "list", items: [
    "Some patients reject the sick role (refuse rest) or misuse it (secondary gain), which slows recovery",
    "Nursing: assess beliefs and perceptions, identify barriers, give clear understandable teaching, encourage adherence, respect culture, build trust",
  ] },
]);

export const BH1_CLINICAL_TEACHING = L("clinical-teaching", "Clinical teaching",
  "Definition and purposes, principles, choosing methods, classroom vs clinical teaching, models, the clinical teaching methods (bedside clinic, nursing rounds, reports, care conferences, demonstration, care study, process recording, laboratory, assignment, field trip), the clinical learning cycle and the clinical instructor's roles and responsibilities.", 13, [
  { type: "p", text: "**Clinical teaching** is individual or group teaching of nursing students **in the clinical area** by nurse educators, staff and managers. It **translates theory into practice** — intellectual and psychomotor skills for patient-centred, quality care." },
  { type: "list", items: [
    "Purposes: holistic individualised care; **technical competence**; practise procedures; collect and analyse data; **communication and interpersonal skills**; high standards and independence; **cognitive, affective and psychomotor** skills; diagnostic procedures; health education skills",
    "Principles: reflect real professional practice; a climate of **mutual trust and respect**; focus on essential knowledge, skills and attitudes",
    "Choosing a method: fits the **objectives**, follows principles of learning, suits the students' ability, available resources and the teacher's skill",
  ] },
  { type: "table", head: ["Classroom teaching", "Clinical teaching"], rows: [
    ["Large group", "**Small group**"],
    ["No patient focus", "**Patient-focused**"],
    ["Knowledge and theory", "**Application** of knowledge, clinical reasoning"],
    ["High teacher : student ratio", "Low teacher : student ratio"],
    ["Students often passive", "Students **active**, more interactive"],
  ] },
  { type: "list", items: [
    "Models: **traditional** (faculty supervises a group), **preceptor** (one-to-one with an experienced staff nurse), **associate/partnership** (school and hospital share teaching)",
    "Good clinical teachers: group and supervision skills, **clinical competence**, knowledge, clear organisation, **enthusiasm**",
  ] },
  { type: "h", text: "1 · Clinical teaching methods" },
  { type: "table", head: ["Method", "What it is", "Notes"], rows: [
    ["**Bedside clinic**", "Group studies a patient's problems at the bedside (or in a conference room)", "Signs and symptoms, nursing problems solved; links theory and reality — may distress the patient (consent, privacy)"],
    ["**Nursing round**", "Tour of patients' bedsides by a small group (**no more than 7–8**) for learning; **instructional** or **information-giving** rounds", "Real patients reinforce theory; needs careful planning; small groups only"],
    ["**Nursing (shift) report**", "Written or oral summary of care given", "Clear, concise, organised, with **date, time, people, situation and signature**; continuity between shifts — wrong data misleads"],
    ["**Nursing care conference**", "**Group** or **individual** problem-solving discussion about patients students care for", "Builds critical thinking and confidence; time-consuming; conflicts of opinion"],
    ["**Demonstration**", "Teaching by **exhibition and explanation**; **planned** or unplanned", "Uses the senses, links theory and practice, trains observation; students then **re-demonstrate**"],
    ["**Nursing care study**", "Intensive study of **one patient** from admission to discharge", "Teaches the problem-solving (nursing process) approach; becomes reference material"],
    ["**Process recording**", "**Verbatim written record** of a nurse–patient interaction and the nurse's thoughts", "Improves communication and observation; supervised analysis"],
    ["**Laboratory (skills lab)**", "Practice in a **controlled setting without a real patient**", "Safe preparation for real practice; needs budget and equipment"],
    ["**Nursing assignment**", "Students allocated patients or tasks by **functional, team or case** method", "Functional = tasks (e.g. all drugs); team = a team cares for a group; case = one nurse for one patient from admission to discharge"],
    ["**Field trip**", "Organised educational visit with clear objectives", "Motivating, breaks monotony; costly, safety concerns, wasteful if poorly planned; write a report afterwards"],
  ] },
  { type: "steps", items: [
    "**Clinical learning cycle**: preparatory theory",
    "Laboratory practice",
    "**Briefing** (pre-clinical conference)",
    "Clinical practice",
    "**Debriefing** (post-clinical conference)",
    "Follow-up evaluation",
  ] },
  { type: "h", text: "2 · The clinical instructor" },
  { type: "list", items: [
    "Roles: **supporter, facilitator, challenger, manager, coordinator, observer, evaluator** (and expert role model)",
    "Responsibilities: set objectives and standards; **develop evaluation tools**; prepare the **master rotation plan**; prepare the clinical area and keep equipment working; **demonstrate procedures and have students re-demonstrate**; supervise and guide; motivate; maintain discipline and **student records**; hold individual conferences; supervise ward teaching, case studies and health talks; help with teaching plans; take part in faculty meetings",
  ] },
  { type: "tip", text: "In theatre, clinical teaching happens during **scrubbing, set-ups, counts and positioning** — the instructor demonstrates, the student re-demonstrates under supervision, and learning is consolidated at the debrief." },
]);

export const BEHAV_NOTES1_MODULE = {
  id: "behav-teaching-notes-1", title: "Behaviour, Crisis & Clinical Teaching", icon: "🧠",
  description: "Crisis intervention, behaviour, emotion, attitude, motivation and intelligence, health and illness behaviour (Health Belief Model, sick role) and clinical teaching methods.",
  lessons: [BH1_CRISIS, BH1_BEHAVIOUR, BH1_HEALTH_BEHAVIOUR, BH1_CLINICAL_TEACHING],
};
