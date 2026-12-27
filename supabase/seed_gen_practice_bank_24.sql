-- General Nursing Practice Bank 24: Nutrition & Dietetics (GNS 112/227), matched to the new illustrated lessons
-- (27 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 112/227 · Nutrition & Dietetics: 27
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 112/227 · Nutrition & Dietetics', 'The six classes of nutrients are', '["Carbohydrates, proteins, fats, vitamins, minerals and water", "Rice, beans, meat, fish, eggs and fruit", "Breakfast, lunch and dinner", "Calories, fibre, salt and sugar only"]'::jsonb, 0, '✔ Carbohydrates, proteins, fats, vitamins, minerals and water: Macronutrients give energy; micronutrients are needed in small amounts but are essential.

Why the other options are wrong:
✘ Rice, beans, meat, fish, eggs and fruit: These are foods, not nutrient classes.
✘ Calories, fibre, salt and sugar only: Incomplete.
✘ Breakfast, lunch and dinner: These are meals.'),
('GNS 112/227 · Nutrition & Dietetics', 'One gram of carbohydrate provides about', '["4 kcal", "9 kcal", "7 kcal", "0 kcal"]'::jsonb, 0, '✔ 4 kcal: Protein also gives 4 kcal/g; fat gives 9 kcal/g and alcohol 7 kcal/g.

Why the other options are wrong:
✘ 9 kcal: That is fat.
✘ 7 kcal: That is alcohol.
✘ 0 kcal: Carbohydrate provides energy.'),
('GNS 112/227 · Nutrition & Dietetics', 'Garri, yam, rice and maize are mainly sources of', '["Protein", "Carbohydrate (energy foods)", "Iodine", "Vitamin C"]'::jsonb, 1, '✔ Carbohydrate (energy foods): They should be eaten with protein foods and vegetables for a balanced diet.

Why the other options are wrong:
✘ Protein: They are low in protein.
✘ Vitamin C: Not good sources.
✘ Iodine: Not good sources.'),
('GNS 112/227 · Nutrition & Dietetics', 'Combining rice with beans improves the diet because', '["It adds vitamin B12", "The two plant proteins complement each other to provide all the essential amino acids", "It makes the food fat-free", "It removes all carbohydrate"]'::jsonb, 1, '✔ The two plant proteins complement each other to provide all the essential amino acids: Cereals are low in lysine and legumes are low in methionine.

Why the other options are wrong:
✘ It removes all carbohydrate: Not correct.
✘ It makes the food fat-free: Not correct.
✘ It adds vitamin B12: Plant foods lack B12.'),
('GNS 112/227 · Nutrition & Dietetics', 'Dietary fibre is important because it', '["Causes diarrhoea in everyone", "Is a type of protein", "Prevents constipation and helps control blood glucose and cholesterol", "Provides most of the body''s energy"]'::jsonb, 2, '✔ Prevents constipation and helps control blood glucose and cholesterol: Sources include whole grains, beans, vegetables and fruit.

Why the other options are wrong:
✘ Provides most of the body''s energy: Fibre provides little energy.
✘ Is a type of protein: It is a carbohydrate.
✘ Causes diarrhoea in everyone: Not correct.'),
('GNS 112/227 · Nutrition & Dietetics', 'The fat-soluble vitamins are', '["A, B and C", "A, D, E and K", "Only vitamin D", "B and C"]'::jsonb, 1, '✔ A, D, E and K: They are stored in the body, so excess can be toxic, especially vitamins A and D.

Why the other options are wrong:
✘ B and C: These are water-soluble.
✘ A, B and C: B and C are water-soluble.
✘ Only vitamin D: A, E and K are also fat-soluble.'),
('GNS 112/227 · Nutrition & Dietetics', 'Red palm oil is a good dietary source of', '["Vitamin C", "Vitamin A (beta-carotene)", "Iron", "Iodine"]'::jsonb, 1, '✔ Vitamin A (beta-carotene): It helps prevent vitamin A deficiency and night blindness.

Why the other options are wrong:
✘ Vitamin C: Not a significant source.
✘ Iron: Not a significant source.
✘ Iodine: Not a source.'),
('GNS 112/227 · Nutrition & Dietetics', 'Pellagra, with dermatitis, diarrhoea and dementia, is caused by deficiency of', '["Niacin (vitamin B3)", "Vitamin A", "Zinc", "Vitamin K"]'::jsonb, 0, '✔ Niacin (vitamin B3): It is linked with maize-based diets low in niacin and tryptophan.

Why the other options are wrong:
✘ Vitamin A: Not correct.
✘ Vitamin K: Not correct.
✘ Zinc: Not correct.'),
('GNS 112/227 · Nutrition & Dietetics', 'Vitamin B12 deficiency is most likely in', '["Strict vegans and people who lack intrinsic factor (pernicious anaemia)", "People who drink milk daily", "People who eat a lot of meat", "Children who eat eggs"]'::jsonb, 0, '✔ Strict vegans and people who lack intrinsic factor (pernicious anaemia): B12 is found only in animal foods.

Why the other options are wrong:
✘ People who eat a lot of meat: Meat is a good source.
✘ People who drink milk daily: Milk contains B12.
✘ Children who eat eggs: Eggs contain B12.'),
('GNS 112/227 · Nutrition & Dietetics', 'Rickets in children is mainly caused by lack of', '["Iron", "Vitamin C", "Vitamin D (and calcium)", "Vitamin A"]'::jsonb, 2, '✔ Vitamin D (and calcium): Signs include bowed legs, wrist widening, delayed fontanelle closure and rachitic rosary.

Why the other options are wrong:
✘ Vitamin C: Causes scurvy.
✘ Vitamin A: Causes night blindness.
✘ Iron: Causes anaemia.'),
('GNS 112/227 · Nutrition & Dietetics', 'Plant iron absorption is improved by eating it with', '["Large amounts of milk", "Vitamin C-rich foods such as oranges or tomatoes", "Antacids", "Strong tea"]'::jsonb, 1, '✔ Vitamin C-rich foods such as oranges or tomatoes: Tea, coffee and calcium taken with meals reduce absorption.

Why the other options are wrong:
✘ Strong tea: Reduces absorption.
✘ Large amounts of milk: Calcium reduces absorption.
✘ Antacids: Reduce absorption.'),
('GNS 112/227 · Nutrition & Dietetics', 'Goitre caused by iodine deficiency is prevented in Nigeria mainly by', '["Taking vitamin C", "Eating more rice", "Drinking more water", "Universal salt iodisation"]'::jsonb, 3, '✔ Universal salt iodisation: Iodised salt should be stored covered, away from heat and light.

Why the other options are wrong:
✘ Eating more rice: Not an iodine source.
✘ Taking vitamin C: Not related.
✘ Drinking more water: Not related.'),
('GNS 112/227 · Nutrition & Dietetics', 'Water-soluble vitamins are lost when vegetables are', '["Eaten raw after washing", "Stored covered for a short time", "Boiled for a long time in a lot of water and the water is thrown away", "Steamed briefly"]'::jsonb, 2, '✔ Boiled for a long time in a lot of water and the water is thrown away: Cook briefly in little water or steam them.

Why the other options are wrong:
✘ Eaten raw after washing: Preserves vitamins.
✘ Steamed briefly: Preserves more vitamins.
✘ Stored covered for a short time: Little loss.'),
('GNS 112/227 · Nutrition & Dietetics', 'A 60 kg adult who is 1.60 m tall has a BMI of about', '["16", "30", "23.4", "37.5"]'::jsonb, 2, '✔ 23.4: 60 ÷ (1.6 × 1.6) = 60 ÷ 2.56 = 23.4, which is in the normal range.

Why the other options are wrong:
✘ 37.5: That divides by height only.
✘ 30: Not correct.
✘ 16: Not correct.'),
('GNS 112/227 · Nutrition & Dietetics', 'In adults, a BMI of 27 indicates', '["Overweight", "Underweight", "Obesity", "Normal weight"]'::jsonb, 0, '✔ Overweight: Normal is 18.5–24.9, overweight 25–29.9 and obese 30 or more.

Why the other options are wrong:
✘ Normal weight: Above normal.
✘ Obesity: Obesity starts at 30.
✘ Underweight: Underweight is below 18.5.'),
('GNS 112/227 · Nutrition & Dietetics', 'The "ABCD" of nutritional assessment stands for', '["Appetite, Bowels, Colour, Diet", "Anthropometry, Biochemistry, Clinical signs and Dietary history", "Age, BMI, Calories, Drugs", "Airway, Breathing, Circulation, Disability"]'::jsonb, 1, '✔ Anthropometry, Biochemistry, Clinical signs and Dietary history: Using all four gives a fuller picture of nutritional status.

Why the other options are wrong:
✘ Airway, Breathing, Circulation, Disability: That is emergency assessment.
✘ Appetite, Bowels, Colour, Diet: Not the standard framework.
✘ Age, BMI, Calories, Drugs: Not the standard framework.'),
('GNS 112/227 · Nutrition & Dietetics', 'Unplanned weight loss is clinically significant when it is more than', '["5–10% of body weight in 3–6 months", "0.5% in a year", "Any change at all", "1 kg in a year"]'::jsonb, 0, '✔ 5–10% of body weight in 3–6 months: It is a key part of malnutrition screening tools such as MUST.

Why the other options are wrong:
✘ 0.5% in a year: Not significant.
✘ 1 kg in a year: Not significant.
✘ Any change at all: Small changes are normal.'),
('GNS 112/227 · Nutrition & Dietetics', 'A good diet for a patient with type 2 diabetes includes', '["Only white rice and white bread", "Regular meals with high-fibre, low glycaemic index foods such as beans, unripe plantain and whole grains, and few sugary drinks", "Unlimited soft drinks", "Skipping breakfast to reduce sugar"]'::jsonb, 1, '✔ Regular meals with high-fibre, low glycaemic index foods such as beans, unripe plantain and whole grains, and few sugary drinks: Portion control and physical activity help.

Why the other options are wrong:
✘ Skipping breakfast to reduce sugar: Risk of hypoglycaemia on medication.
✘ Unlimited soft drinks: Raise glucose rapidly.
✘ Only white rice and white bread: High glycaemic index.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with heart failure should be advised to', '["Drink unlimited fluids", "Limit salt to less than 5 g a day, avoid seasoning cubes and processed foods, and follow any fluid restriction", "Increase salt to improve taste", "Eat fried foods daily"]'::jsonb, 1, '✔ Limit salt to less than 5 g a day, avoid seasoning cubes and processed foods, and follow any fluid restriction: Salt causes fluid retention.

Why the other options are wrong:
✘ Increase salt to improve taste: Worsens fluid retention.
✘ Drink unlimited fluids: May worsen overload.
✘ Eat fried foods daily: Increase heart disease risk.'),
('GNS 112/227 · Nutrition & Dietetics', 'Foods high in potassium that patients with advanced CKD may need to limit include', '["Bananas, oranges, dried fruit, plantain and tomatoes", "Apples and pineapple in small portions", "Water", "Rice and bread"]'::jsonb, 0, '✔ Bananas, oranges, dried fruit, plantain and tomatoes: High potassium can cause dangerous heart rhythms in kidney failure.

Why the other options are wrong:
✘ Rice and bread: Lower in potassium.
✘ Apples and pineapple in small portions: Lower in potassium.
✘ Water: Not a potassium source.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with major burns needs a diet that is', '["Low in calories", "High in energy and protein, started early", "Fluid only for 2 weeks", "Low in protein"]'::jsonb, 1, '✔ High in energy and protein, started early: Healing and fighting infection greatly increase nutritional needs.

Why the other options are wrong:
✘ Low in protein: Delays healing.
✘ Fluid only for 2 weeks: Inadequate.
✘ Low in calories: Inadequate.'),
('GNS 112/227 · Nutrition & Dietetics', 'Before giving a feed through a nasogastric tube, its position is confirmed by', '["Aspirating gastric contents and checking that the pH is 5.5 or below", "Using blue litmus paper", "Asking the patient to speak", "Blowing air and listening with a stethoscope (whoosh test)"]'::jsonb, 0, '✔ Aspirating gastric contents and checking that the pH is 5.5 or below: If pH is above 5.5 or there is no aspirate, do not feed and seek a chest X-ray if still unsure.

Why the other options are wrong:
✘ Blowing air and listening with a stethoscope (whoosh test): Unreliable.
✘ Using blue litmus paper: Unreliable.
✘ Asking the patient to speak: Not reliable.'),
('GNS 112/227 · Nutrition & Dietetics', 'During and after nasogastric feeding, the patient should be positioned', '["Head down", "Flat on the back", "Sitting up at least 30–45° and kept upright for 30–60 minutes after the feed", "Prone"]'::jsonb, 2, '✔ Sitting up at least 30–45° and kept upright for 30–60 minutes after the feed: This reduces the risk of aspiration pneumonia.

Why the other options are wrong:
✘ Flat on the back: Increases aspiration risk.
✘ Head down: Increases aspiration.
✘ Prone: Not appropriate.'),
('GNS 112/227 · Nutrition & Dietetics', 'Parenteral nutrition is indicated when', '["The gut cannot be used, for example bowel obstruction, severe pancreatitis or short bowel syndrome", "The patient has a mild cold", "The patient refuses vegetables", "The patient can eat normally"]'::jsonb, 0, '✔ The gut cannot be used, for example bowel obstruction, severe pancreatitis or short bowel syndrome: It is given through a central line and carries risks of infection and high glucose.

Why the other options are wrong:
✘ The patient can eat normally: Oral feeding is preferred.
✘ The patient has a mild cold: Not indicated.
✘ The patient refuses vegetables: Not indicated.'),
('GNS 112/227 · Nutrition & Dietetics', 'Refeeding syndrome is prevented by', '["Withholding thiamine", "Starting feeding slowly in severely malnourished patients, giving thiamine, and monitoring phosphate, potassium and magnesium", "Giving a very large meal at once", "Avoiding all monitoring"]'::jsonb, 1, '✔ Starting feeding slowly in severely malnourished patients, giving thiamine, and monitoring phosphate, potassium and magnesium: Rapid feeding shifts these electrolytes into cells.

Why the other options are wrong:
✘ Giving a very large meal at once: Causes refeeding syndrome.
✘ Avoiding all monitoring: Unsafe.
✘ Withholding thiamine: Thiamine is needed.'),
('GNS 112/227 · Nutrition & Dietetics', 'The extra daily energy needed in late pregnancy is about', '["None", "3,000 kcal", "300 kcal", "30 kcal"]'::jsonb, 2, '✔ 300 kcal: Breastfeeding needs about 500 kcal extra per day.

Why the other options are wrong:
✘ 3,000 kcal: Far too much.
✘ 30 kcal: Too little.
✘ None: Extra energy is needed.'),
('GNS 112/227 · Nutrition & Dietetics', 'Older adults are at risk of malnutrition because of', '["Increased metabolic rate", "Eating too much always", "Needing no protein", "Poor teeth or dentures, swallowing problems, reduced appetite, memory problems, poverty and loneliness"]'::jsonb, 3, '✔ Poor teeth or dentures, swallowing problems, reduced appetite, memory problems, poverty and loneliness: Assess and support eating, and involve family.

Why the other options are wrong:
✘ Increased metabolic rate: Metabolism usually slows.
✘ Needing no protein: Protein needs remain.
✘ Eating too much always: Not typical.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 24 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 24 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 24 (Dec 2026)'
 group by programme order by programme;

commit;
