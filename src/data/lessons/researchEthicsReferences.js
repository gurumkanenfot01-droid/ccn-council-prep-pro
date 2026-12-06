// Research: ethics of nursing research (NSS407 Module 3 Unit 3 + lecture notes), quantitative methods,
// discussion, references and appendix, and the NMCN format for writing and scoring research projects.
export const RESEARCH_ETHICS_REF_LESSON = {
  id: "research-ethics-references-nmcn-format-explained",
  title: "Research: ethics, references and the NMCN project format explained",
  summary: "Ethical principles (autonomy, beneficence, justice), Nuremberg Code, Belmont Report and Helsinki Declaration, protecting subjects' rights, quantitative research, writing the discussion, references vs bibliography, APA and numbering systems, appendix, and the NMCN chapter-by-chapter marking scheme.",
  minutes: 20,
  blocks: [
    { type: "p", text: "This brings together your printed NSS407 unit on research ethics, the handwritten research-method notes and the NMCN format for writing and scoring research projects. The marking scheme tells you exactly where the marks are." },
    { type: "key", items: [["Belmont principles", "autonomy, beneficence, justice"], ["Helsinki Declaration", "WMA, 1964"], ["Referencing style", "APA 7th edition"], ["Book/journal currency", "books ≤ 10 years, journals ≤ 5 years"], ["Abstract", "≤ 300 words"]] },

    { type: "h", text: "1 · Ethics in nursing research" },
    { type: "explain", line: "Research ethics are rules that make research credible and acceptable to the subjects and to any authority that may use the findings. Major issues: safety of subjects, informed consent, privacy and confidentiality.", simple: "Every study has the potential to harm. Ethics protects the participants and gives the research a sound scientific basis." },
    { type: "explain", line: "These principles come from the Belmont Report (USA, three principles), the Nuremberg Code (after experiments in Nazi Germany) and the Declaration of Helsinki (World Medical Association, 1964, Helsinki, Finland; amended many times).", simple: "**Nuremberg Code:** directives on human experimentation, especially voluntary consent and subjects' welfare. **Helsinki Declaration:** the wellbeing of the human subject must come **before** the interests of science and society." },
    { type: "warn", text: "One handwritten note places the Helsinki Declaration in Norway: it was adopted in **Helsinki, Finland**, in 1964." },
    { type: "table", head: ["Principle", "Meaning", "Rights involved (Polit & Hungler)"], rows: [
      ["Autonomy / respect for human dignity", "Subjects decide freely after full information; participation is voluntary", "Right to self-determination; right to full disclosure"],
      ["Beneficence", "Do good and minimise risk and harm", "Freedom from harm and exploitation; benefit; risk-benefit ratio"],
      ["Justice", "Fair, equitable selection and treatment", "Right to fair treatment; right to privacy"],
    ] },
    { type: "list", items: [
      "**Consent and honesty:** subjects know what the study involves (consent form with details, risks, benefits) and may **withdraw at any time without penalty**.",
      "**Confidentiality and privacy:** information is not disclosed; names and identifiers are excluded (anonymity).",
      "**Dignity and welfare:** protect from harm, unnecessary risk, physical or mental discomfort.",
      "**Vulnerable subjects** (children, the elderly, physically or mentally challenged, prisoners): extra safeguards because they may not give valid consent.",
      "**No falsification of data:** report results honestly, whatever they show.",
      "**Avoid plagiarism:** acknowledge every quotation or paraphrased idea.",
      "**Ethical approval** from the institution's ethics committee and permission from the employer/institution.",
    ] },

    { type: "h", text: "2 · Quantitative research" },
    { type: "explain", line: "Quantitative research is a formal, objective, systematic process using numerical data to obtain information about the world; often experimental, with emphasis on statistics. Data must be valid, reliable and generalisable.", simple: "**Validity:** measuring what you intend to measure. **Reliability:** repeating the study with the same tool and sample gives the same result. **Generalisability:** findings apply to the wider population." },
    { type: "table", head: ["Strengths", "Weaknesses"], rows: [
      ["Can show cause and effect; objective numerical data", "Numbers may miss people's meanings and experiences"],
      ["Results can be measured and compared with other studies", "Context is lost (\"99% responded\" says nothing about why)"],
      ["Larger samples; can generalise and predict", "Needs statistical skill and resources"],
    ] },
    { type: "explain", line: "Research design covers population, sample, sampling method, data-collection instruments and data analysis. Qualitative methods explore meanings in words; both are needed in research.", simple: "Quantitative studies count and measure; qualitative studies listen and explore feelings and experiences." },

    { type: "h", text: "3 · Writing the discussion" },
    { type: "explain", line: "The results chapter reports accurately and objectively what was found; the discussion synthesises, analyses and generalises: it examines the results, displays their components and shows how they are interconnected.", simple: "Results say **what** you found; discussion says **what it means**, compares it with other studies (agree or disagree, and why) and links it to your objectives. Researchers find this the hardest part." },

    { type: "h", text: "4 · References, bibliography and appendix" },
    { type: "table", head: ["Reference list", "Bibliography"], rows: [
      ["Only works actually cited in the text", "All works consulted, whether cited or not"],
      ["Placed after the conclusion and recommendations", "Appears once at the end of the project"],
      ["Arranged alphabetically (APA) or numerically", "Arranged by type (journals, books, magazines/newspapers, others), then alphabetically; surname first"],
    ] },
    { type: "explain", line: "Reasons for referencing: acknowledge authors, let readers find the exact source, lead readers to more literature, meet the requirements of a scientific paper.", simple: "Referencing shows honesty and lets others check your sources: it is the opposite of plagiarism." },
    { type: "table", head: ["System", "In text", "Reference list"], rows: [
      ["Harvard / APA (author-date)", "(Garba, 2021) or Garba (2021)", "Alphabetical by surname"],
      ["Numbering (Turabian/Chicago, Vancouver)", "Akpan (1) or a superscript number", "Numbered in order of first appearance"],
    ] },
    { type: "list", items: [
      "**One author:** surname (year). **Two authors:** both surnames (year). **Three or more:** first surname et al. (year), from the first citation (APA 7); \"et al.\" is not italicised.",
      "**Quotation under 40 words:** in double quotation marks with page, e.g. (Hally, 2009, p. 7).",
      "**Quotation of 40 words or more:** block format, indented, no quotation marks, double-spaced; author, year and page after the full stop.",
      "**Book:** Melnyk, B. M., & Fineout-Overholt, E. (2011). *Evidence-based practice in nursing & healthcare* (2nd ed.). Wolters Kluwer.",
      "**Journal:** Obaro, S. (2009). Title of article. *Archives of Disease in Childhood, 94*(9), 713–716.",
      "**Online:** author (year). Title. Site. URL (APA 7 needs no retrieval date).",
    ] },
    { type: "explain", line: "Older Latin abbreviations in the notes: idem (id.) = same work, same page; ibidem (ibid.) = same work, different page; opere citato (op. cit.) = the work already cited; loco citato (loc. cit.) = in the place cited.", simple: "These belong to footnote styles; **APA 7, required by NMCN, does not use them**." },
    { type: "explain", line: "The appendix holds materials that would make the main text bulky: cover letters, questionnaire, interview guide, consent form, ethical clearance, statistical details, maps, extra tables; labelled A, B, C.", simple: "The appendix keeps the main report readable while still showing the examiner your tools and approvals." },

    { type: "h", text: "5 · NMCN format and marking scheme" },
    { type: "table", head: ["Section", "Key requirements", "Marks"], rows: [
      ["Preliminary pages (Roman numerals)", "Cover (title ≤ 20 words, full name surname first, institution, month/year); title page with \"in partial fulfilment…\"; certification (supervisor, HOD, chief examiner); abstract ≤ 300 words (introduction, objectives, methods, results, conclusion); dedication; acknowledgement ≤ 1 page; contents; lists of tables and figures", "8"],
      ["Chapter 1: Introduction", "Background 3; problem 2; objectives 2; research questions (hypotheses optional) 2; significance 2; scope (variables, location, population) 2; operational definitions 2", "15"],
      ["Chapter 2: Literature review", "Conceptual 3; theoretical framework + link to study 1+; empirical 5; APA in-text 1; currency 2", "12"],
      ["Chapter 3: Methodology", "Design 1; setting 2; population 1; sample size and formula 1; sampling technique 3; instrument 3; validity 1; reliability 1; data collection 3; analysis 2; ethics 2", "20"],
      ["Chapter 4: Results", "Tables and charts 4; labelling 3; description 4; answering research questions 4", "15"],
      ["Chapter 5: Discussion, conclusion, recommendations", "Discussion 7; implications 3; limitations 3; contribution to knowledge 2; summary 3; conclusion, recommendations, further studies 1 each", "21"],
      ["References", "APA 7 1; alphabetical 1; punctuation and indentation 3", "5"],
      ["Formatting and appendices", "Times New Roman 12, double spacing, block paragraphs; correct quotations; instrument, ethical clearance, consent form", "≈ 4"],
    ] },
    { type: "tip", text: "**Where most marks are:** methodology (20) and discussion (21). Spend the most effort on a clear sampling technique, instrument and data-collection description, and on comparing your findings with other studies in the discussion." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Explain the concept of ethics in nursing research.", "The application of rules of right and wrong to research, making it credible and acceptable to subjects and users: protecting subjects' safety, ensuring informed consent, privacy and confidentiality, honesty and avoidance of plagiarism and falsification."],
      ["List and explain the three ethical principles of research with human subjects.", "Autonomy/respect for persons (voluntary informed decision, self-determination, full disclosure), beneficence (maximise benefit, minimise harm and exploitation), justice (fair selection and treatment, privacy)."],
      ["How can the rights of research subjects be protected?", "Informed voluntary consent with freedom to withdraw; confidentiality and anonymity; protection of dignity and welfare from harm; extra safeguards for vulnerable groups; ethical committee approval and institutional permission."],
      ["What are the Nuremberg Code and the Helsinki Declaration?", "The Nuremberg Code gives directives on human experimentation, stressing voluntary consent and subjects' welfare. The Helsinki Declaration (WMA, 1964) guides medical research on humans and states that the subject's wellbeing takes precedence over science and society."],
      ["Differentiate a reference list from a bibliography.", "A reference list contains only works cited in the text; a bibliography lists all works consulted, cited or not, appearing once at the end, arranged by type and alphabetically."],
      ["How is a quotation of more than 40 words presented in APA 7?", "As an indented block without quotation marks, double-spaced, with author, year and page number after the final full stop."],
      ["Which chapters carry the most marks in the NMCN research project scheme?", "Chapter 5 (discussion, conclusion and recommendations, 21 marks) and Chapter 3 (methodology, 20 marks)."],
    ] },
  ],
};
