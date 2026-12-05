// Research methods: hypotheses, research questions, variables, literature review and research design,
// explained line by line from the NSS407 module and the research lecture notes.
export const RESEARCH_HYP_LIT_LESSON = {
  id: "research-hypothesis-literature-explained",
  title: "Research: hypotheses, variables and literature review explained",
  summary: "Hypothesis types, research questions, independent/dependent/extraneous variables, functions, techniques and common faults of a literature review, and research design.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Each line from your research notes is followed by **what it means in simple words**, using one example study throughout: **diabetic patients not following their diet**." },
    { type: "key", items: [["Hypothesis", "a prediction to be tested"], ["Research question", "a question to be answered"], ["Independent variable", "the cause (manipulated)"], ["Dependent variable", "the effect (measured)"], ["Null hypothesis (H₀)", "no difference, no relationship"]] },

    { type: "h", text: "1 · Hypotheses" },
    { type: "explain", line: "A hypothesis is a scientific guess or predictive statement made by the researcher which will be tested after data collection. It predicts or explains relationships between two or more variables.", simple: "A hypothesis is an **educated prediction** written as a statement, e.g. \"Diabetic patients who receive dietary counselling will comply better with their diet.\" The study then tests whether it is true." },
    { type: "explain", line: "Importance: advances knowledge by confirming or refuting theory; suggests new observations; links logical reasoning to science; focuses the research on one or two variables; allows empirical testing; gives specific data for acceptance or rejection.", simple: "A hypothesis **focuses** the study: it tells you exactly what to measure and what statistical test to use." },
    { type: "explain", line: "Characteristics: clear and concise; few variables (usually two or more); predicts a relationship between them; suited to explanatory and experimental studies.", simple: "A good hypothesis is short, testable and names the variables." },
    { type: "table", head: ["Type", "What it says", "Example"], rows: [
      ["Directional", "States the expected **direction** of the relationship", "Patients who receive counselling will comply **better** than those who do not"],
      ["Non-directional", "States that a relationship exists, not its direction", "Dietary counselling is **related** to compliance"],
      ["Null (statistical) H₀", "States **no** difference or relationship", "There is **no difference** in compliance between counselled and non-counselled patients"],
    ] },
    { type: "explain", line: "If your prediction is correct you reject the null hypothesis and accept the alternative (research) hypothesis; if not, you accept the null.", simple: "Statistics tests the **null** hypothesis. Rejecting the null supports your research hypothesis. The alternative hypothesis (H₁) is the same as the research hypothesis." },

    { type: "h", text: "2 · Research questions" },
    { type: "explain", line: "A research question concerns the variables under study and their relationships; it can only be answered after data collection and analysis.", simple: "Same purpose as a hypothesis, but written as a **question** and answered less rigorously (simple statistics such as percentages)." },
    { type: "explain", line: "Characteristics: clear and specific, interrogative, usually in the present tense, contain one or more variables, suited to exploratory and descriptive studies, realistic and linked to the objectives.", simple: "Use research questions when you are **describing** or exploring; use hypotheses when you are **testing** a cause-effect relationship." },
    { type: "table", head: ["Kind of question", "Example"], rows: [
      ["Descriptive", "Why are the diabetic patients refusing the dietary regimen? What foods are acceptable to them?"],
      ["Relational", "Is non-compliance related to the time of the meals?"],
      ["Causal", "Is non-compliance due to absence of dietary counselling before the regimen?"],
    ] },

    { type: "h", text: "3 · Variables" },
    { type: "explain", line: "A variable is any entity that can take on different values, e.g. age, sex, weight, education, experience, socio-economic status, state of health.", simple: "If it can **vary** from person to person, it is a variable." },
    { type: "figure", name: "variables", caption: "The independent variable is the cause; the dependent variable is the effect; extraneous variables must be controlled." },
    { type: "explain", line: "Independent variable: manipulated by the researcher; the cause, stimulus or treatment. Dependent variable: expected to change when the independent variable is introduced; the effect or result.", simple: "Example from the notes: does the **teaching method** (independent) affect **students' performance** (dependent)?\n💡 Trick: the dependent variable **depends** on the independent one." },
    { type: "explain", line: "Extraneous variables are not of interest but can affect the results if not controlled.", simple: "In the diet study, a patient's **income** could affect what they eat regardless of counselling. Control it by matching groups, randomisation or measuring it." },

    { type: "h", text: "4 · Literature review" },
    { type: "explain", line: "A literature review is a search for, and evaluation of, information on the topic. It relates the research to what has already been done, from the earliest works to the most recent.", simple: "It shows **what is already known**, what is still unknown (the gap), and where your study fits. It also acknowledges earlier researchers and criticises their work fairly." },
    { type: "list", items: [
      "**Functions:** shows materials are available; avoids duplication and identifies new areas; helps choose and narrow the topic.",
      "**Purposes:** familiarises the researcher with existing work; finds suitable tools (questionnaires, tests); identifies important variables and refines the hypothesis; sharpens the problem statement; establishes the significance and theoretical framework; puts the study in perspective.",
    ] },
    { type: "table", head: ["Technique", "Meaning"], rows: [
      ["Searching", "Looking purposefully for relevant information (library, journals, databases)"],
      ["Documentation", "Citing every statement taken from another author"],
      ["Coding", "Numbering the references so they can be found and presented logically"],
      ["Extraction", "Pulling out sections for quotation, especially direct quotes"],
    ] },
    { type: "explain", line: "Criteria for a good review: identify key words and concepts; consult preliminary sources (indexes, abstracts, catalogues) and main sources (textbooks, theses, journals, conference papers); locate the actual texts; make notes; compile a report.", simple: "Today most searching starts with online databases such as Google Scholar, PubMed and African Journals Online. The hypotheses or research questions decide what literature you review." },
    { type: "warn", text: "**Common faults in a literature review:** leaves out landmark studies; uses outdated material; narrow perspective; just describes findings without criticism; does not relate the material to the present study; poorly organised; mixes relevant and irrelevant material; written only for specialists; unrelated to the problem." },

    { type: "h", text: "5 · Research design" },
    { type: "explain", line: "Research design is the plan or strategy chosen to accomplish the research problem, aims, objectives and test hypotheses: the operational blueprint, decided before data are collected.", simple: "It is the **architect's plan** for the study: who will be studied, how they will be chosen, what tools will be used, and how data will be collected and analysed. It must be practical within the time, money and data available." },
    { type: "tip", text: "**Remember the harmony:** problem → objectives → research questions/hypotheses → literature review → design → data → conclusion must all match each other." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define a hypothesis and state four importance of hypotheses.", "A scientific guess or predictive statement about the relationship between two or more variables, tested after data collection. Importance: advances knowledge, suggests new observations, focuses research on specific variables, allows empirical testing, provides specific data for acceptance or rejection."],
      ["Differentiate directional, non-directional and null hypotheses with examples.", "Directional states the direction of the relationship (counselled patients comply better); non-directional states a relationship exists (counselling is related to compliance); null states no difference/relationship (no difference in compliance between counselled and non-counselled)."],
      ["Differentiate a hypothesis from a research question.", "A hypothesis is a predictive statement tested statistically, used in explanatory/experimental studies; a research question is an interrogative statement answered with simpler analysis, used in exploratory/descriptive studies."],
      ["Define independent, dependent and extraneous variables with examples.", "Independent: manipulated cause (teaching method). Dependent: measured effect (students' performance). Extraneous: uncontrolled factors that could affect results (prior knowledge, income) and must be controlled."],
      ["State five purposes of a literature review.", "Familiarise with existing research; locate tools and instruments; identify variables and refine hypotheses; sharpen the problem statement; establish significance/theoretical framework; avoid duplication; put the study in perspective."],
      ["List five common deficiencies in literature reviews.", "Excludes landmark studies; outdated materials; narrow perspective; descriptive and uncritical; not related to the present study; poorly organised; does not separate relevant from irrelevant material."],
      ["Define research design.", "The plan or strategy (operational blueprint) the researcher chooses to answer the research problem, achieve the objectives and test hypotheses, decided before data collection."],
    ] },
  ],
};
