-- General Nursing Practice Bank 15: pharmacology, mental health, management & ethics, foundation, community health, midwifery thin courses, family planning, puerperium, med-surg
-- (125 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 111–221 · Foundation of Nursing: 14
--   GNS 122–320 · Medical-Surgical Nursing: 6
--   GNS 123–313 · Primary Health Care & Community Health: 7
--   GNS 125–223 · Pharmacology: 24
--   GNS 314 · Mental Health Nursing: 19
--   GST 310 · Management, Ethics & Professional Practice: 15
--   Midwifery · Child Health & Adolescent: 4
--   Midwifery · Complications of Pregnancy: 3
--   Midwifery · Drugs in Midwifery: 7
--   Midwifery · Family Planning & Reproductive Health: 9
--   Midwifery · Obstetric Emergencies: 2
--   Midwifery · Professional Practice: 4
--   Midwifery · Puerperium & Breastfeeding: 6
--   Midwifery · Reproductive Anatomy & Physiology: 5
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 125–223 · Pharmacology', 'The "rights" of medication administration include', '["Right patient, right drug, right dose, right route, right time, right documentation and the patient''s right to refuse", "Right ward, right bed and right doctor only", "Right price", "Right colour of tablet only"]'::jsonb, 0, '✔ Right patient, right drug, right dose, right route, right time, right documentation and the patient''s right to refuse: Checking each right at every administration prevents most medication errors.

Why the other options are wrong:
✘ Right ward, right bed and right doctor only: These do not cover the essential checks.
✘ Right colour of tablet only: Tablet colour can change between brands.
✘ Right price: Cost is not a safety check.'),
('GNS 125–223 · Pharmacology', 'First-pass metabolism refers to', '["Breakdown of an oral drug in the gut wall and liver before it reaches the systemic circulation", "The first dose of any drug", "Excretion of a drug by the kidneys", "Absorption through the skin"]'::jsonb, 0, '✔ Breakdown of an oral drug in the gut wall and liver before it reaches the systemic circulation: Drugs with high first-pass loss (e.g. glyceryl trinitrate) are given sublingually or IV instead.

Why the other options are wrong:
✘ The first dose of any drug: Not the meaning.
✘ Excretion of a drug by the kidneys: That is elimination.
✘ Absorption through the skin: Not first-pass.'),
('GNS 125–223 · Pharmacology', 'A drug with a narrow therapeutic index, such as digoxin, needs', '["No monitoring because it is very safe", "Careful dosing and monitoring because the toxic dose is close to the effective dose", "Use only as a topical drug", "Doubling the dose when the patient feels well"]'::jsonb, 1, '✔ Careful dosing and monitoring because the toxic dose is close to the effective dose: Others include warfarin, lithium, phenytoin, gentamicin and theophylline.

Why the other options are wrong:
✘ No monitoring because it is very safe: A narrow index means risk of toxicity.
✘ Doubling the dose when the patient feels well: Dangerous.
✘ Use only as a topical drug: Not related.'),
('GNS 125–223 · Pharmacology', 'Before giving furosemide, the nurse should check', '["Hearing only", "Blood pressure, fluid balance and serum potassium", "Pupil size", "Blood sugar only"]'::jsonb, 1, '✔ Blood pressure, fluid balance and serum potassium: Loop diuretics cause dehydration, hypotension and hypokalaemia; potassium supplements may be needed.

Why the other options are wrong:
✘ Blood sugar only: Not the main check.
✘ Pupil size: Not relevant.
✘ Hearing only: Ototoxicity is a risk at high doses, but BP and potassium are key.'),
('GNS 125–223 · Pharmacology', 'The antidote to warfarin overdose with bleeding is', '["Atropine", "Naloxone", "Vitamin K (phytomenadione), with prothrombin complex concentrate or fresh frozen plasma for serious bleeding", "Protamine sulphate"]'::jsonb, 2, '✔ Vitamin K (phytomenadione), with prothrombin complex concentrate or fresh frozen plasma for serious bleeding: Warfarin is monitored with the INR; many foods and drugs interact with it.

Why the other options are wrong:
✘ Protamine sulphate: That reverses heparin.
✘ Naloxone: That reverses opioids.
✘ Atropine: Not an anticoagulant antidote.'),
('GNS 125–223 · Pharmacology', 'The antidote to heparin is', '["Flumazenil", "Protamine sulphate", "Calcium gluconate", "Vitamin K"]'::jsonb, 1, '✔ Protamine sulphate: Heparin is monitored with the APTT; protamine binds heparin and neutralises it.

Why the other options are wrong:
✘ Vitamin K: That reverses warfarin.
✘ Flumazenil: That reverses benzodiazepines.
✘ Calcium gluconate: That reverses magnesium toxicity.'),
('GNS 125–223 · Pharmacology', 'Naloxone is used to', '["Reverse benzodiazepine overdose", "Reverse opioid-induced respiratory depression", "Treat paracetamol overdose", "Treat hypoglycaemia"]'::jsonb, 1, '✔ Reverse opioid-induced respiratory depression: Its effect may wear off before the opioid''s, so continue monitoring and repeat doses if needed.

Why the other options are wrong:
✘ Reverse benzodiazepine overdose: Flumazenil does that.
✘ Treat paracetamol overdose: N-acetylcysteine does that.
✘ Treat hypoglycaemia: Glucose does that.'),
('GNS 125–223 · Pharmacology', 'A common side effect of opioid analgesics such as morphine is', '["Constipation, along with nausea, drowsiness and respiratory depression", "Diarrhoea", "Increased alertness", "Hypertension crisis"]'::jsonb, 0, '✔ Constipation, along with nausea, drowsiness and respiratory depression: Give a laxative with regular opioids; monitor respiratory rate and sedation.

Why the other options are wrong:
✘ Diarrhoea: Opioids slow the gut.
✘ Hypertension crisis: Not typical.
✘ Increased alertness: Opioids cause drowsiness.'),
('GNS 125–223 · Pharmacology', 'Aminoglycosides such as gentamicin can cause', '["Kidney damage and hearing loss (ototoxicity)", "Red man syndrome", "Teeth staining in children", "Hair growth"]'::jsonb, 0, '✔ Kidney damage and hearing loss (ototoxicity): Monitor kidney function and drug levels; avoid with other nephrotoxic drugs.

Why the other options are wrong:
✘ Teeth staining in children: That is tetracyclines.
✘ Red man syndrome: That is vancomycin.
✘ Hair growth: Not a side effect.'),
('GNS 125–223 · Pharmacology', 'Tetracyclines are avoided in pregnancy and in children under 8 years because they', '["Are too weak to work", "Cause hearing loss", "Stain developing teeth and affect bone growth", "Cause addiction"]'::jsonb, 2, '✔ Stain developing teeth and affect bone growth: They also reduce absorption when taken with milk, antacids or iron.

Why the other options are wrong:
✘ Cause hearing loss: That is aminoglycosides.
✘ Cause addiction: Not addictive.
✘ Are too weak to work: They are effective antibiotics.'),
('GNS 125–223 · Pharmacology', 'A patient taking metronidazole should be advised to', '["Stop the drug as soon as symptoms improve", "Avoid alcohol during treatment and for 48 hours after, as it causes a disulfiram-like reaction", "Take it with milk only", "Drink alcohol to improve absorption"]'::jsonb, 1, '✔ Avoid alcohol during treatment and for 48 hours after, as it causes a disulfiram-like reaction: Flushing, vomiting and palpitations occur; it may also cause a metallic taste.

Why the other options are wrong:
✘ Drink alcohol to improve absorption: Dangerous interaction.
✘ Stop the drug as soon as symptoms improve: Complete the course.
✘ Take it with milk only: Not required.'),
('GNS 125–223 · Pharmacology', 'Anaphylaxis to penicillin means the patient should', '["Switch to amoxicillin", "Have a smaller dose next time", "Ignore it if it happened years ago", "Avoid all penicillins and use caution with cephalosporins, and have the allergy clearly recorded"]'::jsonb, 3, '✔ Avoid all penicillins and use caution with cephalosporins, and have the allergy clearly recorded: Cross-reactivity with cephalosporins is low but present; always ask about allergies before giving antibiotics.

Why the other options are wrong:
✘ Have a smaller dose next time: Any dose can cause anaphylaxis.
✘ Switch to amoxicillin: Amoxicillin is a penicillin.
✘ Ignore it if it happened years ago: Allergy can persist.'),
('GNS 125–223 · Pharmacology', 'Isoniazid in TB treatment is given with pyridoxine (vitamin B6) to prevent', '["Orange urine", "Hearing loss", "Peripheral neuropathy", "Visual problems"]'::jsonb, 2, '✔ Peripheral neuropathy: Isoniazid interferes with B6; pyridoxine is especially important in HIV, diabetes, alcohol use and pregnancy.

Why the other options are wrong:
✘ Orange urine: That is caused by rifampicin.
✘ Visual problems: That is ethambutol.
✘ Hearing loss: That is streptomycin.'),
('GNS 125–223 · Pharmacology', 'Patients taking rifampicin should be told that', '["It cures TB in 3 days", "It has no drug interactions", "Urine, sweat and tears may turn orange-red and it reduces the effectiveness of hormonal contraceptives", "It turns urine green"]'::jsonb, 2, '✔ Urine, sweat and tears may turn orange-red and it reduces the effectiveness of hormonal contraceptives: Use extra or non-hormonal contraception during treatment.

Why the other options are wrong:
✘ It turns urine green: The colour is orange-red.
✘ It has no drug interactions: It induces liver enzymes and has many interactions.
✘ It cures TB in 3 days: TB treatment takes at least 6 months.'),
('GNS 125–223 · Pharmacology', 'Insulin is stored', '["In a refrigerator at 2–8 °C before opening, and in use it can be kept at room temperature for about 4 weeks", "In a hot car", "In direct sunlight", "In the freezer"]'::jsonb, 0, '✔ In a refrigerator at 2–8 °C before opening, and in use it can be kept at room temperature for about 4 weeks: Never freeze insulin; freezing destroys it.

Why the other options are wrong:
✘ In the freezer: Freezing damages insulin.
✘ In direct sunlight: Heat degrades insulin.
✘ In a hot car: Heat degrades insulin.'),
('GNS 125–223 · Pharmacology', 'The main side effect of insulin and sulphonylureas is', '["Weight loss in all cases", "Hypoglycaemia", "Orange urine", "Hyperglycaemia"]'::jsonb, 1, '✔ Hypoglycaemia: Teach patients the signs (sweating, shaking, confusion) and to carry sugar; metformin alone rarely causes hypoglycaemia.

Why the other options are wrong:
✘ Hyperglycaemia: They lower blood sugar.
✘ Weight loss in all cases: Both can cause weight gain.
✘ Orange urine: Not related.'),
('GNS 125–223 · Pharmacology', 'Metformin is withheld before contrast imaging or major surgery because of the risk of', '["Lactic acidosis, especially if kidney function falls", "Hypoglycaemia as its main risk", "Bleeding", "Allergy to contrast only"]'::jsonb, 0, '✔ Lactic acidosis, especially if kidney function falls: Restart when the patient is eating and kidney function is normal.

Why the other options are wrong:
✘ Hypoglycaemia as its main risk: Metformin alone rarely causes hypoglycaemia.
✘ Allergy to contrast only: Not the reason.
✘ Bleeding: Not a metformin risk.'),
('GNS 125–223 · Pharmacology', 'ACE inhibitors such as lisinopril commonly cause', '["Constipation as the main effect", "A dry cough, and can cause high potassium and angioedema", "Low potassium", "Productive cough with green sputum"]'::jsonb, 1, '✔ A dry cough, and can cause high potassium and angioedema: Switch to an ARB if cough is troublesome; check kidney function and potassium.

Why the other options are wrong:
✘ Productive cough with green sputum: Suggests infection.
✘ Low potassium: They raise potassium.
✘ Constipation as the main effect: Not typical.'),
('GNS 125–223 · Pharmacology', 'Beta blockers such as propranolol should be used with caution in', '["Anxiety with tremor", "Asthma, because they can cause bronchospasm", "Hypertension", "Migraine prevention"]'::jsonb, 1, '✔ Asthma, because they can cause bronchospasm: They also mask hypoglycaemia symptoms in diabetes and can cause bradycardia.

Why the other options are wrong:
✘ Hypertension: They are used to treat hypertension.
✘ Anxiety with tremor: They are sometimes used for this.
✘ Migraine prevention: They are used for this.'),
('GNS 125–223 · Pharmacology', 'Salbutamol works by', '["Stimulating beta-2 receptors to relax bronchial smooth muscle", "Reducing inflammation over weeks", "Killing bacteria", "Blocking beta-2 receptors"]'::jsonb, 0, '✔ Stimulating beta-2 receptors to relax bronchial smooth muscle: It relieves wheeze within minutes; side effects include tremor, tachycardia and low potassium.

Why the other options are wrong:
✘ Blocking beta-2 receptors: That would cause bronchospasm.
✘ Reducing inflammation over weeks: That is inhaled steroids.
✘ Killing bacteria: It is not an antibiotic.'),
('GNS 125–223 · Pharmacology', 'Patients using inhaled corticosteroids should rinse their mouth after use to prevent', '["Asthma attacks", "Oral thrush (candidiasis) and hoarse voice", "Bad breath only", "Tooth decay only"]'::jsonb, 1, '✔ Oral thrush (candidiasis) and hoarse voice: A spacer also reduces mouth deposits.

Why the other options are wrong:
✘ Tooth decay only: Not the main reason.
✘ Bad breath only: Not the main reason.
✘ Asthma attacks: The steroid prevents attacks.'),
('GNS 125–223 · Pharmacology', 'Long-term oral corticosteroids should not be stopped suddenly because', '["Adrenal suppression can cause an adrenal crisis with hypotension and collapse", "The patient''s hair will fall out", "They cause immediate weight gain when stopped", "They are addictive like opioids"]'::jsonb, 0, '✔ Adrenal suppression can cause an adrenal crisis with hypotension and collapse: Doses are reduced gradually; patients should carry a steroid card.

Why the other options are wrong:
✘ They are addictive like opioids: The issue is adrenal suppression.
✘ The patient''s hair will fall out: Not the reason.
✘ They cause immediate weight gain when stopped: Not the reason.'),
('GNS 125–223 · Pharmacology', 'Lithium therapy requires monitoring of blood levels because', '["It cures depression in one dose", "It is completely safe at any dose", "Toxicity occurs just above the therapeutic range, causing tremor, vomiting, diarrhoea, confusion and seizures", "Levels never change"]'::jsonb, 2, '✔ Toxicity occurs just above the therapeutic range, causing tremor, vomiting, diarrhoea, confusion and seizures: Dehydration, NSAIDs and diuretics raise lithium levels; check kidney and thyroid function.

Why the other options are wrong:
✘ It is completely safe at any dose: It has a narrow therapeutic index.
✘ It cures depression in one dose: Not the case.
✘ Levels never change: Many factors affect levels.'),
('GNS 125–223 · Pharmacology', 'Paediatric drug doses are usually calculated using', '["Body weight in kilograms (mg/kg) or body surface area", "Half the adult dose for all children", "The parent''s weight", "The child''s age alone in all cases"]'::jsonb, 0, '✔ Body weight in kilograms (mg/kg) or body surface area: Always double-check calculations and the maximum adult dose.

Why the other options are wrong:
✘ The child''s age alone in all cases: Weight-based dosing is more accurate.
✘ Half the adult dose for all children: Not accurate.
✘ The parent''s weight: The child''s weight is used.'),
('GNS 314 · Mental Health Nursing', 'A delusion is', '["A temporary loss of memory", "A fixed false belief that is not shared by the person''s culture and is held despite evidence against it", "A false perception without a stimulus", "A misinterpretation of a real stimulus"]'::jsonb, 1, '✔ A fixed false belief that is not shared by the person''s culture and is held despite evidence against it: Arguing about a delusion is unhelpful; acknowledge the feelings behind it and focus on reality-based topics.

Why the other options are wrong:
✘ A false perception without a stimulus: That is a hallucination.
✘ A misinterpretation of a real stimulus: That is an illusion.
✘ A temporary loss of memory: That is amnesia.'),
('GNS 314 · Mental Health Nursing', 'A hallucination is', '["Feeling sad for weeks", "A fixed false belief", "A perception in any sense (hearing, sight, smell, taste, touch) without an external stimulus", "Forgetting recent events"]'::jsonb, 2, '✔ A perception in any sense (hearing, sight, smell, taste, touch) without an external stimulus: Auditory hallucinations are commonest in schizophrenia; ask about command hallucinations because they raise risk.

Why the other options are wrong:
✘ A fixed false belief: That is a delusion.
✘ Forgetting recent events: That is a memory problem.
✘ Feeling sad for weeks: That is low mood.'),
('GNS 314 · Mental Health Nursing', 'Positive symptoms of schizophrenia include', '["Flat affect and social withdrawal", "Happiness and optimism", "Good insight and normal thinking", "Hallucinations, delusions, disorganised speech and behaviour"]'::jsonb, 3, '✔ Hallucinations, delusions, disorganised speech and behaviour: Negative symptoms include flat affect, poverty of speech, apathy and social withdrawal.

Why the other options are wrong:
✘ Flat affect and social withdrawal: These are negative symptoms.
✘ Good insight and normal thinking: Not symptoms.
✘ Happiness and optimism: Not symptoms of schizophrenia.'),
('GNS 314 · Mental Health Nursing', 'Extrapyramidal side effects of typical antipsychotics such as haloperidol include', '["Low blood sugar", "Hearing loss", "Acute dystonia, akathisia, parkinsonism and tardive dyskinesia", "Weight loss and insomnia only"]'::jsonb, 2, '✔ Acute dystonia, akathisia, parkinsonism and tardive dyskinesia: Acute dystonia is treated with an anticholinergic such as procyclidine or benzhexol.

Why the other options are wrong:
✘ Weight loss and insomnia only: Not extrapyramidal effects.
✘ Hearing loss: Not extrapyramidal.
✘ Low blood sugar: Not extrapyramidal.'),
('GNS 314 · Mental Health Nursing', 'Neuroleptic malignant syndrome is a medical emergency characterised by', '["Low temperature and floppy muscles", "Mild drowsiness only", "High fever, muscle rigidity, confusion, unstable blood pressure and raised creatine kinase in a patient on antipsychotics", "Increased appetite"]'::jsonb, 2, '✔ High fever, muscle rigidity, confusion, unstable blood pressure and raised creatine kinase in a patient on antipsychotics: Stop the antipsychotic, cool, hydrate and transfer for medical care.

Why the other options are wrong:
✘ Low temperature and floppy muscles: Opposite features.
✘ Mild drowsiness only: Not NMS.
✘ Increased appetite: Not NMS.'),
('GNS 314 · Mental Health Nursing', 'Clozapine requires regular full blood counts because it can cause', '["Hair loss", "High white cell count", "Agranulocytosis (very low white cells)", "Orange urine"]'::jsonb, 2, '✔ Agranulocytosis (very low white cells): Patients should report sore throat or fever immediately.

Why the other options are wrong:
✘ High white cell count: Not the risk.
✘ Hair loss: Not the main risk.
✘ Orange urine: Not related.'),
('GNS 314 · Mental Health Nursing', 'The core features of depression include', '["Elevated mood and grandiosity", "Hallucinations only", "Persistent low mood, loss of interest or pleasure, and low energy for at least 2 weeks", "A single sad day"]'::jsonb, 2, '✔ Persistent low mood, loss of interest or pleasure, and low energy for at least 2 weeks: Other features: poor sleep, appetite change, guilt, poor concentration and suicidal thoughts.

Why the other options are wrong:
✘ Elevated mood and grandiosity: These are features of mania.
✘ Hallucinations only: Not core features.
✘ A single sad day: Duration of 2 weeks is needed.'),
('GNS 314 · Mental Health Nursing', 'When a patient talks about suicide, the nurse should', '["Leave them alone to rest", "Avoid the topic to prevent giving ideas", "Ask directly about plans and means, stay with the patient if at high risk, remove dangerous items and inform the team", "Tell them they are being silly"]'::jsonb, 2, '✔ Ask directly about plans and means, stay with the patient if at high risk, remove dangerous items and inform the team: Asking about suicide does not increase risk; it allows proper assessment.

Why the other options are wrong:
✘ Avoid the topic to prevent giving ideas: Asking does not cause suicide.
✘ Tell them they are being silly: Dismissal increases risk.
✘ Leave them alone to rest: High-risk patients need close observation.'),
('GNS 314 · Mental Health Nursing', 'Signs of mania include', '["Excess sleep", "Slowed speech and low energy", "Elevated or irritable mood, reduced need for sleep, pressured speech, flight of ideas, grandiosity and reckless behaviour", "Social withdrawal"]'::jsonb, 2, '✔ Elevated or irritable mood, reduced need for sleep, pressured speech, flight of ideas, grandiosity and reckless behaviour: Provide a calm, low-stimulus environment, ensure food and fluids, and protect from harm.

Why the other options are wrong:
✘ Slowed speech and low energy: These suggest depression.
✘ Excess sleep: Mania reduces sleep.
✘ Social withdrawal: More typical of depression or schizophrenia.'),
('GNS 314 · Mental Health Nursing', 'Electroconvulsive therapy (ECT) may be used for', '["Severe depression with suicide risk, refusing food and drink, or not responding to medication, and catatonia", "Every new patient on admission", "Mild anxiety", "Punishment of difficult patients"]'::jsonb, 0, '✔ Severe depression with suicide risk, refusing food and drink, or not responding to medication, and catatonia: It is given under general anaesthesia with muscle relaxant; temporary memory loss is common.

Why the other options are wrong:
✘ Mild anxiety: Not indicated.
✘ Punishment of difficult patients: Never acceptable.
✘ Every new patient on admission: Not routine.'),
('GNS 314 · Mental Health Nursing', 'Alcohol withdrawal symptoms usually begin', '["2 weeks after the last drink", "6–24 hours after the last drink, with tremor, sweating, anxiety and nausea; delirium tremens can follow at 48–72 hours", "Only in people who drink once a month", "Never in heavy drinkers"]'::jsonb, 1, '✔ 6–24 hours after the last drink, with tremor, sweating, anxiety and nausea; delirium tremens can follow at 48–72 hours: Treat with benzodiazepines (chlordiazepoxide or diazepam) and IV thiamine.

Why the other options are wrong:
✘ 2 weeks after the last drink: Withdrawal starts much earlier.
✘ Only in people who drink once a month: Dependence is required.
✘ Never in heavy drinkers: Heavy drinkers are most at risk.'),
('GNS 314 · Mental Health Nursing', 'Thiamine is given to people with alcohol dependence to prevent', '["Weight gain", "Liver failure directly", "Alcohol cravings", "Wernicke''s encephalopathy (confusion, ataxia, eye movement problems)"]'::jsonb, 3, '✔ Wernicke''s encephalopathy (confusion, ataxia, eye movement problems): Give thiamine before glucose to avoid precipitating it.

Why the other options are wrong:
✘ Liver failure directly: Thiamine prevents brain damage, not liver failure.
✘ Alcohol cravings: Not its role.
✘ Weight gain: Not its role.'),
('GNS 314 · Mental Health Nursing', 'When managing an aggressive patient, the nurse should first', '["Turn your back and walk away without a plan", "Shout louder than the patient", "Corner the patient alone", "Use de-escalation, speaking calmly, keeping a safe distance and a clear exit, and listening to the patient''s concerns"]'::jsonb, 3, '✔ Use de-escalation, speaking calmly, keeping a safe distance and a clear exit, and listening to the patient''s concerns: Restraint or sedation is a last resort under policy, with monitoring.

Why the other options are wrong:
✘ Shout louder than the patient: This escalates aggression.
✘ Corner the patient alone: Unsafe for both.
✘ Turn your back and walk away without a plan: Leaves others at risk.'),
('GNS 314 · Mental Health Nursing', 'The Mental Health Act allows', '["Treatment without any legal safeguards", "Detaining anyone a relative dislikes", "Unlimited detention without review", "Admission and treatment without consent for a person with a mental disorder who poses a risk to themselves or others, under legal safeguards"]'::jsonb, 3, '✔ Admission and treatment without consent for a person with a mental disorder who poses a risk to themselves or others, under legal safeguards: Patients keep rights to appeal; the least restrictive option is always preferred.

Why the other options are wrong:
✘ Detaining anyone a relative dislikes: Strict criteria apply.
✘ Unlimited detention without review: Reviews are required.
✘ Treatment without any legal safeguards: Safeguards are required.'),
('GNS 314 · Mental Health Nursing', 'Therapeutic communication with a mentally ill patient includes', '["Active listening, open-ended questions, reflecting feelings and maintaining respect and boundaries", "Giving advice on every topic immediately", "Arguing about delusions", "Sharing personal problems with the patient"]'::jsonb, 0, '✔ Active listening, open-ended questions, reflecting feelings and maintaining respect and boundaries: These build trust and help the patient express feelings.

Why the other options are wrong:
✘ Giving advice on every topic immediately: Can prevent the patient from exploring feelings.
✘ Arguing about delusions: Unhelpful.
✘ Sharing personal problems with the patient: Breaches boundaries.'),
('GNS 314 · Mental Health Nursing', 'Dementia differs from delirium because dementia', '["Starts suddenly over hours", "Only occurs in children", "Has a gradual onset and progressive course with clear consciousness, while delirium is sudden, fluctuating and involves impaired attention", "Is always reversible"]'::jsonb, 2, '✔ Has a gradual onset and progressive course with clear consciousness, while delirium is sudden, fluctuating and involves impaired attention: Delirium is often caused by infection, drugs or dehydration and is usually reversible.

Why the other options are wrong:
✘ Starts suddenly over hours: That is delirium.
✘ Is always reversible: Most dementia is progressive.
✘ Only occurs in children: Dementia mainly affects older adults.'),
('GNS 314 · Mental Health Nursing', 'SSRIs such as fluoxetine usually take how long to improve mood?', '["They never improve mood", "1 year", "2–4 weeks or more", "Within 1 hour"]'::jsonb, 2, '✔ 2–4 weeks or more: Warn patients that side effects (nausea, anxiety) can appear before benefits, and that suicide risk should be watched early in treatment.

Why the other options are wrong:
✘ Within 1 hour: Not immediate.
✘ 1 year: Benefits usually appear within weeks.
✘ They never improve mood: They are effective antidepressants.'),
('GNS 314 · Mental Health Nursing', 'Post-traumatic stress disorder commonly presents with', '["Symptoms only before the trauma", "Hallucinations only", "Flashbacks, nightmares, avoidance of reminders, hypervigilance and emotional numbing after a traumatic event", "Elevated mood and grandiosity"]'::jsonb, 2, '✔ Flashbacks, nightmares, avoidance of reminders, hypervigilance and emotional numbing after a traumatic event: Trauma-focused psychological therapy is first-line.

Why the other options are wrong:
✘ Elevated mood and grandiosity: Not typical.
✘ Symptoms only before the trauma: Symptoms follow trauma.
✘ Hallucinations only: Not core.'),
('GNS 314 · Mental Health Nursing', 'Postpartum psychosis is', '["The same as baby blues", "Something that resolves without treatment always", "A psychiatric emergency starting usually within 2 weeks of birth, with confusion, mood swings, hallucinations and delusions", "Normal tiredness after birth"]'::jsonb, 2, '✔ A psychiatric emergency starting usually within 2 weeks of birth, with confusion, mood swings, hallucinations and delusions: The mother and baby are at risk; urgent psychiatric admission (ideally mother-and-baby unit) is needed.

Why the other options are wrong:
✘ The same as baby blues: Baby blues are mild and short-lived.
✘ Normal tiredness after birth: It is a serious illness.
✘ Something that resolves without treatment always: It needs urgent care.'),
('GST 310 · Management, Ethics & Professional Practice', 'The four main principles of health care ethics are', '["Diagnosis, treatment, cure and discharge", "Speed, profit, power and fame", "Obedience, silence, secrecy and loyalty only", "Autonomy, beneficence, non-maleficence and justice"]'::jsonb, 3, '✔ Autonomy, beneficence, non-maleficence and justice: Autonomy respects choice, beneficence means doing good, non-maleficence means avoiding harm, and justice means fair treatment and distribution of resources.

Why the other options are wrong:
✘ Speed, profit, power and fame: Not ethical principles.
✘ Obedience, silence, secrecy and loyalty only: Not the core principles.
✘ Diagnosis, treatment, cure and discharge: Clinical steps, not ethics.'),
('GST 310 · Management, Ethics & Professional Practice', 'Non-maleficence means', '["Respecting the patient''s choices", "Treating all patients fairly", "Doing good for the patient", "Avoiding causing harm to the patient"]'::jsonb, 3, '✔ Avoiding causing harm to the patient: For example, checking drug allergies before giving an antibiotic.

Why the other options are wrong:
✘ Doing good for the patient: That is beneficence.
✘ Respecting the patient''s choices: That is autonomy.
✘ Treating all patients fairly: That is justice.'),
('GST 310 · Management, Ethics & Professional Practice', 'Fidelity in nursing means', '["Telling the truth", "Respecting choices", "Avoiding harm", "Keeping promises and being faithful to commitments to patients"]'::jsonb, 3, '✔ Keeping promises and being faithful to commitments to patients: Following through on what you say you will do builds trust.

Why the other options are wrong:
✘ Telling the truth: That is veracity.
✘ Respecting choices: That is autonomy.
✘ Avoiding harm: That is non-maleficence.'),
('GST 310 · Management, Ethics & Professional Practice', 'Delegation of tasks by a registered nurse requires', '["Choosing a competent person, giving clear instructions, supervising and remaining accountable for the delegated task", "Transferring all accountability to the helper", "Giving tasks to anyone available", "No supervision"]'::jsonb, 0, '✔ Choosing a competent person, giving clear instructions, supervising and remaining accountable for the delegated task: The right task, person, circumstances, communication and supervision must be in place.

Why the other options are wrong:
✘ Giving tasks to anyone available: The person must be competent.
✘ Transferring all accountability to the helper: The nurse remains accountable.
✘ No supervision: Supervision is needed.'),
('GST 310 · Management, Ethics & Professional Practice', 'The leadership style in which the leader makes decisions alone with little input from staff is', '["Autocratic", "Democratic", "Transformational", "Laissez-faire"]'::jsonb, 0, '✔ Autocratic: It is useful in emergencies but can lower morale if used routinely.

Why the other options are wrong:
✘ Democratic: Democratic leaders involve staff in decisions.
✘ Laissez-faire: Laissez-faire leaders give little direction.
✘ Transformational: Transformational leaders inspire and motivate change.'),
('GST 310 · Management, Ethics & Professional Practice', 'Democratic (participative) leadership is characterised by', '["Involving staff in decision-making while the leader keeps final responsibility", "Punishing staff for ideas", "No leadership at all", "The leader making all decisions alone"]'::jsonb, 0, '✔ Involving staff in decision-making while the leader keeps final responsibility: It improves morale and commitment but can be slow in emergencies.

Why the other options are wrong:
✘ The leader making all decisions alone: That is autocratic.
✘ No leadership at all: That is laissez-faire.
✘ Punishing staff for ideas: Not democratic.'),
('GST 310 · Management, Ethics & Professional Practice', 'The steps of the management process are', '["Admission, treatment and discharge", "Hiring, firing and paying only", "Planning, organising, staffing, directing (leading) and controlling", "Eating, sleeping and working"]'::jsonb, 2, '✔ Planning, organising, staffing, directing (leading) and controlling: Controlling involves setting standards, measuring performance and correcting deviations.

Why the other options are wrong:
✘ Hiring, firing and paying only: Too narrow.
✘ Eating, sleeping and working: Not management.
✘ Admission, treatment and discharge: Clinical, not management.'),
('GST 310 · Management, Ethics & Professional Practice', 'A SWOT analysis examines', '["Staff, wards, operations and theatre only", "Sleep, work, offices and time", "Strengths, weaknesses, opportunities and threats", "Salary, wages, overtime and taxes"]'::jsonb, 2, '✔ Strengths, weaknesses, opportunities and threats: It helps a ward or unit plan improvements by looking at internal and external factors.

Why the other options are wrong:
✘ Salary, wages, overtime and taxes: Not SWOT.
✘ Sleep, work, offices and time: Not SWOT.
✘ Staff, wards, operations and theatre only: Not SWOT.'),
('GST 310 · Management, Ethics & Professional Practice', 'Primary nursing as a model of care means', '["A team leader directs a group of staff for a group of patients", "Patients care for themselves only", "Each nurse does one task for all patients", "One registered nurse is responsible for a patient''s care throughout their stay, planning care that others carry out"]'::jsonb, 3, '✔ One registered nurse is responsible for a patient''s care throughout their stay, planning care that others carry out: It improves continuity and accountability.

Why the other options are wrong:
✘ Each nurse does one task for all patients: That is functional nursing.
✘ A team leader directs a group of staff for a group of patients: That is team nursing.
✘ Patients care for themselves only: Not a nursing model.'),
('GST 310 · Management, Ethics & Professional Practice', 'Functional nursing is a model in which', '["Patients choose their own nurses", "One nurse provides all care for a patient", "Tasks are assigned to staff (e.g. one does all drugs, another all observations)", "Nurses work without any plan"]'::jsonb, 2, '✔ Tasks are assigned to staff (e.g. one does all drugs, another all observations): It is efficient but fragments care and reduces continuity.

Why the other options are wrong:
✘ One nurse provides all care for a patient: That is primary nursing or total patient care.
✘ Patients choose their own nurses: Not the model.
✘ Nurses work without any plan: Not a model.'),
('GST 310 · Management, Ethics & Professional Practice', 'Quality improvement in nursing often uses the cycle', '["Plan, Do, Study (Check), Act (PDSA)", "Push, Drop, Stop, Ask", "Practise, Discharge, Sign, Admit", "Pay, Delay, Stay, Away"]'::jsonb, 0, '✔ Plan, Do, Study (Check), Act (PDSA): Small tests of change are planned, tried, studied and then adopted or adjusted.

Why the other options are wrong:
✘ Push, Drop, Stop, Ask: Not a QI cycle.
✘ Pay, Delay, Stay, Away: Not a QI cycle.
✘ Practise, Discharge, Sign, Admit: Not a QI cycle.'),
('GST 310 · Management, Ethics & Professional Practice', 'Conflict in a nursing team is best managed by', '["Ignoring it forever", "Shouting in front of patients", "Addressing it early through open communication, focusing on the issue rather than the person, and seeking a solution acceptable to both (collaboration)", "Taking sides based on friendship"]'::jsonb, 2, '✔ Addressing it early through open communication, focusing on the issue rather than the person, and seeking a solution acceptable to both (collaboration): Avoidance often lets conflict grow.

Why the other options are wrong:
✘ Ignoring it forever: Unresolved conflict harms teamwork.
✘ Shouting in front of patients: Unprofessional.
✘ Taking sides based on friendship: Unfair.'),
('GST 310 · Management, Ethics & Professional Practice', 'Nursing audit is used to', '["Replace nursing care plans", "Measure care against agreed standards and identify areas for improvement", "Count the number of beds only", "Punish nurses"]'::jsonb, 1, '✔ Measure care against agreed standards and identify areas for improvement: For example, auditing documentation or hand hygiene compliance.

Why the other options are wrong:
✘ Punish nurses: Its purpose is improvement.
✘ Count the number of beds only: Too narrow.
✘ Replace nursing care plans: It evaluates care.'),
('GST 310 · Management, Ethics & Professional Practice', 'The International Council of Nurses Code of Ethics states that the nurse''s primary responsibility is to', '["People requiring nursing care", "Personal profit", "The hospital management only", "The doctor only"]'::jsonb, 0, '✔ People requiring nursing care: The code also covers practice, the profession and co-workers.

Why the other options are wrong:
✘ The hospital management only: Not the primary responsibility.
✘ The doctor only: Not the primary responsibility.
✘ Personal profit: Not ethical.'),
('GST 310 · Management, Ethics & Professional Practice', 'Assault in law, as it applies to nursing, means', '["Documenting care", "Refusing a bribe", "Giving care with consent", "Threatening or attempting to touch a patient without consent; battery is actual touching without consent"]'::jsonb, 3, '✔ Threatening or attempting to touch a patient without consent; battery is actual touching without consent: Procedures without valid consent can lead to legal action.

Why the other options are wrong:
✘ Giving care with consent: That is lawful.
✘ Documenting care: Not assault.
✘ Refusing a bribe: Not assault.'),
('GNS 111–221 · Foundation of Nursing', 'A well-written nursing goal should be', '["Written about what the nurse will do", "Vague, such as \"patient will feel better\"", "SMART (specific, measurable, achievable, realistic and time-bound) and patient-centred", "Without a time frame"]'::jsonb, 2, '✔ SMART (specific, measurable, achievable, realistic and time-bound) and patient-centred: For example, "Patient will walk 20 metres with a frame by day 3".

Why the other options are wrong:
✘ Vague, such as "patient will feel better": Cannot be measured.
✘ Written about what the nurse will do: Goals are about the patient''s outcome.
✘ Without a time frame: Time frames allow evaluation.'),
('GNS 111–221 · Foundation of Nursing', 'Subjective data in nursing assessment are', '["Laboratory results", "Measured vital signs", "X-ray findings", "Information the patient reports, such as pain or nausea"]'::jsonb, 3, '✔ Information the patient reports, such as pain or nausea: Objective data are observed or measured, such as blood pressure or a wound''s size.

Why the other options are wrong:
✘ Measured vital signs: Those are objective.
✘ Laboratory results: Objective.
✘ X-ray findings: Objective.'),
('GNS 111–221 · Foundation of Nursing', 'Pressure ulcers are best prevented by', '["Risk assessment (e.g. Braden scale), repositioning at least every 2–4 hours, pressure-relieving surfaces, skin care and good nutrition", "Using a ring-shaped cushion", "Massaging reddened bony areas vigorously", "Leaving the patient in one position overnight"]'::jsonb, 0, '✔ Risk assessment (e.g. Braden scale), repositioning at least every 2–4 hours, pressure-relieving surfaces, skin care and good nutrition: Bony prominences such as the sacrum and heels are at highest risk.

Why the other options are wrong:
✘ Massaging reddened bony areas vigorously: Massage can damage tissue.
✘ Leaving the patient in one position overnight: Prolonged pressure causes ulcers.
✘ Using a ring-shaped cushion: Rings reduce blood flow to the area.'),
('GNS 111–221 · Foundation of Nursing', 'A stage 2 pressure ulcer is', '["Full-thickness loss with exposed bone", "Partial-thickness skin loss presenting as a shallow open ulcer or an intact or ruptured blister", "Non-blanching redness with intact skin", "Normal skin"]'::jsonb, 1, '✔ Partial-thickness skin loss presenting as a shallow open ulcer or an intact or ruptured blister: Stage 1 is non-blanching redness of intact skin; stage 3 is full-thickness skin loss; stage 4 exposes bone, tendon or muscle.

Why the other options are wrong:
✘ Non-blanching redness with intact skin: That is stage 1.
✘ Full-thickness loss with exposed bone: That is stage 4.
✘ Normal skin: Not an ulcer.'),
('GNS 111–221 · Foundation of Nursing', 'Normal adult resting pulse rate is', '["120–160 beats per minute", "60–100 beats per minute", "10–20 beats per minute", "30–50 beats per minute"]'::jsonb, 1, '✔ 60–100 beats per minute: Below 60 is bradycardia and above 100 is tachycardia; assess rate, rhythm and volume.

Why the other options are wrong:
✘ 30–50 beats per minute: Bradycardia.
✘ 120–160 beats per minute: Tachycardia in an adult.
✘ 10–20 beats per minute: That is a respiratory rate range.'),
('GNS 111–221 · Foundation of Nursing', 'Normal adult respiratory rate is', '["12–20 breaths per minute", "30–40 breaths per minute", "60–100 breaths per minute", "4–6 breaths per minute"]'::jsonb, 0, '✔ 12–20 breaths per minute: Count for a full minute without telling the patient, as awareness changes breathing.

Why the other options are wrong:
✘ 30–40 breaths per minute: Tachypnoea.
✘ 4–6 breaths per minute: Dangerously slow.
✘ 60–100 breaths per minute: That is a pulse range.'),
('GNS 111–221 · Foundation of Nursing', 'Normal oral body temperature in an adult is about', '["39–40 °C", "42 °C", "36.5–37.5 °C", "33–34 °C"]'::jsonb, 2, '✔ 36.5–37.5 °C: Above 38 °C is fever; below 35 °C is hypothermia.

Why the other options are wrong:
✘ 39–40 °C: Fever.
✘ 33–34 °C: Hypothermia.
✘ 42 °C: Hyperpyrexia.'),
('GNS 111–221 · Foundation of Nursing', 'The correct position for a patient with breathing difficulty is usually', '["Flat on the back", "Trendelenburg (head down)", "Prone without monitoring", "Upright (high Fowler''s), sitting at 60–90 degrees"]'::jsonb, 3, '✔ Upright (high Fowler''s), sitting at 60–90 degrees: This lets the diaphragm move down and improves lung expansion.

Why the other options are wrong:
✘ Flat on the back: Worsens breathing.
✘ Trendelenburg (head down): Pushes abdominal organs against the diaphragm.
✘ Prone without monitoring: Not standard for dyspnoea.'),
('GNS 111–221 · Foundation of Nursing', 'The Trendelenburg position (head lower than feet) is', '["No longer routinely recommended for shock; raising the legs alone is preferred", "The best position for all breathing problems", "Used for head injury patients", "Used for every patient after meals"]'::jsonb, 0, '✔ No longer routinely recommended for shock; raising the legs alone is preferred: Head-down tilt can impair breathing and raise intracranial pressure.

Why the other options are wrong:
✘ The best position for all breathing problems: It worsens breathing.
✘ Used for every patient after meals: Not appropriate.
✘ Used for head injury patients: It raises intracranial pressure.'),
('GNS 111–221 · Foundation of Nursing', 'Aseptic technique aims to', '["Prevent introduction of microorganisms into susceptible sites such as wounds, catheters and IV lines", "Replace the need for gloves", "Kill all bacteria in the patient''s body", "Speed up procedures by skipping hand hygiene"]'::jsonb, 0, '✔ Prevent introduction of microorganisms into susceptible sites such as wounds, catheters and IV lines: It uses sterile equipment, a non-touch technique and hand hygiene.

Why the other options are wrong:
✘ Kill all bacteria in the patient''s body: Not possible or the purpose.
✘ Speed up procedures by skipping hand hygiene: Hand hygiene is essential.
✘ Replace the need for gloves: Gloves may still be needed.'),
('GNS 111–221 · Foundation of Nursing', 'A patient''s fluid balance chart shows intake 2,500 ml and output 1,200 ml over 24 hours. This means', '["A negative balance of 1,300 ml", "A positive balance of 1,300 ml, which needs review for causes such as kidney impairment or fluid overload", "The patient is dehydrated", "Perfect balance"]'::jsonb, 1, '✔ A positive balance of 1,300 ml, which needs review for causes such as kidney impairment or fluid overload: Insensible losses (about 500–800 ml) are not usually recorded.

Why the other options are wrong:
✘ A negative balance of 1,300 ml: Intake exceeds output, so it is positive.
✘ Perfect balance: Not balanced.
✘ The patient is dehydrated: Positive balance suggests retention.'),
('GNS 111–221 · Foundation of Nursing', 'Intramuscular injections in adults are commonly given in the', '["Ventrogluteal site, which is free of major nerves and vessels; the deltoid for small volumes", "Any site with a vein", "Forearm only", "Abdomen with an IM needle"]'::jsonb, 0, '✔ Ventrogluteal site, which is free of major nerves and vessels; the deltoid for small volumes: The dorsogluteal site carries risk of sciatic nerve injury.

Why the other options are wrong:
✘ Forearm only: Not an IM site.
✘ Abdomen with an IM needle: Abdomen is used for subcutaneous injections.
✘ Any site with a vein: IM injections avoid vessels.'),
('GNS 111–221 · Foundation of Nursing', 'The angle for a subcutaneous injection is usually', '["45–90 degrees depending on the amount of subcutaneous tissue and needle length", "15 degrees", "0 degrees", "180 degrees"]'::jsonb, 0, '✔ 45–90 degrees depending on the amount of subcutaneous tissue and needle length: Used for insulin and heparin; rotate sites to prevent lipohypertrophy.

Why the other options are wrong:
✘ 15 degrees: That is intradermal.
✘ 180 degrees: Not an injection angle.
✘ 0 degrees: Not used.'),
('GNS 111–221 · Foundation of Nursing', 'The Mantoux test is given', '["Intravenously", "Intradermally at a 10–15 degree angle, forming a small wheal, and read at 48–72 hours", "Orally", "Intramuscularly in the buttock"]'::jsonb, 1, '✔ Intradermally at a 10–15 degree angle, forming a small wheal, and read at 48–72 hours: Induration (not redness) is measured.

Why the other options are wrong:
✘ Intramuscularly in the buttock: Wrong route.
✘ Intravenously: Wrong route.
✘ Orally: Wrong route.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Alma-Ata Declaration of 1978 defined primary health care as', '["Hospital-based specialist care only", "Free surgery for all", "Essential, affordable health care based on practical, scientifically sound and socially acceptable methods, accessible to all with community participation", "Care for rich people only"]'::jsonb, 2, '✔ Essential, affordable health care based on practical, scientifically sound and socially acceptable methods, accessible to all with community participation: Its goal was "Health for All by the year 2000".

Why the other options are wrong:
✘ Hospital-based specialist care only: PHC is community-based.
✘ Free surgery for all: Not the definition.
✘ Care for rich people only: PHC is for everyone.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Ward Health System in Nigeria aims to', '["Replace all doctors with volunteers", "Make PHC services available at ward level with community involvement through Ward Development Committees", "Close all PHC centres", "Bring only specialist hospitals to villages"]'::jsonb, 1, '✔ Make PHC services available at ward level with community involvement through Ward Development Committees: Each ward should have at least one functional PHC facility.

Why the other options are wrong:
✘ Close all PHC centres: Not its aim.
✘ Bring only specialist hospitals to villages: PHC is the focus.
✘ Replace all doctors with volunteers: Not the aim.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An epidemic is defined as', '["A disease that is always present at a usual level", "A single case of a common cold", "Occurrence of a disease in a community clearly in excess of normal expectancy", "A disease that spreads worldwide"]'::jsonb, 2, '✔ Occurrence of a disease in a community clearly in excess of normal expectancy: A pandemic spreads across countries or continents; endemic means constantly present at a usual level.

Why the other options are wrong:
✘ A disease that is always present at a usual level: That is endemic.
✘ A disease that spreads worldwide: That is pandemic.
✘ A single case of a common cold: Not an epidemic.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Incidence of a disease refers to', '["The number of deaths", "All existing cases at one time", "The number of new cases in a population over a specified period", "The number of recovered patients"]'::jsonb, 2, '✔ The number of new cases in a population over a specified period: Prevalence is the total number of existing cases at a point or period in time.

Why the other options are wrong:
✘ All existing cases at one time: That is prevalence.
✘ The number of deaths: That is mortality.
✘ The number of recovered patients: Not incidence.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Infant mortality rate is the number of deaths of', '["Babies in the first 28 days per 1,000 live births", "Children under 5 per 1,000 live births", "Infants under 1 year per 1,000 live births in a year", "Women dying in pregnancy per 100,000 live births"]'::jsonb, 2, '✔ Infants under 1 year per 1,000 live births in a year: It is a sensitive indicator of a community''s health and social conditions.

Why the other options are wrong:
✘ Children under 5 per 1,000 live births: That is under-5 mortality.
✘ Babies in the first 28 days per 1,000 live births: That is neonatal mortality.
✘ Women dying in pregnancy per 100,000 live births: That is maternal mortality ratio.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Safe drinking water at household level can be achieved by', '["Letting water stand for 5 minutes only", "Storing water in open buckets", "Adding salt to water", "Boiling for at least 1 minute, chlorination, filtration or solar disinfection and safe storage in covered containers"]'::jsonb, 3, '✔ Boiling for at least 1 minute, chlorination, filtration or solar disinfection and safe storage in covered containers: Safe water prevents cholera, typhoid and diarrhoea.

Why the other options are wrong:
✘ Storing water in open buckets: Allows contamination.
✘ Adding salt to water: Salt does not disinfect water.
✘ Letting water stand for 5 minutes only: Not enough to make it safe.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A ventilated improved pit (VIP) latrine reduces flies and odour by', '["Building it next to a well", "A vent pipe with a fly screen that draws air through the pit and traps flies", "Leaving the pit open", "Adding perfume"]'::jsonb, 1, '✔ A vent pipe with a fly screen that draws air through the pit and traps flies: It is a low-cost sanitation option that reduces faecal-oral disease.

Why the other options are wrong:
✘ Leaving the pit open: That attracts flies.
✘ Adding perfume: Not effective.
✘ Building it next to a well: Latrines should be at least 30 m from water sources.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The uterus is normally positioned in', '["Above the umbilicus in non-pregnant women", "Retroflexion in all women", "Anteversion and anteflexion, tilted forward over the bladder", "Lying flat in the vagina"]'::jsonb, 2, '✔ Anteversion and anteflexion, tilted forward over the bladder: A retroverted uterus is a normal variant in some women and usually corrects as pregnancy grows.

Why the other options are wrong:
✘ Retroflexion in all women: Retroflexion occurs in a minority.
✘ Lying flat in the vagina: Not normal anatomy.
✘ Above the umbilicus in non-pregnant women: The non-pregnant uterus is in the pelvis.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The "living ligatures" of the uterus refer to', '["The fallopian tubes", "The figure-of-eight myometrial fibres that compress blood vessels when the uterus contracts after delivery", "The umbilical cord vessels", "Sutures placed by the midwife"]'::jsonb, 1, '✔ The figure-of-eight myometrial fibres that compress blood vessels when the uterus contracts after delivery: This is the main mechanism that stops bleeding from the placental site.

Why the other options are wrong:
✘ Sutures placed by the midwife: Not the meaning.
✘ The umbilical cord vessels: Not the meaning.
✘ The fallopian tubes: Not the meaning.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The main blood supply to the uterus comes from the', '["Coronary arteries", "Femoral arteries", "Renal arteries", "Uterine arteries, branches of the internal iliac arteries"]'::jsonb, 3, '✔ Uterine arteries, branches of the internal iliac arteries: Ligation of these arteries is a surgical option in severe PPH.

Why the other options are wrong:
✘ Femoral arteries: Supply the legs.
✘ Renal arteries: Supply the kidneys.
✘ Coronary arteries: Supply the heart.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Spermatogenesis takes place in the', '["Vas deferens", "Prostate gland", "Seminiferous tubules of the testes", "Urinary bladder"]'::jsonb, 2, '✔ Seminiferous tubules of the testes: Sperm mature in the epididymis and are stored there before ejaculation.

Why the other options are wrong:
✘ Prostate gland: The prostate adds fluid to semen.
✘ Urinary bladder: Not a reproductive organ.
✘ Vas deferens: It transports sperm.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The fetal circulation receives oxygenated blood through the', '["Pulmonary veins", "Umbilical arteries", "Umbilical vein", "Coronary sinus"]'::jsonb, 2, '✔ Umbilical vein: Blood then passes through the ductus venosus, foramen ovale and ductus arteriosus, bypassing the liver and lungs.

Why the other options are wrong:
✘ Umbilical arteries: These carry deoxygenated blood back to the placenta.
✘ Pulmonary veins: The fetal lungs are not used for oxygen.
✘ Coronary sinus: Not the source.'),
('Midwifery · Drugs in Midwifery', 'Lidocaine (lignocaine) for perineal infiltration before suturing is usually', '["1% plain, up to a maximum of about 20 ml in an adult, aspirating before injecting", "10% with adrenaline injected IV", "Unlimited amounts", "Given orally"]'::jsonb, 0, '✔ 1% plain, up to a maximum of about 20 ml in an adult, aspirating before injecting: Aspiration prevents accidental IV injection, which can cause seizures or arrhythmias.

Why the other options are wrong:
✘ 10% with adrenaline injected IV: Dangerous concentration and route.
✘ Unlimited amounts: Toxicity occurs with large doses.
✘ Given orally: It is injected locally.'),
('Midwifery · Drugs in Midwifery', 'Labetalol given IV for severe hypertension in pregnancy should be avoided in women with', '["Diabetes as an absolute contraindication", "Pre-eclampsia", "Asthma", "Twin pregnancy"]'::jsonb, 2, '✔ Asthma: It is a beta blocker and can cause bronchospasm; use hydralazine or nifedipine instead.

Why the other options are wrong:
✘ Pre-eclampsia: It is used to treat hypertension in pre-eclampsia.
✘ Diabetes as an absolute contraindication: Not absolute, though monitor glucose.
✘ Twin pregnancy: Not a contraindication.'),
('Midwifery · Drugs in Midwifery', 'Oral nifedipine for severe hypertension in pregnancy is given as', '["Only after delivery", "100 mg IV", "A sublingual capsule broken under the tongue routinely", "Immediate-release 10 mg orally, repeated after 30 minutes if needed"]'::jsonb, 3, '✔ Immediate-release 10 mg orally, repeated after 30 minutes if needed: It should be swallowed, not bitten sublingually, to avoid sudden falls in BP.

Why the other options are wrong:
✘ 100 mg IV: Wrong dose and route.
✘ A sublingual capsule broken under the tongue routinely: Causes sharp BP falls.
✘ Only after delivery: It is used in pregnancy.'),
('Midwifery · Drugs in Midwifery', 'Carboprost (15-methyl PGF2-alpha) for PPH is contraindicated in', '["Uterine atony", "Anaemia", "Multiparous women", "Asthma, because it causes bronchospasm"]'::jsonb, 3, '✔ Asthma, because it causes bronchospasm: It is given 250 micrograms IM, repeated every 15 minutes up to 8 doses.

Why the other options are wrong:
✘ Uterine atony: It is used for atony.
✘ Multiparous women: Not a contraindication.
✘ Anaemia: Not a contraindication.'),
('Midwifery · Drugs in Midwifery', 'Diazepam as an alternative anticonvulsant in eclampsia (if magnesium is unavailable) can cause', '["Uterine rupture", "Fetal macrosomia", "Increased maternal blood pressure", "Neonatal respiratory depression, poor tone and poor feeding"]'::jsonb, 3, '✔ Neonatal respiratory depression, poor tone and poor feeding: Magnesium sulphate remains the drug of choice.

Why the other options are wrong:
✘ Fetal macrosomia: Not related.
✘ Increased maternal blood pressure: Not the main effect.
✘ Uterine rupture: Not related.'),
('Midwifery · Drugs in Midwifery', 'Antiretroviral drugs for HIV-positive pregnant women should be', '["Started only after delivery", "Started as soon as possible and continued for life, regardless of CD4 count", "Stopped during labour", "Given only if the woman is sick"]'::jsonb, 1, '✔ Started as soon as possible and continued for life, regardless of CD4 count: Dolutegravir-based regimens are preferred; viral load monitoring confirms suppression.

Why the other options are wrong:
✘ Started only after delivery: Delay increases transmission.
✘ Stopped during labour: ART continues.
✘ Given only if the woman is sick: All HIV-positive pregnant women should receive ART.'),
('Midwifery · Drugs in Midwifery', 'Nevirapine syrup for HIV-exposed infants is given to', '["Reduce the risk of HIV transmission during the first weeks of life", "Prevent neonatal jaundice", "Prevent hypothermia", "Treat malaria"]'::jsonb, 0, '✔ Reduce the risk of HIV transmission during the first weeks of life: High-risk infants may receive dual prophylaxis (AZT plus NVP) for 6–12 weeks.

Why the other options are wrong:
✘ Treat malaria: Not an antimalarial.
✘ Prevent neonatal jaundice: Not related.
✘ Prevent hypothermia: Not related.'),
('Midwifery · Professional Practice', 'Handover between midwives at the end of a shift should', '["Be structured (e.g. SBAR), accurate and include each woman''s condition, plan and outstanding tasks", "Be done in a public corridor where others can hear", "Include only gossip about patients", "Be skipped if busy"]'::jsonb, 0, '✔ Be structured (e.g. SBAR), accurate and include each woman''s condition, plan and outstanding tasks: Poor handover is a major cause of errors.

Why the other options are wrong:
✘ Be skipped if busy: Missing handover endangers women.
✘ Include only gossip about patients: Unprofessional.
✘ Be done in a public corridor where others can hear: Breaches confidentiality.'),
('Midwifery · Professional Practice', 'The Modified Early Obstetric Warning Score (MEOWS) is used to', '["Count the number of births per day", "Plan antenatal visits", "Detect deterioration early by tracking vital signs and triggering review when values cross thresholds", "Grade perineal tears"]'::jsonb, 2, '✔ Detect deterioration early by tracking vital signs and triggering review when values cross thresholds: Abnormal readings must be escalated promptly.

Why the other options are wrong:
✘ Count the number of births per day: Not its purpose.
✘ Grade perineal tears: Not its purpose.
✘ Plan antenatal visits: Not its purpose.'),
('Midwifery · Professional Practice', 'When a woman declines a recommended intervention, the midwife should', '["Ensure she understands the risks and alternatives, respect her decision, document the discussion and continue to offer care", "Ask her husband to override the decision", "Discharge her from care", "Force the intervention anyway"]'::jsonb, 0, '✔ Ensure she understands the risks and alternatives, respect her decision, document the discussion and continue to offer care: A competent adult can refuse care even if it puts her or her baby at risk.

Why the other options are wrong:
✘ Force the intervention anyway: That is assault.
✘ Discharge her from care: Care should continue.
✘ Ask her husband to override the decision: A competent woman decides for herself.'),
('Midwifery · Professional Practice', 'Reflective practice involves', '["Thinking critically about experiences to learn and improve future practice", "Blaming others for errors", "Repeating the same actions without thought", "Looking in a mirror during duty"]'::jsonb, 0, '✔ Thinking critically about experiences to learn and improve future practice: Models such as Gibbs'' cycle guide description, feelings, evaluation, analysis, conclusion and action plan.

Why the other options are wrong:
✘ Looking in a mirror during duty: Not the meaning.
✘ Repeating the same actions without thought: Not reflection.
✘ Blaming others for errors: Reflection focuses on learning.'),
('Midwifery · Complications of Pregnancy', 'Pre-existing heart disease in pregnancy is most likely to decompensate', '["Only before conception", "At 28–32 weeks, during labour and in the first days after delivery", "Never during pregnancy", "Only in the first trimester"]'::jsonb, 1, '✔ At 28–32 weeks, during labour and in the first days after delivery: These are times of peak cardiac output or rapid fluid shifts; avoid ergometrine and manage labour carefully.

Why the other options are wrong:
✘ Only in the first trimester: Not the peak risk time.
✘ Never during pregnancy: Pregnancy greatly stresses the heart.
✘ Only before conception: Not the case.'),
('Midwifery · Complications of Pregnancy', 'Obstetric cholestasis (intrahepatic cholestasis of pregnancy) presents with', '["High fever and rigors", "Hair loss", "Itching, especially of the palms and soles, without a rash, with raised bile acids", "A painful vesicular rash"]'::jsonb, 2, '✔ Itching, especially of the palms and soles, without a rash, with raised bile acids: It increases the risk of stillbirth and preterm birth; ursodeoxycholic acid may relieve itch.

Why the other options are wrong:
✘ A painful vesicular rash: Not typical.
✘ High fever and rigors: Suggests infection.
✘ Hair loss: Not typical.'),
('Midwifery · Complications of Pregnancy', 'Thromboembolism risk in pregnancy and the puerperium is increased because', '["Blood becomes thinner in pregnancy", "Oestrogen levels fall", "Women move more in pregnancy", "Pregnancy is a hypercoagulable state with venous stasis and vessel injury at delivery"]'::jsonb, 3, '✔ Pregnancy is a hypercoagulable state with venous stasis and vessel injury at delivery: Encourage mobility and hydration; give prophylactic low molecular weight heparin to high-risk women.

Why the other options are wrong:
✘ Blood becomes thinner in pregnancy: Pregnancy increases clotting factors.
✘ Women move more in pregnancy: Mobility usually decreases.
✘ Oestrogen levels fall: Oestrogen rises in pregnancy.'),
('Midwifery · Child Health & Adolescent', 'The commonest causes of death in children under 5 in Nigeria include', '["Old age diseases", "Neonatal conditions, pneumonia, diarrhoea and malaria, worsened by malnutrition", "Cancer as the main cause", "Road accidents only"]'::jsonb, 1, '✔ Neonatal conditions, pneumonia, diarrhoea and malaria, worsened by malnutrition: Most are preventable with immunisation, breastfeeding, clean water, bed nets and prompt treatment.

Why the other options are wrong:
✘ Road accidents only: Not the main cause.
✘ Old age diseases: Not relevant to children.
✘ Cancer as the main cause: Not the commonest.'),
('Midwifery · Child Health & Adolescent', 'Sleeping under an insecticide-treated net (ITN) protects children by', '["Keeping the child warm only", "Preventing diarrhoea", "Reducing mosquito bites and malaria infection", "Treating malaria after infection"]'::jsonb, 2, '✔ Reducing mosquito bites and malaria infection: Children under 5 and pregnant women should sleep under ITNs every night.

Why the other options are wrong:
✘ Preventing diarrhoea: Nets prevent mosquito-borne illness.
✘ Treating malaria after infection: Nets prevent, not treat.
✘ Keeping the child warm only: Not the purpose.'),
('Midwifery · Child Health & Adolescent', 'Teenage pregnancy carries higher risks of', '["Anaemia, pre-eclampsia, obstructed labour, fistula, low birth weight and interrupted education", "No risks at all", "Larger babies only", "Post-term pregnancy only"]'::jsonb, 0, '✔ Anaemia, pre-eclampsia, obstructed labour, fistula, low birth weight and interrupted education: Adolescent-friendly services and education reduce these risks.

Why the other options are wrong:
✘ No risks at all: Risks are higher in adolescents.
✘ Post-term pregnancy only: Not the main risks.
✘ Larger babies only: Low birth weight is more common.'),
('Midwifery · Child Health & Adolescent', 'Female genital mutilation (FGM) can cause', '["Bleeding, infection, painful intercourse, obstructed labour, fistula and psychological trauma", "Easier childbirth", "Better health outcomes", "Protection from infection"]'::jsonb, 0, '✔ Bleeding, infection, painful intercourse, obstructed labour, fistula and psychological trauma: It is a human rights violation and illegal in Nigeria; midwives should counsel against it and report risk.

Why the other options are wrong:
✘ Better health outcomes: It has no health benefit.
✘ Easier childbirth: It makes childbirth harder.
✘ Protection from infection: It increases infection.'),
('Midwifery · Obstetric Emergencies', 'The primary survey of a collapsed pregnant woman after 20 weeks should include', '["Calling for help, ABC assessment and manual displacement of the uterus to the left (or left lateral tilt)", "Lying her flat on her back with no tilt", "Giving oral fluids", "Waiting for the obstetrician before starting CPR"]'::jsonb, 0, '✔ Calling for help, ABC assessment and manual displacement of the uterus to the left (or left lateral tilt): Relieving aortocaval compression improves venous return and CPR effectiveness.

Why the other options are wrong:
✘ Lying her flat on her back with no tilt: Compression reduces cardiac output.
✘ Waiting for the obstetrician before starting CPR: Start resuscitation immediately.
✘ Giving oral fluids: Not appropriate in collapse.'),
('Midwifery · Obstetric Emergencies', 'Perimortem caesarean section during maternal cardiac arrest should be performed', '["After 1 hour of CPR", "Within 4–5 minutes of arrest if there is no return of circulation, when the pregnancy is beyond about 20 weeks", "Only if the baby is term", "Never during resuscitation"]'::jsonb, 1, '✔ Within 4–5 minutes of arrest if there is no return of circulation, when the pregnancy is beyond about 20 weeks: Emptying the uterus improves maternal resuscitation and may save the baby.

Why the other options are wrong:
✘ After 1 hour of CPR: Too late.
✘ Never during resuscitation: It can save both lives.
✘ Only if the baby is term: The aim is mainly to help the mother.'),
('Midwifery · Family Planning & Reproductive Health', 'The lactational amenorrhoea method (LAM) is effective only when', '["The baby is under 6 months, the mother is exclusively or nearly exclusively breastfeeding day and night, and her periods have not returned", "The mother gives formula feeds daily", "Periods have returned", "The baby is over 1 year old"]'::jsonb, 0, '✔ The baby is under 6 months, the mother is exclusively or nearly exclusively breastfeeding day and night, and her periods have not returned: If any condition is not met, another method is needed.

Why the other options are wrong:
✘ The baby is over 1 year old: LAM is reliable only up to 6 months.
✘ The mother gives formula feeds daily: Mixed feeding reduces protection.
✘ Periods have returned: Return of menses ends LAM protection.'),
('Midwifery · Family Planning & Reproductive Health', 'The copper IUD can be inserted after childbirth', '["Never in breastfeeding women", "Only after 1 year", "At 2 weeks postpartum as the ideal time", "Within 48 hours of delivery (including at caesarean) or from 4 weeks postpartum"]'::jsonb, 3, '✔ Within 48 hours of delivery (including at caesarean) or from 4 weeks postpartum: Insertion between 48 hours and 4 weeks increases expulsion and perforation risk.

Why the other options are wrong:
✘ Only after 1 year: Earlier insertion is safe.
✘ At 2 weeks postpartum as the ideal time: That period is avoided.
✘ Never in breastfeeding women: It is safe while breastfeeding.'),
('Midwifery · Family Planning & Reproductive Health', 'Emergency contraception with levonorgestrel 1.5 mg should be taken', '["Only after a missed period", "Two weeks after sex", "Monthly as a regular method", "As soon as possible and within 72 hours (up to 120 hours with reduced effect) of unprotected sex"]'::jsonb, 3, '✔ As soon as possible and within 72 hours (up to 120 hours with reduced effect) of unprotected sex: The copper IUD within 5 days is the most effective emergency method.

Why the other options are wrong:
✘ Only after a missed period: It prevents pregnancy, not ends it.
✘ Monthly as a regular method: Not designed for regular use.
✘ Two weeks after sex: Too late.'),
('Midwifery · Family Planning & Reproductive Health', 'Combined oral contraceptives are contraindicated in women who', '["Are young non-smokers with no illness", "Have acne", "Are over 35 and smoke, have a history of thrombosis, migraine with aura, breast cancer or uncontrolled hypertension", "Have regular periods"]'::jsonb, 2, '✔ Are over 35 and smoke, have a history of thrombosis, migraine with aura, breast cancer or uncontrolled hypertension: Oestrogen increases clotting and cardiovascular risks.

Why the other options are wrong:
✘ Are young non-smokers with no illness: Usually suitable.
✘ Have regular periods: Not a contraindication.
✘ Have acne: COCs can help acne.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman on the progestogen-only pill should take it', '["Every other day", "Only on days she has sex", "At the same time every day without breaks; a pill more than 3 hours late (traditional POP) needs extra protection for 2 days", "With a 7-day break each month"]'::jsonb, 2, '✔ At the same time every day without breaks; a pill more than 3 hours late (traditional POP) needs extra protection for 2 days: Desogestrel pills have a 12-hour window.

Why the other options are wrong:
✘ Only on days she has sex: Must be taken daily.
✘ With a 7-day break each month: POPs are taken continuously.
✘ Every other day: Daily dosing is needed.'),
('Midwifery · Family Planning & Reproductive Health', 'Common side effects of the injectable DMPA (Depo-Provera) include', '["Weight loss in all users", "Irregular bleeding or amenorrhoea, weight gain and delayed return of fertility of up to a year", "Heavier regular periods in all users", "Immediate return of fertility"]'::jsonb, 1, '✔ Irregular bleeding or amenorrhoea, weight gain and delayed return of fertility of up to a year: It is given every 3 months (13 weeks) IM or subcutaneously.

Why the other options are wrong:
✘ Immediate return of fertility: Return can be delayed.
✘ Heavier regular periods in all users: Amenorrhoea is common.
✘ Weight loss in all users: Weight gain is more common.'),
('Midwifery · Family Planning & Reproductive Health', 'The contraceptive implant (Jadelle or Implanon) provides protection for', '["Only while the woman is breastfeeding", "20 years", "Jadelle up to 5 years and Implanon NXT for 3 years", "1 month only"]'::jsonb, 2, '✔ Jadelle up to 5 years and Implanon NXT for 3 years: It is over 99% effective, and fertility returns quickly after removal.

Why the other options are wrong:
✘ 1 month only: Much longer.
✘ 20 years: Too long.
✘ Only while the woman is breastfeeding: Not limited to breastfeeding.'),
('Midwifery · Family Planning & Reproductive Health', 'Male and female condoms are the only contraceptive methods that also', '["Require surgery", "Protect against sexually transmitted infections including HIV", "Cause permanent infertility", "Last 5 years"]'::jsonb, 1, '✔ Protect against sexually transmitted infections including HIV: Dual protection is recommended for people at risk.

Why the other options are wrong:
✘ Cause permanent infertility: They are reversible.
✘ Require surgery: No surgery needed.
✘ Last 5 years: Single use.'),
('Midwifery · Family Planning & Reproductive Health', 'Bilateral tubal ligation should be offered only after', '["The woman is told it can easily be reversed", "Full counselling that it is permanent, with informed voluntary consent", "The husband alone consents", "A single brief conversation in labour without counselling"]'::jsonb, 1, '✔ Full counselling that it is permanent, with informed voluntary consent: Regret is more common in young women and those under pressure.

Why the other options are wrong:
✘ The husband alone consents: The woman''s own informed consent is required.
✘ A single brief conversation in labour without counselling: Proper counselling is needed.
✘ The woman is told it can easily be reversed: Reversal is difficult and not guaranteed.'),
('Midwifery · Puerperium & Breastfeeding', 'The puerperium lasts for', '["About 6 weeks (42 days) after delivery of the placenta", "24 hours", "Until breastfeeding stops", "6 months"]'::jsonb, 0, '✔ About 6 weeks (42 days) after delivery of the placenta: During this time the reproductive organs return to their pre-pregnant state.

Why the other options are wrong:
✘ 24 hours: Too short.
✘ 6 months: Too long.
✘ Until breastfeeding stops: Not the definition.'),
('Midwifery · Puerperium & Breastfeeding', 'Breast engorgement is best relieved by', '["Frequent, effective breastfeeding or expressing, warm compresses before feeds and cold compresses after", "Binding the breasts tightly", "Stopping breastfeeding for a few days", "Avoiding all touch to the breasts"]'::jsonb, 0, '✔ Frequent, effective breastfeeding or expressing, warm compresses before feeds and cold compresses after: Avoid stopping feeds, which worsens engorgement and can lead to mastitis.

Why the other options are wrong:
✘ Stopping breastfeeding for a few days: Worsens engorgement.
✘ Binding the breasts tightly: Not recommended.
✘ Avoiding all touch to the breasts: Milk must be removed.'),
('Midwifery · Puerperium & Breastfeeding', 'Mastitis presents with', '["Itching of the palms", "A painful, red, hot, swollen area of the breast with fever and flu-like symptoms", "Painless lump with no inflammation", "Normal breast with no symptoms"]'::jsonb, 1, '✔ A painful, red, hot, swollen area of the breast with fever and flu-like symptoms: Continue breastfeeding from the affected breast, rest, give analgesia and antibiotics (flucloxacillin) if not improving.

Why the other options are wrong:
✘ Painless lump with no inflammation: Needs other assessment.
✘ Itching of the palms: Not mastitis.
✘ Normal breast with no symptoms: Not mastitis.'),
('Midwifery · Puerperium & Breastfeeding', 'Baby blues differ from postnatal depression because baby blues', '["Include hallucinations", "Begin around day 3–5, are mild and resolve within 2 weeks without treatment", "Last for many months", "Always require admission"]'::jsonb, 1, '✔ Begin around day 3–5, are mild and resolve within 2 weeks without treatment: Symptoms lasting longer than 2 weeks or affecting function suggest postnatal depression.

Why the other options are wrong:
✘ Last for many months: That suggests depression.
✘ Always require admission: Baby blues need support only.
✘ Include hallucinations: That suggests psychosis.'),
('Midwifery · Puerperium & Breastfeeding', 'The postnatal check of the mother should include', '["Only checking the baby''s weight", "Nothing if delivery was normal", "Only taking her temperature", "Vital signs, uterine involution, lochia, perineum or wound, breasts, bladder and bowel function, mood and family planning"]'::jsonb, 3, '✔ Vital signs, uterine involution, lochia, perineum or wound, breasts, bladder and bowel function, mood and family planning: WHO recommends contacts within 24 hours, on day 3, days 7–14 and at 6 weeks.

Why the other options are wrong:
✘ Only checking the baby''s weight: The mother also needs assessment.
✘ Nothing if delivery was normal: All women need postnatal checks.
✘ Only taking her temperature: Too limited.'),
('Midwifery · Puerperium & Breastfeeding', 'Expressed breast milk can be stored at room temperature for about', '["6–8 hours, in a refrigerator for up to 3–5 days and in a freezer for about 3–6 months", "1 week at room temperature", "Indefinitely in a refrigerator", "10 minutes only"]'::jsonb, 0, '✔ 6–8 hours, in a refrigerator for up to 3–5 days and in a freezer for about 3–6 months: Store in clean covered containers and label with the date.

Why the other options are wrong:
✘ 1 week at room temperature: Bacteria multiply.
✘ 10 minutes only: It lasts much longer.
✘ Indefinitely in a refrigerator: Fridge storage is limited.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with suspected acute appendicitis should', '["Eat a large meal", "Be kept nil by mouth, given IV fluids and analgesia, and assessed for surgery", "Be given a laxative", "Have a hot water bottle on the abdomen for hours"]'::jsonb, 1, '✔ Be kept nil by mouth, given IV fluids and analgesia, and assessed for surgery: Pain often starts around the umbilicus and moves to the right iliac fossa (McBurney''s point).

Why the other options are wrong:
✘ Be given a laxative: Laxatives can cause perforation.
✘ Eat a large meal: Surgery may be needed.
✘ Have a hot water bottle on the abdomen for hours: May mask or worsen inflammation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Post-operative nursing care in the first hours includes', '["Removing all drains immediately", "Leaving the patient alone to sleep", "Monitoring airway, vital signs, oxygen saturation, pain, wound and drains, fluid balance and level of consciousness", "Giving a full meal at once"]'::jsonb, 2, '✔ Monitoring airway, vital signs, oxygen saturation, pain, wound and drains, fluid balance and level of consciousness: Early detection of bleeding, airway obstruction and shock is the priority.

Why the other options are wrong:
✘ Leaving the patient alone to sleep: Close monitoring is needed.
✘ Removing all drains immediately: Drains are removed when output is low.
✘ Giving a full meal at once: Diet is reintroduced gradually.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Signs of hypoglycaemia include', '["Fruity breath and deep breathing", "Slow weight gain only", "Polyuria and thirst", "Sweating, shaking, palpitations, hunger, confusion and in severe cases seizures or coma"]'::jsonb, 3, '✔ Sweating, shaking, palpitations, hunger, confusion and in severe cases seizures or coma: Check blood glucose and treat immediately.

Why the other options are wrong:
✘ Polyuria and thirst: Suggest hyperglycaemia.
✘ Fruity breath and deep breathing: Suggest DKA.
✘ Slow weight gain only: Not acute signs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Deep vein thrombosis typically presents with', '["Both legs cold and pale with no swelling", "Pain only in the hands", "A rash on the face", "A swollen, painful, warm calf on one side"]'::jsonb, 3, '✔ A swollen, painful, warm calf on one side: It can lead to pulmonary embolism; prevention includes early mobilisation, stockings and anticoagulant prophylaxis.

Why the other options are wrong:
✘ Both legs cold and pale with no swelling: Suggests arterial problems.
✘ A rash on the face: Not DVT.
✘ Pain only in the hands: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pulmonary embolism may present with', '["Pain only in the knee", "Improved breathing", "Sudden breathlessness, pleuritic chest pain, tachycardia, low oxygen and sometimes haemoptysis or collapse", "Slow onset of fever over weeks"]'::jsonb, 2, '✔ Sudden breathlessness, pleuritic chest pain, tachycardia, low oxygen and sometimes haemoptysis or collapse: It is an emergency; give oxygen and anticoagulation.

Why the other options are wrong:
✘ Slow onset of fever over weeks: Not typical.
✘ Pain only in the knee: Not PE.
✘ Improved breathing: PE worsens breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a chest drain should have the drainage bottle kept', '["Clamped at all times", "Lying on its side on the floor", "Below chest level and upright, with the tubing free of kinks, watching for swinging, bubbling and drainage", "Above the patient''s head"]'::jsonb, 2, '✔ Below chest level and upright, with the tubing free of kinks, watching for swinging, bubbling and drainage: Never lift the bottle above the chest because fluid can flow back.

Why the other options are wrong:
✘ Above the patient''s head: Causes backflow.
✘ Clamped at all times: Clamping can cause tension pneumothorax.
✘ Lying on its side on the floor: The water seal may be lost.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 15 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 15 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 15 (Dec 2026)'
 group by programme order by programme;

commit;
