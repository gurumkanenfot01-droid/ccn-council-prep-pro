-- General Nursing practice bank 6: nutrition and diet therapy, child development, first aid and emergencies, microbiology and emerging infections, management and ethics, midwifery drugs and professional practice, mental health, bones and joints, foundation, pharmacology, community, anatomy and general studies
-- (161 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 4
--   GNS 111–221 · Foundation of Nursing: 10
--   GNS 112/227 · Nutrition & Dietetics: 20
--   GNS 122–320 · Medical-Surgical Nursing: 10
--   GNS 123–313 · Primary Health Care & Community Health: 3
--   GNS 124 · Microbiology & Infection Control: 10
--   GNS 125–223 · Pharmacology: 8
--   GNS 312/321 · Child Health: 16
--   GNS 314 · Mental Health Nursing: 13
--   GNS 315 · Emergency & Disaster Nursing: 15
--   GST 110–321 · General Studies: 14
--   GST 310 · Management, Ethics & Professional Practice: 13
--   Midwifery · Antenatal Care: 8
--   Midwifery · Care of the Newborn: 5
--   Midwifery · Drugs in Midwifery: 9
--   Midwifery · Professional Practice: 3
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 112/227 · Nutrition & Dietetics', 'A balanced diet is one that', '["Provides all nutrients in the right amounts and proportions for the person''s needs", "Contains only protein", "Excludes all fats", "Is expensive"]'::jsonb, 0, '✔ Provides all nutrients in the right amounts and proportions for the person''s needs: It includes carbohydrates, proteins, fats, vitamins, minerals, fibre and water.

Why the other options are wrong:
✘ Contains only protein: Not balanced.
✘ Is expensive: Cost does not define balance.
✘ Excludes all fats: Some fat is essential.'),
('GNS 112/227 · Nutrition & Dietetics', 'The food group that mainly provides energy in the Nigerian diet is', '["Carbohydrate staples such as yam, cassava, rice and maize", "Vegetables only", "Fruits only", "Water"]'::jsonb, 0, '✔ Carbohydrate staples such as yam, cassava, rice and maize: These are the main energy sources.

Why the other options are wrong:
✘ Vegetables only: Mainly vitamins and fibre.
✘ Fruits only: Mainly vitamins.
✘ Water: No energy.'),
('GNS 112/227 · Nutrition & Dietetics', 'Garri made from cassava is low in', '["Carbohydrate", "Protein", "Starch", "Energy"]'::jsonb, 1, '✔ Protein: It should be eaten with protein foods such as beans, fish or soup with meat.

Why the other options are wrong:
✘ Carbohydrate: It is high in carbohydrate.
✘ Energy: It provides energy.
✘ Starch: It is mostly starch.'),
('GNS 112/227 · Nutrition & Dietetics', 'Improperly processed cassava can cause cyanide poisoning, which is prevented by', '["Freezing it", "Proper soaking, fermentation and cooking", "Adding salt only", "Eating it raw"]'::jsonb, 1, '✔ Proper soaking, fermentation and cooking: These remove cyanogenic compounds.

Why the other options are wrong:
✘ Eating it raw: Increases risk.
✘ Adding salt only: Not effective.
✘ Freezing it: Not effective.'),
('GNS 112/227 · Nutrition & Dietetics', 'Aflatoxin contamination of groundnuts and maize is prevented by', '["Adding sugar", "Eating mouldy grain", "Drying crops well and storing them in dry conditions", "Storing them damp"]'::jsonb, 2, '✔ Drying crops well and storing them in dry conditions: Aflatoxin causes liver cancer.

Why the other options are wrong:
✘ Storing them damp: Encourages mould.
✘ Eating mouldy grain: Harmful.
✘ Adding sugar: Not effective.'),
('GNS 112/227 · Nutrition & Dietetics', 'The best way to preserve vitamins when cooking vegetables is to', '["Leave them cut in the sun", "Cook briefly in a little water and avoid overcooking", "Add baking soda", "Boil for a long time and throw away the water"]'::jsonb, 1, '✔ Cook briefly in a little water and avoid overcooking: Vitamin C and B vitamins are lost with heat and water.

Why the other options are wrong:
✘ Boil for a long time and throw away the water: Destroys vitamins.
✘ Leave them cut in the sun: Destroys vitamins.
✘ Add baking soda: Destroys some vitamins.'),
('GNS 112/227 · Nutrition & Dietetics', 'Vitamin E deficiency is rare but may cause', '["Night blindness", "Haemolysis in preterm infants and nerve damage", "Rickets", "Scurvy"]'::jsonb, 1, '✔ Haemolysis in preterm infants and nerve damage: It is an antioxidant.

Why the other options are wrong:
✘ Night blindness: Vitamin A.
✘ Rickets: Vitamin D.
✘ Scurvy: Vitamin C.'),
('GNS 112/227 · Nutrition & Dietetics', 'Fluoride in appropriate amounts', '["Strengthens tooth enamel and prevents dental caries", "Causes anaemia", "Causes scurvy", "Prevents goitre"]'::jsonb, 0, '✔ Strengthens tooth enamel and prevents dental caries: Excess causes dental fluorosis.

Why the other options are wrong:
✘ Causes anaemia: Not true.
✘ Prevents goitre: That is iodine.
✘ Causes scurvy: Not true.'),
('GNS 112/227 · Nutrition & Dietetics', 'Calcium needs are especially high in', '["Childhood, adolescence, pregnancy and lactation", "Never", "Only old age", "Only in men"]'::jsonb, 0, '✔ Childhood, adolescence, pregnancy and lactation: Bones are growing or calcium is being transferred.

Why the other options are wrong:
✘ Only old age: Not only.
✘ Never: Calcium is essential.
✘ Only in men: Not only.'),
('GNS 112/227 · Nutrition & Dietetics', 'A therapeutic diet differs from a normal diet because it', '["Is the same for everyone", "Has no nutrients", "Is modified to treat or manage a disease, such as low-salt or diabetic diets", "Is always liquid"]'::jsonb, 2, '✔ Is modified to treat or manage a disease, such as low-salt or diabetic diets: It is prescribed.

Why the other options are wrong:
✘ Has no nutrients: Not true.
✘ Is always liquid: Not always.
✘ Is the same for everyone: It is individual.'),
('GNS 112/227 · Nutrition & Dietetics', 'A soft diet is suitable for patients who', '["Are nil by mouth", "Have difficulty chewing or are recovering from surgery", "Need parenteral nutrition", "Have no problems eating"]'::jsonb, 1, '✔ Have difficulty chewing or are recovering from surgery: Foods are easy to chew and digest.

Why the other options are wrong:
✘ Have no problems eating: Normal diet.
✘ Are nil by mouth: No food.
✘ Need parenteral nutrition: Not oral.'),
('GNS 112/227 · Nutrition & Dietetics', 'A high-protein diet is indicated for', '["Kidney failure not on dialysis", "Advanced liver failure without caution", "Gout always", "Burns, wound healing and malnutrition (if kidneys are normal)"]'::jsonb, 3, '✔ Burns, wound healing and malnutrition (if kidneys are normal): Protein builds and repairs tissue.

Why the other options are wrong:
✘ Advanced liver failure without caution: Protein may need care.
✘ Kidney failure not on dialysis: Protein is limited.
✘ Gout always: Not indicated.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with gallstones is usually advised to', '["Eat more fried food", "Drink only oil", "Limit fatty and fried foods", "Fast for a week"]'::jsonb, 2, '✔ Limit fatty and fried foods: Fat stimulates gallbladder contraction and pain.

Why the other options are wrong:
✘ Eat more fried food: Worsens pain.
✘ Fast for a week: Not advised.
✘ Drink only oil: Harmful.'),
('GNS 112/227 · Nutrition & Dietetics', 'Parenteral nutrition is given', '["Into the muscle", "By mouth", "Into a vein, usually a central line, when the gut cannot be used", "Into the stomach"]'::jsonb, 2, '✔ Into a vein, usually a central line, when the gut cannot be used: It needs strict asepsis and glucose monitoring.

Why the other options are wrong:
✘ Into the stomach: That is enteral.
✘ By mouth: That is oral.
✘ Into the muscle: Not used.'),
('GNS 112/227 · Nutrition & Dietetics', 'A complication of total parenteral nutrition is', '["Line infection and hyperglycaemia", "Low glucose always", "Improved bowel function", "Weight loss always"]'::jsonb, 0, '✔ Line infection and hyperglycaemia: Asepsis and glucose checks are essential.

Why the other options are wrong:
✘ Weight loss always: Not typical.
✘ Improved bowel function: Not typical.
✘ Low glucose always: Usually high.'),
('GNS 112/227 · Nutrition & Dietetics', 'Breast milk is preferred over formula because it', '["Is harder to digest", "Contains antibodies, is always at the right temperature, is clean and free", "Causes more diarrhoea", "Has fewer nutrients"]'::jsonb, 1, '✔ Contains antibodies, is always at the right temperature, is clean and free: It reduces infection and death.

Why the other options are wrong:
✘ Has fewer nutrients: It is complete.
✘ Is harder to digest: It is easier.
✘ Causes more diarrhoea: It protects against diarrhoea.'),
('GNS 112/227 · Nutrition & Dietetics', 'If formula feeding is necessary, the formula must be', '["Prepared with boiled cooled water, the correct measure of powder, and clean utensils, and fed by cup", "Diluted with extra water to last longer", "Stored at room temperature for a day after mixing", "Made with unboiled water"]'::jsonb, 0, '✔ Prepared with boiled cooled water, the correct measure of powder, and clean utensils, and fed by cup: Wrong dilution causes malnutrition or dehydration.

Why the other options are wrong:
✘ Diluted with extra water to last longer: Causes malnutrition.
✘ Made with unboiled water: Infection risk.
✘ Stored at room temperature for a day after mixing: Bacterial growth.'),
('GNS 112/227 · Nutrition & Dietetics', 'Obesity increases the risk of', '["Scurvy", "Type 2 diabetes, hypertension, heart disease, osteoarthritis and some cancers", "Rickets", "Only underweight problems"]'::jsonb, 1, '✔ Type 2 diabetes, hypertension, heart disease, osteoarthritis and some cancers: Weight loss reduces risks.

Why the other options are wrong:
✘ Only underweight problems: Not true.
✘ Rickets: Not related.
✘ Scurvy: Not related.'),
('GNS 112/227 · Nutrition & Dietetics', 'Waist circumference indicating increased health risk in women is above about', '["150 cm", "80 cm (higher risk above 88 cm)", "40 cm", "20 cm"]'::jsonb, 1, '✔ 80 cm (higher risk above 88 cm): Central fat is linked to metabolic disease.

Why the other options are wrong:
✘ 40 cm: Too low.
✘ 150 cm: Too high.
✘ 20 cm: Not realistic.'),
('GNS 112/227 · Nutrition & Dietetics', 'Nutritional assessment includes the ABCD approach, meaning', '["Anthropometry, Biochemical tests, Clinical signs and Dietary history", "Age, Blood, Cough, Diet", "Allergy, Bones, Cells, Drugs", "Airway, Breathing, Circulation, Disability"]'::jsonb, 0, '✔ Anthropometry, Biochemical tests, Clinical signs and Dietary history: Together they give a full picture.

Why the other options are wrong:
✘ Airway, Breathing, Circulation, Disability: Emergency assessment.
✘ Age, Blood, Cough, Diet: Not the approach.
✘ Allergy, Bones, Cells, Drugs: Not the approach.'),
('GNS 312/321 · Child Health', 'The posterior fontanelle normally closes by about', '["6 years", "6–8 weeks", "Birth", "2 years"]'::jsonb, 1, '✔ 6–8 weeks: The anterior closes by about 12–18 months.

Why the other options are wrong:
✘ 2 years: Too late.
✘ Birth: It is usually open at birth.
✘ 6 years: Far too late.'),
('GNS 312/321 · Child Health', 'Babies usually roll over at about', '["4–6 months", "2 years", "18 months", "2 weeks"]'::jsonb, 0, '✔ 4–6 months: Sitting follows at 6–8 months.

Why the other options are wrong:
✘ 2 weeks: Too early.
✘ 2 years: Delayed.
✘ 18 months: Delayed.'),
('GNS 312/321 · Child Health', 'Stranger anxiety normally appears at about', '["5 years", "Birth", "8–9 months", "2 weeks"]'::jsonb, 2, '✔ 8–9 months: It shows attachment to the main carer.

Why the other options are wrong:
✘ Birth: Too early.
✘ 5 years: Too late.
✘ 2 weeks: Too early.'),
('GNS 312/321 · Child Health', 'A 3-year-old can usually', '["Ride a tricycle, speak in short sentences and build a tower of about 9 blocks", "Only lift the head", "Not walk", "Read novels"]'::jsonb, 0, '✔ Ride a tricycle, speak in short sentences and build a tower of about 9 blocks: Normal milestones.

Why the other options are wrong:
✘ Read novels: Too advanced.
✘ Only lift the head: Too basic.
✘ Not walk: Delayed.'),
('GNS 312/321 · Child Health', 'Teething in infants usually begins at about', '["2 weeks", "6 months", "Birth", "3 years"]'::jsonb, 1, '✔ 6 months: Teething does not cause high fever or diarrhoea; look for other causes.

Why the other options are wrong:
✘ Birth: Rare.
✘ 3 years: Too late.
✘ 2 weeks: Too early.'),
('GNS 312/321 · Child Health', 'Mothers should be told that high fever and diarrhoea in a teething baby', '["Are cured by rubbing gums with herbs", "Are normal teething signs", "Are not caused by teething and need assessment for infection or malaria", "Need no treatment ever"]'::jsonb, 2, '✔ Are not caused by teething and need assessment for infection or malaria: Teething causes only mild symptoms.

Why the other options are wrong:
✘ Are normal teething signs: Dangerous belief.
✘ Need no treatment ever: Need assessment.
✘ Are cured by rubbing gums with herbs: Not effective.'),
('GNS 312/321 · Child Health', 'Oral thrush in an infant is treated with', '["Antibiotics", "Stopping breastfeeding", "Scraping the tongue hard", "Nystatin oral drops (or miconazole gel) and treating the mother''s nipples if breastfeeding"]'::jsonb, 3, '✔ Nystatin oral drops (or miconazole gel) and treating the mother''s nipples if breastfeeding: Candida passes between them.

Why the other options are wrong:
✘ Antibiotics: May worsen thrush.
✘ Scraping the tongue hard: Causes bleeding.
✘ Stopping breastfeeding: Not needed.'),
('GNS 312/321 · Child Health', 'Nappy rash is prevented by', '["Tight plastic pants", "Strong soaps", "Frequent nappy changes, gentle cleaning, drying and barrier cream", "Leaving wet nappies on longer"]'::jsonb, 2, '✔ Frequent nappy changes, gentle cleaning, drying and barrier cream: Exposure to air helps.

Why the other options are wrong:
✘ Leaving wet nappies on longer: Causes rash.
✘ Strong soaps: Irritating.
✘ Tight plastic pants: Trap moisture.'),
('GNS 312/321 · Child Health', 'A child with a fever of 39 °C who is alert and drinking should be', '["Wrapped in thick blankets", "Given antibiotics without assessment", "Tested for malaria, given antipyretic and fluids, with clear advice on danger signs", "Ignored"]'::jsonb, 2, '✔ Tested for malaria, given antipyretic and fluids, with clear advice on danger signs: Treat the cause.

Why the other options are wrong:
✘ Wrapped in thick blankets: Traps heat.
✘ Given antibiotics without assessment: Not appropriate.
✘ Ignored: Needs assessment.'),
('GNS 315 · Emergency & Disaster Nursing', 'The "golden hour" in trauma refers to', '["The hour before surgery only", "The first day in hospital", "The first hour after injury, when rapid treatment most improves survival", "Visiting hours"]'::jsonb, 2, '✔ The first hour after injury, when rapid treatment most improves survival: Rapid transport and resuscitation matter.

Why the other options are wrong:
✘ The first day in hospital: Too long.
✘ The hour before surgery only: Not the meaning.
✘ Visiting hours: Not the meaning.'),
('GNS 315 · Emergency & Disaster Nursing', 'A first aid kit should contain', '["Prescription drugs for everyone", "Alcohol to drink", "Gloves, dressings, bandages, plasters, scissors, a CPR face shield and antiseptic", "Only cotton wool"]'::jsonb, 2, '✔ Gloves, dressings, bandages, plasters, scissors, a CPR face shield and antiseptic: Check and restock regularly.

Why the other options are wrong:
✘ Prescription drugs for everyone: Not appropriate.
✘ Alcohol to drink: Not appropriate.
✘ Only cotton wool: Insufficient.'),
('GNS 315 · Emergency & Disaster Nursing', 'A triangular bandage can be used as', '["A splint for the spine", "A tourniquet for all wounds", "An arm sling to support an injured arm", "An eye drop"]'::jsonb, 2, '✔ An arm sling to support an injured arm: It is a versatile first aid item.

Why the other options are wrong:
✘ A tourniquet for all wounds: Not appropriate.
✘ An eye drop: Not possible.
✘ A splint for the spine: Not appropriate.'),
('GNS 315 · Emergency & Disaster Nursing', 'In the recovery position, the casualty''s', '["Arms are tied", "Face is pressed into the ground", "Head is tilted back to keep the airway open, with the top leg bent to stop rolling", "Legs are straight and together"]'::jsonb, 2, '✔ Head is tilted back to keep the airway open, with the top leg bent to stop rolling: Fluids drain from the mouth.

Why the other options are wrong:
✘ Face is pressed into the ground: Blocks the airway.
✘ Arms are tied: Not needed.
✘ Legs are straight and together: Unstable.'),
('GNS 315 · Emergency & Disaster Nursing', 'A conscious casualty with chest pain should be', '["Sat in a comfortable half-sitting position, kept calm, given aspirin to chew if not allergic, and help called", "Given a large meal", "Made to walk to hospital", "Laid flat with legs raised"]'::jsonb, 0, '✔ Sat in a comfortable half-sitting position, kept calm, given aspirin to chew if not allergic, and help called: Suspected heart attack.

Why the other options are wrong:
✘ Made to walk to hospital: Strains the heart.
✘ Laid flat with legs raised: May worsen breathlessness.
✘ Given a large meal: Not appropriate.'),
('GNS 315 · Emergency & Disaster Nursing', 'A diabetic who is drowsy but able to swallow should be given', '["Insulin", "A sugary drink or glucose, then a snack", "Nothing ever", "Alcohol"]'::jsonb, 1, '✔ A sugary drink or glucose, then a snack: If unable to swallow, call for help and do not give anything by mouth.

Why the other options are wrong:
✘ Insulin: May be hypoglycaemic.
✘ Nothing ever: Sugar may be life-saving.
✘ Alcohol: Harmful.'),
('GNS 315 · Emergency & Disaster Nursing', 'A person who has fainted should be', '["Slapped hard", "Sat upright immediately", "Given water while unconscious", "Laid down with legs raised, given fresh air and checked for injury"]'::jsonb, 3, '✔ Laid down with legs raised, given fresh air and checked for injury: Most recover quickly.

Why the other options are wrong:
✘ Sat upright immediately: May faint again.
✘ Given water while unconscious: Choking risk.
✘ Slapped hard: Not appropriate.'),
('GNS 315 · Emergency & Disaster Nursing', 'First aid for a sprained ankle within the first 48 hours includes', '["Massage vigorously", "Hot water soaks", "Running on it", "Rest, ice wrapped in cloth, compression and elevation"]'::jsonb, 3, '✔ Rest, ice wrapped in cloth, compression and elevation: Reduces swelling.

Why the other options are wrong:
✘ Hot water soaks: Increases swelling.
✘ Running on it: Worsens injury.
✘ Massage vigorously: Worsens swelling.'),
('GNS 315 · Emergency & Disaster Nursing', 'Scene safety at an accident means', '["Taking photographs first", "Rushing in without looking", "Moving all casualties first", "Checking for dangers such as traffic, fire or electricity before approaching"]'::jsonb, 3, '✔ Checking for dangers such as traffic, fire or electricity before approaching: Do not become a casualty.

Why the other options are wrong:
✘ Rushing in without looking: Dangerous.
✘ Moving all casualties first: Not before assessing.
✘ Taking photographs first: Not appropriate.'),
('GNS 315 · Emergency & Disaster Nursing', 'A casualty bleeding from the ear after a head injury should be', '["Placed with the injured ear down (if no spinal injury suspected) to allow drainage, and taken to hospital", "Have the ear plugged with cotton", "Allowed to walk home", "Given aspirin"]'::jsonb, 0, '✔ Placed with the injured ear down (if no spinal injury suspected) to allow drainage, and taken to hospital: Do not plug the ear.

Why the other options are wrong:
✘ Have the ear plugged with cotton: Not appropriate.
✘ Allowed to walk home: Unsafe.
✘ Given aspirin: Increases bleeding.'),
('GNS 315 · Emergency & Disaster Nursing', 'A splinter of glass in the eye should be', '["Removed with tweezers", "Washed with soap", "Left in place, the eye covered loosely, and the casualty taken to hospital", "Rubbed out"]'::jsonb, 2, '✔ Left in place, the eye covered loosely, and the casualty taken to hospital: Removal may cause more damage.

Why the other options are wrong:
✘ Removed with tweezers: Risky.
✘ Rubbed out: Causes damage.
✘ Washed with soap: Irritating.'),
('GNS 315 · Emergency & Disaster Nursing', 'Poisoning by an unknown tablet in a child should be managed by', '["Giving palm oil", "Waiting to see what happens", "Calling for help, keeping the tablet container, checking breathing and taking the child to hospital", "Inducing vomiting with salt water"]'::jsonb, 2, '✔ Calling for help, keeping the tablet container, checking breathing and taking the child to hospital: Do not induce vomiting unless advised.

Why the other options are wrong:
✘ Inducing vomiting with salt water: Dangerous.
✘ Waiting to see what happens: Risky.
✘ Giving palm oil: Not recommended.'),
('GNS 315 · Emergency & Disaster Nursing', 'A person stung by bees with only local swelling should have the sting', '["Ignored entirely", "Cut deeply", "Scraped off sideways with a card, and a cold compress applied", "Squeezed out with fingers"]'::jsonb, 2, '✔ Scraped off sideways with a card, and a cold compress applied: Watch for allergic reaction.

Why the other options are wrong:
✘ Squeezed out with fingers: Injects more venom.
✘ Ignored entirely: Remove the sting.
✘ Cut deeply: Harmful.'),
('GNS 315 · Emergency & Disaster Nursing', 'Heat cramps are treated with', '["More exercise in the sun", "Alcohol", "Rest in a cool place and oral fluids containing salt (e.g. ORS)", "Hot drinks"]'::jsonb, 2, '✔ Rest in a cool place and oral fluids containing salt (e.g. ORS): Stretch the cramped muscle.

Why the other options are wrong:
✘ More exercise in the sun: Worsens.
✘ Hot drinks: Not helpful.
✘ Alcohol: Dehydrates.'),
('GNS 315 · Emergency & Disaster Nursing', 'Hospital major incident plans should include', '["Closing the emergency department", "No plan until it happens", "Only the hospital director''s phone number", "Clear roles, communication systems, extra staff call-in, triage areas and supply arrangements"]'::jsonb, 3, '✔ Clear roles, communication systems, extra staff call-in, triage areas and supply arrangements: Plans are rehearsed.

Why the other options are wrong:
✘ No plan until it happens: Chaos.
✘ Only the hospital director''s phone number: Insufficient.
✘ Closing the emergency department: Opposite.'),
('GNS 124 · Microbiology & Infection Control', 'The bacterium that causes gas gangrene is', '["Staphylococcus aureus", "Mycobacterium leprae", "Clostridium tetani", "Clostridium perfringens"]'::jsonb, 3, '✔ Clostridium perfringens: It infects dirty deep wounds and produces gas in tissues.

Why the other options are wrong:
✘ Clostridium tetani: Tetanus.
✘ Staphylococcus aureus: Boils and wound infections.
✘ Mycobacterium leprae: Leprosy.'),
('GNS 124 · Microbiology & Infection Control', 'Neisseria meningitidis is a', '["Gram-positive rod", "Virus", "Fungus", "Gram-negative diplococcus causing meningitis and septicaemia"]'::jsonb, 3, '✔ Gram-negative diplococcus causing meningitis and septicaemia: Close contacts receive prophylaxis.

Why the other options are wrong:
✘ Gram-positive rod: Not correct.
✘ Virus: Not correct.
✘ Fungus: Not correct.'),
('GNS 124 · Microbiology & Infection Control', 'The organism causing whooping cough is', '["Bordetella pertussis", "Corynebacterium diphtheriae", "Haemophilus influenzae", "Streptococcus pneumoniae"]'::jsonb, 0, '✔ Bordetella pertussis: Prevented by the pentavalent vaccine.

Why the other options are wrong:
✘ Haemophilus influenzae: Causes pneumonia and meningitis.
✘ Corynebacterium diphtheriae: Diphtheria.
✘ Streptococcus pneumoniae: Pneumonia.'),
('GNS 124 · Microbiology & Infection Control', 'Pseudomonas aeruginosa is important in hospitals because it', '["Causes infections in burns, wounds and ventilated patients and resists many antibiotics", "Never causes disease", "Only infects plants", "Is killed by all antibiotics"]'::jsonb, 0, '✔ Causes infections in burns, wounds and ventilated patients and resists many antibiotics: It thrives in moist environments.

Why the other options are wrong:
✘ Never causes disease: It does.
✘ Is killed by all antibiotics: Often resistant.
✘ Only infects plants: Infects humans.'),
('GNS 124 · Microbiology & Infection Control', 'Hepatitis E is especially dangerous in', '["Pregnant women, in whom it can cause severe liver failure", "Nobody", "Newborns only", "Young men only"]'::jsonb, 0, '✔ Pregnant women, in whom it can cause severe liver failure: It is spread through contaminated water.

Why the other options are wrong:
✘ Young men only: Not the main risk group.
✘ Newborns only: Not the main risk group.
✘ Nobody: It can be severe.'),
('GNS 124 · Microbiology & Infection Control', 'Dengue fever is transmitted by', '["Contaminated food", "Anopheles mosquitoes", "Aedes mosquitoes", "Tsetse flies"]'::jsonb, 2, '✔ Aedes mosquitoes: It causes fever, severe body pains and sometimes bleeding.

Why the other options are wrong:
✘ Anopheles mosquitoes: Malaria.
✘ Tsetse flies: Sleeping sickness.
✘ Contaminated food: Not the route.'),
('GNS 124 · Microbiology & Infection Control', 'Ebola virus disease spreads through', '["Drinking clean water", "Air over long distances", "Direct contact with blood and body fluids of infected people or bodies", "Mosquito bites"]'::jsonb, 2, '✔ Direct contact with blood and body fluids of infected people or bodies: Safe burials and PPE prevent spread.

Why the other options are wrong:
✘ Mosquito bites: Not the route.
✘ Air over long distances: Not mainly airborne.
✘ Drinking clean water: Not the route.'),
('GNS 124 · Microbiology & Infection Control', 'Mpox (monkeypox) presents with', '["Painless jaundice", "Ankle oedema", "Only cough", "Fever, swollen lymph nodes and a rash that progresses to vesicles and pustules"]'::jsonb, 3, '✔ Fever, swollen lymph nodes and a rash that progresses to vesicles and pustules: Isolation and supportive care.

Why the other options are wrong:
✘ Only cough: Not typical.
✘ Painless jaundice: Not typical.
✘ Ankle oedema: Not typical.'),
('GNS 124 · Microbiology & Infection Control', 'COVID-19 is caused by', '["A fungus", "A bacterium", "SARS-CoV-2, a coronavirus", "Plasmodium"]'::jsonb, 2, '✔ SARS-CoV-2, a coronavirus: Spread by respiratory droplets and aerosols.

Why the other options are wrong:
✘ A bacterium: It is a virus.
✘ A fungus: Not correct.
✘ Plasmodium: Malaria.'),
('GNS 124 · Microbiology & Infection Control', 'The incubation period of measles is about', '["10–14 days", "1 day", "1 hour", "6 months"]'::jsonb, 0, '✔ 10–14 days: Children are infectious from about 4 days before to 4 days after the rash.

Why the other options are wrong:
✘ 1 day: Too short.
✘ 6 months: Too long.
✘ 1 hour: Too short.'),
('GST 310 · Management, Ethics & Professional Practice', 'Strategic planning differs from operational planning in that it', '["Covers only today''s tasks", "Involves no goals", "Sets long-term goals and direction for the organisation", "Is done only by junior staff"]'::jsonb, 2, '✔ Sets long-term goals and direction for the organisation: Operational plans cover day-to-day activities.

Why the other options are wrong:
✘ Covers only today''s tasks: That is operational.
✘ Involves no goals: Not true.
✘ Is done only by junior staff: Usually top management.'),
('GST 310 · Management, Ethics & Professional Practice', 'A mission statement describes', '["The salary scale", "The organisation''s purpose and what it does", "The drug list", "The duty rota"]'::jsonb, 1, '✔ The organisation''s purpose and what it does: A vision describes what it hopes to become.

Why the other options are wrong:
✘ The duty rota: Not the meaning.
✘ The drug list: Not the meaning.
✘ The salary scale: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'Management by objectives involves', '["Managers and staff agreeing on clear objectives and reviewing progress together", "Punishing staff for every error", "Managers giving orders without goals", "Ignoring results"]'::jsonb, 0, '✔ Managers and staff agreeing on clear objectives and reviewing progress together: It improves motivation.

Why the other options are wrong:
✘ Managers giving orders without goals: Not MBO.
✘ Ignoring results: Not MBO.
✘ Punishing staff for every error: Not MBO.'),
('GST 310 · Management, Ethics & Professional Practice', 'Decision-making steps include', '["Waiting for problems to disappear", "Copying others always", "Guessing quickly", "Identifying the problem, gathering information, considering options, choosing, implementing and evaluating"]'::jsonb, 3, '✔ Identifying the problem, gathering information, considering options, choosing, implementing and evaluating: A systematic approach improves decisions.

Why the other options are wrong:
✘ Guessing quickly: Not systematic.
✘ Waiting for problems to disappear: Not decision-making.
✘ Copying others always: Not systematic.'),
('GST 310 · Management, Ethics & Professional Practice', 'Effective delegation includes the "five rights": right task, right circumstance, right person, right direction and', '["Right uniform", "Right salary", "Right supervision", "Right holiday"]'::jsonb, 2, '✔ Right supervision: The delegating nurse monitors and evaluates.

Why the other options are wrong:
✘ Right salary: Not one of the rights.
✘ Right uniform: Not one of the rights.
✘ Right holiday: Not one of the rights.'),
('GST 310 · Management, Ethics & Professional Practice', 'Absenteeism among nurses can be reduced by', '["Ignoring staff welfare", "Harsh punishment only", "Longer shifts without breaks", "Fair rostering, good working conditions, staff support and recognising good work"]'::jsonb, 3, '✔ Fair rostering, good working conditions, staff support and recognising good work: Address causes such as burnout.

Why the other options are wrong:
✘ Harsh punishment only: Often worsens morale.
✘ Ignoring staff welfare: Worsens.
✘ Longer shifts without breaks: Worsens.'),
('GST 310 · Management, Ethics & Professional Practice', 'Grievance procedure in an organisation provides', '["A formal way for staff to raise complaints and have them resolved fairly", "A holiday schedule", "A way to punish patients", "A pay rise automatically"]'::jsonb, 0, '✔ A formal way for staff to raise complaints and have them resolved fairly: It protects staff rights.

Why the other options are wrong:
✘ A way to punish patients: Not the purpose.
✘ A pay rise automatically: Not the purpose.
✘ A holiday schedule: Not the purpose.'),
('GST 310 · Management, Ethics & Professional Practice', 'Discipline in a nursing organisation should be', '["Secret", "Fair, consistent, documented and corrective rather than punitive", "Based on personal dislike", "Without warning ever"]'::jsonb, 1, '✔ Fair, consistent, documented and corrective rather than punitive: Staff have a right to be heard.

Why the other options are wrong:
✘ Based on personal dislike: Unfair.
✘ Secret: Must be transparent.
✘ Without warning ever: Usually progressive.'),
('GST 310 · Management, Ethics & Professional Practice', 'Collective bargaining refers to', '["Patients negotiating fees", "Negotiation between employers and employees'' union over pay and conditions", "Doctors deciding nurses'' pay alone", "Shopping in groups"]'::jsonb, 1, '✔ Negotiation between employers and employees'' union over pay and conditions: NANNM represents nurses.

Why the other options are wrong:
✘ Shopping in groups: Not the meaning.
✘ Patients negotiating fees: Not the meaning.
✘ Doctors deciding nurses'' pay alone: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'The principle of justice in health care requires', '["Fair allocation of resources and equal treatment without discrimination", "Treating rich patients first", "Refusing care to certain tribes", "Treating friends first"]'::jsonb, 0, '✔ Fair allocation of resources and equal treatment without discrimination: For example, triage by clinical need.

Why the other options are wrong:
✘ Treating rich patients first: Unjust.
✘ Treating friends first: Unjust.
✘ Refusing care to certain tribes: Unjust.'),
('GST 310 · Management, Ethics & Professional Practice', 'Euthanasia (deliberately ending a patient''s life) in Nigeria is', '["Legal for nurses to perform", "The same as palliative care", "Illegal", "Required for terminal illness"]'::jsonb, 2, '✔ Illegal: Nurses must never take part; palliative care relieves suffering.

Why the other options are wrong:
✘ Legal for nurses to perform: Not legal.
✘ Required for terminal illness: Not true.
✘ The same as palliative care: Different.'),
('GST 310 · Management, Ethics & Professional Practice', 'A "do not attempt resuscitation" decision should be', '["Made by a junior nurse alone", "Kept secret from the team", "Meaning all care stops", "Made by the senior clinician with the patient and family where possible, and clearly documented"]'::jsonb, 3, '✔ Made by the senior clinician with the patient and family where possible, and clearly documented: It does not mean withdrawing other care.

Why the other options are wrong:
✘ Made by a junior nurse alone: Not appropriate.
✘ Kept secret from the team: Must be communicated.
✘ Meaning all care stops: Comfort care continues.'),
('GST 310 · Management, Ethics & Professional Practice', 'Advocacy for a patient who cannot afford treatment may include', '["Linking the patient to social welfare, insurance schemes or charitable funds", "Discharging the patient without care", "Withholding emergency care", "Shaming the patient"]'::jsonb, 0, '✔ Linking the patient to social welfare, insurance schemes or charitable funds: Nurses help patients access care.

Why the other options are wrong:
✘ Discharging the patient without care: Not advocacy.
✘ Shaming the patient: Unethical.
✘ Withholding emergency care: Unethical.'),
('Midwifery · Drugs in Midwifery', 'Oxytocin for induction of labour is given', '["As a diluted IV infusion via a pump, increased gradually according to contractions", "Without monitoring", "As a 10 IU IV bolus in labour", "Orally"]'::jsonb, 0, '✔ As a diluted IV infusion via a pump, increased gradually according to contractions: Monitor closely for hyperstimulation.

Why the other options are wrong:
✘ As a 10 IU IV bolus in labour: Dangerous.
✘ Orally: Not effective.
✘ Without monitoring: Unsafe.'),
('Midwifery · Drugs in Midwifery', 'Ergometrine is given', '["To induce labour", "IM or slowly IV for PPH, never before the baby (and second twin) is born", "Orally in labour", "In pre-eclampsia"]'::jsonb, 1, '✔ IM or slowly IV for PPH, never before the baby (and second twin) is born: It causes sustained contraction.

Why the other options are wrong:
✘ To induce labour: Not used.
✘ In pre-eclampsia: Contraindicated.
✘ Orally in labour: Not used.'),
('Midwifery · Drugs in Midwifery', 'Hydralazine for severe hypertension in pregnancy is given', '["IV in small doses with frequent BP monitoring", "Without monitoring", "As a large rapid dose", "Orally once a week"]'::jsonb, 0, '✔ IV in small doses with frequent BP monitoring: Avoid sudden drops that harm the fetus.

Why the other options are wrong:
✘ As a large rapid dose: Causes hypotension.
✘ Orally once a week: Not for emergencies.
✘ Without monitoring: Unsafe.'),
('Midwifery · Drugs in Midwifery', 'Methyldopa is commonly used in pregnancy for', '["Chronic or gestational hypertension", "Inducing labour", "Treating PPH", "Treating malaria"]'::jsonb, 0, '✔ Chronic or gestational hypertension: It has long safety experience in pregnancy.

Why the other options are wrong:
✘ Inducing labour: Not used.
✘ Treating malaria: Not used.
✘ Treating PPH: Not used.'),
('Midwifery · Drugs in Midwifery', 'ACE inhibitors are avoided in pregnancy because they', '["Cure hypertension permanently", "Harm fetal kidney development", "Cause pre-eclampsia", "Cause twins"]'::jsonb, 1, '✔ Harm fetal kidney development: Switch to a pregnancy-safe drug.

Why the other options are wrong:
✘ Cause twins: Not true.
✘ Cure hypertension permanently: Not true.
✘ Cause pre-eclampsia: Not true.'),
('Midwifery · Drugs in Midwifery', 'Anti-D immunoglobulin is given IM to a Rhesus-negative mother within', '["2 weeks only", "One year", "72 hours of delivery of a Rhesus-positive baby or a sensitising event", "Before pregnancy only"]'::jsonb, 2, '✔ 72 hours of delivery of a Rhesus-positive baby or a sensitising event: It prevents antibody formation.

Why the other options are wrong:
✘ 2 weeks only: Ideally within 72 hours.
✘ One year: Too late.
✘ Before pregnancy only: Not the timing.'),
('Midwifery · Drugs in Midwifery', 'Iron sucrose or other IV iron may be given in pregnancy when', '["In the first trimester routinely", "Oral iron fails or is not tolerated, or anaemia is severe later in pregnancy", "Hb is normal", "The woman prefers injections for no reason"]'::jsonb, 1, '✔ Oral iron fails or is not tolerated, or anaemia is severe later in pregnancy: Monitor for reactions.

Why the other options are wrong:
✘ Hb is normal: Not needed.
✘ The woman prefers injections for no reason: Not indicated.
✘ In the first trimester routinely: Usually avoided early.'),
('Midwifery · Drugs in Midwifery', 'Vitamin K for the newborn is given', '["Into the buttock", "Never", "IM into the anterolateral thigh soon after birth", "Into the umbilical cord"]'::jsonb, 2, '✔ IM into the anterolateral thigh soon after birth: 1 mg for term babies.

Why the other options are wrong:
✘ Into the buttock: Not the recommended site in newborns.
✘ Into the umbilical cord: Not appropriate.
✘ Never: Recommended.'),
('Midwifery · Drugs in Midwifery', 'Lignocaine (lidocaine) 1% is used in midwifery for', '["Inducing labour", "Treating PPH", "Local anaesthesia for episiotomy and perineal repair", "Treating eclampsia"]'::jsonb, 2, '✔ Local anaesthesia for episiotomy and perineal repair: Check maximum dose and aspirate before injecting.

Why the other options are wrong:
✘ Treating PPH: Not used.
✘ Inducing labour: Not used.
✘ Treating eclampsia: Not used.'),
('Midwifery · Professional Practice', 'The midwife''s scope of practice includes', '["Ignoring complications", "Performing caesarean sections independently", "Caring for women during normal pregnancy, labour and the postnatal period, newborn care and recognising complications for referral", "Prescribing all drugs without limits"]'::jsonb, 2, '✔ Caring for women during normal pregnancy, labour and the postnatal period, newborn care and recognising complications for referral: Midwives are key skilled attendants.

Why the other options are wrong:
✘ Performing caesarean sections independently: Not within midwifery scope.
✘ Ignoring complications: Must refer.
✘ Prescribing all drugs without limits: Prescribing follows regulations.'),
('Midwifery · Professional Practice', 'Continuity of midwifery care means', '["No postnatal care", "Different staff every visit by design", "Care only during labour", "The same midwife or small team cares for a woman through pregnancy, birth and postnatal period"]'::jsonb, 3, '✔ The same midwife or small team cares for a woman through pregnancy, birth and postnatal period: It improves outcomes and satisfaction.

Why the other options are wrong:
✘ Different staff every visit by design: Opposite.
✘ Care only during labour: Too narrow.
✘ No postnatal care: Not continuity.'),
('Midwifery · Professional Practice', 'The midwife must keep her registration with the NMCN current by', '["Relying on old certificates only", "Renewing her licence on time with required CPD", "Paying no fees ever", "Working without renewal"]'::jsonb, 1, '✔ Renewing her licence on time with required CPD: Practising without a licence is illegal.

Why the other options are wrong:
✘ Paying no fees ever: Not true.
✘ Working without renewal: Illegal.
✘ Relying on old certificates only: Not enough.'),
('GNS 314 · Mental Health Nursing', 'Bipolar disorder is characterised by', '["Memory loss in old age", "Constant low mood only", "Episodes of mania (or hypomania) and depression", "Hallucinations only"]'::jsonb, 2, '✔ Episodes of mania (or hypomania) and depression: Mood stabilisers such as lithium or valproate are used.

Why the other options are wrong:
✘ Constant low mood only: That is depression.
✘ Hallucinations only: Psychotic disorder.
✘ Memory loss in old age: Dementia.'),
('GNS 314 · Mental Health Nursing', 'Hypomania differs from mania in that hypomania', '["Is a type of depression", "Is milder, without psychosis, and does not cause severe impairment", "Always includes hallucinations", "Is more severe"]'::jsonb, 1, '✔ Is milder, without psychosis, and does not cause severe impairment: Mania may need hospital admission.

Why the other options are wrong:
✘ Is more severe: Opposite.
✘ Always includes hallucinations: Not true.
✘ Is a type of depression: Not true.'),
('GNS 314 · Mental Health Nursing', 'Schizoaffective disorder includes', '["Only substance misuse", "Only anxiety", "Only dementia", "Features of both schizophrenia and a mood disorder"]'::jsonb, 3, '✔ Features of both schizophrenia and a mood disorder: Treatment combines antipsychotics and mood stabilisers or antidepressants.

Why the other options are wrong:
✘ Only anxiety: Not correct.
✘ Only dementia: Not correct.
✘ Only substance misuse: Not correct.'),
('GNS 314 · Mental Health Nursing', 'Brief psychotic disorder lasts', '["Only one hour", "More than 6 months", "Less than one month, with full return to normal function", "Lifelong always"]'::jsonb, 2, '✔ Less than one month, with full return to normal function: It may follow severe stress.

Why the other options are wrong:
✘ More than 6 months: Suggests schizophrenia.
✘ Lifelong always: Not true.
✘ Only one hour: Too short.'),
('GNS 314 · Mental Health Nursing', 'Agoraphobia is fear of', '["Heights", "Spiders", "Places or situations where escape might be difficult, such as crowds or markets", "Closed spaces only"]'::jsonb, 2, '✔ Places or situations where escape might be difficult, such as crowds or markets: People may become housebound.

Why the other options are wrong:
✘ Spiders: Arachnophobia.
✘ Heights: Acrophobia.
✘ Closed spaces only: Claustrophobia.'),
('GNS 314 · Mental Health Nursing', 'Benzodiazepines should be used short-term because', '["Dependence and tolerance develop quickly", "They never work", "They cure anxiety permanently", "They have no side effects"]'::jsonb, 0, '✔ Dependence and tolerance develop quickly: Withdrawal can cause anxiety and fits.

Why the other options are wrong:
✘ They never work: They work short-term.
✘ They cure anxiety permanently: Not true.
✘ They have no side effects: They cause sedation.'),
('GNS 314 · Mental Health Nursing', 'Sertraline is an example of', '["A mood stabiliser", "An antipsychotic", "An SSRI antidepressant", "A benzodiazepine"]'::jsonb, 2, '✔ An SSRI antidepressant: Side effects include nausea and sexual dysfunction.

Why the other options are wrong:
✘ An antipsychotic: Not correct.
✘ A mood stabiliser: Not correct.
✘ A benzodiazepine: Not correct.'),
('GNS 314 · Mental Health Nursing', 'Amitriptyline overdose is dangerous because it causes', '["Diarrhoea only", "Only mild drowsiness", "High blood glucose only", "Cardiac arrhythmias, seizures and coma"]'::jsonb, 3, '✔ Cardiac arrhythmias, seizures and coma: Tricyclic overdose is very toxic.

Why the other options are wrong:
✘ Only mild drowsiness: Not true.
✘ High blood glucose only: Not the danger.
✘ Diarrhoea only: Not the danger.'),
('GNS 314 · Mental Health Nursing', 'Chlorpromazine may cause', '["Weight loss always", "No side effects", "Hypertension always", "Sedation, low blood pressure, photosensitivity and extrapyramidal effects"]'::jsonb, 3, '✔ Sedation, low blood pressure, photosensitivity and extrapyramidal effects: Patients should avoid strong sun.

Why the other options are wrong:
✘ Weight loss always: Weight gain is common.
✘ Hypertension always: Hypotension.
✘ No side effects: Many effects.'),
('GNS 314 · Mental Health Nursing', 'Depot antipsychotic injections are useful because they', '["Are given daily", "Cure schizophrenia", "Have no side effects", "Improve adherence in patients who forget or refuse daily tablets"]'::jsonb, 3, '✔ Improve adherence in patients who forget or refuse daily tablets: Given every 2–4 weeks.

Why the other options are wrong:
✘ Cure schizophrenia: Not a cure.
✘ Have no side effects: They have side effects.
✘ Are given daily: Longer intervals.'),
('GNS 314 · Mental Health Nursing', 'The first priority for a patient admitted after a drug overdose is', '["Discharge immediately", "Medical stabilisation (airway, breathing, circulation), then mental health assessment", "Scolding the patient", "Psychotherapy before medical care"]'::jsonb, 1, '✔ Medical stabilisation (airway, breathing, circulation), then mental health assessment: Physical safety first.

Why the other options are wrong:
✘ Discharge immediately: Unsafe.
✘ Scolding the patient: Harmful.
✘ Psychotherapy before medical care: Medical care first.'),
('GNS 314 · Mental Health Nursing', 'Family therapy is helpful in', '["Schizophrenia, eating disorders and child behaviour problems", "Only infections", "Never", "Only fractures"]'::jsonb, 0, '✔ Schizophrenia, eating disorders and child behaviour problems: It improves communication and reduces relapse.

Why the other options are wrong:
✘ Only fractures: Not relevant.
✘ Only infections: Not relevant.
✘ Never: It is effective.'),
('GNS 314 · Mental Health Nursing', 'Mental health promotion in schools includes', '["Teaching coping skills, anti-bullying programmes and early help for distressed pupils", "Banning talk about feelings", "Punishing pupils who seek help", "Ignoring bullying"]'::jsonb, 0, '✔ Teaching coping skills, anti-bullying programmes and early help for distressed pupils: Prevention starts early.

Why the other options are wrong:
✘ Ignoring bullying: Harmful.
✘ Punishing pupils who seek help: Harmful.
✘ Banning talk about feelings: Harmful.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Spinal cord injury at the cervical level may cause', '["Paraplegia only", "No paralysis ever", "Tetraplegia (paralysis of all four limbs)", "Facial palsy"]'::jsonb, 2, '✔ Tetraplegia (paralysis of all four limbs): Breathing may also be affected.

Why the other options are wrong:
✘ Paraplegia only: That is thoracic or lumbar injury.
✘ Facial palsy: Not typical.
✘ No paralysis ever: Often causes paralysis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Spinal shock after injury refers to', '["Temporary loss of all reflexes and function below the injury", "Allergic reaction", "Low blood glucose", "Permanent paralysis always"]'::jsonb, 0, '✔ Temporary loss of all reflexes and function below the injury: Reflexes return over weeks.

Why the other options are wrong:
✘ Permanent paralysis always: Not necessarily.
✘ Low blood glucose: Not related.
✘ Allergic reaction: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hyperglycaemia in a patient on steroid therapy is due to', '["Steroids raising blood glucose by increasing glucose production and insulin resistance", "Infection only", "Diet only", "Steroids lowering glucose"]'::jsonb, 0, '✔ Steroids raising blood glucose by increasing glucose production and insulin resistance: Monitor glucose.

Why the other options are wrong:
✘ Steroids lowering glucose: Opposite.
✘ Diet only: Steroids are the cause.
✘ Infection only: Not necessarily.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a hip fracture on bed rest is at risk of', '["Hypertension only", "Pressure ulcers, pneumonia, DVT, constipation and delirium", "Weight gain only", "Better health"]'::jsonb, 1, '✔ Pressure ulcers, pneumonia, DVT, constipation and delirium: Early surgery and mobilisation reduce these.

Why the other options are wrong:
✘ Better health: Not true.
✘ Weight gain only: Not the main risk.
✘ Hypertension only: Not the main risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Osteoporosis is best prevented by', '["Smoking", "Low calcium diet", "Adequate calcium and vitamin D, weight-bearing exercise, and avoiding smoking and excess alcohol", "Bed rest"]'::jsonb, 2, '✔ Adequate calcium and vitamin D, weight-bearing exercise, and avoiding smoking and excess alcohol: Starts in youth.

Why the other options are wrong:
✘ Bed rest: Worsens bone loss.
✘ Smoking: Worsens.
✘ Low calcium diet: Worsens.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Gouty arthritis attacks may be triggered by', '["Drinking plenty of water", "Regular exercise", "Low-purine diet", "Alcohol, high-purine foods, dehydration and some diuretics"]'::jsonb, 3, '✔ Alcohol, high-purine foods, dehydration and some diuretics: Allopurinol is used for prevention, not during acute attacks in many guidelines.

Why the other options are wrong:
✘ Drinking plenty of water: Protective.
✘ Low-purine diet: Protective.
✘ Regular exercise: Not a trigger.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An acute gout attack is treated with', '["Heat and exercise of the joint", "NSAIDs, colchicine or steroids, with rest and elevation of the joint", "High-purine diet", "Aspirin in low dose"]'::jsonb, 1, '✔ NSAIDs, colchicine or steroids, with rest and elevation of the joint: Avoid aspirin.

Why the other options are wrong:
✘ Aspirin in low dose: Can worsen gout.
✘ Heat and exercise of the joint: Worsens pain.
✘ High-purine diet: Worsens.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest site of osteoarthritis is the', '["Spine of children", "Skull", "Knee", "Ribs"]'::jsonb, 2, '✔ Knee: Followed by hips and hands.

Why the other options are wrong:
✘ Skull: Not a joint affected.
✘ Ribs: Not typical.
✘ Spine of children: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Total knee replacement aftercare includes', '["Early mobilisation with physiotherapy, DVT prevention and pain control", "Strict bed rest for weeks", "Avoiding all movement of the knee", "No pain relief"]'::jsonb, 0, '✔ Early mobilisation with physiotherapy, DVT prevention and pain control: Range of motion exercises are important.

Why the other options are wrong:
✘ Strict bed rest for weeks: Increases stiffness and clots.
✘ No pain relief: Hinders exercise.
✘ Avoiding all movement of the knee: Causes stiffness.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Crush injuries releasing muscle contents into the blood can cause', '["Acute kidney injury from myoglobin and high potassium (crush syndrome)", "Improved kidney function", "Low potassium only", "No complications"]'::jsonb, 0, '✔ Acute kidney injury from myoglobin and high potassium (crush syndrome): Aggressive fluids are needed.

Why the other options are wrong:
✘ Low potassium only: Usually high.
✘ Improved kidney function: Opposite.
✘ No complications: Serious complications.'),
('GNS 111–221 · Foundation of Nursing', 'The Fowler''s position (semi-sitting at 45–60°) is used to', '["Ease breathing and help feeding and drainage", "Treat shock routinely", "Give enemas", "Examine the back"]'::jsonb, 0, '✔ Ease breathing and help feeding and drainage: High Fowler''s is 60–90°.

Why the other options are wrong:
✘ Treat shock routinely: Legs are raised for shock.
✘ Examine the back: Prone or lateral used.
✘ Give enemas: Left lateral used.'),
('GNS 111–221 · Foundation of Nursing', 'The lithotomy position is used for', '["Chest X-rays", "Vaginal examinations, deliveries and some perineal procedures", "Feeding", "Lumbar puncture"]'::jsonb, 1, '✔ Vaginal examinations, deliveries and some perineal procedures: Legs are raised in stirrups.

Why the other options are wrong:
✘ Chest X-rays: Not used.
✘ Lumbar puncture: Lateral or sitting.
✘ Feeding: Not used.'),
('GNS 111–221 · Foundation of Nursing', 'The prone position means lying', '["Face down", "On the side", "Sitting up", "On the back"]'::jsonb, 0, '✔ Face down: Used for some spinal procedures and to improve oxygenation in ARDS.

Why the other options are wrong:
✘ On the back: Supine.
✘ On the side: Lateral.
✘ Sitting up: Fowler''s.'),
('GNS 111–221 · Foundation of Nursing', 'Unoccupied bed making with mitred corners keeps', '["Infection levels high", "Sheets loose and wrinkled", "Patients awake", "Sheets neat, smooth and secure, reducing wrinkles that cause pressure"]'::jsonb, 3, '✔ Sheets neat, smooth and secure, reducing wrinkles that cause pressure: Smooth linen protects skin.

Why the other options are wrong:
✘ Sheets loose and wrinkled: Not the aim.
✘ Patients awake: Not the aim.
✘ Infection levels high: Not the aim.'),
('GNS 111–221 · Foundation of Nursing', 'Hair care for a bedridden patient includes', '["Never washing the hair", "Ignoring the scalp", "Cutting hair without consent", "Daily brushing and washing as needed, checking for lice and pressure under the head"]'::jsonb, 3, '✔ Daily brushing and washing as needed, checking for lice and pressure under the head: It maintains dignity and skin health.

Why the other options are wrong:
✘ Never washing the hair: Poor hygiene.
✘ Cutting hair without consent: Not appropriate.
✘ Ignoring the scalp: Pressure and infection risk.'),
('GNS 111–221 · Foundation of Nursing', 'Nail care for a diabetic patient should be done', '["With sharp scissors deep into the corners", "By the patient without checking", "Carefully, cutting straight across, ideally by a trained person or podiatrist", "Never"]'::jsonb, 2, '✔ Carefully, cutting straight across, ideally by a trained person or podiatrist: Injury can lead to ulcers.

Why the other options are wrong:
✘ With sharp scissors deep into the corners: Risk of injury.
✘ Never: Nails need care.
✘ By the patient without checking: May cause injury.'),
('GNS 111–221 · Foundation of Nursing', 'Eye care for an unconscious patient includes', '["Rubbing the eyes", "Leaving the eyes open and dry", "Cleaning with saline from inner to outer canthus and keeping the eyes closed or lubricated", "Using the same swab for both eyes"]'::jsonb, 2, '✔ Cleaning with saline from inner to outer canthus and keeping the eyes closed or lubricated: Prevents corneal damage.

Why the other options are wrong:
✘ Leaving the eyes open and dry: Corneal ulcers.
✘ Using the same swab for both eyes: Cross-infection.
✘ Rubbing the eyes: Injury.'),
('GNS 111–221 · Foundation of Nursing', 'The commonest cause of hospital-acquired pneumonia in bedridden patients is', '["Visiting hours", "Aspiration and immobility with poor clearance of secretions", "Drinking clean water", "Too much exercise"]'::jsonb, 1, '✔ Aspiration and immobility with poor clearance of secretions: Positioning, mouth care and early mobilisation help.

Why the other options are wrong:
✘ Too much exercise: Not the cause.
✘ Drinking clean water: Not the cause.
✘ Visiting hours: Not the main cause.'),
('GNS 111–221 · Foundation of Nursing', 'Before administering a medication through an NG tube, the nurse should', '["Give without checking position", "Crush modified-release tablets", "Confirm tube position, flush with water before and after, and give each drug separately", "Mix all drugs together with the feed"]'::jsonb, 2, '✔ Confirm tube position, flush with water before and after, and give each drug separately: Crushing must be checked as safe.

Why the other options are wrong:
✘ Mix all drugs together with the feed: Interactions and blockage.
✘ Crush modified-release tablets: Dangerous.
✘ Give without checking position: Aspiration risk.'),
('GNS 111–221 · Foundation of Nursing', 'Hand hygiene with alcohol rub is NOT suitable when', '["After touching patient surroundings with clean hands", "Hands are visibly soiled or after caring for patients with C. difficile diarrhoea", "Before touching a patient with clean hands", "Before an aseptic task with clean hands"]'::jsonb, 1, '✔ Hands are visibly soiled or after caring for patients with C. difficile diarrhoea: Use soap and water.

Why the other options are wrong:
✘ Before touching a patient with clean hands: Suitable.
✘ After touching patient surroundings with clean hands: Suitable.
✘ Before an aseptic task with clean hands: Suitable.'),
('GNS 125–223 · Pharmacology', 'Sublingual drugs are absorbed', '["Through the lungs", "Directly into the bloodstream through the mucosa under the tongue, avoiding first-pass metabolism", "Only after digestion in the stomach", "Through the skin"]'::jsonb, 1, '✔ Directly into the bloodstream through the mucosa under the tongue, avoiding first-pass metabolism: For example, GTN.

Why the other options are wrong:
✘ Only after digestion in the stomach: Not sublingual.
✘ Through the skin: Transdermal.
✘ Through the lungs: Inhaled.'),
('GNS 125–223 · Pharmacology', 'Transdermal patches should be applied', '["To clean, dry, hairless skin, rotating sites, and old patches removed", "Over broken skin", "Under a heat pad", "Several on top of each other"]'::jsonb, 0, '✔ To clean, dry, hairless skin, rotating sites, and old patches removed: For example, nicotine or fentanyl patches.

Why the other options are wrong:
✘ Over broken skin: Increases absorption unpredictably.
✘ Several on top of each other: Overdose risk.
✘ Under a heat pad: Increases absorption dangerously.'),
('GNS 125–223 · Pharmacology', 'Inhaled drugs act quickly in the lungs because', '["The lungs have a large surface area and good blood supply, and the drug reaches the airways directly", "They bypass the lungs", "They are digested first", "They are injected"]'::jsonb, 0, '✔ The lungs have a large surface area and good blood supply, and the drug reaches the airways directly: Used in asthma.

Why the other options are wrong:
✘ They are digested first: Not true.
✘ They bypass the lungs: Not true.
✘ They are injected: Not true.'),
('GNS 125–223 · Pharmacology', 'Enteric-coated tablets should', '["Be dissolved in hot water", "Be swallowed whole, not crushed", "Be chewed", "Be crushed into food"]'::jsonb, 1, '✔ Be swallowed whole, not crushed: The coating protects the stomach or the drug.

Why the other options are wrong:
✘ Be chewed: Destroys the coating.
✘ Be dissolved in hot water: Destroys the coating.
✘ Be crushed into food: Destroys the coating.'),
('GNS 125–223 · Pharmacology', 'Paediatric drug doses are usually calculated by', '["Colour of the medicine", "Body weight (mg/kg) or body surface area", "Guessing by age only", "Giving adult doses"]'::jsonb, 1, '✔ Body weight (mg/kg) or body surface area: Always double-check calculations.

Why the other options are wrong:
✘ Guessing by age only: Unsafe.
✘ Giving adult doses: Dangerous.
✘ Colour of the medicine: Irrelevant.'),
('GNS 125–223 · Pharmacology', 'The antidote for benzodiazepine overdose is', '["Naloxone", "Atropine", "Vitamin K", "Flumazenil"]'::jsonb, 3, '✔ Flumazenil: Use with caution; it can trigger seizures in some patients.

Why the other options are wrong:
✘ Naloxone: For opioids.
✘ Atropine: For organophosphates and bradycardia.
✘ Vitamin K: For warfarin.'),
('GNS 125–223 · Pharmacology', 'The antidote for warfarin overdose with bleeding is', '["Vitamin K (and prothrombin complex concentrate or fresh frozen plasma if severe)", "Protamine", "Calcium gluconate", "Naloxone"]'::jsonb, 0, '✔ Vitamin K (and prothrombin complex concentrate or fresh frozen plasma if severe): INR is monitored.

Why the other options are wrong:
✘ Protamine: Reverses heparin.
✘ Naloxone: Reverses opioids.
✘ Calcium gluconate: Reverses magnesium.'),
('GNS 125–223 · Pharmacology', 'Iron poisoning in children is treated with', '["Atropine", "Desferrioxamine", "Naloxone", "Flumazenil"]'::jsonb, 1, '✔ Desferrioxamine: Iron tablets are a common cause of childhood poisoning.

Why the other options are wrong:
✘ Naloxone: Not effective.
✘ Atropine: Not effective.
✘ Flumazenil: Not effective.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The aim of school health services includes', '["Selling food", "Only treating teachers", "Promoting health, preventing disease and early detection of problems in pupils", "Replacing hospitals"]'::jsonb, 2, '✔ Promoting health, preventing disease and early detection of problems in pupils: Includes health education and screening.

Why the other options are wrong:
✘ Only treating teachers: Not the aim.
✘ Selling food: Not the aim.
✘ Replacing hospitals: Not the aim.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A sanitary inspector (environmental health officer) is responsible for', '["Prescribing drugs", "Performing surgery", "Delivering babies", "Inspecting food premises, water, housing and waste disposal for public health"]'::jsonb, 3, '✔ Inspecting food premises, water, housing and waste disposal for public health: Works with nurses in PHC.

Why the other options are wrong:
✘ Delivering babies: Not their role.
✘ Prescribing drugs: Not their role.
✘ Performing surgery: Not their role.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The best protection against malaria in pregnancy includes', '["Only herbal tea", "Sleeping outside", "Avoiding antenatal care", "Long-lasting insecticidal nets, IPTp and prompt testing and treatment"]'::jsonb, 3, '✔ Long-lasting insecticidal nets, IPTp and prompt testing and treatment: Reduces anaemia and low birth weight.

Why the other options are wrong:
✘ Only herbal tea: Not effective.
✘ Avoiding antenatal care: Increases risk.
✘ Sleeping outside: Increases bites.'),
('GNS 110–220 · Anatomy & Physiology', 'The cardiac cycle''s systole refers to', '["Closing of all valves permanently", "Breathing in", "Contraction of the ventricles pumping blood out", "Relaxation of the heart"]'::jsonb, 2, '✔ Contraction of the ventricles pumping blood out: Diastole is relaxation and filling.

Why the other options are wrong:
✘ Relaxation of the heart: Diastole.
✘ Closing of all valves permanently: Not correct.
✘ Breathing in: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The first heart sound ("lub") is caused by', '["Closure of the aortic and pulmonary valves", "Blood flowing in the veins", "Closure of the mitral and tricuspid valves", "Opening of the aortic valve"]'::jsonb, 2, '✔ Closure of the mitral and tricuspid valves: The second sound is closure of the aortic and pulmonary valves.

Why the other options are wrong:
✘ Opening of the aortic valve: Silent normally.
✘ Closure of the aortic and pulmonary valves: Second sound.
✘ Blood flowing in the veins: Not a heart sound.'),
('GNS 110–220 · Anatomy & Physiology', 'Blood pressure is the product of', '["Cardiac output and peripheral resistance", "Blood glucose and weight", "Respiratory rate and pulse", "Heart rate and temperature"]'::jsonb, 0, '✔ Cardiac output and peripheral resistance: Changes in either alter BP.

Why the other options are wrong:
✘ Heart rate and temperature: Not correct.
✘ Respiratory rate and pulse: Not correct.
✘ Blood glucose and weight: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Baroreceptors that help control blood pressure are found in the', '["Kidneys only", "Skin", "Carotid sinus and aortic arch", "Lungs"]'::jsonb, 2, '✔ Carotid sinus and aortic arch: They sense stretch and adjust heart rate and vessel tone.

Why the other options are wrong:
✘ Kidneys only: Not the baroreceptors.
✘ Lungs: Not the location.
✘ Skin: Not the location.'),
('Midwifery · Antenatal Care', 'Pica in pregnancy means', '["Heartburn", "Morning sickness", "Craving and eating non-food substances such as clay or chalk", "Excessive thirst"]'::jsonb, 2, '✔ Craving and eating non-food substances such as clay or chalk: It may be linked to iron deficiency; clay can cause worm infection and poor iron absorption.

Why the other options are wrong:
✘ Morning sickness: Different.
✘ Heartburn: Different.
✘ Excessive thirst: Different.'),
('Midwifery · Antenatal Care', 'Weight gain over a whole pregnancy for a woman of normal BMI is usually about', '["Nothing", "30–40 kg", "11–16 kg", "1–2 kg"]'::jsonb, 2, '✔ 11–16 kg: Excessive or very low gain needs review.

Why the other options are wrong:
✘ 1–2 kg: Too low.
✘ 30–40 kg: Too high.
✘ Nothing: Weight gain is expected.'),
('Midwifery · Antenatal Care', 'Ultrasound in the first trimester is best for', '["Detecting all fetal anomalies", "Treating infections", "Determining the sex reliably", "Confirming viability, dating the pregnancy accurately and detecting multiple pregnancy"]'::jsonb, 3, '✔ Confirming viability, dating the pregnancy accurately and detecting multiple pregnancy: Crown–rump length is used for dating.

Why the other options are wrong:
✘ Determining the sex reliably: Not reliable early.
✘ Detecting all fetal anomalies: Anomaly scan is at 18–22 weeks.
✘ Treating infections: Not a treatment.'),
('Midwifery · Antenatal Care', 'The anomaly scan is usually done at', '["After delivery", "18–22 weeks", "6 weeks", "38 weeks"]'::jsonb, 1, '✔ 18–22 weeks: It checks fetal structure and placental site.

Why the other options are wrong:
✘ 6 weeks: Too early.
✘ 38 weeks: Too late for planning.
✘ After delivery: Not possible.'),
('Midwifery · Antenatal Care', 'Kick counting asks the mother to', '["Count kicks only once a month", "Ignore movements", "Notice her baby''s usual pattern of movements and report any reduction promptly", "Stop feeling movements after 30 weeks"]'::jsonb, 2, '✔ Notice her baby''s usual pattern of movements and report any reduction promptly: Do not wait until the next day.

Why the other options are wrong:
✘ Count kicks only once a month: Too infrequent.
✘ Ignore movements: Unsafe.
✘ Stop feeling movements after 30 weeks: Movements continue until labour.'),
('Midwifery · Antenatal Care', 'Smoking in pregnancy increases the risk of', '["Lower risk of miscarriage", "Low birth weight, preterm birth, stillbirth and sudden infant death", "Larger healthy babies", "Nothing"]'::jsonb, 1, '✔ Low birth weight, preterm birth, stillbirth and sudden infant death: Stopping at any stage helps.

Why the other options are wrong:
✘ Larger healthy babies: Not true.
✘ Lower risk of miscarriage: Not true.
✘ Nothing: Many risks.'),
('Midwifery · Antenatal Care', 'Alcohol in pregnancy may cause', '["Fetal alcohol spectrum disorder with growth restriction, facial features and learning problems", "No effect", "Improved fetal growth", "Taller babies"]'::jsonb, 0, '✔ Fetal alcohol spectrum disorder with growth restriction, facial features and learning problems: No safe amount is known.

Why the other options are wrong:
✘ Improved fetal growth: Not true.
✘ Taller babies: Not true.
✘ No effect: Harmful.'),
('Midwifery · Antenatal Care', 'A woman with epilepsy planning pregnancy should', '["Take no folic acid", "See her doctor before conception to review drugs and take high-dose folic acid", "Never get pregnant", "Stop all drugs suddenly"]'::jsonb, 1, '✔ See her doctor before conception to review drugs and take high-dose folic acid: Some antiepileptics cause birth defects.

Why the other options are wrong:
✘ Stop all drugs suddenly: Risks seizures.
✘ Never get pregnant: Many have healthy pregnancies.
✘ Take no folic acid: Higher dose is advised.'),
('Midwifery · Care of the Newborn', 'Neonatal tetanus presents at about 3–14 days with', '["High-pitched cry from birth only", "Diarrhoea only", "Jaundice only", "Inability to suck, stiffness, spasms and lockjaw"]'::jsonb, 3, '✔ Inability to suck, stiffness, spasms and lockjaw: Prevented by maternal Td vaccine and clean cord care.

Why the other options are wrong:
✘ High-pitched cry from birth only: Not typical.
✘ Diarrhoea only: Not typical.
✘ Jaundice only: Not typical.'),
('Midwifery · Care of the Newborn', 'The normal newborn''s first passing of meconium usually occurs within', '["1 hour always", "24 hours of birth", "1 week", "1 month"]'::jsonb, 1, '✔ 24 hours of birth: Delayed passage beyond 48 hours needs assessment.

Why the other options are wrong:
✘ 1 week: Too late.
✘ 1 hour always: Not required.
✘ 1 month: Far too late.'),
('Midwifery · Care of the Newborn', 'In the postnatal ward, "rooming-in" describes', '["The mother and baby stay together 24 hours a day", "The baby stays in a separate nursery", "Visitors stay overnight", "The mother leaves the hospital early alone"]'::jsonb, 0, '✔ The mother and baby stay together 24 hours a day: It supports breastfeeding and bonding.

Why the other options are wrong:
✘ The baby stays in a separate nursery: Opposite.
✘ The mother leaves the hospital early alone: Not the meaning.
✘ Visitors stay overnight: Not the meaning.'),
('Midwifery · Care of the Newborn', 'Signs of good bonding include', '["The mother holding, looking at, talking to and responding to her baby", "The mother refusing to see the baby", "Leaving the baby unattended always", "Rough handling"]'::jsonb, 0, '✔ The mother holding, looking at, talking to and responding to her baby: Skin-to-skin promotes bonding.

Why the other options are wrong:
✘ The mother refusing to see the baby: A concern.
✘ Rough handling: A concern.
✘ Leaving the baby unattended always: A concern.'),
('Midwifery · Care of the Newborn', 'Sudden infant death risk is reduced by', '["Heavy blankets over the face", "Smoking near the baby", "Placing babies on their back to sleep, avoiding smoking, and not overheating", "Placing babies face down to sleep"]'::jsonb, 2, '✔ Placing babies on their back to sleep, avoiding smoking, and not overheating: A firm flat sleep surface is advised.

Why the other options are wrong:
✘ Placing babies face down to sleep: Increases risk.
✘ Heavy blankets over the face: Increases risk.
✘ Smoking near the baby: Increases risk.'),
('GNS 312/321 · Child Health', 'A child with chronic diarrhoea for over 14 days (persistent diarrhoea) needs', '["Assessment for dehydration and malnutrition, continued feeding, zinc and referral if severe", "Stopping all food", "Antibiotics in all cases", "Antimotility drugs"]'::jsonb, 0, '✔ Assessment for dehydration and malnutrition, continued feeding, zinc and referral if severe: It is linked to malnutrition and HIV.

Why the other options are wrong:
✘ Stopping all food: Worsens malnutrition.
✘ Antibiotics in all cases: Not appropriate for all.
✘ Antimotility drugs: Not for children.'),
('GNS 312/321 · Child Health', 'Otitis media in a child presents with', '["Painful urination", "Itchy eyes", "Ear pain, fever and sometimes discharge, with a red bulging eardrum", "Bloody diarrhoea"]'::jsonb, 2, '✔ Ear pain, fever and sometimes discharge, with a red bulging eardrum: Antibiotics are given per guidelines.

Why the other options are wrong:
✘ Itchy eyes: Not typical.
✘ Bloody diarrhoea: Not typical.
✘ Painful urination: Not typical.'),
('GNS 312/321 · Child Health', 'A child with a pus discharge from the ear for over 14 days has', '["Normal wax", "No problem", "Chronic ear infection, treated by keeping the ear dry with wicking and topical antibiotics", "Acute ear infection only"]'::jsonb, 2, '✔ Chronic ear infection, treated by keeping the ear dry with wicking and topical antibiotics: Refer if not improving.

Why the other options are wrong:
✘ Normal wax: Not normal.
✘ Acute ear infection only: Over 14 days is chronic.
✘ No problem: Needs treatment.'),
('GNS 312/321 · Child Health', 'Iron supplements for children should be kept out of reach because', '["They taste bad", "Iron overdose is very dangerous to children", "They are harmless", "They expire quickly"]'::jsonb, 1, '✔ Iron overdose is very dangerous to children: It causes GI bleeding, shock and liver failure.

Why the other options are wrong:
✘ They are harmless: Not true.
✘ They taste bad: Not the reason.
✘ They expire quickly: Not the reason.'),
('GNS 312/321 · Child Health', 'A child with type 1 diabetes and vomiting should be checked for', '["Hearing", "Only temperature", "Nothing; it is a stomach bug", "Ketones and blood glucose, as DKA may be developing"]'::jsonb, 3, '✔ Ketones and blood glucose, as DKA may be developing: Seek medical help early.

Why the other options are wrong:
✘ Nothing; it is a stomach bug: Must exclude DKA.
✘ Only temperature: Not enough.
✘ Hearing: Not relevant.'),
('GNS 312/321 · Child Health', 'Child abuse may present with', '["Normal play bruises on shins only", "Injuries inconsistent with the history, delay in seeking care, fearfulness and poor growth", "Happy confident behaviour only", "Good growth and appropriate care"]'::jsonb, 1, '✔ Injuries inconsistent with the history, delay in seeking care, fearfulness and poor growth: Report concerns to the safeguarding lead.

Why the other options are wrong:
✘ Normal play bruises on shins only: Common in active children.
✘ Happy confident behaviour only: Not a sign.
✘ Good growth and appropriate care: Not a sign.'),
('GNS 312/321 · Child Health', 'A child with suspected meningitis should NOT have', '["Assessment of consciousness", "Prompt antibiotics", "A delay in antibiotics while waiting for tests", "Monitoring for shock"]'::jsonb, 2, '✔ A delay in antibiotics while waiting for tests: Give antibiotics urgently.

Why the other options are wrong:
✘ Prompt antibiotics: Should have.
✘ Assessment of consciousness: Should have.
✘ Monitoring for shock: Should have.'),
('GST 110–321 · General Studies', 'A paragraph should usually have', '["One main idea stated in a topic sentence, with supporting sentences", "Only headings", "No sentences", "Many unrelated ideas"]'::jsonb, 0, '✔ One main idea stated in a topic sentence, with supporting sentences: This makes writing clear.

Why the other options are wrong:
✘ Many unrelated ideas: Confusing.
✘ No sentences: Not a paragraph.
✘ Only headings: Not a paragraph.'),
('GST 110–321 · General Studies', 'In formal writing, contractions such as "don''t" are', '["Usually avoided, writing \"do not\" instead", "Abbreviations for drugs", "Always required", "Spelling mistakes"]'::jsonb, 0, '✔ Usually avoided, writing "do not" instead: Formal style is more precise.

Why the other options are wrong:
✘ Always required: Not true.
✘ Spelling mistakes: They are informal, not misspelt.
✘ Abbreviations for drugs: Not relevant.'),
('GST 110–321 · General Studies', 'The correct sentence is', '["\"The nurse give the patient his medication.\"", "\"The nurse given the patient medication.\"", "\"Gave the patient nurse medication.\"", "\"The nurse gave the patient his medication.\""]'::jsonb, 3, '✔ "The nurse gave the patient his medication.": Clear subject–verb–object order.

Why the other options are wrong:
✘ "The nurse give the patient his medication.": Wrong verb form.
✘ "Gave the patient nurse medication.": Wrong order.
✘ "The nurse given the patient medication.": Wrong verb form.'),
('GST 110–321 · General Studies', 'A homophone pair is', '["\"There\" and \"their\"", "\"Big\" and \"large\"", "\"Hot\" and \"cold\"", "\"Nurse\" and \"nurses\""]'::jsonb, 0, '✔ "There" and "their": They sound the same but have different meanings.

Why the other options are wrong:
✘ "Big" and "large": Synonyms.
✘ "Hot" and "cold": Antonyms.
✘ "Nurse" and "nurses": Singular and plural.'),
('GST 110–321 · General Studies', 'Inductive reasoning is', '["Guessing randomly", "Drawing general conclusions from specific observations", "Reasoning without evidence", "Deriving specific conclusions from general premises"]'::jsonb, 1, '✔ Drawing general conclusions from specific observations: Conclusions are probable, not certain.

Why the other options are wrong:
✘ Deriving specific conclusions from general premises: Deductive.
✘ Reasoning without evidence: Not inductive.
✘ Guessing randomly: Not reasoning.'),
('GST 110–321 · General Studies', 'A hasty generalisation fallacy is', '["Correct reasoning", "Drawing a broad conclusion from too few examples", "Attacking a person", "Circular reasoning"]'::jsonb, 1, '✔ Drawing a broad conclusion from too few examples: For example, judging all nurses by one rude nurse.

Why the other options are wrong:
✘ Attacking a person: Ad hominem.
✘ Circular reasoning: Begging the question.
✘ Correct reasoning: It is a fallacy.'),
('GST 110–321 · General Studies', 'The ethnic and cultural diversity of Nigeria means nurses should', '["Learn about and respect patients'' cultures, languages and beliefs", "Treat all cultures as the same as their own", "Mock unfamiliar practices", "Refuse to care for other groups"]'::jsonb, 0, '✔ Learn about and respect patients'' cultures, languages and beliefs: Culturally competent care improves outcomes.

Why the other options are wrong:
✘ Treat all cultures as the same as their own: Not respectful.
✘ Refuse to care for other groups: Unethical.
✘ Mock unfamiliar practices: Unprofessional.'),
('GST 110–321 · General Studies', 'Primary data in research are', '["Only published books", "Data from existing records or other studies", "Imaginary data", "Data collected directly by the researcher for the study"]'::jsonb, 3, '✔ Data collected directly by the researcher for the study: For example, questionnaires and interviews.

Why the other options are wrong:
✘ Data from existing records or other studies: Secondary data.
✘ Only published books: Secondary.
✘ Imaginary data: Fabrication.'),
('GST 110–321 · General Studies', 'Data fabrication in research is', '["Making up data and is serious misconduct", "Required by journals", "Acceptable if results look better", "The same as data analysis"]'::jsonb, 0, '✔ Making up data and is serious misconduct: It can harm patients and careers.

Why the other options are wrong:
✘ Acceptable if results look better: Never acceptable.
✘ The same as data analysis: Different.
✘ Required by journals: Not true.'),
('GST 110–321 · General Studies', 'The null hypothesis states that', '["The sample is large", "The study is invalid", "There is always a difference", "There is no difference or relationship between the variables"]'::jsonb, 3, '✔ There is no difference or relationship between the variables: Statistical tests try to reject it.

Why the other options are wrong:
✘ There is always a difference: That is the alternative hypothesis.
✘ The study is invalid: Not the meaning.
✘ The sample is large: Not the meaning.'),
('GST 110–321 · General Studies', 'A Likert scale measures', '["Attitudes on a range such as \"strongly agree\" to \"strongly disagree\"", "Body temperature", "Blood pressure", "Weight"]'::jsonb, 0, '✔ Attitudes on a range such as "strongly agree" to "strongly disagree": Common in nursing surveys.

Why the other options are wrong:
✘ Body temperature: Not a Likert scale.
✘ Blood pressure: Not a Likert scale.
✘ Weight: Not a Likert scale.'),
('GST 110–321 · General Studies', 'An entrepreneur nurse wants to open a home-care service. The first step is', '["Spending all savings without a plan", "Copying another business''s name", "Ignoring regulations", "Market research and a business plan, with registration and licensing"]'::jsonb, 3, '✔ Market research and a business plan, with registration and licensing: Understand demand and regulations.

Why the other options are wrong:
✘ Spending all savings without a plan: Risky.
✘ Copying another business''s name: Illegal.
✘ Ignoring regulations: Illegal.'),
('GST 110–321 · General Studies', 'Profit is calculated as', '["Only the money received", "Total costs minus revenue", "Revenue plus costs", "Total revenue minus total costs"]'::jsonb, 3, '✔ Total revenue minus total costs: A business needs profit to be sustainable.

Why the other options are wrong:
✘ Total costs minus revenue: That is a loss if positive.
✘ Revenue plus costs: Not profit.
✘ Only the money received: That is revenue.'),
('GST 110–321 · General Studies', 'Health insurance pools risk so that', '["Nobody pays", "Hospitals pay patients", "Contributions from many people pay for the care of those who fall ill", "Only the sick pay"]'::jsonb, 2, '✔ Contributions from many people pay for the care of those who fall ill: It protects against catastrophic costs.

Why the other options are wrong:
✘ Only the sick pay: Not pooling.
✘ Nobody pays: Not insurance.
✘ Hospitals pay patients: Not insurance.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 6 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 6 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 6 (Dec 2026)'
 group by programme order by programme;

commit;
