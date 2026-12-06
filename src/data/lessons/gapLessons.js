// Curriculum gap lessons (CCN 421, 422, 426): blood transfusion, sickle cell crisis and DIC;
// paediatric emergencies; acute kidney injury and dialysis; other medical-surgical emergencies.
export const HAEM_LESSON = {
  id: "transfusion-sickle-cell-dic-explained",
  title: "Blood transfusion, sickle cell crisis and DIC explained",
  summary: "Blood products and indications, safe transfusion steps, transfusion reactions and their management, massive transfusion; sickle cell crisis types and ICU care; DIC causes, tests and treatment.",
  minutes: 20,
  blocks: [
    { type: "p", text: "These topics are in the curriculum's laboratory sciences course (CCN 426) and appear often in council papers. Each point is explained in simple words with **what the nurse does**." },
    { type: "key", items: [["Start a unit within", "30 min of leaving the fridge"], ["Finish a unit within", "4 hours"], ["Observe closely", "first 15 minutes"], ["Universal donor", "O negative red cells"], ["Universal plasma donor", "AB"]] },

    { type: "h", text: "1 · Blood products" },
    { type: "table", head: ["Product", "Main use", "Notes"], rows: [
      ["Whole blood", "Acute major haemorrhage (common in Nigeria)", "Red cells + plasma; risk of overload"],
      ["Packed red cells", "Anaemia, blood loss", "1 unit raises Hb by about 1 g/dl in an adult"],
      ["Fresh frozen plasma (FFP)", "Bleeding with clotting factor deficiency, DIC, warfarin reversal, massive transfusion", "Thaw before use; ABO compatible"],
      ["Platelets", "Low platelets with bleeding, before procedures", "Stored at room temperature, agitated; never refrigerate"],
      ["Cryoprecipitate", "Low fibrinogen (DIC, massive transfusion)", "Rich in fibrinogen and factor VIII"],
      ["Albumin", "Hypoalbuminaemia, liver failure, burns", "Plasma derivative; no cross-match"],
    ] },

    { type: "h", text: "2 · Safe transfusion" },
    { type: "steps", items: [
      "**Valid prescription and consent;** check indication.",
      "**Group and cross-match sample** correctly labelled at the bedside (wrong blood in tube is the commonest fatal error).",
      "**Bedside check by two nurses:** patient's name, hospital number, date of birth on the wristband, prescription and blood bag label; blood group; unit number; expiry date; bag intact, no clots or discolouration.",
      "**Baseline observations:** temperature, pulse, BP, RR, SpO₂ before starting.",
      "**Blood giving set with filter**; no drugs or dextrose in the same line (normal saline only).",
      "**Start slowly** and stay with the patient for the **first 15 minutes**; repeat observations at 15 min, then hourly and at the end.",
      "**Complete within 4 hours**; document unit numbers, times and observations.",
    ] },
    { type: "warn", text: "**Never add drugs to blood** and never run dextrose with blood (it causes red cells to clump and burst). Use only 0.9% saline to flush." },

    { type: "h", text: "3 · Transfusion reactions" },
    { type: "table", head: ["Reaction", "Timing", "Signs", "Action"], rows: [
      ["Acute haemolytic (ABO incompatibility)", "Minutes", "Fever, rigors, loin/back pain, chest pain, hypotension, dark red urine, bleeding (DIC)", "**Stop at once**, keep line open with new saline set, call doctor, return bag and giving set to the lab, send blood and urine samples, treat shock, monitor urine"],
      ["Febrile non-haemolytic", "During or after", "Fever, chills, no shock", "Stop/slow, check identity, paracetamol; restart only if doctor agrees"],
      ["Allergic / anaphylaxis", "Minutes", "Itching, urticaria; wheeze, swelling, hypotension if severe", "Mild: slow, antihistamine. Severe: stop, **IM adrenaline**, oxygen, fluids"],
      ["Circulatory overload (TACO)", "During or within hours", "Breathlessness, crackles, raised JVP, hypertension", "Stop, sit up, oxygen, furosemide"],
      ["Transfusion-related lung injury (TRALI)", "Within 6 h", "Severe hypoxia, bilateral infiltrates, often fever and low BP", "Stop, oxygen/ventilation, supportive"],
      ["Bacterial contamination", "Minutes", "High fever, rigors, septic shock", "Stop, cultures of patient and bag, antibiotics"],
      ["Delayed haemolytic", "5–10 days", "Jaundice, falling Hb", "Report; lab investigation"],
    ] },
    { type: "explain", line: "Massive transfusion: replacing the whole blood volume within 24 hours (or 50% in 3 hours). Complications: hypothermia, low calcium (citrate), high potassium, dilutional coagulopathy and low platelets, acidosis, TACO/TRALI.", simple: "Give red cells, plasma and platelets in balanced ratios, **warm the blood**, check calcium and potassium, and watch clotting.", nurse: "Use a blood warmer for rapid transfusion; give calcium as prescribed; monitor temperature, ECG and clotting." },

    { type: "h", text: "4 · Sickle cell crisis" },
    { type: "explain", line: "Sickle cell disease (HbSS) is an inherited haemoglobin disorder; when oxygen is low, the red cells become sickle-shaped, rigid and block small vessels. Nigeria has the highest burden in the world.", simple: "Triggers of a crisis: **infection, dehydration, cold, hypoxia, acidosis, stress, exertion, pregnancy**." },
    { type: "table", head: ["Crisis", "Features"], rows: [
      ["Vaso-occlusive (painful)", "Commonest: severe bone, chest, abdominal pain; hand-foot syndrome in infants"],
      ["Acute chest syndrome", "Chest pain, fever, cough, hypoxia, new infiltrate on CXR: **leading cause of death**; may need ICU and ventilation"],
      ["Splenic sequestration", "Blood pools in the spleen: sudden enlarging spleen, severe anaemia, shock (young children)"],
      ["Aplastic", "Parvovirus B19 stops red cell production: very low Hb with low reticulocytes"],
      ["Haemolytic", "Faster breakdown: jaundice, falling Hb"],
      ["Others", "Stroke, priapism, infection (osteomyelitis, Salmonella), leg ulcers"],
    ] },
    { type: "list", items: [
      "**Oxygen** to keep SpO₂ ≥ 95%; **warmth**.",
      "**Hydration:** oral or IV fluids (avoid overload, especially in acute chest syndrome).",
      "**Strong analgesia promptly** (opioids, e.g. morphine; paracetamol/NSAIDs if renal function normal); assess pain regularly.",
      "**Antibiotics** for infection; incentive spirometry in chest syndrome.",
      "**Blood transfusion** (simple or exchange) for severe anaemia, sequestration, acute chest syndrome, stroke.",
      "Long term: folic acid, malaria prophylaxis, penicillin prophylaxis in children, vaccines, hydroxyurea; health education.",
    ] },
    { type: "tip", text: "Remember the crisis care as **\"Oxygen, Fluids, Pain relief, Warmth, Antibiotics\"** and look for the trigger." },

    { type: "h", text: "5 · Disseminated intravascular coagulation (DIC)" },
    { type: "explain", line: "DIC is widespread activation of clotting in small vessels that uses up clotting factors and platelets, causing both micro-clots (organ damage) and bleeding.", simple: "The body clots everywhere at once, runs out of clotting factors, then **bleeds everywhere**: from cannula sites, wounds, gums, urine, gut." },
    { type: "explain", line: "Causes: sepsis (commonest), obstetric emergencies (abruptio placentae, amniotic fluid embolism, retained dead fetus, eclampsia, PPH), major trauma and burns, massive transfusion or haemolytic reaction, snake bite (common in Nigeria), malignancy, acute pancreatitis, severe liver disease.", simple: "In Nigeria, think especially of **sepsis, obstetric haemorrhage and snake bite**." },
    { type: "table", head: ["Test", "In DIC"], rows: [
      ["Platelets", "Low"],
      ["PT and APTT", "Prolonged"],
      ["Fibrinogen", "Low"],
      ["D-dimer / FDPs", "High"],
      ["Blood film", "Fragmented red cells (schistocytes)"],
      ["Bedside", "20-minute whole blood clotting test (WBCT20): blood fails to clot (also used in snake bite)"],
    ] },
    { type: "list", items: [
      "**Treat the cause** (antibiotics and source control, deliver the placenta/baby, antivenom).",
      "**Replace what is used up** if bleeding: FFP, platelets, cryoprecipitate, red cells.",
      "Supportive care: oxygen, fluids, organ support.",
    ] },
    { type: "explain", line: "Nursing care focuses on preventing and spotting bleeding.", simple: "Every needle hole can bleed in DIC.", nurse: "Minimise punctures and apply prolonged pressure; avoid IM injections; soft toothbrush; check urine, stool, vomit and drains for blood; monitor vital signs, GCS (brain bleed) and abdominal girth." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Outline the nursing responsibilities during blood transfusion.", "Check prescription and consent; two-nurse bedside identity and unit check; baseline observations; blood set with filter, saline only; start slowly and stay for the first 15 min; observe at 15 min, hourly and at the end; complete within 4 h; document; recognise and act on reactions."],
      ["What are the signs of an acute haemolytic transfusion reaction and what do you do?", "Fever, rigors, loin pain, chest pain, hypotension, dark urine, bleeding. Stop the transfusion immediately, keep the vein open with saline via a new set, call the doctor, recheck identity, return the bag and set to the lab, send samples, treat shock and monitor urine output."],
      ["List five complications of massive transfusion.", "Hypothermia, hypocalcaemia, hyperkalaemia, dilutional coagulopathy and thrombocytopenia, acidosis, TACO, TRALI."],
      ["Name four types of sickle cell crisis.", "Vaso-occlusive (painful), acute chest syndrome, splenic sequestration, aplastic, haemolytic."],
      ["Describe the ICU management of a sickle cell crisis.", "Oxygen, warmth, hydration, prompt strong analgesia, treat infection, transfusion or exchange transfusion when indicated, incentive spirometry, find and remove the trigger, monitor SpO₂ and fluid balance."],
      ["What is DIC and how is it diagnosed?", "Widespread intravascular clotting consuming platelets and clotting factors, leading to micro-thrombi and bleeding. Low platelets and fibrinogen, prolonged PT/APTT, raised D-dimer/FDPs, schistocytes, and failed bedside clotting test."],
    ] },
  ],
};

