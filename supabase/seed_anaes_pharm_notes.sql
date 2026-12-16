-- Anaesthesia Nursing: Anaesthesia & Pharmacology Notes practice questions (anaesthetic machine, general and spinal anaesthesia, pre-anaesthetic assessment, anaesthetic drugs, local anaesthetics, ANS drugs, muscle relaxants, opioids, NSAIDs, drug reactions, calculations, IV fluids, antiseptics, substance use, drug policy, behavioural science)
-- (237 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Anaesthesia bank (same wording) is skipped. Only the Anaesthesia Nursing app sees these.
--   GSB 410 · Applied Behavioural Science: 17
--   GSM 410 · Applied Microbiology: 12
--   NAP 413 · Applied Pharmacology I: 59
--   NAP 414 · Nursing Anaesthesia Practice: 29
--   NAP 421 · Applied Pharmacology II: 70
--   NAP 423 · General Anaesthesia I: 15
--   NAP 431 · Applied Pharmacology III: 17
--   NAP 432 · General Anaesthesia II: 18
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('NAP 414 · Nursing Anaesthesia Practice', 'The continuous-flow anaesthetic machine was introduced in 1917 by', '["Henry Edmund Gaskin Boyle", "William Morton", "August Bier", "John Snow"]'::jsonb, 0, '✔ Henry Edmund Gaskin Boyle: It became known as the Boyle''s machine and was first built by the firm of Coxeter. Modern workstations developed from it.

Why the other options are wrong:
✘ William Morton: Morton gave the first public demonstration of ether anaesthesia in 1846.
✘ John Snow: Snow is known for giving chloroform to Queen Victoria.
✘ August Bier: Bier performed the first planned spinal anaesthetic in 1898.'),
('NAP 414 · Nursing Anaesthesia Practice', 'An Entonox apparatus, which delivers gas only when the patient breathes in, is an example of', '["An intermittent-flow anaesthetic machine", "A continuous-flow machine", "A scavenging system", "A vaporiser"]'::jsonb, 0, '✔ An intermittent-flow anaesthetic machine: Gas flows only on inspiration through a demand valve. Boyle''s and Dräger machines are continuous-flow.

Why the other options are wrong:
✘ A continuous-flow machine: In continuous-flow machines gas flows during both inspiration and expiration.
✘ A scavenging system: Scavenging removes waste gases.
✘ A vaporiser: A vaporiser converts liquid agent into vapour.'),
('NAP 414 · Nursing Anaesthesia Practice', 'The function of the vaporiser on an anaesthetic machine is to', '["Remove carbon dioxide from exhaled gas", "Convert a liquid volatile agent into vapour and add it to the fresh gas at a set concentration", "Measure blood pressure", "Deliver 100% oxygen at high flow"]'::jsonb, 1, '✔ Convert a liquid volatile agent into vapour and add it to the fresh gas at a set concentration: Vaporisers are agent-specific and filled with keyed fillers to prevent the wrong agent being added.

Why the other options are wrong:
✘ Remove carbon dioxide from exhaled gas: This is the job of the CO₂ absorber (soda lime).
✘ Deliver 100% oxygen at high flow: This is the oxygen flush.
✘ Measure blood pressure: Monitors do this.'),
('NAP 414 · Nursing Anaesthesia Practice', 'The oxygen flush button on an anaesthetic machine delivers', '["Room air", "100% oxygen at high flow directly to the common gas outlet, bypassing the flowmeters and vaporisers", "A mixture of oxygen and the volatile agent", "Nitrous oxide only"]'::jsonb, 1, '✔ 100% oxygen at high flow directly to the common gas outlet, bypassing the flowmeters and vaporisers: It is used to fill the reservoir bag quickly. Care is needed because it can cause barotrauma and dilute the anaesthetic.

Why the other options are wrong:
✘ Nitrous oxide only: The flush delivers only oxygen.
✘ A mixture of oxygen and the volatile agent: It bypasses the vaporiser.
✘ Room air: It delivers pure oxygen.'),
('NAP 414 · Nursing Anaesthesia Practice', 'What is the purpose of the soda lime canister in a circle breathing system?', '["To measure oxygen concentration", "To vaporise halothane", "To absorb exhaled carbon dioxide so gases can be rebreathed with low fresh-gas flows", "To add humidity only"]'::jsonb, 2, '✔ To absorb exhaled carbon dioxide so gases can be rebreathed with low fresh-gas flows: This saves gas and reduces theatre pollution. The absorbent changes colour when exhausted.

Why the other options are wrong:
✘ To add humidity only: Humidity is a side effect, not the purpose.
✘ To vaporise halothane: Vaporisers do this.
✘ To measure oxygen concentration: An oxygen analyser does this.'),
('NAP 414 · Nursing Anaesthesia Practice', 'The adjustable pressure-limiting (APL) valve is used to', '["Absorb carbon dioxide", "Control the pressure in the breathing system and let excess gas escape", "Deliver the volatile agent", "Turn the oxygen supply on and off"]'::jsonb, 1, '✔ Control the pressure in the breathing system and let excess gas escape: Closing it fully during spontaneous breathing can cause dangerous pressure build-up.

Why the other options are wrong:
✘ Turn the oxygen supply on and off: The supply is controlled at the pipeline or cylinder.
✘ Absorb carbon dioxide: The soda lime does this.
✘ Deliver the volatile agent: The vaporiser does this.'),
('NAP 414 · Nursing Anaesthesia Practice', 'The pin index system on anaesthetic machines prevents', '["The vaporiser being overfilled", "A cylinder of the wrong gas being fitted to a yoke", "Leaks in the breathing circuit", "The ventilator from working"]'::jsonb, 1, '✔ A cylinder of the wrong gas being fitted to a yoke: Each gas cylinder has a unique pin pattern that fits only its own yoke.

Why the other options are wrong:
✘ The vaporiser being overfilled: Keyed fillers prevent the wrong agent being added.
✘ Leaks in the breathing circuit: Leak testing detects these.
✘ The ventilator from working: It is a cylinder safety feature.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Why is oxygen added last (most downstream) to the gas mixture on the flowmeter bank?', '["So that a leak in an upstream flowmeter tube does not cause a hypoxic mixture", "Because oxygen is the cheapest gas", "So it is warmed by other gases", "Because oxygen is heavier than other gases"]'::jsonb, 0, '✔ So that a leak in an upstream flowmeter tube does not cause a hypoxic mixture: If oxygen were upstream, a leak could let oxygen escape while other gases still flow.

Why the other options are wrong:
✘ Because oxygen is the cheapest gas: Cost is not the reason.
✘ Because oxygen is heavier than other gases: Weight is not the reason.
✘ So it is warmed by other gases: This is not the reason.'),
('NAP 414 · Nursing Anaesthesia Practice', 'The oxygen–nitrous oxide interlink (hypoxic guard) on a modern machine', '["Prevents delivery of a gas mixture containing less than about 25% oxygen", "Measures exhaled CO₂", "Increases nitrous oxide when oxygen falls", "Removes waste gas from theatre"]'::jsonb, 0, '✔ Prevents delivery of a gas mixture containing less than about 25% oxygen: It links the oxygen and nitrous oxide controls mechanically or electronically.

Why the other options are wrong:
✘ Increases nitrous oxide when oxygen falls: It does the opposite.
✘ Measures exhaled CO₂: Capnography does this.
✘ Removes waste gas from theatre: Scavenging does this.'),
('NAP 414 · Nursing Anaesthesia Practice', 'During the daily anaesthetic machine check, the colour of the soda lime is checked to see whether', '["The patient is cyanosed", "The oxygen cylinder is full", "The carbon dioxide absorbent is exhausted and needs changing", "The vaporiser contains enough agent"]'::jsonb, 2, '✔ The carbon dioxide absorbent is exhausted and needs changing: Exhausted absorbent lets CO₂ be rebreathed, causing hypercapnia.

Why the other options are wrong:
✘ The oxygen cylinder is full: Cylinder pressure gauges show this.
✘ The vaporiser contains enough agent: The vaporiser sight glass shows this.
✘ The patient is cyanosed: Patient colour is assessed separately.'),
('NAP 414 · Nursing Anaesthesia Practice', 'How is the breathing system leak-tested during the machine check?', '["Disconnect the oxygen supply", "Close the APL valve, occlude the patient end and pressurise the system, checking the pressure holds", "Turn on the vaporiser to maximum", "Open all valves and listen for hissing only"]'::jsonb, 1, '✔ Close the APL valve, occlude the patient end and pressurise the system, checking the pressure holds: A falling pressure indicates a leak that must be found before use.

Why the other options are wrong:
✘ Open all valves and listen for hissing only: A formal pressure test is needed.
✘ Disconnect the oxygen supply: This tests the oxygen failure alarm, not leaks.
✘ Turn on the vaporiser to maximum: This is dangerous and does not test leaks.'),
('NAP 414 · Nursing Anaesthesia Practice', 'The scavenging system on an anaesthetic machine', '["Filters bacteria from the patient''s blood", "Adds oxygen to the mixture", "Cools the patient", "Removes waste anaesthetic gases from the breathing system to outside the theatre"]'::jsonb, 3, '✔ Removes waste anaesthetic gases from the breathing system to outside the theatre: This protects staff from long-term exposure to anaesthetic gases.

Why the other options are wrong:
✘ Adds oxygen to the mixture: The flowmeters do this.
✘ Filters bacteria from the patient''s blood: This is unrelated.
✘ Cools the patient: This is unrelated.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Inadequate preoperative planning and preparation errors are described as', '["Unimportant if the surgeon is experienced", "A cause of complications only in children", "Among the commonest causes of anaesthetic complications", "Only relevant in emergency surgery"]'::jsonb, 2, '✔ Among the commonest causes of anaesthetic complications: Good pre-anaesthetic assessment identifies risks early and allows a safe plan.

Why the other options are wrong:
✘ Unimportant if the surgeon is experienced: Anaesthetic safety depends on preparation.
✘ Only relevant in emergency surgery: They matter for all surgery.
✘ A cause of complications only in children: They matter at all ages.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Pre-anaesthetic assessment for elective surgery is ideally carried out', '["One year before surgery", "Only after the operation", "Between about 24 hours and 4 weeks before surgery", "In the operating theatre just after induction"]'::jsonb, 2, '✔ Between about 24 hours and 4 weeks before surgery: This allows time to optimise conditions and arrange tests.

Why the other options are wrong:
✘ In the operating theatre just after induction: It must be done before anaesthesia.
✘ Only after the operation: This is too late.
✘ One year before surgery: The patient''s condition may change in that time.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Which family history is especially important to ask about before anaesthesia?', '["Malignant hyperthermia or prolonged paralysis after anaesthesia (pseudocholinesterase deficiency)", "Family history of left-handedness", "Family history of good eyesight", "Family history of short height"]'::jsonb, 0, '✔ Malignant hyperthermia or prolonged paralysis after anaesthesia (pseudocholinesterase deficiency): These are inherited conditions with serious anaesthetic consequences. Porphyria and sickle cell disease also matter.

Why the other options are wrong:
✘ Family history of short height: This does not affect anaesthesia.
✘ Family history of good eyesight: This is irrelevant.
✘ Family history of left-handedness: This is irrelevant.'),
('NAP 414 · Nursing Anaesthesia Practice', 'In the Mallampati classification, seeing only the hard palate is', '["Class II", "Class IV, predicting difficult intubation", "Class III", "Class I"]'::jsonb, 1, '✔ Class IV, predicting difficult intubation: Class I shows the soft palate, uvula and tonsillar pillars.

Why the other options are wrong:
✘ Class I: Class I shows all the pharyngeal structures.
✘ Class II: Class II shows the soft palate, fauces and uvula.
✘ Class III: Class III shows the soft palate and base of the uvula.'),
('NAP 414 · Nursing Anaesthesia Practice', 'The Mallampati assessment is performed with the patient', '["Sitting upright, mouth fully open and tongue protruded, without making a sound", "Lying flat and asleep", "With the mouth closed", "Lying prone"]'::jsonb, 0, '✔ Sitting upright, mouth fully open and tongue protruded, without making a sound: Phonation lifts the soft palate and makes the view look better than it is.

Why the other options are wrong:
✘ Lying flat and asleep: The patient must cooperate.
✘ Lying prone: The patient sits up facing the assessor.
✘ With the mouth closed: The mouth must be open.'),
('NAP 414 · Nursing Anaesthesia Practice', 'A breath-holding time of less than 15 seconds suggests', '["Good preparation for anaesthesia", "Severely reduced cardiorespiratory reserve", "Normal reserve", "Excellent fitness"]'::jsonb, 1, '✔ Severely reduced cardiorespiratory reserve: Normal is about 30–90 seconds; 15–25 seconds is borderline.

Why the other options are wrong:
✘ Excellent fitness: Excellent fitness gives longer times.
✘ Normal reserve: Normal is 30 seconds or more.
✘ Good preparation for anaesthesia: It indicates risk.'),
('NAP 414 · Nursing Anaesthesia Practice', 'A patient with severe systemic disease that limits activity, having emergency surgery, is classified as', '["ASA 5", "ASA 3E", "ASA 1E", "ASA 2"]'::jsonb, 1, '✔ ASA 3E: ASA 3 is severe systemic disease that limits activity, and E is added for emergency surgery.

Why the other options are wrong:
✘ ASA 1E: ASA 1 is a normal healthy patient.
✘ ASA 5: ASA 5 is moribund.
✘ ASA 2: ASA 2 is mild systemic disease.'),
('NAP 414 · Nursing Anaesthesia Practice', 'ASA class VI refers to', '["A brain-dead patient whose organs are being removed for donation", "A patient with mild asthma", "A pregnant woman", "A healthy athlete"]'::jsonb, 0, '✔ A brain-dead patient whose organs are being removed for donation: ASA V is a moribund patient not expected to survive without surgery.

Why the other options are wrong:
✘ A healthy athlete: This is ASA I.
✘ A patient with mild asthma: This is ASA II.
✘ A pregnant woman: Pregnancy is usually ASA II.'),
('NAP 414 · Nursing Anaesthesia Practice', 'According to the guidelines in the lecture, which test is required for all patients before surgery?', '["Liver function tests", "Urinalysis", "ECG", "Chest X-ray"]'::jsonb, 1, '✔ Urinalysis: Other tests are ordered according to age, history and the planned surgery.

Why the other options are wrong:
✘ Chest X-ray: This is ordered only for specific indications.
✘ ECG: This is ordered for older patients, smokers and those with heart disease.
✘ Liver function tests: These are ordered for liver disease or alcohol excess.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Before ordering extensive preoperative investigations, the anaesthetist should ask', '["Whether the test will give information not found clinically, and whether the result will change management", "Whether the patient wants every test available", "Whether the laboratory is busy", "Whether the test is the most expensive"]'::jsonb, 0, '✔ Whether the test will give information not found clinically, and whether the result will change management: Unnecessary tests waste money and delay surgery.

Why the other options are wrong:
✘ Whether the test is the most expensive: Cost is not a reason to order a test.
✘ Whether the patient wants every test available: Tests should be clinically justified.
✘ Whether the laboratory is busy: This is not the deciding question.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Why must nail polish and make-up be removed before anaesthesia?', '["They cause allergic reactions to anaesthetic drugs", "They are flammable in all theatres", "They can hide cyanosis and interfere with pulse oximetry", "They make the patient too hot"]'::jsonb, 2, '✔ They can hide cyanosis and interfere with pulse oximetry: The anaesthetist watches skin and nail-bed colour, and oximeter probes read through the nail.

Why the other options are wrong:
✘ They are flammable in all theatres: The main reason is monitoring.
✘ They cause allergic reactions to anaesthetic drugs: This is not the main reason.
✘ They make the patient too hot: This is not the reason.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Aspiration of gastric contents during anaesthesia is prevented mainly by', '["Adequate preoperative fasting, plus antacid prophylaxis and rapid sequence induction where indicated", "Laying the patient head-down after induction routinely", "Avoiding all monitoring", "Giving a large meal before surgery"]'::jsonb, 0, '✔ Adequate preoperative fasting, plus antacid prophylaxis and rapid sequence induction where indicated: Aspiration is one of the commonest causes of anaesthetic-related death and morbidity.

Why the other options are wrong:
✘ Giving a large meal before surgery: This increases the risk.
✘ Laying the patient head-down after induction routinely: This is not standard prevention.
✘ Avoiding all monitoring: Monitoring does not cause aspiration.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Treating a patient without valid consent may make the anaesthetist liable for', '["Only a hospital fine", "Assault and battery", "Negligence only if the outcome is good", "Nothing, if the treatment was helpful"]'::jsonb, 1, '✔ Assault and battery: Consent must be informed, voluntary and given by a competent patient.

Why the other options are wrong:
✘ Negligence only if the outcome is good: Battery can occur even with a good outcome.
✘ Nothing, if the treatment was helpful: Consent is still required.
✘ Only a hospital fine: Personal liability applies.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Premedication drugs are usually given on the ward about', '["In theatre after intubation", "24 hours before surgery", "1–2 hours before the patient goes to theatre", "After the operation"]'::jsonb, 2, '✔ 1–2 hours before the patient goes to theatre: This allows the drugs to take effect before induction.

Why the other options are wrong:
✘ 24 hours before surgery: This is too early.
✘ After the operation: This is not premedication.
✘ In theatre after intubation: This is too late.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Which is a purpose of anticholinergic premedication such as glycopyrrolate?', '["To relieve anxiety", "To provide long-lasting analgesia", "To reduce gastric acidity", "To reduce secretions and prevent vagal bradycardia"]'::jsonb, 3, '✔ To reduce secretions and prevent vagal bradycardia: It is useful with ketamine and during airway surgery.

Why the other options are wrong:
✘ To relieve anxiety: Benzodiazepines are used for anxiety.
✘ To reduce gastric acidity: H₂ blockers and PPIs do this.
✘ To provide long-lasting analgesia: Opioids provide analgesia.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Ranitidine or omeprazole is given before anaesthesia to', '["Relax muscles", "Produce amnesia", "Reduce gastric acidity and volume, making aspiration less harmful", "Increase secretions"]'::jsonb, 2, '✔ Reduce gastric acidity and volume, making aspiration less harmful: Sodium citrate may also be given before caesarean section.

Why the other options are wrong:
✘ Increase secretions: They do not increase secretions.
✘ Produce amnesia: Benzodiazepines do this.
✘ Relax muscles: Muscle relaxants do this.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Smoking should ideally be stopped before surgery because nicotine and carbon monoxide', '["Improve lung function during anaesthesia", "Have no effect on anaesthesia", "Cause tachycardia and hypertension and reduce the blood''s oxygen-carrying capacity", "Lower the heart rate to safe levels"]'::jsonb, 2, '✔ Cause tachycardia and hypertension and reduce the blood''s oxygen-carrying capacity: Even 12–24 hours without smoking lowers carboxyhaemoglobin. Several weeks improves the airways.

Why the other options are wrong:
✘ Improve lung function during anaesthesia: Smoking worsens lung function.
✘ Have no effect on anaesthesia: They affect the heart and lungs.
✘ Lower the heart rate to safe levels: Nicotine raises heart rate.'),
('NAP 423 · General Anaesthesia I', 'Who gave the first public demonstration of ether anaesthesia on 16 October 1846?', '["Horace Wells", "Crawford Long", "William Morton, a Boston dentist, at Massachusetts General Hospital", "James Simpson"]'::jsonb, 2, '✔ William Morton, a Boston dentist, at Massachusetts General Hospital: The patient, Gilbert Abbott, had a neck tumour removed. The theatre became known as the Ether Dome.

Why the other options are wrong:
✘ Crawford Long: Long used ether in 1842 but did not publish at the time.
✘ Horace Wells: Wells used nitrous oxide in 1844.
✘ James Simpson: Simpson introduced chloroform in 1847.'),
('NAP 423 · General Anaesthesia I', 'Chloroform became popular after John Snow gave it to Queen Victoria in 1853 during', '["An appendicectomy", "A dental extraction", "The birth of Prince Leopold", "A leg amputation"]'::jsonb, 2, '✔ The birth of Prince Leopold: This was known as "anaesthesia à la reine" and made pain relief in labour more acceptable.

Why the other options are wrong:
✘ An appendicectomy: This is not correct.
✘ A dental extraction: This is not correct.
✘ A leg amputation: This is not correct.'),
('NAP 423 · General Anaesthesia I', 'Nitrous oxide was first prepared by', '["August Bier", "Valerius Cordus", "Joseph Priestley", "Alexander Wood"]'::jsonb, 2, '✔ Joseph Priestley: Horace Wells later used it as an anaesthetic for tooth extraction in 1844.

Why the other options are wrong:
✘ Valerius Cordus: Cordus prepared ether in 1540.
✘ Alexander Wood: Wood invented the hypodermic syringe in 1855.
✘ August Bier: Bier is known for spinal anaesthesia.'),
('NAP 423 · General Anaesthesia I', 'The three components of the triad of general anaesthesia are', '["Airway, breathing and circulation", "Fever, pain and swelling", "Unconsciousness (hypnosis and amnesia), analgesia and muscle relaxation", "Nausea, vomiting and dizziness"]'::jsonb, 2, '✔ Unconsciousness (hypnosis and amnesia), analgesia and muscle relaxation: Balanced anaesthesia uses different drugs for each component.

Why the other options are wrong:
✘ Fever, pain and swelling: These describe inflammation.
✘ Airway, breathing and circulation: These are resuscitation priorities.
✘ Nausea, vomiting and dizziness: These are side effects.'),
('NAP 423 · General Anaesthesia I', 'Balanced anaesthesia means', '["Using a combination of drugs, each for a different component, so that smaller doses of each are needed", "Equal amounts of oxygen and nitrous oxide only", "Using one drug only for everything", "Giving anaesthesia only to balanced patients"]'::jsonb, 0, '✔ Using a combination of drugs, each for a different component, so that smaller doses of each are needed: For example, IV induction, volatile maintenance, opioid analgesia and a muscle relaxant.

Why the other options are wrong:
✘ Using one drug only for everything: This needs very high doses with more side effects.
✘ Giving anaesthesia only to balanced patients: This is not the meaning.
✘ Equal amounts of oxygen and nitrous oxide only: This is not the meaning.'),
('NAP 423 · General Anaesthesia I', 'Inhalational (gas) induction is preferred for', '["All adult emergency patients with full stomachs", "Young children and patients with partial airway obstruction, because spontaneous breathing is kept", "Patients with no veins only", "Patients who refuse a mask"]'::jsonb, 1, '✔ Young children and patients with partial airway obstruction, because spontaneous breathing is kept: It is slower than IV induction but more easily reversed if problems occur.

Why the other options are wrong:
✘ All adult emergency patients with full stomachs: These need rapid sequence IV induction.
✘ Patients with no veins only: IM ketamine may be used if no veins and no mask tolerated.
✘ Patients who refuse a mask: Gas induction needs a mask.'),
('NAP 423 · General Anaesthesia I', 'Intramuscular induction with ketamine is particularly useful in', '["Patients with no pain", "All routine elective adults", "Patients with raised intracranial pressure", "Patients with extensive burns where IV access is difficult and a mask is not tolerated"]'::jsonb, 3, '✔ Patients with extensive burns where IV access is difficult and a mask is not tolerated: Ketamine keeps airway reflexes and blood pressure.

Why the other options are wrong:
✘ All routine elective adults: IV induction is standard.
✘ Patients with raised intracranial pressure: Ketamine may raise ICP.
✘ Patients with no pain: This is not the indication.'),
('NAP 423 · General Anaesthesia I', 'In Guedel''s stage II (excitement), the patient may show', '["Respiratory arrest and fixed dilated pupils", "Regular breathing with fixed central eyes", "Normal reflexes while awake", "Struggling, breath-holding, irregular breathing, dilated pupils and risk of laryngospasm and vomiting"]'::jsonb, 3, '✔ Struggling, breath-holding, irregular breathing, dilated pupils and risk of laryngospasm and vomiting: No stimulation should be done in this stage, and the anaesthetist passes through it quickly.

Why the other options are wrong:
✘ Regular breathing with fixed central eyes: This is stage III.
✘ Normal reflexes while awake: This is stage I.
✘ Respiratory arrest and fixed dilated pupils: This is stage IV.'),
('NAP 423 · General Anaesthesia I', 'Stage III of Guedel''s classification is divided into', '["Ten planes", "Two planes only", "No planes", "Four planes, from roving eyeballs to intercostal paralysis"]'::jsonb, 3, '✔ Four planes, from roving eyeballs to intercostal paralysis: Surgery is performed in this stage.

Why the other options are wrong:
✘ Two planes only: There are four planes.
✘ No planes: Stage III has planes.
✘ Ten planes: There are four planes.'),
('NAP 423 · General Anaesthesia I', 'Loss of corneal and laryngeal reflexes occurs in which plane of stage III?', '["Plane 2", "Plane 1", "Plane 3", "Plane 4"]'::jsonb, 0, '✔ Plane 2: Plane 1 has roving eyeballs; plane 3 has dilating pupils with loss of light reflex; plane 4 has intercostal paralysis.

Why the other options are wrong:
✘ Plane 1: Plane 1 ends when the eyes become fixed.
✘ Plane 3: Plane 3 involves pupil dilation.
✘ Plane 4: Plane 4 involves intercostal paralysis.'),
('NAP 423 · General Anaesthesia I', 'Stage IV of anaesthesia (medullary paralysis) is', '["The ideal stage for surgery", "The analgesia stage", "An overdose state with respiratory arrest and circulatory failure that is lethal without support", "The excitement stage"]'::jsonb, 2, '✔ An overdose state with respiratory arrest and circulatory failure that is lethal without support: The anaesthetist must lighten anaesthesia and support breathing and circulation immediately.

Why the other options are wrong:
✘ The ideal stage for surgery: Surgery is done in stage III.
✘ The excitement stage: That is stage II.
✘ The analgesia stage: That is stage I.'),
('NAP 423 · General Anaesthesia I', 'During light anaesthesia, a skin incision commonly causes', '["No change at all", "Fixed dilated pupils", "A rise in blood pressure, heart rate and breathing rate", "Fall in heart rate to zero"]'::jsonb, 2, '✔ A rise in blood pressure, heart rate and breathing rate: This shows the patient is responding to stimulation and needs deeper anaesthesia or analgesia.

Why the other options are wrong:
✘ Fall in heart rate to zero: This is not the typical response.
✘ Fixed dilated pupils: This suggests very deep anaesthesia or overdose.
✘ No change at all: Light anaesthesia shows responses.'),
('NAP 423 · General Anaesthesia I', 'Total intravenous anaesthesia (TIVA) most commonly uses', '["Nitrous oxide only", "Ether drip", "A propofol infusion, usually with an opioid such as remifentanil", "Halothane only"]'::jsonb, 2, '✔ A propofol infusion, usually with an opioid such as remifentanil: The aim is to keep a steady brain concentration to prevent awareness.

Why the other options are wrong:
✘ Halothane only: Halothane is a volatile agent.
✘ Nitrous oxide only: Nitrous oxide is a gas.
✘ Ether drip: Ether is no longer used.'),
('NAP 423 · General Anaesthesia I', 'At the end of inhalational anaesthesia, the volatile agent is stopped and the patient is given', '["More nitrous oxide", "A new dose of muscle relaxant", "100% oxygen until fully awake and protecting the airway", "Room air immediately with no monitoring"]'::jsonb, 2, '✔ 100% oxygen until fully awake and protecting the airway: This also prevents diffusion hypoxia after nitrous oxide.

Why the other options are wrong:
✘ More nitrous oxide: This would worsen diffusion hypoxia.
✘ Room air immediately with no monitoring: Oxygen and monitoring are needed.
✘ A new dose of muscle relaxant: This would prolong paralysis.'),
('NAP 423 · General Anaesthesia I', 'Why is neostigmine given together with glycopyrrolate or atropine for reversal?', '["To increase gastric acid", "To make the reversal last shorter", "To cause paralysis", "To block the muscarinic effects of neostigmine such as bradycardia and excess secretions"]'::jsonb, 3, '✔ To block the muscarinic effects of neostigmine such as bradycardia and excess secretions: Neostigmine increases acetylcholine everywhere, not only at the neuromuscular junction.

Why the other options are wrong:
✘ To make the reversal last shorter: This is not the reason.
✘ To cause paralysis: They are used to reverse paralysis.
✘ To increase gastric acid: This is not the reason.'),
('NAP 421 · Applied Pharmacology II', 'A low blood:gas partition coefficient means an inhalational agent', '["Is very potent", "Is explosive", "Has a slow induction and slow recovery", "Has a fast induction and fast recovery"]'::jsonb, 3, '✔ Has a fast induction and fast recovery: Little drug dissolves in blood, so the partial pressure in the brain rises quickly. Desflurane, nitrous oxide and sevoflurane have low coefficients.

Why the other options are wrong:
✘ Has a slow induction and slow recovery: This is true of agents with a high coefficient such as halothane.
✘ Is very potent: Potency relates to the oil:gas coefficient.
✘ Is explosive: Explosiveness is a separate property.'),
('NAP 421 · Applied Pharmacology II', 'The oil:gas partition coefficient of an inhalational agent indicates its', '["Speed of induction only", "Colour", "Boiling point only", "Lipid solubility and potency"]'::jsonb, 3, '✔ Lipid solubility and potency: A higher oil:gas coefficient means a more potent agent with a lower MAC.

Why the other options are wrong:
✘ Speed of induction only: Speed relates mainly to the blood:gas coefficient.
✘ Colour: It has no relation to colour.
✘ Boiling point only: It is about lipid solubility.'),
('NAP 421 · Applied Pharmacology II', 'Most inhalational anaesthetics are eliminated', '["Unchanged through the lungs", "Through the skin", "Mainly by the kidneys after liver metabolism", "In the bile"]'::jsonb, 0, '✔ Unchanged through the lungs: The route of uptake is also the route of elimination. Halothane is the most metabolised, about 20%.

Why the other options are wrong:
✘ Mainly by the kidneys after liver metabolism: Only small amounts are metabolised.
✘ Through the skin: Very little leaves through the skin.
✘ In the bile: This is not the main route.'),
('NAP 421 · Applied Pharmacology II', 'Nitrous oxide is best described as', '["A good analgesic but a weak anaesthetic, used as a carrier gas with other agents", "A potent anaesthetic used alone for major surgery", "A pungent irritant gas", "A good muscle relaxant"]'::jsonb, 0, '✔ A good analgesic but a weak anaesthetic, used as a carrier gas with other agents: It cannot produce full anaesthesia on its own without causing hypoxia.

Why the other options are wrong:
✘ A potent anaesthetic used alone for major surgery: It is not potent enough.
✘ A good muscle relaxant: It has no relaxant effect.
✘ A pungent irritant gas: It is sweet-smelling and non-irritant.'),
('NAP 421 · Applied Pharmacology II', 'Why should nitrous oxide be avoided in a patient with a pneumothorax?', '["It diffuses into air-filled spaces faster than nitrogen leaves, expanding the pneumothorax", "It is explosive", "It causes malignant hyperthermia", "It causes bronchospasm"]'::jsonb, 0, '✔ It diffuses into air-filled spaces faster than nitrogen leaves, expanding the pneumothorax: It also expands bowel gas, middle-ear gas and air emboli.

Why the other options are wrong:
✘ It causes bronchospasm: It is non-irritant.
✘ It causes malignant hyperthermia: It is not a trigger.
✘ It is explosive: It supports combustion but is not itself explosive.'),
('NAP 421 · Applied Pharmacology II', 'Diffusion hypoxia at the end of a nitrous oxide anaesthetic is prevented by', '["Giving a muscle relaxant", "Giving more nitrous oxide", "Giving 100% oxygen for several minutes after stopping nitrous oxide", "Stopping all oxygen"]'::jsonb, 2, '✔ Giving 100% oxygen for several minutes after stopping nitrous oxide: Nitrous oxide floods out into the alveoli and dilutes the oxygen.

Why the other options are wrong:
✘ Giving more nitrous oxide: This would worsen hypoxia.
✘ Stopping all oxygen: This would be dangerous.
✘ Giving a muscle relaxant: This does not prevent diffusion hypoxia.'),
('NAP 421 · Applied Pharmacology II', 'Halothane is supplied in an amber bottle because it is', '["Coloured amber itself", "Radioactive", "Decomposed by light", "Explosive in white bottles"]'::jsonb, 2, '✔ Decomposed by light: The amber glass protects it. A preservative (thymol) is also added.

Why the other options are wrong:
✘ Explosive in white bottles: It is non-inflammable.
✘ Radioactive: It is not radioactive.
✘ Coloured amber itself: The liquid is clear.'),
('NAP 421 · Applied Pharmacology II', 'An important cardiac effect of halothane is that it', '["Has no effect on the heart", "Prevents all arrhythmias", "Increases heart rate strongly", "Sensitises the heart to adrenaline, causing arrhythmias, and depresses the myocardium"]'::jsonb, 3, '✔ Sensitises the heart to adrenaline, causing arrhythmias, and depresses the myocardium: Adrenaline-containing infiltration should be limited during halothane anaesthesia.

Why the other options are wrong:
✘ Increases heart rate strongly: It tends to cause bradycardia.
✘ Has no effect on the heart: It depresses the myocardium.
✘ Prevents all arrhythmias: It can cause arrhythmias.'),
('NAP 421 · Applied Pharmacology II', 'Halothane hepatitis occurs in about', '["1 in 10 exposures", "Every patient given halothane", "1 in 10,000 exposures, more often after repeated exposure", "Never"]'::jsonb, 2, '✔ 1 in 10,000 exposures, more often after repeated exposure: This is one reason halothane has largely been replaced by sevoflurane and isoflurane.

Why the other options are wrong:
✘ Every patient given halothane: It is rare.
✘ 1 in 10 exposures: This is far too common.
✘ Never: It is a recognised complication.'),
('NAP 421 · Applied Pharmacology II', 'Which volatile agent is the agent of choice for gas induction because it is non-irritant with rapid onset?', '["Sevoflurane", "Isoflurane", "Ether", "Desflurane"]'::jsonb, 0, '✔ Sevoflurane: It has a low blood:gas coefficient and a pleasant smell.

Why the other options are wrong:
✘ Isoflurane: Isoflurane is pungent and causes coughing at induction.
✘ Desflurane: Desflurane is very pungent and irritant to the airway.
✘ Ether: Ether is irritant and explosive.'),
('NAP 421 · Applied Pharmacology II', 'Isoflurane is not usually used for induction because it is', '["Explosive", "Too fast-acting", "Pungent and irritates the airway, causing coughing and breath-holding", "A gas at room temperature"]'::jsonb, 2, '✔ Pungent and irritates the airway, causing coughing and breath-holding: It is used for maintenance, offers good cardiovascular stability and is suitable for neurosurgery.

Why the other options are wrong:
✘ Explosive: It is non-inflammable.
✘ Too fast-acting: This is not the reason.
✘ A gas at room temperature: It is a volatile liquid.'),
('NAP 421 · Applied Pharmacology II', 'Enflurane is rarely used now because it can cause', '["Halothane hepatitis", "Seizure-like (epileptiform) EEG activity and fluoride-related renal toxicity", "Excellent recovery", "Explosions"]'::jsonb, 1, '✔ Seizure-like (epileptiform) EEG activity and fluoride-related renal toxicity: Isoflurane, its isomer, does not cause seizures.

Why the other options are wrong:
✘ Explosions: It is non-inflammable.
✘ Excellent recovery: That would be an advantage.
✘ Halothane hepatitis: That is halothane.'),
('NAP 421 · Applied Pharmacology II', 'The action of a single dose of thiopentone ends mainly by', '["Redistribution from the brain to muscle and then fat", "Exhalation through the lungs", "Rapid excretion by the kidneys", "Breakdown by plasma cholinesterase"]'::jsonb, 0, '✔ Redistribution from the brain to muscle and then fat: Hepatic metabolism is slow, so repeated doses accumulate and recovery is delayed.

Why the other options are wrong:
✘ Rapid excretion by the kidneys: This is not the main mechanism.
✘ Breakdown by plasma cholinesterase: This is how suxamethonium and ester local anaesthetics are broken down.
✘ Exhalation through the lungs: Thiopentone is not exhaled.'),
('NAP 421 · Applied Pharmacology II', 'Accidental intra-arterial injection of thiopentone can cause', '["No effect at all", "Immediate cure of pain", "Improved blood flow", "Severe pain, arterial spasm and gangrene of the limb"]'::jsonb, 3, '✔ Severe pain, arterial spasm and gangrene of the limb: The 2.5% solution is very alkaline. Extravasation also causes tissue necrosis.

Why the other options are wrong:
✘ Improved blood flow: It damages the artery.
✘ No effect at all: It is very harmful.
✘ Immediate cure of pain: It causes severe pain.'),
('NAP 421 · Applied Pharmacology II', 'Propofol is supplied as', '["A gas in a cylinder", "A clear 2.5% alkaline solution", "A 1% white oil-in-water emulsion", "A volatile liquid in an amber bottle"]'::jsonb, 2, '✔ A 1% white oil-in-water emulsion: It contains soya oil and egg lecithin. Strict asepsis is needed because the lipid supports bacterial growth.

Why the other options are wrong:
✘ A clear 2.5% alkaline solution: This describes thiopentone.
✘ A gas in a cylinder: Propofol is an IV drug.
✘ A volatile liquid in an amber bottle: This describes halothane.'),
('NAP 421 · Applied Pharmacology II', 'A common side effect of propofol injection is', '["Emergence hallucinations", "Severe hypertension", "High rates of nausea and vomiting", "Pain on injection, hypotension and apnoea"]'::jsonb, 3, '✔ Pain on injection, hypotension and apnoea: Lidocaine is often mixed in or given first to reduce injection pain.

Why the other options are wrong:
✘ Severe hypertension: Propofol lowers blood pressure.
✘ Emergence hallucinations: These are typical of ketamine.
✘ High rates of nausea and vomiting: Propofol has antiemetic properties.'),
('NAP 421 · Applied Pharmacology II', 'Ketamine produces', '["Dissociative anaesthesia with analgesia, amnesia and eyes often open, while maintaining blood pressure and airway reflexes", "Bronchospasm", "Deep muscle relaxation", "Severe hypotension"]'::jsonb, 0, '✔ Dissociative anaesthesia with analgesia, amnesia and eyes often open, while maintaining blood pressure and airway reflexes: It acts mainly by blocking NMDA receptors.

Why the other options are wrong:
✘ Deep muscle relaxation: Ketamine causes poor relaxation and may increase tone.
✘ Severe hypotension: It usually raises blood pressure.
✘ Bronchospasm: It is a bronchodilator.'),
('NAP 421 · Applied Pharmacology II', 'Ketamine is useful in a shocked, hypovolaemic patient because it', '["Causes vasodilatation", "Stimulates the sympathetic system, raising heart rate, blood pressure and cardiac output", "Lowers blood pressure safely", "Stops the heart"]'::jsonb, 1, '✔ Stimulates the sympathetic system, raising heart rate, blood pressure and cardiac output: Most other induction agents cause hypotension.

Why the other options are wrong:
✘ Lowers blood pressure safely: It raises blood pressure.
✘ Causes vasodilatation: It tends to maintain vascular tone.
✘ Stops the heart: It does not.'),
('NAP 421 · Applied Pharmacology II', 'Emergence phenomena after ketamine (hallucinations, vivid dreams, delirium) are reduced by', '["Waking the patient loudly", "Giving a benzodiazepine such as midazolam and allowing a quiet recovery", "Giving atropine alone", "Giving more ketamine at the end"]'::jsonb, 1, '✔ Giving a benzodiazepine such as midazolam and allowing a quiet recovery: They are commoner in adults than children.

Why the other options are wrong:
✘ Giving more ketamine at the end: This worsens them.
✘ Waking the patient loudly: A calm environment is better.
✘ Giving atropine alone: Atropine reduces secretions, not hallucinations.'),
('NAP 421 · Applied Pharmacology II', 'Why is atropine or glycopyrrolate often given with ketamine?', '["Ketamine increases salivary and airway secretions", "To stop hallucinations", "To lower the blood pressure", "To reverse the anaesthetic"]'::jsonb, 0, '✔ Ketamine increases salivary and airway secretions: The anticholinergic dries secretions.

Why the other options are wrong:
✘ To stop hallucinations: Benzodiazepines are used for this.
✘ To reverse the anaesthetic: Ketamine has no specific reversal agent.
✘ To lower the blood pressure: Anticholinergics do not lower blood pressure.'),
('NAP 421 · Applied Pharmacology II', 'Ketamine should be used with caution in patients with', '["Asthma", "Burns", "Raised intracranial or intraocular pressure, severe hypertension or psychiatric illness", "Hypovolaemic shock"]'::jsonb, 2, '✔ Raised intracranial or intraocular pressure, severe hypertension or psychiatric illness: It can increase ICP, IOP and BP and cause psychological effects.

Why the other options are wrong:
✘ Asthma: It is a bronchodilator and can help asthmatics.
✘ Hypovolaemic shock: It is often chosen in shock.
✘ Burns: It is commonly used for burn dressings.'),
('NAP 421 · Applied Pharmacology II', 'Fentanyl at high doses can cause', '["Severe hypertension and tachycardia", "Malignant hyperthermia", "Diarrhoea", "Chest-wall rigidity that makes ventilation difficult"]'::jsonb, 3, '✔ Chest-wall rigidity that makes ventilation difficult: A muscle relaxant and controlled ventilation overcome this.

Why the other options are wrong:
✘ Severe hypertension and tachycardia: Fentanyl tends to cause bradycardia.
✘ Malignant hyperthermia: Opioids are not triggers.
✘ Diarrhoea: Opioids cause constipation.'),
('NAP 421 · Applied Pharmacology II', 'Benzodiazepine sedation is reversed by', '["Flumazenil", "Naloxone", "Dantrolene", "Neostigmine"]'::jsonb, 0, '✔ Flumazenil: It is a competitive antagonist at the benzodiazepine site. Its effect may wear off before the benzodiazepine.

Why the other options are wrong:
✘ Naloxone: Naloxone reverses opioids.
✘ Neostigmine: Neostigmine reverses non-depolarising relaxants.
✘ Dantrolene: Dantrolene treats malignant hyperthermia.'),
('NAP 432 · General Anaesthesia II', 'Spinal anaesthesia involves injecting local anaesthetic into the', '["Subarachnoid space, where it mixes with CSF", "Spinal cord itself", "Epidural space", "Subcutaneous tissue only"]'::jsonb, 0, '✔ Subarachnoid space, where it mixes with CSF: It is also called intrathecal or subarachnoid block.

Why the other options are wrong:
✘ Epidural space: This is epidural anaesthesia.
✘ Subcutaneous tissue only: This is infiltration.
✘ Spinal cord itself: The needle must avoid the cord.'),
('NAP 432 · General Anaesthesia II', 'The first planned spinal anaesthetic for surgery was performed in 1898 by', '["J. Leonard Corning", "August Bier", "Joseph Lister", "William Morton"]'::jsonb, 1, '✔ August Bier: He also suffered from the first recorded post-dural puncture headache.

Why the other options are wrong:
✘ J. Leonard Corning: Corning''s 1885 injection was probably accidental and epidural.
✘ William Morton: Morton demonstrated ether.
✘ Joseph Lister: Lister introduced antisepsis.'),
('NAP 432 · General Anaesthesia II', 'In adults the spinal cord usually ends at about', '["L1–L2, so spinal injections are made at L3–L4 or L4–L5", "C7", "T4", "S2"]'::jsonb, 0, '✔ L1–L2, so spinal injections are made at L3–L4 or L4–L5: In newborns it ends lower, about L3.

Why the other options are wrong:
✘ T4: The cord extends well below this.
✘ S2: The dural sac ends at S2, not the cord.
✘ C7: The cord continues to the lumbar region.'),
('NAP 432 · General Anaesthesia II', 'Tuffier''s line, joining the highest points of the iliac crests, crosses the spine at about', '["L4 or the L4–L5 interspace", "T12", "C5", "S3"]'::jsonb, 0, '✔ L4 or the L4–L5 interspace: It is the main landmark for choosing a lumbar space.

Why the other options are wrong:
✘ T12: This is too high.
✘ S3: This is too low.
✘ C5: This is in the neck.'),
('NAP 432 · General Anaesthesia II', 'In adults the dural sac (subarachnoid space) ends at about', '["T10", "S2", "The coccyx", "L1"]'::jsonb, 1, '✔ S2: In infants it ends lower, about S3–S4. The pia continues as the filum terminale to the coccyx.

Why the other options are wrong:
✘ L1: The cord ends here, not the sac.
✘ T10: This is far too high.
✘ The coccyx: The filum terminale reaches the coccyx, not the dural sac.'),
('NAP 432 · General Anaesthesia II', 'Which is the correct order of structures crossed by a midline spinal needle?', '["Skin, dura, ligamentum flavum, epidural space", "Skin, spinal cord, dura, CSF", "Skin, subcutaneous tissue, supraspinous ligament, interspinous ligament, ligamentum flavum, epidural space, dura and arachnoid, subarachnoid space", "Skin, pia mater, arachnoid, dura"]'::jsonb, 2, '✔ Skin, subcutaneous tissue, supraspinous ligament, interspinous ligament, ligamentum flavum, epidural space, dura and arachnoid, subarachnoid space: The ligamentum flavum gives a "give" and the dura a "pop".

Why the other options are wrong:
✘ Skin, dura, ligamentum flavum, epidural space: This order is wrong.
✘ Skin, spinal cord, dura, CSF: The needle must not enter the cord.
✘ Skin, pia mater, arachnoid, dura: This is the wrong order, inside to outside.'),
('NAP 432 · General Anaesthesia II', 'The yellow elastic ligament passed just before the epidural space is the', '["Posterior longitudinal ligament", "Ligamentum flavum", "Supraspinous ligament", "Interspinous ligament"]'::jsonb, 1, '✔ Ligamentum flavum: Loss of resistance after passing through it identifies the epidural space.

Why the other options are wrong:
✘ Supraspinous ligament: This joins the tips of the spinous processes.
✘ Interspinous ligament: This lies between the spinous processes.
✘ Posterior longitudinal ligament: This lies in front of the spinal canal, on the vertebral bodies.'),
('NAP 432 · General Anaesthesia II', 'Hyperbaric bupivacaine for spinal anaesthesia is made heavier than CSF by adding', '["Adrenaline", "Sodium bicarbonate", "Glucose (dextrose), about 8%", "Distilled water"]'::jsonb, 2, '✔ Glucose (dextrose), about 8%: Heavy solutions sink with gravity, so the patient''s position controls the spread of the block.

Why the other options are wrong:
✘ Adrenaline: Adrenaline is a vasoconstrictor, not used to change baricity.
✘ Distilled water: Distilled water makes a solution hypobaric.
✘ Sodium bicarbonate: This speeds onset in some blocks but does not make the solution hyperbaric.'),
('NAP 432 · General Anaesthesia II', 'After a spinal injection, the order in which nerve fibres are blocked is', '["Only motor fibres are blocked", "Motor first, then sensory", "Autonomic (sympathetic) first, then sensory, then motor", "Sensory last"]'::jsonb, 2, '✔ Autonomic (sympathetic) first, then sensory, then motor: Recovery is in reverse. Sympathetic block causes vasodilatation and hypotension.

Why the other options are wrong:
✘ Motor first, then sensory: Small autonomic fibres are blocked first.
✘ Only motor fibres are blocked: All three types are blocked.
✘ Sensory last: Sensory block comes before motor.'),
('NAP 432 · General Anaesthesia II', 'Hypotension after spinal anaesthesia is mainly caused by', '["Allergy to the needle", "Blood loss from the puncture site", "Sympathetic block causing vasodilatation and reduced venous return", "Increased heart rate"]'::jsonb, 2, '✔ Sympathetic block causing vasodilatation and reduced venous return: It is treated with fluids, vasopressors such as ephedrine or phenylephrine, and left uterine tilt in pregnancy.

Why the other options are wrong:
✘ Blood loss from the puncture site: Bleeding at the site is minimal.
✘ Allergy to the needle: This is not the cause.
✘ Increased heart rate: Heart rate often falls with a high block.'),
('NAP 432 · General Anaesthesia II', 'Bradycardia after a high spinal block occurs because', '["Of overheating", "The heart muscle is directly poisoned", "Of a full bladder", "Cardiac accelerator fibres (T1–T4) are blocked, leaving vagal tone unopposed"]'::jsonb, 3, '✔ Cardiac accelerator fibres (T1–T4) are blocked, leaving vagal tone unopposed: Atropine or ephedrine treats it.

Why the other options are wrong:
✘ The heart muscle is directly poisoned: This is not the mechanism.
✘ Of a full bladder: This is not the main cause.
✘ Of overheating: This is not the cause.'),
('NAP 432 · General Anaesthesia II', 'Which is an absolute contraindication to spinal anaesthesia?', '["Diabetes mellitus", "Patient refusal, raised intracranial pressure, severe hypovolaemia, coagulopathy or infection at the injection site", "Inguinal hernia", "Caesarean section"]'::jsonb, 1, '✔ Patient refusal, raised intracranial pressure, severe hypovolaemia, coagulopathy or infection at the injection site: Severe anaemia and uncontrolled hypertension are relative contraindications.

Why the other options are wrong:
✘ Inguinal hernia: This is an indication.
✘ Caesarean section: Spinal is the commonest technique for caesarean section.
✘ Diabetes mellitus: Diabetes is not a contraindication.'),
('NAP 432 · General Anaesthesia II', 'Pencil-point spinal needles such as Whitacre and Sprotte are preferred because they', '["Inject faster", "Always cut the dura cleanly", "Separate rather than cut the dural fibres, reducing post-dural puncture headache", "Are easier to bend"]'::jsonb, 2, '✔ Separate rather than cut the dural fibres, reducing post-dural puncture headache: Quincke and Babcock needles are cutting needles.

Why the other options are wrong:
✘ Always cut the dura cleanly: Cutting needles cause more headache.
✘ Are easier to bend: This is not the advantage.
✘ Inject faster: This is not the reason.'),
('NAP 432 · General Anaesthesia II', 'A post-dural puncture headache is typically', '["Present before the spinal is done", "Worse when sitting or standing and better when lying flat", "Always accompanied by fever", "Worse when lying flat"]'::jsonb, 1, '✔ Worse when sitting or standing and better when lying flat: CSF leaks through the dural hole. Treatment is fluids, analgesia, caffeine and an epidural blood patch if severe.

Why the other options are wrong:
✘ Worse when lying flat: It improves lying flat.
✘ Always accompanied by fever: Fever suggests infection such as meningitis.
✘ Present before the spinal is done: It follows the dural puncture.'),
('NAP 432 · General Anaesthesia II', 'Signs of a high or total spinal block include', '["Improved breathing", "Hypertension and agitation only", "Increased leg strength", "Difficulty breathing, weak hands, hypotension, bradycardia and loss of consciousness"]'::jsonb, 3, '✔ Difficulty breathing, weak hands, hypotension, bradycardia and loss of consciousness: Support the airway, breathing and circulation immediately.

Why the other options are wrong:
✘ Hypertension and agitation only: Hypotension is typical.
✘ Increased leg strength: Legs are paralysed by the block.
✘ Improved breathing: Breathing becomes difficult.'),
('NAP 432 · General Anaesthesia II', 'For caesarean section under spinal anaesthesia, the block should reach', '["C3", "L1", "T4 (nipple level)", "S1"]'::jsonb, 2, '✔ T4 (nipple level): A lower block leaves the patient feeling discomfort from peritoneal handling.

Why the other options are wrong:
✘ L1: This is too low.
✘ S1: This is far too low.
✘ C3: This would paralyse the diaphragm.'),
('NAP 432 · General Anaesthesia II', 'Which is an advantage of spinal anaesthesia over general anaesthesia?', '["It works for brain surgery", "It is suitable for patients who refuse to stay still", "The patient keeps their own airway, with less risk of aspiration and no intubation problems", "It never causes hypotension"]'::jsonb, 2, '✔ The patient keeps their own airway, with less risk of aspiration and no intubation problems: It also provides post-operative pain relief and reduces blood loss and DVT.

Why the other options are wrong:
✘ It is suitable for patients who refuse to stay still: Cooperation is needed.
✘ It works for brain surgery: It blocks only the lower body.
✘ It never causes hypotension: Hypotension is common.'),
('NAP 432 · General Anaesthesia II', 'When performing a spinal, why must the antiseptic be allowed to dry before needle insertion?', '["Antiseptic (especially chlorhexidine) carried into the CSF can be neurotoxic", "Wet antiseptic is flammable in the CSF", "It makes the needle sharper", "It changes the baricity of the drug"]'::jsonb, 0, '✔ Antiseptic (especially chlorhexidine) carried into the CSF can be neurotoxic: The skin is also disinfected more effectively once dry.

Why the other options are wrong:
✘ Wet antiseptic is flammable in the CSF: This is not the reason.
✘ It makes the needle sharper: This is not the reason.
✘ It changes the baricity of the drug: This is not the reason.'),
('NAP 431 · Applied Pharmacology III', 'Local anaesthetics work by', '["Stimulating opioid receptors", "Blocking acetylcholine receptors at the neuromuscular junction", "Blocking voltage-gated sodium channels in the nerve membrane, preventing depolarisation and impulse conduction", "Destroying the nerve permanently"]'::jsonb, 2, '✔ Blocking voltage-gated sodium channels in the nerve membrane, preventing depolarisation and impulse conduction: They enter the nerve in the un-ionised form and act from inside the channel.

Why the other options are wrong:
✘ Blocking acetylcholine receptors at the neuromuscular junction: This is how non-depolarising relaxants work.
✘ Stimulating opioid receptors: This is how opioids work.
✘ Destroying the nerve permanently: Their effect is reversible.'),
('NAP 431 · Applied Pharmacology III', 'Local anaesthetics work poorly in infected, inflamed tissue because', '["Bacteria absorb all the drug", "Infection destroys the drug immediately", "Inflamed tissue has no nerves", "The acidic tissue keeps more of the drug in the ionised form, which cannot cross the nerve membrane"]'::jsonb, 3, '✔ The acidic tissue keeps more of the drug in the ionised form, which cannot cross the nerve membrane: This is why dental blocks often fail near an abscess.

Why the other options are wrong:
✘ Infection destroys the drug immediately: This is not the mechanism.
✘ Inflamed tissue has no nerves: Inflamed tissue is very sensitive.
✘ Bacteria absorb all the drug: This is not the mechanism.'),
('NAP 431 · Applied Pharmacology III', 'Which group of local anaesthetics is metabolised by plasma pseudocholinesterase?', '["Amides, such as lidocaine and bupivacaine", "None, they are excreted unchanged", "All local anaesthetics equally", "Esters, such as procaine, chloroprocaine, tetracaine and cocaine"]'::jsonb, 3, '✔ Esters, such as procaine, chloroprocaine, tetracaine and cocaine: Amides are metabolised in the liver.

Why the other options are wrong:
✘ Amides, such as lidocaine and bupivacaine: Amides are metabolised in the liver.
✘ All local anaesthetics equally: The two groups differ.
✘ None, they are excreted unchanged: Most are metabolised.'),
('NAP 431 · Applied Pharmacology III', 'Which local anaesthetic is an amide?', '["Tetracaine", "Procaine", "Cocaine", "Bupivacaine"]'::jsonb, 3, '✔ Bupivacaine: A useful trick is that amides have an extra "i" before "-caine" (lidocaine, bupivacaine, prilocaine).

Why the other options are wrong:
✘ Procaine: This is an ester.
✘ Cocaine: This is an ester.
✘ Tetracaine: This is an ester.'),
('NAP 431 · Applied Pharmacology III', 'Allergy to local anaesthetics is commoner with esters because', '["Esters are more potent", "They are metabolised to para-aminobenzoic acid (PABA), which is allergenic", "Esters stay longer in the body", "Amides contain PABA"]'::jsonb, 1, '✔ They are metabolised to para-aminobenzoic acid (PABA), which is allergenic: Allergy to one ester usually rules out all esters. True amide allergy is very rare.

Why the other options are wrong:
✘ Esters are more potent: Potency is not the reason.
✘ Esters stay longer in the body: Esters are broken down quickly.
✘ Amides contain PABA: Amides do not produce PABA.'),
('NAP 431 · Applied Pharmacology III', 'The order in which nerve functions are lost with local anaesthetic is', '["Autonomic, pain, temperature, touch, deep pressure, then motor", "Touch first, then autonomic", "All functions at exactly the same time", "Motor first, then pain"]'::jsonb, 0, '✔ Autonomic, pain, temperature, touch, deep pressure, then motor: Small thin fibres are blocked first. Recovery is in reverse.

Why the other options are wrong:
✘ Motor first, then pain: Motor fibres are larger and blocked later.
✘ Touch first, then autonomic: Autonomic fibres are blocked first.
✘ All functions at exactly the same time: There is a definite order.'),
('NAP 431 · Applied Pharmacology III', 'Adrenaline is added to lidocaine for infiltration in order to', '["Cause vasoconstriction, slowing absorption so the block lasts longer, toxicity falls and bleeding is reduced", "Allow use in end-artery areas such as fingers", "Speed up absorption into the blood", "Make the solution taste better"]'::jsonb, 0, '✔ Cause vasoconstriction, slowing absorption so the block lasts longer, toxicity falls and bleeding is reduced: The usual strength is 1:200,000.

Why the other options are wrong:
✘ Make the solution taste better: This is not the reason.
✘ Speed up absorption into the blood: It slows absorption.
✘ Allow use in end-artery areas such as fingers: Adrenaline must be avoided in end-artery areas.'),
('NAP 431 · Applied Pharmacology III', 'Why must adrenaline-containing local anaesthetic never be used for a ring block of the finger or penis?', '["Adrenaline makes these areas too warm", "It does not work on fingers", "These areas are supplied by end arteries, so vasoconstriction can cause ischaemia and gangrene", "It is too expensive for small areas"]'::jsonb, 2, '✔ These areas are supplied by end arteries, so vasoconstriction can cause ischaemia and gangrene: Plain local anaesthetic is used for digital and penile blocks.

Why the other options are wrong:
✘ Adrenaline makes these areas too warm: This is not the reason.
✘ It is too expensive for small areas: Cost is not the reason.
✘ It does not work on fingers: The danger is ischaemia.'),
('NAP 431 · Applied Pharmacology III', 'The maximum dose of plain lidocaine is about 3 mg/kg. For a 50 kg adult this is', '["150 mg (15 ml of 1%)", "1,500 mg", "30 mg", "350 mg"]'::jsonb, 0, '✔ 150 mg (15 ml of 1%): 1% lidocaine contains 10 mg/ml, so 150 mg is 15 ml. With adrenaline the limit rises to about 7 mg/kg.

Why the other options are wrong:
✘ 350 mg: This uses the 7 mg/kg limit for lidocaine with adrenaline.
✘ 30 mg: This is much less than the maximum.
✘ 1,500 mg: This is ten times the maximum.'),
('NAP 431 · Applied Pharmacology III', 'Which local anaesthetic is the most cardiotoxic and must never be used for Bier''s block?', '["Bupivacaine", "Benzocaine", "Prilocaine", "Lidocaine"]'::jsonb, 0, '✔ Bupivacaine: If the tourniquet fails, a large dose reaches the heart. Lidocaine or prilocaine is used for IV regional anaesthesia.

Why the other options are wrong:
✘ Lidocaine: Lidocaine is used for Bier''s block.
✘ Prilocaine: Prilocaine is a preferred agent for Bier''s block.
✘ Benzocaine: Benzocaine is topical only.'),
('NAP 431 · Applied Pharmacology III', 'Bupivacaine is popular for labour epidurals because at low concentrations it', '["Works only on the skin surface", "Produces sensory block with little motor block, so the mother can still move and push", "Has no cardiotoxicity", "Causes complete motor paralysis of the legs"]'::jsonb, 1, '✔ Produces sensory block with little motor block, so the mother can still move and push: It also has a long duration of action.

Why the other options are wrong:
✘ Causes complete motor paralysis of the legs: Low concentrations spare motor function.
✘ Has no cardiotoxicity: It is the most cardiotoxic local anaesthetic.
✘ Works only on the skin surface: It has no topical effect.'),
('NAP 431 · Applied Pharmacology III', 'EMLA cream is a eutectic mixture of', '["Bupivacaine and morphine", "Benzocaine and chlorhexidine", "Lidocaine 2.5% and prilocaine 2.5%, which can numb intact skin before cannulation", "Cocaine and adrenaline"]'::jsonb, 2, '✔ Lidocaine 2.5% and prilocaine 2.5%, which can numb intact skin before cannulation: It is applied under a dressing about 45–60 minutes before the procedure.

Why the other options are wrong:
✘ Cocaine and adrenaline: This combination is not EMLA.
✘ Bupivacaine and morphine: This is not EMLA.
✘ Benzocaine and chlorhexidine: This is not EMLA.'),
('NAP 431 · Applied Pharmacology III', 'Why should adrenaline never be added to cocaine for topical anaesthesia?', '["Adrenaline neutralises cocaine", "The mixture becomes explosive", "Cocaine is not absorbed from the nose", "Cocaine is already a vasoconstrictor and the combination increases the risk of arrhythmias and hypertension"]'::jsonb, 3, '✔ Cocaine is already a vasoconstrictor and the combination increases the risk of arrhythmias and hypertension: Cocaine blocks noradrenaline reuptake.

Why the other options are wrong:
✘ Adrenaline neutralises cocaine: This is not the reason.
✘ Cocaine is not absorbed from the nose: It is well absorbed.
✘ The mixture becomes explosive: This is not the reason.'),
('NAP 431 · Applied Pharmacology III', 'Benzocaine and prilocaine in high doses can cause', '["Hypoglycaemia", "Methaemoglobinaemia, causing cyanosis with a low oxygen saturation", "Hyperkalaemia", "Malignant hyperthermia"]'::jsonb, 1, '✔ Methaemoglobinaemia, causing cyanosis with a low oxygen saturation: It is treated with methylene blue.

Why the other options are wrong:
✘ Malignant hyperthermia: Local anaesthetics are not triggers.
✘ Hypoglycaemia: This is not a typical effect.
✘ Hyperkalaemia: This is linked with suxamethonium.'),
('NAP 431 · Applied Pharmacology III', 'Early signs of local anaesthetic systemic toxicity include', '["Excessive salivation and diarrhoea", "Pinpoint pupils and slow breathing", "Numbness around the mouth, metallic taste, tinnitus, light-headedness and muscle twitching", "Fever and rash only"]'::jsonb, 2, '✔ Numbness around the mouth, metallic taste, tinnitus, light-headedness and muscle twitching: These may progress to seizures, arrhythmias and cardiac arrest.

Why the other options are wrong:
✘ Pinpoint pupils and slow breathing: These suggest opioid toxicity.
✘ Fever and rash only: These suggest infection or allergy.
✘ Excessive salivation and diarrhoea: These suggest cholinergic excess.'),
('NAP 431 · Applied Pharmacology III', 'The specific treatment for severe local anaesthetic toxicity with cardiovascular collapse is', '["20% lipid emulsion, 1.5 ml/kg IV bolus followed by an infusion, alongside CPR", "Naloxone", "Flumazenil", "More local anaesthetic"]'::jsonb, 0, '✔ 20% lipid emulsion, 1.5 ml/kg IV bolus followed by an infusion, alongside CPR: Lipid draws the drug out of the heart tissue.

Why the other options are wrong:
✘ Naloxone: Naloxone reverses opioids.
✘ More local anaesthetic: This would worsen toxicity.
✘ Flumazenil: Flumazenil reverses benzodiazepines.'),
('NAP 431 · Applied Pharmacology III', 'Before injecting local anaesthetic, the nurse anaesthetist aspirates in order to', '["Check that the needle tip is not in a blood vessel", "Test for allergy", "Remove air from the tissue", "Measure the depth of the needle"]'::jsonb, 0, '✔ Check that the needle tip is not in a blood vessel: Accidental intravascular injection is a common cause of toxicity.

Why the other options are wrong:
✘ Remove air from the tissue: This is not the purpose.
✘ Test for allergy: Aspiration does not test for allergy.
✘ Measure the depth of the needle: Aspiration does not measure depth.'),
('NAP 413 · Applied Pharmacology I', 'The main neurotransmitter released at sympathetic nerve endings on target organs is', '["Noradrenaline (norepinephrine)", "Acetylcholine", "Serotonin", "Dopamine only"]'::jsonb, 0, '✔ Noradrenaline (norepinephrine): Parasympathetic nerves release acetylcholine.

Why the other options are wrong:
✘ Acetylcholine: This is the parasympathetic transmitter at the organ.
✘ Dopamine only: Dopamine acts at specific receptors but is not the main sympathetic transmitter.
✘ Serotonin: This is not the main sympathetic transmitter.'),
('NAP 413 · Applied Pharmacology I', 'Stimulation of β1 receptors causes', '["Bronchodilation", "Increased heart rate and force of contraction", "Pupil constriction", "Vasoconstriction"]'::jsonb, 1, '✔ Increased heart rate and force of contraction: β2 stimulation relaxes bronchial and uterine smooth muscle.

Why the other options are wrong:
✘ Bronchodilation: This is β2.
✘ Vasoconstriction: This is α1.
✘ Pupil constriction: This is parasympathetic (muscarinic).'),
('NAP 413 · Applied Pharmacology I', 'Salbutamol relieves asthma by stimulating', '["β2 receptors, relaxing bronchial smooth muscle", "Muscarinic receptors", "Nicotinic receptors", "α1 receptors"]'::jsonb, 0, '✔ β2 receptors, relaxing bronchial smooth muscle: Side effects include tremor, tachycardia and low potassium.

Why the other options are wrong:
✘ α1 receptors: α1 causes vasoconstriction.
✘ Muscarinic receptors: Muscarinic stimulation causes bronchoconstriction.
✘ Nicotinic receptors: These are in skeletal muscle and ganglia.'),
('NAP 413 · Applied Pharmacology I', 'Ephedrine is described as a mixed-acting sympathomimetic because it', '["Has no effect on blood pressure", "Blocks both α and β receptors", "Acts only on the parasympathetic system", "Stimulates adrenergic receptors directly and also releases noradrenaline from nerve endings"]'::jsonb, 3, '✔ Stimulates adrenergic receptors directly and also releases noradrenaline from nerve endings: It is commonly used to treat hypotension after spinal anaesthesia.

Why the other options are wrong:
✘ Blocks both α and β receptors: This describes a blocker.
✘ Acts only on the parasympathetic system: It is a sympathomimetic.
✘ Has no effect on blood pressure: It raises blood pressure.'),
('NAP 413 · Applied Pharmacology I', 'Non-selective β-blockers such as propranolol should be avoided in', '["Hypertension", "Migraine prevention", "Angina", "Asthma, because blocking β2 receptors can cause bronchospasm"]'::jsonb, 3, '✔ Asthma, because blocking β2 receptors can cause bronchospasm: Cardioselective β1 blockers such as atenolol or metoprolol are safer, though still used with caution.

Why the other options are wrong:
✘ Hypertension: β-blockers are used in hypertension.
✘ Angina: β-blockers treat angina.
✘ Migraine prevention: Propranolol can be used for migraine.'),
('NAP 413 · Applied Pharmacology I', 'A diabetic patient on insulin is started on propranolol. The nurse should warn that', '["Propranolol cures diabetes", "There is no interaction", "The warning signs of hypoglycaemia, such as tremor and palpitations, may be masked", "Blood sugar will always rise dangerously"]'::jsonb, 2, '✔ The warning signs of hypoglycaemia, such as tremor and palpitations, may be masked: β-blockade also slows recovery from low blood sugar.

Why the other options are wrong:
✘ Propranolol cures diabetes: It does not.
✘ Blood sugar will always rise dangerously: The concern is masked hypoglycaemia.
✘ There is no interaction: There is an important interaction.'),
('NAP 413 · Applied Pharmacology I', 'Prazosin is an α1-blocker whose typical first-dose effect is', '["Hypertensive crisis", "Bradycardia with bronchospasm", "Postural hypotension and fainting", "Dry mouth and urinary retention"]'::jsonb, 2, '✔ Postural hypotension and fainting: The first dose is often given at bedtime.

Why the other options are wrong:
✘ Bradycardia with bronchospasm: This is typical of non-selective β-blockers.
✘ Dry mouth and urinary retention: These are anticholinergic effects.
✘ Hypertensive crisis: Prazosin lowers BP.'),
('NAP 413 · Applied Pharmacology I', 'Muscarinic receptors are found mainly in', '["Red blood cells only", "Smooth muscle, the heart and glands", "Bone", "Skeletal muscle end-plates only"]'::jsonb, 1, '✔ Smooth muscle, the heart and glands: Nicotinic receptors are found at the skeletal neuromuscular junction and autonomic ganglia.

Why the other options are wrong:
✘ Skeletal muscle end-plates only: These are nicotinic receptors.
✘ Bone: Bone does not contain these receptors.
✘ Red blood cells only: This is not correct.'),
('NAP 413 · Applied Pharmacology I', 'Atropine is used before or during anaesthesia to', '["Lower blood pressure", "Reverse opioids", "Treat bradycardia and reduce secretions", "Cause sleep"]'::jsonb, 2, '✔ Treat bradycardia and reduce secretions: It blocks muscarinic receptors, removing vagal slowing of the heart.

Why the other options are wrong:
✘ Cause sleep: It is not a hypnotic.
✘ Reverse opioids: Naloxone reverses opioids.
✘ Lower blood pressure: It may raise heart rate.'),
('NAP 413 · Applied Pharmacology I', 'Which group of effects is typical of anticholinergic drugs?', '["Bradycardia and bronchospasm", "Dry mouth, tachycardia, dilated pupils with blurred vision, urinary retention and constipation", "Salivation, diarrhoea and pinpoint pupils", "Low temperature with sweating"]'::jsonb, 1, '✔ Dry mouth, tachycardia, dilated pupils with blurred vision, urinary retention and constipation: In the elderly they may also cause confusion.

Why the other options are wrong:
✘ Salivation, diarrhoea and pinpoint pupils: These are cholinergic (muscarinic) effects.
✘ Bradycardia and bronchospasm: These are cholinergic effects.
✘ Low temperature with sweating: Anticholinergics reduce sweating and may raise temperature.'),
('NAP 413 · Applied Pharmacology I', 'Glycopyrrolate differs from atropine in that it', '["Slows the heart", "Does not cross the blood–brain barrier, so it causes less confusion and sedation", "Crosses the blood–brain barrier more easily", "Increases secretions"]'::jsonb, 1, '✔ Does not cross the blood–brain barrier, so it causes less confusion and sedation: It is often given with neostigmine to reverse muscle relaxants.

Why the other options are wrong:
✘ Crosses the blood–brain barrier more easily: It crosses poorly.
✘ Increases secretions: It reduces secretions.
✘ Slows the heart: It prevents bradycardia.'),
('NAP 413 · Applied Pharmacology I', 'Bethanechol is used for urinary retention but must never be given IM or IV because', '["It can cause circulatory collapse, severe hypotension and cardiac arrest", "It is inactive by injection", "It dissolves the needle", "It causes urinary retention by injection"]'::jsonb, 0, '✔ It can cause circulatory collapse, severe hypotension and cardiac arrest: It is given orally on an empty stomach.

Why the other options are wrong:
✘ It is inactive by injection: The danger is severe toxicity.
✘ It causes urinary retention by injection: This is not the reason.
✘ It dissolves the needle: This is not the reason.'),
('NAP 413 · Applied Pharmacology I', 'Hyoscine (scopolamine) patches behind the ear are used to prevent', '["Motion sickness", "Asthma attacks", "Hypertension", "Malignant hyperthermia"]'::jsonb, 0, '✔ Motion sickness: It is an anticholinergic with central effects. Side effects include dry mouth and blurred vision.

Why the other options are wrong:
✘ Hypertension: It is not an antihypertensive.
✘ Asthma attacks: It is not used for asthma.
✘ Malignant hyperthermia: Dantrolene treats this.'),
('NAP 421 · Applied Pharmacology II', 'Non-depolarising muscle relaxants work by', '["Acting on the brain to relax muscles", "Competing with acetylcholine for nicotinic receptors at the neuromuscular junction without activating them", "Depolarising the end-plate persistently", "Blocking sodium channels in nerves"]'::jsonb, 1, '✔ Competing with acetylcholine for nicotinic receptors at the neuromuscular junction without activating them: The result is flaccid paralysis without fasciculations.

Why the other options are wrong:
✘ Depolarising the end-plate persistently: This is how suxamethonium works.
✘ Acting on the brain to relax muscles: They act peripherally and do not affect consciousness.
✘ Blocking sodium channels in nerves: This is how local anaesthetics work.'),
('NAP 421 · Applied Pharmacology II', 'Which muscle relaxant is broken down by Hofmann elimination, independent of the liver and kidneys?', '["Suxamethonium", "Atracurium (and cisatracurium)", "Pancuronium", "Vecuronium"]'::jsonb, 1, '✔ Atracurium (and cisatracurium): This makes it useful in liver or renal failure.

Why the other options are wrong:
✘ Pancuronium: It depends on renal excretion.
✘ Vecuronium: It depends mainly on the liver.
✘ Suxamethonium: It is broken down by plasma cholinesterase.'),
('NAP 421 · Applied Pharmacology II', 'Muscle relaxants cause paralysis in a typical order. Which muscles are affected last and recover first?', '["The eye muscles", "The finger muscles", "The facial muscles", "The diaphragm and intercostal (respiratory) muscles"]'::jsonb, 3, '✔ The diaphragm and intercostal (respiratory) muscles: Small fast muscles of the eyes and fingers are affected first.

Why the other options are wrong:
✘ The eye muscles: These are affected first.
✘ The finger muscles: These are affected early.
✘ The facial muscles: These are affected before the trunk and diaphragm.'),
('NAP 421 · Applied Pharmacology II', 'Neostigmine reverses non-depolarising block by', '["Inhibiting acetylcholinesterase so more acetylcholine is available to compete at the receptor", "Binding the relaxant molecule directly", "Stimulating the brain to wake up", "Blocking acetylcholine receptors"]'::jsonb, 0, '✔ Inhibiting acetylcholinesterase so more acetylcholine is available to compete at the receptor: It is given with glycopyrrolate or atropine.

Why the other options are wrong:
✘ Binding the relaxant molecule directly: This is how sugammadex works.
✘ Blocking acetylcholine receptors: This would deepen the block.
✘ Stimulating the brain to wake up: It acts at the neuromuscular junction.'),
('NAP 421 · Applied Pharmacology II', 'Sugammadex rapidly reverses', '["Opioids", "Rocuronium and vecuronium, by encapsulating the drug molecules", "Suxamethonium", "Benzodiazepines"]'::jsonb, 1, '✔ Rocuronium and vecuronium, by encapsulating the drug molecules: It does not reverse suxamethonium or atracurium.

Why the other options are wrong:
✘ Suxamethonium: Suxamethonium has no reversal agent.
✘ Opioids: Naloxone reverses opioids.
✘ Benzodiazepines: Flumazenil reverses benzodiazepines.'),
('NAP 421 · Applied Pharmacology II', 'Which drugs enhance (potentiate) neuromuscular blockade?', '["Neostigmine", "Calcium chloride", "Volatile anaesthetics, aminoglycosides such as gentamicin, magnesium and calcium-channel blockers", "Paracetamol"]'::jsonb, 2, '✔ Volatile anaesthetics, aminoglycosides such as gentamicin, magnesium and calcium-channel blockers: Hypothermia and acidosis also prolong block.

Why the other options are wrong:
✘ Calcium chloride: Calcium tends to antagonise the block.
✘ Neostigmine: Neostigmine reverses non-depolarising block.
✘ Paracetamol: Paracetamol has no effect on the block.'),
('NAP 421 · Applied Pharmacology II', 'Suxamethonium is chosen for rapid sequence induction because it has', '["No side effects", "Reversal by neostigmine", "The longest duration of action", "The fastest onset (under 1 minute) and shortest duration (about 5 minutes) of the relaxants"]'::jsonb, 3, '✔ The fastest onset (under 1 minute) and shortest duration (about 5 minutes) of the relaxants: Rocuronium at high dose is an alternative, reversible with sugammadex.

Why the other options are wrong:
✘ The longest duration of action: It is very short-acting.
✘ No side effects: It has many side effects.
✘ Reversal by neostigmine: Neostigmine does not reverse it.'),
('NAP 421 · Applied Pharmacology II', 'The muscle twitching seen after suxamethonium injection is called', '["Tetany", "Clonus", "Myoclonus", "Fasciculation"]'::jsonb, 3, '✔ Fasciculation: It is caused by initial depolarisation of muscle fibres and leads to post-operative muscle pains.

Why the other options are wrong:
✘ Tetany: Tetany is due to low calcium.
✘ Myoclonus: This is linked with etomidate.
✘ Clonus: Clonus is a reflex sign.'),
('NAP 421 · Applied Pharmacology II', 'Suxamethonium is dangerous in patients with burns (after 24–48 hours), crush injury or spinal cord injury because it can cause', '["Hypoglycaemia", "Hypothermia", "Severe hyperkalaemia and cardiac arrest", "Hypokalaemia"]'::jsonb, 2, '✔ Severe hyperkalaemia and cardiac arrest: Extra-junctional receptors release large amounts of potassium.

Why the other options are wrong:
✘ Hypokalaemia: Potassium rises, not falls.
✘ Hypoglycaemia: This is not the main danger.
✘ Hypothermia: This is not the main danger.'),
('NAP 421 · Applied Pharmacology II', 'A patient remains paralysed for hours after a normal dose of suxamethonium. The likely cause is', '["An allergy to the theatre lights", "Too much neostigmine", "Pseudocholinesterase (plasma cholinesterase) deficiency, called suxamethonium apnoea", "Malignant hyperthermia"]'::jsonb, 2, '✔ Pseudocholinesterase (plasma cholinesterase) deficiency, called suxamethonium apnoea: There is no antidote. The patient is kept sedated and ventilated until the drug wears off, and the family is tested.

Why the other options are wrong:
✘ Malignant hyperthermia: This causes rigidity and high temperature, not prolonged flaccid paralysis.
✘ An allergy to the theatre lights: This is not real.
✘ Too much neostigmine: Neostigmine prolongs suxamethonium, but the classic cause is enzyme deficiency.'),
('NAP 421 · Applied Pharmacology II', 'Which drug is the specific treatment for malignant hyperthermia?', '["Dantrolene, 2.5 mg/kg IV, repeated as needed", "Neostigmine", "Halothane", "Suxamethonium"]'::jsonb, 0, '✔ Dantrolene, 2.5 mg/kg IV, repeated as needed: It reduces calcium release from the sarcoplasmic reticulum by acting on the ryanodine receptor.

Why the other options are wrong:
✘ Suxamethonium: This is a trigger.
✘ Halothane: This is a trigger.
✘ Neostigmine: This reverses non-depolarising relaxants.'),
('NAP 421 · Applied Pharmacology II', 'An early sign of malignant hyperthermia during anaesthesia is', '["A falling end-tidal CO₂", "Pinpoint pupils", "An unexplained rise in end-tidal CO₂ with tachycardia and masseter spasm", "Bradycardia and hypothermia"]'::jsonb, 2, '✔ An unexplained rise in end-tidal CO₂ with tachycardia and masseter spasm: Temperature rise may come later.

Why the other options are wrong:
✘ A falling end-tidal CO₂: This suggests other problems such as embolism.
✘ Bradycardia and hypothermia: Tachycardia and rising temperature are typical.
✘ Pinpoint pupils: This suggests opioids.'),
('NAP 421 · Applied Pharmacology II', 'Unlike non-depolarising relaxants, suxamethonium', '["Has a slow onset and long duration", "Is reversed by neostigmine", "Causes initial fasciculations and is not reversed by neostigmine", "Causes no muscle pains"]'::jsonb, 2, '✔ Causes initial fasciculations and is not reversed by neostigmine: Neostigmine may actually prolong suxamethonium block.

Why the other options are wrong:
✘ Is reversed by neostigmine: Neostigmine does not reverse it.
✘ Has a slow onset and long duration: It is fast and short.
✘ Causes no muscle pains: Muscle pains are common.'),
('NAP 421 · Applied Pharmacology II', 'Ganglion-blocking drugs cause hypotension because', '["They cause fluid overload", "They increase noradrenaline release", "Blood vessels are mainly under sympathetic tone, and blocking the ganglia removes it", "They stimulate the vagus nerve"]'::jsonb, 2, '✔ Blood vessels are mainly under sympathetic tone, and blocking the ganglia removes it: The heart, eye, gut and bladder are mainly under parasympathetic tone, so those effects are tachycardia, mydriasis, constipation and retention.

Why the other options are wrong:
✘ They stimulate the vagus nerve: They block ganglia.
✘ They increase noradrenaline release: They reduce sympathetic output.
✘ They cause fluid overload: This is not the mechanism.'),
('NAP 421 · Applied Pharmacology II', 'Which drug is a centrally acting spasmolytic used for spasticity?', '["Suxamethonium", "Neostigmine", "Atracurium", "Baclofen"]'::jsonb, 3, '✔ Baclofen: Diazepam and tizanidine are also central. Dantrolene acts directly on muscle.

Why the other options are wrong:
✘ Atracurium: This is a neuromuscular blocker.
✘ Suxamethonium: This is a neuromuscular blocker.
✘ Neostigmine: This is an anticholinesterase.'),
('NAP 421 · Applied Pharmacology II', 'An opioid is best defined as', '["A drug that blocks opioid receptors only", "Any natural, semi-synthetic, synthetic or endogenous substance that acts on opioid receptors and is reversed by naloxone", "Only drugs made directly from opium", "Any painkiller, including paracetamol"]'::jsonb, 1, '✔ Any natural, semi-synthetic, synthetic or endogenous substance that acts on opioid receptors and is reversed by naloxone: Opiates are only those derived from opium, such as morphine and codeine.

Why the other options are wrong:
✘ Only drugs made directly from opium: These are opiates.
✘ Any painkiller, including paracetamol: Paracetamol does not act on opioid receptors.
✘ A drug that blocks opioid receptors only: That describes an antagonist.'),
('NAP 421 · Applied Pharmacology II', 'Morphine was first isolated from opium in 1803 by', '["Alexander Fleming", "Joseph Lister", "Friedrich Sertürner, who named it after Morpheus, the Greek god of dreams", "Horace Wells"]'::jsonb, 2, '✔ Friedrich Sertürner, who named it after Morpheus, the Greek god of dreams: Opium comes from the poppy Papaver somniferum.

Why the other options are wrong:
✘ Alexander Fleming: Fleming discovered penicillin.
✘ Joseph Lister: Lister introduced antisepsis.
✘ Horace Wells: Wells used nitrous oxide.'),
('NAP 421 · Applied Pharmacology II', 'Stimulation of μ (mu) opioid receptors produces', '["Increased respiratory rate", "Analgesia, respiratory depression, euphoria, miosis and constipation", "Mydriasis and hypertension only", "Diarrhoea"]'::jsonb, 1, '✔ Analgesia, respiratory depression, euphoria, miosis and constipation: μ receptors are responsible for most of morphine''s wanted and unwanted effects.

Why the other options are wrong:
✘ Mydriasis and hypertension only: Opioids cause miosis.
✘ Increased respiratory rate: μ stimulation depresses breathing.
✘ Diarrhoea: Opioids cause constipation.'),
('NAP 421 · Applied Pharmacology II', 'Buprenorphine is classified as', '["A partial agonist at μ receptors, with a ceiling effect and very strong receptor binding", "An NSAID", "A pure antagonist", "A full agonist with no ceiling effect"]'::jsonb, 0, '✔ A partial agonist at μ receptors, with a ceiling effect and very strong receptor binding: Its respiratory depression is only partly reversed by naloxone.

Why the other options are wrong:
✘ A pure antagonist: Naloxone is a pure antagonist.
✘ A full agonist with no ceiling effect: Morphine is a full agonist.
✘ An NSAID: It is an opioid.'),
('NAP 421 · Applied Pharmacology II', 'Pentazocine given to a patient dependent on morphine may', '["Cause malignant hyperthermia", "Precipitate a withdrawal syndrome, because it is a mixed agonist–antagonist that blocks μ receptors", "Have no effect at all", "Strengthen morphine''s effect greatly"]'::jsonb, 1, '✔ Precipitate a withdrawal syndrome, because it is a mixed agonist–antagonist that blocks μ receptors: It is a κ agonist and μ antagonist.

Why the other options are wrong:
✘ Strengthen morphine''s effect greatly: It partly blocks morphine.
✘ Have no effect at all: It interacts with opioid receptors.
✘ Cause malignant hyperthermia: This is unrelated.'),
('NAP 421 · Applied Pharmacology II', 'The pinpoint pupils seen with opioids are caused by stimulation of the', '["Sympathetic chain", "Optic nerve directly", "Lens muscles", "Edinger-Westphal nucleus, increasing parasympathetic supply to the pupil"]'::jsonb, 3, '✔ Edinger-Westphal nucleus, increasing parasympathetic supply to the pupil: Miosis is a useful sign of opioid overdose.

Why the other options are wrong:
✘ Sympathetic chain: Sympathetic stimulation dilates the pupil.
✘ Optic nerve directly: This is not the mechanism.
✘ Lens muscles: This is not the mechanism.'),
('NAP 421 · Applied Pharmacology II', 'Morphine relieves acute left ventricular failure (pulmonary oedema) because it', '["Causes diuresis directly", "Causes venodilatation that reduces preload, and relieves anxiety and breathlessness", "Strengthens the heart muscle", "Raises blood pressure"]'::jsonb, 1, '✔ Causes venodilatation that reduces preload, and relieves anxiety and breathlessness: Diuretics, oxygen and nitrates are also given.

Why the other options are wrong:
✘ Strengthens the heart muscle: It has no direct inotropic effect.
✘ Causes diuresis directly: Diuretics do this.
✘ Raises blood pressure: It tends to lower BP.'),
('NAP 421 · Applied Pharmacology II', 'Morphine is contraindicated or used with great caution in head injury because it', '["Depresses breathing (raising CO₂ and ICP), causes miosis and sedation that mask neurological signs", "Improves consciousness", "Has no effect on the brain", "Lowers intracranial pressure"]'::jsonb, 0, '✔ Depresses breathing (raising CO₂ and ICP), causes miosis and sedation that mask neurological signs: It also causes vomiting.

Why the other options are wrong:
✘ Improves consciousness: It sedates.
✘ Lowers intracranial pressure: Raised CO₂ increases ICP.
✘ Has no effect on the brain: It acts mainly on the brain.'),
('NAP 421 · Applied Pharmacology II', 'In renal failure, repeated morphine doses can cause prolonged sedation because', '["The active metabolite morphine-6-glucuronide accumulates", "Morphine is no longer absorbed", "Morphine is converted to naloxone", "The liver stops working"]'::jsonb, 0, '✔ The active metabolite morphine-6-glucuronide accumulates: Doses should be reduced or an alternative opioid chosen.

Why the other options are wrong:
✘ Morphine is no longer absorbed: Absorption is not the problem.
✘ The liver stops working: Morphine is mainly glucuronidated in the liver; the problem is renal excretion of the metabolite.
✘ Morphine is converted to naloxone: This does not happen.'),
('NAP 421 · Applied Pharmacology II', 'The classic triad of opioid overdose is', '["Hypertension, tachycardia and agitation", "Rash, itching and wheeze only", "Coma, pinpoint pupils and respiratory depression", "Fever, dilated pupils and diarrhoea"]'::jsonb, 2, '✔ Coma, pinpoint pupils and respiratory depression: Treatment is airway support, ventilation and titrated naloxone.

Why the other options are wrong:
✘ Fever, dilated pupils and diarrhoea: These suggest other toxicity or withdrawal.
✘ Hypertension, tachycardia and agitation: These suggest stimulant toxicity.
✘ Rash, itching and wheeze only: These suggest allergy.'),
('NAP 421 · Applied Pharmacology II', 'The usual starting dose of naloxone in opioid overdose is', '["0.4 mg IV, repeated every 2–3 minutes until breathing improves (up to about 10 mg)", "40 mg IV at once", "0.004 mg", "Naloxone is given only orally"]'::jsonb, 0, '✔ 0.4 mg IV, repeated every 2–3 minutes until breathing improves (up to about 10 mg): After surgery smaller titrated doses are used so pain relief is not lost.

Why the other options are wrong:
✘ 40 mg IV at once: This is excessive.
✘ 0.004 mg: This is too small.
✘ Naloxone is given only orally: It is given IV, IM or intranasally.'),
('NAP 421 · Applied Pharmacology II', 'After naloxone reverses an opioid overdose, the patient must be watched closely because', '["Naloxone makes the opioid last forever", "Naloxone causes permanent paralysis", "Naloxone lasts only 30–90 minutes, so respiratory depression can return when it wears off", "Naloxone always causes anaphylaxis"]'::jsonb, 2, '✔ Naloxone lasts only 30–90 minutes, so respiratory depression can return when it wears off: An infusion or repeat doses may be needed.

Why the other options are wrong:
✘ Naloxone causes permanent paralysis: It does not.
✘ Naloxone always causes anaphylaxis: This is rare.
✘ Naloxone makes the opioid last forever: It shortens opioid action temporarily.'),
('NAP 421 · Applied Pharmacology II', 'Pethidine is less preferred for repeated dosing because its metabolite', '["Morphine-6-glucuronide causes rash", "Causes malignant hyperthermia", "Norpethidine can cause seizures, especially in renal failure", "Is a strong antibiotic"]'::jsonb, 2, '✔ Norpethidine can cause seizures, especially in renal failure: Pethidine also has a short duration of action.

Why the other options are wrong:
✘ Morphine-6-glucuronide causes rash: This is not pethidine''s metabolite.
✘ Is a strong antibiotic: This is not correct.
✘ Causes malignant hyperthermia: This is not correct.'),
('NAP 421 · Applied Pharmacology II', 'Methadone is used for opioid replacement therapy because', '["It is not an opioid", "Its long half-life (24–48 hours) gives steady levels without a \"rush\"", "It has the shortest action of all opioids", "It cures addiction in one dose"]'::jsonb, 1, '✔ Its long half-life (24–48 hours) gives steady levels without a "rush": This reduces craving, injecting and crime.

Why the other options are wrong:
✘ It has the shortest action of all opioids: It is long-acting.
✘ It is not an opioid: It is a synthetic opioid.
✘ It cures addiction in one dose: Treatment is long-term.'),
('NAP 421 · Applied Pharmacology II', 'Loperamide is used for diarrhoea and does not cause central opioid effects in adults because', '["It is given intravenously only", "It is destroyed in the stomach", "It is not an opioid at all", "It does not cross the blood–brain barrier in significant amounts"]'::jsonb, 3, '✔ It does not cross the blood–brain barrier in significant amounts: It slows gut movement through peripheral opioid receptors.

Why the other options are wrong:
✘ It is not an opioid at all: It is a peripherally acting opioid.
✘ It is destroyed in the stomach: It acts in the gut.
✘ It is given intravenously only: It is given orally.'),
('NAP 421 · Applied Pharmacology II', 'In the WHO analgesic ladder, step 2 uses', '["Morphine only", "A weak opioid such as codeine or tramadol, with a non-opioid ± adjuvant", "No drugs", "Surgery"]'::jsonb, 1, '✔ A weak opioid such as codeine or tramadol, with a non-opioid ± adjuvant: Step 1 is a non-opioid; step 3 is a strong opioid such as morphine.

Why the other options are wrong:
✘ Morphine only: Morphine is step 3.
✘ No drugs: Each step uses drugs.
✘ Surgery: The ladder is a drug approach.'),
('NAP 421 · Applied Pharmacology II', 'A sign of opioid withdrawal is', '["Deep sleep and slow breathing", "Pinpoint pupils and constipation", "Dilated pupils, yawning, sweating, runny nose, goose-flesh, abdominal cramps and diarrhoea", "Low heart rate and calmness"]'::jsonb, 2, '✔ Dilated pupils, yawning, sweating, runny nose, goose-flesh, abdominal cramps and diarrhoea: Withdrawal effects are generally the opposite of opioid effects.

Why the other options are wrong:
✘ Pinpoint pupils and constipation: These are opioid effects, not withdrawal.
✘ Deep sleep and slow breathing: These are intoxication effects.
✘ Low heart rate and calmness: Withdrawal causes tachycardia and restlessness.'),
('NAP 421 · Applied Pharmacology II', 'Combining opioids with benzodiazepines or alcohol is dangerous because', '["Their CNS depressant effects add up, causing profound sedation and respiratory depression", "It cures pain completely without side effects", "It causes high blood pressure", "They cancel each other out"]'::jsonb, 0, '✔ Their CNS depressant effects add up, causing profound sedation and respiratory depression: Many overdose deaths involve combinations.

Why the other options are wrong:
✘ They cancel each other out: They add together.
✘ It causes high blood pressure: The main risk is respiratory depression.
✘ It cures pain completely without side effects: The combination is risky.'),
('NAP 421 · Applied Pharmacology II', 'Tramadol''s most common troublesome side effect is', '["Nausea and vomiting", "Hair growth", "Severe respiratory depression in every patient", "Muscle paralysis"]'::jsonb, 0, '✔ Nausea and vomiting: It also lowers the seizure threshold and is commonly misused in Nigeria.

Why the other options are wrong:
✘ Severe respiratory depression in every patient: Respiratory depression is less than with morphine.
✘ Muscle paralysis: This is not a side effect.
✘ Hair growth: This is not a side effect.'),
('NAP 421 · Applied Pharmacology II', 'NSAIDs act by inhibiting', '["Opioid receptors", "Acetylcholinesterase", "Sodium channels", "Cyclo-oxygenase (COX), which converts arachidonic acid into prostaglandins and thromboxane"]'::jsonb, 3, '✔ Cyclo-oxygenase (COX), which converts arachidonic acid into prostaglandins and thromboxane: Fewer prostaglandins means less pain, fever and inflammation.

Why the other options are wrong:
✘ Opioid receptors: This is how opioids act.
✘ Sodium channels: This is how local anaesthetics act.
✘ Acetylcholinesterase: This is how neostigmine acts.'),
('NAP 421 · Applied Pharmacology II', 'COX-1 differs from COX-2 in that COX-1', '["Is always present and protects the stomach lining, kidney blood flow and platelet function", "Appears only during inflammation", "Is found only in the brain", "Is not affected by aspirin"]'::jsonb, 0, '✔ Is always present and protects the stomach lining, kidney blood flow and platelet function: COX-2 is induced in inflammation.

Why the other options are wrong:
✘ Appears only during inflammation: This describes COX-2.
✘ Is found only in the brain: COX-1 is widespread.
✘ Is not affected by aspirin: Aspirin inhibits COX-1 strongly.'),
('NAP 421 · Applied Pharmacology II', 'Aspirin differs from other NSAIDs because it', '["Is a selective COX-2 inhibitor", "Inhibits COX irreversibly by acetylation, so its antiplatelet effect lasts for the life of the platelet (7–10 days)", "Has no antiplatelet effect", "Inhibits COX reversibly for a few hours only"]'::jsonb, 1, '✔ Inhibits COX irreversibly by acetylation, so its antiplatelet effect lasts for the life of the platelet (7–10 days): Other NSAIDs inhibit COX reversibly.

Why the other options are wrong:
✘ Inhibits COX reversibly for a few hours only: This describes other NSAIDs.
✘ Has no antiplatelet effect: It is a strong antiplatelet drug.
✘ Is a selective COX-2 inhibitor: It is non-selective.'),
('NAP 421 · Applied Pharmacology II', 'Aspirin should not be given to children with viral infections such as chickenpox or influenza because of the risk of', '["Malignant hyperthermia", "Reye''s syndrome, an acute liver failure with encephalopathy", "Kernicterus", "Grey baby syndrome"]'::jsonb, 1, '✔ Reye''s syndrome, an acute liver failure with encephalopathy: Paracetamol is used instead for fever in children.

Why the other options are wrong:
✘ Kernicterus: This is linked with sulphonamides in newborns.
✘ Grey baby syndrome: This is linked with chloramphenicol.
✘ Malignant hyperthermia: This is unrelated.'),
('NAP 421 · Applied Pharmacology II', 'Early signs of salicylate (aspirin) toxicity include', '["Tinnitus, deafness, vertigo and hyperventilation", "Pinpoint pupils and coma", "Excess salivation", "Bradycardia and hypothermia"]'::jsonb, 0, '✔ Tinnitus, deafness, vertigo and hyperventilation: Respiratory alkalosis occurs first, then metabolic acidosis.

Why the other options are wrong:
✘ Pinpoint pupils and coma: These suggest opioid overdose.
✘ Bradycardia and hypothermia: Toxicity often causes fever.
✘ Excess salivation: This is not typical.'),
('NAP 421 · Applied Pharmacology II', 'Which NSAID is given IM or IV for post-operative pain at 15–30 mg, with a maximum of 90 mg a day and not beyond 5 days?', '["Celecoxib", "Aspirin", "Paracetamol", "Ketorolac"]'::jsonb, 3, '✔ Ketorolac: It is a potent analgesic without opioid side effects but carries GI and renal risks.

Why the other options are wrong:
✘ Aspirin: Aspirin is not used this way.
✘ Celecoxib: Celecoxib is oral.
✘ Paracetamol: Paracetamol is not an NSAID and has different dosing.'),
('NAP 421 · Applied Pharmacology II', 'The main dose-related side effect of mefenamic acid is', '["Diarrhoea", "Pinpoint pupils", "Constipation", "Hair loss"]'::jsonb, 0, '✔ Diarrhoea: It is commonly used for dysmenorrhoea. Haemolytic anaemia is rare.

Why the other options are wrong:
✘ Constipation: This is typical of opioids.
✘ Hair loss: This is not typical.
✘ Pinpoint pupils: This is an opioid effect.'),
('NAP 421 · Applied Pharmacology II', 'Selective COX-2 inhibitors such as celecoxib cause less stomach ulceration but carry a higher risk of', '["Severe constipation", "Reye''s syndrome", "Bleeding from platelet inhibition", "Heart attack and stroke"]'::jsonb, 3, '✔ Heart attack and stroke: They also lack an antiplatelet effect. Use the lowest dose for the shortest time.

Why the other options are wrong:
✘ Bleeding from platelet inhibition: COX-2 inhibitors do not inhibit platelets.
✘ Reye''s syndrome: This is linked with aspirin.
✘ Severe constipation: This is not the main risk.'),
('NAP 421 · Applied Pharmacology II', 'NSAIDs should be avoided in late pregnancy because they can cause', '["Premature closure of the fetal ductus arteriosus and prolonged labour", "Neural tube defects in late pregnancy", "Fetal hyperglycaemia", "Improved fetal growth"]'::jsonb, 0, '✔ Premature closure of the fetal ductus arteriosus and prolonged labour: Paracetamol is preferred in pregnancy.

Why the other options are wrong:
✘ Neural tube defects in late pregnancy: These arise in early pregnancy from other causes.
✘ Fetal hyperglycaemia: This is not the main concern.
✘ Improved fetal growth: This is not true.'),
('NAP 421 · Applied Pharmacology II', 'NSAIDs can cause acute kidney injury, especially when combined with', '["Plenty of oral fluids", "Paracetamol alone", "Oxygen therapy", "Dehydration, ACE inhibitors and diuretics"]'::jsonb, 3, '✔ Dehydration, ACE inhibitors and diuretics: Prostaglandins maintain renal blood flow when circulation is stressed.

Why the other options are wrong:
✘ Plenty of oral fluids: Good hydration protects the kidneys.
✘ Paracetamol alone: This is not the main risk combination.
✘ Oxygen therapy: This is unrelated.'),
('NAP 421 · Applied Pharmacology II', 'Ibuprofen and indomethacin can be used in preterm babies to', '["Prevent hypoglycaemia", "Open the ductus arteriosus", "Treat neonatal jaundice", "Close a patent ductus arteriosus"]'::jsonb, 3, '✔ Close a patent ductus arteriosus: They block the prostaglandins that keep the ductus open.

Why the other options are wrong:
✘ Open the ductus arteriosus: Prostaglandin E1 keeps the ductus open.
✘ Treat neonatal jaundice: This is treated by phototherapy.
✘ Prevent hypoglycaemia: This is unrelated.'),
('NAP 421 · Applied Pharmacology II', 'A patient with asthma and nasal polyps develops wheeze after taking aspirin. This is', '["Reye''s syndrome", "Salicylism", "Aspirin-exacerbated respiratory disease (aspirin sensitivity), and other NSAIDs may cause the same reaction", "Normal and safe to continue"]'::jsonb, 2, '✔ Aspirin-exacerbated respiratory disease (aspirin sensitivity), and other NSAIDs may cause the same reaction: Such patients should avoid NSAIDs.

Why the other options are wrong:
✘ Normal and safe to continue: It is a dangerous reaction.
✘ Reye''s syndrome: This affects the liver and brain in children.
✘ Salicylism: Salicylism is toxicity from high doses.'),
('NAP 421 · Applied Pharmacology II', 'The antidote for paracetamol overdose is', '["Vitamin K", "Flumazenil", "Naloxone", "Acetylcysteine"]'::jsonb, 3, '✔ Acetylcysteine: It replenishes glutathione and prevents liver necrosis. It is most effective when given early.

Why the other options are wrong:
✘ Naloxone: This reverses opioids.
✘ Flumazenil: This reverses benzodiazepines.
✘ Vitamin K: This reverses warfarin.'),
('NAP 413 · Applied Pharmacology I', 'Grey baby syndrome in newborns is caused by', '["Chloramphenicol, because newborns cannot glucuronidate it, so it accumulates", "Paracetamol in normal doses", "Sulphonamides", "Tetracycline"]'::jsonb, 0, '✔ Chloramphenicol, because newborns cannot glucuronidate it, so it accumulates: Signs include vomiting, grey skin, collapse and death.

Why the other options are wrong:
✘ Tetracycline: Tetracycline stains teeth and bones.
✘ Sulphonamides: These cause kernicterus in newborns.
✘ Paracetamol in normal doses: This is safe at correct doses.'),
('NAP 413 · Applied Pharmacology I', 'Tetracyclines are avoided in children under 8 years and in pregnancy because they', '["Stain teeth and are deposited in growing bone", "Cause grey baby syndrome", "Are inactive in children", "Cause Reye''s syndrome"]'::jsonb, 0, '✔ Stain teeth and are deposited in growing bone: They bind calcium in developing teeth and bone.

Why the other options are wrong:
✘ Cause grey baby syndrome: This is chloramphenicol.
✘ Cause Reye''s syndrome: This is aspirin.
✘ Are inactive in children: They work but are harmful.'),
('NAP 413 · Applied Pharmacology I', 'Elderly patients need lower doses of many drugs because they have', '["Larger livers", "More plasma protein for binding", "Faster metabolism than young adults", "Reduced liver and kidney function and greater sensitivity to CNS depressants"]'::jsonb, 3, '✔ Reduced liver and kidney function and greater sensitivity to CNS depressants: "Start low, go slow" is the rule.

Why the other options are wrong:
✘ Faster metabolism than young adults: Metabolism is usually slower.
✘ Larger livers: Liver function declines.
✘ More plasma protein for binding: Albumin often falls.'),
('NAP 413 · Applied Pharmacology I', 'Peripheral neuropathy with isoniazid is more likely in', '["Fast acetylators", "People with G6PD excess", "Smokers only", "Slow acetylators"]'::jsonb, 3, '✔ Slow acetylators: They clear isoniazid slowly, so levels are higher. Pyridoxine (vitamin B6) helps prevent it.

Why the other options are wrong:
✘ Fast acetylators: Fast acetylators clear the drug quickly.
✘ Smokers only: This is not the main factor.
✘ People with G6PD excess: This is not a real condition.'),
('NAP 413 · Applied Pharmacology I', 'Mixing thiopentone and suxamethonium in the same syringe is wrong because', '["It is too expensive", "The mixture becomes too strong", "It makes the syringe explode", "They are chemically incompatible and inactivate each other before injection"]'::jsonb, 3, '✔ They are chemically incompatible and inactivate each other before injection: In general, injectable drugs should not be mixed unless known to be compatible.

Why the other options are wrong:
✘ The mixture becomes too strong: They inactivate each other.
✘ It makes the syringe explode: This does not happen.
✘ It is too expensive: The problem is incompatibility.'),
('NAP 413 · Applied Pharmacology I', 'Giving an ACE inhibitor together with a potassium-sparing diuretic (such as spironolactone) can cause', '["Hypoglycaemia", "Severe hyperkalaemia", "Bronchodilation", "Hypokalaemia"]'::jsonb, 1, '✔ Severe hyperkalaemia: Both drugs raise potassium. Monitor potassium levels.

Why the other options are wrong:
✘ Hypokalaemia: Potassium rises.
✘ Hypoglycaemia: This is not the main risk.
✘ Bronchodilation: This is unrelated.'),
('NAP 413 · Applied Pharmacology I', 'Combining an aminoglycoside such as gentamicin with furosemide increases the risk of', '["Ototoxicity (hearing damage) and nephrotoxicity", "Hyperglycaemia", "Improved hearing", "Constipation only"]'::jsonb, 0, '✔ Ototoxicity (hearing damage) and nephrotoxicity: Both drugs can damage the ear.

Why the other options are wrong:
✘ Improved hearing: The combination harms hearing.
✘ Hyperglycaemia: This is not the main risk.
✘ Constipation only: This is not the main risk.'),
('NAP 413 · Applied Pharmacology I', 'A type A (augmented) adverse drug reaction is', '["Rare, unpredictable and not dose-related", "Common, predictable and dose-related, an exaggeration of the drug''s normal action", "Caused only by withdrawal", "Caused only by long-term use"]'::jsonb, 1, '✔ Common, predictable and dose-related, an exaggeration of the drug''s normal action: For example, bleeding with warfarin or hypoglycaemia with insulin.

Why the other options are wrong:
✘ Rare, unpredictable and not dose-related: This describes type B.
✘ Caused only by withdrawal: This is type E.
✘ Caused only by long-term use: This is type C.'),
('NAP 413 · Applied Pharmacology I', 'Anaphylaxis to penicillin is classified as a', '["Type D delayed reaction", "Type A reaction", "Type IV delayed hypersensitivity", "Type B (bizarre) adverse drug reaction and a type I (IgE-mediated) hypersensitivity"]'::jsonb, 3, '✔ Type B (bizarre) adverse drug reaction and a type I (IgE-mediated) hypersensitivity: It is unpredictable and not dose-related.

Why the other options are wrong:
✘ Type A reaction: Type A is predictable and dose-related.
✘ Type IV delayed hypersensitivity: Anaphylaxis is immediate.
✘ Type D delayed reaction: Type D refers to teratogenic or carcinogenic effects.'),
('NAP 413 · Applied Pharmacology I', 'Adrenal crisis after suddenly stopping long-term corticosteroids is an example of which type of adverse drug reaction?', '["Type A", "Type B", "Type E (end of use, withdrawal)", "Type F"]'::jsonb, 2, '✔ Type E (end of use, withdrawal): Steroids must be tapered after long courses.

Why the other options are wrong:
✘ Type A: Type A is augmented pharmacology.
✘ Type B: Type B is bizarre (allergy or idiosyncrasy).
✘ Type F: Type F is failure of therapy.'),
('NAP 413 · Applied Pharmacology I', 'Thalidomide causing limb defects (phocomelia) in babies is an example of', '["A type A reaction", "A type I hypersensitivity", "A side effect of short-term use in adults", "A type D (delayed) reaction — teratogenesis"]'::jsonb, 3, '✔ A type D (delayed) reaction — teratogenesis: Drugs must be used with great care in pregnancy.

Why the other options are wrong:
✘ A type A reaction: This is not an exaggerated normal effect.
✘ A type I hypersensitivity: It is not allergic.
✘ A side effect of short-term use in adults: It affects the fetus.'),
('NAP 413 · Applied Pharmacology I', 'Contact dermatitis to a drug or adhesive is', '["A type IV (delayed, T-cell mediated) hypersensitivity, appearing after 2–3 days", "A type I reaction", "A type III reaction", "A type II reaction"]'::jsonb, 0, '✔ A type IV (delayed, T-cell mediated) hypersensitivity, appearing after 2–3 days: Type I reactions are immediate and IgE-mediated.

Why the other options are wrong:
✘ A type I reaction: Type I is immediate.
✘ A type II reaction: Type II damages cells (e.g. haemolysis).
✘ A type III reaction: Type III involves immune complexes.'),
('NAP 413 · Applied Pharmacology I', 'The first-line drug and route for anaphylaxis in an adult is', '["Hydrocortisone IV only", "Adrenaline 1 mg IV undiluted in a conscious patient", "Adrenaline 0.5 mg IM (0.5 ml of 1:1,000) into the outer thigh, repeated after 5 minutes if needed", "Chlorphenamine orally"]'::jsonb, 2, '✔ Adrenaline 0.5 mg IM (0.5 ml of 1:1,000) into the outer thigh, repeated after 5 minutes if needed: Antihistamines and steroids are second-line.

Why the other options are wrong:
✘ Hydrocortisone IV only: Steroids act slowly and are second-line.
✘ Chlorphenamine orally: Antihistamines are adjuncts.
✘ Adrenaline 1 mg IV undiluted in a conscious patient: IV adrenaline is for experienced staff with monitoring and diluted.'),
('NAP 413 · Applied Pharmacology I', 'Pseudomembranous colitis after broad-spectrum antibiotics is described as a', '["Teratogenic effect", "Type I hypersensitivity", "Side effect unrelated to the antibacterial action", "Secondary effect, caused by overgrowth of organisms (Clostridioides difficile) after normal flora are killed"]'::jsonb, 3, '✔ Secondary effect, caused by overgrowth of organisms (Clostridioides difficile) after normal flora are killed: It results from the drug''s wanted antibacterial action.

Why the other options are wrong:
✘ Side effect unrelated to the antibacterial action: It follows from the antibacterial action.
✘ Type I hypersensitivity: It is not allergic.
✘ Teratogenic effect: It is not related to pregnancy.'),
('NAP 413 · Applied Pharmacology I', 'Smokers may need higher doses of some drugs such as theophylline because tobacco smoke', '["Has no effect on drugs", "Blocks drug absorption completely", "Slows liver enzymes", "Induces liver enzymes, speeding up drug metabolism"]'::jsonb, 3, '✔ Induces liver enzymes, speeding up drug metabolism: This is an environmental factor modifying drug action.

Why the other options are wrong:
✘ Blocks drug absorption completely: This is not the mechanism.
✘ Slows liver enzymes: Smoking speeds them up.
✘ Has no effect on drugs: It affects some drugs.'),
('NAP 413 · Applied Pharmacology I', 'How many milligrams are there in 1.2 g?', '["12 mg", "1,200 mg", "120 mg", "0.0012 mg"]'::jsonb, 1, '✔ 1,200 mg: To convert grams to milligrams, multiply by 1,000.

Why the other options are wrong:
✘ 120 mg: This multiplies by 100.
✘ 12 mg: This multiplies by 10.
✘ 0.0012 mg: This divides instead of multiplying.'),
('NAP 413 · Applied Pharmacology I', '8,500 micrograms is equal to', '["85 mg", "8.5 mg", "850 mg", "8,500,000 mg"]'::jsonb, 1, '✔ 8.5 mg: To convert micrograms to milligrams, divide by 1,000.

Why the other options are wrong:
✘ 85 mg: This divides by 100.
✘ 850 mg: This divides by 10.
✘ 8,500,000 mg: This multiplies instead of dividing.'),
('NAP 413 · Applied Pharmacology I', 'How many milligrams of drug are in 1 ml of a 1% solution?', '["1 mg", "0.1 mg", "10 mg", "100 mg"]'::jsonb, 2, '✔ 10 mg: 1% means 1 g per 100 ml, which is 1,000 mg in 100 ml, or 10 mg/ml.

Why the other options are wrong:
✘ 1 mg: This would be 0.1%.
✘ 100 mg: This would be 10%.
✘ 0.1 mg: This would be 0.01%.'),
('NAP 413 · Applied Pharmacology I', 'Adrenaline 1:10,000 contains', '["1 mg in 10 ml (0.1 mg/ml)", "1 mg in 1 ml", "10 mg in 1 ml", "1 mg in 100 ml"]'::jsonb, 0, '✔ 1 mg in 10 ml (0.1 mg/ml): 1:10,000 means 1 g in 10,000 ml. Prefilled cardiac arrest syringes contain 1 mg in 10 ml.

Why the other options are wrong:
✘ 1 mg in 1 ml: This is 1:1,000.
✘ 10 mg in 1 ml: This is too concentrated.
✘ 1 mg in 100 ml: This is 1:100,000.'),
('NAP 413 · Applied Pharmacology I', 'Magnesium sulphate 50% is available. How many ml are needed for a 4 g dose?', '["4 ml", "2 ml", "8 ml", "50 ml"]'::jsonb, 2, '✔ 8 ml: 50% is 50 g per 100 ml, which is 0.5 g per ml. 4 ÷ 0.5 = 8 ml.

Why the other options are wrong:
✘ 4 ml: This gives only 2 g.
✘ 2 ml: This gives only 1 g.
✘ 50 ml: This gives 25 g.'),
('NAP 413 · Applied Pharmacology I', 'A patient is prescribed pethidine 80 mg. Stock is 100 mg in 1 ml. What volume is drawn up?', '["0.08 ml", "0.8 ml", "1.25 ml", "8 ml"]'::jsonb, 1, '✔ 0.8 ml: Volume = (wanted ÷ stock) × volume = (80 ÷ 100) × 1 = 0.8 ml.

Why the other options are wrong:
✘ 1.25 ml: This divides the wrong way.
✘ 8 ml: This is ten times too much.
✘ 0.08 ml: This is ten times too little.'),
('NAP 413 · Applied Pharmacology I', 'Furosemide 80 mg IV is prescribed. Ampoules contain 100 mg in 2 ml. What volume is given?', '["16 ml", "0.8 ml", "2.5 ml", "1.6 ml"]'::jsonb, 3, '✔ 1.6 ml: (80 ÷ 100) × 2 = 1.6 ml.

Why the other options are wrong:
✘ 2.5 ml: This divides the wrong way.
✘ 0.8 ml: This forgets the 2 ml volume.
✘ 16 ml: This is ten times too much.'),
('NAP 413 · Applied Pharmacology I', 'Gentamicin 500 mg is prescribed. Stock is 40 mg/ml. What volume is needed?', '["1.25 ml", "12.5 ml", "125 ml", "20 ml"]'::jsonb, 1, '✔ 12.5 ml: 500 ÷ 40 = 12.5 ml. Such a large dose is usually diluted and given as an infusion.

Why the other options are wrong:
✘ 1.25 ml: This is ten times too little.
✘ 125 ml: This is ten times too much.
✘ 20 ml: This does not follow the calculation.'),
('NAP 413 · Applied Pharmacology I', 'Ciprofloxacin 750 mg is prescribed. Tablets are 500 mg. How many tablets are given?', '["0.75 tablet", "3 tablets", "1.5 tablets", "2 tablets"]'::jsonb, 2, '✔ 1.5 tablets: Tablets = dose wanted ÷ tablet strength = 750 ÷ 500.

Why the other options are wrong:
✘ 2 tablets: This gives 1,000 mg.
✘ 0.75 tablet: This divides the wrong way.
✘ 3 tablets: This gives 1,500 mg.'),
('NAP 413 · Applied Pharmacology I', 'Codeine 0.05 g is prescribed. Tablets are 20 mg. How many tablets are given?', '["2.5 tablets", "0.25 tablet", "4 tablets", "25 tablets"]'::jsonb, 0, '✔ 2.5 tablets: First convert: 0.05 g = 50 mg. Then 50 ÷ 20 = 2.5.

Why the other options are wrong:
✘ 0.25 tablet: This forgets to convert grams to milligrams correctly.
✘ 4 tablets: This is not the result.
✘ 25 tablets: This is ten times too many.'),
('NAP 413 · Applied Pharmacology I', 'Paracetamol 15 mg/kg is prescribed for a child weighing 18 kg. Stock is 125 mg/5 ml. What volume is given?', '["54 ml", "10.8 ml", "5.4 ml", "2.16 ml"]'::jsonb, 1, '✔ 10.8 ml: Dose = 15 × 18 = 270 mg. Volume = (270 ÷ 125) × 5 = 10.8 ml.

Why the other options are wrong:
✘ 5.4 ml: This forgets to multiply by 5 ml correctly.
✘ 54 ml: This is five times too much.
✘ 2.16 ml: This divides incorrectly.'),
('NAP 413 · Applied Pharmacology I', 'A child weighing 16 kg is prescribed erythromycin 40 mg/kg/day in 4 divided doses. What is each dose?', '["2,560 mg", "640 mg", "40 mg", "160 mg"]'::jsonb, 3, '✔ 160 mg: 40 × 16 = 640 mg per day, divided by 4 doses = 160 mg.

Why the other options are wrong:
✘ 640 mg: This is the total daily dose.
✘ 40 mg: This is the dose per kg.
✘ 2,560 mg: This multiplies by 4 instead of dividing.'),
('NAP 413 · Applied Pharmacology I', 'A patient needs 1,000 ml of fluid over 8 hours by pump. What rate is set?', '["250 ml/hour", "8 ml/hour", "125 ml/hour", "80 ml/hour"]'::jsonb, 2, '✔ 125 ml/hour: Rate = volume ÷ time = 1,000 ÷ 8.

Why the other options are wrong:
✘ 80 ml/hour: This does not follow the formula.
✘ 250 ml/hour: This would finish in 4 hours.
✘ 8 ml/hour: This is far too slow.'),
('NAP 413 · Applied Pharmacology I', '1,000 ml of saline is to run over 8 hours through a giving set delivering 20 drops/ml. What is the drip rate?', '["About 42 drops per minute", "160 drops per minute", "20 drops per minute", "125 drops per minute"]'::jsonb, 0, '✔ About 42 drops per minute: Drops/min = volume × drop factor ÷ minutes = 1,000 × 20 ÷ 480 = 41.7.

Why the other options are wrong:
✘ 125 drops per minute: This is the ml/hour rate, not drops/min.
✘ 20 drops per minute: This is the drop factor.
✘ 160 drops per minute: This is far too fast.'),
('NAP 413 · Applied Pharmacology I', 'A 1-litre infusion runs at 100 ml/hour. How long will it take?', '["100 hours", "1 hour", "10 hours", "6 hours"]'::jsonb, 2, '✔ 10 hours: Time = volume ÷ rate = 1,000 ÷ 100.

Why the other options are wrong:
✘ 1 hour: This would need 1,000 ml/hour.
✘ 100 hours: This is far too long.
✘ 6 hours: This does not follow the formula.'),
('NAP 413 · Applied Pharmacology I', 'With a paediatric micro-drip (burette) set delivering 60 drops/ml, the number of drops per minute equals', '["There is no relationship", "The number of ml per hour", "One-tenth of the ml per hour", "Twice the ml per hour"]'::jsonb, 1, '✔ The number of ml per hour: Because 60 drops = 1 ml and 60 minutes = 1 hour, 50 drops/min = 50 ml/hour.

Why the other options are wrong:
✘ Twice the ml per hour: The numbers are equal.
✘ One-tenth of the ml per hour: The numbers are equal.
✘ There is no relationship: There is a direct relationship.'),
('NAP 413 · Applied Pharmacology I', 'A safe approach to drug calculations is to', '["Work it out yourself, then have a second person check it independently, and not give the drug if unsure", "Round all doses up to the nearest whole ampoule", "Accept the answer of the most senior person without checking", "Rely on mental arithmetic to save time"]'::jsonb, 0, '✔ Work it out yourself, then have a second person check it independently, and not give the drug if unsure: An answer that looks wrong usually is wrong.

Why the other options are wrong:
✘ Rely on mental arithmetic to save time: Mistakes are common under pressure.
✘ Accept the answer of the most senior person without checking: Status does not guarantee accuracy.
✘ Round all doses up to the nearest whole ampoule: This can cause overdose.'),
('NAP 413 · Applied Pharmacology I', 'Which IV fluid is described as a balanced crystalloid containing sodium, potassium, calcium, chloride and lactate?', '["0.9% sodium chloride", "5% dextrose", "Mannitol", "Hartmann''s solution (compound sodium lactate)"]'::jsonb, 3, '✔ Hartmann''s solution (compound sodium lactate): Its lactate is converted to bicarbonate in the liver, so it is alkalinising.

Why the other options are wrong:
✘ 5% dextrose: This contains only glucose and water.
✘ 0.9% sodium chloride: This contains only sodium and chloride.
✘ Mannitol: This is an osmotic diuretic.'),
('NAP 413 · Applied Pharmacology I', 'Why is 5% dextrose not used for resuscitation of a bleeding patient?', '["It contains too much sodium", "It is too thick to infuse", "It is a colloid", "The glucose is used up, leaving free water that spreads into all body compartments and may cause hyponatraemia"]'::jsonb, 3, '✔ The glucose is used up, leaving free water that spreads into all body compartments and may cause hyponatraemia: Isotonic crystalloids or blood are used for resuscitation.

Why the other options are wrong:
✘ It is too thick to infuse: It flows easily.
✘ It contains too much sodium: It contains no sodium.
✘ It is a colloid: It is a crystalloid.'),
('NAP 413 · Applied Pharmacology I', 'Mannitol is given intravenously mainly to', '["Reduce raised intracranial or intraocular pressure by drawing water out osmotically", "Provide nutrition", "Replace blood loss", "Treat hypoglycaemia"]'::jsonb, 0, '✔ Reduce raised intracranial or intraocular pressure by drawing water out osmotically: It is an osmotic diuretic that is filtered but not reabsorbed.

Why the other options are wrong:
✘ Treat hypoglycaemia: It does not raise blood sugar.
✘ Replace blood loss: It is not a volume replacement.
✘ Provide nutrition: It is not a nutrient.'),
('NAP 413 · Applied Pharmacology I', 'Which is a complication of IV therapy, especially in children and patients with heart failure?', '["Improved cardiac function", "Hypovolaemia from slow infusion only", "Weight loss", "Circulatory overload with pulmonary oedema"]'::jsonb, 3, '✔ Circulatory overload with pulmonary oedema: Careful rates, pumps and fluid balance charts prevent it.

Why the other options are wrong:
✘ Hypovolaemia from slow infusion only: Overload is the key risk with fast infusion.
✘ Improved cardiac function: Overload worsens heart function.
✘ Weight loss: Fluid overload causes weight gain.'),
('GSM 410 · Applied Microbiology', 'The difference between an antiseptic and a disinfectant is that', '["An antiseptic kills spores, while a disinfectant does not", "Disinfectants are taken by mouth", "They are exactly the same", "An antiseptic is used on living tissue, while a disinfectant is used on non-living objects"]'::jsonb, 3, '✔ An antiseptic is used on living tissue, while a disinfectant is used on non-living objects: The same chemical may be an antiseptic at low strength and a disinfectant at higher strength.

Why the other options are wrong:
✘ An antiseptic kills spores, while a disinfectant does not: Sterilisation is what kills spores reliably.
✘ They are exactly the same: They differ in where they are used.
✘ Disinfectants are taken by mouth: Chemotherapeutic agents are taken by mouth.'),
('GSM 410 · Applied Microbiology', 'Sterilisation means', '["Washing with soap and water only", "Killing most organisms on surfaces but not spores", "Killing all micro-organisms, including bacterial spores", "Reducing micro-organisms on skin"]'::jsonb, 2, '✔ Killing all micro-organisms, including bacterial spores: Steam, dry heat, ethylene oxide and radiation are examples.

Why the other options are wrong:
✘ Reducing micro-organisms on skin: This is antisepsis.
✘ Killing most organisms on surfaces but not spores: This is disinfection.
✘ Washing with soap and water only: This is cleaning.'),
('GSM 410 · Applied Microbiology', 'Joseph Lister reduced surgical infection in the 1860s by introducing', '["Ether anaesthesia", "Carbolic acid (phenol) antisepsis", "Penicillin", "Gloves only"]'::jsonb, 1, '✔ Carbolic acid (phenol) antisepsis: Semmelweis earlier reduced puerperal fever with hand washing.

Why the other options are wrong:
✘ Penicillin: Penicillin was discovered by Fleming in 1928.
✘ Ether anaesthesia: Morton demonstrated ether.
✘ Gloves only: Lister used carbolic acid.'),
('GSM 410 · Applied Microbiology', 'Alcohol hand rubs and skin preparations are most effective at a concentration of about', '["10%", "5%", "60–90% (70%)", "100% (absolute alcohol)"]'::jsonb, 2, '✔ 60–90% (70%): Some water is needed to denature microbial proteins. Higher concentrations evaporate too quickly.

Why the other options are wrong:
✘ 10%: This is too weak.
✘ 100% (absolute alcohol): Absolute alcohol is less effective.
✘ 5%: This is too weak.'),
('GSM 410 · Applied Microbiology', 'Why must alcohol-based skin preparation be allowed to dry before diathermy is used?', '["It is only a cosmetic issue", "Wet alcohol stops diathermy working", "Alcohol is flammable and pooled or wet preparation can ignite and burn the patient", "Dry alcohol becomes more effective as an anaesthetic"]'::jsonb, 2, '✔ Alcohol is flammable and pooled or wet preparation can ignite and burn the patient: Prevent pooling under drapes.

Why the other options are wrong:
✘ Wet alcohol stops diathermy working: The danger is fire.
✘ Dry alcohol becomes more effective as an anaesthetic: This is not the reason.
✘ It is only a cosmetic issue: It is a fire hazard.'),
('GSM 410 · Applied Microbiology', 'Chlorhexidine gluconate is widely used for', '["Drinking-water purification", "Surgical hand scrub, skin preparation, mouthwash and wound cleansing", "Sterilising endoscopes alone", "Treating malaria"]'::jsonb, 1, '✔ Surgical hand scrub, skin preparation, mouthwash and wound cleansing: It has a persistent action on the skin.

Why the other options are wrong:
✘ Sterilising endoscopes alone: Glutaraldehyde or other high-level disinfectants are used for endoscopes.
✘ Treating malaria: It is an antiseptic.
✘ Drinking-water purification: Chlorine tablets are used.'),
('GSM 410 · Applied Microbiology', 'Glutaraldehyde (Cidex) is mainly used for', '["High-level disinfection or chemical sterilisation of heat-sensitive instruments such as endoscopes", "Skin preparation before surgery", "Mouthwash", "Treating wounds directly"]'::jsonb, 0, '✔ High-level disinfection or chemical sterilisation of heat-sensitive instruments such as endoscopes: It is irritant, so ventilation and PPE are needed.

Why the other options are wrong:
✘ Skin preparation before surgery: It is too irritant for skin.
✘ Mouthwash: It is toxic.
✘ Treating wounds directly: It damages tissue.'),
('GSM 410 · Applied Microbiology', 'Sodium hypochlorite (bleach) at 0.5% is used for', '["Eye drops", "Oral rehydration", "Disinfecting blood and body fluid spills", "Skin preparation before surgery"]'::jsonb, 2, '✔ Disinfecting blood and body fluid spills: It is a strong oxidant, inactivated by organic matter, and corrodes metal.

Why the other options are wrong:
✘ Skin preparation before surgery: It is too irritant for routine skin prep.
✘ Eye drops: It would damage the eye.
✘ Oral rehydration: It is toxic if swallowed.'),
('GSM 410 · Applied Microbiology', 'The use of hydrogen peroxide on wounds is controversial because it', '["Can damage newly forming healing tissue as well as bacteria", "Causes malignant hyperthermia", "Is too expensive", "Has no antibacterial action"]'::jsonb, 0, '✔ Can damage newly forming healing tissue as well as bacteria: It is bactericidal and foams, but routine wound use is discouraged.

Why the other options are wrong:
✘ Has no antibacterial action: It is antibacterial.
✘ Is too expensive: Cost is not the main concern.
✘ Causes malignant hyperthermia: This is unrelated.'),
('GSM 410 · Applied Microbiology', 'A patient says they are allergic to seafood. Regarding povidone-iodine skin preparation, the nurse should know that', '["Seafood allergy is not a reason to avoid iodine antiseptics; only a true iodine or povidone allergy is", "Povidone-iodine must always be avoided in seafood allergy", "Seafood allergy means the patient cannot have any surgery", "Iodine is the cause of all seafood allergy"]'::jsonb, 0, '✔ Seafood allergy is not a reason to avoid iodine antiseptics; only a true iodine or povidone allergy is: Seafood allergy is to fish or shellfish proteins, not iodine.

Why the other options are wrong:
✘ Povidone-iodine must always be avoided in seafood allergy: This is a common myth.
✘ Seafood allergy means the patient cannot have any surgery: This is not true.
✘ Iodine is the cause of all seafood allergy: The proteins cause it.'),
('GSM 410 · Applied Microbiology', 'Nosocomial (hospital-acquired) infections are', '["Infections not present or incubating on admission that are acquired in hospital", "Only viral infections", "Infections present at birth", "Infections the patient brought from home"]'::jsonb, 0, '✔ Infections not present or incubating on admission that are acquired in hospital: They are often caused by resistant, virulent organisms.

Why the other options are wrong:
✘ Infections the patient brought from home: These are community-acquired.
✘ Only viral infections: They may be bacterial, viral or fungal.
✘ Infections present at birth: These are congenital.'),
('GSM 410 · Applied Microbiology', 'Phenol-based disinfectants such as cresol (Lysol) are mainly used on', '["Floors, sanitary ware and excreta, not on skin", "Drinking water", "Open wounds", "The eyes"]'::jsonb, 0, '✔ Floors, sanitary ware and excreta, not on skin: They can burn and blister skin.

Why the other options are wrong:
✘ The eyes: They would damage the eyes.
✘ Open wounds: They damage tissue.
✘ Drinking water: They are toxic.'),
('GSB 410 · Applied Behavioural Science', 'Tolerance in substance use means', '["A withdrawal syndrome", "Being able to stop the drug easily", "Needing increasingly larger or more frequent doses to get the same effect", "Having an allergy to the drug"]'::jsonb, 2, '✔ Needing increasingly larger or more frequent doses to get the same effect: Tolerance promotes physical dependence.

Why the other options are wrong:
✘ Being able to stop the drug easily: This is not tolerance.
✘ Having an allergy to the drug: This is not tolerance.
✘ A withdrawal syndrome: Withdrawal follows stopping the drug.'),
('GSB 410 · Applied Behavioural Science', 'Physical dependence is shown by', '["A withdrawal syndrome when the drug is stopped, usually with effects opposite to the drug''s actions", "Never using the drug", "Taking the drug only as prescribed", "Enjoying the drug socially only"]'::jsonb, 0, '✔ A withdrawal syndrome when the drug is stopped, usually with effects opposite to the drug''s actions: Psychological dependence is craving and compulsive drug-seeking.

Why the other options are wrong:
✘ Enjoying the drug socially only: This is not dependence.
✘ Never using the drug: This is abstinence.
✘ Taking the drug only as prescribed: This is appropriate use.'),
('GSB 410 · Applied Behavioural Science', 'According to national data, past-year drug use among Nigerians aged 15–64 is about', '["14.4% (about 14.3 million people), nearly three times the global average", "Lower than the global average", "50%", "0.1%"]'::jsonb, 0, '✔ 14.4% (about 14.3 million people), nearly three times the global average: Use is highest at 25–39 years and poly-drug use is common.

Why the other options are wrong:
✘ 0.1%: This greatly underestimates it.
✘ 50%: This overestimates it.
✘ Lower than the global average: It is much higher.'),
('GSB 410 · Applied Behavioural Science', 'Disulfiram (Antabuse) helps alcohol dependence by', '["Curing liver cirrhosis", "Making alcohol taste better", "Causing an unpleasant reaction (flushing, nausea, palpitations) if alcohol is taken", "Reversing alcohol intoxication"]'::jsonb, 2, '✔ Causing an unpleasant reaction (flushing, nausea, palpitations) if alcohol is taken: It blocks acetaldehyde breakdown.

Why the other options are wrong:
✘ Making alcohol taste better: This is not the mechanism.
✘ Reversing alcohol intoxication: It does not reverse intoxication.
✘ Curing liver cirrhosis: It does not cure cirrhosis.'),
('GSB 410 · Applied Behavioural Science', 'Thiamine is given during alcohol detoxification to prevent', '["Hypertension", "Wernicke''s encephalopathy and Korsakoff''s syndrome", "Malignant hyperthermia", "Hepatitis B"]'::jsonb, 1, '✔ Wernicke''s encephalopathy and Korsakoff''s syndrome: Thiamine should be given before glucose in malnourished heavy drinkers.

Why the other options are wrong:
✘ Hypertension: This is not the purpose.
✘ Hepatitis B: Vaccination prevents hepatitis B.
✘ Malignant hyperthermia: This is unrelated.'),
('GSB 410 · Applied Behavioural Science', 'Which drug class is used to manage alcohol withdrawal and prevent delirium tremens?', '["A reducing course of long-acting benzodiazepines such as chlordiazepoxide or diazepam", "Opioids", "Antibiotics", "Stimulants"]'::jsonb, 0, '✔ A reducing course of long-acting benzodiazepines such as chlordiazepoxide or diazepam: They prevent withdrawal seizures and delirium tremens.

Why the other options are wrong:
✘ Opioids: These are not used for alcohol withdrawal.
✘ Stimulants: These would worsen symptoms.
✘ Antibiotics: These do not treat withdrawal.'),
('GSB 410 · Applied Behavioural Science', 'Inhalant (solvent) abuse by "huffing" or "bagging" is especially dangerous because it can cause', '["Sudden death from cardiac arrhythmia or suffocation", "Improved memory", "Weight gain only", "Pinpoint pupils and constipation"]'::jsonb, 0, '✔ Sudden death from cardiac arrhythmia or suffocation: Inhalants are cheap and legal, so they are used by poor and young people.

Why the other options are wrong:
✘ Pinpoint pupils and constipation: These are opioid effects.
✘ Improved memory: Inhalants damage the brain.
✘ Weight gain only: This is not the main danger.'),
('GSB 410 · Applied Behavioural Science', 'Cocaine and amphetamine intoxication typically causes', '["Deep sleep", "Euphoria, dilated pupils, tachycardia, hypertension, paranoia and risk of arrhythmia or MI", "Bradycardia and hypothermia", "Pinpoint pupils and slow breathing"]'::jsonb, 1, '✔ Euphoria, dilated pupils, tachycardia, hypertension, paranoia and risk of arrhythmia or MI: Agitation is treated with benzodiazepines.

Why the other options are wrong:
✘ Pinpoint pupils and slow breathing: These suggest opioids.
✘ Bradycardia and hypothermia: Stimulants cause tachycardia and hyperthermia.
✘ Deep sleep: Stimulants cause wakefulness.'),
('GSB 410 · Applied Behavioural Science', 'Amotivational syndrome (apathy and lack of drive) is associated with long-term use of', '["Caffeine", "Paracetamol", "Nicotine only", "Cannabis"]'::jsonb, 3, '✔ Cannabis: Cannabis can also cause anxiety, paranoia and psychosis.

Why the other options are wrong:
✘ Caffeine: Caffeine is a mild stimulant.
✘ Nicotine only: This is not the classic association.
✘ Paracetamol: This is unrelated.'),
('GSB 410 · Applied Behavioural Science', 'Harm reduction in substance use means', '["Reducing the health and social harms of drug use without insisting on immediate abstinence", "Refusing treatment until the person stops completely", "Encouraging people to start using drugs", "Punishing all drug users"]'::jsonb, 0, '✔ Reducing the health and social harms of drug use without insisting on immediate abstinence: Examples include needle and syringe programmes and opioid maintenance therapy.

Why the other options are wrong:
✘ Punishing all drug users: This is not harm reduction.
✘ Refusing treatment until the person stops completely: Harm reduction accepts continued use while reducing risk.
✘ Encouraging people to start using drugs: It does not encourage use.'),
('GSB 410 · Applied Behavioural Science', 'A heavy drinker having surgery may need more anaesthetic and should be watched after surgery for', '["Guaranteed fast recovery", "Reduced anaesthetic requirement in every case", "Pinpoint pupils from alcohol", "Alcohol withdrawal, including delirium tremens"]'::jsonb, 3, '✔ Alcohol withdrawal, including delirium tremens: Chronic alcohol use causes cross-tolerance with anaesthetic drugs.

Why the other options are wrong:
✘ Reduced anaesthetic requirement in every case: Chronic heavy use usually increases requirements.
✘ Pinpoint pupils from alcohol: This is not typical.
✘ Guaranteed fast recovery: Withdrawal and liver disease may complicate recovery.'),
('GSB 410 · Applied Behavioural Science', 'Gordon Allport defined personality as', '["Behaviour learned only from punishment", "A fixed pattern that never changes", "The dynamic organisation within the individual of the psychophysical systems that determine their unique adjustment to the environment", "The total of a person''s physical appearance"]'::jsonb, 2, '✔ The dynamic organisation within the individual of the psychophysical systems that determine their unique adjustment to the environment: Allport is also linked with trait theory.

Why the other options are wrong:
✘ The total of a person''s physical appearance: Appearance is not personality.
✘ Behaviour learned only from punishment: This is a narrow behavioural view.
✘ A fixed pattern that never changes: Allport described personality as dynamic.'),
('GSB 410 · Applied Behavioural Science', 'In Freud''s psychoanalytic theory, the part of personality governed by the pleasure principle is the', '["Ego", "Id", "Superego", "Self-actualisation"]'::jsonb, 1, '✔ Id: The ego follows the reality principle and the superego the moral principle.

Why the other options are wrong:
✘ Ego: The ego follows the reality principle.
✘ Superego: The superego is the moral conscience.
✘ Self-actualisation: This is a humanistic concept.'),
('GSB 410 · Applied Behavioural Science', 'The correct order of Maslow''s hierarchy of needs, from the base, is', '["Safety, physiological, esteem, love, self-actualisation", "Esteem, love, safety, physiological, self-actualisation", "Physiological, safety, love and belonging, esteem, self-actualisation", "Self-actualisation, esteem, safety, physiological, love"]'::jsonb, 2, '✔ Physiological, safety, love and belonging, esteem, self-actualisation: Lower needs must usually be met before higher ones.

Why the other options are wrong:
✘ Self-actualisation, esteem, safety, physiological, love: This is incorrect.
✘ Safety, physiological, esteem, love, self-actualisation: Physiological needs come first.
✘ Esteem, love, safety, physiological, self-actualisation: This is incorrect.'),
('GSB 410 · Applied Behavioural Science', 'The first and most important social institution in personality development is the', '["Family", "Economy", "Mass media", "State"]'::jsonb, 0, '✔ Family: It provides emotional security, values, language and early social behaviour.

Why the other options are wrong:
✘ State: The state is important but comes later in influence.
✘ Mass media: The media is a modern influence but not the first.
✘ Economy: The economy influences personality later.'),
('GSB 410 · Applied Behavioural Science', 'In the Health Belief Model, a person is more likely to take health action when they believe they are', '["Facing very high barriers", "Susceptible to a serious condition, that action has benefits, and that barriers are low", "Unable to do anything about it", "Not at risk of the condition"]'::jsonb, 1, '✔ Susceptible to a serious condition, that action has benefits, and that barriers are low: Cues to action and self-efficacy also matter.

Why the other options are wrong:
✘ Not at risk of the condition: Low perceived susceptibility reduces action.
✘ Unable to do anything about it: Low self-efficacy reduces action.
✘ Facing very high barriers: High barriers reduce action.'),
('GSB 410 · Applied Behavioural Science', 'In Andersen''s model of health service use, income, insurance and distance to a facility are', '["Enabling factors", "Unrelated factors", "Predisposing factors", "Need factors"]'::jsonb, 0, '✔ Enabling factors: Predisposing factors include age and beliefs; need factors relate to illness.

Why the other options are wrong:
✘ Predisposing factors: These include demographics and beliefs.
✘ Need factors: These relate to the illness itself.
✘ Unrelated factors: They strongly affect service use.'),
('NAP 413 · Applied Pharmacology I', 'The Nigerian National Drug Policy was first introduced in', '["1990, by the Federal Ministry of Health", "1846", "2020", "1960"]'::jsonb, 0, '✔ 1990, by the Federal Ministry of Health: It has been revised since and covers both public and private sectors.

Why the other options are wrong:
✘ 1960: This was independence, not the drug policy.
✘ 2020: This is the year of the 7th Essential Medicines List.
✘ 1846: This is the year of the ether demonstration.'),
('NAP 413 · Applied Pharmacology I', 'The Nigerian agency responsible for registering drugs and fighting counterfeit medicines is', '["NANNM", "WHO", "NAFDAC (National Agency for Food and Drug Administration and Control)", "NMCN"]'::jsonb, 2, '✔ NAFDAC (National Agency for Food and Drug Administration and Control): The Pharmacists Council of Nigeria regulates pharmacy practice.

Why the other options are wrong:
✘ NMCN: NMCN regulates nursing and midwifery.
✘ NANNM: NANNM is the nurses'' association.
✘ WHO: WHO is an international body.'),
('NAP 413 · Applied Pharmacology I', 'The Bamako Initiative was launched in 1987 by', '["NAFDAC and the NMCN", "WHO and UNICEF, to improve access to essential drugs and primary health care in Sub-Saharan Africa", "The Red Cross", "The World Bank alone"]'::jsonb, 1, '✔ WHO and UNICEF, to improve access to essential drugs and primary health care in Sub-Saharan Africa: It is named after Bamako, Mali.

Why the other options are wrong:
✘ NAFDAC and the NMCN: These are Nigerian bodies.
✘ The World Bank alone: WHO and UNICEF launched it.
✘ The Red Cross: This is not correct.'),
('NAP 413 · Applied Pharmacology I', 'The core strategy of the Bamako Initiative is', '["Closing primary health centres", "A drug revolving fund, where small user fees are used to restock medicines", "Free drugs paid for entirely by foreign donors forever", "Importing only branded drugs"]'::jsonb, 1, '✔ A drug revolving fund, where small user fees are used to restock medicines: Communities help manage the funds.

Why the other options are wrong:
✘ Free drugs paid for entirely by foreign donors forever: The aim was sustainable community financing.
✘ Closing primary health centres: It aimed to strengthen them.
✘ Importing only branded drugs: It promotes essential generic medicines.'),
('NAP 413 · Applied Pharmacology I', 'A limitation of the Bamako Initiative''s revolving fund is that', '["It has no effect on drug availability", "It always increases stock-outs", "User fees can be unaffordable for the very poor, and funds may be poorly managed", "It removes community involvement"]'::jsonb, 2, '✔ User fees can be unaffordable for the very poor, and funds may be poorly managed: Supervision and exemption schemes are needed.

Why the other options are wrong:
✘ It always increases stock-outs: It usually reduces stock-outs.
✘ It removes community involvement: It encourages community involvement.
✘ It has no effect on drug availability: It usually improves availability.'),
('NAP 413 · Applied Pharmacology I', 'Essential medicines are selected mainly on the basis of', '["Being the newest drugs on the market", "Disease prevalence and public-health relevance, proven efficacy and safety, and comparative cost-effectiveness", "Brand popularity and advertising", "The highest price"]'::jsonb, 1, '✔ Disease prevalence and public-health relevance, proven efficacy and safety, and comparative cost-effectiveness: They should be available at all times in adequate amounts and suitable forms.

Why the other options are wrong:
✘ Brand popularity and advertising: These are not selection criteria.
✘ Being the newest drugs on the market: New drugs are not automatically essential.
✘ The highest price: Cost-effectiveness matters, not high price.'),
('NAP 413 · Applied Pharmacology I', 'The current Nigeria Essential Medicines List (2020) is the', '["7th edition, published by the Federal Ministry of Health", "1st edition", "12th edition", "3rd edition"]'::jsonb, 0, '✔ 7th edition, published by the Federal Ministry of Health: The first edition was in 1989.

Why the other options are wrong:
✘ 1st edition: The first edition was in 1989.
✘ 3rd edition: This is not correct.
✘ 12th edition: This is not correct.'),
('NAP 413 · Applied Pharmacology I', 'In the Nigeria Essential Medicines List, medicines on the complementary (restricted) list should be prescribed', '["By anyone, without restriction", "Only by patent medicine vendors", "Never", "Only by specialists after thorough assessment of the patient"]'::jsonb, 3, '✔ Only by specialists after thorough assessment of the patient: The core list covers basic priority needs.

Why the other options are wrong:
✘ By anyone, without restriction: They are restricted.
✘ Only by patent medicine vendors: This is not correct.
✘ Never: They are prescribed by specialists.'),
('NAP 413 · Applied Pharmacology I', 'Which anaesthetic medicine is included in section 1 of the Nigeria Essential Medicines List for spinal anaesthesia?', '["Bupivacaine 0.5% (heavy, with glucose)", "Ether", "Chloroform", "Cocaine 10%"]'::jsonb, 0, '✔ Bupivacaine 0.5% (heavy, with glucose): The list also includes lidocaine, ketamine, propofol, halothane, isoflurane, sevoflurane and the main muscle relaxants.

Why the other options are wrong:
✘ Cocaine 10%: Cocaine is not on the list for spinal use.
✘ Ether: Ether is not on the current list.
✘ Chloroform: Chloroform is no longer used.'),
('NAP 413 · Applied Pharmacology I', 'Which is a key role of the nurse in national drug policy?', '["Changing prescriptions without authority", "Correct drug administration, storage and stock control, patient education and reporting adverse drug reactions", "Selling drugs privately from hospital stock", "Manufacturing drugs in the ward"]'::jsonb, 1, '✔ Correct drug administration, storage and stock control, patient education and reporting adverse drug reactions: Nurses also report suspected fake drugs.

Why the other options are wrong:
✘ Manufacturing drugs in the ward: Manufacturing is not a nursing role.
✘ Changing prescriptions without authority: This is outside the nurse''s role.
✘ Selling drugs privately from hospital stock: This is illegal.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Anaesthesia & Pharmacology Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'anaes'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'anaes' and y.q = d.q
 );

select count(*) as anaes_anaes_pharm_notes_questions
  from public.questions
 where programme = 'anaes' and source = 'Anaesthesia & Pharmacology Notes (Dec 2026)';

commit;
