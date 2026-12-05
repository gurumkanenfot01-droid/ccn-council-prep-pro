// ICU management of the severely malnourished child, explained line by line from the lecture (CCN 422).
export const SAM_LESSON = {
  id: "severe-malnutrition-child-explained",
  title: "ICU management of the severely malnourished child explained",
  summary: "Definition, the five killers (hypoglycaemia, hypothermia, dehydration, electrolytes, infection), ReSoMal and F-75, shock and severe anaemia, step by step.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. Severely malnourished children die from simple, preventable problems: the nurse's frequent checks and feeds save them." },
    { type: "key", items: [["Hypoglycaemia", "RBS < 3 mmol/L (54 mg/dL)"], ["Hypothermia", "rectal < 35.5 °C (axillary < 35 °C)"], ["Glucose bolus", "10% glucose 5 ml/kg IV or 50 ml oral/NG"], ["ReSoMal", "5 ml/kg every 30 min × 2 h"], ["Shock fluid", "15 ml/kg over 1 hour"], ["Feeds", "F-75 every 2 h, day and night"]] },

    { type: "h", text: "1 · Who is severely malnourished?" },
    { type: "explain", line: "Define a severely malnourished child.", simple: "Severe acute malnutrition (SAM) in a child aged 6–59 months is any one of:\n• **Weight-for-height** below −3 Z-score (very thin).\n• **MUAC** (mid-upper arm circumference) below **11.5 cm**.\n• **Bilateral pitting oedema** of the feet (kwashiorkor)." },
    { type: "explain", line: "Every year about 10.6 million children die before their fifth birthday; 7 in 10 of these deaths are due to diarrhoea, pneumonia, measles, malaria and malnutrition.", simple: "Malnutrition makes every other illness deadlier: a malnourished child with diarrhoea or pneumonia is many times more likely to die." },
    { type: "tip", text: "**Marasmus** = severe wasting (\"skin and bones\", old-man face). **Kwashiorkor** = oedema, skin peeling, thin reddish hair, big liver, miserable child. Both are SAM." },

    { type: "h", text: "2 · The five killers (general principles)" },
    { type: "steps", items: [
      "Treat/prevent **hypoglycaemia**.",
      "Treat/prevent **hypothermia**.",
      "Treat/prevent **dehydration**.",
      "Correct **electrolyte imbalance**.",
      "Treat/prevent **infection**.",
    ] },
    { type: "explain", line: "These are the frequent causes of malnutrition-related ICU deaths.", simple: "A malnourished child has no reserves: no fat to keep warm, no sugar stores, a weak immune system and leaky cells. Each of the five can kill within hours. (They are the first 5 of the WHO \"10 steps\"; the others are: correct micronutrients, start cautious feeding, catch-up growth, sensory stimulation, prepare for follow-up.)" },

    { type: "h", text: "3 · Hypoglycaemia" },
    { type: "explain", line: "Hypoglycaemia and hypothermia usually occur together and are signs of infection. Check glucose whenever there is hypothermia.", simple: "A cold child is probably also hypoglycaemic and probably infected. Treat all three together." },
    { type: "explain", line: "Conscious child with RBS < 3 mmol/L: 50 ml of 10% glucose or 10% sucrose orally or by NG tube, then F-75 every 30 minutes for 2 hours.", simple: "10% sucrose = **1 rounded teaspoon of sugar in 3.5 tablespoons of water**. Then small, frequent feeds: each 30-minute feed is one quarter of the normal 2-hourly amount." },
    { type: "explain", line: "Unconscious, lethargic or convulsing: IV 10% glucose 5 ml/kg, then 50 ml of 10% glucose or sucrose by NG tube, then F-75.", simple: "Example: an 8 kg child gets **40 ml** of 10% glucose IV. Then start feeds and antibiotics.", nurse: "Repeat the RBS after 30 minutes and 2 hours. If it falls below 3 mmol/L again, give another 50 ml bolus and keep feeding every 30 minutes. If consciousness worsens, recheck the sugar." },
    { type: "explain", line: "Prevention: feed 2-hourly straight away, day and night.", simple: "**Night feeds are the most often missed** and that is when children become hypoglycaemic. Never skip them." },

    { type: "h", text: "4 · Hypothermia" },
    { type: "explain", line: "If axillary temperature < 35 °C, take the rectal temperature with a low-reading thermometer. If rectal < 35.5 °C: feed straight away, rewarm and give antibiotics.", simple: "Normal thermometers may not read that low. Rewarm by:\n• Clothing the child **including the head**, covering with a warm blanket, heater or lamp nearby (not touching).\n• **Kangaroo care**: skin-to-skin on the mother's bare chest, both covered." },
    { type: "explain", line: "Prevention: keep covered and away from draughts, keep dry, avoid exposure (bathing, long examinations), let the child sleep with the mother.", simple: "Simple habits keep the child warm: change wet nappies and clothes quickly, examine one part at a time, close windows at night.", nurse: "Check temperature 2-hourly during rewarming; avoid burns from hot-water bottles or heaters." },

    { type: "h", text: "5 · Dehydration: ReSoMal" },
    { type: "explain", line: "It is difficult to judge dehydration in a severely malnourished child by clinical signs alone. Assume all children with watery diarrhoea may be dehydrated.", simple: "Sunken eyes and loose skin are already present from wasting, so they mislead you. That is why we treat on the history of watery diarrhoea." },
    { type: "explain", line: "ReSoMal 5 ml/kg every 30 minutes for 2 hours (oral or NG), then 5–10 ml/kg/h for the next 4–10 hours. Replace ReSoMal at 4, 6, 8 and 10 hours with F-75.", simple: "**ReSoMal** is a special ORS for malnutrition: **less sodium, more potassium**. Normal ORS has too much salt for these children.\nExample: a 7 kg child gets 35 ml every 30 minutes for 2 hours." },
    { type: "warn", text: "**Do not use IV fluids** for dehydration in SAM unless the child is in shock. The heart is weak and the cells hold salt: fast fluids cause **heart failure**. Stop rehydration if the pulse and breathing rate rise, the liver enlarges or oedema appears." },
    { type: "explain", line: "Monitor half-hourly for 2 hours, then hourly for 6–12 hours: pulse, respiratory rate, urine frequency, stool and vomit frequency.", simple: "Improving: slower pulse, passing urine, fewer stools. Danger: **pulse and breathing rate both rising** = fluid overload.", nurse: "Prevention: keep feeding F-75, give 50–100 ml ReSoMal after each watery stool, and encourage breastfeeding to continue." },

    { type: "h", text: "6 · Electrolytes" },
    { type: "explain", line: "Give extra potassium 3–4 mmol/kg/day and magnesium 0.4–0.6 mmol/kg/day. Use low-sodium rehydration fluid (ReSoMal). Prepare food without salt.", simple: "All malnourished children are **low in potassium and magnesium** but have **too much sodium** in their bodies, even if the blood sodium is low. Extra salt causes oedema and heart failure." },

    { type: "h", text: "7 · Infection" },
    { type: "explain", line: "Give antibiotics to every severely malnourished child, even without signs of infection.", simple: "Their immune system is so weak that they often have **no fever** even with a serious infection." },
    { type: "table", head: ["Situation", "Antibiotics (from the lecture)"], rows: [
      ["No obvious complications", "Co-trimoxazole 5 ml paediatric suspension orally twice daily for 5 days (2.5 ml if < 6 kg)"],
      ["Complications (shock, hypoglycaemia, hypothermia, lethargy)", "Ampicillin 50 mg/kg IM/IV 6-hourly for 2 days, then oral amoxicillin 15 mg/kg 8-hourly for 5 days; PLUS gentamicin 7.5 mg/kg IM/IV once daily for 7 days"],
    ] },

    { type: "h", text: "8 · Emergency: shock and severe anaemia" },
    { type: "explain", line: "Shock: give oxygen, IV 10% glucose 5 ml/kg, IV fluid 15 ml/kg over 1 hour (Ringer's lactate with 5% dextrose, half-normal saline with 5% dextrose, or half-strength Darrow's with 5% dextrose). Record pulse and breathing every 10 minutes. Give antibiotics.", simple: "Note the **smaller, slower** bolus than for a normal child (15 ml/kg over 1 hour instead of 20 ml/kg fast), because the heart is weak." },
    { type: "explain", line: "If improving (pulse and breathing slow down): repeat 15 ml/kg over 1 hour, then switch to ReSoMal 10 ml/kg/h orally or by NG for up to 10 hours, alternating with F-75.", simple: "Get off the drip and onto oral or tube rehydration as soon as possible." },
    { type: "explain", line: "If not improving after the first hour: assume septic shock. Give maintenance IV fluid 4 ml/kg/h while waiting for blood, then fresh whole blood 10 ml/kg slowly over 3 hours, then F-75.", simple: "A child who does not respond to fluid probably has severe infection, and more fluid would drown the heart. Blood carries oxygen and supports the circulation." },
    { type: "explain", line: "Severe anaemia: transfuse if Hb < 4 g/dl, or Hb 4–6 g/dl with respiratory distress. Whole blood 10 ml/kg over 3 hours, furosemide 1 mg/kg IV at the start.", simple: "Furosemide makes room in the circulation for the blood, so the heart is not overloaded.", nurse: "Watch for transfusion reactions: **fever, itchy rash, dark red urine, confusion, shock**. Stop the transfusion and report immediately if any occur." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define severe acute malnutrition.", "In a child 6–59 months: weight-for-height below −3 Z-score, or MUAC below 11.5 cm, or bilateral pitting oedema."],
      ["List the five common causes of death in severely malnourished children in the ICU.", "Hypoglycaemia, hypothermia, dehydration, electrolyte imbalance and infection."],
      ["How do you treat hypoglycaemia in a conscious malnourished child?", "50 ml of 10% glucose or 10% sucrose orally or by NG tube, then F-75 every 30 minutes for 2 hours, antibiotics, 2-hourly feeds day and night; recheck RBS after 30 minutes and 2 hours."],
      ["Why is ReSoMal used instead of standard ORS?", "Malnourished children have excess body sodium and low potassium; ReSoMal has less sodium and more potassium, preventing fluid overload and heart failure."],
      ["How is hypothermia managed?", "Feed immediately, rewarm (clothe including the head, warm blanket, heater nearby, or skin-to-skin with the mother), give antibiotics, check glucose, monitor temperature."],
      ["State the IV fluid regime for shock in a malnourished child.", "15 ml/kg over 1 hour of Ringer's lactate with 5% dextrose (or half-normal saline/half-strength Darrow's with 5% dextrose), with oxygen and 10% glucose 5 ml/kg; repeat once if improving, then ReSoMal; if not improving, treat as septic shock: maintenance fluid and whole blood 10 ml/kg over 3 hours."],
      ["When is blood transfusion indicated and what signs of a reaction do you watch for?", "Hb < 4 g/dl, or 4–6 g/dl with respiratory distress. Watch for fever, itchy rash, dark red urine, confusion and shock."],
    ] },
  ],
};
