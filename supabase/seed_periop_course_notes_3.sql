-- Perioperative Nursing: Course Notes III practice questions (urological surgery, bladder and urethra anatomy, stones and pyelolithotomy, paediatric surgery, thoracic incisions, neuro theatre, lateral violence, Leininger)
-- (261 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative Nursing app sees these.
--   PON 411 · Anatomy & Physiology: 22
--   PON 413 · Principles & Practice of Perioperative Nursing: 38
--   PON 423 · Cardiothoracic Surgery: 17
--   PON 423 · Neurosurgery: 11
--   PON 423 · Paediatric Surgery: 71
--   PON 423 · Urology: 102
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 423 · Urology', 'About what percentage of genitourinary injuries involve the kidney?', '["About 65%", "About 5%", "100%", "About 25%"]'::jsonb, 0, '✔ About 65%: The kidney is the most commonly injured urological organ. It is hurt in up to 10% of patients with significant abdominal trauma, mostly young men.

Why the other options are wrong:
✘ About 5%: This is far too low. Most genitourinary injuries involve the kidney.
✘ About 25%: This underestimates kidney injury. The kidney accounts for roughly two-thirds.
✘ 100%: The bladder, urethra, ureters and genitals are also injured.'),
('PON 423 · Urology', 'The commonest mechanism of renal injury is', '["Blunt trauma, such as road traffic crashes, falls and sport", "Penetrating gunshot wounds", "Injury during surgery", "Burns"]'::jsonb, 0, '✔ Blunt trauma, such as road traffic crashes, falls and sport: Most renal injuries are blunt. Penetrating injuries (gunshot, stab wounds) are less common but more often need surgery.

Why the other options are wrong:
✘ Penetrating gunshot wounds: These occur, especially with violent crime, but are less common than blunt injuries.
✘ Injury during surgery: Iatrogenic injury happens but is uncommon.
✘ Burns: Burns do not usually injure the kidney directly.'),
('PON 423 · Urology', 'A renal laceration deeper than 1 cm that does NOT involve the collecting system is graded as', '["Grade I", "Grade III", "Grade V", "Grade II"]'::jsonb, 1, '✔ Grade III: Grade II is a laceration under 1 cm. Grade IV extends into the collecting system (urine leak) or involves the main vessels.

Why the other options are wrong:
✘ Grade I: Grade I is a contusion or non-expanding subcapsular haematoma.
✘ Grade II: Grade II lacerations are less than 1 cm deep.
✘ Grade V: Grade V is a shattered kidney or hilar avulsion.'),
('PON 423 · Urology', 'A shattered kidney or avulsion of the renal hilum is classified as', '["Grade II", "Grade V renal injury", "Grade III", "Grade I"]'::jsonb, 1, '✔ Grade V renal injury: It is the most severe grade and often needs nephrectomy, especially if the patient is unstable.

Why the other options are wrong:
✘ Grade I: Grade I is the mildest, a bruise or small haematoma.
✘ Grade III: Grade III is a deep laceration that spares the collecting system.
✘ Grade II: Grade II is a superficial laceration.'),
('PON 423 · Urology', 'A renal laceration that extends into the collecting system, causing a urine leak, is', '["Grade III", "Grade II", "Grade IV", "Grade I"]'::jsonb, 2, '✔ Grade IV: Grade IV also includes main renal artery or vein injury with contained bleeding. Many are still managed without surgery if the patient is stable.

Why the other options are wrong:
✘ Grade I: Grade I involves no laceration.
✘ Grade II: Grade II is less than 1 cm deep and spares the collecting system.
✘ Grade III: Grade III is deeper than 1 cm but spares the collecting system.'),
('PON 423 · Urology', 'Which investigation is preferred for a haemodynamically stable patient with suspected kidney injury?', '["Mantoux test", "Contrast-enhanced CT scan", "Lumbar puncture", "Plain chest X-ray"]'::jsonb, 1, '✔ Contrast-enhanced CT scan: CT shows the grade of injury, urine leak, bleeding and other organ injuries, and confirms the other kidney works.

Why the other options are wrong:
✘ Plain chest X-ray: This does not show kidney injury.
✘ Mantoux test: This tests for TB exposure.
✘ Lumbar puncture: This examines CSF and has no role here.'),
('PON 423 · Urology', 'Before removing an injured kidney, the surgeon must confirm that', '["The patient''s blood group is O", "The opposite kidney is present and functioning", "The haematuria has stopped", "The patient has fasted for 6 hours"]'::jsonb, 1, '✔ The opposite kidney is present and functioning: A patient may have only one functioning kidney. Removing it would cause kidney failure.

Why the other options are wrong:
✘ The patient''s blood group is O: Blood group is needed for transfusion, not to decide on nephrectomy.
✘ The haematuria has stopped: Ongoing bleeding is often why nephrectomy is needed.
✘ The patient has fasted for 6 hours: In an emergency, fasting is not required.'),
('PON 423 · Urology', 'Most grade I–III blunt kidney injuries are treated with', '["Conservative care with bed rest, IV fluids, analgesia, antibiotics and close monitoring", "Immediate nephrectomy", "Lithotripsy", "Discharge home with no follow-up"]'::jsonb, 0, '✔ Conservative care with bed rest, IV fluids, analgesia, antibiotics and close monitoring: The kidney usually heals. Surgery or embolisation is reserved for ongoing bleeding or instability.

Why the other options are wrong:
✘ Immediate nephrectomy: Most kidneys can be saved.
✘ Discharge home with no follow-up: These patients need observation for bleeding.
✘ Lithotripsy: Lithotripsy breaks stones and is not used for trauma.'),
('PON 423 · Urology', 'In a patient with renal trauma, why does the nurse keep serial urine samples in labelled containers?', '["To see whether the haematuria is clearing or getting worse", "To measure specific gravity for diabetes", "To test for pregnancy only", "To send all of them for culture"]'::jsonb, 0, '✔ To see whether the haematuria is clearing or getting worse: Lightening urine suggests healing. Darkening urine suggests continued bleeding.

Why the other options are wrong:
✘ To test for pregnancy only: Pregnancy testing does not need serial samples.
✘ To measure specific gravity for diabetes: This is not the main purpose.
✘ To send all of them for culture: Culture is not needed for every sample.'),
('PON 423 · Urology', 'Dark brown urine after a crush injury may indicate', '["Excess vitamin C", "Normal concentrated urine", "Myoglobinuria from muscle breakdown", "Bilirubin from biliary atresia"]'::jsonb, 2, '✔ Myoglobinuria from muscle breakdown: Myoglobin can block the kidney tubules and cause acute kidney injury. Fluids are increased to flush the kidneys.

Why the other options are wrong:
✘ Normal concentrated urine: Brown urine after crush injury needs investigation.
✘ Bilirubin from biliary atresia: Biliary atresia occurs in infants, not after crush injury.
✘ Excess vitamin C: Vitamin C does not turn urine brown.'),
('PON 423 · Urology', 'Adult polycystic kidney disease is inherited as', '["An X-linked condition affecting only males", "An autosomal dominant condition, so each child of an affected parent has a 50% chance of inheriting it", "A non-inherited infection", "An autosomal recessive condition with a 25% risk"]'::jsonb, 1, '✔ An autosomal dominant condition, so each child of an affected parent has a 50% chance of inheriting it: It usually shows at 30–40 years with hypertension, haematuria, flank pain and enlarged kidneys.

Why the other options are wrong:
✘ An autosomal recessive condition with a 25% risk: This describes the infantile form, which is rarer.
✘ An X-linked condition affecting only males: ADPKD affects males and females equally.
✘ A non-inherited infection: PKD is genetic.'),
('PON 423 · Urology', 'Which is a typical feature of adult polycystic kidney disease?', '["Symptoms always begin at birth", "Single small kidney on one side", "Normal kidney function for life in all patients", "Hypertension with bilaterally enlarged kidneys"]'::jsonb, 3, '✔ Hypertension with bilaterally enlarged kidneys: Cysts enlarge and destroy kidney tissue. Haematuria, flank heaviness, UTI and stones are also common.

Why the other options are wrong:
✘ Single small kidney on one side: PKD usually affects both kidneys, which become large.
✘ Symptoms always begin at birth: The adult form usually appears at 30–40 years.
✘ Normal kidney function for life in all patients: Many progress to kidney failure.'),
('PON 423 · Urology', 'There is no cure for polycystic kidney disease. Nephrectomy may be needed when', '["The patient is first diagnosed", "The patient has mild hypertension", "Pain, bleeding or infection becomes a chronic serious problem", "The cysts are seen on ultrasound"]'::jsonb, 2, '✔ Pain, bleeding or infection becomes a chronic serious problem: Otherwise care focuses on controlling BP, treating infections and preparing for dialysis or transplant.

Why the other options are wrong:
✘ The patient is first diagnosed: Early surgery is not needed.
✘ The cysts are seen on ultrasound: Cysts alone do not require removal.
✘ The patient has mild hypertension: Hypertension is treated with drugs.'),
('PON 423 · Urology', 'Alport syndrome is characterised by haematuria together with', '["Polydactyly", "Hypoglycaemia and jaundice", "Sensorineural deafness and eye (lens) abnormalities", "Club foot and cleft palate"]'::jsonb, 2, '✔ Sensorineural deafness and eye (lens) abnormalities: It is a hereditary nephritis, usually X-linked, so males are more severely affected.

Why the other options are wrong:
✘ Club foot and cleft palate: These are not part of Alport syndrome.
✘ Hypoglycaemia and jaundice: These are not features of Alport syndrome.
✘ Polydactyly: This is not linked with Alport syndrome.'),
('PON 423 · Urology', 'Treatment of Alport syndrome is mainly', '["Supportive, such as BP control, with dialysis or transplant for kidney failure", "Immediate bilateral nephrectomy", "Antibiotics for 6 weeks", "High-dose corticosteroids, which cure it"]'::jsonb, 0, '✔ Supportive, such as BP control, with dialysis or transplant for kidney failure: Corticosteroids and cytotoxic drugs do not help.

Why the other options are wrong:
✘ High-dose corticosteroids, which cure it: Steroids are not effective.
✘ Antibiotics for 6 weeks: It is not an infection.
✘ Immediate bilateral nephrectomy: This is not the treatment.'),
('PON 423 · Urology', 'A horseshoe kidney is one in which', '["There is a double renal pelvis and ureter", "The two kidneys are joined at their lower poles across the midline", "One kidney is absent", "The kidney lies in the pelvis without rising"]'::jsonb, 1, '✔ The two kidneys are joined at their lower poles across the midline: It is the commonest fusion anomaly. It works but is prone to stones, infection and obstruction.

Why the other options are wrong:
✘ The kidney lies in the pelvis without rising: This is an ectopic (pelvic) kidney.
✘ There is a double renal pelvis and ureter: This is a duplex kidney.
✘ One kidney is absent: This is renal agenesis.'),
('PON 423 · Urology', 'An ectopic (pelvic) kidney occurs when the kidney', '["Fails to ascend from the pelvis during development", "Is joined to the other kidney", "Is full of cysts", "Has two ureters"]'::jsonb, 0, '✔ Fails to ascend from the pelvis during development: It is supplied by several small arteries and usually functions, though it is more easily injured.

Why the other options are wrong:
✘ Is joined to the other kidney: This is a fused (horseshoe) kidney.
✘ Has two ureters: This is duplication.
✘ Is full of cysts: This describes polycystic disease.'),
('PON 423 · Urology', 'Probably the commonest congenital anomaly of the urinary tract is', '["Alport syndrome", "Duplication of the renal pelvis and ureter (duplex kidney)", "Horseshoe kidney", "Bladder exstrophy"]'::jsonb, 1, '✔ Duplication of the renal pelvis and ureter (duplex kidney): When disease affects only one half, a heminephrectomy is often the right treatment.

Why the other options are wrong:
✘ Bladder exstrophy: This is rare, about 1 in 30,000–50,000 births.
✘ Horseshoe kidney: This is the commonest fusion anomaly, but duplication is more common overall.
✘ Alport syndrome: This is a rare inherited nephritis.'),
('PON 423 · Urology', 'During development the kidney normally rotates so that the renal pelvis faces', '["Upwards towards the diaphragm", "Medially", "Laterally", "Backwards towards the spine"]'::jsonb, 1, '✔ Medially: It rotates through about 90°. A malrotated kidney keeps its pelvis facing forward but usually functions normally.

Why the other options are wrong:
✘ Laterally: The calyces point laterally, but the pelvis faces medially.
✘ Upwards towards the diaphragm: This is not the normal direction.
✘ Backwards towards the spine: The pelvis faces medially, not backwards.'),
('PON 423 · Urology', 'The commonest organism causing urinary tract infection is', '["Escherichia coli", "Candida albicans", "Clostridium tetani", "Staphylococcus aureus"]'::jsonb, 0, '✔ Escherichia coli: It comes from the bowel and ascends the urethra. Proteus, Klebsiella, Enterococcus and Pseudomonas are other causes.

Why the other options are wrong:
✘ Staphylococcus aureus: It causes some UTIs but is not the commonest.
✘ Candida albicans: Fungal UTIs occur mainly with catheters, diabetes or antibiotics.
✘ Clostridium tetani: This causes tetanus.'),
('PON 423 · Urology', 'Acute pyelonephritis is infection of the', '["Prostate only", "Renal parenchyma and collecting system, usually ascending from the bladder", "Bladder only", "Urethra only"]'::jsonb, 1, '✔ Renal parenchyma and collecting system, usually ascending from the bladder: It causes fever, chills, flank pain and costovertebral angle tenderness.

Why the other options are wrong:
✘ Urethra only: This is urethritis.
✘ Bladder only: This is cystitis.
✘ Prostate only: This is prostatitis.'),
('PON 423 · Urology', 'Which feature best distinguishes pyelonephritis from simple cystitis?', '["Fever with chills and flank (loin) pain", "Frequency of urination", "Cloudy urine", "Burning on passing urine"]'::jsonb, 0, '✔ Fever with chills and flank (loin) pain: Cystitis causes dysuria, frequency and suprapubic pain without high fever.

Why the other options are wrong:
✘ Burning on passing urine: This occurs in both.
✘ Frequency of urination: This occurs in both.
✘ Cloudy urine: This occurs in both.'),
('PON 423 · Urology', 'Which is a predisposing factor for acute pyelonephritis?', '["Voiding after intercourse", "Drinking plenty of water", "Vesicoureteric reflux, obstruction (stones, BPH) or a long-term catheter", "Male sex in young adults"]'::jsonb, 2, '✔ Vesicoureteric reflux, obstruction (stones, BPH) or a long-term catheter: These allow bacteria to reach the kidney or stop urine draining.

Why the other options are wrong:
✘ Drinking plenty of water: This reduces UTI risk.
✘ Voiding after intercourse: This reduces UTI risk.
✘ Male sex in young adults: Young men have a low UTI risk.'),
('PON 423 · Urology', 'Before starting antibiotics for suspected pyelonephritis, the nurse should', '["Send a urine sample for culture and sensitivity", "Wait for the culture result before giving any antibiotic to a septic patient", "Do nothing until the fever settles", "Give antibiotics first and test urine a week later"]'::jsonb, 0, '✔ Send a urine sample for culture and sensitivity: Antibiotics can be changed later to match the organism''s sensitivity.

Why the other options are wrong:
✘ Give antibiotics first and test urine a week later: Cultures may then be negative.
✘ Wait for the culture result before giving any antibiotic to a septic patient: A septic patient needs antibiotics without delay after cultures are taken.
✘ Do nothing until the fever settles: Untreated pyelonephritis can cause sepsis.'),
('PON 423 · Urology', 'A patient with fever, flank pain and a stone blocking the ureter has an infected, obstructed kidney. The key treatment is', '["Elective lithotripsy in 6 weeks", "Urgent drainage of the kidney by nephrostomy or ureteric stent, with antibiotics", "Oral antibiotics at home", "Fluid restriction"]'::jsonb, 1, '✔ Urgent drainage of the kidney by nephrostomy or ureteric stent, with antibiotics: Antibiotics cannot work properly while infected urine is trapped. This is a urological emergency.

Why the other options are wrong:
✘ Oral antibiotics at home: This is inadequate and dangerous.
✘ Fluid restriction: Fluids are needed for sepsis.
✘ Elective lithotripsy in 6 weeks: Delay can be fatal.'),
('PON 423 · Urology', 'Recurrent episodes of pyelonephritis can lead to', '["Hypospadias", "Kidney stones made of cystine", "Renal scarring and chronic pyelonephritis with loss of kidney function", "Bladder exstrophy"]'::jsonb, 2, '✔ Renal scarring and chronic pyelonephritis with loss of kidney function: Each infection can damage kidney tissue, especially in children with reflux.

Why the other options are wrong:
✘ Kidney stones made of cystine: Cystine stones are inherited, not caused by infection.
✘ Bladder exstrophy: This is congenital.
✘ Hypospadias: This is congenital.'),
('PON 423 · Urology', 'Which kidney tumour is benign and often found by chance on a scan?', '["Renal cell carcinoma", "Urothelial carcinoma of the renal pelvis", "Wilms'' tumour", "Angiomyolipoma"]'::jsonb, 3, '✔ Angiomyolipoma: Oncocytoma and papillary adenoma are other benign tumours. Many are found incidentally.

Why the other options are wrong:
✘ Renal cell carcinoma: This is malignant.
✘ Wilms'' tumour: This is a malignant tumour of children.
✘ Urothelial carcinoma of the renal pelvis: This is malignant.'),
('PON 423 · Urology', 'The most important risk factor for renal cell carcinoma is', '["Being female", "Previous appendicectomy", "Cigarette smoking", "Drinking plenty of water"]'::jsonb, 2, '✔ Cigarette smoking: Obesity, hypertension, cystic kidney disease on dialysis, and asbestos or cadmium exposure are other risks.

Why the other options are wrong:
✘ Drinking plenty of water: This is not a risk factor.
✘ Previous appendicectomy: This is not a risk factor.
✘ Being female: RCC is about twice as common in men.'),
('PON 423 · Urology', 'Renal cell carcinoma most commonly presents with', '["Projectile vomiting", "Pale stools and dark urine in a newborn", "Haematuria, flank pain or a mass", "Hearing loss"]'::jsonb, 2, '✔ Haematuria, flank pain or a mass: Many patients are diagnosed late because early symptoms are absent. Weight loss, fever, hypertension and anaemia may occur.

Why the other options are wrong:
✘ Projectile vomiting: This suggests pyloric stenosis in infants.
✘ Pale stools and dark urine in a newborn: This suggests biliary atresia.
✘ Hearing loss: This suggests Alport syndrome.'),
('PON 423 · Urology', 'In Robson staging of renal cell carcinoma, tumour extending into the renal vein or inferior vena cava is', '["Stage II", "Stage I", "Stage III", "Stage IV"]'::jsonb, 2, '✔ Stage III: Stage III also includes regional lymph node spread. Stage IV means adjacent organs or distant metastases.

Why the other options are wrong:
✘ Stage I: Stage I is confined within the renal capsule.
✘ Stage II: Stage II extends into perinephric fat within Gerota''s fascia.
✘ Stage IV: Stage IV involves adjacent organs or distant spread.'),
('PON 423 · Urology', 'The treatment of choice for stage I and II renal cell carcinoma is', '["Chemotherapy alone", "Radiotherapy alone", "Radical nephrectomy (or partial nephrectomy for small tumours)", "Observation only"]'::jsonb, 2, '✔ Radical nephrectomy (or partial nephrectomy for small tumours): Surgery offers the best chance of cure. RCC responds poorly to standard chemotherapy.

Why the other options are wrong:
✘ Chemotherapy alone: RCC is not very sensitive to standard chemotherapy.
✘ Radiotherapy alone: Radiotherapy is mainly palliative in RCC.
✘ Observation only: Untreated cancer will spread.'),
('PON 423 · Urology', 'Cryoablation of a kidney tumour works by', '["Injecting BCG into the kidney", "Heating the tumour with radio waves", "Freezing the tumour through a probe placed into it", "Removing the whole kidney through a flank incision"]'::jsonb, 2, '✔ Freezing the tumour through a probe placed into it: It is used when major surgery is unsafe. Radiofrequency ablation uses heat instead.

Why the other options are wrong:
✘ Heating the tumour with radio waves: This is radiofrequency ablation.
✘ Removing the whole kidney through a flank incision: This is nephrectomy.
✘ Injecting BCG into the kidney: BCG is used inside the bladder for bladder cancer.'),
('PON 423 · Urology', 'Renal cell carcinoma commonly spreads to the', '["Skin only", "Eyes only", "Lungs, liver and bones", "It never spreads"]'::jsonb, 2, '✔ Lungs, liver and bones: It can also grow into the renal vein and inferior vena cava.

Why the other options are wrong:
✘ Eyes only: The eye is not a common site.
✘ Skin only: Skin metastases are uncommon.
✘ It never spreads: RCC often spreads before diagnosis.'),
('PON 423 · Urology', 'After nephrectomy through a flank incision near the 11th or 12th rib, the nurse should watch especially for', '["Pneumothorax, haemorrhage and reduced urine output", "Hearing loss", "Hypoglycaemia only", "Cleft palate"]'::jsonb, 0, '✔ Pneumothorax, haemorrhage and reduced urine output: The pleura lies close to these ribs and can be opened. The remaining kidney must be monitored carefully.

Why the other options are wrong:
✘ Hypoglycaemia only: This is not the main risk.
✘ Cleft palate: This is congenital and unrelated.
✘ Hearing loss: This is unrelated.'),
('PON 411 · Anatomy & Physiology', 'The urinary bladder lies', '["In the upper abdomen beside the liver", "In the anterior part of the lesser pelvis, just behind the pubic symphysis", "Behind the rectum", "Inside the peritoneal cavity in adults"]'::jsonb, 1, '✔ In the anterior part of the lesser pelvis, just behind the pubic symphysis: In men the rectum lies behind it. In women the uterus and vagina lie behind it.

Why the other options are wrong:
✘ In the upper abdomen beside the liver: The bladder is a pelvic organ.
✘ Behind the rectum: The bladder is in front of the rectum.
✘ Inside the peritoneal cavity in adults: It lies below the peritoneum, which only covers its superior surface.'),
('PON 411 · Anatomy & Physiology', 'In young children the bladder is', '["Absent until puberty", "Entirely inside the pelvis, as in adults", "Located in the chest", "An abdominopelvic organ, lying partly in the abdomen"]'::jsonb, 3, '✔ An abdominopelvic organ, lying partly in the abdomen: It becomes entirely pelvic after puberty. This is why a child''s full bladder is easily felt above the pubis.

Why the other options are wrong:
✘ Entirely inside the pelvis, as in adults: The child''s pelvis is too small to hold it.
✘ Located in the chest: This is incorrect.
✘ Absent until puberty: The bladder forms before birth.'),
('PON 411 · Anatomy & Physiology', 'An empty bladder is shaped like a', '["Flat disc", "Perfect sphere", "Long tube", "Tetrahedron (a pyramid with a triangular base)"]'::jsonb, 3, '✔ Tetrahedron (a pyramid with a triangular base): When full it becomes ovoid and rises towards the umbilicus.

Why the other options are wrong:
✘ Perfect sphere: The empty bladder is pyramidal. A full bladder is ovoid.
✘ Long tube: The ureter and urethra are tubes.
✘ Flat disc: This is incorrect.'),
('PON 411 · Anatomy & Physiology', 'The apex of the bladder is attached to the', '["Kidneys", "Pubic symphysis directly", "Sacrum", "Median umbilical ligament, the remnant of the urachus"]'::jsonb, 3, '✔ Median umbilical ligament, the remnant of the urachus: The urachus connected the bladder to the umbilicus in the fetus. If it stays open, urine leaks at the umbilicus.

Why the other options are wrong:
✘ Pubic symphysis directly: The apex lies behind the symphysis but is attached to the median umbilical ligament.
✘ Sacrum: The sacrum is behind the rectum.
✘ Kidneys: The ureters connect the kidneys to the bladder.'),
('PON 411 · Anatomy & Physiology', 'The lowest and most fixed part of the bladder is the', '["Neck", "Apex", "Superior surface", "Dome"]'::jsonb, 0, '✔ Neck: The urethra leaves through the neck. In men it rests on the prostate.

Why the other options are wrong:
✘ Apex: The apex points forwards and upwards.
✘ Superior surface: This moves upwards as the bladder fills.
✘ Dome: The dome is the upper part that rises on filling.'),
('PON 411 · Anatomy & Physiology', 'In men, the base of the bladder is separated from the rectum by the', '["Vesicouterine pouch", "Diaphragm", "Rectovesical pouch, with the seminal vesicles and vas deferens", "Pouch of Douglas only"]'::jsonb, 2, '✔ Rectovesical pouch, with the seminal vesicles and vas deferens: In women, the vesicouterine pouch lies between the bladder and the uterus.

Why the other options are wrong:
✘ Vesicouterine pouch: This is in women.
✘ Pouch of Douglas only: The pouch of Douglas (rectouterine) is in women between the uterus and rectum.
✘ Diaphragm: The diaphragm separates the chest from the abdomen.'),
('PON 411 · Anatomy & Physiology', 'The trigone of the bladder is the smooth triangular area between', '["The apex and the two inferolateral surfaces", "The pubic symphysis and the umbilicus", "The two ureteric orifices and the internal urethral orifice", "The two kidneys and the bladder"]'::jsonb, 2, '✔ The two ureteric orifices and the internal urethral orifice: It does not change shape on filling and is very sensitive. Tumours at the trigone often need cystectomy.

Why the other options are wrong:
✘ The two kidneys and the bladder: This is not the trigone.
✘ The pubic symphysis and the umbilicus: These are external landmarks.
✘ The apex and the two inferolateral surfaces: These are external parts of the bladder.'),
('PON 411 · Anatomy & Physiology', 'The bladder is lined by', '["Keratinised stratified squamous epithelium", "Simple cuboidal epithelium", "Transitional epithelium (urothelium)", "Ciliated columnar epithelium"]'::jsonb, 2, '✔ Transitional epithelium (urothelium): It stretches from many cell layers to a few as the bladder fills and resists absorption of urine.

Why the other options are wrong:
✘ Ciliated columnar epithelium: This lines the airways.
✘ Keratinised stratified squamous epithelium: This forms the skin.
✘ Simple cuboidal epithelium: This lines some kidney tubules and glands.'),
('PON 411 · Anatomy & Physiology', 'The smooth muscle of the bladder wall that contracts to empty it is called the', '["Levator ani", "Psoas", "Detrusor muscle", "Cremaster"]'::jsonb, 2, '✔ Detrusor muscle: Parasympathetic nerves (S2–S4) make it contract during voiding.

Why the other options are wrong:
✘ Levator ani: This is a pelvic floor muscle.
✘ Cremaster: This raises the testis.
✘ Psoas: This is a hip flexor muscle.'),
('PON 411 · Anatomy & Physiology', 'An adult usually feels the first urge to pass urine when the bladder contains about', '["3,000 ml", "20–30 ml", "1,500 ml", "200–300 ml"]'::jsonb, 3, '✔ 200–300 ml: Discomfort occurs at about 400–600 ml, the usual capacity.

Why the other options are wrong:
✘ 20–30 ml: This is too little to cause an urge.
✘ 1,500 ml: This is a normal daily output, not the urge volume.
✘ 3,000 ml: This is massive over-distension.'),
('PON 411 · Anatomy & Physiology', 'Normal adult urine output is about', '["5,000 ml per day", "50 ml per day", "150 ml per day", "1,500 ml per day"]'::jsonb, 3, '✔ 1,500 ml per day: Less urine is made at night because of ADH. Output varies with fluid intake.

Why the other options are wrong:
✘ 150 ml per day: This would be severe oliguria.
✘ 5,000 ml per day: This would be polyuria.
✘ 50 ml per day: This would be near anuria.'),
('PON 411 · Anatomy & Physiology', 'The main arteries supplying the bladder come from the', '["External iliac artery", "Renal artery", "Coeliac trunk", "Internal iliac artery (superior and inferior vesical arteries)"]'::jsonb, 3, '✔ Internal iliac artery (superior and inferior vesical arteries): In women the vaginal artery replaces the inferior vesical artery.

Why the other options are wrong:
✘ External iliac artery: This mainly supplies the lower limb.
✘ Renal artery: This supplies the kidney.
✘ Coeliac trunk: This supplies the upper abdominal organs.'),
('PON 411 · Anatomy & Physiology', 'Parasympathetic nerves from S2, S3 and S4 cause', '["Contraction of the detrusor and relaxation of the internal sphincter, so the bladder empties", "Voluntary contraction of the external sphincter", "Relaxation of the detrusor so the bladder fills", "No effect on the bladder"]'::jsonb, 0, '✔ Contraction of the detrusor and relaxation of the internal sphincter, so the bladder empties: Hence the memory aid "S2, 3, 4 keeps the pee off the floor".

Why the other options are wrong:
✘ Relaxation of the detrusor so the bladder fills: This is the sympathetic action.
✘ Voluntary contraction of the external sphincter: This is the pudendal (somatic) nerve.
✘ No effect on the bladder: They are the main nerves of emptying.'),
('PON 411 · Anatomy & Physiology', 'Voluntary control of the external urethral sphincter is through the', '["Pudendal nerve (S2–S4)", "Vagus nerve", "Femoral nerve", "Phrenic nerve"]'::jsonb, 0, '✔ Pudendal nerve (S2–S4): This somatic nerve lets us hold urine on purpose.

Why the other options are wrong:
✘ Vagus nerve: The vagus does not supply the bladder sphincter.
✘ Phrenic nerve: This supplies the diaphragm.
✘ Femoral nerve: This supplies the front of the thigh.'),
('PON 411 · Anatomy & Physiology', 'Sympathetic nerves (T11–L2) to the bladder', '["Relax the detrusor and contract the bladder neck, helping storage", "Have no role in the bladder", "Control the external sphincter voluntarily", "Contract the detrusor to empty the bladder"]'::jsonb, 0, '✔ Relax the detrusor and contract the bladder neck, helping storage: They also close the bladder neck during ejaculation.

Why the other options are wrong:
✘ Contract the detrusor to empty the bladder: This is the parasympathetic action.
✘ Control the external sphincter voluntarily: This is the pudendal nerve.
✘ Have no role in the bladder: They help the bladder fill and store urine.'),
('PON 411 · Anatomy & Physiology', 'Lymph from the bladder drains mainly to the', '["Inguinal nodes only", "Axillary nodes", "External iliac lymph nodes", "Cervical nodes"]'::jsonb, 2, '✔ External iliac lymph nodes: Some drains to the internal iliac and obturator nodes. This matters in staging bladder cancer.

Why the other options are wrong:
✘ Axillary nodes: These drain the arm and breast.
✘ Cervical nodes: These drain the head and neck.
✘ Inguinal nodes only: The inguinal nodes drain the lower limb and perineum.'),
('PON 411 · Anatomy & Physiology', 'The retropubic space (of Retzius) lies between the', '["Uterus and the rectum", "Kidney and the diaphragm", "Bladder and the pubic bone", "Bladder and the rectum"]'::jsonb, 2, '✔ Bladder and the pubic bone: It contains fat and is opened in retropubic and suprapubic approaches.

Why the other options are wrong:
✘ Bladder and the rectum: This is the rectovesical pouch in men.
✘ Kidney and the diaphragm: This is not the retropubic space.
✘ Uterus and the rectum: This is the pouch of Douglas.'),
('PON 411 · Anatomy & Physiology', 'The approximate length of the male urethra is', '["50 cm", "1 cm", "4 cm", "18–20 cm"]'::jsonb, 3, '✔ 18–20 cm: The female urethra is only about 4 cm, which is why women get more UTIs.

Why the other options are wrong:
✘ 4 cm: This is the female urethra.
✘ 50 cm: This is far too long.
✘ 1 cm: This is far too short.'),
('PON 411 · Anatomy & Physiology', 'The narrowest and shortest part of the male urethra, often torn in pelvic fractures, is the', '["Spongy (penile) urethra", "Prostatic urethra", "Membranous urethra", "Bladder neck"]'::jsonb, 2, '✔ Membranous urethra: It passes through the external sphincter and urogenital diaphragm.

Why the other options are wrong:
✘ Prostatic urethra: This is the widest and most dilatable part.
✘ Spongy (penile) urethra: This is the longest part.
✘ Bladder neck: This is part of the bladder.'),
('PON 411 · Anatomy & Physiology', 'Women get urinary tract infections more often than men mainly because', '["The female urethra is short and close to the vagina and anus", "Women drink more water", "Women have longer urethras", "Women have no urethral sphincter"]'::jsonb, 0, '✔ The female urethra is short and close to the vagina and anus: Bacteria from the bowel reach the bladder easily.

Why the other options are wrong:
✘ Women drink more water: More water lowers UTI risk.
✘ Women have no urethral sphincter: Women do have urethral sphincters.
✘ Women have longer urethras: The female urethra is much shorter.'),
('PON 411 · Anatomy & Physiology', 'Most of the bladder develops from the', '["Neural tube", "Foregut", "Urogenital sinus (vesicourethral canal)", "Mesonephric duct only"]'::jsonb, 2, '✔ Urogenital sinus (vesicourethral canal): The apex comes from the allantois (urachus).

Why the other options are wrong:
✘ Neural tube: This forms the brain and spinal cord.
✘ Foregut: This forms the oesophagus, stomach and duodenum.
✘ Mesonephric duct only: The mesonephric duct contributes to the trigone but not the whole bladder.'),
('PON 411 · Anatomy & Physiology', 'A baby leaks urine from the umbilicus. This suggests', '["Omphalocele", "A patent urachus (urachal fistula)", "Pyloric stenosis", "Hypospadias"]'::jsonb, 1, '✔ A patent urachus (urachal fistula): The urachus should close before birth to form the median umbilical ligament.

Why the other options are wrong:
✘ Hypospadias: This is an abnormal urethral opening on the penis.
✘ Pyloric stenosis: This causes vomiting.
✘ Omphalocele: This is bowel in a sac at the umbilicus, not urine leakage.'),
('PON 423 · Urology', 'The commonest type of bladder rupture, usually associated with pelvic fractures, is', '["Extraperitoneal rupture", "Urethral stricture", "Intraperitoneal rupture", "Bladder contusion with no leak"]'::jsonb, 0, '✔ Extraperitoneal rupture: Bony fragments or shearing forces tear the bladder below the peritoneum. Most heal with catheter drainage.

Why the other options are wrong:
✘ Intraperitoneal rupture: This follows a blow to a full bladder and is less common.
✘ Bladder contusion with no leak: Contusions are common but are not ruptures.
✘ Urethral stricture: A stricture is a narrowing, not a rupture.'),
('PON 423 · Urology', 'Intraperitoneal bladder rupture typically occurs when', '["A urethral catheter is passed gently", "The patient has cystitis", "The bladder is empty and well protected", "A full bladder receives a direct blow, tearing the dome"]'::jsonb, 3, '✔ A full bladder receives a direct blow, tearing the dome: Urine leaks into the peritoneal cavity (uroascites) and causes peritonitis.

Why the other options are wrong:
✘ The bladder is empty and well protected: An empty bladder lies low in the pelvis and is rarely ruptured into the peritoneum.
✘ A urethral catheter is passed gently: Correct catheterisation does not rupture the bladder.
✘ The patient has cystitis: Infection does not rupture the bladder.'),
('PON 423 · Urology', 'The investigation that confirms bladder rupture is', '["Urine dipstick only", "Plain chest X-ray", "Retrograde cystography, usually CT cystography with at least 300–350 ml of contrast", "Electrocardiogram"]'::jsonb, 2, '✔ Retrograde cystography, usually CT cystography with at least 300–350 ml of contrast: The bladder must be filled well, or a small tear may be missed.

Why the other options are wrong:
✘ Plain chest X-ray: This does not show the bladder.
✘ Urine dipstick only: Dipstick shows blood but not a rupture.
✘ Electrocardiogram: This assesses the heart.'),
('PON 423 · Urology', 'A man with a pelvic fracture has blood at the urethral meatus. The nurse should', '["Pass the catheter only if the patient agrees", "Pass a large urethral catheter quickly", "Apply a penile clamp", "Not pass a urethral catheter until a retrograde urethrogram has excluded urethral injury"]'::jsonb, 3, '✔ Not pass a urethral catheter until a retrograde urethrogram has excluded urethral injury: A catheter could turn a partial tear into a complete one. A suprapubic catheter may be needed.

Why the other options are wrong:
✘ Pass a large urethral catheter quickly: This could worsen a urethral injury.
✘ Pass the catheter only if the patient agrees: Consent does not make it safe.
✘ Apply a penile clamp: This is not appropriate.'),
('PON 423 · Urology', 'Uncomplicated extraperitoneal bladder rupture is usually treated with', '["Catheter drainage for 10–14 days, then a cystogram before removal", "Lithotripsy", "Immediate open repair in every case", "No treatment"]'::jsonb, 0, '✔ Catheter drainage for 10–14 days, then a cystogram before removal: About 85% heal within 7–10 days and nearly all within 3 weeks.

Why the other options are wrong:
✘ Immediate open repair in every case: Surgery is reserved for complicated cases.
✘ No treatment: The bladder must be drained to heal.
✘ Lithotripsy: Lithotripsy treats stones.'),
('PON 423 · Urology', 'Which extraperitoneal bladder injury still needs surgical repair?', '["A small leak with free urine drainage", "One involving the bladder neck, bone fragments in the bladder, or a rectal or vaginal tear", "A simple contusion", "One in a patient who prefers surgery"]'::jsonb, 1, '✔ One involving the bladder neck, bone fragments in the bladder, or a rectal or vaginal tear: These will not heal well with a catheter alone and risk incontinence or fistula.

Why the other options are wrong:
✘ A simple contusion: Contusions need catheter drainage only.
✘ A small leak with free urine drainage: This usually heals with a catheter.
✘ One in a patient who prefers surgery: Surgery depends on the injury, not preference.'),
('PON 423 · Urology', 'Why does intraperitoneal bladder rupture always need surgery?', '["Because catheters cannot be inserted", "Urine keeps leaking into the abdomen even with a catheter in place", "Because it heals faster with surgery than all other injuries", "Because it never causes peritonitis"]'::jsonb, 1, '✔ Urine keeps leaking into the abdomen even with a catheter in place: The tear will not seal itself and the patient develops peritonitis and sepsis.

Why the other options are wrong:
✘ Because it never causes peritonitis: It does cause peritonitis.
✘ Because catheters cannot be inserted: Catheters can be inserted, but they do not stop the leak.
✘ Because it heals faster with surgery than all other injuries: The reason is the continuing leak.'),
('PON 423 · Urology', 'During surgical repair of a bladder injury, a pelvic haematoma should be', '["Left undisturbed", "Opened and evacuated in every case", "Drained with a needle", "Packed with dry gauze and left"]'::jsonb, 0, '✔ Left undisturbed: Opening it can cause torrential bleeding from pelvic veins and may lead to infection.

Why the other options are wrong:
✘ Opened and evacuated in every case: This risks major haemorrhage.
✘ Packed with dry gauze and left: This is not the standard practice.
✘ Drained with a needle: This is not done.'),
('PON 423 · Urology', 'The bladder is closed after repair of a rupture with', '["Non-absorbable silk in one layer", "Tissue glue only", "Two layers of absorbable sutures, made watertight", "Skin staples"]'::jsonb, 2, '✔ Two layers of absorbable sutures, made watertight: Non-absorbable sutures inside the bladder act as a nidus for stones.

Why the other options are wrong:
✘ Non-absorbable silk in one layer: Non-absorbable sutures can form bladder stones.
✘ Skin staples: Staples are not used inside the bladder.
✘ Tissue glue only: Glue cannot hold a bladder closed under pressure.'),
('PON 423 · Urology', 'After closing the bladder at repair, the surgeon tests the closure by', '["Pressing on the abdomen", "Taking a chest X-ray", "Asking the patient to pass urine on the table", "Filling the bladder with saline through the catheter to look for leaks"]'::jsonb, 3, '✔ Filling the bladder with saline through the catheter to look for leaks: Any leak is repaired before the abdomen is closed.

Why the other options are wrong:
✘ Pressing on the abdomen: This does not test the repair.
✘ Taking a chest X-ray: This does not test the bladder.
✘ Asking the patient to pass urine on the table: The patient is anaesthetised.'),
('PON 423 · Urology', 'After bladder repair, before the urinary catheters are removed, the patient should have', '["A cystogram to confirm healing and no leak", "A lumbar puncture", "Nothing, the catheter can be removed on day 2", "A barium meal"]'::jsonb, 0, '✔ A cystogram to confirm healing and no leak: Catheters usually stay for 10–14 days. Then a voiding trial is done.

Why the other options are wrong:
✘ A lumbar puncture: This is unrelated.
✘ A barium meal: This examines the stomach.
✘ Nothing, the catheter can be removed on day 2: Early removal risks leakage.'),
('PON 423 · Urology', 'The pelvic drain after bladder repair is usually removed', '["After about 48–72 hours, when its output is low", "Only when the urethral catheter is removed", "On the day of surgery", "After 6 weeks"]'::jsonb, 0, '✔ After about 48–72 hours, when its output is low: A high output may mean a urine leak.

Why the other options are wrong:
✘ On the day of surgery: It is too early.
✘ After 6 weeks: This is far too long and increases infection risk.
✘ Only when the urethral catheter is removed: The drain usually comes out first.'),
('PON 423 · Urology', 'Mortality after traumatic bladder rupture (up to about 20%) is mainly due to', '["The bladder injury alone", "Associated injuries such as pelvic fractures and other organ injuries", "Cystography", "Catheter insertion"]'::jsonb, 1, '✔ Associated injuries such as pelvic fractures and other organ injuries: The bladder injury itself is rarely fatal when treated correctly.

Why the other options are wrong:
✘ The bladder injury alone: Associated injuries cause most deaths.
✘ Catheter insertion: Catheterisation is part of treatment.
✘ Cystography: Cystography is a safe investigation.'),
('PON 423 · Urology', 'During laparoscopic surgery, a sign of bladder injury is', '["Gas filling the urine drainage bag", "Warm skin", "A normal stable pulse", "Clear urine flowing normally"]'::jsonb, 0, '✔ Gas filling the urine drainage bag: Gas passing into the bladder means the bladder wall has been breached.

Why the other options are wrong:
✘ A normal stable pulse: This does not suggest injury.
✘ Clear urine flowing normally: This is normal.
✘ Warm skin: This is unrelated.'),
('PON 423 · Urology', 'Most bladder diverticula are', '["Acquired, from raised bladder pressure caused by outlet obstruction", "Always congenital", "Caused by kidney stones only", "Caused by too much water intake"]'::jsonb, 0, '✔ Acquired, from raised bladder pressure caused by outlet obstruction: Causes include BPH, urethral stricture and posterior urethral valves. Congenital diverticula are less common.

Why the other options are wrong:
✘ Always congenital: Most are acquired.
✘ Caused by too much water intake: Fluid intake does not cause diverticula.
✘ Caused by kidney stones only: Stones may form inside diverticula but do not cause them.'),
('PON 423 · Urology', 'Why does urine stagnating in a bladder diverticulum cause problems?', '["It causes hearing loss", "It leads to infection, stone formation and sometimes tumour", "It protects the bladder from infection", "It increases urine output"]'::jsonb, 1, '✔ It leads to infection, stone formation and sometimes tumour: The diverticulum has little muscle so it cannot empty.

Why the other options are wrong:
✘ It increases urine output: It does not increase output.
✘ It causes hearing loss: This is unrelated.
✘ It protects the bladder from infection: Stagnant urine promotes infection.'),
('PON 423 · Urology', 'During diverticulectomy, why is a ureteric catheter passed into the nearby ureter early in the operation?', '["To drain the kidney permanently", "To give chemotherapy", "To identify and protect the ureter from injury", "To measure blood pressure"]'::jsonb, 2, '✔ To identify and protect the ureter from injury: Diverticula often lie close to the ureteric orifice.

Why the other options are wrong:
✘ To drain the kidney permanently: It is a temporary guide.
✘ To give chemotherapy: This is not its purpose.
✘ To measure blood pressure: This is not its purpose.'),
('PON 423 · Urology', 'The size, shape and relationship of a bladder diverticulum to the ureteric orifice are best shown by', '["ECG", "Cystoscopy and cystography", "Chest X-ray", "Blood culture"]'::jsonb, 1, '✔ Cystoscopy and cystography: Ultrasound shows the diverticulum but less detail about its relationship to the ureter.

Why the other options are wrong:
✘ Chest X-ray: This does not show the bladder.
✘ Blood culture: This detects bacteraemia.
✘ ECG: This assesses the heart.'),
('PON 423 · Urology', 'Bladder exstrophy is a condition in which', '["The bladder is absent", "The bladder has a pouch", "The bladder is open and exposed on the lower abdominal wall at birth", "The bladder is unusually large"]'::jsonb, 2, '✔ The bladder is open and exposed on the lower abdominal wall at birth: It is rare (about 1 in 30,000–50,000 births) and comes with separated pubic bones and epispadias.

Why the other options are wrong:
✘ The bladder is absent: This is bladder agenesis, which is extremely rare.
✘ The bladder is unusually large: This is megacystis.
✘ The bladder has a pouch: This is a diverticulum.'),
('PON 423 · Urology', 'Before surgery, the exposed bladder in exstrophy should be covered with', '["Nothing, so air dries it", "Dry gauze tightly packed", "Clean plastic film or a moist non-adherent dressing", "Antiseptic-soaked cotton wool"]'::jsonb, 2, '✔ Clean plastic film or a moist non-adherent dressing: Dry gauze sticks to and damages the delicate mucosa. Keep the baby warm.

Why the other options are wrong:
✘ Dry gauze tightly packed: Dry gauze adheres and injures the mucosa.
✘ Nothing, so air dries it: Drying damages the mucosa.
✘ Antiseptic-soaked cotton wool: Antiseptics and cotton wool irritate and stick to the mucosa.'),
('PON 423 · Urology', 'Bladder exstrophy closure is ideally done', '["Only in adulthood", "At 10 years of age", "Within the first 48–72 hours of life, when the pelvis is still pliable", "Never, it heals by itself"]'::jsonb, 2, '✔ Within the first 48–72 hours of life, when the pelvis is still pliable: Early closure improves results. Further staged operations follow.

Why the other options are wrong:
✘ At 10 years of age: Waiting this long makes closure harder.
✘ Only in adulthood: Surgery is done in infancy.
✘ Never, it heals by itself: Surgery is necessary.'),
('PON 423 · Urology', 'A neurogenic bladder caused by damage to the sacral cord or cauda equina is usually', '["Caused by E. coli infection", "Small and spastic with urgency", "Completely normal", "Flaccid, filling up with retention and overflow incontinence"]'::jsonb, 3, '✔ Flaccid, filling up with retention and overflow incontinence: Spinal cord injury above the sacral segments usually gives a spastic, reflex bladder.

Why the other options are wrong:
✘ Small and spastic with urgency: This follows injury above the sacral cord.
✘ Completely normal: Nerve damage changes bladder function.
✘ Caused by E. coli infection: It is caused by nerve damage, though infections are common.'),
('PON 423 · Urology', 'The usual long-term management of a flaccid neurogenic bladder is', '["No treatment needed", "Clean intermittent self-catheterisation", "Permanent fluid restriction", "Immediate cystectomy"]'::jsonb, 1, '✔ Clean intermittent self-catheterisation: Regular emptying protects the kidneys and reduces infection.

Why the other options are wrong:
✘ Permanent fluid restriction: This increases infection and stone risk.
✘ Immediate cystectomy: This is not first-line.
✘ No treatment needed: Retention can damage the kidneys.'),
('PON 423 · Urology', 'Cystitis is most commonly caused by', '["Eating spicy food", "Viruses spread by coughing", "E. coli ascending the urethra from the bowel", "Kidney stones only"]'::jsonb, 2, '✔ E. coli ascending the urethra from the bowel: E. coli thrives in urine. Women are much more prone because of the short urethra.

Why the other options are wrong:
✘ Viruses spread by coughing: Cystitis is usually bacterial and not spread by coughing.
✘ Kidney stones only: Stones can contribute but are not the usual cause.
✘ Eating spicy food: Spicy food may irritate but does not cause infection.'),
('PON 423 · Urology', 'Which is a classic symptom of cystitis?', '["Absence of any urinary symptoms", "Frequency, urgency and dysuria with cloudy, smelly urine", "Painless haematuria in an elderly smoker", "Projectile vomiting"]'::jsonb, 1, '✔ Frequency, urgency and dysuria with cloudy, smelly urine: Fever, chills and loin pain suggest spread to the kidneys.

Why the other options are wrong:
✘ Projectile vomiting: This suggests pyloric stenosis.
✘ Painless haematuria in an elderly smoker: This suggests bladder cancer.
✘ Absence of any urinary symptoms: Cystitis causes urinary symptoms.'),
('PON 423 · Urology', 'Which person with cystitis symptoms should always be assessed by a doctor?', '["Only people with no symptoms", "A healthy young woman with one mild episode that settles in a day", "Nobody, cystitis is never serious", "A man, or a woman who is pregnant, over 65, diabetic or has fever and loin pain"]'::jsonb, 3, '✔ A man, or a woman who is pregnant, over 65, diabetic or has fever and loin pain: Cystitis in men often has an underlying cause such as an enlarged prostate.

Why the other options are wrong:
✘ A healthy young woman with one mild episode that settles in a day: This may settle without treatment, though she should seek help if it persists.
✘ Nobody, cystitis is never serious: Untreated infection can spread to the kidneys.
✘ Only people with no symptoms: People with symptoms need assessment.'),
('PON 423 · Urology', 'A woman''s cystitis symptoms persist, but urine cultures are repeatedly negative and antibiotics do not help. The likely diagnosis is', '["Urethral stricture", "Acute pyelonephritis", "Interstitial cystitis, a chronic non-infective inflammation of the bladder wall", "Bladder exstrophy"]'::jsonb, 2, '✔ Interstitial cystitis, a chronic non-infective inflammation of the bladder wall: It is managed differently from bacterial cystitis.

Why the other options are wrong:
✘ Acute pyelonephritis: This causes fever and positive cultures.
✘ Bladder exstrophy: This is congenital and obvious at birth.
✘ Urethral stricture: This causes a poor stream rather than these symptoms.'),
('PON 423 · Urology', 'Which advice helps prevent recurrent cystitis?', '["Wipe from back to front", "Hold urine as long as possible", "Drink plenty of fluids, pass urine when the urge comes and after intercourse, and wipe from front to back", "Use perfumed douches daily"]'::jsonb, 2, '✔ Drink plenty of fluids, pass urine when the urge comes and after intercourse, and wipe from front to back: Avoid douches and spermicides, wear cotton underwear and complete antibiotic courses.

Why the other options are wrong:
✘ Hold urine as long as possible: This lets bacteria multiply.
✘ Wipe from back to front: This moves bowel bacteria towards the urethra.
✘ Use perfumed douches daily: These irritate and upset the normal vaginal flora.'),
('PON 423 · Urology', 'The commonest type of bladder cancer is', '["Urothelial (transitional cell) carcinoma", "Adenocarcinoma of the kidney", "Squamous cell carcinoma worldwide", "Lymphoma"]'::jsonb, 0, '✔ Urothelial (transitional cell) carcinoma: It arises from the urothelium and is often papillary. Squamous cell carcinoma is linked with schistosomiasis.

Why the other options are wrong:
✘ Adenocarcinoma of the kidney: This is a kidney cancer.
✘ Squamous cell carcinoma worldwide: Squamous cell carcinoma is common where schistosomiasis is endemic, but urothelial carcinoma is the commonest overall.
✘ Lymphoma: This is rare in the bladder.'),
('PON 423 · Urology', 'In Africa, chronic infection with Schistosoma haematobium is linked with', '["Wilms'' tumour", "Renal cell carcinoma", "Squamous cell carcinoma of the bladder", "Hypospadias"]'::jsonb, 2, '✔ Squamous cell carcinoma of the bladder: The chronic irritation changes the urothelium (metaplasia) to squamous type.

Why the other options are wrong:
✘ Renal cell carcinoma: This is linked with smoking and obesity.
✘ Wilms'' tumour: This is a childhood kidney tumour.
✘ Hypospadias: This is a congenital anomaly.'),
('PON 423 · Urology', 'The most important risk factor for bladder cancer is', '["Young age", "Drinking water", "Being female", "Cigarette smoking"]'::jsonb, 3, '✔ Cigarette smoking: Others include aromatic amines in dyes and rubber industries, pelvic radiotherapy, cyclophosphamide and chronic catheters.

Why the other options are wrong:
✘ Drinking water: Water does not cause bladder cancer.
✘ Being female: Men are about three times more likely to be affected.
✘ Young age: Bladder cancer is most common at 60–70 years.'),
('PON 423 · Urology', 'The classic presentation of bladder cancer is', '["Severe colicky loin pain", "Bilious vomiting", "Fever and rigors", "Painless haematuria"]'::jsonb, 3, '✔ Painless haematuria: Any adult with painless haematuria must have cystoscopy and imaging.

Why the other options are wrong:
✘ Severe colicky loin pain: This suggests a stone.
✘ Fever and rigors: This suggests infection.
✘ Bilious vomiting: This suggests bowel obstruction.'),
('PON 423 · Urology', 'The most reliable test for detecting a bladder tumour is', '["Ultrasound alone", "Urine dipstick", "Chest X-ray", "Cystoscopy with biopsy"]'::jsonb, 3, '✔ Cystoscopy with biopsy: It lets the urologist see and sample the tumour. Imaging and urine cytology support the diagnosis.

Why the other options are wrong:
✘ Urine dipstick: It shows blood but cannot diagnose the tumour.
✘ Chest X-ray: This checks for lung metastases only.
✘ Ultrasound alone: It may miss small tumours.'),
('PON 423 · Urology', 'Superficial (non-muscle-invasive) bladder tumours are usually removed by', '["Radical cystectomy for every tumour", "Transurethral resection of bladder tumour (TURBT)", "Open pyelolithotomy", "Orchidopexy"]'::jsonb, 1, '✔ Transurethral resection of bladder tumour (TURBT): A resectoscope with a diathermy loop removes the tumour, and the base is fulgurated.

Why the other options are wrong:
✘ Radical cystectomy for every tumour: This is for invasive tumours.
✘ Open pyelolithotomy: This removes kidney stones.
✘ Orchidopexy: This brings down an undescended testis.'),
('PON 423 · Urology', 'Radical cystectomy in a man involves removing the bladder together with the', '["Prostate and seminal vesicles", "Testes only", "Rectum", "Kidneys"]'::jsonb, 0, '✔ Prostate and seminal vesicles: Urine is then diverted, for example through an ileal conduit to a stoma.

Why the other options are wrong:
✘ Kidneys: The kidneys are kept.
✘ Testes only: The testes are not removed in standard radical cystectomy.
✘ Rectum: The rectum is kept.'),
('PON 423 · Urology', 'After radical cystectomy, a common form of urinary diversion is', '["An ileal conduit, where the ureters drain through a piece of ileum to a stoma", "A tracheostomy", "A gastrostomy", "A colostomy"]'::jsonb, 0, '✔ An ileal conduit, where the ureters drain through a piece of ileum to a stoma: Other options include a neobladder.

Why the other options are wrong:
✘ A colostomy: A colostomy diverts faeces.
✘ A gastrostomy: This is a feeding tube into the stomach.
✘ A tracheostomy: This is an airway.'),
('PON 423 · Urology', 'BCG instilled into the bladder is the treatment of choice for', '["Muscle-invasive bladder cancer that has spread", "Cystitis", "Carcinoma in situ and high-risk superficial bladder cancer", "Kidney stones"]'::jsonb, 2, '✔ Carcinoma in situ and high-risk superficial bladder cancer: BCG stimulates the immune system to attack tumour cells rather than killing them directly.

Why the other options are wrong:
✘ Muscle-invasive bladder cancer that has spread: This needs cystectomy, chemotherapy or radiotherapy.
✘ Kidney stones: BCG has no role in stones.
✘ Cystitis: BCG is not an antibiotic.'),
('PON 423 · Urology', 'When giving intravesical chemotherapy or BCG, the patient should', '["Empty the bladder first, then hold the drug for about 2 hours", "Hold it for 24 hours", "Pass urine immediately after instillation", "Drink 2 litres just before instillation"]'::jsonb, 0, '✔ Empty the bladder first, then hold the drug for about 2 hours: Changing position may help the drug reach all parts of the bladder.

Why the other options are wrong:
✘ Drink 2 litres just before instillation: A full bladder dilutes the drug and makes it hard to hold.
✘ Pass urine immediately after instillation: The drug needs contact time.
✘ Hold it for 24 hours: About 2 hours is standard.'),
('PON 423 · Urology', 'Which side effect is NOT usually seen with intravesical chemotherapy?', '["Hair loss", "Haemorrhagic cystitis", "Haematuria", "Frequency and dysuria"]'::jsonb, 0, '✔ Hair loss: Little drug is absorbed, so systemic effects like hair loss and vomiting are uncommon. Bladder irritation is common.

Why the other options are wrong:
✘ Frequency and dysuria: These irritative symptoms are common.
✘ Haematuria: This can occur.
✘ Haemorrhagic cystitis: This can occur.'),
('PON 423 · Urology', 'BCG used in the bladder can occasionally cause', '["Kidney stones", "Flu-like illness and, rarely, systemic BCG infection", "Deafness", "Cleft palate"]'::jsonb, 1, '✔ Flu-like illness and, rarely, systemic BCG infection: BCG is a live weakened bacterium, so staff wear PPE and fever must be reported.

Why the other options are wrong:
✘ Cleft palate: This is congenital.
✘ Deafness: This is not a BCG effect.
✘ Kidney stones: This is not a BCG effect.'),
('PON 423 · Urology', 'Why must patients treated for superficial bladder cancer have regular surveillance cystoscopy?', '["Because BCG must be removed by cystoscope", "Recurrence never happens, so it is only routine", "Recurrence is very common, about two-thirds within 5 years", "Because cystoscopy cures the cancer"]'::jsonb, 2, '✔ Recurrence is very common, about two-thirds within 5 years: Early detection of recurrence allows simple treatment.

Why the other options are wrong:
✘ Because cystoscopy cures the cancer: Cystoscopy detects recurrence.
✘ Because BCG must be removed by cystoscope: BCG is passed in the urine.
✘ Recurrence never happens, so it is only routine: Recurrence is common.'),
('PON 423 · Urology', 'Which investigation is key for diagnosing a urethral stricture?', '["Chest X-ray", "Barium swallow", "Lumbar puncture", "Retrograde urethrogram"]'::jsonb, 3, '✔ Retrograde urethrogram: Contrast is injected through the meatus to show the site and length of the narrowing.

Why the other options are wrong:
✘ Chest X-ray: This does not show the urethra.
✘ Lumbar puncture: This is unrelated.
✘ Barium swallow: This examines the oesophagus.'),
('PON 423 · Urology', 'A common cause of urethral stricture is', '["Pyloric stenosis", "Previous urethritis (such as gonorrhoea), catheterisation or trauma", "Cleft palate", "Drinking too much water"]'::jsonb, 1, '✔ Previous urethritis (such as gonorrhoea), catheterisation or trauma: Scarring narrows the urethra.

Why the other options are wrong:
✘ Drinking too much water: Fluids do not cause strictures.
✘ Pyloric stenosis: This affects the stomach outlet.
✘ Cleft palate: This is unrelated.'),
('PON 423 · Urology', 'A patient with a urethral stricture typically complains of', '["Hearing loss", "Projectile vomiting", "A weak or spraying stream, straining and incomplete emptying", "Loss of smell"]'::jsonb, 2, '✔ A weak or spraying stream, straining and incomplete emptying: Retention and infections can follow.

Why the other options are wrong:
✘ Projectile vomiting: This is a stomach outlet problem.
✘ Loss of smell: This is anosmia.
✘ Hearing loss: This is unrelated.'),
('PON 423 · Urology', 'Which treatment for urethral stricture gives the best long-term results?', '["Urethroplasty (open surgical repair)", "Repeated urethral dilatation for life", "Cystectomy", "Antibiotics alone"]'::jsonb, 0, '✔ Urethroplasty (open surgical repair): Dilatation and internal urethrotomy are simpler but strictures often recur.

Why the other options are wrong:
✘ Repeated urethral dilatation for life: This treats symptoms but strictures recur.
✘ Antibiotics alone: Antibiotics do not widen the scar.
✘ Cystectomy: This is far too radical.'),
('PON 423 · Urology', 'Uroflowmetry is a test that', '["Measures the rate and volume of urine flow as the patient voids", "Examines the bladder lining directly", "Measures kidney size", "Detects STIs"]'::jsonb, 0, '✔ Measures the rate and volume of urine flow as the patient voids: A low, prolonged flow suggests obstruction such as a stricture or enlarged prostate.

Why the other options are wrong:
✘ Measures kidney size: This is ultrasound.
✘ Examines the bladder lining directly: This is cystoscopy.
✘ Detects STIs: This is done with swabs or NAAT.'),
('PON 423 · Urology', 'Pyelolithotomy is', '["An incision into the renal pelvis to remove a stone", "Removal of the whole kidney", "Repair of a narrowed pelviureteric junction", "Crushing a bladder stone through the urethra"]'::jsonb, 0, '✔ An incision into the renal pelvis to remove a stone: Pyelos means pelvis, lithos means stone, and tome means cutting.

Why the other options are wrong:
✘ Removal of the whole kidney: This is nephrectomy.
✘ Crushing a bladder stone through the urethra: This is litholapaxy.
✘ Repair of a narrowed pelviureteric junction: This is pyeloplasty.'),
('PON 423 · Urology', 'The commonest type of kidney stone is', '["Uric acid", "Calcium oxalate", "Struvite", "Cystine"]'::jsonb, 1, '✔ Calcium oxalate: About 75–80% of stones contain calcium. They show on plain X-ray (radio-opaque).

Why the other options are wrong:
✘ Uric acid: These are less common and radiolucent.
✘ Cystine: These are rare and inherited.
✘ Struvite: These are infection stones, less common than calcium oxalate.'),
('PON 423 · Urology', 'Struvite (staghorn) stones are associated with', '["Infection by urease-producing bacteria such as Proteus", "Inherited cystinuria", "Excess vitamin C only", "Acidic urine and gout"]'::jsonb, 0, '✔ Infection by urease-producing bacteria such as Proteus: Urease makes the urine alkaline, so magnesium ammonium phosphate crystals form and grow quickly.

Why the other options are wrong:
✘ Acidic urine and gout: This is linked with uric acid stones.
✘ Inherited cystinuria: This causes cystine stones.
✘ Excess vitamin C only: This may raise oxalate but does not cause struvite.'),
('PON 423 · Urology', 'Which kidney stone is radiolucent (not seen) on a plain X-ray?', '["Struvite stone", "Calcium oxalate stone", "Calcium phosphate stone", "Uric acid stone"]'::jsonb, 3, '✔ Uric acid stone: It forms in acidic urine. Non-contrast CT shows it clearly.

Why the other options are wrong:
✘ Calcium oxalate stone: These are radio-opaque.
✘ Calcium phosphate stone: These are radio-opaque.
✘ Struvite stone: These are usually radio-opaque.'),
('PON 423 · Urology', 'The gold standard investigation for suspected urinary stones is', '["Chest X-ray", "ECG", "Barium enema", "Non-contrast CT of the kidneys, ureters and bladder (CT KUB)"]'::jsonb, 3, '✔ Non-contrast CT of the kidneys, ureters and bladder (CT KUB): It is over 95% sensitive and shows the size, position and density of stones.

Why the other options are wrong:
✘ Chest X-ray: This does not show the urinary tract.
✘ Barium enema: This examines the colon.
✘ ECG: This assesses the heart.'),
('PON 423 · Urology', 'Which imaging is preferred for suspected stones in a pregnant woman or a child?', '["CT with contrast", "Plain X-ray every day", "Ultrasound, because it uses no radiation", "IVU"]'::jsonb, 2, '✔ Ultrasound, because it uses no radiation: It shows hydronephrosis and larger stones, though it may miss small ureteric stones.

Why the other options are wrong:
✘ CT with contrast: This involves radiation.
✘ IVU: This involves radiation and contrast.
✘ Plain X-ray every day: Repeated radiation should be avoided.'),
('PON 423 · Urology', 'Renal colic is typically described as', '["Chest pain spreading to the left arm", "Dull pain relieved by lying completely still", "Severe, spasmodic flank pain radiating to the groin, with the patient unable to keep still", "Painless swelling of the scrotum"]'::jsonb, 2, '✔ Severe, spasmodic flank pain radiating to the groin, with the patient unable to keep still: The pain comes from the ureter spasming against the stone.

Why the other options are wrong:
✘ Dull pain relieved by lying completely still: This is typical of peritonitis, not colic.
✘ Painless swelling of the scrotum: This suggests hydrocele.
✘ Chest pain spreading to the left arm: This suggests a heart attack.'),
('PON 423 · Urology', 'First-line pain relief for renal colic is usually', '["Tamsulosin alone for severe pain", "An NSAID such as diclofenac", "Antibiotics only", "No pain relief, to watch the symptoms"]'::jsonb, 1, '✔ An NSAID such as diclofenac: NSAIDs reduce ureteric spasm as well as pain. Opioids are added if needed.

Why the other options are wrong:
✘ No pain relief, to watch the symptoms: Pain must be treated.
✘ Antibiotics only: Antibiotics treat infection, not colic pain.
✘ Tamsulosin alone for severe pain: Tamsulosin helps stones pass but is not a painkiller.'),
('PON 423 · Urology', 'Tamsulosin is used in ureteric stones to', '["Raise blood pressure", "Treat infection", "Relax ureteric smooth muscle and help stones under about 10 mm pass", "Dissolve calcium stones"]'::jsonb, 2, '✔ Relax ureteric smooth muscle and help stones under about 10 mm pass: This is called medical expulsive therapy.

Why the other options are wrong:
✘ Dissolve calcium stones: It does not dissolve stones.
✘ Treat infection: It is not an antibiotic.
✘ Raise blood pressure: It may lower blood pressure.'),
('PON 423 · Urology', 'The three narrowest points of the ureter where stones commonly lodge are', '["The urethra, bladder neck and prostate", "The pelviureteric junction, the pelvic brim and the vesicoureteric junction", "The kidney cortex, medulla and capsule", "The umbilicus, the apex and the neck of the bladder"]'::jsonb, 1, '✔ The pelviureteric junction, the pelvic brim and the vesicoureteric junction: The vesicoureteric junction is the narrowest point.

Why the other options are wrong:
✘ The kidney cortex, medulla and capsule: These are parts of the kidney, not the ureter.
✘ The urethra, bladder neck and prostate: These are lower urinary tract sites.
✘ The umbilicus, the apex and the neck of the bladder: These are not the ureteric narrowings.'),
('PON 423 · Urology', 'For a large (over 2 cm) or staghorn kidney stone, the usual first-choice procedure where available is', '["Cystoscopy alone", "Percutaneous nephrolithotomy (PCNL)", "Drinking more water only", "Tamsulosin"]'::jsonb, 1, '✔ Percutaneous nephrolithotomy (PCNL): Open pyelolithotomy is used when PCNL and other minimally invasive methods are unavailable, unsuitable or have failed.

Why the other options are wrong:
✘ Drinking more water only: Large stones will not pass.
✘ Tamsulosin: This only helps small ureteric stones.
✘ Cystoscopy alone: This cannot reach kidney stones.'),
('PON 423 · Urology', 'For open pyelolithotomy, the patient is placed in the', '["Lateral (flank) position with the kidney bridge raised and the table broken", "Lithotomy position", "Trendelenburg position", "Prone jack-knife position"]'::jsonb, 0, '✔ Lateral (flank) position with the kidney bridge raised and the table broken: This opens the space between the 12th rib and iliac crest to expose the kidney.

Why the other options are wrong:
✘ Lithotomy position: This is for perineal and cystoscopic procedures.
✘ Prone jack-knife position: This is used for anal surgery and PSARP.
✘ Trendelenburg position: This is head-down, used in pelvic surgery.'),
('PON 423 · Urology', 'In the lateral (flank) position, which nerve must be protected with padding at the fibular head?', '["The common peroneal nerve", "The phrenic nerve", "The facial nerve", "The vagus nerve"]'::jsonb, 0, '✔ The common peroneal nerve: Pressure here can cause foot drop. An axillary roll protects the brachial plexus.

Why the other options are wrong:
✘ The facial nerve: This is in the face.
✘ The phrenic nerve: This lies in the neck and chest and is not compressed by positioning.
✘ The vagus nerve: This is not at risk from positioning at the knee.'),
('PON 423 · Urology', 'Why must stones removed at pyelolithotomy be kept and sent to the laboratory?', '["To charge for them", "Stone analysis shows the type and guides prevention of recurrence", "Because they are dangerous to staff", "Because they can be reused"]'::jsonb, 1, '✔ Stone analysis shows the type and guides prevention of recurrence: Treatment differs for calcium, uric acid, struvite and cystine stones.

Why the other options are wrong:
✘ Because they are dangerous to staff: Stones are not hazardous.
✘ To charge for them: This is not the reason.
✘ Because they can be reused: Stones are not reused.'),
('PON 423 · Urology', 'Anatrophic nephrolithotomy for complete staghorn stones involves', '["A stent alone without surgery", "Clamping the renal artery, cooling the kidney with ice slush, and cutting along the avascular Brödel''s line", "Removing the stone through the urethra", "Shock-wave lithotripsy alone"]'::jsonb, 1, '✔ Clamping the renal artery, cooling the kidney with ice slush, and cutting along the avascular Brödel''s line: Cooling protects the kidney from ischaemic damage while the blood supply is clamped.

Why the other options are wrong:
✘ Removing the stone through the urethra: Staghorn stones are too large for this.
✘ Shock-wave lithotripsy alone: This is not effective for complete staghorn stones.
✘ A stent alone without surgery: A stent does not remove the stone.'),
('PON 423 · Urology', 'After pyelolithotomy, a sudden fall in nephrostomy tube drainage may mean', '["The kidney is healing well, so it is normal", "The patient needs more fluid restriction", "The patient has a urethral stricture", "The tube is blocked, kinked or displaced"]'::jsonb, 3, '✔ The tube is blocked, kinked or displaced: The nurse checks the tube and the patient, and reports at once.

Why the other options are wrong:
✘ The kidney is healing well, so it is normal: A sudden fall needs checking.
✘ The patient needs more fluid restriction: Fluids are encouraged after stone surgery.
✘ The patient has a urethral stricture: This is unrelated.'),
('PON 423 · Urology', 'After pyelolithotomy, breathlessness and reduced breath sounds on the operated side suggest', '["Pneumothorax from injury to the pleura near the 12th rib", "Normal post-operative pain", "Paralytic ileus", "Urinary retention"]'::jsonb, 0, '✔ Pneumothorax from injury to the pleura near the 12th rib: A chest X-ray is needed. A chest drain may be required.

Why the other options are wrong:
✘ Normal post-operative pain: Pain does not reduce breath sounds.
✘ Urinary retention: This does not cause breathlessness.
✘ Paralytic ileus: This causes abdominal distension, not reduced breath sounds.'),
('PON 423 · Urology', 'The most common long-term problem after removal of kidney stones is', '["Cleft palate", "Stone recurrence", "Bladder exstrophy", "Hearing loss"]'::jsonb, 1, '✔ Stone recurrence: Many patients form new stones within years, so prevention advice is vital.

Why the other options are wrong:
✘ Bladder exstrophy: This is congenital.
✘ Cleft palate: This is unrelated.
✘ Hearing loss: This is unrelated.'),
('PON 423 · Urology', 'To prevent kidney stones, patients should drink enough to pass at least', '["10 litres of urine a day", "500 ml of urine a day", "2–2.5 litres of urine a day", "Only tea and cola"]'::jsonb, 2, '✔ 2–2.5 litres of urine a day: Dilute urine stops crystals forming. Water is the best fluid.

Why the other options are wrong:
✘ 500 ml of urine a day: This is too little.
✘ 10 litres of urine a day: This is excessive.
✘ Only tea and cola: Cola and excess tea may increase stone risk.'),
('PON 423 · Urology', 'A patient with calcium oxalate stones asks if they should stop eating all calcium. The nurse explains that', '["Calcium has no link with stones", "Eat more salt to flush the kidneys", "All calcium must be stopped for life", "Normal dietary calcium should be kept, because it binds oxalate in the gut; salt and animal protein should be reduced instead"]'::jsonb, 3, '✔ Normal dietary calcium should be kept, because it binds oxalate in the gut; salt and animal protein should be reduced instead: Cutting calcium too much increases oxalate absorption and stone risk.

Why the other options are wrong:
✘ All calcium must be stopped for life: This increases stone risk and harms bones.
✘ Calcium has no link with stones: Calcium is in most stones, but dietary calcium should not be cut.
✘ Eat more salt to flush the kidneys: Salt increases urinary calcium.'),
('PON 423 · Urology', 'Which drug reduces uric acid and helps prevent uric acid stones?', '["Thiazide diuretic", "Tamsulosin", "Paracetamol", "Allopurinol"]'::jsonb, 3, '✔ Allopurinol: Potassium citrate also helps by making urine less acidic.

Why the other options are wrong:
✘ Thiazide diuretic: This reduces urinary calcium in hypercalciuria.
✘ Paracetamol: This is a pain reliever.
✘ Tamsulosin: This helps stones pass.'),
('PON 423 · Urology', 'Which patients are more likely to form kidney stones?', '["Young children only", "Women more than men", "People with low fluid intake living in hot climates", "People who drink plenty of water"]'::jsonb, 2, '✔ People with low fluid intake living in hot climates: Concentrated urine allows crystals to form. Men, obese people and those with family history are also at higher risk.

Why the other options are wrong:
✘ People who drink plenty of water: Good hydration protects against stones.
✘ Young children only: Stones are more common in adults.
✘ Women more than men: Stones are 2–3 times more common in men.'),
('PON 423 · Paediatric Surgery', 'A baby born before 37 completed weeks of pregnancy is described as', '["Term", "An infant only", "Preterm", "Post-term"]'::jsonb, 2, '✔ Preterm: Preterm babies lose heat quickly, have immature lungs and are prone to hypoglycaemia and infection.

Why the other options are wrong:
✘ Post-term: Post-term means born after 42 weeks.
✘ Term: Term is 37–42 weeks.
✘ An infant only: "Infant" means any baby up to one year, not prematurity.'),
('PON 423 · Paediatric Surgery', 'The neonatal period covers', '["The first 28 days of life", "Birth to 5 years", "The first year of life", "The first 7 days only"]'::jsonb, 0, '✔ The first 28 days of life: An infant is a child from birth to one year.

Why the other options are wrong:
✘ The first 7 days only: This is the early neonatal period.
✘ The first year of life: This is infancy.
✘ Birth to 5 years: This is early childhood.'),
('PON 423 · Paediatric Surgery', 'SCBU stands for', '["Surgical Care Bed Unit", "Severe Child Burns Unit", "Special Care Baby Unit", "Sterile Central Blood Unit"]'::jsonb, 2, '✔ Special Care Baby Unit: It cares for sick and small newborns, including those before and after neonatal surgery.

Why the other options are wrong:
✘ Surgical Care Bed Unit: This is not the term.
✘ Sterile Central Blood Unit: This is not the term.
✘ Severe Child Burns Unit: This is not the term.'),
('PON 423 · Paediatric Surgery', 'An inguinal hernia that cannot be pushed back into the abdomen is called', '["Sliding", "Reducible", "Incarcerated", "Umbilical"]'::jsonb, 2, '✔ Incarcerated: It can become strangulated (blood supply cut off) and needs urgent herniotomy.

Why the other options are wrong:
✘ Reducible: A reducible hernia can be pushed back.
✘ Sliding: In a sliding hernia an organ forms part of the sac wall.
✘ Umbilical: This is a hernia at the umbilicus, usually reducible in infants.'),
('PON 423 · Paediatric Surgery', 'A 5-week-old baby has persistent jaundice, pale stools and dark urine. The surgical condition to suspect is', '["Intussusception", "Pyloric stenosis", "Biliary atresia", "Physiological jaundice"]'::jsonb, 2, '✔ Biliary atresia: Bile cannot reach the gut, so stools are pale. The Kasai operation works best before about 60 days of age.

Why the other options are wrong:
✘ Physiological jaundice: This appears in the first week and fades by 2 weeks, with normal stools.
✘ Pyloric stenosis: This causes projectile vomiting, not pale stools.
✘ Intussusception: This causes colicky pain and red-currant jelly stools.'),
('PON 423 · Paediatric Surgery', 'The Kasai operation (portoenterostomy) gives the best results in biliary atresia when done', '["Only after the jaundice disappears", "At any age with equal results", "After 2 years of age", "Before about 60 days of age"]'::jsonb, 3, '✔ Before about 60 days of age: Delay causes progressive liver scarring (cirrhosis). Later failure may need liver transplant.

Why the other options are wrong:
✘ After 2 years of age: The liver is often badly damaged by then.
✘ Only after the jaundice disappears: Jaundice does not disappear without surgery.
✘ At any age with equal results: Timing strongly affects outcome.'),
('PON 423 · Paediatric Surgery', 'Bilious (green) vomiting in a newborn should be treated as', '["Pyloric stenosis", "Malrotation with volvulus until proved otherwise, a surgical emergency", "Normal posseting", "Gastro-oesophageal reflux"]'::jsonb, 1, '✔ Malrotation with volvulus until proved otherwise, a surgical emergency: The twisted gut can lose its blood supply within hours. Urgent contrast study and Ladd''s procedure are needed.

Why the other options are wrong:
✘ Normal posseting: Posseting is small, non-bilious milk vomits.
✘ Gastro-oesophageal reflux: Reflux vomit is usually milky, not green.
✘ Pyloric stenosis: Pyloric stenosis vomit is non-bilious.'),
('PON 423 · Paediatric Surgery', 'The operation for malrotation is called', '["Ramstedt''s pyloromyotomy", "Kasai operation", "Ladd''s procedure", "PSARP"]'::jsonb, 2, '✔ Ladd''s procedure: The volvulus is untwisted, Ladd''s bands divided, the mesentery widened and the appendix usually removed.

Why the other options are wrong:
✘ Ramstedt''s pyloromyotomy: This is for pyloric stenosis.
✘ Kasai operation: This is for biliary atresia.
✘ PSARP: This is for anorectal malformation.'),
('PON 423 · Paediatric Surgery', 'Infantile hypertrophic pyloric stenosis usually presents at', '["2 years with red-currant jelly stools", "2–8 weeks of age with projectile non-bilious vomiting", "Birth with bilious vomiting", "10 years with right iliac fossa pain"]'::jsonb, 1, '✔ 2–8 weeks of age with projectile non-bilious vomiting: The baby remains hungry after vomiting. An olive-shaped mass may be felt.

Why the other options are wrong:
✘ Birth with bilious vomiting: This suggests atresia or malrotation.
✘ 2 years with red-currant jelly stools: This suggests intussusception.
✘ 10 years with right iliac fossa pain: This suggests appendicitis.'),
('PON 423 · Paediatric Surgery', 'The typical blood picture in pyloric stenosis is', '["Hypochloraemic, hypokalaemic metabolic alkalosis", "Normal electrolytes in every case", "Hyperchloraemic metabolic acidosis", "Hyperkalaemia with acidosis"]'::jsonb, 0, '✔ Hypochloraemic, hypokalaemic metabolic alkalosis: Loss of stomach acid (HCl) from vomiting causes low chloride and alkalosis. Potassium is lost too.

Why the other options are wrong:
✘ Hyperchloraemic metabolic acidosis: This is the opposite.
✘ Hyperkalaemia with acidosis: Potassium is low, not high.
✘ Normal electrolytes in every case: Electrolytes are often abnormal.'),
('PON 423 · Paediatric Surgery', 'In pyloric stenosis, surgery (pyloromyotomy) is done', '["Never, it always resolves alone", "Only after fluids and electrolytes, especially chloride and potassium, have been corrected", "After 6 months of oral feeding", "Immediately on arrival, before any blood tests"]'::jsonb, 1, '✔ Only after fluids and electrolytes, especially chloride and potassium, have been corrected: Operating on an alkalotic baby risks breathing problems after anaesthesia.

Why the other options are wrong:
✘ Immediately on arrival, before any blood tests: The baby must be resuscitated first.
✘ After 6 months of oral feeding: The baby would starve.
✘ Never, it always resolves alone: Surgery is the standard treatment.'),
('PON 423 · Paediatric Surgery', 'The operation for infantile hypertrophic pyloric stenosis is', '["Gastrectomy", "Ladd''s procedure", "Herniotomy", "Ramstedt''s pyloromyotomy"]'::jsonb, 3, '✔ Ramstedt''s pyloromyotomy: The thick pyloric muscle is split down to the mucosa, which is left intact.

Why the other options are wrong:
✘ Gastrectomy: This is far too radical.
✘ Ladd''s procedure: This is for malrotation.
✘ Herniotomy: This is for inguinal hernia.'),
('PON 423 · Paediatric Surgery', 'Intussusception most commonly occurs at', '["Adolescence", "6–18 months of age", "The first week of life", "Over 60 years"]'::jsonb, 1, '✔ 6–18 months of age: The bowel telescopes into itself, often at the ileocaecal junction.

Why the other options are wrong:
✘ The first week of life: This is uncommon.
✘ Adolescence: Intussusception in older children usually has a lead point such as a polyp.
✘ Over 60 years: This is uncommon.'),
('PON 423 · Paediatric Surgery', 'Which group of features suggests intussusception?', '["Colicky pain with drawing up of the legs, vomiting, red-currant jelly stool and a sausage-shaped mass", "Projectile non-bilious vomiting and an olive mass", "Frothy saliva and choking with feeds", "Pale stools and jaundice"]'::jsonb, 0, '✔ Colicky pain with drawing up of the legs, vomiting, red-currant jelly stool and a sausage-shaped mass: Ultrasound shows a target sign.

Why the other options are wrong:
✘ Projectile non-bilious vomiting and an olive mass: This is pyloric stenosis.
✘ Pale stools and jaundice: This is biliary atresia.
✘ Frothy saliva and choking with feeds: This is oesophageal atresia.'),
('PON 423 · Paediatric Surgery', 'An uncomplicated intussusception without peritonitis is usually treated first by', '["Air (pneumatic) or hydrostatic enema reduction under imaging", "Laparotomy in every case", "Observation at home", "Oral laxatives"]'::jsonb, 0, '✔ Air (pneumatic) or hydrostatic enema reduction under imaging: Surgery is needed if reduction fails or there is perforation or peritonitis.

Why the other options are wrong:
✘ Laparotomy in every case: Most can be reduced without surgery.
✘ Oral laxatives: Laxatives do not reduce intussusception.
✘ Observation at home: It can cause bowel death.'),
('PON 423 · Paediatric Surgery', 'During pneumatic reduction of intussusception, why must the surgical team be ready?', '["The child always needs a colostomy afterwards", "It is done under general anaesthesia in theatre only", "Perforation can occur and need immediate surgery", "The enema always fails"]'::jsonb, 2, '✔ Perforation can occur and need immediate surgery: IV access, fluids and theatre availability are prepared.

Why the other options are wrong:
✘ The enema always fails: Most reductions succeed.
✘ The child always needs a colostomy afterwards: A colostomy is rarely needed.
✘ It is done under general anaesthesia in theatre only: It is usually done in radiology.'),
('PON 423 · Paediatric Surgery', 'A cystic hygroma is', '["A lymphatic malformation, usually a soft swelling in the neck", "A cancer of the kidney", "A hernia at the umbilicus", "A bile duct cyst"]'::jsonb, 0, '✔ A lymphatic malformation, usually a soft swelling in the neck: Large ones can compress the airway. Treatment is sclerotherapy or excision.

Why the other options are wrong:
✘ A cancer of the kidney: This is Wilms'' tumour.
✘ A hernia at the umbilicus: This is an umbilical hernia.
✘ A bile duct cyst: This is a choledochal cyst.'),
('PON 423 · Paediatric Surgery', 'Omphalocele (exomphalos) differs from gastroschisis in that omphalocele', '["Never needs surgery", "Has no sac and exposed bowel", "Has a membrane sac covering the bowel at the umbilicus and is often associated with other anomalies", "Occurs only in adults"]'::jsonb, 2, '✔ Has a membrane sac covering the bowel at the umbilicus and is often associated with other anomalies: Gastroschisis has no sac and lies to the right of the cord.

Why the other options are wrong:
✘ Has no sac and exposed bowel: This is gastroschisis.
✘ Occurs only in adults: Both are present at birth.
✘ Never needs surgery: Most omphaloceles need surgery or staged closure.'),
('PON 423 · Paediatric Surgery', 'A newborn with gastroschisis should be cared for by', '["Covering the bowel with dry gauze and lying the baby prone", "Feeding the baby normally", "Wrapping the bowel in cling film or a bowel bag, lying the baby on its side, NG tube and warm IV fluids", "Pushing the bowel back immediately on the ward"]'::jsonb, 2, '✔ Wrapping the bowel in cling film or a bowel bag, lying the baby on its side, NG tube and warm IV fluids: This reduces heat and fluid loss and prevents kinking of the bowel''s blood supply.

Why the other options are wrong:
✘ Covering the bowel with dry gauze and lying the baby prone: Dry gauze sticks and prone position may kink the bowel.
✘ Pushing the bowel back immediately on the ward: This can compromise breathing and blood supply.
✘ Feeding the baby normally: The baby is kept nil by mouth.'),
('PON 423 · Paediatric Surgery', 'Wilms'' tumour (nephroblastoma) usually presents as', '["A soft neck swelling", "An abdominal mass in a young child, sometimes with haematuria or hypertension", "Jaundice with pale stools", "Bilious vomiting in the first week"]'::jsonb, 1, '✔ An abdominal mass in a young child, sometimes with haematuria or hypertension: Avoid repeated palpation because the tumour may rupture.

Why the other options are wrong:
✘ Jaundice with pale stools: This suggests biliary atresia.
✘ A soft neck swelling: This suggests cystic hygroma.
✘ Bilious vomiting in the first week: This suggests intestinal obstruction.'),
('PON 423 · Paediatric Surgery', 'Why should a child with suspected Wilms'' tumour not have the abdomen palpated repeatedly?', '["It is always painful", "It causes pyloric stenosis", "It causes jaundice", "Repeated pressure may rupture the tumour and spread cancer cells"]'::jsonb, 3, '✔ Repeated pressure may rupture the tumour and spread cancer cells: A sign may be placed on the bed to warn staff.

Why the other options are wrong:
✘ It causes jaundice: Palpation does not cause jaundice.
✘ It causes pyloric stenosis: This is unrelated.
✘ It is always painful: The main risk is rupture.'),
('PON 423 · Paediatric Surgery', 'Rhabdomyosarcoma is a', '["Benign fatty tumour", "Malignant tumour of skeletal muscle origin seen in children", "Kidney tumour of children", "Lymphatic malformation"]'::jsonb, 1, '✔ Malignant tumour of skeletal muscle origin seen in children: Common sites include the head and neck, bladder and vagina.

Why the other options are wrong:
✘ Benign fatty tumour: This is a lipoma.
✘ Kidney tumour of children: This is Wilms'' tumour.
✘ Lymphatic malformation: This is cystic hygroma.'),
('PON 423 · Paediatric Surgery', 'A venous cutdown is', '["Inserting a catheter into the bladder", "Cutting a vein to stop bleeding", "Surgical exposure of a vein, often the long saphenous at the ankle, for IV access when cannulation fails", "Removing varicose veins"]'::jsonb, 2, '✔ Surgical exposure of a vein, often the long saphenous at the ankle, for IV access when cannulation fails: It is a life-saving procedure in shocked children with collapsed veins. Intraosseous access is another option.

Why the other options are wrong:
✘ Cutting a vein to stop bleeding: This is not its purpose.
✘ Inserting a catheter into the bladder: This is urinary catheterisation.
✘ Removing varicose veins: This is varicose vein surgery.'),
('PON 423 · Paediatric Surgery', 'A top-up blood transfusion in a child is usually about', '["10–20 ml/kg of red cells", "100 ml/kg", "1 ml/kg", "500 ml for every child regardless of weight"]'::jsonb, 0, '✔ 10–20 ml/kg of red cells: The volume is based on weight to raise the haemoglobin safely without overload.

Why the other options are wrong:
✘ 500 ml for every child regardless of weight: A fixed adult volume could overload a small child.
✘ 1 ml/kg: This is too little to raise Hb meaningfully.
✘ 100 ml/kg: This would cause fluid overload.'),
('PON 423 · Paediatric Surgery', 'Rectal washouts with warm saline are used in', '["Hirschsprung''s disease, to empty the bowel before definitive surgery", "Cleft lip", "Pyloric stenosis", "Biliary atresia"]'::jsonb, 0, '✔ Hirschsprung''s disease, to empty the bowel before definitive surgery: They relieve distension and help prevent enterocolitis.

Why the other options are wrong:
✘ Pyloric stenosis: This is a stomach outlet problem.
✘ Biliary atresia: Washouts do not help bile flow.
✘ Cleft lip: This is unrelated.'),
('PON 423 · Paediatric Surgery', 'Debulking means', '["Complete removal of a tumour with clear margins", "Weighing a baby", "Draining an abscess", "Removing as much of a tumour as possible when complete removal is not possible"]'::jsonb, 3, '✔ Removing as much of a tumour as possible when complete removal is not possible: It may relieve symptoms or help other treatments work.

Why the other options are wrong:
✘ Complete removal of a tumour with clear margins: This is excision.
✘ Draining an abscess: This is incision and drainage.
✘ Weighing a baby: This is unrelated.'),
('PON 423 · Paediatric Surgery', 'Palliative surgery is surgery aimed at', '["Relieving symptoms and improving quality of life when cure is not possible", "Curing the disease completely", "Diagnosing the disease only", "Improving appearance only"]'::jsonb, 0, '✔ Relieving symptoms and improving quality of life when cure is not possible: Curative surgery aims to remove the disease completely.

Why the other options are wrong:
✘ Curing the disease completely: This is curative surgery.
✘ Diagnosing the disease only: This is diagnostic surgery, such as biopsy.
✘ Improving appearance only: This is cosmetic surgery.'),
('PON 423 · Paediatric Surgery', 'MOD in a critically ill child stands for', '["Medical officer on duty", "Multiple organ dysfunction", "Mild obstructive disease", "Minimal operative damage"]'::jsonb, 1, '✔ Multiple organ dysfunction: It means two or more organ systems are failing, often after severe sepsis.

Why the other options are wrong:
✘ Minimal operative damage: This is not the term.
✘ Mild obstructive disease: This is not the term.
✘ Medical officer on duty: In this context, MOD refers to organ failure.'),
('PON 423 · Paediatric Surgery', 'A transfontanelle ultrasound is used in infants to examine the', '["Hip joints", "Brain, through the open anterior fontanelle", "Kidneys", "Heart"]'::jsonb, 1, '✔ Brain, through the open anterior fontanelle: It is useful for hydrocephalus and intraventricular haemorrhage, without radiation.

Why the other options are wrong:
✘ Kidneys: Renal ultrasound is done through the abdomen.
✘ Heart: This is echocardiography.
✘ Hip joints: Hip ultrasound is done over the hip.'),
('PON 423 · Paediatric Surgery', 'Which contrast study is used to diagnose posterior urethral valves?', '["Micturating cystourethrogram (MCUG)", "Barium swallow", "Chest X-ray", "Distal colostogram"]'::jsonb, 0, '✔ Micturating cystourethrogram (MCUG): Contrast fills the bladder and images are taken as the child voids, showing the dilated posterior urethra.

Why the other options are wrong:
✘ Barium swallow: This examines the oesophagus.
✘ Distal colostogram: This is used before PSARP.
✘ Chest X-ray: This does not show the urethra.'),
('PON 423 · Paediatric Surgery', 'Before PSARP in a child with anorectal malformation, a distal colostogram is done to show', '["Brain bleeding", "Kidney stones", "Heart defects", "The level of the rectal pouch and any fistula to the urinary tract"]'::jsonb, 3, '✔ The level of the rectal pouch and any fistula to the urinary tract: Contrast is injected into the distal limb of the colostomy.

Why the other options are wrong:
✘ Kidney stones: This is CT KUB.
✘ Brain bleeding: This is CT head or cranial ultrasound.
✘ Heart defects: This is echocardiography.'),
('PON 423 · Paediatric Surgery', 'A G6PD assay is important in children before some drugs and surgery because', '["G6PD deficiency causes red cells to break down (haemolysis) with certain drugs, infections or foods", "It diagnoses sickle cell disease", "It measures clotting time", "It tests for HIV"]'::jsonb, 0, '✔ G6PD deficiency causes red cells to break down (haemolysis) with certain drugs, infections or foods: Knowing the status avoids triggers and explains unexpected anaemia or jaundice.

Why the other options are wrong:
✘ It measures clotting time: This is a clotting profile.
✘ It tests for HIV: This is a serology test.
✘ It diagnoses sickle cell disease: This is haemoglobin electrophoresis.'),
('PON 423 · Paediatric Surgery', 'The Mantoux test is used to detect', '["G6PD deficiency", "Lassa fever", "Sickle cell disease", "Exposure to tuberculosis"]'::jsonb, 3, '✔ Exposure to tuberculosis: A raised, hard skin reaction 48–72 hours after injection suggests TB infection or previous BCG.

Why the other options are wrong:
✘ Sickle cell disease: This is haemoglobin electrophoresis.
✘ Lassa fever: This needs specific laboratory tests.
✘ G6PD deficiency: This is a G6PD assay.'),
('PON 423 · Paediatric Surgery', 'Haemoglobin electrophoresis is used to diagnose', '["Sickle cell disease and other haemoglobin disorders", "Urinary tract infection", "Biliary atresia", "Tuberculosis"]'::jsonb, 0, '✔ Sickle cell disease and other haemoglobin disorders: Sickle cell children need special care before surgery (hydration, warmth, oxygen, transfusion plans).

Why the other options are wrong:
✘ Urinary tract infection: This needs urine culture.
✘ Biliary atresia: This needs ultrasound, scans and liver tests.
✘ Tuberculosis: This needs Mantoux, sputum or other TB tests.'),
('PON 423 · Paediatric Surgery', 'Duodenal atresia is associated with which X-ray sign and syndrome?', '["Target sign; Turner syndrome", "Olive mass; Marfan syndrome", "Coiled NG tube; Alport syndrome", "Double-bubble sign; Down syndrome"]'::jsonb, 3, '✔ Double-bubble sign; Down syndrome: Gas in the stomach and the first part of the duodenum forms two bubbles. About one-third of babies have Down syndrome.

Why the other options are wrong:
✘ Target sign; Turner syndrome: The target sign is seen in intussusception.
✘ Olive mass; Marfan syndrome: The olive mass is pyloric stenosis.
✘ Coiled NG tube; Alport syndrome: A coiled NG tube suggests oesophageal atresia.'),
('PON 423 · Paediatric Surgery', 'When a newborn has no visible anal opening, the nurse should NOT', '["Start IV fluids if ordered", "Inform the doctor", "Pass an NG tube if the abdomen is distended", "Take a rectal temperature"]'::jsonb, 3, '✔ Take a rectal temperature: Anorectal malformation may be present. Check whether meconium passes from the urethra or perineum.

Why the other options are wrong:
✘ Inform the doctor: The doctor must be informed.
✘ Pass an NG tube if the abdomen is distended: Decompression is appropriate.
✘ Start IV fluids if ordered: Fluids may be needed.'),
('PON 423 · Paediatric Surgery', 'Delayed passage of meconium beyond 48 hours with abdominal distension suggests', '["Cleft palate", "Normal newborn bowel pattern", "Hirschsprung''s disease", "Pyloric stenosis"]'::jsonb, 2, '✔ Hirschsprung''s disease: Rectal biopsy shows absent ganglion cells. Washouts are started, followed by pull-through surgery.

Why the other options are wrong:
✘ Pyloric stenosis: This causes vomiting, not delayed meconium.
✘ Cleft palate: This causes feeding problems, not delayed meconium.
✘ Normal newborn bowel pattern: Most babies pass meconium within 24–48 hours.'),
('PON 423 · Paediatric Surgery', 'A common cause of generalised peritonitis in children in Nigeria is', '["Polydactyly", "Undescended testis", "Cleft palate", "Perforated typhoid ileal ulcer or perforated appendicitis"]'::jsonb, 3, '✔ Perforated typhoid ileal ulcer or perforated appendicitis: These need resuscitation, antibiotics, NG tube, catheter and laparotomy.

Why the other options are wrong:
✘ Cleft palate: This is unrelated.
✘ Undescended testis: This is unrelated.
✘ Polydactyly: This is unrelated.'),
('PON 423 · Paediatric Surgery', 'Pyloric stenosis is described as "not a surgical emergency" because', '["The baby''s dehydration and alkalosis must be corrected before surgery", "It resolves with antibiotics", "It is always mild", "It never needs surgery"]'::jsonb, 0, '✔ The baby''s dehydration and alkalosis must be corrected before surgery: Surgery is done once electrolytes are normal, usually within 24–48 hours.

Why the other options are wrong:
✘ It never needs surgery: Pyloromyotomy is the standard treatment.
✘ It is always mild: Babies can become very dehydrated.
✘ It resolves with antibiotics: It is not an infection.'),
('PON 423 · Paediatric Surgery', 'A newborn has frothy saliva, choking and cyanosis with the first feed, and the NG tube coils in the chest on X-ray. The diagnosis is', '["Oesophageal atresia with tracheo-oesophageal fistula", "Congenital diaphragmatic hernia", "Cleft lip", "Pyloric stenosis"]'::jsonb, 0, '✔ Oesophageal atresia with tracheo-oesophageal fistula: Stop feeds, nurse head-up and use continuous suction of the upper pouch (Replogle tube).

Why the other options are wrong:
✘ Congenital diaphragmatic hernia: This causes respiratory distress with a scaphoid abdomen.
✘ Pyloric stenosis: This presents later with projectile vomiting.
✘ Cleft lip: This is visible and does not cause the NG tube to coil.'),
('PON 423 · Paediatric Surgery', 'The Replogle tube in oesophageal atresia is used to', '["Ventilate the lungs", "Drain urine", "Feed the baby into the stomach", "Continuously suction saliva from the blind upper pouch, preventing aspiration"]'::jsonb, 3, '✔ Continuously suction saliva from the blind upper pouch, preventing aspiration: The baby is kept nil by mouth until surgery.

Why the other options are wrong:
✘ Feed the baby into the stomach: The tube cannot reach the stomach.
✘ Ventilate the lungs: It is not an airway.
✘ Drain urine: This is a urinary catheter.'),
('PON 423 · Paediatric Surgery', 'In congenital diaphragmatic hernia, bag-and-mask ventilation should be avoided because', '["It causes jaundice", "The baby never needs breathing support", "It is always too gentle", "It inflates the stomach and bowel in the chest, further compressing the lungs"]'::jsonb, 3, '✔ It inflates the stomach and bowel in the chest, further compressing the lungs: The baby is intubated early and an NG tube decompresses the gut.

Why the other options are wrong:
✘ It causes jaundice: This is unrelated.
✘ It is always too gentle: The danger is gastric inflation.
✘ The baby never needs breathing support: Many need ventilation.'),
('PON 423 · Paediatric Surgery', 'A sign of congenital diaphragmatic hernia is', '["Pale stools and jaundice", "A distended abdomen with no breathing problems", "Red-currant jelly stool", "A scaphoid (sunken) abdomen with respiratory distress"]'::jsonb, 3, '✔ A scaphoid (sunken) abdomen with respiratory distress: Abdominal organs are in the chest, so the abdomen looks empty. Bowel sounds may be heard in the chest.

Why the other options are wrong:
✘ A distended abdomen with no breathing problems: This suggests bowel obstruction.
✘ Red-currant jelly stool: This is intussusception.
✘ Pale stools and jaundice: This is biliary atresia.'),
('PON 423 · Paediatric Surgery', 'Boys with posterior urethral valves typically present with', '["A swelling in the neck", "A poor urinary stream, distended bladder, urinary infection or kidney failure", "Hearing loss", "Projectile vomiting"]'::jsonb, 1, '✔ A poor urinary stream, distended bladder, urinary infection or kidney failure: Valves block urine flow. The bladder is drained by catheter, then the valves are ablated.

Why the other options are wrong:
✘ Projectile vomiting: This is pyloric stenosis.
✘ A swelling in the neck: This may be cystic hygroma.
✘ Hearing loss: This is unrelated.'),
('PON 423 · Paediatric Surgery', 'Acute hydrocephalus in an infant presents with', '["A bulging fontanelle, vomiting, irritability and \"sunset\" eyes", "Projectile vomiting with an olive mass", "A sunken fontanelle and dry mouth", "A swollen scrotum"]'::jsonb, 0, '✔ A bulging fontanelle, vomiting, irritability and "sunset" eyes: The head may grow rapidly. It is treated with a shunt or drain.

Why the other options are wrong:
✘ A sunken fontanelle and dry mouth: This suggests dehydration.
✘ Projectile vomiting with an olive mass: This is pyloric stenosis.
✘ A swollen scrotum: This suggests hernia or hydrocele.'),
('PON 423 · Paediatric Surgery', 'Congenital anomalies affect about what percentage of births worldwide?', '["About 0.1%", "About 6%", "About 50%", "About 25%"]'::jsonb, 1, '✔ About 6%: They cause many infant deaths and much disability.

Why the other options are wrong:
✘ About 0.1%: This is too low.
✘ About 50%: This is far too high.
✘ About 25%: This is too high.'),
('PON 423 · Paediatric Surgery', 'A gross but stable congenital anomaly such as cleft lip or hypospadias is usually treated with', '["Antibiotics only", "Emergency surgery on the first day", "No treatment ever", "Elective surgery, early or later in childhood"]'::jsonb, 3, '✔ Elective surgery, early or later in childhood: Life-threatening anomalies need emergency treatment. Minor ones may need no treatment.

Why the other options are wrong:
✘ Emergency surgery on the first day: These are not emergencies.
✘ No treatment ever: These anomalies are repaired surgically.
✘ Antibiotics only: Surgery is the treatment.'),
('PON 423 · Paediatric Surgery', 'Prune belly syndrome consists of', '["Cleft lip, cleft palate and missing teeth", "Duodenal atresia and Down syndrome", "Absent abdominal wall muscles, a dilated urinary tract and undescended testes", "Club foot and scoliosis"]'::jsonb, 2, '✔ Absent abdominal wall muscles, a dilated urinary tract and undescended testes: The abdomen looks wrinkled like a prune.

Why the other options are wrong:
✘ Cleft lip, cleft palate and missing teeth: These are craniofacial anomalies.
✘ Duodenal atresia and Down syndrome: These are a separate association.
✘ Club foot and scoliosis: These are skeletal anomalies.'),
('PON 423 · Paediatric Surgery', 'A teenage girl presents with cyclical lower abdominal pain, no periods and a bulging blue membrane at the vaginal opening. The diagnosis is', '["Appendicitis", "Pregnancy", "Urinary tract infection", "Imperforate hymen with blood collected in the vagina (haematocolpos)"]'::jsonb, 3, '✔ Imperforate hymen with blood collected in the vagina (haematocolpos): A simple incision of the hymen releases the blood.

Why the other options are wrong:
✘ Appendicitis: This does not cause a bulging membrane.
✘ Pregnancy: The findings point to obstruction.
✘ Urinary tract infection: A UTI does not cause a vaginal membrane bulge.'),
('PON 423 · Paediatric Surgery', 'Herniotomy in a child involves', '["Ligating and removing the hernial sac, without repairing the abdominal wall floor", "Mesh repair of the posterior wall", "Bowel resection in every case", "Removing the testis"]'::jsonb, 0, '✔ Ligating and removing the hernial sac, without repairing the abdominal wall floor: In children the problem is a patent processus vaginalis, not a weak abdominal wall.

Why the other options are wrong:
✘ Mesh repair of the posterior wall: This is used in adult hernias.
✘ Removing the testis: The testis is preserved.
✘ Bowel resection in every case: Bowel is removed only if strangulated.'),
('PON 423 · Paediatric Surgery', 'Orchidopexy for an undescended testis is ideally done at', '["Puberty", "Adulthood only", "6–18 months of age", "The first week of life"]'::jsonb, 2, '✔ 6–18 months of age: Early surgery protects fertility and places the testis where it can be checked for cancer later.

Why the other options are wrong:
✘ Puberty: This is too late to protect fertility.
✘ The first week of life: Testes may still descend in the first months.
✘ Adulthood only: This is far too late.'),
('PON 423 · Paediatric Surgery', 'Why must circumcision not be performed on a boy with hypospadias?', '["Hypospadias boys never need surgery", "Circumcision cures hypospadias", "Hypospadias is caused by circumcision", "The foreskin may be needed to repair the urethra (urethroplasty)"]'::jsonb, 3, '✔ The foreskin may be needed to repair the urethra (urethroplasty): Circumcision would remove valuable tissue.

Why the other options are wrong:
✘ Hypospadias is caused by circumcision: Hypospadias is congenital.
✘ Circumcision cures hypospadias: It does not.
✘ Hypospadias boys never need surgery: Many need urethroplasty.'),
('PON 423 · Paediatric Surgery', 'After hypospadias repair (urethroplasty), the nurse should watch especially for', '["Cleft palate", "Pyloric stenosis", "Hearing loss", "A urethrocutaneous fistula (urine leaking from a hole along the shaft)"]'::jsonb, 3, '✔ A urethrocutaneous fistula (urine leaking from a hole along the shaft): Care includes protecting the catheter or stent, double nappy, and avoiding straddle toys.

Why the other options are wrong:
✘ Pyloric stenosis: This is unrelated.
✘ Hearing loss: This is unrelated.
✘ Cleft palate: This is unrelated.'),
('PON 423 · Paediatric Surgery', 'PSARP stands for', '["Paediatric sepsis and resuscitation protocol", "Posterior sagittal anorectoplasty", "Pyloric surgery and rectal pull-through", "Posterior spinal anterior repair procedure"]'::jsonb, 1, '✔ Posterior sagittal anorectoplasty: It is Peña''s operation to create an anus in the correct position in anorectal malformation.

Why the other options are wrong:
✘ Pyloric surgery and rectal pull-through: This is not the term.
✘ Paediatric sepsis and resuscitation protocol: This is not the term.
✘ Posterior spinal anterior repair procedure: This is not the term.'),
('PON 423 · Paediatric Surgery', 'For PSARP, the child is positioned', '["Lithotomy", "Prone jack-knife (face down with the hips raised)", "Supine with the head down", "Lateral with the kidney bridge raised"]'::jsonb, 1, '✔ Prone jack-knife (face down with the hips raised): This gives a clear view of the perineum. Pad pressure points and protect the eyes.

Why the other options are wrong:
✘ Lithotomy: This is not usual for PSARP.
✘ Supine with the head down: This does not expose the perineum.
✘ Lateral with the kidney bridge raised: This is for kidney surgery.'),
('PON 423 · Paediatric Surgery', 'After PSARP, parents are taught to perform', '["Daily rectal temperatures", "Urinary catheterisation", "Regular anal dilatations to prevent stricture of the new anus", "Enemas through the new anus every hour"]'::jsonb, 2, '✔ Regular anal dilatations to prevent stricture of the new anus: Dilators of increasing size are used for some months before the colostomy is closed.

Why the other options are wrong:
✘ Daily rectal temperatures: Rectal temperatures are avoided.
✘ Enemas through the new anus every hour: This is not the routine.
✘ Urinary catheterisation: This is not usually needed.'),
('PON 423 · Paediatric Surgery', 'Transanal pull-through is the definitive operation for', '["Hirschsprung''s disease", "Pyloric stenosis", "Biliary atresia", "Hypospadias"]'::jsonb, 0, '✔ Hirschsprung''s disease: The aganglionic bowel is removed and normal bowel with ganglion cells is pulled down to the anus.

Why the other options are wrong:
✘ Pyloric stenosis: This is treated by pyloromyotomy.
✘ Biliary atresia: This is treated by the Kasai operation.
✘ Hypospadias: This is treated by urethroplasty.'),
('PON 423 · Paediatric Surgery', 'A vesicostomy in an infant drains urine from the', '["Kidney through the back", "Stomach into a bag", "Bladder directly onto the lower abdomen, into the nappy", "Colon into a bag"]'::jsonb, 2, '✔ Bladder directly onto the lower abdomen, into the nappy: It is used temporarily, for example with posterior urethral valves.

Why the other options are wrong:
✘ Kidney through the back: This is a nephrostomy.
✘ Stomach into a bag: This is a gastrostomy.
✘ Colon into a bag: This is a colostomy.'),
('PON 423 · Paediatric Surgery', 'A healthy colostomy stoma should look', '["Blue and swollen with no output for days", "Pink to red and moist", "Black and dry", "Pale white"]'::jsonb, 1, '✔ Pink to red and moist: A dark, black or pale stoma suggests poor blood supply and must be reported.

Why the other options are wrong:
✘ Black and dry: This suggests necrosis.
✘ Pale white: This suggests poor perfusion.
✘ Blue and swollen with no output for days: This needs urgent review.'),
('PON 423 · Paediatric Surgery', 'Why are cold babies at risk during surgery?', '["Cold reduces the need for anaesthesia only", "Babies do not lose heat", "Cold improves wound healing", "Hypothermia causes hypoglycaemia, acidosis, poor clotting and slow recovery"]'::jsonb, 3, '✔ Hypothermia causes hypoglycaemia, acidosis, poor clotting and slow recovery: Babies have a large surface area and little fat, so they lose heat fast.

Why the other options are wrong:
✘ Cold improves wound healing: Cold delays healing.
✘ Babies do not lose heat: Babies lose heat faster than adults.
✘ Cold reduces the need for anaesthesia only: The risks far outweigh any benefit.'),
('PON 423 · Paediatric Surgery', 'Which measure helps keep a baby warm in theatre?', '["Leaving the baby uncovered for good access", "A warm theatre, warming mattress, warmed fluids and covering the head and exposed parts", "Cold IV fluids", "Washing with cold antiseptic and leaving it wet"]'::jsonb, 1, '✔ A warm theatre, warming mattress, warmed fluids and covering the head and exposed parts: Radiant heaters and incubators are used before and after surgery.

Why the other options are wrong:
✘ Leaving the baby uncovered for good access: This causes heat loss.
✘ Cold IV fluids: Cold fluids cool the baby.
✘ Washing with cold antiseptic and leaving it wet: Wet skin loses heat by evaporation.'),
('PON 423 · Paediatric Surgery', 'Vitamin K is given to newborns before surgery to', '["Treat jaundice", "Raise blood sugar", "Improve blood clotting and prevent bleeding", "Prevent infection"]'::jsonb, 2, '✔ Improve blood clotting and prevent bleeding: Newborns are naturally low in vitamin K-dependent clotting factors.

Why the other options are wrong:
✘ Prevent infection: Antibiotics prevent infection.
✘ Treat jaundice: Phototherapy treats physiological jaundice.
✘ Raise blood sugar: Glucose raises blood sugar.'),
('PON 423 · Paediatric Surgery', 'Current fasting guidance for children usually allows breast milk up to', '["4 hours before anaesthesia", "30 minutes before anaesthesia", "12 hours before anaesthesia", "Breast milk is never allowed before surgery"]'::jsonb, 0, '✔ 4 hours before anaesthesia: Clear fluids are allowed up to 1–2 hours, and formula or solids up to 6 hours.

Why the other options are wrong:
✘ 30 minutes before anaesthesia: This is too short for breast milk.
✘ 12 hours before anaesthesia: Long fasts cause dehydration and hypoglycaemia.
✘ Breast milk is never allowed before surgery: Breast milk is allowed up to 4 hours.'),
('PON 423 · Paediatric Surgery', 'The Five Steps to Safer Surgery (NPSA 2010) are', '["Wash, gown, glove, drape and count", "Briefing, sign in, time out, sign out and debriefing", "Admission, consent, induction, incision and closure", "Assess, plan, implement, evaluate and document"]'::jsonb, 1, '✔ Briefing, sign in, time out, sign out and debriefing: They extend the WHO Surgical Safety Checklist with a team briefing before the list and a debrief after.

Why the other options are wrong:
✘ Admission, consent, induction, incision and closure: These are stages of care, not the five steps.
✘ Wash, gown, glove, drape and count: These are scrub tasks.
✘ Assess, plan, implement, evaluate and document: This is the nursing process.'),
('PON 423 · Paediatric Surgery', 'Which is the commonest cause of avoidable harm in children''s medication?', '["Using paediatric formulations", "Using the correct weight", "Double-checking calculations", "Dosing errors, such as a misplaced decimal point giving a tenfold dose"]'::jsonb, 3, '✔ Dosing errors, such as a misplaced decimal point giving a tenfold dose: Children''s doses are based on weight, so always check weight and calculation with a second nurse.

Why the other options are wrong:
✘ Using the correct weight: This prevents errors.
✘ Double-checking calculations: This prevents errors.
✘ Using paediatric formulations: This prevents errors.'),
('PON 423 · Paediatric Surgery', 'Which is a key safety action in paediatric surgery to prevent misidentification?', '["Relying on the bed number", "Skipping checks in emergencies", "Checking the name band, weight, consent and operation site with the parent and team", "Asking only the child to say their name"]'::jsonb, 2, '✔ Checking the name band, weight, consent and operation site with the parent and team: Children may not be able to confirm their own identity.

Why the other options are wrong:
✘ Asking only the child to say their name: Young children may not answer reliably.
✘ Relying on the bed number: Bed numbers are not reliable identifiers.
✘ Skipping checks in emergencies: Checks remain important in emergencies.'),
('PON 423 · Paediatric Surgery', 'Family-centred care in paediatric surgery means', '["Parents and family are closely and continuously involved in the child''s care and decisions", "The family pays for all care", "Only the child''s views are considered", "Parents are kept out of the ward to avoid infection"]'::jsonb, 0, '✔ Parents and family are closely and continuously involved in the child''s care and decisions: Parents give consent, provide comfort and judge satisfaction with care.

Why the other options are wrong:
✘ Parents are kept out of the ward to avoid infection: Parents are encouraged to stay involved.
✘ Only the child''s views are considered: Parents are central in paediatric care.
✘ The family pays for all care: Family-centred care is about involvement, not payment.'),
('PON 423 · Paediatric Surgery', '"Treat the child, interact and satisfy the parents" means the nurse should', '["Agree to every parental demand", "Ignore the parents and focus only on the child", "Give the child good care while explaining clearly, listening and responding to the parents'' concerns", "Speak to the parents in medical jargon"]'::jsonb, 2, '✔ Give the child good care while explaining clearly, listening and responding to the parents'' concerns: Parents'' trust and understanding are essential to good outcomes.

Why the other options are wrong:
✘ Ignore the parents and focus only on the child: Parents need communication and support.
✘ Agree to every parental demand: The nurse sets respectful boundaries.
✘ Speak to the parents in medical jargon: Use language they understand.'),
('PON 423 · Paediatric Surgery', 'A parent shouts at the theatre nurse about delays. The best response is to', '["Cancel the child''s operation as punishment", "Acknowledge their worry, explain calmly and set respectful boundaries about how they speak to staff", "Ignore them completely", "Shout back to show authority"]'::jsonb, 1, '✔ Acknowledge their worry, explain calmly and set respectful boundaries about how they speak to staff: Parents are often anxious. Calm explanation helps, but abuse is not accepted.

Why the other options are wrong:
✘ Shout back to show authority: This escalates conflict.
✘ Ignore them completely: This increases anxiety and anger.
✘ Cancel the child''s operation as punishment: This harms the child.'),
('PON 423 · Paediatric Surgery', 'Health literacy matters in paediatric surgery because', '["Parents must understand the information to give valid consent and care for the child at home", "Consent does not need understanding", "Parents always understand medical terms", "It only matters for doctors"]'::jsonb, 0, '✔ Parents must understand the information to give valid consent and care for the child at home: Use simple language, interpreters and check understanding.

Why the other options are wrong:
✘ It only matters for doctors: It concerns parents and patients.
✘ Parents always understand medical terms: Many do not.
✘ Consent does not need understanding: Valid consent requires understanding.'),
('PON 423 · Paediatric Surgery', 'Which wound class describes an operation where the bowel is opened with gross spillage, or an old traumatic wound with dead tissue?', '["Clean-contaminated", "Clean", "Sterile", "Contaminated or dirty"]'::jsonb, 3, '✔ Contaminated or dirty: Clean wounds do not enter hollow organs. Clean-contaminated wounds enter them in a controlled way.

Why the other options are wrong:
✘ Clean: Clean wounds do not enter the gut, airway or urinary tract.
✘ Clean-contaminated: These enter hollow organs under controlled conditions.
✘ Sterile: Wounds are not classified as sterile.'),
('PON 423 · Cardiothoracic Surgery', 'The incision most commonly used for open heart surgery such as CABG and valve replacement is', '["Axillary thoracotomy", "Posterolateral thoracotomy", "Pfannenstiel incision", "Median sternotomy"]'::jsonb, 3, '✔ Median sternotomy: It runs from the suprasternal notch to the xiphoid, splitting the sternum. It gives the best access to the heart and mediastinum.

Why the other options are wrong:
✘ Posterolateral thoracotomy: This is mainly for lung and oesophageal surgery.
✘ Axillary thoracotomy: This is a muscle-sparing incision with limited exposure.
✘ Pfannenstiel incision: This is a lower abdominal incision for caesarean section and pelvic surgery.'),
('PON 423 · Cardiothoracic Surgery', 'A median sternotomy extends from the', '["Suprasternal notch to the xiphoid process", "Scapula tip to the spine", "Left nipple to the axilla", "Umbilicus to the pubis"]'::jsonb, 0, '✔ Suprasternal notch to the xiphoid process: The sternum is split with a sternal saw and later closed with steel wires.

Why the other options are wrong:
✘ Umbilicus to the pubis: This is a lower midline laparotomy.
✘ Left nipple to the axilla: This is not a sternotomy.
✘ Scapula tip to the spine: This is part of a posterolateral thoracotomy.'),
('PON 423 · Cardiothoracic Surgery', 'After median sternotomy, the sternum is usually closed with', '["Tissue glue only", "Absorbable skin staples", "Nothing, it heals open", "Stainless steel wires"]'::jsonb, 3, '✔ Stainless steel wires: The wires hold the two halves of the sternum together while the bone heals.

Why the other options are wrong:
✘ Absorbable skin staples: Staples may close skin but cannot hold the sternum.
✘ Tissue glue only: Glue cannot hold bone.
✘ Nothing, it heals open: The sternum must be closed.'),
('PON 423 · Cardiothoracic Surgery', 'A serious infection that can follow median sternotomy is', '["Pyelonephritis", "Cystitis", "Otitis media", "Mediastinitis (deep sternal wound infection)"]'::jsonb, 3, '✔ Mediastinitis (deep sternal wound infection): It presents with fever, wound discharge and an unstable sternum. It needs urgent treatment.

Why the other options are wrong:
✘ Pyelonephritis: This is a kidney infection.
✘ Otitis media: This is a middle ear infection.
✘ Cystitis: This is a bladder infection.'),
('PON 423 · Cardiothoracic Surgery', 'Sternal precautions after cardiac surgery include', '["Lying flat without moving for 6 weeks", "Avoiding all coughing", "No heavy lifting or pushing up with the arms for about 6–8 weeks, and hugging a pillow when coughing", "Lifting heavy weights to strengthen the chest"]'::jsonb, 2, '✔ No heavy lifting or pushing up with the arms for about 6–8 weeks, and hugging a pillow when coughing: These protect the healing sternum from separating.

Why the other options are wrong:
✘ Lifting heavy weights to strengthen the chest: This could pull the sternum apart.
✘ Avoiding all coughing: Coughing is needed to clear the lungs, with support.
✘ Lying flat without moving for 6 weeks: Early mobilisation is encouraged.'),
('PON 423 · Cardiothoracic Surgery', 'The gold standard incision for access to the pleural cavity and lung resection is the', '["Pacemaker incision", "Posterolateral thoracotomy", "Median sternotomy", "Kocher incision"]'::jsonb, 1, '✔ Posterolateral thoracotomy: It gives access to all thoracic organs and is used for lobectomy, pneumonectomy, chest wall and oesophageal surgery.

Why the other options are wrong:
✘ Median sternotomy: This is best for the heart and mediastinum.
✘ Pacemaker incision: This is a small infraclavicular incision.
✘ Kocher incision: This is a right subcostal incision for gallbladder surgery.'),
('PON 423 · Cardiothoracic Surgery', 'For a posterolateral thoracotomy, the patient is placed in the', '["Lithotomy position", "Supine with the head down", "Lateral decubitus position, with the operated side up", "Prone jack-knife position"]'::jsonb, 2, '✔ Lateral decubitus position, with the operated side up: An axillary roll, arm supports and a pillow between the legs protect nerves and pressure points.

Why the other options are wrong:
✘ Lithotomy position: This is for perineal surgery.
✘ Prone jack-knife position: This is for anorectal surgery.
✘ Supine with the head down: This does not expose the side of the chest.'),
('PON 423 · Cardiothoracic Surgery', 'Which muscles are commonly divided in a posterolateral thoracotomy?', '["Gluteus maximus", "Rectus abdominis and external oblique", "Latissimus dorsi and serratus anterior (and sometimes trapezius and rhomboids)", "Sternocleidomastoid and platysma"]'::jsonb, 2, '✔ Latissimus dorsi and serratus anterior (and sometimes trapezius and rhomboids): Dividing these muscles makes the incision very painful and may affect shoulder movement.

Why the other options are wrong:
✘ Rectus abdominis and external oblique: These are abdominal wall muscles.
✘ Sternocleidomastoid and platysma: These are neck muscles.
✘ Gluteus maximus: This is a buttock muscle.'),
('PON 423 · Cardiothoracic Surgery', 'An anterolateral thoracotomy is especially useful for', '["Pacemaker insertion", "Emergency (resuscitative) thoracotomy in trauma", "Elective hip replacement", "Tonsillectomy"]'::jsonb, 1, '✔ Emergency (resuscitative) thoracotomy in trauma: It can be opened quickly with the patient supine and extended across both sides as a clamshell.

Why the other options are wrong:
✘ Elective hip replacement: This is unrelated.
✘ Tonsillectomy: This is unrelated.
✘ Pacemaker insertion: This uses a small infraclavicular incision.'),
('PON 423 · Cardiothoracic Surgery', 'The axillary thoracotomy is described as muscle-sparing because', '["It passes between pectoralis major and latissimus dorsi without cutting them", "It cuts through every chest muscle", "It goes through the sternum", "It is made in the abdomen"]'::jsonb, 0, '✔ It passes between pectoralis major and latissimus dorsi without cutting them: It gives a good cosmetic result but limited exposure. It is used for pneumothorax surgery.

Why the other options are wrong:
✘ It cuts through every chest muscle: This is the opposite.
✘ It goes through the sternum: That is a sternotomy.
✘ It is made in the abdomen: The axillary incision is in the chest wall.'),
('PON 423 · Cardiothoracic Surgery', 'A pacemaker is usually inserted through', '["A posterolateral thoracotomy", "A groin incision only", "A 4–5 cm incision in the left infraclavicular region", "A median sternotomy"]'::jsonb, 2, '✔ A 4–5 cm incision in the left infraclavicular region: A pocket is made for the generator, and leads pass through a vein to the heart.

Why the other options are wrong:
✘ A median sternotomy: This is far too large for a pacemaker.
✘ A posterolateral thoracotomy: This is not needed.
✘ A groin incision only: Pacemakers are usually placed below the clavicle.'),
('PON 423 · Cardiothoracic Surgery', 'Which instrument spreads the ribs during a thoracotomy?', '["Finochietto rib spreader", "Boyle-Davis mouth gag", "Mayfield skull clamp", "Bailey rib approximator"]'::jsonb, 0, '✔ Finochietto rib spreader: It has two blades on a toothed rack opened by a crank. It is opened slowly to avoid rib fractures.

Why the other options are wrong:
✘ Bailey rib approximator: This brings ribs together at closure.
✘ Mayfield skull clamp: This holds the head in neurosurgery.
✘ Boyle-Davis mouth gag: This holds the mouth open for tonsillectomy.'),
('PON 423 · Cardiothoracic Surgery', 'At the end of a thoracotomy, the ribs are brought together with a', '["Bailey rib approximator", "Finochietto rib spreader", "Langenbeck retractor", "Gelpi retractor"]'::jsonb, 0, '✔ Bailey rib approximator: The ribs are then held with pericostal sutures.

Why the other options are wrong:
✘ Finochietto rib spreader: This opens the ribs.
✘ Langenbeck retractor: This holds back soft tissue.
✘ Gelpi retractor: This is a self-retaining soft tissue retractor.'),
('PON 423 · Cardiothoracic Surgery', 'Why must ventilation be paused briefly while the sternal saw cuts the sternum?', '["To deflate the lungs away from the saw and prevent lung injury", "Because the saw needs silence", "To lower blood pressure", "To save oxygen"]'::jsonb, 0, '✔ To deflate the lungs away from the saw and prevent lung injury: The anaesthetist and surgeon coordinate this step.

Why the other options are wrong:
✘ To save oxygen: The pause is for lung protection.
✘ Because the saw needs silence: This is not the reason.
✘ To lower blood pressure: This is not the reason.'),
('PON 423 · Cardiothoracic Surgery', 'After thoracotomy, shoulder and arm exercises on the operated side help to', '["Prevent a frozen shoulder and keep full movement", "Reduce urine output", "Close the wound faster", "Increase chest drain output"]'::jsonb, 0, '✔ Prevent a frozen shoulder and keep full movement: Muscles around the shoulder are cut or stretched during the operation.

Why the other options are wrong:
✘ Increase chest drain output: Exercises are for shoulder function.
✘ Close the wound faster: The main purpose is shoulder mobility.
✘ Reduce urine output: This is unrelated.'),
('PON 423 · Cardiothoracic Surgery', 'Good pain control after thoracotomy is essential mainly because', '["Opioids should be avoided completely", "Pain has no effect on breathing", "Pain stops deep breathing and coughing, leading to chest infection and lung collapse", "It is only for patient comfort, with no clinical effect"]'::jsonb, 2, '✔ Pain stops deep breathing and coughing, leading to chest infection and lung collapse: Epidural, paravertebral blocks and PCA are often used.

Why the other options are wrong:
✘ Pain has no effect on breathing: Pain strongly limits breathing.
✘ It is only for patient comfort, with no clinical effect: Poor pain control causes complications.
✘ Opioids should be avoided completely: Opioids are often part of good pain control.'),
('PON 423 · Cardiothoracic Surgery', 'VATS stands for', '["Video-assisted thoracoscopic surgery", "Ventilator-assisted tracheal suction", "Vascular arterial thrombectomy surgery", "Vertical anterior thoracic sternotomy"]'::jsonb, 0, '✔ Video-assisted thoracoscopic surgery: It uses small ports and a camera instead of a large thoracotomy, with less pain and faster recovery.

Why the other options are wrong:
✘ Vertical anterior thoracic sternotomy: This is not a recognised term.
✘ Ventilator-assisted tracheal suction: This is not the term.
✘ Vascular arterial thrombectomy surgery: This is not the term.'),
('PON 423 · Neurosurgery', 'Which equipment is typical of a modern neurosurgical operating room?', '["Operating microscope, neuro-navigation, C-arm and intraoperative CT or MRI", "Phototherapy unit and incubator", "Boyle-Davis mouth gag and tonsil snare", "Lithotomy stirrups and colposcope"]'::jsonb, 0, '✔ Operating microscope, neuro-navigation, C-arm and intraoperative CT or MRI: These allow precise surgery on the brain and spine.

Why the other options are wrong:
✘ Lithotomy stirrups and colposcope: These are gynaecological equipment.
✘ Boyle-Davis mouth gag and tonsil snare: These are ENT equipment.
✘ Phototherapy unit and incubator: These are neonatal equipment.'),
('PON 423 · Neurosurgery', 'In a theatre with intraoperative MRI, the nurse must ensure', '["The magnet is switched off before surgery", "Only the patient is screened, not staff", "All equipment is MRI-safe (non-ferromagnetic) and everyone is screened for metal", "Standard steel instruments are fine near the magnet"]'::jsonb, 2, '✔ All equipment is MRI-safe (non-ferromagnetic) and everyone is screened for metal: The powerful magnet can pull metal objects with great force and affect implants such as pacemakers.

Why the other options are wrong:
✘ Only the patient is screened, not staff: Staff must also be screened.
✘ Standard steel instruments are fine near the magnet: Ferromagnetic items become dangerous projectiles.
✘ The magnet is switched off before surgery: MRI magnets usually stay on.'),
('PON 423 · Neurosurgery', 'A Mayfield skull clamp is used to', '["Retract the scalp during craniotomy", "Hold the head rigidly still with three pins during cranial and cervical spine surgery", "Remove kidney stones", "Spread the ribs"]'::jsonb, 1, '✔ Hold the head rigidly still with three pins during cranial and cervical spine surgery: Pinning is very stimulating, so the BP and heart rate rise unless analgesia is given.

Why the other options are wrong:
✘ Retract the scalp during craniotomy: Scalp retractors do this.
✘ Spread the ribs: This is the Finochietto spreader.
✘ Remove kidney stones: This is Randall''s forceps.'),
('PON 423 · Neurosurgery', 'Primary brain injury differs from secondary brain injury in that primary injury', '["Happens at the moment of impact and cannot be reversed, while secondary injury follows from hypoxia, hypotension, swelling and raised ICP", "Is always preventable", "Is caused only by infection", "Occurs weeks later"]'::jsonb, 0, '✔ Happens at the moment of impact and cannot be reversed, while secondary injury follows from hypoxia, hypotension, swelling and raised ICP: Secondary injury is preventable, which is why speed and good care matter.

Why the other options are wrong:
✘ Is always preventable: Primary injury has already happened.
✘ Occurs weeks later: Primary injury happens at impact.
✘ Is caused only by infection: Secondary injury has many causes, mainly hypoxia and hypotension.'),
('PON 423 · Neurosurgery', 'Which is an example of disruptive behaviour in the operating room?', '["Sharing the patient''s identity or details of the operation without permission", "Speaking up about a sterility breach", "Keeping the patient covered", "Arriving early to prepare the theatre"]'::jsonb, 0, '✔ Sharing the patient''s identity or details of the operation without permission: Others include lateness, yelling, inappropriate laughter, contaminating the sterile field and moving about haphazardly.

Why the other options are wrong:
✘ Arriving early to prepare the theatre: This is good practice.
✘ Speaking up about a sterility breach: This protects the patient.
✘ Keeping the patient covered: This protects dignity.'),
('PON 423 · Neurosurgery', 'Planned maintenance of neuro theatre equipment is important because', '["It allows equipment to be used without sterilisation", "It prevents breakdowns during long, complex operations and avoids shortages of parts that may take a long time to replace", "It is only for cleaning", "It is only needed after equipment fails"]'::jsonb, 1, '✔ It prevents breakdowns during long, complex operations and avoids shortages of parts that may take a long time to replace: Stock control and storage are part of the theatre routine.

Why the other options are wrong:
✘ It is only needed after equipment fails: Planned maintenance is done before failure.
✘ It is only for cleaning: Maintenance includes servicing and checks.
✘ It allows equipment to be used without sterilisation: Sterilisation is still required.'),
('PON 423 · Neurosurgery', 'An integrated operating room is one in which', '["Imaging such as CT or MRI is built into the theatre", "Two operations happen at the same time in one room", "Only paper records are used", "Video, lights, audio, patient data and equipment can be controlled from one central console"]'::jsonb, 3, '✔ Video, lights, audio, patient data and equipment can be controlled from one central console: Integrated ORs developed from video routing systems in the late 1990s.

Why the other options are wrong:
✘ Imaging such as CT or MRI is built into the theatre: This is a hybrid OR.
✘ Only paper records are used: This is not an integrated OR.
✘ Two operations happen at the same time in one room: This is not what integrated means.'),
('PON 423 · Neurosurgery', 'A digital operating room mainly', '["Acts as a central hub for images, video and data, sending them to the hospital IT system", "Has an MRI scanner inside the theatre", "Has no computers", "Uses robots for every operation"]'::jsonb, 0, '✔ Acts as a central hub for images, video and data, sending them to the hospital IT system: It replaced the old light box on the wall for viewing scans.

Why the other options are wrong:
✘ Uses robots for every operation: Robots are not what defines a digital OR.
✘ Has an MRI scanner inside the theatre: This is a hybrid OR.
✘ Has no computers: A digital OR relies on computers.'),
('PON 423 · Neurosurgery', 'The main advantage of a hybrid operating room is that', '["It removes the need for anaesthesia", "It is the cheapest type of theatre", "It needs no teamwork", "The patient can be scanned during surgery without being moved"]'::jsonb, 3, '✔ The patient can be scanned during surgery without being moved: Large imaging (CT, MRI, angiography) is in the room, so the surgeon gets up-to-date images.

Why the other options are wrong:
✘ It is the cheapest type of theatre: Hybrid ORs are expensive.
✘ It needs no teamwork: Hybrid ORs need close teamwork between specialties.
✘ It removes the need for anaesthesia: Anaesthesia is still needed.'),
('PON 423 · Neurosurgery', 'In a two- or three-room hybrid set-up, the main risk is that', '["There is no imaging available", "The patient must be woken for every scan", "Moving the patient to the scanner room can shift the reference system and reduce accuracy", "The scanner cannot be used at all"]'::jsonb, 2, '✔ Moving the patient to the scanner room can shift the reference system and reduce accuracy: One-room fixed systems avoid moving the patient.

Why the other options are wrong:
✘ The scanner cannot be used at all: It can be used.
✘ There is no imaging available: Imaging is available in the next room.
✘ The patient must be woken for every scan: The patient stays anaesthetised.'),
('PON 423 · Neurosurgery', 'When planning a new integrated or hybrid operating room, the first step is to', '["Buy the most expensive equipment available", "Meet surgeons, perioperative nurses, theatre managers and other staff to find out what they need now and in 5–10 years", "Copy another hospital''s theatre exactly", "Plan only for today''s needs"]'::jsonb, 1, '✔ Meet surgeons, perioperative nurses, theatre managers and other staff to find out what they need now and in 5–10 years: An equipment planner or OR consultant can also help.

Why the other options are wrong:
✘ Buy the most expensive equipment available: Equipment must match needs.
✘ Copy another hospital''s theatre exactly: Each institution has different needs.
✘ Plan only for today''s needs: The room should adapt to future technology.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Lateral violence in nursing is best defined as', '["A surgeon shouting at a junior nurse only", "Healthy disagreement about patient care", "Bullying, intimidating or hostile behaviour between co-workers at the same level", "Physical assault by a patient on a nurse"]'::jsonb, 2, '✔ Bullying, intimidating or hostile behaviour between co-workers at the same level: It is usually non-physical and causes psychological harm.

Why the other options are wrong:
✘ Physical assault by a patient on a nurse: This is workplace violence from a patient, a vertical form.
✘ A surgeon shouting at a junior nurse only: Abuse across levels of power is vertical violence.
✘ Healthy disagreement about patient care: Respectful disagreement is not violence.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Lateral violence differs from vertical violence in that lateral violence occurs', '["Between people at the same level, such as nurse to nurse", "Only with physical injury", "Only in emergencies", "Only between patients and doctors"]'::jsonb, 0, '✔ Between people at the same level, such as nurse to nurse: Vertical violence occurs across levels of power or involves patients.

Why the other options are wrong:
✘ Only between patients and doctors: This is not lateral violence.
✘ Only in emergencies: It can happen at any time.
✘ Only with physical injury: Lateral violence is usually non-physical.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which is a common form of lateral violence?', '["Offering help during a busy list", "Withholding information, backstabbing, scapegoating and sabotage", "Sharing knowledge with new staff", "Giving clear handover reports"]'::jsonb, 1, '✔ Withholding information, backstabbing, scapegoating and sabotage: Others include eye-rolling, sarcastic remarks, gossip and broken confidences.

Why the other options are wrong:
✘ Giving clear handover reports: This is good practice.
✘ Sharing knowledge with new staff: This prevents lateral violence.
✘ Offering help during a busy list: This is teamwork.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Rolling the eyes, making faces or using a sarcastic tone at a colleague is called', '["Non-verbal innuendo", "Delegation", "Constructive feedback", "Assertive communication"]'::jsonb, 0, '✔ Non-verbal innuendo: It is a subtle but harmful form of lateral violence.

Why the other options are wrong:
✘ Constructive feedback: Feedback is given respectfully and specifically.
✘ Assertive communication: Assertiveness is respectful and direct.
✘ Delegation: Delegation is assigning tasks.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why does the operating theatre encourage lateral violence?', '["It is high-stress, fast-paced and closed off, so behaviour is easily hidden", "Because there is no hierarchy in theatre", "Because theatres are open to the public", "Because theatre staff are always relaxed"]'::jsonb, 0, '✔ It is high-stress, fast-paced and closed off, so behaviour is easily hidden: Staff shortages, hierarchy and cliques also contribute.

Why the other options are wrong:
✘ Because theatre staff are always relaxed: Theatre is a high-stress environment.
✘ Because theatres are open to the public: Theatres are closed and isolated.
✘ Because there is no hierarchy in theatre: Theatres often have strong hierarchies.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The saying "nurses eat their young" refers to', '["Nurses skipping meals on duty", "Nurses mentoring students well", "Experienced nurses bullying new nurses and students", "Nurses caring for babies"]'::jsonb, 2, '✔ Experienced nurses bullying new nurses and students: It reflects a culture that has wrongly accepted lateral violence.

Why the other options are wrong:
✘ Nurses caring for babies: This is a misunderstanding of the saying.
✘ Nurses skipping meals on duty: This is not the meaning.
✘ Nurses mentoring students well: This is the opposite.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The theory of ethical relativism explains lateral violence by saying that', '["Bullying is always caused by low salary only", "Behaviour becomes accepted because it is part of the culture in which it occurs", "Bullying is impossible in nursing", "Only patients cause conflict in nursing"]'::jsonb, 1, '✔ Behaviour becomes accepted because it is part of the culture in which it occurs: If bullying has always happened, people start to see it as normal.

Why the other options are wrong:
✘ Bullying is always caused by low salary only: Salary is one stress, but this is not the theory.
✘ Only patients cause conflict in nursing: The theory is about workplace culture.
✘ Bullying is impossible in nursing: Bullying does happen.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Who is most likely to be targeted by lateral violence?', '["Only patients", "Anyone who is different from the group, especially new graduates and students", "Only the theatre manager", "Nobody, as it never happens in theatre"]'::jsonb, 1, '✔ Anyone who is different from the group, especially new graduates and students: Differences in experience, education, race or gender can also lead to targeting.

Why the other options are wrong:
✘ Only the theatre manager: Managers can be targeted, but new staff are more vulnerable.
✘ Only patients: Lateral violence is between co-workers.
✘ Nobody, as it never happens in theatre: It does happen.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which bully type, according to Keryl Egan, is task-focused, panics when work is not done and can be coached to change?', '["The silent bystander", "The narcissistic bully", "The accidental bully", "The serial bully"]'::jsonb, 2, '✔ The accidental bully: They do not think about the impact of their behaviour, which is a response to stress.

Why the other options are wrong:
✘ The narcissistic bully: This type is grandiose and feels entitled to power.
✘ The serial bully: This type is intentional, systematic and rarely changes.
✘ The silent bystander: This is not one of Egan''s bully types.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A serial bully is best described as', '["A new graduate who makes mistakes", "Intentional, systematic and manipulative, charming but lacking empathy or remorse", "A basically decent person reacting to stress", "A colleague who gives honest feedback"]'::jsonb, 1, '✔ Intentional, systematic and manipulative, charming but lacking empathy or remorse: Their subtle methods are hard to prove, and coaching is usually ineffective.

Why the other options are wrong:
✘ A basically decent person reacting to stress: This describes the accidental bully.
✘ A new graduate who makes mistakes: This is not bullying.
✘ A colleague who gives honest feedback: Honest feedback is not bullying.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Lateral violence harms patients mainly because', '["Frightened or demoralised staff make more errors and are afraid to speak up", "It makes patients happier", "It has no effect on patients", "It speeds up operations"]'::jsonb, 0, '✔ Frightened or demoralised staff make more errors and are afraid to speak up: Disruptive behaviour is linked with medical errors and adverse events.

Why the other options are wrong:
✘ It makes patients happier: It does not.
✘ It speeds up operations: It does not improve care.
✘ It has no effect on patients: It affects patient safety.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which is an effect of lateral violence on the health system?', '["More nurses joining the profession", "Better decision-making", "Lower absenteeism", "Staff leaving the profession, poor recruitment and retention, and poor teamwork"]'::jsonb, 3, '✔ Staff leaving the profession, poor recruitment and retention, and poor teamwork: It damages the work environment and communication.

Why the other options are wrong:
✘ More nurses joining the profession: Lateral violence drives nurses away.
✘ Better decision-making: It worsens decision-making.
✘ Lower absenteeism: It increases absenteeism.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'According to the lecture, who is primarily responsible for creating a healthy work environment free from bullying?', '["The leader or theatre manager, who sets the expectations and tolerance level", "Only the patients", "Nobody, it cannot be changed", "Only the newest nurse"]'::jsonb, 0, '✔ The leader or theatre manager, who sets the expectations and tolerance level: Everyone shares responsibility, but the leader sets the tone.

Why the other options are wrong:
✘ Only the newest nurse: New nurses are often the targets.
✘ Only the patients: Patients do not control staff behaviour.
✘ Nobody, it cannot be changed: It can be changed with good leadership and policy.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which is an effective organisational strategy against lateral violence?', '["Moving the victim to another unit every time", "A written policy that defines bullying, with zero tolerance and a clear reporting and conflict-resolution process", "Allowing senior staff to discipline juniors publicly", "Ignoring complaints to keep peace"]'::jsonb, 1, '✔ A written policy that defines bullying, with zero tolerance and a clear reporting and conflict-resolution process: Education, open dialogue and accessible professional development also help.

Why the other options are wrong:
✘ Ignoring complaints to keep peace: This allows bullying to continue.
✘ Moving the victim to another unit every time: This punishes the victim.
✘ Allowing senior staff to discipline juniors publicly: Public humiliation is a form of bullying.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A nurse who is the target of lateral violence should', '["Post about the colleague on social media", "Retaliate with the same behaviour", "Stay confident, confront the behaviour calmly and early, keep records and report through the proper channels", "Keep quiet and leave the profession"]'::jsonb, 2, '✔ Stay confident, confront the behaviour calmly and early, keep records and report through the proper channels: Rehearsing responses and developing coping skills also help.

Why the other options are wrong:
✘ Retaliate with the same behaviour: This continues the cycle.
✘ Keep quiet and leave the profession: Support and reporting systems exist.
✘ Post about the colleague on social media: This breaches professionalism and confidentiality.'),
('PON 413 · Principles & Practice of Perioperative Nursing', '"200% accountability" in tackling lateral violence means', '["Nobody is accountable", "Managers do twice the work", "Only the victim is responsible", "Each person is 100% responsible for their own behaviour and 100% responsible for addressing the behaviour of others"]'::jsonb, 3, '✔ Each person is 100% responsible for their own behaviour and 100% responsible for addressing the behaviour of others: Everyone shares responsibility for the work environment.

Why the other options are wrong:
✘ Managers do twice the work: This is not the meaning.
✘ Only the victim is responsible: Everyone is responsible.
✘ Nobody is accountable: Everyone is accountable.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In hospitals that use a "Code Pink" for abusive behaviour in theatre, staff who respond', '["Shout back at the abuser", "Come to the theatre and stand silently as witnesses until the behaviour stops", "Start CPR", "Restrain the patient"]'::jsonb, 1, '✔ Come to the theatre and stand silently as witnesses until the behaviour stops: The silent presence of colleagues discourages shouting, abuse or throwing instruments.

Why the other options are wrong:
✘ Restrain the patient: Code Pink here is about staff behaviour, not patients.
✘ Start CPR: That is a cardiac arrest call.
✘ Shout back at the abuser: This escalates conflict.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The building blocks of a safe, effective theatre work environment are', '["Competition between staff", "Silence, fear and hierarchy", "Speed above all else", "Communication, collaboration, respect, trust and teamwork"]'::jsonb, 3, '✔ Communication, collaboration, respect, trust and teamwork: Leadership, conflict resolution and problem-solving skills support these.

Why the other options are wrong:
✘ Silence, fear and hierarchy: These allow bullying and errors.
✘ Speed above all else: Speed without teamwork compromises safety.
✘ Competition between staff: Unhealthy competition harms teamwork.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Madeleine Leininger developed her ideas on transcultural nursing after observing', '["Soldiers in the Crimean War", "Patients after open heart surgery", "Patients with postpartum depression", "Differences in children''s behaviour based on their cultural backgrounds in a child guidance home in the 1950s"]'::jsonb, 3, '✔ Differences in children''s behaviour based on their cultural backgrounds in a child guidance home in the 1950s: This led her to found transcultural nursing.

Why the other options are wrong:
✘ Soldiers in the Crimean War: This relates to Nightingale.
✘ Patients after open heart surgery: This is not how her theory began.
✘ Patients with postpartum depression: This relates to Beck.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Leininger''s theory is classified as a', '["Statistical theory", "Medical model", "Middle-range theory", "Grand theory covering all of nursing"]'::jsonb, 2, '✔ Middle-range theory: It focuses on culture care, a specific area of nursing practice.

Why the other options are wrong:
✘ Grand theory covering all of nursing: Grand theories are broader.
✘ Medical model: It is a nursing theory.
✘ Statistical theory: It is not statistical.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Culture universals in Leininger''s theory are', '["Values unique to one culture", "Laws written by government", "Values, norms and life patterns that are similar across different cultures", "Biological features shared by a race"]'::jsonb, 2, '✔ Values, norms and life patterns that are similar across different cultures: Culture specifics are those unique to a particular culture.

Why the other options are wrong:
✘ Values unique to one culture: These are culture specifics.
✘ Laws written by government: These are not culture universals.
✘ Biological features shared by a race: This relates to race, not culture.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which statement about race and culture is correct?', '["Race and culture mean exactly the same thing", "Race determines religion", "Culture is inherited in the genes", "People of the same race do not necessarily share the same culture"]'::jsonb, 3, '✔ People of the same race do not necessarily share the same culture: Race refers to biological features. Culture is learned values, beliefs and practices.

Why the other options are wrong:
✘ Race and culture mean exactly the same thing: They are different concepts.
✘ Culture is inherited in the genes: Culture is learned.
✘ Race determines religion: Race does not determine religion.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Acculturation means', '["Disorientation in an unfamiliar culture", "Self-examination of one''s own biases", "Members of a minority group take on the values and practices of the dominant society", "Believing one''s own culture is superior"]'::jsonb, 2, '✔ Members of a minority group take on the values and practices of the dominant society: This can create a blended cultural pattern.

Why the other options are wrong:
✘ Believing one''s own culture is superior: This is ethnocentrism.
✘ Disorientation in an unfamiliar culture: This is culture shock.
✘ Self-examination of one''s own biases: This is cultural awareness.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Culture shock is', '["Believing one''s culture is best", "A feeling of disorientation and inability to respond in a strange, unfamiliar cultural environment", "Living comfortably in two cultures", "A form of anaphylaxis"]'::jsonb, 1, '✔ A feeling of disorientation and inability to respond in a strange, unfamiliar cultural environment: Patients admitted to theatre from a different culture may experience it.

Why the other options are wrong:
✘ Believing one''s culture is best: This is ethnocentrism.
✘ Living comfortably in two cultures: This is being bicultural.
✘ A form of anaphylaxis: It is not a medical shock.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Cultural awareness in nursing begins with', '["Avoiding patients from other cultures", "Memorising stereotypes about each ethnic group", "An in-depth self-examination of one''s own background, biases and assumptions", "Treating every patient exactly the same regardless of culture"]'::jsonb, 2, '✔ An in-depth self-examination of one''s own background, biases and assumptions: Nurses must recognise their own prejudices before they can give culturally congruent care.

Why the other options are wrong:
✘ Memorising stereotypes about each ethnic group: Stereotypes lead to poor care.
✘ Treating every patient exactly the same regardless of culture: Care should be individualised.
✘ Avoiding patients from other cultures: This is discrimination.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Culturally congruent care is care that', '["Follows the nurse''s own culture strictly", "Is decided only by hospital policy", "Ignores culture to treat everyone the same", "Fits the patient''s valued life patterns and meanings, drawn from the people themselves"]'::jsonb, 3, '✔ Fits the patient''s valued life patterns and meanings, drawn from the people themselves: It is the main goal of Leininger''s theory.

Why the other options are wrong:
✘ Follows the nurse''s own culture strictly: This is ethnocentric.
✘ Ignores culture to treat everyone the same: This is not culturally congruent.
✘ Is decided only by hospital policy: Policy alone does not reflect the patient''s culture.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Allowing a Muslim patient to pray before induction is an example of Leininger''s', '["Ethnocentrism", "Culture care accommodation", "Culture care repatterning", "Culture care preservation (maintenance)"]'::jsonb, 3, '✔ Culture care preservation (maintenance): Helpful cultural practices are kept.

Why the other options are wrong:
✘ Culture care repatterning: Repatterning changes harmful practices.
✘ Culture care accommodation: Accommodation adapts care, but praying is simply preserved here.
✘ Ethnocentrism: This is believing one''s own culture is superior.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Arranging a female nurse for a woman who prefers same-sex carers, where possible, is an example of', '["Culture care repatterning", "Culture shock", "Acculturation", "Culture care accommodation (negotiation)"]'::jsonb, 3, '✔ Culture care accommodation (negotiation): Care is adapted to fit the patient''s beliefs.

Why the other options are wrong:
✘ Culture care repatterning: Repatterning changes harmful practices.
✘ Culture shock: This is disorientation in a new culture.
✘ Acculturation: This is adopting the dominant culture.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Respectfully explaining to a family why a harmful herbal paste on a surgical wound must stop is an example of', '["Culture care repatterning (restructuring)", "Culture care preservation", "Ethnocentrism", "Culture care accommodation"]'::jsonb, 0, '✔ Culture care repatterning (restructuring): It helps change a harmful practice while respecting the family''s culture.

Why the other options are wrong:
✘ Culture care preservation: Preservation keeps helpful practices.
✘ Culture care accommodation: Accommodation adapts care to beliefs that are not harmful.
✘ Ethnocentrism: This is not respectful.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Leininger criticised the nursing metaparadigm concept of "person" because', '["It includes too many people", "It is limited and culture-bound, since the idea of an individual \"person\" does not exist in every culture", "It is the same as health", "Person was her favourite concept"]'::jsonb, 1, '✔ It is limited and culture-bound, since the idea of an individual "person" does not exist in every culture: She preferred to focus on care and culture.

Why the other options are wrong:
✘ It includes too many people: This is not her criticism.
✘ It is the same as health: They are different concepts.
✘ Person was her favourite concept: She criticised it.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Leininger replaced the metaparadigm concept of "environment" with', '["Energy field", "Lines of defence", "Self-care agency", "Environmental context"]'::jsonb, 3, '✔ Environmental context: It includes events and the meanings given to them in physical, ecological, socio-political and cultural settings.

Why the other options are wrong:
✘ Energy field: This is Rogers''s idea.
✘ Lines of defence: This is Neuman''s idea.
✘ Self-care agency: This is Orem''s idea.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Leininger considered the central focus or essence of nursing to be', '["Medical diagnosis", "Hospital administration", "Surgery", "Care or caring"]'::jsonb, 3, '✔ Care or caring: She argued that culture care is what makes nursing distinct.

Why the other options are wrong:
✘ Medical diagnosis: This is medicine''s focus.
✘ Surgery: Surgery is a medical specialty.
✘ Hospital administration: This is management.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The Sunrise Model shows', '["The stages of anaesthesia", "Cultural and social factors, such as technology, religion, kinship, values, politics, economics and education, that influence health and care", "The steps of the surgical safety checklist", "The phases of the nurse–patient relationship"]'::jsonb, 1, '✔ Cultural and social factors, such as technology, religion, kinship, values, politics, economics and education, that influence health and care: It helps nurses assess cultural influences.

Why the other options are wrong:
✘ The stages of anaesthesia: These are Guedel''s stages.
✘ The phases of the nurse–patient relationship: These are Peplau''s phases.
✘ The steps of the surgical safety checklist: These are WHO steps.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A patient wears a charm around the wrist for protection and wants to keep it during surgery. The best action is to', '["Laugh at the belief", "Refuse to operate", "Remove and throw it away", "Discuss it respectfully, and if safe, tape it in place or put it in a labelled bag kept with the patient"]'::jsonb, 3, '✔ Discuss it respectfully, and if safe, tape it in place or put it in a labelled bag kept with the patient: This respects beliefs while keeping the patient safe.

Why the other options are wrong:
✘ Remove and throw it away: This disrespects the patient''s culture.
✘ Refuse to operate: Surgery can usually proceed with a safe compromise.
✘ Laugh at the belief: This is unprofessional.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'According to Leininger, a nurse caring for a patient from another culture should first', '["Rely only on general stereotypes about the group", "Assess the patient''s cultural heritage, language, health beliefs and home remedies", "Assume the patient shares the nurse''s beliefs", "Avoid asking about culture"]'::jsonb, 1, '✔ Assess the patient''s cultural heritage, language, health beliefs and home remedies: Use an interpreter where needed and individualise care.

Why the other options are wrong:
✘ Assume the patient shares the nurse''s beliefs: This is ethnocentric.
✘ Rely only on general stereotypes about the group: Always individualise care.
✘ Avoid asking about culture: Assessment is essential.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why does Leininger warn against labelling a patient as "non-compliant" too quickly?', '["Because nurses should never document problems", "Because non-compliance never happens", "The behaviour may reflect cultural difference rather than unwillingness", "Because all patients follow instructions perfectly"]'::jsonb, 2, '✔ The behaviour may reflect cultural difference rather than unwillingness: Mislabelling leads to stereotyping and poor care.

Why the other options are wrong:
✘ Because non-compliance never happens: It can happen, but culture must be considered.
✘ Because nurses should never document problems: Accurate documentation is needed.
✘ Because all patients follow instructions perfectly: This is unrealistic.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In evaluating culturally congruent care, Leininger emphasised the nurse''s', '["Speed of completing tasks", "Ability to avoid patients from other cultures", "Use of medical jargon", "Self-evaluation of their own attitudes and emotions towards patients from other cultures"]'::jsonb, 3, '✔ Self-evaluation of their own attitudes and emotions towards patients from other cultures: This helps the nurse grow in cultural competence.

Why the other options are wrong:
✘ Speed of completing tasks: Speed is not the focus.
✘ Use of medical jargon: Jargon is a barrier.
✘ Ability to avoid patients from other cultures: Avoidance is discrimination.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Culturally competent care is', '["Learning one language only", "Refusing care to people of other cultures", "The ability of the nurse to bridge cultural gaps and work with differences so patients receive meaningful care", "Treating every patient using the nurse''s own cultural rules"]'::jsonb, 2, '✔ The ability of the nurse to bridge cultural gaps and work with differences so patients receive meaningful care: It develops through awareness, knowledge, skill and self-reflection.

Why the other options are wrong:
✘ Treating every patient using the nurse''s own cultural rules: This is ethnocentric.
✘ Learning one language only: Competence is broader than language.
✘ Refusing care to people of other cultures: This is discrimination.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Perioperative Course Notes III (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );

select count(*) as periop_course_notes_3_questions
  from public.questions
 where programme = 'periop' and source = 'Perioperative Course Notes III (Dec 2026)';

commit;
