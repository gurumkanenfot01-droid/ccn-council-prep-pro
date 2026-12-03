// Learning section content: longer, structured lessons (separate from the
// bullet-point Study Notes and the quiz bank).
//
// To add a lesson, add an object to a module's `lessons` array (or add a new
// module). Each lesson is a list of blocks, rendered in order:
//   { type: "h",     text }                 sub-heading
//   { type: "p",     text }                 paragraph
//   { type: "list",  items: [..] }          bullet list
//   { type: "steps", items: [..] }          numbered steps
//   { type: "table", head: [..], rows: [[..], ..] }
//   { type: "key",   items: [[label, value], ..] }   key numbers to remember
//   { type: "tip",   text }                 exam tip (green)
//   { type: "warn",  text }                 caution (red)
//   { type: "qa",    items: [[question, answer], ..] }  tap-to-reveal questions
// Text may use **double asterisks** for bold.
// Lesson ids must stay unchanged once published: students' "done" ticks are saved by id.

export const LEARNING_MODULES = [
  {
    id: "respiratory",
    title: "Respiratory & Ventilation",
    icon: "🫁",
    description: "Blood gases, oxygen therapy and the mechanical ventilator.",
    lessons: [
      {
        id: "abg-six-steps",
        title: "Reading an ABG in 6 steps",
        summary: "A fixed order that works for every arterial blood gas question.",
        minutes: 6,
        blocks: [
          { type: "p", text: "Examiners give you a set of numbers and ask for the disorder. Read them in the **same order every time** and you will not get lost." },
          { type: "key", items: [["pH", "7.35 – 7.45"], ["PaCO₂", "35 – 45 mmHg (4.7 – 6.0 kPa)"], ["HCO₃⁻", "22 – 26 mmol/L"], ["PaO₂", "80 – 100 mmHg (10.7 – 13.3 kPa)"], ["Base excess", "−2 to +2"]] },
          { type: "h", text: "The six steps" },
          { type: "steps", items: [
            "**pH:** below 7.35 is acidosis; above 7.45 is alkalosis.",
            "**PaCO₂:** the respiratory value. High CO₂ makes blood acidic.",
            "**HCO₃⁻:** the metabolic value. Low bicarbonate makes blood acidic.",
            "**Which one matches the pH?** That one is the cause.",
            "**Is the other one moving the opposite way?** Then the body is compensating. If pH is back in the normal range, it is fully compensated.",
            "**PaO₂:** below 80 mmHg is hypoxaemia; below 60 mmHg is respiratory failure.",
          ] },
          { type: "tip", text: "**ROME:** Respiratory = Opposite (pH falls as CO₂ rises), Metabolic = Equal (pH and HCO₃⁻ move the same way)." },
          { type: "h", text: "Worked examples" },
          { type: "table", head: ["pH", "PaCO₂", "HCO₃⁻", "Answer"], rows: [
            ["7.25", "60", "25", "Uncompensated respiratory acidosis"],
            ["7.30", "30", "15", "Metabolic acidosis, partly compensated (e.g. DKA)"],
            ["7.50", "28", "24", "Respiratory alkalosis (e.g. anxiety, over-ventilation)"],
            ["7.48", "46", "33", "Metabolic alkalosis (e.g. vomiting, NG suction)"],
          ] },
          { type: "warn", text: "Always check the sample was arterial and analysed quickly. Air bubbles and delay change PaO₂ and PaCO₂." },
          { type: "qa", items: [
            ["pH 7.32, PaCO₂ 55, HCO₃⁻ 30. What is it?", "Respiratory acidosis, partly compensated: pH is low, CO₂ is high (matches), and HCO₃⁻ has risen to compensate but pH is still abnormal."],
            ["What does ROME stand for?", "Respiratory Opposite, Metabolic Equal."],
          ] },
        ],
      },
      {
        id: "ventilator-settings",
        title: "Starting ventilator settings",
        summary: "The numbers to quote when setting up a ventilator, and what to change after the blood gas.",
        minutes: 5,
        blocks: [
          { type: "key", items: [["Tidal volume", "6 – 8 ml/kg ideal body weight"], ["Rate", "12 – 20 breaths/min"], ["FiO₂", "Start 1.0, reduce to keep SpO₂ 92 – 96%"], ["PEEP", "5 cmH₂O"], ["I:E ratio", "1:2"], ["Plateau pressure", "below 30 cmH₂O"]] },
          { type: "h", text: "Common modes" },
          { type: "list", items: [
            "**CMV / Assist-control:** every breath is a full machine breath.",
            "**SIMV:** set number of machine breaths; the patient can breathe in between. Used for weaning.",
            "**Pressure support (PSV):** the patient starts every breath and the machine helps. Needs a working breathing drive.",
            "**CPAP:** constant pressure; all breaths are the patient's own.",
          ] },
          { type: "h", text: "After the blood gas" },
          { type: "table", head: ["Problem", "Change"], rows: [
            ["PaCO₂ too high", "Increase rate or tidal volume"],
            ["PaCO₂ too low", "Decrease rate or tidal volume"],
            ["PaO₂ too low", "Increase FiO₂ or PEEP"],
            ["PaO₂ high on FiO₂ above 0.6", "Reduce FiO₂ first"],
          ] },
          { type: "tip", text: "Minute volume = tidal volume × rate. 450 ml × 14 = 6.3 L/min (normal 5 – 8 L/min)." },
          { type: "warn", text: "If the patient is distressed or an alarm will not settle: disconnect, bag with 100% oxygen, then check **DOPE** (Displacement, Obstruction, Pneumothorax, Equipment)." },
        ],
      },
      {
        id: "icu-life-threatening-asthma",
        title: "ICU management of life-threatening asthma",
        summary: "Lecture slides: why ICU, assessment, ventilation, settings, alarms and drug delivery.",
        minutes: 6,
        blocks: [
          { type: "h", text: "Why admit to ICU" },
          { type: "list", items: [
            "Close monitoring, observation and treatment.",
            "Better facilities, equipment and trained personnel.",
            "To correct hypoxaemia and ventilatory failure.",
            "Higher risk of death from dysrhythmia and cardiopulmonary arrest caused by hypoxia, dehydration, acidosis and electrolyte derangement (low K⁺).",
          ] },
          { type: "h", text: "Assessment" },
          { type: "p", text: "Full assessment begins with the **A, B, C** of resuscitation, then the degree of:" },
          { type: "list", items: ["Respiratory distress", "Oxygenation", "Obstruction", "Volume status", "Electrolyte balance", "Cardiac status", "Differential diagnoses"] },
          { type: "h", text: "Treatment" },
          { type: "list", items: [
            "All treatments started for severe asthma continue.",
            "Failure to respond or worsening features warrant ICU admission.",
            "**Mechanical ventilation is the mainstay.**",
            "NIV may be tried with close monitoring (weak evidence).",
          ] },
          { type: "h", text: "Mechanical ventilation" },
          { type: "table", head: ["Indication", "Examples"], rows: [
            ["Absolute", "Cardiopulmonary arrest, decreasing level of consciousness, severe refractory hypoxaemia"],
            ["Relative", "Worsening despite initial treatment, fatigue and somnolence, cardiovascular compromise, pneumothorax"],
          ] },
          { type: "p", text: "**Intubation:** consent, pre-medicate, pre-load, anaesthesia, ETT. Neuromuscular block as needed." },
          { type: "p", text: "**Modes:** pressure control or bilevel ventilation and SIMV. As the patient improves and breathes, switch to pressure support ventilation." },
          { type: "h", text: "Ventilator settings in asthma" },
          { type: "p", text: "Limit airway pressure and accept moderate hypercarbia and respiratory acidosis. A slow rate gives enough time to breathe out." },
          { type: "key", items: [["FiO₂", "1.0 at first"], ["I:E ratio", "longer than 1:2"], ["Tidal volume", "5 – 7 ml/kg"], ["Rate", "8 – 10 breaths/min"], ["Inspiratory pressure", "30 – 35 cmH₂O (PCV)"], ["Peak pressure", "below 40 cmH₂O"], ["PEEP", "minimal, below 5 cmH₂O"]] },
          { type: "tip", text: "Humidify the gas to reduce thick secretions, drying and spasm." },
          { type: "h", text: "Alarms and complications" },
          { type: "p", text: "Set alarms for peak pressure, low tidal volume and low minute ventilation. With very high airway pressure or a sudden fall in tidal volume, exclude **ETT blockage, lobar collapse and pneumothorax**." },
          { type: "warn", text: "**Complications of MV:** barotrauma, atelectrauma, volutrauma, VAP, hypotension, cardiac stunning, arrhythmias, rhabdomyolysis, lactic acidosis." },
          { type: "h", text: "Giving inhaled drugs on the ventilator" },
          { type: "list", items: [
            "**MDI:** spacer or holding chamber on the inspiratory limb (not the Y-piece); briefly stop humidification; actuate during lung inflation; large ETT and long inspiratory time.",
            "**Jet nebuliser:** on the inspiratory limb; breath-triggering, longer inspiratory time and slower rate help; use a spacer and high fill volume; stop humidification; consider continuous nebulisation.",
            "**Ultrasonic nebuliser:** on the inspiratory limb before a spacer; high power setting; high fill volume; maximise inspiratory time; the drug must be stable during ultrasonic nebulisation.",
          ] },
          { type: "h", text: "If the ventilated patient is not responding" },
          { type: "list", items: ["Manual chest compression", "Mucolytics", "Inhalational anaesthetic agents", "Heliox", "Magnesium sulphate", "Leukotriene inhibitors", "Platelet-activating factor antagonists", "Nitric oxide"] },
          { type: "h", text: "Outcome and follow-up" },
          { type: "p", text: "ICU admission means a **poor prognosis** for an asthmatic patient. Follow up carefully: psychological issues, triggers, adherence, anti-inflammatory treatment and a written asthma action plan." },
          { type: "qa", items: [
            ["State the absolute indications for mechanical ventilation in acute severe asthma.", "Cardiopulmonary arrest, decreasing level of consciousness and severe refractory hypoxaemia."],
            ["Why is a slow ventilator rate used in asthma?", "It allows a long expiratory time so trapped air can leave the lungs, which limits airway pressure (permissive hypercapnia is accepted)."],
            ["The airway pressure suddenly rises and tidal volume falls. What three things do you exclude?", "ETT blockage, lobar collapse and pneumothorax."],
          ] },
        ],
      },
    ],
  },
  {
    id: "cardiac",
    title: "Cardiac & Resuscitation",
    icon: "🫀",
    description: "Rhythms, defibrillation and cardioversion.",
    lessons: [
      {
        id: "defib-vs-cardioversion",
        title: "Defibrillation vs cardioversion",
        summary: "Two shocks that look alike but are used for different patients.",
        minutes: 4,
        blocks: [
          { type: "table", head: ["", "Defibrillation", "Synchronised cardioversion"], rows: [
            ["Patient", "No pulse", "Has a pulse"],
            ["Rhythms", "VF, pulseless VT", "Unstable SVT, AF, flutter, VT with pulse"],
            ["SYNC button", "Off", "On, marker on every R wave"],
            ["Energy (biphasic)", "150 – 200 J", "70 – 150 J, escalating"],
            ["Sedation", "No", "Yes"],
          ] },
          { type: "p", text: "Cardioversion is **timed to the R wave** so the shock does not land on the T wave. A shock on the T wave (R-on-T) can cause ventricular fibrillation." },
          { type: "tip", text: "Many defibrillators switch SYNC off after each shock. Press SYNC again before a second cardioversion shock." },
          { type: "warn", text: "If the patient goes into VF during cardioversion: SYNC off, start CPR and defibrillate straight away." },
          { type: "qa", items: [
            ["Name the four adverse features that call for cardioversion.", "Shock, syncope, myocardial ischaemia (chest pain) and heart failure."],
            ["Can you defibrillate asystole?", "No. Asystole is not shockable: give CPR and adrenaline 1 mg."],
          ] },
        ],
      },
    ],
  },
];