export const PAEDS_EMERG_LESSON = {
  id: "paediatric-emergencies-icu-explained",
  title: "Paediatric emergencies in the ICU explained",
  summary: "How children differ, neonatal resuscitation, croup vs epiglottitis, febrile convulsions and status epilepticus, dehydration and WHO plans A–C, neonatal jaundice and exchange transfusion, and paediatric surgical emergencies.",
  minutes: 22,
  blocks: [
    { type: "p", text: "Paediatrics (CCN 422) is often neglected in revision. Children are not small adults: their airways, fluids and doses are different. Use the **Paediatric emergency doses** calculator alongside this lesson." },
    { type: "key", items: [["Weight (1–5 y)", "2 × (age + 4) kg"], ["Fluid bolus", "10 – 20 ml/kg"], ["Hypoglycaemia", "10% glucose 2 – 5 ml/kg"], ["Newborn breaths", "inflation 5 breaths, then 30/min"], ["Infant CPR", "15:2 (two rescuers)"]] },

    { type: "h", text: "1 · How children differ" },
    { type: "list", items: [
      "**Airway:** large head and tongue, narrow airway (narrowest below the vocal cords in young children); small swelling = big obstruction.",
      "**Breathing:** faster rates, tire quickly; bradycardia is usually from **hypoxia**.",
      "**Circulation:** BP falls late; watch heart rate, capillary refill, skin colour and urine.",
      "**Fluids:** more body water, dehydrate fast; doses always **per kg**.",
      "**Glucose and heat:** small stores, so hypoglycaemia and hypothermia come quickly.",
    ] },

    { type: "h", text: "2 · Neonatal resuscitation" },
    { type: "steps", items: [
      "**Dry, warm and stimulate** (wrap, hat); assess tone, breathing and heart rate.",
      "**Open the airway** (head neutral); suction only if obstructed.",
      "If not breathing or gasping: **5 inflation breaths** with bag and mask (air first).",
      "Reassess heart rate; continue **ventilation breaths** (about 30/min) if needed: ventilation is the most important step.",
      "If heart rate < 60/min despite good ventilation for 30 s: **chest compressions 3:1** (90 compressions + 30 breaths per minute), increase oxygen.",
      "Still < 60: drugs (adrenaline) via umbilical vein, consider glucose and volume.",
    ] },
    { type: "tip", text: "**APGAR** at 1 and 5 minutes: Appearance (colour), Pulse, Grimace (reflex), Activity (tone), Respiration; each 0–2, total 10. 7–10 normal, 4–6 moderate, 0–3 severe depression." },

    { type: "h", text: "3 · Croup vs epiglottitis" },
    { type: "table", head: ["", "Croup (laryngotracheobronchitis)", "Epiglottitis"], rows: [
      ["Cause", "Viral (parainfluenza)", "Bacterial (Haemophilus influenzae b; rare since Hib vaccine)"],
      ["Age", "6 months – 3 years", "2 – 6 years (any age)"],
      ["Onset", "Gradual, after a cold", "Sudden, very ill"],
      ["Cough", "Barking (seal-like)", "Little or none"],
      ["Voice/drooling", "Hoarse; no drooling", "Muffled voice, **drooling**, cannot swallow"],
      ["Posture", "Comfortable", "Sits upright, leaning forward (tripod)"],
      ["Fever", "Mild", "High, toxic"],
      ["Treatment", "Dexamethasone, nebulised adrenaline if severe, oxygen, calm", "Airway emergency: keep calm, do not examine throat, intubation by senior anaesthetist, antibiotics (ceftriaxone)"],
    ] },
    { type: "warn", text: "**In suspected epiglottitis, never lie the child down, examine the throat with a spatula or take blood before the airway is secured**: upsetting the child can cause complete airway obstruction. Keep the child on the parent's lap and call for help." },

    { type: "h", text: "4 · Convulsions" },
    { type: "explain", line: "Febrile convulsions: seizures with fever in children 6 months–5 years without CNS infection. Simple: generalised, < 15 minutes, once in 24 h. Complex: focal, prolonged or repeated.", simple: "Most are harmless, but always **exclude meningitis and cerebral malaria** (very common in Nigeria) and check glucose." },
    { type: "list", items: [
      "**During the fit:** protect from injury, recovery position, clear airway, oxygen; do not put anything in the mouth; time the fit.",
      "**If > 5 minutes:** diazepam 0.5 mg/kg rectally (or 0.1–0.3 mg/kg IV) or midazolam buccal/IV; repeat once after 10 min; then phenobarbitone or phenytoin (status epilepticus).",
      "**Check glucose** (treat if < 3 mmol/L with 10% glucose 2–5 ml/kg).",
      "**Treat fever** (paracetamol, tepid sponging, remove excess clothes) and the cause (antimalarials, antibiotics).",
      "**Status epilepticus:** seizure > 5 minutes or repeated fits without recovery: airway, oxygen, glucose, benzodiazepine then second-line drug, ICU if refractory.",
    ] },

    { type: "h", text: "5 · Dehydration (WHO)" },
    { type: "table", head: ["Classification", "Signs (two or more)", "WHO plan"], rows: [
      ["No dehydration", "Well, alert, drinks normally", "**Plan A:** extra fluids and ORS at home, zinc 10–14 days, continue feeding"],
      ["Some dehydration", "Restless/irritable, sunken eyes, drinks eagerly, skin pinch goes back slowly", "**Plan B:** ORS 75 ml/kg over 4 hours, then reassess"],
      ["Severe dehydration", "Lethargic/unconscious, sunken eyes, drinks poorly, skin pinch very slow (> 2 s)", "**Plan C:** IV Ringer's lactate (or normal saline) 100 ml/kg: infants 30 ml/kg in 1 h then 70 ml/kg in 5 h; older children 30 ml/kg in 30 min then 70 ml/kg in 2.5 h"],
    ] },
    { type: "explain", line: "Plan C fluids are for children who are not severely malnourished.", simple: "**Severely malnourished children are different**: use ReSoMal and slower fluids (see the malnutrition lesson).", nurse: "Weigh the child, chart every feed, stool and urine; reassess hydration hourly during Plan B/C; watch for overload (puffy eyes, fast breathing)." },

    { type: "h", text: "6 · Neonatal jaundice and exchange transfusion" },
    { type: "explain", line: "Physiological jaundice appears after 24 hours and settles in 1–2 weeks. Pathological jaundice: appears within 24 hours, rises rapidly, lasts > 2 weeks, or conjugated (dark urine, pale stools). Causes: ABO/Rh incompatibility, G6PD deficiency (common in Nigeria), sepsis, prematurity, biliary atresia.", simple: "High unconjugated bilirubin can enter the brain and cause **kernicterus** (lethargy, poor feeding, high-pitched cry, arching, convulsions, later deafness and cerebral palsy)." },
    { type: "list", items: [
      "**Phototherapy:** eyes covered, genitals covered, baby naked under the lights, turn 2–3-hourly, extra feeds, monitor temperature and hydration, check bilirubin.",
      "**Exchange transfusion** (bilirubin above exchange level or signs of kernicterus): baby's blood removed and replaced in small aliquots via the umbilical vein (about 2 × blood volume, 160–180 ml/kg); monitor heart rate, temperature, glucose and calcium; complications include infection, electrolyte upset, thrombosis, NEC.",
      "Avoid camphor balls, herbal mixtures and some drugs in G6PD-deficient babies.",
    ] },

    { type: "h", text: "7 · Paediatric surgical emergencies" },
    { type: "table", head: ["Condition", "Key signs", "Initial care"], rows: [
      ["Hypertrophic pyloric stenosis", "2–8 weeks, projectile non-bilious vomiting, hungry baby, olive-shaped mass, hypochloraemic alkalosis", "Correct fluids/electrolytes first, then pyloromyotomy"],
      ["Intussusception", "6–18 months, colicky pain with drawing up of legs, vomiting, **red-currant jelly stool**, sausage mass", "Resuscitate, air/barium enema reduction or surgery"],
      ["Tracheo-oesophageal fistula / oesophageal atresia", "Frothy saliva, choking and cyanosis with feeds, cannot pass NG tube", "Nil by mouth, continuous suction of upper pouch, head up, surgery"],
      ["Congenital diaphragmatic hernia", "Respiratory distress, scaphoid abdomen, bowel sounds in chest", "Intubate (no bag-mask), NG decompression, surgery"],
      ["Malrotation with volvulus", "**Bilious (green) vomiting** in a newborn", "Emergency: NG tube, fluids, urgent surgery"],
      ["Gastroschisis / exomphalos", "Bowel outside the abdomen", "Cover with sterile cling film, keep warm, NG tube, fluids"],
    ] },
    { type: "warn", text: "**Green (bilious) vomiting in a newborn is a surgical emergency until proven otherwise** (malrotation with volvulus can kill the bowel within hours)." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate croup from epiglottitis.", "Croup: viral, gradual, barking cough, hoarse, mild fever, no drooling, treated with dexamethasone/nebulised adrenaline. Epiglottitis: bacterial (Hib), sudden, toxic, high fever, drooling, muffled voice, tripod position, airway emergency needing senior intubation and antibiotics."],
      ["Outline the steps of neonatal resuscitation.", "Dry, warm and stimulate; open airway; 5 inflation breaths if apnoeic; reassess HR and continue ventilation; chest compressions 3:1 if HR < 60 despite good ventilation; adrenaline via umbilical vein if still < 60."],
      ["Describe the management of a febrile convulsion.", "Protect from injury, recovery position, airway and oxygen, time the fit; benzodiazepine if > 5 min; check glucose; reduce fever; find and treat the cause (exclude meningitis and cerebral malaria); reassure and educate parents."],
      ["State WHO Plan C for a 9-month-old with severe dehydration.", "IV Ringer's lactate 100 ml/kg: 30 ml/kg in the first hour, then 70 ml/kg over 5 hours, reassessing frequently; start ORS when the child can drink."],
      ["What are the nursing responsibilities for a baby on phototherapy?", "Expose skin, protect eyes and genitals, turn regularly, maintain temperature, ensure adequate feeding and hydration, monitor bilirubin, observe for signs of kernicterus, involve the mother."],
      ["List the features of intussusception.", "Infant 6–18 months, colicky abdominal pain with legs drawn up, vomiting, red-currant jelly stool, sausage-shaped abdominal mass, lethargy."],
    ] },
  ],
};

