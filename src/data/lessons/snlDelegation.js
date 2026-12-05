// Standardized nursing language (CCN 413) and the concept of delegation in nursing,
// explained from the handwritten SNL notes and the delegation lecture.
export const SNL_LESSON = {
  id: "standardized-nursing-language-explained",
  title: "Standardized nursing language (NANDA-I, NIC, NOC, ICNP) explained",
  summary: "Definition and history of SNL, NANDA-I and the four types of nursing diagnosis, NIC types, levels and domains, NOC and SMART outcomes, ICNP 7-axis model, CCC and NNN, uses, benefits and barriers.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Each line from your CCN 413 notes is followed by **what it means in simple words** with ICU examples." },
    { type: "key", items: [["NANDA formed", "1982 (USA and Canada)"], ["NANDA-I", "name from 2002"], ["NIC", "7 domains, 30 classes"], ["NOC", "540 outcomes, 7 domains, 34 classes"], ["ICNP", "ICN; 4,200+ terms, 7 axes"]] },

    { type: "h", text: "1 · What SNL is" },
    { type: "explain", line: "SNL is a structured, approved, commonly understood set of terms describing the clinical judgements in assessment (nursing diagnoses), interventions and outcomes, ensuring consistent, clear documentation and communication of nursing care, e.g. NANDA-I, NIC and NOC.", simple: "It is a **common dictionary for nurses**. When a nurse in Jos writes \"Ineffective airway clearance\", a nurse in Lagos or London understands exactly the same problem." },

    { type: "h", text: "2 · NANDA-I (nursing diagnoses)" },
    { type: "explain", line: "NANDA (North American Nursing Diagnosis Association) formed in 1982; in 1984 a review committee renamed \"patterns of unitary man\" as human response patterns (Gordon's work), now Taxonomy II. In 1990 nursing diagnosis was defined as a clinical judgement about individual, family or community responses to actual or potential health problems and life processes. It became NANDA International (NANDA-I) in 2002.", simple: "A **nursing diagnosis** describes the patient's **response** to illness (e.g. \"Acute pain\"), not the disease itself (e.g. \"appendicitis\" is a medical diagnosis)." },
    { type: "table", head: ["Type", "Meaning", "Example"], rows: [
      ["Actual (problem-focused)", "Problem present now, with signs and symptoms", "Ineffective breathing pattern related to pain, evidenced by reports of pain on inhalation"],
      ["Risk", "Not present yet, but risk factors make it likely", "Risk for infection related to immunosuppression"],
      ["Health promotion (wellness)", "Motivation to reach a higher level of well-being", "Readiness for enhanced coping/parenting/spiritual well-being"],
      ["Syndrome", "A cluster of diagnoses expected from a situation; one-part label", "Chronic pain syndrome, post-trauma syndrome, frail elderly syndrome"],
    ] },
    { type: "tip", text: "**PES format for an actual diagnosis:** **P**roblem + related to **E**tiology + evidenced by **S**igns/symptoms. A **risk** diagnosis has no \"evidenced by\" because the problem has not happened yet." },

    { type: "h", text: "3 · NIC (interventions)" },
    { type: "explain", line: "NIC (Nursing Interventions Classification) standardises the treatments and actions nurses perform to achieve patient goals.", simple: "Types: **preventive** (stop disease happening: vaccines, injury prevention, education) and **therapeutic** (treat disease that has started: treating infection, controlling TB, HIV, cancer, heart disease)." },
    { type: "table", head: ["Level", "Meaning"], rows: [
      ["Independent", "Done on the nurse's own judgement; personally accountable for acts and omissions"],
      ["Dependent", "Needs a physician's order (e.g. new medication)"],
      ["Interdependent (collaborative)", "Done with other members of the team"],
    ] },
    { type: "explain", line: "Care can be direct (time spent with the patient) or indirect (charting, documentation, talking with relatives or other providers without the patient participating).", simple: "Both count as nursing care: charting and talking to relatives are part of the job, not extra work." },
    { type: "explain", line: "NIC has 7 domains and 30 classes: basic physiological, complex physiological, behavioural (psychosocial), safety, family, health system, community.", simple: "The domains group interventions from the body's basic needs up to family, health system and community care." },

    { type: "h", text: "4 · NOC (outcomes)" },
    { type: "explain", line: "NOC (Nursing Outcomes Classification) standardises patient outcomes sensitive to nursing interventions, measured as physiological status, knowledge, self-management, satisfaction with care and symptom severity. It has 540 outcomes in 7 domains and 34 classes.", simple: "Every diagnosis needs outcomes written as **SMART** goals: Specific, Measurable, Achievable, Relevant, Time-bound." },
    { type: "warn", text: "Write outcomes as the **patient's response**, not a nursing action, using observable verbs (perform, identify, demonstrate, state). Avoid \"know\" or \"understand\". ✗ \"Nurse will teach insulin injection.\" ✓ \"Patient will demonstrate correct insulin self-injection by day 3.\"" },

    { type: "h", text: "5 · ICNP, CCC and NNN" },
    { type: "explain", line: "ICNP (International Classification for Nursing Practice), produced by the International Council of Nurses, is a standardised international cross-mapped terminology with over 4,200 terms organised on 7 axes.", simple: "You build a diagnosis by combining terms from different axes, e.g. **\"pain\"** (focus axis) + **\"chronic\"** (time axis) = **\"chronic pain\"**; \"intermittent acute pain in the right knee\"." },
    { type: "table", head: ["ICNP axis", "Examples"], rows: [
      ["Focus", "Medication, adherence, non-adherence, side effects, pain"],
      ["Judgement", "Actual, risk"],
      ["Means", "Treatment regimen, pill box, food"],
      ["Action", "Explaining, teaching, monitoring"],
      ["Client", "Patient, relatives (beneficiary)"],
      ["Time", "Duration (acute, chronic)"],
      ["Location", "Body site (e.g. right knee)"],
    ] },
    { type: "explain", line: "CCC (Clinical Care Classification) documents care across settings. NNN linkages connect NANDA-I, NIC and NOC, the three languages recognised by the American Nurses Association.", simple: "**NNN = Diagnosis (NANDA-I) → Intervention (NIC) → Outcome (NOC)**: the same order as the nursing process." },

    { type: "h", text: "6 · Uses, benefits and barriers" },
    { type: "list", items: [
      "**Consistency:** common language, less ambiguity between nurses, shifts and units.",
      "**Visibility:** shows nursing's unique contribution to patient health.",
      "**Efficiency:** better data for evaluation, research and electronic health records.",
      "**Communication and continuity** of care across settings and professionals.",
      "Applied throughout the nursing process; supports evidence-based care and accountability.",
      "Helps educators (curricula), administrators (staffing, equipment), researchers (cost and effectiveness) and discharge/referral planning; supports nursing informatics.",
    ] },
    { type: "table", head: ["Barrier", "Meaning"], rows: [
      ["Low adoption", "Lack of training or familiarity"],
      ["Documentation challenges", "Ongoing move from paper to electronic systems"],
      ["Fragmented systems", "No single universal language; terms must be mapped between systems"],
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define standardized nursing language and give four examples.", "A structured, approved, commonly understood set of terms describing nursing diagnoses, interventions and outcomes for consistent documentation and communication. Examples: NANDA-I, NIC, NOC, ICNP, CCC."],
      ["List and explain the four types of NANDA-I nursing diagnosis.", "Actual (problem present with signs and symptoms), risk (risk factors present, problem not yet), health promotion/wellness (readiness for enhanced well-being), syndrome (cluster of diagnoses from a situation, one-part label)."],
      ["Name the three levels of NIC interventions.", "Independent, dependent and interdependent (collaborative)."],
      ["Name the seven NIC domains.", "Basic physiological, complex physiological, behavioural, safety, family, health system and community."],
      ["What is ICNP and how is a diagnosis composed with it?", "The International Classification for Nursing Practice by the ICN, a cross-mapped terminology of 4,200+ terms on 7 axes; diagnoses are composed by combining terms, e.g. 'pain' (focus) + 'chronic' (time) = 'chronic pain'."],
      ["State five benefits and three barriers of SNL.", "Benefits: consistency, visibility of nursing, efficiency/data for research and EHRs, better communication and continuity, evidence-based care, accountability, curriculum and staffing planning. Barriers: low adoption/lack of training, documentation transition challenges, fragmented systems with no universal language."],
    ] },
  ],
};

