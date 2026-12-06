// The principles of barrier nursing, and conflict and conflict resolution in the critical care unit.
export const BARRIER_LESSON = {
  id: "barrier-nursing-principles-explained",
  title: "The principles of barrier nursing explained",
  summary: "Definition and history, why it matters in CCU, simple, strict and reverse barrier nursing, core principles, standard and transmission-based precautions, PPE donning and doffing order, practical techniques and challenges.",
  minutes: 12,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. PPE order and the difference between barrier and reverse barrier nursing are frequent exam questions." },
    { type: "key", items: [["Most effective measure", "hand hygiene"], ["Reduces HAIs by", "30 – 50%"], ["Donning", "hand hygiene → gown → mask → goggles → gloves"], ["Doffing", "gloves → goggles → gown → mask → hand hygiene"], ["Airborne", "N95 + negative-pressure room"]] },

    { type: "h", text: "1 · What it is" },
    { type: "explain", line: "Barrier nursing (source isolation, isolation nursing) is a systematic set of infection-control techniques to prevent the spread of micro-organisms.", simple: "We put **barriers** (a room, gloves, gowns, masks, hand hygiene) between an infectious patient and everyone else." },
    { type: "explain", line: "It evolved from isolation practices during epidemics and was refined as transmission routes (contact, droplet, airborne) were understood; today it is integrated with standard and transmission-based precautions.", simple: "The method has changed as we learnt how each germ spreads: by touch, by droplets or through the air." },
    { type: "explain", line: "Why it matters in CCU: many invasive devices, very vulnerable patients, multidrug-resistant organisms (MRSA, C. difficile); it protects staff too, and reduces hospital-acquired infections by 30–50% when done properly.", simple: "ICU patients have many tubes and lines that let germs in, and weak immunity, so cross-infection between beds spreads fast." },

    { type: "h", text: "2 · Types" },
    { type: "image", src: "/learning/barrier-vs-reverse.jpg", caption: "Barrier nursing protects others from the patient; reverse barrier nursing protects the patient from others (from the lecture)." },
    { type: "table", head: ["Type", "Used for"], rows: [
      ["Simple barrier nursing", "Suspected infection where standard precautions are not enough"],
      ["Strict (rigid) barrier nursing", "Highly dangerous pathogens (e.g. Ebola, Lassa fever, rabies): maximum isolation and enhanced PPE"],
      ["Reverse barrier nursing (protective isolation)", "Immunocompromised patients (chemotherapy, transplant, severe burns, neutropenia): PPE worn **to protect the patient**"],
    ] },
    { type: "tip", text: "**Barrier nursing** protects **others from the patient**. **Reverse barrier nursing** protects **the patient from others**." },

    { type: "h", text: "3 · Core principles" },
    { type: "list", items: [
      "**Isolation:** single room (or designated bay), restricted access, clear signage; door kept closed.",
      "**Hand hygiene:** before and after every contact (soap and water, or alcohol rub).",
      "**PPE:** gloves, impermeable gown/apron, mask/respirator, eye protection.",
      "**Dedicated equipment:** stethoscope, BP cuff, thermometer stay in the room; disposables or thorough disinfection.",
      "**Environmental cleaning:** frequent disinfection of surfaces and linen.",
      "**Waste:** safe disposal; double-bagging; sharps in sharps boxes.",
      "**Limit staff and visitors;** train everyone who enters.",
      "**Psychological support:** isolation causes loneliness, anxiety and depression.",
    ] },
    { type: "table", head: ["Precaution", "When / what"], rows: [
      ["Standard", "**All patients:** hand hygiene, PPE as needed, cough etiquette, safe injections and sharps, cleaning and linen, patient placement"],
      ["Contact", "Gloves + gown (MRSA, C. difficile, wound infections)"],
      ["Droplet", "Surgical mask + face shield (influenza, COVID-19, meningococcus)"],
      ["Airborne", "Fit-tested N95 respirator + negative-pressure room (TB, measles, chickenpox)"],
      ["Enhanced barrier", "Gown + gloves during high-contact care for MDROs, wounds or devices"],
      ["Protective environment", "Positive-pressure room + mask (transplant, severe immunosuppression)"],
    ] },
    { type: "explain", line: "PPE order. Donning: hand hygiene → gown → mask → goggles → gloves. Doffing: gloves → goggles → gown → mask → hand hygiene.", simple: "Gloves go on **last** and come off **first** because they are the most contaminated. The mask comes off last, outside the room, touching only the ties." },
    { type: "explain", line: "Practical techniques: door closed, dedicated or disposable equipment, double-bag waste, hand hygiene, limit patient movement (mask for transport), colour-coded door signs.", simple: "Every item that leaves the room can carry germs, so equipment stays inside and waste is double-bagged.", nurse: "Plan care so you take everything you need into the room at once; work **clean to dirty**; educate the patient and visitors." },
    { type: "explain", line: "Challenges: staff fatigue and non-adherence, shortage of PPE and single rooms, psychological effects, training gaps, balancing infection control with compassion. Solutions: regular training, clear policies, managerial support, patient education.", simple: "**Hand hygiene + proper PPE + isolation = effective barrier nursing.**" },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define barrier nursing.", "A systematic set of infection-control techniques (isolation, hand hygiene, PPE, dedicated equipment, cleaning, waste management) used to prevent the spread of micro-organisms from an infected patient."],
      ["Differentiate barrier nursing from reverse barrier nursing.", "Barrier nursing protects others from an infectious patient; reverse barrier (protective) nursing protects an immunocompromised patient from infection brought by staff and visitors."],
      ["List six core principles of barrier nursing.", "Isolation, hand hygiene, PPE, dedicated equipment, environmental cleaning, proper waste management, limiting staff and visitors, psychological support."],
      ["State the correct sequence for donning and doffing PPE.", "Donning: hand hygiene, gown, mask, goggles, gloves. Doffing: gloves, goggles, gown, mask, hand hygiene."],
      ["Differentiate contact, droplet and airborne precautions with examples.", "Contact: gloves and gown (MRSA, C. difficile). Droplet: surgical mask and face shield (influenza, COVID-19). Airborne: N95 respirator and negative-pressure room (TB, measles)."],
      ["Mention four challenges of barrier nursing and their solutions.", "Non-adherence/fatigue, PPE and room shortages, psychological effects of isolation, training gaps; solved by regular training, clear policies, managerial support and patient education."],
    ] },
  ],
};

