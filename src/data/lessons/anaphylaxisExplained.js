// Anaphylactic reactions (type 1 hypersensitivity) and ICU management, explained from the JUTH medicine lecture.
export const ANAPHYLAXIS_LESSON = {
  id: "anaphylactic-reactions-explained",
  title: "Anaphylactic reactions explained",
  summary: "Type 1 hypersensitivity, atopy, mast-cell mechanism, signs, tests, common ICU triggers and step-by-step emergency management.",
  minutes: 12,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. Anaphylaxis kills within minutes: know the first steps by heart." },
    { type: "key", items: [["Onset", "5 – 10 minutes after exposure"], ["Mediator", "IgE on mast cells"], ["First drug", "IM adrenaline 1:1000"], ["Adult dose", "0.5 ml (0.5 mg) into the thigh"], ["Commonest ICU cause", "penicillins (~50%)"]] },

    { type: "h", text: "1 · What it is" },
    { type: "explain", line: "An allergic reaction within 5–10 minutes of exposure to an allergen; a type 1 hypersensitivity reaction mediated by IgE; later eosinophils and lymphocytes give a late response.", simple: "The immune system over-reacts to something harmless (a drug, food, sting) as if it were dangerous." },
    { type: "explain", line: "Type 1 diseases: extrinsic asthma, atopic eczema, allergic rhinitis/conjunctivitis, food allergy, urticaria, angioedema, anaphylaxis.", simple: "**Atopic** people are genetically prone to make IgE to common things like house dust mite, pollen, animal dander and moulds." },
    { type: "explain", line: "Susceptibility: heredity (HLA), prior exposure, early-life exposure, infections damaging the airway lining, irritants (diesel particles), immunodeficiency.", simple: "You must have met the allergen before: the **first** exposure sensitises; the **second or third** causes the reaction." },

    { type: "h", text: "2 · Mechanism" },
    { type: "steps", items: [
      "First exposure: the body makes **IgE** specific to the allergen; IgE sits on **mast cells**.",
      "Next exposure: the allergen cross-links the IgE molecules.",
      "Mast cells burst (**degranulate**), releasing **histamine, bradykinin, leukotrienes**.",
      "Effects: leaky vessels (swelling, low BP), airway narrowing (wheeze), gut upset (vomiting, diarrhoea).",
    ] },
    { type: "table", head: ["Feature", "Type 1 hypersensitivity"], rows: [
      ["Antigens", "Pollens, moulds, mites, drugs, food, parasites"],
      ["Tests", "Skin-prick test (wheal and flare), RAST (blood IgE)"],
      ["Time to reaction", "5–10 minutes"],
      ["Histology", "Oedema, vasodilatation, mast-cell degranulation, eosinophils"],
      ["Treatment (chronic allergy)", "Avoid the allergen, antihistamines, corticosteroids, sodium cromoglycate"],
    ] },

    { type: "h", text: "3 · Recognising anaphylaxis" },
    { type: "list", items: [
      "**Skin:** itching, redness, urticaria (hives), swelling of lips, face and eyes.",
      "**Airway/breathing:** choking sensation, hoarse voice, stridor (laryngeal oedema), wheeze, persistent cough, breathlessness, cyanosis.",
      "**Circulation:** dizziness, fainting, fast weak pulse, low BP, collapse.",
      "**Gut:** nausea, abdominal pain, vomiting, diarrhoea.",
    ] },
    { type: "explain", line: "In the ICU: penicillins cause about 50%; others are radiocontrast media, local anaesthetics and streptomycin.", simple: "Also common in the ICU: muscle relaxants, blood products, IV iron, NSAIDs, latex and chlorhexidine.", nurse: "Always ask about allergies before the first dose, label allergies clearly, give the first dose of a new IV antibiotic slowly and stay with the patient for the first minutes." },

    { type: "h", text: "4 · Emergency treatment" },
    { type: "steps", items: [
      "**Stop the trigger** (stop the infusion; remove the drug). Call for help.",
      "**Lay the patient flat and raise the legs** (sit up if breathing is the main problem).",
      "**Airway:** keep it clear; 100% (15 L/min) oxygen; prepare for intubation if the airway is closing.",
      "**IM adrenaline 1:1000** into the outer thigh: adult 0.5 mg (0.5 ml); repeat every 5 minutes if no improvement (the lecture says after 20 minutes if shock persists; current guidelines repeat after 5 minutes).",
      "**IV fluid:** 1–2 L crystalloid (or colloid) rapidly if shock persists.",
      "**Antihistamine:** chlorpheniramine 10 mg IV. **Steroid:** hydrocortisone 100–200 mg IV (or methylprednisolone).",
      "**Bronchospasm:** nebulised salbutamol; oxygen or ventilation if hypoxia is severe.",
      "**Monitor:** ECG, pulse oximetry, BP and vital signs frequently.",
    ] },
    { type: "warn", text: "**Adrenaline is the only life-saving drug in anaphylaxis.** Antihistamines and steroids are second-line. Never give 1:1000 adrenaline intravenously. Avoid NSAIDs and ACE inhibitors in patients with a history of anaphylaxis." },
    { type: "explain", line: "Supportive care: ECG, pulse oximeter, vital signs, oral and general hygiene, nutrition.", simple: "Reactions can come back hours later (**biphasic reaction**), so patients are observed for at least 6–12 hours after recovery.", nurse: "Document the reaction and the drug, inform the patient and family, record the allergy in the notes and on the wristband." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define anaphylaxis.", "A severe, life-threatening, generalised type 1 (IgE-mediated) hypersensitivity reaction occurring within minutes of exposure to an allergen, causing airway, breathing and/or circulatory problems."],
      ["Explain the mechanism of type 1 hypersensitivity.", "First exposure produces allergen-specific IgE that binds mast cells. On re-exposure, the allergen cross-links IgE, mast cells degranulate and release histamine, bradykinin and leukotrienes, causing vasodilatation, increased permeability, bronchospasm and gut symptoms."],
      ["Name four common causes of anaphylaxis in the ICU.", "Penicillins (about 50%), radiocontrast media, local anaesthetics, streptomycin (also muscle relaxants, blood products, latex, NSAIDs)."],
      ["Outline the emergency management of anaphylaxis.", "Stop the trigger and call for help; lie flat with legs raised; secure airway, 100% oxygen; IM adrenaline 1:1000 0.5 mg, repeated after 5 min if needed; rapid IV fluids; chlorpheniramine 10 mg IV and hydrocortisone IV; salbutamol for wheeze; intubate if airway obstruction; monitor ECG, SpO₂, BP."],
      ["What tests are used to identify the allergen?", "Skin-prick test (wheal and flare) and RAST (radioallergosorbent test) for specific IgE."],
    ] },
  ],
};
