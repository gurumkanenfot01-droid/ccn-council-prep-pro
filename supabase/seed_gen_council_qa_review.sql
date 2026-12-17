-- General Nursing Council Q&A Review: past-question topics across Med-Surg, mental health, public health, first aid, pharmacology, management and midwifery
-- (483 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 111–221 · Foundation of Nursing: 13
--   GNS 122–320 · Medical-Surgical Nursing: 174
--   GNS 123–313 · Primary Health Care & Community Health: 43
--   GNS 124 · Microbiology & Infection Control: 15
--   GNS 125–223 · Pharmacology: 22
--   GNS 314 · Mental Health Nursing: 75
--   GNS 315 · Emergency & Disaster Nursing: 15
--   GST 110–321 · General Studies: 15
--   GST 310 · Management, Ethics & Professional Practice: 26
--   Midwifery · Antenatal Care: 10
--   Midwifery · Care of the Newborn: 9
--   Midwifery · Complications of Pregnancy: 11
--   Midwifery · Drugs in Midwifery: 4
--   Midwifery · Family Planning & Reproductive Health: 7
--   Midwifery · Labour & Delivery: 15
--   Midwifery · Obstetric Emergencies: 11
--   Midwifery · Puerperium & Breastfeeding: 8
--   Midwifery · Reproductive Anatomy & Physiology: 10
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 122–320 · Medical-Surgical Nursing', 'The hardest tissue in the human body, forming the outer covering of the tooth crown, is', '["Enamel", "Dentine", "Pulp", "Cementum"]'::jsonb, 0, '✔ Enamel: Enamel is highly mineralised (mostly calcium hydroxyapatite) and protects the crown; once lost it does not regrow.

Why the other options are wrong:
✘ Dentine: Dentine lies beneath the enamel and is softer; it forms the bulk of the tooth.
✘ Cementum: Cementum covers the root, not the crown, and is softer than enamel.
✘ Pulp: The pulp is soft connective tissue containing nerves and vessels, the opposite of hard.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The organism most associated with dental caries is', '["Streptococcus mutans", "Staphylococcus aureus", "Candida albicans", "Neisseria gonorrhoeae"]'::jsonb, 0, '✔ Streptococcus mutans: It lives in plaque and ferments dietary sugars into acid, which demineralises enamel.

Why the other options are wrong:
✘ Staphylococcus aureus: This causes skin and wound infections, not caries.
✘ Candida albicans: This causes oral thrush, not tooth decay.
✘ Neisseria gonorrhoeae: This is a sexually transmitted organism, not a cause of caries.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The basic process in dental caries is', '["Viral destruction of the pulp", "Acid from bacterial fermentation of sugars dissolving the calcium salts of the tooth", "Autoimmune attack on the gums", "Excess fluoride softening the enamel"]'::jsonb, 1, '✔ Acid from bacterial fermentation of sugars dissolving the calcium salts of the tooth: Plaque bacteria turn sugars into acid; the enamel demineralises, then decay spreads to dentine and pulp.

Why the other options are wrong:
✘ Viral destruction of the pulp: Caries is bacterial, and it starts at the surface, not in the pulp.
✘ Excess fluoride softening the enamel: Fluoride strengthens enamel and protects against caries.
✘ Autoimmune attack on the gums: That describes no common dental condition; gum disease is bacterial periodontitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Nerve supply to the upper teeth is from the', '["Hypoglossal nerve", "Maxillary branch of the trigeminal nerve", "Glossopharyngeal nerve", "Facial nerve"]'::jsonb, 1, '✔ Maxillary branch of the trigeminal nerve: The maxillary division (V2) supplies the upper teeth; the mandibular division (V3) supplies the lower teeth.

Why the other options are wrong:
✘ Facial nerve: The facial nerve (VII) supplies the muscles of facial expression, not the teeth.
✘ Glossopharyngeal nerve: This supplies the back of the tongue and pharynx.
✘ Hypoglossal nerve: This is the motor nerve to the tongue.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A smooth, beefy-red, sore tongue from loss of papillae is called', '["Parotitis", "Gingivitis", "Glossitis", "Stomatitis"]'::jsonb, 2, '✔ Glossitis: Glossitis is inflammation of the tongue, often due to iron, B12 or folate deficiency.

Why the other options are wrong:
✘ Stomatitis: Stomatitis is inflammation of the oral mucosa generally, not specifically the tongue.
✘ Gingivitis: Gingivitis is inflammation of the gums.
✘ Parotitis: Parotitis is inflammation of the parotid salivary gland, as in mumps.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Glossitis is most commonly associated with deficiency of', '["Vitamin K", "Iron, vitamin B12 or folic acid", "Iodine", "Vitamin D"]'::jsonb, 1, '✔ Iron, vitamin B12 or folic acid: These deficiencies impair rapid cell turnover in the tongue epithelium, causing atrophy of the papillae.

Why the other options are wrong:
✘ Vitamin D: Vitamin D deficiency causes rickets and osteomalacia.
✘ Vitamin K: Vitamin K deficiency causes bleeding.
✘ Iodine: Iodine deficiency causes goitre and hypothyroidism.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An appropriate measure for a patient with stomatitis due to oral candida is', '["Spicy and hot foods to stimulate saliva", "Regular gentle mouth care with nystatin suspension and a soft bland diet", "Hard-bristled brushing of the mucosa", "Withholding all oral fluids"]'::jsonb, 1, '✔ Regular gentle mouth care with nystatin suspension and a soft bland diet: This cleans the mouth, treats the fungus and avoids irritating the inflamed mucosa.

Why the other options are wrong:
✘ Spicy and hot foods to stimulate saliva: Hot or spicy food worsens the pain and inflammation.
✘ Hard-bristled brushing of the mucosa: This traumatises the inflamed mucosa.
✘ Withholding all oral fluids: Fluids are needed; dehydration worsens a dry, sore mouth.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The vermiform appendix arises from the', '["Caecum", "Sigmoid colon", "Duodenum", "Transverse colon"]'::jsonb, 0, '✔ Caecum: The appendix is a blind-ended tube arising from the posteromedial caecum, usually in the right iliac fossa.

Why the other options are wrong:
✘ Sigmoid colon: The sigmoid colon is in the left iliac fossa.
✘ Transverse colon: The transverse colon crosses the upper abdomen.
✘ Duodenum: The duodenum is the first part of the small intestine.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cause of acute appendicitis is', '["Obstruction of the lumen, often by a faecolith, followed by infection", "Gallstones in the appendix", "Excessive fibre in the diet", "Rupture of the spleen"]'::jsonb, 0, '✔ Obstruction of the lumen, often by a faecolith, followed by infection: Blockage traps secretions and bacteria, causing swelling, ischaemia and inflammation.

Why the other options are wrong:
✘ Excessive fibre in the diet: A high-fibre diet is thought to protect against faecoliths.
✘ Gallstones in the appendix: Gallstones form in the gallbladder, not the appendix.
✘ Rupture of the spleen: The spleen is unrelated to appendicitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before surgery for suspected acute appendicitis, the nurse should NOT give', '["Prescribed antibiotics", "Intravenous fluids", "An enema or laxative", "Prescribed analgesia"]'::jsonb, 2, '✔ An enema or laxative: These increase peristalsis and pressure and may cause the inflamed appendix to perforate.

Why the other options are wrong:
✘ Intravenous fluids: IV fluids are appropriate while the patient is nil by mouth.
✘ Prescribed analgesia: Pain relief is appropriate and does not mask the diagnosis in a way that matters once assessed.
✘ Prescribed antibiotics: Pre-operative antibiotics are commonly given.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When caring for a wound drain after appendicectomy, the nurse should', '["Remove the drain on the first day without an order", "Keep the tube free of kinks, below wound level, and measure and record the drainage", "Change the dressing with bare hands to save gloves", "Clamp the drain to prevent fluid loss"]'::jsonb, 1, '✔ Keep the tube free of kinks, below wound level, and measure and record the drainage: This keeps drainage flowing, prevents backflow and gives accurate data on bleeding or infection.

Why the other options are wrong:
✘ Clamp the drain to prevent fluid loss: Clamping stops drainage and can cause collections or abscesses.
✘ Remove the drain on the first day without an order: Drains are shortened or removed only on the surgeon''s instruction.
✘ Change the dressing with bare hands to save gloves: Dressing changes must be aseptic to prevent infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Discharge advice after open appendicectomy should include', '["Eat only fried foods to regain weight", "Strict bed rest for one month", "Ignore any fever at home", "Avoid heavy lifting and straining for about 6 weeks"]'::jsonb, 3, '✔ Avoid heavy lifting and straining for about 6 weeks: This protects the healing abdominal wall and reduces the risk of incisional hernia.

Why the other options are wrong:
✘ Strict bed rest for one month: Early mobilisation prevents DVT and chest infection.
✘ Eat only fried foods to regain weight: A balanced diet with fibre and fluids is advised.
✘ Ignore any fever at home: Fever or wound discharge may mean infection and must be reported.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pain that is relieved by eating and wakes the patient at night is typical of', '["Gastric ulcer", "Biliary colic", "Duodenal ulcer", "Acute appendicitis"]'::jsonb, 2, '✔ Duodenal ulcer: In duodenal ulcer, food buffers the high acid, and pain classically comes 2–3 hours after meals and at night.

Why the other options are wrong:
✘ Gastric ulcer: Pain in gastric ulcer is often made worse by food and comes soon after eating.
✘ Acute appendicitis: Appendicitis pain is periumbilical shifting to the right iliac fossa, unrelated to food relief.
✘ Biliary colic: Biliary colic is often triggered, not relieved, by fatty meals.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Compared with duodenal ulcer, gastric ulcer is more likely to', '["Occur mainly in people aged 20–30", "Cause weight gain", "Become malignant, so it must be biopsied", "Occur with very high acid secretion"]'::jsonb, 2, '✔ Become malignant, so it must be biopsied: Gastric ulcers can be or become cancerous; duodenal ulcers are very rarely malignant.

Why the other options are wrong:
✘ Occur with very high acid secretion: Duodenal ulcer is linked with hypersecretion; gastric ulcer acid is normal or low.
✘ Cause weight gain: Patients with gastric ulcer often lose weight because eating causes pain.
✘ Occur mainly in people aged 20–30: Gastric ulcer is commoner over 50.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Duodenal ulcer is commoner in people of blood group', '["O", "AB", "B", "A"]'::jsonb, 0, '✔ O: Blood group O is associated with duodenal ulcer; group A with gastric ulcer (and gastric cancer).

Why the other options are wrong:
✘ A: Group A is associated with gastric ulcer and gastric cancer.
✘ B: Group B has no strong association.
✘ AB: Group AB has no recognised association.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cause of peptic ulcer disease worldwide is', '["Excess vitamin C", "Helicobacter pylori infection", "Stress alone", "Spicy food"]'::jsonb, 1, '✔ Helicobacter pylori infection: H. pylori damages the mucosal defences; eradicating it greatly reduces ulcer recurrence. NSAIDs are the second main cause.

Why the other options are wrong:
✘ Spicy food: Spicy food may cause discomfort but does not cause ulcers.
✘ Excess vitamin C: Vitamin C is not a cause of peptic ulcer.
✘ Stress alone: Stress may worsen symptoms but is not the main cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The investigation of choice to diagnose peptic ulcer is', '["Upper GI endoscopy with biopsy and H. pylori test", "Chest X-ray", "Electroencephalogram", "Urinalysis"]'::jsonb, 0, '✔ Upper GI endoscopy with biopsy and H. pylori test: Endoscopy shows the ulcer directly, allows biopsy to exclude cancer and tests for H. pylori.

Why the other options are wrong:
✘ Chest X-ray: A chest X-ray may show free air if perforated but does not diagnose the ulcer.
✘ Urinalysis: Urine tests do not diagnose peptic ulcer.
✘ Electroencephalogram: The EEG records brain activity.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cimetidine reduces gastric acid by', '["Coating the ulcer base", "Blocking histamine H2 receptors on the parietal cells", "Blocking the proton pump directly", "Neutralising acid in the stomach lumen"]'::jsonb, 1, '✔ Blocking histamine H2 receptors on the parietal cells: H2 blockade reduces acid secretion and helps ulcers heal.

Why the other options are wrong:
✘ Neutralising acid in the stomach lumen: That is what antacids do.
✘ Blocking the proton pump directly: That is the action of omeprazole and other PPIs.
✘ Coating the ulcer base: That is the action of sucralfate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An important nursing point with cimetidine is that it', '["Is safe with any drug combination", "Interacts with drugs such as warfarin, phenytoin and theophylline, and may cause confusion in the elderly", "Must always be given as a rapid IV bolus", "Turns the urine bright red"]'::jsonb, 1, '✔ Interacts with drugs such as warfarin, phenytoin and theophylline, and may cause confusion in the elderly: Cimetidine inhibits liver enzymes, raising levels of these drugs; elderly patients are prone to CNS side effects.

Why the other options are wrong:
✘ Must always be given as a rapid IV bolus: IV cimetidine should be given slowly to avoid arrhythmias and hypotension.
✘ Is safe with any drug combination: It has many significant interactions.
✘ Turns the urine bright red: That is a feature of rifampicin, not cimetidine.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Bile from the liver and gallbladder enters the duodenum at the', '["Ampulla of Vater, guarded by the sphincter of Oddi", "Ileocaecal valve", "Cardiac sphincter", "Pyloric sphincter"]'::jsonb, 0, '✔ Ampulla of Vater, guarded by the sphincter of Oddi: The common bile duct joins the pancreatic duct at the ampulla; the sphincter of Oddi controls flow into the duodenum.

Why the other options are wrong:
✘ Pyloric sphincter: The pylorus controls emptying of the stomach.
✘ Ileocaecal valve: This is between the ileum and caecum.
✘ Cardiac sphincter: This is between the oesophagus and stomach.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The hormone that causes the gallbladder to contract after a fatty meal is', '["Secretin", "Cholecystokinin", "Insulin", "Gastrin"]'::jsonb, 1, '✔ Cholecystokinin: Fat in the duodenum releases cholecystokinin, which contracts the gallbladder and relaxes the sphincter of Oddi.

Why the other options are wrong:
✘ Gastrin: Gastrin stimulates gastric acid.
✘ Insulin: Insulin lowers blood glucose.
✘ Secretin: Secretin mainly stimulates bicarbonate-rich pancreatic juice.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A 42-year-old obese mother of five has colicky right upper quadrant pain after fatty meals. The most likely diagnosis is', '["Cholelithiasis (gallstones)", "Duodenal ulcer", "Renal colic", "Acute appendicitis"]'::jsonb, 0, '✔ Cholelithiasis (gallstones): She fits the classic ''female, fat, forty, fertile'' risk profile, and fatty meals provoke biliary colic.

Why the other options are wrong:
✘ Acute appendicitis: Appendicitis pain is periumbilical then right iliac fossa.
✘ Duodenal ulcer: DU pain is epigastric and relieved by food.
✘ Renal colic: Renal colic is loin-to-groin pain, unrelated to fatty meals.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Clay-coloured stools, dark urine and itching in a patient with gallstones suggest', '["Acute gastritis", "Haemolytic jaundice", "A stone obstructing the common bile duct", "Normal digestion"]'::jsonb, 2, '✔ A stone obstructing the common bile duct: Bile cannot reach the gut (pale stools); conjugated bilirubin spills into urine (dark urine) and bile salts in the skin cause itching.

Why the other options are wrong:
✘ Haemolytic jaundice: In haemolysis the stools are not pale and the urine is not dark with bilirubin.
✘ Acute gastritis: Gastritis does not cause obstructive jaundice.
✘ Normal digestion: These are abnormal findings.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The best first investigation for suspected gallstones is', '["Abdominal ultrasound", "Lumbar puncture", "Electrocardiogram", "Barium enema"]'::jsonb, 0, '✔ Abdominal ultrasound: Ultrasound is quick, safe, cheap and very sensitive for gallbladder stones.

Why the other options are wrong:
✘ Barium enema: This examines the large bowel.
✘ Lumbar puncture: This samples cerebrospinal fluid.
✘ Electrocardiogram: The ECG records heart activity.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After cholecystectomy with exploration of the common bile duct, a T-tube is in place. The nurse should', '["Pull it out after 24 hours", "Keep the drainage bag below the wound, record bile drainage and not clamp it unless ordered", "Raise the bag above the patient''s chest", "Irrigate it hourly with tap water"]'::jsonb, 1, '✔ Keep the drainage bag below the wound, record bile drainage and not clamp it unless ordered: This allows free bile drainage while the duct heals and lets the team monitor output.

Why the other options are wrong:
✘ Raise the bag above the patient''s chest: This would cause backflow of bile.
✘ Irrigate it hourly with tap water: Irrigation is not routine and tap water is not sterile.
✘ Pull it out after 24 hours: T-tubes usually stay about 7–10 days until a cholangiogram is clear.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Absolute constipation, colicky abdominal pain, vomiting and distension suggest', '["Hepatitis", "Peptic ulcer", "Intestinal obstruction", "Gastroenteritis"]'::jsonb, 2, '✔ Intestinal obstruction: These are the four cardinal features of bowel obstruction.

Why the other options are wrong:
✘ Peptic ulcer: Ulcers do not cause absolute constipation.
✘ Gastroenteritis: Gastroenteritis causes diarrhoea, not absolute constipation.
✘ Hepatitis: Hepatitis causes jaundice and malaise, not obstruction.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cause of small-bowel obstruction in adults who have had abdominal surgery is', '["Intussusception", "Volvulus of the caecum", "Gallstone ileus", "Adhesions"]'::jsonb, 3, '✔ Adhesions: Fibrous bands that form after surgery can kink or trap loops of bowel.

Why the other options are wrong:
✘ Intussusception: Intussusception is typical of infants.
✘ Gallstone ileus: This is a rare cause.
✘ Volvulus of the caecum: This is uncommon compared with adhesions.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Repeated vomiting in intestinal obstruction most typically leads to', '["Metabolic acidosis from bicarbonate gain", "Weight gain from fluid retention", "Loss of hydrogen, potassium and chloride ions, with dehydration and hypovolaemia", "Gain of potassium"]'::jsonb, 2, '✔ Loss of hydrogen, potassium and chloride ions, with dehydration and hypovolaemia: Vomiting loses fluid and electrolytes; hypokalaemia, alkalosis and hypovolaemic shock can follow.

Why the other options are wrong:
✘ Gain of potassium: Potassium is lost, not gained.
✘ Weight gain from fluid retention: Fluid is lost into the bowel and by vomiting.
✘ Metabolic acidosis from bicarbonate gain: Loss of gastric acid tends to cause alkalosis.'),
('GNS 122–320 · Medical-Surgical Nursing', '''Drip and suck'' in intestinal obstruction means', '["Oral fluids plus suppositories", "Blood transfusion and enemas", "IV fluids plus nasogastric tube drainage and aspiration", "Sucking on ice cubes freely"]'::jsonb, 2, '✔ IV fluids plus nasogastric tube drainage and aspiration: IV fluids correct dehydration while the NG tube decompresses the bowel and stops vomiting.

Why the other options are wrong:
✘ Oral fluids plus suppositories: Oral intake is stopped and suppositories are inappropriate.
✘ Blood transfusion and enemas: Enemas are not part of this regimen.
✘ Sucking on ice cubes freely: The patient is kept nil by mouth.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Paralytic ileus differs from mechanical obstruction because in paralytic ileus', '["Bowel sounds are loud and tinkling", "There is always a tumour", "Bowel sounds are absent and there is no physical blockage", "Surgery is always the first treatment"]'::jsonb, 2, '✔ Bowel sounds are absent and there is no physical blockage: Ileus is failure of peristalsis (e.g. after surgery or with hypokalaemia); mechanical obstruction has a physical block with tinkling bowel sounds early.

Why the other options are wrong:
✘ There is always a tumour: A tumour is a mechanical cause.
✘ Bowel sounds are loud and tinkling: That suggests early mechanical obstruction.
✘ Surgery is always the first treatment: Ileus is usually treated conservatively.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A colostomy is best defined as', '["Removal of the whole colon", "An opening of the ileum onto the skin", "A surgical opening of the colon onto the abdominal wall to divert faeces", "Repair of an anal fissure"]'::jsonb, 2, '✔ A surgical opening of the colon onto the abdominal wall to divert faeces: The stoma lets faeces leave the body through the abdominal wall instead of the anus.

Why the other options are wrong:
✘ Removal of the whole colon: That is a colectomy.
✘ An opening of the ileum onto the skin: That is an ileostomy.
✘ Repair of an anal fissure: That is unrelated to a stoma.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A healthy stoma should look', '["Deep purple and shrinking", "Dry and black", "Moist and pink to red", "Pale white and cold"]'::jsonb, 2, '✔ Moist and pink to red: A healthy stoma has good blood supply and is moist like the inside of the mouth.

Why the other options are wrong:
✘ Dry and black: Black or dark colour means ischaemia or necrosis, an emergency.
✘ Pale white and cold: Pallor suggests poor blood supply.
✘ Deep purple and shrinking: This suggests ischaemia and needs urgent review.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is an indication for colostomy?', '["Acute tonsillitis", "Uncomplicated haemorrhoids", "Cancer of the rectum", "Peptic ulcer"]'::jsonb, 2, '✔ Cancer of the rectum: Rectal cancer surgery may require a temporary or permanent colostomy.

Why the other options are wrong:
✘ Uncomplicated haemorrhoids: Haemorrhoids are treated without a stoma.
✘ Acute tonsillitis: This is unrelated.
✘ Peptic ulcer: Peptic ulcer does not require a colostomy.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A loop (double-barrel) colostomy typically has', '["Two openings, often as a temporary diversion", "An opening on the back", "No opening at all", "One opening and the rectum removed in every case"]'::jsonb, 0, '✔ Two openings, often as a temporary diversion: One opening passes faeces and the other mucus; it is often reversed later.

Why the other options are wrong:
✘ No opening at all: Every stoma has at least one opening.
✘ One opening and the rectum removed in every case: That describes an end colostomy after abdominoperineal resection.
✘ An opening on the back: Stomas are sited on the abdominal wall.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Patients with a colostomy should usually empty or change the bag when it is', '["Completely full and heavy", "About one-third to one-half full", "Only once a week", "Never, because it is self-emptying"]'::jsonb, 1, '✔ About one-third to one-half full: This prevents leakage and the weight pulling the appliance off the skin.

Why the other options are wrong:
✘ Completely full and heavy: A full bag is likely to leak or detach.
✘ Only once a week: The bag needs emptying as it fills.
✘ Never, because it is self-emptying: Stoma bags are not self-emptying.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which factor predisposes to haemorrhoids?', '["Adequate fluid intake", "A high-fibre diet", "Regular exercise", "Chronic constipation with straining"]'::jsonb, 3, '✔ Chronic constipation with straining: Straining raises pressure in the anal veins, which then swell and prolapse.

Why the other options are wrong:
✘ A high-fibre diet: A high-fibre diet prevents constipation and haemorrhoids.
✘ Regular exercise: Exercise helps bowel function.
✘ Adequate fluid intake: Fluids soften the stool.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The water temperature for a sitz bath is usually about', '["20 °C", "5–10 °C", "60–70 °C", "37–40 °C"]'::jsonb, 3, '✔ 37–40 °C: Warm water relaxes the sphincter, relieves pain and improves circulation without burning.

Why the other options are wrong:
✘ 5–10 °C: Cold water would not give the intended soothing effect.
✘ 60–70 °C: This would cause burns.
✘ 20 °C: This is too cold for comfort and circulation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A sitz bath is commonly given for about', '["24 hours", "2 minutes", "2 hours", "10–15 minutes"]'::jsonb, 3, '✔ 10–15 minutes: This is long enough to soothe and cleanse without causing fainting from vasodilation.

Why the other options are wrong:
✘ 2 minutes: This is too short to be effective.
✘ 2 hours: This is too long and risks chilling or fainting.
✘ 24 hours: A sitz bath is a brief procedure.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most important early complication to watch for after haemorrhoidectomy is', '["Haemorrhage", "Hypertension", "Diarrhoea from antibiotics in every case", "Hair loss"]'::jsonb, 0, '✔ Haemorrhage: The anal area is very vascular; bleeding may be revealed or hidden in the rectum.

Why the other options are wrong:
✘ Hypertension: This is not a typical complication.
✘ Diarrhoea from antibiotics in every case: Not every patient receives antibiotics.
✘ Hair loss: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is a major cause of liver cirrhosis?', '["Excess vitamin C", "Low salt diet", "Chronic alcohol misuse", "Regular exercise"]'::jsonb, 2, '✔ Chronic alcohol misuse: Alcohol, along with chronic hepatitis B and C, is a leading cause of cirrhosis.

Why the other options are wrong:
✘ Excess vitamin C: Vitamin C does not cause cirrhosis.
✘ Regular exercise: Exercise is protective.
✘ Low salt diet: A low-salt diet is part of management, not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which liver enzymes are commonly measured in liver function tests?', '["Creatinine and urea", "Troponin and CK-MB", "ALT (SGPT) and AST (SGOT)", "Amylase and lipase"]'::jsonb, 2, '✔ ALT (SGPT) and AST (SGOT): These transaminases rise when liver cells are damaged.

Why the other options are wrong:
✘ Amylase and lipase: These are pancreatic enzymes.
✘ Troponin and CK-MB: These are cardiac markers.
✘ Creatinine and urea: These assess kidney function.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Fat-soluble vitamins stored in the liver include', '["Folic acid only", "None, the liver stores no vitamins", "A, D, E and K", "B1 and C only"]'::jsonb, 2, '✔ A, D, E and K: The liver stores these fat-soluble vitamins, as well as B12 and iron.

Why the other options are wrong:
✘ B1 and C only: Vitamin C is water-soluble and not stored significantly.
✘ Folic acid only: Folate is water-soluble.
✘ None, the liver stores no vitamins: The liver is a major store of vitamins.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with cirrhosis and ascites should usually have', '["High-salt diet to raise blood pressure", "Routine sedatives at night", "A low-salt diet, daily weight and measurement of abdominal girth", "Alcohol in small amounts daily"]'::jsonb, 2, '✔ A low-salt diet, daily weight and measurement of abdominal girth: Sodium restriction reduces fluid retention; weight and girth monitor the ascites.

Why the other options are wrong:
✘ High-salt diet to raise blood pressure: Salt worsens ascites and oedema.
✘ Alcohol in small amounts daily: All alcohol must be avoided.
✘ Routine sedatives at night: Sedatives can precipitate hepatic encephalopathy.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A flapping tremor (asterixis) and confusion in cirrhosis suggest', '["Normal ageing", "Hypoglycaemia only", "Stroke", "Hepatic encephalopathy"]'::jsonb, 3, '✔ Hepatic encephalopathy: Toxins such as ammonia, not cleared by the failing liver, affect the brain.

Why the other options are wrong:
✘ Hypoglycaemia only: Hypoglycaemia can cause confusion but not the classic flap.
✘ Stroke: A stroke causes focal deficits.
✘ Normal ageing: These are signs of liver failure.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The two commonest causes of acute pancreatitis are', '["Asthma and eczema", "Appendicitis and hernia", "Malaria and typhoid", "Gallstones and alcohol"]'::jsonb, 3, '✔ Gallstones and alcohol: Together they account for most cases.

Why the other options are wrong:
✘ Malaria and typhoid: These are not common causes of pancreatitis.
✘ Asthma and eczema: These are unrelated.
✘ Appendicitis and hernia: These do not cause pancreatitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The key blood test that supports a diagnosis of acute pancreatitis is', '["Low haemoglobin only", "Raised troponin", "Positive widal test", "Raised serum amylase or lipase"]'::jsonb, 3, '✔ Raised serum amylase or lipase: Pancreatic enzymes leak into the blood when the gland is inflamed.

Why the other options are wrong:
✘ Low haemoglobin only: Anaemia is not diagnostic.
✘ Raised troponin: This indicates myocardial injury.
✘ Positive widal test: That is an old test for typhoid.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The pathophysiology of acute pancreatitis is best described as', '["Premature activation of enzymes inside the pancreas causing autodigestion", "Insulin overproduction", "Bacterial invasion from the mouth", "Blockage of the trachea"]'::jsonb, 0, '✔ Premature activation of enzymes inside the pancreas causing autodigestion: Trypsin and lipase digest the pancreas itself, causing oedema, necrosis and haemorrhage.

Why the other options are wrong:
✘ Bacterial invasion from the mouth: Infection is not the starting event.
✘ Insulin overproduction: This is not the mechanism.
✘ Blockage of the trachea: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In acute pancreatitis the patient is kept nil by mouth mainly to', '["Rest the pancreas by reducing its secretion", "Prepare for a barium meal", "Raise the blood glucose", "Prevent constipation"]'::jsonb, 0, '✔ Rest the pancreas by reducing its secretion: Food stimulates pancreatic juice; stopping it reduces stimulation and pain.

Why the other options are wrong:
✘ Prepare for a barium meal: This is not the reason.
✘ Prevent constipation: Nil by mouth does not prevent constipation.
✘ Raise the blood glucose: Fasting does not raise blood glucose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pancreatic lipase digests', '["Fats into fatty acids and glycerol", "Lactose into glucose and galactose", "Starch into maltose", "Proteins into amino acids"]'::jsonb, 0, '✔ Fats into fatty acids and glycerol: Lipase breaks down triglycerides.

Why the other options are wrong:
✘ Proteins into amino acids: That is the role of trypsin and chymotrypsin.
✘ Starch into maltose: That is amylase.
✘ Lactose into glucose and galactose: That is lactase from the intestinal brush border.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The pain of acute pancreatitis typically', '["Is located behind the knee", "Is mild and relieved by food", "Is severe epigastric pain radiating to the back, eased by sitting forward", "Starts in the right iliac fossa"]'::jsonb, 2, '✔ Is severe epigastric pain radiating to the back, eased by sitting forward: The pancreas is retroperitoneal, so pain radiates to the back.

Why the other options are wrong:
✘ Is mild and relieved by food: The pain is severe and food worsens it.
✘ Starts in the right iliac fossa: That is appendicitis.
✘ Is located behind the knee: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The stomach is divided into the', '["Cortex, medulla and pelvis", "Duodenum, jejunum and ileum", "Fundus, body and pyloric antrum", "Caecum, colon and rectum"]'::jsonb, 2, '✔ Fundus, body and pyloric antrum: These are the three main parts, ending at the pyloric sphincter.

Why the other options are wrong:
✘ Caecum, colon and rectum: These are parts of the large intestine.
✘ Duodenum, jejunum and ileum: These are parts of the small intestine.
✘ Cortex, medulla and pelvis: These are parts of the kidney.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Gastric juice contains hydrochloric acid secreted by the', '["Goblet cells", "Beta cells", "Chief cells", "Parietal cells"]'::jsonb, 3, '✔ Parietal cells: Parietal (oxyntic) cells secrete HCl and intrinsic factor.

Why the other options are wrong:
✘ Chief cells: Chief cells secrete pepsinogen.
✘ Goblet cells: Goblet cells secrete mucus.
✘ Beta cells: Beta cells of the pancreas secrete insulin.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The large intestine is about how long in an adult?', '["About 20 cm", "About 6 metres", "About 1.5 metres", "About 15 metres"]'::jsonb, 2, '✔ About 1.5 metres: It runs from the caecum to the anal canal and is wider but shorter than the small intestine.

Why the other options are wrong:
✘ About 6 metres: That is approximately the length of the small intestine.
✘ About 20 cm: This is far too short.
✘ About 15 metres: This is far too long.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The order of the large intestine from the caecum is', '["Ascending colon, transverse colon, descending colon, sigmoid colon, rectum, anal canal", "Rectum, sigmoid, transverse, ascending", "Sigmoid, caecum, rectum, transverse", "Transverse, ascending, descending, rectum"]'::jsonb, 0, '✔ Ascending colon, transverse colon, descending colon, sigmoid colon, rectum, anal canal: This is the correct anatomical sequence.

Why the other options are wrong:
✘ Rectum, sigmoid, transverse, ascending: This reverses and scrambles the order.
✘ Transverse, ascending, descending, rectum: The ascending colon comes first after the caecum.
✘ Sigmoid, caecum, rectum, transverse: This is not the anatomical order.'),
('GNS 314 · Mental Health Nursing', 'A patient hears voices when nobody is speaking. This is', '["An illusion", "A delusion", "An auditory hallucination", "Echolalia"]'::jsonb, 2, '✔ An auditory hallucination: A hallucination is a false perception with no external stimulus; auditory ones are the commonest in schizophrenia.

Why the other options are wrong:
✘ An illusion: An illusion is a misinterpretation of a real stimulus.
✘ A delusion: A delusion is a false belief, not a false perception.
✘ Echolalia: Echolalia is repeating another person''s words.'),
('GNS 314 · Mental Health Nursing', 'A patient in a dim ward says a coat on a hook is a man watching him. This is', '["Confabulation", "An illusion", "A delusion of grandeur", "A hallucination"]'::jsonb, 1, '✔ An illusion: A real stimulus (the coat) is misinterpreted; this is common in delirium and poor lighting.

Why the other options are wrong:
✘ A hallucination: In a hallucination there is no real stimulus at all.
✘ A delusion of grandeur: That is a false belief of great importance.
✘ Confabulation: Confabulation is filling memory gaps with invented stories.'),
('GNS 314 · Mental Health Nursing', 'A fixed false belief, out of keeping with the person''s culture and not corrected by reasoning, is a', '["Delusion", "Obsession", "Hallucination", "Phobia"]'::jsonb, 0, '✔ Delusion: Delusions are disorders of thought content, e.g. persecutory or grandiose.

Why the other options are wrong:
✘ Hallucination: A hallucination is a perceptual disturbance.
✘ Phobia: A phobia is an irrational fear, and the person usually knows it is irrational.
✘ Obsession: An obsession is an intrusive thought the person recognises as their own and resists.'),
('GNS 314 · Mental Health Nursing', 'Disorientation in time, place and person most strongly suggests', '["Personality disorder", "Normal grief", "Simple phobia", "An organic mental disorder such as delirium or dementia"]'::jsonb, 3, '✔ An organic mental disorder such as delirium or dementia: Orientation is usually preserved in functional psychoses like schizophrenia; its loss points to brain dysfunction.

Why the other options are wrong:
✘ Simple phobia: Phobias do not cause disorientation.
✘ Personality disorder: Orientation is intact in personality disorders.
✘ Normal grief: Grieving people remain oriented.'),
('GNS 314 · Mental Health Nursing', 'Holding strong love and hate for the same person at the same time is called', '["Euphoria", "Apathy", "Ambivalence", "Projection"]'::jsonb, 2, '✔ Ambivalence: Ambivalence is holding opposite feelings together; Bleuler listed it among the core features of schizophrenia.

Why the other options are wrong:
✘ Apathy: Apathy is lack of feeling or interest.
✘ Euphoria: Euphoria is an exaggerated feeling of well-being.
✘ Projection: Projection attributes one''s own feelings to others.'),
('GNS 314 · Mental Health Nursing', 'A patient imitates every movement the nurse makes. This is', '["Waxy flexibility", "Echolalia", "Mannerism", "Echopraxia"]'::jsonb, 3, '✔ Echopraxia: Echopraxia is automatic imitation of another''s movements, seen in catatonia.

Why the other options are wrong:
✘ Echolalia: Echolalia is repeating words.
✘ Waxy flexibility: This is maintaining positions the examiner places the limbs in.
✘ Mannerism: A mannerism is an odd repeated movement that is not imitative.'),
('GNS 314 · Mental Health Nursing', 'Which feature best distinguishes neurosis from psychosis?', '["Insight is preserved in neurosis but usually lost in psychosis", "Personality is disorganised in neurosis", "Neurosis always needs ECT", "Hallucinations are typical of neurosis"]'::jsonb, 0, '✔ Insight is preserved in neurosis but usually lost in psychosis: The neurotic patient knows something is wrong and stays in touch with reality.

Why the other options are wrong:
✘ Neurosis always needs ECT: ECT is not a treatment for neurosis.
✘ Hallucinations are typical of neurosis: Hallucinations suggest psychosis.
✘ Personality is disorganised in neurosis: Personality stays intact in neurosis.'),
('GNS 314 · Mental Health Nursing', 'Which is an example of a neurotic disorder?', '["Mania", "Obsessive-compulsive disorder", "Schizophrenia", "Delirium tremens"]'::jsonb, 1, '✔ Obsessive-compulsive disorder: OCD is an anxiety-related (neurotic) disorder with intact insight.

Why the other options are wrong:
✘ Schizophrenia: Schizophrenia is a psychosis.
✘ Mania: Mania is a psychotic mood disorder when severe.
✘ Delirium tremens: This is an organic psychosis from alcohol withdrawal.'),
('GNS 314 · Mental Health Nursing', 'Depression that follows an identifiable loss, such as the death of a child, is called', '["Mania", "Reactive (exogenous) depression", "Dementia", "Endogenous depression"]'::jsonb, 1, '✔ Reactive (exogenous) depression: It is a response to an external stressful event.

Why the other options are wrong:
✘ Endogenous depression: Endogenous depression arises without a clear external trigger.
✘ Mania: Mania is elevated mood.
✘ Dementia: Dementia is a decline in cognition.'),
('GNS 314 · Mental Health Nursing', 'Early morning waking, diurnal variation of mood and marked psychomotor slowing are ''biological'' features suggesting', '["Severe (endogenous or melancholic) depression", "Normal sadness", "Simple phobia", "Hypomania"]'::jsonb, 0, '✔ Severe (endogenous or melancholic) depression: These somatic symptoms point to a more severe biological depression that often responds to antidepressants or ECT.

Why the other options are wrong:
✘ Normal sadness: These are signs of illness.
✘ Hypomania: Hypomania has increased energy and reduced need for sleep.
✘ Simple phobia: Phobias do not cause these features.'),
('GNS 314 · Mental Health Nursing', 'The main danger when a severely depressed patient starts to improve on antidepressants is', '["Mania in every patient", "Immediate cure", "Increased suicide risk as energy returns before mood lifts", "Sudden blindness"]'::jsonb, 2, '✔ Increased suicide risk as energy returns before mood lifts: Energy improves first, so the patient may now have the drive to act on suicidal thoughts.

Why the other options are wrong:
✘ Mania in every patient: A switch to mania can happen in bipolar patients but is not universal.
✘ Sudden blindness: This is not a usual effect.
✘ Immediate cure: Antidepressants take 2–4 weeks to lift mood.'),
('GNS 314 · Mental Health Nursing', 'Imipramine belongs to the group of', '["Benzodiazepines", "Phenothiazines", "Mood stabilisers", "Tricyclic antidepressants"]'::jsonb, 3, '✔ Tricyclic antidepressants: Imipramine blocks reuptake of noradrenaline and serotonin.

Why the other options are wrong:
✘ Benzodiazepines: These are anxiolytics such as diazepam.
✘ Phenothiazines: These are antipsychotics such as chlorpromazine.
✘ Mood stabilisers: These include lithium and valproate.'),
('GNS 314 · Mental Health Nursing', 'Common side effects of tricyclic antidepressants include', '["Dry mouth, constipation, urinary retention and blurred vision", "Excessive salivation and diarrhoea", "No side effects at all", "Hypertension and weight loss only"]'::jsonb, 0, '✔ Dry mouth, constipation, urinary retention and blurred vision: These are anticholinergic effects; postural hypotension and drowsiness also occur.

Why the other options are wrong:
✘ Excessive salivation and diarrhoea: These are cholinergic effects, the opposite.
✘ Hypertension and weight loss only: TCAs usually cause postural hypotension and weight gain.
✘ No side effects at all: TCAs have many side effects and are dangerous in overdose.'),
('GNS 314 · Mental Health Nursing', 'Tricyclic antidepressants are dangerous in overdose mainly because of', '["Cardiac arrhythmias and seizures", "Increased appetite", "Hair loss", "Liver regeneration"]'::jsonb, 0, '✔ Cardiac arrhythmias and seizures: TCA overdose causes conduction problems, arrhythmias, seizures and coma.

Why the other options are wrong:
✘ Hair loss: This is not the danger.
✘ Liver regeneration: This is not an effect of TCAs.
✘ Increased appetite: This is not dangerous.'),
('GNS 314 · Mental Health Nursing', 'Schizophrenia with early onset, silly behaviour, inappropriate affect and disorganised speech is the', '["Paranoid type", "Hebephrenic (disorganised) type", "Simple type", "Catatonic type"]'::jsonb, 1, '✔ Hebephrenic (disorganised) type: It typically begins in adolescence (about 15–25 years) with marked deterioration.

Why the other options are wrong:
✘ Paranoid type: Paranoid schizophrenia has prominent persecutory delusions and auditory hallucinations, with later onset.
✘ Catatonic type: Catatonic schizophrenia shows stupor, posturing and waxy flexibility.
✘ Simple type: Simple schizophrenia has gradual withdrawal without florid symptoms.'),
('GNS 314 · Mental Health Nursing', 'A patient with schizophrenia stands motionless for hours and keeps his arm in whatever position it is placed. This is', '["Catatonic schizophrenia with waxy flexibility", "Hysterical paralysis", "Paranoid schizophrenia", "Mania"]'::jsonb, 0, '✔ Catatonic schizophrenia with waxy flexibility: Catatonia includes stupor, posturing, negativism, echopraxia and waxy flexibility.

Why the other options are wrong:
✘ Paranoid schizophrenia: Paranoid type is dominated by delusions, not motor signs.
✘ Mania: Mania shows overactivity.
✘ Hysterical paralysis: Conversion disorder is not characterised by waxy flexibility.'),
('GNS 314 · Mental Health Nursing', 'The best nursing response to a patient''s persecutory delusion is to', '["Neither argue with nor agree with the belief, acknowledge the feeling and gently present reality", "Argue logically until the patient gives up the belief", "Ignore the patient completely", "Agree so that the patient feels understood"]'::jsonb, 0, '✔ Neither argue with nor agree with the belief, acknowledge the feeling and gently present reality: Arguing increases distress and mistrust; agreeing reinforces the delusion.

Why the other options are wrong:
✘ Argue logically until the patient gives up the belief: Delusions are not changed by argument.
✘ Agree so that the patient feels understood: This reinforces the false belief.
✘ Ignore the patient completely: This breaks the therapeutic relationship.'),
('GNS 314 · Mental Health Nursing', 'A drug used to treat extrapyramidal side effects of antipsychotics is', '["Haloperidol", "Benzhexol (trihexyphenidyl) or benztropine", "Diazepam alone as first choice", "Chlorpromazine"]'::jsonb, 1, '✔ Benzhexol (trihexyphenidyl) or benztropine: These anticholinergic drugs relieve drug-induced parkinsonism and dystonia.

Why the other options are wrong:
✘ Chlorpromazine: Chlorpromazine is an antipsychotic that can cause these effects.
✘ Haloperidol: Haloperidol commonly causes extrapyramidal effects.
✘ Diazepam alone as first choice: Benzodiazepines are not the standard treatment for drug-induced parkinsonism.'),
('GNS 314 · Mental Health Nursing', 'Modecate (fluphenazine decanoate) is useful in schizophrenia because it', '["Is a tricyclic antidepressant", "Cures schizophrenia in one dose", "Is a long-acting depot injection that helps patients with poor compliance", "Has no extrapyramidal effects"]'::jsonb, 2, '✔ Is a long-acting depot injection that helps patients with poor compliance: A depot given every 2–4 weeks maintains treatment and reduces relapse.

Why the other options are wrong:
✘ Is a tricyclic antidepressant: It is an antipsychotic.
✘ Cures schizophrenia in one dose: Schizophrenia needs long-term treatment.
✘ Has no extrapyramidal effects: Depot antipsychotics often cause extrapyramidal effects.'),
('GNS 314 · Mental Health Nursing', 'Which feature distinguishes delirium from dementia?', '["Consciousness is clear in delirium", "Delirium has sudden onset with clouded consciousness that fluctuates", "Delirium is always irreversible", "Dementia has acute onset over hours"]'::jsonb, 1, '✔ Delirium has sudden onset with clouded consciousness that fluctuates: Dementia develops gradually with clear consciousness until late.

Why the other options are wrong:
✘ Delirium is always irreversible: Delirium usually resolves once the cause is treated.
✘ Dementia has acute onset over hours: Dementia is gradual.
✘ Consciousness is clear in delirium: Clouding of consciousness is the hallmark of delirium.'),
('GNS 314 · Mental Health Nursing', 'The commonest cause of dementia is', '["Vitamin C deficiency", "Malaria", "Alzheimer disease", "Schizophrenia"]'::jsonb, 2, '✔ Alzheimer disease: Alzheimer disease accounts for the majority of dementia cases.

Why the other options are wrong:
✘ Vitamin C deficiency: This causes scurvy, not dementia.
✘ Schizophrenia: Schizophrenia is not a dementia.
✘ Malaria: Cerebral malaria causes acute illness, not the commonest dementia.'),
('GNS 314 · Mental Health Nursing', 'A reversible cause of dementia that should always be checked for is', '["Huntington chorea", "Alzheimer disease", "Hypothyroidism or vitamin B12 deficiency", "Multi-infarct dementia"]'::jsonb, 2, '✔ Hypothyroidism or vitamin B12 deficiency: Treating these can improve or reverse cognitive decline.

Why the other options are wrong:
✘ Alzheimer disease: This is progressive and irreversible.
✘ Huntington chorea: This is a progressive inherited disease.
✘ Multi-infarct dementia: Vascular damage is not reversible.'),
('GNS 314 · Mental Health Nursing', 'Kleptomania is best described as', '["Fear of open spaces", "Stealing to buy food when hungry", "A recurrent failure to resist impulses to steal objects not needed for personal use or their money value", "Fear of strangers"]'::jsonb, 2, '✔ A recurrent failure to resist impulses to steal objects not needed for personal use or their money value: It is an impulse-control disorder; tension rises before the act and relief follows.

Why the other options are wrong:
✘ Stealing to buy food when hungry: This is need-driven theft, not kleptomania.
✘ Fear of open spaces: That is agoraphobia.
✘ Fear of strangers: This is not kleptomania.'),
('GNS 314 · Mental Health Nursing', 'In obsessive-compulsive disorder, a compulsion is', '["A sudden memory loss", "A false belief held with certainty", "A false perception", "A repetitive act performed to reduce the anxiety caused by an obsession"]'::jsonb, 3, '✔ A repetitive act performed to reduce the anxiety caused by an obsession: Examples are repeated hand-washing or checking locks; the person usually recognises it as excessive.

Why the other options are wrong:
✘ A false belief held with certainty: That is a delusion.
✘ A false perception: That is a hallucination.
✘ A sudden memory loss: That suggests dissociative amnesia.'),
('GNS 314 · Mental Health Nursing', 'The psychological treatment of choice for OCD is', '["ECT", "Exposure and response prevention (a form of CBT)", "Psychoanalysis only", "Flooding with alcohol"]'::jsonb, 1, '✔ Exposure and response prevention (a form of CBT): The patient faces the trigger while resisting the ritual, so the anxiety fades without the compulsion.

Why the other options are wrong:
✘ Psychoanalysis only: This is less effective for OCD.
✘ Flooding with alcohol: Alcohol is harmful and not a treatment.
✘ ECT: ECT is not indicated for OCD.'),
('GNS 314 · Mental Health Nursing', 'Enuresis is diagnosed when a child repeatedly wets the bed at least twice a week for three months, from the age of', '["15 years", "1 year", "5 years", "2 years"]'::jsonb, 2, '✔ 5 years: Below 5, bedwetting is common and considered within the normal range of development.

Why the other options are wrong:
✘ 1 year: Infants are not expected to be dry.
✘ 2 years: Most 2-year-olds are not dry at night.
✘ 15 years: The diagnosis begins much earlier.'),
('GNS 314 · Mental Health Nursing', 'The best approach to a child with nocturnal enuresis is', '["Ridicule in front of siblings", "Reassurance, no punishment, reward charts and an enuresis alarm", "Withholding all fluids all day", "Severe punishment after each wet night"]'::jsonb, 1, '✔ Reassurance, no punishment, reward charts and an enuresis alarm: Punishment worsens anxiety and wetting; positive reinforcement and alarms work best, with desmopressin if needed.

Why the other options are wrong:
✘ Severe punishment after each wet night: This damages self-esteem and worsens the problem.
✘ Withholding all fluids all day: Restricting fluids only in the evening may help; total restriction is harmful.
✘ Ridicule in front of siblings: This causes shame and anxiety.'),
('GNS 314 · Mental Health Nursing', 'A woman develops sudden blindness after seeing an accident, with no physical cause found. The most likely diagnosis is', '["Glaucoma", "Malingering", "Cataract", "Dissociative (conversion) disorder"]'::jsonb, 3, '✔ Dissociative (conversion) disorder: Emotional conflict is unconsciously converted into a physical symptom; the patient is not pretending.

Why the other options are wrong:
✘ Malingering: Malingering is conscious faking for gain.
✘ Cataract: Cataract develops gradually with lens opacity.
✘ Glaucoma: Glaucoma is a physical eye disease with raised pressure.'),
('GNS 314 · Mental Health Nursing', 'Which statement about a patient with conversion disorder is correct?', '["The patient should be shamed into recovery", "The patient is lying to gain money", "The symptoms are real to the patient and not deliberately produced", "The symptoms always have an organic cause"]'::jsonb, 2, '✔ The symptoms are real to the patient and not deliberately produced: The process is unconscious; the nurse should accept the patient, avoid focusing on the symptom and address the stress.

Why the other options are wrong:
✘ The patient is lying to gain money: That describes malingering.
✘ The symptoms always have an organic cause: By definition no organic cause explains them.
✘ The patient should be shamed into recovery: Shaming is harmful.'),
('GNS 314 · Mental Health Nursing', 'Anorexia nervosa is characterised by', '["Loss of appetite due to infection", "Binge eating followed by obesity", "Deliberate weight loss, intense fear of fatness, distorted body image and amenorrhoea", "Excess appetite and weight gain"]'::jsonb, 2, '✔ Deliberate weight loss, intense fear of fatness, distorted body image and amenorrhoea: These are the core features; it is most common in adolescent girls.

Why the other options are wrong:
✘ Binge eating followed by obesity: That describes binge eating disorder.
✘ Loss of appetite due to infection: This is a physical cause, not anorexia nervosa.
✘ Excess appetite and weight gain: This is the opposite.'),
('GNS 314 · Mental Health Nursing', 'Before an EEG, the patient should be told', '["The test is painless, gives no electric shock, and the hair should be washed and free of oil", "To fast for 24 hours", "To drink lots of coffee beforehand", "That needles are inserted deep into the brain"]'::jsonb, 0, '✔ The test is painless, gives no electric shock, and the hair should be washed and free of oil: Clean hair helps the electrodes make contact; reassurance reduces anxiety.

Why the other options are wrong:
✘ To fast for 24 hours: Prolonged fasting is not required and could cause hypoglycaemia.
✘ To drink lots of coffee beforehand: Caffeine can alter the tracing.
✘ That needles are inserted deep into the brain: Scalp electrodes are used.'),
('GNS 314 · Mental Health Nursing', 'The EEG is particularly useful in the diagnosis of', '["Peptic ulcer", "Fractured femur", "Epilepsy", "Diabetes mellitus"]'::jsonb, 2, '✔ Epilepsy: It shows abnormal electrical discharges typical of seizure disorders.

Why the other options are wrong:
✘ Fractured femur: X-ray diagnoses fractures.
✘ Peptic ulcer: Endoscopy diagnoses ulcers.
✘ Diabetes mellitus: Blood glucose tests diagnose diabetes.'),
('GNS 314 · Mental Health Nursing', 'To make a valid will, a person must, among other things,', '["Have a doctor sign every page", "Be free of any mental illness ever", "Be over 70 years of age", "Understand they are making a will and know the extent of their property and who has claims on them"]'::jsonb, 3, '✔ Understand they are making a will and know the extent of their property and who has claims on them: These are elements of testamentary capacity; a mental illness alone does not remove it.

Why the other options are wrong:
✘ Be free of any mental illness ever: A person with a mental illness can still have capacity.
✘ Be over 70 years of age: Age is not a criterion.
✘ Have a doctor sign every page: This is not a legal requirement.'),
('GNS 314 · Mental Health Nursing', 'A power of attorney is valid only if granted when the person', '["Has severe dementia", "Is under heavy sedation", "Is unconscious", "Is mentally capable of understanding what they are doing"]'::jsonb, 3, '✔ Is mentally capable of understanding what they are doing: A person without capacity, such as with advanced dementia, cannot validly grant it.

Why the other options are wrong:
✘ Has severe dementia: They lack capacity to grant it.
✘ Is unconscious: An unconscious person cannot consent.
✘ Is under heavy sedation: Sedation may remove capacity.'),
('GNS 314 · Mental Health Nursing', 'In psychiatric care, parole means', '["Seclusion in a locked room", "Release from prison", "Permanent discharge", "Permitted leave from the ward or hospital, such as ground, town or weekend leave"]'::jsonb, 3, '✔ Permitted leave from the ward or hospital, such as ground, town or weekend leave: Parole tests readiness for discharge and reduces institutionalisation.

Why the other options are wrong:
✘ Release from prison: In this context parole refers to patient leave.
✘ Permanent discharge: Parole is temporary leave.
✘ Seclusion in a locked room: Seclusion is the opposite.'),
('GNS 314 · Mental Health Nursing', 'A patient detained under mental health law retains the right to', '["No rights at all while detained", "Information about treatment, humane care, contact with relatives and lawyers, and appeal against detention", "Leave whenever they wish", "Refuse all food without nursing input"]'::jsonb, 1, '✔ Information about treatment, humane care, contact with relatives and lawyers, and appeal against detention: Detention does not remove basic human and legal rights.

Why the other options are wrong:
✘ No rights at all while detained: Detained patients keep many rights.
✘ Leave whenever they wish: Detained patients cannot leave without authority.
✘ Refuse all food without nursing input: Nurses must still care for nutrition and safety.'),
('GNS 314 · Mental Health Nursing', 'Compulsory (involuntary) admission is justified mainly when the patient', '["Is mentally ill, refuses treatment and is a danger to self or others", "Disagrees with the doctor about anything", "Has a mild phobia", "Asks to be admitted"]'::jsonb, 0, '✔ Is mentally ill, refuses treatment and is a danger to self or others: The law allows detention to protect the patient and the public.

Why the other options are wrong:
✘ Asks to be admitted: That is voluntary admission.
✘ Disagrees with the doctor about anything: Disagreement alone is not grounds.
✘ Has a mild phobia: Mild neurotic conditions do not justify detention.'),
('GNS 314 · Mental Health Nursing', 'The usual first-choice indication for ECT is', '["Severe depression with high suicide risk or refusal to eat and drink", "Personality disorder", "Simple phobia", "Mild anxiety"]'::jsonb, 0, '✔ Severe depression with high suicide risk or refusal to eat and drink: ECT works quickly in severe depression when life is at risk.

Why the other options are wrong:
✘ Mild anxiety: ECT is not used for mild anxiety.
✘ Simple phobia: Phobias are treated with behaviour therapy.
✘ Personality disorder: ECT is not effective for personality disorders.'),
('GNS 314 · Mental Health Nursing', 'Before ECT, the patient should', '["Eat a large meal for strength", "Take a sleeping tablet that morning without an order", "Be nil by mouth for about 6–8 hours and empty the bladder", "Keep dentures in place"]'::jsonb, 2, '✔ Be nil by mouth for about 6–8 hours and empty the bladder: ECT is done under general anaesthesia, so fasting prevents aspiration; an empty bladder prevents incontinence.

Why the other options are wrong:
✘ Eat a large meal for strength: This risks aspiration under anaesthesia.
✘ Keep dentures in place: Dentures are removed to prevent airway obstruction or breakage.
✘ Take a sleeping tablet that morning without an order: No drug should be given without a prescription.'),
('GNS 314 · Mental Health Nursing', 'During modern ECT, a muscle relaxant such as suxamethonium is given to', '["Reduce the muscle contractions and prevent fractures and injury", "Replace the anaesthetic", "Raise the blood pressure", "Make the patient forget the treatment"]'::jsonb, 0, '✔ Reduce the muscle contractions and prevent fractures and injury: The seizure still occurs in the brain, but the body jerks are minimised.

Why the other options are wrong:
✘ Make the patient forget the treatment: Amnesia is from the anaesthetic and the seizure itself.
✘ Raise the blood pressure: That is not its purpose.
✘ Replace the anaesthetic: A muscle relaxant is given with an anaesthetic, never instead of one.'),
('GNS 314 · Mental Health Nursing', 'After ECT, the patient should first be placed in the', '["Lateral (recovery) position with oxygen until fully awake", "Trendelenburg position routinely", "Sitting position immediately to walk", "Prone position with face in the pillow"]'::jsonb, 0, '✔ Lateral (recovery) position with oxygen until fully awake: The patient recovers from anaesthesia and needs airway protection.

Why the other options are wrong:
✘ Prone position with face in the pillow: This risks suffocation.
✘ Sitting position immediately to walk: The patient is still drowsy and may fall.
✘ Trendelenburg position routinely: Head-down is not routine.'),
('GNS 314 · Mental Health Nursing', 'A common, temporary effect after ECT is', '["Fractured skull", "Confusion and short-term memory loss", "Blindness", "Permanent paralysis"]'::jsonb, 1, '✔ Confusion and short-term memory loss: These usually resolve within hours to weeks; reorient the patient.

Why the other options are wrong:
✘ Permanent paralysis: This is not an effect of ECT.
✘ Blindness: ECT does not cause blindness.
✘ Fractured skull: This does not occur with proper technique.'),
('GNS 314 · Mental Health Nursing', 'A strong relative contraindication to ECT is', '["Catatonia", "Puerperal psychosis", "Raised intracranial pressure or a brain tumour", "Severe depression"]'::jsonb, 2, '✔ Raised intracranial pressure or a brain tumour: ECT raises intracranial pressure briefly and could cause coning.

Why the other options are wrong:
✘ Severe depression: This is the main indication.
✘ Catatonia: ECT is effective in catatonia.
✘ Puerperal psychosis: ECT is used in severe puerperal psychosis.'),
('GNS 314 · Mental Health Nursing', 'Puerperal psychosis usually begins', '["In the first trimester of pregnancy", "During labour only", "Five years after delivery", "Within the first two weeks after delivery"]'::jsonb, 3, '✔ Within the first two weeks after delivery: Onset is often sudden in the first days or weeks postpartum.

Why the other options are wrong:
✘ In the first trimester of pregnancy: It is postpartum.
✘ Five years after delivery: This is far too late.
✘ During labour only: Onset is after birth.'),
('GNS 314 · Mental Health Nursing', 'Puerperal psychosis is a psychiatric emergency mainly because of the risk of', '["Breast engorgement", "Suicide and harm to the baby (infanticide)", "Hair loss", "Postpartum haemorrhage"]'::jsonb, 1, '✔ Suicide and harm to the baby (infanticide): Delusions often involve the baby, and judgement is impaired.

Why the other options are wrong:
✘ Postpartum haemorrhage: PPH is an obstetric, not psychiatric, emergency.
✘ Breast engorgement: This is a minor physical problem.
✘ Hair loss: This is not a risk of psychosis.'),
('GNS 314 · Mental Health Nursing', 'A patient with mania will not sit down to eat. The best nursing measure is to', '["Give food only once a day", "Withhold food until they sit quietly", "Offer high-calorie finger foods and drinks they can take while moving", "Serve large formal meals only at the table"]'::jsonb, 2, '✔ Offer high-calorie finger foods and drinks they can take while moving: Manic patients burn energy and won''t sit for meals; portable food maintains nutrition.

Why the other options are wrong:
✘ Withhold food until they sit quietly: This risks exhaustion and malnutrition.
✘ Serve large formal meals only at the table: They are unlikely to sit through them.
✘ Give food only once a day: Small frequent offerings are better.'),
('GNS 314 · Mental Health Nursing', 'The best ward environment for a manic patient is', '["Quiet and low in stimulation, with firm, consistent limits", "Noisy and busy to keep them entertained", "Total isolation without supervision", "Group parties every evening"]'::jsonb, 0, '✔ Quiet and low in stimulation, with firm, consistent limits: Stimulation worsens overactivity; consistency reduces manipulation and conflict.

Why the other options are wrong:
✘ Noisy and busy to keep them entertained: This increases agitation.
✘ Group parties every evening: Overstimulation worsens mania.
✘ Total isolation without supervision: Isolation without supervision is unsafe.'),
('GNS 314 · Mental Health Nursing', 'A sign of lithium toxicity is', '["Coarse tremor, vomiting, diarrhoea, ataxia and confusion", "Weight loss only", "Fine tremor alone at a normal level", "Improved concentration"]'::jsonb, 0, '✔ Coarse tremor, vomiting, diarrhoea, ataxia and confusion: These mean the level is too high; stop the drug and check the serum level.

Why the other options are wrong:
✘ Fine tremor alone at a normal level: A fine tremor can occur at therapeutic levels.
✘ Weight loss only: This is not a typical sign of toxicity.
✘ Improved concentration: This is not a toxic sign.'),
('GNS 314 · Mental Health Nursing', 'Which advice helps prevent lithium toxicity?', '["Keep fluid and salt intake steady and avoid dehydration", "Follow a very low-salt diet", "Double the dose if a dose is missed", "Take diuretics freely"]'::jsonb, 0, '✔ Keep fluid and salt intake steady and avoid dehydration: Dehydration and low sodium make the kidneys retain lithium, raising the level.

Why the other options are wrong:
✘ Follow a very low-salt diet: Low salt increases lithium retention.
✘ Take diuretics freely: Thiazide diuretics raise lithium levels.
✘ Double the dose if a dose is missed: Doubling risks toxicity.'),
('GNS 314 · Mental Health Nursing', 'Which is a recognised clue to a suicide attempt?', '["Planning a holiday with the family", "Giving away valued possessions and a sudden calm after deep depression", "Asking for help with a job application", "Eating well and sleeping well"]'::jsonb, 1, '✔ Giving away valued possessions and a sudden calm after deep depression: These can mean the person has made a plan.

Why the other options are wrong:
✘ Planning a holiday with the family: Future planning is usually protective.
✘ Eating well and sleeping well: These suggest improvement.
✘ Asking for help with a job application: This suggests future orientation.'),
('GNS 314 · Mental Health Nursing', 'Asking a depressed patient directly whether they are thinking of suicide', '["Is appropriate and does not plant the idea; it allows risk to be assessed", "Is illegal", "Is only done by relatives", "Should be avoided because it causes suicide"]'::jsonb, 0, '✔ Is appropriate and does not plant the idea; it allows risk to be assessed: Direct questions show concern and guide safety planning.

Why the other options are wrong:
✘ Should be avoided because it causes suicide: There is no evidence that asking increases risk.
✘ Is illegal: It is a standard part of assessment.
✘ Is only done by relatives: Nurses should assess suicide risk.'),
('GNS 314 · Mental Health Nursing', 'For a patient on suicide precautions, the nurse should', '["Leave medicines at the bedside for the patient to take later", "Nurse them in a side room with the door shut and no observation", "Allow unsupervised baths", "Remove dangerous objects such as belts, blades, cords and stored medicines"]'::jsonb, 3, '✔ Remove dangerous objects such as belts, blades, cords and stored medicines: Restricting access to means is a key safety measure.

Why the other options are wrong:
✘ Nurse them in a side room with the door shut and no observation: This makes self-harm easier.
✘ Allow unsupervised baths: Bathing time is a high-risk time and needs supervision.
✘ Leave medicines at the bedside for the patient to take later: Patients could hoard them for an overdose.'),
('GNS 314 · Mental Health Nursing', 'A student who failed an examination blames the ''unfair examiner''. This defence mechanism is', '["Repression", "Regression", "Sublimation", "Projection"]'::jsonb, 3, '✔ Projection: The student attributes the cause of their own failure to someone else.

Why the other options are wrong:
✘ Repression: Repression pushes painful memories out of awareness.
✘ Sublimation: Sublimation channels drives into acceptable activity.
✘ Regression: Regression is returning to earlier behaviour.'),
('GNS 314 · Mental Health Nursing', 'A patient newly told he is HIV-positive insists ''the lab made a mistake''. This is', '["Rationalisation", "Projection", "Denial", "Displacement"]'::jsonb, 2, '✔ Denial: Denial is refusing to accept a painful reality, often the first reaction to bad news.

Why the other options are wrong:
✘ Rationalisation: Rationalisation gives a logical excuse for behaviour.
✘ Displacement: Displacement redirects feelings to another target.
✘ Projection: Projection attributes one''s own feelings to others.'),
('GNS 314 · Mental Health Nursing', 'A man scolded by his boss goes home and shouts at his wife. This is', '["Compensation", "Sublimation", "Displacement", "Identification"]'::jsonb, 2, '✔ Displacement: Feelings are redirected from the real source to a safer target.

Why the other options are wrong:
✘ Sublimation: Sublimation channels drives into useful activity.
✘ Identification: Identification is taking on another''s characteristics.
✘ Compensation: Compensation makes up for a weakness by excelling elsewhere.'),
('GNS 314 · Mental Health Nursing', 'Consciously choosing not to think about a worrying exam result until later is', '["Dissociation", "Suppression", "Denial", "Repression"]'::jsonb, 1, '✔ Suppression: Suppression is a conscious, voluntary act, unlike repression.

Why the other options are wrong:
✘ Repression: Repression is unconscious.
✘ Denial: Denial refuses to acknowledge reality.
✘ Dissociation: Dissociation splits awareness from memory or feeling.'),
('GNS 314 · Mental Health Nursing', 'Channelling aggressive impulses into boxing or football is', '["Conversion", "Regression", "Sublimation", "Reaction formation"]'::jsonb, 2, '✔ Sublimation: Unacceptable drives are redirected into socially valued activities.

Why the other options are wrong:
✘ Reaction formation: This is behaving the opposite way to one''s true feelings.
✘ Regression: This is returning to childish behaviour.
✘ Conversion: Conversion turns conflict into physical symptoms.'),
('GNS 314 · Mental Health Nursing', 'When approaching a violent patient, the nurse should', '["Shout loudly to frighten them", "Not go alone, keep a clear exit, speak calmly and firmly, and remove dangerous objects", "Approach alone quickly to restrain them", "Stand between the patient and the only door so they cannot escape, with no help"]'::jsonb, 1, '✔ Not go alone, keep a clear exit, speak calmly and firmly, and remove dangerous objects: Safety of everyone comes first; calm, firm communication helps de-escalate.

Why the other options are wrong:
✘ Approach alone quickly to restrain them: This endangers the nurse.
✘ Shout loudly to frighten them: Shouting escalates aggression.
✘ Stand between the patient and the only door so they cannot escape, with no help: Blocking the exit can trap the nurse and provoke attack.'),
('GNS 314 · Mental Health Nursing', 'Delirium tremens usually begins', '["Only in people who never drank", "About 48–72 hours after the last alcoholic drink", "While the person is still drinking heavily", "Ten years after stopping alcohol"]'::jsonb, 1, '✔ About 48–72 hours after the last alcoholic drink: It is the most severe alcohol withdrawal state.

Why the other options are wrong:
✘ While the person is still drinking heavily: It follows cessation or reduction.
✘ Ten years after stopping alcohol: It is an acute withdrawal state.
✘ Only in people who never drank: It occurs in dependent drinkers.'),
('GNS 314 · Mental Health Nursing', 'In alcohol withdrawal, thiamine is given before glucose to prevent', '["Wernicke encephalopathy", "Hypoglycaemia", "Liver cirrhosis", "Hypertension"]'::jsonb, 0, '✔ Wernicke encephalopathy: Glucose without thiamine can precipitate Wernicke''s encephalopathy in thiamine-deficient patients.

Why the other options are wrong:
✘ Hypoglycaemia: Glucose treats hypoglycaemia; thiamine prevents brain damage.
✘ Hypertension: This is not the reason.
✘ Liver cirrhosis: Thiamine does not prevent cirrhosis.'),
('GNS 314 · Mental Health Nursing', 'Disulfiram (Antabuse) is used in alcohol dependence because it', '["Causes an unpleasant reaction (flushing, vomiting, palpitations) when alcohol is taken", "Makes alcohol taste sweet", "Cures liver cirrhosis", "Is a sedative for withdrawal"]'::jsonb, 0, '✔ Causes an unpleasant reaction (flushing, vomiting, palpitations) when alcohol is taken: The aversive reaction discourages drinking in motivated patients.

Why the other options are wrong:
✘ Cures liver cirrhosis: It has no effect on cirrhosis.
✘ Makes alcohol taste sweet: It does not change taste.
✘ Is a sedative for withdrawal: Benzodiazepines are used for withdrawal.'),
('GNS 314 · Mental Health Nursing', 'Drug dependence differs from drug abuse because dependence involves', '["Taking a drug only once", "A compulsion to take the drug with tolerance and withdrawal symptoms", "Any use of a prescribed drug", "No change in behaviour"]'::jsonb, 1, '✔ A compulsion to take the drug with tolerance and withdrawal symptoms: Dependence is physical and/or psychological reliance on the drug.

Why the other options are wrong:
✘ Any use of a prescribed drug: Correct use of a prescribed drug is not abuse or dependence.
✘ Taking a drug only once: A single use is not dependence.
✘ No change in behaviour: Dependence changes behaviour significantly.'),
('GNS 314 · Mental Health Nursing', 'A self-help group for people recovering from alcohol dependence is', '["Rotary Club", "Alcoholics Anonymous", "Red Cross", "UNICEF"]'::jsonb, 1, '✔ Alcoholics Anonymous: AA offers peer support and a step-based programme.

Why the other options are wrong:
✘ Red Cross: The Red Cross provides humanitarian aid.
✘ UNICEF: UNICEF works for children''s welfare.
✘ Rotary Club: Rotary is a service club, not an addiction group.'),
('GNS 314 · Mental Health Nursing', 'Systematic desensitisation for a phobia involves', '["Sudden, intense exposure to the worst fear at once", "Pairing alcohol with a drug that causes vomiting", "Hypnosis to forget the fear", "Relaxation training then gradual, graded exposure to the feared object"]'::jsonb, 3, '✔ Relaxation training then gradual, graded exposure to the feared object: The patient learns to stay relaxed while facing increasingly feared situations.

Why the other options are wrong:
✘ Sudden, intense exposure to the worst fear at once: That is flooding.
✘ Pairing alcohol with a drug that causes vomiting: That is aversion therapy.
✘ Hypnosis to forget the fear: This is not systematic desensitisation.'),
('GNS 314 · Mental Health Nursing', 'Flooding (implosion) therapy means', '["Intense, prolonged exposure to the feared stimulus until anxiety subsides", "Gradual step-by-step exposure", "Giving large volumes of fluid IV", "Rewarding desired behaviour with tokens"]'::jsonb, 0, '✔ Intense, prolonged exposure to the feared stimulus until anxiety subsides: The patient learns that the feared outcome does not happen.

Why the other options are wrong:
✘ Gradual step-by-step exposure: That is systematic desensitisation.
✘ Rewarding desired behaviour with tokens: That is a token economy.
✘ Giving large volumes of fluid IV: This is unrelated.'),
('GNS 314 · Mental Health Nursing', 'A token economy on a psychiatric ward is based on', '["Electroconvulsive therapy", "Operant conditioning, rewarding desired behaviour", "Psychoanalysis of dreams", "Punishment only"]'::jsonb, 1, '✔ Operant conditioning, rewarding desired behaviour: Tokens earned for desired behaviour can be exchanged for privileges.

Why the other options are wrong:
✘ Psychoanalysis of dreams: This is a different therapy.
✘ Electroconvulsive therapy: This is a physical treatment.
✘ Punishment only: A token economy relies on reward.'),
('GNS 314 · Mental Health Nursing', 'The commonest cause of relapse in mental illness is', '["Family support", "Regular follow-up visits", "Stopping medication", "Stable employment"]'::jsonb, 2, '✔ Stopping medication: Non-compliance with treatment is the leading cause of relapse.

Why the other options are wrong:
✘ Regular follow-up visits: Follow-up prevents relapse.
✘ Family support: Support is protective.
✘ Stable employment: Employment is protective.'),
('GNS 314 · Mental Health Nursing', 'An advantage of community mental health care is that it', '["Is only for violent patients", "Separates patients permanently from family", "Removes the need for any medication", "Keeps patients in their own environment, reduces stigma and institutionalisation"]'::jsonb, 3, '✔ Keeps patients in their own environment, reduces stigma and institutionalisation: Care near home supports social roles and early detection of relapse.

Why the other options are wrong:
✘ Removes the need for any medication: Medication may still be needed.
✘ Is only for violent patients: It serves a wide range of patients.
✘ Separates patients permanently from family: It aims to keep families involved.'),
('GNS 314 · Mental Health Nursing', 'According to Maslow, which need must be met first?', '["Self-actualisation", "Love and belonging", "Esteem", "Physiological needs such as air, food, water and sleep"]'::jsonb, 3, '✔ Physiological needs such as air, food, water and sleep: These are at the base of the hierarchy; higher needs matter only after they are met.

Why the other options are wrong:
✘ Self-actualisation: This is at the top.
✘ Esteem: Esteem comes after love and belonging.
✘ Love and belonging: This comes after safety.'),
('GNS 314 · Mental Health Nursing', 'The highest level of Maslow''s original hierarchy is', '["Physiological needs", "Love and belonging", "Self-actualisation", "Safety and security"]'::jsonb, 2, '✔ Self-actualisation: This is realising one''s full potential.

Why the other options are wrong:
✘ Safety and security: This is the second level.
✘ Physiological needs: These are the base.
✘ Love and belonging: This is the third level.'),
('GNS 314 · Mental Health Nursing', 'Intellectual disability is defined as significantly below-average intelligence (IQ below about 70) with onset', '["Only after head injury in adults", "At any age including old age", "Before 18 years of age", "After age 60"]'::jsonb, 2, '✔ Before 18 years of age: Onset in the developmental period separates it from later acquired loss such as dementia.

Why the other options are wrong:
✘ After age 60: Later loss would be dementia.
✘ Only after head injury in adults: Adult-acquired loss is not classified this way.
✘ At any age including old age: Onset must be in the developmental period.'),
('GNS 314 · Mental Health Nursing', 'A person with an IQ of about 40 would be classed as having', '["Moderate intellectual disability", "Normal intelligence", "Profound intellectual disability", "Mild intellectual disability"]'::jsonb, 0, '✔ Moderate intellectual disability: Moderate is about IQ 35–49.

Why the other options are wrong:
✘ Mild intellectual disability: Mild is about IQ 50–69.
✘ Profound intellectual disability: Profound is below about 20.
✘ Normal intelligence: Average IQ is about 90–110.'),
('GNS 314 · Mental Health Nursing', 'A preventable cause of intellectual disability is', '["Being left-handed", "Breastfeeding", "Neonatal jaundice leading to kernicterus", "Normal vaginal delivery"]'::jsonb, 2, '✔ Neonatal jaundice leading to kernicterus: Early detection and treatment of jaundice prevents brain damage.

Why the other options are wrong:
✘ Being left-handed: Handedness is not a cause.
✘ Normal vaginal delivery: A normal birth does not cause disability.
✘ Breastfeeding: Breastfeeding is beneficial.'),
('GNS 314 · Mental Health Nursing', 'Korsakoff syndrome, with memory loss and confabulation, results from deficiency of', '["Vitamin D", "Vitamin C", "Thiamine (vitamin B1), usually in chronic alcoholism", "Iron"]'::jsonb, 2, '✔ Thiamine (vitamin B1), usually in chronic alcoholism: Thiamine deficiency damages the memory circuits of the brain.

Why the other options are wrong:
✘ Vitamin C: This causes scurvy.
✘ Vitamin D: This causes rickets and osteomalacia.
✘ Iron: This causes anaemia.'),
('GNS 314 · Mental Health Nursing', 'A therapeutic milieu on a psychiatric ward means', '["A ward where patients stay in bed all day", "A ward with no staff", "An environment organised so that daily life on the ward itself helps recovery", "A ward with locked doors only"]'::jsonb, 2, '✔ An environment organised so that daily life on the ward itself helps recovery: Respect, safety, structured activity and good relationships are therapeutic.

Why the other options are wrong:
✘ A ward with locked doors only: Security alone is not therapeutic milieu.
✘ A ward with no staff: Staff are central to a therapeutic environment.
✘ A ward where patients stay in bed all day: Activity and social interaction are encouraged.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The normal lifespan of a red blood cell is about', '["1 year", "24 hours", "7 days", "120 days"]'::jsonb, 3, '✔ 120 days: Old red cells are removed by the spleen and liver, and the iron is recycled.

Why the other options are wrong:
✘ 7 days: This is closer to the lifespan of platelets (about 7–10 days).
✘ 1 year: Red cells do not survive this long.
✘ 24 hours: Some white cells live this briefly, not red cells.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Red blood cells in adults are produced mainly in the', '["Gall bladder", "Red bone marrow of flat bones and the ends of long bones", "Spleen", "Kidney"]'::jsonb, 1, '✔ Red bone marrow of flat bones and the ends of long bones: Erythropoiesis occurs in the sternum, ribs, pelvis, vertebrae and skull.

Why the other options are wrong:
✘ Spleen: The spleen destroys old red cells; it makes red cells only in the fetus or disease.
✘ Kidney: The kidney makes erythropoietin, the hormone that stimulates production.
✘ Gall bladder: The gall bladder stores bile.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The hormone that stimulates red cell production is', '["Insulin", "Thyroxine", "Erythropoietin from the kidney", "Aldosterone"]'::jsonb, 2, '✔ Erythropoietin from the kidney: Low oxygen in the kidney triggers its release; kidney failure therefore causes anaemia.

Why the other options are wrong:
✘ Insulin: Insulin controls blood glucose.
✘ Thyroxine: Thyroxine controls metabolic rate.
✘ Aldosterone: Aldosterone controls sodium and water.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Iron-deficiency anaemia produces red cells that are', '["Sickle shaped", "Microcytic and hypochromic", "Macrocytic", "Normal in size and colour always"]'::jsonb, 1, '✔ Microcytic and hypochromic: The cells are small and pale because haemoglobin synthesis is limited.

Why the other options are wrong:
✘ Macrocytic: Large cells suggest B12 or folate deficiency.
✘ Sickle shaped: Sickling is due to HbS.
✘ Normal in size and colour always: Iron deficiency changes cell size and colour.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pernicious anaemia is caused by lack of', '["Intrinsic factor, so vitamin B12 cannot be absorbed", "Erythropoietin", "Dietary iron", "Vitamin C"]'::jsonb, 0, '✔ Intrinsic factor, so vitamin B12 cannot be absorbed: Intrinsic factor from the gastric parietal cells is needed for B12 absorption in the terminal ileum.

Why the other options are wrong:
✘ Dietary iron: That causes iron-deficiency anaemia.
✘ Vitamin C: That causes scurvy.
✘ Erythropoietin: That causes the anaemia of kidney disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pernicious anaemia is treated with', '["Vitamin K injection", "Lifelong intramuscular hydroxocobalamin (vitamin B12)", "A single blood transfusion only", "Oral iron tablets"]'::jsonb, 1, '✔ Lifelong intramuscular hydroxocobalamin (vitamin B12): Injections bypass the absorption defect.

Why the other options are wrong:
✘ Oral iron tablets: Iron does not correct B12 deficiency.
✘ A single blood transfusion only: This does not correct the cause.
✘ Vitamin K injection: Vitamin K is for clotting.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A sign of severe anaemia is', '["Bradycardia and flushed face", "Hypertension and plethora", "Bleeding gums only", "Pallor of conjunctiva and nail beds, breathlessness on exertion and tachycardia"]'::jsonb, 3, '✔ Pallor of conjunctiva and nail beds, breathlessness on exertion and tachycardia: Reduced oxygen carriage produces these features; severe cases may cause heart failure.

Why the other options are wrong:
✘ Bradycardia and flushed face: Anaemia usually causes tachycardia and pallor.
✘ Hypertension and plethora: Plethora suggests polycythaemia.
✘ Bleeding gums only: This suggests scurvy or a bleeding disorder.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which advice improves iron absorption from tablets?', '["Take them with antacids", "Take them with vitamin C, such as orange juice, and avoid tea with the dose", "Take them with milk and tea", "Crush and chew them with coffee"]'::jsonb, 1, '✔ Take them with vitamin C, such as orange juice, and avoid tea with the dose: Vitamin C keeps iron in the absorbable ferrous form; tea tannins reduce absorption.

Why the other options are wrong:
✘ Take them with milk and tea: Calcium and tannins reduce absorption.
✘ Take them with antacids: Antacids reduce absorption.
✘ Crush and chew them with coffee: Coffee reduces absorption.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on oral iron should be warned that', '["Stools may turn black and constipation or stomach upset may occur", "Urine turns red", "Vision will be lost", "Hair falls out"]'::jsonb, 0, '✔ Stools may turn black and constipation or stomach upset may occur: These are common, harmless effects; black stool from iron is not melaena.

Why the other options are wrong:
✘ Urine turns red: Iron does not usually colour urine red.
✘ Hair falls out: This is not a usual side effect.
✘ Vision will be lost: This is not an effect.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sickle cell disease is inherited as', '["An autosomal recessive condition", "An X-linked condition", "An autosomal dominant condition", "A condition caught by contact"]'::jsonb, 0, '✔ An autosomal recessive condition: A child with HbSS inherits one sickle gene from each parent.

Why the other options are wrong:
✘ An X-linked condition: Haemophilia is X-linked.
✘ A condition caught by contact: It is genetic, not infectious.
✘ An autosomal dominant condition: Two abnormal genes are needed for disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'If both parents are AS, the chance of each child having sickle cell disease (SS) is', '["100%", "0%", "25%", "50%"]'::jsonb, 2, '✔ 25%: Each pregnancy has a 1 in 4 chance of SS, 1 in 2 of AS and 1 in 4 of AA.

Why the other options are wrong:
✘ 50%: 50% is the chance of AS (carrier).
✘ 100%: This would need both parents SS.
✘ 0%: Two carriers can produce an SS child.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Painful (vaso-occlusive) crisis in sickle cell disease is precipitated by', '["Dehydration, infection, cold and hypoxia", "Drinking plenty of water", "Folic acid supplements", "Keeping warm"]'::jsonb, 0, '✔ Dehydration, infection, cold and hypoxia: These make red cells sickle and block small vessels.

Why the other options are wrong:
✘ Drinking plenty of water: Hydration prevents crisis.
✘ Folic acid supplements: Folic acid is part of routine care.
✘ Keeping warm: Warmth helps prevent crisis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The priority nursing care in a sickle cell painful crisis is', '["Withholding analgesics to avoid addiction", "Applying ice packs to painful joints", "Adequate analgesia, hydration, warmth, oxygen if hypoxic, and treating infection", "Restricting fluids"]'::jsonb, 2, '✔ Adequate analgesia, hydration, warmth, oxygen if hypoxic, and treating infection: These relieve pain and reverse sickling.

Why the other options are wrong:
✘ Applying ice packs to painful joints: Cold causes vasoconstriction and more sickling.
✘ Restricting fluids: Dehydration worsens sickling.
✘ Withholding analgesics to avoid addiction: Crisis pain must be treated promptly.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Routine prophylaxis for a child with sickle cell disease includes', '["Daily iron tablets for everyone", "Restricting all fluids", "Daily folic acid, malaria prophylaxis and penicillin, with full immunisation", "No vaccinations"]'::jsonb, 2, '✔ Daily folic acid, malaria prophylaxis and penicillin, with full immunisation: These prevent folate deficiency, malaria-triggered crises and pneumococcal infection after loss of splenic function.

Why the other options are wrong:
✘ Daily iron tablets for everyone: Iron is given only if deficient; overload is a risk with transfusions.
✘ No vaccinations: Vaccination is especially important.
✘ Restricting all fluids: Fluids should be generous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haemophilia A is due to deficiency of', '["Vitamin C", "Clotting factor VIII", "Platelets", "Red cells"]'::jsonb, 1, '✔ Clotting factor VIII: Haemophilia B is factor IX deficiency.

Why the other options are wrong:
✘ Platelets: Low platelets is thrombocytopenia.
✘ Vitamin C: That causes scurvy.
✘ Red cells: That is anaemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haemophilia mostly affects males because it is', '["Caused by poor diet", "Autosomal dominant", "Caused by a virus", "X-linked recessive"]'::jsonb, 3, '✔ X-linked recessive: Males have one X chromosome; females with one copy are usually carriers.

Why the other options are wrong:
✘ Caused by a virus: It is genetic.
✘ Autosomal dominant: Then both sexes would be equally affected.
✘ Caused by poor diet: It is inherited.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which should be avoided in a patient with haemophilia?', '["Gentle exercise such as swimming", "Intramuscular injections and aspirin", "Soft toothbrush", "Paracetamol for pain"]'::jsonb, 1, '✔ Intramuscular injections and aspirin: IM injections cause haematomas; aspirin impairs platelet function.

Why the other options are wrong:
✘ Gentle exercise such as swimming: This is encouraged.
✘ Soft toothbrush: A soft brush is recommended.
✘ Paracetamol for pain: Paracetamol is safe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Leukaemia is best described as', '["A benign enlargement of lymph nodes", "A shortage of red cells from poor diet", "A malignant proliferation of white blood cell precursors in the bone marrow", "Infection of the blood with bacteria"]'::jsonb, 2, '✔ A malignant proliferation of white blood cell precursors in the bone marrow: Immature cells crowd out normal marrow, causing anaemia, infection and bleeding.

Why the other options are wrong:
✘ A shortage of red cells from poor diet: That is nutritional anaemia.
✘ A benign enlargement of lymph nodes: Leukaemia is malignant.
✘ Infection of the blood with bacteria: That is septicaemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest childhood leukaemia is', '["Acute lymphoblastic leukaemia (ALL)", "Hodgkin disease", "Chronic lymphocytic leukaemia", "Chronic myeloid leukaemia"]'::jsonb, 0, '✔ Acute lymphoblastic leukaemia (ALL): ALL peaks between about 2 and 5 years and has a good cure rate with treatment.

Why the other options are wrong:
✘ Chronic myeloid leukaemia: CML is mainly in adults.
✘ Chronic lymphocytic leukaemia: CLL is in older adults.
✘ Hodgkin disease: This is a lymphoma, not a leukaemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with leukaemia on chemotherapy and a very low neutrophil count should be', '["Protected from infection by strict hand hygiene and avoiding sick visitors", "Given intramuscular injections daily", "Placed in a ward with infected patients", "Given raw salads and unwashed fruit freely"]'::jsonb, 0, '✔ Protected from infection by strict hand hygiene and avoiding sick visitors: Neutropenia makes infection the main risk; fever must be treated urgently.

Why the other options are wrong:
✘ Placed in a ward with infected patients: This increases risk.
✘ Given raw salads and unwashed fruit freely: Food hygiene is important.
✘ Given intramuscular injections daily: Low platelets also make IM injections risky.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Painless enlargement of lymph nodes with Reed–Sternberg cells on biopsy suggests', '["Tuberculosis", "Iron-deficiency anaemia", "Sickle cell disease", "Hodgkin lymphoma"]'::jsonb, 3, '✔ Hodgkin lymphoma: Reed–Sternberg cells are the hallmark of Hodgkin disease.

Why the other options are wrong:
✘ Tuberculosis: TB nodes show caseating granulomas.
✘ Sickle cell disease: This is a haemoglobin disorder.
✘ Iron-deficiency anaemia: This does not cause node enlargement.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Burkitt lymphoma in African children commonly presents as', '["A rapidly growing jaw or abdominal tumour", "A slowly growing skin wart", "Bleeding gums alone", "Bone pain in the toes"]'::jsonb, 0, '✔ A rapidly growing jaw or abdominal tumour: It is linked to Epstein–Barr virus and malaria and responds well to chemotherapy.

Why the other options are wrong:
✘ A slowly growing skin wart: This is not the typical presentation.
✘ Bleeding gums alone: This is not typical.
✘ Bone pain in the toes: This is not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before a blood transfusion, the most important safety check is', '["Checking the colour of the bag only", "Confirming the patient''s identity and matching the blood unit at the bedside with two staff", "Adding drugs to the blood bag", "Warming the blood in hot water"]'::jsonb, 1, '✔ Confirming the patient''s identity and matching the blood unit at the bedside with two staff: Most fatal transfusion reactions come from giving the wrong blood to the wrong patient.

Why the other options are wrong:
✘ Warming the blood in hot water: Blood is only warmed in a proper warmer, if needed.
✘ Adding drugs to the blood bag: Nothing should be added to blood.
✘ Checking the colour of the bag only: A full identity check is needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'During a transfusion, the patient complains of loin pain, fever and chills. The nurse should first', '["Remove the cannula and discharge the patient", "Stop the transfusion, keep the line open with normal saline and inform the doctor", "Speed up the transfusion to finish it", "Give paracetamol and continue"]'::jsonb, 1, '✔ Stop the transfusion, keep the line open with normal saline and inform the doctor: This may be an acute haemolytic reaction; stopping the blood limits harm.

Why the other options are wrong:
✘ Speed up the transfusion to finish it: This increases the dose of incompatible blood.
✘ Give paracetamol and continue: A serious reaction must be stopped first.
✘ Remove the cannula and discharge the patient: IV access is needed for treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The universal donor blood group is', '["O negative", "AB positive", "B negative", "A positive"]'::jsonb, 0, '✔ O negative: O negative red cells have no A, B or RhD antigens.

Why the other options are wrong:
✘ AB positive: AB positive is the universal recipient.
✘ A positive: A cells react with anti-A.
✘ B negative: B cells react with anti-B.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The fluid used to flush a blood giving set is', '["Ringer''s lactate routinely", "5% dextrose", "Distilled water", "Normal saline (0.9% sodium chloride)"]'::jsonb, 3, '✔ Normal saline (0.9% sodium chloride): Dextrose causes red cells to clump and haemolyse.

Why the other options are wrong:
✘ 5% dextrose: Dextrose damages red cells.
✘ Ringer''s lactate routinely: Calcium in it can cause clotting in the line.
✘ Distilled water: Water causes haemolysis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cancer of women in Nigeria is', '["Breast cancer", "Bone cancer", "Lung cancer", "Skin cancer"]'::jsonb, 0, '✔ Breast cancer: Breast cancer is the leading cancer in women, followed by cervical cancer.

Why the other options are wrong:
✘ Lung cancer: This is less common in Nigerian women.
✘ Skin cancer: This is less common.
✘ Bone cancer: This is rare.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Breast self-examination is best done', '["Only after menopause", "During menstruation", "Once every 5 years", "Monthly, about a week after the menstrual period"]'::jsonb, 3, '✔ Monthly, about a week after the menstrual period: The breasts are least tender and lumpy then.

Why the other options are wrong:
✘ Once every 5 years: This is too infrequent.
✘ During menstruation: The breasts are often swollen and tender then.
✘ Only after menopause: Awareness should start in early adulthood.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A warning sign of breast cancer is', '["A painless hard lump, skin dimpling (peau d''orange) or nipple retraction", "A tender lump that comes and goes with the cycle", "Soft breasts during breastfeeding", "Symmetrical breasts"]'::jsonb, 0, '✔ A painless hard lump, skin dimpling (peau d''orange) or nipple retraction: These suggest malignancy and need urgent referral.

Why the other options are wrong:
✘ A tender lump that comes and goes with the cycle: This usually suggests benign change.
✘ Soft breasts during breastfeeding: This is normal.
✘ Symmetrical breasts: This is normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After mastectomy with axillary clearance, the nurse should advise the patient to', '["Keep the arm still for 3 months", "Use the affected arm for all injections", "Never wear a prosthesis", "Avoid injections, BP measurement and injury on the affected arm, and do arm exercises"]'::jsonb, 3, '✔ Avoid injections, BP measurement and injury on the affected arm, and do arm exercises: Lymph drainage is reduced, so infection and lymphoedema are risks.

Why the other options are wrong:
✘ Keep the arm still for 3 months: Early exercise prevents a stiff shoulder.
✘ Use the affected arm for all injections: This risks infection and lymphoedema.
✘ Never wear a prosthesis: A prosthesis can help body image.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main cause of cervical cancer is', '["Breastfeeding", "Malaria", "Use of sanitary pads", "Persistent infection with high-risk human papillomavirus (HPV)"]'::jsonb, 3, '✔ Persistent infection with high-risk human papillomavirus (HPV): HPV types 16 and 18 cause most cases; HPV vaccine prevents them.

Why the other options are wrong:
✘ Malaria: Malaria does not cause cervical cancer.
✘ Use of sanitary pads: This is not a cause.
✘ Breastfeeding: This does not cause cervical cancer.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A screening test for cervical cancer is', '["Chest X-ray", "Blood sugar test", "Pap smear, visual inspection with acetic acid (VIA) or HPV testing", "Mammography"]'::jsonb, 2, '✔ Pap smear, visual inspection with acetic acid (VIA) or HPV testing: These detect precancerous changes that can be treated.

Why the other options are wrong:
✘ Mammography: This screens for breast cancer.
✘ Chest X-ray: This is not a cervical screening test.
✘ Blood sugar test: This tests for diabetes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A typical symptom of cervical cancer is', '["Painful breasts", "Weight gain only", "Excess hair growth", "Post-coital or intermenstrual bleeding and offensive vaginal discharge"]'::jsonb, 3, '✔ Post-coital or intermenstrual bleeding and offensive vaginal discharge: Contact bleeding is a classic early symptom.

Why the other options are wrong:
✘ Excess hair growth: This suggests hormonal disease.
✘ Weight gain only: This is not typical.
✘ Painful breasts: This is not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A fibroid (leiomyoma) is a', '["Benign tumour of the smooth muscle of the uterus", "Cyst of the breast", "Infection of the fallopian tube", "Malignant tumour of the ovary"]'::jsonb, 0, '✔ Benign tumour of the smooth muscle of the uterus: Fibroids can cause heavy periods, pressure symptoms and infertility.

Why the other options are wrong:
✘ Malignant tumour of the ovary: This is ovarian cancer.
✘ Infection of the fallopian tube: This is salpingitis.
✘ Cyst of the breast: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Removal of the uterus is called', '["Hysterectomy", "Myomectomy", "Salpingectomy", "Oophorectomy"]'::jsonb, 0, '✔ Hysterectomy: Hyster- means uterus and -ectomy means removal.

Why the other options are wrong:
✘ Myomectomy: Myomectomy removes only the fibroids and keeps the uterus.
✘ Oophorectomy: This removes the ovary.
✘ Salpingectomy: This removes the fallopian tube.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Vesicovaginal fistula (VVF) commonly results from', '["Breastfeeding", "Early antenatal booking", "Use of oral contraceptives", "Prolonged obstructed labour"]'::jsonb, 3, '✔ Prolonged obstructed labour: Pressure of the fetal head causes ischaemic necrosis between bladder and vagina, leading to constant urine leakage.

Why the other options are wrong:
✘ Use of oral contraceptives: These do not cause VVF.
✘ Breastfeeding: This does not cause VVF.
✘ Early antenatal booking: Booking helps prevent it.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The best way to prevent VVF is', '["Delaying hospital delivery", "Encouraging very early marriage", "Avoiding antenatal care", "Skilled birth attendance, use of the partograph and timely caesarean section"]'::jsonb, 3, '✔ Skilled birth attendance, use of the partograph and timely caesarean section: Early detection and relief of obstructed labour prevents fistula.

Why the other options are wrong:
✘ Delaying hospital delivery: Delay increases the risk.
✘ Avoiding antenatal care: Antenatal care helps prevent it.
✘ Encouraging very early marriage: Early pregnancy increases risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pelvic inflammatory disease is commonly caused by', '["Wearing tight clothes", "Eating spicy food", "Normal menstruation", "Sexually transmitted infections such as gonorrhoea and chlamydia"]'::jsonb, 3, '✔ Sexually transmitted infections such as gonorrhoea and chlamydia: Ascending infection can cause tubal damage, ectopic pregnancy and infertility.

Why the other options are wrong:
✘ Eating spicy food: This is not a cause.
✘ Normal menstruation: This is not a cause.
✘ Wearing tight clothes: This is not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A major complication of untreated pelvic inflammatory disease is', '["Diabetes", "Tubal blockage leading to infertility or ectopic pregnancy", "Glaucoma", "Cataract"]'::jsonb, 1, '✔ Tubal blockage leading to infertility or ectopic pregnancy: Scarring of the tubes is the main long-term harm.

Why the other options are wrong:
✘ Cataract: This is an eye condition.
✘ Diabetes: This is unrelated.
✘ Glaucoma: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Benign prostatic hyperplasia typically causes', '["Hesitancy, poor stream, frequency, nocturia and urinary retention in older men", "Diarrhoea", "Haematemesis", "Jaundice"]'::jsonb, 0, '✔ Hesitancy, poor stream, frequency, nocturia and urinary retention in older men: The enlarged gland compresses the urethra.

Why the other options are wrong:
✘ Haematemesis: This is vomiting of blood.
✘ Diarrhoea: This is a bowel symptom.
✘ Jaundice: This is a liver symptom.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After transurethral resection of the prostate, continuous bladder irrigation is used to', '["Feed the patient", "Prevent clot formation and catheter blockage", "Measure blood sugar", "Dilate the ureters"]'::jsonb, 1, '✔ Prevent clot formation and catheter blockage: Saline washes out blood so urine can drain freely.

Why the other options are wrong:
✘ Feed the patient: Irrigation does not provide nutrition.
✘ Measure blood sugar: This is unrelated.
✘ Dilate the ureters: This is not its purpose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Undescended testis should be corrected surgically (orchidopexy) before about', '["Never; it always descends", "20 years of age", "Puberty only", "1 year of age"]'::jsonb, 3, '✔ 1 year of age: Early surgery protects fertility and reduces cancer risk.

Why the other options are wrong:
✘ 20 years of age: This is far too late for fertility.
✘ Puberty only: Waiting until puberty damages the testis.
✘ Never; it always descends: Many do not descend after 6 months.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A hydrocele is', '["A hernia of bowel into the scrotum", "A twisted testis", "A collection of fluid around the testis in the tunica vaginalis", "A varicose vein of the scrotum"]'::jsonb, 2, '✔ A collection of fluid around the testis in the tunica vaginalis: It is usually painless and transilluminates.

Why the other options are wrong:
✘ A hernia of bowel into the scrotum: That is an inguinal hernia.
✘ A twisted testis: That is torsion.
✘ A varicose vein of the scrotum: That is a varicocele.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sudden severe testicular pain in a teenager is a surgical emergency because it may be', '["A simple hydrocele", "Normal growth pain", "Varicocele", "Testicular torsion, which can kill the testis within about 6 hours"]'::jsonb, 3, '✔ Testicular torsion, which can kill the testis within about 6 hours: Prompt surgery saves the testis.

Why the other options are wrong:
✘ A simple hydrocele: Hydroceles are usually painless.
✘ Normal growth pain: Severe acute pain is not normal.
✘ Varicocele: Varicoceles cause a dull ache, not sudden severe pain.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The light-sensitive layer of the eye is the', '["Retina", "Cornea", "Sclera", "Iris"]'::jsonb, 0, '✔ Retina: It contains rods and cones that turn light into nerve signals.

Why the other options are wrong:
✘ Cornea: The cornea is the clear front window.
✘ Iris: The iris controls pupil size.
✘ Sclera: The sclera is the white outer coat.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cones in the retina are responsible for', '["Night vision only", "Controlling eye pressure", "Colour and sharp central vision in bright light", "Producing tears"]'::jsonb, 2, '✔ Colour and sharp central vision in bright light: Cones are concentrated in the fovea.

Why the other options are wrong:
✘ Night vision only: Rods are for dim light.
✘ Producing tears: Lacrimal glands produce tears.
✘ Controlling eye pressure: Aqueous drainage controls pressure.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Night blindness is an early sign of deficiency of', '["Vitamin K", "Vitamin B12", "Vitamin D", "Vitamin A"]'::jsonb, 3, '✔ Vitamin A: Vitamin A is needed to make rhodopsin in the rods; severe deficiency causes xerophthalmia and blindness.

Why the other options are wrong:
✘ Vitamin D: This causes rickets.
✘ Vitamin B12: This causes anaemia and neuropathy.
✘ Vitamin K: This causes bleeding.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cataract is', '["Detachment of the retina", "Raised pressure inside the eye", "Inflammation of the conjunctiva", "Opacity of the lens"]'::jsonb, 3, '✔ Opacity of the lens: It causes painless, gradual blurring of vision and is treated by lens extraction with implant.

Why the other options are wrong:
✘ Raised pressure inside the eye: That is glaucoma.
✘ Inflammation of the conjunctiva: That is conjunctivitis.
✘ Detachment of the retina: That is retinal detachment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Glaucoma damages vision mainly through', '["Vitamin A deficiency", "Raised intraocular pressure damaging the optic nerve", "Clouding of the lens", "Ear infection"]'::jsonb, 1, '✔ Raised intraocular pressure damaging the optic nerve: Chronic glaucoma causes gradual loss of peripheral vision, often unnoticed until late.

Why the other options are wrong:
✘ Clouding of the lens: That is cataract.
✘ Vitamin A deficiency: That causes xerophthalmia.
✘ Ear infection: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Acute angle-closure glaucoma presents with', '["Painless gradual blurring", "A sudden painful red eye, haloes around lights, a fixed mid-dilated pupil, nausea and vomiting", "Itchy eyes with sneezing", "Sticky discharge in both eyes with normal vision"]'::jsonb, 1, '✔ A sudden painful red eye, haloes around lights, a fixed mid-dilated pupil, nausea and vomiting: It is an emergency needing urgent pressure reduction.

Why the other options are wrong:
✘ Painless gradual blurring: That suggests cataract or chronic glaucoma.
✘ Itchy eyes with sneezing: That suggests allergy.
✘ Sticky discharge in both eyes with normal vision: That suggests conjunctivitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A drug used to treat glaucoma is', '["Atropine eye drops", "Vitamin C tablets", "Timolol or pilocarpine eye drops, or oral acetazolamide", "Steroid drops long term"]'::jsonb, 2, '✔ Timolol or pilocarpine eye drops, or oral acetazolamide: These reduce aqueous production or increase drainage.

Why the other options are wrong:
✘ Atropine eye drops: Atropine dilates the pupil and can worsen angle closure.
✘ Steroid drops long term: Steroids can raise eye pressure.
✘ Vitamin C tablets: These do not lower eye pressure.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Trachoma is caused by', '["Chlamydia trachomatis", "Onchocerca volvulus", "Measles virus", "Vitamin A excess"]'::jsonb, 0, '✔ Chlamydia trachomatis: Repeated infection scars the eyelid, turns lashes inwards (trichiasis) and causes blindness.

Why the other options are wrong:
✘ Onchocerca volvulus: This causes river blindness.
✘ Measles virus: Measles can cause corneal damage but not trachoma.
✘ Vitamin A excess: This is not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The WHO SAFE strategy for trachoma stands for', '["Sleep, Air, Food and Exercise", "Screening, Admission, Feeding and Education", "Surgery, Antibiotics, Facial cleanliness and Environmental improvement", "Steroids, Atropine, Fluids and Eye pads"]'::jsonb, 2, '✔ Surgery, Antibiotics, Facial cleanliness and Environmental improvement: Together these treat disease and stop transmission.

Why the other options are wrong:
✘ Sleep, Air, Food and Exercise: This is not the strategy.
✘ Screening, Admission, Feeding and Education: This is not the strategy.
✘ Steroids, Atropine, Fluids and Eye pads: This is not the strategy.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Onchocerciasis (river blindness) is spread by', '["Drinking dirty water", "The bite of the Simulium blackfly near fast-flowing rivers", "The Anopheles mosquito", "The tsetse fly"]'::jsonb, 1, '✔ The bite of the Simulium blackfly near fast-flowing rivers: The worm larvae migrate to the skin and eyes; ivermectin is used for control.

Why the other options are wrong:
✘ The Anopheles mosquito: This spreads malaria.
✘ The tsetse fly: This spreads sleeping sickness.
✘ Drinking dirty water: This spreads guinea worm and diarrhoea.'),
('GNS 122–320 · Medical-Surgical Nursing', 'For a chemical splash in the eye, the first action is to', '["Neutralise with vinegar or milk", "Apply a tight pad without washing", "Rub the eye vigorously", "Irrigate the eye immediately with plenty of clean water for at least 15–20 minutes"]'::jsonb, 3, '✔ Irrigate the eye immediately with plenty of clean water for at least 15–20 minutes: Prompt, prolonged irrigation limits burn damage.

Why the other options are wrong:
✘ Rub the eye vigorously: Rubbing worsens injury.
✘ Apply a tight pad without washing: The chemical keeps burning.
✘ Neutralise with vinegar or milk: Neutralising can cause heat and more damage; use water.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When instilling eye drops, the drop should be placed', '["Directly onto the cornea from a height touching the eye", "Into the lower conjunctival sac, without touching the eye with the dropper", "Onto the upper eyelid skin", "Into the nose"]'::jsonb, 1, '✔ Into the lower conjunctival sac, without touching the eye with the dropper: This avoids corneal injury and contamination of the bottle.

Why the other options are wrong:
✘ Directly onto the cornea from a height touching the eye: This is uncomfortable and contaminates the dropper.
✘ Onto the upper eyelid skin: The drug will not enter the eye.
✘ Into the nose: This is not the route.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The organ of hearing is the', '["Eustachian tube", "Semicircular canals", "Cochlea in the inner ear", "Pinna"]'::jsonb, 2, '✔ Cochlea in the inner ear: Hair cells in the organ of Corti turn sound vibration into nerve signals.

Why the other options are wrong:
✘ Pinna: The pinna collects sound.
✘ Eustachian tube: This equalises pressure in the middle ear.
✘ Semicircular canals: These control balance.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The three ossicles of the middle ear, from outside in, are', '["Malleus, incus and stapes", "Stapes, incus and malleus", "Cochlea, vestibule and canals", "Tympanum, pinna and canal"]'::jsonb, 0, '✔ Malleus, incus and stapes: They carry vibrations from the eardrum to the oval window.

Why the other options are wrong:
✘ Stapes, incus and malleus: This is the reverse order.
✘ Cochlea, vestibule and canals: These are inner ear parts.
✘ Tympanum, pinna and canal: These are outer and middle ear structures, not ossicles.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Children get middle ear infections more easily than adults because their Eustachian tube is', '["Absent", "Shorter, wider and more horizontal", "Longer and narrower", "Blocked permanently"]'::jsonb, 1, '✔ Shorter, wider and more horizontal: Infection from the throat travels to the middle ear more easily.

Why the other options are wrong:
✘ Longer and narrower: This would protect against infection.
✘ Absent: The tube is present at birth.
✘ Blocked permanently: It is not permanently blocked.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Chronic suppurative otitis media presents with', '["Normal eardrum and normal hearing", "Sudden vertigo only", "Itchy dry ear without discharge", "A persistent discharging ear through a perforated eardrum and hearing loss"]'::jsonb, 3, '✔ A persistent discharging ear through a perforated eardrum and hearing loss: Keep the ear dry and clean, and treat with topical antibiotics.

Why the other options are wrong:
✘ Sudden vertigo only: This suggests an inner ear problem.
✘ Itchy dry ear without discharge: This suggests eczema of the canal.
✘ Normal eardrum and normal hearing: This is not otitis media.'),
('GNS 122–320 · Medical-Surgical Nursing', 'To remove an insect from a patient''s ear, the first step is to', '["Pour boiling water into the ear", "Leave it permanently", "Instil warm oil to kill it, then syringe it out", "Poke it out with a sharp stick"]'::jsonb, 2, '✔ Instil warm oil to kill it, then syringe it out: A live insect causes pain and damage when probed.

Why the other options are wrong:
✘ Poke it out with a sharp stick: This risks perforation.
✘ Pour boiling water into the ear: This causes burns.
✘ Leave it permanently: It must be removed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Excess noise exposure over time mainly causes', '["Sensorineural hearing loss", "Cataract", "Improved hearing", "Conductive hearing loss from wax"]'::jsonb, 0, '✔ Sensorineural hearing loss: Noise damages the cochlear hair cells permanently; ear protection prevents it.

Why the other options are wrong:
✘ Conductive hearing loss from wax: Wax is a separate cause.
✘ Improved hearing: Noise does not improve hearing.
✘ Cataract: This is an eye condition.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Epistaxis in a conscious patient is first managed by', '["Blowing the nose hard repeatedly", "Lying flat with the head tilted back", "Sitting up, leaning forward and pinching the soft part of the nose for 10–15 minutes", "Packing the ear"]'::jsonb, 2, '✔ Sitting up, leaning forward and pinching the soft part of the nose for 10–15 minutes: This compresses Little''s area and stops blood running into the throat.

Why the other options are wrong:
✘ Lying flat with the head tilted back: Blood is swallowed or inhaled.
✘ Blowing the nose hard repeatedly: This dislodges the clot.
✘ Packing the ear: This is irrelevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A quinsy (peritonsillar abscess) causes', '["Vision loss", "Severe one-sided sore throat, trismus, a muffled voice and deviation of the uvula", "Ear discharge only", "Painless swelling of the neck only"]'::jsonb, 1, '✔ Severe one-sided sore throat, trismus, a muffled voice and deviation of the uvula: It needs drainage and antibiotics.

Why the other options are wrong:
✘ Painless swelling of the neck only: This is not typical.
✘ Ear discharge only: This suggests otitis media.
✘ Vision loss: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A fracture in which the bone breaks through the skin is a', '["Compound (open) fracture", "Impacted fracture", "Greenstick fracture", "Simple (closed) fracture"]'::jsonb, 0, '✔ Compound (open) fracture: The wound connects to the bone, so infection risk is high; cover with a sterile dressing and give antibiotics and tetanus cover.

Why the other options are wrong:
✘ Simple (closed) fracture: In a closed fracture the skin is intact.
✘ Greenstick fracture: A greenstick is an incomplete fracture in children.
✘ Impacted fracture: In this one fragment is driven into the other.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A greenstick fracture is common in children because their bones', '["Contain no calcium", "Have no periosteum", "Are harder than adult bones", "Are more flexible and bend before breaking completely"]'::jsonb, 3, '✔ Are more flexible and bend before breaking completely: One side of the cortex breaks and the other bends.

Why the other options are wrong:
✘ Have no periosteum: Children''s periosteum is thick and active.
✘ Contain no calcium: They contain calcium.
✘ Are harder than adult bones: They are softer and more pliable.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The classic signs of a fracture include', '["Increased function of the limb", "Fever and rash only", "Painless shortening only", "Pain, swelling, deformity, loss of function, abnormal movement and crepitus"]'::jsonb, 3, '✔ Pain, swelling, deformity, loss of function, abnormal movement and crepitus: Crepitus should not be deliberately tested for because it causes pain and damage.

Why the other options are wrong:
✘ Fever and rash only: These are not fracture signs.
✘ Increased function of the limb: Function is lost.
✘ Painless shortening only: Fractures are usually painful.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The first-aid principle for a suspected limb fracture is to', '["Immobilise the joint above and below the fracture before moving the patient", "Make the patient walk to test it", "Massage the limb", "Straighten the limb forcefully at the scene"]'::jsonb, 0, '✔ Immobilise the joint above and below the fracture before moving the patient: Splinting reduces pain, bleeding and further damage.

Why the other options are wrong:
✘ Straighten the limb forcefully at the scene: This can damage vessels and nerves.
✘ Massage the limb: This worsens injury.
✘ Make the patient walk to test it: This causes further damage.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient in a new plaster cast complains of severe pain not relieved by analgesics, with pale cold numb fingers. The nurse suspects', '["Simple anxiety", "Normal healing", "Constipation", "Compartment syndrome or a tight cast impairing circulation"]'::jsonb, 3, '✔ Compartment syndrome or a tight cast impairing circulation: The cast must be split immediately and the doctor told; delay can cause permanent damage.

Why the other options are wrong:
✘ Normal healing: These signs are not normal.
✘ Simple anxiety: Pain with neurovascular changes is a warning sign.
✘ Constipation: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The 5 Ps of neurovascular compromise in a limb are', '["Pus, Pressure, Puffiness, Pyrexia and Pain", "Pallor, Pus, Plaster, Pin and Pain", "Pulse, Pressure, Posture, Position and Pain", "Pain, Pallor, Pulselessness, Paraesthesia and Paralysis"]'::jsonb, 3, '✔ Pain, Pallor, Pulselessness, Paraesthesia and Paralysis: Check these regularly after a cast or fracture.

Why the other options are wrong:
✘ Pus, Pressure, Puffiness, Pyrexia and Pain: This is not the recognised list.
✘ Pulse, Pressure, Posture, Position and Pain: This is not the recognised list.
✘ Pallor, Pus, Plaster, Pin and Pain: This is not the recognised list.'),
('GNS 122–320 · Medical-Surgical Nursing', 'While a new plaster of Paris cast is drying, the nurse should', '["Rest it on a hard edge", "Dry it with a hot hairdryer", "Leave it uncovered, support it on pillows and handle it with the palms, not fingertips", "Cover it with blankets to dry faster"]'::jsonb, 2, '✔ Leave it uncovered, support it on pillows and handle it with the palms, not fingertips: Fingertips leave dents that become pressure points.

Why the other options are wrong:
✘ Cover it with blankets to dry faster: Covering traps heat and slows drying.
✘ Dry it with a hot hairdryer: Heat can burn the skin under the cast.
✘ Rest it on a hard edge: This dents the cast.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The skin under a cast itches. The patient should be told to', '["Pour water inside the cast", "Not push anything inside the cast; tapping or cool air may help", "Use a knitting needle to scratch", "Cut the cast off at home"]'::jsonb, 1, '✔ Not push anything inside the cast; tapping or cool air may help: Objects scratch the skin and cause infection or get lost in the cast.

Why the other options are wrong:
✘ Use a knitting needle to scratch: This can break the skin and cause infection.
✘ Pour water inside the cast: Wetting plaster softens it and macerates skin.
✘ Cut the cast off at home: Only staff should remove casts.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main purpose of skin or skeletal traction is to', '["Increase muscle spasm", "Allow the weights to rest on the floor", "Reduce and immobilise a fracture, relieve muscle spasm and correct deformity", "Replace surgery in all cases"]'::jsonb, 2, '✔ Reduce and immobilise a fracture, relieve muscle spasm and correct deformity: A steady pull maintains alignment.

Why the other options are wrong:
✘ Increase muscle spasm: Traction reduces spasm.
✘ Replace surgery in all cases: Some fractures need surgery.
✘ Allow the weights to rest on the floor: Weights must hang freely.'),
('GNS 122–320 · Medical-Surgical Nursing', 'For a patient in traction, the nurse should ensure that', '["The patient slides to the end of the bed", "Weights rest on the bed", "Weights hang freely, ropes run in the pulleys and counter-traction is maintained", "Weights are removed for bed-making"]'::jsonb, 2, '✔ Weights hang freely, ropes run in the pulleys and counter-traction is maintained: Otherwise the pull is lost.

Why the other options are wrong:
✘ Weights rest on the bed: This removes the traction force.
✘ Weights are removed for bed-making: Traction must stay continuous unless ordered.
✘ The patient slides to the end of the bed: This loses counter-traction.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A pin-site infection in skeletal traction is shown by', '["Normal temperature and no discharge", "Redness, swelling, pus and pain around the pin", "A dry, clean, painless site", "Slight serous ooze in the first days"]'::jsonb, 1, '✔ Redness, swelling, pus and pain around the pin: Pin sites need regular cleaning and observation.

Why the other options are wrong:
✘ A dry, clean, painless site: This is normal.
✘ Slight serous ooze in the first days: A little clear ooze is common early.
✘ Normal temperature and no discharge: This suggests no infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A serious complication of a long-bone (femur) fracture in the first days is', '["Fat embolism, causing breathlessness, confusion and a petechial rash", "Cataract", "Hair loss", "Increased appetite"]'::jsonb, 0, '✔ Fat embolism, causing breathlessness, confusion and a petechial rash: Fat globules enter the circulation and lodge in the lungs and brain.

Why the other options are wrong:
✘ Cataract: This is unrelated.
✘ Hair loss: This is unrelated.
✘ Increased appetite: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Osteomyelitis is', '["Softening of bone from vitamin D deficiency", "A benign bone tumour", "Infection of bone, most often by Staphylococcus aureus", "Inflammation of joints by uric acid"]'::jsonb, 2, '✔ Infection of bone, most often by Staphylococcus aureus: It may follow blood-borne spread in children or open fractures in adults.

Why the other options are wrong:
✘ Inflammation of joints by uric acid: That is gout.
✘ Softening of bone from vitamin D deficiency: That is osteomalacia or rickets.
✘ A benign bone tumour: That is not osteomyelitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Osteoporosis is best described as', '["Reduced bone mass, so bones fracture easily", "Joint inflammation", "Excess calcium in bone", "Bone infection"]'::jsonb, 0, '✔ Reduced bone mass, so bones fracture easily: It is common after menopause; weight-bearing exercise, calcium and vitamin D help prevent it.

Why the other options are wrong:
✘ Bone infection: That is osteomyelitis.
✘ Excess calcium in bone: Bone mass is reduced.
✘ Joint inflammation: That is arthritis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Rickets in children is caused by deficiency of', '["Vitamin D (and sunlight)", "Vitamin A", "Vitamin C", "Vitamin B1"]'::jsonb, 0, '✔ Vitamin D (and sunlight): Poor mineralisation of growing bones causes bowed legs, swollen wrists and delayed fontanelle closure.

Why the other options are wrong:
✘ Vitamin A: This causes eye problems.
✘ Vitamin C: This causes scurvy.
✘ Vitamin B1: This causes beriberi.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Gout is caused by', '["Deposition of uric acid crystals in joints", "Infection of bone", "Low uric acid levels", "Vitamin D deficiency"]'::jsonb, 0, '✔ Deposition of uric acid crystals in joints: It classically affects the big toe; avoid high-purine foods and alcohol.

Why the other options are wrong:
✘ Vitamin D deficiency: This causes rickets.
✘ Infection of bone: That is osteomyelitis.
✘ Low uric acid levels: Gout is due to high uric acid.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Rheumatoid arthritis typically affects', '["Small joints of the hands and feet symmetrically, with morning stiffness lasting over an hour", "The skull bones", "Only the big toe suddenly", "Only one large weight-bearing joint"]'::jsonb, 0, '✔ Small joints of the hands and feet symmetrically, with morning stiffness lasting over an hour: It is an autoimmune disease of the synovium.

Why the other options are wrong:
✘ Only one large weight-bearing joint: That is more like osteoarthritis.
✘ Only the big toe suddenly: That suggests gout.
✘ The skull bones: These are not synovial joints.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Osteoarthritis is mainly due to', '["Bacterial infection", "Autoimmune attack on synovium", "Wear and degeneration of articular cartilage with age and joint stress", "Uric acid crystals"]'::jsonb, 2, '✔ Wear and degeneration of articular cartilage with age and joint stress: It affects weight-bearing joints like knees and hips.

Why the other options are wrong:
✘ Autoimmune attack on synovium: That is rheumatoid arthritis.
✘ Uric acid crystals: That is gout.
✘ Bacterial infection: That is septic arthritis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Crutch walking: the patient''s weight should be taken on the', '["Hands and wrists, not the axillae", "Head", "Injured leg fully", "Axillae"]'::jsonb, 0, '✔ Hands and wrists, not the axillae: Pressure in the armpit can damage the radial nerve (crutch palsy).

Why the other options are wrong:
✘ Axillae: This can cause nerve damage.
✘ Head: This is not how crutches work.
✘ Injured leg fully: Crutches are used to keep weight off it.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Burns are classified as full thickness when', '["All skin layers are destroyed, the area is painless, leathery and white or charred", "The skin peels after sunburn", "Blisters form and the area is very painful", "Only the epidermis is red and painful"]'::jsonb, 0, '✔ All skin layers are destroyed, the area is painless, leathery and white or charred: Nerve endings are destroyed; these usually need grafting.

Why the other options are wrong:
✘ Only the epidermis is red and painful: That is superficial (first degree).
✘ Blisters form and the area is very painful: That is partial thickness.
✘ The skin peels after sunburn: That is superficial.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In an adult, the rule of nines gives the whole of one arm as', '["36%", "18%", "9%", "1%"]'::jsonb, 2, '✔ 9%: Each arm is 9%, each leg 18%, front and back of trunk 18% each, head 9% and perineum 1%.

Why the other options are wrong:
✘ 18%: That is each leg or each side of the trunk.
✘ 1%: That is the perineum.
✘ 36%: That is both legs together.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The palm of the patient''s hand, including the fingers, represents about', '["9% of body surface area", "1% of body surface area", "0.1% of body surface area", "18% of body surface area"]'::jsonb, 1, '✔ 1% of body surface area: This is useful for estimating small or scattered burns.

Why the other options are wrong:
✘ 9% of body surface area: That is one arm.
✘ 18% of body surface area: That is one leg.
✘ 0.1% of body surface area: This underestimates.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main danger in the first 24–48 hours after major burns is', '["Hypovolaemic shock from plasma loss", "Keloid formation", "Hair loss", "Contractures"]'::jsonb, 0, '✔ Hypovolaemic shock from plasma loss: Fluid leaks from damaged capillaries; large-volume IV fluid replacement is needed.

Why the other options are wrong:
✘ Keloid formation: This is a late complication.
✘ Contractures: These are late complications.
✘ Hair loss: This is not a main early danger.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The Parkland formula for burn fluid resuscitation is', '["4 mL × body weight (kg) × % burn, with half given in the first 8 hours from the time of the burn", "10 mL × weight in the first hour only", "4 mL × weight × % burn, all given in the first hour", "1 mL × weight × % burn all in 1 hour"]'::jsonb, 0, '✔ 4 mL × body weight (kg) × % burn, with half given in the first 8 hours from the time of the burn: The rest is given over the next 16 hours; adjust to urine output.

Why the other options are wrong:
✘ 1 mL × weight × % burn all in 1 hour: This is incorrect.
✘ 10 mL × weight in the first hour only: This is not the formula.
✘ 4 mL × weight × % burn, all given in the first hour: The volume is spread over 24 hours.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The best guide to adequate fluid resuscitation in burns is', '["Hair growth", "Urine output of about 0.5–1 mL/kg/hour in adults", "The colour of the burn", "The patient''s appetite"]'::jsonb, 1, '✔ Urine output of about 0.5–1 mL/kg/hour in adults: Hourly urine via catheter shows kidney perfusion.

Why the other options are wrong:
✘ The patient''s appetite: This is not a reliable guide.
✘ The colour of the burn: This does not show fluid status.
✘ Hair growth: This is irrelevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient burned in an enclosed room with singed nasal hair and hoarse voice is at risk of', '["Hypoglycaemia only", "Cataract", "Fracture", "Inhalation injury and airway oedema needing early airway protection"]'::jsonb, 3, '✔ Inhalation injury and airway oedema needing early airway protection: Swelling can rapidly block the airway; call for senior help early.

Why the other options are wrong:
✘ Hypoglycaemia only: The airway is the priority.
✘ Fracture: This is not suggested.
✘ Cataract: This is not the risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'First aid for a thermal burn is to', '["Cool the burn with cool running water for about 20 minutes, then cover with cling film or a clean dressing", "Apply ice for an hour", "Burst all blisters immediately", "Apply butter, oil or toothpaste"]'::jsonb, 0, '✔ Cool the burn with cool running water for about 20 minutes, then cover with cling film or a clean dressing: Cooling limits tissue damage and pain.

Why the other options are wrong:
✘ Apply butter, oil or toothpaste: These trap heat and introduce infection.
✘ Apply ice for an hour: Ice causes further injury and hypothermia.
✘ Burst all blisters immediately: Blisters protect the wound.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A late complication of deep burns over joints is', '["Diabetes", "Hypovolaemic shock", "Inhalation injury", "Contractures"]'::jsonb, 3, '✔ Contractures: Scar tissue shortens; splinting, positioning and physiotherapy prevent them.

Why the other options are wrong:
✘ Hypovolaemic shock: This is early.
✘ Inhalation injury: This is early.
✘ Diabetes: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The scalp layers, from outside in, are remembered as SCALP:', '["Skin, Cartilage, Artery, Lymph and Periosteum", "Sebum, Collagen, Adipose, Lipid and Pigment", "Skin, Connective tissue, Aponeurosis, Loose areolar tissue and Pericranium", "Skull, Cortex, Arachnoid, Lobe and Pia"]'::jsonb, 2, '✔ Skin, Connective tissue, Aponeurosis, Loose areolar tissue and Pericranium: Scalp wounds bleed heavily because vessels in the connective tissue cannot contract.

Why the other options are wrong:
✘ Skull, Cortex, Arachnoid, Lobe and Pia: These are not scalp layers.
✘ Skin, Cartilage, Artery, Lymph and Periosteum: This is incorrect.
✘ Sebum, Collagen, Adipose, Lipid and Pigment: This is incorrect.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The Glasgow Coma Scale assesses', '["Pulse, blood pressure and temperature", "Eye opening, verbal response and motor response", "Reflexes only", "Pupil size only"]'::jsonb, 1, '✔ Eye opening, verbal response and motor response: Scores range from 3 to 15; 8 or less usually means the airway needs protecting.

Why the other options are wrong:
✘ Pulse, blood pressure and temperature: These are vital signs.
✘ Reflexes only: Reflexes are not part of the GCS.
✘ Pupil size only: Pupils are assessed separately.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The lowest possible Glasgow Coma Scale score is', '["1", "5", "3", "0"]'::jsonb, 2, '✔ 3: The minimum is 1 for each of the three components.

Why the other options are wrong:
✘ 0: Each component scores at least 1.
✘ 1: The total minimum is 3.
✘ 5: This is not the minimum.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A late sign of raised intracranial pressure is', '["Cushing''s triad of rising blood pressure, slowing pulse and irregular breathing", "Small reactive pupils on both sides", "Improved level of consciousness", "Rising pulse and falling blood pressure"]'::jsonb, 0, '✔ Cushing''s triad of rising blood pressure, slowing pulse and irregular breathing: This shows brainstem compression and needs urgent action.

Why the other options are wrong:
✘ Rising pulse and falling blood pressure: This suggests shock.
✘ Improved level of consciousness: Consciousness falls with raised ICP.
✘ Small reactive pupils on both sides: A fixed dilated pupil is the ominous sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'To help reduce raised intracranial pressure, the nurse should', '["Encourage coughing and straining", "Nurse the patient with the head raised about 30 degrees and neck straight", "Flex the neck sharply", "Nurse the patient head down"]'::jsonb, 1, '✔ Nurse the patient with the head raised about 30 degrees and neck straight: This promotes venous drainage from the brain.

Why the other options are wrong:
✘ Nurse the patient head down: This increases ICP.
✘ Flex the neck sharply: Neck flexion obstructs venous drainage.
✘ Encourage coughing and straining: These raise ICP.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cause of stroke is', '["Ischaemia from thrombosis or embolism", "Hypoglycaemia", "Brain tumour", "Meningitis"]'::jsonb, 0, '✔ Ischaemia from thrombosis or embolism: About 80% of strokes are ischaemic; haemorrhage is less common.

Why the other options are wrong:
✘ Brain tumour: Tumours can mimic stroke but are not the commonest cause.
✘ Meningitis: This is an infection.
✘ Hypoglycaemia: This can mimic stroke but is not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most important risk factor for stroke is', '["Hypertension", "Short stature", "Breastfeeding", "Low blood pressure"]'::jsonb, 0, '✔ Hypertension: Controlling blood pressure greatly reduces stroke risk.

Why the other options are wrong:
✘ Low blood pressure: Hypotension is not the main risk factor.
✘ Breastfeeding: This is not a risk factor.
✘ Short stature: This is not a risk factor.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A stroke affecting the left cerebral hemisphere usually causes', '["Weakness of both legs only", "No neurological deficit", "Right-sided weakness and, in most people, speech problems (aphasia)", "Left-sided weakness only"]'::jsonb, 2, '✔ Right-sided weakness and, in most people, speech problems (aphasia): Motor pathways cross, and the language centres are usually on the left.

Why the other options are wrong:
✘ Left-sided weakness only: The left brain controls the right side.
✘ Weakness of both legs only: That suggests spinal cord injury.
✘ No neurological deficit: Stroke causes deficit.'),
('GNS 122–320 · Medical-Surgical Nursing', 'To prevent foot drop in a bedridden stroke patient, the nurse should', '["Let the foot point downwards all day", "Use a foot board or splint to keep the foot at a right angle and do passive exercises", "Avoid moving the limbs", "Use heavy tight blankets on the feet"]'::jsonb, 1, '✔ Use a foot board or splint to keep the foot at a right angle and do passive exercises: This prevents shortening of the calf muscles.

Why the other options are wrong:
✘ Let the foot point downwards all day: This causes foot drop.
✘ Use heavy tight blankets on the feet: Heavy bedclothes push the feet into plantar flexion.
✘ Avoid moving the limbs: Immobility causes contractures.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before feeding a stroke patient by mouth, the nurse should check', '["Only the hair condition", "The swallowing ability with a swallow screen", "Only the blood pressure", "Only the pupils"]'::jsonb, 1, '✔ The swallowing ability with a swallow screen: Unsafe swallowing risks aspiration pneumonia.

Why the other options are wrong:
✘ Only the blood pressure: Swallowing must be assessed.
✘ Only the hair condition: This is unrelated.
✘ Only the pupils: Swallowing assessment is needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Classic signs of meningitis include', '["Polyuria and polydipsia", "Hypothermia and bradycardia only", "Fever, headache, neck stiffness, photophobia and a positive Kernig sign", "Itching and jaundice"]'::jsonb, 2, '✔ Fever, headache, neck stiffness, photophobia and a positive Kernig sign: A non-blanching rash suggests meningococcal septicaemia.

Why the other options are wrong:
✘ Hypothermia and bradycardia only: These are not classic.
✘ Itching and jaundice: These suggest liver disease.
✘ Polyuria and polydipsia: These suggest diabetes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The investigation that confirms meningitis is', '["ECG", "Lumbar puncture with CSF examination", "Chest X-ray", "Urine dipstick"]'::jsonb, 1, '✔ Lumbar puncture with CSF examination: CSF shows cells, protein, glucose and organisms.

Why the other options are wrong:
✘ Chest X-ray: This does not diagnose meningitis.
✘ ECG: This is a heart test.
✘ Urine dipstick: This does not diagnose meningitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a lumbar puncture, the patient is traditionally advised to', '["Lie flat for a period and drink fluids to reduce headache", "Run immediately", "Lie head down for 24 hours", "Restrict fluids completely"]'::jsonb, 0, '✔ Lie flat for a period and drink fluids to reduce headache: CSF leak causes post-dural headache; fluids help replace CSF.

Why the other options are wrong:
✘ Run immediately: This may worsen headache.
✘ Restrict fluids completely: Fluids help prevent headache.
✘ Lie head down for 24 hours: This is not required.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Status epilepticus is', '["A single brief seizure with full recovery", "Fainting from standing too long", "Sleepiness after a seizure", "A seizure lasting more than 5 minutes, or repeated seizures without recovery in between"]'::jsonb, 3, '✔ A seizure lasting more than 5 minutes, or repeated seizures without recovery in between: It is an emergency needing benzodiazepines and airway support.

Why the other options are wrong:
✘ A single brief seizure with full recovery: This is not status.
✘ Fainting from standing too long: That is syncope.
✘ Sleepiness after a seizure: That is the post-ictal phase.'),
('GNS 122–320 · Medical-Surgical Nursing', 'During a tonic–clonic seizure, the nurse should', '["Protect the head, move dangerous objects away, time the seizure and place in recovery position when jerking stops", "Hold the limbs down firmly", "Pour water into the mouth", "Put a spoon between the teeth"]'::jsonb, 0, '✔ Protect the head, move dangerous objects away, time the seizure and place in recovery position when jerking stops: These prevent injury and protect the airway.

Why the other options are wrong:
✘ Put a spoon between the teeth: This breaks teeth and can block the airway.
✘ Hold the limbs down firmly: Restraint can cause fractures.
✘ Pour water into the mouth: This risks aspiration.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A first-line drug to stop a prolonged seizure is', '["Insulin", "Diazepam (rectal or IV) or lorazepam/midazolam", "Digoxin", "Paracetamol"]'::jsonb, 1, '✔ Diazepam (rectal or IV) or lorazepam/midazolam: Benzodiazepines quickly stop seizure activity.

Why the other options are wrong:
✘ Paracetamol: This treats fever, not seizures.
✘ Insulin: This treats hyperglycaemia.
✘ Digoxin: This is a heart drug.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Phenytoin long-term may cause', '["Lowered blood sugar dangerously", "Hair loss and weight loss only", "Gum overgrowth (gingival hyperplasia), hairiness and ataxia", "Improved vision"]'::jsonb, 2, '✔ Gum overgrowth (gingival hyperplasia), hairiness and ataxia: Good oral hygiene helps reduce gum problems.

Why the other options are wrong:
✘ Hair loss and weight loss only: These are not typical phenytoin effects.
✘ Improved vision: This is not an effect.
✘ Lowered blood sugar dangerously: This is not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Parkinson disease is associated with', '["Vitamin A deficiency", "Excess dopamine", "Infection of the meninges", "Loss of dopamine-producing cells, causing tremor at rest, rigidity and slowness of movement"]'::jsonb, 3, '✔ Loss of dopamine-producing cells, causing tremor at rest, rigidity and slowness of movement: Levodopa replaces dopamine.

Why the other options are wrong:
✘ Excess dopamine: There is too little dopamine.
✘ Infection of the meninges: That is meningitis.
✘ Vitamin A deficiency: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a spinal cord injury at the cervical level may develop', '["No weakness at all", "Quadriplegia (tetraplegia) and breathing difficulty", "Hemiplegia of one side", "Paraplegia affecting the legs only"]'::jsonb, 1, '✔ Quadriplegia (tetraplegia) and breathing difficulty: High injuries affect all four limbs and possibly the diaphragm (C3–C5).

Why the other options are wrong:
✘ Paraplegia affecting the legs only: That is a thoracic or lumbar injury.
✘ Hemiplegia of one side: That suggests a brain lesion.
✘ No weakness at all: Cord injury causes weakness.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When moving a patient with a suspected spinal injury, the nurse should', '["Let the patient walk to the ambulance", "Sit the patient up quickly", "Bend the neck to check for pain", "Log-roll the patient with the head, neck and trunk kept in line"]'::jsonb, 3, '✔ Log-roll the patient with the head, neck and trunk kept in line: This prevents further cord damage.

Why the other options are wrong:
✘ Sit the patient up quickly: This can worsen cord injury.
✘ Bend the neck to check for pain: This is dangerous.
✘ Let the patient walk to the ambulance: This is unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Autonomic dysreflexia in a patient with high spinal injury is commonly triggered by', '["Low blood pressure from bleeding", "Eating breakfast", "Normal sleep", "A full bladder or constipation"]'::jsonb, 3, '✔ A full bladder or constipation: Stimulus below the lesion causes dangerous hypertension; empty the bladder or bowel and sit the patient up.

Why the other options are wrong:
✘ Low blood pressure from bleeding: This is not the trigger.
✘ Eating breakfast: This is not a trigger.
✘ Normal sleep: This is not a trigger.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Tetanus is caused by', '["Excess sugar", "Vitamin deficiency", "Clostridium tetani toxin entering through a dirty wound", "A virus spread by mosquitoes"]'::jsonb, 2, '✔ Clostridium tetani toxin entering through a dirty wound: The toxin causes muscle spasm, trismus (lockjaw) and risus sardonicus.

Why the other options are wrong:
✘ A virus spread by mosquitoes: This is not the cause.
✘ Vitamin deficiency: This is not the cause.
✘ Excess sugar: This is unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with tetanus should be nursed', '["In a bright, noisy ward near the door", "With frequent unnecessary stimulation", "In a quiet, dim room with minimal handling", "Without any sedation"]'::jsonb, 2, '✔ In a quiet, dim room with minimal handling: Noise, light and touch trigger painful spasms.

Why the other options are wrong:
✘ In a bright, noisy ward near the door: This triggers spasms.
✘ With frequent unnecessary stimulation: This triggers spasms.
✘ Without any sedation: Sedation and muscle relaxants are often needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Herpes zoster (shingles) is caused by', '["A new bacterial infection", "Fungal infection", "Scabies mites", "Reactivation of varicella-zoster virus in a nerve root"]'::jsonb, 3, '✔ Reactivation of varicella-zoster virus in a nerve root: It causes a painful band-like vesicular rash on one side of the body.

Why the other options are wrong:
✘ A new bacterial infection: It is viral.
✘ Scabies mites: That is scabies.
✘ Fungal infection: That is tinea.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Scabies presents with', '["Fever and neck stiffness", "Yellow skin", "Intense itching worse at night and burrows between the fingers and on the wrists", "Painless ulcer on the genitals"]'::jsonb, 2, '✔ Intense itching worse at night and burrows between the fingers and on the wrists: The mite burrows in the skin; treat all close contacts at the same time.

Why the other options are wrong:
✘ Painless ulcer on the genitals: That suggests syphilis.
✘ Fever and neck stiffness: These suggest meningitis.
✘ Yellow skin: That is jaundice.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The early sign of a pressure sore is', '["A deep cavity exposing bone", "Non-blanching redness of intact skin over a bony area", "A black eschar", "Shiny normal skin"]'::jsonb, 1, '✔ Non-blanching redness of intact skin over a bony area: This is stage 1; relieving pressure now prevents breakdown.

Why the other options are wrong:
✘ A deep cavity exposing bone: That is stage 4.
✘ A black eschar: That is a deep, unstageable sore.
✘ Shiny normal skin: This is normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most effective way to prevent pressure sores in a bedridden patient is', '["Leaving the patient on one side for 12 hours", "Massaging red areas vigorously", "Regular repositioning, a pressure-relieving mattress, good nutrition and keeping skin clean and dry", "Using a rubber ring cushion"]'::jsonb, 2, '✔ Regular repositioning, a pressure-relieving mattress, good nutrition and keeping skin clean and dry: These reduce pressure, shear and moisture.

Why the other options are wrong:
✘ Massaging red areas vigorously: This damages tissue further.
✘ Using a rubber ring cushion: Rings cause pressure around the edge.
✘ Leaving the patient on one side for 12 hours: Prolonged pressure causes sores.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Keloid is', '["A type of skin infection", "A burn blister", "A malignant skin tumour", "An overgrowth of scar tissue beyond the edges of the original wound"]'::jsonb, 3, '✔ An overgrowth of scar tissue beyond the edges of the original wound: It is more common in people with darker skin.

Why the other options are wrong:
✘ A type of skin infection: It is not infection.
✘ A malignant skin tumour: It is benign.
✘ A burn blister: It is a scar.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Primary health care was adopted as the strategy for ''Health for All'' at the conference held in', '["Ottawa in 1986", "Bamako in 1987", "Geneva in 1948", "Alma-Ata in 1978"]'::jsonb, 3, '✔ Alma-Ata in 1978: The Alma-Ata Declaration defined PHC as essential, accessible, affordable care with community participation.

Why the other options are wrong:
✘ Geneva in 1948: 1948 is when WHO was founded.
✘ Bamako in 1987: The Bamako Initiative dealt with drug revolving funds.
✘ Ottawa in 1986: The Ottawa Charter dealt with health promotion.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A key principle of primary health care is', '["Only hospital-based care", "Care only for the rich", "Expensive high technology for all", "Community participation"]'::jsonb, 3, '✔ Community participation: Communities take part in planning, running and evaluating their own health services.

Why the other options are wrong:
✘ Only hospital-based care: PHC is community-based.
✘ Care only for the rich: PHC is for everyone.
✘ Expensive high technology for all: PHC uses appropriate, affordable technology.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is one of the components (elements) of primary health care?', '["Provision of safe water and basic sanitation", "Heart transplantation", "Space research", "Cosmetic surgery"]'::jsonb, 0, '✔ Provision of safe water and basic sanitation: The elements include health education, food and nutrition, water and sanitation, MCH and family planning, immunisation, endemic disease control, treatment of common illness and essential drugs.

Why the other options are wrong:
✘ Heart transplantation: This is tertiary care.
✘ Cosmetic surgery: This is not a PHC element.
✘ Space research: This is unrelated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Bamako Initiative was mainly concerned with', '["Eradicating smallpox", "Community financing and a revolving fund for essential drugs", "Building teaching hospitals", "Training surgeons"]'::jsonb, 1, '✔ Community financing and a revolving fund for essential drugs: It aimed to make essential drugs available in PHC facilities.

Why the other options are wrong:
✘ Eradicating smallpox: Smallpox was eradicated in 1980 through a separate WHO programme.
✘ Building teaching hospitals: This was not its aim.
✘ Training surgeons: This was not its aim.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Primary prevention of disease means', '["Early diagnosis by screening", "Rehabilitation after a stroke", "Treating complications", "Preventing the disease from occurring, for example by immunisation"]'::jsonb, 3, '✔ Preventing the disease from occurring, for example by immunisation: Health promotion and specific protection are primary prevention.

Why the other options are wrong:
✘ Early diagnosis by screening: That is secondary prevention.
✘ Rehabilitation after a stroke: That is tertiary prevention.
✘ Treating complications: That is tertiary prevention.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Screening for cervical cancer is an example of', '["Primary prevention", "Rehabilitation", "Tertiary prevention", "Secondary prevention"]'::jsonb, 3, '✔ Secondary prevention: It detects disease early, before symptoms, so it can be treated.

Why the other options are wrong:
✘ Primary prevention: Primary prevention stops disease occurring.
✘ Tertiary prevention: Tertiary limits disability from established disease.
✘ Rehabilitation: Rehabilitation is tertiary.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Physiotherapy after an amputation is an example of', '["Primary prevention", "Tertiary prevention", "Immunisation", "Secondary prevention"]'::jsonb, 1, '✔ Tertiary prevention: It limits disability and restores function after disease.

Why the other options are wrong:
✘ Primary prevention: This prevents disease occurrence.
✘ Secondary prevention: This is early detection.
✘ Immunisation: This is primary prevention.'),
('GNS 123–313 · Primary Health Care & Community Health', 'BCG vaccine protects against', '["Tetanus", "Polio", "Measles", "Severe forms of tuberculosis in children, such as TB meningitis"]'::jsonb, 3, '✔ Severe forms of tuberculosis in children, such as TB meningitis: It is given at birth intradermally on the left upper arm.

Why the other options are wrong:
✘ Measles: Measles has its own vaccine.
✘ Polio: OPV and IPV protect against polio.
✘ Tetanus: Tetanus toxoid protects against tetanus.'),
('GNS 123–313 · Primary Health Care & Community Health', 'BCG is given by the', '["Oral route", "Intradermal route", "Intramuscular route", "Intravenous route"]'::jsonb, 1, '✔ Intradermal route: A small bleb forms, followed weeks later by a papule and a small scar.

Why the other options are wrong:
✘ Intramuscular route: This is used for pentavalent and other vaccines.
✘ Oral route: This is used for OPV and rotavirus.
✘ Intravenous route: Vaccines are not given IV.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Measles vaccine is given in Nigeria at', '["6 weeks", "Birth", "9 months (with a second dose at 15 months)", "5 years only"]'::jsonb, 2, '✔ 9 months (with a second dose at 15 months): Maternal antibody may block the vaccine if given earlier.

Why the other options are wrong:
✘ Birth: Maternal antibodies would neutralise it.
✘ 6 weeks: This is too early.
✘ 5 years only: This leaves young children unprotected.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The ''cold chain'' refers to', '["Keeping patients cool with fans", "Freezing all vaccines solid", "Storing food in a refrigerator", "Keeping vaccines at the correct temperature from manufacture to the point of use"]'::jsonb, 3, '✔ Keeping vaccines at the correct temperature from manufacture to the point of use: Most vaccines are kept at +2 to +8 °C; heat or freezing destroys potency.

Why the other options are wrong:
✘ Keeping patients cool with fans: This is unrelated.
✘ Storing food in a refrigerator: This is not the cold chain in immunisation.
✘ Freezing all vaccines solid: Some vaccines, such as pentavalent and TT, are damaged by freezing.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The shake test is used to check whether', '["Water is safe to drink", "Blood is compatible", "A freeze-sensitive vaccine has been damaged by freezing", "A child is dehydrated"]'::jsonb, 2, '✔ A freeze-sensitive vaccine has been damaged by freezing: A frozen vaccine sediments faster than a control.

Why the other options are wrong:
✘ A child is dehydrated: This is unrelated.
✘ Water is safe to drink: This is unrelated.
✘ Blood is compatible: This is unrelated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The vaccine vial monitor (VVM) shows that a vaccine should not be used when', '["The vial is cold", "The inner square is lighter than the outer circle", "The inner square is the same colour as or darker than the outer circle", "The label is printed"]'::jsonb, 2, '✔ The inner square is the same colour as or darker than the outer circle: This means cumulative heat exposure has passed the safe limit.

Why the other options are wrong:
✘ The inner square is lighter than the outer circle: This means the vaccine is fine.
✘ The vial is cold: Cold is correct storage.
✘ The label is printed: This is irrelevant.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A true contraindication to further doses of a vaccine is', '["Being breastfed", "Mild cold without fever", "A severe allergic (anaphylactic) reaction to a previous dose", "Malnutrition"]'::jsonb, 2, '✔ A severe allergic (anaphylactic) reaction to a previous dose: Minor illness, mild fever or malnutrition are not contraindications.

Why the other options are wrong:
✘ Mild cold without fever: This is not a contraindication.
✘ Malnutrition: Malnourished children should be vaccinated.
✘ Being breastfed: This is not a contraindication.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Oral rehydration solution is used mainly to', '["Replace blood loss", "Prevent and treat dehydration from diarrhoea", "Treat malaria", "Stop diarrhoea immediately"]'::jsonb, 1, '✔ Prevent and treat dehydration from diarrhoea: Glucose helps sodium and water absorption in the gut.

Why the other options are wrong:
✘ Stop diarrhoea immediately: ORS replaces losses; it does not stop diarrhoea.
✘ Treat malaria: This is unrelated.
✘ Replace blood loss: Blood loss needs blood or IV fluids.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Zinc is given with ORS in childhood diarrhoea for', '["10–14 days, to reduce severity and future episodes", "Life", "One day only", "Never with ORS"]'::jsonb, 0, '✔ 10–14 days, to reduce severity and future episodes: WHO and UNICEF recommend zinc for all children with diarrhoea.

Why the other options are wrong:
✘ One day only: The full course is 10–14 days.
✘ Life: It is a short course.
✘ Never with ORS: They are given together.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The mode of transmission of cholera is', '["Mosquito bite", "Droplets from coughing", "Sexual contact", "Faeco-oral, through contaminated water and food"]'::jsonb, 3, '✔ Faeco-oral, through contaminated water and food: Safe water, sanitation and hand-washing prevent it.

Why the other options are wrong:
✘ Mosquito bite: This spreads malaria and others.
✘ Sexual contact: This is not the main route.
✘ Droplets from coughing: This spreads respiratory infections.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The typical stool of cholera is described as', '["Profuse, watery ''rice-water'' stools", "Hard pellet stools", "Pale clay-coloured stools", "Black tarry stools"]'::jsonb, 0, '✔ Profuse, watery ''rice-water'' stools: Massive fluid loss causes rapid dehydration and death if not replaced.

Why the other options are wrong:
✘ Black tarry stools: This suggests upper GI bleeding.
✘ Pale clay-coloured stools: This suggests obstructive jaundice.
✘ Hard pellet stools: This suggests constipation.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The vector of malaria is the', '["Culex mosquito", "Male Anopheles mosquito", "Aedes mosquito", "Female Anopheles mosquito"]'::jsonb, 3, '✔ Female Anopheles mosquito: Only the female bites to obtain blood for its eggs.

Why the other options are wrong:
✘ Male Anopheles mosquito: Males feed on plant juices.
✘ Aedes mosquito: Aedes spreads yellow fever, dengue and Zika.
✘ Culex mosquito: Culex spreads filariasis.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The most effective personal protection against malaria is', '["Wearing sunglasses", "Sleeping under a long-lasting insecticide-treated net", "Eating bitter leaves daily", "Drinking boiled water"]'::jsonb, 1, '✔ Sleeping under a long-lasting insecticide-treated net: ITNs reduce bites and malaria deaths, especially in children and pregnant women.

Why the other options are wrong:
✘ Wearing sunglasses: This does not prevent bites.
✘ Drinking boiled water: This prevents waterborne disease, not malaria.
✘ Eating bitter leaves daily: This is not proven protection.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Yellow fever is spread by', '["The Anopheles mosquito", "Tsetse fly", "The Aedes aegypti mosquito", "Sandfly"]'::jsonb, 2, '✔ The Aedes aegypti mosquito: A single dose of yellow fever vaccine gives lifelong protection.

Why the other options are wrong:
✘ The Anopheles mosquito: This spreads malaria.
✘ Tsetse fly: This spreads sleeping sickness.
✘ Sandfly: This spreads leishmaniasis.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Lassa fever is spread mainly through', '["Mosquito bites", "Contact with urine or droppings of the multimammate rat (Mastomys)", "Eating well-cooked meat", "Sunlight"]'::jsonb, 1, '✔ Contact with urine or droppings of the multimammate rat (Mastomys): Person-to-person spread through body fluids also occurs, especially in hospitals.

Why the other options are wrong:
✘ Mosquito bites: It is not mosquito-borne.
✘ Eating well-cooked meat: Thorough cooking is not a route.
✘ Sunlight: This is unrelated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'To prevent Lassa fever, the community should be taught to', '["Dry food openly on the roadside", "Keep rats as pets", "Avoid hand washing", "Store food in rodent-proof containers and keep homes free of rats"]'::jsonb, 3, '✔ Store food in rodent-proof containers and keep homes free of rats: Blocking rat contact breaks transmission.

Why the other options are wrong:
✘ Dry food openly on the roadside: Rats contaminate exposed food.
✘ Keep rats as pets: This increases exposure.
✘ Avoid hand washing: Hand hygiene reduces spread.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The agent causing tuberculosis is', '["Staphylococcus aureus", "Vibrio cholerae", "Mycobacterium tuberculosis", "Plasmodium falciparum"]'::jsonb, 2, '✔ Mycobacterium tuberculosis: It is an acid-fast bacillus spread by airborne droplets.

Why the other options are wrong:
✘ Staphylococcus aureus: This causes boils and abscesses.
✘ Plasmodium falciparum: This causes malaria.
✘ Vibrio cholerae: This causes cholera.'),
('GNS 123–313 · Primary Health Care & Community Health', 'DOTS in TB control stands for', '["Doctor-Only Treatment Strategy", "Directly Observed Treatment, Short-course", "Daily Oral Tablets for Sleep", "Drugs On The Shelf"]'::jsonb, 1, '✔ Directly Observed Treatment, Short-course: A health worker watches the patient swallow drugs to ensure adherence and prevent resistance.

Why the other options are wrong:
✘ Daily Oral Tablets for Sleep: This is not the meaning.
✘ Doctor-Only Treatment Strategy: This is not the meaning.
✘ Drugs On The Shelf: This is not the meaning.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Rifampicin may colour body fluids', '["Green", "Blue", "Orange-red (urine, tears, sweat)", "Black"]'::jsonb, 2, '✔ Orange-red (urine, tears, sweat): Warn the patient this is harmless; it can stain contact lenses.

Why the other options are wrong:
✘ Green: This is not typical.
✘ Blue: This is not typical.
✘ Black: This is not typical.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Isoniazid can cause peripheral neuropathy, which is prevented by giving', '["Pyridoxine (vitamin B6)", "Vitamin K", "Vitamin C", "Iron"]'::jsonb, 0, '✔ Pyridoxine (vitamin B6): Isoniazid interferes with B6 metabolism.

Why the other options are wrong:
✘ Vitamin C: This does not prevent it.
✘ Iron: This does not prevent it.
✘ Vitamin K: This is for clotting.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Leprosy is caused by', '["Mycobacterium leprae", "Mycobacterium tuberculosis", "Treponema pallidum", "Candida albicans"]'::jsonb, 0, '✔ Mycobacterium leprae: It affects skin and peripheral nerves, causing loss of sensation; it is curable with multidrug therapy.

Why the other options are wrong:
✘ Mycobacterium tuberculosis: This causes TB.
✘ Treponema pallidum: This causes syphilis.
✘ Candida albicans: This causes thrush.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A major cause of disability in leprosy is', '["Loss of sensation leading to unnoticed injuries and deformities", "Hair overgrowth", "Excess sensation causing pain", "Rapid weight gain"]'::jsonb, 0, '✔ Loss of sensation leading to unnoticed injuries and deformities: Teach daily inspection and protection of hands and feet.

Why the other options are wrong:
✘ Excess sensation causing pain: Sensation is lost.
✘ Hair overgrowth: This is not typical.
✘ Rapid weight gain: This is unrelated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Onchocerciasis is controlled in communities by', '["Insulin", "BCG vaccine", "Mass annual distribution of ivermectin", "Chloroquine"]'::jsonb, 2, '✔ Mass annual distribution of ivermectin: Community-directed treatment reduces transmission and blindness.

Why the other options are wrong:
✘ BCG vaccine: BCG is for TB.
✘ Chloroquine: This is an antimalarial.
✘ Insulin: This is for diabetes.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Guinea worm (dracunculiasis) is acquired by', '["Mosquito bites", "Walking barefoot on soil", "Drinking water containing infected water fleas (Cyclops)", "Eating undercooked pork"]'::jsonb, 2, '✔ Drinking water containing infected water fleas (Cyclops): Filtering or boiling drinking water prevents it.

Why the other options are wrong:
✘ Mosquito bites: It is not mosquito-borne.
✘ Walking barefoot on soil: That is hookworm.
✘ Eating undercooked pork: That spreads tapeworm.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Hookworm infection is acquired mainly through', '["Mosquito bites", "Coughing", "Larvae penetrating the skin of bare feet", "Eating raw fish"]'::jsonb, 2, '✔ Larvae penetrating the skin of bare feet: Wearing shoes and using latrines prevent it; it causes iron-deficiency anaemia.

Why the other options are wrong:
✘ Mosquito bites: This is not the route.
✘ Eating raw fish: This is not the route.
✘ Coughing: This is not the route.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Schistosomiasis (bilharzia) is acquired by', '["Eating raw vegetables only", "Breastfeeding", "Mosquito bites", "Contact with fresh water containing cercariae released from snails"]'::jsonb, 3, '✔ Contact with fresh water containing cercariae released from snails: Urinary schistosomiasis causes terminal haematuria.

Why the other options are wrong:
✘ Eating raw vegetables only: This is not the route.
✘ Mosquito bites: This is not the route.
✘ Breastfeeding: This is not the route.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The best method of excreta disposal in a rural community without water supply is', '["A water closet without water", "Throwing faeces into the river", "Open defecation in the bush", "A ventilated improved pit (VIP) latrine"]'::jsonb, 3, '✔ A ventilated improved pit (VIP) latrine: It controls flies and smells and needs no water.

Why the other options are wrong:
✘ Open defecation in the bush: This spreads disease.
✘ A water closet without water: A WC needs water.
✘ Throwing faeces into the river: This contaminates water.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A latrine should be sited at least', '["Directly above a stream", "30 metres from a well or water source, and downhill from it", "2 metres from the well", "Inside the kitchen"]'::jsonb, 1, '✔ 30 metres from a well or water source, and downhill from it: This prevents contamination of drinking water.

Why the other options are wrong:
✘ 2 metres from the well: This is too close.
✘ Inside the kitchen: This is unhygienic.
✘ Directly above a stream: This contaminates water.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The simplest home method to make water safe to drink is', '["Leaving it in the sun for an hour in a dark pot", "Stirring it", "Boiling it for at least one minute (rolling boil)", "Adding sugar"]'::jsonb, 2, '✔ Boiling it for at least one minute (rolling boil): Boiling kills most pathogens.

Why the other options are wrong:
✘ Adding sugar: This does not purify water.
✘ Leaving it in the sun for an hour in a dark pot: Solar disinfection needs clear bottles and several hours.
✘ Stirring it: This does not purify it.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In epidemiology, incidence means', '["The number of new cases in a population over a given period", "The number of deaths", "The number of births", "All existing cases at one time"]'::jsonb, 0, '✔ The number of new cases in a population over a given period: Prevalence is all existing cases at one time.

Why the other options are wrong:
✘ All existing cases at one time: That is prevalence.
✘ The number of deaths: That is mortality.
✘ The number of births: That is natality.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An epidemic is', '["A disease spreading worldwide", "A disease of animals only", "An occurrence of cases clearly above the normal expected level in a community", "A disease always present at a steady level"]'::jsonb, 2, '✔ An occurrence of cases clearly above the normal expected level in a community: An endemic disease is constantly present; a pandemic spreads across countries.

Why the other options are wrong:
✘ A disease always present at a steady level: That is endemic.
✘ A disease spreading worldwide: That is a pandemic.
✘ A disease of animals only: That is an epizootic.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The maternal mortality ratio is expressed per', '["100,000 live births", "10 women", "1,000 live births", "100 deliveries"]'::jsonb, 0, '✔ 100,000 live births: It counts maternal deaths during pregnancy or within 42 days after it ends.

Why the other options are wrong:
✘ 1,000 live births: This is used for infant mortality rate.
✘ 100 deliveries: This is not standard.
✘ 10 women: This is not standard.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The infant mortality rate counts deaths of children under', '["1 year of age per 1,000 live births", "28 days per 1,000 live births", "5 years per 1,000 live births", "1 week per 1,000 births"]'::jsonb, 0, '✔ 1 year of age per 1,000 live births: It is a sensitive indicator of community health.

Why the other options are wrong:
✘ 5 years per 1,000 live births: That is under-5 mortality.
✘ 28 days per 1,000 live births: That is neonatal mortality.
✘ 1 week per 1,000 births: That is early neonatal mortality.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The first step in a community diagnosis is', '["Building a hospital", "Evaluating the programme", "Collecting data about the community (a community survey)", "Starting treatment for everyone"]'::jsonb, 2, '✔ Collecting data about the community (a community survey): Data on population, environment, health problems and resources guide planning.

Why the other options are wrong:
✘ Starting treatment for everyone: Data are needed first.
✘ Building a hospital: This comes after needs are identified.
✘ Evaluating the programme: Evaluation comes last.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A home visit by a community health nurse should begin with', '["Lecturing the family about their failures", "Giving injections immediately", "Introducing oneself and stating the purpose of the visit", "Inspecting the kitchen without permission"]'::jsonb, 2, '✔ Introducing oneself and stating the purpose of the visit: This builds trust and cooperation.

Why the other options are wrong:
✘ Inspecting the kitchen without permission: This is disrespectful.
✘ Giving injections immediately: Assessment comes first.
✘ Lecturing the family about their failures: This damages rapport.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The best method to evaluate a health education talk is to', '["Measure the length of the talk", "Count the number of chairs", "Assume everyone understood", "Ask questions and observe whether the audience changes behaviour"]'::jsonb, 3, '✔ Ask questions and observe whether the audience changes behaviour: Evaluation checks if learning and change occurred.

Why the other options are wrong:
✘ Count the number of chairs: This is irrelevant.
✘ Assume everyone understood: Understanding must be checked.
✘ Measure the length of the talk: This is not evaluation.'),
('GNS 124 · Microbiology & Infection Control', 'The single most important measure to prevent hospital-acquired infection is', '["Closing windows", "Hand hygiene", "Wearing a cap", "Daily antibiotics for all patients"]'::jsonb, 1, '✔ Hand hygiene: Hands carry most cross-infection; wash or rub hands before and after patient contact.

Why the other options are wrong:
✘ Wearing a cap: Caps do little on their own.
✘ Daily antibiotics for all patients: This causes resistance.
✘ Closing windows: This is not the key measure.'),
('GNS 124 · Microbiology & Infection Control', 'Sterilisation is defined as', '["Removing visible dirt only", "The destruction of all microorganisms including bacterial spores", "Reducing bacteria on the skin", "Killing only vegetative bacteria"]'::jsonb, 1, '✔ The destruction of all microorganisms including bacterial spores: Disinfection kills most organisms but not necessarily spores.

Why the other options are wrong:
✘ Removing visible dirt only: That is cleaning.
✘ Killing only vegetative bacteria: That is disinfection.
✘ Reducing bacteria on the skin: That is antisepsis.'),
('GNS 124 · Microbiology & Infection Control', 'The most reliable method of sterilising surgical instruments is', '["Autoclaving (steam under pressure)", "Soaking in water", "Boiling for 5 minutes", "Wiping with spirit"]'::jsonb, 0, '✔ Autoclaving (steam under pressure): Typical cycles are 121 °C for 15 minutes or 134 °C for 3 minutes.

Why the other options are wrong:
✘ Boiling for 5 minutes: Boiling does not kill all spores.
✘ Soaking in water: Water does not sterilise.
✘ Wiping with spirit: Spirit is a disinfectant, not a sterilant.'),
('GNS 124 · Microbiology & Infection Control', 'Hot air oven sterilisation is suitable for', '["Rubber gloves", "Glassware, powders and oils that steam cannot penetrate", "Linen that must be moist", "Plastic catheters"]'::jsonb, 1, '✔ Glassware, powders and oils that steam cannot penetrate: Dry heat needs higher temperatures for longer (e.g. 160 °C for 2 hours).

Why the other options are wrong:
✘ Rubber gloves: These melt or perish.
✘ Plastic catheters: These melt.
✘ Linen that must be moist: Linen is autoclaved.'),
('GNS 124 · Microbiology & Infection Control', 'An antiseptic differs from a disinfectant in that it is', '["A form of sterilisation", "Always stronger", "Used only on floors", "Safe for use on living tissue such as skin"]'::jsonb, 3, '✔ Safe for use on living tissue such as skin: Disinfectants are for surfaces and objects.

Why the other options are wrong:
✘ Used only on floors: That describes a disinfectant.
✘ Always stronger: Antiseptics are usually milder.
✘ A form of sterilisation: It does not sterilise.'),
('GNS 124 · Microbiology & Infection Control', 'Gram-positive bacteria stain', '["Pink (red)", "Black", "Green", "Purple (violet)"]'::jsonb, 3, '✔ Purple (violet): Their thick peptidoglycan wall retains crystal violet.

Why the other options are wrong:
✘ Pink (red): Gram-negative organisms stain pink.
✘ Green: This is not a Gram reaction.
✘ Black: This is not a Gram reaction.'),
('GNS 124 · Microbiology & Infection Control', 'The organism that causes boils and wound abscesses most often is', '["Treponema pallidum", "Staphylococcus aureus", "Plasmodium vivax", "Vibrio cholerae"]'::jsonb, 1, '✔ Staphylococcus aureus: It forms pus and is a common cause of surgical wound infection.

Why the other options are wrong:
✘ Vibrio cholerae: This causes cholera.
✘ Plasmodium vivax: This causes malaria.
✘ Treponema pallidum: This causes syphilis.'),
('GNS 124 · Microbiology & Infection Control', 'A carrier is a person who', '["Has been cured and is immune", "Harbours an infectious agent without symptoms and can spread it", "Has never been infected", "Transports patients"]'::jsonb, 1, '✔ Harbours an infectious agent without symptoms and can spread it: Carriers, such as typhoid carriers, are important hidden sources of infection.

Why the other options are wrong:
✘ Has been cured and is immune: This is not a carrier.
✘ Transports patients: This is not the epidemiological meaning.
✘ Has never been infected: They are infected.'),
('GNS 124 · Microbiology & Infection Control', 'Passive immunity is obtained by', '["Receiving ready-made antibodies, such as maternal antibodies or antitoxin", "Having the disease", "Receiving a vaccine", "Eating vegetables"]'::jsonb, 0, '✔ Receiving ready-made antibodies, such as maternal antibodies or antitoxin: It works immediately but lasts only weeks to months.

Why the other options are wrong:
✘ Having the disease: That produces active immunity.
✘ Receiving a vaccine: Vaccination gives active immunity.
✘ Eating vegetables: This does not give immunity.'),
('GNS 124 · Microbiology & Infection Control', 'The incubation period of a disease is', '["The time between entry of the organism and the first symptoms", "The time for a culture result", "The time from symptoms to recovery", "The time a patient stays in hospital"]'::jsonb, 0, '✔ The time between entry of the organism and the first symptoms: It guides quarantine periods.

Why the other options are wrong:
✘ The time a patient stays in hospital: This is length of stay.
✘ The time from symptoms to recovery: This is the duration of illness.
✘ The time for a culture result: This is laboratory turnaround.'),
('GNS 124 · Microbiology & Infection Control', 'Used needles should be disposed of', '["Directly into a puncture-resistant sharps container without recapping", "Recapped with two hands then put in a bin", "Into a plastic bag", "Into the general waste bin"]'::jsonb, 0, '✔ Directly into a puncture-resistant sharps container without recapping: Recapping causes needlestick injuries.

Why the other options are wrong:
✘ Recapped with two hands then put in a bin: Two-handed recapping causes injuries.
✘ Into a plastic bag: Needles pierce plastic bags.
✘ Into the general waste bin: This endangers cleaners.'),
('GNS 124 · Microbiology & Infection Control', 'After a needlestick injury from an HIV-positive patient, the nurse should', '["Wait a month before reporting", "Suck the wound", "Ignore it", "Wash the wound with soap and water, report it, and start post-exposure prophylaxis within 72 hours (ideally within 2 hours)"]'::jsonb, 3, '✔ Wash the wound with soap and water, report it, and start post-exposure prophylaxis within 72 hours (ideally within 2 hours): Early PEP reduces the risk of infection.

Why the other options are wrong:
✘ Suck the wound: This is unhelpful.
✘ Ignore it: Exposure must be reported and assessed.
✘ Wait a month before reporting: PEP must start early.'),
('GNS 124 · Microbiology & Infection Control', 'Hepatitis B is mainly spread through', '["Blood and body fluids, sexual contact and from mother to baby", "Mosquito bites", "Faeco-oral route mainly", "Air conditioning"]'::jsonb, 0, '✔ Blood and body fluids, sexual contact and from mother to baby: Health workers should be vaccinated against hepatitis B.

Why the other options are wrong:
✘ Mosquito bites: This is not a route.
✘ Faeco-oral route mainly: This is typical of hepatitis A and E.
✘ Air conditioning: This is not a route.'),
('GNS 124 · Microbiology & Infection Control', 'Personal protective equipment should be removed', '["By shaking it vigorously", "In any order without hand-washing", "Only at the end of the week", "In an order that avoids contaminating oneself, removing gloves first and then washing hands"]'::jsonb, 3, '✔ In an order that avoids contaminating oneself, removing gloves first and then washing hands: Careful doffing protects the health worker.

Why the other options are wrong:
✘ In any order without hand-washing: This risks self-contamination.
✘ Only at the end of the week: PPE is removed after each episode of care.
✘ By shaking it vigorously: This spreads contamination.'),
('GNS 124 · Microbiology & Infection Control', 'Hospital waste such as soiled dressings should go into a', '["A drain", "The household waste bin", "Colour-coded clinical (infectious) waste bag for incineration", "An open field"]'::jsonb, 2, '✔ Colour-coded clinical (infectious) waste bag for incineration: Segregation at source protects staff and the community.

Why the other options are wrong:
✘ The household waste bin: This spreads infection.
✘ A drain: This contaminates water.
✘ An open field: This exposes people and animals.'),
('GNS 315 · Emergency & Disaster Nursing', 'The first thing to check when you find a collapsed person is', '["Their pockets for identification", "Their blood sugar", "Their pulse at the ankle", "Danger to yourself and the casualty, then response"]'::jsonb, 3, '✔ Danger to yourself and the casualty, then response: Making the scene safe prevents a second casualty.

Why the other options are wrong:
✘ Their pulse at the ankle: This is not the first step.
✘ Their pockets for identification: Safety and response come first.
✘ Their blood sugar: This comes later.'),
('GNS 315 · Emergency & Disaster Nursing', 'Adult chest compressions should be given at a rate of', '["200 per minute", "30 per minute", "100–120 per minute and depth of 5–6 cm", "60 per minute and depth of 1 cm"]'::jsonb, 2, '✔ 100–120 per minute and depth of 5–6 cm: Allow full recoil between compressions.

Why the other options are wrong:
✘ 60 per minute and depth of 1 cm: This is too slow and too shallow.
✘ 200 per minute: This is too fast for effective filling.
✘ 30 per minute: This is far too slow.'),
('GNS 315 · Emergency & Disaster Nursing', 'The compression-to-ventilation ratio for adult CPR by a single rescuer is', '["5:1", "15:1", "30:2", "2:30"]'::jsonb, 2, '✔ 30:2: 30 compressions are followed by 2 rescue breaths.

Why the other options are wrong:
✘ 5:1: This is an old ratio no longer used.
✘ 15:1: This is not correct.
✘ 2:30: This reverses the order.'),
('GNS 315 · Emergency & Disaster Nursing', 'A conscious adult who is choking and cannot speak or cough should receive', '["Laying flat and waiting", "A glass of water", "A blind finger sweep", "Up to 5 back blows then up to 5 abdominal thrusts, repeated"]'::jsonb, 3, '✔ Up to 5 back blows then up to 5 abdominal thrusts, repeated: These raise pressure to expel the object.

Why the other options are wrong:
✘ A glass of water: Drinking can worsen obstruction.
✘ A blind finger sweep: This can push the object deeper.
✘ Laying flat and waiting: Delay is dangerous.'),
('GNS 315 · Emergency & Disaster Nursing', 'An unconscious casualty who is breathing normally should be placed in the', '["Recovery position", "Supine position with head on a pillow", "Sitting position unsupported", "Prone position with face down in the pillow"]'::jsonb, 0, '✔ Recovery position: This keeps the airway open and lets fluids drain from the mouth.

Why the other options are wrong:
✘ Supine position with head on a pillow: The tongue may block the airway.
✘ Sitting position unsupported: The casualty may fall.
✘ Prone position with face down in the pillow: This can suffocate.'),
('GNS 315 · Emergency & Disaster Nursing', 'First aid for severe external bleeding is', '["Direct firm pressure on the wound and elevation if possible", "Removing deeply embedded objects", "Applying sand to the wound", "Washing with hot water first"]'::jsonb, 0, '✔ Direct firm pressure on the wound and elevation if possible: Pressure compresses vessels and allows clotting.

Why the other options are wrong:
✘ Removing deeply embedded objects: This may increase bleeding; pad around them.
✘ Washing with hot water first: Pressure comes first.
✘ Applying sand to the wound: This contaminates the wound.'),
('GNS 315 · Emergency & Disaster Nursing', 'A casualty with shock should be positioned', '["Lying down with legs raised, unless there are leg or spinal injuries", "Standing still in the sun", "Head raised and legs down", "Sitting up and walking about"]'::jsonb, 0, '✔ Lying down with legs raised, unless there are leg or spinal injuries: This helps blood return to vital organs.

Why the other options are wrong:
✘ Sitting up and walking about: This worsens shock.
✘ Head raised and legs down: This reduces blood to the brain.
✘ Standing still in the sun: This is unsafe.'),
('GNS 315 · Emergency & Disaster Nursing', 'First aid for a venomous snake bite includes', '["Applying a tight tourniquet", "Applying ice to the bite", "Cutting and sucking the wound", "Keeping the person still, immobilising the limb, removing rings, and getting to hospital for antivenom"]'::jsonb, 3, '✔ Keeping the person still, immobilising the limb, removing rings, and getting to hospital for antivenom: Movement spreads venom; antivenom is the definitive treatment.

Why the other options are wrong:
✘ Cutting and sucking the wound: This causes infection and does not remove venom.
✘ Applying a tight tourniquet: This can cause limb loss.
✘ Applying ice to the bite: This causes tissue damage.'),
('GNS 315 · Emergency & Disaster Nursing', 'For a child who has swallowed kerosene, the first-aid action is to', '["Put a finger down the throat", "Give palm oil to drink", "Not induce vomiting and take the child to hospital promptly", "Make the child vomit with salt water"]'::jsonb, 2, '✔ Not induce vomiting and take the child to hospital promptly: Vomiting risks aspiration of kerosene into the lungs, causing pneumonitis.

Why the other options are wrong:
✘ Make the child vomit with salt water: This risks aspiration.
✘ Give palm oil to drink: This is not effective and risks aspiration.
✘ Put a finger down the throat: This induces vomiting.'),
('GNS 315 · Emergency & Disaster Nursing', 'For a drowned child who is not breathing, the rescuer should', '["Wait for the child to wake up", "Press on the abdomen to remove water", "Hang the child upside down to drain water", "Give 5 rescue breaths first, then start CPR"]'::jsonb, 3, '✔ Give 5 rescue breaths first, then start CPR: Drowning causes hypoxic arrest, so oxygen comes first.

Why the other options are wrong:
✘ Hang the child upside down to drain water: This wastes time and is harmful.
✘ Press on the abdomen to remove water: This causes vomiting and aspiration.
✘ Wait for the child to wake up: CPR must start at once.'),
('GNS 315 · Emergency & Disaster Nursing', 'A person with a nosebleed should be told to', '["Lie flat", "Blow the nose hard", "Sit and lean forward, pinching the soft part of the nose", "Tilt the head backwards"]'::jsonb, 2, '✔ Sit and lean forward, pinching the soft part of the nose: This allows the blood to drain out, not down the throat.

Why the other options are wrong:
✘ Tilt the head backwards: Blood flows into the throat.
✘ Lie flat: Blood may be swallowed or inhaled.
✘ Blow the nose hard: This dislodges clots.'),
('GNS 315 · Emergency & Disaster Nursing', 'Heat stroke differs from heat exhaustion because in heat stroke', '["Body temperature is above 40 °C with confusion and often hot dry skin", "There is no danger", "The patient is sweating and alert", "Body temperature is normal"]'::jsonb, 0, '✔ Body temperature is above 40 °C with confusion and often hot dry skin: It is a life-threatening emergency needing rapid cooling.

Why the other options are wrong:
✘ The patient is sweating and alert: This suggests heat exhaustion.
✘ Body temperature is normal: Heat stroke has very high temperature.
✘ There is no danger: Heat stroke is dangerous.'),
('GNS 315 · Emergency & Disaster Nursing', 'In triage after a mass casualty incident, the patients treated first are those who', '["Have life-threatening but treatable injuries", "Arrive in the most expensive car", "Are walking with minor injuries", "Are already dead"]'::jsonb, 0, '✔ Have life-threatening but treatable injuries: The aim is to save the most lives with limited resources.

Why the other options are wrong:
✘ Are walking with minor injuries: These can wait.
✘ Are already dead: Resources go to the living.
✘ Arrive in the most expensive car: Status is not a triage factor.'),
('GNS 315 · Emergency & Disaster Nursing', 'In the colour-coded triage system, a red tag means', '["Minor injury", "Immediate priority", "Dead", "Delayed care"]'::jsonb, 1, '✔ Immediate priority: Yellow is delayed, green is minor and black is dead or expectant.

Why the other options are wrong:
✘ Minor injury: That is green.
✘ Dead: That is black.
✘ Delayed care: That is yellow.'),
('GNS 315 · Emergency & Disaster Nursing', 'The phases of disaster management include', '["Admission, treatment and discharge", "Denial, anger and acceptance", "Only response after the event", "Prevention/mitigation, preparedness, response and recovery"]'::jsonb, 3, '✔ Prevention/mitigation, preparedness, response and recovery: Planning before disaster reduces harm when it occurs.

Why the other options are wrong:
✘ Only response after the event: Preparation is equally important.
✘ Denial, anger and acceptance: These are grief stages.
✘ Admission, treatment and discharge: These are hospital care phases.'),
('GNS 111–221 · Foundation of Nursing', 'Before passing a nasogastric tube, the length to be inserted is measured from the', '["Mouth to the umbilicus", "Nose to the knee", "Tip of the nose to the earlobe and then to the xiphisternum (NEX)", "Ear to the shoulder"]'::jsonb, 2, '✔ Tip of the nose to the earlobe and then to the xiphisternum (NEX): This estimates the distance to the stomach.

Why the other options are wrong:
✘ Mouth to the umbilicus: This is not the standard measurement.
✘ Nose to the knee: This is incorrect.
✘ Ear to the shoulder: This is incorrect.'),
('GNS 111–221 · Foundation of Nursing', 'The safest bedside test of nasogastric tube position is', '["Checking that the aspirate has a pH of 5.5 or less", "Injecting air and listening (whoosh test)", "Asking the patient to cough", "Placing the tube end in water to look for bubbles"]'::jsonb, 0, '✔ Checking that the aspirate has a pH of 5.5 or less: Acidic aspirate suggests the stomach; if in doubt, X-ray confirms.

Why the other options are wrong:
✘ Injecting air and listening (whoosh test): This is unreliable and no longer recommended.
✘ Placing the tube end in water to look for bubbles: This is unreliable and unsafe.
✘ Asking the patient to cough: This does not confirm position.'),
('GNS 111–221 · Foundation of Nursing', 'When giving an enema, the patient is usually placed in the', '["Prone position", "Left lateral position", "Right lateral position", "Standing position"]'::jsonb, 1, '✔ Left lateral position: This follows the natural curve of the rectum and sigmoid colon.

Why the other options are wrong:
✘ Right lateral position: This is less effective.
✘ Prone position: This is uncomfortable and impractical.
✘ Standing position: Fluid will not be retained well.'),
('GNS 111–221 · Foundation of Nursing', 'Urinary catheterisation must be performed using', '["Aseptic technique", "No gloves for speed", "Clean technique with bare hands", "A used catheter"]'::jsonb, 0, '✔ Aseptic technique: Catheters introduce organisms into the bladder; catheter-associated UTI is common.

Why the other options are wrong:
✘ Clean technique with bare hands: This increases infection risk.
✘ No gloves for speed: This is unsafe.
✘ A used catheter: This is unacceptable.'),
('GNS 111–221 · Foundation of Nursing', 'The urine drainage bag should be kept', '["On the floor", "Above the bladder on the bed rail", "Clamped all day", "Below the level of the bladder and off the floor"]'::jsonb, 3, '✔ Below the level of the bladder and off the floor: This prevents backflow of urine and contamination.

Why the other options are wrong:
✘ Above the bladder on the bed rail: This causes backflow.
✘ On the floor: This contaminates the bag.
✘ Clamped all day: This causes retention.'),
('GNS 111–221 · Foundation of Nursing', 'A sitz bath is mainly used to', '["Stop haemorrhage from the stomach", "Measure body temperature", "Wash the hair", "Relieve pain, swelling and promote healing of the perineum and anus"]'::jsonb, 3, '✔ Relieve pain, swelling and promote healing of the perineum and anus: It is used after haemorrhoidectomy, episiotomy or for anal fissure.

Why the other options are wrong:
✘ Measure body temperature: This is unrelated.
✘ Wash the hair: This is unrelated.
✘ Stop haemorrhage from the stomach: This is unrelated.'),
('GNS 111–221 · Foundation of Nursing', 'The best site for an intramuscular injection in an adult that avoids major nerves is the', '["Ventrogluteal site", "Inner aspect of the buttock", "The abdomen", "The wrist"]'::jsonb, 0, '✔ Ventrogluteal site: It has thick muscle and no major nerves or vessels.

Why the other options are wrong:
✘ Inner aspect of the buttock: This risks the sciatic nerve.
✘ The wrist: This is not an IM site.
✘ The abdomen: This is used for subcutaneous injections.'),
('GNS 111–221 · Foundation of Nursing', 'The angle of needle entry for an intramuscular injection is', '["5 degrees", "15 degrees", "45 degrees for every IM injection", "90 degrees"]'::jsonb, 3, '✔ 90 degrees: This reaches the muscle layer.

Why the other options are wrong:
✘ 15 degrees: This is used for intradermal injection.
✘ 45 degrees for every IM injection: 45 degrees is usual for subcutaneous injection.
✘ 5 degrees: This would stay in the skin.'),
('GNS 111–221 · Foundation of Nursing', 'The ''rights'' of medication administration include', '["Right doctor and right hospital only", "Right colour, price and taste", "Right weather and day of the week", "Right patient, drug, dose, route and time"]'::jsonb, 3, '✔ Right patient, drug, dose, route and time: Checking each right prevents medication errors.

Why the other options are wrong:
✘ Right colour, price and taste: These are not part of the rights.
✘ Right weather and day of the week: This is irrelevant.
✘ Right doctor and right hospital only: These are not the rights.'),
('GNS 111–221 · Foundation of Nursing', 'Normal adult body temperature taken orally is about', '["42 °C", "36.5–37.5 °C", "34–35 °C", "39–40 °C"]'::jsonb, 1, '✔ 36.5–37.5 °C: Axillary readings are slightly lower.

Why the other options are wrong:
✘ 39–40 °C: This is fever.
✘ 34–35 °C: This is hypothermia.
✘ 42 °C: This is dangerous hyperthermia.'),
('GNS 111–221 · Foundation of Nursing', 'The normal adult resting pulse rate is', '["120–160 beats per minute", "60–100 beats per minute", "200 beats per minute", "20–40 beats per minute"]'::jsonb, 1, '✔ 60–100 beats per minute: Below 60 is bradycardia and above 100 tachycardia.

Why the other options are wrong:
✘ 20–40 beats per minute: This is too slow.
✘ 120–160 beats per minute: This is the normal range for a newborn.
✘ 200 beats per minute: This is dangerously fast.'),
('GNS 111–221 · Foundation of Nursing', 'The normal adult respiratory rate is', '["12–20 breaths per minute", "2–5 breaths per minute", "30–40 breaths per minute in adults", "40–60 breaths per minute"]'::jsonb, 0, '✔ 12–20 breaths per minute: A rising rate is an early warning of deterioration.

Why the other options are wrong:
✘ 40–60 breaths per minute: This is the newborn range.
✘ 2–5 breaths per minute: This is dangerously slow.
✘ 30–40 breaths per minute in adults: This is tachypnoea.'),
('GNS 111–221 · Foundation of Nursing', 'When a patient dies, last offices include', '["Discarding all valuables", "Closing the eyes, straightening the body, removing tubes as policy allows, and labelling the body", "Leaving the body as it is for days", "Ignoring the family''s religious wishes"]'::jsonb, 1, '✔ Closing the eyes, straightening the body, removing tubes as policy allows, and labelling the body: This respects the deceased and prepares the body for the mortuary.

Why the other options are wrong:
✘ Leaving the body as it is for days: This is not respectful.
✘ Discarding all valuables: Valuables are documented and given to family.
✘ Ignoring the family''s religious wishes: Cultural and religious wishes should be respected.'),
('GNS 125–223 · Pharmacology', 'Paracetamol overdose mainly damages the', '["Brain directly", "Liver", "Heart valves", "Skin"]'::jsonb, 1, '✔ Liver: Toxic metabolites destroy liver cells; acetylcysteine is the antidote.

Why the other options are wrong:
✘ Brain directly: The liver is the main target.
✘ Heart valves: This is not the target.
✘ Skin: This is not the target.'),
('GNS 125–223 · Pharmacology', 'The antidote for opioid overdose is', '["Vitamin K", "Protamine", "Naloxone", "Atropine"]'::jsonb, 2, '✔ Naloxone: It reverses respiratory depression from morphine and other opioids.

Why the other options are wrong:
✘ Atropine: This is for organophosphates and bradycardia.
✘ Protamine: This reverses heparin.
✘ Vitamin K: This reverses warfarin.'),
('GNS 125–223 · Pharmacology', 'The antidote for heparin overdose is', '["Flumazenil", "Protamine sulphate", "Naloxone", "Vitamin K"]'::jsonb, 1, '✔ Protamine sulphate: It binds heparin and neutralises it.

Why the other options are wrong:
✘ Vitamin K: This reverses warfarin.
✘ Naloxone: This reverses opioids.
✘ Flumazenil: This reverses benzodiazepines.'),
('GNS 125–223 · Pharmacology', 'The antidote for warfarin overdose is', '["Insulin", "Atropine", "Protamine sulphate", "Vitamin K (phytomenadione)"]'::jsonb, 3, '✔ Vitamin K (phytomenadione): It restores clotting factor production; plasma may be needed in serious bleeding.

Why the other options are wrong:
✘ Protamine sulphate: This reverses heparin.
✘ Atropine: This is for organophosphates.
✘ Insulin: This is unrelated.'),
('GNS 125–223 · Pharmacology', 'Organophosphate (insecticide) poisoning is treated with', '["Vitamin C", "Insulin", "Atropine (and pralidoxime where available)", "Naloxone"]'::jsonb, 2, '✔ Atropine (and pralidoxime where available): Atropine blocks excess acetylcholine effects such as secretions and bradycardia.

Why the other options are wrong:
✘ Naloxone: This is for opioids.
✘ Insulin: This is unrelated.
✘ Vitamin C: This is unrelated.'),
('GNS 125–223 · Pharmacology', 'Before giving digoxin, the nurse should check the', '["Temperature only", "Weight only", "Blood group", "Apical pulse for a full minute and withhold if below 60 in adults"]'::jsonb, 3, '✔ Apical pulse for a full minute and withhold if below 60 in adults: Digoxin slows the heart; bradycardia suggests toxicity.

Why the other options are wrong:
✘ Temperature only: The pulse is the key check.
✘ Weight only: This is not the key check.
✘ Blood group: This is irrelevant.'),
('GNS 125–223 · Pharmacology', 'A sign of digoxin toxicity is', '["Fast regular pulse with improved vision", "Increased appetite", "Nausea, vomiting, slow pulse and yellow-green visual disturbance", "Hair growth"]'::jsonb, 2, '✔ Nausea, vomiting, slow pulse and yellow-green visual disturbance: Low potassium increases the risk.

Why the other options are wrong:
✘ Increased appetite: Appetite is reduced.
✘ Fast regular pulse with improved vision: These are not typical.
✘ Hair growth: This is unrelated.'),
('GNS 125–223 · Pharmacology', 'Furosemide (frusemide) can cause', '["Low potassium (hypokalaemia) and dehydration", "Fluid retention", "High potassium always", "Increased blood pressure"]'::jsonb, 0, '✔ Low potassium (hypokalaemia) and dehydration: It is a loop diuretic; monitor potassium and fluid balance.

Why the other options are wrong:
✘ High potassium always: Spironolactone can raise potassium; furosemide lowers it.
✘ Fluid retention: It removes fluid.
✘ Increased blood pressure: It lowers blood pressure.'),
('GNS 125–223 · Pharmacology', 'Aminoglycosides such as gentamicin can damage the', '["Hair follicles", "Teeth", "Lens of the eye", "Kidneys and the ear (hearing and balance)"]'::jsonb, 3, '✔ Kidneys and the ear (hearing and balance): Monitor blood levels and kidney function.

Why the other options are wrong:
✘ Hair follicles: This is not a typical effect.
✘ Teeth: Tetracyclines stain teeth.
✘ Lens of the eye: This is not typical.'),
('GNS 125–223 · Pharmacology', 'Tetracycline is avoided in pregnancy and young children because it', '["Makes hair fall out", "Causes hearing loss", "Causes jaundice in all cases", "Stains teeth and affects bone growth"]'::jsonb, 3, '✔ Stains teeth and affects bone growth: It binds calcium in developing teeth and bones.

Why the other options are wrong:
✘ Causes jaundice in all cases: This is not the reason.
✘ Makes hair fall out: This is not the reason.
✘ Causes hearing loss: That is typical of aminoglycosides.'),
('GNS 125–223 · Pharmacology', 'Insulin is given by injection because', '["It is a protein that would be digested in the stomach", "It tastes bitter", "It is too expensive as tablets", "It acts only on muscle"]'::jsonb, 0, '✔ It is a protein that would be digested in the stomach: Oral insulin would be broken down before absorption.

Why the other options are wrong:
✘ It tastes bitter: This is not the reason.
✘ It is too expensive as tablets: Cost is not the reason.
✘ It acts only on muscle: This is not the reason.'),
('GNS 125–223 · Pharmacology', 'The main danger of insulin therapy is', '["Hypertension", "Hair loss", "Hyperglycaemia", "Hypoglycaemia"]'::jsonb, 3, '✔ Hypoglycaemia: Signs are sweating, tremor, confusion and fits; give sugar if conscious.

Why the other options are wrong:
✘ Hyperglycaemia: Insulin lowers glucose.
✘ Hair loss: This is not a main danger.
✘ Hypertension: This is not a main danger.'),
('GNS 125–223 · Pharmacology', 'Metronidazole patients should be told to', '["Avoid alcohol during treatment and for 48 hours after", "Stop eating", "Avoid water", "Drink extra alcohol"]'::jsonb, 0, '✔ Avoid alcohol during treatment and for 48 hours after: Metronidazole with alcohol causes a disulfiram-like reaction.

Why the other options are wrong:
✘ Drink extra alcohol: This causes a severe reaction.
✘ Stop eating: This is unnecessary.
✘ Avoid water: This is wrong.'),
('GNS 125–223 · Pharmacology', 'Before giving any antibiotic, the nurse should ask about', '["Favourite foods", "Allergies, especially to penicillin", "Hair colour", "Shoe size"]'::jsonb, 1, '✔ Allergies, especially to penicillin: Anaphylaxis can be fatal; have adrenaline available.

Why the other options are wrong:
✘ Favourite foods: This is not relevant.
✘ Hair colour: This is irrelevant.
✘ Shoe size: This is irrelevant.'),
('GNS 125–223 · Pharmacology', 'The drug of choice for anaphylaxis is', '["Oral paracetamol", "Intramuscular adrenaline (epinephrine)", "Antibiotics", "Diuretics"]'::jsonb, 1, '✔ Intramuscular adrenaline (epinephrine): It reverses bronchospasm, vasodilation and oedema quickly.

Why the other options are wrong:
✘ Oral paracetamol: This does not treat anaphylaxis.
✘ Antibiotics: These do not treat anaphylaxis.
✘ Diuretics: These worsen hypotension.'),
('GNS 125–223 · Pharmacology', 'Aspirin should be avoided in children under 16 because of the risk of', '["Diabetes", "Reye syndrome", "Cataract", "Rickets"]'::jsonb, 1, '✔ Reye syndrome: This causes liver failure and brain swelling after viral illness.

Why the other options are wrong:
✘ Rickets: This is unrelated.
✘ Cataract: This is unrelated.
✘ Diabetes: This is unrelated.'),
('GNS 125–223 · Pharmacology', 'Morphine commonly causes', '["Rapid breathing", "Increased alertness", "Respiratory depression, constipation, nausea and pinpoint pupils", "Diarrhoea and dilated pupils"]'::jsonb, 2, '✔ Respiratory depression, constipation, nausea and pinpoint pupils: Monitor breathing and give laxatives.

Why the other options are wrong:
✘ Diarrhoea and dilated pupils: These are signs of opioid withdrawal.
✘ Rapid breathing: Breathing is depressed.
✘ Increased alertness: It causes sedation.'),
('GNS 125–223 · Pharmacology', 'Artemisinin-based combination therapy (ACT) is used to treat', '["Hypertension", "Uncomplicated falciparum malaria", "HIV", "Tuberculosis"]'::jsonb, 1, '✔ Uncomplicated falciparum malaria: ACT, e.g. artemether–lumefantrine, is first line in Nigeria.

Why the other options are wrong:
✘ Tuberculosis: TB uses other drugs.
✘ HIV: HIV uses antiretrovirals.
✘ Hypertension: ACT has no effect on BP.'),
('GNS 125–223 · Pharmacology', 'Severe malaria is treated first with', '["Vitamin C", "Oral paracetamol alone", "Chloroquine tablets", "Intravenous or intramuscular artesunate"]'::jsonb, 3, '✔ Intravenous or intramuscular artesunate: IV artesunate reduces deaths compared with quinine.

Why the other options are wrong:
✘ Oral paracetamol alone: This only treats fever.
✘ Chloroquine tablets: Resistance makes this unsuitable.
✘ Vitamin C: This is not a treatment.'),
('GNS 125–223 · Pharmacology', 'A drug ending in ''-olol'', such as propranolol, is a', '["ACE inhibitor", "Diuretic", "Beta-blocker", "Calcium channel blocker"]'::jsonb, 2, '✔ Beta-blocker: Beta-blockers slow the heart and lower BP; avoid in asthma.

Why the other options are wrong:
✘ Calcium channel blocker: These end in ''-dipine''.
✘ ACE inhibitor: These end in ''-pril''.
✘ Diuretic: These have other names.'),
('GNS 125–223 · Pharmacology', 'A common side effect of ACE inhibitors (e.g. lisinopril) is', '["Increased hair growth", "Diarrhoea only", "A dry persistent cough", "Bradycardia always"]'::jsonb, 2, '✔ A dry persistent cough: It is due to bradykinin build-up.

Why the other options are wrong:
✘ Increased hair growth: This is not typical.
✘ Bradycardia always: This is not typical.
✘ Diarrhoea only: This is not the common effect.'),
('GNS 125–223 · Pharmacology', 'Drugs that affect the fetus during the first trimester most commonly cause', '["Post-term delivery", "Increased birth weight only", "Twins", "Structural birth defects (teratogenesis)"]'::jsonb, 3, '✔ Structural birth defects (teratogenesis): The organs form in the first 12 weeks.

Why the other options are wrong:
✘ Post-term delivery: This is not related.
✘ Twins: This is not related.
✘ Increased birth weight only: This is not the main effect.'),
('GST 310 · Management, Ethics & Professional Practice', 'The body that regulates nursing and midwifery practice in Nigeria is the', '["National Association of Nigerian Nurses and Midwives", "Federal Ministry of Education", "Nursing and Midwifery Council of Nigeria (NMCN)", "World Health Organization"]'::jsonb, 2, '✔ Nursing and Midwifery Council of Nigeria (NMCN): It registers nurses and midwives, approves training schools and maintains standards.

Why the other options are wrong:
✘ National Association of Nigerian Nurses and Midwives: NANNM is the professional union.
✘ Federal Ministry of Education: This oversees education generally.
✘ World Health Organization: WHO is an international agency.'),
('GST 310 · Management, Ethics & Professional Practice', 'The professional association of nurses and midwives in Nigeria is the', '["National Association of Nigerian Nurses and Midwives (NANNM)", "Nursing and Midwifery Council of Nigeria", "Nigerian Medical Association", "International Council of Nurses only"]'::jsonb, 0, '✔ National Association of Nigerian Nurses and Midwives (NANNM): It protects members'' welfare and advances the profession.

Why the other options are wrong:
✘ Nursing and Midwifery Council of Nigeria: This is the regulatory body.
✘ Nigerian Medical Association: This is for doctors.
✘ International Council of Nurses only: ICN is international; NANNM is the national association.'),
('GST 310 · Management, Ethics & Professional Practice', 'The International Council of Nurses (ICN) was founded in', '["1948", "1899", "1978", "2000"]'::jsonb, 1, '✔ 1899: ICN is the oldest international organisation of health professionals and has a code of ethics for nurses.

Why the other options are wrong:
✘ 1948: That is when WHO was founded.
✘ 1978: That is the Alma-Ata Declaration.
✘ 2000: That is the Millennium Declaration.'),
('GST 310 · Management, Ethics & Professional Practice', 'Florence Nightingale is famous for her work during the', '["Nigerian Civil War", "First World War", "American Civil War", "Crimean War"]'::jsonb, 3, '✔ Crimean War: She improved sanitation in army hospitals and founded modern nursing training.

Why the other options are wrong:
✘ First World War: This was later.
✘ Nigerian Civil War: This was much later.
✘ American Civil War: She was not there.'),
('GST 310 · Management, Ethics & Professional Practice', 'Management functions described by Fayol include', '["Eating, sleeping and resting", "Diagnosing and prescribing only", "Planning, organising, commanding, coordinating and controlling", "Buying and selling"]'::jsonb, 2, '✔ Planning, organising, commanding, coordinating and controlling: These are the classic POCCC functions.

Why the other options are wrong:
✘ Eating, sleeping and resting: These are not management functions.
✘ Diagnosing and prescribing only: These are clinical functions.
✘ Buying and selling: These are trading activities.'),
('GST 310 · Management, Ethics & Professional Practice', 'The first step of the management process is', '["Evaluating", "Planning", "Staffing", "Controlling"]'::jsonb, 1, '✔ Planning: Planning sets objectives and how to achieve them.

Why the other options are wrong:
✘ Controlling: This comes last.
✘ Evaluating: This comes after implementation.
✘ Staffing: Staffing follows planning and organising.'),
('GST 310 · Management, Ethics & Professional Practice', 'A leadership style in which the leader makes all decisions alone is', '["Participative", "Democratic", "Autocratic (authoritarian)", "Laissez-faire"]'::jsonb, 2, '✔ Autocratic (authoritarian): It can be useful in emergencies but lowers staff morale long term.

Why the other options are wrong:
✘ Democratic: Democratic leaders involve staff in decisions.
✘ Laissez-faire: Laissez-faire leaders leave decisions to the group.
✘ Participative: This involves staff.'),
('GST 310 · Management, Ethics & Professional Practice', 'A laissez-faire leader', '["Makes all decisions alone", "Uses punishment to control staff", "Consults staff and decides together", "Gives little direction and leaves the group to make its own decisions"]'::jsonb, 3, '✔ Gives little direction and leaves the group to make its own decisions: It works with highly skilled, motivated teams but can cause confusion.

Why the other options are wrong:
✘ Makes all decisions alone: That is autocratic.
✘ Consults staff and decides together: That is democratic.
✘ Uses punishment to control staff: This describes coercive leadership.'),
('GST 310 · Management, Ethics & Professional Practice', 'Delegation in nursing means', '["Refusing to do any work", "Asking an unqualified person to do any task", "Giving away all responsibility", "Transferring the authority to do a task to a competent person while keeping accountability"]'::jsonb, 3, '✔ Transferring the authority to do a task to a competent person while keeping accountability: The delegating nurse remains responsible for the outcome.

Why the other options are wrong:
✘ Giving away all responsibility: Accountability is retained.
✘ Refusing to do any work: This is not delegation.
✘ Asking an unqualified person to do any task: The delegate must be competent.'),
('GST 310 · Management, Ethics & Professional Practice', 'Span of control refers to', '["The length of a shift", "The number of subordinates a manager can effectively supervise", "The salary range", "The size of the hospital building"]'::jsonb, 1, '✔ The number of subordinates a manager can effectively supervise: Too wide a span reduces supervision quality.

Why the other options are wrong:
✘ The size of the hospital building: This is unrelated.
✘ The length of a shift: This is unrelated.
✘ The salary range: This is unrelated.'),
('GST 310 · Management, Ethics & Professional Practice', 'Unity of command means that each staff member should', '["Have no supervisor", "Receive orders from only one superior", "Command everyone else", "Report to all senior staff equally"]'::jsonb, 1, '✔ Receive orders from only one superior: This avoids confusion and conflicting instructions.

Why the other options are wrong:
✘ Command everyone else: This is not the meaning.
✘ Have no supervisor: This is not the meaning.
✘ Report to all senior staff equally: This causes confusion.'),
('GST 310 · Management, Ethics & Professional Practice', 'A budget is best described as', '["A patient''s care plan", "A duty roster", "A financial plan expressed in figures for a set period", "A list of staff names"]'::jsonb, 2, '✔ A financial plan expressed in figures for a set period: It guides and controls spending.

Why the other options are wrong:
✘ A list of staff names: That is a staff list.
✘ A duty roster: That is staffing.
✘ A patient''s care plan: That is clinical documentation.'),
('GST 310 · Management, Ethics & Professional Practice', 'The nursing process consists of', '["Admission, treatment and discharge", "Feeding, bathing and sleeping", "Assessment, nursing diagnosis, planning, implementation and evaluation", "Diagnosis, prescription and surgery"]'::jsonb, 2, '✔ Assessment, nursing diagnosis, planning, implementation and evaluation: It is a systematic, problem-solving approach to individualised care.

Why the other options are wrong:
✘ Admission, treatment and discharge: These are hospital stages.
✘ Diagnosis, prescription and surgery: These are medical activities.
✘ Feeding, bathing and sleeping: These are activities of daily living.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nursing diagnosis differs from a medical diagnosis because it', '["Is made by the doctor", "Names the disease only", "Never changes", "Describes the patient''s response to a health problem that nurses can treat"]'::jsonb, 3, '✔ Describes the patient''s response to a health problem that nurses can treat: For example, ''impaired mobility related to pain'', rather than a disease name.

Why the other options are wrong:
✘ Names the disease only: That is a medical diagnosis.
✘ Is made by the doctor: Nurses make nursing diagnoses.
✘ Never changes: It changes as the patient''s responses change.'),
('GST 310 · Management, Ethics & Professional Practice', 'An objective in a care plan should be', '["Vague so it is always achieved", "SMART (specific, measurable, achievable, realistic and time-bound)", "Set by the cleaner", "Written only after discharge"]'::jsonb, 1, '✔ SMART (specific, measurable, achievable, realistic and time-bound): This allows progress to be evaluated.

Why the other options are wrong:
✘ Vague so it is always achieved: Vague goals cannot be evaluated.
✘ Written only after discharge: Goals guide care during admission.
✘ Set by the cleaner: The nurse and patient set goals.'),
('GST 310 · Management, Ethics & Professional Practice', 'Informed consent is valid only if the patient', '["Has capacity, receives adequate information and agrees voluntarily", "Is sedated heavily", "Is threatened", "Signs a blank form"]'::jsonb, 0, '✔ Has capacity, receives adequate information and agrees voluntarily: Consent obtained by force or deception is invalid.

Why the other options are wrong:
✘ Signs a blank form: Without information, consent is not informed.
✘ Is sedated heavily: Sedation can remove capacity.
✘ Is threatened: Consent must be voluntary.'),
('GST 310 · Management, Ethics & Professional Practice', 'Touching a patient without consent may amount to', '["Battery (assault)", "Slander", "Good practice", "Libel"]'::jsonb, 0, '✔ Battery (assault): Unless it is an emergency to save life where consent cannot be obtained.

Why the other options are wrong:
✘ Libel: Libel is written defamation.
✘ Slander: Slander is spoken defamation.
✘ Good practice: Consent is needed.'),
('GST 310 · Management, Ethics & Professional Practice', 'Negligence occurs when a nurse', '["Refuses a gift from a patient", "Documents care accurately", "Fails to provide the standard of care expected, causing harm to a patient", "Follows the correct procedure"]'::jsonb, 2, '✔ Fails to provide the standard of care expected, causing harm to a patient: Duty, breach, causation and harm must be shown.

Why the other options are wrong:
✘ Follows the correct procedure: This is good practice.
✘ Refuses a gift from a patient: This is not negligence.
✘ Documents care accurately: This is good practice.'),
('GST 310 · Management, Ethics & Professional Practice', 'Revealing a patient''s diagnosis to a neighbour without permission breaches', '["Confidentiality", "Autonomy only", "Beneficence", "Justice"]'::jsonb, 0, '✔ Confidentiality: Information may be shared only with consent or when required by law or for safety.

Why the other options are wrong:
✘ Beneficence: Beneficence is doing good.
✘ Justice: Justice is fairness.
✘ Autonomy only: Confidentiality is a separate duty, though linked.'),
('GST 310 · Management, Ethics & Professional Practice', 'The ethical principle of ''doing no harm'' is', '["Autonomy", "Beneficence", "Veracity", "Non-maleficence"]'::jsonb, 3, '✔ Non-maleficence: Nurses must avoid causing unnecessary harm.

Why the other options are wrong:
✘ Beneficence: This is doing good.
✘ Autonomy: This is respecting the patient''s choices.
✘ Veracity: This is truthfulness.'),
('GST 310 · Management, Ethics & Professional Practice', 'Respecting a competent patient''s right to refuse treatment reflects the principle of', '["Fidelity", "Paternalism", "Non-maleficence", "Autonomy"]'::jsonb, 3, '✔ Autonomy: Competent adults may refuse treatment even if others disagree.

Why the other options are wrong:
✘ Paternalism: Paternalism overrides choices for the patient''s ''good''.
✘ Non-maleficence: This is avoiding harm.
✘ Fidelity: Fidelity is keeping promises.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nurse''s records are important legally because', '["They can be altered later to protect the nurse", "They are only for the nurse''s diary", "They are never read", "They are evidence of the care given; ''if it was not documented, it was not done''"]'::jsonb, 3, '✔ They are evidence of the care given; ''if it was not documented, it was not done'': Records should be accurate, timely, legible and signed.

Why the other options are wrong:
✘ They can be altered later to protect the nurse: Altering records is misconduct.
✘ They are never read: Records may be used in court.
✘ They are only for the nurse''s diary: They are legal documents.'),
('GST 310 · Management, Ethics & Professional Practice', 'An incident report should be completed when', '["Only if the doctor agrees", "Never, to protect staff", "Any adverse event or near miss occurs, such as a patient fall or drug error", "Only if the patient complains"]'::jsonb, 2, '✔ Any adverse event or near miss occurs, such as a patient fall or drug error: Reporting helps prevent future harm.

Why the other options are wrong:
✘ Only if the patient complains: All incidents should be reported.
✘ Never, to protect staff: Reporting is a professional duty.
✘ Only if the doctor agrees: Nurses report incidents themselves.'),
('GST 310 · Management, Ethics & Professional Practice', 'Continuing professional development for nurses is important to', '["Avoid working", "Replace basic training", "Increase paperwork only", "Keep knowledge and skills up to date for safe practice"]'::jsonb, 3, '✔ Keep knowledge and skills up to date for safe practice: NMCN links licence renewal to CPD.

Why the other options are wrong:
✘ Avoid working: This is not its purpose.
✘ Replace basic training: CPD builds on basic training.
✘ Increase paperwork only: Its purpose is competence.'),
('GST 310 · Management, Ethics & Professional Practice', 'Motivation theory by Herzberg distinguishes', '["Primary and secondary prevention", "Hygiene factors that prevent dissatisfaction from motivators that create satisfaction", "Type 1 and type 2 diabetes", "Rods and cones"]'::jsonb, 1, '✔ Hygiene factors that prevent dissatisfaction from motivators that create satisfaction: Pay and conditions are hygiene factors; recognition and achievement are motivators.

Why the other options are wrong:
✘ Rods and cones: This is eye anatomy.
✘ Type 1 and type 2 diabetes: This is medicine.
✘ Primary and secondary prevention: This is public health.'),
('GST 310 · Management, Ethics & Professional Practice', 'The best way to resolve conflict among ward staff is usually', '["Taking sides with a friend", "Ignoring the conflict", "Open discussion to find a solution acceptable to both sides (collaboration)", "Punishing both staff without discussion"]'::jsonb, 2, '✔ Open discussion to find a solution acceptable to both sides (collaboration): Collaboration addresses the cause and maintains working relationships.

Why the other options are wrong:
✘ Ignoring the conflict: Conflict usually worsens.
✘ Punishing both staff without discussion: This breeds resentment.
✘ Taking sides with a friend: This is unfair.'),
('GST 110–321 · General Studies', 'The first step in the research process is', '["Identifying the research problem", "Data analysis", "Publishing the results", "Writing the conclusion"]'::jsonb, 0, '✔ Identifying the research problem: A clear problem guides the literature review, objectives and design.

Why the other options are wrong:
✘ Data analysis: Analysis comes after data collection.
✘ Writing the conclusion: This comes at the end.
✘ Publishing the results: This is last.'),
('GST 110–321 · General Studies', 'A hypothesis is', '["A testable statement predicting the relationship between variables", "A proven fact", "A list of references", "The research title only"]'::jsonb, 0, '✔ A testable statement predicting the relationship between variables: Research data are used to support or reject it.

Why the other options are wrong:
✘ A proven fact: A hypothesis is yet to be tested.
✘ A list of references: That is a bibliography.
✘ The research title only: It is a statement of prediction.'),
('GST 110–321 · General Studies', 'The variable that the researcher manipulates is the', '["Extraneous variable", "Dependent variable", "Independent variable", "Constant"]'::jsonb, 2, '✔ Independent variable: Its effect on the dependent variable is measured.

Why the other options are wrong:
✘ Dependent variable: This is the outcome measured.
✘ Extraneous variable: This is an unwanted influence.
✘ Constant: Constants do not change.'),
('GST 110–321 · General Studies', 'A sample is', '["A subset of the population selected to represent it", "The whole population", "A blood specimen only", "The researcher''s opinion"]'::jsonb, 0, '✔ A subset of the population selected to represent it: Good sampling allows results to be generalised.

Why the other options are wrong:
✘ The whole population: This is a census.
✘ A blood specimen only: In research, it means a subset of the population.
✘ The researcher''s opinion: This is not a sample.'),
('GST 110–321 · General Studies', 'Random sampling means', '["Every member of the population has an equal chance of being selected", "Only volunteers are used", "The researcher picks friends", "Only the sickest patients are chosen"]'::jsonb, 0, '✔ Every member of the population has an equal chance of being selected: It reduces selection bias.

Why the other options are wrong:
✘ The researcher picks friends: This is convenience sampling.
✘ Only volunteers are used: This may bias results.
✘ Only the sickest patients are chosen: This is purposive and biased.'),
('GST 110–321 · General Studies', 'Ethical approval for research on human subjects requires', '["Informed consent, confidentiality, voluntary participation and the right to withdraw", "Hiding risks from participants", "Forced participation", "Publishing participants'' names"]'::jsonb, 0, '✔ Informed consent, confidentiality, voluntary participation and the right to withdraw: These protect participants.

Why the other options are wrong:
✘ Forced participation: Participation must be voluntary.
✘ Publishing participants'' names: Identities must be protected.
✘ Hiding risks from participants: Risks must be disclosed.'),
('GST 110–321 · General Studies', 'The mean of 2, 4, 6, 8 and 10 is', '["10", "30", "8", "6"]'::jsonb, 3, '✔ 6: The mean is the sum (30) divided by the number of values (5).

Why the other options are wrong:
✘ 8: This is not the mean.
✘ 30: This is the sum.
✘ 10: This is the maximum.'),
('GST 110–321 · General Studies', 'The value that occurs most often in a data set is the', '["Mode", "Median", "Range", "Mean"]'::jsonb, 0, '✔ Mode: The median is the middle value; the mean is the average.

Why the other options are wrong:
✘ Mean: The mean is the arithmetic average.
✘ Median: The median is the middle value.
✘ Range: The range is the difference between highest and lowest.'),
('GST 110–321 · General Studies', 'Effective communication with a patient is best shown by', '["Active listening, eye contact appropriate to culture, and checking understanding", "Using medical jargon", "Interrupting to finish the patient''s sentences", "Giving false reassurance"]'::jsonb, 0, '✔ Active listening, eye contact appropriate to culture, and checking understanding: Two-way communication builds trust.

Why the other options are wrong:
✘ Interrupting to finish the patient''s sentences: This blocks communication.
✘ Using medical jargon: Jargon confuses patients.
✘ Giving false reassurance: This is a communication barrier.'),
('GST 110–321 · General Studies', 'An open-ended question to a patient would be', '["''Are you in pain, yes or no?''", "''Did you sleep?''", "''How have you been feeling since the operation?''", "''Is your name Ade?''"]'::jsonb, 2, '✔ ''How have you been feeling since the operation?'': Open questions encourage the patient to express themselves.

Why the other options are wrong:
✘ ''Are you in pain, yes or no?'': This is closed.
✘ ''Did you sleep?'': This is closed.
✘ ''Is your name Ade?'': This is closed.'),
('GST 110–321 · General Studies', 'A computer''s central processing unit (CPU) is', '["The screen", "The part that processes instructions and data", "The keyboard", "The printer"]'::jsonb, 1, '✔ The part that processes instructions and data: It is often called the brain of the computer.

Why the other options are wrong:
✘ The screen: That is an output device.
✘ The keyboard: That is an input device.
✘ The printer: That is an output device.'),
('GST 110–321 · General Studies', 'Which of these is an input device?', '["Printer", "Keyboard", "Speaker", "Monitor"]'::jsonb, 1, '✔ Keyboard: Input devices send data into the computer; others include the mouse and scanner.

Why the other options are wrong:
✘ Monitor: This is an output device.
✘ Printer: This is an output device.
✘ Speaker: This is an output device.'),
('GST 110–321 · General Studies', 'RAM in a computer is', '["A printer cartridge", "Temporary working memory that is lost when power is off", "An input device", "Permanent storage like a hard disk"]'::jsonb, 1, '✔ Temporary working memory that is lost when power is off: It holds data in use by running programmes.

Why the other options are wrong:
✘ Permanent storage like a hard disk: That is secondary storage.
✘ A printer cartridge: This is unrelated.
✘ An input device: RAM is memory.'),
('GST 110–321 · General Studies', 'A computer virus is', '["A malicious programme that copies itself and damages data or systems", "A part of the keyboard", "A useful system update", "An infection of the computer user"]'::jsonb, 0, '✔ A malicious programme that copies itself and damages data or systems: Antivirus software and safe practices protect against it.

Why the other options are wrong:
✘ An infection of the computer user: It infects computers, not people.
✘ A part of the keyboard: This is incorrect.
✘ A useful system update: It is harmful.'),
('GST 110–321 · General Studies', 'To protect patient data on a ward computer, the nurse should', '["Leave the screen open for others", "Write the password on the monitor", "Use a strong password, log out after use and never share login details", "Share one login among all staff"]'::jsonb, 2, '✔ Use a strong password, log out after use and never share login details: This keeps records confidential.

Why the other options are wrong:
✘ Leave the screen open for others: This exposes confidential data.
✘ Write the password on the monitor: This defeats security.
✘ Share one login among all staff: This prevents accountability.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The pelvis that is most favourable for childbirth is the', '["Gynaecoid pelvis", "Platypelloid pelvis", "Anthropoid pelvis", "Android pelvis"]'::jsonb, 0, '✔ Gynaecoid pelvis: It has a round brim, wide sub-pubic angle and blunt ischial spines, so the head descends easily.

Why the other options are wrong:
✘ Android pelvis: This heart-shaped, male-type pelvis favours deep transverse arrest and OP positions.
✘ Anthropoid pelvis: This long oval brim favours direct OP positions.
✘ Platypelloid pelvis: This flat pelvis causes problems at the brim.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The narrowest diameter of the pelvic brim normally is the', '["Anteroposterior (obstetric conjugate), about 11 cm", "Oblique diameter, 12 cm", "Transverse diameter of the brim, 13 cm", "Sacrocotyloid diameter of 20 cm"]'::jsonb, 0, '✔ Anteroposterior (obstetric conjugate), about 11 cm: The head enters the brim in the wider transverse or oblique diameter.

Why the other options are wrong:
✘ Transverse diameter of the brim, 13 cm: This is the widest brim diameter.
✘ Oblique diameter, 12 cm: This is wider than the AP.
✘ Sacrocotyloid diameter of 20 cm: This is not a true brim measurement of this size.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The widest diameter of the pelvic outlet is the', '["Transverse, 11 cm", "Bispinous, 8 cm", "Oblique, 9 cm", "Anteroposterior, about 13 cm"]'::jsonb, 3, '✔ Anteroposterior, about 13 cm: The head rotates to bring its long diameter into the outlet''s longest diameter.

Why the other options are wrong:
✘ Transverse, 11 cm: This is the narrowest outlet diameter (between the ischial tuberosities).
✘ Oblique, 9 cm: This is not correct.
✘ Bispinous, 8 cm: This is not the outlet''s widest diameter.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The ischial spines are important in labour because they', '["Form the sacral promontory", "Produce oxytocin", "Contain the uterine arteries", "Mark the level used to describe station of the presenting part"]'::jsonb, 3, '✔ Mark the level used to describe station of the presenting part: Station 0 means the presenting part is at the level of the spines.

Why the other options are wrong:
✘ Produce oxytocin: They are bone landmarks.
✘ Form the sacral promontory: The promontory is part of the sacrum.
✘ Contain the uterine arteries: These are not in the spines.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The anterior fontanelle is', '["Diamond shaped and closes by about 18 months", "Triangular and closes by 6 weeks", "Absent at birth", "Closed at birth"]'::jsonb, 0, '✔ Diamond shaped and closes by about 18 months: Its size and tension give clues about hydration and intracranial pressure.

Why the other options are wrong:
✘ Triangular and closes by 6 weeks: This describes the posterior fontanelle.
✘ Absent at birth: It is present at birth.
✘ Closed at birth: It is open at birth.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The presenting diameter of a well-flexed vertex is the', '["Submentobregmatic, 9.5 cm", "Occipitofrontal, 11.5 cm", "Suboccipitobregmatic, 9.5 cm", "Mentovertical, 13.5 cm"]'::jsonb, 2, '✔ Suboccipitobregmatic, 9.5 cm: Good flexion presents the smallest diameter.

Why the other options are wrong:
✘ Mentovertical, 13.5 cm: This is the brow presentation, usually too big for vaginal birth.
✘ Occipitofrontal, 11.5 cm: This is a deflexed head, as in OP positions.
✘ Submentobregmatic, 9.5 cm: This is the face presentation diameter.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Moulding of the fetal skull is', '["The overlapping of skull bones at the sutures as the head passes through the pelvis", "Infection of the scalp", "A swelling of the scalp from pressure", "Bleeding under the periosteum"]'::jsonb, 0, '✔ The overlapping of skull bones at the sutures as the head passes through the pelvis: It reduces head diameters; excessive moulding suggests obstruction.

Why the other options are wrong:
✘ A swelling of the scalp from pressure: That is caput succedaneum.
✘ Bleeding under the periosteum: That is cephalhaematoma.
✘ Infection of the scalp: This is unrelated.'),
('Midwifery · Reproductive Anatomy & Physiology', 'A cephalhaematoma differs from caput succedaneum because it', '["Does not cross suture lines and appears hours after birth", "Disappears within 24 hours", "Crosses suture lines and is present at birth", "Is pitting oedema"]'::jsonb, 0, '✔ Does not cross suture lines and appears hours after birth: It is bleeding under the periosteum and resolves over weeks.

Why the other options are wrong:
✘ Crosses suture lines and is present at birth: This describes caput.
✘ Disappears within 24 hours: Caput resolves in a day or two.
✘ Is pitting oedema: Caput pits; cephalhaematoma does not.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The hormone that maintains the corpus luteum in early pregnancy is', '["Oxytocin", "Human chorionic gonadotrophin (hCG)", "Insulin", "Prolactin"]'::jsonb, 1, '✔ Human chorionic gonadotrophin (hCG): hCG from the trophoblast is also the basis of pregnancy tests.

Why the other options are wrong:
✘ Oxytocin: This causes uterine contractions and milk ejection.
✘ Prolactin: This stimulates milk production.
✘ Insulin: This controls blood glucose.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Fertilisation normally takes place in the', '["Ampulla of the fallopian tube", "Cervix", "Uterine cavity", "Ovary"]'::jsonb, 0, '✔ Ampulla of the fallopian tube: The zygote then travels to the uterus over 3–4 days.

Why the other options are wrong:
✘ Uterine cavity: Implantation happens there, not fertilisation.
✘ Cervix: The cervix is not the site.
✘ Ovary: The ovary releases the ovum.'),
('Midwifery · Antenatal Care', 'A positive (diagnostic) sign of pregnancy is', '["Morning sickness", "Amenorrhoea", "Hearing the fetal heart or seeing the fetus on ultrasound", "Breast changes"]'::jsonb, 2, '✔ Hearing the fetal heart or seeing the fetus on ultrasound: Positive signs can only come from the fetus.

Why the other options are wrong:
✘ Amenorrhoea: This is a presumptive sign with other causes.
✘ Morning sickness: This is presumptive.
✘ Breast changes: This is presumptive.'),
('Midwifery · Antenatal Care', 'Quickening is first felt by a multigravida at about', '["40 weeks", "30 weeks", "16–18 weeks", "6 weeks"]'::jsonb, 2, '✔ 16–18 weeks: Primigravidae usually feel it later, at about 18–20 weeks.

Why the other options are wrong:
✘ 6 weeks: The fetus is too small then.
✘ 30 weeks: This is far too late.
✘ 40 weeks: Movements are felt much earlier.'),
('Midwifery · Antenatal Care', 'Using Naegele''s rule, if the first day of the last menstrual period was 10 January 2026, the expected date of delivery is', '["17 October 2026", "10 October 2026", "3 October 2026", "17 September 2026"]'::jsonb, 0, '✔ 17 October 2026: Add 7 days and 9 months (or subtract 3 months and add 7 days and a year).

Why the other options are wrong:
✘ 10 October 2026: 7 days were not added.
✘ 3 October 2026: 7 days were subtracted instead of added.
✘ 17 September 2026: Only 8 months were added.'),
('Midwifery · Antenatal Care', 'At 24 weeks, the fundal height is usually at about the', '["Xiphisternum", "Level of the umbilicus", "Symphysis pubis", "It cannot be felt"]'::jsonb, 1, '✔ Level of the umbilicus: At 36 weeks it reaches the xiphisternum; after that it may fall slightly as the head engages.

Why the other options are wrong:
✘ Symphysis pubis: This is about 12 weeks.
✘ Xiphisternum: This is about 36 weeks.
✘ It cannot be felt: It is palpable abdominally from 12 weeks.'),
('Midwifery · Antenatal Care', 'Under WHO guidance, the minimum number of antenatal contacts recommended is', '["Twenty", "Eight", "Two", "Four, as the current WHO minimum"]'::jsonb, 1, '✔ Eight: The 2016 model increased contacts from four to eight to improve outcomes.

Why the other options are wrong:
✘ Two: This is too few.
✘ Four, as the current WHO minimum: This was the older focused ANC model.
✘ Twenty: This is excessive for a normal pregnancy.'),
('Midwifery · Antenatal Care', 'Intermittent preventive treatment of malaria in pregnancy (IPTp) uses', '["Quinine daily throughout pregnancy", "Chloroquine weekly in the first trimester", "Artesunate injection monthly", "Sulfadoxine–pyrimethamine from the second trimester at each scheduled visit, at least a month apart"]'::jsonb, 3, '✔ Sulfadoxine–pyrimethamine from the second trimester at each scheduled visit, at least a month apart: It reduces maternal anaemia, placental malaria and low birth weight.

Why the other options are wrong:
✘ Chloroquine weekly in the first trimester: This is not the current regimen.
✘ Artesunate injection monthly: This is for severe malaria treatment.
✘ Quinine daily throughout pregnancy: This is not prophylaxis.'),
('Midwifery · Antenatal Care', 'Folic acid supplementation before and in early pregnancy prevents', '["Neural tube defects such as spina bifida", "Rickets", "Night blindness", "Twins"]'::jsonb, 0, '✔ Neural tube defects such as spina bifida: The neural tube closes by about 28 days after conception.

Why the other options are wrong:
✘ Rickets: Vitamin D prevents rickets.
✘ Night blindness: Vitamin A prevents this.
✘ Twins: It does not prevent twins.'),
('Midwifery · Antenatal Care', 'Lie describes the relationship between the', '["Denominator and the pelvis", "Fetal head and limbs", "Presenting part and the pelvis", "Long axis of the fetus and the long axis of the uterus"]'::jsonb, 3, '✔ Long axis of the fetus and the long axis of the uterus: Lie may be longitudinal, transverse or oblique.

Why the other options are wrong:
✘ Presenting part and the pelvis: That is presentation.
✘ Denominator and the pelvis: That is position.
✘ Fetal head and limbs: That is attitude.'),
('Midwifery · Antenatal Care', 'The denominator in a vertex presentation is the', '["Sacrum", "Mentum (chin)", "Acromion", "Occiput"]'::jsonb, 3, '✔ Occiput: Position is described by where the occiput lies in the pelvis, e.g. LOA.

Why the other options are wrong:
✘ Sacrum: This is the breech denominator.
✘ Mentum (chin): This is the face denominator.
✘ Acromion: This is the shoulder denominator.'),
('Midwifery · Antenatal Care', 'The commonest and most favourable position at the onset of labour is', '["Right occipitoposterior (ROP)", "Direct occipitoposterior", "Left occipitoanterior (LOA)", "Mentoposterior"]'::jsonb, 2, '✔ Left occipitoanterior (LOA): The occiput rotates easily forward under the symphysis.

Why the other options are wrong:
✘ Right occipitoposterior (ROP): This often prolongs labour.
✘ Direct occipitoposterior: This causes longer labour.
✘ Mentoposterior: This face position cannot deliver vaginally unless it rotates.'),
('Midwifery · Labour & Delivery', 'The first stage of labour ends with', '["Delivery of the placenta", "Full dilatation of the cervix (10 cm)", "Rupture of membranes", "Birth of the baby"]'::jsonb, 1, '✔ Full dilatation of the cervix (10 cm): The second stage then runs to birth of the baby.

Why the other options are wrong:
✘ Birth of the baby: That ends the second stage.
✘ Delivery of the placenta: That ends the third stage.
✘ Rupture of membranes: This can occur at any time.'),
('Midwifery · Labour & Delivery', 'The active phase of the first stage begins (WHO 2018) from a cervical dilatation of', '["5 cm", "10 cm", "8 cm", "1 cm"]'::jsonb, 0, '✔ 5 cm: WHO now uses 5 cm; older partographs used 4 cm.

Why the other options are wrong:
✘ 1 cm: This is the latent phase.
✘ 10 cm: This is full dilatation.
✘ 8 cm: The active phase starts earlier.'),
('Midwifery · Labour & Delivery', 'On the partograph, crossing the action line means', '["Labour is normal", "The baby has been born", "The placenta is delivered", "Labour is progressing too slowly and action such as review or augmentation is needed"]'::jsonb, 3, '✔ Labour is progressing too slowly and action such as review or augmentation is needed: The action line lies 4 hours to the right of the alert line.

Why the other options are wrong:
✘ Labour is normal: Normal progress stays left of the alert line.
✘ The baby has been born: This is not shown by the line.
✘ The placenta is delivered: This is not recorded by this line.'),
('Midwifery · Labour & Delivery', 'The fetal heart rate during labour is normally', '["40 beats per minute", "60–80 beats per minute", "180–200 beats per minute", "110–160 beats per minute"]'::jsonb, 3, '✔ 110–160 beats per minute: Rates outside this range need prompt assessment.

Why the other options are wrong:
✘ 60–80 beats per minute: This is fetal bradycardia.
✘ 180–200 beats per minute: This is fetal tachycardia.
✘ 40 beats per minute: This is severe bradycardia.'),
('Midwifery · Labour & Delivery', 'Meconium-stained liquor in a cephalic presentation may indicate', '["Twin pregnancy", "Fetal distress (hypoxia)", "Breech presentation always", "Normal labour always"]'::jsonb, 1, '✔ Fetal distress (hypoxia): The hypoxic fetus passes meconium; monitor closely and prepare for resuscitation.

Why the other options are wrong:
✘ Normal labour always: It is a warning sign.
✘ Breech presentation always: Meconium in breech may be mechanical, but this question is cephalic.
✘ Twin pregnancy: This is unrelated.'),
('Midwifery · Labour & Delivery', 'The correct order of the mechanism of normal labour is', '["Restitution first, then descent", "Extension, flexion, descent, internal rotation", "Internal rotation before descent", "Descent, flexion, internal rotation, extension, restitution, external rotation, then delivery of shoulders and body"]'::jsonb, 3, '✔ Descent, flexion, internal rotation, extension, restitution, external rotation, then delivery of shoulders and body: Each movement presents the smallest diameter.

Why the other options are wrong:
✘ Extension, flexion, descent, internal rotation: This is out of order.
✘ Restitution first, then descent: Restitution follows birth of the head.
✘ Internal rotation before descent: Descent occurs throughout.'),
('Midwifery · Labour & Delivery', 'Restitution is', '["Separation of the membranes", "Flexion of the head on the pelvic floor", "Delivery of the placenta", "The untwisting of the head after birth to realign with the shoulders"]'::jsonb, 3, '✔ The untwisting of the head after birth to realign with the shoulders: The occiput turns back one-eighth of a circle.

Why the other options are wrong:
✘ Delivery of the placenta: This is the third stage.
✘ Flexion of the head on the pelvic floor: This is flexion.
✘ Separation of the membranes: This is unrelated.'),
('Midwifery · Labour & Delivery', 'Active management of the third stage of labour includes', '["Pulling the cord hard without counter-pressure", "Giving diuretics", "Waiting 2 hours without any drug", "Oxytocin 10 IU IM within one minute of birth, controlled cord traction and uterine massage as needed"]'::jsonb, 3, '✔ Oxytocin 10 IU IM within one minute of birth, controlled cord traction and uterine massage as needed: It reduces postpartum haemorrhage.

Why the other options are wrong:
✘ Waiting 2 hours without any drug: This is expectant management and increases PPH risk.
✘ Pulling the cord hard without counter-pressure: This risks uterine inversion.
✘ Giving diuretics: These are irrelevant.'),
('Midwifery · Labour & Delivery', 'Signs of placental separation include', '["Fetal heart sounds heard", "Lengthening of the cord, a gush of blood and the uterus rising and becoming firm and globular", "Shortening of the cord", "The uterus becoming soft and broad"]'::jsonb, 1, '✔ Lengthening of the cord, a gush of blood and the uterus rising and becoming firm and globular: These show the placenta has separated.

Why the other options are wrong:
✘ Shortening of the cord: The cord lengthens.
✘ The uterus becoming soft and broad: It becomes firm and rounded.
✘ Fetal heart sounds heard: The baby is already born.'),
('Midwifery · Labour & Delivery', 'Delayed cord clamping in a well baby is recommended for', '["At least 1–3 minutes after birth", "2 hours", "Until the placenta delivers, in every case", "Never; clamp at once always"]'::jsonb, 0, '✔ At least 1–3 minutes after birth: It improves the baby''s iron stores.

Why the other options are wrong:
✘ Never; clamp at once always: Immediate clamping is only for babies needing resuscitation, per protocol.
✘ 2 hours: This is not recommended.
✘ Until the placenta delivers, in every case: This is not the guidance.'),
('Midwifery · Labour & Delivery', 'An episiotomy, if needed, is usually performed as a', '["Routine cut in every birth", "Vertical cut into the anus", "Incision of the cervix", "Mediolateral incision"]'::jsonb, 3, '✔ Mediolateral incision: It reduces the risk of extension into the anal sphincter compared with a midline cut.

Why the other options are wrong:
✘ Vertical cut into the anus: This is dangerous.
✘ Routine cut in every birth: Routine episiotomy is not recommended.
✘ Incision of the cervix: This is not an episiotomy.'),
('Midwifery · Labour & Delivery', 'A third-degree perineal tear involves the', '["Cervix", "Anal sphincter", "Perineal muscles but not the sphincter", "Skin only"]'::jsonb, 1, '✔ Anal sphincter: A fourth-degree tear also involves the anal mucosa; both need repair by a skilled person.

Why the other options are wrong:
✘ Skin only: That is first degree.
✘ Perineal muscles but not the sphincter: That is second degree.
✘ Cervix: This is a cervical tear.'),
('Midwifery · Labour & Delivery', 'In breech delivery, the attendant should', '["Keep hands off until the umbilicus is born, then assist with recognised manoeuvres", "Deliver the head first", "Push the fundus very hard throughout", "Pull the legs hard as soon as they appear"]'::jsonb, 0, '✔ Keep hands off until the umbilicus is born, then assist with recognised manoeuvres: Pulling on the breech causes extension of the arms and head.

Why the other options are wrong:
✘ Pull the legs hard as soon as they appear: This causes extension and entrapment.
✘ Push the fundus very hard throughout: Uncontrolled fundal pressure is unsafe.
✘ Deliver the head first: The head comes last in breech.'),
('Midwifery · Labour & Delivery', 'The main danger to the fetus in a breech delivery is', '["Hypothermia only", "Jaundice only", "Entrapment of the after-coming head with hypoxia", "Facial bruising only"]'::jsonb, 2, '✔ Entrapment of the after-coming head with hypoxia: The head has no time to mould.

Why the other options are wrong:
✘ Facial bruising only: This is minor.
✘ Hypothermia only: This is not the main danger.
✘ Jaundice only: This is not the main danger.'),
('Midwifery · Labour & Delivery', 'Persistent occipitoposterior position in labour typically causes', '["No pain", "Breech birth", "A very short labour", "Prolonged labour with backache and an early urge to push"]'::jsonb, 3, '✔ Prolonged labour with backache and an early urge to push: The deflexed head presents a larger diameter.

Why the other options are wrong:
✘ A very short labour: OP labour tends to be longer.
✘ No pain: Backache is typical.
✘ Breech birth: OP is a vertex presentation.'),
('Midwifery · Obstetric Emergencies', 'Primary postpartum haemorrhage is blood loss of', '["500 mL or more within 24 hours of birth", "500 mL after 6 weeks", "100 mL within a week", "50 mL in the first hour"]'::jsonb, 0, '✔ 500 mL or more within 24 hours of birth: Any loss that causes shock is PPH regardless of amount.

Why the other options are wrong:
✘ 100 mL within a week: This is too small.
✘ 500 mL after 6 weeks: That is outside the definition.
✘ 50 mL in the first hour: This is normal.'),
('Midwifery · Obstetric Emergencies', 'The commonest cause of primary PPH is', '["Breastfeeding", "Uterine atony", "Uterine rupture", "Coagulation disorder"]'::jsonb, 1, '✔ Uterine atony: The ''4 Ts'' are tone, trauma, tissue and thrombin; tone is the commonest.

Why the other options are wrong:
✘ Coagulation disorder: This is the least common T.
✘ Uterine rupture: This is a cause, but not the commonest.
✘ Breastfeeding: Breastfeeding helps the uterus contract.'),
('Midwifery · Obstetric Emergencies', 'The first action for PPH from atony is', '["Place the woman in a sitting position and wait", "Call for help and massage the uterus (rub up a contraction) while giving oxytocin", "Give antibiotics only", "Give a pint of water to drink"]'::jsonb, 1, '✔ Call for help and massage the uterus (rub up a contraction) while giving oxytocin: These quickly restore tone.

Why the other options are wrong:
✘ Give a pint of water to drink: This does not stop bleeding.
✘ Place the woman in a sitting position and wait: Delay is dangerous.
✘ Give antibiotics only: These do not stop bleeding.'),
('Midwifery · Obstetric Emergencies', 'Tranexamic acid in PPH should be given', '["Never in PPH", "Within 3 hours of birth (1 g IV)", "Orally once a week", "Only after 24 hours"]'::jsonb, 1, '✔ Within 3 hours of birth (1 g IV): Benefit is greatest when given early; it reduces deaths from bleeding.

Why the other options are wrong:
✘ Only after 24 hours: It is less effective later.
✘ Orally once a week: This is not the regimen.
✘ Never in PPH: It is recommended.'),
('Midwifery · Obstetric Emergencies', 'Eclampsia is defined as', '["Convulsions in a woman with pre-eclampsia not due to another cause", "Vomiting in early pregnancy", "Fainting in pregnancy", "Raised blood pressure alone"]'::jsonb, 0, '✔ Convulsions in a woman with pre-eclampsia not due to another cause: It can occur before, during or after labour.

Why the other options are wrong:
✘ Raised blood pressure alone: That is gestational hypertension.
✘ Fainting in pregnancy: This is not eclampsia.
✘ Vomiting in early pregnancy: This is morning sickness.'),
('Midwifery · Obstetric Emergencies', 'The drug of choice to prevent and treat eclamptic fits is', '["Diazepam as first choice", "Magnesium sulphate", "Paracetamol", "Oxytocin"]'::jsonb, 1, '✔ Magnesium sulphate: It is superior to diazepam and phenytoin for eclampsia.

Why the other options are wrong:
✘ Diazepam as first choice: Magnesium sulphate is preferred.
✘ Paracetamol: This does not prevent fits.
✘ Oxytocin: This contracts the uterus.'),
('Midwifery · Obstetric Emergencies', 'Signs of magnesium sulphate toxicity include', '["Fast breathing", "Increased urine output", "Loss of patellar reflexes, respiratory rate below 12 and low urine output", "Brisk reflexes"]'::jsonb, 2, '✔ Loss of patellar reflexes, respiratory rate below 12 and low urine output: Stop the drug and give calcium gluconate.

Why the other options are wrong:
✘ Brisk reflexes: These suggest under-treatment or irritability.
✘ Increased urine output: Low output raises toxicity risk.
✘ Fast breathing: Breathing is depressed.'),
('Midwifery · Obstetric Emergencies', 'The antidote to magnesium sulphate is', '["Calcium gluconate 10% IV", "Atropine", "Naloxone", "Vitamin K"]'::jsonb, 0, '✔ Calcium gluconate 10% IV: It reverses respiratory depression.

Why the other options are wrong:
✘ Naloxone: This is for opioids.
✘ Vitamin K: This is for warfarin.
✘ Atropine: This is for organophosphates.'),
('Midwifery · Obstetric Emergencies', 'Cord prolapse is managed immediately by', '["Pushing the cord back firmly into the uterus", "Waiting for spontaneous delivery", "Relieving pressure on the cord (knee-chest position or filling the bladder) and arranging urgent delivery", "Asking the woman to walk around"]'::jsonb, 2, '✔ Relieving pressure on the cord (knee-chest position or filling the bladder) and arranging urgent delivery: Cord compression causes fetal hypoxia.

Why the other options are wrong:
✘ Pushing the cord back firmly into the uterus: Handling causes spasm; avoid it.
✘ Waiting for spontaneous delivery: Delay can kill the fetus.
✘ Asking the woman to walk around: This increases compression.'),
('Midwifery · Obstetric Emergencies', 'Shoulder dystocia is first managed with the', '["Waiting for the next contraction for 30 minutes", "Fundal pressure", "Pulling hard on the head", "McRoberts manoeuvre with suprapubic pressure"]'::jsonb, 3, '✔ McRoberts manoeuvre with suprapubic pressure: These relieve most cases; never pull hard on the head.

Why the other options are wrong:
✘ Fundal pressure: This worsens impaction.
✘ Pulling hard on the head: This causes brachial plexus injury.
✘ Waiting for the next contraction for 30 minutes: Delay causes hypoxia.'),
('Midwifery · Obstetric Emergencies', 'Obstructed labour is suspected when', '["The fetal heart is normal and descent continues", "The cervix dilates normally", "Labour is fast and smooth", "There is no progress despite good contractions, with excessive moulding and a Bandl''s ring"]'::jsonb, 3, '✔ There is no progress despite good contractions, with excessive moulding and a Bandl''s ring: Prompt caesarean prevents rupture and fistula.

Why the other options are wrong:
✘ Labour is fast and smooth: This is normal.
✘ The cervix dilates normally: This is normal progress.
✘ The fetal heart is normal and descent continues: This is normal.'),
('Midwifery · Complications of Pregnancy', 'Painless, recurrent bright red bleeding in late pregnancy suggests', '["Ectopic pregnancy", "Placental abruption", "Placenta praevia", "Normal show"]'::jsonb, 2, '✔ Placenta praevia: Never do a vaginal examination outside theatre, because it can provoke massive bleeding.

Why the other options are wrong:
✘ Placental abruption: Abruption is usually painful with a tense uterus.
✘ Ectopic pregnancy: This occurs early in pregnancy.
✘ Normal show: A show is a small amount of mucus with blood.'),
('Midwifery · Complications of Pregnancy', 'Placental abruption typically presents with', '["Painless bleeding with a soft uterus", "Painful bleeding, a tense tender ''woody'' uterus and possible fetal distress", "No pain and no bleeding", "Only itching"]'::jsonb, 1, '✔ Painful bleeding, a tense tender ''woody'' uterus and possible fetal distress: Bleeding may be concealed, so shock may exceed visible loss.

Why the other options are wrong:
✘ Painless bleeding with a soft uterus: That suggests placenta praevia.
✘ No pain and no bleeding: This is not abruption.
✘ Only itching: This is unrelated.'),
('Midwifery · Complications of Pregnancy', 'Ruptured ectopic pregnancy presents with', '["Excessive vomiting only", "Swollen feet at term", "Sudden lower abdominal pain, shoulder-tip pain, a short history of missed period and shock", "Painless bleeding at term"]'::jsonb, 2, '✔ Sudden lower abdominal pain, shoulder-tip pain, a short history of missed period and shock: It is a surgical emergency.

Why the other options are wrong:
✘ Painless bleeding at term: This suggests placenta praevia.
✘ Excessive vomiting only: This suggests hyperemesis.
✘ Swollen feet at term: This is common oedema.'),
('Midwifery · Complications of Pregnancy', 'The commonest site of ectopic pregnancy is the', '["Ampulla of the fallopian tube", "Cervix", "Ovary", "Abdomen"]'::jsonb, 0, '✔ Ampulla of the fallopian tube: Tubal damage from PID is a major risk factor.

Why the other options are wrong:
✘ Ovary: This is rare.
✘ Cervix: This is rare.
✘ Abdomen: This is rare.'),
('Midwifery · Complications of Pregnancy', 'An abortion in which the cervix is open and products of conception are being passed is', '["Inevitable abortion", "Missed abortion", "Threatened abortion", "Complete abortion"]'::jsonb, 0, '✔ Inevitable abortion: The pregnancy cannot be saved.

Why the other options are wrong:
✘ Threatened abortion: The cervix is closed in threatened abortion.
✘ Missed abortion: In missed abortion the fetus has died but is retained with a closed cervix.
✘ Complete abortion: In complete abortion all products have passed and bleeding settles.'),
('Midwifery · Complications of Pregnancy', 'In threatened abortion, the cervix is', '["Fully dilated", "Removed", "Closed and the pregnancy may continue", "Open with products passed"]'::jsonb, 2, '✔ Closed and the pregnancy may continue: Rest and reassurance are given; most continue normally.

Why the other options are wrong:
✘ Open with products passed: That is inevitable or incomplete.
✘ Removed: This is not the case.
✘ Fully dilated: This is labour.'),
('Midwifery · Complications of Pregnancy', 'Post-abortion care (PAC) includes', '["Emergency treatment, family planning counselling and services, and community links", "Only discharge home without treatment", "Punishment of the woman", "Avoiding contraception"]'::jsonb, 0, '✔ Emergency treatment, family planning counselling and services, and community links: Uterine evacuation by MVA or misoprostol treats incomplete abortion.

Why the other options are wrong:
✘ Only discharge home without treatment: Care is needed.
✘ Punishment of the woman: PAC is non-judgemental.
✘ Avoiding contraception: Family planning prevents repeat unwanted pregnancy.'),
('Midwifery · Complications of Pregnancy', 'Anaemia in pregnancy is diagnosed (WHO) when the haemoglobin is below', '["5 g/dL as the first cut-off", "15 g/dL", "11 g/dL", "13 g/dL"]'::jsonb, 2, '✔ 11 g/dL: Severe anaemia is below 7 g/dL.

Why the other options are wrong:
✘ 15 g/dL: This is normal.
✘ 5 g/dL as the first cut-off: This is very severe.
✘ 13 g/dL: This is normal for pregnancy.'),
('Midwifery · Complications of Pregnancy', 'Hyperemesis gravidarum is', '["Normal morning sickness", "Vomiting due to malaria only", "Vomiting after delivery", "Severe persistent vomiting in pregnancy causing dehydration, ketosis and weight loss"]'::jsonb, 3, '✔ Severe persistent vomiting in pregnancy causing dehydration, ketosis and weight loss: It needs IV fluids, antiemetics and thiamine.

Why the other options are wrong:
✘ Normal morning sickness: That is milder.
✘ Vomiting due to malaria only: This is a different cause.
✘ Vomiting after delivery: That is postpartum.'),
('Midwifery · Complications of Pregnancy', 'Rhesus isoimmunisation can occur when', '["The mother is blood group O positive", "An Rh-negative mother carries an Rh-positive fetus", "An Rh-positive mother carries an Rh-negative fetus", "Both parents are Rh-negative"]'::jsonb, 1, '✔ An Rh-negative mother carries an Rh-positive fetus: Fetal cells sensitise the mother; anti-D prevents this.

Why the other options are wrong:
✘ An Rh-positive mother carries an Rh-negative fetus: This does not cause isoimmunisation.
✘ Both parents are Rh-negative: The fetus will be Rh-negative.
✘ The mother is blood group O positive: Rh-positive mothers are not at risk.'),
('Midwifery · Complications of Pregnancy', 'Anti-D immunoglobulin is given to an Rh-negative woman', '["Ten years after delivery", "Only to Rh-positive mothers", "To the baby only", "Within 72 hours of delivery of an Rh-positive baby, and after sensitising events"]'::jsonb, 3, '✔ Within 72 hours of delivery of an Rh-positive baby, and after sensitising events: It destroys fetal cells before the mother makes antibodies.

Why the other options are wrong:
✘ To the baby only: It is given to the mother.
✘ Only to Rh-positive mothers: They do not need it.
✘ Ten years after delivery: It must be given promptly.'),
('Midwifery · Puerperium & Breastfeeding', 'The puerperium lasts about', '["6 weeks after delivery", "24 hours", "6 days", "6 months"]'::jsonb, 0, '✔ 6 weeks after delivery: The reproductive organs return to their non-pregnant state.

Why the other options are wrong:
✘ 6 days: This is too short.
✘ 6 months: This is too long.
✘ 24 hours: This is too short.'),
('Midwifery · Puerperium & Breastfeeding', 'Lochia rubra is normally seen for about', '["The first 3–4 days after birth", "1 hour only", "Never; lochia is abnormal", "6 weeks"]'::jsonb, 0, '✔ The first 3–4 days after birth: It is red, then becomes serosa (pinkish-brown) and later alba (whitish).

Why the other options are wrong:
✘ 6 weeks: Lochia alba may last this long.
✘ 1 hour only: This is too short.
✘ Never; lochia is abnormal: Lochia is normal.'),
('Midwifery · Puerperium & Breastfeeding', 'Offensive lochia with fever after delivery suggests', '["Successful breastfeeding", "Puerperal sepsis", "Anaemia only", "Normal involution"]'::jsonb, 1, '✔ Puerperal sepsis: It needs prompt antibiotics and investigation.

Why the other options are wrong:
✘ Normal involution: Normal lochia is not offensive.
✘ Successful breastfeeding: This is unrelated.
✘ Anaemia only: This does not explain offensive lochia.'),
('Midwifery · Puerperium & Breastfeeding', 'After delivery, the uterus is no longer palpable abdominally by about', '["6 months", "1 day", "1 year", "10–14 days"]'::jsonb, 3, '✔ 10–14 days: It involutes about 1 cm a day.

Why the other options are wrong:
✘ 1 day: It is still palpable at the umbilicus.
✘ 6 months: It involutes much earlier.
✘ 1 year: This is far too late.'),
('Midwifery · Puerperium & Breastfeeding', 'Early initiation of breastfeeding means putting the baby to the breast within', '["1 hour of birth", "3 days of birth", "24 hours of birth", "1 week of birth"]'::jsonb, 0, '✔ 1 hour of birth: Early skin-to-skin contact and colostrum benefit the baby and help the uterus contract.

Why the other options are wrong:
✘ 24 hours of birth: This is late initiation.
✘ 3 days of birth: This is too late.
✘ 1 week of birth: This is too late.'),
('Midwifery · Puerperium & Breastfeeding', 'Colostrum is valuable because it', '["Should be discarded", "Causes jaundice", "Is rich in antibodies, protein and vitamin A, and acts as a laxative to clear meconium", "Has no nutritional value"]'::jsonb, 2, '✔ Is rich in antibodies, protein and vitamin A, and acts as a laxative to clear meconium: It is the baby''s ''first immunisation''.

Why the other options are wrong:
✘ Has no nutritional value: It is highly nutritious.
✘ Should be discarded: Discarding colostrum is a harmful practice.
✘ Causes jaundice: It helps clear bilirubin.'),
('Midwifery · Puerperium & Breastfeeding', 'A sign of good attachment at the breast is', '["Only the nipple in the mouth", "Chin touching the breast, mouth wide open, lower lip turned out and more areola visible above the mouth", "The baby''s chin away from the breast", "Cheeks sucked in with clicking sounds"]'::jsonb, 1, '✔ Chin touching the breast, mouth wide open, lower lip turned out and more areola visible above the mouth: Poor attachment causes sore nipples and low supply.

Why the other options are wrong:
✘ Cheeks sucked in with clicking sounds: These suggest poor attachment.
✘ Only the nipple in the mouth: This causes sore nipples.
✘ The baby''s chin away from the breast: This suggests poor attachment.'),
('Midwifery · Puerperium & Breastfeeding', 'Exclusive breastfeeding means', '["Breast milk plus formula", "Breast milk plus water", "Giving only breast milk, with no water or other foods, for the first 6 months", "Breast milk for 6 weeks only"]'::jsonb, 2, '✔ Giving only breast milk, with no water or other foods, for the first 6 months: Prescribed medicines, vitamins and ORS are allowed.

Why the other options are wrong:
✘ Breast milk plus water: Water is not part of exclusive breastfeeding.
✘ Breast milk plus formula: This is mixed feeding.
✘ Breast milk for 6 weeks only: The recommendation is 6 months.'),
('Midwifery · Care of the Newborn', 'The Apgar score assesses', '["Jaundice and rash", "Weight, length and head circumference", "Temperature and blood sugar", "Heart rate, respiratory effort, muscle tone, reflex irritability and colour"]'::jsonb, 3, '✔ Heart rate, respiratory effort, muscle tone, reflex irritability and colour: It is taken at 1 and 5 minutes; 7–10 is normal.

Why the other options are wrong:
✘ Weight, length and head circumference: These are anthropometric measurements.
✘ Temperature and blood sugar: These are not Apgar components.
✘ Jaundice and rash: These are not Apgar components.'),
('Midwifery · Care of the Newborn', 'A baby with a heart rate under 100, slow irregular breathing, some flexion, a grimace and blue extremities scores', '["10", "8", "5", "0"]'::jsonb, 2, '✔ 5: Heart rate 1, breathing 1, tone 1, reflex 1, colour 1.

Why the other options are wrong:
✘ 10: This is a perfect score.
✘ 0: This means no signs of life.
✘ 8: This overestimates the score.'),
('Midwifery · Care of the Newborn', 'The first step in resuscitating a newborn who is not breathing is', '["Drying, stimulating and keeping warm, then opening the airway and starting bag-and-mask ventilation within the golden minute", "Waiting for 10 minutes", "Giving drugs immediately", "Holding the baby upside down and slapping"]'::jsonb, 0, '✔ Drying, stimulating and keeping warm, then opening the airway and starting bag-and-mask ventilation within the golden minute: Most babies respond to ventilation.

Why the other options are wrong:
✘ Giving drugs immediately: Ventilation comes first.
✘ Holding the baby upside down and slapping: This is harmful.
✘ Waiting for 10 minutes: Delay causes brain damage.'),
('Midwifery · Care of the Newborn', 'Normal newborn body temperature is about', '["30 °C", "34–35 °C", "39 °C", "36.5–37.5 °C"]'::jsonb, 3, '✔ 36.5–37.5 °C: Hypothermia is a major cause of newborn death; keep warm.

Why the other options are wrong:
✘ 34–35 °C: This is hypothermia.
✘ 39 °C: This is fever.
✘ 30 °C: This is severe hypothermia.'),
('Midwifery · Care of the Newborn', 'For a small baby, the core features of kangaroo mother care are', '["Continuous skin-to-skin contact of a small baby on the mother''s chest with exclusive breastfeeding", "Bathing the baby in cold water", "Keeping the baby in a separate room", "Bottle feeding only"]'::jsonb, 0, '✔ Continuous skin-to-skin contact of a small baby on the mother''s chest with exclusive breastfeeding: It keeps the baby warm and reduces deaths in low-birth-weight babies.

Why the other options are wrong:
✘ Keeping the baby in a separate room: This reduces bonding.
✘ Bottle feeding only: Breastfeeding is encouraged.
✘ Bathing the baby in cold water: This causes hypothermia.'),
('Midwifery · Care of the Newborn', 'Low birth weight is defined as a birth weight below', '["3.5 kg", "2.5 kg", "4 kg", "1 kg only"]'::jsonb, 1, '✔ 2.5 kg: Very low birth weight is below 1.5 kg.

Why the other options are wrong:
✘ 3.5 kg: This is normal.
✘ 4 kg: This is normal or large.
✘ 1 kg only: This is extremely low birth weight.'),
('Midwifery · Care of the Newborn', 'Jaundice appearing within 24 hours of birth is', '["Caused by breastfeeding", "Always physiological", "Normal in all babies", "Pathological and needs urgent investigation"]'::jsonb, 3, '✔ Pathological and needs urgent investigation: Causes include haemolysis from Rh or ABO incompatibility.

Why the other options are wrong:
✘ Always physiological: Physiological jaundice appears after 24 hours.
✘ Normal in all babies: Early jaundice is never normal.
✘ Caused by breastfeeding: Breastfeeding jaundice appears later.'),
('Midwifery · Care of the Newborn', 'Vitamin K is given to newborns to prevent', '["Neonatal jaundice", "Haemorrhagic disease of the newborn", "Hypothermia", "Eye infection"]'::jsonb, 1, '✔ Haemorrhagic disease of the newborn: Newborns have low vitamin K; 1 mg IM is given at birth.

Why the other options are wrong:
✘ Neonatal jaundice: It does not prevent jaundice.
✘ Hypothermia: It does not prevent this.
✘ Eye infection: Tetracycline eye ointment prevents this.'),
('Midwifery · Care of the Newborn', 'Cord care for a newborn in high-mortality settings may include', '["Applying hot oil", "Applying cow dung", "Applying 4% chlorhexidine to the cord stump and keeping it clean and dry", "Covering with a tight dirty cloth"]'::jsonb, 2, '✔ Applying 4% chlorhexidine to the cord stump and keeping it clean and dry: This reduces omphalitis and deaths where home births are common.

Why the other options are wrong:
✘ Applying cow dung: This causes tetanus.
✘ Covering with a tight dirty cloth: This causes infection.
✘ Applying hot oil: This is harmful.'),
('Midwifery · Family Planning & Reproductive Health', 'The lactational amenorrhoea method (LAM) is effective only if', '["The baby is under 6 months, exclusively breastfed and periods have not returned", "Periods have returned", "The mother breastfeeds once a day", "The baby is 1 year old"]'::jsonb, 0, '✔ The baby is under 6 months, exclusively breastfed and periods have not returned: All three conditions must be met.

Why the other options are wrong:
✘ The mother breastfeeds once a day: Exclusive breastfeeding is required.
✘ The baby is 1 year old: LAM is only for the first 6 months.
✘ Periods have returned: Return of menses ends LAM''s protection.'),
('Midwifery · Family Planning & Reproductive Health', 'The copper IUCD prevents pregnancy mainly by', '["Blocking the fallopian tubes permanently", "Releasing oestrogen", "Killing the ovary", "Making the uterus hostile to sperm and preventing fertilisation"]'::jsonb, 3, '✔ Making the uterus hostile to sperm and preventing fertilisation: Copper ions are toxic to sperm; it lasts up to 10–12 years.

Why the other options are wrong:
✘ Releasing oestrogen: Copper IUCDs have no hormones.
✘ Blocking the fallopian tubes permanently: That is tubal ligation.
✘ Killing the ovary: This is not its action.'),
('Midwifery · Family Planning & Reproductive Health', 'A contraceptive method that also protects against sexually transmitted infections is the', '["Combined oral pill", "IUCD", "Condom", "Implant"]'::jsonb, 2, '✔ Condom: Barrier methods reduce STI and HIV transmission.

Why the other options are wrong:
✘ Combined oral pill: This does not protect against STIs.
✘ IUCD: This does not protect against STIs.
✘ Implant: This does not protect against STIs.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman on the combined pill who misses one pill should', '["Stop the pack permanently", "Take five pills at once", "Never take that pill again", "Take the missed pill as soon as she remembers and continue the rest as usual"]'::jsonb, 3, '✔ Take the missed pill as soon as she remembers and continue the rest as usual: One missed pill does not reduce protection significantly.

Why the other options are wrong:
✘ Stop the pack permanently: This is not necessary.
✘ Take five pills at once: This is not the advice.
✘ Never take that pill again: She should take it.'),
('Midwifery · Family Planning & Reproductive Health', 'Emergency contraception with levonorgestrel is most effective when taken', '["Only before sex", "Two weeks after sex", "Once a month routinely", "As soon as possible, within 72 hours of unprotected sex"]'::jsonb, 3, '✔ As soon as possible, within 72 hours of unprotected sex: Effectiveness falls with delay; a copper IUCD within 5 days is the most effective option.

Why the other options are wrong:
✘ Two weeks after sex: This is too late.
✘ Only before sex: It is used after.
✘ Once a month routinely: It is not a regular method.'),
('Midwifery · Family Planning & Reproductive Health', 'The Safe Motherhood Initiative was launched in', '["1987 in Nairobi", "1948 in Geneva", "2015 in New York", "1978 in Alma-Ata"]'::jsonb, 0, '✔ 1987 in Nairobi: It aimed to reduce maternal deaths through better maternal health services.

Why the other options are wrong:
✘ 1978 in Alma-Ata: That launched PHC.
✘ 1948 in Geneva: That is when WHO started.
✘ 2015 in New York: That launched the SDGs.'),
('Midwifery · Family Planning & Reproductive Health', 'The ''three delays'' model explains maternal deaths as delay in', '["Deciding to seek care, reaching a facility, and receiving adequate care at the facility", "Breastfeeding, weaning and immunising", "Paying, eating and sleeping", "Booking for antenatal care only"]'::jsonb, 0, '✔ Deciding to seek care, reaching a facility, and receiving adequate care at the facility: Each delay is targeted by community education, transport and facility readiness.

Why the other options are wrong:
✘ Booking for antenatal care only: This is not the model.
✘ Breastfeeding, weaning and immunising: These are child health issues.
✘ Paying, eating and sleeping: This is not the model.'),
('Midwifery · Drugs in Midwifery', 'Misoprostol can be used in midwifery to', '["Treat neonatal jaundice", "Prevent and treat postpartum haemorrhage where oxytocin is unavailable", "Prevent eclampsia", "Stop labour contractions"]'::jsonb, 1, '✔ Prevent and treat postpartum haemorrhage where oxytocin is unavailable: It is heat stable and given orally or sublingually.

Why the other options are wrong:
✘ Stop labour contractions: It stimulates contractions.
✘ Treat neonatal jaundice: This is not its use.
✘ Prevent eclampsia: Magnesium sulphate is used.'),
('Midwifery · Drugs in Midwifery', 'Ergometrine is contraindicated in women with', '["Breastfeeding", "Hypertension or pre-eclampsia", "Anaemia only", "Normal labour"]'::jsonb, 1, '✔ Hypertension or pre-eclampsia: It causes vasoconstriction and can raise blood pressure dangerously.

Why the other options are wrong:
✘ Anaemia only: Anaemia is not a contraindication.
✘ Normal labour: It may be used in normal labour if BP is normal.
✘ Breastfeeding: This is not the main contraindication.'),
('Midwifery · Drugs in Midwifery', 'Nifedipine is used in pregnancy to', '["Treat malaria", "Lower high blood pressure and delay preterm labour (tocolysis)", "Stop PPH", "Induce labour"]'::jsonb, 1, '✔ Lower high blood pressure and delay preterm labour (tocolysis): It relaxes smooth muscle in vessels and uterus.

Why the other options are wrong:
✘ Induce labour: It relaxes the uterus.
✘ Treat malaria: It has no antimalarial action.
✘ Stop PPH: It would worsen uterine relaxation.'),
('Midwifery · Drugs in Midwifery', 'Antenatal corticosteroids (dexamethasone) are given when preterm birth is expected to', '["Stop labour", "Increase the mother''s appetite", "Mature the fetal lungs and reduce respiratory distress syndrome", "Treat maternal infection"]'::jsonb, 2, '✔ Mature the fetal lungs and reduce respiratory distress syndrome: They are given between about 24 and 34 weeks.

Why the other options are wrong:
✘ Increase the mother''s appetite: This is not the purpose.
✘ Stop labour: They do not stop labour.
✘ Treat maternal infection: Steroids do not treat infection.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Council Q&A Review (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Council Q&A Review (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Council Q&A Review (Dec 2026)'
 group by programme order by programme;

commit;
