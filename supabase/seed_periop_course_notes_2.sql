-- Perioperative Nursing: Course Notes II practice questions (laser, nanotechnology, radiation, drains and chest drainage, circumcision, MVA, cleft and maxillofacial surgery, oral tumours, ENT operations, nursing theories, GSE 420 ethico-legal issues)
-- (197 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative Nursing app sees these.
--   GSE 420 · Ethico-legal Aspects: 31
--   GSO 410 · Occupational Health & Ergonomics: 11
--   PON 413 · Principles & Practice of Perioperative Nursing: 50
--   PON 415 · Otorhinolaryngology (ENT): 24
--   PON 416 · General Surgery: 9
--   PON 417 · Maxillofacial Surgery: 24
--   PON 421 · Obstetric & Gynaecological Surgery: 10
--   PON 423 · Cardiothoracic Surgery: 13
--   PON 423 · Paediatric Surgery: 11
--   PON 423 · Urology: 14
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 413 · Principles & Practice of Perioperative Nursing', 'LASER stands for', '["Light Amplification by Stimulated Emission of Radiation", "Light Absorption by Simple Emission of Rays", "Low-level Amplified Spectrum of Electromagnetic Radiation", "Linear Amplified Surgical Energy Ray"]'::jsonb, 0, '✔ Light Amplification by Stimulated Emission of Radiation: Laser light is monochromatic, coherent and collimated.

Why the other options are wrong:
✘ Light Absorption by Simple Emission of Rays: Not correct.
✘ Linear Amplified Surgical Energy Ray: Not correct.
✘ Low-level Amplified Spectrum of Electromagnetic Radiation: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which property describes laser light having a single wavelength?', '["Monochromatic", "Coherent", "Collimated", "Diffuse"]'::jsonb, 0, '✔ Monochromatic: Coherent means the waves are in step; collimated means the beam is parallel.

Why the other options are wrong:
✘ Coherent: Waves in step.
✘ Collimated: Parallel beam.
✘ Diffuse: Ordinary light scatters.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The first working laser, built by Theodore Maiman in 1960, was a', '["CO₂ laser", "Ruby laser", "Excimer laser", "Argon laser"]'::jsonb, 1, '✔ Ruby laser: Einstein described stimulated emission in 1917.

Why the other options are wrong:
✘ CO₂ laser: Developed later.
✘ Argon laser: Developed later.
✘ Excimer laser: Developed much later.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The CO₂ laser is absorbed mainly by', '["Melanin only", "Water in tissue, making it ideal for precise, shallow cutting and vaporisation", "Bone mineral", "Haemoglobin only"]'::jsonb, 1, '✔ Water in tissue, making it ideal for precise, shallow cutting and vaporisation: Common in skin, laryngeal and cervical surgery.

Why the other options are wrong:
✘ Haemoglobin only: Argon and KTP are absorbed by haemoglobin.
✘ Bone mineral: Not the main target.
✘ Melanin only: Argon targets pigment.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The laser that penetrates deepest into tissue and is used for airway tumours and prostate surgery is', '["Argon", "Excimer", "Nd:YAG", "CO₂"]'::jsonb, 2, '✔ Nd:YAG: It coagulates deeply; take extra care with airway fire risk.

Why the other options are wrong:
✘ CO₂: Shallow.
✘ Excimer: Very superficial (cornea).
✘ Argon: Superficial.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The argon laser is especially useful in eye surgery and port-wine stains because it is absorbed by', '["Bone", "Haemoglobin and melanin (pigment)", "Fat", "Water only"]'::jsonb, 1, '✔ Haemoglobin and melanin (pigment): It targets blood vessels and pigmented tissue.

Why the other options are wrong:
✘ Water only: That is CO₂.
✘ Bone: Not correct.
✘ Fat: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The Holmium:YAG laser is commonly used for', '["Skin tattoo removal only", "Breaking up urinary stones (laser lithotripsy) and enucleating the prostate", "Retinal photocoagulation", "Corneal reshaping"]'::jsonb, 1, '✔ Breaking up urinary stones (laser lithotripsy) and enucleating the prostate: It is absorbed by water and delivered through fine fibres.

Why the other options are wrong:
✘ Skin tattoo removal only: Not its main use.
✘ Retinal photocoagulation: Argon is typical.
✘ Corneal reshaping: Excimer is used.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In photodynamic therapy, the laser', '["Activates a light-sensitive drug that has collected in cancer cells, destroying them selectively", "Cuts out the tumour directly with a scalpel", "Delivers radiation particles", "Freezes the tumour"]'::jsonb, 0, '✔ Activates a light-sensitive drug that has collected in cancer cells, destroying them selectively: Patients must avoid bright light afterwards.

Why the other options are wrong:
✘ Cuts out the tumour directly with a scalpel: Not PDT.
✘ Freezes the tumour: That is cryotherapy.
✘ Delivers radiation particles: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The MOST important protective measure for staff during laser surgery is', '["Wearing wavelength-specific protective eyewear", "Standing behind the surgeon only", "Wearing sunglasses of any type", "Wearing two pairs of gloves"]'::jsonb, 0, '✔ Wearing wavelength-specific protective eyewear: Eyewear must match the laser in use; the patient''s eyes are also protected.

Why the other options are wrong:
✘ Wearing sunglasses of any type: Must be specific to the wavelength.
✘ Standing behind the surgeon only: Reflected beams can still injure.
✘ Wearing two pairs of gloves: Does not protect the eyes.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Instruments used near a laser beam should be', '["Wet with alcohol", "Highly polished mirrors", "Matte or anodised (non-reflective)", "Plastic only"]'::jsonb, 2, '✔ Matte or anodised (non-reflective): Shiny surfaces reflect the beam and can burn tissue or eyes.

Why the other options are wrong:
✘ Highly polished mirrors: Reflect the beam.
✘ Plastic only: Not necessary and may melt.
✘ Wet with alcohol: Fire risk.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'During laser surgery on the airway, the endotracheal tube cuff should be filled with', '["Air only", "Saline (often dyed) instead of air", "Alcohol", "Oxygen"]'::jsonb, 1, '✔ Saline (often dyed) instead of air: A punctured cuff then shows and the saline helps prevent fire.

Why the other options are wrong:
✘ Oxygen: Increases fire risk.
✘ Air only: Less protective.
✘ Alcohol: Flammable.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The three elements of the fire triangle in theatre are', '["Patient, surgeon and nurse", "Heat, water and air", "Oxygen, nitrogen and carbon dioxide", "Ignition source, fuel and oxidiser"]'::jsonb, 3, '✔ Ignition source, fuel and oxidiser: Remove any one to prevent fire.

Why the other options are wrong:
✘ Heat, water and air: Water is not fuel.
✘ Patient, surgeon and nurse: Not the triad.
✘ Oxygen, nitrogen and carbon dioxide: Not the triad.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The FIRST action if an airway fire occurs during laser surgery is to', '["Increase oxygen to support the patient", "Leave the tube in and call maintenance", "Stop the laser, remove the endotracheal tube and stop gas flow, then pour saline into the airway", "Continue the operation quickly"]'::jsonb, 2, '✔ Stop the laser, remove the endotracheal tube and stop gas flow, then pour saline into the airway: Then re-establish the airway and assess damage.

Why the other options are wrong:
✘ Increase oxygen to support the patient: Feeds the fire.
✘ Continue the operation quickly: Dangerous.
✘ Leave the tube in and call maintenance: Dangerous delay.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The laser plume (surgical smoke) is hazardous because it contains', '["Nothing harmful", "Pure oxygen", "Toxic chemicals, viral and cellular particles", "Only water vapour"]'::jsonb, 2, '✔ Toxic chemicals, viral and cellular particles: Use a smoke evacuator close to the site and high-filtration masks.

Why the other options are wrong:
✘ Only water vapour: Not correct.
✘ Pure oxygen: Not correct.
✘ Nothing harmful: It is harmful.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'When not actively firing, the laser should be kept on', '["Standby, with only the operator controlling the footswitch", "The floor without a cover", "Maximum power", "Ready mode at all times"]'::jsonb, 0, '✔ Standby, with only the operator controlling the footswitch: Prevents accidental firing.

Why the other options are wrong:
✘ Ready mode at all times: Risk of accidental firing.
✘ Maximum power: Dangerous.
✘ The floor without a cover: Not relevant.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which is an ADVANTAGE of laser surgery over the scalpel?', '["No training needed", "Less bleeding because the beam seals small blood vessels", "No eye hazard", "Lower equipment cost"]'::jsonb, 1, '✔ Less bleeding because the beam seals small blood vessels: Also precision and reduced infection.

Why the other options are wrong:
✘ Lower equipment cost: Lasers are expensive.
✘ No training needed: Special training is needed.
✘ No eye hazard: There is an eye hazard.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Nanotechnology works with materials measuring about', '["1 to 100 nanometres", "1 to 100 millimetres", "1 to 100 micrometres only", "1 to 100 centimetres"]'::jsonb, 0, '✔ 1 to 100 nanometres: A nanometre is one-billionth of a metre.

Why the other options are wrong:
✘ 1 to 100 millimetres: Too large.
✘ 1 to 100 centimetres: Too large.
✘ 1 to 100 micrometres only: Mostly larger than nanoscale.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Targeted delivery of chemotherapy by nanoparticles mainly aims to', '["Make the patient radioactive", "Concentrate the drug in tumour cells and reduce side effects on healthy tissue", "Replace surgery completely", "Increase the dose to all organs"]'::jsonb, 1, '✔ Concentrate the drug in tumour cells and reduce side effects on healthy tissue: It may also lower the dose needed.

Why the other options are wrong:
✘ Increase the dose to all organs: The opposite.
✘ Replace surgery completely: Not correct.
✘ Make the patient radioactive: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Nanofibres are used in surgery mainly as', '["Anaesthetic drugs", "Scaffolds that support cell growth and tissue regeneration", "Suture needles", "Electrical cables"]'::jsonb, 1, '✔ Scaffolds that support cell growth and tissue regeneration: They mimic the extracellular matrix in bone, skin and cartilage repair.

Why the other options are wrong:
✘ Suture needles: Not their main use.
✘ Anaesthetic drugs: Not correct.
✘ Electrical cables: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Nanocoatings on implants such as joint replacements help by', '["Preventing bacterial adhesion and biofilm, and improving integration with tissue", "Dissolving the implant quickly", "Increasing implant weight", "Making implants radioactive"]'::jsonb, 0, '✔ Preventing bacterial adhesion and biofilm, and improving integration with tissue: This lowers implant infection.

Why the other options are wrong:
✘ Making implants radioactive: Not correct.
✘ Dissolving the implant quickly: Not correct.
✘ Increasing implant weight: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A major ethical concern about nanotechnology in surgery is', '["It cannot be used in humans", "Possible toxicity and unknown long-term effects, and unequal access due to cost", "It has no risks", "It is always cheaper than ordinary care"]'::jsonb, 1, '✔ Possible toxicity and unknown long-term effects, and unequal access due to cost: Responsible research and regulation are needed.

Why the other options are wrong:
✘ It is always cheaper than ordinary care: Often more expensive.
✘ It has no risks: Not correct.
✘ It cannot be used in humans: It is used in some products.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Nanorobots in surgery are currently', '["Largely experimental, with potential for targeted drug delivery and micro-procedures", "Large robots like the da Vinci system", "Banned worldwide", "Used in every theatre in Nigeria"]'::jsonb, 0, '✔ Largely experimental, with potential for targeted drug delivery and micro-procedures: They are not yet routine.

Why the other options are wrong:
✘ Used in every theatre in Nigeria: Not correct.
✘ Large robots like the da Vinci system: Different.
✘ Banned worldwide: Not correct.'),
('PON 416 · General Surgery', 'A Penrose drain is an example of', '["An underwater seal drain", "A closed suction drain", "An open, passive drain", "A T-tube"]'::jsonb, 2, '✔ An open, passive drain: It drains by gravity and capillary action into dressings; infection risk is higher.

Why the other options are wrong:
✘ A closed suction drain: Jackson-Pratt is closed suction.
✘ An underwater seal drain: Not correct.
✘ A T-tube: Bile duct drain.'),
('PON 416 · General Surgery', 'A Jackson-Pratt drain works by', '["Negative pressure created by squeezing and closing its bulb", "Positive pressure pushing air in", "An underwater seal", "Gravity only"]'::jsonb, 0, '✔ Negative pressure created by squeezing and closing its bulb: It is a closed active drain.

Why the other options are wrong:
✘ Gravity only: That is passive.
✘ Positive pressure pushing air in: Not correct.
✘ An underwater seal: Not correct.'),
('PON 416 · General Surgery', 'Closed suction drains should be emptied when they are about', '["Every 10 minutes", "Half full, then the bulb or reservoir is recompressed", "Completely full and bulging", "Never during the stay"]'::jsonb, 1, '✔ Half full, then the bulb or reservoir is recompressed: A full reservoir loses suction.

Why the other options are wrong:
✘ Completely full and bulging: Suction is lost.
✘ Never during the stay: Must be emptied and recorded.
✘ Every 10 minutes: Not necessary.'),
('PON 416 · General Surgery', 'Loss of suction in a Jackson-Pratt drain usually means', '["Normal function", "The wound has healed fully", "The bulb is not compressed or there is a leak in the system", "The patient is bleeding heavily"]'::jsonb, 2, '✔ The bulb is not compressed or there is a leak in the system: Check connections and recompress.

Why the other options are wrong:
✘ The wound has healed fully: Not necessarily.
✘ The patient is bleeding heavily: Not the cause of lost suction.
✘ Normal function: Not normal.'),
('PON 416 · General Surgery', 'A T-tube is placed in the', '["Bladder", "Stomach", "Pleural space", "Common bile duct after bile duct exploration"]'::jsonb, 3, '✔ Common bile duct after bile duct exploration: It drains bile; record volume and colour.

Why the other options are wrong:
✘ Bladder: Foley catheter.
✘ Pleural space: Chest drain.
✘ Stomach: Nasogastric tube.'),
('PON 416 · General Surgery', 'Wound drains are usually removed when drainage falls to about', '["Only when the patient is discharged", "Any amount after 1 hour", "Less than 25–50 ml in 24 hours and is serous", "500 ml per hour"]'::jsonb, 2, '✔ Less than 25–50 ml in 24 hours and is serous: Low, clear output suggests the collection risk is low.

Why the other options are wrong:
✘ 500 ml per hour: Excessive.
✘ Any amount after 1 hour: Too early.
✘ Only when the patient is discharged: Not the criterion.'),
('PON 416 · General Surgery', 'Which drain finding must be reported IMMEDIATELY?', '["Small amount of serous fluid", "Gradually decreasing output", "Bright red blood draining at more than 100 ml per hour", "Drain securely taped"]'::jsonb, 2, '✔ Bright red blood draining at more than 100 ml per hour: This suggests active bleeding.

Why the other options are wrong:
✘ Small amount of serous fluid: Expected.
✘ Gradually decreasing output: Expected.
✘ Drain securely taped: Expected.'),
('PON 416 · General Surgery', 'A sudden stop in wound drainage with swelling at the site suggests', '["Over-suction", "Normal healing in all cases", "Blockage of the drain with fluid collecting in the wound", "The patient is dehydrated only"]'::jsonb, 2, '✔ Blockage of the drain with fluid collecting in the wound: Check for kinks and report.

Why the other options are wrong:
✘ Normal healing in all cases: Not with swelling.
✘ Over-suction: Not the usual cause.
✘ The patient is dehydrated only: Not the main issue.'),
('PON 416 · General Surgery', 'Drain collection bags should be kept', '["Above the patient''s head", "On the patient''s chest", "Below the level of the insertion site", "Clamped permanently"]'::jsonb, 2, '✔ Below the level of the insertion site: This prevents backflow and infection.

Why the other options are wrong:
✘ Above the patient''s head: Causes backflow.
✘ On the patient''s chest: Causes backflow.
✘ Clamped permanently: Prevents drainage.'),
('PON 423 · Cardiothoracic Surgery', 'In an underwater seal system, the tube end in the water seal chamber is placed about', '["At the bottom of the collection bottle only", "20 cm below the water", "2 cm below the water level", "Above the water"]'::jsonb, 2, '✔ 2 cm below the water level: This lets air out but stops it entering the chest.

Why the other options are wrong:
✘ 20 cm below the water: Too much resistance.
✘ Above the water: No seal.
✘ At the bottom of the collection bottle only: Not correct.'),
('PON 423 · Cardiothoracic Surgery', 'Suction on a chest drain is usually set at about', '["+20 cm H₂O", "–200 cm H₂O", "–20 cm H₂O", "0 always"]'::jsonb, 2, '✔ –20 cm H₂O: Gentle bubbling in the suction control chamber shows suction is working.

Why the other options are wrong:
✘ –200 cm H₂O: Excessive.
✘ +20 cm H₂O: Positive pressure would collapse the lung.
✘ 0 always: Suction is often applied.'),
('PON 423 · Cardiothoracic Surgery', 'Tidaling (rise and fall of water in the water seal with breathing) shows', '["The system is patent and connected to the pleural space", "Infection", "An air leak", "Bleeding"]'::jsonb, 0, '✔ The system is patent and connected to the pleural space: Loss of tidaling may mean lung re-expansion or blockage.

Why the other options are wrong:
✘ An air leak: Bubbling shows a leak.
✘ Bleeding: Not correct.
✘ Infection: Not correct.'),
('PON 423 · Cardiothoracic Surgery', 'Continuous bubbling in the water seal chamber indicates', '["Normal suction function", "An ongoing air leak (from the lung or the system)", "Complete lung re-expansion", "Blocked tube"]'::jsonb, 1, '✔ An ongoing air leak (from the lung or the system): Check connections; report if from the patient.

Why the other options are wrong:
✘ Normal suction function: Suction bubbling is in the suction chamber.
✘ Complete lung re-expansion: Not correct.
✘ Blocked tube: A blocked tube shows no tidaling.'),
('PON 423 · Cardiothoracic Surgery', 'Vigorous bubbling in the suction control chamber', '["Indicates tamponade", "Is required for good drainage", "Shows an air leak from the lung", "Wastes water and does not increase suction; gentle bubbling is enough"]'::jsonb, 3, '✔ Wastes water and does not increase suction; gentle bubbling is enough: Reduce wall suction.

Why the other options are wrong:
✘ Is required for good drainage: Not correct.
✘ Shows an air leak from the lung: That is in the water seal.
✘ Indicates tamponade: Not correct.'),
('PON 423 · Cardiothoracic Surgery', 'If a chest drain becomes disconnected, the nurse should FIRST', '["Clamp it for 24 hours", "Leave it open and call the surgeon later", "Pull the drain out", "Clamp briefly near the patient or place the tube end in sterile water, then reconnect"]'::jsonb, 3, '✔ Clamp briefly near the patient or place the tube end in sterile water, then reconnect: Never leave it open to air.

Why the other options are wrong:
✘ Leave it open and call the surgeon later: Risk of pneumothorax.
✘ Pull the drain out: Not appropriate.
✘ Clamp it for 24 hours: Prolonged clamping risks tension pneumothorax.'),
('PON 423 · Cardiothoracic Surgery', 'Routine "milking" or stripping of chest drains is', '["Done to increase bleeding", "Required every 15 minutes", "The best way to measure output", "Not recommended unless ordered, because it creates high negative pressure that can damage tissue"]'::jsonb, 3, '✔ Not recommended unless ordered, because it creates high negative pressure that can damage tissue: Keep tubing free of kinks instead.

Why the other options are wrong:
✘ Required every 15 minutes: Not correct.
✘ The best way to measure output: Not correct.
✘ Done to increase bleeding: Not correct.'),
('PON 423 · Cardiothoracic Surgery', 'A Heimlich flutter valve is', '["A one-way valve without a water seal, used for transport or small pneumothorax", "A three-chamber system with suction", "A type of wound drain for the abdomen", "A ventilator part"]'::jsonb, 0, '✔ A one-way valve without a water seal, used for transport or small pneumothorax: Not suitable for large air leaks or cardiac surgery.

Why the other options are wrong:
✘ A three-chamber system with suction: Not correct.
✘ A type of wound drain for the abdomen: Not correct.
✘ A ventilator part: Not correct.'),
('PON 423 · Cardiothoracic Surgery', 'After cardiac surgery, a sudden fall in mediastinal drain output with falling BP and rising CVP suggests', '["Recovery", "Dehydration", "Cardiac tamponade", "Pneumothorax only"]'::jsonb, 2, '✔ Cardiac tamponade: Urgent surgical review; the drain may be blocked by clot.

Why the other options are wrong:
✘ Recovery: Not with falling BP.
✘ Pneumothorax only: Different picture.
✘ Dehydration: CVP would be low.'),
('PON 423 · Cardiothoracic Surgery', 'Mediastinal drain output of 300 ml in the first hour after cardiac surgery should be', '["Recorded only at the end of the shift", "Clamped to stop the bleeding", "Reported urgently as excessive bleeding (more than about 200 ml/h)", "Ignored as normal"]'::jsonb, 2, '✔ Reported urgently as excessive bleeding (more than about 200 ml/h): Check clotting and BP; the patient may need re-exploration.

Why the other options are wrong:
✘ Ignored as normal: Excessive.
✘ Clamped to stop the bleeding: Dangerous — causes tamponade.
✘ Recorded only at the end of the shift: Too late.'),
('PON 423 · Cardiothoracic Surgery', 'Normal intrapleural pressure at rest is about', '["+20 cm H₂O", "760 mmHg above atmosphere", "–5 cm H₂O (negative)", "+5 cm H₂O"]'::jsonb, 2, '✔ –5 cm H₂O (negative): Negative pressure keeps the lungs expanded.

Why the other options are wrong:
✘ +5 cm H₂O: Positive pressure would collapse the lung.
✘ +20 cm H₂O: Not correct.
✘ 760 mmHg above atmosphere: Not correct.'),
('PON 423 · Cardiothoracic Surgery', 'A tension pneumothorax creates', '["Increased negative pressure that expands the lung", "Better ventilation", "Positive pressure in the pleural space, collapsing the lung and shifting the mediastinum", "No pressure change"]'::jsonb, 2, '✔ Positive pressure in the pleural space, collapsing the lung and shifting the mediastinum: It is an emergency needing decompression.

Why the other options are wrong:
✘ Increased negative pressure that expands the lung: Opposite.
✘ No pressure change: Not correct.
✘ Better ventilation: Not correct.'),
('PON 423 · Cardiothoracic Surgery', 'Chest drains are removed when', '["Drainage is 500 ml/day of blood", "The patient asks", "Bubbling is continuous", "There is no air leak for 24 hours, drainage is minimal and the lung is re-expanded on X-ray"]'::jsonb, 3, '✔ There is no air leak for 24 hours, drainage is minimal and the lung is re-expanded on X-ray: Remove at end-expiration or during Valsalva and apply an occlusive dressing.

Why the other options are wrong:
✘ The patient asks: Not a criterion.
✘ Bubbling is continuous: Indicates an air leak.
✘ Drainage is 500 ml/day of blood: Too much.'),
('GSO 410 · Occupational Health & Ergonomics', 'Which of the following is an example of IONISING radiation?', '["MRI", "Visible light", "Ultrasound", "X-rays used in fluoroscopy and CT"]'::jsonb, 3, '✔ X-rays used in fluoroscopy and CT: Ionising radiation can remove electrons and damage DNA.

Why the other options are wrong:
✘ Ultrasound: Non-ionising.
✘ MRI: Non-ionising (magnetic and radio waves).
✘ Visible light: Non-ionising.'),
('GSO 410 · Occupational Health & Ergonomics', 'Radiation most often damages cells indirectly by', '["Heating the whole body to boiling", "Freezing cells", "Stopping blood flow only", "Splitting water to form free radicals that damage DNA"]'::jsonb, 3, '✔ Splitting water to form free radicals that damage DNA: Water forms most of the cell volume.

Why the other options are wrong:
✘ Heating the whole body to boiling: Not the mechanism.
✘ Freezing cells: Not correct.
✘ Stopping blood flow only: Not the mechanism.'),
('GSO 410 · Occupational Health & Ergonomics', 'Stochastic effects of radiation are those that', '["Occur by chance with no safe threshold — risk rises with dose, e.g. cancer", "Never occur at low doses", "Only occur above a high threshold, e.g. skin burns", "Are always immediate"]'::jsonb, 0, '✔ Occur by chance with no safe threshold — risk rises with dose, e.g. cancer: Severity does not depend on dose.

Why the other options are wrong:
✘ Only occur above a high threshold, e.g. skin burns: Those are deterministic.
✘ Never occur at low doses: Risk is never zero.
✘ Are always immediate: Usually years later.'),
('GSO 410 · Occupational Health & Ergonomics', 'Which is a deterministic (tissue) effect of radiation?', '["Skin erythema, hair loss or cataract after a high dose", "Cancer developing 20 years later", "No effects at all", "Inherited genetic changes"]'::jsonb, 0, '✔ Skin erythema, hair loss or cataract after a high dose: These appear above a threshold and worsen with dose.

Why the other options are wrong:
✘ Cancer developing 20 years later: Stochastic.
✘ Inherited genetic changes: Stochastic.
✘ No effects at all: Not correct.'),
('GSO 410 · Occupational Health & Ergonomics', 'The ICRP annual effective dose limit for members of the public is', '["1 mSv per year", "No limit", "100 mSv per year", "50 mSv per year"]'::jsonb, 0, '✔ 1 mSv per year: Radiation workers: 20 mSv/year averaged over 5 years, never more than 50 mSv in one year.

Why the other options are wrong:
✘ 50 mSv per year: Single-year maximum for workers.
✘ 100 mSv per year: Too high.
✘ No limit: Limits exist.'),
('GSO 410 · Occupational Health & Ergonomics', 'The three principles of radiation protection are', '["Heat, cold and light", "Speed, cost and comfort", "Time, distance and shielding", "Gloves, gown and mask"]'::jsonb, 2, '✔ Time, distance and shielding: Keep exposure as low as reasonably achievable (ALARA).

Why the other options are wrong:
✘ Speed, cost and comfort: Not correct.
✘ Gloves, gown and mask: Not radiation protection.
✘ Heat, cold and light: Not correct.'),
('GSO 410 · Occupational Health & Ergonomics', 'Lead-lined walls of an X-ray room are an example of', '["Time protection", "Equipment-mounted shielding", "Structural shielding", "Personal protective equipment"]'::jsonb, 2, '✔ Structural shielding: Equipment-mounted shielding includes lead drapes and screens; personal shielding includes aprons and thyroid collars.

Why the other options are wrong:
✘ Personal protective equipment: Not correct.
✘ Equipment-mounted shielding: Not correct.
✘ Time protection: Not correct.'),
('GSO 410 · Occupational Health & Ergonomics', 'During C-arm fluoroscopy, scatter radiation is greatest on the', '["Far end of the theatre", "Ceiling only", "Detector side", "X-ray tube side, so staff should stand on the image intensifier (detector) side"]'::jsonb, 3, '✔ X-ray tube side, so staff should stand on the image intensifier (detector) side: Also stand back and wear lead.

Why the other options are wrong:
✘ Detector side: Less scatter there.
✘ Far end of the theatre: Lowest exposure.
✘ Ceiling only: Not correct.'),
('GSO 410 · Occupational Health & Ergonomics', 'Natural background radiation comes from', '["Only mobile phones", "Only hospitals", "Cosmic rays, radioactive minerals in soil and rock (uranium, thorium, potassium), radon gas and our own bodies", "Only nuclear power plants"]'::jsonb, 2, '✔ Cosmic rays, radioactive minerals in soil and rock (uranium, thorium, potassium), radon gas and our own bodies: It is present everywhere at all times.

Why the other options are wrong:
✘ Only hospitals: Not correct.
✘ Only mobile phones: Non-ionising and minor.
✘ Only nuclear power plants: Not correct.'),
('GSO 410 · Occupational Health & Ergonomics', 'Lead aprons should be stored', '["Hung flat or on proper hangers, never folded, and checked regularly for cracks", "Folded tightly in a drawer", "Washed in a washing machine weekly", "On the floor"]'::jsonb, 0, '✔ Hung flat or on proper hangers, never folded, and checked regularly for cracks: Cracks reduce protection.

Why the other options are wrong:
✘ Folded tightly in a drawer: Causes cracks.
✘ On the floor: Damages them.
✘ Washed in a washing machine weekly: Not appropriate.'),
('GSO 410 · Occupational Health & Ergonomics', 'Early signs of acute radiation sickness after a large dose include', '["Improved appetite", "Increased white cell count only", "Nausea, vomiting, skin redness and later hair loss, infection and bleeding from marrow failure", "No symptoms at any dose"]'::jsonb, 2, '✔ Nausea, vomiting, skin redness and later hair loss, infection and bleeding from marrow failure: It can be fatal.

Why the other options are wrong:
✘ Improved appetite: Not correct.
✘ Increased white cell count only: Counts fall.
✘ No symptoms at any dose: Not correct.'),
('PON 423 · Urology', 'Circumcision is the surgical removal of the', '["Scrotum", "Prepuce (foreskin)", "Frenulum only", "Glans penis"]'::jsonb, 1, '✔ Prepuce (foreskin): From Latin circumcidere, "to cut around".

Why the other options are wrong:
✘ Glans penis: Not removed.
✘ Frenulum only: Not the definition.
✘ Scrotum: Not correct.'),
('PON 423 · Urology', 'Inability to retract the foreskin over the glans is called', '["Phimosis", "Hypospadias", "Paraphimosis", "Balanitis"]'::jsonb, 0, '✔ Phimosis: Paraphimosis is a retracted foreskin trapped behind the glans.

Why the other options are wrong:
✘ Paraphimosis: Trapped retracted foreskin.
✘ Balanitis: Inflammation of the glans.
✘ Hypospadias: Abnormal urethral opening.'),
('PON 423 · Urology', 'A retracted foreskin that cannot be returned and constricts the glans is', '["Posthitis", "Meatal stenosis", "Phimosis", "Paraphimosis, an emergency because the glans swells and blood flow is impaired"]'::jsonb, 3, '✔ Paraphimosis, an emergency because the glans swells and blood flow is impaired: Reduce it urgently; dorsal slit if needed.

Why the other options are wrong:
✘ Phimosis: Non-retractile foreskin.
✘ Posthitis: Inflammation of the foreskin.
✘ Meatal stenosis: Narrowed urethral opening.'),
('PON 423 · Urology', 'Why is circumcision contraindicated in a baby with hypospadias?', '["The baby is always premature", "Hypospadias causes bleeding disorders", "The foreskin may be needed as tissue for later repair of the urethra", "Circumcision cures hypospadias"]'::jsonb, 2, '✔ The foreskin may be needed as tissue for later repair of the urethra: Refer to a paediatric urologist.

Why the other options are wrong:
✘ Hypospadias causes bleeding disorders: Not correct.
✘ The baby is always premature: Not correct.
✘ Circumcision cures hypospadias: Not correct.'),
('PON 423 · Urology', 'Local anaesthetic for a penile block must NOT contain', '["Bupivacaine", "Lignocaine", "Saline", "Adrenaline, because the penis has end-arteries and ischaemic necrosis may occur"]'::jsonb, 3, '✔ Adrenaline, because the penis has end-arteries and ischaemic necrosis may occur: Use plain lignocaine or bupivacaine.

Why the other options are wrong:
✘ Lignocaine: Commonly used.
✘ Bupivacaine: Commonly used.
✘ Saline: Not harmful.'),
('PON 423 · Urology', 'The dorsal penile nerve block dose described for circumcision is about', '["1 ml plus 0.1 ml/kg of local anaesthetic", "Any dose given intravenously", "50 ml for all ages", "0.01 ml in total"]'::jsonb, 0, '✔ 1 ml plus 0.1 ml/kg of local anaesthetic: Placed around the dorsal nerves at the base of the penis.

Why the other options are wrong:
✘ 50 ml for all ages: Far too much.
✘ 0.01 ml in total: Too little.
✘ Any dose given intravenously: Not a block.'),
('PON 423 · Urology', 'Which circumcision device drops off by itself after about 7–10 days?', '["Mogen clamp", "Plastibell", "Gomco clamp", "Artery forceps"]'::jsonb, 1, '✔ Plastibell: A ligature tied around the plastic ring cuts off blood supply to the distal foreskin.

Why the other options are wrong:
✘ Gomco clamp: Removed at the end of the procedure.
✘ Mogen clamp: Removed at the end of the procedure.
✘ Artery forceps: Not a device left in place.'),
('PON 423 · Urology', 'Monopolar diathermy must never be used with a Gomco clamp because', '["It causes too little bleeding", "Current can be conducted through the metal clamp, causing extensive burns and even loss of the penis", "It is too expensive", "It makes the clamp rust"]'::jsonb, 1, '✔ Current can be conducted through the metal clamp, causing extensive burns and even loss of the penis: Use bipolar diathermy or ties if needed.

Why the other options are wrong:
✘ It makes the clamp rust: Not the reason.
✘ It causes too little bleeding: Not the reason.
✘ It is too expensive: Not the reason.'),
('PON 423 · Urology', 'The main advantage of the Plastibell method is', '["A low risk of bleeding", "Immediate removal of the device", "It can be used in hypospadias", "No need for any technique"]'::jsonb, 0, '✔ A low risk of bleeding: Its complications include glans necrosis or retained ring if the size is wrong.

Why the other options are wrong:
✘ Immediate removal of the device: It stays for days.
✘ No need for any technique: Skill is still required.
✘ It can be used in hypospadias: Contraindicated.'),
('PON 423 · Urology', 'Dorsal slit alone is mainly used when', '["The patient wants the best cosmetic result", "Bleeding disorder is present", "There is acute inflammation or as a first step to allow other methods", "There is no foreskin"]'::jsonb, 2, '✔ There is acute inflammation or as a first step to allow other methods: Alone it gives poor cosmesis.

Why the other options are wrong:
✘ The patient wants the best cosmetic result: Not alone.
✘ There is no foreskin: Not applicable.
✘ Bleeding disorder is present: Not the indication.'),
('PON 423 · Urology', 'A proven health benefit of male circumcision is', '["Increased risk of UTIs", "Better eyesight", "Prevention of all STIs completely", "Reduced risk of female-to-male HIV transmission"]'::jsonb, 3, '✔ Reduced risk of female-to-male HIV transmission: Also fewer UTIs in infancy and lower penile cancer risk.

Why the other options are wrong:
✘ Increased risk of UTIs: Opposite.
✘ Better eyesight: Not related.
✘ Prevention of all STIs completely: Reduces, does not prevent all.'),
('PON 423 · Urology', 'After circumcision, which finding needs urgent review?', '["Inability to pass urine or persistent bleeding", "Mild swelling on day 1", "Mild fussiness in the first hours", "Yellow crust on day 3"]'::jsonb, 0, '✔ Inability to pass urine or persistent bleeding: Ensure the child voids before discharge.

Why the other options are wrong:
✘ Mild swelling on day 1: Expected.
✘ Yellow crust on day 3: Usually healing tissue.
✘ Mild fussiness in the first hours: Expected; give analgesia.'),
('PON 423 · Urology', 'A late complication of circumcision causing a thin urinary stream is', '["Meatal stenosis", "Hydrocele", "Hypospadias", "Phimosis of the glans"]'::jsonb, 0, '✔ Meatal stenosis: Narrowing of the urethral opening, often from meatitis.

Why the other options are wrong:
✘ Hypospadias: Congenital, not a complication.
✘ Phimosis of the glans: Not correct.
✘ Hydrocele: Not typical.'),
('PON 423 · Urology', 'Skin bridges after circumcision are', '["Normal scar tissue needing no care", "Abnormal attachments between the shaft skin and glans that may need release", "Urethral fistulae", "A sign of bleeding"]'::jsonb, 1, '✔ Abnormal attachments between the shaft skin and glans that may need release: They follow healing adhesions.

Why the other options are wrong:
✘ Normal scar tissue needing no care: May need release.
✘ A sign of bleeding: Not correct.
✘ Urethral fistulae: Different complication.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Manual vacuum aspiration is suitable for uterine evacuation up to about', '["12–13 weeks of uterine size", "Only after delivery at term", "28 weeks", "40 weeks"]'::jsonb, 0, '✔ 12–13 weeks of uterine size: Beyond this other methods are used.

Why the other options are wrong:
✘ 28 weeks: Too late.
✘ 40 weeks: Not correct.
✘ Only after delivery at term: Not correct.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Compared with sharp curettage, MVA', '["Is safer, causes less bleeding and perforation, and can be done under local anaesthesia", "Always needs general anaesthesia", "Requires electricity", "Causes more blood loss"]'::jsonb, 0, '✔ Is safer, causes less bleeding and perforation, and can be done under local anaesthesia: WHO recommends vacuum aspiration over sharp curettage.

Why the other options are wrong:
✘ Always needs general anaesthesia: Usually local.
✘ Causes more blood loss: Less.
✘ Requires electricity: It is manual.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The vacuum in an MVA syringe is created by', '["Pushing the plunger forward", "Closing the valve buttons and pulling the plunger back until the plunger arms lock", "Filling it with water", "Plugging it into a wall socket"]'::jsonb, 1, '✔ Closing the valve buttons and pulling the plunger back until the plunger arms lock: Releasing the buttons applies suction.

Why the other options are wrong:
✘ Plugging it into a wall socket: It is manual.
✘ Pushing the plunger forward: Not correct.
✘ Filling it with water: Not correct.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The O-ring of the MVA syringe should be', '["Removed before use", "Cut off after each use", "Lubricated so the plunger moves smoothly and the vacuum is held", "Painted with iodine"]'::jsonb, 2, '✔ Lubricated so the plunger moves smoothly and the vacuum is held: A dry or damaged O-ring loses vacuum.

Why the other options are wrong:
✘ Removed before use: Needed for the seal.
✘ Cut off after each use: Not correct.
✘ Painted with iodine: Not correct.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The choice of MVA cannula size is guided by', '["The colour of the syringe", "The uterine size/gestation in weeks and the cervical dilatation", "The patient''s height only", "Always the largest available"]'::jsonb, 1, '✔ The uterine size/gestation in weeks and the cervical dilatation: E.g. about 8 mm for 8 weeks.

Why the other options are wrong:
✘ The patient''s height only: Not correct.
✘ Always the largest available: Risk of injury.
✘ The colour of the syringe: Not correct.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Signs that the uterus is empty during MVA include', '["Clear water in the cannula only", "Loss of vacuum always", "Red or pink foam in the cannula, a gritty feeling and the uterus contracting around the cannula", "Increasing pain only"]'::jsonb, 2, '✔ Red or pink foam in the cannula, a gritty feeling and the uterus contracting around the cannula: Then remove the cannula.

Why the other options are wrong:
✘ Clear water in the cannula only: Not the signs.
✘ Increasing pain only: Not the main sign.
✘ Loss of vacuum always: Not the sign of completion.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'After MVA the woman should receive', '["Discharge without information", "Advice to avoid all contraception", "Observation, pain relief, family planning counselling and a method, and warning signs to return", "A hysterectomy booking"]'::jsonb, 2, '✔ Observation, pain relief, family planning counselling and a method, and warning signs to return: Fertility returns within about 2 weeks.

Why the other options are wrong:
✘ Advice to avoid all contraception: Not appropriate.
✘ Discharge without information: Not appropriate.
✘ A hysterectomy booking: Not indicated.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Before uterine evacuation, a Rhesus-negative woman should', '["Avoid all injections", "Receive vitamin K", "Receive anti-D immunoglobulin as per protocol", "Receive a blood transfusion routinely"]'::jsonb, 2, '✔ Receive anti-D immunoglobulin as per protocol: Prevents sensitisation.

Why the other options are wrong:
✘ Receive vitamin K: Not relevant.
✘ Avoid all injections: Not correct.
✘ Receive a blood transfusion routinely: Not routine.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The first step in processing MVA equipment after use is to', '["Boil it without disassembly", "Throw the syringe away after one use always", "Store it unwashed in a drawer", "Aspirate water through the cannula and syringe immediately before secretions dry"]'::jsonb, 3, '✔ Aspirate water through the cannula and syringe immediately before secretions dry: Then disassemble, clean, and disinfect or sterilise.

Why the other options are wrong:
✘ Throw the syringe away after one use always: Many syringes are reusable.
✘ Store it unwashed in a drawer: Infection risk.
✘ Boil it without disassembly: Must disassemble to clean.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A paracervical block for MVA is given with', '["Ice packs only", "Lignocaine injected around the cervix", "Morphine into the uterus", "Spinal anaesthesia always"]'::jsonb, 1, '✔ Lignocaine injected around the cervix: It reduces pain from cervical dilatation and aspiration.

Why the other options are wrong:
✘ Morphine into the uterus: Not correct.
✘ Spinal anaesthesia always: Not usually required.
✘ Ice packs only: Not adequate.'),
('PON 423 · Paediatric Surgery', 'The "rule of 10s" for timing cleft lip repair includes', '["10 days old", "10 years of age", "About 10 weeks of age, 10 lb weight, Hb 10 g/dl and WBC below 10,000", "10 kg and 10 years"]'::jsonb, 2, '✔ About 10 weeks of age, 10 lb weight, Hb 10 g/dl and WBC below 10,000: These criteria help ensure safe anaesthesia.

Why the other options are wrong:
✘ 10 years of age: Too late.
✘ 10 kg and 10 years: Not correct.
✘ 10 days old: Too early.'),
('PON 423 · Paediatric Surgery', 'Cleft palate is usually repaired at about', '["Only in adulthood", "9–18 months, before speech develops", "10 years", "At birth"]'::jsonb, 1, '✔ 9–18 months, before speech develops: Early repair improves speech; later repair may help facial growth.

Why the other options are wrong:
✘ At birth: Usually too early.
✘ 10 years: Too late for speech.
✘ Only in adulthood: Too late.'),
('PON 423 · Paediatric Surgery', 'The Millard technique is used to repair', '["Tongue tie", "Hard palate fistula only", "Hypospadias", "Unilateral cleft lip by rotation–advancement"]'::jsonb, 3, '✔ Unilateral cleft lip by rotation–advancement: It gives a natural lip with less visible scarring.

Why the other options are wrong:
✘ Hard palate fistula only: Not correct.
✘ Hypospadias: Not correct.
✘ Tongue tie: Not correct.'),
('PON 423 · Paediatric Surgery', 'The Furlow double-opposing Z-plasty is a technique for', '["Circumcision", "Unilateral cleft lip", "Repairing and lengthening the soft palate", "Tonsillectomy"]'::jsonb, 2, '✔ Repairing and lengthening the soft palate: It realigns the palatal muscles.

Why the other options are wrong:
✘ Unilateral cleft lip: Millard or Tennison-Randall.
✘ Tonsillectomy: Not correct.
✘ Circumcision: Not correct.'),
('PON 423 · Paediatric Surgery', 'Special feeders such as the Haberman feeder help babies with cleft palate because they', '["Close the cleft", "Contain medicine", "Deliver milk by compression, as the baby cannot create suction", "Prevent all crying"]'::jsonb, 2, '✔ Deliver milk by compression, as the baby cannot create suction: Feed upright with frequent burping.

Why the other options are wrong:
✘ Contain medicine: Not correct.
✘ Close the cleft: Not correct.
✘ Prevent all crying: Not correct.'),
('PON 423 · Paediatric Surgery', 'After cleft palate repair, elbow splints (arm restraints) are used to', '["Stop the child putting hands or objects into the mouth and damaging the repair", "Measure blood pressure", "Keep the child warm", "Punish the child"]'::jsonb, 0, '✔ Stop the child putting hands or objects into the mouth and damaging the repair: Release one at a time regularly for skin checks and movement.

Why the other options are wrong:
✘ Measure blood pressure: Not correct.
✘ Keep the child warm: Not correct.
✘ Punish the child: Never.'),
('PON 423 · Paediatric Surgery', 'The MOST important early complication to watch for after cleft palate repair is', '["Weight gain", "Hair loss", "Airway obstruction from swelling, bleeding or the tongue falling back", "Hearing improvement"]'::jsonb, 2, '✔ Airway obstruction from swelling, bleeding or the tongue falling back: Keep suction and oxygen ready; position on the side.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Weight gain: Not a complication.
✘ Hearing improvement: Not a complication.'),
('PON 423 · Paediatric Surgery', 'A late complication of cleft palate repair causing a hole between mouth and nose is', '["Phimosis", "Pneumothorax", "Meatal stenosis", "Oronasal (palatal) fistula"]'::jsonb, 3, '✔ Oronasal (palatal) fistula: It may cause nasal regurgitation and need repair.

Why the other options are wrong:
✘ Pneumothorax: Not related.
✘ Meatal stenosis: Not related.
✘ Phimosis: Not related.'),
('PON 423 · Paediatric Surgery', 'Hypodontia is', '["Extra teeth", "Large teeth", "Absence of all teeth", "Congenital absence of up to six permanent teeth"]'::jsonb, 3, '✔ Congenital absence of up to six permanent teeth: More than six missing is oligodontia; all missing is anodontia.

Why the other options are wrong:
✘ Extra teeth: Hyperdontia.
✘ Absence of all teeth: Anodontia.
✘ Large teeth: Macrodontia.'),
('PON 423 · Paediatric Surgery', 'Supernumerary (extra) teeth are found in hyperdontia and are associated with', '["Tetanus", "Rickets only", "Malaria", "Cleft lip and palate, Down syndrome and Gardner''s syndrome"]'::jsonb, 3, '✔ Cleft lip and palate, Down syndrome and Gardner''s syndrome: They are often extracted to prevent crowding.

Why the other options are wrong:
✘ Rickets only: Not the main association.
✘ Malaria: Not related.
✘ Tetanus: Not related.'),
('PON 423 · Paediatric Surgery', 'Babies with cleft palate commonly have recurrent ear infections because', '["Milk always enters the brain", "Eustachian tube function is impaired by abnormal palatal muscles", "They have no ears", "Cleft causes deafness directly in all cases"]'::jsonb, 1, '✔ Eustachian tube function is impaired by abnormal palatal muscles: Hearing should be checked.

Why the other options are wrong:
✘ Milk always enters the brain: Not correct.
✘ They have no ears: Not correct.
✘ Cleft causes deafness directly in all cases: Not directly.'),
('PON 417 · Maxillofacial Surgery', 'Facial fractures are most common in', '["Young men aged about 20–30 years", "Elderly women only", "Pregnant women", "Infants"]'::jsonb, 0, '✔ Young men aged about 20–30 years: Causes include assault, road traffic crashes, falls and gunshots.

Why the other options are wrong:
✘ Infants: Less common.
✘ Elderly women only: Less common.
✘ Pregnant women: Not the commonest group.'),
('PON 417 · Maxillofacial Surgery', 'The FIRST priority in a patient with severe facial fractures is', '["Securing the airway with cervical spine protection", "Fixing the teeth", "Taking a facial X-ray", "Repairing facial lacerations"]'::jsonb, 0, '✔ Securing the airway with cervical spine protection: Bleeding, swelling or a displaced mandible can block the airway quickly.

Why the other options are wrong:
✘ Repairing facial lacerations: Later.
✘ Taking a facial X-ray: After ABC.
✘ Fixing the teeth: Later.'),
('PON 417 · Maxillofacial Surgery', 'The gold-standard imaging for facial fractures is', '["Ultrasound", "Mammography", "CT scan", "MRI as first choice"]'::jsonb, 2, '✔ CT scan: Plain views such as the occipitomental (Waters) view are also used.

Why the other options are wrong:
✘ Ultrasound: Limited value.
✘ MRI as first choice: Not first choice.
✘ Mammography: Not relevant.'),
('PON 417 · Maxillofacial Surgery', 'Which bone is fractured in ALL types of Le Fort fracture?', '["The pterygoid plates of the sphenoid", "Frontal bone", "Mandible", "Nasal bone only"]'::jsonb, 0, '✔ The pterygoid plates of the sphenoid: They support the midface.

Why the other options are wrong:
✘ Nasal bone only: Not in all types.
✘ Mandible: Not part of Le Fort.
✘ Frontal bone: Not in all types.'),
('PON 417 · Maxillofacial Surgery', 'A horizontal fracture through the maxilla above the teeth, giving a "floating palate", is', '["Le Fort I", "Tripod fracture", "Le Fort III", "Le Fort II"]'::jsonb, 0, '✔ Le Fort I: Le Fort II is pyramidal; Le Fort III is craniofacial disjunction.

Why the other options are wrong:
✘ Le Fort II: Pyramidal.
✘ Le Fort III: Floating face.
✘ Tripod fracture: Zygomatic complex.'),
('PON 417 · Maxillofacial Surgery', 'Le Fort III (craniofacial disjunction) carries the highest risk of', '["Tooth growth", "CSF leak (rhinorrhoea)", "Hypoglycaemia", "Hearing improvement"]'::jsonb, 1, '✔ CSF leak (rhinorrhoea): Avoid nasal tubes; watch for clear nasal fluid.

Why the other options are wrong:
✘ Hearing improvement: Not correct.
✘ Hypoglycaemia: Not related.
✘ Tooth growth: Not related.'),
('PON 417 · Maxillofacial Surgery', 'A patient with a suspected Le Fort II or III fracture should NOT have', '["An IV cannula", "Analgesia", "A nasogastric tube passed through the nose", "Oxygen by face mask"]'::jsonb, 2, '✔ A nasogastric tube passed through the nose: It could enter the cranial cavity through a skull base fracture; use the oral route.

Why the other options are wrong:
✘ Oxygen by face mask: Allowed.
✘ An IV cannula: Needed.
✘ Analgesia: Needed.'),
('PON 417 · Maxillofacial Surgery', 'A zygomaticomaxillary (tripod) fracture commonly causes', '["Bilateral leg weakness", "Painless haematuria", "Hearing loss only", "Flattened cheek, periorbital swelling, numb cheek and upper lip, and double vision"]'::jsonb, 3, '✔ Flattened cheek, periorbital swelling, numb cheek and upper lip, and double vision: The infraorbital nerve is often involved.

Why the other options are wrong:
✘ Bilateral leg weakness: Not related.
✘ Hearing loss only: Not typical.
✘ Painless haematuria: Not related.'),
('PON 417 · Maxillofacial Surgery', 'A depressed zygomatic arch fracture is commonly reduced by', '["Tracheostomy", "Gillies temporal elevation", "Plaster of Paris cast", "Circumcision clamp"]'::jsonb, 1, '✔ Gillies temporal elevation: An elevator is passed under the arch through a temporal incision.

Why the other options are wrong:
✘ Circumcision clamp: Not related.
✘ Tracheostomy: Not the treatment.
✘ Plaster of Paris cast: Not used on the face.'),
('PON 417 · Maxillofacial Surgery', 'Rowe disimpaction forceps are used to', '["Cut wires", "Remove tonsils", "Grip and mobilise an impacted maxilla in Le Fort fractures", "Hold the tongue"]'::jsonb, 2, '✔ Grip and mobilise an impacted maxilla in Le Fort fractures: Their jaws fit the palate and nasal floor.

Why the other options are wrong:
✘ Remove tonsils: Not correct.
✘ Hold the tongue: Tongue forceps are used.
✘ Cut wires: Wire cutters are used.'),
('PON 417 · Maxillofacial Surgery', 'The MOST important item kept at the bedside of a patient with intermaxillary (jaw) wiring is', '["A wire cutter (or scissors for elastics) to release the jaws if vomiting or airway obstruction occurs", "A tongue depressor", "A hearing aid", "Ice cream"]'::jsonb, 0, '✔ A wire cutter (or scissors for elastics) to release the jaws if vomiting or airway obstruction occurs: Staff must know which wires to cut.

Why the other options are wrong:
✘ A tongue depressor: Cannot open wired jaws.
✘ Ice cream: Not an emergency item.
✘ A hearing aid: Not relevant.'),
('PON 417 · Maxillofacial Surgery', 'Intermaxillary fixation for a jaw fracture usually stays in place for about', '["4–6 weeks", "1 year", "1 day", "6 months"]'::jsonb, 0, '✔ 4–6 weeks: A liquid then soft diet is taken during this time.

Why the other options are wrong:
✘ 1 day: Too short.
✘ 1 year: Too long.
✘ 6 months: Too long.'),
('PON 417 · Maxillofacial Surgery', 'A patient with wired jaws is nauseated. The nurse should', '["Give the prescribed antiemetic, keep the head up or on the side and keep suction and wire cutters ready", "Encourage a large meal", "Remove the wires routinely", "Lie the patient flat on the back"]'::jsonb, 0, '✔ Give the prescribed antiemetic, keep the head up or on the side and keep suction and wire cutters ready: Vomiting with wired jaws can cause aspiration.

Why the other options are wrong:
✘ Encourage a large meal: Increases vomiting.
✘ Lie the patient flat on the back: Increases aspiration risk.
✘ Remove the wires routinely: Only in emergency.'),
('PON 417 · Maxillofacial Surgery', 'A numb lower lip after a mandibular fracture suggests injury to the', '["Facial nerve", "Inferior alveolar nerve", "Vagus nerve", "Optic nerve"]'::jsonb, 1, '✔ Inferior alveolar nerve: It runs through the mandible to supply the lower lip and chin.

Why the other options are wrong:
✘ Facial nerve: Controls facial muscles.
✘ Optic nerve: Vision.
✘ Vagus nerve: Not related.'),
('PON 417 · Maxillofacial Surgery', 'The commonest site of a mandibular fracture is the', '["Condyle (with the angle and body also common)", "Maxillary sinus", "Nasal septum", "Coronoid process only"]'::jsonb, 0, '✔ Condyle (with the angle and body also common): The mandible often breaks in two places.

Why the other options are wrong:
✘ Coronoid process only: Less common.
✘ Maxillary sinus: Not part of the mandible.
✘ Nasal septum: Not part of the mandible.'),
('PON 417 · Maxillofacial Surgery', 'Which instrument holds the mouth open during maxillofacial surgery?', '["A wire twister", "A tongue depressor only", "A bone hook", "A mouth gag such as the Dingman, Molt or Jennings gag"]'::jsonb, 3, '✔ A mouth gag such as the Dingman, Molt or Jennings gag: Protect teeth and lips.

Why the other options are wrong:
✘ A tongue depressor only: Not for holding open.
✘ A bone hook: Not for this.
✘ A wire twister: For wires.'),
('PON 417 · Maxillofacial Surgery', 'Arch bars are used to', '["Drain pus from the jaw", "Hold the tongue", "Retract the cheeks", "Splint the teeth so the jaws can be wired or held together in correct occlusion"]'::jsonb, 3, '✔ Splint the teeth so the jaws can be wired or held together in correct occlusion: Used in intermaxillary fixation.

Why the other options are wrong:
✘ Drain pus from the jaw: Not their use.
✘ Retract the cheeks: Not their use.
✘ Hold the tongue: Not their use.'),
('PON 417 · Maxillofacial Surgery', 'The commonest benign odontogenic tumour seen in Africans that often requires jaw resection is', '["Lipoma", "Osteosarcoma", "Ameloblastoma", "Warthin''s tumour"]'::jsonb, 2, '✔ Ameloblastoma: It is slow-growing and expansile; incomplete removal leads to recurrence.

Why the other options are wrong:
✘ Lipoma: Fat tumour.
✘ Warthin''s tumour: Salivary gland tumour.
✘ Osteosarcoma: Malignant bone tumour.'),
('PON 417 · Maxillofacial Surgery', 'The commonest benign salivary gland tumour is', '["Burkitt lymphoma", "Mucoepidermoid carcinoma", "Pleomorphic adenoma, usually in the parotid", "Ameloblastoma"]'::jsonb, 2, '✔ Pleomorphic adenoma, usually in the parotid: Treated by superficial parotidectomy, preserving the facial nerve.

Why the other options are wrong:
✘ Mucoepidermoid carcinoma: Malignant.
✘ Ameloblastoma: Odontogenic.
✘ Burkitt lymphoma: Malignant lymphoma.'),
('PON 417 · Maxillofacial Surgery', 'The commonest malignant tumour of the mouth is', '["Lipoma", "Oral squamous cell carcinoma", "Ameloblastoma", "Pleomorphic adenoma"]'::jsonb, 1, '✔ Oral squamous cell carcinoma: Risk factors are tobacco, alcohol, HPV and chronic irritation.

Why the other options are wrong:
✘ Pleomorphic adenoma: Benign.
✘ Ameloblastoma: Benign.
✘ Lipoma: Benign.'),
('PON 417 · Maxillofacial Surgery', 'Which symptom suggests a MALIGNANT oral tumour?', '["A single crooked tooth", "Gum bleeding after brushing only", "A non-healing ulcer with numbness of the lower lip and enlarged neck nodes", "A slow painless lump present for years without change"]'::jsonb, 2, '✔ A non-healing ulcer with numbness of the lower lip and enlarged neck nodes: Refer for biopsy.

Why the other options are wrong:
✘ A slow painless lump present for years without change: More typical of benign.
✘ Gum bleeding after brushing only: Usually gum disease.
✘ A single crooked tooth: Not specific.'),
('PON 417 · Maxillofacial Surgery', 'Fine needle aspiration cytology (FNAC) is particularly useful for', '["Fixing fractures", "Salivary gland and neck lumps", "Treating cancer", "Removing teeth"]'::jsonb, 1, '✔ Salivary gland and neck lumps: It gives cells for diagnosis with little trauma.

Why the other options are wrong:
✘ Treating cancer: It is diagnostic.
✘ Fixing fractures: Not related.
✘ Removing teeth: Not related.'),
('PON 417 · Maxillofacial Surgery', 'After resection of an oral cancer with a free flap reconstruction, the nurse should monitor the flap for', '["Urine colour only", "Colour, warmth, capillary refill and Doppler signal", "Hair growth only", "Pupil size only"]'::jsonb, 1, '✔ Colour, warmth, capillary refill and Doppler signal: Avoid tight ties around the neck that compress vessels.

Why the other options are wrong:
✘ Hair growth only: Not relevant.
✘ Pupil size only: Not relevant.
✘ Urine colour only: Not the flap.'),
('PON 417 · Maxillofacial Surgery', 'Surgical instruments should be cleaned with', '["A neutral pH detergent and soft brushes, in the open position, then rinsed and dried thoroughly", "Steel wool and bleach", "Nothing until the next day", "Sea water"]'::jsonb, 0, '✔ A neutral pH detergent and soft brushes, in the open position, then rinsed and dried thoroughly: Steel wool and wire brushes damage instruments.

Why the other options are wrong:
✘ Steel wool and bleach: Damages and corrodes.
✘ Sea water: Causes corrosion.
✘ Nothing until the next day: Dried blood is harder to remove.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The surface landmark used to locate the mastoid antrum is', '["MacEwen''s (suprameatal) triangle", "Hesselbach''s triangle", "Calot''s triangle", "Triangle of safety (chest)"]'::jsonb, 0, '✔ MacEwen''s (suprameatal) triangle: The antrum lies about 1.5 cm deep to it.

Why the other options are wrong:
✘ Calot''s triangle: In the gallbladder region.
✘ Hesselbach''s triangle: In the groin.
✘ Triangle of safety (chest): For chest drains.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A cortical (simple) mastoidectomy', '["Removes the cochlea", "Removes diseased mastoid air cells but leaves the middle ear untouched, preserving hearing", "Removes all ossicles", "Is done through the mouth"]'::jsonb, 1, '✔ Removes diseased mastoid air cells but leaves the middle ear untouched, preserving hearing: Used for acute mastoiditis not responding to treatment.

Why the other options are wrong:
✘ Removes all ossicles: That is radical mastoidectomy.
✘ Removes the cochlea: Not correct.
✘ Is done through the mouth: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Radical mastoidectomy is mainly indicated for', '["Tonsillitis", "Unsafe chronic otitis media with cholesteatoma or cancer of the ear", "Wax impaction", "Glue ear in a child"]'::jsonb, 1, '✔ Unsafe chronic otitis media with cholesteatoma or cancer of the ear: The mastoid, middle ear and canal become one cavity.

Why the other options are wrong:
✘ Wax impaction: Not correct.
✘ Glue ear in a child: Grommets are used.
✘ Tonsillitis: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Facial nerve palsy noticed immediately after mastoid surgery requires', '["No action", "Ear drops only", "A hearing aid", "Urgent surgical exploration and decompression"]'::jsonb, 3, '✔ Urgent surgical exploration and decompression: Delayed palsy at 24–48 hours is usually from oedema and treated with steroids.

Why the other options are wrong:
✘ No action: Not correct.
✘ Ear drops only: Not enough.
✘ A hearing aid: Not the treatment.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Myringotomy means', '["Incising the eardrum to drain the middle ear, often with insertion of a grommet", "Removing the mastoid", "Removing the tonsils", "Repairing the eardrum"]'::jsonb, 0, '✔ Incising the eardrum to drain the middle ear, often with insertion of a grommet: The incision is usually in the posteroinferior quadrant.

Why the other options are wrong:
✘ Removing the mastoid: Mastoidectomy.
✘ Repairing the eardrum: Tympanoplasty or myringoplasty.
✘ Removing the tonsils: Tonsillectomy.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Tympanoplasty is', '["Drainage of the sinus", "Reconstruction of the eardrum and/or middle ear bones to restore hearing", "Removal of the eardrum", "Excision of nasal polyps"]'::jsonb, 1, '✔ Reconstruction of the eardrum and/or middle ear bones to restore hearing: Myringoplasty repairs the eardrum only.

Why the other options are wrong:
✘ Removal of the eardrum: Not correct.
✘ Drainage of the sinus: Not correct.
✘ Excision of nasal polyps: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Submucous resection (SMR) of the nasal septum is usually avoided before about 17–18 years because', '["It is illegal in children", "Children do not have a septum", "The septum is a growth centre and resection may affect nasal and facial growth", "Children never have deviated septum"]'::jsonb, 2, '✔ The septum is a growth centre and resection may affect nasal and facial growth: Septoplasty is preferred in younger patients.

Why the other options are wrong:
✘ Children do not have a septum: Not correct.
✘ It is illegal in children: Not the reason.
✘ Children never have deviated septum: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A complication of septal surgery presenting with nasal blockage and a soft swelling of both sides of the septum is', '["Epistaxis only", "Nasal polyp", "Septal deviation", "Septal haematoma"]'::jsonb, 3, '✔ Septal haematoma: Drain promptly to prevent abscess and septal perforation.

Why the other options are wrong:
✘ Septal deviation: Pre-existing condition.
✘ Epistaxis only: Different.
✘ Nasal polyp: Different.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Clear watery fluid from the nose after FESS or septal surgery, testing positive for glucose, suggests', '["Normal mucus", "Saline spray", "Allergic rhinitis only", "CSF rhinorrhoea from injury to the skull base"]'::jsonb, 3, '✔ CSF rhinorrhoea from injury to the skull base: Report urgently; risk of meningitis.

Why the other options are wrong:
✘ Normal mucus: Mucus is not usually glucose-rich.
✘ Allergic rhinitis only: Not after injury.
✘ Saline spray: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The Caldwell-Luc operation opens the maxillary sinus through the', '["Eye socket", "Neck", "Canine fossa under the upper lip", "Nostril only"]'::jsonb, 2, '✔ Canine fossa under the upper lip: It is avoided in children because the permanent teeth have not erupted.

Why the other options are wrong:
✘ Nostril only: Not correct.
✘ Eye socket: Not correct.
✘ Neck: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A common complication of Caldwell-Luc operation is', '["Leg weakness", "Phimosis", "Numbness of the cheek and upper lip from infraorbital nerve injury", "Hearing loss"]'::jsonb, 2, '✔ Numbness of the cheek and upper lip from infraorbital nerve injury: Others include oroantral fistula and devitalised teeth.

Why the other options are wrong:
✘ Hearing loss: Not typical.
✘ Leg weakness: Not related.
✘ Phimosis: Not related.'),
('PON 415 · Otorhinolaryngology (ENT)', 'FESS stands for', '["Functional endoscopic sinus surgery", "Fast emergency sinus suction", "Frontal ear septum surgery", "Facial external skin surgery"]'::jsonb, 0, '✔ Functional endoscopic sinus surgery: It restores sinus drainage using endoscopes.

Why the other options are wrong:
✘ Facial external skin surgery: Not correct.
✘ Frontal ear septum surgery: Not correct.
✘ Fast emergency sinus suction: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A serious complication of FESS because the sinuses lie next to the eye is', '["Hair loss", "Phimosis", "Orbital injury with retro-orbital haematoma or optic nerve damage", "Urinary retention"]'::jsonb, 2, '✔ Orbital injury with retro-orbital haematoma or optic nerve damage: Check vision and eye movement after surgery.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Urinary retention: Not typical.
✘ Phimosis: Not related.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Adenoidectomy is contraindicated in a child with', '["Snoring and sleep apnoea", "Recurrent glue ear", "Cleft palate (including submucous cleft) because velopharyngeal insufficiency may result", "Nasal obstruction from adenoids"]'::jsonb, 2, '✔ Cleft palate (including submucous cleft) because velopharyngeal insufficiency may result: Also avoid with bleeding disorders and acute infection.

Why the other options are wrong:
✘ Recurrent glue ear: An indication.
✘ Snoring and sleep apnoea: An indication.
✘ Nasal obstruction from adenoids: An indication.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The Boyle-Davis instrument used in tonsillectomy is a', '["Ear speculum", "Adenoid curette", "Mouth gag", "Tonsil snare"]'::jsonb, 2, '✔ Mouth gag: It is held with Draffin rods to keep the mouth open.

Why the other options are wrong:
✘ Tonsil snare: Eve''s snare.
✘ Adenoid curette: Different.
✘ Ear speculum: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'After tonsillectomy, the tonsillar (semi-prone) position is used to', '["Help the child sleep only", "Reduce urine output", "Increase bleeding", "Allow blood and secretions to drain out of the mouth rather than be swallowed or inhaled"]'::jsonb, 3, '✔ Allow blood and secretions to drain out of the mouth rather than be swallowed or inhaled: Watch for haemorrhage.

Why the other options are wrong:
✘ Increase bleeding: Not correct.
✘ Help the child sleep only: Not the main reason.
✘ Reduce urine output: Not related.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Frequent swallowing and a rising pulse after tonsillectomy suggest', '["Ear infection", "Haemorrhage", "Normal recovery", "Hunger"]'::jsonb, 1, '✔ Haemorrhage: Inspect the throat, inform the surgeon and prepare for return to theatre.

Why the other options are wrong:
✘ Normal recovery: Not correct.
✘ Hunger: Not the concern.
✘ Ear infection: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Reactionary haemorrhage after tonsillectomy occurs', '["Only during surgery", "At 5–10 days from infection", "Within 24 hours, often from rising blood pressure, a slipped ligature or wearing off of adrenaline", "After 1 year"]'::jsonb, 2, '✔ Within 24 hours, often from rising blood pressure, a slipped ligature or wearing off of adrenaline: Secondary haemorrhage occurs at 5–10 days from infection.

Why the other options are wrong:
✘ Only during surgery: That is primary.
✘ At 5–10 days from infection: That is secondary.
✘ After 1 year: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Secondary haemorrhage after tonsillectomy (5–10 days) is usually due to', '["Anaesthetic gases", "Infection of the tonsillar bed", "Slipped ligature on day 1", "Cold drinks"]'::jsonb, 1, '✔ Infection of the tonsillar bed: Treat with antibiotics; severe cases need surgery.

Why the other options are wrong:
✘ Slipped ligature on day 1: Reactionary.
✘ Anaesthetic gases: Not correct.
✘ Cold drinks: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The preferred level for an elective tracheostomy is', '["Below the thyroid isthmus or through it (2nd–4th tracheal rings), avoiding the first ring", "At the level of the mandible", "Through the cricoid cartilage", "Through the thyroid cartilage"]'::jsonb, 0, '✔ Below the thyroid isthmus or through it (2nd–4th tracheal rings), avoiding the first ring: A high tracheostomy risks subglottic stenosis.

Why the other options are wrong:
✘ Through the cricoid cartilage: Causes stenosis.
✘ Through the thyroid cartilage: Not correct.
✘ At the level of the mandible: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A consequence of having a tracheostomy is', '["Safe swimming", "Loss of the sense of smell and of normal speech unless a speaking valve is used", "Louder voice", "Improved sense of smell"]'::jsonb, 1, '✔ Loss of the sense of smell and of normal speech unless a speaking valve is used: Air bypasses the nose and larynx; swimming is not allowed.

Why the other options are wrong:
✘ Improved sense of smell: Opposite.
✘ Louder voice: Not without a valve.
✘ Safe swimming: Water enters the airway.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Sensorineural hearing loss is caused by', '["Wax in the ear canal", "Perforated eardrum", "Fluid in the middle ear", "Damage to the cochlear hair cells or the auditory nerve"]'::jsonb, 3, '✔ Damage to the cochlear hair cells or the auditory nerve: Conductive loss comes from the outer or middle ear.

Why the other options are wrong:
✘ Wax in the ear canal: Conductive.
✘ Perforated eardrum: Conductive.
✘ Fluid in the middle ear: Conductive.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The auditory brainstem response (ABR) test is used mainly to', '["Test smell", "Test hearing objectively in infants and young children", "Measure blood pressure", "Measure vision"]'::jsonb, 1, '✔ Test hearing objectively in infants and young children: It records the brain''s response to sound.

Why the other options are wrong:
✘ Measure blood pressure: Not correct.
✘ Test smell: Not correct.
✘ Measure vision: Not correct.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Loss of the sense of taste is called', '["Ageusia", "Anosmia", "Ataxia", "Aphasia"]'::jsonb, 0, '✔ Ageusia: Loss of smell is anosmia.

Why the other options are wrong:
✘ Anosmia: Loss of smell.
✘ Aphasia: Language disorder.
✘ Ataxia: Loss of coordination.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The four concepts of the nursing metaparadigm are', '["Person, environment, health and nursing", "Assessment, diagnosis, planning and evaluation", "Theory, model, concept and practice", "Doctor, nurse, patient and family"]'::jsonb, 0, '✔ Person, environment, health and nursing: All nursing theories describe these four.

Why the other options are wrong:
✘ Assessment, diagnosis, planning and evaluation: Steps of the nursing process.
✘ Doctor, nurse, patient and family: Not the metaparadigm.
✘ Theory, model, concept and practice: Not the metaparadigm.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The basic building block of a nursing theory, such as "pain" or "caring", is called a', '["Paradigm", "Protocol", "Concept", "Model"]'::jsonb, 2, '✔ Concept: Theories are built from related concepts.

Why the other options are wrong:
✘ Model: A broader framework.
✘ Paradigm: A broad world view.
✘ Protocol: A procedure guide.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Evidence-based practice combines', '["The best research evidence, the clinician''s expertise and the patient''s values and preferences", "Tradition and routine only", "The doctor''s opinion only", "Cost only"]'::jsonb, 0, '✔ The best research evidence, the clinician''s expertise and the patient''s values and preferences: All three guide decisions.

Why the other options are wrong:
✘ Tradition and routine only: Not evidence-based.
✘ The doctor''s opinion only: Not complete.
✘ Cost only: Not complete.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Florence Nightingale''s theory focuses on', '["Energy fields", "Self-care deficits", "The environment — fresh air, light, warmth, cleanliness, quiet and diet", "Interpersonal relations"]'::jsonb, 2, '✔ The environment — fresh air, light, warmth, cleanliness, quiet and diet: In theatre: ventilation, asepsis and temperature control.

Why the other options are wrong:
✘ Self-care deficits: Orem.
✘ Interpersonal relations: Peplau.
✘ Energy fields: Rogers.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In Travis''s illness–wellness continuum, the neutral point means', '["Death", "Hospital admission", "No discernible illness, but not yet high-level wellness", "Perfect wellness"]'::jsonb, 2, '✔ No discernible illness, but not yet high-level wellness: Below it the treatment paradigm applies; above it the wellness paradigm.

Why the other options are wrong:
✘ Death: The far left of the continuum.
✘ Perfect wellness: The far right.
✘ Hospital admission: Not the meaning.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The six dimensions of personal health in the wellness model include', '["Blood pressure, pulse and temperature only", "Physical, emotional, mental, social, environmental and spiritual", "Physical only", "Income and education only"]'::jsonb, 1, '✔ Physical, emotional, mental, social, environmental and spiritual: Wellness considers the whole person.

Why the other options are wrong:
✘ Physical only: Too narrow.
✘ Blood pressure, pulse and temperature only: Too narrow.
✘ Income and education only: Too narrow.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'According to Orem, nursing is needed when', '["The patient pays", "The doctor requests it only", "The person can fully care for themselves", "A person''s self-care demands exceed their ability to meet them (a self-care deficit)"]'::jsonb, 3, '✔ A person''s self-care demands exceed their ability to meet them (a self-care deficit): Nursing then compensates or teaches.

Why the other options are wrong:
✘ The person can fully care for themselves: No deficit.
✘ The doctor requests it only: Not Orem''s view.
✘ The patient pays: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'An anaesthetised patient in theatre is cared for under Orem''s', '["Supportive–educative system", "Wholly compensatory nursing system", "Partly compensatory system", "Wellness paradigm"]'::jsonb, 1, '✔ Wholly compensatory nursing system: The nurse does everything for the patient.

Why the other options are wrong:
✘ Supportive–educative system: Patient performs self-care.
✘ Partly compensatory system: Care is shared.
✘ Wellness paradigm: Not Orem.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Teaching a patient to care for a new colostomy before discharge reflects Orem''s', '["Partly compensatory system only", "Wholly compensatory system", "Supportive–educative nursing system", "Exploitation phase"]'::jsonb, 2, '✔ Supportive–educative nursing system: The patient performs self-care with teaching and support.

Why the other options are wrong:
✘ Wholly compensatory system: Nurse does all.
✘ Partly compensatory system only: Shared care.
✘ Exploitation phase: That is Peplau.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Cheryl Tatano Beck is known for her theory of', '["Postpartum depression, and the Postpartum Depression Screening Scale", "Systems model", "Human caring", "Transcultural nursing"]'::jsonb, 0, '✔ Postpartum depression, and the Postpartum Depression Screening Scale: She described it as "teetering on the edge".

Why the other options are wrong:
✘ Transcultural nursing: Leininger.
✘ Human caring: Watson.
✘ Systems model: Neuman.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Transient tearfulness and mood swings in the first days after delivery that resolve on their own are called', '["Maternity (baby) blues", "Postnatal OCD", "Postpartum psychosis", "Postpartum depression"]'::jsonb, 0, '✔ Maternity (baby) blues: Postpartum depression is more severe and lasting; psychosis is an emergency.

Why the other options are wrong:
✘ Postpartum psychosis: Involves hallucinations and delusions.
✘ Postpartum depression: More severe and lasting.
✘ Postnatal OCD: Intrusive thoughts.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A perioperative application of Beck''s work is', '["Avoiding all analgesia", "Discharging patients early without assessment", "Ignoring mood after surgery", "Screening for post-operative depression and controlling pain well, since pain is linked with depression"]'::jsonb, 3, '✔ Screening for post-operative depression and controlling pain well, since pain is linked with depression: About 1 in 5 surgical patients may develop depression.

Why the other options are wrong:
✘ Avoiding all analgesia: Not correct.
✘ Ignoring mood after surgery: Not correct.
✘ Discharging patients early without assessment: Not correct.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Peplau''s theory is described as a theory of', '["Interpersonal relations", "Self-care deficit", "Unitary human beings", "Culture care"]'::jsonb, 0, '✔ Interpersonal relations: The nurse–patient relationship is the therapeutic tool.

Why the other options are wrong:
✘ Self-care deficit: Orem.
✘ Unitary human beings: Rogers.
✘ Culture care: Leininger.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The correct order of Peplau''s phases of the nurse–patient relationship is', '["Preparation, operation, recovery, discharge", "Orientation, identification, exploitation, resolution", "Identification, orientation, resolution, exploitation", "Assessment, planning, implementation, evaluation"]'::jsonb, 1, '✔ Orientation, identification, exploitation, resolution: Each phase overlaps with the next.

Why the other options are wrong:
✘ Assessment, planning, implementation, evaluation: Nursing process.
✘ Identification, orientation, resolution, exploitation: Wrong order.
✘ Preparation, operation, recovery, discharge: Not Peplau.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A pre-operative visit where the nurse introduces herself and explores the patient''s fears represents Peplau''s', '["Identification phase only", "Orientation phase", "Resolution phase", "Exploitation phase"]'::jsonb, 1, '✔ Orientation phase: Trust is built and the problem identified.

Why the other options are wrong:
✘ Resolution phase: The relationship ends.
✘ Exploitation phase: Using services fully.
✘ Identification phase only: Patient identifies with helpers after orientation.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A patient using pain relief and breathing exercises independently on the second post-operative day is in Peplau''s', '["Exploitation (working) phase", "Orientation phase", "Stranger role", "Resolution phase"]'::jsonb, 0, '✔ Exploitation (working) phase: The patient makes full use of the services offered.

Why the other options are wrong:
✘ Orientation phase: Earlier.
✘ Resolution phase: At discharge.
✘ Stranger role: A nurse role, not a phase.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which is one of the nursing roles described by Peplau?', '["Pharmacist", "Surgeon", "Judge", "Surrogate"]'::jsonb, 3, '✔ Surrogate: Others: stranger, resource person, teacher, counsellor, leader.

Why the other options are wrong:
✘ Surgeon: Not a nursing role.
✘ Pharmacist: Not a nursing role.
✘ Judge: Not a nursing role.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Jean Watson''s theory is built on', '["Ten carative factors (caritas processes) and the transpersonal caring relationship", "Three nursing systems", "Four lines of defence", "The Sunrise Model"]'::jsonb, 0, '✔ Ten carative factors (caritas processes) and the transpersonal caring relationship: Caring is the essence of nursing.

Why the other options are wrong:
✘ Four lines of defence: Neuman.
✘ The Sunrise Model: Leininger.
✘ Three nursing systems: Orem.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Applying Watson''s theory during surgery includes', '["Focusing only on instruments", "Ignoring the patient''s fears", "Exposing the patient unnecessarily to save time", "Protecting the dignity and privacy of the unconscious patient and treating them as a whole person"]'::jsonb, 3, '✔ Protecting the dignity and privacy of the unconscious patient and treating them as a whole person: Not "just a surgical case".

Why the other options are wrong:
✘ Exposing the patient unnecessarily to save time: Violates dignity.
✘ Ignoring the patient''s fears: Not caring.
✘ Focusing only on instruments: Ignores the person.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Madeleine Leininger developed', '["Transcultural nursing (culture care theory) and the Sunrise Model", "The systems model", "The theory of human caring", "The environmental theory"]'::jsonb, 0, '✔ Transcultural nursing (culture care theory) and the Sunrise Model: Care must be culturally congruent.

Why the other options are wrong:
✘ The systems model: Neuman.
✘ The theory of human caring: Watson.
✘ The environmental theory: Nightingale.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Leininger''s three modes of culturally congruent care are', '["Orientation, identification and resolution", "Primary, secondary and tertiary prevention", "Resonancy, helicy and integrality", "Preservation/maintenance, accommodation/negotiation and repatterning/restructuring"]'::jsonb, 3, '✔ Preservation/maintenance, accommodation/negotiation and repatterning/restructuring: The nurse chooses the mode with the patient.

Why the other options are wrong:
✘ Orientation, identification and resolution: Peplau.
✘ Primary, secondary and tertiary prevention: Neuman.
✘ Resonancy, helicy and integrality: Rogers.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Allowing a Muslim woman to be cared for by female staff and keeping her covered in theatre is an example of', '["Wholly compensatory care", "Ignoring culture", "Repatterning harmful practice", "Culture care accommodation/negotiation (Leininger)"]'::jsonb, 3, '✔ Culture care accommodation/negotiation (Leininger): Respecting cultural values builds trust.

Why the other options are wrong:
✘ Ignoring culture: Not appropriate.
✘ Repatterning harmful practice: Not harmful here.
✘ Wholly compensatory care: Orem.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In Neuman''s systems model, the client system has five variables', '["Person, environment, health, nursing and caring", "Time, distance, shielding, dose and rate", "Physiological, psychological, sociocultural, developmental and spiritual", "Airway, breathing, circulation, disability and exposure"]'::jsonb, 2, '✔ Physiological, psychological, sociocultural, developmental and spiritual: They interact continuously.

Why the other options are wrong:
✘ Airway, breathing, circulation, disability and exposure: Not Neuman.
✘ Person, environment, health, nursing and caring: Not the five variables.
✘ Time, distance, shielding, dose and rate: Not related.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In Neuman''s model, the outermost protective layer that changes quickly is the', '["Normal line of defence", "Lines of resistance", "Basic core", "Flexible line of defence"]'::jsonb, 3, '✔ Flexible line of defence: It acts like a shock absorber against stressors.

Why the other options are wrong:
✘ Basic core: The innermost survival factors.
✘ Lines of resistance: Internal defences near the core.
✘ Normal line of defence: The usual health state.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Pre-operative teaching and nutritional support to strengthen the patient before surgery is Neuman''s', '["Primary prevention", "Exploitation", "Tertiary prevention", "Secondary prevention"]'::jsonb, 0, '✔ Primary prevention: Secondary is treatment after the stressor; tertiary is rehabilitation.

Why the other options are wrong:
✘ Secondary prevention: Treatment after invasion.
✘ Tertiary prevention: Rehabilitation.
✘ Exploitation: Peplau.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Post-operative physiotherapy and rehabilitation after a joint replacement represent Neuman''s', '["Tertiary prevention", "Primary prevention", "Orientation", "Secondary prevention"]'::jsonb, 0, '✔ Tertiary prevention: Restoring function and preventing recurrence.

Why the other options are wrong:
✘ Primary prevention: Before the stressor.
✘ Secondary prevention: Early treatment.
✘ Orientation: Peplau.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Martha Rogers'' theory views the person as', '["Only a set of self-care needs", "A cultural being only", "A machine with separate parts", "An energy field in constant interaction with the environmental energy field"]'::jsonb, 3, '✔ An energy field in constant interaction with the environmental energy field: The science of unitary human beings.

Why the other options are wrong:
✘ A machine with separate parts: Not Rogers.
✘ Only a set of self-care needs: Orem.
✘ A cultural being only: Leininger.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Rogers'' principles of homeodynamics are', '["Orientation, identification and exploitation", "Wholly, partly and supportive", "Preservation, accommodation and repatterning", "Resonancy, helicy and integrality"]'::jsonb, 3, '✔ Resonancy, helicy and integrality: They describe continuous, unpredictable, mutual change.

Why the other options are wrong:
✘ Orientation, identification and exploitation: Peplau.
✘ Preservation, accommodation and repatterning: Leininger.
✘ Wholly, partly and supportive: Orem.'),
('GSE 420 · Ethico-legal Aspects', 'The Nursing Council and the Midwives Board of Nigeria were merged into one body by', '["The Public Health Act", "The 1999 Constitution", "The Pharmacy Act", "Decree No. 89 of 1979"]'::jsonb, 3, '✔ Decree No. 89 of 1979: It is now the Nursing and Midwifery (Registration, etc.) Act, Cap. N143, LFN 2004.

Why the other options are wrong:
✘ The 1999 Constitution: Not correct.
✘ The Pharmacy Act: Not correct.
✘ The Public Health Act: Not correct.'),
('GSE 420 · Ethico-legal Aspects', 'The current law establishing the NMCN is the', '["Child Rights Act", "Nursing and Midwifery (Registration, etc.) Act, Cap. N143, Laws of the Federation of Nigeria 2004", "Labour Act", "Medical and Dental Practitioners Act"]'::jsonb, 1, '✔ Nursing and Midwifery (Registration, etc.) Act, Cap. N143, Laws of the Federation of Nigeria 2004: It empowers the Council to regulate nursing and midwifery in all its ramifications.

Why the other options are wrong:
✘ Medical and Dental Practitioners Act: For doctors.
✘ Child Rights Act: Different law.
✘ Labour Act: Different law.'),
('GSE 420 · Ethico-legal Aspects', 'In Nigeria, the nursing practising licence is renewed every', '["3 years, with evidence of mandatory continuing professional development", "10 years", "Year", "Never — it is for life"]'::jsonb, 0, '✔ 3 years, with evidence of mandatory continuing professional development: Attend workshops, conferences and update courses.

Why the other options are wrong:
✘ Year: Not correct.
✘ 10 years: Not correct.
✘ Never — it is for life: Must be renewed.'),
('GSE 420 · Ethico-legal Aspects', 'Discipline of nurses and midwives found guilty of misconduct is handled by the', '["NANNM only", "Nurses and Midwives Tribunal (through the NMCN)", "Ministry of Works", "Police only"]'::jsonb, 1, '✔ Nurses and Midwives Tribunal (through the NMCN): Sanctions include suspension or removal from the register.

Why the other options are wrong:
✘ NANNM only: A professional association and union.
✘ Ministry of Works: Not correct.
✘ Police only: Not the professional body.'),
('GSE 420 · Ethico-legal Aspects', 'The National Association of Nigeria Nurses and Midwives (NANNM) mainly', '["Conducts council examinations", "Issues practising licences", "Accredits nursing schools", "Acts as the professional association and union, advocating for welfare and conditions of service"]'::jsonb, 3, '✔ Acts as the professional association and union, advocating for welfare and conditions of service: The NMCN is the regulator.

Why the other options are wrong:
✘ Issues practising licences: NMCN function.
✘ Accredits nursing schools: NMCN function.
✘ Conducts council examinations: NMCN function.'),
('GSE 420 · Ethico-legal Aspects', 'Respecting a competent patient''s decision to refuse surgery reflects the ethical principle of', '["Beneficence", "Justice", "Autonomy", "Paternalism"]'::jsonb, 2, '✔ Autonomy: Document the refusal and inform the surgeon.

Why the other options are wrong:
✘ Beneficence: Doing good.
✘ Justice: Fairness.
✘ Paternalism: Overriding the patient.'),
('GSE 420 · Ethico-legal Aspects', 'Performing accurate swab, needle and instrument counts mainly reflects the principle of', '["Autonomy", "Justice", "Fidelity", "Non-maleficence (do no harm)"]'::jsonb, 3, '✔ Non-maleficence (do no harm): It prevents retained items.

Why the other options are wrong:
✘ Autonomy: Self-determination.
✘ Justice: Fairness.
✘ Fidelity: Keeping promises.'),
('GSE 420 · Ethico-legal Aspects', 'Arranging the theatre list by clinical urgency rather than the patient''s status reflects', '["Justice and fairness", "Veracity", "Autonomy", "Confidentiality"]'::jsonb, 0, '✔ Justice and fairness: Resources are allocated by need.

Why the other options are wrong:
✘ Veracity: Truth-telling.
✘ Confidentiality: Privacy of information.
✘ Autonomy: Self-determination.'),
('GSE 420 · Ethico-legal Aspects', 'For a contract to be legally binding there must be', '["A witness and a stamp only", "Payment in cash only", "An offer, an acceptance and a consideration", "A court order"]'::jsonb, 2, '✔ An offer, an acceptance and a consideration: Contracts may be express or implied.

Why the other options are wrong:
✘ A witness and a stamp only: Not the elements.
✘ A court order: Not required.
✘ Payment in cash only: Consideration may be other value.'),
('GSE 420 · Ethico-legal Aspects', 'The person who files a legal complaint claiming their rights were infringed is the', '["Witness", "Judge", "Defendant", "Plaintiff"]'::jsonb, 3, '✔ Plaintiff: The person sued is the defendant.

Why the other options are wrong:
✘ Defendant: The person sued.
✘ Judge: Decides the case.
✘ Witness: Gives evidence.'),
('GSE 420 · Ethico-legal Aspects', 'Res ipsa loquitur means', '["\"Innocent until proven guilty\"", "\"Let the buyer beware\"", "\"First, do no harm\"", "\"The thing speaks for itself\" — negligence is inferred from the injury itself"]'::jsonb, 3, '✔ "The thing speaks for itself" — negligence is inferred from the injury itself: A retained swab is a classic example.

Why the other options are wrong:
✘ "Let the buyer beware": Not correct.
✘ "First, do no harm": Not correct.
✘ "Innocent until proven guilty": Not correct.'),
('GSE 420 · Ethico-legal Aspects', 'Which is a classic example of res ipsa loquitur in theatre?', '["A known complication explained before consent", "A swab or instrument left inside a patient''s abdomen", "A patient refusing surgery", "A normal post-operative scar"]'::jsonb, 1, '✔ A swab or instrument left inside a patient''s abdomen: Such an injury would not occur without negligence.

Why the other options are wrong:
✘ A patient refusing surgery: Not negligence.
✘ A known complication explained before consent: Not negligence.
✘ A normal post-operative scar: Not negligence.'),
('GSE 420 · Ethico-legal Aspects', 'The four elements that must be proved for negligence are', '["Consent, assault, battery and theft", "Duty of care, breach of duty, causation and damage (harm)", "Licence, contract, salary and uniform", "Assessment, diagnosis, planning and evaluation"]'::jsonb, 1, '✔ Duty of care, breach of duty, causation and damage (harm): All four are required.

Why the other options are wrong:
✘ Consent, assault, battery and theft: Not the elements.
✘ Licence, contract, salary and uniform: Not the elements.
✘ Assessment, diagnosis, planning and evaluation: Nursing process.'),
('GSE 420 · Ethico-legal Aspects', 'Malpractice is best defined as', '["Any mistake by a patient", "Refusal of treatment by a patient", "Negligence by a professional in the course of professional duties, below the expected standard of care", "A crime of theft"]'::jsonb, 2, '✔ Negligence by a professional in the course of professional duties, below the expected standard of care: The four elements of negligence must still be shown.

Why the other options are wrong:
✘ Any mistake by a patient: Not correct.
✘ A crime of theft: Not correct.
✘ Refusal of treatment by a patient: Not correct.'),
('GSE 420 · Ethico-legal Aspects', 'Giving an injection to a competent patient who has refused it is', '["Battery", "Assault only", "Negligence only", "Legal if the doctor ordered it"]'::jsonb, 0, '✔ Battery: Touching without consent, even if beneficial.

Why the other options are wrong:
✘ Assault only: Assault is a threat; touching is battery.
✘ Negligence only: It is an intentional tort.
✘ Legal if the doctor ordered it: Consent is still needed.'),
('GSE 420 · Ethico-legal Aspects', 'Threatening a patient with an injection if they do not cooperate is', '["Battery", "Res ipsa loquitur", "Assault", "Implied consent"]'::jsonb, 2, '✔ Assault: Assault is a threat that causes fear of harmful contact.

Why the other options are wrong:
✘ Battery: Requires actual touching.
✘ Res ipsa loquitur: Not correct.
✘ Implied consent: Not correct.'),
('GSE 420 · Ethico-legal Aspects', 'An unconscious accident victim needs emergency surgery to save life. The legal basis for treatment is', '["Police permission", "Implied consent", "Battery", "Written consent from a neighbour"]'::jsonb, 1, '✔ Implied consent: Document the emergency and the need for immediate treatment.

Why the other options are wrong:
✘ Battery: Not in a life-saving emergency.
✘ Written consent from a neighbour: Not required.
✘ Police permission: Not required.'),
('GSE 420 · Ethico-legal Aspects', 'A competent patient insists on leaving against medical advice. The nurse should', '["Say nothing and record nothing", "Sedate the patient without consent", "Lock the patient in the ward", "Explain the risks, inform the doctor, and document the refusal, information given and witnesses (AMA form if possible)"]'::jsonb, 3, '✔ Explain the risks, inform the doctor, and document the refusal, information given and witnesses (AMA form if possible): Patients may refuse treatment.

Why the other options are wrong:
✘ Lock the patient in the ward: False imprisonment.
✘ Sedate the patient without consent: Battery.
✘ Say nothing and record nothing: Exposes the nurse legally.'),
('GSE 420 · Ethico-legal Aspects', 'In Nigeria, the Good Samaritan law', '["Fully protects any act by anyone", "Does not yet exist as comprehensive legislation, so an off-duty nurse helping at an accident should keep within basic life-saving care and document", "Forces all nurses by law to stop at every accident", "Applies only to doctors"]'::jsonb, 1, '✔ Does not yet exist as comprehensive legislation, so an off-duty nurse helping at an accident should keep within basic life-saving care and document: Proposals have been made.

Why the other options are wrong:
✘ Fully protects any act by anyone: Not in Nigeria.
✘ Forces all nurses by law to stop at every accident: No statutory duty off duty.
✘ Applies only to doctors: Not correct.'),
('GSE 420 · Ethico-legal Aspects', 'A nurse may disclose a patient''s information to the police without consent when', '["A relative asks", "The nurse wants to help a friend", "There is a court order such as a subpoena or warrant, or another legal basis such as public safety", "Any police officer asks verbally"]'::jsonb, 2, '✔ There is a court order such as a subpoena or warrant, or another legal basis such as public safety: Requests should go through the designated officer.

Why the other options are wrong:
✘ Any police officer asks verbally: Not enough by itself.
✘ A relative asks: Not without consent.
✘ The nurse wants to help a friend: Never.'),
('GSE 420 · Ethico-legal Aspects', 'A felony is an offence', '["Punishable by death or imprisonment for 3 years or more, such as murder or armed robbery", "Punishable only by a small fine", "That is always minor", "Committed only by nurses"]'::jsonb, 0, '✔ Punishable by death or imprisonment for 3 years or more, such as murder or armed robbery: Bail is at the court''s discretion.

Why the other options are wrong:
✘ Punishable only by a small fine: That is a minor offence.
✘ That is always minor: Not correct.
✘ Committed only by nurses: Not correct.'),
('GSE 420 · Ethico-legal Aspects', 'When a patient dies after a road traffic accident (a medico-legal case), the nurse should', '["Release the body to anyone without documentation", "Not remove tubes, lines or clothing that may be evidence, document carefully and inform the appropriate authority", "Remove all tubes and wash the clothes immediately", "Burn the clothing"]'::jsonb, 1, '✔ Not remove tubes, lines or clothing that may be evidence, document carefully and inform the appropriate authority: The body may need autopsy.

Why the other options are wrong:
✘ Remove all tubes and wash the clothes immediately: Destroys evidence.
✘ Release the body to anyone without documentation: Not correct.
✘ Burn the clothing: Destroys evidence.'),
('GSE 420 · Ethico-legal Aspects', 'Keeping a record of who handled evidence, when and where it was stored is called', '["Implied consent", "The duty of candour", "Res ipsa loquitur", "The chain of custody"]'::jsonb, 3, '✔ The chain of custody: It preserves the value of evidence in court.

Why the other options are wrong:
✘ The duty of candour: Openness about errors.
✘ Res ipsa loquitur: Inference of negligence.
✘ Implied consent: Emergency consent.'),
('GSE 420 · Ethico-legal Aspects', 'Which of the following is a reportable case to the police?', '["Uncomplicated appendicitis", "Routine hernia repair", "A gunshot or stab wound", "A simple fracture from a fall at home with no suspicion"]'::jsonb, 2, '✔ A gunshot or stab wound: Injuries from violence or crime must be reported.

Why the other options are wrong:
✘ A simple fracture from a fall at home with no suspicion: Not usually.
✘ Uncomplicated appendicitis: Not reportable.
✘ Routine hernia repair: Not reportable.'),
('GSE 420 · Ethico-legal Aspects', 'Lassa fever, cholera and measles must be reported to public health authorities because they are', '["Notifiable infectious diseases", "Caused by surgery", "Always fatal", "Surgical emergencies"]'::jsonb, 0, '✔ Notifiable infectious diseases: Reporting helps contain outbreaks (NCDC).

Why the other options are wrong:
✘ Surgical emergencies: Not the reason.
✘ Always fatal: Not the reason.
✘ Caused by surgery: Not correct.'),
('GSE 420 · Ethico-legal Aspects', 'A needlestick injury in theatre should be reported to', '["The patient''s family only", "Nobody if the patient looks healthy", "Occupational health (and documented as an incident)", "Social media"]'::jsonb, 2, '✔ Occupational health (and documented as an incident): Post-exposure prophylaxis may be needed urgently.

Why the other options are wrong:
✘ Nobody if the patient looks healthy: Risk cannot be judged by appearance.
✘ The patient''s family only: Not correct.
✘ Social media: Never.'),
('GSE 420 · Ethico-legal Aspects', 'The correct way to correct an error in a patient''s written record is to', '["Scribble over it completely", "Draw a single line through it, write \"error\", initial and date it", "Tear out the page", "Use correction fluid"]'::jsonb, 1, '✔ Draw a single line through it, write "error", initial and date it: Never erase, use correction fluid or tear out pages.

Why the other options are wrong:
✘ Use correction fluid: Looks like tampering.
✘ Tear out the page: Illegal tampering.
✘ Scribble over it completely: Looks like concealment.'),
('GSE 420 · Ethico-legal Aspects', 'Nursing documentation is important legally because', '["It is admissible evidence in court and shows the care given — \"if it was not written, it was not done\"", "It replaces patient consent", "It is optional in emergencies always", "It is only for hospital statistics"]'::jsonb, 0, '✔ It is admissible evidence in court and shows the care given — "if it was not written, it was not done": It also ensures continuity of care.

Why the other options are wrong:
✘ It is only for hospital statistics: Not only.
✘ It is optional in emergencies always: Should be completed as soon as possible.
✘ It replaces patient consent: Not correct.'),
('GSE 420 · Ethico-legal Aspects', 'An incident report should be', '["Written with opinions and blame", "Placed in the patient''s case notes", "Written only if someone complains", "A factual account of what happened, who was involved and the actions taken, kept separate from the patient''s notes"]'::jsonb, 3, '✔ A factual account of what happened, who was involved and the actions taken, kept separate from the patient''s notes: It supports learning and safety, not blame.

Why the other options are wrong:
✘ Placed in the patient''s case notes: Kept separate.
✘ Written with opinions and blame: Should be factual.
✘ Written only if someone complains: Should always be written.'),
('GSE 420 · Ethico-legal Aspects', 'When a nurse gives advice over the telephone, the main legal risk is', '["The call is always recorded by the police", "There is no legal risk", "Only doctors can be liable", "Inability to see and assess the patient, so advice may be wrong; the nurse must document the call fully"]'::jsonb, 3, '✔ Inability to see and assess the patient, so advice may be wrong; the nurse must document the call fully: Use protocols and check understanding.

Why the other options are wrong:
✘ There is no legal risk: There is risk.
✘ The call is always recorded by the police: Not correct.
✘ Only doctors can be liable: Nurses can be liable.'),
('GSE 420 · Ethico-legal Aspects', 'A doctor on call fails to come within a reasonable time after being called for an emergency. The nurse should', '["Document the times of calls and escalate through the chain of command", "Discharge the patient", "Perform surgery herself", "Do nothing further"]'::jsonb, 0, '✔ Document the times of calls and escalate through the chain of command: The doctor and hospital may be liable.

Why the other options are wrong:
✘ Do nothing further: Risky for the patient.
✘ Perform surgery herself: Outside scope.
✘ Discharge the patient: Unsafe.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Perioperative Course Notes II (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );

select count(*) as periop_course_notes_2_questions
  from public.questions
 where programme = 'periop' and source = 'Perioperative Course Notes II (Dec 2026)';

commit;
