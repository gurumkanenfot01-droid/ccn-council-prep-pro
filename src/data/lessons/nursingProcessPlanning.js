// Nursing process: care planning and implementation, explained from the lecture.
export const NURSING_PROCESS_LESSON = {
  id: "nursing-process-planning-implementation-explained",
  title: "Nursing process: planning, implementation and evaluation explained",
  summary: "Definition and questions of planning, prioritising with Maslow and ABCDE, SMART goals, independent/dependent/collaborative interventions, the Nigerian care-plan format with an ICU example, the implementation phase and evaluation (goal met, partly met, not met).",
  minutes: 14,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words**, with an ICU example. Writing a correct care plan is examined in both written and practical exams." },
    { type: "key", items: [["Nursing process steps", "assess, diagnose, plan, implement, evaluate"], ["Goals", "SMART"], ["Goal starts with", "\"The client will…\""], ["Care-plan columns", "diagnosis, objective, intervention, rationale, evaluation"]] },

    { type: "h", text: "1 · Planning" },
    { type: "explain", line: "Planning is the act of interpreting the facts and determining a line of action. Types: initial, ongoing and discharge planning.", simple: "**Initial** planning starts at admission; **ongoing** planning updates the plan as the patient changes; **discharge** planning prepares for needs at home." },
    { type: "explain", line: "Standard of practice: the registered nurse develops a collaborative plan using assessment data, diagnoses and goals, with evidence-based interventions customised to the patient, documented so the whole team has access for continuity of care.", simple: "Planning answers four questions: **What** will be done? **How**? **When**? **Who** will do it?" },
    { type: "steps", items: ["Prioritise problems/diagnoses.", "Formulate goals/desired outcomes.", "Select nursing interventions.", "Write the nursing care plan."] },

    { type: "h", text: "2 · Prioritising" },
    { type: "explain", line: "Life-threatening problems (loss of respiratory or cardiac function) have high priority. Maslow's hierarchy of needs and ABCDE guide priorities.", simple: "**Airway before breathing before circulation.** Physiological needs (oxygen, fluid, nutrition) come before safety, love, esteem and self-actualisation. In the ICU, \"ineffective airway clearance\" outranks \"anxiety\"." },
    { type: "explain", line: "Factors: the patient's health values and beliefs, the patient's own priorities, and the resources available (money, equipment, staff).", simple: "Involving the patient improves cooperation, even if their priority (e.g. seeing family) differs from yours." },

    { type: "h", text: "3 · Goals / desired outcomes" },
    { type: "explain", line: "Short-term goals are expected within hours to a day; long-term goals are for chronic problems.", simple: "Short-term: \"temperature down by 1 °C within 1 hour\". Long-term: \"patient will walk with a frame within 2 weeks\"." },
    { type: "explain", line: "A goal statement begins with \"the client will\", is derived from the nursing diagnosis, and is behavioural, realistic, measurable and time-bound (SMART).", simple: "**S**pecific, **M**easurable, **A**chievable, **R**ealistic, **T**ime-bound. Avoid vague words such as \"improve knowledge of nutrition\"." },
    { type: "tip", text: "**Bad goal:** \"Improve breathing.\" **Good goal:** \"The client will maintain SpO₂ ≥ 94% and a respiratory rate of 12–20/min within 2 hours of nursing intervention.\"" },

    { type: "h", text: "4 · Interventions" },
    { type: "table", head: ["Type", "Meaning", "ICU example"], rows: [
      ["Independent", "Based on the nurse's own knowledge and skills", "Positioning, oral care, turning, monitoring, emotional support"],
      ["Dependent", "On a prescriber's order or routine", "Giving prescribed drugs, IV fluids, diagnostic tests"],
      ["Collaborative", "With other team members", "Chest physiotherapy with the physiotherapist, feeding plan with the dietitian"],
    ] },
    { type: "explain", line: "A care plan is a written guide to the client's care: a blueprint containing independent, dependent and collaborative actions coordinated by the nurse, and the basis for implementation and evaluation.", simple: "In Nigeria the format has five columns:" },
    { type: "table", head: ["Nursing diagnosis", "Objective", "Intervention", "Scientific rationale", "Evaluation"], rows: [
      ["Hyperthermia related to the disease process evidenced by temperature of 40 °C", "Client's temperature will be reduced by 2 °C within 1 hour of nursing intervention", "Expose the patient; fan; tepid sponge PRN; monitor T, P, R, BP ¼-hourly and document; give prescribed antipyretic (e.g. paracetamol)", "Exposure and fanning lose heat by convection; tepid sponging by evaporation; antipyretics reset the hypothalamic set point; monitoring detects response", "Objective met: temperature 38 °C after 1 hour (or not met: continue, report)"],
    ] },

    { type: "h", text: "5 · Implementation" },
    { type: "explain", line: "Implementation is the action phase of the nursing process: the nurse performs, coordinates or delegates the planned care and documents it, adapted to the client within a holistic approach.", simple: "It is \"doing the plan\". It uses three kinds of skill together." },
    { type: "table", head: ["Skill", "Meaning", "Example: urinary catheterisation"], rows: [
      ["Cognitive (intellectual)", "Knowledge, critical thinking, creativity", "Knowing the steps and asepsis"],
      ["Interpersonal", "Comforting, advocating, counselling, referring", "Explaining and reassuring the patient"],
      ["Technical", "Manipulating equipment, injections, positioning", "Draping, inserting the catheter"],
    ] },
    { type: "steps", items: [
      "**Reassess the patient**: the intervention may no longer be needed.",
      "**Decide whether you need assistance** (e.g. turning a heavy patient).",
      "**Implement** the care, including delegated care.",
      "**Supervise delegated care**: the nurse remains responsible.",
      "**Document** the activities and the patient's response.",
    ] },
    { type: "list", items: [
      "Base care on scientific knowledge, research and standards (evidence-based).",
      "Understand every intervention; question any you do not understand.",
      "Adapt to the individual (beliefs, age, health, environment, values).",
      "Be holistic; teach, support and comfort; keep care safe.",
    ] },

    { type: "h", text: "6 · Evaluation phase" },
    { type: "explain", line: "Evaluation is the process of determining the extent to which the nursing actions achieved the desired outcomes of the care plan. It is ongoing, part of every phase, and is a form of reassessment.", simple: "Without evaluation the nurse cannot know whether the care worked or how to improve it." },
    { type: "explain", line: "Skills: observation, interviewing, record keeping and interpretation. Types: formative (short-term, during care, updating the plan as you go) and summative (final review of the whole plan against the objectives).", simple: "Formative evaluation is like checking a meal while cooking; summative is tasting the finished dish." },
    { type: "table", head: ["Goal: \"patient will gain 2 kg within 4 weeks\"", "Result after 4 weeks"], rows: [
      ["Gained 2 kg", "**Goal met**"],
      ["Gained 1 kg", "**Goal partially met**"],
      ["No gain or lost weight", "**Goal not met**"],
    ] },
    { type: "explain", line: "Reassessment changes or removes diagnoses, goals and actions, or alters priorities in light of new data; it finds errors in earlier phases and may lead to new diagnoses. This is why the nursing process is continuous.", simple: "Aims: reorder priorities and write new goals; check that adjusted goals are valid; spot goals that were met while the real problem remains; review partly met and unmet goals. Sign below each evaluation statement on the care plan." },
    { type: "explain", line: "Advantages of the nursing process: individualised care, job satisfaction and professional pride, decisions based on facts rather than routine, and a scientific basis for nursing.", simple: "It makes care planned and personal rather than routine." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate formative from summative evaluation.", "Formative evaluation judges care continuously as it is given and updates the plan; summative evaluation is the final review of the whole plan against the stated objectives."],
      ["State four advantages of the nursing process.", "Individualised care, job satisfaction and professional pride, decisions based on factual data rather than routine, a scientific basis for nursing practice."],
      ["Define planning in the nursing process and state the four questions it answers.", "The phase in which the nurse, with the client, sets priorities and goals and selects evidence-based interventions to prevent, reduce or resolve identified problems; it answers what, how, when and who."],
      ["List the phases of planning.", "Prioritise problems/diagnoses, formulate goals/desired outcomes, select nursing interventions, write the nursing care plan."],
      ["What factors influence the assignment of priorities?", "The patient's health values and beliefs, the patient's priorities, and resources available to the nurse and patient; life-threatening problems (ABC, Maslow's physiological needs) come first."],
      ["What does SMART stand for? Write a SMART goal for a patient with pain.", "Specific, Measurable, Achievable, Realistic, Time-bound. E.g. \"The client will report a pain score of 3/10 or less within 30 minutes of nursing intervention.\""],
      ["Differentiate independent, dependent and collaborative interventions with examples.", "Independent: nurse-initiated (positioning, mouth care). Dependent: on a prescriber's order (drugs, IV fluids). Collaborative: with other professionals (physiotherapy, dietetics)."],
      ["Describe the process of implementation.", "Reassess the patient, determine need for assistance, implement and delegate care, supervise delegated care, and document activities and responses."],
      ["Name the three skills used in implementation.", "Cognitive (intellectual), interpersonal and technical skills."],
    ] },
  ],
};