export const CONFLICT_LESSON = {
  id: "conflict-resolution-critical-care-explained",
  title: "Conflict and conflict resolution in the critical care unit explained",
  summary: "Definition, the conflict process, causes in the workplace, responses, cognitive vs affective conflict, the five Thomas–Kilmann styles with when to use each, steps to resolve conflict positively, and gains of conflict.",
  minutes: 10,
  blocks: [
    { type: "p", text: "Each line from the management lecture is followed by **what it means in simple words** with ICU examples. The five conflict-management styles are a common exam question." },
    { type: "key", items: [["Avoiding", "no winner, no loser"], ["Accommodating", "I lose, you win"], ["Compromising", "I bend, you bend"], ["Collaborating", "I win, you win"], ["Competing", "I win, you lose"]] },

    { type: "h", text: "1 · What conflict is" },
    { type: "explain", line: "Conflict is a state of incompatibility or disagreement between two or more people, ideas or interests. It is a normal, unavoidable part of life and of every workplace.", simple: "Conflict is not always bad: it is an opportunity to understand different preferences and values, and can produce better ideas." },
    { type: "steps", items: ["**Antecedent conditions** (the background causes).", "**Perceived conflict** (noticing the disagreement).", "**Felt conflict** (emotions: anger, frustration).", "**Manifest behaviour** (what people do or say).", "**Resolution or suppression.**", "**Aftermath** (relationships better or worse)."] },
    { type: "explain", line: "Workplace causes: uncontrolled authority, inaccessible superiors, taking credit, no recognition, judgemental attitudes, individual vs team approach, change without consultation, management style.", simple: "In the ICU: unfair duty rosters, unclear roles between doctors and nurses, workload, poor handover, and decisions about end-of-life care." },
    { type: "explain", line: "People respond physically (fast breathing, racing heart, tunnel vision), emotionally (anger, confusion, fear) and cognitively (thoughts and opinions about the conflict).", simple: "Recognise your own body signs and calm down before responding." },
    { type: "table", head: ["Cognitive conflict", "Affective conflict"], rows: [
      ["Disagreement about ideas and approaches", "Personal antagonism"],
      ["Issue-focused, not personal", "Destructive to team performance"],
      ["Typical of high-performing teams", "Must be managed early"],
    ] },

    { type: "h", text: "2 · Conflict management styles (Thomas–Kilmann)" },
    { type: "table", head: ["Style", "Meaning", "Use when", "Drawback"], rows: [
      ["Avoiding", "No winner, no loser", "Issue is small; more urgent matters; too emotional; need more information", "Decisions made by default; problem may worsen"],
      ["Accommodating", "I lose, you win", "Issue matters more to the other; you are wrong; harmony is vital; build goodwill", "Your ideas get no attention"],
      ["Compromising", "I bend, you bend", "Equal power and commitment; temporary solution; save time", "Important values may be lost"],
      ["Collaborating", "I win, you win", "You want shared ownership; people willing to change; working through hard feelings", "Takes time and energy"],
      ["Competing", "I win, you lose", "Time is short and a quick decision is needed (e.g. emergency)", "Can escalate the conflict"],
    ] },
    { type: "tip", text: "In a **cardiac arrest**, the team leader uses a **competing** (directive) style: there is no time for discussion. For a recurring roster dispute, **collaborating** gives the best long-term result." },

    { type: "h", text: "3 · Resolving conflict positively" },
    { type: "steps", items: [
      "Make the approach; share perspectives; build understanding.",
      "**Brainstorm** all possible solutions: do not criticise or evaluate yet; write every idea down; use reflective listening.",
      "**Evaluate** the options: will it work? Does it meet both parties' needs? Any problems? Do not accept a solution just for speed.",
      "**Decide** on a mutually acceptable solution; summarise areas of agreement if stuck; make sure both are committed.",
      "**Implement:** agree who does what and when; write it down.",
      "**Follow up:** check whether it is working; if not, remember the **solution** failed, not the person, and find a new one.",
    ] },
    { type: "explain", line: "Gains of well-managed conflict: motivation, new ideas, innovation, better understanding, success. Poorly managed: low productivity, mental-health problems, absenteeism.", simple: "Handled well, conflict improves the team; ignored, it drives good staff away." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define conflict and conflict management.", "Conflict: a state of incompatibility or disagreement between persons, ideas or interests. Conflict management: identifying and handling conflict sensibly, fairly and efficiently so negative results are minimised and positive results maximised."],
      ["Outline the stages of the conflict process.", "Antecedent conditions, perceived conflict, felt conflict, manifest behaviour, resolution or suppression, aftermath."],
      ["List five causes of conflict in the workplace.", "Uncontrolled authority, inaccessible superiors, taking credit/no recognition, judgemental attitudes, individual vs team approach, change without consultation, management style."],
      ["Explain the five conflict management styles.", "Avoiding (no winner/loser), accommodating (I lose, you win), compromising (both give some), collaborating (win-win, shared solution), competing (I win, you lose)."],
      ["Differentiate cognitive from affective conflict.", "Cognitive conflict is issue-focused disagreement about ideas, common in high-performing teams; affective conflict is personal antagonism that damages cohesion and performance."],
      ["Describe the steps in positively resolving a conflict.", "Approach and share perspectives, build understanding, brainstorm without criticism, evaluate alternatives, decide on a mutually acceptable solution, implement with clear responsibilities, follow up and evaluate."],
    ] },
  ],
};