export const AKI_LESSON = {
  id: "aki-renal-replacement-explained",
  title: "Acute kidney injury and dialysis explained",
  summary: "Definition and staging (KDIGO), pre-renal, renal and post-renal causes, nephrotoxins, life-threatening complications, hyperkalaemia treatment, indications for dialysis, haemodialysis vs peritoneal dialysis vs CRRT, and nursing care.",
  minutes: 18,
  blocks: [
    { type: "p", text: "AKI affects many ICU patients and is a core CCN 412 topic (renal failure and dialysis). Use the **Urine output** calculator to check ml/kg/h." },
    { type: "key", items: [["AKI urine", "< 0.5 ml/kg/h for 6 h"], ["AKI creatinine", "↑ ≥ 26.5 µmol/L in 48 h or ≥ 1.5× baseline"], ["Dangerous K⁺", "≥ 6.5 mmol/L or ECG changes"], ["Calcium gluconate 10%", "10 ml IV over 5–10 min"], ["Insulin-glucose", "10 units actrapid + 50 ml 50% glucose"]] },

    { type: "h", text: "1 · Definition and stages" },
    { type: "explain", line: "AKI is a rapid fall in kidney function (hours to days) shown by a rise in creatinine and/or a fall in urine output.", simple: "The kidneys suddenly stop clearing waste, water, potassium and acid." },
    { type: "table", head: ["KDIGO stage", "Creatinine", "Urine output"], rows: [
      ["1", "1.5–1.9 × baseline, or ↑ ≥ 26.5 µmol/L (0.3 mg/dl) in 48 h", "< 0.5 ml/kg/h for 6–12 h"],
      ["2", "2.0–2.9 × baseline", "< 0.5 ml/kg/h for ≥ 12 h"],
      ["3", "≥ 3 × baseline, ≥ 354 µmol/L (4 mg/dl), or starting dialysis", "< 0.3 ml/kg/h for ≥ 24 h, or anuria ≥ 12 h"],
    ] },

    { type: "h", text: "2 · Causes" },
    { type: "table", head: ["Type", "Meaning", "Examples"], rows: [
      ["Pre-renal (commonest)", "Not enough blood reaching the kidneys", "Dehydration, haemorrhage, shock, sepsis, heart failure, burns, diarrhoea and vomiting"],
      ["Renal (intrinsic)", "Damage to the kidney itself", "Acute tubular necrosis (prolonged shock, nephrotoxins), glomerulonephritis, rhabdomyolysis, malaria (blackwater fever), snake bite, sepsis, contrast"],
      ["Post-renal", "Blockage of urine outflow", "Enlarged prostate, stones, pelvic tumours, blocked catheter"],
    ] },
    { type: "explain", line: "Nephrotoxic drugs: NSAIDs, aminoglycosides (gentamicin), vancomycin, amphotericin, IV contrast, ACE inhibitors/ARBs in dehydration, some herbal remedies.", simple: "Many common drugs harm the kidneys, especially when the patient is dry.", nurse: "**First check the catheter is not blocked** when urine falls; then check BP, fluid balance and the drug chart for nephrotoxins." },

    { type: "h", text: "3 · Complications" },
    { type: "list", items: [
      "**Hyperkalaemia:** arrhythmias, cardiac arrest (peaked T waves, wide QRS on ECG).",
      "**Fluid overload:** pulmonary oedema, hypertension, oedema.",
      "**Metabolic acidosis:** deep (Kussmaul) breathing.",
      "**Uraemia:** confusion, fits, pericarditis, bleeding, nausea and vomiting.",
      "**Drug accumulation:** adjust doses of renally cleared drugs.",
    ] },
    { type: "table", head: ["Hyperkalaemia step", "Treatment", "Purpose"], rows: [
      ["1 Protect the heart", "Calcium gluconate 10% 10 ml IV over 5–10 min (repeat if ECG changes persist)", "Stabilises heart muscle (does not lower K⁺)"],
      ["2 Shift K⁺ into cells", "Insulin 10 units soluble + 50 ml 50% glucose IV; nebulised salbutamol; bicarbonate if acidotic", "Lowers K⁺ within 15–30 min (check glucose hourly)"],
      ["3 Remove K⁺", "Stop K⁺-containing fluids and drugs; furosemide if passing urine; ion-exchange resins; **dialysis**", "Removes potassium from the body"],
    ] },

    { type: "h", text: "4 · Management and dialysis" },
    { type: "list", items: [
      "**Treat the cause:** restore BP and volume (fluid challenge if dry), stop nephrotoxins, relieve obstruction, treat sepsis.",
      "**Monitor:** hourly urine, daily weight, fluid balance, U&E and creatinine, ABG, ECG.",
      "**Fluids:** once euvolaemic, input = previous day's output + about 500 ml (insensible).",
      "**Nutrition:** adequate calories; restrict potassium, phosphate and salt; protein according to dialysis status.",
    ] },
    { type: "tip", text: "**Indications for dialysis (\"AEIOU\"):** **A**cidosis (severe), **E**lectrolytes (resistant hyperkalaemia), **I**ntoxication (dialysable poisons: lithium, methanol, salicylate), **O**verload (pulmonary oedema not responding to diuretics), **U**raemia (encephalopathy, pericarditis, bleeding)." },
    { type: "table", head: ["", "Haemodialysis", "Peritoneal dialysis", "CRRT (continuous)"], rows: [
      ["How", "Blood through an external filter via a large catheter/fistula", "Fluid run into the abdomen; peritoneum acts as the membrane", "Slow continuous filtration over 24 h"],
      ["Best for", "Stable patients; fast removal of K⁺ and toxins", "Children, where HD is unavailable, unstable patients without abdominal surgery", "Haemodynamically unstable ICU patients"],
      ["Problems", "Hypotension, disequilibrium syndrome, line infection, bleeding (heparin)", "Peritonitis (cloudy effluent), catheter leak, hyperglycaemia, breathing difficulty", "Needs anticoagulation, special machines and trained staff"],
    ] },
    { type: "explain", line: "Patients need careful nursing before, during and after dialysis.", simple: "**Disequilibrium syndrome:** headache, vomiting, confusion or fits during the first dialysis, from removing urea too quickly (brain swelling). First sessions are short and gentle.", nurse: "Weigh before and after dialysis; check BP often; protect the fistula arm (no BP cuff or needles; feel for the thrill); aseptic care of catheters; for peritoneal dialysis record in/out volumes and report **cloudy effluent** (peritonitis)." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define acute kidney injury.", "An abrupt decline in kidney function over hours to days, shown by a rise in serum creatinine (≥ 26.5 µmol/L in 48 h or ≥ 1.5 × baseline in 7 days) and/or urine output < 0.5 ml/kg/h for 6 hours."],
      ["Classify the causes of AKI with examples.", "Pre-renal (hypovolaemia, shock, sepsis, heart failure), renal/intrinsic (ATN, nephrotoxins, glomerulonephritis, rhabdomyolysis, malaria), post-renal (prostate enlargement, stones, blocked catheter)."],
      ["Describe the emergency treatment of hyperkalaemia.", "Continuous ECG; IV calcium gluconate 10% 10 ml to protect the heart; insulin 10 units with 50 ml 50% glucose and nebulised salbutamol to shift potassium into cells; stop potassium sources; remove potassium with diuretics, resins or dialysis; recheck K⁺ and glucose."],
      ["State the indications for dialysis.", "Severe acidosis, refractory hyperkalaemia, dialysable intoxications, fluid overload unresponsive to diuretics, uraemic complications (encephalopathy, pericarditis, bleeding)."],
      ["Compare haemodialysis and peritoneal dialysis.", "Haemodialysis filters blood through an external machine via vascular access; fast but can cause hypotension and disequilibrium. Peritoneal dialysis uses the peritoneum with fluid exchanges in the abdomen; gentler, suitable for children and where HD is unavailable, but risks peritonitis."],
      ["What nursing care does a patient with an AV fistula need?", "Protect the arm: no BP measurements, injections or tight clothing; check thrill and bruit daily; keep clean; report loss of thrill, swelling or infection."],
    ] },
  ],
};

