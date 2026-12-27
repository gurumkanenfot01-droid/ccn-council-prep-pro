-- General Nursing Practice Bank 19: Anatomy & Physiology by body system, matched to the new illustrated A&P lessons
-- (73 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 73
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 110–220 · Anatomy & Physiology', 'The correct order of levels of body organisation is', '["Chemical → cell → tissue → organ → system → organism", "Organ → cell → tissue → system", "System → organ → cell → chemical as the building order", "Tissue → chemical → organism → cell"]'::jsonb, 0, '✔ Chemical → cell → tissue → organ → system → organism: Each level builds on the one before; for example, cells form tissues that form organs such as the heart.

Why the other options are wrong:
✘ Organ → cell → tissue → system: Out of order.
✘ Tissue → chemical → organism → cell: Out of order.
✘ System → organ → cell → chemical as the building order: That is the reverse direction.'),
('GNS 110–220 · Anatomy & Physiology', 'The organelle known as the "powerhouse" of the cell is the', '["Mitochondrion", "Nucleus", "Ribosome", "Lysosome"]'::jsonb, 0, '✔ Mitochondrion: It produces ATP through aerobic respiration; cells with high energy needs such as muscle have many.

Why the other options are wrong:
✘ Nucleus: It contains DNA and controls the cell.
✘ Ribosome: It makes proteins.
✘ Lysosome: It digests waste.'),
('GNS 110–220 · Anatomy & Physiology', 'Movement of water across a semi-permeable membrane from a dilute to a more concentrated solution is', '["Active transport", "Osmosis", "Phagocytosis", "Filtration"]'::jsonb, 1, '✔ Osmosis: This is why giving hypotonic fluid makes cells swell and hypertonic fluid makes them shrink.

Why the other options are wrong:
✘ Active transport: Active transport uses energy to move solutes.
✘ Filtration: Filtration is driven by pressure.
✘ Phagocytosis: That is engulfing particles.'),
('GNS 110–220 · Anatomy & Physiology', 'The sodium–potassium pump is an example of', '["Filtration", "Active transport, using ATP to move sodium out of and potassium into cells against their gradients", "Osmosis", "Simple diffusion"]'::jsonb, 1, '✔ Active transport, using ATP to move sodium out of and potassium into cells against their gradients: It maintains the electrical charge needed for nerve and muscle function.

Why the other options are wrong:
✘ Simple diffusion: Diffusion needs no energy and goes down the gradient.
✘ Osmosis: Osmosis moves water.
✘ Filtration: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Normal human body cells contain', '["47 chromosomes", "92 chromosomes", "46 chromosomes (23 pairs)", "23 chromosomes"]'::jsonb, 2, '✔ 46 chromosomes (23 pairs): Gametes (eggs and sperm) have 23, so fertilisation restores 46.

Why the other options are wrong:
✘ 23 chromosomes: That is gametes.
✘ 92 chromosomes: Not normal.
✘ 47 chromosomes: That occurs in trisomies such as Down syndrome.'),
('GNS 110–220 · Anatomy & Physiology', 'The type of cell division that produces eggs and sperm is', '["Binary fission", "Meiosis", "Budding", "Mitosis"]'::jsonb, 1, '✔ Meiosis: It halves the chromosome number and creates genetic variation.

Why the other options are wrong:
✘ Mitosis: Mitosis makes identical body cells for growth and repair.
✘ Binary fission: That occurs in bacteria.
✘ Budding: Not in human gametes.'),
('GNS 110–220 · Anatomy & Physiology', 'The tissue that covers body surfaces and lines organs is', '["Connective tissue", "Epithelial tissue", "Muscle tissue", "Nervous tissue"]'::jsonb, 1, '✔ Epithelial tissue: It protects, absorbs and secretes; examples are skin, gut lining and glands.

Why the other options are wrong:
✘ Connective tissue: It supports and binds.
✘ Muscle tissue: It contracts.
✘ Nervous tissue: It conducts impulses.'),
('GNS 110–220 · Anatomy & Physiology', 'Blood is classified as which type of tissue?', '["Connective tissue", "Epithelial", "Nervous", "Muscle"]'::jsonb, 0, '✔ Connective tissue: It has cells suspended in a fluid matrix (plasma).

Why the other options are wrong:
✘ Epithelial: Not correct.
✘ Muscle: Not correct.
✘ Nervous: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The muscle that separates the thoracic and abdominal cavities is the', '["Diaphragm", "Pectoralis major", "Rectus abdominis", "Psoas"]'::jsonb, 0, '✔ Diaphragm: It is also the main muscle of breathing.

Why the other options are wrong:
✘ Rectus abdominis: A muscle of the front abdominal wall.
✘ Pectoralis major: A chest muscle.
✘ Psoas: A hip flexor.'),
('GNS 110–220 · Anatomy & Physiology', 'In anatomical terms, the wrist is described as being', '["Superior to the elbow", "Proximal to the elbow", "Distal to the elbow", "Medial to the elbow"]'::jsonb, 2, '✔ Distal to the elbow: Distal means further from the trunk; proximal means nearer.

Why the other options are wrong:
✘ Proximal to the elbow: The elbow is proximal to the wrist.
✘ Medial to the elbow: Not correct.
✘ Superior to the elbow: In anatomical position the wrist is inferior.'),
('GNS 110–220 · Anatomy & Physiology', 'The term "lateral" means', '["Towards the front", "Away from the midline of the body", "Towards the head", "Towards the midline"]'::jsonb, 1, '✔ Away from the midline of the body: Medial means towards the midline.

Why the other options are wrong:
✘ Towards the midline: That is medial.
✘ Towards the front: That is anterior.
✘ Towards the head: That is superior.'),
('GNS 110–220 · Anatomy & Physiology', 'The pericardium is the', '["Heart muscle", "Inner lining of the heart chambers", "Valve between atria and ventricles", "Double-layered sac surrounding the heart"]'::jsonb, 3, '✔ Double-layered sac surrounding the heart: Fluid between its layers reduces friction; excess fluid (pericardial effusion) can compress the heart.

Why the other options are wrong:
✘ Inner lining of the heart chambers: That is the endocardium.
✘ Heart muscle: That is the myocardium.
✘ Valve between atria and ventricles: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The apex beat of the heart in an adult is normally felt in the', '["2nd right intercostal space", "Below the umbilicus", "5th left intercostal space in the mid-clavicular line", "Right side of the neck"]'::jsonb, 2, '✔ 5th left intercostal space in the mid-clavicular line: A displaced apex beat suggests an enlarged heart.

Why the other options are wrong:
✘ 2nd right intercostal space: That is where the aortic valve is heard.
✘ Right side of the neck: That is the carotid pulse.
✘ Below the umbilicus: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Normal resting cardiac output in an adult is about', '["500 ml per hour", "50 litres per minute", "5 litres per minute", "50 ml per minute"]'::jsonb, 2, '✔ 5 litres per minute: Cardiac output = stroke volume (about 70 ml) × heart rate (about 70/min).

Why the other options are wrong:
✘ 50 ml per minute: Far too low.
✘ 50 litres per minute: Far too high.
✘ 500 ml per hour: Far too low.'),
('GNS 110–220 · Anatomy & Physiology', 'The coronary arteries fill mainly during', '["Diastole, when the heart muscle relaxes", "Sleep only", "Inspiration only", "Systole"]'::jsonb, 0, '✔ Diastole, when the heart muscle relaxes: A fast heart rate shortens diastole and reduces coronary blood flow.

Why the other options are wrong:
✘ Systole: Contraction squeezes the coronary vessels.
✘ Inspiration only: Not related.
✘ Sleep only: Not related.'),
('GNS 110–220 · Anatomy & Physiology', 'Veins differ from arteries because veins', '["Have thicker muscular walls", "Have thinner walls, lower pressure and valves to prevent backflow", "Have higher pressure than arteries", "Always carry oxygenated blood"]'::jsonb, 1, '✔ Have thinner walls, lower pressure and valves to prevent backflow: The calf muscle pump helps return blood from the legs; immobility causes stasis and DVT.

Why the other options are wrong:
✘ Always carry oxygenated blood: Pulmonary veins do, but most veins carry deoxygenated blood.
✘ Have thicker muscular walls: Arteries have thicker walls.
✘ Have higher pressure than arteries: Veins have lower pressure.'),
('GNS 110–220 · Anatomy & Physiology', 'Red blood cells are mainly produced in the', '["Red bone marrow, stimulated by erythropoietin from the kidneys", "Liver in adults", "Kidney", "Spleen in adults"]'::jsonb, 0, '✔ Red bone marrow, stimulated by erythropoietin from the kidneys: In adults, red marrow is in flat bones (sternum, pelvis, skull) and ends of long bones.

Why the other options are wrong:
✘ Liver in adults: The liver makes red cells mainly in the fetus.
✘ Spleen in adults: The spleen removes old red cells.
✘ Kidney: The kidney makes erythropoietin, not red cells.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal platelet count is', '["1–2 × 10⁹/l", "150–400 × 10⁹/l", "12–16 g/dl", "4–11 × 10⁹/l"]'::jsonb, 1, '✔ 150–400 × 10⁹/l: Low platelets (thrombocytopenia) cause bruising and bleeding.

Why the other options are wrong:
✘ 4–11 × 10⁹/l: That is the white cell count.
✘ 12–16 g/dl: That is haemoglobin.
✘ 1–2 × 10⁹/l: Far too low.'),
('GNS 110–220 · Anatomy & Physiology', 'The white blood cells most numerous in normal blood, which fight bacterial infection, are', '["Eosinophils", "Neutrophils", "Lymphocytes", "Basophils"]'::jsonb, 1, '✔ Neutrophils: They make up about 40–75% of white cells and rise in bacterial infection.

Why the other options are wrong:
✘ Lymphocytes: They rise in viral infections and include T and B cells.
✘ Eosinophils: They rise in allergy and worm infection.
✘ Basophils: The least numerous.'),
('GNS 110–220 · Anatomy & Physiology', 'The universal recipient blood group is', '["AB positive", "A positive", "B negative", "O negative"]'::jsonb, 0, '✔ AB positive: It has no anti-A, anti-B or anti-D antibodies in plasma, but crossmatched blood is still given whenever possible.

Why the other options are wrong:
✘ O negative: That is the universal donor of red cells.
✘ A positive: Not universal.
✘ B negative: Not universal.'),
('GNS 110–220 · Anatomy & Physiology', 'The final step of blood clotting is', '["Release of insulin", "Conversion of fibrinogen to fibrin by thrombin, forming a mesh that traps cells", "Destruction of platelets", "Conversion of glucose to glycogen"]'::jsonb, 1, '✔ Conversion of fibrinogen to fibrin by thrombin, forming a mesh that traps cells: Clotting factors made in the liver need vitamin K.

Why the other options are wrong:
✘ Conversion of glucose to glycogen: Not clotting.
✘ Destruction of platelets: Platelets form the plug.
✘ Release of insulin: Not related.'),
('GNS 110–220 · Anatomy & Physiology', 'The trachea divides into the two main bronchi at the', '["Carina, at about the level of T4–T5", "Alveoli", "Diaphragm", "Larynx"]'::jsonb, 0, '✔ Carina, at about the level of T4–T5: The right main bronchus is wider, shorter and more vertical.

Why the other options are wrong:
✘ Larynx: Above the trachea.
✘ Alveoli: The end of the airways.
✘ Diaphragm: Not part of the airway.'),
('GNS 110–220 · Anatomy & Physiology', 'The space between the visceral and parietal pleura contains', '["The heart", "Blood vessels for gas exchange", "A thin film of pleural fluid that lets the lungs glide", "Bronchi"]'::jsonb, 2, '✔ A thin film of pleural fluid that lets the lungs glide: Air (pneumothorax), fluid (effusion), blood (haemothorax) or pus (empyema) here can collapse the lung.

Why the other options are wrong:
✘ Blood vessels for gas exchange: Not correct.
✘ The heart: The heart is in the mediastinum.
✘ Bronchi: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'During normal inspiration', '["The diaphragm contracts and flattens and the external intercostal muscles lift the ribs, enlarging the chest", "Abdominal muscles push air in", "Pressure in the lungs rises above atmospheric", "The diaphragm relaxes and rises"]'::jsonb, 0, '✔ The diaphragm contracts and flattens and the external intercostal muscles lift the ribs, enlarging the chest: Pressure in the lungs falls below atmospheric so air flows in.

Why the other options are wrong:
✘ The diaphragm relaxes and rises: That happens in expiration.
✘ Abdominal muscles push air in: Not normal inspiration.
✘ Pressure in the lungs rises above atmospheric: It falls.'),
('GNS 110–220 · Anatomy & Physiology', 'Gas exchange between the alveoli and blood occurs by', '["Filtration", "Diffusion, from high to low concentration across thin walls", "Active transport", "Osmosis"]'::jsonb, 1, '✔ Diffusion, from high to low concentration across thin walls: Oxygen moves into the blood and carbon dioxide moves out.

Why the other options are wrong:
✘ Active transport: No energy is used.
✘ Osmosis: Osmosis is water movement.
✘ Filtration: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Most oxygen in the blood is carried', '["As bicarbonate", "Dissolved in plasma", "Bound to haemoglobin in red cells (about 98%)", "In platelets"]'::jsonb, 2, '✔ Bound to haemoglobin in red cells (about 98%): Only a small amount is dissolved in plasma; anaemia reduces oxygen-carrying capacity.

Why the other options are wrong:
✘ Dissolved in plasma: Only about 2%.
✘ In platelets: Not correct.
✘ As bicarbonate: Carbon dioxide is mainly carried as bicarbonate.'),
('GNS 110–220 · Anatomy & Physiology', 'The main stimulus to breathe in a healthy person is', '["A rise in oxygen", "A rise in body temperature only", "A fall in blood glucose", "A rise in carbon dioxide (and acidity) detected by chemoreceptors"]'::jsonb, 3, '✔ A rise in carbon dioxide (and acidity) detected by chemoreceptors: The respiratory centre in the medulla responds by increasing rate and depth.

Why the other options are wrong:
✘ A rise in oxygen: Not the main stimulus.
✘ A fall in blood glucose: Not related.
✘ A rise in body temperature only: Not the main stimulus.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal tidal volume in an adult is about', '["1.5 litres", "5 litres", "500 ml", "50 ml"]'::jsonb, 2, '✔ 500 ml: It is the volume breathed in or out in a normal breath.

Why the other options are wrong:
✘ 50 ml: Too small.
✘ 5 litres: Close to total lung capacity.
✘ 1.5 litres: Too large for a normal breath.'),
('GNS 110–220 · Anatomy & Physiology', 'The respiratory centre is located in the', '["Cerebellum", "Frontal lobe", "Medulla oblongata and pons of the brainstem", "Spinal cord at L1"]'::jsonb, 2, '✔ Medulla oblongata and pons of the brainstem: Brainstem injury or opioids can depress breathing.

Why the other options are wrong:
✘ Cerebellum: Coordinates balance.
✘ Frontal lobe: Not the respiratory centre.
✘ Spinal cord at L1: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Salivary amylase begins the digestion of', '["Fat", "Protein", "Starch (carbohydrate)", "Vitamins"]'::jsonb, 2, '✔ Starch (carbohydrate): It breaks starch into maltose in the mouth.

Why the other options are wrong:
✘ Protein: Pepsin and trypsin digest protein.
✘ Fat: Lipase digests fat.
✘ Vitamins: Not digested this way.'),
('GNS 110–220 · Anatomy & Physiology', 'Pepsin, which starts protein digestion, is secreted by the', '["Pancreas", "Salivary glands", "Stomach, as inactive pepsinogen activated by hydrochloric acid", "Large intestine"]'::jsonb, 2, '✔ Stomach, as inactive pepsinogen activated by hydrochloric acid: Acid also kills swallowed germs.

Why the other options are wrong:
✘ Pancreas: The pancreas secretes trypsin.
✘ Salivary glands: They secrete amylase.
✘ Large intestine: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Intrinsic factor, made by the stomach, is needed to absorb', '["Glucose", "Iron in the duodenum", "Vitamin B12 in the terminal ileum", "Vitamin C"]'::jsonb, 2, '✔ Vitamin B12 in the terminal ileum: Lack of intrinsic factor causes pernicious anaemia.

Why the other options are wrong:
✘ Iron in the duodenum: Iron needs acid and vitamin C, not intrinsic factor.
✘ Vitamin C: Not needed.
✘ Glucose: Not needed.'),
('GNS 110–220 · Anatomy & Physiology', 'The function of bile is to', '["Kill bacteria in the mouth", "Digest protein", "Emulsify fats into small droplets so lipase can digest them", "Make insulin"]'::jsonb, 2, '✔ Emulsify fats into small droplets so lipase can digest them: Bile is made in the liver and stored in the gallbladder.

Why the other options are wrong:
✘ Digest protein: Not its role.
✘ Kill bacteria in the mouth: Not its role.
✘ Make insulin: Not its role.'),
('GNS 110–220 · Anatomy & Physiology', 'Most absorption of nutrients takes place in the', '["Small intestine, whose villi and microvilli give a huge surface area", "Rectum", "Stomach", "Oesophagus"]'::jsonb, 0, '✔ Small intestine, whose villi and microvilli give a huge surface area: The jejunum and ileum absorb most nutrients.

Why the other options are wrong:
✘ Stomach: Little absorption apart from alcohol and some drugs.
✘ Oesophagus: No absorption.
✘ Rectum: Mainly stores faeces.'),
('GNS 110–220 · Anatomy & Physiology', 'Absorbed nutrients travel from the intestine to the liver in the', '["Hepatic artery", "Hepatic portal vein", "Inferior vena cava", "Pulmonary vein"]'::jsonb, 1, '✔ Hepatic portal vein: The liver processes and stores nutrients before they reach the general circulation.

Why the other options are wrong:
✘ Hepatic artery: It supplies oxygenated blood to the liver.
✘ Inferior vena cava: It drains blood from the liver to the heart.
✘ Pulmonary vein: Carries blood from the lungs.'),
('GNS 110–220 · Anatomy & Physiology', 'Bacteria in the large intestine produce', '["Bile", "Vitamin C", "Insulin", "Vitamin K"]'::jsonb, 3, '✔ Vitamin K: Newborns lack these bacteria, which is one reason they receive vitamin K at birth.

Why the other options are wrong:
✘ Vitamin C: Not produced by gut bacteria.
✘ Insulin: Not produced.
✘ Bile: Made by the liver.'),
('GNS 110–220 · Anatomy & Physiology', 'A function of the liver is to', '["Filter urine", "Produce insulin", "Produce red cells in adults", "Convert ammonia into urea, make albumin and clotting factors, store glycogen and detoxify drugs"]'::jsonb, 3, '✔ Convert ammonia into urea, make albumin and clotting factors, store glycogen and detoxify drugs: Liver failure causes confusion, bleeding, oedema and jaundice.

Why the other options are wrong:
✘ Produce insulin: That is the pancreas.
✘ Produce red cells in adults: That is the bone marrow.
✘ Filter urine: That is the kidney.'),
('GNS 110–220 · Anatomy & Physiology', 'The pancreas is described as both exocrine and endocrine because it', '["Stores bile", "Only produces hormones", "Only produces enzymes", "Releases digestive enzymes into the duodenum and hormones (insulin and glucagon) into the blood"]'::jsonb, 3, '✔ Releases digestive enzymes into the duodenum and hormones (insulin and glucagon) into the blood: The islets of Langerhans are the endocrine part.

Why the other options are wrong:
✘ Only produces hormones: It also produces enzymes.
✘ Only produces enzymes: It also produces hormones.
✘ Stores bile: The gallbladder stores bile.'),
('GNS 110–220 · Anatomy & Physiology', 'The kidneys are described as retroperitoneal because they', '["Lie behind the peritoneum on the posterior abdominal wall", "Lie in the pelvis", "Are inside the peritoneal cavity", "Lie in the chest"]'::jsonb, 0, '✔ Lie behind the peritoneum on the posterior abdominal wall: They lie at about T12–L3; the right kidney is slightly lower because of the liver.

Why the other options are wrong:
✘ Lie in the pelvis: The bladder lies in the pelvis.
✘ Are inside the peritoneal cavity: They are behind it.
✘ Lie in the chest: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Filtration of blood in the kidney takes place in the', '["Collecting duct", "Urethra", "Glomerulus within Bowman''s capsule", "Ureter"]'::jsonb, 2, '✔ Glomerulus within Bowman''s capsule: About 180 litres of filtrate are formed per day, most of which is reabsorbed.

Why the other options are wrong:
✘ Collecting duct: Reabsorbs water under ADH.
✘ Ureter: Carries urine to the bladder.
✘ Urethra: Carries urine out of the body.'),
('GNS 110–220 · Anatomy & Physiology', 'Most reabsorption of glucose, water and salts occurs in the', '["Urethra", "Glomerulus", "Proximal convoluted tubule", "Bladder"]'::jsonb, 2, '✔ Proximal convoluted tubule: Glucose appears in urine when blood levels exceed the kidney''s threshold, as in diabetes.

Why the other options are wrong:
✘ Bladder: The bladder stores urine.
✘ Glomerulus: Filtration occurs here.
✘ Urethra: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Antidiuretic hormone acts on the kidney to', '["Increase sodium excretion", "Lower blood pressure", "Increase water reabsorption in the collecting ducts, producing concentrated urine", "Increase urine volume"]'::jsonb, 2, '✔ Increase water reabsorption in the collecting ducts, producing concentrated urine: ADH comes from the posterior pituitary; lack of it causes diabetes insipidus.

Why the other options are wrong:
✘ Increase urine volume: It reduces urine volume.
✘ Increase sodium excretion: Not its main action.
✘ Lower blood pressure: It tends to raise it.'),
('GNS 110–220 · Anatomy & Physiology', 'Aldosterone causes the kidney to', '["Excrete sodium and retain potassium", "Make red cells", "Retain sodium and water and excrete potassium", "Excrete all water"]'::jsonb, 2, '✔ Retain sodium and water and excrete potassium: It is released from the adrenal cortex as part of the renin–angiotensin–aldosterone system.

Why the other options are wrong:
✘ Excrete sodium and retain potassium: The opposite.
✘ Excrete all water: Not correct.
✘ Make red cells: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Renin is released by the kidneys in response to', '["Eating protein", "High blood pressure", "High blood glucose", "Low blood pressure or reduced blood flow to the kidneys"]'::jsonb, 3, '✔ Low blood pressure or reduced blood flow to the kidneys: It starts the cascade that produces angiotensin II and aldosterone, raising BP.

Why the other options are wrong:
✘ High blood pressure: High BP suppresses renin.
✘ High blood glucose: Not the trigger.
✘ Eating protein: Not the trigger.'),
('GNS 110–220 · Anatomy & Physiology', 'Total body water in an adult is about', '["90% of body weight", "25% of body weight", "10% of body weight", "60% of body weight, two-thirds inside cells"]'::jsonb, 3, '✔ 60% of body weight, two-thirds inside cells: Infants have a higher proportion and older people less.

Why the other options are wrong:
✘ 10% of body weight: Far too low.
✘ 90% of body weight: Too high.
✘ 25% of body weight: Too low.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal serum sodium range is', '["3.5–5.0 mmol/l", "2.2–2.6 mmol/l", "95–105 mmol/l", "135–145 mmol/l"]'::jsonb, 3, '✔ 135–145 mmol/l: Low sodium causes confusion and fits; high sodium suggests dehydration.

Why the other options are wrong:
✘ 3.5–5.0 mmol/l: That is potassium.
✘ 2.2–2.6 mmol/l: That is calcium.
✘ 95–105 mmol/l: That is approximately chloride.'),
('GNS 110–220 · Anatomy & Physiology', 'The central nervous system consists of the', '["Brain and spinal cord", "Autonomic nerves only", "Cranial nerves only", "Heart and lungs"]'::jsonb, 0, '✔ Brain and spinal cord: The peripheral nervous system includes cranial and spinal nerves.

Why the other options are wrong:
✘ Cranial nerves only: Peripheral.
✘ Autonomic nerves only: Peripheral.
✘ Heart and lungs: Not nervous system.'),
('GNS 110–220 · Anatomy & Physiology', 'The part of the neurone that carries impulses away from the cell body is the', '["Axon", "Dendrite", "Nucleus", "Synapse"]'::jsonb, 0, '✔ Axon: Dendrites carry impulses towards the cell body; myelin around axons speeds conduction.

Why the other options are wrong:
✘ Dendrite: Carries impulses towards the cell body.
✘ Synapse: The junction between neurones.
✘ Nucleus: Controls the cell.'),
('GNS 110–220 · Anatomy & Physiology', 'The part of the brain that coordinates balance and smooth movement is the', '["Cerebellum", "Hypothalamus", "Frontal lobe", "Medulla"]'::jsonb, 0, '✔ Cerebellum: Damage causes unsteady gait (ataxia) and poor coordination.

Why the other options are wrong:
✘ Medulla: Controls breathing and heart rate.
✘ Frontal lobe: Controls voluntary movement and thinking.
✘ Hypothalamus: Controls temperature, hunger and hormones.'),
('GNS 110–220 · Anatomy & Physiology', 'The occipital lobe of the brain is responsible for', '["Balance", "Hearing", "Vision", "Smell only"]'::jsonb, 2, '✔ Vision: Damage can cause loss of part of the visual field.

Why the other options are wrong:
✘ Hearing: That is the temporal lobe.
✘ Smell only: The olfactory pathways.
✘ Balance: That is the cerebellum.'),
('GNS 110–220 · Anatomy & Physiology', 'A stroke affecting the left cerebral hemisphere usually causes weakness of the', '["Face only on the left", "Both legs only", "Right side of the body, often with speech problems", "Left side of the body"]'::jsonb, 2, '✔ Right side of the body, often with speech problems: Motor fibres cross in the medulla; speech areas are usually on the left.

Why the other options are wrong:
✘ Left side of the body: The opposite side is affected.
✘ Both legs only: Not typical.
✘ Face only on the left: Not typical.'),
('GNS 110–220 · Anatomy & Physiology', 'The innermost layer of the meninges is the', '["Arachnoid mater", "Periosteum", "Dura mater", "Pia mater"]'::jsonb, 3, '✔ Pia mater: From outside in, the meninges are dura mater, arachnoid mater and pia mater; CSF flows in the subarachnoid space.

Why the other options are wrong:
✘ Dura mater: The outermost layer.
✘ Arachnoid mater: The middle layer.
✘ Periosteum: Covers bone.'),
('GNS 110–220 · Anatomy & Physiology', 'A lumbar puncture is performed below L1–L2 because', '["There is no CSF above L1", "The brain is located there", "The spinal cord ends at about L1–L2 in adults, so the needle is below the cord", "The kidneys are there"]'::jsonb, 2, '✔ The spinal cord ends at about L1–L2 in adults, so the needle is below the cord: It is usually done at L3–L4 or L4–L5.

Why the other options are wrong:
✘ The brain is located there: Not correct.
✘ There is no CSF above L1: CSF surrounds the whole cord and brain.
✘ The kidneys are there: Not the reason.'),
('GNS 110–220 · Anatomy & Physiology', 'The correct order of a reflex arc is', '["Receptor → sensory neurone → relay neurone (spinal cord) → motor neurone → effector", "Effector → motor neurone → receptor", "Motor neurone → sensory neurone → effector", "Brain → receptor → muscle"]'::jsonb, 0, '✔ Receptor → sensory neurone → relay neurone (spinal cord) → motor neurone → effector: The response happens before the brain is aware.

Why the other options are wrong:
✘ Effector → motor neurone → receptor: Reversed.
✘ Brain → receptor → muscle: The brain is not needed first.
✘ Motor neurone → sensory neurone → effector: Wrong order.'),
('GNS 110–220 · Anatomy & Physiology', 'The cranial nerve responsible for hearing and balance is', '["The optic nerve (II)", "The facial nerve (VII)", "The vestibulocochlear nerve (VIII)", "The vagus nerve (X)"]'::jsonb, 2, '✔ The vestibulocochlear nerve (VIII): Damage causes deafness, tinnitus and vertigo.

Why the other options are wrong:
✘ The optic nerve (II): Vision.
✘ The facial nerve (VII): Facial movement.
✘ The vagus nerve (X): Heart, lungs and gut.'),
('GNS 110–220 · Anatomy & Physiology', 'Stimulation of the sympathetic nervous system causes', '["Sleep", "Increased heart rate, raised blood pressure, dilated pupils and bronchi, and reduced gut activity", "Increased saliva and digestion", "Slower heart rate and constricted pupils"]'::jsonb, 1, '✔ Increased heart rate, raised blood pressure, dilated pupils and bronchi, and reduced gut activity: It prepares the body for "fight or flight".

Why the other options are wrong:
✘ Slower heart rate and constricted pupils: That is parasympathetic.
✘ Increased saliva and digestion: That is parasympathetic.
✘ Sleep: Not the effect.'),
('GNS 110–220 · Anatomy & Physiology', 'Rods in the retina are responsible for', '["Vision in dim light, and need vitamin A", "Producing tears", "Colour vision", "Hearing"]'::jsonb, 0, '✔ Vision in dim light, and need vitamin A: Cones detect colour and detail in bright light.

Why the other options are wrong:
✘ Colour vision: That is cones.
✘ Hearing: Not related.
✘ Producing tears: That is the lacrimal gland.'),
('GNS 110–220 · Anatomy & Physiology', 'The three ossicles of the middle ear are', '["Pinna, canal and eardrum", "Atlas, axis and sternum", "Cochlea, vestibule and canals", "Malleus, incus and stapes"]'::jsonb, 3, '✔ Malleus, incus and stapes: They transmit vibrations from the eardrum to the cochlea.

Why the other options are wrong:
✘ Cochlea, vestibule and canals: These are parts of the inner ear.
✘ Pinna, canal and eardrum: These are outer ear structures.
✘ Atlas, axis and sternum: Not ear bones.'),
('GNS 110–220 · Anatomy & Physiology', 'Endocrine glands differ from exocrine glands because endocrine glands', '["Only produce enzymes", "Always have ducts", "Are ductless and release hormones directly into the blood", "Are found only in the skin"]'::jsonb, 2, '✔ Are ductless and release hormones directly into the blood: Exocrine glands such as sweat and salivary glands release secretions through ducts.

Why the other options are wrong:
✘ Always have ducts: That is exocrine.
✘ Only produce enzymes: Not correct.
✘ Are found only in the skin: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The hormones released by the posterior pituitary are', '["Insulin and glucagon", "Growth hormone and prolactin", "Cortisol and adrenaline", "ADH (antidiuretic hormone) and oxytocin"]'::jsonb, 3, '✔ ADH (antidiuretic hormone) and oxytocin: They are made in the hypothalamus and stored in the posterior pituitary.

Why the other options are wrong:
✘ Growth hormone and prolactin: These come from the anterior pituitary.
✘ Insulin and glucagon: These come from the pancreas.
✘ Cortisol and adrenaline: These come from the adrenal gland.'),
('GNS 110–220 · Anatomy & Physiology', 'Thyroid hormones (T3 and T4) mainly control', '["The body''s metabolic rate", "Milk ejection", "Blood calcium only", "Blood glucose only"]'::jsonb, 0, '✔ The body''s metabolic rate: Hyperthyroidism speeds up metabolism; hypothyroidism slows it down.

Why the other options are wrong:
✘ Blood calcium only: Calcitonin and parathyroid hormone affect calcium.
✘ Blood glucose only: Insulin and glucagon.
✘ Milk ejection: That is oxytocin.'),
('GNS 110–220 · Anatomy & Physiology', 'Signs of hyperthyroidism include', '["Low blood sugar only", "Weight loss despite good appetite, heat intolerance, tremor, fast pulse and bulging eyes", "Weight gain, cold intolerance and slow pulse", "Bradycardia and constipation"]'::jsonb, 1, '✔ Weight loss despite good appetite, heat intolerance, tremor, fast pulse and bulging eyes: Graves'' disease is a common cause.

Why the other options are wrong:
✘ Weight gain, cold intolerance and slow pulse: These are signs of hypothyroidism.
✘ Low blood sugar only: Not typical.
✘ Bradycardia and constipation: Hypothyroid features.'),
('GNS 110–220 · Anatomy & Physiology', 'Parathyroid hormone acts to', '["Lower blood glucose", "Raise blood calcium by releasing calcium from bone and increasing absorption", "Increase metabolic rate", "Lower blood calcium"]'::jsonb, 1, '✔ Raise blood calcium by releasing calcium from bone and increasing absorption: Damage to the parathyroids during thyroidectomy can cause low calcium and tetany.

Why the other options are wrong:
✘ Lower blood calcium: That is calcitonin.
✘ Lower blood glucose: That is insulin.
✘ Increase metabolic rate: That is thyroid hormone.'),
('GNS 110–220 · Anatomy & Physiology', 'Glucagon is released when', '["Blood glucose falls, and it raises glucose by breaking down liver glycogen", "Blood glucose rises after a meal", "The patient sleeps", "Blood calcium rises"]'::jsonb, 0, '✔ Blood glucose falls, and it raises glucose by breaking down liver glycogen: Glucagon injection is used to treat severe hypoglycaemia.

Why the other options are wrong:
✘ Blood glucose rises after a meal: Insulin is released then.
✘ Blood calcium rises: Not related.
✘ The patient sleeps: Not the trigger.'),
('GNS 110–220 · Anatomy & Physiology', 'Negative feedback in the body works by', '["Making a change bigger and bigger", "Increasing blood pressure without limit", "Reversing a change to bring a value back to normal", "Stopping all hormone release permanently"]'::jsonb, 2, '✔ Reversing a change to bring a value back to normal: For example, rising glucose triggers insulin, which lowers glucose, which then reduces insulin release.

Why the other options are wrong:
✘ Making a change bigger and bigger: That is positive feedback.
✘ Stopping all hormone release permanently: Not correct.
✘ Increasing blood pressure without limit: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The vertebral column has', '["12 cervical, 7 thoracic and 5 lumbar", "5 cervical, 12 thoracic and 7 lumbar", "7 cervical, 5 thoracic and 12 lumbar", "7 cervical, 12 thoracic and 5 lumbar vertebrae, plus the sacrum and coccyx"]'::jsonb, 3, '✔ 7 cervical, 12 thoracic and 5 lumbar vertebrae, plus the sacrum and coccyx: The atlas (C1) and axis (C2) allow nodding and rotation of the head.

Why the other options are wrong:
✘ 12 cervical, 7 thoracic and 5 lumbar: Wrong numbers.
✘ 5 cervical, 12 thoracic and 7 lumbar: Wrong numbers.
✘ 7 cervical, 5 thoracic and 12 lumbar: Wrong numbers.'),
('GNS 110–220 · Anatomy & Physiology', 'The longest and strongest bone in the body is the', '["Femur", "Tibia", "Radius", "Humerus"]'::jsonb, 0, '✔ Femur: Fracture of the neck of femur is common in older women after falls.

Why the other options are wrong:
✘ Tibia: Long but shorter than the femur.
✘ Humerus: Upper arm bone.
✘ Radius: Forearm bone.'),
('GNS 110–220 · Anatomy & Physiology', 'Cells that build new bone are called', '["Osteoblasts", "Erythrocytes", "Osteoclasts", "Chondrocytes"]'::jsonb, 0, '✔ Osteoblasts: Osteoclasts break bone down; the balance between them changes in osteoporosis.

Why the other options are wrong:
✘ Osteoclasts: They resorb bone.
✘ Chondrocytes: Cartilage cells.
✘ Erythrocytes: Red blood cells.'),
('GNS 110–220 · Anatomy & Physiology', 'The knee and elbow are examples of which type of joint?', '["Fibrous joints", "Synovial hinge joints, allowing movement mainly in one plane", "Pivot joints", "Cartilaginous joints"]'::jsonb, 1, '✔ Synovial hinge joints, allowing movement mainly in one plane: The hip and shoulder are ball-and-socket joints.

Why the other options are wrong:
✘ Fibrous joints: Immovable, like skull sutures.
✘ Cartilaginous joints: Slightly movable, like intervertebral discs.
✘ Pivot joints: Like the atlas–axis joint.'),
('GNS 110–220 · Anatomy & Physiology', 'Smooth muscle is found in', '["The walls of the gut, blood vessels, bladder and uterus, and is involuntary", "The tongue only", "The biceps", "The heart only"]'::jsonb, 0, '✔ The walls of the gut, blood vessels, bladder and uterus, and is involuntary: Skeletal muscle is voluntary; cardiac muscle is found only in the heart.

Why the other options are wrong:
✘ The biceps: Skeletal muscle.
✘ The heart only: That is cardiac muscle.
✘ The tongue only: Skeletal muscle.'),
('GNS 110–220 · Anatomy & Physiology', 'The outermost layer of the skin is the', '["Epidermis, which is constantly renewed and contains melanin", "Dermis", "Periosteum", "Subcutaneous layer"]'::jsonb, 0, '✔ Epidermis, which is constantly renewed and contains melanin: The dermis below contains vessels, nerves, glands and hair follicles.

Why the other options are wrong:
✘ Dermis: The middle layer.
✘ Subcutaneous layer: The deepest layer, mainly fat.
✘ Periosteum: Covers bone.'),
('GNS 110–220 · Anatomy & Physiology', 'The skin helps regulate body temperature by', '["Storing bile", "Sweating and widening of skin blood vessels to lose heat, and narrowing vessels and shivering to keep heat", "Making red cells", "Producing insulin"]'::jsonb, 1, '✔ Sweating and widening of skin blood vessels to lose heat, and narrowing vessels and shivering to keep heat: Burns and large wounds disturb this, risking hypothermia.

Why the other options are wrong:
✘ Producing insulin: Not a skin function.
✘ Storing bile: Not a skin function.
✘ Making red cells: Not a skin function.'),
('GNS 110–220 · Anatomy & Physiology', 'Vitamin D is produced in the skin when it is exposed to', '["Cold water", "Darkness", "Sunlight (ultraviolet B)", "Smoke"]'::jsonb, 2, '✔ Sunlight (ultraviolet B): Vitamin D helps absorb calcium; deficiency causes rickets in children and osteomalacia in adults.

Why the other options are wrong:
✘ Cold water: Not correct.
✘ Darkness: Not correct.
✘ Smoke: Not correct.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 19 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 19 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 19 (Dec 2026)'
 group by programme order by programme;

commit;
