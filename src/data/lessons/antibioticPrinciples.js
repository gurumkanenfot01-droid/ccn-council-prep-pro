// Principles of antibiotic administration, explained from the JUTH pharmacy lecture.
export const ANTIBIOTIC_LESSON = {
  id: "antibiotic-administration-principles-explained",
  title: "Principles of antibiotic administration explained",
  summary: "Drug vs medicine, definition and classes of antibiotics, mechanisms of action and resistance, why the principles matter, the principles of use and prophylaxis, and consequences of misuse.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. \"The ICU is not a place for experiment\": antibiotics must be used correctly." },
    { type: "key", items: [["Prophylaxis timing", "0.5 – 2 h before incision"], ["VAP course", "7 – 8 days (non-bacteraemic)"], ["VAP/pneumonia", "10 – 20% of ICU admissions"], ["Pseudomonas", "combination therapy until sensitivity"]] },

    { type: "h", text: "1 · Definitions" },
    { type: "explain", line: "A drug is a chemical substance or biologic moiety used for mitigation, prevention, treatment, diagnosis or modification of physiological function; a medicine is a drug that has been formulated into a product.", simple: "The **drug** is the active substance (e.g. amoxicillin powder); the **medicine** is the finished product you give (the capsule or vial)." },
    { type: "explain", line: "An antibiotic is an antibacterial agent produced wholly or partly by chemical synthesis which in low concentrations inhibits the growth of other micro-organisms (Russell, 1980).", simple: "Originally antibiotics came only from micro-organisms (penicillin from a mould); today many are partly or fully made in the laboratory." },
    { type: "explain", line: "Antimicrobials are non-antibiotic agents (disinfectants, antiseptics, preservatives) and antibiotic/chemotherapeutic agents. Disinfectants are non-selective; antiseptics are selective against the host's cells.", simple: "**Disinfectants** are for objects and surfaces (too harsh for skin); **antiseptics** are safe enough for skin and wounds; **antibiotics** are given into the body." },

    { type: "h", text: "2 · Classes and how they work" },
    { type: "table", head: ["Class", "Examples"], rows: [
      ["β-lactams", "Penicillins, cephalosporins, cephamycins, monobactams, carbapenems"],
      ["Aminoglycosides", "Streptomycin, gentamicin, kanamycin, amikacin, neomycin"],
      ["Tetracyclines", "Doxycycline, minocycline, tigecycline"],
      ["Rifamycins", "Rifampicin, rifapentine, rifabutin"],
      ["Macrolides", "Erythromycin, azithromycin, clarithromycin"],
      ["Quinolones", "Ciprofloxacin, ofloxacin, levofloxacin, moxifloxacin"],
      ["Others", "Chloramphenicol, fusidic acid, polypeptides (polymyxins); antifungals (griseofulvin, clotrimazole); antivirals (aciclovir, zidovudine, lamivudine)"],
    ] },
    { type: "table", head: ["Mechanism of action", "Example"], rows: [
      ["Inhibit cell wall synthesis", "Penicillins, cephalosporins, vancomycin"],
      ["Inhibit protein synthesis", "Aminoglycosides, tetracyclines, macrolides, chloramphenicol"],
      ["Interfere with nucleic acids", "Quinolones, rifampicin, metronidazole"],
      ["Disrupt the cytoplasmic membrane", "Polymyxins"],
      ["Inhibit tetrahydrofolate (folate) synthesis", "Sulphonamides, trimethoprim (co-trimoxazole)"],
    ] },
    { type: "h", text: "How bacteria become resistant" },
    { type: "list", items: [
      "**Enzymes** that destroy the drug (e.g. β-lactamase destroys penicillin).",
      "**Reduced permeability**: the drug cannot get in.",
      "**Altered target**: the drug no longer fits (e.g. MRSA).",
      "**Alternative metabolic pathway** that bypasses the blocked step.",
      "**Altered enzyme** that still works but is less affected by the drug.",
      "**R-plasmids** carry resistance genes from one bacterium to another, spreading resistance widely and fast.",
    ] },

    { type: "h", text: "3 · Why the principles matter" },
    { type: "list", items: [
      "Minimise antibiotic resistance.",
      "Reduce hospital-acquired (nosocomial) infections: the closed ICU is a breeding ground for resistant strains, spread between staff and patients.",
      "Improve outcomes in life-threatening infection.",
      "Protect care providers in case of a lawsuit.",
      "Prevent waste of money (pharmacoeconomics); shorten hospital and ICU stay.",
      "Maintain good standards; protect existing antibiotics (**antimicrobial stewardship**).",
    ] },

    { type: "h", text: "4 · The principles of antibiotic administration" },
    { type: "steps", items: [
      "**Know the patient:** detailed history and **ask about antibiotic allergies**.",
      "**Follow antibiotic guidelines/protocols**: reduces unnecessary use and improves sensitivity patterns.",
      "**Formulary restriction:** limit access to broad-spectrum agents (approval by surveillance teams).",
      "**Use narrow-spectrum antibiotics** first when infection is not life-threatening; **de-escalate** to a narrow agent once culture results are back.",
      "**Send microscopy, culture and sensitivity (MCS) before starting** where possible.",
      "**Combination therapy** where indicated (e.g. Pseudomonas aeruginosa until sensitivities are known): synergy, fewer side effects, shorter courses.",
      "**Antibiotic cycling (rotation):** temporarily withdraw an antibiotic that bacteria have become resistant to and use another class, then reintroduce it later.",
      "**Shorter courses:** prolonged courses breed resistant bacteria; 7–8 days is acceptable for most non-bacteraemic VAP.",
      "**Optimise pharmacokinetics/pharmacodynamics:** use the full standard dose for life-threatening infection, at the right intervals.",
    ] },
    { type: "explain", line: "How should the MCS principle be applied to an ICU patient?", simple: "Take cultures (blood, urine, sputum/tracheal aspirate, wound, line tip) **before** the first dose, but **do not delay** antibiotics in sepsis. Start empirical broad-spectrum treatment, then review at 48–72 hours and switch to the narrowest effective drug.", nurse: "Label specimens correctly, send them promptly, record the time of the first dose, give doses **on time** (especially time-dependent drugs like β-lactams), and check levels for gentamicin and vancomycin." },

    { type: "h", text: "5 · Antibiotic prophylaxis" },
    { type: "explain", line: "Correct prophylaxis reduces infection after bacterial inoculation: osteotomy, biopsy, contaminated compound fracture, urinary catheterisation, dental and other surgical procedures.", simple: "Prophylaxis means giving the antibiotic **before** germs get in, so it is already in the tissue when the incision is made." },
    { type: "list", items: [
      "**Rational drug selection** (check the hospital's recent antibiogram from the microbiologist).",
      "**Adequate tissue concentration**: highly protein-bound drugs may not reach the tissue quickly.",
      "**Timing:** usually 0.5–2 hours before incision (IV or IM), so the peak level coincides with the operation; ask the pharmacist about the drug's peak time.",
      "**Inoculum size:** more bacteria need a higher concentration.",
      "**Host immunity and blood supply:** poor blood flow (e.g. gangrene) stops the drug reaching the site.",
    ] },

    { type: "h", text: "6 · Consequences of breaking the principles" },
    { type: "list", items: ["Resistant micro-organisms.", "Treatment failure.", "Hospital-acquired infections thrive.", "Waste of money and time.", "Death."] },
    { type: "tip", text: "**Good antibiotic choice considers:** efficacy, safety, affordability, availability, interactions (including with anaesthetic agents) and spectrum. Four strategies against resistance: **prevent** infection, **eradicate** infection, **contain** resistant organisms, **optimise** antibiotic use." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate a drug from a medicine.", "A drug is the active chemical or biological substance used to prevent, treat, diagnose or modify physiological function; a medicine is the drug after it has been formulated into a usable product."],
      ["Highlight the major classes of antibiotics with two examples each.", "β-lactams (amoxicillin, ceftriaxone); aminoglycosides (gentamicin, amikacin); tetracyclines (doxycycline, minocycline); macrolides (erythromycin, azithromycin); quinolones (ciprofloxacin, levofloxacin); rifamycins (rifampicin, rifabutin)."],
      ["List the mechanisms of action of antibiotics.", "Inhibition of cell wall synthesis; inhibition of protein synthesis; interference with nucleic acids; disruption of the cytoplasmic membrane; inhibition of tetrahydrofolate synthesis."],
      ["Describe five mechanisms of antibiotic resistance.", "Drug-destroying enzymes, reduced permeability, altered target, alternative metabolic pathway, altered enzyme less affected by the drug; spread by R-plasmids."],
      ["State six principles of antibiotic administration.", "Patient history and allergy enquiry; follow guidelines; formulary restriction; narrow-spectrum first and de-escalation; MCS before treatment; combination therapy where indicated; antibiotic cycling; shorter courses; optimal PK/PD dosing."],
      ["List five considerations for antibiotic prophylaxis before surgery.", "Rational drug selection (antibiogram), adequate tissue concentration (protein binding), correct timing (0.5–2 h before incision), inoculum size, host immunity and tissue blood supply."],
      ["What are the consequences of failure to observe the principles?", "Resistant strains, therapeutic failure, thriving nosocomial infection, waste of resources and death."],
    ] },
  ],
};
