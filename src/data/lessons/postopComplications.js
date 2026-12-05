// Post-operative complications, explained line by line from the JUTH surgery lecture.
export const POSTOP_LESSON = {
  id: "postoperative-complications-explained",
  title: "Post-operative complications explained",
  summary: "High-risk surgical patients, ASA grading, wound problems, SSI, post-op fever by day, DVT/PE, chest, cardiac, abdominal, urinary, neurological and psychiatric complications, and critical care of the surgical patient.",
  minutes: 26,
  blocks: [
    { type: "p", text: "Each part of the lecture is followed by **what it means in simple words** and **what the nurse does**. Post-op complications are picked up first by the nurse doing regular observations." },
    { type: "key", items: [["Post-op fever", "> 38 °C on 2 days, or > 39 °C once"], ["Atelectasis", "first 48 h"], ["Wound dehiscence", "day 5 – 8"], ["Infection / DVT fever", "day 5 – 7"], ["Abscess", "after day 7"], ["SSI window", "30 days (1 year with implant)"]] },

    { type: "h", text: "1 · Who is at risk" },
    { type: "explain", line: "Complications may come from the disease, the operation or unrelated factors. 10–15% of surgical patients are high-risk but account for 80% of surgical deaths.", simple: "A small group of patients cause most of the problems: the **elderly**, with **other diseases**, having **major or emergency** surgery. Identify them early and watch them most closely." },
    { type: "table", head: ["Patient factors", "Surgical factors", "Post-op care factors"], rows: [
      ["Ischaemic heart disease, COPD, diabetes", "Emergency surgery", "Inadequate critical care beds"],
      ["Advanced age, poor exercise tolerance", "Major, complex or body-cavity surgery", "Insufficient monitoring"],
      ["Poor nutrition, smoking, alcohol", "Large blood loss, long operations", "Late action when problems start"],
    ] },
    { type: "table", head: ["ASA class", "Description"], rows: [
      ["I", "Normal healthy patient"],
      ["II", "Mild systemic disease, no limitation"],
      ["III", "Severe systemic disease that limits activity"],
      ["IV", "Severe systemic disease that is a constant threat to life"],
      ["V", "Moribund: not expected to survive 24 h with or without surgery"],
    ] },
    { type: "explain", line: "Classification of complications: Grade I minor (no therapy), Grade II potentially life-threatening (A: medication; B: invasive procedure), Grade III lasting disability or organ resection, Grade IV death.", simple: "Complications are graded by **what treatment they need**." },
    { type: "explain", line: "General complications can follow any operation; local/specific complications relate to a particular operation.", simple: "General: chest infection, DVT, wound infection. Specific: e.g. a bile leak after gallbladder surgery." },

    { type: "h", text: "2 · Wound complications" },
    { type: "table", head: ["Problem", "What it is", "Treatment"], rows: [
      ["Haematoma", "Blood clot in the wound from poor haemostasis (risk: aspirin, heparin, hypertension, coughing)", "Evacuate clot, tie vessel, re-close. **Dangerous in the neck** (airway)"],
      ["Seroma", "Clear fluid collection after raising skin flaps (cut lymphatics)", "Aspirate, pressure dressing; sclerosant if recurrent"],
      ["Dehiscence", "Wound breaks open: superficial, deep (incisional hernia) or complete (burst abdomen)", "Cover bowel with moist sterile towel, morphine, nil by mouth, back to theatre"],
    ] },
    { type: "explain", line: "Dehiscence is common on days 5–8. The first sign is serosanguinous (pink) discharge from the wound; patients describe a \"popping\" sensation with coughing.", simple: "Pink watery fluid soaking the dressing around day 5–8 is a warning: the deep layers may have given way.", nurse: "If the bowel is out: lie the patient flat with knees bent, cover with sterile saline-soaked towels, do not push it back, keep nil by mouth, call the surgeon, prepare for theatre, reassure the patient." },
    { type: "explain", line: "Causes: systemic (age, diabetes, uraemia, immunosuppression, jaundice, sepsis, cancer, malnutrition, steroids) and local (poor closure, raised abdominal pressure, poor healing).", simple: "Anything that slows healing or strains the wound (coughing, vomiting, distension)." },

    { type: "h", text: "3 · Surgical site infection (SSI)" },
    { type: "explain", line: "Pus or infected fluid along the incision or deep tissues up to 30 days after surgery, or 1 year if an implant is present. The most common and costly hospital-acquired infection (38% of post-op complications).", simple: "Types (CDC): **superficial incisional** (skin and fat), **deep incisional** (fascia and muscle), **organ/space** (inside the abdomen or chest, e.g. an abscess).\nSigns: redness, pain, warmth, swelling, pus, fever, delayed healing." },
    { type: "explain", line: "Risk factors: contamination during surgery, co-morbidity and immunodeficiency, age > 70, major and emergency surgery.", simple: "Prevention:\n• Avoid shaving the operation site with a razor (clip if needed, just before surgery).\n• Correct antibiotic prophylaxis.\n• Leave the dressing on for at least **24 hours**: after that the wound is sealed.", nurse: "Aseptic technique for every dressing change; hand hygiene; check the wound and temperature daily; take a swab if discharge appears." },
    { type: "explain", line: "Uncontrolled infection can spread: fistulae, bacteraemia, sepsis, SIRS and multi-organ dysfunction.", simple: "See the sepsis lesson: SIRS is the same body-wide inflammation without infection (burns, trauma, pancreatitis)." },

    { type: "h", text: "4 · Post-operative fever: think by the day" },
    { type: "explain", line: "Fever = > 38 °C on 2 consecutive post-op days or > 39 °C on any day. The pattern matters: swinging fever suggests pus; persistent high fever suggests generalised infection.", simple: "Immunosuppressed patients may have a serious infection with little or no fever." },
    { type: "table", head: ["When", "Likely cause"], rows: [
      ["First 24–48 h", "Metabolic response to surgery; atelectasis (low-grade)"],
      ["Day 3–5", "Chest infection, UTI, cannula site infection"],
      ["Day 5–7", "Wound infection, DVT"],
      ["After day 7", "Abscess (deep collection), anastomotic leak"],
    ] },
    { type: "tip", text: "**The 5 Ws of post-op fever:** **W**ind (lungs, day 1–2), **W**ater (urine, day 3–5), **W**ound (day 5–7), **W**alking (DVT, day 5+), **W**onder drugs (drug fever, any time)." },
    { type: "explain", line: "Management: history, temperature chart, examination; resuscitate if septic; cultures of blood, urine, wound and drains; imaging; antibiotics, antipyretics and drainage of abscesses.", simple: "Find the cause before treating. Paracetamol lowers the number but does not cure the problem.", nurse: "Chart the temperature 4-hourly, inspect wound, cannula and catheter sites, encourage deep breathing and mobilisation, collect specimens before antibiotics." },

    { type: "h", text: "5 · DVT and pulmonary embolism" },
    { type: "explain", line: "DVT: a clot in the deep veins, usually of the legs. It can break loose and lodge in the lungs (pulmonary embolism).", simple: "Risk factors: prolonged bed rest, surgery, pregnancy (up to 6 weeks after delivery), contraceptive pill/HRT, obesity, smoking, cancer, heart failure, age > 60, previous DVT, long journeys." },
    { type: "explain", line: "60% of DVTs are silent. Signs: tender swollen calf, pain on dorsiflexion (Homan's sign), warmth, redness. PE: sudden breathlessness, pleuritic chest pain, fainting, tachycardia, coughing blood.", simple: "**Sudden breathlessness and chest pain in a post-op patient = think PE.** Give oxygen and call the doctor immediately." },
    { type: "explain", line: "Investigations: duplex ultrasound, venography, D-dimer. Treatment: heparin (APTT 1.5–2.5 × control), then warfarin for 3–6 months; thrombolysis; caval filter.", simple: "Today low molecular weight heparin (e.g. enoxaparin) under the skin is used more than IV heparin.", nurse: "Prevention: early mobilisation, leg exercises (foot pumps, ankle circles, knee pulls), compression stockings, prophylactic LMWH as prescribed, good hydration. Never massage a swollen calf." },

    { type: "h", text: "6 · Respiratory complications" },
    { type: "explain", line: "The most common cause of post-op morbidity; second cause of death in patients over 60. Common after chest and upper abdominal surgery, in smokers, the obese and those with lung disease.", simple: "Pain stops the patient taking deep breaths and coughing, so secretions collect and the lung bases collapse." },
    { type: "table", head: ["Complication", "Key points", "Treatment"], rows: [
      ["Atelectasis", "First 48 h; causes 90% of early fevers; fever, tachypnoea, crackles, reduced breath sounds", "Deep breathing, coughing, physio, suction, oxygen; prevent by early mobilisation and pre-op teaching"],
      ["Aspiration", "Unconscious, NG/ET tubes, full stomach, trauma; chemical pneumonitis; 50% mortality if massive", "Suction, oxygen, fluids, antibiotics; prevent by pre-op fasting, NG tube, careful intubation"],
      ["Pneumonia", "Commonest fatal chest complication; mixed organisms (Klebsiella, Pseudomonas); mortality 20–40%", "Clear secretions, antibiotics, oxygen"],
      ["Fat embolism", "12–72 h after long-bone fracture; breathlessness, confusion, petechial rash, fat in urine and sputum", "Oxygen, PEEP ventilation, supportive care"],
    ] },

    { type: "h", text: "7 · Cardiac complications" },
    { type: "list", items: [
      "**Myocardial infarction:** half are silent; triggered by hypotension and hypoxia. Chest pain, low BP, arrhythmias, ECG changes. ICU monitoring, oxygen, careful fluids, anticoagulation.",
      "**Heart failure:** usually fluid overload in a patient with a weak heart. Breathlessness, hypoxia, crackles. Diuretics, oxygen, respiratory support.",
      "**Dysrhythmias:** in the first 3 days; caused by low potassium, hypoxia, alkalosis, digoxin toxicity, stress. Heart block may need a pacemaker.",
    ] },
    { type: "explain", line: "Prevention: treat high blood pressure and heart failure before surgery.", simple: "A well-controlled heart copes better with the stress, fluid shifts and pain of surgery. Most cardiac complications are triggered by low BP, low oxygen or too much fluid after the operation.", nurse: "Accurate fluid balance; check potassium; report irregular pulse, chest pain or breathlessness; continuous ECG in high-risk patients." },

    { type: "h", text: "8 · Abdominal complications" },
    { type: "explain", line: "Haemoperitoneum is the commonest cause of shock in the first 24 hours after abdominal surgery.", simple: "Signs: rising pulse, falling BP and urine, thirst, cold extremities, increasing abdominal girth, falling Hb. Treat with fluids and blood; if hypotension persists, back to theatre.", nurse: "Check drains and dressings for blood, measure abdominal girth, report a rising pulse early." },
    { type: "table", head: ["Complication", "Clues", "Treatment"], rows: [
      ["Paralytic ileus", "Distension, absent bowel sounds, no flatus; normal gut returns in 24–48 h", "Nil by mouth, NG drainage, IV fluids, correct potassium"],
      ["Acute gastric dilatation", "Ill, distended upper abdomen, hiccups, vomiting; low K⁺ and Cl⁻, alkalosis", "NG decompression"],
      ["Mechanical obstruction", "Colicky pain, air-fluid levels on X-ray", "NG suction; laparotomy if it fails"],
      ["Faecal impaction", "Elderly, opioids; constipation or overflow diarrhoea", "Rectal exam, enema"],
      ["C. difficile colitis", "After antibiotics; severe diarrhoea, distension", "Stop the antibiotic, oral vancomycin or metronidazole, isolation"],
      ["Pancreatitis, cholecystitis, liver dysfunction", "Pain, jaundice; check amylase/lipase, ultrasound, CT", "Specific to cause"],
      ["Parotitis", "Elderly, dehydrated, poor mouth care, NG tube; painful swollen parotid", "Fluids, mouth care, antibiotics, drain abscess"],
    ] },
    { type: "explain", line: "Drains can introduce infection or erode into organs or vessels causing fistula or bleeding.", simple: "A drain lets fluid out, but it is also a path for germs in, and a hard tube left too long can wear through a nearby organ or vessel.", nurse: "Record drain output and character; keep the system closed and below the wound level; report sudden blood or bile." },

    { type: "h", text: "9 · Urinary, neurological and psychiatric" },
    { type: "list", items: [
      "**Urinary retention and UTI:** check bladder, encourage voiding, catheter care.",
      "**Stroke:** elderly with atherosclerosis who become hypotensive; after carotid and heart surgery.",
      "**Convulsions:** epilepsy, metabolic upset, drugs: protect, control the fit, treat the cause.",
      "**Post-op psychosis / delirium:** often day 3; confusion, fear, disorientation. Rule out hypoxia, sepsis and metabolic causes first.",
      "**ICU syndrome:** sleep deprivation, noise and lights cause disorientation. Reduce noise, allow sleep, day-night routine.",
      "**Delirium tremens:** alcoholics who stop suddenly (within 2 weeks); tremor, agitation, hallucinations, seizures, fever; can burst the wound. Benzodiazepines, thiamine (vitamin B1), magnesium, fluids.",
      "**Air embolism (from IV lines):** sudden hypotension, raised JVP, tachycardia. Lay the patient on the **left side, head down**, oxygen; aspirate air if a central line is in place.",
    ] },

    { type: "h", text: "10 · Critical care of the high-risk surgical patient" },
    { type: "list", items: [
      "Ensure tissue perfusion and oxygenation; watch urine output, GCS, capillary refill and core-peripheral temperature gap.",
      "Basic monitoring: continuous ECG, SpO₂; plus arterial gases and cardiac output where needed.",
      "Glucose control; transfusion threshold Hb about 7–8 g/dl; steroids in septic shock with adrenal insufficiency.",
      "Early enteral feeding; DVT prophylaxis (LMWH, stockings).",
      "Respiratory support on the first post-op day where needed; fluids, then inotropes or vasopressors if needed.",
      "**Critical care outreach** (\"critical care without walls\"): a nurse-led team that reviews deteriorating patients on the wards.",
      "**Goal-directed therapy:** fluids and inotropes given to reach set targets of oxygen delivery (e.g. oesophageal Doppler-guided fluids).",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Who is a high-risk surgical patient?", "Typically an elderly patient with co-existing disease (IHD, COPD, diabetes, poor nutrition, poor exercise tolerance) undergoing major, complex or emergency surgery; 10–15% of patients but 80% of deaths."],
      ["State the ASA classification.", "I healthy; II mild systemic disease; III severe systemic disease limiting activity; IV severe systemic disease that is a constant threat to life; V moribund, not expected to survive 24 h."],
      ["Describe the nursing management of burst abdomen.", "Reassure, lie flat with knees flexed, cover the bowel with sterile saline-soaked towels, do not reduce it, nil by mouth, analgesia (morphine), inform the surgeon, prepare for theatre, monitor vital signs."],
      ["List the causes of post-operative fever by timing.", "First 48 h: metabolic response, atelectasis. Day 3–5: chest infection, UTI, cannula infection. Day 5–7: wound infection, DVT. After day 7: abscess or anastomotic leak."],
      ["Mention five risk factors for DVT and three preventive measures.", "Immobility, major surgery, pregnancy/puerperium, oral contraceptives/HRT, obesity, smoking, cancer, age > 60, previous DVT. Prevention: early mobilisation and leg exercises, compression stockings, prophylactic LMWH, hydration."],
      ["What is the commonest cause of shock in the first 24 hours after abdominal surgery and how does it present?", "Haemoperitoneum (bleeding): tachycardia, hypotension, oliguria, thirst, cold extremities, increasing abdominal girth, falling Hb."],
      ["How is air embolism recognised and managed?", "Sudden hypotension, raised JVP, tachycardia (and breathlessness). Place the patient on the left side with head down, give 100% oxygen, aspirate air via a central line if present, call for help."],
      ["Define surgical site infection and give three preventive measures.", "Infection of the incision or deep tissues/organ space within 30 days of surgery (1 year with implant). Prevention: avoid razor shaving, appropriate antibiotic prophylaxis, asepsis, leave dressing 24 h, hand hygiene, good nutrition and glucose control."],
    ] },
  ],
};
