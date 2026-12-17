-- General Nursing practice bank 3: use of English, logic and general studies, anatomy and physiology, midwifery, pharmacology and dose calculations, med-surg priorities and investigations, community health, foundation, mental health, management, child health, nutrition, microbiology, emergencies, eyes, ENT, skin and cancer care
-- (445 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 39
--   GNS 111–221 · Foundation of Nursing: 36
--   GNS 112/227 · Nutrition & Dietetics: 14
--   GNS 122–320 · Medical-Surgical Nursing: 102
--   GNS 123–313 · Primary Health Care & Community Health: 33
--   GNS 124 · Microbiology & Infection Control: 17
--   GNS 125–223 · Pharmacology: 35
--   GNS 312/321 · Child Health: 15
--   GNS 314 · Mental Health Nursing: 22
--   GNS 315 · Emergency & Disaster Nursing: 15
--   GST 110–321 · General Studies: 38
--   GST 310 · Management, Ethics & Professional Practice: 15
--   Midwifery · Care of the Newborn: 8
--   Midwifery · Complications of Pregnancy: 14
--   Midwifery · Family Planning & Reproductive Health: 6
--   Midwifery · Labour & Delivery: 12
--   Midwifery · Professional Practice: 8
--   Midwifery · Reproductive Anatomy & Physiology: 16
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GST 110–321 · General Studies', 'In the sentence "The nurse quickly checked the drip", the word "quickly" is', '["An adverb", "An adjective", "A preposition", "A noun"]'::jsonb, 0, '✔ An adverb: It describes how the action (checked) was done.

Why the other options are wrong:
✘ An adjective: Adjectives describe nouns.
✘ A noun: A noun names a person, place or thing.
✘ A preposition: Prepositions show relationships, such as "in" or "on".'),
('GST 110–321 · General Studies', 'Choose the correctly spelt word.', '["Haemorrhage", "Haemorage", "Hemorage", "Haemmorrhage"]'::jsonb, 0, '✔ Haemorrhage: It is spelt with "ae" in British English and a double "r".

Why the other options are wrong:
✘ Haemorage: Missing an "r" and the "h".
✘ Hemorage: Missing letters.
✘ Haemmorrhage: Extra "m".'),
('GST 110–321 · General Studies', 'The plural of "diagnosis" is', '["Diagnosises", "Diagnoses", "Diagnosis''", "Diagnosi"]'::jsonb, 1, '✔ Diagnoses: Words ending in "-is" from Greek usually change to "-es".

Why the other options are wrong:
✘ Diagnosises: Not correct.
✘ Diagnosi: Not correct.
✘ Diagnosis'': That is a possessive form.'),
('GST 110–321 · General Studies', 'The plural of "bacterium" is', '["Bacteries", "Bacteria", "Bacterias", "Bacteriums"]'::jsonb, 1, '✔ Bacteria: Latin "-um" nouns take "-a" in the plural.

Why the other options are wrong:
✘ Bacteriums: Not standard.
✘ Bacterias: "Bacteria" is already plural.
✘ Bacteries: Not correct.'),
('GST 110–321 · General Studies', 'Choose the sentence with correct subject–verb agreement.', '["Each of the nurses have a uniform", "The patients is waiting", "The list of patients is on the desk", "The list of patients are on the desk"]'::jsonb, 2, '✔ The list of patients is on the desk: The subject is "list" (singular), so "is" is correct.

Why the other options are wrong:
✘ The list of patients are on the desk: "List" is singular.
✘ The patients is waiting: "Patients" needs "are".
✘ Each of the nurses have a uniform: "Each" takes a singular verb, "has".'),
('GST 110–321 · General Studies', 'A word opposite in meaning to "benign" is', '["Gentle", "Malignant", "Mild", "Harmless"]'::jsonb, 1, '✔ Malignant: These two describe tumours that do or do not spread.

Why the other options are wrong:
✘ Harmless: A synonym, not an antonym.
✘ Gentle: Similar meaning.
✘ Mild: Similar meaning.'),
('GST 110–321 · General Studies', 'A synonym of "commence" is', '["End", "Begin", "Delay", "Stop"]'::jsonb, 1, '✔ Begin: Both mean to start.

Why the other options are wrong:
✘ End: Antonym.
✘ Delay: Different meaning.
✘ Stop: Antonym.'),
('GST 110–321 · General Studies', 'Which of these is a complete sentence?', '["The patient slept well last night.", "Because the patient slept.", "After the ward round.", "Sleeping well last night."]'::jsonb, 0, '✔ The patient slept well last night.: It has a subject and a verb and expresses a complete thought.

Why the other options are wrong:
✘ Because the patient slept.: A dependent clause alone.
✘ Sleeping well last night.: No subject or finite verb.
✘ After the ward round.: A phrase only.'),
('GST 110–321 · General Studies', 'In formal report writing, it is best to', '["Use clear, concise and objective language", "Write very long sentences with many ideas", "Use slang and emojis", "Include personal opinions as facts"]'::jsonb, 0, '✔ Use clear, concise and objective language: Reports should be factual and easy to follow.

Why the other options are wrong:
✘ Use slang and emojis: Not appropriate.
✘ Write very long sentences with many ideas: Reduces clarity.
✘ Include personal opinions as facts: Not objective.'),
('GST 110–321 · General Studies', 'A summary of a passage should', '["Be longer than the passage", "Copy the whole passage word for word", "State the main points briefly in your own words", "Add new ideas not in the passage"]'::jsonb, 2, '✔ State the main points briefly in your own words: It leaves out examples and repetition.

Why the other options are wrong:
✘ Copy the whole passage word for word: That is not summarising.
✘ Add new ideas not in the passage: A summary keeps to the original.
✘ Be longer than the passage: Summaries are shorter.'),
('GST 110–321 · General Studies', 'The prefix "hyper-" means', '["Around", "Above or excessive", "Between", "Below or deficient"]'::jsonb, 1, '✔ Above or excessive: For example, hypertension means high blood pressure.

Why the other options are wrong:
✘ Below or deficient: That is "hypo-".
✘ Around: That is "peri-".
✘ Between: That is "inter-".'),
('GST 110–321 · General Studies', 'The suffix "-ectomy" means', '["Visual examination", "Inflammation", "Surgical opening", "Surgical removal"]'::jsonb, 3, '✔ Surgical removal: For example, appendicectomy.

Why the other options are wrong:
✘ Inflammation: That is "-itis".
✘ Visual examination: That is "-scopy".
✘ Surgical opening: That is "-otomy" or "-ostomy" for a created opening.'),
('GST 110–321 · General Studies', 'The suffix "-itis" means', '["Removal", "Tumour", "Inflammation", "Pain"]'::jsonb, 2, '✔ Inflammation: For example, hepatitis, tonsillitis.

Why the other options are wrong:
✘ Removal: That is "-ectomy".
✘ Pain: That is "-algia".
✘ Tumour: That is "-oma".'),
('GST 110–321 · General Studies', 'The term "bradycardia" means', '["Irregular heart rate only", "Heart enlargement", "Slow heart rate", "Fast heart rate"]'::jsonb, 2, '✔ Slow heart rate: "Brady-" means slow, "-cardia" refers to the heart.

Why the other options are wrong:
✘ Fast heart rate: That is tachycardia.
✘ Heart enlargement: That is cardiomegaly.
✘ Irregular heart rate only: That is arrhythmia.'),
('GST 110–321 · General Studies', '"Dysphagia" means', '["Difficulty swallowing", "Painful urination", "Difficulty breathing", "Difficulty speaking"]'::jsonb, 0, '✔ Difficulty swallowing: "Dys-" means difficult, "-phagia" means eating or swallowing.

Why the other options are wrong:
✘ Difficulty speaking: That is dysphasia or dysarthria.
✘ Difficulty breathing: That is dyspnoea.
✘ Painful urination: That is dysuria.'),
('GST 110–321 · General Studies', 'A deductive argument reasons', '["Without any premises", "From general premises to a specific conclusion", "From feelings only", "From specific observations to a general rule"]'::jsonb, 1, '✔ From general premises to a specific conclusion: If the premises are true and the logic valid, the conclusion must be true.

Why the other options are wrong:
✘ From specific observations to a general rule: That is inductive reasoning.
✘ Without any premises: Arguments need premises.
✘ From feelings only: That is not logical reasoning.'),
('GST 110–321 · General Studies', '"All mammals breathe air. A whale is a mammal. Therefore a whale breathes air." This is an example of', '["A syllogism (deductive reasoning)", "Inductive reasoning", "An opinion", "A fallacy"]'::jsonb, 0, '✔ A syllogism (deductive reasoning): Two premises lead to a necessary conclusion.

Why the other options are wrong:
✘ Inductive reasoning: Induction generalises from cases.
✘ A fallacy: The reasoning is valid.
✘ An opinion: It is a logical argument.'),
('GST 110–321 · General Studies', 'Attacking the person instead of their argument is the fallacy called', '["Red herring", "Ad hominem", "Begging the question", "Straw man"]'::jsonb, 1, '✔ Ad hominem: The argument should be judged on evidence, not on who makes it.

Why the other options are wrong:
✘ Straw man: Misrepresenting an argument to attack it.
✘ Begging the question: Assuming what one is trying to prove.
✘ Red herring: Introducing an irrelevant topic.'),
('GST 110–321 · General Studies', 'The scientific method begins with', '["Guessing the answer and stopping", "Observation and a question, followed by a hypothesis that can be tested", "Publishing the conclusion", "Ignoring evidence"]'::jsonb, 1, '✔ Observation and a question, followed by a hypothesis that can be tested: Experiments and analysis follow.

Why the other options are wrong:
✘ Publishing the conclusion: That comes last.
✘ Guessing the answer and stopping: Not scientific.
✘ Ignoring evidence: Not scientific.'),
('GST 110–321 · General Studies', 'A theory in science is', '["A well-tested explanation supported by much evidence", "A proven fact that can never change", "An opinion of one scientist", "A wild guess"]'::jsonb, 0, '✔ A well-tested explanation supported by much evidence: Theories can still be revised with new evidence.

Why the other options are wrong:
✘ A wild guess: That is speculation.
✘ A proven fact that can never change: Science stays open to revision.
✘ An opinion of one scientist: Theories rest on evidence.'),
('GST 110–321 · General Studies', 'Nigeria gained independence from Britain on', '["29 May 1999", "1 October 1960", "12 June 1993", "1 October 1963"]'::jsonb, 1, '✔ 1 October 1960: It became a republic on 1 October 1963.

Why the other options are wrong:
✘ 1 October 1963: That is the date it became a republic.
✘ 12 June 1993: Date of a presidential election.
✘ 29 May 1999: Return to civilian rule.'),
('GST 110–321 · General Studies', 'The three largest ethnic groups in Nigeria are', '["Hausa-Fulani, Yoruba and Igbo", "Kanuri, Nupe and Edo", "Ibibio, Urhobo and Igala", "Ijaw, Tiv and Efik"]'::jsonb, 0, '✔ Hausa-Fulani, Yoruba and Igbo: Nigeria has over 250 ethnic groups.

Why the other options are wrong:
✘ Ijaw, Tiv and Efik: Important groups, but not the three largest.
✘ Kanuri, Nupe and Edo: Not the three largest.
✘ Ibibio, Urhobo and Igala: Not the three largest.'),
('GST 110–321 · General Studies', 'Cultural sensitivity in nursing means', '["Ignoring culture entirely", "Imposing the nurse''s own culture", "Respecting patients'' beliefs, values and practices while providing safe care", "Refusing care to other groups"]'::jsonb, 2, '✔ Respecting patients'' beliefs, values and practices while providing safe care: Ask about preferences rather than assume.

Why the other options are wrong:
✘ Imposing the nurse''s own culture: Not sensitive.
✘ Ignoring culture entirely: Culture affects health and care.
✘ Refusing care to other groups: Discriminatory.'),
('GST 110–321 · General Studies', 'Citizenship education teaches', '["Rights, duties and responsibilities of citizens in society", "Only national songs", "How to break laws safely", "How to avoid paying taxes"]'::jsonb, 0, '✔ Rights, duties and responsibilities of citizens in society: It promotes good governance and participation.

Why the other options are wrong:
✘ How to avoid paying taxes: Not citizenship education.
✘ Only national songs: Too narrow.
✘ How to break laws safely: Not the purpose.'),
('GST 110–321 · General Studies', 'The Nigerian constitution currently in use is the', '["1914 Amalgamation document", "1999 Constitution (as amended)", "1960 Independence Constitution", "1979 Constitution"]'::jsonb, 1, '✔ 1999 Constitution (as amended): It came into force on 29 May 1999.

Why the other options are wrong:
✘ 1960 Independence Constitution: Replaced.
✘ 1979 Constitution: Replaced.
✘ 1914 Amalgamation document: Not a constitution in force.'),
('GST 110–321 · General Studies', 'The amalgamation of the Northern and Southern Protectorates of Nigeria took place in', '["1967", "1960", "1914", "1900"]'::jsonb, 2, '✔ 1914: Under Lord Lugard.

Why the other options are wrong:
✘ 1960: Independence year.
✘ 1900: Protectorates were declared around this time, not amalgamated.
✘ 1967: The civil war began.'),
('GST 110–321 · General Studies', 'Peace and conflict resolution skills useful to nurses include', '["Shouting louder than others", "Avoiding all communication", "Gossip", "Active listening, negotiation and mediation"]'::jsonb, 3, '✔ Active listening, negotiation and mediation: These reduce workplace and community conflict.

Why the other options are wrong:
✘ Shouting louder than others: Escalates conflict.
✘ Gossip: Worsens conflict.
✘ Avoiding all communication: Leaves conflict unresolved.'),
('GST 110–321 · General Studies', 'Philosophy is best described as', '["The study of populations", "The study of drugs", "The study of fundamental questions about knowledge, reality, values and reasoning", "The study of plants"]'::jsonb, 2, '✔ The study of fundamental questions about knowledge, reality, values and reasoning: Ethics is a branch of philosophy.

Why the other options are wrong:
✘ The study of plants: That is botany.
✘ The study of drugs: That is pharmacology.
✘ The study of populations: That is demography.'),
('GST 110–321 · General Studies', 'Epistemology is the branch of philosophy that studies', '["Beauty", "Right and wrong", "Knowledge and how we know things", "Existence and reality"]'::jsonb, 2, '✔ Knowledge and how we know things: It asks what counts as evidence.

Why the other options are wrong:
✘ Beauty: That is aesthetics.
✘ Right and wrong: That is ethics.
✘ Existence and reality: That is metaphysics.'),
('GST 110–321 · General Studies', 'The branch of philosophy that deals with moral principles is', '["Aesthetics", "Logic", "Ethics", "Metaphysics"]'::jsonb, 2, '✔ Ethics: Nursing ethics applies moral principles to care.

Why the other options are wrong:
✘ Logic: The study of reasoning.
✘ Aesthetics: The study of beauty.
✘ Metaphysics: The study of reality.'),
('GNS 110–220 · Anatomy & Physiology', 'The kidneys receive about what proportion of the cardiac output at rest?', '["About 2%", "About 75%", "About 20–25%", "None"]'::jsonb, 2, '✔ About 20–25%: This high flow allows continuous filtration of the blood.

Why the other options are wrong:
✘ About 2%: Far too low.
✘ About 75%: Far too high.
✘ None: The kidneys have a rich blood supply.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal glomerular filtration rate in a healthy adult is about', '["2 ml per minute", "12 ml per minute", "120 ml per minute", "1200 ml per minute"]'::jsonb, 2, '✔ 120 ml per minute: About 180 litres a day are filtered, but most is reabsorbed.

Why the other options are wrong:
✘ 12 ml per minute: This indicates severe kidney failure.
✘ 1200 ml per minute: Far too high.
✘ 2 ml per minute: Near kidney failure.'),
('GNS 110–220 · Anatomy & Physiology', 'Most water and sodium are reabsorbed in the', '["Bladder", "Glomerulus", "Proximal convoluted tubule", "Ureter"]'::jsonb, 2, '✔ Proximal convoluted tubule: About two-thirds of filtrate is reabsorbed here.

Why the other options are wrong:
✘ Glomerulus: Filtration happens here.
✘ Bladder: The bladder stores urine.
✘ Ureter: Ureters carry urine.'),
('GNS 110–220 · Anatomy & Physiology', 'The loop of Henle''s main role is to', '["Create a concentration gradient that allows the kidney to make concentrated urine", "Produce renin", "Filter blood", "Store urine"]'::jsonb, 0, '✔ Create a concentration gradient that allows the kidney to make concentrated urine: Loop diuretics act here.

Why the other options are wrong:
✘ Filter blood: That is the glomerulus.
✘ Store urine: That is the bladder.
✘ Produce renin: The juxtaglomerular cells make renin.'),
('GNS 110–220 · Anatomy & Physiology', 'Renin is released by the kidney when', '["Blood pressure is very high", "Blood pressure or blood flow to the kidney falls", "The patient eats sugar", "Urine is dilute"]'::jsonb, 1, '✔ Blood pressure or blood flow to the kidney falls: It activates angiotensin and aldosterone to raise BP.

Why the other options are wrong:
✘ Blood pressure is very high: Release falls.
✘ The patient eats sugar: Unrelated.
✘ Urine is dilute: Not the trigger.'),
('GNS 110–220 · Anatomy & Physiology', 'The ureters carry urine from the', '["Bladder to the kidneys", "Bladder to the outside", "Liver to the kidneys", "Kidneys to the bladder"]'::jsonb, 3, '✔ Kidneys to the bladder: Peristalsis moves urine down.

Why the other options are wrong:
✘ Bladder to the outside: That is the urethra.
✘ Liver to the kidneys: Not the route.
✘ Bladder to the kidneys: Urine flows the other way.'),
('GNS 110–220 · Anatomy & Physiology', 'The female urethra is about', '["50 cm long", "20 cm long", "1 mm long", "4 cm long"]'::jsonb, 3, '✔ 4 cm long: Its shortness makes UTIs commoner in women; the male urethra is about 20 cm.

Why the other options are wrong:
✘ 20 cm long: That is the male length.
✘ 1 mm long: Too short.
✘ 50 cm long: Far too long.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal capacity of the adult bladder before a strong urge is about', '["2 litres", "50 ml", "5 litres", "300–500 ml"]'::jsonb, 3, '✔ 300–500 ml: The urge to void begins at about 200–300 ml.

Why the other options are wrong:
✘ 50 ml: Too small.
✘ 5 litres: Far too large.
✘ 2 litres: Too large.'),
('GNS 110–220 · Anatomy & Physiology', 'Saliva contains the enzyme', '["Salivary amylase, which begins starch digestion", "Pepsin", "Lipase from the pancreas", "Trypsin"]'::jsonb, 0, '✔ Salivary amylase, which begins starch digestion: Saliva also moistens food and contains lysozyme.

Why the other options are wrong:
✘ Pepsin: Made in the stomach.
✘ Lipase from the pancreas: Not in saliva in significant amounts.
✘ Trypsin: From the pancreas.'),
('GNS 110–220 · Anatomy & Physiology', 'Pepsin digests', '["Starch", "Fibre", "Proteins in the stomach", "Fats"]'::jsonb, 2, '✔ Proteins in the stomach: It is activated from pepsinogen by acid.

Why the other options are wrong:
✘ Starch: Amylase digests starch.
✘ Fats: Lipase digests fats.
✘ Fibre: Humans cannot digest fibre.'),
('GNS 110–220 · Anatomy & Physiology', 'Pancreatic juice is alkaline because it contains', '["Glucose", "Bile salts", "Bicarbonate", "Hydrochloric acid"]'::jsonb, 2, '✔ Bicarbonate: It neutralises acid from the stomach in the duodenum.

Why the other options are wrong:
✘ Hydrochloric acid: That is in the stomach.
✘ Bile salts: From the liver.
✘ Glucose: Not a component.'),
('GNS 110–220 · Anatomy & Physiology', 'The liver stores glucose as', '["Fat only", "Protein", "Glycogen", "Starch"]'::jsonb, 2, '✔ Glycogen: Glucagon releases it when blood glucose falls.

Why the other options are wrong:
✘ Starch: Plants store starch.
✘ Fat only: Excess is also stored as fat, but glycogen is the store.
✘ Protein: Not the storage form.'),
('GNS 110–220 · Anatomy & Physiology', 'Functions of the liver include', '["Pumping blood", "Filtering urine", "Making plasma proteins and clotting factors, storing glycogen and vitamins, detoxifying drugs, and making bile", "Producing insulin"]'::jsonb, 2, '✔ Making plasma proteins and clotting factors, storing glycogen and vitamins, detoxifying drugs, and making bile: Liver failure affects all of these.

Why the other options are wrong:
✘ Pumping blood: That is the heart.
✘ Producing insulin: That is the pancreas.
✘ Filtering urine: That is the kidney.'),
('GNS 110–220 · Anatomy & Physiology', 'The large intestine mainly absorbs', '["Vitamin B12", "Most proteins", "Most fats", "Water and electrolytes"]'::jsonb, 3, '✔ Water and electrolytes: Bacteria there also make vitamin K.

Why the other options are wrong:
✘ Most proteins: Absorbed in the small intestine.
✘ Most fats: Absorbed in the small intestine.
✘ Vitamin B12: Absorbed in the terminal ileum.'),
('GNS 110–220 · Anatomy & Physiology', 'The spleen''s functions include', '["Producing insulin", "Making urine", "Producing bile", "Removing old red cells and fighting infection"]'::jsonb, 3, '✔ Removing old red cells and fighting infection: Patients without a spleen need vaccines against encapsulated bacteria.

Why the other options are wrong:
✘ Producing bile: Liver.
✘ Producing insulin: Pancreas.
✘ Making urine: Kidney.'),
('GNS 110–220 · Anatomy & Physiology', 'The thymus is important for', '["Producing red blood cells in adults", "Making bile", "Controlling heart rate", "Maturation of T lymphocytes in childhood"]'::jsonb, 3, '✔ Maturation of T lymphocytes in childhood: It shrinks after puberty.

Why the other options are wrong:
✘ Producing red blood cells in adults: Bone marrow does this.
✘ Making bile: Liver.
✘ Controlling heart rate: Not its role.'),
('GNS 110–220 · Anatomy & Physiology', 'Lymph returns to the blood through the', '["Thoracic duct and right lymphatic duct into the subclavian veins", "Lungs", "Kidneys", "Liver"]'::jsonb, 0, '✔ Thoracic duct and right lymphatic duct into the subclavian veins: Lymph nodes filter it on the way.

Why the other options are wrong:
✘ Kidneys: Not the route.
✘ Lungs: Not the route.
✘ Liver: Not the route.'),
('GNS 110–220 · Anatomy & Physiology', 'Antibodies are produced by', '["Plasma cells derived from B lymphocytes", "Red blood cells", "Neutrophils", "Platelets"]'::jsonb, 0, '✔ Plasma cells derived from B lymphocytes: They neutralise and tag pathogens.

Why the other options are wrong:
✘ Red blood cells: They carry oxygen.
✘ Platelets: They help clotting.
✘ Neutrophils: They are phagocytes.'),
('GNS 110–220 · Anatomy & Physiology', 'The anterior pituitary is controlled by the', '["Hypothalamus through releasing hormones in the portal blood vessels", "Thyroid alone", "Heart", "Kidneys"]'::jsonb, 0, '✔ Hypothalamus through releasing hormones in the portal blood vessels: The posterior pituitary receives nerve fibres from the hypothalamus.

Why the other options are wrong:
✘ Kidneys: Not the controller.
✘ Heart: Not the controller.
✘ Thyroid alone: The thyroid is controlled by the pituitary.'),
('GNS 110–220 · Anatomy & Physiology', 'Thyroid-stimulating hormone (TSH) rises when', '["The patient sleeps", "Thyroid hormone levels are high", "Thyroid hormone levels are low (primary hypothyroidism)", "Blood glucose is high"]'::jsonb, 2, '✔ Thyroid hormone levels are low (primary hypothyroidism): Negative feedback raises TSH.

Why the other options are wrong:
✘ Thyroid hormone levels are high: TSH falls.
✘ Blood glucose is high: Unrelated.
✘ The patient sleeps: Not the trigger.'),
('GNS 110–220 · Anatomy & Physiology', 'Cortisol is produced by the', '["Pancreas", "Thyroid", "Adrenal cortex", "Adrenal medulla"]'::jsonb, 2, '✔ Adrenal cortex: It raises blood glucose and suppresses inflammation.

Why the other options are wrong:
✘ Adrenal medulla: Makes adrenaline.
✘ Thyroid: Makes thyroxine.
✘ Pancreas: Makes insulin.'),
('GNS 110–220 · Anatomy & Physiology', 'Oxytocin is produced in the hypothalamus and released from the', '["Ovary", "Placenta only", "Anterior pituitary", "Posterior pituitary"]'::jsonb, 3, '✔ Posterior pituitary: It contracts the uterus and ejects milk.

Why the other options are wrong:
✘ Anterior pituitary: Releases prolactin, not oxytocin.
✘ Ovary: Makes oestrogen and progesterone.
✘ Placenta only: Not the main source.'),
('GNS 110–220 · Anatomy & Physiology', 'Ovulation is triggered by a surge of', '["Prolactin", "Insulin", "Luteinising hormone (LH)", "Thyroxine"]'::jsonb, 2, '✔ Luteinising hormone (LH): It occurs about 14 days before the next period.

Why the other options are wrong:
✘ Insulin: Unrelated.
✘ Prolactin: Prolactin suppresses ovulation.
✘ Thyroxine: Not the trigger.'),
('GNS 110–220 · Anatomy & Physiology', 'After ovulation, the corpus luteum secretes mainly', '["Progesterone", "Testosterone", "Adrenaline", "Insulin"]'::jsonb, 0, '✔ Progesterone: It prepares the endometrium for implantation.

Why the other options are wrong:
✘ Testosterone: Not mainly.
✘ Insulin: Unrelated.
✘ Adrenaline: Unrelated.'),
('GNS 110–220 · Anatomy & Physiology', 'Human chorionic gonadotrophin (hCG) is produced by the', '["Anterior pituitary of the mother", "Ovary only", "Trophoblast of the developing placenta", "Fetal liver"]'::jsonb, 2, '✔ Trophoblast of the developing placenta: It maintains the corpus luteum and is detected by pregnancy tests.

Why the other options are wrong:
✘ Anterior pituitary of the mother: Not the source.
✘ Ovary only: Not the source.
✘ Fetal liver: Not the source.'),
('GNS 110–220 · Anatomy & Physiology', 'Testosterone is produced mainly by the', '["Seminal vesicles", "Leydig (interstitial) cells of the testes", "Prostate", "Sertoli cells"]'::jsonb, 1, '✔ Leydig (interstitial) cells of the testes: It drives male sex characteristics and sperm production.

Why the other options are wrong:
✘ Sertoli cells: These support sperm development.
✘ Prostate: Not the source.
✘ Seminal vesicles: Not the source.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal pH of blood is kept stable mainly by', '["Buffers (especially bicarbonate), the lungs and the kidneys", "The spleen", "The stomach only", "The skin"]'::jsonb, 0, '✔ Buffers (especially bicarbonate), the lungs and the kidneys: Lungs adjust CO2 quickly; kidneys adjust bicarbonate slowly.

Why the other options are wrong:
✘ The stomach only: Not the main regulator.
✘ The skin: Not the main regulator.
✘ The spleen: Not the main regulator.'),
('GNS 110–220 · Anatomy & Physiology', 'Homeostasis means', '["A type of disease", "The study of bones", "Rapid change in the body", "Maintenance of a stable internal environment"]'::jsonb, 3, '✔ Maintenance of a stable internal environment: Negative feedback is the main mechanism.

Why the other options are wrong:
✘ Rapid change in the body: Opposite.
✘ A type of disease: Not a disease.
✘ The study of bones: Not the meaning.'),
('GNS 110–220 · Anatomy & Physiology', 'Negative feedback means that a change', '["Is ignored", "Is amplified further", "Triggers responses that reverse it, returning to normal", "Causes disease always"]'::jsonb, 2, '✔ Triggers responses that reverse it, returning to normal: For example, a rise in temperature triggers sweating.

Why the other options are wrong:
✘ Is amplified further: That is positive feedback.
✘ Is ignored: Not feedback.
✘ Causes disease always: Not the meaning.'),
('GNS 110–220 · Anatomy & Physiology', 'An example of positive feedback in the body is', '["Body temperature control", "Control of blood glucose", "Blood pressure control by baroreceptors", "Oxytocin and contractions in labour"]'::jsonb, 3, '✔ Oxytocin and contractions in labour: Each contraction increases oxytocin release until the baby is born.

Why the other options are wrong:
✘ Control of blood glucose: Negative feedback.
✘ Body temperature control: Negative feedback.
✘ Blood pressure control by baroreceptors: Negative feedback.'),
('GNS 110–220 · Anatomy & Physiology', 'The epidermis is made of', '["Stratified squamous epithelium without blood vessels", "Nervous tissue only", "Muscle tissue", "Bone"]'::jsonb, 0, '✔ Stratified squamous epithelium without blood vessels: It is nourished from the dermis below.

Why the other options are wrong:
✘ Muscle tissue: Not the epidermis.
✘ Bone: Not the epidermis.
✘ Nervous tissue only: Not the epidermis.'),
('GNS 110–220 · Anatomy & Physiology', 'Melanin in the skin', '["Produces sweat", "Protects against ultraviolet radiation and gives skin its colour", "Stores fat", "Makes vitamin C"]'::jsonb, 1, '✔ Protects against ultraviolet radiation and gives skin its colour: Melanocytes make it.

Why the other options are wrong:
✘ Stores fat: Not melanin''s role.
✘ Produces sweat: Sweat glands do.
✘ Makes vitamin C: Not its role.'),
('GNS 110–220 · Anatomy & Physiology', 'Sweat glands help regulate temperature by', '["Storing heat", "Producing sweat that cools the body as it evaporates", "Producing oil only", "Making the body warmer"]'::jsonb, 1, '✔ Producing sweat that cools the body as it evaporates: In high humidity, evaporation and cooling are reduced.

Why the other options are wrong:
✘ Making the body warmer: They cool.
✘ Storing heat: Not their role.
✘ Producing oil only: That is sebaceous glands.'),
('GNS 110–220 · Anatomy & Physiology', 'The axial skeleton includes the', '["Skull, vertebral column, ribs and sternum", "Arms and legs", "Shoulder girdle only", "Pelvic girdle only"]'::jsonb, 0, '✔ Skull, vertebral column, ribs and sternum: The appendicular skeleton is the limbs and girdles.

Why the other options are wrong:
✘ Arms and legs: Appendicular.
✘ Pelvic girdle only: Appendicular.
✘ Shoulder girdle only: Appendicular.'),
('GNS 110–220 · Anatomy & Physiology', 'Red bone marrow in adults is found mainly in', '["The shafts of all long bones", "Teeth", "Flat bones such as the sternum, pelvis and vertebrae, and the ends of long bones", "The skull sutures only"]'::jsonb, 2, '✔ Flat bones such as the sternum, pelvis and vertebrae, and the ends of long bones: Bone marrow biopsies are taken from the iliac crest.

Why the other options are wrong:
✘ The shafts of all long bones: Mostly yellow (fatty) marrow in adults.
✘ The skull sutures only: Not the main sites.
✘ Teeth: No marrow.'),
('GNS 110–220 · Anatomy & Physiology', 'Osteoblasts are cells that', '["Break down bone", "Carry oxygen", "Produce antibodies", "Build new bone"]'::jsonb, 3, '✔ Build new bone: Osteoclasts break bone down.

Why the other options are wrong:
✘ Break down bone: Osteoclasts.
✘ Carry oxygen: Red cells.
✘ Produce antibodies: Plasma cells.'),
('GNS 110–220 · Anatomy & Physiology', 'The cornea''s main function is to', '["Refract (focus) light entering the eye", "Detect light", "Produce tears", "Control pupil size"]'::jsonb, 0, '✔ Refract (focus) light entering the eye: It is transparent and has no blood vessels.

Why the other options are wrong:
✘ Detect light: The retina does this.
✘ Control pupil size: The iris does this.
✘ Produce tears: The lacrimal gland does this.'),
('GNS 110–220 · Anatomy & Physiology', 'The Eustachian tube connects the', '["Middle ear to the nasopharynx", "Mouth to the stomach", "Inner ear to the brain", "Nose to the eye"]'::jsonb, 0, '✔ Middle ear to the nasopharynx: It equalises pressure on both sides of the eardrum.

Why the other options are wrong:
✘ Inner ear to the brain: That is the auditory nerve.
✘ Nose to the eye: That is the nasolacrimal duct.
✘ Mouth to the stomach: That is the oesophagus.'),
('GNS 110–220 · Anatomy & Physiology', 'Taste buds are found mainly on the', '["Teeth", "Tongue", "Nose", "Lips only"]'::jsonb, 1, '✔ Tongue: Taste works with smell to give flavour.

Why the other options are wrong:
✘ Teeth: No taste buds.
✘ Lips only: Not the main site.
✘ Nose: The nose senses smell.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Blood volume in pregnancy increases by about', '["40–50%", "Nothing", "5%", "100%"]'::jsonb, 0, '✔ 40–50%: Plasma rises more than red cells, causing physiological haemodilution.

Why the other options are wrong:
✘ 5%: Too little.
✘ 100%: Too much.
✘ Nothing: It rises markedly.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Physiological anaemia of pregnancy occurs because', '["Plasma volume rises more than red cell mass", "Red cells are destroyed faster", "Iron absorption stops", "The fetus drinks maternal blood"]'::jsonb, 0, '✔ Plasma volume rises more than red cell mass: Haemoglobin falls slightly even with good iron stores.

Why the other options are wrong:
✘ Red cells are destroyed faster: Not the main cause.
✘ The fetus drinks maternal blood: Not how it works.
✘ Iron absorption stops: Absorption actually increases.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Supine hypotension in late pregnancy is caused by', '["Dehydration only", "The uterus compressing the inferior vena cava when the woman lies flat on her back", "Standing too long", "Overeating"]'::jsonb, 1, '✔ The uterus compressing the inferior vena cava when the woman lies flat on her back: Turning her to the left side relieves it.

Why the other options are wrong:
✘ Overeating: Unrelated.
✘ Dehydration only: Not the mechanism.
✘ Standing too long: Different mechanism.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Heartburn in pregnancy is common because', '["The stomach makes no acid", "Of infection always", "Progesterone relaxes the lower oesophageal sphincter and the uterus pushes up on the stomach", "Of too much water"]'::jsonb, 2, '✔ Progesterone relaxes the lower oesophageal sphincter and the uterus pushes up on the stomach: Small meals and sitting upright help.

Why the other options are wrong:
✘ The stomach makes no acid: It still makes acid.
✘ Of infection always: Not usually.
✘ Of too much water: Unrelated.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Constipation in pregnancy is mainly due to', '["The baby blocking the anus", "Progesterone slowing gut movement, and iron tablets", "Excess fibre intake", "Increased gut motility"]'::jsonb, 1, '✔ Progesterone slowing gut movement, and iron tablets: Fluids, fibre and activity help.

Why the other options are wrong:
✘ Excess fibre intake: Fibre helps.
✘ Increased gut motility: Motility is reduced.
✘ The baby blocking the anus: Not the cause.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Frequency of micturition in early pregnancy is caused by', '["Urinary infection always", "Reduced kidney blood flow", "Pressure of the enlarging uterus on the bladder and increased kidney filtration", "Diabetes always"]'::jsonb, 2, '✔ Pressure of the enlarging uterus on the bladder and increased kidney filtration: It improves in the second trimester and returns near term.

Why the other options are wrong:
✘ Urinary infection always: Must exclude UTI, but it is usually physiological.
✘ Diabetes always: Not usually.
✘ Reduced kidney blood flow: Blood flow increases.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The placenta is fully formed by about', '["36 weeks", "2 weeks", "12 weeks of pregnancy", "Birth"]'::jsonb, 2, '✔ 12 weeks of pregnancy: It then takes over hormone production from the corpus luteum.

Why the other options are wrong:
✘ 2 weeks: Too early.
✘ 36 weeks: It is functional much earlier.
✘ Birth: Far too late.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Functions of the placenta include', '["Producing fetal urine", "Pumping fetal blood", "Gas exchange, nutrition, excretion, hormone production and partial barrier protection", "Breathing for the mother"]'::jsonb, 2, '✔ Gas exchange, nutrition, excretion, hormone production and partial barrier protection: Some drugs and infections can still cross.

Why the other options are wrong:
✘ Pumping fetal blood: The fetal heart pumps blood.
✘ Producing fetal urine: The fetal kidneys do.
✘ Breathing for the mother: Not a function.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The umbilical cord normally contains', '["Three veins", "One artery and two veins", "Two arteries and two veins", "Two arteries and one vein in Wharton''s jelly"]'::jsonb, 3, '✔ Two arteries and one vein in Wharton''s jelly: A single artery may be linked with fetal anomalies.

Why the other options are wrong:
✘ One artery and two veins: Reversed.
✘ Two arteries and two veins: Not normal.
✘ Three veins: Not normal.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The umbilical vein carries', '["Liquor", "Oxygenated blood from the placenta to the fetus", "Deoxygenated blood to the placenta", "Urine"]'::jsonb, 1, '✔ Oxygenated blood from the placenta to the fetus: The arteries return deoxygenated blood to the placenta.

Why the other options are wrong:
✘ Deoxygenated blood to the placenta: That is the arteries.
✘ Urine: Not blood.
✘ Liquor: Not its content.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The ductus venosus in the fetus', '["Drains urine", "Connects the pulmonary artery to the aorta", "Lets blood from the umbilical vein bypass the liver", "Connects the two atria"]'::jsonb, 2, '✔ Lets blood from the umbilical vein bypass the liver: It closes after birth.

Why the other options are wrong:
✘ Connects the pulmonary artery to the aorta: That is the ductus arteriosus.
✘ Connects the two atria: That is the foramen ovale.
✘ Drains urine: Not its role.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The foramen ovale allows fetal blood to pass from the', '["Liver to the heart", "Right atrium to the left atrium, bypassing the lungs", "Aorta to the pulmonary artery", "Left ventricle to the aorta"]'::jsonb, 1, '✔ Right atrium to the left atrium, bypassing the lungs: It closes when lung breathing raises left atrial pressure.

Why the other options are wrong:
✘ Left ventricle to the aorta: That is normal flow.
✘ Aorta to the pulmonary artery: Not correct.
✘ Liver to the heart: Not correct.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The normal volume of amniotic fluid at term is about', '["10 litres", "50 ml", "5 litres", "800 ml to 1 litre"]'::jsonb, 3, '✔ 800 ml to 1 litre: Too much is polyhydramnios; too little is oligohydramnios.

Why the other options are wrong:
✘ 50 ml: Severe oligohydramnios.
✘ 5 litres: Severe polyhydramnios.
✘ 10 litres: Not realistic.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The fetal skull diameter that engages when the head is well flexed is the', '["Submento-vertical, 11.5 cm", "Mento-vertical, 13.5 cm", "Suboccipito-bregmatic, 9.5 cm", "Occipito-frontal, 11.5 cm"]'::jsonb, 2, '✔ Suboccipito-bregmatic, 9.5 cm: The smallest diameter makes labour easiest.

Why the other options are wrong:
✘ Mento-vertical, 13.5 cm: Brow presentation.
✘ Occipito-frontal, 11.5 cm: Deflexed head.
✘ Submento-vertical, 11.5 cm: Face presentation sweeping the perineum.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The anterior fontanelle (bregma) is', '["Closed at birth", "Triangular, at the back of the head", "Diamond-shaped, where the frontal, sagittal and coronal sutures meet", "Located over the ear"]'::jsonb, 2, '✔ Diamond-shaped, where the frontal, sagittal and coronal sutures meet: It closes by about 18 months.

Why the other options are wrong:
✘ Triangular, at the back of the head: That is the posterior fontanelle.
✘ Closed at birth: It is open.
✘ Located over the ear: Not its location.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The pelvic outlet''s anteroposterior diameter can increase in labour because', '["The coccyx moves backwards", "The pubic bones separate widely", "The ilium folds inwards", "The sacrum disappears"]'::jsonb, 0, '✔ The coccyx moves backwards: Squatting and upright positions also help.

Why the other options are wrong:
✘ The pubic bones separate widely: Only slightly.
✘ The ilium folds inwards: Not possible.
✘ The sacrum disappears: Not possible.'),
('Midwifery · Labour & Delivery', 'The latent phase of the first stage of labour is when', '["The placenta is delivered", "The baby is being born", "The cervix effaces and dilates slowly up to about 5 cm", "Contractions have stopped"]'::jsonb, 2, '✔ The cervix effaces and dilates slowly up to about 5 cm: It can last many hours, especially in first labours.

Why the other options are wrong:
✘ The baby is being born: Second stage.
✘ The placenta is delivered: Third stage.
✘ Contractions have stopped: Not labour.'),
('Midwifery · Labour & Delivery', 'In a normal labour, contractions in the active phase are usually', '["Lasting 5 minutes each", "1 in an hour", "10 in 10 minutes", "3–5 in 10 minutes, each lasting 40–60 seconds or more"]'::jsonb, 3, '✔ 3–5 in 10 minutes, each lasting 40–60 seconds or more: Recorded on the partograph.

Why the other options are wrong:
✘ 1 in an hour: Too infrequent.
✘ 10 in 10 minutes: Hyperstimulation.
✘ Lasting 5 minutes each: Dangerous.'),
('Midwifery · Labour & Delivery', 'Descent of the head on abdominal palpation is recorded in', '["Centimetres of dilatation", "Degrees of temperature", "Kilograms", "Fifths palpable above the pelvic brim"]'::jsonb, 3, '✔ Fifths palpable above the pelvic brim: 5/5 is free above the brim; 0/5 is fully descended.

Why the other options are wrong:
✘ Centimetres of dilatation: That is cervical dilatation.
✘ Kilograms: Weight.
✘ Degrees of temperature: Not relevant.'),
('Midwifery · Labour & Delivery', 'Bearing down in the second stage should usually', '["Be forced from 4 cm", "Start before full dilatation", "Be done only between contractions", "Follow the woman''s own urge to push during contractions"]'::jsonb, 3, '✔ Follow the woman''s own urge to push during contractions: Prolonged breath-holding (Valsalva) is not encouraged.

Why the other options are wrong:
✘ Start before full dilatation: Causes cervical swelling and tears.
✘ Be done only between contractions: Push with contractions.
✘ Be forced from 4 cm: Too early.'),
('Midwifery · Labour & Delivery', 'Crowning is when', '["The placenta appears", "The head stays visible at the vulva between contractions", "Labour starts", "The membranes rupture"]'::jsonb, 1, '✔ The head stays visible at the vulva between contractions: The perineum should be guarded and the head delivered slowly.

Why the other options are wrong:
✘ The placenta appears: Third stage.
✘ Labour starts: Not crowning.
✘ The membranes rupture: Not crowning.'),
('Midwifery · Labour & Delivery', 'Immediately after the birth of the head, the midwife should', '["Feel for the cord around the neck and loosen it if present", "Leave the room", "Push the head back in", "Pull the head down hard"]'::jsonb, 0, '✔ Feel for the cord around the neck and loosen it if present: If tight and cannot be slipped over, it may be clamped and cut.

Why the other options are wrong:
✘ Pull the head down hard: Risks injury.
✘ Leave the room: The baby is not yet born.
✘ Push the head back in: Never.'),
('Midwifery · Labour & Delivery', 'The normal duration of the third stage with active management is usually', '["Up to about 30 minutes", "24 hours", "2 minutes always", "6 hours"]'::jsonb, 0, '✔ Up to about 30 minutes: A placenta not delivered by then is "retained" and needs action.

Why the other options are wrong:
✘ 6 hours: Far too long.
✘ 2 minutes always: Often takes longer.
✘ 24 hours: Dangerous.'),
('Midwifery · Labour & Delivery', 'A retained placenta is managed by', '["Pulling the cord hard without contraction", "Giving a laxative", "Emptying the bladder, giving oxytocin, trying controlled cord traction again, and manual removal under anaesthesia if needed", "Waiting at home for days"]'::jsonb, 2, '✔ Emptying the bladder, giving oxytocin, trying controlled cord traction again, and manual removal under anaesthesia if needed: There is high PPH risk.

Why the other options are wrong:
✘ Pulling the cord hard without contraction: Risks inversion.
✘ Waiting at home for days: Dangerous.
✘ Giving a laxative: Irrelevant.'),
('Midwifery · Labour & Delivery', 'Uterine inversion is suspected when after delivery there is', '["Severe pain and shock with a mass at the vulva and no fundus felt abdominally", "Normal lochia", "Mild cramping only", "A well-contracted fundus at the umbilicus"]'::jsonb, 0, '✔ Severe pain and shock with a mass at the vulva and no fundus felt abdominally: Replace the uterus immediately and treat shock.

Why the other options are wrong:
✘ A well-contracted fundus at the umbilicus: Normal.
✘ Mild cramping only: Normal after-pains.
✘ Normal lochia: Normal.'),
('Midwifery · Labour & Delivery', 'Fourth stage of labour refers to', '["The first hour or two after delivery of the placenta, when close observation for PPH is needed", "Six weeks after birth", "The latent phase", "Delivery of the second twin"]'::jsonb, 0, '✔ The first hour or two after delivery of the placenta, when close observation for PPH is needed: Monitor fundus, bleeding and vital signs often.

Why the other options are wrong:
✘ Delivery of the second twin: Not the meaning.
✘ The latent phase: Different.
✘ Six weeks after birth: That is the puerperium.'),
('Midwifery · Labour & Delivery', 'Pain relief options in labour include', '["Alcohol", "Support, breathing and movement, warm water, nitrous oxide, opioids and epidural analgesia", "Nothing at all", "Only general anaesthesia"]'::jsonb, 1, '✔ Support, breathing and movement, warm water, nitrous oxide, opioids and epidural analgesia: Choice depends on the woman and facility.

Why the other options are wrong:
✘ Only general anaesthesia: Not routine.
✘ Nothing at all: Many options exist.
✘ Alcohol: Unsafe.'),
('Midwifery · Labour & Delivery', 'A woman with an epidural in labour needs', '["Walking unassisted immediately", "Oral food in large amounts", "Regular blood pressure checks, bladder care and monitoring of the fetal heart", "No monitoring"]'::jsonb, 2, '✔ Regular blood pressure checks, bladder care and monitoring of the fetal heart: Hypotension and urinary retention are common.

Why the other options are wrong:
✘ No monitoring: Unsafe.
✘ Walking unassisted immediately: Leg weakness risks falls.
✘ Oral food in large amounts: Not appropriate.'),
('Midwifery · Care of the Newborn', 'The newborn loses heat fastest by', '["Breathing only", "Crying", "Feeding", "Evaporation from wet skin immediately after birth"]'::jsonb, 3, '✔ Evaporation from wet skin immediately after birth: Dry the baby at once and place skin-to-skin.

Why the other options are wrong:
✘ Breathing only: Minor.
✘ Feeding: Not heat loss.
✘ Crying: Not the main route.'),
('Midwifery · Care of the Newborn', 'The "warm chain" for newborns includes', '["Leaving the baby wet on a cold table", "Warm delivery room, immediate drying, skin-to-skin, early breastfeeding, delayed bathing and warm transport", "Separating mother and baby", "Bathing immediately in cold water"]'::jsonb, 1, '✔ Warm delivery room, immediate drying, skin-to-skin, early breastfeeding, delayed bathing and warm transport: It prevents hypothermia.

Why the other options are wrong:
✘ Bathing immediately in cold water: Causes hypothermia.
✘ Leaving the baby wet on a cold table: Causes heat loss.
✘ Separating mother and baby: Increases hypothermia risk.'),
('Midwifery · Care of the Newborn', 'The first bath of a healthy newborn should be delayed for at least', '["It should never be bathed", "5 minutes", "24 hours", "1 week"]'::jsonb, 2, '✔ 24 hours: This reduces hypothermia and keeps the vernix, which protects the skin.

Why the other options are wrong:
✘ 5 minutes: Too soon.
✘ 1 week: Not necessary to delay so long.
✘ It should never be bathed: Bathing is fine once stable.'),
('Midwifery · Care of the Newborn', 'Meconium is', '["The first dark green sticky stool, passed in the first 24–48 hours", "The first urine", "Vernix", "Vomit"]'::jsonb, 0, '✔ The first dark green sticky stool, passed in the first 24–48 hours: Stools change to yellow as feeding is established.

Why the other options are wrong:
✘ The first urine: Not meconium.
✘ Vomit: Not meconium.
✘ Vernix: Not meconium.'),
('Midwifery · Care of the Newborn', 'A newborn who has not passed meconium within 48 hours should be assessed for', '["Hirschsprung''s disease, imperforate anus or meconium ileus", "Overfeeding", "Normal development", "Teething"]'::jsonb, 0, '✔ Hirschsprung''s disease, imperforate anus or meconium ileus: Delayed passage is a warning sign.

Why the other options are wrong:
✘ Normal development: Not normal.
✘ Overfeeding: Not the concern.
✘ Teething: Unrelated.'),
('Midwifery · Care of the Newborn', 'Sticky eyes with mild discharge in a newborn after day 3, without redness, usually need', '["Cleaning with cooled boiled water from inner to outer corner, and review if worsening", "Immediate surgery", "No hygiene at all", "Breast milk squirted into the eye always"]'::jsonb, 0, '✔ Cleaning with cooled boiled water from inner to outer corner, and review if worsening: True conjunctivitis needs treatment.

Why the other options are wrong:
✘ Immediate surgery: Not needed.
✘ Breast milk squirted into the eye always: Not recommended practice.
✘ No hygiene at all: Cleaning is needed.'),
('Midwifery · Care of the Newborn', 'Neonatal sepsis may present with', '["Only a high fever", "Poor feeding, lethargy, temperature instability, breathing difficulty or jaundice", "Normal crying only", "Vigorous feeding and good weight gain"]'::jsonb, 1, '✔ Poor feeding, lethargy, temperature instability, breathing difficulty or jaundice: Signs are often subtle; treat urgently with antibiotics.

Why the other options are wrong:
✘ Only a high fever: Newborns may be cold instead.
✘ Vigorous feeding and good weight gain: Reassuring.
✘ Normal crying only: Not sepsis.'),
('Midwifery · Care of the Newborn', 'The newborn''s stomach capacity on day 1 is about', '["5–7 ml per feed", "1 litre", "60 ml", "200 ml"]'::jsonb, 0, '✔ 5–7 ml per feed: Small frequent colostrum feeds match this.

Why the other options are wrong:
✘ 200 ml: Far too large.
✘ 1 litre: Far too large.
✘ 60 ml: More like day 7.'),
('GNS 125–223 · Pharmacology', 'A child weighing 15 kg needs paracetamol 15 mg/kg. The dose is', '["30 mg", "15 mg", "1500 mg", "225 mg"]'::jsonb, 3, '✔ 225 mg: 15 × 15 = 225 mg, given up to 4 times a day.

Why the other options are wrong:
✘ 15 mg: That is the per-kg dose only.
✘ 1500 mg: Far too much.
✘ 30 mg: Not the calculation.'),
('GNS 125–223 · Pharmacology', 'Amoxicillin suspension is 125 mg in 5 ml. A dose of 250 mg needs', '["5 ml", "20 ml", "2.5 ml", "10 ml"]'::jsonb, 3, '✔ 10 ml: 250 ÷ 125 × 5 = 10 ml.

Why the other options are wrong:
✘ 5 ml: Only 125 mg.
✘ 2.5 ml: Only 62.5 mg.
✘ 20 ml: 500 mg.'),
('GNS 125–223 · Pharmacology', 'A patient needs 1.5 g of a drug supplied as 500 mg tablets. How many tablets?', '["1.5", "15", "3", "5"]'::jsonb, 2, '✔ 3: 1.5 g = 1500 mg; 1500 ÷ 500 = 3.

Why the other options are wrong:
✘ 1.5: Forgets to convert grams to milligrams.
✘ 5: Not correct.
✘ 15: Not correct.'),
('GNS 125–223 · Pharmacology', '1 milligram equals', '["1 gram", "100 micrograms", "1000 micrograms", "10 micrograms"]'::jsonb, 2, '✔ 1000 micrograms: And 1 gram equals 1000 milligrams.

Why the other options are wrong:
✘ 100 micrograms: Not correct.
✘ 10 micrograms: Not correct.
✘ 1 gram: 1 g is 1000 mg.'),
('GNS 125–223 · Pharmacology', 'Heparin 5000 units is ordered. The vial contains 25,000 units in 5 ml. The volume is', '["2 ml", "1 ml", "0.5 ml", "5 ml"]'::jsonb, 1, '✔ 1 ml: 5000 ÷ 25,000 × 5 = 1 ml.

Why the other options are wrong:
✘ 5 ml: That is the whole vial (25,000 units).
✘ 0.5 ml: 2500 units.
✘ 2 ml: 10,000 units.'),
('GNS 125–223 · Pharmacology', 'An infusion of 500 ml is to run over 4 hours by pump. The rate is', '["2000 ml per hour", "250 ml per hour", "125 ml per hour", "50 ml per hour"]'::jsonb, 2, '✔ 125 ml per hour: 500 ÷ 4 = 125.

Why the other options are wrong:
✘ 50 ml per hour: Too slow.
✘ 250 ml per hour: Too fast.
✘ 2000 ml per hour: Far too fast.'),
('GNS 125–223 · Pharmacology', 'A paediatric microdrip set gives 60 drops/ml. A rate of 30 ml per hour equals', '["10 drops per minute", "30 drops per minute", "60 drops per minute", "1800 drops per minute"]'::jsonb, 1, '✔ 30 drops per minute: With a 60-drop set, drops per minute equal ml per hour.

Why the other options are wrong:
✘ 60 drops per minute: Double.
✘ 10 drops per minute: Too slow.
✘ 1800 drops per minute: Wrong calculation.'),
('GNS 125–223 · Pharmacology', 'Gentamicin 5 mg/kg once daily for a 60 kg adult is', '["3000 mg", "300 mg", "60 mg", "5 mg"]'::jsonb, 1, '✔ 300 mg: 5 × 60 = 300 mg; levels guide later doses.

Why the other options are wrong:
✘ 60 mg: Too little.
✘ 5 mg: Per-kg dose only.
✘ 3000 mg: Ten times too much.'),
('GNS 125–223 · Pharmacology', 'Pre-filled insulin pens should be primed before each injection by', '["Dialling 2 units and expelling them into the air with the needle pointing up", "Shaking vigorously", "Doing nothing", "Injecting air into the vial"]'::jsonb, 0, '✔ Dialling 2 units and expelling them into the air with the needle pointing up: This removes air and checks the flow.

Why the other options are wrong:
✘ Shaking vigorously: Not priming.
✘ Injecting air into the vial: That is for vial and syringe.
✘ Doing nothing: Priming ensures an accurate dose.'),
('GNS 125–223 · Pharmacology', 'Soluble (regular) insulin given subcutaneously starts acting in about', '["30 minutes", "1 second", "6 hours", "24 hours"]'::jsonb, 0, '✔ 30 minutes: It is given 15–30 minutes before meals.

Why the other options are wrong:
✘ 6 hours: That is long-acting onset range.
✘ 1 second: Too fast.
✘ 24 hours: Not correct.'),
('GNS 125–223 · Pharmacology', 'Long-acting insulins such as glargine provide', '["No effect on glucose", "A steady background (basal) level of insulin over about 24 hours", "A rapid peak after meals", "Treatment of DKA by IV bolus"]'::jsonb, 1, '✔ A steady background (basal) level of insulin over about 24 hours: They are combined with mealtime insulin in basal-bolus regimens.

Why the other options are wrong:
✘ A rapid peak after meals: That is rapid-acting insulin.
✘ No effect on glucose: They lower glucose.
✘ Treatment of DKA by IV bolus: IV soluble insulin is used for DKA.'),
('GNS 125–223 · Pharmacology', 'The class of drugs ending in "-pril" (e.g. enalapril) is', '["Statins", "ACE inhibitors", "Beta blockers", "Calcium channel blockers"]'::jsonb, 1, '✔ ACE inhibitors: Used for hypertension and heart failure; watch for cough and high potassium.

Why the other options are wrong:
✘ Beta blockers: These end in "-olol".
✘ Calcium channel blockers: Many end in "-dipine".
✘ Statins: These end in "-statin".'),
('GNS 125–223 · Pharmacology', 'Atenolol, propranolol and other drugs ending in "-olol" belong to which class?', '["Diuretics", "ACE inhibitors", "Antibiotics", "Beta blockers"]'::jsonb, 3, '✔ Beta blockers: They slow the heart and lower BP; caution in asthma.

Why the other options are wrong:
✘ Diuretics: Not the class.
✘ ACE inhibitors: Those end in "-pril".
✘ Antibiotics: Not the class.'),
('GNS 125–223 · Pharmacology', 'Amlodipine is a', '["Calcium channel blocker used for hypertension and angina", "Diuretic", "Antibiotic", "Beta blocker"]'::jsonb, 0, '✔ Calcium channel blocker used for hypertension and angina: Ankle swelling is a common side effect.

Why the other options are wrong:
✘ Diuretic: Not correct.
✘ Beta blocker: Not correct.
✘ Antibiotic: Not correct.'),
('GNS 125–223 · Pharmacology', 'Statins such as atorvastatin are used to', '["Treat infection", "Lower cholesterol and reduce cardiovascular risk", "Raise blood pressure", "Treat malaria"]'::jsonb, 1, '✔ Lower cholesterol and reduce cardiovascular risk: Report unexplained muscle pain.

Why the other options are wrong:
✘ Raise blood pressure: Not their effect.
✘ Treat infection: Not antibiotics.
✘ Treat malaria: Not antimalarials.'),
('GNS 125–223 · Pharmacology', 'Proton pump inhibitors such as omeprazole', '["Kill bacteria directly", "Neutralise acid already present", "Reduce stomach acid production", "Increase acid"]'::jsonb, 2, '✔ Reduce stomach acid production: Used for ulcers and reflux.

Why the other options are wrong:
✘ Neutralise acid already present: That is antacids.
✘ Kill bacteria directly: Not their action.
✘ Increase acid: Opposite.'),
('GNS 125–223 · Pharmacology', 'Antacids containing aluminium may cause', '["Hypertension", "Hair growth", "Diarrhoea always", "Constipation"]'::jsonb, 3, '✔ Constipation: Magnesium-containing antacids may cause diarrhoea.

Why the other options are wrong:
✘ Diarrhoea always: That is magnesium.
✘ Hypertension: Not typical.
✘ Hair growth: Unrelated.'),
('GNS 125–223 · Pharmacology', 'Loperamide is', '["A laxative", "An antimalarial", "An antibiotic", "An antidiarrhoeal that slows gut movement"]'::jsonb, 3, '✔ An antidiarrhoeal that slows gut movement: Not used in dysentery or in young children.

Why the other options are wrong:
✘ A laxative: Opposite.
✘ An antibiotic: Not antibiotic.
✘ An antimalarial: Not antimalarial.'),
('GNS 125–223 · Pharmacology', 'Lactulose is', '["An antiemetic", "An antibiotic", "An osmotic laxative", "An antidiarrhoeal"]'::jsonb, 2, '✔ An osmotic laxative: It draws water into the bowel; also used in hepatic encephalopathy.

Why the other options are wrong:
✘ An antidiarrhoeal: Opposite effect.
✘ An antiemetic: Not correct.
✘ An antibiotic: Not correct.'),
('GNS 125–223 · Pharmacology', 'Metoclopramide is used to', '["Lower blood pressure", "Treat infection", "Relieve nausea and vomiting and speed gastric emptying", "Treat diarrhoea"]'::jsonb, 2, '✔ Relieve nausea and vomiting and speed gastric emptying: It can cause dystonic reactions, especially in young women.

Why the other options are wrong:
✘ Treat diarrhoea: Not its main use.
✘ Lower blood pressure: Not its use.
✘ Treat infection: Not antibiotic.'),
('GNS 125–223 · Pharmacology', 'Ondansetron works as an antiemetic by', '["Blocking serotonin (5-HT3) receptors", "Killing bacteria", "Increasing acid", "Blocking dopamine only"]'::jsonb, 0, '✔ Blocking serotonin (5-HT3) receptors: Widely used for chemotherapy and post-operative nausea.

Why the other options are wrong:
✘ Blocking dopamine only: That is metoclopramide or domperidone.
✘ Increasing acid: Not its action.
✘ Killing bacteria: Not its action.'),
('GNS 125–223 · Pharmacology', 'Salbutamol may cause', '["Bradycardia", "Weight gain", "Tremor, palpitations and low potassium", "Constipation"]'::jsonb, 2, '✔ Tremor, palpitations and low potassium: It is a beta-2 agonist.

Why the other options are wrong:
✘ Bradycardia: It causes tachycardia.
✘ Constipation: Not typical.
✘ Weight gain: Not typical.'),
('GNS 125–223 · Pharmacology', 'Prednisolone side effects with long-term use include', '["Weight loss", "Low blood glucose", "Raised blood glucose, weight gain, osteoporosis, infection risk and peptic ulcer", "Improved bone strength"]'::jsonb, 2, '✔ Raised blood glucose, weight gain, osteoporosis, infection risk and peptic ulcer: Use the lowest effective dose.

Why the other options are wrong:
✘ Low blood glucose: It raises glucose.
✘ Weight loss: Usually weight gain.
✘ Improved bone strength: Causes bone loss.'),
('GNS 125–223 · Pharmacology', 'Ceftriaxone is a', '["Antimalarial", "Antiviral", "Third-generation cephalosporin antibiotic", "Antifungal"]'::jsonb, 2, '✔ Third-generation cephalosporin antibiotic: Used for meningitis, typhoid and serious infections.

Why the other options are wrong:
✘ Antifungal: Not correct.
✘ Antiviral: Not correct.
✘ Antimalarial: Not correct.'),
('GNS 125–223 · Pharmacology', 'Ciprofloxacin should be used with caution in children and pregnancy because', '["It causes deafness", "It has no antibacterial effect", "It causes tooth staining", "It may affect developing cartilage and tendons"]'::jsonb, 3, '✔ It may affect developing cartilage and tendons: It is still used when the benefit outweighs risk.

Why the other options are wrong:
✘ It causes tooth staining: That is tetracycline.
✘ It causes deafness: Aminoglycosides.
✘ It has no antibacterial effect: It is effective.'),
('GNS 125–223 · Pharmacology', 'Fluconazole is used to treat', '["Hypertension", "Fungal infections such as candidiasis and cryptococcal meningitis", "Bacterial pneumonia", "Malaria"]'::jsonb, 1, '✔ Fungal infections such as candidiasis and cryptococcal meningitis: It is an azole antifungal.

Why the other options are wrong:
✘ Bacterial pneumonia: Not antibacterial.
✘ Malaria: Not antimalarial.
✘ Hypertension: Not antihypertensive.'),
('GNS 125–223 · Pharmacology', 'Acyclovir is used to treat', '["Bacterial infections", "Fungal infections", "Herpes simplex and varicella-zoster infections", "Worms"]'::jsonb, 2, '✔ Herpes simplex and varicella-zoster infections: It is an antiviral.

Why the other options are wrong:
✘ Bacterial infections: Not antibacterial.
✘ Fungal infections: Not antifungal.
✘ Worms: Not anthelmintic.'),
('GNS 125–223 · Pharmacology', 'Albendazole is used to treat', '["Tuberculosis", "Intestinal worms such as roundworm and hookworm", "Malaria", "HIV"]'::jsonb, 1, '✔ Intestinal worms such as roundworm and hookworm: Deworming is often given to school children.

Why the other options are wrong:
✘ Malaria: Not antimalarial.
✘ Tuberculosis: Not anti-TB.
✘ HIV: Not antiretroviral.'),
('GNS 125–223 · Pharmacology', 'Ivermectin is used in community programmes against', '["Onchocerciasis and lymphatic filariasis", "Tuberculosis", "Diabetes", "Hypertension"]'::jsonb, 0, '✔ Onchocerciasis and lymphatic filariasis: It is distributed in mass drug administration.

Why the other options are wrong:
✘ Diabetes: Not used.
✘ Hypertension: Not used.
✘ Tuberculosis: Not used.'),
('GNS 125–223 · Pharmacology', 'Praziquantel treats', '["Scabies", "Schistosomiasis and tapeworms", "Typhoid", "Malaria"]'::jsonb, 1, '✔ Schistosomiasis and tapeworms: Given in mass treatment in endemic areas.

Why the other options are wrong:
✘ Malaria: Not used.
✘ Typhoid: Not used.
✘ Scabies: Not used.'),
('GNS 125–223 · Pharmacology', 'Antihistamines such as chlorpheniramine commonly cause', '["Insomnia always", "High blood pressure", "Diarrhoea", "Drowsiness"]'::jsonb, 3, '✔ Drowsiness: Patients should avoid driving and alcohol.

Why the other options are wrong:
✘ Insomnia always: Sedation is more common.
✘ High blood pressure: Not typical.
✘ Diarrhoea: Not typical.'),
('GNS 125–223 · Pharmacology', 'The Misuse of Drugs regulations require controlled drug registers to record', '["Nothing if the patient consents", "Each dose given, the balance remaining and two signatures", "Only the total ordered per year", "Only drugs that were wasted"]'::jsonb, 1, '✔ Each dose given, the balance remaining and two signatures: Discrepancies must be reported.

Why the other options are wrong:
✘ Only the total ordered per year: Each transaction is recorded.
✘ Nothing if the patient consents: Records are always required.
✘ Only drugs that were wasted: All movements are recorded.'),
('GNS 125–223 · Pharmacology', 'A drug interaction occurs when', '["One drug changes the effect of another", "A drug reacts with the bottle", "A patient forgets a dose", "A drug is taken with water"]'::jsonb, 0, '✔ One drug changes the effect of another: For example, rifampicin reduces the effect of the combined pill.

Why the other options are wrong:
✘ A drug reacts with the bottle: Not the meaning.
✘ A drug is taken with water: Not an interaction.
✘ A patient forgets a dose: Not an interaction.'),
('GNS 125–223 · Pharmacology', 'Drugs in pregnancy should be avoided if possible during', '["The first trimester, when organs are forming", "The third trimester only", "Before conception only", "After delivery"]'::jsonb, 0, '✔ The first trimester, when organs are forming: This is the period of greatest risk of birth defects.

Why the other options are wrong:
✘ The third trimester only: Organogenesis is earlier.
✘ After delivery: Breastfeeding has its own considerations.
✘ Before conception only: The first trimester is the main risk.'),
('GNS 125–223 · Pharmacology', 'Medicines should be stored', '["In unlabelled containers", "On open shelves within children''s reach", "As directed on the label, away from heat, light and children, in their original containers", "In the sun to keep them dry"]'::jsonb, 2, '✔ As directed on the label, away from heat, light and children, in their original containers: Expired drugs are returned to pharmacy.

Why the other options are wrong:
✘ In the sun to keep them dry: Heat damages many drugs.
✘ In unlabelled containers: Leads to errors.
✘ On open shelves within children''s reach: Dangerous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which patient should the nurse see first?', '["A patient with a new onset of noisy breathing and falling oxygen saturation", "A patient asking for a bedpan", "A patient due for routine oral medication", "A stable patient awaiting discharge papers"]'::jsonb, 0, '✔ A patient with a new onset of noisy breathing and falling oxygen saturation: Airway and breathing problems come first.

Why the other options are wrong:
✘ A patient asking for a bedpan: Important but less urgent.
✘ A patient due for routine oral medication: Can wait briefly.
✘ A stable patient awaiting discharge papers: Least urgent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a chest drain accidentally disconnects it from the bottle. The nurse should first', '["Wait for the doctor without acting", "Leave it open to air", "Place the end of the tube under sterile water or clamp briefly near the chest, then reconnect a new system", "Pull the drain out"]'::jsonb, 2, '✔ Place the end of the tube under sterile water or clamp briefly near the chest, then reconnect a new system: This prevents air entering the pleural space.

Why the other options are wrong:
✘ Leave it open to air: Allows pneumothorax.
✘ Pull the drain out: Not the first action.
✘ Wait for the doctor without acting: Act immediately.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a nasogastric tube for feeding starts coughing and becomes breathless during a feed. The nurse should', '["Increase the feed rate", "Lay the patient flat", "Stop the feed at once, sit the patient up and assess", "Ignore it as normal"]'::jsonb, 2, '✔ Stop the feed at once, sit the patient up and assess: The tube may be in the airway or the patient may have aspirated.

Why the other options are wrong:
✘ Increase the feed rate: Dangerous.
✘ Ignore it as normal: Not normal.
✘ Lay the patient flat: Increases aspiration.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A diabetic patient''s blood glucose is 2.8 mmol/L and he is conscious. The nurse gives', '["Nothing until breakfast", "15–20 g of quick-acting carbohydrate, then rechecks glucose after 15 minutes", "His usual insulin dose", "IV insulin"]'::jsonb, 1, '✔ 15–20 g of quick-acting carbohydrate, then rechecks glucose after 15 minutes: Follow with a longer-acting snack.

Why the other options are wrong:
✘ His usual insulin dose: Worsens hypoglycaemia.
✘ Nothing until breakfast: Dangerous.
✘ IV insulin: Wrong direction.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on IV potassium complains of burning at the cannula site. The nurse should', '["Apply a tight tourniquet", "Tell him it is normal and continue", "Increase the rate to finish quickly", "Slow or stop the infusion and check the site for phlebitis or infiltration"]'::jsonb, 3, '✔ Slow or stop the infusion and check the site for phlebitis or infiltration: Potassium irritates veins.

Why the other options are wrong:
✘ Increase the rate to finish quickly: Worsens damage.
✘ Tell him it is normal and continue: Must assess.
✘ Apply a tight tourniquet: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a lumbar spine surgery, the patient should be turned by', '["Asking him to twist himself", "Log-rolling with the spine kept straight", "Pulling him by the arms", "Lifting his head first"]'::jsonb, 1, '✔ Log-rolling with the spine kept straight: This prevents twisting.

Why the other options are wrong:
✘ Asking him to twist himself: Harmful.
✘ Pulling him by the arms: Unsafe.
✘ Lifting his head first: Twists the spine.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a fractured femur becomes confused, breathless and has petechiae over the chest. The nurse suspects', '["Hypoglycaemia only", "Normal pain reaction", "Fat embolism syndrome", "Urinary infection"]'::jsonb, 2, '✔ Fat embolism syndrome: Give oxygen and call for urgent help.

Why the other options are wrong:
✘ Normal pain reaction: Not consistent.
✘ Hypoglycaemia only: Must exclude, but signs suggest fat embolism.
✘ Urinary infection: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with heart failure is short of breath at night. The best position is', '["Sitting upright with legs dependent", "Trendelenburg", "Prone", "Flat with legs raised"]'::jsonb, 0, '✔ Sitting upright with legs dependent: This reduces venous return and lung congestion.

Why the other options are wrong:
✘ Flat with legs raised: Increases venous return.
✘ Prone: Not helpful.
✘ Trendelenburg: Worsens breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A care plan goal for a patient with impaired skin integrity is best written as', '["The pressure area on the sacrum will show signs of healing within 7 days", "Healing will happen eventually", "Skin will be better", "The nurse will turn the patient"]'::jsonb, 0, '✔ The pressure area on the sacrum will show signs of healing within 7 days: Specific, measurable and time-bound.

Why the other options are wrong:
✘ Skin will be better: Vague.
✘ The nurse will turn the patient: That is an intervention.
✘ Healing will happen eventually: Not measurable.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An appropriate nursing diagnosis for a patient who cannot clear thick secretions is', '["Pneumonia", "Doctor to review", "Needs antibiotics", "Ineffective airway clearance related to thick secretions"]'::jsonb, 3, '✔ Ineffective airway clearance related to thick secretions: It states a problem nurses can treat.

Why the other options are wrong:
✘ Pneumonia: That is a medical diagnosis.
✘ Needs antibiotics: That is an order, not a diagnosis.
✘ Doctor to review: Not a diagnosis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a colostomy asks what to eat. The nurse advises', '["A normal balanced diet, introducing foods gradually and noting any that cause wind or loose stools", "Liquids only for life", "No fibre ever", "Avoid all fruit"]'::jsonb, 0, '✔ A normal balanced diet, introducing foods gradually and noting any that cause wind or loose stools: Most foods are fine.

Why the other options are wrong:
✘ Liquids only for life: Not necessary.
✘ No fibre ever: Fibre helps formed stools.
✘ Avoid all fruit: Not necessary.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a cast on the arm complains of severe pain not relieved by analgesia and numb fingers. The nurse should', '["Apply heat", "Elevate the limb, check circulation and report urgently; the cast may need splitting", "Lower the arm below the heart", "Give more analgesia and wait"]'::jsonb, 1, '✔ Elevate the limb, check circulation and report urgently; the cast may need splitting: These suggest compartment syndrome or a tight cast.

Why the other options are wrong:
✘ Give more analgesia and wait: Delay causes permanent damage.
✘ Lower the arm below the heart: Increases swelling.
✘ Apply heat: Increases swelling.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after thyroidectomy reports tingling around the mouth and in the fingers. The nurse suspects', '["Allergy to dressing", "Hypocalcaemia from parathyroid injury", "Hyperglycaemia", "Normal recovery"]'::jsonb, 1, '✔ Hypocalcaemia from parathyroid injury: Check calcium and have calcium gluconate ready.

Why the other options are wrong:
✘ Hyperglycaemia: Not consistent.
✘ Normal recovery: These are warning signs.
✘ Allergy to dressing: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient receiving a blood transfusion develops itching and a few hives but stable observations. The nurse should', '["Stop or slow the transfusion, inform the doctor, and give antihistamine as prescribed", "Increase the rate", "Give a second unit quickly", "Ignore it"]'::jsonb, 0, '✔ Stop or slow the transfusion, inform the doctor, and give antihistamine as prescribed: Mild allergic reactions may allow restarting if they settle.

Why the other options are wrong:
✘ Increase the rate: Not appropriate.
✘ Ignore it: Must be assessed.
✘ Give a second unit quickly: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When caring for a patient with a urinary catheter, the drainage bag should be', '["Placed on the floor", "Hung above the bed", "Disconnected to empty", "Kept below bladder level and off the floor, emptied regularly using a clean container"]'::jsonb, 3, '✔ Kept below bladder level and off the floor, emptied regularly using a clean container: This prevents backflow and contamination.

Why the other options are wrong:
✘ Hung above the bed: Causes backflow.
✘ Placed on the floor: Contamination.
✘ Disconnected to empty: Breaks the closed system.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a head injury has clear fluid leaking from the ear. The nurse should', '["Allow it to drain onto a loose sterile pad and not plug the ear, and report it", "Ignore it", "Pack the ear firmly", "Irrigate the ear"]'::jsonb, 0, '✔ Allow it to drain onto a loose sterile pad and not plug the ear, and report it: It may be CSF.

Why the other options are wrong:
✘ Pack the ear firmly: Traps infection.
✘ Irrigate the ear: Introduces infection.
✘ Ignore it: Must be reported.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An elderly patient becomes suddenly confused on the second postoperative day. The nurse should first', '["Restrain the patient", "Sedate immediately without assessment", "Assume dementia", "Check vital signs, oxygen saturation, blood glucose and look for causes such as infection or urinary retention"]'::jsonb, 3, '✔ Check vital signs, oxygen saturation, blood glucose and look for causes such as infection or urinary retention: Delirium has a treatable cause.

Why the other options are wrong:
✘ Assume dementia: Sudden change suggests delirium.
✘ Sedate immediately without assessment: Hides the cause.
✘ Restrain the patient: Last resort.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Health teaching for a patient going home on warfarin includes', '["Taking it at the same time daily, keeping INR appointments, and reporting bleeding", "Doubling the dose if a dose is missed", "Drinking a lot of alcohol", "Stopping it when bruised without telling anyone"]'::jsonb, 0, '✔ Taking it at the same time daily, keeping INR appointments, and reporting bleeding: Avoid aspirin and NSAIDs unless prescribed.

Why the other options are wrong:
✘ Doubling the dose if a dose is missed: Not advised.
✘ Drinking a lot of alcohol: Affects INR.
✘ Stopping it when bruised without telling anyone: Report instead.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient refusing a blood transfusion for religious reasons who has capacity should', '["Be transfused anyway while sedated", "Be discharged immediately", "Be threatened with legal action", "Have the refusal respected and alternatives discussed and documented"]'::jsonb, 3, '✔ Have the refusal respected and alternatives discussed and documented: Competent adults can refuse treatment.

Why the other options are wrong:
✘ Be transfused anyway while sedated: Unlawful and unethical.
✘ Be discharged immediately: Care continues with alternatives.
✘ Be threatened with legal action: Coercion is unethical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with suspected pulmonary TB on an open ward should first be', '["Given antibiotics for 2 days then mixed with others", "Left on the open ward with a surgical mask for staff only", "Discharged without treatment", "Moved to a single room with the door closed, with staff using N95 respirators, and taught cough hygiene"]'::jsonb, 3, '✔ Moved to a single room with the door closed, with staff using N95 respirators, and taught cough hygiene: Isolation continues until no longer infectious.

Why the other options are wrong:
✘ Left on the open ward with a surgical mask for staff only: Insufficient.
✘ Discharged without treatment: Unsafe.
✘ Given antibiotics for 2 days then mixed with others: TB needs specific management.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before discharge after myocardial infarction, the patient should be taught', '["That chest pain will not recur", "To stop aspirin after a week", "To take medicines as prescribed, stop smoking, follow a heart-healthy diet, attend cardiac rehabilitation and know when to call for help", "To avoid all activity forever"]'::jsonb, 2, '✔ To take medicines as prescribed, stop smoking, follow a heart-healthy diet, attend cardiac rehabilitation and know when to call for help: These reduce recurrence.

Why the other options are wrong:
✘ To avoid all activity forever: Graduated activity is encouraged.
✘ That chest pain will not recur: It may recur.
✘ To stop aspirin after a week: Usually continued long term.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Signs of hypovolaemic shock in early stages include', '["Warm flushed skin", "Slow pulse", "Low BP as the first sign always", "Rising pulse, cool peripheries, delayed capillary refill and reduced urine output, with blood pressure maintained at first"]'::jsonb, 3, '✔ Rising pulse, cool peripheries, delayed capillary refill and reduced urine output, with blood pressure maintained at first: Low BP is a late sign.

Why the other options are wrong:
✘ Low BP as the first sign always: It is often late.
✘ Slow pulse: Usually fast.
✘ Warm flushed skin: Typical of early septic shock, not hypovolaemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Septic shock differs from hypovolaemic shock in that early septic shock may show', '["Warm, flushed skin with bounding pulses and fever", "No infection", "High blood pressure always", "Bradycardia always"]'::jsonb, 0, '✔ Warm, flushed skin with bounding pulses and fever: Vasodilation causes this; later the skin becomes cold.

Why the other options are wrong:
✘ Bradycardia always: Not typical.
✘ High blood pressure always: Not typical.
✘ No infection: Infection is the cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cardiogenic shock is caused by', '["Failure of the heart to pump effectively, e.g. after a large MI", "Loss of blood", "Spinal cord injury", "Allergic reaction"]'::jsonb, 0, '✔ Failure of the heart to pump effectively, e.g. after a large MI: Fluids may worsen it; inotropes are used.

Why the other options are wrong:
✘ Loss of blood: That is hypovolaemic.
✘ Allergic reaction: That is anaphylactic.
✘ Spinal cord injury: That is neurogenic.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Neurogenic shock after a spinal cord injury causes', '["Cold clammy skin with tachycardia", "No changes", "High BP with fast pulse", "Low blood pressure with a slow pulse and warm skin"]'::jsonb, 3, '✔ Low blood pressure with a slow pulse and warm skin: Loss of sympathetic tone causes vasodilation and bradycardia.

Why the other options are wrong:
✘ High BP with fast pulse: Not typical.
✘ Cold clammy skin with tachycardia: Typical of hypovolaemic shock.
✘ No changes: Changes occur.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In Nigeria''s health system, primary health care is mainly the responsibility of', '["Federal teaching hospitals only", "International agencies only", "Private hospitals only", "Local government areas, supported by state PHC boards (PHC under one roof)"]'::jsonb, 3, '✔ Local government areas, supported by state PHC boards (PHC under one roof): Secondary care is state-run and tertiary care mainly federal.

Why the other options are wrong:
✘ Federal teaching hospitals only: They provide tertiary care.
✘ Private hospitals only: PHC is a public responsibility.
✘ International agencies only: They support but do not run PHC.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The agency that coordinates PHC development nationally in Nigeria is the', '["NCDC only", "NAFDAC", "NMCN", "National Primary Health Care Development Agency (NPHCDA)"]'::jsonb, 3, '✔ National Primary Health Care Development Agency (NPHCDA): It oversees PHC policy and immunisation.

Why the other options are wrong:
✘ NAFDAC: Regulates food and drugs.
✘ NMCN: Regulates nurses and midwives.
✘ NCDC only: NCDC handles disease control and outbreaks.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Nigeria Centre for Disease Control and Prevention (NCDC) is responsible for', '["Approving drugs", "Disease surveillance, outbreak preparedness and response", "Running all PHC centres", "Registering nurses"]'::jsonb, 1, '✔ Disease surveillance, outbreak preparedness and response: For example, Lassa fever and cholera outbreaks.

Why the other options are wrong:
✘ Registering nurses: That is NMCN.
✘ Approving drugs: That is NAFDAC.
✘ Running all PHC centres: That is local government with NPHCDA.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The levels of health care in Nigeria are', '["Primary, secondary and tertiary", "Private and public only", "Only primary", "Urban and rural only"]'::jsonb, 0, '✔ Primary, secondary and tertiary: Patients should enter through primary care and be referred upwards.

Why the other options are wrong:
✘ Only primary: Three levels exist.
✘ Private and public only: These are ownership types.
✘ Urban and rural only: These are locations.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Epidemiology is the study of', '["Skin diseases only", "The distribution and determinants of health and disease in populations, and its application to control", "Individual patient treatment only", "Drugs"]'::jsonb, 1, '✔ The distribution and determinants of health and disease in populations, and its application to control: It underpins public health decisions.

Why the other options are wrong:
✘ Skin diseases only: That is dermatology.
✘ Individual patient treatment only: That is clinical medicine.
✘ Drugs: That is pharmacology.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The epidemiological triad consists of', '["Virus, bacteria and fungi", "Doctor, nurse and patient", "Food, water and shelter", "Agent, host and environment"]'::jsonb, 3, '✔ Agent, host and environment: Disease results from interaction of the three.

Why the other options are wrong:
✘ Doctor, nurse and patient: Not the triad.
✘ Food, water and shelter: Not the triad.
✘ Virus, bacteria and fungi: These are agents only.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Prevalence is calculated as', '["New cases over a period divided by population at risk", "Deaths divided by cases", "Number of existing cases at a time divided by the population at that time", "Births divided by deaths"]'::jsonb, 2, '✔ Number of existing cases at a time divided by the population at that time: It reflects disease burden.

Why the other options are wrong:
✘ New cases over a period divided by population at risk: That is incidence.
✘ Deaths divided by cases: That is case fatality.
✘ Births divided by deaths: Not meaningful.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A disease with high incidence but short duration, such as the common cold, will have', '["Very high prevalence always", "Zero incidence", "Prevalence equal to mortality", "Relatively low prevalence at any one time"]'::jsonb, 3, '✔ Relatively low prevalence at any one time: Prevalence ≈ incidence × duration.

Why the other options are wrong:
✘ Very high prevalence always: Short duration keeps prevalence lower.
✘ Zero incidence: Incidence is high.
✘ Prevalence equal to mortality: Unrelated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Case fatality rate is', '["The proportion of people with a disease who die from it", "The number of deaths in a whole population", "Hospital admissions", "New cases per 1000"]'::jsonb, 0, '✔ The proportion of people with a disease who die from it: It measures severity.

Why the other options are wrong:
✘ The number of deaths in a whole population: That is crude death rate.
✘ New cases per 1000: That is incidence.
✘ Hospital admissions: Not the definition.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An outbreak investigation usually begins by', '["Publishing the results", "Ignoring early cases", "Confirming the diagnosis and that an outbreak exists", "Closing all schools immediately"]'::jsonb, 2, '✔ Confirming the diagnosis and that an outbreak exists: Then define cases, count them and describe by time, place and person.

Why the other options are wrong:
✘ Publishing the results: Comes last.
✘ Closing all schools immediately: Not the first step.
✘ Ignoring early cases: Delays control.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A line list in an outbreak is', '["A graph of rainfall", "A list of drugs", "A queue of patients", "A table with one row per case showing key details such as onset, age, place and outcome"]'::jsonb, 3, '✔ A table with one row per case showing key details such as onset, age, place and outcome: It helps describe and track the outbreak.

Why the other options are wrong:
✘ A queue of patients: Not the meaning.
✘ A list of drugs: Not the meaning.
✘ A graph of rainfall: Not the meaning.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An epidemic curve plots', '["Drug doses over time", "Cases by blood group", "Age against height", "The number of cases by date of onset"]'::jsonb, 3, '✔ The number of cases by date of onset: Its shape suggests a point-source or person-to-person spread.

Why the other options are wrong:
✘ Cases by blood group: Not the curve.
✘ Age against height: Not the curve.
✘ Drug doses over time: Not the curve.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Contact tracing aims to', '["Punish contacts", "Identify and follow up people exposed to an infected person", "Find the patient''s employer", "Count hospital beds"]'::jsonb, 1, '✔ Identify and follow up people exposed to an infected person: This enables early detection and isolation.

Why the other options are wrong:
✘ Find the patient''s employer: Not the aim.
✘ Punish contacts: Not the aim.
✘ Count hospital beds: Not the aim.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Health Belief Model suggests people act on health advice when they believe', '["Health is unimportant", "They are susceptible, the problem is serious, the benefits outweigh barriers, and they receive a cue to action", "Doctors will force them", "Disease cannot be prevented"]'::jsonb, 1, '✔ They are susceptible, the problem is serious, the benefits outweigh barriers, and they receive a cue to action: Self-efficacy was added later.

Why the other options are wrong:
✘ Health is unimportant: Not the model.
✘ Doctors will force them: Not the model.
✘ Disease cannot be prevented: Not the model.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The stages of change model includes', '["Assessment, diagnosis, planning, implementation, evaluation", "Infancy, childhood, adolescence", "Precontemplation, contemplation, preparation, action and maintenance", "Denial, anger, bargaining, depression, acceptance"]'::jsonb, 2, '✔ Precontemplation, contemplation, preparation, action and maintenance: Health education is matched to the person''s stage.

Why the other options are wrong:
✘ Assessment, diagnosis, planning, implementation, evaluation: That is the nursing process.
✘ Denial, anger, bargaining, depression, acceptance: Those are stages of grief.
✘ Infancy, childhood, adolescence: Developmental stages.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Behaviour change communication is most effective when it', '["Uses clear, culturally appropriate messages through trusted channels, with community involvement", "Uses frightening messages only", "Is in a foreign language", "Is delivered once only"]'::jsonb, 0, '✔ Uses clear, culturally appropriate messages through trusted channels, with community involvement: Messages should be tested first.

Why the other options are wrong:
✘ Uses frightening messages only: Fear alone often fails.
✘ Is in a foreign language: Must be understood.
✘ Is delivered once only: Repetition is needed.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A health talk to mothers at an antenatal clinic should', '["Use technical jargon", "Last three hours without breaks", "Be short, simple, practical and allow questions and demonstrations", "Avoid questions"]'::jsonb, 2, '✔ Be short, simple, practical and allow questions and demonstrations: Adults learn best when content is relevant.

Why the other options are wrong:
✘ Use technical jargon: Confuses.
✘ Last three hours without breaks: Too long.
✘ Avoid questions: Questions aid learning.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Visual aids for health education should be', '["Unrelated to the topic", "Simple, large enough to see, culturally appropriate and pretested", "Full of small text", "Offensive to the audience"]'::jsonb, 1, '✔ Simple, large enough to see, culturally appropriate and pretested: Pictures help low-literacy audiences.

Why the other options are wrong:
✘ Full of small text: Hard to read.
✘ Offensive to the audience: Reduces acceptance.
✘ Unrelated to the topic: Not useful.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Water-borne diseases include', '["Diabetes and hypertension", "Tuberculosis and measles", "Malaria and yellow fever", "Cholera, typhoid and hepatitis A"]'::jsonb, 3, '✔ Cholera, typhoid and hepatitis A: They spread when faeces contaminate water.

Why the other options are wrong:
✘ Malaria and yellow fever: Vector-borne.
✘ Tuberculosis and measles: Airborne.
✘ Diabetes and hypertension: Not infections.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Water-washed diseases are caused by', '["Drinking contaminated water", "Too little water for personal hygiene, e.g. scabies and trachoma", "Mosquitoes breeding in water", "Contact with infected snails in water"]'::jsonb, 1, '✔ Too little water for personal hygiene, e.g. scabies and trachoma: More water access reduces them.

Why the other options are wrong:
✘ Drinking contaminated water: Water-borne.
✘ Mosquitoes breeding in water: Water-related vector diseases.
✘ Contact with infected snails in water: Water-based (schistosomiasis).'),
('GNS 123–313 · Primary Health Care & Community Health', 'Schistosomiasis is described as a water-based disease because', '["It is carried by mosquitoes", "It is caused by lack of washing", "Part of the parasite''s life cycle occurs in freshwater snails", "It is spread by drinking water only"]'::jsonb, 2, '✔ Part of the parasite''s life cycle occurs in freshwater snails: People are infected by skin contact with water.

Why the other options are wrong:
✘ It is spread by drinking water only: Not the main route.
✘ It is carried by mosquitoes: Not correct.
✘ It is caused by lack of washing: That is water-washed.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Housing standards that promote health include', '["Adequate ventilation, light, safe water, sanitation and avoidance of overcrowding", "Many people in one small unventilated room", "No windows", "Shared open drains near the kitchen"]'::jsonb, 0, '✔ Adequate ventilation, light, safe water, sanitation and avoidance of overcrowding: Overcrowding spreads TB and meningitis.

Why the other options are wrong:
✘ Many people in one small unventilated room: Spreads infection.
✘ No windows: Poor ventilation.
✘ Shared open drains near the kitchen: Spreads disease.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Food hygiene to prevent food poisoning includes', '["Using the same board for raw meat and salad unwashed", "Washing hands, cooking food thoroughly, keeping hot food hot and cold food cold, and covering food", "Leaving cooked rice at room temperature overnight", "Eating undercooked chicken"]'::jsonb, 1, '✔ Washing hands, cooking food thoroughly, keeping hot food hot and cold food cold, and covering food: Flies and poor storage contaminate food.

Why the other options are wrong:
✘ Leaving cooked rice at room temperature overnight: Allows bacterial growth.
✘ Using the same board for raw meat and salad unwashed: Cross-contamination.
✘ Eating undercooked chicken: Salmonella risk.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Food handlers in restaurants should be screened periodically for', '["Height", "Eye colour", "Blood group", "Infections that spread through food, such as typhoid carriage and parasites"]'::jsonb, 3, '✔ Infections that spread through food, such as typhoid carriage and parasites: This prevents outbreaks.

Why the other options are wrong:
✘ Eye colour: Irrelevant.
✘ Blood group: Irrelevant.
✘ Height: Irrelevant.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Vector control for Lassa fever focuses on', '["Killing dogs", "Spraying for flies only", "Rodent control, storing food in rodent-proof containers and not drying food on the roadside", "Mosquito nets only"]'::jsonb, 2, '✔ Rodent control, storing food in rodent-proof containers and not drying food on the roadside: Mastomys rats are the reservoir.

Why the other options are wrong:
✘ Mosquito nets only: Lassa is not mosquito-borne.
✘ Killing dogs: Dogs are not the reservoir.
✘ Spraying for flies only: Not the reservoir.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Rabies prevention in the community includes', '["Vaccinating dogs and giving post-exposure prophylaxis promptly after bites", "Giving BCG", "Treating with antibiotics only", "Ignoring dog bites"]'::jsonb, 0, '✔ Vaccinating dogs and giving post-exposure prophylaxis promptly after bites: Rabies is almost always fatal once symptoms start.

Why the other options are wrong:
✘ Ignoring dog bites: Dangerous.
✘ Treating with antibiotics only: Antibiotics do not stop rabies.
✘ Giving BCG: Unrelated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The mainstay of onchocerciasis control in Nigeria is', '["Bed nets", "Surgery for all cases", "Community-directed treatment with ivermectin (CDTI)", "Chlorinating rivers"]'::jsonb, 2, '✔ Community-directed treatment with ivermectin (CDTI): Communities distribute the drug yearly.

Why the other options are wrong:
✘ Surgery for all cases: Not the mainstay.
✘ Bed nets: Blackflies bite in the day near rivers.
✘ Chlorinating rivers: Not practical.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The demographic transition describes', '["Migration abroad", "A shift from high birth and death rates to low birth and death rates as a country develops", "Change in disease patterns only", "Movement from rural to urban areas"]'::jsonb, 1, '✔ A shift from high birth and death rates to low birth and death rates as a country develops: Population grows rapidly in the middle stage.

Why the other options are wrong:
✘ Movement from rural to urban areas: That is urbanisation.
✘ Change in disease patterns only: That is the epidemiological transition.
✘ Migration abroad: Not the definition.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The epidemiological transition refers to', '["A shift from infectious diseases to non-communicable diseases as the main causes of death", "Changes in birth rates", "Population ageing only", "The spread of epidemics"]'::jsonb, 0, '✔ A shift from infectious diseases to non-communicable diseases as the main causes of death: Nigeria faces a double burden of both.

Why the other options are wrong:
✘ The spread of epidemics: Not the definition.
✘ Population ageing only: Related but not the definition.
✘ Changes in birth rates: That is demographic transition.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A population pyramid with a broad base indicates', '["Zero population growth", "An ageing population", "Equal numbers at all ages", "A young population with high birth rates"]'::jsonb, 3, '✔ A young population with high birth rates: This is typical of Nigeria.

Why the other options are wrong:
✘ An ageing population: That has a narrow base.
✘ Zero population growth: Not typical shape.
✘ Equal numbers at all ages: Not a broad base.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The dependency ratio compares', '["Men to women", "Patients to nurses", "Births to deaths", "People of non-working age (under 15 and over 64) with those of working age"]'::jsonb, 3, '✔ People of non-working age (under 15 and over 64) with those of working age: A high ratio means more dependants per worker.

Why the other options are wrong:
✘ Patients to nurses: Not the ratio.
✘ Men to women: That is the sex ratio.
✘ Births to deaths: Not the ratio.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A census is', '["An official count of the whole population at a given time, with demographic details", "A vaccination campaign", "A hospital admission record", "A sample survey of 100 people"]'::jsonb, 0, '✔ An official count of the whole population at a given time, with demographic details: It informs planning.

Why the other options are wrong:
✘ A sample survey of 100 people: Not a census.
✘ A hospital admission record: Not a census.
✘ A vaccination campaign: Not a census.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Vital registration records', '["Only vaccines given", "Only hospital admissions", "Only school enrolment", "Births, deaths, marriages and divorces"]'::jsonb, 3, '✔ Births, deaths, marriages and divorces: It provides data for health statistics.

Why the other options are wrong:
✘ Only hospital admissions: Not vital registration.
✘ Only vaccines given: That is immunisation records.
✘ Only school enrolment: Not vital registration.'),
('GNS 111–221 · Foundation of Nursing', 'Florence Nightingale''s book "Notes on Nursing" was published in', '["1959", "1914", "1800", "1859"]'::jsonb, 3, '✔ 1859: It set out principles of environment, observation and hygiene.

Why the other options are wrong:
✘ 1959: A century too late.
✘ 1800: Too early.
✘ 1914: Too late.'),
('GNS 111–221 · Foundation of Nursing', 'Florence Nightingale became known as "the lady with the lamp" because', '["She worked only in daylight", "She sold lamps", "She made night rounds with a lamp to check on wounded soldiers in Scutari", "She invented the electric lamp"]'::jsonb, 2, '✔ She made night rounds with a lamp to check on wounded soldiers in Scutari: This symbolises nursing care.

Why the other options are wrong:
✘ She invented the electric lamp: Not true.
✘ She sold lamps: Not true.
✘ She worked only in daylight: Opposite.'),
('GNS 111–221 · Foundation of Nursing', 'Hildegard Peplau''s theory focuses on', '["Adaptation modes", "The interpersonal relationship between nurse and patient", "Self-care deficits", "Environmental factors"]'::jsonb, 1, '✔ The interpersonal relationship between nurse and patient: Phases are orientation, identification, exploitation and resolution.

Why the other options are wrong:
✘ Self-care deficits: Orem.
✘ Adaptation modes: Roy.
✘ Environmental factors: Nightingale.'),
('GNS 111–221 · Foundation of Nursing', 'Callista Roy''s model views the person as', '["A self-care agent only", "A cultural being only", "An adaptive system responding to stimuli in four modes", "A set of 14 needs"]'::jsonb, 2, '✔ An adaptive system responding to stimuli in four modes: Physiological, self-concept, role function and interdependence.

Why the other options are wrong:
✘ A self-care agent only: Orem.
✘ A set of 14 needs: Henderson.
✘ A cultural being only: Leininger.'),
('GNS 111–221 · Foundation of Nursing', 'Madeleine Leininger developed the theory of', '["Human becoming", "Self-care", "Transcultural nursing (culture care)", "Adaptation"]'::jsonb, 2, '✔ Transcultural nursing (culture care): Care should be culturally congruent.

Why the other options are wrong:
✘ Self-care: Orem.
✘ Adaptation: Roy.
✘ Human becoming: Parse.'),
('GNS 111–221 · Foundation of Nursing', 'Jean Watson''s theory emphasises', '["Adaptation modes", "Human caring as the core of nursing", "Environment only", "Tasks and procedures only"]'::jsonb, 1, '✔ Human caring as the core of nursing: Carative factors guide practice.

Why the other options are wrong:
✘ Environment only: Nightingale.
✘ Tasks and procedures only: Not Watson.
✘ Adaptation modes: Roy.'),
('GNS 111–221 · Foundation of Nursing', 'The phases of the nurse–patient relationship (Peplau) begin with', '["Orientation", "Termination", "Evaluation", "Exploitation"]'::jsonb, 0, '✔ Orientation: The nurse and patient get to know each other and clarify the problem.

Why the other options are wrong:
✘ Termination: Ends the relationship.
✘ Evaluation: Not Peplau''s first phase.
✘ Exploitation: A middle phase.'),
('GNS 111–221 · Foundation of Nursing', 'Empathy differs from sympathy in that empathy is', '["Ignoring feelings", "Taking on the patient''s emotions as your own", "Understanding the patient''s feelings from their point of view while staying objective", "Feeling sorry for the patient"]'::jsonb, 2, '✔ Understanding the patient''s feelings from their point of view while staying objective: Sympathy is sharing or feeling sorry, which can cloud judgement.

Why the other options are wrong:
✘ Feeling sorry for the patient: That is sympathy.
✘ Ignoring feelings: Not empathy.
✘ Taking on the patient''s emotions as your own: Over-involvement.'),
('GNS 111–221 · Foundation of Nursing', 'Professional boundaries require the nurse to', '["Keep the relationship focused on the patient''s needs, avoiding personal or financial relationships", "Share personal problems at length", "Start a romantic relationship with a patient", "Borrow money from patients"]'::jsonb, 0, '✔ Keep the relationship focused on the patient''s needs, avoiding personal or financial relationships: Boundary violations harm trust.

Why the other options are wrong:
✘ Borrow money from patients: Violation.
✘ Start a romantic relationship with a patient: Violation.
✘ Share personal problems at length: Shifts focus from patient.'),
('GNS 111–221 · Foundation of Nursing', 'Holistic nursing care means caring for', '["The whole person, including physical, psychological, social, cultural and spiritual needs", "Only the diseased organ", "Only the family", "Only spiritual needs"]'::jsonb, 0, '✔ The whole person, including physical, psychological, social, cultural and spiritual needs: Not only the disease.

Why the other options are wrong:
✘ Only the diseased organ: Not holistic.
✘ Only the family: The patient is central.
✘ Only spiritual needs: Too narrow.'),
('GNS 111–221 · Foundation of Nursing', 'Spiritual care for a dying patient may include', '["Respecting beliefs, arranging a chaplain or religious leader if wanted, and listening", "Refusing visits from religious leaders", "Ignoring the topic", "Imposing the nurse''s religion"]'::jsonb, 0, '✔ Respecting beliefs, arranging a chaplain or religious leader if wanted, and listening: Spiritual needs are part of holistic care.

Why the other options are wrong:
✘ Imposing the nurse''s religion: Unethical.
✘ Refusing visits from religious leaders: Not respectful.
✘ Ignoring the topic: May leave needs unmet.'),
('GNS 111–221 · Foundation of Nursing', 'Kübler-Ross''s stages of grief are', '["Denial, anger, bargaining, depression and acceptance", "Assessment, planning, implementation and evaluation", "Birth, growth, maturity and death", "Shock, sleep, eating and work"]'::jsonb, 0, '✔ Denial, anger, bargaining, depression and acceptance: People may move between stages in any order.

Why the other options are wrong:
✘ Shock, sleep, eating and work: Not the stages.
✘ Birth, growth, maturity and death: Life stages.
✘ Assessment, planning, implementation and evaluation: Nursing process.'),
('GNS 111–221 · Foundation of Nursing', 'Signs that death is near include', '["Increased activity", "Increased appetite", "Changes in breathing pattern, cool mottled skin, reduced urine output and decreased consciousness", "Warm pink limbs and strong pulse"]'::jsonb, 2, '✔ Changes in breathing pattern, cool mottled skin, reduced urine output and decreased consciousness: Comfort and family support are priorities.

Why the other options are wrong:
✘ Increased appetite: Not typical.
✘ Warm pink limbs and strong pulse: Not typical.
✘ Increased activity: Not typical.'),
('GNS 111–221 · Foundation of Nursing', 'Respecting patient dignity during intimate care includes', '["Explaining, gaining consent, ensuring privacy and exposing only what is necessary", "Discussing the patient loudly", "Rushing without explanation", "Leaving curtains open"]'::jsonb, 0, '✔ Explaining, gaining consent, ensuring privacy and exposing only what is necessary: A chaperone may be offered.

Why the other options are wrong:
✘ Leaving curtains open: Breaches privacy.
✘ Discussing the patient loudly: Breaches dignity.
✘ Rushing without explanation: Disrespectful.'),
('GNS 111–221 · Foundation of Nursing', 'A chaperone during an intimate examination', '["Protects both patient and practitioner and should be offered", "Should perform the examination", "Must be a family member always", "Is never needed"]'::jsonb, 0, '✔ Protects both patient and practitioner and should be offered: The patient may decline.

Why the other options are wrong:
✘ Is never needed: Should be offered.
✘ Must be a family member always: Can be a staff member.
✘ Should perform the examination: They observe and support.'),
('GNS 111–221 · Foundation of Nursing', 'The nurse''s role as patient advocate includes', '["Hiding errors", "Making all decisions for the patient", "Speaking up for the patient''s rights and wishes, especially when they cannot", "Supporting staff over patients always"]'::jsonb, 2, '✔ Speaking up for the patient''s rights and wishes, especially when they cannot: For example, ensuring consent is truly informed.

Why the other options are wrong:
✘ Making all decisions for the patient: Undermines autonomy.
✘ Supporting staff over patients always: Not advocacy.
✘ Hiding errors: Not advocacy.'),
('GNS 111–221 · Foundation of Nursing', 'Care of the elderly (gerontological nursing) should promote', '["Total dependence on staff", "Independence, dignity, safety and function", "Restraint as routine", "Isolation"]'::jsonb, 1, '✔ Independence, dignity, safety and function: Avoid unnecessary dependence.

Why the other options are wrong:
✘ Total dependence on staff: Leads to decline.
✘ Isolation: Harmful.
✘ Restraint as routine: Harmful.'),
('GNS 111–221 · Foundation of Nursing', 'Common age-related changes include', '["Reduced kidney function, thinner skin, decreased muscle mass and slower reaction times", "Increased bone density", "Better thirst sensation", "Faster drug clearance"]'::jsonb, 0, '✔ Reduced kidney function, thinner skin, decreased muscle mass and slower reaction times: These raise risk of drug toxicity, pressure ulcers and falls.

Why the other options are wrong:
✘ Increased bone density: Bone density falls.
✘ Faster drug clearance: Slower.
✘ Better thirst sensation: Thirst declines, raising dehydration risk.'),
('GNS 111–221 · Foundation of Nursing', 'Elder abuse may present as', '["Unexplained injuries, poor hygiene, malnutrition, fearfulness or financial exploitation", "Increased weight always", "Improved mood", "Normal ageing only"]'::jsonb, 0, '✔ Unexplained injuries, poor hygiene, malnutrition, fearfulness or financial exploitation: Nurses must report concerns.

Why the other options are wrong:
✘ Normal ageing only: Abuse must be considered.
✘ Increased weight always: Not typical.
✘ Improved mood: Not typical.'),
('GNS 111–221 · Foundation of Nursing', 'Patients with visual impairment are helped by', '["Leaving without saying so", "Introducing yourself, describing the surroundings, keeping items in the same places and guiding by offering your arm", "Speaking loudly as if deaf", "Moving furniture often"]'::jsonb, 1, '✔ Introducing yourself, describing the surroundings, keeping items in the same places and guiding by offering your arm: This promotes safety and independence.

Why the other options are wrong:
✘ Moving furniture often: Causes falls.
✘ Speaking loudly as if deaf: Not needed.
✘ Leaving without saying so: Confusing.'),
('GNS 111–221 · Foundation of Nursing', 'Communicating with a patient who is hard of hearing includes', '["Shouting from behind", "Speaking very fast", "Covering your mouth", "Facing the patient, speaking clearly without shouting, reducing background noise and checking understanding"]'::jsonb, 3, '✔ Facing the patient, speaking clearly without shouting, reducing background noise and checking understanding: Writing can help.

Why the other options are wrong:
✘ Shouting from behind: Ineffective.
✘ Covering your mouth: Prevents lip reading.
✘ Speaking very fast: Hard to follow.'),
('GNS 111–221 · Foundation of Nursing', 'An interpreter for a patient who speaks a different language should ideally be', '["A trained professional interpreter rather than a child or relative", "No one; use gestures only", "Any passer-by", "The patient''s young child"]'::jsonb, 0, '✔ A trained professional interpreter rather than a child or relative: This ensures accuracy and confidentiality.

Why the other options are wrong:
✘ The patient''s young child: Inappropriate and may distort messages.
✘ No one; use gestures only: Risk of misunderstanding.
✘ Any passer-by: Breaches confidentiality.'),
('GNS 111–221 · Foundation of Nursing', 'The concept of health defined by WHO (1948) is', '["Having money for drugs", "Absence of disease only", "Physical fitness only", "A state of complete physical, mental and social well-being, not merely the absence of disease or infirmity"]'::jsonb, 3, '✔ A state of complete physical, mental and social well-being, not merely the absence of disease or infirmity: It is a holistic definition.

Why the other options are wrong:
✘ Absence of disease only: Too narrow.
✘ Physical fitness only: Too narrow.
✘ Having money for drugs: Not a definition.'),
('GNS 111–221 · Foundation of Nursing', 'The health–illness continuum describes health as', '["Either healthy or dead", "Only related to wealth", "A dynamic state ranging from high-level wellness to severe illness and death", "A fixed state"]'::jsonb, 2, '✔ A dynamic state ranging from high-level wellness to severe illness and death: People move along it over time.

Why the other options are wrong:
✘ A fixed state: It is dynamic.
✘ Either healthy or dead: Too simplistic.
✘ Only related to wealth: Not the concept.'),
('GNS 111–221 · Foundation of Nursing', 'A nursing care plan should be', '["Identical for all patients", "Individualised, written, based on assessment, and regularly reviewed", "Never changed", "Kept secret from other nurses"]'::jsonb, 1, '✔ Individualised, written, based on assessment, and regularly reviewed: It guides consistent care.

Why the other options are wrong:
✘ Identical for all patients: Not individualised.
✘ Never changed: Must be updated.
✘ Kept secret from other nurses: It is shared for continuity.'),
('GNS 111–221 · Foundation of Nursing', 'Critical thinking in nursing involves', '["Criticising colleagues", "Guessing", "Questioning, analysing evidence and making reasoned clinical judgements", "Following routines without thought"]'::jsonb, 2, '✔ Questioning, analysing evidence and making reasoned clinical judgements: It improves safety.

Why the other options are wrong:
✘ Following routines without thought: Not critical thinking.
✘ Criticising colleagues: Not the meaning.
✘ Guessing: Not reasoned.'),
('GNS 111–221 · Foundation of Nursing', 'Evidence-based practice combines', '["The best research evidence, clinical expertise and patient preferences", "What is quickest", "Doctor''s orders only", "Tradition only"]'::jsonb, 0, '✔ The best research evidence, clinical expertise and patient preferences: It improves outcomes.

Why the other options are wrong:
✘ Tradition only: Not evidence-based.
✘ Doctor''s orders only: Not the definition.
✘ What is quickest: Not the definition.'),
('GNS 111–221 · Foundation of Nursing', 'The difference between a nurse''s dependent and independent functions is that independent functions', '["Are illegal", "Are actions nurses initiate within their own scope, such as repositioning or health teaching", "Are done only by students", "Always require a doctor''s order"]'::jsonb, 1, '✔ Are actions nurses initiate within their own scope, such as repositioning or health teaching: Dependent functions need a prescription, e.g. giving drugs.

Why the other options are wrong:
✘ Always require a doctor''s order: Those are dependent.
✘ Are done only by students: Not true.
✘ Are illegal: Not true.'),
('GNS 111–221 · Foundation of Nursing', 'Collaborative (interdependent) nursing functions are those', '["Carried out jointly with other professionals, such as planning discharge with the physiotherapist", "Done by relatives", "Done alone without communication", "Not part of nursing"]'::jsonb, 0, '✔ Carried out jointly with other professionals, such as planning discharge with the physiotherapist: Teamwork improves care.

Why the other options are wrong:
✘ Done alone without communication: Not collaborative.
✘ Not part of nursing: They are part.
✘ Done by relatives: Not the meaning.'),
('GNS 314 · Mental Health Nursing', 'Affect refers to', '["The outward expression of emotion observed by others", "A hallucination", "A memory problem", "A person''s long-term inner mood"]'::jsonb, 0, '✔ The outward expression of emotion observed by others: Mood is the person''s sustained inner emotional state.

Why the other options are wrong:
✘ A person''s long-term inner mood: That is mood.
✘ A memory problem: Not affect.
✘ A hallucination: Not affect.'),
('GNS 314 · Mental Health Nursing', 'Flat or blunted affect is seen particularly in', '["Normal happiness", "Anxiety", "Schizophrenia (negative symptoms) and severe depression", "Mania"]'::jsonb, 2, '✔ Schizophrenia (negative symptoms) and severe depression: Little emotional expression is shown.

Why the other options are wrong:
✘ Mania: Affect is elevated.
✘ Normal happiness: Not flat.
✘ Anxiety: Affect is anxious, not flat.'),
('GNS 314 · Mental Health Nursing', 'Echolalia means', '["Repeating movements", "Repeating words spoken by another person", "Speaking very fast", "Making up new words"]'::jsonb, 1, '✔ Repeating words spoken by another person: Seen in catatonia, autism and some brain disorders.

Why the other options are wrong:
✘ Repeating movements: That is echopraxia.
✘ Making up new words: That is neologism.
✘ Speaking very fast: Pressure of speech.'),
('GNS 314 · Mental Health Nursing', 'Neologisms are', '["Normal slang", "New words invented by the patient with private meaning", "Medical abbreviations", "Repeating others'' words"]'::jsonb, 1, '✔ New words invented by the patient with private meaning: Seen in schizophrenia.

Why the other options are wrong:
✘ Medical abbreviations: Not the meaning.
✘ Normal slang: Not the meaning.
✘ Repeating others'' words: Echolalia.'),
('GNS 314 · Mental Health Nursing', 'Depersonalisation is a feeling that', '["You hear voices", "Others are plotting against you", "One is detached from oneself or unreal", "You are famous"]'::jsonb, 2, '✔ One is detached from oneself or unreal: It can occur in anxiety and other disorders.

Why the other options are wrong:
✘ Others are plotting against you: Persecutory delusion.
✘ You are famous: Grandiose delusion.
✘ You hear voices: Hallucination.'),
('GNS 314 · Mental Health Nursing', 'Confabulation is', '["Hearing voices", "Filling memory gaps with invented stories that the patient believes", "Lying deliberately to deceive", "Stuttering"]'::jsonb, 1, '✔ Filling memory gaps with invented stories that the patient believes: Seen in Korsakoff syndrome.

Why the other options are wrong:
✘ Lying deliberately to deceive: Different.
✘ Hearing voices: Hallucination.
✘ Stuttering: Not the meaning.'),
('GNS 314 · Mental Health Nursing', 'Korsakoff syndrome results from', '["Thiamine deficiency, usually in chronic alcohol use", "Vitamin C deficiency", "Head lice", "Excess sugar"]'::jsonb, 0, '✔ Thiamine deficiency, usually in chronic alcohol use: It causes severe memory loss and confabulation.

Why the other options are wrong:
✘ Vitamin C deficiency: Scurvy.
✘ Excess sugar: Not the cause.
✘ Head lice: Unrelated.'),
('GNS 314 · Mental Health Nursing', 'A person who shows phobic avoidance of social situations because of fear of embarrassment has', '["Agoraphobia", "Claustrophobia", "Schizophrenia", "Social anxiety disorder (social phobia)"]'::jsonb, 3, '✔ Social anxiety disorder (social phobia): CBT helps.

Why the other options are wrong:
✘ Agoraphobia: Fear of places where escape is hard.
✘ Claustrophobia: Fear of enclosed spaces.
✘ Schizophrenia: Not the description.'),
('GNS 314 · Mental Health Nursing', 'Systematic desensitisation treats phobias by', '["Gradual exposure to the feared object while practising relaxation", "Medication only", "Ignoring the fear", "Sudden forced exposure only"]'::jsonb, 0, '✔ Gradual exposure to the feared object while practising relaxation: It is a behavioural therapy.

Why the other options are wrong:
✘ Sudden forced exposure only: That is flooding.
✘ Medication only: Not the method.
✘ Ignoring the fear: Not effective.'),
('GNS 314 · Mental Health Nursing', 'Cognitive behavioural therapy helps patients', '["Take more drugs", "Identify and change unhelpful thoughts and behaviours", "Avoid all problems", "Explore childhood unconscious conflicts mainly"]'::jsonb, 1, '✔ Identify and change unhelpful thoughts and behaviours: Effective for depression and anxiety.

Why the other options are wrong:
✘ Explore childhood unconscious conflicts mainly: That is psychoanalysis.
✘ Take more drugs: Not CBT.
✘ Avoid all problems: Not CBT.'),
('GNS 314 · Mental Health Nursing', 'Group therapy is helpful because members', '["Compete against each other", "Are forced to confess crimes", "Share experiences, learn from others and feel less alone", "Never speak"]'::jsonb, 2, '✔ Share experiences, learn from others and feel less alone: Yalom described curative factors such as universality.

Why the other options are wrong:
✘ Are forced to confess crimes: Not therapy.
✘ Never speak: Participation helps.
✘ Compete against each other: Not therapeutic.'),
('GNS 314 · Mental Health Nursing', 'The therapeutic milieu refers to', '["Home visits only", "Locking all patients alone", "A drug regimen", "A structured, safe ward environment that supports recovery"]'::jsonb, 3, '✔ A structured, safe ward environment that supports recovery: Routines, activities and staff attitudes are part of it.

Why the other options are wrong:
✘ Locking all patients alone: Not therapeutic.
✘ A drug regimen: Not the meaning.
✘ Home visits only: Not the meaning.'),
('GNS 314 · Mental Health Nursing', 'Psychosocial rehabilitation aims to', '["Stigmatise patients", "Help people with mental illness regain skills and live independently in the community", "Replace all medication", "Keep patients in hospital for life"]'::jsonb, 1, '✔ Help people with mental illness regain skills and live independently in the community: Includes work and social skills training.

Why the other options are wrong:
✘ Keep patients in hospital for life: Not the aim.
✘ Replace all medication: Medication often continues.
✘ Stigmatise patients: Opposite.'),
('GNS 314 · Mental Health Nursing', 'Sleep disturbance with early-morning waking and worse mood in the morning is typical of', '["Anxiety only", "Mania", "Normal ageing only", "Depression"]'::jsonb, 3, '✔ Depression: Also loss of interest and appetite.

Why the other options are wrong:
✘ Mania: Reduced need for sleep without tiredness.
✘ Normal ageing only: Must assess.
✘ Anxiety only: Anxiety usually causes difficulty falling asleep.'),
('GNS 314 · Mental Health Nursing', 'A depressed patient says nothing gives him pleasure any more. This symptom is called', '["Excessive happiness", "Fear of heights", "Hearing voices", "Loss of interest or pleasure in usual activities"]'::jsonb, 3, '✔ Loss of interest or pleasure in usual activities: A core symptom of depression.

Why the other options are wrong:
✘ Excessive happiness: Not the meaning.
✘ Fear of heights: Acrophobia.
✘ Hearing voices: Hallucination.'),
('GNS 314 · Mental Health Nursing', 'Somatic symptom disorder involves', '["Elevated mood", "Hearing voices", "Distressing physical symptoms with excessive thoughts and worry about them", "Deliberate faking for money"]'::jsonb, 2, '✔ Distressing physical symptoms with excessive thoughts and worry about them: Reassurance and a consistent clinician help.

Why the other options are wrong:
✘ Deliberate faking for money: That is malingering.
✘ Hearing voices: Not the description.
✘ Elevated mood: Not the description.'),
('GNS 314 · Mental Health Nursing', 'Malingering is', '["An unconscious conversion of stress into symptoms", "A psychosis", "Deliberately faking or exaggerating symptoms for external gain", "A normal grief reaction"]'::jsonb, 2, '✔ Deliberately faking or exaggerating symptoms for external gain: Such as avoiding work or obtaining compensation.

Why the other options are wrong:
✘ An unconscious conversion of stress into symptoms: That is conversion disorder.
✘ A psychosis: Not psychotic.
✘ A normal grief reaction: Not the meaning.'),
('GNS 314 · Mental Health Nursing', 'Conversion (functional neurological) disorder presents with', '["Proven brain tumour", "Fever and rash", "Intentional faking", "Neurological symptoms such as weakness or non-epileptic seizures without a structural cause"]'::jsonb, 3, '✔ Neurological symptoms such as weakness or non-epileptic seizures without a structural cause: Symptoms are not deliberately produced.

Why the other options are wrong:
✘ Proven brain tumour: Structural cause.
✘ Intentional faking: Malingering.
✘ Fever and rash: Not typical.'),
('GNS 314 · Mental Health Nursing', 'Borderline personality disorder is characterised by', '["Lack of any emotion", "Fixed delusions", "Unstable relationships, mood and self-image, impulsivity and self-harm", "Constant elevated mood"]'::jsonb, 2, '✔ Unstable relationships, mood and self-image, impulsivity and self-harm: Dialectical behaviour therapy helps.

Why the other options are wrong:
✘ Constant elevated mood: Not typical.
✘ Lack of any emotion: Not typical.
✘ Fixed delusions: Not typical.'),
('GNS 314 · Mental Health Nursing', 'Antisocial personality disorder is characterised by', '["Excessive shyness", "Disregard for others'' rights, deceitfulness and lack of remorse", "Perfectionism", "Hearing voices"]'::jsonb, 1, '✔ Disregard for others'' rights, deceitfulness and lack of remorse: Often begins as conduct disorder in childhood.

Why the other options are wrong:
✘ Excessive shyness: Avoidant personality.
✘ Perfectionism: Obsessive-compulsive personality.
✘ Hearing voices: Psychosis.'),
('GNS 314 · Mental Health Nursing', 'Opioid withdrawal causes', '["No symptoms", "Pinpoint pupils and slow breathing", "Yawning, sweating, runny nose, dilated pupils, cramps and diarrhoea", "High fever and seizures always"]'::jsonb, 2, '✔ Yawning, sweating, runny nose, dilated pupils, cramps and diarrhoea: It is unpleasant but rarely life-threatening in adults.

Why the other options are wrong:
✘ Pinpoint pupils and slow breathing: Opioid intoxication.
✘ High fever and seizures always: Alcohol or benzodiazepine withdrawal can cause fits.
✘ No symptoms: Symptoms occur.'),
('GNS 314 · Mental Health Nursing', 'Naltrexone may be used in addiction to', '["Treat malaria", "Replace methadone in withdrawal", "Cause euphoria", "Block opioid effects and reduce craving for alcohol"]'::jsonb, 3, '✔ Block opioid effects and reduce craving for alcohol: It is not given to people currently taking opioids.

Why the other options are wrong:
✘ Treat malaria: Unrelated.
✘ Cause euphoria: Not its effect.
✘ Replace methadone in withdrawal: Different role.'),
('GST 310 · Management, Ethics & Professional Practice', 'The span of control refers to', '["The number of patients only", "The manager''s salary", "The size of the hospital", "The number of staff a manager directly supervises"]'::jsonb, 3, '✔ The number of staff a manager directly supervises: Too wide a span reduces supervision quality.

Why the other options are wrong:
✘ The size of the hospital: Not the meaning.
✘ The manager''s salary: Not the meaning.
✘ The number of patients only: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'Unity of command means', '["Everyone gives orders to everyone", "Patients command nurses", "There is no supervisor", "Each employee reports to only one supervisor"]'::jsonb, 3, '✔ Each employee reports to only one supervisor: It avoids conflicting instructions.

Why the other options are wrong:
✘ Everyone gives orders to everyone: Confusing.
✘ Patients command nurses: Not the meaning.
✘ There is no supervisor: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'Line authority in an organisation is', '["Direct authority of a superior over subordinates along the chain of command", "Advisory authority only", "No authority", "Authority from patients"]'::jsonb, 0, '✔ Direct authority of a superior over subordinates along the chain of command: Staff authority is advisory.

Why the other options are wrong:
✘ Advisory authority only: That is staff authority.
✘ Authority from patients: Not the meaning.
✘ No authority: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'An organisational chart shows', '["Patients'' temperatures", "The structure, positions and lines of authority in an organisation", "The hospital budget", "Drug stock"]'::jsonb, 1, '✔ The structure, positions and lines of authority in an organisation: It clarifies who reports to whom.

Why the other options are wrong:
✘ Patients'' temperatures: Not the chart.
✘ The hospital budget: Not the chart.
✘ Drug stock: Not the chart.'),
('GST 310 · Management, Ethics & Professional Practice', 'Centralised decision-making means', '["Every staff member decides alone", "No decisions are made", "Patients decide hospital policy", "Decisions are made mainly at the top level"]'::jsonb, 3, '✔ Decisions are made mainly at the top level: Decentralised decisions are made closer to the front line.

Why the other options are wrong:
✘ Every staff member decides alone: Decentralised.
✘ No decisions are made: Not the meaning.
✘ Patients decide hospital policy: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'A job description outlines', '["The employee''s family history", "The hospital''s building plan", "The patient''s diagnosis", "The duties, responsibilities and reporting lines of a post"]'::jsonb, 3, '✔ The duties, responsibilities and reporting lines of a post: It is used for recruitment and appraisal.

Why the other options are wrong:
✘ The employee''s family history: Not included.
✘ The patient''s diagnosis: Not included.
✘ The hospital''s building plan: Not included.'),
('GST 310 · Management, Ethics & Professional Practice', 'Performance appraisal is used to', '["Punish staff only", "Review an employee''s work against standards, give feedback and plan development", "Replace supervision", "Avoid feedback"]'::jsonb, 1, '✔ Review an employee''s work against standards, give feedback and plan development: It should be fair and documented.

Why the other options are wrong:
✘ Punish staff only: Not its main aim.
✘ Avoid feedback: Opposite.
✘ Replace supervision: Complements it.'),
('GST 310 · Management, Ethics & Professional Practice', 'Staff development (in-service training) aims to', '["Train only managers", "Waste time", "Replace basic training", "Update staff knowledge and skills to improve care"]'::jsonb, 3, '✔ Update staff knowledge and skills to improve care: Linked to CPD requirements.

Why the other options are wrong:
✘ Replace basic training: Builds on it.
✘ Waste time: Not the aim.
✘ Train only managers: All staff benefit.'),
('GST 310 · Management, Ethics & Professional Practice', 'Change management according to Lewin involves', '["Denial and anger", "Unfreezing, changing (moving) and refreezing", "Planning, organising and controlling", "Assess, plan, implement"]'::jsonb, 1, '✔ Unfreezing, changing (moving) and refreezing: Staff need preparation and support during change.

Why the other options are wrong:
✘ Planning, organising and controlling: Fayol''s functions.
✘ Denial and anger: Grief stages.
✘ Assess, plan, implement: Nursing process.'),
('GST 310 · Management, Ethics & Professional Practice', 'Resistance to change on a ward is reduced by', '["Punishing questions", "Imposing change without explanation", "Involving staff early, explaining the reasons, training and supporting them", "Ignoring concerns"]'::jsonb, 2, '✔ Involving staff early, explaining the reasons, training and supporting them: Communication builds acceptance.

Why the other options are wrong:
✘ Imposing change without explanation: Increases resistance.
✘ Punishing questions: Increases resistance.
✘ Ignoring concerns: Increases resistance.'),
('GST 310 · Management, Ethics & Professional Practice', 'Time management for a ward nurse includes', '["Doing tasks in random order", "Refusing all help", "Leaving documentation to the end of the week", "Prioritising tasks, planning the shift and delegating appropriately"]'::jsonb, 3, '✔ Prioritising tasks, planning the shift and delegating appropriately: Urgent and important tasks come first.

Why the other options are wrong:
✘ Doing tasks in random order: Inefficient.
✘ Leaving documentation to the end of the week: Unsafe.
✘ Refusing all help: Inefficient.'),
('GST 310 · Management, Ethics & Professional Practice', 'Risk management in a hospital aims to', '["Hide incidents", "Increase risks", "Identify, assess and reduce risks to patients, staff and the organisation", "Blame individuals for every incident"]'::jsonb, 2, '✔ Identify, assess and reduce risks to patients, staff and the organisation: Incident reporting feeds it.

Why the other options are wrong:
✘ Blame individuals for every incident: Not the aim.
✘ Hide incidents: Opposite.
✘ Increase risks: Opposite.'),
('GST 310 · Management, Ethics & Professional Practice', 'A root cause analysis after a serious incident looks for', '["Ways to cover up", "Someone to blame only", "Underlying system causes, not just individual error", "The cheapest solution only"]'::jsonb, 2, '✔ Underlying system causes, not just individual error: Findings lead to changes that prevent recurrence.

Why the other options are wrong:
✘ Someone to blame only: Not the aim.
✘ Ways to cover up: Unethical.
✘ The cheapest solution only: Not the aim.'),
('GST 310 · Management, Ethics & Professional Practice', 'Material management in a ward includes', '["Writing nursing notes", "Managing patients'' money", "Ordering, storing, issuing and accounting for supplies and equipment", "Dressing wounds"]'::jsonb, 2, '✔ Ordering, storing, issuing and accounting for supplies and equipment: Stock control avoids shortages and waste.

Why the other options are wrong:
✘ Managing patients'' money: Not material management.
✘ Dressing wounds: Clinical care.
✘ Writing nursing notes: Documentation.'),
('GST 310 · Management, Ethics & Professional Practice', 'The Nursing and Midwifery (Registration, etc.) Act establishes', '["Drug pricing", "The Nursing and Midwifery Council of Nigeria and its powers over training, registration and discipline", "Hospital fees", "The Nigerian Medical Association"]'::jsonb, 1, '✔ The Nursing and Midwifery Council of Nigeria and its powers over training, registration and discipline: It is the legal basis for regulation.

Why the other options are wrong:
✘ The Nigerian Medical Association: Different body.
✘ Hospital fees: Not its subject.
✘ Drug pricing: Not its subject.'),
('GNS 312/321 · Child Health', 'The normal respiratory rate of a child aged 2–5 years is about', '["20–30 breaths per minute", "8–12", "40–60", "60–80"]'::jsonb, 0, '✔ 20–30 breaths per minute: Rates fall with age.

Why the other options are wrong:
✘ 40–60: Newborn range.
✘ 8–12: Too slow.
✘ 60–80: Too fast.'),
('GNS 312/321 · Child Health', 'A child''s weight can be estimated (age 1–10 years) by the formula', '["Age × 10 kg", "Age + 100 kg", "Age ÷ 2 kg", "(Age + 4) × 2 kg"]'::jsonb, 3, '✔ (Age + 4) × 2 kg: For example, a 3-year-old is about 14 kg.

Why the other options are wrong:
✘ Age × 10 kg: Overestimates.
✘ Age ÷ 2 kg: Underestimates.
✘ Age + 100 kg: Not a formula.'),
('GNS 312/321 · Child Health', 'Bronchiolitis in infants is usually caused by', '["Respiratory syncytial virus (RSV)", "Malaria parasites", "Tuberculosis", "Streptococcus pneumoniae"]'::jsonb, 0, '✔ Respiratory syncytial virus (RSV): It causes cough, wheeze, crackles and feeding difficulty in babies under 1 year.

Why the other options are wrong:
✘ Streptococcus pneumoniae: Causes pneumonia.
✘ Tuberculosis: Different illness.
✘ Malaria parasites: Different illness.'),
('GNS 312/321 · Child Health', 'Infants with bronchiolitis mainly need', '["Cough suppressants", "Antibiotics for all", "Steroids routinely", "Supportive care with oxygen if needed, nasal suction and feeding support"]'::jsonb, 3, '✔ Supportive care with oxygen if needed, nasal suction and feeding support: Antibiotics and bronchodilators are usually not helpful.

Why the other options are wrong:
✘ Antibiotics for all: Viral illness.
✘ Steroids routinely: Not effective.
✘ Cough suppressants: Not recommended in infants.'),
('GNS 312/321 · Child Health', 'Signs of severe pneumonia in a child include', '["Mild cough only", "Chest indrawing, inability to drink, convulsions, lethargy or central cyanosis", "Normal breathing rate", "Runny nose"]'::jsonb, 1, '✔ Chest indrawing, inability to drink, convulsions, lethargy or central cyanosis: Refer urgently with first dose of antibiotic.

Why the other options are wrong:
✘ Mild cough only: Not severe.
✘ Runny nose: Not severe.
✘ Normal breathing rate: Not severe.'),
('GNS 312/321 · Child Health', 'Amoxicillin dispersible tablets are used in community management of', '["Malaria", "Measles prevention", "Pneumonia (fast breathing) in children", "Worm infestation"]'::jsonb, 2, '✔ Pneumonia (fast breathing) in children: Given twice daily for 5 days per IMCI.

Why the other options are wrong:
✘ Malaria: Not antimalarial.
✘ Measles prevention: Not used.
✘ Worm infestation: Not anthelmintic.'),
('GNS 312/321 · Child Health', 'Cerebral malaria in a child may present with', '["Mild fever with normal consciousness", "Fever with coma or convulsions", "Itching only", "Ear pain only"]'::jsonb, 1, '✔ Fever with coma or convulsions: Give IV/IM artesunate and manage glucose and fits.

Why the other options are wrong:
✘ Mild fever with normal consciousness: Uncomplicated malaria.
✘ Itching only: Not typical.
✘ Ear pain only: Not typical.'),
('GNS 312/321 · Child Health', 'Hypoglycaemia is a common complication of severe malaria in children because', '["Children eat too much sugar", "Malaria raises insulin naturally in all cases", "It never happens", "Parasites consume glucose and the child cannot eat"]'::jsonb, 3, '✔ Parasites consume glucose and the child cannot eat: Check glucose in every sick child with malaria.

Why the other options are wrong:
✘ Children eat too much sugar: Not the reason.
✘ Malaria raises insulin naturally in all cases: Quinine raises insulin, but the main reasons are consumption and poor intake.
✘ It never happens: It is common.'),
('GNS 312/321 · Child Health', 'Sickle cell anaemia in a child may cause sudden severe anaemia due to', '["Too much iron", "Overhydration", "Splenic sequestration or aplastic crisis", "Excess vitamin C"]'::jsonb, 2, '✔ Splenic sequestration or aplastic crisis: Splenic sequestration presents with a rapidly enlarging spleen and shock.

Why the other options are wrong:
✘ Too much iron: Not the cause.
✘ Excess vitamin C: Not the cause.
✘ Overhydration: Not the cause.'),
('GNS 312/321 · Child Health', 'Nephrotic syndrome in children presents with', '["Haematuria and hypertension mainly", "Generalised oedema, especially around the eyes, and heavy proteinuria", "High fever and rash", "Weight loss and thirst"]'::jsonb, 1, '✔ Generalised oedema, especially around the eyes, and heavy proteinuria: Most respond to steroids.

Why the other options are wrong:
✘ High fever and rash: Not typical.
✘ Haematuria and hypertension mainly: Nephritic syndrome.
✘ Weight loss and thirst: Not typical.'),
('GNS 312/321 · Child Health', 'Pyloric stenosis typically presents at 2–8 weeks with', '["Bilious vomiting at birth", "Diarrhoea with blood", "Projectile non-bilious vomiting after feeds and a hungry baby", "Fever and cough"]'::jsonb, 2, '✔ Projectile non-bilious vomiting after feeds and a hungry baby: An olive-shaped mass may be felt; surgery corrects it.

Why the other options are wrong:
✘ Bilious vomiting at birth: Suggests obstruction lower down.
✘ Diarrhoea with blood: Not typical.
✘ Fever and cough: Not typical.'),
('GNS 312/321 · Child Health', 'Intussusception in an infant presents with', '["Episodes of screaming with drawing up of legs, vomiting and \"redcurrant jelly\" stools", "Cough and wheeze", "Painless constipation for weeks", "Projectile vomiting only"]'::jsonb, 0, '✔ Episodes of screaming with drawing up of legs, vomiting and "redcurrant jelly" stools: An emergency; often reduced by enema.

Why the other options are wrong:
✘ Painless constipation for weeks: Not typical.
✘ Projectile vomiting only: Pyloric stenosis.
✘ Cough and wheeze: Not typical.'),
('GNS 312/321 · Child Health', 'Cleft lip and palate cause problems mainly with', '["Feeding, speech and ear infections", "Walking", "Vision", "Kidney function"]'::jsonb, 0, '✔ Feeding, speech and ear infections: Special feeding techniques and surgery help.

Why the other options are wrong:
✘ Walking: Unrelated.
✘ Vision: Unrelated.
✘ Kidney function: Unrelated.'),
('GNS 312/321 · Child Health', 'Undescended testis should be corrected surgically by about', '["6–12 months of age", "Never", "Adulthood", "Birth in all cases"]'::jsonb, 0, '✔ 6–12 months of age: Early surgery preserves fertility and allows cancer checks.

Why the other options are wrong:
✘ Adulthood: Too late.
✘ Never: Should be corrected.
✘ Birth in all cases: Many descend in the first months.'),
('GNS 312/321 · Child Health', 'Lead poisoning in children may cause', '["Better sleep", "Improved intelligence", "Anaemia, abdominal pain, learning difficulties and behavioural problems", "Weight gain only"]'::jsonb, 2, '✔ Anaemia, abdominal pain, learning difficulties and behavioural problems: Sources include old paint and contaminated soil.

Why the other options are wrong:
✘ Improved intelligence: Opposite.
✘ Weight gain only: Not typical.
✘ Better sleep: Not typical.'),
('GNS 112/227 · Nutrition & Dietetics', 'Exclusive breastfeeding for 6 months reduces', '["The baby''s immunity", "The mother''s bonding", "Diarrhoea, pneumonia and infant deaths", "Nothing"]'::jsonb, 2, '✔ Diarrhoea, pneumonia and infant deaths: It also supports bonding and child spacing.

Why the other options are wrong:
✘ The baby''s immunity: It increases immunity.
✘ The mother''s bonding: It increases bonding.
✘ Nothing: Many benefits.'),
('GNS 112/227 · Nutrition & Dietetics', 'Good complementary foods at 6 months should be', '["Watery pap only", "Given by bottle", "Thick enough to stay on a spoon, energy- and nutrient-dense, and given with continued breastfeeding", "Sugary drinks"]'::jsonb, 2, '✔ Thick enough to stay on a spoon, energy- and nutrient-dense, and given with continued breastfeeding: Add animal foods, legumes, fruit and vegetables.

Why the other options are wrong:
✘ Watery pap only: Too low in energy.
✘ Sugary drinks: Poor nutrition.
✘ Given by bottle: Cup and spoon are safer.'),
('GNS 112/227 · Nutrition & Dietetics', 'The number of meals a breastfed baby aged 9–11 months needs a day is about', '["1 meal a week", "None besides breast milk", "10 large meals", "3–4 meals plus 1–2 snacks"]'::jsonb, 3, '✔ 3–4 meals plus 1–2 snacks: Frequency increases with age.

Why the other options are wrong:
✘ 1 meal a week: Far too few.
✘ 10 large meals: Too many.
✘ None besides breast milk: Complementary food is needed.'),
('GNS 112/227 · Nutrition & Dietetics', 'Stunting is defined as', '["Low weight-for-age", "High weight-for-height", "Low weight-for-height", "Low height-for-age"]'::jsonb, 3, '✔ Low height-for-age: It reflects chronic undernutrition.

Why the other options are wrong:
✘ Low weight-for-height: That is wasting.
✘ Low weight-for-age: That is underweight.
✘ High weight-for-height: That is overweight.'),
('GNS 112/227 · Nutrition & Dietetics', 'Wasting is defined as', '["Normal weight", "Low weight-for-height", "Low height-for-age", "High weight-for-age"]'::jsonb, 1, '✔ Low weight-for-height: It reflects acute malnutrition.

Why the other options are wrong:
✘ Low height-for-age: Stunting.
✘ High weight-for-age: Not wasting.
✘ Normal weight: Not wasting.'),
('GNS 112/227 · Nutrition & Dietetics', 'Vitamin A supplementation for children aged 6–59 months is given every', '["10 years", "Week", "6 months", "Day"]'::jsonb, 2, '✔ 6 months: It reduces child mortality.

Why the other options are wrong:
✘ Day: Not the schedule.
✘ 10 years: Too infrequent.
✘ Week: Not the schedule.'),
('GNS 112/227 · Nutrition & Dietetics', 'A pregnant woman needs extra energy mainly in', '["The second and third trimesters", "After delivery only", "Never", "The first week only"]'::jsonb, 0, '✔ The second and third trimesters: About 300 extra kcal a day; quality matters more than quantity.

Why the other options are wrong:
✘ The first week only: Needs rise later.
✘ After delivery only: Breastfeeding needs more, but pregnancy needs too.
✘ Never: Needs rise.'),
('GNS 112/227 · Nutrition & Dietetics', 'A lactating mother should be advised to', '["Eat less than usual", "Stop eating vegetables", "Eat a varied diet with extra energy and fluids", "Avoid all fluids"]'::jsonb, 2, '✔ Eat a varied diet with extra energy and fluids: About 500 extra kcal a day.

Why the other options are wrong:
✘ Avoid all fluids: Reduces comfort and may affect supply.
✘ Eat less than usual: Not advised.
✘ Stop eating vegetables: Not advised.'),
('GNS 112/227 · Nutrition & Dietetics', 'Nutritional rehabilitation of a malnourished child at home relies on', '["Frequent energy-dense meals, RUTF if prescribed, continued breastfeeding and growth follow-up", "Stopping breastfeeding", "Giving only tea", "Waiting for the child to ask for food"]'::jsonb, 0, '✔ Frequent energy-dense meals, RUTF if prescribed, continued breastfeeding and growth follow-up: Family education is key.

Why the other options are wrong:
✘ Giving only tea: Inadequate.
✘ Waiting for the child to ask for food: Children with SAM have poor appetite.
✘ Stopping breastfeeding: Harmful.'),
('GNS 112/227 · Nutrition & Dietetics', 'Dietary management of hypertension includes the DASH diet, which is', '["Rich in fruit, vegetables, whole grains and low-fat dairy, with less salt and saturated fat", "Mainly sugary drinks", "High in salt and fried foods", "Meat only"]'::jsonb, 0, '✔ Rich in fruit, vegetables, whole grains and low-fat dairy, with less salt and saturated fat: It lowers blood pressure.

Why the other options are wrong:
✘ High in salt and fried foods: Raises BP.
✘ Mainly sugary drinks: Not DASH.
✘ Meat only: Not DASH.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with a peptic ulcer is now advised to', '["Starve to rest the stomach", "Eat only spicy foods", "Eat regular balanced meals, avoid foods that personally cause symptoms, and stop smoking and NSAIDs", "Drink milk constantly"]'::jsonb, 2, '✔ Eat regular balanced meals, avoid foods that personally cause symptoms, and stop smoking and NSAIDs: Strict bland diets are no longer needed.

Why the other options are wrong:
✘ Drink milk constantly: Can increase acid.
✘ Starve to rest the stomach: Not advised.
✘ Eat only spicy foods: May worsen symptoms.'),
('GNS 112/227 · Nutrition & Dietetics', 'Low-residue diet is used', '["For pregnancy routinely", "For all diabetics", "Before some bowel procedures and in certain bowel conditions", "For constipation"]'::jsonb, 2, '✔ Before some bowel procedures and in certain bowel conditions: It reduces stool bulk.

Why the other options are wrong:
✘ For constipation: High fibre is used for constipation.
✘ For all diabetics: Not indicated.
✘ For pregnancy routinely: Not indicated.'),
('GNS 112/227 · Nutrition & Dietetics', 'A food rich in iron is', '["Butter", "Plain white rice", "Sugar", "Liver, red meat, beans and dark green leafy vegetables"]'::jsonb, 3, '✔ Liver, red meat, beans and dark green leafy vegetables: Animal (haem) iron is absorbed best.

Why the other options are wrong:
✘ Plain white rice: Low in iron.
✘ Sugar: No iron.
✘ Butter: Little iron.'),
('GNS 112/227 · Nutrition & Dietetics', 'Zinc deficiency may cause', '["Goitre", "Poor growth, delayed wound healing and reduced immunity", "Night blindness only", "Scurvy"]'::jsonb, 1, '✔ Poor growth, delayed wound healing and reduced immunity: Zinc is given in diarrhoea.

Why the other options are wrong:
✘ Night blindness only: Vitamin A.
✘ Scurvy: Vitamin C.
✘ Goitre: Iodine.'),
('GNS 124 · Microbiology & Infection Control', 'Bacterial spores are important in infection control because they', '["Are killed by soap instantly", "Resist heat, drying and many disinfectants, surviving for long periods", "Cause no disease", "Are found only in viruses"]'::jsonb, 1, '✔ Resist heat, drying and many disinfectants, surviving for long periods: Autoclaving is needed to destroy them.

Why the other options are wrong:
✘ Are killed by soap instantly: They are resistant.
✘ Are found only in viruses: Bacteria such as Clostridium form them.
✘ Cause no disease: Spores of Clostridium cause tetanus and gas gangrene.'),
('GNS 124 · Microbiology & Infection Control', 'Bacteria that need special growth conditions and do not grow on ordinary media are described as', '["Fastidious", "Saprophytic", "Facultative", "Commensal"]'::jsonb, 0, '✔ Fastidious: Neisseria gonorrhoeae is an example.

Why the other options are wrong:
✘ Facultative: Grow with or without oxygen.
✘ Saprophytic: Live on dead matter.
✘ Commensal: Live harmlessly on the host.'),
('GNS 124 · Microbiology & Infection Control', 'The capsule of some bacteria helps them to', '["Photosynthesise", "Resist phagocytosis", "Reproduce sexually", "Move"]'::jsonb, 1, '✔ Resist phagocytosis: Encapsulated bacteria include pneumococcus and Haemophilus influenzae type b.

Why the other options are wrong:
✘ Photosynthesise: Not a bacterial capsule function.
✘ Move: Flagella provide movement.
✘ Reproduce sexually: Bacteria divide by binary fission.'),
('GNS 124 · Microbiology & Infection Control', 'Flagella in bacteria are used for', '["Producing toxins", "Storing food", "Attachment only", "Movement"]'::jsonb, 3, '✔ Movement: For example, Proteus and E. coli are motile.

Why the other options are wrong:
✘ Attachment only: Pili (fimbriae) help attachment.
✘ Storing food: Not their role.
✘ Producing toxins: Not their role.'),
('GNS 124 · Microbiology & Infection Control', 'The ideal temperature for most human pathogens to grow is about', '["0 °C", "−20 °C", "100 °C", "37 °C"]'::jsonb, 3, '✔ 37 °C: Body temperature, so they are mesophiles.

Why the other options are wrong:
✘ 0 °C: Too cold.
✘ 100 °C: Kills most bacteria.
✘ −20 °C: Freezing.'),
('GNS 124 · Microbiology & Infection Control', 'Pasteurisation of milk involves heating to about', '["0 °C", "72 °C for 15 seconds (or 63 °C for 30 minutes)", "37 °C for 1 hour", "121 °C for 15 minutes"]'::jsonb, 1, '✔ 72 °C for 15 seconds (or 63 °C for 30 minutes): It kills most pathogens but does not sterilise.

Why the other options are wrong:
✘ 121 °C for 15 minutes: That is autoclaving.
✘ 37 °C for 1 hour: Encourages growth.
✘ 0 °C: That is refrigeration.'),
('GNS 124 · Microbiology & Infection Control', 'An antiseptic differs from a disinfectant because an antiseptic is', '["Only used on floors", "Safe to use on living tissue such as skin", "The same as an antibiotic", "Always a sterilant"]'::jsonb, 1, '✔ Safe to use on living tissue such as skin: Disinfectants are used on objects and surfaces.

Why the other options are wrong:
✘ Only used on floors: That is a disinfectant.
✘ Always a sterilant: Not true.
✘ The same as an antibiotic: Different.'),
('GNS 124 · Microbiology & Infection Control', 'Chlorhexidine is commonly used for', '["Skin antisepsis before procedures, hand hygiene and cord care", "Sterilising instruments in autoclaves", "Treating malaria", "Oral rehydration"]'::jsonb, 0, '✔ Skin antisepsis before procedures, hand hygiene and cord care: Alcohol-based chlorhexidine is used for IV line insertion.

Why the other options are wrong:
✘ Sterilising instruments in autoclaves: Not its use.
✘ Treating malaria: Not its use.
✘ Oral rehydration: Not its use.'),
('GNS 124 · Microbiology & Infection Control', 'Inflammation''s cardinal signs are', '["Redness, heat, swelling, pain and loss of function", "Weight gain", "Hair growth", "Coldness and pallor"]'::jsonb, 0, '✔ Redness, heat, swelling, pain and loss of function: They result from increased blood flow and fluid leakage.

Why the other options are wrong:
✘ Coldness and pallor: Not inflammation.
✘ Hair growth: Not inflammation.
✘ Weight gain: Not inflammation.'),
('GNS 124 · Microbiology & Infection Control', 'Pus consists mainly of', '["Dead neutrophils, bacteria, tissue debris and fluid", "Red blood cells only", "Urine", "Fat"]'::jsonb, 0, '✔ Dead neutrophils, bacteria, tissue debris and fluid: Abscesses need drainage.

Why the other options are wrong:
✘ Red blood cells only: Not pus.
✘ Urine: Not pus.
✘ Fat: Not pus.'),
('GNS 124 · Microbiology & Infection Control', 'Active immunity', '["Requires no exposure to antigen", "Is borrowed from another person", "Lasts only a few weeks always", "Is produced by the person''s own immune system after infection or vaccination, and is long-lasting"]'::jsonb, 3, '✔ Is produced by the person''s own immune system after infection or vaccination, and is long-lasting: Passive immunity is borrowed antibodies and short-lived.

Why the other options are wrong:
✘ Is borrowed from another person: That is passive.
✘ Lasts only a few weeks always: Usually long-lasting.
✘ Requires no exposure to antigen: Exposure is needed.'),
('GNS 124 · Microbiology & Infection Control', 'Antitoxin or immunoglobulin gives', '["Immediate but short-lived passive protection", "Lifelong active immunity", "No protection", "Protection only after 6 months"]'::jsonb, 0, '✔ Immediate but short-lived passive protection: Used for tetanus, rabies and hepatitis B exposure.

Why the other options are wrong:
✘ Lifelong active immunity: Not true.
✘ No protection: It protects immediately.
✘ Protection only after 6 months: Immediate.'),
('GNS 124 · Microbiology & Infection Control', 'Live attenuated vaccines should generally be avoided in', '["People with minor colds", "Healthy infants", "Healthy adults", "Pregnancy and severe immunosuppression"]'::jsonb, 3, '✔ Pregnancy and severe immunosuppression: Examples are measles, yellow fever and BCG.

Why the other options are wrong:
✘ Healthy infants: They are routinely given.
✘ Healthy adults: Usually safe.
✘ People with minor colds: Not a contraindication.'),
('GNS 124 · Microbiology & Infection Control', 'The secondary immune response is', '["Absent", "Slower than the first", "Faster and stronger than the first because of memory cells", "The same as the first"]'::jsonb, 2, '✔ Faster and stronger than the first because of memory cells: This is why booster doses work.

Why the other options are wrong:
✘ Slower than the first: Opposite.
✘ Absent: It occurs.
✘ The same as the first: It is stronger.'),
('GNS 124 · Microbiology & Infection Control', 'Hypersensitivity type I (immediate) reactions are mediated by', '["Immune complexes", "T cells after 48 hours", "IgG and complement against cells", "IgE antibodies and mast cell histamine release"]'::jsonb, 3, '✔ IgE antibodies and mast cell histamine release: Examples are anaphylaxis, hay fever and allergic asthma.

Why the other options are wrong:
✘ IgG and complement against cells: Type II.
✘ Immune complexes: Type III.
✘ T cells after 48 hours: Type IV (delayed).'),
('GNS 124 · Microbiology & Infection Control', 'The Mantoux tuberculin test is an example of', '["An antibody test", "A culture", "Type IV (delayed) hypersensitivity", "Type I immediate reaction"]'::jsonb, 2, '✔ Type IV (delayed) hypersensitivity: The induration is read at 48–72 hours.

Why the other options are wrong:
✘ Type I immediate reaction: Not correct.
✘ An antibody test: It tests cell-mediated immunity.
✘ A culture: Not a culture.'),
('GNS 124 · Microbiology & Infection Control', 'An autoimmune disease is one in which', '["Infection is caused by bacteria", "The immune system is absent", "The immune system attacks the body''s own tissues", "Vaccines cause disease"]'::jsonb, 2, '✔ The immune system attacks the body''s own tissues: Examples are type 1 diabetes, rheumatoid arthritis and SLE.

Why the other options are wrong:
✘ Infection is caused by bacteria: Not autoimmune.
✘ The immune system is absent: That is immunodeficiency.
✘ Vaccines cause disease: Not the meaning.'),
('GNS 315 · Emergency & Disaster Nursing', 'Agonal breathing in a collapsed person should be treated as', '["A sign to wait", "Normal breathing", "Sleep", "Cardiac arrest, and CPR started"]'::jsonb, 3, '✔ Cardiac arrest, and CPR started: Occasional gasps are not normal breathing.

Why the other options are wrong:
✘ Normal breathing: It is not.
✘ Sleep: Not sleep.
✘ A sign to wait: Delay reduces survival.'),
('GNS 315 · Emergency & Disaster Nursing', 'An automated external defibrillator (AED) should be used', '["As soon as it is available, following its voice prompts, with CPR continued between shocks", "Only by doctors", "After 30 minutes of CPR", "On a conscious person with chest pain"]'::jsonb, 0, '✔ As soon as it is available, following its voice prompts, with CPR continued between shocks: Early defibrillation greatly improves survival.

Why the other options are wrong:
✘ Only by doctors: Lay people can use AEDs.
✘ After 30 minutes of CPR: Too late.
✘ On a conscious person with chest pain: Only in cardiac arrest.'),
('GNS 315 · Emergency & Disaster Nursing', 'Paediatric CPR by healthcare providers (two rescuers) uses a ratio of', '["15 compressions to 2 breaths", "30:2 always", "50:1", "3:1"]'::jsonb, 0, '✔ 15 compressions to 2 breaths: Begin with 5 rescue breaths.

Why the other options are wrong:
✘ 30:2 always: Used by lone rescuers or lay people.
✘ 3:1: Newborn ratio.
✘ 50:1: Not a ratio.'),
('GNS 315 · Emergency & Disaster Nursing', 'For infant chest compressions, the rescuer uses', '["Two fingers or two thumbs with hands encircling the chest, compressing about one-third of the chest depth (about 4 cm)", "One finger lightly tapping", "A fist on the abdomen", "The heel of one hand with full body weight"]'::jsonb, 0, '✔ Two fingers or two thumbs with hands encircling the chest, compressing about one-third of the chest depth (about 4 cm): Rate 100–120 per minute.

Why the other options are wrong:
✘ The heel of one hand with full body weight: Too forceful for an infant.
✘ A fist on the abdomen: Not CPR.
✘ One finger lightly tapping: Ineffective.'),
('GNS 315 · Emergency & Disaster Nursing', 'Choking in an infant under 1 year is treated with', '["Blind finger sweeps", "Holding the infant upside down by the feet and shaking", "Abdominal thrusts", "Up to 5 back blows and up to 5 chest thrusts, repeated"]'::jsonb, 3, '✔ Up to 5 back blows and up to 5 chest thrusts, repeated: Abdominal thrusts are not used in infants.

Why the other options are wrong:
✘ Abdominal thrusts: Can injure infant organs.
✘ Blind finger sweeps: Can push the object deeper.
✘ Holding the infant upside down by the feet and shaking: Not recommended.'),
('GNS 315 · Emergency & Disaster Nursing', 'A casualty with a suspected fracture should have the limb', '["Walked on to test it", "Massaged", "Supported and immobilised in the position found, including the joints above and below", "Straightened forcefully by the first-aider"]'::jsonb, 2, '✔ Supported and immobilised in the position found, including the joints above and below: Splinting reduces pain and further injury.

Why the other options are wrong:
✘ Straightened forcefully by the first-aider: Can cause damage.
✘ Massaged: Harmful.
✘ Walked on to test it: Harmful.'),
('GNS 315 · Emergency & Disaster Nursing', 'Nosebleed after head injury with clear fluid suggests', '["Allergy", "Sinusitis", "Simple nosebleed only", "Possible skull base fracture with CSF leak"]'::jsonb, 3, '✔ Possible skull base fracture with CSF leak: Do not pack the nose; seek urgent care.

Why the other options are wrong:
✘ Simple nosebleed only: Must consider fracture.
✘ Sinusitis: Not consistent.
✘ Allergy: Not consistent.'),
('GNS 315 · Emergency & Disaster Nursing', 'Heat exhaustion is managed by', '["Making the person run", "Wrapping in blankets", "Moving to a cool place, lying down, raising the legs and giving cool fluids", "Giving hot tea"]'::jsonb, 2, '✔ Moving to a cool place, lying down, raising the legs and giving cool fluids: Watch for progression to heat stroke.

Why the other options are wrong:
✘ Giving hot tea: Increases heat.
✘ Making the person run: Worsens it.
✘ Wrapping in blankets: Traps heat.'),
('GNS 315 · Emergency & Disaster Nursing', 'Burns from hot oil in the kitchen should be cooled with', '["Cool running water for 20 minutes", "Raw egg", "More oil", "Toothpaste"]'::jsonb, 0, '✔ Cool running water for 20 minutes: Remove clothing not stuck to the burn.

Why the other options are wrong:
✘ More oil: Harmful.
✘ Toothpaste: Harmful.
✘ Raw egg: Harmful.'),
('GNS 315 · Emergency & Disaster Nursing', 'A person with a suspected spinal injury who is breathing should be', '["Kept still with the head and neck supported in line, and help called", "Rolled carelessly", "Sat up to drink", "Helped to walk"]'::jsonb, 0, '✔ Kept still with the head and neck supported in line, and help called: Moving may worsen cord injury.

Why the other options are wrong:
✘ Sat up to drink: Risky.
✘ Helped to walk: Risky.
✘ Rolled carelessly: Risky.'),
('GNS 315 · Emergency & Disaster Nursing', 'Severe external bleeding from a wound is first controlled by', '["Washing the wound for 10 minutes before pressure", "Direct firm pressure on the wound with a clean pad, and elevating if possible", "Removing embedded objects", "Applying herbs"]'::jsonb, 1, '✔ Direct firm pressure on the wound with a clean pad, and elevating if possible: Add more pads on top if soaked.

Why the other options are wrong:
✘ Washing the wound for 10 minutes before pressure: Delay increases loss.
✘ Removing embedded objects: Can worsen bleeding.
✘ Applying herbs: Not effective.'),
('GNS 315 · Emergency & Disaster Nursing', 'A person having a severe asthma attack in the community should', '["Drink cold water only", "Stop using the inhaler", "Lie flat", "Sit upright, take their reliever inhaler (e.g. 1 puff every 30–60 seconds up to 10 puffs) and call for help if no improvement"]'::jsonb, 3, '✔ Sit upright, take their reliever inhaler (e.g. 1 puff every 30–60 seconds up to 10 puffs) and call for help if no improvement: Severe attacks are emergencies.

Why the other options are wrong:
✘ Lie flat: Worsens breathing.
✘ Stop using the inhaler: Reliever is essential.
✘ Drink cold water only: Not treatment.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a mass casualty event, the triage officer''s role is to', '["Treat each patient fully before moving on", "Transport the least injured first", "Sort casualties quickly by urgency so resources save the most lives", "Count only the dead"]'::jsonb, 2, '✔ Sort casualties quickly by urgency so resources save the most lives: Treatment is not given during initial triage except simple life-saving steps.

Why the other options are wrong:
✘ Treat each patient fully before moving on: Delays others.
✘ Transport the least injured first: Not the priority.
✘ Count only the dead: Not the role.'),
('GNS 315 · Emergency & Disaster Nursing', 'Psychological first aid after a disaster includes', '["Providing safety, comfort, listening without pressure, and linking people to support", "Forcing survivors to describe the event in detail", "Ignoring emotional needs", "Telling them to forget it"]'::jsonb, 0, '✔ Providing safety, comfort, listening without pressure, and linking people to support: It does not force people to talk.

Why the other options are wrong:
✘ Forcing survivors to describe the event in detail: Can harm.
✘ Telling them to forget it: Unhelpful.
✘ Ignoring emotional needs: Unhelpful.'),
('GNS 315 · Emergency & Disaster Nursing', 'Personal preparedness for a disaster includes', '["Storing petrol in the bedroom", "A family emergency plan, emergency kit with water, food, first aid and documents, and knowing evacuation routes", "Waiting until the disaster happens", "Ignoring warnings"]'::jsonb, 1, '✔ A family emergency plan, emergency kit with water, food, first aid and documents, and knowing evacuation routes: Preparedness reduces harm.

Why the other options are wrong:
✘ Waiting until the disaster happens: Too late.
✘ Storing petrol in the bedroom: Dangerous.
✘ Ignoring warnings: Dangerous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before a liver biopsy, the nurse must check', '["Clotting studies (INR) and platelet count, and that blood is grouped and saved", "Hearing", "Visual acuity", "Only the patient''s weight"]'::jsonb, 0, '✔ Clotting studies (INR) and platelet count, and that blood is grouped and saved: The liver is very vascular and bleeding is the main risk.

Why the other options are wrong:
✘ Visual acuity: Not relevant.
✘ Hearing: Not relevant.
✘ Only the patient''s weight: Not enough.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a liver biopsy, the patient is usually positioned', '["Sitting upright and walking immediately", "On the left side", "Prone with legs raised", "On the right side for a few hours"]'::jsonb, 3, '✔ On the right side for a few hours: This presses on the puncture site to reduce bleeding.

Why the other options are wrong:
✘ On the left side: Does not compress the site.
✘ Sitting upright and walking immediately: Risks bleeding.
✘ Prone with legs raised: Not the position.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Abdominal paracentesis requires the patient to', '["Lie prone", "Drink 2 litres just before", "Fast for 3 days", "Empty the bladder before the procedure"]'::jsonb, 3, '✔ Empty the bladder before the procedure: This prevents bladder puncture.

Why the other options are wrong:
✘ Drink 2 litres just before: Fills the bladder.
✘ Fast for 3 days: Not needed.
✘ Lie prone: Usually sitting or semi-recumbent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After removal of large volumes of ascitic fluid, the patient is watched for', '["Hypotension and shock from fluid shifts", "Hypertension only", "Improved bowel sounds only", "Weight gain"]'::jsonb, 0, '✔ Hypotension and shock from fluid shifts: Albumin is often given.

Why the other options are wrong:
✘ Hypertension only: Usually hypotension.
✘ Weight gain: Weight falls.
✘ Improved bowel sounds only: Not the main concern.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before thoracentesis (pleural tap), the patient is positioned', '["Trendelenburg", "Supine flat", "Prone", "Sitting up and leaning forward over a table"]'::jsonb, 3, '✔ Sitting up and leaning forward over a table: This widens the spaces between the ribs.

Why the other options are wrong:
✘ Supine flat: Not ideal.
✘ Prone: Not ideal.
✘ Trendelenburg: Not used.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before an IV urogram or CT with contrast, the nurse asks about', '["Hair colour", "Favourite foods only", "Shoe size", "Allergies, especially to iodine contrast, kidney function and metformin use"]'::jsonb, 3, '✔ Allergies, especially to iodine contrast, kidney function and metformin use: Contrast can cause reactions and kidney injury.

Why the other options are wrong:
✘ Favourite foods only: Not relevant.
✘ Shoe size: Not relevant.
✘ Hair colour: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An MRI scan is contraindicated in patients with', '["Anaemia", "Certain metal implants, such as older pacemakers or metal fragments in the eye", "Diabetes", "Plaster casts"]'::jsonb, 1, '✔ Certain metal implants, such as older pacemakers or metal fragments in the eye: The strong magnet can move metal.

Why the other options are wrong:
✘ Plaster casts: Usually fine.
✘ Diabetes: Not a contraindication.
✘ Anaemia: Not a contraindication.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An ECG lead II is commonly used for monitoring because it shows', '["Blood pressure", "Clear P waves and QRS complexes for rhythm analysis", "Oxygen saturation", "Only the T wave"]'::jsonb, 1, '✔ Clear P waves and QRS complexes for rhythm analysis: It follows the heart''s main electrical axis.

Why the other options are wrong:
✘ Only the T wave: Not the reason.
✘ Blood pressure: ECG does not measure BP.
✘ Oxygen saturation: Not ECG.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Atrial fibrillation is recognised on ECG by', '["An irregularly irregular rhythm with no clear P waves", "A flat line", "Very wide bizarre complexes at 200", "Regular rhythm with normal P waves"]'::jsonb, 0, '✔ An irregularly irregular rhythm with no clear P waves: It increases stroke risk; anticoagulation may be needed.

Why the other options are wrong:
✘ Regular rhythm with normal P waves: Sinus rhythm.
✘ A flat line: Asystole.
✘ Very wide bizarre complexes at 200: Ventricular tachycardia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Asystole is treated with', '["Oral aspirin", "CPR and adrenaline; it is not a shockable rhythm", "Defibrillation", "Observation"]'::jsonb, 1, '✔ CPR and adrenaline; it is not a shockable rhythm: Look for reversible causes.

Why the other options are wrong:
✘ Defibrillation: Not shockable.
✘ Oral aspirin: Not treatment.
✘ Observation: Fatal without CPR.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The reversible causes of cardiac arrest (4 Hs and 4 Ts) include', '["Headache, hunger, heat and hiccups", "Hypoxia, hypovolaemia, hypo/hyperkalaemia, hypothermia, tension pneumothorax, tamponade, toxins and thrombosis", "Hair loss and tooth decay", "Hypertension only"]'::jsonb, 1, '✔ Hypoxia, hypovolaemia, hypo/hyperkalaemia, hypothermia, tension pneumothorax, tamponade, toxins and thrombosis: Treating them can restore circulation.

Why the other options are wrong:
✘ Headache, hunger, heat and hiccups: Not the list.
✘ Hair loss and tooth decay: Not the list.
✘ Hypertension only: Not the list.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on an insulin infusion should have blood glucose checked', '["Never", "Only when unconscious", "Hourly or as per protocol", "Once a week"]'::jsonb, 2, '✔ Hourly or as per protocol: The rate is adjusted to readings.

Why the other options are wrong:
✘ Once a week: Too infrequent.
✘ Only when unconscious: Too late.
✘ Never: Monitoring is essential.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Peripheral neuropathy in diabetes makes patients at risk of', '["Hair growth on feet", "Painless foot injuries and ulcers", "Increased foot sensation", "Better wound healing"]'::jsonb, 1, '✔ Painless foot injuries and ulcers: Daily foot inspection is vital.

Why the other options are wrong:
✘ Better wound healing: Healing is impaired.
✘ Increased foot sensation: Sensation is reduced.
✘ Hair growth on feet: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Diabetic retinopathy is detected early by', '["Urine tests only", "Hearing tests", "Measuring blood pressure only", "Regular retinal examination or photography"]'::jsonb, 3, '✔ Regular retinal examination or photography: Laser treatment can prevent blindness.

Why the other options are wrong:
✘ Measuring blood pressure only: Not enough.
✘ Hearing tests: Not relevant.
✘ Urine tests only: Not the eye test.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Microalbuminuria in a diabetic patient is an early sign of', '["Liver failure", "Urinary infection only", "Diabetic kidney disease", "Normal kidneys"]'::jsonb, 2, '✔ Diabetic kidney disease: ACE inhibitors and good control slow progression.

Why the other options are wrong:
✘ Normal kidneys: It is abnormal.
✘ Urinary infection only: Must exclude, but in diabetes suggests nephropathy.
✘ Liver failure: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hyperthyroidism is treated with', '["Levothyroxine", "Insulin", "Iodine-free diet only", "Antithyroid drugs (carbimazole), radioactive iodine or surgery"]'::jsonb, 3, '✔ Antithyroid drugs (carbimazole), radioactive iodine or surgery: Beta blockers control symptoms.

Why the other options are wrong:
✘ Levothyroxine: That treats hypothyroidism.
✘ Insulin: Not relevant.
✘ Iodine-free diet only: Not the treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on carbimazole develops a sore throat and fever. This may indicate', '["Hypothyroidism only", "Normal effect of the drug", "Agranulocytosis, needing urgent blood count and stopping the drug", "Allergy to food"]'::jsonb, 2, '✔ Agranulocytosis, needing urgent blood count and stopping the drug: It is a rare but serious side effect.

Why the other options are wrong:
✘ Normal effect of the drug: Must be investigated.
✘ Hypothyroidism only: Not the concern.
✘ Allergy to food: Not the concern.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hyperparathyroidism causes', '["High calcium with \"bones, stones, groans and psychic moans\"", "Weight gain and cold intolerance", "Low calcium and tetany", "Excess growth"]'::jsonb, 0, '✔ High calcium with "bones, stones, groans and psychic moans": Bone pain, kidney stones, abdominal pain and mood changes.

Why the other options are wrong:
✘ Low calcium and tetany: Hypoparathyroidism.
✘ Weight gain and cold intolerance: Hypothyroidism.
✘ Excess growth: Acromegaly.'),
('GNS 122–320 · Medical-Surgical Nursing', 'SIADH (syndrome of inappropriate ADH) causes', '["High sodium and dilute urine", "Low potassium only", "High glucose", "Water retention with low serum sodium and concentrated urine"]'::jsonb, 3, '✔ Water retention with low serum sodium and concentrated urine: Fluid restriction is the main treatment.

Why the other options are wrong:
✘ High sodium and dilute urine: Diabetes insipidus.
✘ Low potassium only: Not the main feature.
✘ High glucose: Not the feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hepatitis C is mainly transmitted by', '["Coughing", "Mosquitoes", "Food and water", "Blood, such as sharing needles or unsafe injections"]'::jsonb, 3, '✔ Blood, such as sharing needles or unsafe injections: Effective antiviral cures are now available.

Why the other options are wrong:
✘ Food and water: Hepatitis A and E.
✘ Coughing: Not transmitted this way.
✘ Mosquitoes: Not vector-borne.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The HBsAg test detects', '["Hepatitis B surface antigen, showing current infection", "Immunity after vaccination", "HIV antibodies", "Malaria parasites"]'::jsonb, 0, '✔ Hepatitis B surface antigen, showing current infection: Anti-HBs shows immunity.

Why the other options are wrong:
✘ Immunity after vaccination: That is anti-HBs.
✘ HIV antibodies: Different test.
✘ Malaria parasites: Different test.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Systemic lupus erythematosus commonly presents with', '["One painful big toe", "Honey-coloured crusts", "Silvery plaques on the knees", "A butterfly rash on the face, joint pain, fatigue and kidney involvement"]'::jsonb, 3, '✔ A butterfly rash on the face, joint pain, fatigue and kidney involvement: It is autoimmune, commoner in young women.

Why the other options are wrong:
✘ Silvery plaques on the knees: Psoriasis.
✘ Honey-coloured crusts: Impetigo.
✘ One painful big toe: Gout.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Osteoarthritis typically affects', '["Weight-bearing joints such as knees and hips in older people, worse with use", "Only children", "The big toe suddenly at night", "Small hand joints symmetrically with long morning stiffness"]'::jsonb, 0, '✔ Weight-bearing joints such as knees and hips in older people, worse with use: It is degenerative, not autoimmune.

Why the other options are wrong:
✘ Small hand joints symmetrically with long morning stiffness: Rheumatoid arthritis.
✘ Only children: Mostly older adults.
✘ The big toe suddenly at night: Gout.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Septic arthritis is suspected with', '["Mild stiffness in the morning only", "A hot, swollen, very painful joint with fever and inability to move it", "Painless joint swelling for years", "A clicking knee without pain"]'::jsonb, 1, '✔ A hot, swollen, very painful joint with fever and inability to move it: It needs urgent aspiration and antibiotics.

Why the other options are wrong:
✘ Mild stiffness in the morning only: Not septic arthritis.
✘ Painless joint swelling for years: Not typical.
✘ A clicking knee without pain: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Varicose veins are best prevented and managed by', '["Crossing legs for long periods", "Avoiding long periods of standing, leg elevation, exercise and compression stockings", "Tight garters", "Prolonged standing"]'::jsonb, 1, '✔ Avoiding long periods of standing, leg elevation, exercise and compression stockings: Surgery or sclerotherapy for severe cases.

Why the other options are wrong:
✘ Crossing legs for long periods: Worsens.
✘ Tight garters: Worsens.
✘ Prolonged standing: Worsens.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Buerger''s disease (thromboangiitis obliterans) is strongly linked to', '["Swimming", "Smoking", "High fibre diet", "Alcohol only"]'::jsonb, 1, '✔ Smoking: Stopping smoking is essential to save the limbs.

Why the other options are wrong:
✘ Alcohol only: Smoking is the key link.
✘ High fibre diet: Not linked.
✘ Swimming: Not linked.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Raynaud''s phenomenon causes', '["Itchy rash", "Swollen ankles", "Fingers turning white, then blue, then red with cold or stress", "Permanent black fingers always"]'::jsonb, 2, '✔ Fingers turning white, then blue, then red with cold or stress: Keeping warm and avoiding smoking help.

Why the other options are wrong:
✘ Permanent black fingers always: Not typical.
✘ Itchy rash: Not typical.
✘ Swollen ankles: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An aortic dissection typically presents with', '["Itching", "Sudden tearing chest pain radiating to the back, often with unequal arm blood pressures", "Joint pain", "Gradual mild indigestion"]'::jsonb, 1, '✔ Sudden tearing chest pain radiating to the back, often with unequal arm blood pressures: It is a surgical emergency.

Why the other options are wrong:
✘ Gradual mild indigestion: Not typical.
✘ Joint pain: Not typical.
✘ Itching: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pericarditis chest pain is typically', '["Felt only in the legs", "Relieved by lying flat", "Always painless", "Sharp, worse lying flat and on breathing in, and relieved by sitting forward"]'::jsonb, 3, '✔ Sharp, worse lying flat and on breathing in, and relieved by sitting forward: A pericardial friction rub may be heard.

Why the other options are wrong:
✘ Relieved by lying flat: Opposite.
✘ Always painless: Not typical.
✘ Felt only in the legs: Not typical.'),
('Midwifery · Complications of Pregnancy', 'Anaemia in pregnancy is defined by WHO as a haemoglobin below', '["13 g/dl", "5 g/dl only", "11 g/dl", "15 g/dl"]'::jsonb, 2, '✔ 11 g/dl: Below 7 g/dl is severe anaemia.

Why the other options are wrong:
✘ 15 g/dl: Normal.
✘ 13 g/dl: Normal.
✘ 5 g/dl only: That is very severe.'),
('Midwifery · Complications of Pregnancy', 'Malaria in pregnancy is dangerous because it causes', '["Larger babies", "No effects", "Maternal anaemia, miscarriage, low birth weight and stillbirth", "Better placental function"]'::jsonb, 2, '✔ Maternal anaemia, miscarriage, low birth weight and stillbirth: Pregnant women are more susceptible, especially primigravidae.

Why the other options are wrong:
✘ Larger babies: Not typical.
✘ Better placental function: Not typical.
✘ No effects: Many effects.'),
('Midwifery · Complications of Pregnancy', 'Which drug is given monthly as IPTp to prevent malaria in pregnancy?', '["Chloroquine weekly", "Quinine monthly", "Artesunate daily", "Sulfadoxine-pyrimethamine given monthly from 13 weeks"]'::jsonb, 3, '✔ Sulfadoxine-pyrimethamine given monthly from 13 weeks: Given under direct observation at antenatal visits.

Why the other options are wrong:
✘ Chloroquine weekly: No longer used.
✘ Artesunate daily: Used for treatment, not IPTp.
✘ Quinine monthly: Not IPTp.'),
('Midwifery · Complications of Pregnancy', 'Syphilis in pregnancy is treated with', '["Metronidazole", "Chloroquine", "Benzathine penicillin", "Paracetamol only"]'::jsonb, 2, '✔ Benzathine penicillin: It prevents congenital syphilis.

Why the other options are wrong:
✘ Metronidazole: Not effective for syphilis.
✘ Chloroquine: Not effective.
✘ Paracetamol only: Not treatment.'),
('Midwifery · Complications of Pregnancy', 'Heart disease in pregnancy is most dangerous', '["Around 28–32 weeks, in labour, and in the first days after delivery", "Only in the first week of pregnancy", "Never", "Only after 6 months postpartum"]'::jsonb, 0, '✔ Around 28–32 weeks, in labour, and in the first days after delivery: These are times of greatest cardiac load.

Why the other options are wrong:
✘ Only in the first week of pregnancy: Load increases later.
✘ Never: Pregnancy stresses the heart.
✘ Only after 6 months postpartum: Risk is earlier.'),
('Midwifery · Complications of Pregnancy', 'Women with heart disease in labour should', '["Lie flat", "Be nursed propped up, have a short second stage (assisted delivery if needed) and avoid fluid overload", "Push for a long time", "Receive ergometrine routinely"]'::jsonb, 1, '✔ Be nursed propped up, have a short second stage (assisted delivery if needed) and avoid fluid overload: Ergometrine is avoided.

Why the other options are wrong:
✘ Lie flat: Worsens breathing.
✘ Push for a long time: Increases strain.
✘ Receive ergometrine routinely: Can cause pulmonary oedema.'),
('Midwifery · Complications of Pregnancy', 'Rhesus isoimmunisation can cause in the baby', '["Excess red cells only", "Larger healthy babies", "No effect ever", "Haemolytic disease with anaemia, jaundice and hydrops"]'::jsonb, 3, '✔ Haemolytic disease with anaemia, jaundice and hydrops: Anti-D prevents it.

Why the other options are wrong:
✘ Larger healthy babies: Not typical.
✘ Excess red cells only: Not typical.
✘ No effect ever: It can be severe.'),
('Midwifery · Complications of Pregnancy', 'Prolonged pregnancy is pregnancy beyond', '["37 weeks", "28 weeks", "42 completed weeks", "40 weeks exactly"]'::jsonb, 2, '✔ 42 completed weeks: Induction is usually offered from 41 weeks.

Why the other options are wrong:
✘ 37 weeks: That is term.
✘ 28 weeks: Preterm.
✘ 40 weeks exactly: That is the due date.'),
('Midwifery · Complications of Pregnancy', 'Preterm labour is labour before', '["40 weeks", "37 completed weeks", "20 weeks", "42 weeks"]'::jsonb, 1, '✔ 37 completed weeks: Steroids and tocolysis may be used to gain time.

Why the other options are wrong:
✘ 42 weeks: That is post-term.
✘ 40 weeks: Term includes 37–42.
✘ 20 weeks: That is miscarriage.'),
('Midwifery · Complications of Pregnancy', 'Premature rupture of membranes before labour at term is managed by', '["Bath in a river", "Frequent vaginal examinations", "Confirming rupture, excluding infection and cord prolapse, and offering induction or expectant care as per protocol", "Ignoring it for a week"]'::jsonb, 2, '✔ Confirming rupture, excluding infection and cord prolapse, and offering induction or expectant care as per protocol: Avoid unnecessary vaginal examinations.

Why the other options are wrong:
✘ Frequent vaginal examinations: Increase infection.
✘ Ignoring it for a week: Increases infection risk.
✘ Bath in a river: Increases infection.'),
('Midwifery · Complications of Pregnancy', 'Hydatidiform mole may present with', '["A small uterus with low hCG", "No symptoms ever", "Normal fetal heart sounds", "Bleeding, a uterus larger than dates, very high hCG and severe vomiting"]'::jsonb, 3, '✔ Bleeding, a uterus larger than dates, very high hCG and severe vomiting: Evacuation and hCG follow-up are needed.

Why the other options are wrong:
✘ A small uterus with low hCG: Not typical.
✘ Normal fetal heart sounds: No normal fetus.
✘ No symptoms ever: Symptoms are common.'),
('Midwifery · Complications of Pregnancy', 'After molar pregnancy, the woman should avoid pregnancy until', '["She feels well", "It does not matter", "The next day", "hCG levels return to normal and follow-up is complete"]'::jsonb, 3, '✔ hCG levels return to normal and follow-up is complete: Rising hCG suggests choriocarcinoma.

Why the other options are wrong:
✘ The next day: Too soon.
✘ She feels well: Must follow hCG.
✘ It does not matter: Follow-up is essential.'),
('Midwifery · Complications of Pregnancy', 'Gestational hypertension differs from pre-eclampsia because it has', '["Hypertension before 20 weeks", "New hypertension after 20 weeks without proteinuria or organ involvement", "Normal blood pressure", "Proteinuria and fits"]'::jsonb, 1, '✔ New hypertension after 20 weeks without proteinuria or organ involvement: It still needs monitoring as pre-eclampsia may develop.

Why the other options are wrong:
✘ Proteinuria and fits: That is eclampsia.
✘ Hypertension before 20 weeks: Chronic hypertension.
✘ Normal blood pressure: Not hypertension.'),
('Midwifery · Complications of Pregnancy', 'Low-dose aspirin from 12 weeks is given to women at high risk of', '["Twins", "Pre-eclampsia", "Gestational diabetes", "Malaria"]'::jsonb, 1, '✔ Pre-eclampsia: It reduces the risk in high-risk women.

Why the other options are wrong:
✘ Gestational diabetes: Not effective.
✘ Twins: Not relevant.
✘ Malaria: Not relevant.'),
('Midwifery · Professional Practice', 'A midwife must refer a woman to a doctor when', '["The baby cries at birth", "The woman asks for a cup of tea", "There are deviations from normal, such as APH, pre-eclampsia, malpresentation or prolonged labour", "Everything is normal"]'::jsonb, 2, '✔ There are deviations from normal, such as APH, pre-eclampsia, malpresentation or prolonged labour: Midwives manage normal pregnancy and refer abnormal cases.

Why the other options are wrong:
✘ Everything is normal: Midwives manage normal care.
✘ The woman asks for a cup of tea: Not a reason.
✘ The baby cries at birth: Normal.'),
('Midwifery · Professional Practice', 'Midwifery records should be kept because they', '["Are optional", "Are only for billing", "Are legal documents and allow continuity of care", "Can be destroyed after discharge"]'::jsonb, 2, '✔ Are legal documents and allow continuity of care: Many are kept for many years.

Why the other options are wrong:
✘ Are optional: Required.
✘ Can be destroyed after discharge: Must be kept.
✘ Are only for billing: Not their main purpose.'),
('Midwifery · Professional Practice', 'The midwife''s role in the community includes', '["Surgery", "Only hospital deliveries", "Only paperwork", "Antenatal, delivery and postnatal care, family planning, health education and immunisation"]'::jsonb, 3, '✔ Antenatal, delivery and postnatal care, family planning, health education and immunisation: Midwives are key to reducing maternal deaths.

Why the other options are wrong:
✘ Only hospital deliveries: Community work is essential.
✘ Surgery: Not the midwife''s role.
✘ Only paperwork: Not the role.'),
('Midwifery · Professional Practice', 'Respectful maternity care means', '["Shouting at women in labour to push", "Care that maintains dignity, privacy, confidentiality, informed choice and freedom from harm", "Performing procedures without consent", "Refusing companions without reason"]'::jsonb, 1, '✔ Care that maintains dignity, privacy, confidentiality, informed choice and freedom from harm: Disrespect and abuse in childbirth are unacceptable.

Why the other options are wrong:
✘ Shouting at women in labour to push: Abuse.
✘ Refusing companions without reason: Companionship is encouraged.
✘ Performing procedures without consent: Unethical.'),
('Midwifery · Professional Practice', 'A birth companion in labour', '["Improves women''s experience and may reduce interventions", "Increases infection always", "Must be a doctor", "Should always be excluded"]'::jsonb, 0, '✔ Improves women''s experience and may reduce interventions: WHO recommends a companion of the woman''s choice.

Why the other options are wrong:
✘ Should always be excluded: Not recommended.
✘ Increases infection always: Not shown.
✘ Must be a doctor: Any chosen person.'),
('Midwifery · Professional Practice', 'Traditional birth attendants should be encouraged to', '["Refer women to skilled birth attendants and support facility births", "Give oxytocin injections in labour without training", "Manage eclampsia at home", "Perform caesarean sections"]'::jsonb, 0, '✔ Refer women to skilled birth attendants and support facility births: Skilled attendance reduces deaths.

Why the other options are wrong:
✘ Perform caesarean sections: Unsafe.
✘ Give oxytocin injections in labour without training: Unsafe.
✘ Manage eclampsia at home: Unsafe.'),
('Midwifery · Professional Practice', 'Maternal death review (audit) aims to', '["Hide deaths", "Count beds", "Identify avoidable factors and improve care, without blame", "Punish staff"]'::jsonb, 2, '✔ Identify avoidable factors and improve care, without blame: Lessons prevent future deaths.

Why the other options are wrong:
✘ Punish staff: Not the aim.
✘ Hide deaths: Opposite.
✘ Count beds: Not the aim.'),
('Midwifery · Professional Practice', 'The three delays model in maternal death refers to delays in', '["Deciding to seek care, reaching a facility, and receiving adequate care there", "Labour stages only", "Eating, sleeping and working", "Booking, scanning and testing"]'::jsonb, 0, '✔ Deciding to seek care, reaching a facility, and receiving adequate care there: Each can be addressed.

Why the other options are wrong:
✘ Eating, sleeping and working: Not the model.
✘ Booking, scanning and testing: Not the model.
✘ Labour stages only: Not the model.'),
('Midwifery · Family Planning & Reproductive Health', 'The best time to insert a copper IUCD postpartum is', '["Only after 1 year", "At 2 weeks postpartum", "During active labour", "Within 48 hours of delivery, or after 4 weeks"]'::jsonb, 3, '✔ Within 48 hours of delivery, or after 4 weeks: Insertion in between has higher expulsion and perforation risk.

Why the other options are wrong:
✘ At 2 weeks postpartum: Not recommended timing.
✘ Only after 1 year: Not necessary.
✘ During active labour: Not appropriate.'),
('Midwifery · Family Planning & Reproductive Health', 'Signs to report after IUCD insertion include', '["Feeling the strings with a finger", "Slightly heavier periods for a few months", "Mild cramps on the first day", "Missing strings, severe abdominal pain, fever, foul discharge or a missed period"]'::jsonb, 3, '✔ Missing strings, severe abdominal pain, fever, foul discharge or a missed period: These may mean expulsion, infection or pregnancy.

Why the other options are wrong:
✘ Slightly heavier periods for a few months: Common and expected.
✘ Mild cramps on the first day: Common.
✘ Feeling the strings with a finger: Normal check.'),
('Midwifery · Family Planning & Reproductive Health', 'The progestogen-only pill must be taken', '["Only on days of intercourse", "Once a week", "With a 7-day break each month", "At the same time every day without a break, within a narrow window (often 3 hours for older pills)"]'::jsonb, 3, '✔ At the same time every day without a break, within a narrow window (often 3 hours for older pills): Missing by more than the window needs backup.

Why the other options are wrong:
✘ Only on days of intercourse: Not how it works.
✘ With a 7-day break each month: That is some combined pills.
✘ Once a week: Not how it works.'),
('Midwifery · Family Planning & Reproductive Health', 'The female condom', '["Gives no STI protection", "Is reusable for months", "Is inserted into the vagina before intercourse and protects against pregnancy and STIs", "Is worn by men"]'::jsonb, 2, '✔ Is inserted into the vagina before intercourse and protects against pregnancy and STIs: It gives women more control.

Why the other options are wrong:
✘ Is worn by men: That is the male condom.
✘ Is reusable for months: Single use.
✘ Gives no STI protection: It protects.'),
('Midwifery · Family Planning & Reproductive Health', 'Counselling for permanent methods (sterilisation) should stress that', '["It is easily reversible", "It protects against STIs", "Partners must always consent by law", "The method is intended to be permanent, and other methods exist"]'::jsonb, 3, '✔ The method is intended to be permanent, and other methods exist: Regret is commoner in young people.

Why the other options are wrong:
✘ It is easily reversible: Not reliably.
✘ It protects against STIs: It does not.
✘ Partners must always consent by law: The client''s informed choice is central.'),
('Midwifery · Family Planning & Reproductive Health', 'Pelvic inflammatory disease can lead to', '["Larger babies", "Infertility, ectopic pregnancy and chronic pelvic pain", "Twins", "Improved fertility"]'::jsonb, 1, '✔ Infertility, ectopic pregnancy and chronic pelvic pain: Prompt treatment of STIs prevents it.

Why the other options are wrong:
✘ Improved fertility: Opposite.
✘ Twins: Not related.
✘ Larger babies: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Conjunctivitis caused by bacteria typically produces', '["A painless white pupil", "Watery discharge with itching in spring", "Red eye with sticky yellow discharge and lids stuck together in the morning", "Sudden loss of vision with severe pain"]'::jsonb, 2, '✔ Red eye with sticky yellow discharge and lids stuck together in the morning: Antibiotic drops and hygiene help.

Why the other options are wrong:
✘ Watery discharge with itching in spring: Allergic.
✘ Sudden loss of vision with severe pain: Not simple conjunctivitis.
✘ A painless white pupil: Not conjunctivitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A child with a white pupillary reflex (leukocoria) should be referred urgently because it may be', '["Retinoblastoma or congenital cataract", "Normal", "Short-sightedness", "Conjunctivitis"]'::jsonb, 0, '✔ Retinoblastoma or congenital cataract: Early treatment saves sight and life.

Why the other options are wrong:
✘ Normal: Not normal.
✘ Conjunctivitis: Not typical.
✘ Short-sightedness: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Presbyopia is', '["Age-related loss of the ability to focus on near objects", "Short-sightedness in children", "Cataract", "Glaucoma"]'::jsonb, 0, '✔ Age-related loss of the ability to focus on near objects: Reading glasses correct it.

Why the other options are wrong:
✘ Short-sightedness in children: That is myopia.
✘ Cataract: Different.
✘ Glaucoma: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Myopia (short-sightedness) is corrected with', '["No correction", "Convex lenses", "Concave (minus) lenses", "Eye patches"]'::jsonb, 2, '✔ Concave (minus) lenses: Distant objects are blurred.

Why the other options are wrong:
✘ Convex lenses: For hypermetropia.
✘ No correction: Glasses help.
✘ Eye patches: Not correction.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A penetrating eye injury should be managed by', '["Covering the eye with a protective shield without pressure and urgent referral", "Pulling out the object", "Pressing on the eye firmly", "Washing vigorously"]'::jsonb, 0, '✔ Covering the eye with a protective shield without pressure and urgent referral: Do not remove embedded objects.

Why the other options are wrong:
✘ Pulling out the object: May worsen injury.
✘ Pressing on the eye firmly: Can extrude contents.
✘ Washing vigorously: Not for penetrating injury.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Tinnitus means', '["Ringing or buzzing in the ears", "Ear discharge", "Ear pain", "Loss of smell"]'::jsonb, 0, '✔ Ringing or buzzing in the ears: It can be caused by noise, ear disease or drugs such as aspirin or quinine.

Why the other options are wrong:
✘ Ear pain: That is otalgia.
✘ Ear discharge: That is otorrhoea.
✘ Loss of smell: Anosmia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Quinine and high-dose aspirin may cause', '["Tinnitus and hearing loss (cinchonism with quinine)", "Hair growth", "Improved hearing", "Better vision always"]'::jsonb, 0, '✔ Tinnitus and hearing loss (cinchonism with quinine): Report ringing in the ears.

Why the other options are wrong:
✘ Improved hearing: Opposite.
✘ Better vision always: Not true.
✘ Hair growth: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which presentation is typical of chronic suppurative otitis media?', '["Nosebleeds", "Sudden loss of smell", "Itchy dry ear canal only", "Persistent ear discharge through a perforated eardrum and hearing loss"]'::jsonb, 3, '✔ Persistent ear discharge through a perforated eardrum and hearing loss: Dry mopping and antibiotic drops are used.

Why the other options are wrong:
✘ Itchy dry ear canal only: Otitis externa or eczema.
✘ Sudden loss of smell: Not ear.
✘ Nosebleeds: Not ear.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sinusitis may cause', '["Facial pain or pressure, nasal blockage and purulent discharge", "Ankle swelling", "Painful urination", "Chest pain only"]'::jsonb, 0, '✔ Facial pain or pressure, nasal blockage and purulent discharge: Most acute cases are viral.

Why the other options are wrong:
✘ Chest pain only: Not typical.
✘ Ankle swelling: Not typical.
✘ Painful urination: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Peritonsillar abscess (quinsy) presents with', '["Severe sore throat on one side, difficulty opening the mouth (trismus), muffled voice and drooling", "Itchy eyes", "Mild sore throat only", "Painless neck lump for years"]'::jsonb, 0, '✔ Severe sore throat on one side, difficulty opening the mouth (trismus), muffled voice and drooling: It needs drainage and antibiotics.

Why the other options are wrong:
✘ Mild sore throat only: Not quinsy.
✘ Itchy eyes: Not typical.
✘ Painless neck lump for years: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Eczema (atopic dermatitis) is managed with', '["Hot baths with strong soap", "Antibiotics only", "Regular emollients, avoiding irritants such as harsh soaps, and topical steroids for flares", "Scratching to relieve itch"]'::jsonb, 2, '✔ Regular emollients, avoiding irritants such as harsh soaps, and topical steroids for flares: It is linked to asthma and hay fever.

Why the other options are wrong:
✘ Hot baths with strong soap: Worsens.
✘ Antibiotics only: Not main treatment.
✘ Scratching to relieve itch: Damages skin.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Urticaria (hives) is', '["Permanent scars", "Itchy raised wheals that come and go, often allergic", "Silvery plaques", "Burrows"]'::jsonb, 1, '✔ Itchy raised wheals that come and go, often allergic: Antihistamines help; watch for swelling of lips or breathing difficulty.

Why the other options are wrong:
✘ Permanent scars: Not typical.
✘ Silvery plaques: Psoriasis.
✘ Burrows: Scabies.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Acne vulgaris is caused by', '["Eating vegetables", "Blocked hair follicles with sebum, bacteria and inflammation, influenced by hormones", "Viral infection", "Poor hygiene only"]'::jsonb, 1, '✔ Blocked hair follicles with sebum, bacteria and inflammation, influenced by hormones: Not caused by dirt.

Why the other options are wrong:
✘ Poor hygiene only: Not the main cause.
✘ Eating vegetables: Not the cause.
✘ Viral infection: Not the cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Vitiligo is', '["Burns", "Loss of skin pigment in patches due to destruction of melanocytes", "Leprosy always", "A contagious fungal infection"]'::jsonb, 1, '✔ Loss of skin pigment in patches due to destruction of melanocytes: It is not infectious.

Why the other options are wrong:
✘ A contagious fungal infection: Not infectious.
✘ Burns: Different.
✘ Leprosy always: Different condition.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pediculosis capitis is infestation of the scalp with', '["Head lice", "Fleas", "Ringworm", "Scabies mites"]'::jsonb, 0, '✔ Head lice: Treat with a pediculicide and fine-tooth combing; check contacts.

Why the other options are wrong:
✘ Scabies mites: Different.
✘ Fleas: Different.
✘ Ringworm: That is fungal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cellulitis is', '["A viral rash", "A pressure ulcer", "A bacterial infection of the skin and subcutaneous tissue, red, hot, swollen and tender", "Normal bruising"]'::jsonb, 2, '✔ A bacterial infection of the skin and subcutaneous tissue, red, hot, swollen and tender: Mark the edge to monitor spread; antibiotics are needed.

Why the other options are wrong:
✘ A viral rash: Not cellulitis.
✘ A pressure ulcer: Different.
✘ Normal bruising: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Keloids are', '["Overgrown raised scars extending beyond the original wound", "Moles", "Infections", "Normal flat scars"]'::jsonb, 0, '✔ Overgrown raised scars extending beyond the original wound: Common in people of African descent.

Why the other options are wrong:
✘ Normal flat scars: Not keloids.
✘ Infections: Not infections.
✘ Moles: Not moles.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Malignant melanoma is suspected using the ABCDE rule, meaning', '["Asymmetry, Border irregularity, Colour variation, Diameter over 6 mm and Evolving", "Age, Blood, Cough, Diet, Eyes", "Airway, Breathing, Circulation, Disability, Exposure", "Allergy, Bites, Cuts, Dust, Exercise"]'::jsonb, 0, '✔ Asymmetry, Border irregularity, Colour variation, Diameter over 6 mm and Evolving: In Africans it often appears on soles and palms.

Why the other options are wrong:
✘ Airway, Breathing, Circulation, Disability, Exposure: That is emergency assessment.
✘ Age, Blood, Cough, Diet, Eyes: Not the rule.
✘ Allergy, Bites, Cuts, Dust, Exercise: Not the rule.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Kaposi''s sarcoma is associated with', '["Vitamin C deficiency", "Sunburn", "Diabetes only", "HIV infection and human herpesvirus 8"]'::jsonb, 3, '✔ HIV infection and human herpesvirus 8: It causes purple skin and mucosal lesions.

Why the other options are wrong:
✘ Vitamin C deficiency: Not associated.
✘ Diabetes only: Not associated.
✘ Sunburn: Not associated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cancer staging (e.g. TNM) describes', '["The patient''s blood group", "Only the patient''s age", "The cost of treatment", "Tumour size, lymph node involvement and distant metastasis"]'::jsonb, 3, '✔ Tumour size, lymph node involvement and distant metastasis: It guides treatment and prognosis.

Why the other options are wrong:
✘ Only the patient''s age: Not staging.
✘ The patient''s blood group: Not staging.
✘ The cost of treatment: Not staging.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Alopecia from chemotherapy is', '["Usually temporary, with hair regrowing after treatment", "Always permanent", "Prevented by antibiotics", "A sign the drug failed"]'::jsonb, 0, '✔ Usually temporary, with hair regrowing after treatment: Patients are prepared beforehand.

Why the other options are wrong:
✘ Always permanent: Usually not.
✘ Prevented by antibiotics: Not true.
✘ A sign the drug failed: Not true.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mucositis from chemotherapy is helped by', '["Stopping fluids", "Spicy foods", "Regular gentle mouth care with soft brush and bland rinses, analgesia and soft foods", "Alcohol mouthwash"]'::jsonb, 2, '✔ Regular gentle mouth care with soft brush and bland rinses, analgesia and soft foods: It increases infection risk.

Why the other options are wrong:
✘ Alcohol mouthwash: Irritating.
✘ Spicy foods: Irritating.
✘ Stopping fluids: Worsens.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Tumour lysis syndrome during cancer treatment causes', '["High potassium, phosphate and uric acid with kidney injury", "No metabolic changes", "Low potassium only", "Improved kidney function"]'::jsonb, 0, '✔ High potassium, phosphate and uric acid with kidney injury: Hydration and allopurinol help prevent it.

Why the other options are wrong:
✘ Low potassium only: Not typical.
✘ Improved kidney function: Not typical.
✘ No metabolic changes: Not true.'),
('GNS 111–221 · Foundation of Nursing', 'Rehabilitation aims to', '["Help a person reach the highest possible level of function and independence", "Replace all treatment", "Keep patients in bed until discharge", "Start only years after illness"]'::jsonb, 0, '✔ Help a person reach the highest possible level of function and independence: It begins as early as possible.

Why the other options are wrong:
✘ Keep patients in bed until discharge: Not the aim.
✘ Replace all treatment: Complements it.
✘ Start only years after illness: Starts early.'),
('GNS 111–221 · Foundation of Nursing', 'The multidisciplinary rehabilitation team may include', '["Only the surgeon", "Nurses, doctors, physiotherapists, occupational therapists, speech therapists and social workers", "Only the hospital cleaner", "Only relatives"]'::jsonb, 1, '✔ Nurses, doctors, physiotherapists, occupational therapists, speech therapists and social workers: Each brings different skills.

Why the other options are wrong:
✘ Only the surgeon: Not a team.
✘ Only relatives: Not the team.
✘ Only the hospital cleaner: Not the team.'),
('GNS 111–221 · Foundation of Nursing', 'Occupational therapy focuses on', '["Helping patients perform daily activities such as dressing, cooking and work", "Performing surgery", "Prescribing drugs", "Taking X-rays"]'::jsonb, 0, '✔ Helping patients perform daily activities such as dressing, cooking and work: Aids and adaptations may be provided.

Why the other options are wrong:
✘ Prescribing drugs: Not OT.
✘ Performing surgery: Not OT.
✘ Taking X-rays: Not OT.'),
('GNS 111–221 · Foundation of Nursing', 'Activities of daily living include', '["Taking an examination", "Watching television only", "Washing, dressing, eating, toileting and mobility", "Driving a lorry"]'::jsonb, 2, '✔ Washing, dressing, eating, toileting and mobility: Assessment tools such as the Barthel index measure them.

Why the other options are wrong:
✘ Watching television only: Not the definition.
✘ Taking an examination: Not ADLs.
✘ Driving a lorry: Not basic ADLs.'),
('GNS 111–221 · Foundation of Nursing', 'A walking frame is suitable for a patient who', '["Is unconscious", "Cannot bear weight at all", "Needs more support and balance than a stick provides", "Has no mobility problems"]'::jsonb, 2, '✔ Needs more support and balance than a stick provides: The frame is moved forward, then the weaker leg, then the stronger leg.

Why the other options are wrong:
✘ Has no mobility problems: Not needed.
✘ Cannot bear weight at all: Wheelchair needed.
✘ Is unconscious: Not applicable.'),
('GNS 111–221 · Foundation of Nursing', 'When walking with a stick after a leg injury, the stick is held', '["In the hand opposite the affected leg", "In the hand on the same side as the injury", "Under the armpit", "In both hands"]'::jsonb, 0, '✔ In the hand opposite the affected leg: The stick and affected leg move together.

Why the other options are wrong:
✘ In the hand on the same side as the injury: Less stable.
✘ Under the armpit: Not used this way.
✘ In both hands: Not used this way.'),
('GNS 111–221 · Foundation of Nursing', 'Transferring a patient from bed to wheelchair is made safer by', '["Placing the chair far away", "Locking the wheelchair brakes and placing it close to the bed at an angle", "Leaving brakes off", "Lifting the patient alone by the arms"]'::jsonb, 1, '✔ Locking the wheelchair brakes and placing it close to the bed at an angle: Assess the patient''s ability first.

Why the other options are wrong:
✘ Leaving brakes off: Chair may roll.
✘ Placing the chair far away: Unsafe.
✘ Lifting the patient alone by the arms: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Central cyanosis is best seen on the', '["Soles only", "Tongue and lips", "Fingers only", "Hair"]'::jsonb, 1, '✔ Tongue and lips: It indicates low arterial oxygen; peripheral cyanosis affects only fingers and toes.

Why the other options are wrong:
✘ Fingers only: That is peripheral cyanosis.
✘ Hair: Not a site.
✘ Soles only: Not the best site.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Finger clubbing may be seen in', '["Acute sprain", "Simple asthma", "Common cold", "Lung cancer, bronchiectasis, lung abscess and cyanotic heart disease"]'::jsonb, 3, '✔ Lung cancer, bronchiectasis, lung abscess and cyanotic heart disease: It is not seen in simple asthma.

Why the other options are wrong:
✘ Simple asthma: Not typical.
✘ Common cold: Not typical.
✘ Acute sprain: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Stridor is', '["A harsh high-pitched sound on breathing in, from upper airway narrowing", "A wheeze on breathing out from small airways", "A normal breath sound", "A heart murmur"]'::jsonb, 0, '✔ A harsh high-pitched sound on breathing in, from upper airway narrowing: It is an emergency sign.

Why the other options are wrong:
✘ A wheeze on breathing out from small airways: That is wheeze.
✘ A normal breath sound: Abnormal.
✘ A heart murmur: Not respiratory.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mantoux test induration of 10 mm or more in an HIV-negative adult usually indicates', '["Allergy to penicillin", "Active TB always", "No TB exposure ever", "TB infection (latent or active)"]'::jsonb, 3, '✔ TB infection (latent or active): It does not distinguish latent from active disease.

Why the other options are wrong:
✘ No TB exposure ever: Not the meaning.
✘ Allergy to penicillin: Unrelated.
✘ Active TB always: Further tests are needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'DOTS in tuberculosis control stands for', '["Daily Oral Tablets Sometimes", "Doctor Only Treats Sickness", "Drugs Over The Shelf", "Directly Observed Treatment, Short-course"]'::jsonb, 3, '✔ Directly Observed Treatment, Short-course: A health worker or supporter watches doses being taken.

Why the other options are wrong:
✘ Daily Oral Tablets Sometimes: Not the meaning.
✘ Doctor Only Treats Sickness: Not the meaning.
✘ Drugs Over The Shelf: Not the meaning.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Multidrug-resistant TB is resistant to at least', '["Paracetamol", "Ethambutol only", "Isoniazid and rifampicin", "Streptomycin only"]'::jsonb, 2, '✔ Isoniazid and rifampicin: It needs longer, specialist treatment.

Why the other options are wrong:
✘ Paracetamol: Not an anti-TB drug.
✘ Ethambutol only: Not the definition.
✘ Streptomycin only: Not the definition.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Occupational asthma may be suspected when symptoms', '["Occur only in childhood", "Improve on days away from work and worsen on return", "Are caused by infection only", "Are the same every day regardless of work"]'::jsonb, 1, '✔ Improve on days away from work and worsen on return: Early removal from exposure improves outcome.

Why the other options are wrong:
✘ Are the same every day regardless of work: Less suggestive.
✘ Occur only in childhood: Not occupational.
✘ Are caused by infection only: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Obstructive sleep apnoea is suggested by', '["Loud snoring, witnessed pauses in breathing and daytime sleepiness, often with obesity", "Itchy skin", "Diarrhoea", "Insomnia with no snoring"]'::jsonb, 0, '✔ Loud snoring, witnessed pauses in breathing and daytime sleepiness, often with obesity: CPAP treats it.

Why the other options are wrong:
✘ Insomnia with no snoring: Not typical.
✘ Itchy skin: Unrelated.
✘ Diarrhoea: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Dysentery differs from watery diarrhoea because it has', '["No blood ever", "Constipation only", "Green vomit", "Blood and mucus in the stool, often with fever and cramps"]'::jsonb, 3, '✔ Blood and mucus in the stool, often with fever and cramps: Caused by Shigella or Entamoeba.

Why the other options are wrong:
✘ No blood ever: That is watery diarrhoea.
✘ Constipation only: Not dysentery.
✘ Green vomit: Not the definition.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Typhoid fever may lead to', '["Kidney stones", "Skin cancer", "Hearing loss mainly", "Intestinal perforation, usually in the ileum, in the second or third week"]'::jsonb, 3, '✔ Intestinal perforation, usually in the ileum, in the second or third week: Sudden abdominal pain and shock need surgery.

Why the other options are wrong:
✘ Skin cancer: Not related.
✘ Hearing loss mainly: Not the main complication.
✘ Kidney stones: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The typical fever pattern of untreated typhoid is', '["Fever only at night with sweating", "A stepwise rise over the first week with relative bradycardia", "No fever", "A sudden spike that ends in an hour"]'::jsonb, 1, '✔ A stepwise rise over the first week with relative bradycardia: Blood culture in week 1 is most useful.

Why the other options are wrong:
✘ A sudden spike that ends in an hour: Not typical.
✘ No fever: Fever is typical.
✘ Fever only at night with sweating: Suggests TB or other causes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hiatus hernia is', '["Hernia at the umbilicus", "Hernia in the groin", "Hernia through a scar", "Part of the stomach slipping up through the diaphragm into the chest"]'::jsonb, 3, '✔ Part of the stomach slipping up through the diaphragm into the chest: It causes reflux symptoms.

Why the other options are wrong:
✘ Hernia in the groin: Inguinal.
✘ Hernia at the umbilicus: Umbilical.
✘ Hernia through a scar: Incisional.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An inguinal hernia that becomes tender, red and irreducible with vomiting suggests', '["Kidney stones", "Indigestion", "Normal hernia behaviour", "Strangulation or obstruction, needing urgent surgery"]'::jsonb, 3, '✔ Strangulation or obstruction, needing urgent surgery: Delay risks bowel death.

Why the other options are wrong:
✘ Normal hernia behaviour: Not normal.
✘ Indigestion: Not consistent.
✘ Kidney stones: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a newly formed ileostomy needs teaching to', '["Avoid emptying the bag", "Expect formed stools immediately", "Restrict fluids", "Drink extra fluids and salt, and empty the bag regularly"]'::jsonb, 3, '✔ Drink extra fluids and salt, and empty the bag regularly: Ileostomy output is liquid and high-volume.

Why the other options are wrong:
✘ Restrict fluids: Risks dehydration.
✘ Avoid emptying the bag: Leaks and skin damage.
✘ Expect formed stools immediately: Output is liquid.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Peritonitis is shown by', '["Itchy abdomen", "Severe abdominal pain, guarding, rebound tenderness, a rigid abdomen and fever", "Soft painless abdomen", "Normal bowel sounds with mild pain"]'::jsonb, 1, '✔ Severe abdominal pain, guarding, rebound tenderness, a rigid abdomen and fever: It is a surgical emergency.

Why the other options are wrong:
✘ Soft painless abdomen: Not peritonitis.
✘ Normal bowel sounds with mild pain: Not typical.
✘ Itchy abdomen: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Aphasia in which the patient understands but cannot produce fluent speech is', '["Expressive (Broca''s) aphasia", "Dysarthria", "Deafness", "Receptive (Wernicke''s) aphasia"]'::jsonb, 0, '✔ Expressive (Broca''s) aphasia: Speech is slow and effortful.

Why the other options are wrong:
✘ Receptive (Wernicke''s) aphasia: Fluent but meaningless speech with poor understanding.
✘ Dysarthria: Muscle weakness affecting articulation.
✘ Deafness: Hearing loss.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hemiplegia means', '["Paralysis of both legs", "Paralysis of all four limbs", "Paralysis of one limb only", "Paralysis of one side of the body"]'::jsonb, 3, '✔ Paralysis of one side of the body: Common after stroke.

Why the other options are wrong:
✘ Paralysis of all four limbs: Quadriplegia.
✘ Paralysis of both legs: Paraplegia.
✘ Paralysis of one limb only: Monoplegia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A transient ischaemic attack (TIA) is', '["Normal ageing", "Stroke-like symptoms that resolve fully within 24 hours (often within an hour)", "A migraine always", "A permanent stroke"]'::jsonb, 1, '✔ Stroke-like symptoms that resolve fully within 24 hours (often within an hour): It is a warning of future stroke and needs urgent assessment.

Why the other options are wrong:
✘ A permanent stroke: Symptoms resolve.
✘ A migraine always: Different.
✘ Normal ageing: Not normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with stroke and one-sided neglect should have', '["Items and approach placed to encourage attention to the neglected side, with safety measures", "Restraint", "No attention to the problem", "Everything placed only on the neglected side without teaching"]'::jsonb, 0, '✔ Items and approach placed to encourage attention to the neglected side, with safety measures: Teach scanning to the affected side.

Why the other options are wrong:
✘ Everything placed only on the neglected side without teaching: Can leave needs unmet.
✘ No attention to the problem: Unsafe.
✘ Restraint: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which statement correctly defines status epilepticus?', '["Fainting", "Sleepwalking", "A seizure lasting more than 5 minutes, or repeated seizures without recovery in between", "A single brief seizure"]'::jsonb, 2, '✔ A seizure lasting more than 5 minutes, or repeated seizures without recovery in between: It is a medical emergency.

Why the other options are wrong:
✘ A single brief seizure: Not status.
✘ Fainting: Different.
✘ Sleepwalking: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Migraine is typically', '["A constant band-like pressure only", "Headache with fever and neck stiffness", "A sudden worst-ever headache", "A recurrent one-sided throbbing headache with nausea and sensitivity to light, sometimes with aura"]'::jsonb, 3, '✔ A recurrent one-sided throbbing headache with nausea and sensitivity to light, sometimes with aura: Triggers include stress and lack of sleep.

Why the other options are wrong:
✘ A sudden worst-ever headache: Suggests subarachnoid haemorrhage.
✘ A constant band-like pressure only: Tension headache.
✘ Headache with fever and neck stiffness: Suggests meningitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A sudden "thunderclap" worst-ever headache suggests', '["Subarachnoid haemorrhage", "Sinusitis", "Tension headache", "Eye strain"]'::jsonb, 0, '✔ Subarachnoid haemorrhage: Urgent CT is needed.

Why the other options are wrong:
✘ Tension headache: Gradual.
✘ Sinusitis: Gradual.
✘ Eye strain: Gradual.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Multiple sclerosis is a disease of', '["The kidneys", "Demyelination in the brain and spinal cord", "The liver", "The peripheral muscles only"]'::jsonb, 1, '✔ Demyelination in the brain and spinal cord: Symptoms come and go, such as visual loss and weakness.

Why the other options are wrong:
✘ The peripheral muscles only: Not the site.
✘ The liver: Not related.
✘ The kidneys: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Spinal anaesthesia is given into the', '["Muscle of the back", "Subarachnoid space containing CSF", "Vein", "Epidural space"]'::jsonb, 1, '✔ Subarachnoid space containing CSF: An epidural is given into the epidural space outside the dura.

Why the other options are wrong:
✘ Epidural space: That is an epidural.
✘ Muscle of the back: Not spinal anaesthesia.
✘ Vein: Not spinal anaesthesia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Peritoneal signs after a road accident with a falling blood pressure suggest', '["Anxiety only", "Intra-abdominal bleeding, often from the spleen or liver", "Constipation", "Simple bruising only"]'::jsonb, 1, '✔ Intra-abdominal bleeding, often from the spleen or liver: Urgent surgical review and resuscitation are needed.

Why the other options are wrong:
✘ Simple bruising only: Must exclude bleeding.
✘ Constipation: Not consistent.
✘ Anxiety only: Not consistent.'),
('GST 110–321 · General Studies', 'A research problem statement should', '["Clearly describe the issue, its importance and the gap in knowledge the study will address", "Be vague", "Give the results", "Be a list of references"]'::jsonb, 0, '✔ Clearly describe the issue, its importance and the gap in knowledge the study will address: It guides the objectives.

Why the other options are wrong:
✘ Be a list of references: Not a problem statement.
✘ Give the results: Results come later.
✘ Be vague: Must be clear.'),
('GST 110–321 · General Studies', 'Research objectives should be', '["Vague hopes", "Specific, measurable and achievable within the study", "Unrelated to the problem", "Written after data collection only"]'::jsonb, 1, '✔ Specific, measurable and achievable within the study: They guide data collection.

Why the other options are wrong:
✘ Vague hopes: Not useful.
✘ Unrelated to the problem: Must link.
✘ Written after data collection only: Set before.'),
('GST 110–321 · General Studies', 'A questionnaire is a tool for', '["Sterilising equipment", "Measuring temperature", "Collecting data through written questions", "Treating patients"]'::jsonb, 2, '✔ Collecting data through written questions: It should be clear and pretested.

Why the other options are wrong:
✘ Treating patients: Not a treatment.
✘ Measuring temperature: Not a questionnaire.
✘ Sterilising equipment: Not relevant.'),
('GST 110–321 · General Studies', 'A pilot study is done to', '["Test the methods and tools on a small scale before the main study", "Publish results immediately", "Replace the main study", "Train pilots"]'::jsonb, 0, '✔ Test the methods and tools on a small scale before the main study: It reveals problems early.

Why the other options are wrong:
✘ Replace the main study: Not its purpose.
✘ Train pilots: Not the meaning.
✘ Publish results immediately: Not its purpose.'),
('GST 110–321 · General Studies', 'Plagiarism is', '["Citing sources correctly", "Summarising with a reference", "Presenting someone else''s work or ideas as your own without acknowledgement", "Writing your own ideas"]'::jsonb, 2, '✔ Presenting someone else''s work or ideas as your own without acknowledgement: It is academic misconduct.

Why the other options are wrong:
✘ Citing sources correctly: Not plagiarism.
✘ Summarising with a reference: Not plagiarism.
✘ Writing your own ideas: Not plagiarism.'),
('GST 110–321 · General Studies', 'The abstract of a research report is', '["The title only", "The full list of references", "The raw data", "A short summary of the purpose, methods, results and conclusion"]'::jsonb, 3, '✔ A short summary of the purpose, methods, results and conclusion: Readers use it to decide whether to read the full report.

Why the other options are wrong:
✘ The full list of references: Not the abstract.
✘ The raw data: Not the abstract.
✘ The title only: Not the abstract.'),
('GST 110–321 · General Studies', 'Data analysis that describes data with means, percentages and tables is', '["Sampling", "Qualitative coding", "Inferential statistics", "Descriptive statistics"]'::jsonb, 3, '✔ Descriptive statistics: Inferential statistics test hypotheses about populations.

Why the other options are wrong:
✘ Inferential statistics: Different.
✘ Qualitative coding: For qualitative data.
✘ Sampling: Different stage.'),
('GST 110–321 · General Studies', 'The dissemination of research findings means', '["Keeping results secret", "Destroying the data", "Sharing results through reports, presentations and publications so they can inform practice", "Collecting more data"]'::jsonb, 2, '✔ Sharing results through reports, presentations and publications so they can inform practice: Unpublished findings cannot change care.

Why the other options are wrong:
✘ Destroying the data: Not dissemination.
✘ Keeping results secret: Opposite.
✘ Collecting more data: Different stage.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 3 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 3 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 3 (Dec 2026)'
 group by programme order by programme;

commit;
