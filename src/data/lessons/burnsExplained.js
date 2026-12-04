// Burns and CCU management, explained line by line from the CCN notes (Topic 3).
export const BURNS_LESSON = {
  id: "burns-explained",
  title: "Burns and CCU management explained",
  summary: "Zones, depth, rule of nines, Parkland formula with worked examples, airway, nutrition and complications, with diagrams.",
  minutes: 20,
  blocks: [
    { type: "p", text: "Each line from your notes is followed by **what it means in simple words** and, where it matters, **what the nurse does**." },
    { type: "key", items: [["Parkland", "4 ml × kg × %TBSA"], ["First 8 h", "half the total"], ["Next 16 h", "other half"], ["Urine (adult)", "0.5 – 1 ml/kg/h"], ["Urine (child)", "1 ml/kg/h"], ["Palm", "≈ 1% TBSA"]] },

    { type: "h", text: "1 · What a burn is" },
    { type: "explain", line: "A burn injury is coagulative necrosis of tissue, mostly due to thermal effects.", simple: "**Coagulative necrosis** means the tissue is \"cooked\": the proteins set, like the white of an egg turning firm and white. That tissue is dead and cannot recover." },
    { type: "explain", line: "Causes: flame, scald, electrical, chemical, radiation, cold.", simple: "• **Flame** – house fire, gas explosion.\n• **Scald** – hot water, oil, steam (most common in children).\n• **Electrical** – power lines, lightning; small skin wound but deep damage inside.\n• **Chemical** – acids and alkalis; keep washing with water.\n• **Radiation** and **cold** (frostbite)." },
    { type: "explain", line: "Depth depends on the agent, the duration of contact and the patient's skin.", simple: "Hotter, longer contact = deeper burn. Thin skin (children, the elderly) burns deeper at the same temperature." },

    { type: "h", text: "2 · Jackson's three zones" },
    { type: "figure", name: "burnZones", caption: "The centre is dead, the middle can be saved, the outer ring heals by itself." },
    { type: "explain", line: "Zone of coagulation (centre): cells are irreversibly dead.", simple: "Nothing can save this tissue. It will need to be removed and covered." },
    { type: "explain", line: "Zone of stasis (middle): cells are injured but alive, with poor blood flow.", simple: "This is the zone **you can save**. Poor fluid resuscitation, infection or swelling kill it, and the burn becomes deeper.", nurse: "Good fluids, warmth, elevation of burnt limbs and infection control protect the zone of stasis." },
    { type: "explain", line: "Zone of hyperaemia (outside): increased blood flow from inflammation; heals by itself.", simple: "This is the red rim around the burn. It recovers in a few days." },
    { type: "explain", line: "Burns above 20% TBSA cause systemic burn shock (SIRS).", simple: "In a big burn, the inflammation spreads to the whole body: blood vessels leak fluid into the tissues, the vessels widen, and the heart pumps less. Without fluids the patient goes into **burn shock** and dies." },

    { type: "h", text: "3 · How deep is it?" },
    { type: "figure", name: "burnDepth", caption: "The deeper the burn, the less it hurts, because the nerve endings are destroyed." },
    { type: "table", head: ["Depth", "Looks like", "Pain", "Heals"], rows: [
      ["Superficial (1st)", "Red, dry, no blisters", "Very painful", "3–5 days"],
      ["Partial thickness, superficial", "Blisters, moist, red", "Very painful", "14–21 days"],
      ["Partial thickness, deep", "Pale/red, less moist", "Less painful", "21+ days, may need graft"],
      ["Full thickness (3rd)", "White, charred, leathery", "Painless", "Needs skin graft"],
      ["4th degree", "Black, into muscle/bone", "Painless", "May need amputation"],
    ] },
    { type: "tip", text: "**Exam tip:** blisters = at least partial thickness. A painless burn is a **bad** sign (full thickness)." },

    { type: "h", text: "4 · How big is it? Rule of nines" },
    { type: "figure", name: "ruleOfNines", caption: "Adult rule of nines. Only partial- and full-thickness burns are counted, not simple redness." },
    { type: "explain", line: "Head and neck 9%, each arm 9%, front of trunk 18%, back of trunk 18%, each leg 18%, perineum 1%.", simple: "The body is split into areas of 9% (or 2 × 9 = 18%). Add up every burnt area to get the **% TBSA** (total body surface area)." },
    { type: "explain", line: "Palm method: the patient's own palm ≈ 1% TBSA. Lund & Browder is more accurate for children.", simple: "For small or patchy burns, count how many of the patient's palms would cover them. Children have bigger heads and smaller legs, so the adult rule of nines is wrong for them: use the Lund & Browder chart." },

    { type: "h", text: "5 · Fluids: the Parkland formula" },
    { type: "explain", line: "4 ml × weight (kg) × %TBSA = total Ringer's lactate in the first 24 hours.", simple: "This tells you how much fluid the patient needs to replace what leaks out of the vessels. **Ringer's lactate** (Hartmann's) is the fluid of choice." },
    { type: "explain", line: "Give half in the first 8 hours and half in the next 16 hours.", simple: "The 8 hours are counted **from the time of the burn**, not from arrival. If the patient arrives 2 hours late, the first half must go in over the remaining 6 hours." },
    { type: "tip", text: "**Worked example:** 70 kg, 40% TBSA → 4 × 70 × 40 = **11,200 ml** in 24 h. First 8 h: 5,600 ml (700 ml/h). Next 16 h: 5,600 ml (350 ml/h)." },
    { type: "explain", line: "Urine output is the best guide: adults 0.5–1 ml/kg/h, children 1 ml/kg/h.", simple: "The formula is only a starting point. Too little urine = not enough fluid, so increase the rate. Too much = risk of swelling and fluid in the lungs, so reduce it.", nurse: "Insert a urinary catheter, measure urine every hour, and record it with vital signs. For an 80 kg adult the target is 40–80 ml per hour." },

    { type: "h", text: "6 · Airway and breathing" },
    { type: "explain", line: "Suspect inhalation injury in fires in closed spaces.", simple: "Warning signs: burns to the face, singed nasal hair or eyebrows, soot in the mouth or sputum, hoarse voice, stridor, breathlessness. The airway can swell shut within hours.", nurse: "Give 100% oxygen, sit the patient up, watch for stridor and hoarseness, and call the anaesthetist early: early intubation is safer than a swollen airway later." },
    { type: "explain", line: "Carbon monoxide poisoning: give 100% oxygen.", simple: "CO sticks to haemoglobin instead of oxygen. The pulse oximeter reads falsely normal, so check a blood gas (carboxyhaemoglobin)." },
    { type: "explain", line: "Ventilation: low tidal volumes and permissive hypercapnia.", simple: "Burnt, inflamed lungs are fragile. Small breaths protect them, and a slightly high CO₂ is accepted rather than using high pressures." },
    { type: "explain", line: "Circumferential full-thickness burns of the chest or limbs may need escharotomy.", simple: "Dead, leathery skin does not stretch. Around the chest it stops breathing; around a limb it cuts off blood flow. The surgeon cuts through it to release the pressure.", nurse: "Check limb pulses, colour and capillary refill hourly; elevate burnt limbs; report a tight chest or rising airway pressure." },

    { type: "h", text: "7 · Other CCU care" },
    { type: "table", head: ["Area", "What to do"], rows: [
      ["Protocol", "ABLS (Advanced Burn Life Support)"],
      ["Wound care", "Clean and dress within 24–72 h; early excision and grafting"],
      ["Pain", "IV opioids; analgesia before dressings"],
      ["Nutrition", "Curreri formula: 25 kcal × kg + 40 kcal × %TBSA; start feeding early"],
      ["Hypermetabolism", "Metabolic rate rises 100–200%; propranolol and oxandrolone may be given"],
      ["Clots", "LMWH and compression stockings"],
      ["Infection", "Strict asepsis; sepsis is the leading cause of death after 48 h"],
      ["Temperature", "Keep warm: damaged skin cannot hold heat"],
      ["Stomach", "Stress-ulcer prophylaxis (Curling's ulcer)"],
      ["Tetanus", "Check status; give prophylaxis"],
    ] },
    { type: "explain", line: "Special areas need specialist (CCU) care: face, hands, feet, perineum, genitalia and joints.", simple: "Burns here threaten function (gripping, walking, seeing, passing urine) or are hard to keep clean, even when they are small." },

    { type: "h", text: "8 · Complications" },
    { type: "list", items: [
      "**Early:** burn shock (hypovolaemia), airway oedema, hypothermia, AKI (low perfusion and myoglobin from damaged muscle), hyperkalaemia, compartment syndrome.",
      "**Later:** wound infection and sepsis (main cause of death after 48 h), ARDS, pneumonia, stress ulcers, DVT, malnutrition.",
      "**Long term:** contractures, keloid and hypertrophic scars, disfigurement, psychological trauma.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define burns and state six causes.", "Coagulative necrosis of tissue, mostly due to thermal effects. Causes: flame, scald, electrical, chemical, radiation, cold (frostbite)."],
      ["Name Jackson's three zones and say which one nursing care can save.", "Zone of coagulation (dead), zone of stasis (injured, salvageable) and zone of hyperaemia (heals). Good care saves the zone of stasis."],
      ["An 80 kg man has burns to the whole front of the trunk and both arms. Calculate his TBSA and 24-hour fluid.", "Front trunk 18% + arms 9% × 2 = 36% TBSA. Parkland: 4 × 80 × 36 = 11,520 ml Ringer's lactate: 5,760 ml in the first 8 h from the time of burn, 5,760 ml over the next 16 h."],
      ["What is the target urine output and how does it guide fluids?", "0.5–1 ml/kg/h in adults (40–80 ml/h for 80 kg), 1 ml/kg/h in children. Below target, increase fluids; well above target, reduce them."],
      ["List signs of inhalation injury.", "Facial burns, singed nasal hair/eyebrows, soot in mouth or sputum, hoarse voice, stridor, breathlessness, history of a fire in an enclosed space."],
      ["Why is a full-thickness burn painless?", "The nerve endings in the dermis are destroyed."],
      ["What is the leading cause of death after 48 hours?", "Sepsis from wound infection."],
      ["Mention six complications of burns.", "Any six of: burn shock, hypothermia, airway oedema, AKI, sepsis, ARDS, stress ulcer, DVT, compartment syndrome, contractures, keloids."],
    ] },
  ],
};
