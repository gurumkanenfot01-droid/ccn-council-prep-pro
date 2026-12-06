// Hypertension and surgery, explained from the JUTH surgery lecture (Prof A. Z. Sule).
export const HTN_SURGERY_LESSON = {
  id: "hypertension-and-surgery-explained",
  title: "Hypertension and surgery explained",
  summary: "BP categories (ACC/AHA 2017), types of hypertension, end-organ damage, pre-operative assessment, which drugs to continue or withhold, when to cancel surgery, and intra- and post-operative BP problems.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. Up to 25% of patients for non-cardiac surgery and 80% for cardiac surgery are hypertensive." },
    { type: "key", items: [["Hypertension", "≥ 130/80 mmHg"], ["Cancel elective surgery", "SBP ≥ 180 or DBP ≥ 110"], ["SBP ≥ 200", "twice the risk of death"], ["Day of surgery", "take most BP drugs with a sip of water"], ["Withhold", "ACE-i/ARB ~24 h; diuretics"]] },

    { type: "h", text: "1 · Definitions" },
    { type: "table", head: ["Category (ACC/AHA 2017)", "Systolic", "Diastolic"], rows: [
      ["Normal", "< 120", "< 80"],
      ["Elevated", "120–129", "< 80"],
      ["Stage 1", "130–139", "80–89"],
      ["Stage 2", "≥ 140", "≥ 90"],
    ] },
    { type: "explain", line: "Systolic pressure rises into the 9th decade; diastolic rises until the mid-50s then falls, widening the pulse pressure from large-artery stiffness.", simple: "Old, stiff arteries cannot stretch, so the top number rises and the bottom number falls. Hypertension is the \"**silent killer**\": most people have no symptoms until damage is done." },
    { type: "table", head: ["Type", "Key points"], rows: [
      ["Primary (essential)", "No single cause: genes, age, smoking, alcohol, salt, obesity, inactivity, low-potassium diet"],
      ["Secondary (5–15%)", "Renal artery stenosis, Cushing's, hyperaldosteronism, phaeochromocytoma, sleep apnoea, thyroid disease, coarctation. Red flags: young without risk factors, sudden rise, resistant HTN"],
      ["Resistant", "Above target despite 3 drugs"],
      ["Isolated systolic", "SBP > 140 with DBP < 90; up to 15% of over-60s"],
      ["Malignant (emergency)", "SBP > 180 / DBP > 120 with organ damage: stroke, MI, kidney failure; chest pain, visual change, confusion"],
    ] },
    { type: "explain", line: "Hypertension causes atherosclerosis: ischaemic and haemorrhagic stroke, kidney damage (2nd cause of end-stage renal disease after diabetes), left ventricular hypertrophy and heart failure.", simple: "Peri-operative dangers: excess bleeding, myocardial ischaemia or infarction, heart failure and acute pulmonary oedema." },

    { type: "h", text: "2 · Pre-operative assessment" },
    { type: "explain", line: "Three questions: is it primary or secondary? Is it severe (repeat readings to exclude white-coat hypertension)? Are target organs involved?", simple: "The answers decide whether surgery can go ahead safely and what tests are needed." },
    { type: "list", items: [
      "**History:** chest pain, breathlessness on exertion, paroxysmal nocturnal dyspnoea, how far they can walk or how many flights of stairs they can climb, stroke/TIA, kidney symptoms, visual change.",
      "**Examination:** S3 gallop (heart failure), S4 (stiff LV), distended neck veins, crackles, neurological deficits, fundoscopy (haemorrhages, papilloedema).",
      "**Investigations:** for major surgery ECG and echocardiogram (LVH, wall motion, ejection fraction); U&E and creatinine (50% of kidney function may be lost before creatinine rises); FBC if blood loss expected; cardiology review if needed.",
    ] },

    { type: "h", text: "3 · Drugs on the day of surgery" },
    { type: "table", head: ["Drug", "Day of surgery"], rows: [
      ["Most antihypertensives (CCBs, β-blockers)", "**Take with a sip of water**"],
      ["β-blockers already taken long term", "**Continue** (stopping causes rebound tachycardia); do not start new β-blockers just before surgery"],
      ["ACE inhibitors / ARBs", "Often **withheld for ~24 h** (risk of severe hypotension under anaesthesia)"],
      ["Diuretics", "Usually withheld because of the overnight fast (may continue in heart failure)"],
    ] },
    { type: "explain", line: "The nurse prepares the hypertensive patient on the morning of surgery.", simple: "Most BP tablets should still be taken with a small sip of water even while fasting.", nurse: "On the morning of surgery: give the prescribed BP tablets with a sip of water, check and record BP, and report SBP ≥ 180 or DBP ≥ 110 to the anaesthetist before the patient goes to theatre." },

    { type: "h", text: "4 · When to cancel elective surgery" },
    { type: "list", items: [
      "**Cancel** if SBP ≥ 180 and/or DBP ≥ 110, especially with no history of hypertension or despite taking medication that morning.",
      "**SBP ≥ 200:** cancel (twice the risk of death).",
      "**BP 160/100:** can usually proceed safely with good anaesthetic management.",
      "**SBP 180/DBP 110 but medication not taken:** give the oral drug with a sip of water (or IV antihypertensive + anxiolytic such as midazolam) and move the case later on the list.",
      "**Emergency surgery** goes ahead despite high BP: review or do ECG/echo, arterial line, antihypertensives ready into recovery and ICU.",
    ] },

    { type: "h", text: "5 · During and after surgery" },
    { type: "explain", line: "Hypertensive patients swing: BP and HR rise at induction, then fall (vasodilatation, reduced cardiac output) during anaesthesia. Regional techniques (spinal, epidural) may be considered.", simple: "Their BP is **labile** (unstable): both very high and very low readings are dangerous." },
    { type: "explain", line: "Post-op systolic hypertension (> 180) occurs in up to 20% after non-cardiac surgery and causes stroke, myocardial injury, arrhythmias and bleeding. BP may also fall from analgesics, the procedure or infection.", simple: "Before giving antihypertensives for a high post-op BP, look for simple causes: **pain, a full bladder, anxiety, hypoxia, cold/shivering**.", nurse: "Check for bladder distension and inadequate pain relief first; monitor BP closely; restart regular antihypertensives as soon as the patient can take oral drugs." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Classify blood pressure according to the ACC/AHA 2017 guideline.", "Normal < 120/< 80; elevated 120–129/< 80; stage 1 130–139/80–89; stage 2 ≥ 140/≥ 90."],
      ["List five causes of secondary hypertension.", "Renal artery stenosis, Cushing's syndrome, hyperaldosteronism, phaeochromocytoma, obstructive sleep apnoea, thyroid disorders, coarctation of the aorta."],
      ["What are the peri-operative complications of hypertension?", "Excess surgical bleeding, myocardial ischaemia/infarction, congestive heart failure, acute pulmonary oedema, arrhythmias, stroke, kidney failure."],
      ["Which antihypertensives are continued and which withheld on the day of surgery?", "Most (including long-term β-blockers and calcium channel blockers) are taken with a sip of water; ACE inhibitors/ARBs are often withheld for about 24 h; diuretics are usually withheld because of fasting."],
      ["When should elective surgery be cancelled because of BP?", "When SBP ≥ 180 and/or DBP ≥ 110 (especially despite medication or with no known hypertension), and always when SBP ≥ 200."],
      ["State four causes of post-operative hypertension that the nurse should check before giving antihypertensives.", "Pain, bladder distension, anxiety/agitation, hypoxia or hypercapnia, hypothermia/shivering, missed regular medication."],
    ] },
  ],
};
