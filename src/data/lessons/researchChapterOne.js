// Research: writing chapter one (background, problem, objectives, scope, operational definitions)
// and hypothesis testing, explained from the handwritten ICU programme lecture notes.
export const RESEARCH_CH1_LESSON = {
  id: "research-chapter-one-hypothesis-testing-explained",
  title: "Research: chapter one and hypothesis testing explained",
  summary: "Background of the study, statement of the problem, goals and objectives, scope, delimitation and limitations, operational definitions, importance and characteristics of hypotheses, types of relationship and hypothesis testing.",
  minutes: 16,
  blocks: [
    { type: "p", text: "These handwritten notes cover **chapter one** of a research project and more on hypotheses. Each line is followed by **what it means in simple words**, using an ICU-friendly example: **parents not giving their children polio drops** (the lecturer's example)." },
    { type: "key", items: [["Chapter 1 parts", "background, problem, objectives, significance, scope, definitions"], ["Objectives", "usually 4 – 5"], ["Objective verbs", "determine, identify, describe, find out, explain"], ["Null rejected", "a real difference/relationship exists"]] },

    { type: "h", text: "1 · Background of the study" },
    { type: "explain", line: "After identifying the problem and topic, the researcher gives the antecedent of the problem: what observation or experience caught their attention and raised questions.", simple: "Tell the story of **why** you chose the topic. Show how serious it is (use statistics, e.g. deaths or numbers affected) and link it to existing knowledge and theory." },

    { type: "h", text: "2 · Statement of the problem" },
    { type: "explain", line: "What exactly is the problem you are trying to solve? Define it explicitly, clarify and delineate it, and say how it presents itself.", simple: "Give it a clear **scope**. E.g. \"road accidents in Jos\" must say which vehicles (motorcycles, keke napep, cars). Narrow it to something researchable; discuss it with colleagues or your supervisor." },
    { type: "explain", line: "The key variables must be clearly stated, in either interrogative or declarative form.", simple: "• **Interrogative:** \"Does cigarette smoking cause lung cancer?\"\n• **Declarative:** \"The purpose of this research is to investigate the relationship between cigarette smoking and lung cancer.\"" },

    { type: "h", text: "3 · Goals and objectives" },
    { type: "explain", line: "Goals are broad statements of desired conditions. Objectives are the specific ends the researcher wants to achieve: well focused, achievable, in line with the purpose and the problem; usually 4 or 5.", simple: "**Goal (broad):** \"to identify the factors militating against parents' adherence to polio drops for their children.\"\n**Objectives (specific):** \"to **determine** parents' knowledge of polio\", \"to **identify** cultural beliefs about the vaccine\", \"to **find out** the distance to the immunisation centre\"." },
    { type: "tip", text: "**Start each objective with an action verb:** to determine, to find out, to identify, to describe, to explain, to clarify." },

    { type: "h", text: "4 · Scope, delimitation and limitations" },
    { type: "explain", line: "Scope and delimitation set the boundary of the study: sample size, geographical coverage, operational definitions and basic assumptions.", simple: "**Delimitation** = what you **chose** to include, e.g. \"mothers of under-fives attending JUTH immunisation clinic, January–March\"." },
    { type: "explain", line: "Limitations are unavoidable conditions outside your control, e.g. faulty measurements and other compromises to internal and external validity.", simple: "**Limitation** = what **restricted** you, e.g. \"some respondents could not read the questionnaire\"." },

    { type: "h", text: "5 · Operational definitions" },
    { type: "explain", line: "Key variables and terms used in the study should be clearly identified, defined and related to the study to avoid misinterpretation (Afolabi, 1979).", simple: "Define terms **as you use them in your study**, not just from the dictionary. E.g. \"**Adherence**: a child receiving all scheduled oral polio doses on the immunisation card by 14 weeks.\"" },
    { type: "explain", line: "Needed when a concept has more than one meaning, or when a term is used in a special or exclusive way.", simple: "\"Knowledge\" could mean many things; say how you will measure it (e.g. a score of 7 or more out of 10 = good knowledge)." },

    { type: "h", text: "6 · More on hypotheses" },
    { type: "explain", line: "A researcher imagines possible solutions and makes assumptions; these imagined solutions, tested one after the other, are hypotheses. A hypothesis is a testable proposition predicting a relationship between two or more variables (Asika 1991; Bailey 1994; Babbie 1979).", simple: "A hypothesis is an **intelligent guess** aimed at solving the problem, tested with rigorous statistics, showing a relationship between variables that can be observed." },
    { type: "list", items: [
      "**Importance:** pinpoints the problem; establishes which facts are relevant; determines the research design and statistical tools; provides explanation; gives a framework for conclusions; stimulates further research.",
      "**Characteristics:** clear and concise; few variables; predicts a (causal) relationship; mostly for experimental and explanatory studies; testable/verifiable; **value-free** (the researcher's biases must not influence the results).",
    ] },
    { type: "table", head: ["Relationship", "Meaning", "Example"], rows: [
      ["Cause and effect", "When X occurs, Y follows, consistently and close in time", "Giving oxygen raises SpO₂"],
      ["Association", "X and Y occur together; helpful for prediction but weak for diagnosis", "Chronic smoking is associated with lung cancer; heavy drinking with liver cirrhosis"],
    ] },
    { type: "explain", line: "Should all research have a hypothesis? No. Descriptive studies can use research questions instead; hypotheses are needed mainly for explanatory studies (Suleiman, 1988).", simple: "A survey describing nurses' knowledge needs **research questions**; an experiment testing whether a teaching programme improves knowledge needs a **hypothesis**." },

    { type: "h", text: "7 · Hypothesis testing" },
    { type: "explain", line: "Hypothesis testing is a rule that specifies, for each possible set of observed values, whether to accept or reject the hypothesis. Every hypothesis must be subjected to rigorous statistical testing on empirical evidence.", simple: "We always test the **null hypothesis (H₀: no difference)**.\n• If the difference in the data is **too large to be due to chance** (usually p < 0.05) → **reject H₀** and accept the alternative: a real difference exists.\n• If the difference **could be due to chance** → **fail to reject (accept) H₀**: no real difference shown." },
    { type: "warn", text: "The handwritten notes word this step in a confusing way. Remember the simple rule: **rejecting the null means a real effect; accepting the null means any difference is probably due to chance (sampling error).**" },
    { type: "explain", line: "A research question is an interrogative statement about the research problem that can be answered with simple statistics; it breaks the problem into specifics, guides data collection and prevents collecting irrelevant data.", simple: "Questions that are simple and direct invite clear answers and show exactly what data are needed." },

    { type: "h", text: "8 · Formulating and evaluating hypotheses" },
    { type: "explain", line: "Definitions: a prediction or conjectural statement made in advance of data collection about what can be expected under given conditions (Asika, 1991); a statement of specific expectation derived from theory (Babbie, 1979); a conjectural, testable statement of the relationship between two variables (Obioma, 1977).", simple: "From all the definitions: a hypothesis is an **intelligent guess**, aimed at **solving a problem**, **testable** by statistics, showing a **relationship between two or more variables**." },
    { type: "explain", line: "The problem statement identifies the phenomenon; the hypothesis predicts how the phenomena are related, linking independent and dependent variables. It must be clearly stated, relate two or more variables, be specific about direction and conditions, be testable and be value-free.", simple: "Example (directional): \"Students who read novels have a better command of English than those who do not.\" Example (null): \"There is no difference in examination performance between students taught by lecture and by discovery methods.\"" },
    { type: "table", head: ["Criteria for evaluating a hypothesis (Obioma, 1987)", "Common deficiencies"], rows: [
      ["Clearly shows the relationship between variables", "Unrelated to the conceptual framework, problem and objectives"],
      ["Uses appropriate testing techniques", "Weakly stated"],
      ["Is in operational terms", "Left out of the proposal"],
      ["Is testable and verifiable; clearly worded", "Non-operational (cannot be measured)"],
      ["Comprehensive enough to cover all sub-problems", ""],
    ] },
    { type: "explain", line: "Points to consider: collect enough quantitative data on each variable (an untestable hypothesis should be discarded) and use appropriate statistics: correlation (relationship between two variables), Student's t-test (difference between two means), chi-square (observed vs expected frequencies).", simple: "Quick guide:\n• **Is there a relationship?** → correlation.\n• **Are two group averages different?** → t-test.\n• **Do counts/categories differ from what is expected?** → chi-square.\nDescriptive studies may test hypotheses without statistics, but interpretation is then more subjective. Some studies combine hypotheses with research questions." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["State four criteria for evaluating a research hypothesis.", "Clearly shows the relationship between variables; uses appropriate testing techniques; stated in operational terms; testable and verifiable; clearly worded; covers all sub-problems."],
      ["Which statistical tests are used for (a) relationship between two variables, (b) difference between two means, (c) observed vs expected frequencies?", "(a) Correlation, (b) Student's t-test, (c) chi-square test."],
      ["List the components of chapter one of a research project.", "Background of the study, statement of the problem, objectives (and research questions/hypotheses), significance of the study, scope and delimitation, operational definition of terms."],
      ["What should the background of a study contain?", "The antecedent of the problem: what observation or experience raised the researcher's interest, the seriousness of the problem with statistics, and how it fits existing knowledge and theory."],
      ["Differentiate a goal from an objective, with examples.", "A goal is a broad statement of the desired outcome (to identify factors affecting adherence to polio immunisation); objectives are specific, achievable actions to reach it (to determine parents' knowledge of polio; to identify cultural beliefs)."],
      ["Differentiate delimitation from limitation.", "Delimitation is the boundary the researcher deliberately sets (sample, place, time, variables); limitations are unavoidable conditions beyond the researcher's control that affect validity (e.g. faulty instruments, non-response)."],
      ["What is an operational definition and when is it needed?", "A definition of a key term as it is used and measured in the study; needed when a term has more than one meaning or is used in a special way, to avoid misinterpretation."],
      ["State five characteristics of a good hypothesis.", "Clear and concise; contains few variables; predicts a relationship (direction); testable/verifiable; value-free; mostly applicable to experimental/explanatory studies."],
      ["Differentiate cause-and-effect from association relationships.", "Cause and effect: X consistently produces Y within a short interval (predictive and causal). Association: X and Y occur together (e.g. smoking and lung cancer) and help prediction but do not prove causation."],
      ["If a study rejects the null hypothesis, what does it mean?", "The observed difference/relationship is statistically significant (unlikely to be due to chance), so the alternative (research) hypothesis is accepted."],
    ] },
  ],
};