export const DELEGATION_LESSON = {
  id: "delegation-in-nursing-explained",
  title: "Concept of delegation in nursing explained",
  summary: "Definition, authority-responsibility-accountability, the nursing chain of command, process, benefits, barriers on both sides, when to delegate and when not to, and guidelines for effective delegation.",
  minutes: 12,
  blocks: [
    { type: "p", text: "Each line from the management lecture is followed by **what it means in simple words** with ward and ICU examples." },
    { type: "key", items: [["Delegation", "assign responsibility + give authority, keep accountability"], ["Three elements", "authority, responsibility, accountability"], ["Delegator", "the one who delegates"], ["Delegatee", "the one who receives the task"]] },

    { type: "h", text: "1 · What delegation is" },
    { type: "explain", line: "Management is the ability to accomplish tasks through others. Delegation is the managerial process by which a manager assigns responsibility and gives authority to someone to act on their behalf while retaining accountability.", simple: "The ward manager cannot do everything. By delegating, they **share the work but not the final responsibility**: if a delegated task goes wrong, the manager is still answerable." },
    { type: "table", head: ["Element", "Meaning"], rows: [
      ["Authority", "The right given to the other person to act and decide"],
      ["Responsibility", "The duties that must be done to complete the task; taken over by the subordinate"],
      ["Accountability", "Answering for actions and decisions; in modern management, shared by delegator and delegatee"],
    ] },
    { type: "warn", text: "**Watch the terms:** the notes reverse them. The **delegator** is the person who delegates (gives the task); the **delegatee** (delegate) is the person who receives it." },
    { type: "explain", line: "Nursing chain of command: HOD Nursing → Directors (Training, Clinical, Administration) → Unit Coordinators → Unit In-charge → Unit Nurse.", simple: "Delegation normally flows **down** this line." },

    { type: "h", text: "2 · The process" },
    { type: "steps", items: [
      "Identify the responsibility and task to assign.",
      "Set a standard of performance (what \"done well\" looks like).",
      "Select a competent, trustworthy subordinate.",
      "Make sure they are willing to accept the task.",
      "Transfer the necessary authority and define the task clearly (vagueness destroys delegation).",
      "Establish a feedback (report-back) system.",
    ] },
    { type: "tip", text: "**The five rights of delegation:** right **task**, right **circumstance**, right **person**, right **direction/communication**, right **supervision/evaluation**." },

    { type: "h", text: "3 · Benefits and barriers" },
    { type: "list", items: [
      "Frees the manager for higher-value tasks and reduces work overload.",
      "Empowers subordinates: better decisions, job satisfaction, skill development; prepares future leaders.",
      "Faster decisions on the spot; new ideas; absences are covered more easily.",
    ] },
    { type: "table", head: ["Manager's barriers", "Subordinate's barriers"], rows: [
      ["Lack of trust in subordinates (\"I can do it better\")", "Fear of criticism for mistakes"],
      ["Fear of losing position or losing a good subordinate to promotion", "Lack of motivation"],
      ["Belief the blame will fall on them", "Incentive does not balance the risk"],
      ["\"Quicker to do it myself\"", "Close supervision style"],
      ["Need to be needed; fear of not getting credit", "Not given the whole task"],
    ] },

    { type: "h", text: "4 · When to delegate and when not" },
    { type: "table", head: ["Delegate when", "Do not delegate when"], rows: [
      ["The subordinate has the ability and skills", "No one is capable of the task"],
      ["The manager is unavailable (indisposed)", "The task is too sensitive (e.g. confidential discipline matters)"],
      ["", "It is incompatible with the subordinate's duties or training (scope of practice)"],
    ] },
    { type: "explain", line: "Delegation must stay within the delegatee's scope of practice.", simple: "In the ICU, a registered nurse may delegate turning or bed-making to a care assistant, but **not** assessment, drug calculation, IV drug administration or evaluation of care.", nurse: "Always check the delegatee's competence, give clear instructions, and follow up. You remain accountable for the decision to delegate." },

    { type: "h", text: "5 · Guidelines for effective delegation" },
    { type: "list", items: [
      "Remove fear and frustration; create a confident atmosphere.",
      "Let go: allow freedom to choose methods.",
      "Trust subordinates; allow mistakes and treat them as training opportunities.",
      "Recognise and reward managers who delegate and develop staff.",
      "Listen and support: tell people **what** to do, not **how**.",
      "Decide who should do it and which tasks to delegate; give feedback.",
      "You cannot delegate authority you do not have (Bentley, 1979).",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define delegation.", "The managerial process by which a manager assigns responsibility and gives authority to another to act on their behalf while retaining accountability."],
      ["Explain the three factors on which delegation depends.", "Authority (power given to act), responsibility (duties to complete the task, taken by the subordinate) and accountability (answering for actions, shared by delegator and delegatee)."],
      ["Outline the process of delegation.", "Identify the task, set performance standards, select a competent subordinate, ensure willingness, transfer authority with a clearly defined task, and establish feedback."],
      ["List five barriers to delegation.", "Lack of trust in subordinates, fear of job insecurity, fear of losing competent staff, belief the manager will be blamed, belief it is quicker to do it oneself, need to be needed, fear of not getting credit; subordinates' fear of criticism and lack of motivation."],
      ["When should a nurse manager not delegate?", "When no one is capable, the task is too sensitive, or it is incompatible with the subordinate's duties or training."],
      ["State five benefits of delegation.", "Frees the manager for higher-value tasks, reduces overload, empowers and develops subordinates, prepares future leaders, faster decisions, new ideas, absences covered."],
    ] },
  ],
};