export const MEDSURG_EMERG_LESSON = {
  id: "medical-surgical-emergencies-extra-explained",
  title: "Other medical-surgical emergencies explained",
  summary: "The golden hour, oxygen therapy devices and dangers, hypothermia, acute pancreatitis, abdominal compartment syndrome, necrotising fasciitis, stress ulcer prophylaxis and pressure ulcer staging and prevention.",
  minutes: 18,
  blocks: [
    { type: "p", text: "These shorter topics from the CCN 421 medical-surgical emergencies course complete the curriculum. Each is explained in simple words with **what the nurse does**." },
    { type: "key", items: [["Golden hour", "first 60 min after injury"], ["Venturi 24–28%", "COPD / CO₂ retainers"], ["Non-rebreather", "15 L/min, ≈ 60–80% O₂"], ["Abdominal compartment", "IAP > 20 mmHg + new organ failure"], ["Turning", "every 2 hours"]] },

    { type: "h", text: "1 · The golden hour" },
    { type: "explain", line: "The golden hour is the first hour after serious injury, when prompt resuscitation and definitive care most improve survival.", simple: "Most preventable trauma deaths come from airway obstruction, bleeding and tension pneumothorax in the first hour. Fast **ABCDE**, stopping bleeding and quick transfer to surgery save lives.", nurse: "Prepare the resuscitation bay before arrival; cervical spine protection; two large cannulas; warmed fluids and blood; keep the patient warm; record times." },

    { type: "h", text: "2 · Oxygen therapy" },
    { type: "table", head: ["Device", "Flow", "Approximate O₂", "Use"], rows: [
      ["Nasal cannula", "1–4 L/min", "24–36%", "Mild hypoxia, comfortable"],
      ["Simple face mask", "5–10 L/min", "35–55%", "Moderate hypoxia (≥ 5 L to flush CO₂)"],
      ["Venturi mask", "Set by colour valve", "24, 28, 31, 35, 40, 60% (fixed)", "**COPD / CO₂ retainers** (precise oxygen)"],
      ["Non-rebreather (reservoir) mask", "15 L/min", "60–80%+", "Emergencies: shock, trauma, CO poisoning"],
      ["High-flow nasal / CPAP / ventilator", "Variable", "Up to 100%", "Severe respiratory failure in ICU"],
    ] },
    { type: "explain", line: "Targets: SpO₂ 94–98% for most patients; 88–92% for those at risk of CO₂ retention (COPD).", simple: "Oxygen is a **drug**: it needs a prescription and a target range.", nurse: "Humidify high flows; no smoking or naked flames (fire risk); check skin under masks and tubing; monitor SpO₂ and ABG; never stop oxygen abruptly in severe hypoxia." },
    { type: "warn", text: "Dangers of oxygen: CO₂ retention and respiratory depression in COPD; **retinopathy of prematurity** and lung damage in premature babies; absorption atelectasis and oxygen toxicity with high FiO₂ for long periods; fire." },

    { type: "h", text: "3 · Hypothermia" },
    { type: "table", head: ["Grade", "Core temperature", "Features"], rows: [
      ["Mild", "32–35 °C", "Shivering, fast pulse, confusion"],
      ["Moderate", "28–32 °C", "Shivering stops, drowsy, slow pulse, arrhythmias (AF), J waves on ECG"],
      ["Severe", "< 28 °C", "Coma, fixed pupils, very slow or no pulse, VF/asystole"],
    ] },
    { type: "list", items: [
      "Remove wet clothes, handle gently (rough handling can trigger VF), insulate.",
      "**Passive rewarming** (blankets) for mild; **active external** (warm air blankets) and **active internal** (warmed IV fluids at 40–42 °C, warm humidified oxygen, bladder/peritoneal lavage, ECMO) for moderate–severe.",
      "Monitor ECG, temperature (core), glucose and potassium.",
      "In cardiac arrest, continue CPR: **\"nobody is dead until warm and dead\"**; shocks and drugs are withheld or limited below 30 °C.",
    ] },

    { type: "h", text: "4 · Acute pancreatitis" },
    { type: "explain", line: "Inflammation of the pancreas, where its own enzymes digest the gland and surrounding tissue. Main causes: gallstones and alcohol (\"GET SMASHED\": Gallstones, Ethanol, Trauma, Steroids, Mumps, Autoimmune, Scorpion sting, Hyperlipidaemia/hypercalcaemia, ERCP, Drugs).", simple: "Severe pancreatitis causes massive fluid leakage, SIRS and multi-organ failure." },
    { type: "explain", line: "Features: severe epigastric pain radiating to the back, relieved by sitting forward; vomiting; tachycardia; shock. Rare signs: Grey-Turner's (flank bruising) and Cullen's (periumbilical bruising). Serum amylase or lipase > 3 × normal; ultrasound for gallstones; CT for severity.", simple: "Amylase rises fast and falls within days; lipase stays raised longer." },
    { type: "list", items: [
      "**Aggressive IV fluids** (Ringer's lactate) guided by urine output and haemodynamics.",
      "**Strong analgesia** (opioids).",
      "**Oxygen**; monitor SpO₂ (ARDS risk), glucose (hyperglycaemia) and calcium (low).",
      "**Early enteral feeding** (NG/NJ) when possible; NG drainage if vomiting/ileus.",
      "Treat the cause (ERCP for obstructing gallstones); antibiotics only for infected necrosis.",
    ] },

    { type: "h", text: "5 · Abdominal compartment syndrome" },
    { type: "explain", line: "Intra-abdominal pressure (IAP) sustained above 20 mmHg with new organ dysfunction. Causes: massive fluid resuscitation, bleeding, pancreatitis, bowel obstruction, burns, tight abdominal closure.", simple: "The swollen abdomen squeezes the kidneys (low urine), the vena cava (low BP), and pushes up the diaphragm (high airway pressures, hypoxia).", nurse: "Measure **bladder pressure**: patient supine, transducer zeroed at the mid-axillary line at the iliac crest, instil ≤ 25 ml saline into the catheter, read at end-expiration (mmHg). Report rising values, falling urine and rising airway pressures. Treatment: NG and rectal decompression, sedation, avoid over-filling, drain fluid; **decompressive laparotomy** if severe." },

    { type: "h", text: "6 · Necrotising fasciitis" },
    { type: "explain", line: "A rapidly spreading infection of the fascia and subcutaneous tissue (often mixed bacteria or group A Streptococcus; Fournier's gangrene in the perineum). Risk: diabetes, immunosuppression, alcohol, trauma, surgery.", simple: "Warning signs: **pain out of proportion** to what you see, rapidly spreading redness and swelling, dusky or black skin, blisters, crepitus (gas), fever and septic shock." },
    { type: "explain", line: "Treatment: resuscitation, broad-spectrum IV antibiotics, and **urgent radical surgical debridement** (often repeated); ICU support.", simple: "Antibiotics alone will not work because the dead tissue has no blood supply: **surgery is the key treatment**.", nurse: "Mark the edge of redness with a pen and check it hourly; report spread; septic shock care; wound care and nutrition after debridement." },

    { type: "h", text: "7 · Stress ulcer prophylaxis" },
    { type: "explain", line: "Critically ill patients develop stress ulcers from reduced gut blood flow. Risk factors: mechanical ventilation > 48 h, coagulopathy, shock, sepsis, burns (Curling's ulcer), head injury (Cushing's ulcer), high-dose steroids.", simple: "Prevention: **early enteral feeding** plus a PPI (omeprazole, pantoprazole) or H₂ blocker in high-risk patients.", nurse: "Check NG aspirate and stool for blood (coffee-ground or melaena); report a falling Hb." },

    { type: "h", text: "8 · Pressure ulcers" },
    { type: "table", head: ["Stage", "Description"], rows: [
      ["1", "Intact skin with non-blanching redness"],
      ["2", "Partial-thickness loss: shallow open ulcer or blister"],
      ["3", "Full-thickness skin loss; fat visible, no bone/tendon"],
      ["4", "Full-thickness tissue loss with exposed bone, tendon or muscle"],
      ["Unstageable", "Base covered by slough or eschar"],
      ["Deep tissue injury", "Purple/maroon intact skin or blood blister"],
    ] },
    { type: "list", items: [
      "**Risk assessment** on admission and daily (Braden or Waterlow score).",
      "**Reposition every 2 hours** (30° tilt), pressure-relieving mattress, heels off the bed.",
      "Keep skin clean and dry; barrier creams for incontinence; avoid friction and shear (lift, do not drag).",
      "Adequate nutrition and hydration (protein, zinc, vitamin C).",
      "Check devices (ETT ties, NG tubes, oxygen masks, catheters) for pressure.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["What is the golden hour and why is it important?", "The first hour after major injury, when rapid resuscitation (airway, breathing, haemorrhage control) and definitive care give the greatest chance of survival."],
      ["Which oxygen device is preferred for a COPD patient with CO₂ retention and what is the SpO₂ target?", "A Venturi mask delivering controlled 24–28% oxygen; target SpO₂ 88–92%."],
      ["Describe the management of moderate hypothermia.", "Gentle handling, remove wet clothing, insulate, active external rewarming, warmed IV fluids and humidified oxygen, continuous ECG and core temperature monitoring, correct glucose and potassium."],
      ["List the causes and nursing management of acute pancreatitis.", "Gallstones, alcohol, trauma, steroids, mumps, hyperlipidaemia, hypercalcaemia, ERCP, drugs. Care: IV fluids, analgesia, oxygen, monitor urine, glucose and calcium, NG drainage if vomiting, early enteral feeding, treat the cause."],
      ["How is intra-abdominal pressure measured?", "Through the urinary catheter: supine, transducer zeroed at the mid-axillary line at the iliac crest, instil up to 25 ml saline, read at end-expiration in mmHg."],
      ["Stage pressure ulcers.", "1 non-blanching erythema; 2 partial-thickness loss/blister; 3 full-thickness skin loss to fat; 4 exposed bone/tendon/muscle; unstageable (slough/eschar); deep tissue injury."],
    ] },
  ],
};
