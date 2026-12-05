// Drug overdosage and poisoning, explained line by line from the JUTH medicine lecture.
export const POISONING_LESSON = {
  id: "drug-overdose-poisoning-explained",
  title: "Drug overdose and poisoning explained",
  summary: "Definitions, presentation, clues from the examination, ICU care of the unconscious poisoned patient, special problems, decontamination, increasing elimination and antidotes.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. In poisoning, good supportive care (airway, breathing, circulation) saves more lives than antidotes." },
    { type: "key", items: [["Gastric lavage", "within 4 h; never for corrosives or paraffin"], ["Activated charcoal", "50 g, within 4 h (repeat 4-hourly if ordered)"], ["Hypothermia", "rectal < 35 °C"], ["Paracetamol", "N-acetylcysteine"], ["Opioids", "naloxone"], ["Organophosphates", "atropine + pralidoxime"]] },

    { type: "h", text: "1 · Definitions" },
    { type: "explain", line: "Drug overdose: accidental or intentional use of a drug in an amount higher than recommended. Drug poisoning: the harmful effects on the body of an excessive dose.", simple: "**Overdose** is about the **amount** taken; **poisoning** is about the **harm** it causes." },
    { type: "explain", line: "A poison is a substance that can cause temporary or permanent damage if too much is absorbed. A drug is any substance other than food that causes a physiological change in the body.", simple: "\"The dose makes the poison\": even water or paracetamol can kill in large amounts." },
    { type: "explain", line: "Problems arise from easy self-medication, iatrogenic over-treatment, accidental ingestion, deliberate self-harm or crime.", simple: "In Nigeria, common poisons include **insecticides (organophosphates such as \"Sniper\")**, kerosene in children, paracetamol, herbal mixtures and sedatives. In Western data, benzodiazepines and antidepressants are the commonest." },
    { type: "explain", line: "Prevention: buy small amounts, keep drugs safe and in original containers, careful prescribing and dispensing, store household chemicals safely.", simple: "Never store kerosene or chemicals in drink bottles: children drink them." },

    { type: "h", text: "2 · Presentation and approach" },
    { type: "explain", line: "Presentation varies with the person, drug, amount and time to hospital: nausea, drowsiness, unconsciousness, breathlessness, agitation, aggression, tremors, hallucinations.", simple: "Most patients who reach hospital are conscious and can tell you what they took. Ask relatives to bring **tablet bottles, containers or any note**." },
    { type: "explain", line: "Every unconscious patient should have drug overdose as a differential diagnosis.", simple: "If someone is found unconscious with no clear cause, always think of poisoning." },
    { type: "explain", line: "Examine: GCS, breathing and cyanosis, BP and pulse, pupils, head injury or drug-use signs, cough and gag reflex, temperature.", simple: "The **gag and cough reflexes** tell you whether the patient can protect their own airway. If absent, the airway must be protected (intubation)." },
    { type: "table", head: ["Finding", "Think of"], rows: [
      ["Pinpoint (constricted) pupils", "Opioids, organophosphates"],
      ["Dilated pupils", "Atropine-like drugs (belladonna), phenothiazines, amphetamines, cocaine, tricyclic antidepressants (TCAs)"],
      ["Needle tracks", "Opioid abuse"],
      ["Cardiac arrhythmias", "Tricyclic antidepressants"],
      ["Hypothermia", "Chlorpromazine, barbiturates"],
      ["Skin blisters", "Barbiturates and other sedatives (pressure)"],
      ["Cherry-red skin", "Carbon monoxide"],
      ["Burns around the mouth", "Corrosives (acids, alkalis)"],
      ["Smell of alcohol or kerosene", "Alcohol, paraffin"],
    ] },

    { type: "h", text: "3 · ICU care of the unconscious poisoned patient" },
    { type: "explain", line: "Nurse in the semi-prone (recovery) position; clear the airway; mouth and pressure-area care; careful bladder catheterisation; IV fluids if unconscious more than 24 h.", simple: "The recovery position stops the tongue blocking the airway and lets vomit drain out instead of into the lungs.", nurse: "Suction ready, oxygen, GCS and vital signs hourly, turn 2-hourly, eye and mouth care, fluid balance. See the unconscious patient lesson for full care." },
    { type: "explain", line: "Hypotension: vomiting and diarrhoea can cause hypovolaemic shock. Give fluids through a wide-bore cannula; monitor skin, pulse, BP, temperature, urine output and CVP.", simple: "Many sedative poisons also widen the vessels, so fluids are the first treatment for low BP." },

    { type: "h", text: "4 · Special problems" },
    { type: "explain", line: "Hypothermia (rectal < 35 °C): cover with a space blanket; give IV and intragastric fluids and inspired gases at body temperature.", simple: "Sedative drugs stop shivering and widen skin vessels, so the patient loses heat. Warm them slowly." },
    { type: "explain", line: "Rhabdomyolysis: muscle breakdown from lying still for hours in a coma, or heroin use. Aim to prevent renal failure from myoglobin by rehydration and preventing acidosis.", simple: "Crushed muscle releases **myoglobin**, which blocks the kidneys (dark \"cola\" urine) and **potassium**, which affects the heart.", nurse: "Look for dark urine, check CK and potassium, give fluids as ordered, aim for a high urine output, hourly urine." },
    { type: "explain", line: "Convulsions (TCAs, antihistamines, phenothiazines): IV diazepam 10 mg or lorazepam 4 mg, phenytoin loading 15 mg/kg; persistent fits need propofol or thiopental.", simple: "Fits must be stopped quickly because they cause hypoxia and brain damage." },
    { type: "explain", line: "Stress bleeding: start prophylaxis on admission for all comatose or ICU patients (antacids or H₂ antagonists by NG tube).", simple: "Critically ill patients get stress ulcers in the stomach. Today proton pump inhibitors (omeprazole) are also commonly used." },

    { type: "h", text: "5 · Reducing absorption (decontamination)" },
    { type: "table", head: ["Method", "When", "Avoid / cautions"], rows: [
      ["Gastric lavage", "Within 4 h of a dangerous dose (in practice usually within 1 h)", "**Never** for corrosives, petrol or paraffin; protect the airway; risks: aspiration, oesophageal rupture, hypoxia, arrhythmias"],
      ["Activated charcoal", "Within 4 h (best within 1 h): TCAs, aspirin, barbiturates, paracetamol, digoxin, quinine, carbamazepine, phenobarbitone, theophylline", "Does not bind iron, lithium, alcohol, corrosives; risk of aspiration if drowsy"],
      ["Whole bowel irrigation", "Iron, lithium, slow-release theophylline or propranolol", "Not in ileus, obstruction, perforation or GI bleeding"],
      ["Skin decontamination", "Insecticides, chemicals on the skin", "Remove clothing; wash with soap and water (wear gloves)"],
    ] },
    { type: "warn", text: "**Induced vomiting (syrup of ipecac, salt water, mustard) is no longer recommended**: it delays charcoal and risks aspiration. Salt water can cause fatal hypernatraemia. **Never make a patient vomit after kerosene, petrol or corrosives.**" },

    { type: "h", text: "6 · Increasing elimination" },
    { type: "list", items: [
      "**Urinary alkalinisation** (IV sodium bicarbonate): salicylate (aspirin) and chlorophenoxy herbicide poisoning.",
      "**Haemodialysis:** severe lithium, methanol, ethylene glycol and salicylate poisoning not responding to alkalinisation.",
      "**Peritoneal dialysis:** ethylene glycol (less effective).",
      "**Haemoperfusion:** blood passed through charcoal or resin cartridges.",
    ] },

    { type: "h", text: "7 · Antidotes" },
    { type: "table", head: ["Poison", "Antidote"], rows: [
      ["Paracetamol", "N-acetylcysteine (or methionine)"],
      ["Opioids (morphine, heroin, tramadol)", "Naloxone"],
      ["Organophosphate insecticides", "Atropine + pralidoxime"],
      ["Benzodiazepines", "Flumazenil (caution: can cause fits)"],
      ["Iron, aluminium", "Desferrioxamine"],
      ["Methanol", "Ethanol (or fomepizole)"],
      ["Warfarin", "Vitamin K"],
      ["Heparin", "Protamine sulphate"],
      ["Digoxin", "Digoxin-specific antibody (Fab)"],
      ["Carbon monoxide", "100% oxygen"],
    ] },
    { type: "explain", line: "Naloxone reverses opioids quickly but its effect wears off before the opioid's.", simple: "The patient can wake up and then slip back into coma and stop breathing.", nurse: "Keep observing for at least several hours after naloxone; be ready to repeat it or start an infusion; watch respiratory rate and SpO₂." },
    { type: "tip", text: "Every deliberate overdose needs a **psychiatric assessment** before discharge, and the patient must be kept safe from further self-harm while in hospital." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate drug overdose from drug poisoning.", "Overdose is the accidental or intentional intake of a drug in an amount greater than recommended. Poisoning is the harmful effect on the body that results from the excessive dose."],
      ["What clinical clues suggest the poison involved?", "Pinpoint pupils (opioids, organophosphates); dilated pupils (TCAs, amphetamines, cocaine, atropine-like drugs); needle tracks (opioids); arrhythmias (TCAs); hypothermia (chlorpromazine, barbiturates); blisters (barbiturates); cherry-red colour (CO); mouth burns (corrosives)."],
      ["Describe the nursing care of an unconscious poisoned patient.", "Semi-prone position, clear airway and suction, oxygen, GCS and vital signs monitoring, pressure-area and mouth care, careful catheterisation and fluid balance, IV fluids, warmth, seizure precautions, stress-ulcer prophylaxis, safety and psychological support."],
      ["State the contraindications to gastric lavage.", "Corrosive ingestion, petrol/paraffin (hydrocarbons), unprotected airway in a drowsy patient; also late presentation."],
      ["Name the antidotes for paracetamol, opioids, organophosphates, benzodiazepines and iron.", "N-acetylcysteine/methionine; naloxone; atropine and pralidoxime; flumazenil; desferrioxamine."],
      ["What is rhabdomyolysis and how is renal failure prevented?", "Breakdown of skeletal muscle (e.g. from pressure during prolonged coma) releasing myoglobin and potassium. Prevent renal failure with vigorous rehydration, maintaining high urine output and preventing acidosis; monitor CK, potassium and urine colour."],
      ["Mention four methods of increasing drug elimination.", "Urinary alkalinisation (salicylates), haemodialysis (lithium, methanol, ethylene glycol, severe salicylate), peritoneal dialysis, haemoperfusion; repeated activated charcoal."],
    ] },
  ],
};
