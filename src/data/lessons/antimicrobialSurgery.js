// Antimicrobial therapy: principles of use (surgical lecture, Prof A. Z. Sule), explained.
export const ANTIMICROBIAL_SURG_LESSON = {
  id: "antimicrobial-therapy-principles-surgery-explained",
  title: "Antimicrobial therapy in surgery and ICU explained",
  summary: "Bactericidal vs bacteriostatic, classes and modes of action, therapeutic and prophylactic principles, patient and procedure risk factors, wound classes and infection rates, timing and routes of prophylaxis, antibiotic abuse, adverse effects, and stewardship in ICU.",
  minutes: 18,
  blocks: [
    { type: "p", text: "This surgical lecture complements **Principles of antibiotic administration** (pharmacy). Each line is followed by **what it means in simple words** and **what the nurse does**." },
    { type: "key", items: [["Prophylaxis timing", "IV just before incision (≤ 2 h)"], ["Prophylaxis duration", "single dose; stop within hours"], ["Treatment duration", "4 – 7 days after symptoms settle"], ["Clean wound infection", "1 – 5% (0 – 1% with prophylaxis)"], ["Commonest clean-wound organism", "Staphylococcus aureus"]] },

    { type: "h", text: "1 · Definitions and classification" },
    { type: "explain", line: "Antimicrobials are chemical agents produced by organisms (antibiotics) or synthetically, used to prevent (prophylaxis) or treat (therapeutic) infection. Their main collateral damage is resistance, and new antibiotic development has not kept pace, especially for Gram-negative organisms.", simple: "Only two completely new antibiotic classes have reached the market since 1970 (linezolid, daptomycin). **Every unnecessary dose speeds up resistance.**" },
    { type: "table", head: ["Type", "How", "Examples"], rows: [
      ["Bactericidal (kills)", "Disrupt the cell wall; best when bacteria are multiplying", "Penicillins, aminoglycosides"],
      ["Bacteriostatic (stops growth)", "Act on ribosomes, block protein production", "Tetracyclines, macrolides (erythromycin)"],
    ] },
    { type: "table", head: ["Class", "Example", "Mode of action"], rows: [
      ["β-lactams", "Penicillins, cephalosporins, carbapenems", "Block cell-wall cross-linking (penicillin-binding proteins)"],
      ["Glycopeptides", "Vancomycin", "Bind cell-wall building blocks"],
      ["Aminoglycosides, tetracyclines, macrolides, chloramphenicol, oxazolidinones", "Gentamicin, doxycycline, erythromycin, linezolid", "Block protein synthesis at the ribosome"],
      ["Rifamycins", "Rifampicin", "Block RNA polymerase"],
      ["Quinolones", "Ciprofloxacin", "Block DNA gyrase/topoisomerase IV"],
      ["Diaminopyrimidines, sulphonamides", "Trimethoprim, sulphamethoxazole", "Block folic acid synthesis"],
      ["Nitroimidazoles", "Metronidazole", "Radicals break DNA"],
      ["Polymyxins, lipopeptides", "Colistin, daptomycin", "Disrupt the cell membrane"],
    ] },

    { type: "h", text: "2 · Therapeutic use" },
    { type: "list", items: [
      "Ideally **isolate the organism and its sensitivity** first.",
      "Use **sufficient doses** for an adequate period: usually **4–7 days after local and systemic signs settle**.",
      "Start before sensitivity results only for **spreading infection or systemic sepsis**, with broad-spectrum combinations against likely organisms.",
      "**Antibiotics are an adjunct, not a substitute for surgery** (an abscess must be drained).",
      "Give them once the diagnosis is made: they can mask signs of infection.",
      "Know the early toxic signs; question and examine the patient daily.",
      "Correct anaemia, dehydration, hyperglycaemia, low protein and poor perfusion.",
    ] },

    { type: "h", text: "3 · Prophylactic use" },
    { type: "explain", line: "Prophylaxis is used when there is no pre-operative contamination or established infection. Antimicrobials control established infections better than they prevent them and cannot be relied on to prevent post-op infection.", simple: "Giving every patient antibiotics \"to be safe\" is wrong: clean wounds may be infected by organisms the drug does not cover, resistance develops, and side effects (kidney failure, deafness, anaphylaxis, rashes, fungal infection, colitis) outweigh the tiny benefit." },
    { type: "explain", line: "Patient risk factors: diabetes, steroids, cytotoxic and immunosuppressive drugs, malnutrition, widespread cancer, heavy alcohol use; markers: Hb < 10 (women) or < 12 (men), low albumin, lymphocytes < 1500/ml, low immunoglobulins; heart disease or prosthetic valves (endocarditis risk with dental work, urinary procedures, IV lines).", simple: "These patients fight infection poorly, so prophylaxis is more justified for them." },
    { type: "table", head: ["Wound class", "Definition", "Infection without / with prophylaxis"], rows: [
      ["Clean", "No GI, GU or respiratory tract entered; no contamination", "1–5% / 0–1%"],
      ["Clean-contaminated", "GI, GU or respiratory tract opened without spillage, or minor break in asepsis", "~10% / 1–5%"],
      ["Contaminated", "Acute inflammation, infected urine/bile, gross spillage, major break in asepsis", "20–30% / ~10%"],
      ["Dirty", "Established infection (pus)", "40–50% / ~10%"],
    ] },
    { type: "explain", line: "Risk also rises with extremes of age, long hospital stay, nasal staphylococcal carriage and long operations. Prophylaxis does not replace good technique: poor haemostasis, strangulating sutures, non-absorbable material and open drains increase sepsis.", simple: "A careful surgeon who stops bleeding properly and avoids dead tissue prevents more infections than any antibiotic." },
    { type: "list", items: [
      "**Timing:** high tissue level at the moment of incision; doses given more than 2 hours before are wasted (unless treating an existing infection).",
      "**Duration:** stop within a few hours after the operation (continue only if contamination continues, e.g. lines in a patient with a prosthetic valve).",
      "**Choice:** bactericidal, against expected organisms, cheap, per local resistance policy; **avoid new broad-spectrum agents** for prophylaxis.",
      "**Routes:** systemic IV just before surgery is best (single dose, a second may follow); oral agents with bowel preparation risk resistance and colitis; topical agents have no proven value in elective surgery.",
      "Minor anal or oral procedures: no prophylaxis unless rheumatic heart disease or prosthetic valve.",
    ] },
    { type: "explain", line: "Prophylaxis must be timed to the incision.", simple: "An antibiotic given on the ward hours before surgery has already fallen to a low level when the skin is cut.", nurse: "Make sure the prophylactic dose is given **in the anaesthetic room/at induction** (not on the ward hours earlier); record the time; do not continue \"routine\" post-op doses without a prescription reason." },

    { type: "h", text: "4 · Antibiotic abuse and adverse effects" },
    { type: "list", items: ["Wrong drug for the expected contamination.", "Used when infection risk does not justify it.", "Wrong dose or wrong timing.", "Not stopped when risks outweigh benefits."] },
    { type: "table", head: ["Drug", "Important adverse effects", "Monitoring"], rows: [
      ["Aminoglycosides (gentamicin)", "Ototoxicity, nephrotoxicity", "Renal function, drug levels, hearing"],
      ["Chloramphenicol", "Aplastic anaemia; grey baby syndrome", "FBC; levels in neonates"],
      ["Clindamycin", "Pseudomembranous colitis", "Stop if diarrhoea"],
      ["Co-trimoxazole", "Hyperkalaemia, marrow suppression, Stevens-Johnson", "FBC; stop if rash"],
      ["Vancomycin", "Red man syndrome (fast infusion), nephro- and ototoxicity", "Infuse slowly; trough levels"],
      ["Linezolid", "Marrow suppression, optic neuropathy (> 28 days)", "FBC; report visual change"],
      ["Macrolides, quinolones", "QT prolongation; quinolones: tendon rupture, seizures", "ECG if at risk"],
      ["Metronidazole", "Disulfiram-like reaction with alcohol; neuropathy", "No alcohol"],
      ["Rifampicin, tetracyclines", "Hepatotoxicity; tetracyclines: pigmentation, photosensitivity", "LFTs"],
      ["Colistin, daptomycin", "Nephro/neurotoxicity; myositis", "Levels; CK"],
    ] },

    { type: "h", text: "5 · Antibiotics and the ICU" },
    { type: "explain", line: "About 2.5% of hospital patients need ICU; about 85% survive. Severe infection is the commonest and most important ICU problem: sepsis in ~10% of admissions; severe sepsis/septic shock mortality 35–60%. Unknown source: think abdomen, lungs and intravascular catheters.", simple: "The ICU is an **antibiotic hotspot**: many courses, many resistant bugs (Staph aureus, Staph epidermidis, enterococci, Gram-negative bacilli, Candida)." },
    { type: "list", items: [
      "**Stewardship:** best agent, dose and duration; least toxicity and resistance.",
      "Empirical therapy based on **local susceptibility**; narrow when results return.",
      "**Prolonged infusions** for some drugs (altered pharmacokinetics in ICU).",
      "**Source control**, immune status, \"antibiotic time-outs\" early in the course, and a clear stop date; a team approach.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate bactericidal from bacteriostatic antibiotics with examples.", "Bactericidal agents kill bacteria, usually by disrupting the cell wall (penicillins, aminoglycosides); bacteriostatic agents stop growth by inhibiting protein synthesis at the ribosome (tetracyclines, macrolides)."],
      ["State five principles of therapeutic antibiotic use.", "Identify organism and sensitivity; adequate dose and duration (4–7 days after symptoms settle); empirical broad-spectrum only for spreading infection/sepsis; antibiotics are an adjunct to surgery; watch for toxicity daily; correct physiological deficits."],
      ["Why should prophylactic antibiotics not be given to every surgical patient?", "Clean wounds may be infected by resistant organisms anyway, resistance develops in the hospital, and costs and side effects (renal failure, deafness, anaphylaxis, rashes, fungal infection, colitis) outweigh the minimal benefit."],
      ["Classify surgical wounds and give the infection rates.", "Clean 1–5% (0–1% with prophylaxis); clean-contaminated ~10% (1–5%); contaminated 20–30% (~10%); dirty 40–50% (~10%)."],
      ["When should prophylactic antibiotics be given and for how long?", "IV just before surgery so tissue levels peak at incision (doses more than 2 hours before are wasted); usually a single dose, stopped within a few hours after surgery."],
      ["Mention five important antibiotic adverse effects and the drugs that cause them.", "Ototoxicity/nephrotoxicity (gentamicin), aplastic anaemia (chloramphenicol), pseudomembranous colitis (clindamycin), red man syndrome (vancomycin), tendon rupture (ciprofloxacin), disulfiram-like reaction (metronidazole), QT prolongation (macrolides)."],
      ["List four components of antibiotic stewardship in ICU.", "Optimal agent selection, dose and duration; empirical therapy based on local susceptibility with de-escalation; source control; antibiotic time-outs and defined stop dates; team approach."],
    ] },
  ],
};
