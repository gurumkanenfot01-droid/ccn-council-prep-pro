-- General Nursing & Midwifery: class notes question bank (maternal & public health nutrition, growth monitoring, National Labour Care Guide, digestive nursing, midwifery OSCE checklists)
-- (217 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- General Nursing & Midwifery bank (same wording) is skipped. Only the General Nursing & Midwifery app sees these.
--   GNS 111–221 · Foundation of Nursing: 5
--   GNS 112/227 · Nutrition & Dietetics: 24
--   GNS 122–320 · Medical-Surgical Nursing: 40
--   GNS 312/321 · Child Health: 27
--   Midwifery · Antenatal Care: 48
--   Midwifery · Care of the Newborn: 10
--   Midwifery · Family Planning & Reproductive Health: 9
--   Midwifery · Labour & Delivery: 46
--   Midwifery · Obstetric Emergencies: 8
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Midwifery · Antenatal Care', 'What is the most common cause of anaemia in pregnancy?', '["Iron deficiency", "Folate deficiency", "Physiological anaemia", "Vitamin D deficiency"]'::jsonb, 0, '✔ Iron deficiency: Iron needs rise sharply in pregnancy (extra red cells for the mother, the baby and the placenta), and most women start pregnancy with low iron stores. About half of anaemia in pregnancy is due to iron deficiency, which is why routine iron and folic acid supplements are given.

Why the other options are wrong:
✘ Folate deficiency: Folate deficiency causes megaloblastic anaemia and does occur, but far less often than iron deficiency.
✘ Vitamin D deficiency: Vitamin D affects calcium and bone; it does not cause anaemia.
✘ Physiological anaemia: The fall in Hb from haemodilution is a normal change, not true anaemia; the commonest true anaemia is iron deficiency.'),
('Midwifery · Antenatal Care', 'In pregnancy, anaemia is diagnosed when the haemoglobin is below:', '["11.0 g/dL (10.5 g/dL in the second trimester)", "12.0 g/dL at all stages", "9.5 g/dL", "13.0 g/dL"]'::jsonb, 0, '✔ 11.0 g/dL (10.5 g/dL in the second trimester): WHO cut-off in pregnancy is Hb < 11 g/dL. In the second trimester, when haemodilution is greatest, a lower cut-off of 10.5 g/dL is often used.

Why the other options are wrong:
✘ 12.0 g/dL at all stages: 12 g/dL is the cut-off for non-pregnant women.
✘ 9.5 g/dL: Too low; many anaemic women would be missed.
✘ 13.0 g/dL: This is the cut-off for adult men.'),
('Midwifery · Antenatal Care', 'Physiological anaemia of pregnancy is caused by:', '["Iron deficiency", "Plasma volume rising more than red cell mass", "Blood loss in early pregnancy", "Folate deficiency"]'::jsonb, 1, '✔ Plasma volume rising more than red cell mass: Plasma volume rises by about 40–50% while red cell mass rises by only about 20–30%, so the blood is diluted and Hb falls even though total red cells increase.

Why the other options are wrong:
✘ Iron deficiency: That is true (pathological) anaemia, not physiological anaemia.
✘ Folate deficiency: That causes megaloblastic anaemia, a pathological anaemia.
✘ Blood loss in early pregnancy: Bleeding causes anaemia from loss, not the physiological dilution of pregnancy.'),
('Midwifery · Antenatal Care', 'The most common risk factor for iron deficiency in pregnancy is:', '["Obesity", "Poor dietary iron intake", "Smoking", "Vitamin C deficiency"]'::jsonb, 1, '✔ Poor dietary iron intake: Diets low in iron-rich foods (meat, fish, liver, beans, dark green leaves) cannot meet the high demand of pregnancy. Malaria, hookworm and closely spaced pregnancies add to the problem.

Why the other options are wrong:
✘ Vitamin C deficiency: Vitamin C helps iron absorption, but lack of it is not the main cause.
✘ Smoking: Smoking harms pregnancy in many ways but is not the main cause of iron deficiency.
✘ Obesity: Obesity is not the usual cause of iron deficiency in pregnancy.'),
('Midwifery · Antenatal Care', 'The main purpose of folic acid supplements around conception and early pregnancy is to:', '["Treat iron deficiency anaemia", "Prevent pre-eclampsia", "Prevent neural tube defects", "Prevent gestational diabetes"]'::jsonb, 2, '✔ Prevent neural tube defects: Folic acid taken before conception and in the first weeks of pregnancy lowers the risk of spina bifida and anencephaly, because the neural tube closes by about day 28 after conception.

Why the other options are wrong:
✘ Prevent gestational diabetes: Folic acid has no proven role in preventing GDM.
✘ Prevent pre-eclampsia: Calcium (where intake is low) and low-dose aspirin (for high-risk women) are used for this, not folic acid.
✘ Treat iron deficiency anaemia: Iron treats iron deficiency; folic acid treats folate deficiency.'),
('Midwifery · Antenatal Care', 'The usual daily folic acid supplement recommended for a pregnant woman is:', '["4 grams", "400 micrograms", "60 milligrams", "40 micrograms"]'::jsonb, 1, '✔ 400 micrograms: WHO recommends 400 mcg (0.4 mg) daily, ideally starting before conception. Women who had a baby with a neural tube defect, or take anti-epileptic drugs, need a higher dose (about 4–5 mg).

Why the other options are wrong:
✘ 40 micrograms: Too small to protect against neural tube defects.
✘ 4 grams: A gross overdose; the high-risk dose is 4–5 milligrams, not grams.
✘ 60 milligrams: 60 mg is a typical dose of elemental iron, not folic acid.'),
('Midwifery · Antenatal Care', 'The WHO daily iron and folic acid supplement for pregnant women is:', '["5 mg iron with 5 mg folic acid", "30–60 mg elemental iron with 400 mcg folic acid", "200 mg elemental iron with no folic acid", "400 mg iron with 30 mg folic acid"]'::jsonb, 1, '✔ 30–60 mg elemental iron with 400 mcg folic acid: This combination is given daily throughout pregnancy to prevent maternal anaemia, low birth weight and preterm birth. Where anaemia is common (≥ 40%), 60 mg is preferred.

Why the other options are wrong:
✘ 5 mg iron with 5 mg folic acid: The iron dose is far too low.
✘ 200 mg elemental iron with no folic acid: Higher than the prevention dose and omits folic acid.
✘ 400 mg iron with 30 mg folic acid: The numbers are reversed and both are wrong.'),
('Midwifery · Antenatal Care', 'How long should iron supplements be continued after delivery in places where anaemia is common?', '["For 6–12 weeks after delivery", "Stop on the day of delivery", "Only if she is breastfeeding twins", "For 2 years"]'::jsonb, 0, '✔ For 6–12 weeks after delivery: Postnatal iron (with or without folic acid) for 6–12 weeks helps the mother recover from blood loss at delivery and the demands of pregnancy.

Why the other options are wrong:
✘ Stop on the day of delivery: Iron stores are often low after delivery; stopping immediately is not advised.
✘ For 2 years: Routine postnatal supplementation is not continued this long.
✘ Only if she is breastfeeding twins: Postnatal iron is recommended for all women in high-anaemia settings.'),
('Midwifery · Antenatal Care', 'Calcium supplements are recommended for pregnant women with low dietary calcium mainly to:', '["Reduce the risk of pre-eclampsia", "Prevent malaria", "Prevent neural tube defects", "Increase breast milk volume"]'::jsonb, 0, '✔ Reduce the risk of pre-eclampsia: WHO recommends 1.5–2.0 g of elemental calcium daily from 20 weeks where intake is low, because it reduces pre-eclampsia. It is taken at a different time from iron because calcium reduces iron absorption.

Why the other options are wrong:
✘ Prevent neural tube defects: That is the role of folic acid.
✘ Prevent malaria: IPTp-SP and insecticide-treated nets prevent malaria.
✘ Increase breast milk volume: Calcium does not increase milk volume.'),
('Midwifery · Antenatal Care', 'Why should a pregnant woman take her calcium tablet several hours apart from her iron tablet?', '["Calcium causes constipation only with iron", "Iron destroys calcium in the stomach", "Calcium reduces the absorption of iron", "Together they cause pre-eclampsia"]'::jsonb, 2, '✔ Calcium reduces the absorption of iron: Taking them together lowers the iron absorbed. Advise taking them at different meals (for example iron at night and calcium with meals).

Why the other options are wrong:
✘ Iron destroys calcium in the stomach: Iron does not destroy calcium.
✘ Together they cause pre-eclampsia: There is no such effect.
✘ Calcium causes constipation only with iron: Both may cause constipation, but that is not the reason for separating them.'),
('Midwifery · Antenatal Care', 'Deworming of pregnant women in areas where worms are common is given:', '["Weekly throughout pregnancy", "After the first trimester, as a single dose of albendazole 400 mg or mebendazole 500 mg", "Never in pregnancy", "In the first trimester only"]'::jsonb, 1, '✔ After the first trimester, as a single dose of albendazole 400 mg or mebendazole 500 mg: Hookworm causes blood loss and anaemia. A single dose after the first trimester is safe and reduces anaemia; deworming is avoided in the first trimester, when organs are forming.

Why the other options are wrong:
✘ In the first trimester only: Anthelmintics are avoided in the first trimester.
✘ Weekly throughout pregnancy: A single dose is enough.
✘ Never in pregnancy: Deworming after the first trimester is recommended where worms are common.'),
('Midwifery · Antenatal Care', 'A pregnant woman''s mid-upper arm circumference (MUAC) suggests undernutrition when it is below:', '["11.5 cm", "30 cm", "12.5 cm", "23 cm"]'::jsonb, 3, '✔ 23 cm: MUAC < 23 cm is the cut-off used in many programmes to identify undernourished pregnant women for nutrition support. MUAC is useful because it changes little in pregnancy, unlike weight.

Why the other options are wrong:
✘ 30 cm: Most healthy women would be wrongly labelled undernourished.
✘ 11.5 cm: That is the cut-off for severe acute malnutrition in children 6–59 months.
✘ 12.5 cm: That is the cut-off for moderate acute malnutrition in children.'),
('Midwifery · Antenatal Care', 'Why is MUAC useful for assessing the nutrition of a pregnant woman?', '["It shows the baby''s weight", "It must be measured on the dominant arm only", "It changes very little during pregnancy, unlike weight", "It measures haemoglobin"]'::jsonb, 2, '✔ It changes very little during pregnancy, unlike weight: Weight rises with the baby, fluid and placenta, so weight alone is misleading. MUAC reflects her own muscle and fat stores.

Why the other options are wrong:
✘ It shows the baby''s weight: MUAC is a measure of the mother, not the baby.
✘ It measures haemoglobin: Hb needs a blood test.
✘ It must be measured on the dominant arm only: MUAC is usually measured on the non-dominant (left) arm; that is not the reason it is useful.'),
('Midwifery · Antenatal Care', 'The recommended total weight gain in pregnancy for a woman with a normal pre-pregnancy BMI (18.5–24.9) is about:', '["5–9 kg", "25–30 kg", "11.5–16 kg", "2–4 kg"]'::jsonb, 2, '✔ 11.5–16 kg: A normal-weight woman should gain about 11.5–16 kg. Underweight women need more (12.5–18 kg); overweight women less (7–11.5 kg); obese women less still (5–9 kg).

Why the other options are wrong:
✘ 2–4 kg: Too little; this risks low birth weight.
✘ 25–30 kg: Too much; this risks GDM, big babies and retained weight.
✘ 5–9 kg: This is the range for obese women.'),
('Midwifery · Antenatal Care', 'An underweight woman (BMI < 18.5) should aim to gain about how much weight in pregnancy?', '["12.5–18 kg", "No weight gain", "7–11.5 kg", "5–9 kg"]'::jsonb, 0, '✔ 12.5–18 kg: Underweight women have small reserves, so they need more weight gain to protect the baby from low birth weight.

Why the other options are wrong:
✘ 5–9 kg: This is the target for obese women.
✘ 7–11.5 kg: This is the target for overweight women.
✘ No weight gain: All pregnant women need some weight gain.'),
('Midwifery · Antenatal Care', 'A pregnant woman needs about how much extra energy per day in the second and third trimesters?', '["No extra energy at any stage", "About 300–500 kcal more than before pregnancy", "2000 kcal extra", "Double her usual intake"]'::jsonb, 1, '✔ About 300–500 kcal more than before pregnancy: Energy needs rise mainly after the first trimester, roughly an extra meal or snack. "Eating for two" (doubling food) is a myth that leads to excess weight gain.

Why the other options are wrong:
✘ Double her usual intake: "Eating for two" is not correct and causes excess weight gain.
✘ No extra energy at any stage: Energy needs do rise in later pregnancy.
✘ 2000 kcal extra: Far too much.'),
('Midwifery · Antenatal Care', 'Daily protein needs in pregnancy are about:', '["60–75 g per day", "5–10 g per day", "Protein is not needed in pregnancy", "200–250 g per day"]'::jsonb, 0, '✔ 60–75 g per day: Protein builds the baby''s tissues, placenta, uterus, breasts and extra blood. Good sources include beans, fish, eggs, meat, milk and groundnuts.

Why the other options are wrong:
✘ 5–10 g per day: Far too little.
✘ 200–250 g per day: Far too much.
✘ Protein is not needed in pregnancy: Protein need increases in pregnancy.'),
('Midwifery · Antenatal Care', 'The recommended daily iron intake (diet plus supplements) for a pregnant woman is about:', '["0.4 mg", "27 mg", "270 mg", "2.7 mg"]'::jsonb, 1, '✔ 27 mg: Pregnancy almost doubles iron needs (from about 18 mg to about 27 mg per day). Diet alone rarely meets this, so supplements are given.

Why the other options are wrong:
✘ 2.7 mg: Too little.
✘ 270 mg: Far too much.
✘ 0.4 mg: That is the folic acid dose (400 mcg).'),
('Midwifery · Antenatal Care', 'Which food eaten with an iron-rich meal increases iron absorption?', '["Milk", "Orange or other vitamin C-rich fruit", "Tea", "Bran"]'::jsonb, 1, '✔ Orange or other vitamin C-rich fruit: Vitamin C converts iron to a form that is easier to absorb, especially plant (non-haem) iron.

Why the other options are wrong:
✘ Tea: Tannins in tea reduce iron absorption; tea should be taken between meals.
✘ Milk: Calcium in milk reduces iron absorption.
✘ Bran: Phytates in bran reduce iron absorption.'),
('Midwifery · Antenatal Care', 'Which drink should a pregnant woman avoid with meals because it reduces iron absorption?', '["Tea or coffee", "Water", "Tomato juice", "Orange juice"]'::jsonb, 0, '✔ Tea or coffee: Tannins and polyphenols bind iron. Advise taking tea or coffee at least an hour away from meals and iron tablets.

Why the other options are wrong:
✘ Orange juice: Vitamin C increases iron absorption.
✘ Water: Water does not affect iron absorption.
✘ Tomato juice: Tomato is rich in vitamin C and helps absorption.'),
('Midwifery · Antenatal Care', 'Iodine deficiency in pregnancy most seriously causes:', '["Scurvy", "Brain damage in the baby (cretinism) and miscarriage", "Night blindness", "Neural tube defects"]'::jsonb, 1, '✔ Brain damage in the baby (cretinism) and miscarriage: Iodine is needed for thyroid hormone, which drives fetal brain development. Iodised salt is the main prevention.

Why the other options are wrong:
✘ Neural tube defects: That is folic acid deficiency.
✘ Night blindness: That is vitamin A deficiency.
✘ Scurvy: That is vitamin C deficiency.'),
('Midwifery · Antenatal Care', 'The best way to prevent iodine deficiency in a community is:', '["Use of iodised salt", "Taking iron tablets", "Boiling drinking water", "Eating more cassava"]'::jsonb, 0, '✔ Use of iodised salt: Universal salt iodisation is cheap and reaches everyone. Pregnant women may also receive iodine supplements where iodised salt coverage is low.

Why the other options are wrong:
✘ Eating more cassava: Cassava contains goitrogens and can worsen iodine deficiency.
✘ Taking iron tablets: Iron does not supply iodine.
✘ Boiling drinking water: Boiling kills germs but adds no iodine.'),
('Midwifery · Antenatal Care', 'Vitamin A supplements in high doses are avoided in early pregnancy because:', '["It causes iron deficiency", "It causes neural tube defects only when deficient", "Excess vitamin A can cause birth defects", "It stops breast milk production"]'::jsonb, 2, '✔ Excess vitamin A can cause birth defects: High-dose vitamin A (retinol) is teratogenic. In pregnancy it is only given in low doses where deficiency is a public health problem, mainly to prevent night blindness.

Why the other options are wrong:
✘ It causes neural tube defects only when deficient: The danger in question is excess, not deficiency.
✘ It causes iron deficiency: Vitamin A does not cause iron deficiency.
✘ It stops breast milk production: It has no such effect.'),
('Midwifery · Antenatal Care', 'Which is a common sign of vitamin A deficiency in a pregnant woman?', '["Night blindness", "Bleeding gums", "Bowed legs", "Goitre"]'::jsonb, 0, '✔ Night blindness: Difficulty seeing in dim light is an early sign. In children, vitamin A deficiency can progress to xerophthalmia and blindness.

Why the other options are wrong:
✘ Goitre: That is iodine deficiency.
✘ Bleeding gums: That is vitamin C deficiency.
✘ Bowed legs: That is vitamin D deficiency (rickets) in children.'),
('Midwifery · Antenatal Care', 'The recommended calcium intake in pregnancy is about:', '["Calcium is not needed in pregnancy", "1000–1300 mg per day", "10–13 mg per day", "10 g per day"]'::jsonb, 1, '✔ 1000–1300 mg per day: Calcium builds the baby''s bones and teeth. Adolescents need the upper level. Where intake is low, supplements of 1.5–2.0 g are advised to reduce pre-eclampsia.

Why the other options are wrong:
✘ 10–13 mg per day: Far too little.
✘ 10 g per day: Far too much.
✘ Calcium is not needed in pregnancy: Calcium need is important in pregnancy.'),
('Midwifery · Antenatal Care', 'About how much vitamin D is recommended daily in pregnancy?', '["Vitamin D is not needed", "6 IU", "600 IU", "60,000 IU daily"]'::jsonb, 2, '✔ 600 IU: Vitamin D helps calcium absorption and bone formation in the baby. Sunlight on the skin is the main source.

Why the other options are wrong:
✘ 6 IU: Too little.
✘ 60,000 IU daily: A dangerous overdose if taken daily.
✘ Vitamin D is not needed: Vitamin D is needed for bone health.'),
('Midwifery · Antenatal Care', 'Which group of pregnant women has the highest nutritional risk?', '["Women aged 25–30 with a normal BMI", "Women with a normal Hb at booking", "Women who gained 12 kg in pregnancy", "Adolescent girls"]'::jsonb, 3, '✔ Adolescent girls: A pregnant teenager is still growing, so she and her baby compete for nutrients. She needs extra energy, protein, iron and calcium and close follow-up.

Why the other options are wrong:
✘ Women aged 25–30 with a normal BMI: This group has the lowest risk.
✘ Women who gained 12 kg in pregnancy: That is a normal weight gain.
✘ Women with a normal Hb at booking: A normal Hb is reassuring.'),
('Midwifery · Antenatal Care', 'Pica in pregnancy refers to:', '["Eating only fruit", "Loss of appetite", "Craving and eating non-food items such as clay or chalk", "Severe vomiting in pregnancy"]'::jsonb, 2, '✔ Craving and eating non-food items such as clay or chalk: Pica (for example eating clay, "nzu") is common and may be linked to iron deficiency. Clay can block iron absorption and may contain worms or lead, so the midwife should check for anaemia and counsel.

Why the other options are wrong:
✘ Severe vomiting in pregnancy: That is hyperemesis gravidarum.
✘ Loss of appetite: That is anorexia.
✘ Eating only fruit: That is not pica.'),
('Midwifery · Antenatal Care', 'A woman with hyperemesis gravidarum is most at risk of which vitamin deficiency?', '["Vitamin K", "Vitamin A", "Thiamine (vitamin B1), which can cause Wernicke''s encephalopathy", "Vitamin D"]'::jsonb, 2, '✔ Thiamine (vitamin B1), which can cause Wernicke''s encephalopathy: Prolonged vomiting depletes thiamine. It must be given before glucose-containing IV fluids, because glucose can trigger Wernicke''s encephalopathy.

Why the other options are wrong:
✘ Vitamin K: Not the classical risk in hyperemesis.
✘ Vitamin A: Not the classical risk.
✘ Vitamin D: Not the classical risk.'),
('Midwifery · Antenatal Care', 'The best advice for a pregnant woman with heartburn is:', '["Lie flat after every meal", "Eat one large meal at night", "Eat small frequent meals and avoid lying flat soon after eating", "Drink plenty of coffee"]'::jsonb, 2, '✔ Eat small frequent meals and avoid lying flat soon after eating: Progesterone relaxes the lower oesophageal sphincter and the uterus pushes on the stomach. Small meals, sitting upright after meals and a raised head of bed help.

Why the other options are wrong:
✘ Eat one large meal at night: A large late meal makes reflux worse.
✘ Lie flat after every meal: Lying flat worsens reflux.
✘ Drink plenty of coffee: Caffeine can worsen heartburn.'),
('Midwifery · Antenatal Care', 'Constipation in pregnancy is best managed first by:', '["Strong stimulant laxatives every day", "Stopping all food", "More fibre, fruit, vegetables and fluids, plus activity", "Enemas every morning"]'::jsonb, 2, '✔ More fibre, fruit, vegetables and fluids, plus activity: Progesterone slows the gut and iron tablets add to constipation. Diet, water and walking are the first step; mild laxatives only if needed.

Why the other options are wrong:
✘ Strong stimulant laxatives every day: Not first-line; they can cause cramps.
✘ Stopping all food: Harmful and unnecessary.
✘ Enemas every morning: Not first-line.'),
('Midwifery · Antenatal Care', 'Exclusive breastfeeding increases a mother''s energy needs by about:', '["Nothing extra", "50 kcal per day", "500 kcal per day", "2000 kcal per day"]'::jsonb, 2, '✔ 500 kcal per day: Making milk uses energy. A lactating mother needs about 500 kcal extra and plenty of fluids.

Why the other options are wrong:
✘ 50 kcal per day: Too little.
✘ 2000 kcal per day: Far too much.
✘ Nothing extra: Lactation does increase energy needs.'),
('Midwifery · Antenatal Care', 'Which of the following is NOT a risk factor for gestational diabetes?', '["Family history of diabetes", "Obesity", "Smoking", "Older maternal age"]'::jsonb, 2, '✔ Smoking: Smoking harms pregnancy (low birth weight, placental problems) but is not a recognised GDM risk factor. Key risk factors are obesity, older age, family history of diabetes, previous GDM, previous big baby and polycystic ovaries.

Why the other options are wrong:
✘ Obesity: Obesity is a major risk factor.
✘ Family history of diabetes: A first-degree relative with diabetes raises the risk.
✘ Older maternal age: Risk rises with age.'),
('Midwifery · Antenatal Care', 'The main cause of gestational diabetes is:', '["Increased insulin resistance caused by placental hormones", "Eating sugar in the first trimester", "Destruction of beta cells by antibodies", "Vitamin D deficiency"]'::jsonb, 0, '✔ Increased insulin resistance caused by placental hormones: Human placental lactogen, cortisol and other hormones reduce the action of insulin. If the pancreas cannot produce enough extra insulin, blood glucose rises.

Why the other options are wrong:
✘ Destruction of beta cells by antibodies: That is type 1 diabetes.
✘ Vitamin D deficiency: Not the main cause.
✘ Eating sugar in the first trimester: Diet alone does not cause GDM.'),
('Midwifery · Antenatal Care', 'Which complication in the baby is typical of poorly controlled gestational diabetes?', '["Microcephaly", "Macrosomia (a big baby)", "Cleft lip only", "Low birth weight from growth restriction"]'::jsonb, 1, '✔ Macrosomia (a big baby): High maternal glucose crosses the placenta; the baby makes extra insulin, which drives growth. This leads to shoulder dystocia, birth injury and neonatal hypoglycaemia.

Why the other options are wrong:
✘ Microcephaly: Not typical of GDM.
✘ Cleft lip only: Not the typical GDM problem.
✘ Low birth weight from growth restriction: GDM usually causes big, not small, babies.'),
('Midwifery · Antenatal Care', 'Which maternal birth complication is closely linked with gestational diabetes?', '["Uterine inversion", "Placenta praevia", "Cord prolapse", "Shoulder dystocia"]'::jsonb, 3, '✔ Shoulder dystocia: A large baby with broad shoulders can get stuck after the head is born.

Why the other options are wrong:
✘ Placenta praevia: Not linked to GDM.
✘ Cord prolapse: Not specifically linked to GDM.
✘ Uterine inversion: Not linked to GDM.'),
('Midwifery · Antenatal Care', 'Why is a newborn of a mother with diabetes checked for low blood sugar after birth?', '["The mother''s insulin crosses to the baby", "The baby is born with type 1 diabetes", "Breast milk lowers blood sugar", "The baby''s high insulin continues after the mother''s glucose supply stops"]'::jsonb, 3, '✔ The baby''s high insulin continues after the mother''s glucose supply stops: In the womb the baby made extra insulin to handle maternal glucose. After the cord is cut, glucose supply stops but insulin stays high, so blood sugar can fall. Early feeding and glucose checks are needed.

Why the other options are wrong:
✘ The baby is born with type 1 diabetes: The baby is not diabetic.
✘ Breast milk lowers blood sugar: Breast milk helps prevent hypoglycaemia.
✘ The mother''s insulin crosses to the baby: Maternal insulin does not cross the placenta; the baby makes its own.'),
('Midwifery · Antenatal Care', 'Polyhydramnios means:', '["Blood in the liquor", "Too little amniotic fluid", "A big baby", "Too much amniotic fluid"]'::jsonb, 3, '✔ Too much amniotic fluid: Commonly linked to diabetes, twins and fetal anomalies (for example oesophageal atresia). It risks preterm labour, malpresentation, cord prolapse and PPH.

Why the other options are wrong:
✘ Too little amniotic fluid: That is oligohydramnios.
✘ A big baby: That is macrosomia.
✘ Blood in the liquor: That is blood-stained liquor.'),
('Midwifery · Antenatal Care', 'Women who had gestational diabetes should be advised that:', '["They have a high risk of type 2 diabetes later and should be screened after delivery", "Diabetes will never return", "They must take insulin for life", "They should never breastfeed"]'::jsonb, 0, '✔ They have a high risk of type 2 diabetes later and should be screened after delivery: Up to half develop type 2 diabetes within 5–10 years. Healthy weight, exercise and regular glucose checks reduce the risk.

Why the other options are wrong:
✘ Diabetes will never return: Many develop type 2 diabetes later.
✘ They must take insulin for life: Most do not need insulin after delivery.
✘ They should never breastfeed: Breastfeeding is encouraged and reduces later diabetes.'),
('Midwifery · Antenatal Care', 'Asymptomatic bacteriuria in pregnancy means:', '["A urinary infection with severe symptoms", "Protein in the urine", "Significant bacteria in the urine without symptoms", "Kidney stones"]'::jsonb, 2, '✔ Significant bacteria in the urine without symptoms: It is common and, if untreated, can lead to pyelonephritis and preterm birth. Screening with a urine culture early in pregnancy is recommended.

Why the other options are wrong:
✘ A urinary infection with severe symptoms: With symptoms it is a symptomatic UTI.
✘ Kidney stones: A different condition.
✘ Protein in the urine: Proteinuria is a different finding.'),
('Midwifery · Antenatal Care', 'Screening for asymptomatic bacteriuria is usually done:', '["At 40 weeks", "Only after delivery", "At the first antenatal visit, around 12–16 weeks", "Only in labour"]'::jsonb, 2, '✔ At the first antenatal visit, around 12–16 weeks: Early screening allows treatment before pyelonephritis develops.

Why the other options are wrong:
✘ Only in labour: Too late to prevent complications.
✘ Only after delivery: Too late.
✘ At 40 weeks: Too late.'),
('Midwifery · Antenatal Care', 'What is the leading direct cause of maternal death worldwide?', '["Anaemia only", "Road traffic accidents", "Severe bleeding (mostly after delivery)", "Malaria"]'::jsonb, 2, '✔ Severe bleeding (mostly after delivery): Haemorrhage, especially PPH, is the leading cause. Others include infection, hypertensive disorders (pre-eclampsia/eclampsia), complications of delivery and unsafe abortion.

Why the other options are wrong:
✘ Malaria: An important indirect cause, not the leading direct one.
✘ Anaemia only: Anaemia makes bleeding more deadly but is not the leading direct cause.
✘ Road traffic accidents: Not a direct obstetric cause.'),
('Midwifery · Antenatal Care', 'WHO recommends how many postnatal contacts for mother and baby?', '["Only 1 at 6 weeks", "None if delivery was normal", "At least 4 (within 24 hours, day 3, days 7–14 and 6 weeks)", "10 in the first week"]'::jsonb, 2, '✔ At least 4 (within 24 hours, day 3, days 7–14 and 6 weeks): The first 24 hours and first week are when most maternal and newborn deaths happen, so early contacts are essential.

Why the other options are wrong:
✘ Only 1 at 6 weeks: Too late to detect early dangers.
✘ 10 in the first week: Not the WHO recommendation.
✘ None if delivery was normal: All women and babies need postnatal care.'),
('Midwifery · Antenatal Care', 'Which is the most useful advice for a woman with low weight gain in pregnancy?', '["Stop all antenatal supplements", "Eat less to have an easy delivery", "Take only fruit juices", "Add an extra nutritious meal or snack daily and use locally available foods"]'::jsonb, 3, '✔ Add an extra nutritious meal or snack daily and use locally available foods: Practical advice works best: beans, eggs, fish, groundnuts, fruit and vegetables. Rule out illness such as malaria, HIV or TB.

Why the other options are wrong:
✘ Eat less to have an easy delivery: Restricting food harms the baby.
✘ Take only fruit juices: Not a complete diet.
✘ Stop all antenatal supplements: Supplements should continue.'),
('Midwifery · Antenatal Care', 'Low birth weight is defined as a birth weight below:', '["4 kg", "1 kg", "3.5 kg", "2.5 kg"]'::jsonb, 3, '✔ 2.5 kg: Poor maternal nutrition, anaemia, malaria and adolescent pregnancy are major causes. LBW babies have higher risks of death, infection and stunting.

Why the other options are wrong:
✘ 3.5 kg: This is normal.
✘ 4 kg: This is a large baby.
✘ 1 kg: This is extremely low birth weight.'),
('Midwifery · Antenatal Care', 'Which statement about a balanced diet in pregnancy is correct?', '["It is mainly carbohydrates", "It avoids all fats", "It avoids all fruit", "It includes carbohydrates, proteins, fats, vitamins, minerals, fibre and water from different food groups"]'::jsonb, 3, '✔ It includes carbohydrates, proteins, fats, vitamins, minerals, fibre and water from different food groups: Variety is key. In Nigeria this may be rice or yam, beans, fish or egg, palm oil, green leafy vegetables and fruit.

Why the other options are wrong:
✘ It is mainly carbohydrates: Too narrow.
✘ It avoids all fats: Some fat is needed for energy and fat-soluble vitamins.
✘ It avoids all fruit: Fruit provides vitamins and fibre.'),
('Midwifery · Antenatal Care', 'Which nutrient is especially important in late pregnancy for the baby''s brain development?', '["Omega-3 fatty acids (such as DHA from fish)", "Caffeine", "Sodium", "Alcohol"]'::jsonb, 0, '✔ Omega-3 fatty acids (such as DHA from fish): DHA builds the brain and retina. Oily fish (sardines, mackerel) are good sources.

Why the other options are wrong:
✘ Sodium: Not specifically for brain development.
✘ Caffeine: Not a nutrient for brain growth; high intake should be limited.
✘ Alcohol: Alcohol causes fetal alcohol spectrum disorder.'),
('Midwifery · Antenatal Care', 'How should a pregnant woman reduce her risk of food-borne infections such as listeriosis?', '["Avoid unpasteurised milk and undercooked meat, and wash fruit and vegetables", "Eat raw eggs for extra protein", "Eat leftover food kept warm for days", "Drink unboiled stream water"]'::jsonb, 0, '✔ Avoid unpasteurised milk and undercooked meat, and wash fruit and vegetables: Listeria and toxoplasma can cause miscarriage, stillbirth and newborn infection. Cook food thoroughly and wash hands.

Why the other options are wrong:
✘ Eat raw eggs for extra protein: Raw eggs carry Salmonella.
✘ Drink unboiled stream water: Risk of cholera and typhoid.
✘ Eat leftover food kept warm for days: Risk of food poisoning.'),
('Midwifery · Labour & Delivery', 'During labour, a low-risk woman should be:', '["Encouraged to eat light food and drink oral fluids", "Given only glucose drip", "Given routine IV fluids from admission", "Kept nil by mouth throughout labour"]'::jsonb, 0, '✔ Encouraged to eat light food and drink oral fluids: Current WHO and national LCG guidance encourages oral fluids and light food for low-risk women. Routine IV fluids limit mobility and add cost.

Why the other options are wrong:
✘ Kept nil by mouth throughout labour: No longer recommended for low-risk women.
✘ Given routine IV fluids from admission: Not recommended routinely.
✘ Given only glucose drip: Not recommended routinely.'),
('Midwifery · Labour & Delivery', 'Why is a woman encouraged to empty her bladder regularly during labour?', '["To reduce the baby''s heart rate", "To prevent breast engorgement", "A full bladder can slow descent of the head and reduce contractions", "To speed up placenta praevia"]'::jsonb, 2, '✔ A full bladder can slow descent of the head and reduce contractions: It also increases the risk of PPH and bladder injury. Encourage voiding every 2–4 hours and record urine output.

Why the other options are wrong:
✘ To prevent breast engorgement: Unrelated.
✘ To speed up placenta praevia: Unrelated.
✘ To reduce the baby''s heart rate: Unrelated.'),
('Midwifery · Labour & Delivery', 'The National Labour Care Guide (LCG) is an adaptation of:', '["The APGAR score", "The Bishop score", "The WHO Labour Care Guide", "The Friedman curve"]'::jsonb, 2, '✔ The WHO Labour Care Guide: The Nigerian national LCG adapts the WHO LCG (2020) to follow WHO intrapartum care recommendations for a positive childbirth experience.

Why the other options are wrong:
✘ The Friedman curve: Friedman''s curve was an older description of labour progress.
✘ The Bishop score: The Bishop score assesses the cervix before induction.
✘ The APGAR score: The APGAR score assesses the newborn.'),
('Midwifery · Labour & Delivery', 'How many sections does the National LCG have?', '["5 sections", "12 sections", "7 sections", "8 sections"]'::jsonb, 3, '✔ 8 sections: It keeps the 7 WHO sections (identifying information, supportive care, care of the baby, care of the woman, labour progress, medication, shared decision-making) and adds an 8th for delivery outcome and the immediate postpartum period.

Why the other options are wrong:
✘ 7 sections: That is the WHO LCG; the national version adds an 8th.
✘ 5 sections: Too few.
✘ 12 sections: Too many.'),
('Midwifery · Labour & Delivery', 'Which section of the National LCG is NOT in the WHO LCG?', '["Care of the baby", "Supportive care", "Delivery outcome and immediate postpartum period (section 8)", "Labour progress"]'::jsonb, 2, '✔ Delivery outcome and immediate postpartum period (section 8): It records the delivery summary, third stage, baby''s APGAR and examination, and maternal and newborn vital signs within the first 6 hours.

Why the other options are wrong:
✘ Supportive care: This is section 2 of both guides.
✘ Care of the baby: This is section 3 of both guides.
✘ Labour progress: This is section 5 of both guides.'),
('Midwifery · Labour & Delivery', 'The LCG uses which four-step approach?', '["Assess, Record, Check, Plan (ARCP)", "Airway, Breathing, Circulation, Plan", "Ask, Refer, Counsel, Pray", "Admit, Rest, Clean, Push"]'::jsonb, 0, '✔ Assess, Record, Check, Plan (ARCP): Assess mother, baby and progress; Record observations; Check them against the "Alert" thresholds; Plan any action with the woman and document it.

Why the other options are wrong:
✘ Airway, Breathing, Circulation, Plan: That is emergency assessment, not the LCG approach.
✘ Admit, Rest, Clean, Push: Not the LCG approach.
✘ Ask, Refer, Counsel, Pray: Not the LCG approach.'),
('Midwifery · Labour & Delivery', 'On the LCG, the "Alert" column shows:', '["The woman''s name and hospital number", "Drugs given in labour", "Threshold values that, when reached, require further assessment and action", "The baby''s weight"]'::jsonb, 2, '✔ Threshold values that, when reached, require further assessment and action: If an observation reaches the alert value it is circled (highlighted) and the response recorded. If none are reached, labour is regarded as normal and no intervention is needed.

Why the other options are wrong:
✘ The woman''s name and hospital number: That is section 1 identifying information.
✘ Drugs given in labour: That is section 6 medication.
✘ The baby''s weight: Recorded in the delivery outcome section.'),
('Midwifery · Labour & Delivery', 'What should the midwife do with an observation that reaches the alert threshold on the LCG?', '["Wait until the next shift to report it", "Circle it, reassess, and record the plan agreed with the woman", "Erase it", "Ignore it unless it happens three times"]'::jsonb, 1, '✔ Circle it, reassess, and record the plan agreed with the woman: The LCG requires deviations to be highlighted and the response documented in the shared decision-making section.

Why the other options are wrong:
✘ Ignore it unless it happens three times: Every alert observation needs a response.
✘ Erase it: Records must never be erased.
✘ Wait until the next shift to report it: Delay is dangerous.'),
('Midwifery · Labour & Delivery', 'The National LCG defines the active phase of the first stage of labour as starting at a cervical dilatation of:', '["5 cm or more", "10 cm", "4 cm or more", "2 cm"]'::jsonb, 0, '✔ 5 cm or more: New evidence shows labour often progresses slowly before 5 cm. The old partograph started the active phase at 4 cm.

Why the other options are wrong:
✘ 4 cm or more: That was the modified WHO partograph definition.
✘ 2 cm: Too early; this is the latent phase.
✘ 10 cm: That is full dilatation (second stage).'),
('Midwifery · Labour & Delivery', 'Compared with the partograph, the LCG uses which minimum rate of cervical dilatation?', '["2 cm per hour", "3 cm per hour", "A fixed 1 cm per hour alert line", "About 0.5 cm per hour, with time-based alert values for each centimetre"]'::jsonb, 3, '✔ About 0.5 cm per hour, with time-based alert values for each centimetre: Many women progress slower than 1 cm/hour and still have normal births. The fixed 1 cm/hour alert line and action line 4 hours later belong to the old partograph.

Why the other options are wrong:
✘ A fixed 1 cm per hour alert line: That was the partograph.
✘ 2 cm per hour: Not the LCG standard.
✘ 3 cm per hour: Not the LCG standard.'),
('Midwifery · Labour & Delivery', 'On the LCG, the alert value for the duration of the active second stage in a nulliparous woman is:', '["1 hour", "30 minutes", "3 hours or more", "6 hours"]'::jsonb, 2, '✔ 3 hours or more: For a multipara the alert is 2 hours or more. Reaching it requires assessment and a plan (for example assisted birth).

Why the other options are wrong:
✘ 30 minutes: Far too short.
✘ 1 hour: Too short for a nullipara.
✘ 6 hours: Much longer than the threshold.'),
('Midwifery · Labour & Delivery', 'On the LCG, the alert value for the active second stage in a multiparous woman is:', '["15 minutes", "3 hours or more", "5 hours", "2 hours or more"]'::jsonb, 3, '✔ 2 hours or more: Multiparous women usually push for a shorter time; 2 hours or more triggers assessment.

Why the other options are wrong:
✘ 3 hours or more: That is for a nullipara.
✘ 15 minutes: Too short.
✘ 5 hours: Too long.'),
('Midwifery · Labour & Delivery', 'During the first stage of labour, if progress is normal, the LCG recommends vaginal examination to assess the cervix:', '["Every 4 hours", "Only at admission", "Every 30 minutes", "Every hour"]'::jsonb, 0, '✔ Every 4 hours: More frequent VE is uncomfortable and raises infection risk. Examine sooner only if there is an indication.

Why the other options are wrong:
✘ Every 30 minutes: Too frequent.
✘ Every hour: Too frequent unless indicated.
✘ Only at admission: Progress must be checked regularly.'),
('Midwifery · Labour & Delivery', 'Contractions should be reassessed for another 10 minutes before acting when they are:', '["4 in 10 minutes lasting 45 seconds", "2 or fewer, or more than 5, in 10 minutes, or last less than 20 or more than 60 seconds", "3–5 in 10 minutes lasting 40 seconds", "3 in 10 minutes lasting 30 seconds"]'::jsonb, 1, '✔ 2 or fewer, or more than 5, in 10 minutes, or last less than 20 or more than 60 seconds: These are the LCG alert thresholds for contractions. Too few suggest inefficient labour; too many or too long risk fetal distress and uterine rupture.

Why the other options are wrong:
✘ 3–5 in 10 minutes lasting 40 seconds: This is normal.
✘ 4 in 10 minutes lasting 45 seconds: This is normal.
✘ 3 in 10 minutes lasting 30 seconds: This is within normal limits.'),
('Midwifery · Labour & Delivery', 'If contractions are 3–5 in 10 minutes, how often should they be monitored in the first stage on the LCG?', '["Every 2 hours", "Every 30 minutes", "Once at admission only", "Every 4 hours"]'::jsonb, 1, '✔ Every 30 minutes: In the second stage they are checked at least every 15 minutes.

Why the other options are wrong:
✘ Every 4 hours: Too infrequent.
✘ Every 2 hours: Too infrequent.
✘ Once at admission only: Contractions must be monitored throughout labour.'),
('Midwifery · Labour & Delivery', 'The LCG records uterine contractions by:', '["Frequency and duration", "Strength only", "Number of pushes", "Pain score only"]'::jsonb, 0, '✔ Frequency and duration: Unlike the old partograph, it does not grade the strength (intensity) of contractions.

Why the other options are wrong:
✘ Strength only: Strength is not recorded on the LCG.
✘ Pain score only: Not how contractions are recorded.
✘ Number of pushes: Not how contractions are recorded.'),
('Midwifery · Labour & Delivery', 'On the LCG, which symbol is used to plot cervical dilatation in the first stage?', '["o", "+", "x", "p"]'::jsonb, 2, '✔ x: Descent of the head by abdominal palpation is plotted as "o" (before VE), and "p" marks when the woman starts pushing in the second stage.

Why the other options are wrong:
✘ o: "o" is used for descent of the head.
✘ p: "p" marks the start of pushing.
✘ +: "+" is used for caput or moulding grades.'),
('Midwifery · Labour & Delivery', 'On the LCG, "o" is used to plot:', '["Cervical dilatation", "Onset of pushing", "Oxytocin given", "Descent of the fetal head by abdominal palpation"]'::jsonb, 3, '✔ Descent of the fetal head by abdominal palpation: Descent is recorded in fifths palpable above the pelvic brim, before doing the VE.

Why the other options are wrong:
✘ Cervical dilatation: Cervical dilatation is "x".
✘ Onset of pushing: Pushing is "p".
✘ Oxytocin given: Oxytocin is recorded in the medication section.'),
('Midwifery · Labour & Delivery', 'On the LCG, "p" marks:', '["When the woman starts bearing down in the second stage", "Protein in urine", "Placenta delivered", "Pulse"]'::jsonb, 0, '✔ When the woman starts bearing down in the second stage: Second-stage observations continue to be recorded after full dilatation.

Why the other options are wrong:
✘ Protein in urine: Protein is written as P with a grade in the urine row.
✘ Pulse: Pulse has its own row in the care of the woman section.
✘ Placenta delivered: Recorded in the delivery outcome section.'),
('Midwifery · Labour & Delivery', 'In the LCG, a primary health centre should refer a woman when:', '["There is no progress in the active phase of the first stage for 4 hours", "The fetal heart rate is 140", "The cervix is 5 cm on admission", "Contractions are 4 in 10 minutes"]'::jsonb, 0, '✔ There is no progress in the active phase of the first stage for 4 hours: This allows timely transfer to a centre able to give augmentation, assisted birth or caesarean section.

Why the other options are wrong:
✘ The cervix is 5 cm on admission: That is simply the start of the active phase.
✘ Contractions are 4 in 10 minutes: Normal.
✘ The fetal heart rate is 140: Normal.'),
('Midwifery · Labour & Delivery', 'Which components make up supportive care in section 2 of the LCG?', '["Oxytocin, IV fluids and catheter", "Labour companion, pain relief, oral fluids and posture", "Fetal heart, liquor and moulding", "Blood pressure, pulse and temperature"]'::jsonb, 1, '✔ Labour companion, pain relief, oral fluids and posture: These are offered continuously and recorded hourly to promote respectful maternity care.

Why the other options are wrong:
✘ Oxytocin, IV fluids and catheter: These belong to the medication or care sections.
✘ Blood pressure, pulse and temperature: These are in section 4, care of the woman.
✘ Fetal heart, liquor and moulding: These are in section 3, care of the baby.'),
('Midwifery · Labour & Delivery', 'On the LCG, "D" in the supportive care section means:', '["The woman declines", "Deceleration", "Delivered", "Dilatation"]'::jsonb, 0, '✔ The woman declines: For companion, pain relief and oral fluids, Y = yes, N = no and D = declines. This respects her choice.

Why the other options are wrong:
✘ Delivered: Not the meaning in this section.
✘ Dilatation: Not the meaning in this section.
✘ Deceleration: Decelerations are recorded in section 3 as E, L or V.'),
('Midwifery · Labour & Delivery', 'In the posture row of the LCG, "MO" means:', '["Mobile", "Moulding", "Monitored oxytocin", "Mother overdue"]'::jsonb, 0, '✔ Mobile: "SP" means supine. Upright and mobile positions are encouraged in labour.

Why the other options are wrong:
✘ Moulding: Moulding is recorded in section 3 with + signs.
✘ Mother overdue: Not an LCG abbreviation.
✘ Monitored oxytocin: Not an LCG abbreviation.'),
('Midwifery · Labour & Delivery', 'On the LCG, a fetal heart deceleration recorded as "L" means:', '["Liquor clear", "Late deceleration", "Left lateral", "Low baseline"]'::jsonb, 1, '✔ Late deceleration: "E" means early and "V" means variable. Late decelerations suggest placental insufficiency (fetal hypoxia) and need urgent assessment.

Why the other options are wrong:
✘ Low baseline: Not the meaning of L here.
✘ Liquor clear: Clear liquor is "C".
✘ Left lateral: Not an LCG code.'),
('Midwifery · Labour & Delivery', 'On the LCG, amniotic fluid recorded as "C" means:', '["Cord prolapse", "Caput present", "Membranes ruptured with clear liquor", "Contractions strong"]'::jsonb, 2, '✔ Membranes ruptured with clear liquor: I = intact membranes, M = meconium-stained (+, ++, +++), B = blood-stained.

Why the other options are wrong:
✘ Cord prolapse: Not the meaning of C here.
✘ Caput present: Caput is graded with + signs.
✘ Contractions strong: Not the meaning of C here.'),
('Midwifery · Labour & Delivery', 'On the LCG, "M+++" for amniotic fluid means:', '["Marked moulding", "Thick meconium-stained liquor", "Mother well hydrated", "Three medications given"]'::jsonb, 1, '✔ Thick meconium-stained liquor: Thick meconium suggests fetal distress and risk of meconium aspiration. It is an alert finding requiring action.

Why the other options are wrong:
✘ Mother well hydrated: Not the meaning.
✘ Three medications given: Not the meaning.
✘ Marked moulding: Moulding is recorded separately in its own row.'),
('Midwifery · Labour & Delivery', 'On the LCG, fetal position recorded as "P" means:', '["Presenting part at the brim", "Protein in urine", "Any occipito-posterior position", "Placenta praevia"]'::jsonb, 2, '✔ Any occipito-posterior position: "A" = any occipito-anterior and "T" = any occipito-transverse position. OP positions often cause longer labour and backache.

Why the other options are wrong:
✘ Presenting part at the brim: Not the meaning.
✘ Placenta praevia: Not the meaning.
✘ Protein in urine: Recorded in a different section.'),
('Midwifery · Labour & Delivery', 'In the LCG urine row, "A2+" means:', '["Amniotic fluid 2+", "Albumin 2+", "Acetone (ketones) 2+", "Any occipito-anterior position"]'::jsonb, 2, '✔ Acetone (ketones) 2+: A = acetone, P = protein, G = glucose, each graded −, trace, 1+, 2+, 3+. Ketones suggest dehydration or prolonged labour without food.

Why the other options are wrong:
✘ Albumin 2+: Protein is recorded as P.
✘ Amniotic fluid 2+: Not the meaning.
✘ Any occipito-anterior position: That is fetal position "A".'),
('Midwifery · Labour & Delivery', 'How often should urine output and urinalysis be done in labour according to the LCG?', '["Only at admission", "Every 15 minutes", "Every 4 hours or each time the woman voids", "Only after delivery"]'::jsonb, 2, '✔ Every 4 hours or each time the woman voids: Urine is tested for protein, acetone and glucose.

Why the other options are wrong:
✘ Every 15 minutes: Too frequent.
✘ Only at admission: Too infrequent.
✘ Only after delivery: Too late.'),
('Midwifery · Labour & Delivery', 'What does the LCG say about routine IV fluids in labour?', '["Only dextrose is allowed in labour", "Every woman must have a drip from admission", "IV fluids replace the need for a companion", "They should not be used routinely; give oral fluids and use IV fluids only when indicated"]'::jsonb, 3, '✔ They should not be used routinely; give oral fluids and use IV fluids only when indicated: IV lines limit mobility and add cost. Low-risk women drink fluids freely.

Why the other options are wrong:
✘ Every woman must have a drip from admission: Not recommended.
✘ IV fluids replace the need for a companion: Unrelated.
✘ Only dextrose is allowed in labour: Not the LCG guidance.'),
('Midwifery · Labour & Delivery', 'Section 7 of the LCG (shared decision-making) records:', '["The hospital bill", "The overall assessment and the plan agreed with the woman", "Only the doctor''s private notes", "The baby''s immunisations"]'::jsonb, 1, '✔ The overall assessment and the plan agreed with the woman: For example normal progress with routine monitoring, or fetal distress with plan for caesarean section. The woman and companion are involved in decisions.

Why the other options are wrong:
✘ Only the doctor''s private notes: The plan is shared with the woman.
✘ The baby''s immunisations: Not part of this section.
✘ The hospital bill: Not part of the LCG.'),
('Midwifery · Labour & Delivery', 'When labour lasts more than 12 hours on one LCG form, the midwife should:', '["Start a partograph instead", "Stop monitoring", "Continue monitoring on a second LCG form", "Write on the back of the form"]'::jsonb, 2, '✔ Continue monitoring on a second LCG form: Each column represents one hour; the form covers 12 hours.

Why the other options are wrong:
✘ Stop monitoring: Monitoring must continue.
✘ Write on the back of the form: Use a new form.
✘ Start a partograph instead: Continue on a new LCG.'),
('Midwifery · Labour & Delivery', 'Which statement correctly compares the partograph and the LCG?', '["They are exactly the same", "The LCG records supportive care and has a second-stage section; the partograph does not", "The LCG uses a fixed alert and action line", "The partograph has a second-stage section; the LCG does not"]'::jsonb, 1, '✔ The LCG records supportive care and has a second-stage section; the partograph does not: Other differences: the LCG active phase starts at 5 cm (partograph 4 cm), and the LCG requires every deviation to be highlighted with a recorded response.

Why the other options are wrong:
✘ The partograph has a second-stage section; the LCG does not: The reverse is true.
✘ The LCG uses a fixed alert and action line: That is the partograph.
✘ They are exactly the same: They differ in several important ways.'),
('Midwifery · Labour & Delivery', 'What do the partograph and the LCG have in common?', '["Both record supportive care", "Both start the active phase at 5 cm", "Both have an 8th section for the postpartum period", "Both graph cervical dilatation and descent against time and record maternal and fetal wellbeing"]'::jsonb, 3, '✔ Both graph cervical dilatation and descent against time and record maternal and fetal wellbeing: Both are tools to monitor labour and detect problems early.

Why the other options are wrong:
✘ Both start the active phase at 5 cm: The partograph starts at 4 cm.
✘ Both have an 8th section for the postpartum period: Only the national LCG has this.
✘ Both record supportive care: Only the LCG records supportive care.'),
('Midwifery · Labour & Delivery', 'Within how many hours after delivery are maternal and newborn observations recorded in section 8 of the National LCG?', '["The first 72 hours", "The first 30 minutes only", "The first 6 hours", "The first 6 weeks"]'::jsonb, 2, '✔ The first 6 hours: Section 8 covers vital signs and examination of mother and baby in the immediate postpartum period, when PPH and newborn problems often appear.

Why the other options are wrong:
✘ The first 30 minutes only: Too short.
✘ The first 6 weeks: That is the whole puerperium.
✘ The first 72 hours: Not the LCG period.'),
('Midwifery · Labour & Delivery', 'The principal aims of the LCG include all of the following EXCEPT:', '["Promoting supportive care for a positive childbirth experience", "Guiding monitoring and documentation of mother, baby and labour progress", "Replacing the need for skilled birth attendants", "Prompt identification of complications using reference thresholds"]'::jsonb, 2, '✔ Replacing the need for skilled birth attendants: The LCG guides skilled personnel; it cannot replace them. Its aims are to monitor and document wellbeing and progress, support respectful care, and identify complications early using thresholds.

Why the other options are wrong:
✘ Guiding monitoring and documentation of mother, baby and labour progress: This is an aim.
✘ Promoting supportive care for a positive childbirth experience: This is an aim.
✘ Prompt identification of complications using reference thresholds: This is an aim.'),
('Midwifery · Labour & Delivery', 'The baseline fetal heart rate considered normal on the LCG is:', '["110–159 beats per minute", "60–100 beats per minute", "180–200 beats per minute", "80–100 beats per minute"]'::jsonb, 0, '✔ 110–159 beats per minute: Below 110 or 160 and above reaches the alert threshold and needs action.

Why the other options are wrong:
✘ 60–100 beats per minute: This is an adult resting rate.
✘ 180–200 beats per minute: Tachycardia.
✘ 80–100 beats per minute: Bradycardia.'),
('Midwifery · Labour & Delivery', 'In the LCG, the maternal systolic blood pressure alert threshold is:', '["120 mmHg exactly", "100–139 mmHg", "Below 80 or 140 mmHg and above", "Above 200 mmHg only"]'::jsonb, 2, '✔ Below 80 or 140 mmHg and above: Low pressure may suggest bleeding or shock; high pressure suggests pre-eclampsia.

Why the other options are wrong:
✘ 100–139 mmHg: Normal.
✘ 120 mmHg exactly: Normal.
✘ Above 200 mmHg only: Far too high a threshold.'),
('Midwifery · Labour & Delivery', 'In the LCG, a maternal pulse that reaches the alert threshold is:', '["72 beats per minute", "80 beats per minute", "100 beats per minute", "Below 60 or 120 beats per minute and above"]'::jsonb, 3, '✔ Below 60 or 120 beats per minute and above: A fast pulse may suggest bleeding, infection or dehydration.

Why the other options are wrong:
✘ 80 beats per minute: Normal.
✘ 100 beats per minute: Normal on the LCG.
✘ 72 beats per minute: Normal.'),
('Midwifery · Labour & Delivery', 'In the LCG, a maternal temperature of 37.5 °C or more is:', '["Normal in labour", "Ignored if the woman feels well", "Only recorded after delivery", "An alert finding needing assessment"]'::jsonb, 3, '✔ An alert finding needing assessment: Fever in labour may indicate infection (for example chorioamnionitis).

Why the other options are wrong:
✘ Normal in labour: It must be assessed.
✘ Only recorded after delivery: It is recorded during labour.
✘ Ignored if the woman feels well: It still needs assessment.'),
('GNS 312/321 · Child Health', 'Growth monitoring is best defined as:', '["Giving vitamin A every 6 months", "Weighing a child once at birth", "Treating a child with severe malnutrition", "Regular measurement of a child''s size, plotted on a growth chart to detect changes in growth early"]'::jsonb, 3, '✔ Regular measurement of a child''s size, plotted on a growth chart to detect changes in growth early: Weight, length/height and head circumference are measured regularly and compared with a standard, so faltering growth is noticed long before malnutrition is obvious.

Why the other options are wrong:
✘ Weighing a child once at birth: One measurement cannot show the direction of growth.
✘ Treating a child with severe malnutrition: That is treatment, not monitoring.
✘ Giving vitamin A every 6 months: That is supplementation, not monitoring.'),
('GNS 312/321 · Child Health', 'Growth monitoring should start:', '["At school age", "As soon as possible after birth and continue until about 3–5 years", "Only when the child is sick", "At puberty"]'::jsonb, 1, '✔ As soon as possible after birth and continue until about 3–5 years: The first years are the period of fastest growth and highest risk of malnutrition.

Why the other options are wrong:
✘ At school age: Too late; most growth faltering happens before 2 years.
✘ Only when the child is sick: Monitoring is for all children.
✘ At puberty: Too late.'),
('GNS 312/321 · Child Health', 'The growth chart is also called the:', '["Road-to-Health chart", "Labour Care Guide", "Snellen chart", "Partograph"]'::jsonb, 0, '✔ Road-to-Health chart: It was first designed by David Morley and later modified by WHO. It also records immunisations, illnesses and feeding.

Why the other options are wrong:
✘ Partograph: A labour monitoring tool.
✘ Labour Care Guide: A labour monitoring tool.
✘ Snellen chart: Used to test vision.'),
('GNS 312/321 · Child Health', 'The Road-to-Health chart was first designed by:', '["David Morley", "Hippocrates", "Virginia Apgar", "Florence Nightingale"]'::jsonb, 0, '✔ David Morley: Morley designed it for use by mothers and health workers in developing countries; WHO later modified it.

Why the other options are wrong:
✘ Florence Nightingale: A pioneer of nursing, not the growth chart.
✘ Virginia Apgar: Designed the APGAR score.
✘ Hippocrates: Ancient Greek physician.'),
('GNS 312/321 · Child Health', 'On a growth chart, a rising growth line means:', '["Danger, the child needs investigation", "The child is obese", "The child is gaining weight well (good)", "Very dangerous, refer immediately"]'::jsonb, 2, '✔ The child is gaining weight well (good): The line should rise parallel to the reference curves. Congratulate and encourage the mother.

Why the other options are wrong:
✘ Danger, the child needs investigation: That is a flat line.
✘ Very dangerous, refer immediately: That is a falling line.
✘ The child is obese: A rising line parallel to the curves is normal growth.'),
('GNS 312/321 · Child Health', 'On a growth chart, a flat growth line means:', '["Danger; the child has not gained weight and needs investigation", "Nothing, because growth always stops sometimes", "The child is overweight", "The child is growing well"]'::jsonb, 0, '✔ Danger; the child has not gained weight and needs investigation: A flat line means growth faltering. Ask about feeding, illness and family problems and act early.

Why the other options are wrong:
✘ The child is growing well: Growth should be rising.
✘ The child is overweight: A flat line does not mean overweight.
✘ Nothing, because growth always stops sometimes: A flat line is a warning sign.'),
('GNS 312/321 · Child Health', 'On a growth chart, a falling growth line means:', '["Very dangerous; the child is losing weight and needs immediate referral", "The chart was plotted wrongly every time", "A sign of good feeding", "Normal growth"]'::jsonb, 0, '✔ Very dangerous; the child is losing weight and needs immediate referral: Weight loss means the child is undernourished or ill. It is more serious in a baby under 6 months.

Why the other options are wrong:
✘ Normal growth: Growth should rise.
✘ A sign of good feeding: Weight loss is never good.
✘ The chart was plotted wrongly every time: Recheck, but assume the child is at risk until proven otherwise.'),
('GNS 312/321 · Child Health', 'Up to 6 months of age, a healthy baby should gain at least:', '["Nothing, as babies lose weight until 6 months", "500 g per month", "2 kg per month", "50 g per month"]'::jsonb, 1, '✔ 500 g per month: A baby who fails to grow for even one month at this age may have a serious problem. The commonest cause is not enough breast milk.

Why the other options are wrong:
✘ 50 g per month: Too little.
✘ 2 kg per month: Too much.
✘ Nothing, as babies lose weight until 6 months: Babies should gain weight steadily.'),
('GNS 312/321 · Child Health', 'The commonest cause of growth failure in a baby under 6 months is:', '["Teething", "Too much sleep", "Not enough breast milk", "Too much complementary food"]'::jsonb, 2, '✔ Not enough breast milk: Check breastfeeding position and attachment, encourage frequent feeds (day and night) and good maternal diet and fluids.

Why the other options are wrong:
✘ Too much complementary food: Babies under 6 months should not yet receive complementary food.
✘ Teething: Not a major cause.
✘ Too much sleep: Not a major cause.'),
('GNS 312/321 · Child Health', 'For a baby of 4–6 months with poor weight gain, the first action is to:', '["Start bottle feeding immediately", "Reduce the number of feeds", "Give herbal teas", "Check breastfeeding position and attachment and encourage more frequent feeds"]'::jsonb, 3, '✔ Check breastfeeding position and attachment and encourage more frequent feeds: Most poor weight gain at this age is due to feeding problems. Also treat any infection and refer if there is no improvement.

Why the other options are wrong:
✘ Start bottle feeding immediately: Bottle feeding increases infection risk.
✘ Give herbal teas: Harmful; fills the baby without nutrients.
✘ Reduce the number of feeds: More, not fewer, feeds are needed.'),
('GNS 312/321 · Child Health', 'After 6 months, the commonest causes of poor growth are:', '["Over-immunisation", "Insufficient or too bulky complementary food and frequent infection", "Too much sleep", "Too much breast milk"]'::jsonb, 1, '✔ Insufficient or too bulky complementary food and frequent infection: Complementary food must be energy- and nutrient-dense, given often, with breastfeeding continued. Preventing and treating infection is key.

Why the other options are wrong:
✘ Too much breast milk: Breastfeeding should continue.
✘ Over-immunisation: Immunisation does not cause poor growth.
✘ Too much sleep: Not a cause.'),
('GNS 312/321 · Child Health', 'Why does a child aged over one year often gain weight more slowly?', '["Breastfeeding must stop at one year", "The child stops needing food", "Growth naturally slows after the first year", "Immunisations stop growth"]'::jsonb, 2, '✔ Growth naturally slows after the first year: Failure to gain weight for 3 months or more at this age signals a problem such as insufficient food or frequent infection.

Why the other options are wrong:
✘ The child stops needing food: The child still needs food.
✘ Immunisations stop growth: Not true.
✘ Breastfeeding must stop at one year: WHO advises breastfeeding up to 2 years or beyond.'),
('GNS 312/321 · Child Health', 'The correct order of steps in growth monitoring is:', '["Determine age, weigh accurately, plot, interpret the curve, discuss with the mother", "Plot, weigh, determine age, discuss", "Weigh, refer, discuss, plot", "Discuss, weigh, refer, plot"]'::jsonb, 0, '✔ Determine age, weigh accurately, plot, interpret the curve, discuss with the mother: Each step matters. An accurate age is needed to plot correctly, and the mother must understand the result and the action needed.

Why the other options are wrong:
✘ Plot, weigh, determine age, discuss: Weighing must come before plotting.
✘ Discuss, weigh, refer, plot: Not logical.
✘ Weigh, refer, discuss, plot: Plotting and interpretation come before action.'),
('GNS 312/321 · Child Health', 'Which growth chart is used for children aged 5–19 years?', '["BMI-for-age chart", "Partograph", "Weight-for-age chart only", "Adult BMI table"]'::jsonb, 0, '✔ BMI-for-age chart: Under-5 charts use weight-for-age (and length/height). Older children are assessed with BMI-for-age. Separate charts exist for boys and girls.

Why the other options are wrong:
✘ Weight-for-age chart only: This is mainly for children under 5.
✘ Partograph: A labour tool.
✘ Adult BMI table: Adult cut-offs do not apply to children.'),
('GNS 312/321 · Child Health', 'Why are separate growth charts used for boys and girls?', '["Boys and girls grow at different rates", "Girls do not need monitoring", "It is only for record-keeping", "Boys are always heavier at every age"]'::jsonb, 0, '✔ Boys and girls grow at different rates: Using the wrong chart gives a wrong interpretation.

Why the other options are wrong:
✘ Girls do not need monitoring: All children need monitoring.
✘ Boys are always heavier at every age: Rates differ, but this is not the main point.
✘ It is only for record-keeping: It affects interpretation.'),
('GNS 312/321 · Child Health', 'Which is NOT a use of the growth chart?', '["Detecting high-risk children early", "Diagnosing the exact cause of growth failure", "Evaluating nutrition programmes and planning", "Educating mothers about feeding during illness"]'::jsonb, 1, '✔ Diagnosing the exact cause of growth failure: The chart shows that a child is not growing well, but further assessment is needed to find the cause.

Why the other options are wrong:
✘ Detecting high-risk children early: This is a use.
✘ Educating mothers about feeding during illness: This is a use.
✘ Evaluating nutrition programmes and planning: This is a use.'),
('GNS 312/321 · Child Health', 'Which is a determinant of a child''s growth?', '["Nutrition, genetics, infection, love and care, and family income", "The child''s birth order alone", "The weighing scale used", "The colour of the growth chart"]'::jsonb, 0, '✔ Nutrition, genetics, infection, love and care, and family income: Growth is affected by many factors. Infections such as diarrhoea, measles and worms slow growth; poverty limits food.

Why the other options are wrong:
✘ The colour of the growth chart: Unrelated.
✘ The child''s birth order alone: Birth spacing matters, but birth order alone is not a determinant.
✘ The weighing scale used: Scales measure growth; they do not determine it.'),
('GNS 312/321 · Child Health', 'Which maternal infections in pregnancy can slow fetal growth?', '["Dental caries", "Common cold", "Athlete''s foot", "Rubella and syphilis"]'::jsonb, 3, '✔ Rubella and syphilis: Intrauterine infections can cause growth restriction and congenital abnormalities. Screening and immunisation help prevent them.

Why the other options are wrong:
✘ Common cold: Not a usual cause.
✘ Athlete''s foot: Not relevant.
✘ Dental caries: Not a usual cause.'),
('GNS 312/321 · Child Health', 'Growth rate is greatest during:', '["Ages 5–10 years only", "Old age", "Adulthood", "Fetal life, the first two years and puberty"]'::jsonb, 3, '✔ Fetal life, the first two years and puberty: These are the periods of most rapid growth, so nutrition is most critical then.

Why the other options are wrong:
✘ Ages 5–10 years only: Growth is slower in mid-childhood.
✘ Adulthood: Growth in height stops after puberty.
✘ Old age: No growth.'),
('GNS 312/321 · Child Health', 'When a child''s weight is improving, the health worker should:', '["Stop growth monitoring", "Reduce the child''s food", "Congratulate the mother and encourage her to continue", "Refer to hospital"]'::jsonb, 2, '✔ Congratulate the mother and encourage her to continue: Praise motivates mothers. Give any due immunisations and treatment.

Why the other options are wrong:
✘ Stop growth monitoring: Monitoring continues.
✘ Refer to hospital: No need if growing well.
✘ Reduce the child''s food: Not necessary.'),
('GNS 312/321 · Child Health', 'Which equipment is used for growth monitoring?', '["Stethoscope only", "Sphygmomanometer only", "Weighing scale, length board or height measure and MUAC tape", "Thermometer only"]'::jsonb, 2, '✔ Weighing scale, length board or height measure and MUAC tape: Accurate equipment and an accurate age are needed. Head circumference tape is also used in infants.

Why the other options are wrong:
✘ Sphygmomanometer only: Measures blood pressure.
✘ Thermometer only: Measures temperature.
✘ Stethoscope only: Used for auscultation.'),
('GNS 312/321 · Child Health', 'Stunting (low height-for-age) reflects:', '["Dehydration only", "Chronic (long-term) undernutrition", "Obesity", "Acute (recent) undernutrition"]'::jsonb, 1, '✔ Chronic (long-term) undernutrition: Poor diet and repeated infection over a long time slow linear growth. Stunting is largely irreversible after 2 years.

Why the other options are wrong:
✘ Acute (recent) undernutrition: That is wasting (low weight-for-height).
✘ Obesity: Not related.
✘ Dehydration only: Not the meaning.'),
('GNS 312/321 · Child Health', 'Wasting (low weight-for-height) reflects:', '["Normal growth", "Overweight", "Acute (recent) undernutrition", "Chronic undernutrition"]'::jsonb, 2, '✔ Acute (recent) undernutrition: Caused by recent weight loss from illness or food shortage. Severe wasting carries a high risk of death.

Why the other options are wrong:
✘ Chronic undernutrition: That is stunting.
✘ Overweight: Not related.
✘ Normal growth: Wasting is abnormal.'),
('GNS 312/321 · Child Health', 'Underweight (low weight-for-age) reflects:', '["Chronic undernutrition only", "Both acute and chronic undernutrition", "Acute undernutrition only", "Obesity"]'::jsonb, 1, '✔ Both acute and chronic undernutrition: Weight-for-age is affected by both height and weight, so it cannot separate stunting from wasting.

Why the other options are wrong:
✘ Acute undernutrition only: It reflects both.
✘ Chronic undernutrition only: It reflects both.
✘ Obesity: Not related.'),
('GNS 312/321 · Child Health', 'In a child aged 6–59 months, a MUAC below 11.5 cm indicates:', '["Moderate acute malnutrition", "Severe acute malnutrition", "Normal nutrition", "Overweight"]'::jsonb, 1, '✔ Severe acute malnutrition: Refer for therapeutic feeding. MUAC 11.5–12.5 cm indicates moderate acute malnutrition.

Why the other options are wrong:
✘ Normal nutrition: Normal is 12.5 cm or more.
✘ Overweight: Not related to low MUAC.
✘ Moderate acute malnutrition: That is 11.5–12.5 cm.'),
('GNS 312/321 · Child Health', 'Kwashiorkor is mainly characterised by:', '["Bilateral pitting oedema with skin and hair changes", "Severe wasting with no oedema", "Obesity", "High blood pressure"]'::jsonb, 0, '✔ Bilateral pitting oedema with skin and hair changes: It is linked to inadequate protein with infection, often after weaning. The child may look "fat" because of oedema, with flaky paint skin, pale sparse hair and an enlarged fatty liver.

Why the other options are wrong:
✘ Severe wasting with no oedema: That is marasmus.
✘ High blood pressure: Not a feature.
✘ Obesity: Oedema is not fat.'),
('GNS 312/321 · Child Health', 'Marasmus is characterised by:', '["Severe wasting, loss of fat and muscle, an \"old man\" face and no oedema", "Large fatty liver as the main sign", "Bilateral pitting oedema", "Moon face from steroids"]'::jsonb, 0, '✔ Severe wasting, loss of fat and muscle, an "old man" face and no oedema: It results from severe lack of energy (calories). The child is often alert and hungry.

Why the other options are wrong:
✘ Bilateral pitting oedema: That is kwashiorkor.
✘ Large fatty liver as the main sign: More typical of kwashiorkor.
✘ Moon face from steroids: Not related.'),
('GNS 112/227 · Nutrition & Dietetics', 'Public health nutrition aims to:', '["Sell food supplements", "Improve or maintain the nutritional health of the whole population, especially vulnerable groups", "Treat individual patients in hospital only", "Train chefs"]'::jsonb, 1, '✔ Improve or maintain the nutritional health of the whole population, especially vulnerable groups: It emphasises health promotion and disease prevention through coordinated community strategies.

Why the other options are wrong:
✘ Treat individual patients in hospital only: That is clinical nutrition.
✘ Sell food supplements: Not its aim.
✘ Train chefs: Not its aim.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which group is most vulnerable to nutritional problems?', '["Athletes in training", "Pregnant women, infants and young children", "Healthy young adult men", "Office workers"]'::jsonb, 1, '✔ Pregnant women, infants and young children: Periods of rapid growth need more nutrients. Poor nutrition then causes lifelong stunted physical and mental development.

Why the other options are wrong:
✘ Healthy young adult men: Lower nutritional risk.
✘ Office workers: Not a recognised vulnerable group.
✘ Athletes in training: Not a classic public health vulnerable group.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which of the following leading causes of death are linked to diet?', '["Malaria and typhoid", "Road accidents", "Snake bites", "Coronary heart disease, stroke, type 2 diabetes and some cancers"]'::jsonb, 3, '✔ Coronary heart disease, stroke, type 2 diabetes and some cancers: Diets high in saturated fat, salt and sugar and low in fibre contribute. Overweight and obesity add further risk.

Why the other options are wrong:
✘ Malaria and typhoid: These are infections, not mainly diet-related.
✘ Road accidents: Not diet-related.
✘ Snake bites: Not diet-related.'),
('GNS 112/227 · Nutrition & Dietetics', 'Malnutrition is best defined as:', '["A deficiency, excess or imbalance of energy, protein and other nutrients that harms the body", "Only a lack of food", "Eating too many fruits", "Only obesity"]'::jsonb, 0, '✔ A deficiency, excess or imbalance of energy, protein and other nutrients that harms the body: Malnutrition includes both undernutrition and overnutrition (obesity).

Why the other options are wrong:
✘ Only a lack of food: Overnutrition is also malnutrition.
✘ Only obesity: Undernutrition is also malnutrition.
✘ Eating too many fruits: Not the definition.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which is a consequence of malnutrition in hospital patients?', '["Stronger immunity", "Impaired wound healing and longer hospital stay", "Faster recovery", "Lower health costs"]'::jsonb, 1, '✔ Impaired wound healing and longer hospital stay: Malnutrition also weakens immunity, muscles (including breathing muscles) and thermoregulation, and raises complications and death rates.

Why the other options are wrong:
✘ Faster recovery: The opposite.
✘ Stronger immunity: The opposite.
✘ Lower health costs: Costs rise.'),
('GNS 112/227 · Nutrition & Dietetics', 'The four main methods of nutritional assessment (ABCD) are:', '["Age, Blood group, Colour, Diet", "Airway, Breathing, Circulation, Disability", "Anthropometric, Biochemical, Clinical and Dietary", "Appetite, Bowel, Cough, Drugs"]'::jsonb, 2, '✔ Anthropometric, Biochemical, Clinical and Dietary: Anthropometry (weight, height, MUAC, BMI), biochemistry (Hb, albumin), clinical signs (oedema, pallor) and dietary history together give a full picture.

Why the other options are wrong:
✘ Airway, Breathing, Circulation, Disability: That is emergency assessment.
✘ Age, Blood group, Colour, Diet: Not the method.
✘ Appetite, Bowel, Cough, Drugs: Not the method.'),
('GNS 112/227 · Nutrition & Dietetics', 'Body Mass Index (BMI) is calculated as:', '["Weight in kg multiplied by height in metres", "Waist divided by hip circumference", "Height in cm divided by weight in kg", "Weight in kg divided by height in metres squared"]'::jsonb, 3, '✔ Weight in kg divided by height in metres squared: For example 70 kg ÷ (1.75 m)² ≈ 22.9 kg/m², which is normal.

Why the other options are wrong:
✘ Height in cm divided by weight in kg: Wrong formula.
✘ Weight in kg multiplied by height in metres: Wrong formula.
✘ Waist divided by hip circumference: That is the waist-hip ratio.'),
('GNS 112/227 · Nutrition & Dietetics', 'A BMI of 29 kg/m² in an adult means:', '["Normal", "Underweight", "Obese", "Overweight"]'::jsonb, 3, '✔ Overweight: Adult classes: underweight < 18.5; normal 18.5–24.9; overweight 25–29.9; obese 30 or more.

Why the other options are wrong:
✘ Normal: Normal is 18.5–24.9.
✘ Obese: Obese is 30 or more.
✘ Underweight: Underweight is below 18.5.'),
('GNS 112/227 · Nutrition & Dietetics', 'A BMI of 17 kg/m² in an adult indicates:', '["Overweight", "Obese", "Underweight", "Normal weight"]'::jsonb, 2, '✔ Underweight: Below 18.5 is underweight; below 16 is severe thinness. Look for causes such as poor intake, TB, HIV or eating disorders.

Why the other options are wrong:
✘ Normal weight: Normal starts at 18.5.
✘ Overweight: Overweight starts at 25.
✘ Obese: Obese starts at 30.'),
('GNS 112/227 · Nutrition & Dietetics', 'A BMI of 32 kg/m² indicates:', '["Underweight", "Overweight only", "Obesity", "Normal weight"]'::jsonb, 2, '✔ Obesity: Obesity (BMI 30 or more) increases the risk of hypertension, diabetes, heart disease, some cancers and joint problems.

Why the other options are wrong:
✘ Normal weight: Too high for normal.
✘ Underweight: Far too high.
✘ Overweight only: Overweight is 25–29.9.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which micronutrient deficiencies are of major public health importance?', '["Iron, iodine, vitamin A and folic acid", "Protein and fat only", "Vitamin K and copper only", "Sodium and potassium only"]'::jsonb, 0, '✔ Iron, iodine, vitamin A and folic acid: These cause anaemia, goitre and brain damage, blindness and neural tube defects respectively. Fortification and supplementation programmes target them.

Why the other options are wrong:
✘ Sodium and potassium only: Not the major public health deficiencies.
✘ Vitamin K and copper only: Not the main ones.
✘ Protein and fat only: These are macronutrients.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which is a public health strategy to promote healthy eating?', '["Banning all fats", "Advising everyone to skip breakfast", "Food labelling laws and making fruit and vegetables affordable and available", "Promoting sugary drinks in schools"]'::jsonb, 2, '✔ Food labelling laws and making fruit and vegetables affordable and available: Changing the environment helps people make healthy choices, alongside nutrition education.

Why the other options are wrong:
✘ Banning all fats: Some fat is needed.
✘ Promoting sugary drinks in schools: The opposite of healthy.
✘ Advising everyone to skip breakfast: Not a recommended strategy.'),
('GNS 112/227 · Nutrition & Dietetics', 'Food fortification means:', '["Growing food in a garden", "Removing nutrients from food", "Adding nutrients to commonly eaten foods", "Cooking food for longer"]'::jsonb, 2, '✔ Adding nutrients to commonly eaten foods: Examples are iodised salt, vitamin A in sugar or oil, and iron and folic acid in flour.

Why the other options are wrong:
✘ Removing nutrients from food: The opposite.
✘ Growing food in a garden: That is food production.
✘ Cooking food for longer: Not fortification.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which cause of malnutrition is an eating disorder?', '["Poverty", "Malabsorption", "Anorexia nervosa", "Famine"]'::jsonb, 2, '✔ Anorexia nervosa: A psychiatric illness with fear of weight gain and severe food restriction. Bulimia nervosa (binge eating and purging) is another.

Why the other options are wrong:
✘ Famine: A food shortage, not an eating disorder.
✘ Malabsorption: A digestive problem.
✘ Poverty: A social cause.'),
('GNS 112/227 · Nutrition & Dietetics', 'Vitamin C deficiency causes:', '["Beriberi", "Pellagra", "Rickets", "Scurvy (bleeding gums, poor wound healing)"]'::jsonb, 3, '✔ Scurvy (bleeding gums, poor wound healing): Vitamin C is needed for collagen. Sources are citrus fruits, guava, tomatoes and green vegetables.

Why the other options are wrong:
✘ Rickets: Vitamin D deficiency.
✘ Beriberi: Thiamine (B1) deficiency.
✘ Pellagra: Niacin (B3) deficiency.'),
('GNS 112/227 · Nutrition & Dietetics', 'Pellagra, caused by niacin deficiency, presents with:', '["Goitre", "Dermatitis, diarrhoea and dementia (the 3 Ds)", "Night blindness and dry eyes", "Bleeding gums"]'::jsonb, 1, '✔ Dermatitis, diarrhoea and dementia (the 3 Ds): It is seen where maize is the staple without other foods. Untreated it can lead to death (the 4th D).

Why the other options are wrong:
✘ Night blindness and dry eyes: Vitamin A deficiency.
✘ Bleeding gums: Vitamin C deficiency.
✘ Goitre: Iodine deficiency.'),
('GNS 112/227 · Nutrition & Dietetics', 'Beriberi is caused by deficiency of:', '["Vitamin B12", "Vitamin K", "Thiamine (vitamin B1)", "Vitamin D"]'::jsonb, 2, '✔ Thiamine (vitamin B1): Seen with diets of polished rice or in alcoholism. It affects nerves (dry beriberi) and the heart (wet beriberi).

Why the other options are wrong:
✘ Vitamin B12: Causes pernicious anaemia.
✘ Vitamin K: Causes bleeding.
✘ Vitamin D: Causes rickets.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which food is the best source of vitamin A in Nigeria?', '["Cassava flour (garri)", "Red palm oil, dark green leaves and orange fruits or vegetables", "White rice", "Sugar"]'::jsonb, 1, '✔ Red palm oil, dark green leaves and orange fruits or vegetables: Carrots, pawpaw, mango, sweet potato (orange), liver and egg yolk are also rich sources.

Why the other options are wrong:
✘ White rice: Very low in vitamin A.
✘ Cassava flour (garri): Very low in vitamin A.
✘ Sugar: Contains no vitamin A unless fortified.'),
('GNS 112/227 · Nutrition & Dietetics', 'For a patient whose BMI is very low before elective surgery, the nurse should first refer to:', '["The dietitian", "The physiotherapist", "The speech and language therapist", "The chef"]'::jsonb, 0, '✔ The dietitian: A dietitian assesses needs and plans nutritional support to improve healing and reduce complications.

Why the other options are wrong:
✘ The speech and language therapist: Refer to them for swallowing problems.
✘ The chef: Not a clinical referral.
✘ The physiotherapist: For mobility, not nutrition.'),
('GNS 112/227 · Nutrition & Dietetics', 'A resident in a care home struggles to swallow and chew food. The nurse should refer to:', '["The care manager", "The speech and language therapist", "The social worker", "The tissue viability nurse"]'::jsonb, 1, '✔ The speech and language therapist: They assess swallowing (dysphagia) and advise on safe food textures to prevent aspiration.

Why the other options are wrong:
✘ The tissue viability nurse: For wounds and pressure ulcers.
✘ The social worker: For social needs.
✘ The care manager: For care coordination, not swallowing.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient in pain needs weighing for a weight-based drug but cannot stand. What should the nurse do?', '["Guess the weight", "Document that weight cannot be obtained and give the usual dose", "Omit the drug without telling anyone", "Give pain relief and use bed scales or a hoist with built-in scales"]'::jsonb, 3, '✔ Give pain relief and use bed scales or a hoist with built-in scales: An accurate weight is needed for safe dosing. Guessing the weight is unsafe.

Why the other options are wrong:
✘ Guess the weight: Unsafe.
✘ Document that weight cannot be obtained and give the usual dose: Unsafe.
✘ Omit the drug without telling anyone: Withholding without informing the prescriber is unsafe.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which supplement, if the full prescribed volume is taken, provides all protein, vitamins, minerals and trace elements?', '["Glucose polymer powders", "Nutritionally complete sip feeds", "Energy drinks", "Protein shakes only"]'::jsonb, 1, '✔ Nutritionally complete sip feeds: Sip feeds are designed to be complete. Protein shakes, energy drinks and fat/glucose powders supply only some nutrients.

Why the other options are wrong:
✘ Energy drinks: Mainly sugar.
✘ Glucose polymer powders: Energy only.
✘ Protein shakes only: Lack the full range of micronutrients.'),
('GNS 112/227 · Nutrition & Dietetics', 'A Malnutrition Universal Screening Tool (MUST) score of 2 or more means:', '["High risk of malnutrition", "Low risk", "No action needed", "Medium risk"]'::jsonb, 0, '✔ High risk of malnutrition: Refer to a dietitian, start treatment and monitor. A score of 1 is medium risk; 0 is low risk.

Why the other options are wrong:
✘ Low risk: That is 0.
✘ Medium risk: That is 1.
✘ No action needed: High risk needs action.'),
('GNS 112/227 · Nutrition & Dietetics', 'For a patient at medium risk on MUST, the nurse should:', '["Observe and repeat screening weekly in hospital (at least monthly in the community)", "Do nothing", "Start parenteral nutrition at once", "Check once a year"]'::jsonb, 0, '✔ Observe and repeat screening weekly in hospital (at least monthly in the community): Document dietary intake for 3 days and act if intake is poor. High-risk patients are referred to a dietitian.

Why the other options are wrong:
✘ Do nothing: Medium risk needs observation.
✘ Check once a year: Too infrequent.
✘ Start parenteral nutrition at once: Not indicated for medium risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When examining the abdomen, the correct order of techniques is:', '["Palpation, percussion, inspection, auscultation", "Auscultation, inspection, palpation, percussion", "Inspection, auscultation, percussion, palpation", "Inspection, palpation, percussion, auscultation"]'::jsonb, 2, '✔ Inspection, auscultation, percussion, palpation: The abdomen is the exception to the usual order: listen before percussing or palpating, because touching the abdomen can change bowel sounds.

Why the other options are wrong:
✘ Inspection, palpation, percussion, auscultation: This is the order for other systems, not the abdomen.
✘ Palpation, percussion, inspection, auscultation: Inspection always comes first.
✘ Auscultation, inspection, palpation, percussion: Inspection always comes first.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient reports nausea and constipation. The nurse''s priority action is to:', '["Complete an abdominal assessment", "Give an anti-nausea drug at once", "Collect a stool sample", "Notify the physician without assessing"]'::jsonb, 0, '✔ Complete an abdominal assessment: Assess before acting: bowel sounds, distension, tenderness and last bowel movement may reveal an obstruction that needs urgent care.

Why the other options are wrong:
✘ Give an anti-nausea drug at once: Treating without assessing may mask a serious problem.
✘ Collect a stool sample: Not the first step.
✘ Notify the physician without assessing: The nurse should assess first so a full report can be given.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Denture-related stomatitis typically shows as:', '["Yellow teeth", "White patches on the tongue only", "Shiny red patches on the palate and gums under the denture", "Black hairy tongue"]'::jsonb, 2, '✔ Shiny red patches on the palate and gums under the denture: It is usually caused by Candida under poorly cleaned or ill-fitting dentures. Remove dentures at night and clean them daily.

Why the other options are wrong:
✘ White patches on the tongue only: More typical of oral thrush in general.
✘ Black hairy tongue: A different condition.
✘ Yellow teeth: Staining, not stomatitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cause of gingivitis (bleeding gums) is:', '["Too much vitamin C", "Eating fruit", "Poor removal of dental plaque", "Drinking water"]'::jsonb, 2, '✔ Poor removal of dental plaque: Plaque bacteria inflame the gums. Effective brushing twice daily with a soft brush and flossing remove plaque.

Why the other options are wrong:
✘ Too much vitamin C: Vitamin C deficiency, not excess, causes bleeding gums.
✘ Drinking water: Not a cause.
✘ Eating fruit: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which mouth care method is no longer recommended?', '["Normal saline mouth rinse", "Glycerine and lemon swabs", "Soft toothbrush and toothpaste", "Chlorhexidine mouthwash where indicated"]'::jsonb, 1, '✔ Glycerine and lemon swabs: They dry the mouth and the acid harms tooth enamel. Use a soft toothbrush with toothpaste, and chlorhexidine where indicated.

Why the other options are wrong:
✘ Soft toothbrush and toothpaste: This is the recommended method.
✘ Normal saline mouth rinse: Still used.
✘ Chlorhexidine mouthwash where indicated: Still used for specific patients.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a cause of gingival bleeding?', '["Warfarin or aspirin", "Vitamin C or K deficiency", "Vigorous brushing", "Drinking enough water"]'::jsonb, 3, '✔ Drinking enough water: Causes include plaque, vigorous brushing, vitamin C or K deficiency, anticoagulants (warfarin, aspirin, heparin), pregnancy and blood disorders.

Why the other options are wrong:
✘ Vigorous brushing: Can cause gum bleeding.
✘ Vitamin C or K deficiency: Can cause gum bleeding.
✘ Warfarin or aspirin: Can cause gum bleeding.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The term gavage means:', '["Washing out the stomach", "Giving liquid feed into the stomach through a tube", "Visual examination of the stomach", "A surgical opening into the stomach"]'::jsonb, 1, '✔ Giving liquid feed into the stomach through a tube: Lavage, in contrast, is washing out (irrigating) the stomach.

Why the other options are wrong:
✘ Washing out the stomach: That is gastric lavage.
✘ Visual examination of the stomach: That is gastroscopy.
✘ A surgical opening into the stomach: That is gastrostomy.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before giving a tube feed, the nurse should assess:', '["That the feed is used straight from the refrigerator", "Eyesight and hearing", "The gastrointestinal tract, including bowel sounds, distension and last bowel movement", "The amount of air in the stomach"]'::jsonb, 2, '✔ The gastrointestinal tract, including bowel sounds, distension and last bowel movement: Feeding a patient with absent bowel sounds or distension risks vomiting and aspiration. Also confirm tube position.

Why the other options are wrong:
✘ Eyesight and hearing: Not relevant to the feed.
✘ That the feed is used straight from the refrigerator: Cold feeds cause cramps; give at room temperature.
✘ The amount of air in the stomach: Not a standard pre-feed check.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The first-line bedside check of nasogastric tube position before each feed is:', '["Gastric aspirate pH of 5.5 or less and the tube mark at the same length as at insertion", "Absence of coughing", "Placing the tube end in water to look for bubbles", "The whoosh test (injecting air and listening)"]'::jsonb, 0, '✔ Gastric aspirate pH of 5.5 or less and the tube mark at the same length as at insertion: A low pH shows the tube is in the stomach. If pH is above 5.5 or no aspirate is obtained, do not feed; an X-ray may be needed. The "whoosh" (air) test is unsafe and no longer used.

Why the other options are wrong:
✘ The whoosh test (injecting air and listening): Unreliable and no longer recommended.
✘ Placing the tube end in water to look for bubbles: Unreliable and unsafe.
✘ Absence of coughing: A tube can be in the lung without coughing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When is an X-ray used to confirm nasogastric tube position?', '["When pH cannot confirm position, or in high-risk patients and after initial insertion in some settings", "Only after the tube is removed", "Before every feed", "Never"]'::jsonb, 0, '✔ When pH cannot confirm position, or in high-risk patients and after initial insertion in some settings: X-ray is the gold standard but is not done before every feed. The routine check is pH of the aspirate and the external tube length.

Why the other options are wrong:
✘ Before every feed: Not practical and not necessary.
✘ Never: X-ray is used when pH is unclear.
✘ Only after the tube is removed: Not useful then.'),
('GNS 122–320 · Medical-Surgical Nursing', 'To reduce the risk of aspiration during enteral feeding, the patient should be positioned:', '["Flat on the back", "Head down (Trendelenburg)", "Prone", "Sitting up at least 30–45 degrees during and for about 30–60 minutes after the feed"]'::jsonb, 3, '✔ Sitting up at least 30–45 degrees during and for about 30–60 minutes after the feed: Upright posture reduces reflux of feed into the lungs.

Why the other options are wrong:
✘ Flat on the back: Greatly increases aspiration risk.
✘ Prone: Not suitable for feeding.
✘ Head down (Trendelenburg): Increases reflux and aspiration.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which medicine can safely be given through a nasogastric tube?', '["Lactulose syrup", "A modified-release tablet crushed", "An enteric-coated tablet crushed", "All the patient''s drugs mixed together in one syringe"]'::jsonb, 0, '✔ Lactulose syrup: Liquid forms are preferred. Enteric-coated and modified-release tablets must not be crushed. Flush the tube with water before and after each drug.

Why the other options are wrong:
✘ A modified-release tablet crushed: Crushing destroys the slow-release mechanism and can cause overdose.
✘ An enteric-coated tablet crushed: Crushing removes the protective coating.
✘ All the patient''s drugs mixed together in one syringe: Drugs can interact and block the tube; give each separately with flushes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient started a hyperosmolar feed yesterday and now has diarrhoea without fever. The most likely cause is:', '["Being in hospital", "The feed", "Food poisoning", "A hospital-acquired infection"]'::jsonb, 1, '✔ The feed: Concentrated (hyperosmolar) feeds draw water into the bowel. Slowing the rate or changing the feed often helps; involve the dietitian.

Why the other options are wrong:
✘ A hospital-acquired infection: Possible, but less likely without fever and with a new feed.
✘ Food poisoning: Less likely; he is fed through a tube.
✘ Being in hospital: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which should be monitored in a patient on long-term enteral feeding?', '["Hair colour", "Blood glucose, full blood count, electrolytes, stoma site and body weight", "Eyesight and hearing", "Daily ECG and lung function"]'::jsonb, 1, '✔ Blood glucose, full blood count, electrolytes, stoma site and body weight: These detect hyperglycaemia, refeeding syndrome, infection and whether nutritional goals are met.

Why the other options are wrong:
✘ Eyesight and hearing: Not specific.
✘ Daily ECG and lung function: Not routine.
✘ Hair colour: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A post-laparotomy patient with a nasogastric tube on low suction complains of nausea. The nurse should first:', '["Check that the nasogastric tube is patent", "Give an antiemetic straight away", "Remove the tube", "Tell the patient to take deep breaths"]'::jsonb, 0, '✔ Check that the nasogastric tube is patent: A blocked tube lets the stomach fill, causing nausea and vomiting. Restoring drainage treats the cause.

Why the other options are wrong:
✘ Give an antiemetic straight away: Treats the symptom, not the likely cause.
✘ Tell the patient to take deep breaths: Does not address the cause.
✘ Remove the tube: Not without a prescription.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When changing a central venous line connection, the patient is asked to:', '["Turn the head towards the line", "Breathe in deeply and quickly", "Breathe normally", "Take a deep breath, hold it and bear down (Valsalva)"]'::jsonb, 3, '✔ Take a deep breath, hold it and bear down (Valsalva): This raises chest pressure and prevents air being drawn into the vein (air embolism).

Why the other options are wrong:
✘ Breathe in deeply and quickly: May draw air into the vein.
✘ Turn the head towards the line: Does not prevent air embolism.
✘ Breathe normally: Does not protect against air embolism.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The usual position for abdominal paracentesis is:', '["Supine or sitting with the head of the bed raised (about 45 degrees)", "Standing", "Prone", "Head down"]'::jsonb, 0, '✔ Supine or sitting with the head of the bed raised (about 45 degrees): This lets fluid collect in the lower abdomen. Ask the patient to empty the bladder first to avoid puncturing it.

Why the other options are wrong:
✘ Prone: Not used.
✘ Head down: Not used.
✘ Standing: Not used.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a liver biopsy, the patient is positioned:', '["Sitting upright immediately", "Prone", "On the left side", "On the right side for a few hours"]'::jsonb, 3, '✔ On the right side for a few hours: Lying on the right side presses the liver against the chest wall and reduces bleeding from the puncture site.

Why the other options are wrong:
✘ On the left side: Does not compress the puncture site.
✘ Prone: Not the usual position.
✘ Sitting upright immediately: Does not compress the site.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most serious early complication after a liver biopsy is:', '["Bleeding (intraperitoneal haemorrhage)", "Mild pain at the puncture site", "Hunger", "Hair loss"]'::jsonb, 0, '✔ Bleeding (intraperitoneal haemorrhage): The liver is very vascular. Watch for rising pulse, falling BP, rapid breathing and abdominal pain, especially in the first 24 hours.

Why the other options are wrong:
✘ Mild pain at the puncture site: Common but not serious.
✘ Hunger: Not a complication.
✘ Hair loss: Not a complication.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a liver biopsy, which observation suggests a serious complication?', '["Pulse 76 and normal BP", "Mild site discomfort", "Wanting to sleep after sedation", "Pulse 104, respirations 24 and falling blood pressure"]'::jsonb, 3, '✔ Pulse 104, respirations 24 and falling blood pressure: Tachycardia and tachypnoea suggest bleeding (shock). Inform the doctor urgently.

Why the other options are wrong:
✘ Pulse 76 and normal BP: Normal.
✘ Mild site discomfort: Expected.
✘ Wanting to sleep after sedation: Expected.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Possible complications of liver biopsy include puncture of:', '["The bladder", "The heart or oesophagus", "The kidney only", "The pleura, a blood vessel or a bile duct"]'::jsonb, 3, '✔ The pleura, a blood vessel or a bile duct: These cause pneumothorax, bleeding or bile peritonitis. Clotting tests are checked before the procedure.

Why the other options are wrong:
✘ The heart or oesophagus: Not usual.
✘ The kidney only: Not the usual risk.
✘ The bladder: Not near the site.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In a gastric ulcer, epigastric pain typically:', '["Radiates to the back with bluish periumbilical skin", "Comes with a rigid board-like abdomen and fever", "Gets worse after eating, often with weight loss", "Is relieved by eating and wakes the patient at night"]'::jsonb, 2, '✔ Gets worse after eating, often with weight loss: Food increases acid and irritates the ulcer, so patients may avoid eating. In a duodenal ulcer, pain usually comes when the stomach is empty and at night and is relieved by food.

Why the other options are wrong:
✘ Is relieved by eating and wakes the patient at night: More typical of a duodenal ulcer.
✘ Radiates to the back with bluish periumbilical skin: Suggests acute pancreatitis.
✘ Comes with a rigid board-like abdomen and fever: Suggests peritonitis (for example a perforation).'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haematochezia means:', '["Vomiting fresh blood", "Coffee-ground vomit", "Black tarry stools", "Passing red or maroon blood from the rectum"]'::jsonb, 3, '✔ Passing red or maroon blood from the rectum: Usually from lower GI bleeding (for example haemorrhoids or diverticular disease), or a brisk upper GI bleed.

Why the other options are wrong:
✘ Black tarry stools: That is melaena (upper GI bleed).
✘ Coffee-ground vomit: Upper GI bleeding.
✘ Vomiting fresh blood: That is haematemesis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Melaena (black, tarry stool) usually indicates:', '["Bleeding from the upper gastrointestinal tract", "Lack of fibre", "Normal stool", "Bleeding from haemorrhoids"]'::jsonb, 0, '✔ Bleeding from the upper gastrointestinal tract: Blood digested on its way through the gut turns black. Causes include peptic ulcer and oesophageal varices. Iron tablets can also make stools black but not tarry.

Why the other options are wrong:
✘ Bleeding from haemorrhoids: Gives bright red blood.
✘ Normal stool: Melaena is not normal.
✘ Lack of fibre: Does not cause melaena.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is a major cause of haemorrhoids?', '["Straining to pass stool from constipation", "A high-fibre diet", "Drinking plenty of water", "Regular walking"]'::jsonb, 0, '✔ Straining to pass stool from constipation: Low fibre intake, pregnancy, obesity and prolonged sitting also contribute. Advise high fibre, plenty of fluids and not delaying defecation.

Why the other options are wrong:
✘ A high-fibre diet: Fibre helps prevent haemorrhoids.
✘ Regular walking: Activity helps prevent constipation.
✘ Drinking plenty of water: Helps prevent constipation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which statement by a patient with hepatitis A shows a need for more teaching?', '["\"I''ll avoid preparing food for others while I''m ill\"", "\"I''ll use my own towel\"", "\"I will wash my hands before cooking\"", "\"We can share towels with the children\""]'::jsonb, 3, '✔ "We can share towels with the children": Hepatitis A spreads by the faecal–oral route. Personal items should not be shared, and good hand-washing (especially after the toilet and before preparing food) is essential.

Why the other options are wrong:
✘ "I will wash my hands before cooking": Correct.
✘ "I''ll avoid preparing food for others while I''m ill": Correct.
✘ "I''ll use my own towel": Correct.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hepatitis A is mainly transmitted by:', '["Blood transfusion only", "Airborne droplets", "Mosquito bites", "The faecal–oral route (contaminated food and water)"]'::jsonb, 3, '✔ The faecal–oral route (contaminated food and water): Prevention includes safe water, hand-washing, sanitation and vaccination. It does not cause chronic liver disease.

Why the other options are wrong:
✘ Blood transfusion only: Hepatitis B and C spread mainly through blood.
✘ Mosquito bites: Not a route for hepatitis A.
✘ Airborne droplets: Not the main route.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with difficulty swallowing (dysphagia) is most likely to have which investigation?', '["Arthroscopy", "Colonoscopy", "Cystoscopy", "Gastroscopy (oesophagogastroduodenoscopy)"]'::jsonb, 3, '✔ Gastroscopy (oesophagogastroduodenoscopy): A camera views the oesophagus, stomach and duodenum to look for strictures, tumours or inflammation.

Why the other options are wrong:
✘ Colonoscopy: Views the large bowel.
✘ Cystoscopy: Views the bladder.
✘ Arthroscopy: Views a joint.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a bulky oesophageal tumour cannot swallow food. Which feeding route is most suitable?', '["Continue normal oral food", "Gastrostomy (for example radiologically inserted, RIG)", "Rectal feeding", "Nasogastric tube"]'::jsonb, 1, '✔ Gastrostomy (for example radiologically inserted, RIG): A nasogastric tube or endoscope may not pass the tumour; a radiologically inserted gastrostomy bypasses it.

Why the other options are wrong:
✘ Nasogastric tube: May not pass the tumour.
✘ Continue normal oral food: Unsafe.
✘ Rectal feeding: Not a route for nutrition.'),
('GNS 122–320 · Medical-Surgical Nursing', 'On examination of a patient with peritonitis, the nurse expects:', '["Rebound tenderness, guarding and a rigid abdomen", "Hyperactive high-pitched bowel sounds", "A soft, non-tender abdomen with normal bowel sounds", "Painless abdominal swelling"]'::jsonb, 0, '✔ Rebound tenderness, guarding and a rigid abdomen: Peritoneal inflammation causes involuntary muscle spasm. Bowel sounds are usually reduced or absent, and the patient lies still.

Why the other options are wrong:
✘ A soft, non-tender abdomen with normal bowel sounds: Normal findings.
✘ Hyperactive high-pitched bowel sounds: More typical of early bowel obstruction.
✘ Painless abdominal swelling: Peritonitis is very painful.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Crohn''s disease can affect:', '["Only the rectum", "Any part of the gut from mouth to anus, with patchy full-thickness inflammation", "Only the stomach", "Only the liver"]'::jsonb, 1, '✔ Any part of the gut from mouth to anus, with patchy full-thickness inflammation: Ulcerative colitis, by contrast, affects only the colon and rectum, in a continuous mucosal pattern, and commonly causes bloody diarrhoea with mucus.

Why the other options are wrong:
✘ Only the rectum: That pattern starts in ulcerative colitis.
✘ Only the stomach: Not correct.
✘ Only the liver: Crohn''s is a bowel disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In a patient with Crohn''s disease, the most useful assessment of nutritional status is:', '["Bleeding gums only", "Facial flushing", "Hair colour", "Anthropometric measurements (weight, BMI, MUAC)"]'::jsonb, 3, '✔ Anthropometric measurements (weight, BMI, MUAC): Malabsorption and poor intake cause weight loss and deficiencies. Measurements track change over time.

Why the other options are wrong:
✘ Facial flushing: Not a nutrition measure.
✘ Hair colour: Not a reliable measure.
✘ Bleeding gums only: One sign, not a full assessment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After colonoscopy, a patient feels abdominal cramps. The usual advice is:', '["Stay flat in bed for 12 hours", "Drink 2 litres at once", "Cramps are from air used during the test; walking and passing wind help, and he may eat once sedation wears off", "Have half-hourly BP for 12 hours"]'::jsonb, 2, '✔ Cramps are from air used during the test; walking and passing wind help, and he may eat once sedation wears off: Severe pain, fever or rectal bleeding must be reported, as they may suggest perforation.

Why the other options are wrong:
✘ Stay flat in bed for 12 hours: Not needed.
✘ Drink 2 litres at once: Not advised.
✘ Have half-hourly BP for 12 hours: Not routine.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a sign of hypoglycaemia?', '["Sweating", "Hunger", "Trembling", "Ketoacidosis"]'::jsonb, 3, '✔ Ketoacidosis: Ketoacidosis is a complication of very high glucose and lack of insulin. Hypoglycaemia causes hunger, sweating, shaking, anxiety, palpitations, confusion and blurred vision.

Why the other options are wrong:
✘ Sweating: A sign.
✘ Hunger: A sign.
✘ Trembling: A sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A diabetic patient is trembling and dizzy. The nurse''s next action is to:', '["Check the blood glucose", "Give the scheduled metformin", "Tell the patient to sleep it off", "Call the doctor before doing anything"]'::jsonb, 0, '✔ Check the blood glucose: Confirm hypoglycaemia quickly, then give 15–20 g of fast-acting sugar if low. If the patient is unconscious, do not give anything by mouth; give IV glucose or IM glucagon.

Why the other options are wrong:
✘ Give the scheduled metformin: This lowers glucose further.
✘ Call the doctor before doing anything: Check glucose first; it takes seconds.
✘ Tell the patient to sleep it off: Dangerous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which diabetes drug is least likely to cause hypoglycaemia on its own?', '["Insulin", "Gliclazide", "Metformin", "Glibenclamide (a sulphonylurea)"]'::jsonb, 2, '✔ Metformin: Metformin reduces liver glucose output and does not stimulate insulin release. Insulin and sulphonylureas (for example glibenclamide) commonly cause hypoglycaemia.

Why the other options are wrong:
✘ Insulin: A common cause.
✘ Glibenclamide (a sulphonylurea): A common cause.
✘ Gliclazide: A sulphonylurea; can cause hypoglycaemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Metformin is usually withheld for 48 hours after which procedure?', '["A blood pressure check", "An ECG", "An ordinary chest X-ray", "A CT scan with iodinated contrast"]'::jsonb, 3, '✔ A CT scan with iodinated contrast: Contrast can impair kidney function, and metformin with poor kidney function risks lactic acidosis. Restart after kidney function is confirmed.

Why the other options are wrong:
✘ An ordinary chest X-ray: No contrast is used.
✘ An ECG: No contrast is used.
✘ A blood pressure check: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a common cause of hyperglycaemia in a diabetic patient?', '["Eating too much carbohydrate", "Infection", "Over-treating a hypoglycaemic episode", "Eating too little protein"]'::jsonb, 3, '✔ Eating too little protein: Common causes are too much carbohydrate, missed or insufficient medication, infection, stress, steroids and over-treating a low.

Why the other options are wrong:
✘ Infection: Stress hormones raise glucose.
✘ Over-treating a hypoglycaemic episode: Too much sugar causes a rebound high.
✘ Eating too much carbohydrate: Raises glucose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which feature is more typical of type 1 than type 2 diabetes?', '["Frequent urination", "Ketones (ketoacidosis)", "Thirst", "Tiredness"]'::jsonb, 1, '✔ Ketones (ketoacidosis): Type 1 involves absolute lack of insulin, so fat is broken down into ketones. Thirst and polyuria occur in both types.

Why the other options are wrong:
✘ Thirst: Occurs in both.
✘ Frequent urination: Occurs in both.
✘ Tiredness: Occurs in both.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Capillary blood glucose testing may be unreliable when:', '["The patient has eaten", "Peripheral circulation is poor (for example shock)", "The patient is right-handed", "The patient is pregnant"]'::jsonb, 1, '✔ Peripheral circulation is poor (for example shock): Finger-prick blood may not reflect true blood glucose. A venous or arterial laboratory sample is preferred.

Why the other options are wrong:
✘ The patient has eaten: Testing after meals is normal.
✘ The patient is right-handed: Not relevant.
✘ The patient is pregnant: Capillary testing is used in pregnancy.'),
('GNS 111–221 · Foundation of Nursing', 'An elderly patient with diabetes has poorly fitting dentures and is eating very little. The greatest nutritional risk is:', '["Hyperglycaemia", "Dehydration only", "Malnutrition", "Obesity"]'::jsonb, 2, '✔ Malnutrition: Pain or difficulty chewing reduces food intake. Arrange a dental review, offer soft nutritious foods and monitor weight.

Why the other options are wrong:
✘ Hyperglycaemia: Less likely when she is eating little.
✘ Obesity: Unlikely when intake is poor.
✘ Dehydration only: Possible but not the main nutritional risk.'),
('GNS 111–221 · Foundation of Nursing', 'Which advice about healthy eating is correct for most adults?', '["Eat at least 5 portions of fruit and vegetables daily", "Eat 1 portion of fruit and vegetables a week", "Avoid all fruit if diabetic", "Replace vegetables with fizzy drinks"]'::jsonb, 0, '✔ Eat at least 5 portions of fruit and vegetables daily: Fruit and vegetables provide vitamins, minerals and fibre and help prevent heart disease, stroke and some cancers. This also applies to people with type 2 diabetes.

Why the other options are wrong:
✘ Eat 1 portion of fruit and vegetables a week: Far too little.
✘ Avoid all fruit if diabetic: Whole fruit in sensible portions is fine.
✘ Replace vegetables with fizzy drinks: Unhealthy.'),
('GNS 111–221 · Foundation of Nursing', 'Which is the best indicator that a patient''s nutrition is improving?', '["The patient says they like the food", "The patient''s hair grows longer", "Steady weight gain towards target and improved energy", "Fewer visitors"]'::jsonb, 2, '✔ Steady weight gain towards target and improved energy: Serial weights over time are the simplest objective measure.

Why the other options are wrong:
✘ The patient says they like the food: Useful, but not an objective measure.
✘ The patient''s hair grows longer: Not reliable.
✘ Fewer visitors: Not related.'),
('GNS 111–221 · Foundation of Nursing', 'Which fluid intake is usually advised for a healthy adult each day?', '["No water if eating fruit", "About 1.5–2.5 litres (6–8 cups), more in hot weather or with fever", "200 ml", "10 litres"]'::jsonb, 1, '✔ About 1.5–2.5 litres (6–8 cups), more in hot weather or with fever: Adequate fluid prevents dehydration, constipation and urinary infection.

Why the other options are wrong:
✘ 200 ml: Far too little.
✘ 10 litres: Far too much.
✘ No water if eating fruit: Water is still needed.'),
('GNS 111–221 · Foundation of Nursing', 'A nurse feeding a patient with dysphagia should:', '["Feed as fast as possible to save time", "Give thin fluids quickly with a straw", "Feed the patient lying flat", "Sit the patient upright, give small amounts of the prescribed texture and check the mouth is clear before the next spoon"]'::jsonb, 3, '✔ Sit the patient upright, give small amounts of the prescribed texture and check the mouth is clear before the next spoon: This lowers the risk of choking and aspiration. Follow the speech therapist''s plan.

Why the other options are wrong:
✘ Feed the patient lying flat: Increases aspiration risk.
✘ Give thin fluids quickly with a straw: Unsafe in dysphagia unless approved.
✘ Feed as fast as possible to save time: Increases choking risk.'),
('Midwifery · Obstetric Emergencies', 'The non-pneumatic anti-shock garment (NASG) works mainly by:', '["Contracting the uterus like oxytocin", "Compressing the lower body to push blood to the heart, brain and lungs and reduce pelvic blood flow", "Clotting the blood", "Warming the patient"]'::jsonb, 1, '✔ Compressing the lower body to push blood to the heart, brain and lungs and reduce pelvic blood flow: Circumferential pressure moves blood from the legs and abdomen to vital organs and reduces bleeding from the uterus while definitive treatment is arranged.

Why the other options are wrong:
✘ Contracting the uterus like oxytocin: The NASG has no drug action on the uterus.
✘ Clotting the blood: It does not affect clotting.
✘ Warming the patient: Warmth is not its mechanism.'),
('Midwifery · Obstetric Emergencies', 'The NASG is applied in which order of segments?', '["Pelvis first, then legs", "Any order, as long as it is tight", "From the ankles upwards, segments 1 to 6", "From the abdomen downwards, segments 6 to 1"]'::jsonb, 2, '✔ From the ankles upwards, segments 1 to 6: Segment 1 ankles, 2 calves, 3 thighs, 4 pelvis, 5 abdomen with the pressure ball over the umbilicus, and 6 secured over 5.

Why the other options are wrong:
✘ From the abdomen downwards, segments 6 to 1: Starting at the abdomen would trap blood in the legs.
✘ Pelvis first, then legs: Not the correct order.
✘ Any order, as long as it is tight: The order matters for moving blood upwards.'),
('Midwifery · Obstetric Emergencies', 'Where is the pressure ball of the NASG positioned?', '["Directly over the umbilicus", "Over the chest", "Over the knees", "Under the back"]'::jsonb, 0, '✔ Directly over the umbilicus: The ball in segment 5 compresses the abdominal aorta and uterus, reducing blood flow to the pelvis.

Why the other options are wrong:
✘ Over the chest: Segments do not go above the lowest rib.
✘ Over the knees: Knees are left free.
✘ Under the back: It goes on the front of the abdomen.'),
('Midwifery · Obstetric Emergencies', 'When applying the NASG, the knees should be:', '["Tied together", "Left free so the legs can bend", "Wrapped tightly with segment 2", "Raised on pillows only"]'::jsonb, 1, '✔ Left free so the legs can bend: This allows movement and comfort; segment 3 goes around the thighs above the knees.

Why the other options are wrong:
✘ Wrapped tightly with segment 2: Segment 2 is for the calves.
✘ Tied together: Not done.
✘ Raised on pillows only: Not part of the procedure.'),
('Midwifery · Obstetric Emergencies', 'Which is a contraindication to the NASG?', '["Ruptured ectopic pregnancy awaiting surgery", "Postpartum haemorrhage with shock", "Bleeding after abortion with shock", "Pregnancy with a live viable baby"]'::jsonb, 3, '✔ Pregnancy with a live viable baby: Pressure over the pregnant uterus reduces blood flow to the baby. Other contraindications are bleeding above the diaphragm, mitral stenosis, heart failure and pulmonary hypertension.

Why the other options are wrong:
✘ Postpartum haemorrhage with shock: This is the main indication.
✘ Bleeding after abortion with shock: An indication.
✘ Ruptured ectopic pregnancy awaiting surgery: An indication.'),
('Midwifery · Obstetric Emergencies', 'The NASG may be removed when:', '["After 10 minutes, whatever her condition", "Only after 7 days", "Pulse is below 100, systolic BP is above 100 mmHg and bleeding is under 50 ml/hour for about 2 hours", "As soon as she reaches the hospital gate"]'::jsonb, 2, '✔ Pulse is below 100, systolic BP is above 100 mmHg and bleeding is under 50 ml/hour for about 2 hours: Removal before the woman is stable can bring back shock.

Why the other options are wrong:
✘ As soon as she reaches the hospital gate: Too early if she is not stable.
✘ After 10 minutes, whatever her condition: Too early.
✘ Only after 7 days: Too long; it is removed once she has been stable.'),
('Midwifery · Obstetric Emergencies', 'How is the NASG removed?', '["One segment at a time from the ankles up, checking pulse and BP 15 minutes after each", "By cutting it off", "Abdomen first, then legs", "All segments at once"]'::jsonb, 0, '✔ One segment at a time from the ankles up, checking pulse and BP 15 minutes after each: Segments 5 and 6 are removed together last. Gradual removal lets the circulation adjust.

Why the other options are wrong:
✘ All segments at once: May cause sudden collapse.
✘ Abdomen first, then legs: Not the correct order.
✘ By cutting it off: It is reusable and is opened, not cut.'),
('Midwifery · Obstetric Emergencies', 'While removing the NASG, the pulse rises by 20 beats/min and systolic BP falls by 20 mmHg. The midwife should:', '["Sit the woman up", "Continue removing the next segment", "Reapply the whole garment and seek help to find the cause of bleeding", "Discharge her home"]'::jsonb, 2, '✔ Reapply the whole garment and seek help to find the cause of bleeding: These changes suggest ongoing bleeding.

Why the other options are wrong:
✘ Continue removing the next segment: Dangerous.
✘ Sit the woman up: May cause collapse.
✘ Discharge her home: She is unstable.'),
('Midwifery · Labour & Delivery', 'In a breech presentation, the denominator is the:', '["Acromion", "Sacrum", "Mentum (chin)", "Occiput"]'::jsonb, 1, '✔ Sacrum: Positions are named by where the sacrum points, e.g. right sacro-anterior (RSA).

Why the other options are wrong:
✘ Occiput: The denominator in a vertex presentation.
✘ Mentum (chin): The denominator in a face presentation.
✘ Acromion: The denominator in a shoulder presentation.'),
('Midwifery · Labour & Delivery', 'In a breech presentation, the engaging diameter of the buttocks is the:', '["Bitrochanteric diameter (10 cm)", "Suboccipitobregmatic (9.5 cm)", "Bisacromial diameter (12 cm)", "Biparietal diameter (9.5 cm)"]'::jsonb, 0, '✔ Bitrochanteric diameter (10 cm): It is the distance between the greater trochanters of the femurs.

Why the other options are wrong:
✘ Biparietal diameter (9.5 cm): A diameter of the head.
✘ Bisacromial diameter (12 cm): The diameter of the shoulders.
✘ Suboccipitobregmatic (9.5 cm): The diameter of a flexed head.'),
('Midwifery · Labour & Delivery', 'In right sacro-anterior (RSA) breech, the sacrum points towards the:', '["Right sacro-iliac joint", "Left sacro-iliac joint", "Symphysis pubis directly", "Right ilio-pectineal eminence"]'::jsonb, 3, '✔ Right ilio-pectineal eminence: Anterior positions are those where the denominator points to the front of the pelvis.

Why the other options are wrong:
✘ Left sacro-iliac joint: Would be a posterior position.
✘ Right sacro-iliac joint: Would be RSP.
✘ Symphysis pubis directly: Would be direct sacro-anterior.'),
('Midwifery · Labour & Delivery', 'In breech delivery, the buttocks are born by:', '["Restitution only", "Extension", "Internal rotation of the head", "Lateral flexion"]'::jsonb, 3, '✔ Lateral flexion: The anterior buttock escapes under the symphysis and the posterior buttock sweeps the perineum as the body bends sideways.

Why the other options are wrong:
✘ Extension: The head is born by flexion, not the buttocks by extension.
✘ Restitution only: Restitution follows birth of the buttocks.
✘ Internal rotation of the head: That happens later.'),
('Midwifery · Labour & Delivery', 'In breech delivery, the after-coming head is born by:', '["Flexion, with the chin, face and sinciput sweeping the perineum", "Rapid traction on the legs", "Lateral flexion", "Extension, as in a vertex delivery"]'::jsonb, 0, '✔ Flexion, with the chin, face and sinciput sweeping the perineum: The occiput rotates under the symphysis and the head is delivered slowly in flexion (e.g. Mauriceau-Smellie-Veit manoeuvre) to avoid sudden decompression.

Why the other options are wrong:
✘ Extension, as in a vertex delivery: In vertex delivery the head is born by extension; in breech by flexion.
✘ Lateral flexion: The buttocks are born this way.
✘ Rapid traction on the legs: Dangerous; causes head and neck injury.'),
('Midwifery · Labour & Delivery', 'In a breech presentation with complete flexion (complete breech), the fetus has:', '["One foot below the buttocks", "Hips flexed and knees extended", "Knees below the buttocks", "Hips and knees both flexed, with the feet beside the buttocks"]'::jsonb, 3, '✔ Hips and knees both flexed, with the feet beside the buttocks: In frank (extended) breech the hips are flexed but knees extended; in footling breech one or both feet present.

Why the other options are wrong:
✘ Hips flexed and knees extended: That is a frank breech.
✘ One foot below the buttocks: That is a footling breech.
✘ Knees below the buttocks: That is a knee presentation.'),
('Midwifery · Family Planning & Reproductive Health', 'Jadelle is a contraceptive implant consisting of:', '["One rod of etonogestrel lasting 3 years", "A copper device placed in the uterus", "Six capsules lasting 10 years", "Two rods of levonorgestrel, effective for up to 5 years"]'::jsonb, 3, '✔ Two rods of levonorgestrel, effective for up to 5 years: Implanon NXT is a single etonogestrel rod effective for 3 years.

Why the other options are wrong:
✘ One rod of etonogestrel lasting 3 years: That is Implanon.
✘ Six capsules lasting 10 years: Norplant had six capsules lasting about 5 years.
✘ A copper device placed in the uterus: That is an IUCD.'),
('Midwifery · Family Planning & Reproductive Health', 'Before removing a Jadelle implant, the midwife should first:', '["Ask the woman to lie prone", "Inject anaesthetic anywhere on the arm", "Palpate and mark both rods", "Make the incision at once"]'::jsonb, 2, '✔ Palpate and mark both rods: Confirming that both rods are present and where they lie plans the incision and ensures complete removal.

Why the other options are wrong:
✘ Make the incision at once: Must locate rods first.
✘ Inject anaesthetic anywhere on the arm: It is injected under the ends of the rods.
✘ Ask the woman to lie prone: The arm is placed on a support; she lies on her back.'),
('Midwifery · Family Planning & Reproductive Health', 'During Jadelle removal, local anaesthetic is injected:', '["Into a vein", "Under the ends of the rods near the planned incision", "Directly into the rods", "Into the opposite arm"]'::jsonb, 1, '✔ Under the ends of the rods near the planned incision: This numbs the site and lifts the rod ends closer to the skin.

Why the other options are wrong:
✘ Directly into the rods: Not possible or useful.
✘ Into a vein: Dangerous.
✘ Into the opposite arm: Ineffective.'),
('Midwifery · Family Planning & Reproductive Health', 'After a Jadelle removal, the midwife holds the incision edges together for 10–15 seconds in order to:', '["Make the rods come out faster", "Close the wound permanently without dressing", "Reduce bleeding", "Test her pain"]'::jsonb, 2, '✔ Reduce bleeding: Gentle pressure gives haemostasis. Then cover with a sterile plaster and pressure bandage.

Why the other options are wrong:
✘ Make the rods come out faster: The rods are already removed.
✘ Test her pain: Not the purpose.
✘ Close the wound permanently without dressing: A dressing is still needed.'),
('Midwifery · Family Planning & Reproductive Health', 'After implant removal, fertility returns:', '["Only after a course of fertility drugs", "After 2 years", "Quickly, usually within a month", "Never"]'::jsonb, 2, '✔ Quickly, usually within a month: Advise a new method immediately if she does not want to become pregnant.

Why the other options are wrong:
✘ After 2 years: Not true.
✘ Never: Not true.
✘ Only after a course of fertility drugs: Not needed.'),
('Midwifery · Family Planning & Reproductive Health', 'Lactational amenorrhoea method (LAM) is reliable only if:', '["Periods have returned but she still breastfeeds", "The baby is under 6 months, exclusively breastfed, and periods have not returned", "The baby is under 2 years and partially breastfed", "The mother bottle-feeds at night"]'::jsonb, 1, '✔ The baby is under 6 months, exclusively breastfed, and periods have not returned: If any one condition is not met, another method is needed.

Why the other options are wrong:
✘ The baby is under 2 years and partially breastfed: Partial breastfeeding is not reliable.
✘ The mother bottle-feeds at night: Reduces protection.
✘ Periods have returned but she still breastfeeds: Return of periods ends LAM protection.'),
('Midwifery · Family Planning & Reproductive Health', 'Which contraceptive is best avoided by a breastfeeding mother in the first 6 months?', '["Combined oral contraceptive pill", "Progestogen-only pill", "Copper IUCD", "Condoms"]'::jsonb, 0, '✔ Combined oral contraceptive pill: Oestrogen can reduce milk supply. Progestogen-only pills, injectables, implants, IUCD and condoms are suitable.

Why the other options are wrong:
✘ Progestogen-only pill: Suitable in breastfeeding.
✘ Copper IUCD: Suitable postpartum.
✘ Condoms: Suitable at any time.'),
('Midwifery · Family Planning & Reproductive Health', 'When giving health education on family planning, for each method the midwife should explain:', '["Only the price", "Only the side effects", "How it works, advantages, disadvantages, contraindications and effectiveness", "Only the method she prefers herself"]'::jsonb, 2, '✔ How it works, advantages, disadvantages, contraindications and effectiveness: This allows informed choice. Then check understanding and allow questions.

Why the other options are wrong:
✘ Only the method she prefers herself: Choice belongs to the client.
✘ Only the price: Not enough information.
✘ Only the side effects: Gives an unbalanced picture.'),
('Midwifery · Family Planning & Reproductive Health', 'Which family planning method is permanent?', '["Tubal ligation or vasectomy", "Condom", "Injectable", "Implant"]'::jsonb, 0, '✔ Tubal ligation or vasectomy: Surgical methods are intended to be permanent; counsel carefully about regret.

Why the other options are wrong:
✘ Implant: Reversible on removal.
✘ Injectable: Reversible.
✘ Condom: Reversible.'),
('Midwifery · Care of the Newborn', 'The full physical examination of the newborn is usually done:', '["Within the first 24 hours after birth, when the baby is quiet", "Only at the 6-week clinic", "Only if the baby looks sick", "While the baby is crying"]'::jsonb, 0, '✔ Within the first 24 hours after birth, when the baby is quiet: A quiet baby allows auscultation of the heart and chest. A full check is also done before discharge.

Why the other options are wrong:
✘ Only at the 6-week clinic: Too late to detect early problems.
✘ Only if the baby looks sick: All babies are examined.
✘ While the baby is crying: Crying makes auscultation difficult.'),
('Midwifery · Care of the Newborn', 'A normal head circumference for a term newborn is:', '["33–35 cm", "40–45 cm", "50 cm", "25–28 cm"]'::jsonb, 0, '✔ 33–35 cm: A small head (microcephaly) or large head (hydrocephalus) needs review.

Why the other options are wrong:
✘ 25–28 cm: Too small.
✘ 40–45 cm: Too large.
✘ 50 cm: An adult size.'),
('Midwifery · Care of the Newborn', 'How is caput succedaneum distinguished from cephalhaematoma?', '["Caput is soft oedema that crosses suture lines; cephalhaematoma is a blood collection limited by suture lines", "Cephalhaematoma is always present at birth", "Both are the same", "Caput is limited by sutures; cephalhaematoma crosses them"]'::jsonb, 0, '✔ Caput is soft oedema that crosses suture lines; cephalhaematoma is a blood collection limited by suture lines: Caput is present at birth and resolves in days. A cephalhaematoma appears after a day or two, takes weeks to resolve, and may increase jaundice.

Why the other options are wrong:
✘ Caput is limited by sutures; cephalhaematoma crosses them: The reverse is true.
✘ Both are the same: They are different.
✘ Cephalhaematoma is always present at birth: It develops after birth.'),
('Midwifery · Care of the Newborn', 'Jaundice appearing within the first 24 hours of life suggests:', '["A sign of overfeeding", "Normal physiological jaundice", "Pathological jaundice, often from haemolysis (e.g. Rh or ABO incompatibility)", "Breast milk jaundice"]'::jsonb, 2, '✔ Pathological jaundice, often from haemolysis (e.g. Rh or ABO incompatibility): It needs urgent bilirubin testing and treatment. Physiological jaundice appears after 24 hours.

Why the other options are wrong:
✘ Normal physiological jaundice: Physiological jaundice appears after 24 hours.
✘ Breast milk jaundice: Appears later, usually after the first week.
✘ A sign of overfeeding: Not a cause.'),
('Midwifery · Care of the Newborn', 'Low-set ears in a newborn may suggest:', '["A chromosomal abnormality such as Down syndrome", "Neonatal jaundice", "Hypothermia", "Normal variation only, never significant"]'::jsonb, 0, '✔ A chromosomal abnormality such as Down syndrome: Look for other features such as flat nasal bridge, upward-slanting eyes, single palmar crease and hypotonia.

Why the other options are wrong:
✘ Normal variation only, never significant: They may be significant.
✘ Neonatal jaundice: Not related.
✘ Hypothermia: Not related.'),
('Midwifery · Care of the Newborn', 'A single umbilical artery in the cord is significant because:', '["It may be associated with other congenital anomalies, especially of the kidneys and heart", "It means the baby is post-term", "It causes neonatal jaundice", "It is normal"]'::jsonb, 0, '✔ It may be associated with other congenital anomalies, especially of the kidneys and heart: The normal cord has 2 arteries and 1 vein.

Why the other options are wrong:
✘ It is normal: The normal cord has two arteries.
✘ It causes neonatal jaundice: Not related.
✘ It means the baby is post-term: Not related.'),
('Midwifery · Care of the Newborn', 'Which test checks a newborn for developmental dysplasia of the hip?', '["APGAR score", "Moro reflex", "Barlow and Ortolani tests", "Babinski reflex"]'::jsonb, 2, '✔ Barlow and Ortolani tests: Early detection allows treatment with a harness and prevents lifelong limp.

Why the other options are wrong:
✘ Moro reflex: Tests the startle reflex.
✘ Babinski reflex: Tests the plantar response.
✘ APGAR score: Assesses condition at birth.'),
('Midwifery · Care of the Newborn', 'When examining the newborn''s anus, the midwife checks for:', '["Hip dislocation", "Patency and passage of meconium", "Tongue-tie", "Undescended testes"]'::jsonb, 1, '✔ Patency and passage of meconium: Imperforate anus needs urgent surgical referral. Most babies pass meconium within 24 hours.

Why the other options are wrong:
✘ Hip dislocation: Checked separately.
✘ Undescended testes: Part of the genital examination.
✘ Tongue-tie: Part of the mouth examination.'),
('Midwifery · Care of the Newborn', 'The normal respiratory rate of a newborn is:', '["40–60 breaths per minute", "12–20 breaths per minute", "20–30 breaths per minute", "80–100 breaths per minute"]'::jsonb, 0, '✔ 40–60 breaths per minute: Rates above 60, grunting, nasal flaring or chest recession suggest respiratory distress.

Why the other options are wrong:
✘ 12–20 breaths per minute: The adult rate.
✘ 80–100 breaths per minute: Too fast.
✘ 20–30 breaths per minute: Too slow for a newborn.'),
('Midwifery · Care of the Newborn', 'The normal heart rate of a newborn is:', '["120–160 beats per minute", "180–220 beats per minute", "80–100 beats per minute", "60–100 beats per minute"]'::jsonb, 0, '✔ 120–160 beats per minute: A rate persistently below 100 or above 160 needs review.

Why the other options are wrong:
✘ 60–100 beats per minute: The adult rate.
✘ 180–220 beats per minute: Tachycardia.
✘ 80–100 beats per minute: Bradycardia.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing & Midwifery Class Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

select count(*) as gen_class_note_questions
  from public.questions
 where programme = 'gen' and source = 'General Nursing & Midwifery Class Notes (Dec 2026)';

commit;

-- Study cards for these notes (General Nursing & Midwifery app only)
insert into public.study_notes (banner, bullets, sort_order, programme)
values
('MATERNAL NUTRITION: KEY NUMBERS', '["Daily IFA: 30–60 mg elemental iron + 400 mcg folic acid; continue iron 6–12 weeks after delivery.", "Calcium 1.5–2.0 g/day from 20 weeks where intake is low (reduces pre-eclampsia); take apart from iron.", "Deworm after the 1st trimester: albendazole 400 mg or mebendazole 500 mg once.", "Anaemia in pregnancy: Hb < 11 g/dL (< 10.5 in the 2nd trimester).", "MUAC < 23 cm = undernourished pregnant woman.", "Extra 300–500 kcal/day in later pregnancy; +500 kcal when breastfeeding. Protein 60–75 g/day."]'::jsonb, 20, 'gen'),
('WEIGHT GAIN IN PREGNANCY', '["Underweight (BMI < 18.5): 12.5–18 kg.", "Normal (18.5–24.9): 11.5–16 kg.", "Overweight (25–29.9): 7–11.5 kg. Obese (≥ 30): 5–9 kg.", "Tea/coffee reduce iron absorption; vitamin C (orange) increases it.", "Iodine → baby''s brain (use iodised salt); high-dose vitamin A is teratogenic."]'::jsonb, 21, 'gen'),
('GROWTH MONITORING', '["Weigh regularly from birth to 3–5 years and plot on the Road-to-Health chart (David Morley; modified by WHO).", "Rising line = good; flat = danger (investigate); falling = very dangerous (refer).", "Under 6 months: gain ≥ 500 g/month; commonest cause of failure = not enough breast milk.", "After 6 months: poor or bulky complementary food and infection.", "Steps: age → weigh → plot → interpret → discuss with mother.", "Under 5: weight-for-age; 5–19 years: BMI-for-age; separate charts for boys and girls."]'::jsonb, 22, 'gen'),
('PUBLIC HEALTH NUTRITION', '["Stunting (height-for-age) = chronic; wasting (weight-for-height) = acute; underweight (weight-for-age) = both.", "Child MUAC < 11.5 cm = SAM; 11.5–12.5 cm = MAM.", "Kwashiorkor = oedema, skin/hair changes; marasmus = severe wasting, no oedema.", "Assessment ABCD: Anthropometric, Biochemical, Clinical, Dietary.", "Adult BMI: < 18.5 under; 18.5–24.9 normal; 25–29.9 over; ≥ 30 obese.", "Key micronutrients: iron, iodine, vitamin A, folic acid."]'::jsonb, 23, 'gen'),
('NATIONAL LABOUR CARE GUIDE (LCG)', '["Adapted from the WHO LCG; 8 sections (WHO 7 + delivery outcome/immediate postpartum).", "ARCP: Assess, Record, Check against the Alert column, Plan with the woman.", "Active phase starts at ≥ 5 cm (partograph 4 cm); VE every 4 h if normal.", "2nd stage alert: ≥ 3 h nullipara, ≥ 2 h multipara.", "Contraction alert: ≤ 2 or > 5 in 10 min, or < 20 s or > 60 s — reassess for 10 min.", "Symbols: x = dilatation, o = descent, p = pushing. PHC refers if no progress in 4 h."]'::jsonb, 24, 'gen'),
('LCG ABBREVIATIONS & ALERTS', '["Supportive care: Y yes, N no, D declines; posture MO mobile, SP supine.", "Decelerations: E early, L late, V variable. Liquor: I intact, C clear, M meconium (+ to +++), B blood.", "Position: A occipito-anterior, P posterior, T transverse. Caput/moulding + ++ +++.", "Urine: P protein, A acetone, G glucose — every 4 h or each void.", "Alerts: FHR < 110 or ≥ 160; maternal pulse < 60 or ≥ 120; SBP < 80 or ≥ 140; temp ≥ 37.5 °C.", "No routine IV fluids — encourage oral fluids."]'::jsonb, 25, 'gen'),
('MIDWIFERY OSCE: NASG & JADELLE', '["NASG: segments 1→6 from ankles up; ball over umbilicus; knees free.", "Contraindications: live viable pregnancy, bleeding above diaphragm, mitral stenosis, heart failure.", "Remove when pulse < 100, SBP > 100, bleeding < 50 ml/h for 2 h — one segment every 15 min from the ankles.", "Pulse ↑ 20 or SBP ↓ 20 → reapply all and seek help.", "Jadelle: 2 levonorgestrel rods, 5 years. Palpate and mark rods → antiseptic → LA under rod ends → small incision → mosquito forceps → pressure 10–15 s → plaster."]'::jsonb, 26, 'gen'),
('MIDWIFERY OSCE: BREECH & NEWBORN EXAM', '["RSA breech: denominator sacrum; bitrochanteric 10 cm; anterior buttock rotates 1/8 forward; buttocks born by lateral flexion; head born by flexion.", "Newborn exam within 24 h, baby quiet, warm hands, head to toe.", "HC 33–35 cm; RR 40–60; HR 120–160.", "Caput crosses sutures; cephalhaematoma does not.", "Jaundice < 24 h = pathological. Single umbilical artery → look for anomalies.", "Hips: Barlow & Ortolani; check anus patency and spine."]'::jsonb, 27, 'gen'),
('DIGESTIVE NURSING ESSENTIALS', '["Abdomen: inspect → auscultate → percuss → palpate.", "NG tube check: aspirate pH ≤ 5.5 and external length unchanged; never the whoosh test.", "Feed sitting ≥ 30–45°; flush before and after drugs; don''t crush MR/EC tablets.", "Liver biopsy: lie on the right side; watch for bleeding (↑ pulse, ↑ RR).", "Melaena = upper GI bleed; haematochezia = fresh red blood PR.", "Hepatitis A: faecal–oral; don''t share towels."]'::jsonb, 28, 'gen')
on conflict (banner) do update
  set bullets = excluded.bullets, sort_order = excluded.sort_order, programme = excluded.programme;

select count(*) as gen_class_note_cards from public.study_notes where programme = 'gen' and sort_order >= 20;
