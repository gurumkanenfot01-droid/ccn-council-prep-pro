// IPPV, PEEP and CPAP, and the physiological changes in patients on IPPV,
// explained line by line from the JUTH anaesthesia lectures.
export const IPPV_LESSON = {
  id: "ippv-peep-cpap-explained",
  title: "IPPV, PEEP and CPAP: how they work and how they affect the body",
  summary: "What IPPV is, indications and technique, PEEP vs CPAP, best PEEP, and the effects of positive pressure on the heart, lungs, kidneys and gut, with complications.",
  minutes: 20,
  blocks: [
    { type: "p", text: "This lesson combines two anaesthesia lectures: **The use of IPPV, PEEP and CPAP** and **Physiologic changes in patients on IPPV**. Each line is followed by **what it means in simple words** and **what the nurse does**." },
    { type: "key", items: [["Physiologic PEEP", "3 – 5 cmH₂O"], ["High PEEP", "15 – 20 cmH₂O"], ["Super PEEP", "> 20 cmH₂O"], ["I:E ratio", "1:2"], ["Urine on IPPV", "can fall by up to 40%"]] },

    { type: "h", text: "1 · What IPPV is" },
    { type: "explain", line: "IPPV (intermittent positive pressure ventilation) is a form of controlled ventilation.", simple: "Normally we **suck** air in: the diaphragm moves down and creates a negative pressure in the chest. On IPPV the machine **blows** air in under positive pressure. Everything that follows comes from this one difference." },
    { type: "explain", line: "History: Vesalius (1543, pig), Hooke (1667, bellows in a dog); first used for CPR; wider use in anaesthesia in the 1940s with muscle relaxants; ICU use grew after the 1952 polio epidemic in Denmark.", simple: "In Copenhagen in 1952, polio paralysed the breathing muscles of many patients. Medical students hand-ventilated them for weeks, and death rates fell dramatically. This was the birth of the modern ICU." },
    { type: "explain", line: "Modified forms include IMV and pressure-controlled ventilation, mainly used in the ICU, especially for weaning.", simple: "IMV/SIMV gives a set number of machine breaths and lets the patient breathe in between: useful as the patient gets stronger." },

    { type: "h", text: "2 · Indications and technique" },
    { type: "table", head: ["ICU indications", "Anaesthetic indications"], rows: [
      ["Respiratory failure", "When muscle relaxation (neuromuscular blockade) is needed"],
      ["Head injury (to control CO₂ and protect the airway)", "Thoracic surgery"],
      ["After CPR, coma, poisoning", "Inadequate breathing; to control PaCO₂"],
      ["Severe shock, exhaustion", "To reduce volatile agent needs (e.g. heart disease); respiratory disease"],
    ] },
    { type: "explain", line: "Usually via a tracheal tube, but LMA, face mask or tracheostomy can be used; manually or by ventilator.", simple: "A cuffed tube in the trachea is the safest route because it seals the airway and protects the lungs from vomit." },
    { type: "explain", line: "Tidal volume 10–15 ml/kg at 10–12 breaths/min, I:E ratio 1:2; neuromuscular blockade or deep anaesthesia with opioids; sedative/opioid infusions in the ICU.", simple: "The 10–15 ml/kg figure is the traditional **theatre** setting. In the **ICU** today we use smaller breaths, **6–8 ml/kg** of ideal body weight, because big breaths over days injure the lungs (volutrauma).", nurse: "Monitoring is essential to confirm gas exchange and to detect **disconnection**: keep alarms on and audible, check SpO₂, ETCO₂ and chest movement." },

    { type: "h", text: "3 · PEEP and CPAP" },
    { type: "explain", line: "PEEP: positive pressure applied and maintained during expiration. It increases FRC by recruiting non-functional alveoli.", simple: "At the end of breathing out, the pressure in the lungs normally falls to zero and small, sick alveoli collapse. PEEP keeps a little pressure in them so they **stay open**, like keeping a balloon slightly inflated so it is easier to blow up again." },
    { type: "figure", name: "peepAlveoli", caption: "PEEP keeps alveoli open at the end of expiration, so more lung is available for oxygen." },
    { type: "explain", line: "It is applied when oxygenation does not improve despite a high FiO₂.", simple: "If giving more oxygen does not help, the problem is collapsed alveoli (shunt). Opening them with PEEP works better than more oxygen." },
    { type: "explain", line: "CPAP: positive pressure maintained during both inspiration and expiration, in a spontaneously breathing patient.", simple: "The patient does all the breathing; the machine just keeps a constant pressure. Used for weaning, sleep apnoea, and to improve oxygenation (e.g. one-lung anaesthesia, pulmonary oedema)." },
    { type: "explain", line: "CPAP reduces the work of breathing but at the cost of a higher mean airway pressure. Modern ventilator PEEP closely resembles CPAP.", simple: "Open alveoli are easier to inflate, so the patient tires less. But the constant pressure is always pressing on the heart (see below)." },
    { type: "explain", line: "Benefits: increased FRC, tidal ventilation raised above closing capacity, better compliance, corrected V/Q mismatch and better oxygenation.", simple: "**Closing capacity** is the lung volume at which small airways start to close. PEEP keeps the lung above it, so air reaches the alveoli where blood flows." },
    { type: "warn", text: "**Too much PEEP** over-stretches alveoli: more dead space, stiffer lungs, harder work of breathing, higher pulmonary vascular resistance (strain on the right heart) and **barotrauma**, especially above 20 cmH₂O: pneumothorax, pneumomediastinum, pneumopericardium, subcutaneous emphysema, pneumoperitoneum, bronchopleural fistula." },
    { type: "explain", line: "Optimum (best) PEEP: the level giving the least shunting without reducing cardiac output; add in steps of 3–5 cmH₂O. Above 15 cmH₂O, pulmonary artery pressure monitoring may be needed.", simple: "Raise PEEP a little at a time and watch both the **oxygen** (should improve) and the **blood pressure** (should not fall). Stop at the level where the gain is greatest and the harm smallest." },
    { type: "table", head: ["Term", "Meaning"], rows: [
      ["Physiologic PEEP", "3–5 cmH₂O: replaces the natural PEEP lost when a tube bypasses the larynx"],
      ["High PEEP", "15–20 cmH₂O"],
      ["Super PEEP", "> 20 cmH₂O: high barotrauma risk"],
      ["Auto-PEEP (intrinsic)", "Air trapped because there is not enough time to breathe out (asthma, COPD, fast rates)"],
      ["Appropriate PEEP", "The level with the least dead space"],
    ] },

    { type: "h", text: "4 · Effects of IPPV on the body" },
    { type: "explain", line: "Intrapleural pressure becomes positive (up to about +5 cmH₂O) during inspiration, instead of negative as in spontaneous breathing.", simple: "In normal breathing the chest pressure is negative (about −5 cmH₂O) and this **sucks** venous blood back to the heart. On IPPV the chest is squeezed with every breath instead." },
    { type: "explain", line: "Cardiovascular: reduced venous return and cardiac output (low BP, worse in hypovolaemia or autonomic neuropathy); raised pulmonary vascular resistance; reduced LV filling, especially with PEEP; raised CVP and reduced venous drainage from the head, so ICP may rise.", simple: "Less blood gets back to the heart, so less is pumped out and the BP falls. This is why patients often drop their BP **right after intubation**, especially if they are dry.", nurse: "Have IV fluid ready at intubation; monitor BP closely after starting IPPV or raising PEEP; remember the CVP reads higher on a ventilator; head up 30° in head injury." },
    { type: "explain", line: "Respiratory: compliance and FRC fall; atelectasis in dependent lung increases the A-a O₂ gradient and dead space. PEEP and larger tidal volumes reduce this.", simple: "The bottom parts of the lungs (nearest the bed) collapse under the weight above them.", nurse: "Turn the patient 2-hourly, physiotherapy, suction as needed, and keep the PEEP that was prescribed." },
    { type: "explain", line: "Renal: lower BP and higher venous pressure reduce renal perfusion and GFR; renin–angiotensin and vasopressin (ADH) increase. Urine output falls by up to 40% with sodium retention.", simple: "The kidneys think the body is short of blood, so they hold water and salt. Ventilated patients tend to become puffy and oedematous.", nurse: "Strict fluid balance chart, hourly urine, daily weight." },
    { type: "explain", line: "GIT: ileus is common with prolonged IPPV; reduced mesenteric (gut) blood flow.", simple: "The gut slows down: abdominal distension, large NG aspirates, absent bowel sounds, constipation.", nurse: "Monitor bowel sounds and NG aspirates, start enteral feeding early as prescribed, give stress-ulcer prophylaxis, prevent constipation." },

    { type: "h", text: "5 · Complications of mechanical ventilation" },
    { type: "list", items: [
      "**Intubation:** trauma to teeth and larynx, tube displacement or blockage, oesophageal or bronchial intubation.",
      "**Raised intrathoracic pressure:** hypotension, reduced renal blood flow (renal insufficiency or failure), reduced mesenteric blood flow.",
      "**Barotrauma:** pneumothorax, pneumoperitoneum, pneumomediastinum, subcutaneous emphysema.",
      "**Infection:** ventilator-associated pneumonia (VAP).",
      "**Psychological:** depression, anxiety, delirium.",
      "**Equipment:** undetected disconnection.",
    ] },
    { type: "warn", text: "**Sudden fall in SpO₂ or BP on the ventilator: DOPE** – Displacement of the tube, Obstruction (secretions), Pneumothorax, Equipment failure. Disconnect and hand-ventilate with 100% oxygen while you check." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define IPPV and state four indications.", "Intermittent positive pressure ventilation is a form of controlled ventilation where gas is blown into the lungs under positive pressure. Indications: respiratory failure, head injury, post-CPR/coma, when neuromuscular blockade is needed, thoracic surgery, to control PaCO₂."],
      ["Differentiate PEEP from CPAP.", "PEEP is positive pressure maintained at the end of expiration during mechanical ventilation. CPAP is a constant positive pressure during both inspiration and expiration in a spontaneously breathing patient; it lowers the work of breathing but raises mean airway pressure."],
      ["How does PEEP improve oxygenation?", "It keeps partially collapsed alveoli open, increasing FRC, keeping tidal ventilation above closing capacity, improving compliance and correcting V/Q mismatch (reducing shunt)."],
      ["Explain the cardiovascular effects of IPPV.", "Positive intrathoracic pressure reduces venous return and cardiac output (hypotension, especially in hypovolaemia), raises pulmonary vascular resistance, reduces left ventricular filling, raises CVP and reduces cerebral venous drainage, so ICP may rise."],
      ["Why does urine output fall in patients on IPPV?", "Reduced BP and raised venous pressure lower renal perfusion and GFR; renin–angiotensin and vasopressin are stimulated, causing water and sodium retention (urine falls by up to 40%)."],
      ["List five complications of mechanical ventilation.", "Complications of intubation, hypotension, renal impairment, reduced gut blood flow/ileus, barotrauma (pneumothorax, pneumomediastinum, subcutaneous emphysema), VAP, depression, undetected disconnection."],
      ["What is best PEEP?", "The level of PEEP that produces the least shunting (best oxygenation) without reducing cardiac output; usually reached by adding 3–5 cmH₂O at a time."],
    ] },
  ],
};
