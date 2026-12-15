// Oncology Nursing — "Oncology in Depth": cancer-by-cancer nursing and the
// specialist topics of the post-basic programme (transplant, paediatrics,
// vascular access, nutrition, psychosocial care, cancer control and ethics).

const L = (id, title, summary, minutes, blocks) => ({ id: "onc-" + id, title, summary, minutes, blocks });

export const ONC_BREAST_LESSON = L("breast-cancer", "Breast cancer nursing in depth",
  "Risk factors, presentation, triple assessment, types and receptor status, surgery, systemic treatment, lymphoedema, body image and follow-up.", 13, [
  { type: "p", text: "Breast cancer is the **commonest cancer in Nigerian women** and a leading cause of cancer death. Women often present young (many under 50) and late, with large or ulcerated tumours." },
  { type: "h", text: "1 · Risk factors" },
  { type: "list", items: [
    "Female sex and increasing age",
    "Family history; **BRCA1/BRCA2** mutations (also raise ovarian cancer risk)",
    "Long oestrogen exposure: early menarche, late menopause, nulliparity, first child after 30, not breastfeeding, hormone therapy",
    "Obesity after menopause, alcohol, inactivity, previous chest radiotherapy",
    "Men can get breast cancer (about 1%) — often present late",
  ] },
  { type: "h", text: "2 · Presentation" },
  { type: "list", items: [
    "Painless, hard, irregular lump, often in the upper outer quadrant",
    "Skin dimpling, **peau d'orange**, ulceration, nipple retraction or bloody discharge",
    "Axillary or supraclavicular nodes",
    "Advanced: bone pain, breathlessness (pleural effusion), jaundice, headache (brain metastases)",
  ] },
  { type: "h", text: "3 · Triple assessment" },
  { type: "steps", items: [
    "Clinical examination (both breasts and axillae)",
    "Imaging: ultrasound (under 35–40) and/or mammography",
    "Tissue: core needle biopsy (or FNAC) for histology and receptor status",
  ] },
  { type: "h", text: "4 · Receptor status guides treatment" },
  { type: "table", head: ["Type", "Meaning", "Extra treatment"], rows: [
    ["ER/PR positive", "Hormone-sensitive", "Tamoxifen (pre-menopause) or aromatase inhibitor (post-menopause) for 5–10 years"],
    ["HER2 positive", "Over-expresses HER2 growth receptor", "Trastuzumab (check heart function)"],
    ["Triple negative", "ER, PR and HER2 negative", "Chemotherapy only; common in young African women; more aggressive"],
  ] },
  { type: "h", text: "5 · Treatment" },
  { type: "list", items: [
    "**Surgery**: wide local excision (breast-conserving) + radiotherapy, or mastectomy; sentinel node biopsy or axillary clearance",
    "**Chemotherapy**: neoadjuvant for large tumours, adjuvant after surgery (e.g. AC followed by a taxane)",
    "**Radiotherapy**: after breast-conserving surgery and for high-risk mastectomy",
    "**Hormonal and targeted therapy** by receptor status",
    "**Advanced disease**: palliative chemotherapy, hormones, bisphosphonates for bone, symptom control",
  ] },
  { type: "h", text: "6 · Post-mastectomy nursing" },
  { type: "list", items: [
    "Observe the wound and drain (volume, colour); watch for haematoma and seroma",
    "Pain relief; position the arm on a pillow",
    "**Arm exercises** from day 1 (gentle) increasing after drains are out — prevents frozen shoulder",
    "**No BP, injections, blood tests or cannulas** on the affected side; avoid cuts, burns and tight jewellery (lymphoedema)",
    "Body image: allow her to see the wound when ready, involve partner if she wishes, temporary then permanent prosthesis, support groups",
    "Teach self-examination of the scar and other breast; follow-up schedule",
  ] },
  { type: "tip", text: "Lymphoedema can appear months or years later. Early signs: heaviness, tight rings or sleeves, swelling. Early referral for compression and exercises prevents it getting worse." },
]);

export const ONC_GYN_LESSON = L("gynaecological-cancers", "Gynaecological cancers: cervix, ovary, endometrium and GTD",
  "Cervical cancer staging and treatment, brachytherapy nursing, ovarian and endometrial cancers, vulval cancer and gestational trophoblastic disease (molar pregnancy and choriocarcinoma).", 13, [
  { type: "h", text: "1 · Cervical cancer" },
  { type: "list", items: [
    "Second commonest cancer in Nigerian women; caused by persistent **high-risk HPV (16, 18)**",
    "Pre-cancer (CIN) found by screening is treated by thermal ablation, cryotherapy or LEEP",
    "Symptoms: post-coital, intermenstrual or postmenopausal bleeding; offensive discharge; late — back/leg pain, leg swelling, fistula, kidney failure",
    "Staging (FIGO) by examination under anaesthesia and imaging",
  ] },
  { type: "table", head: ["Stage", "Usual treatment"], rows: [
    ["Early (IA–IB1)", "Radical hysterectomy with pelvic node dissection, or radiotherapy"],
    ["Locally advanced (IB3–IVA)", "Chemoradiation: weekly cisplatin with external beam, then brachytherapy"],
    ["Metastatic (IVB)", "Palliative chemotherapy, radiotherapy for bleeding, symptom control"],
  ] },
  { type: "h", text: "2 · Nursing care in intracavitary brachytherapy" },
  { type: "list", items: [
    "Before: bowel preparation, urinary catheter, explain bed rest and restrictions",
    "During: flat bed rest to keep applicators in place; log roll; low-residue diet; catheter care; DVT prevention",
    "Radiation safety: time, distance, shielding; no pregnant staff or child visitors; lead container and forceps in the room",
    "After removal: vaginal discharge and spotting expected; vaginal dilators to prevent narrowing; sexual counselling",
  ] },
  { type: "h", text: "3 · Ovarian cancer" },
  { type: "list", items: [
    "\"Silent killer\": vague bloating, early fullness, urinary frequency, change in bowel habit; often presents with ascites",
    "Risk: age, BRCA, nulliparity; protective — pregnancy, breastfeeding, combined pill",
    "Investigations: ultrasound, **CA-125**, CT; diagnosis at surgery",
    "Treatment: debulking surgery + carboplatin/paclitaxel; nurse for ascites (paracentesis), bowel obstruction and nutrition",
  ] },
  { type: "h", text: "4 · Endometrial cancer" },
  { type: "list", items: [
    "**Postmenopausal bleeding** is the classic sign — always investigate",
    "Risks: obesity, diabetes, unopposed oestrogen, PCOS, nulliparity, tamoxifen",
    "Diagnosis: transvaginal ultrasound (endometrial thickness) and endometrial biopsy",
    "Treatment: total hysterectomy and bilateral salpingo-oophorectomy ± radiotherapy",
  ] },
  { type: "h", text: "5 · Gestational trophoblastic disease (GTD)" },
  { type: "table", head: ["Condition", "Features", "Care"], rows: [
    ["Hydatidiform mole", "Bleeding in early pregnancy, uterus large for dates, severe vomiting, very high β-hCG, 'snowstorm' scan, passage of grape-like vesicles", "Suction evacuation; serial β-hCG until normal; contraception (avoid pregnancy) during follow-up"],
    ["Choriocarcinoma", "Malignant; may follow a mole, abortion or normal pregnancy; bleeding, lung metastases (haemoptysis)", "Highly curable with chemotherapy (methotrexate ± others); β-hCG monitoring"],
  ] },
  { type: "tip", text: "β-hCG is the tumour marker for GTD. A rising or plateauing level after a molar evacuation means persistent disease needing chemotherapy." },
  { type: "h", text: "6 · Vulval cancer" },
  { type: "list", items: [
    "Older women; itching, lump or ulcer of the vulva; linked to HPV and lichen sclerosus",
    "Radical vulvectomy and groin node dissection: wound care, infection and breakdown are common; body image and sexual counselling",
  ] },
]);

export const ONC_URO_LESSON = L("urological-cancers", "Prostate, bladder, kidney and testicular cancers",
  "Presentation, investigations, treatments and nursing care of the common male and urological cancers.", 11, [
  { type: "h", text: "1 · Prostate cancer" },
  { type: "list", items: [
    "Commonest cancer in Nigerian men; higher risk with age, African ancestry and family history",
    "Early disease is often silent; later: hesitancy, poor stream, frequency, nocturia, haematuria, retention",
    "Metastases mainly to **bone** (back pain, fractures, cord compression, hypercalcaemia)",
    "Diagnosis: PSA, digital rectal examination (hard, irregular gland), transrectal/MRI-guided biopsy (Gleason score), bone scan",
  ] },
  { type: "table", head: ["Treatment", "Nursing points"], rows: [
    ["Radical prostatectomy", "Catheter care (often 1–2 weeks), urinary incontinence — pelvic floor exercises, erectile dysfunction counselling"],
    ["Radiotherapy", "Diarrhoea, urinary frequency, rectal irritation; later erectile problems"],
    ["Androgen deprivation (bilateral orchidectomy, goserelin, bicalutamide)", "Hot flushes, loss of libido, impotence, bone loss, weight gain, mood change"],
    ["Advanced disease", "Bone pain control, palliative radiotherapy, zoledronic acid, watch for cord compression"],
  ] },
  { type: "h", text: "2 · Bladder cancer" },
  { type: "list", items: [
    "**Painless haematuria** is the classic sign",
    "Risks: smoking, aniline dyes and chemicals, **Schistosoma haematobium** (squamous cell type in Nigeria)",
    "Diagnosis: urine cytology, cystoscopy and biopsy, CT urogram",
    "Treatment: transurethral resection (TURBT) + intravesical BCG or chemotherapy; cystectomy with **ileal conduit** (urostomy) for invasive disease",
    "Urostomy care: stoma always draining urine; bag with tap; night drainage bag; high fluid intake; watch for UTI",
  ] },
  { type: "h", text: "3 · Kidney cancer" },
  { type: "list", items: [
    "Adults: renal cell carcinoma — haematuria, loin pain, mass (classic triad is late); smoking and obesity are risks",
    "Children: **Wilms tumour** (nephroblastoma) — see paediatric oncology",
    "Treatment: nephrectomy; targeted therapy for advanced disease. Monitor urine output and the remaining kidney",
  ] },
  { type: "h", text: "4 · Testicular cancer" },
  { type: "list", items: [
    "Young men aged 15–35; painless testicular lump or heaviness; undescended testis is a risk factor",
    "Markers: **AFP, β-hCG, LDH**",
    "Treatment: inguinal orchidectomy (prosthesis offered), chemotherapy (BEP: bleomycin, etoposide, cisplatin) — very high cure rate",
    "Offer **sperm banking** before treatment; teach monthly testicular self-examination",
  ] },
]);

export const ONC_GI_LESSON = L("gi-cancers", "Gastrointestinal cancers and stoma care",
  "Oesophageal, gastric, colorectal, liver and pancreatic cancers — presentation, treatment and nursing, with stoma care.", 13, [
  { type: "table", head: ["Cancer", "Risk factors", "Main features", "Nursing focus"], rows: [
    ["Oesophagus", "Smoking, alcohol, hot drinks, achalasia, reflux (adenocarcinoma)", "Progressive dysphagia, weight loss, regurgitation", "Nutrition (soft diet, feeding tube, stent); aspiration risk; post-oesophagectomy chest and anastomosis care"],
    ["Stomach", "H. pylori, smoked and salted foods, smoking", "Epigastric pain, early fullness, vomiting, anaemia, weight loss", "Small frequent meals after gastrectomy, dumping syndrome advice, B12 injections"],
    ["Colorectal", "Age, polyps, low fibre, red/processed meat, inflammatory bowel disease, family history", "Change in bowel habit, rectal bleeding, anaemia, obstruction", "Bowel preparation, stoma care, chemotherapy side effects"],
    ["Liver (HCC)", "Hepatitis B and C, aflatoxin, alcohol, cirrhosis", "Right upper pain, mass, weight loss, ascites, jaundice; high AFP", "Prevent with HBV vaccine; palliative care for ascites, pain, encephalopathy"],
    ["Pancreas", "Smoking, chronic pancreatitis, diabetes", "Painless jaundice, itching, back pain, weight loss, new diabetes", "Biliary stent care, pain (coeliac block), enzyme replacement, nutrition"],
  ] },
  { type: "h", text: "1 · Dumping syndrome after gastrectomy" },
  { type: "list", items: [
    "Food passes rapidly into the small bowel: sweating, faintness, palpitations, diarrhoea 15–30 minutes after meals (early), or hypoglycaemia 2–3 hours later (late)",
    "Advice: small, frequent, dry meals; protein and fat rather than sugar; fluids between meals; lie down after eating",
  ] },
  { type: "h", text: "2 · Stoma care" },
  { type: "table", head: ["Stoma", "Output", "Key points"], rows: [
    ["Colostomy (sigmoid)", "Formed stool", "Usually left iliac fossa; closed bags; diet as normal"],
    ["Ileostomy", "Liquid to porridge, high volume", "Right iliac fossa; drainable bag; extra fluids and salt — dehydration risk"],
    ["Urostomy (ileal conduit)", "Urine", "Bag with tap; night drainage; high fluid intake"],
  ] },
  { type: "list", items: [
    "**Healthy stoma**: pink/red, moist, slightly raised. Dark red, purple or black = ischaemia → report",
    "Measure the stoma (swells for 6–8 weeks) and cut the bag 2–3 mm larger",
    "Clean with warm water only, dry well, protect skin from leaks; empty when one-third full",
    "Psychological care: body image, intimacy, religious practice (prayer and fasting), support groups",
    "Complications: skin excoriation, retraction, prolapse, hernia, stenosis, high output",
  ] },
  { type: "h", text: "3 · Colorectal cancer surgery" },
  { type: "list", items: [
    "Right hemicolectomy (caecum, ascending colon); left hemicolectomy; anterior resection (rectum); abdominoperineal resection (low rectal — permanent colostomy)",
    "Post-op: early mobilisation, analgesia, watch for anastomotic leak (fever, tachycardia, abdominal pain), ileus, wound infection",
    "Adjuvant chemotherapy (5-FU/capecitabine ± oxaliplatin) for node-positive disease",
  ] },
]);

export const ONC_HAEM_LESSON = L("haematological-cancers-transplant", "Haematological cancers and stem cell transplant",
  "Leukaemias, lymphomas and myeloma; blood product support; protective isolation; and nursing care of the stem cell transplant patient including graft-versus-host disease.", 13, [
  { type: "h", text: "1 · The leukaemias" },
  { type: "table", head: ["Type", "Who", "Features", "Treatment"], rows: [
    ["Acute lymphoblastic (ALL)", "Children 2–5 years mainly", "Pallor, fever, bruising, bone pain, nodes, CNS spread", "Induction, CNS prophylaxis (intrathecal methotrexate), consolidation, 2–3 years maintenance"],
    ["Acute myeloid (AML)", "Adults", "Anaemia, infections, bleeding, gum hypertrophy", "Intensive chemotherapy ± transplant"],
    ["Chronic myeloid (CML)", "Middle age", "Very high WCC, huge spleen, Philadelphia chromosome", "Imatinib (daily tablet)"],
    ["Chronic lymphocytic (CLL)", "Older adults", "Often found by chance, nodes, infections", "Watch and wait; treat when symptomatic"],
  ] },
  { type: "h", text: "2 · Lymphomas and myeloma" },
  { type: "list", items: [
    "**Hodgkin lymphoma**: young adults; painless neck nodes, B symptoms (fever, night sweats, weight loss), itching, pain after alcohol; Reed–Sternberg cells; ABVD — high cure rate",
    "**Non-Hodgkin lymphoma**: many types; CHOP ± rituximab; **Burkitt** in children — fast-growing jaw/abdominal masses, very chemosensitive, high TLS risk",
    "**Multiple myeloma**: CRAB — high **C**alcium, **R**enal failure, **A**naemia, **B**one lesions; paraprotein and Bence Jones protein",
  ] },
  { type: "h", text: "3 · Blood product support" },
  { type: "table", head: ["Product", "Use", "Nursing points"], rows: [
    ["Red cells", "Symptomatic anaemia (Hb usually < 7–8 g/dl)", "Bedside identity check, baseline observations, observe first 15 minutes, complete within 4 hours"],
    ["Platelets", "Bleeding or platelets < 10 × 10⁹/L (higher before procedures or with fever)", "Give promptly, do not refrigerate, through a fresh giving set"],
    ["Fresh frozen plasma / cryoprecipitate", "Clotting problems, DIC", "Thaw and give promptly"],
    ["Irradiated products", "Transplant, Hodgkin lymphoma, purine analogue therapy", "Prevent transfusion-associated graft-versus-host disease"],
  ] },
  { type: "h", text: "4 · Haematopoietic stem cell transplant (HSCT)" },
  { type: "key", items: [
    ["Autologous", "Patient's own stem cells collected and returned after high-dose chemotherapy (myeloma, lymphoma)"],
    ["Allogeneic", "Stem cells from a matched donor (sibling or unrelated); graft-versus-leukaemia effect but risk of GVHD"],
    ["Conditioning", "High-dose chemotherapy ± total body irradiation to destroy the marrow"],
    ["Engraftment", "Neutrophils recover about 10–21 days after infusion"],
  ] },
  { type: "list", items: [
    "**Protective isolation**: single room with filtered air (HEPA), strict hand hygiene, no plants/flowers, safe food (well-cooked, no raw eggs or unwashed fruit), limited visitors",
    "Mucositis is severe — analgesia (often opioid infusion), mouth care, nutrition support",
    "Daily FBC, electrolytes, weight and fluid balance; watch for veno-occlusive disease (weight gain, jaundice, painful liver)",
    "**Graft-versus-host disease** (allogeneic): skin rash (palms, soles), diarrhoea, jaundice — treated with steroids and immunosuppressants",
    "Re-vaccination after transplant; long-term follow-up",
  ] },
]);

export const ONC_PAEDS_LESSON = L("paediatric-oncology", "Paediatric oncology nursing",
  "Common childhood cancers, warning signs, treatment, care of the child and family, play, schooling, nutrition and long-term effects.", 12, [
  { type: "p", text: "Childhood cancers are rare but highly curable where treatment is available — more than 80% survival in high-income countries, much lower in Nigeria because of late diagnosis, cost and treatment abandonment." },
  { type: "h", text: "1 · Common childhood cancers" },
  { type: "table", head: ["Cancer", "Typical age", "Warning signs"], rows: [
    ["Acute lymphoblastic leukaemia", "2–5 years", "Pallor, fever, bruising, bone pain, enlarged nodes, liver and spleen"],
    ["Burkitt lymphoma", "4–10 years", "Rapidly growing jaw swelling, loose teeth, abdominal mass"],
    ["Retinoblastoma", "Under 5", "White pupil reflex (leukocoria), squint, red painful eye"],
    ["Wilms tumour", "2–5 years", "Painless abdominal mass not crossing the midline, haematuria, high BP"],
    ["Neuroblastoma", "Under 5", "Abdominal mass crossing the midline, bruising around the eyes, bone pain"],
    ["Brain tumours", "Any", "Morning headache and vomiting, unsteady walk, squint, fits, head enlargement in infants"],
    ["Bone tumours (osteosarcoma, Ewing)", "Adolescents", "Persistent bone pain and swelling, often around the knee"],
  ] },
  { type: "warn", text: "Do not palpate a suspected Wilms tumour repeatedly — rupture spreads tumour cells. Put a sign on the bed: 'Do not palpate abdomen'." },
  { type: "h", text: "2 · Care of the child on treatment" },
  { type: "list", items: [
    "Doses by body surface area or weight — double-check every calculation",
    "Use play preparation, distraction and local anaesthetic cream before needles and procedures",
    "Prevent infection: hand hygiene, avoid live vaccines during treatment, check measles and chickenpox contacts (dangerous in immunosuppressed children)",
    "Nutrition: monitor weight and height; high-energy snacks; NG feeds if needed",
    "Mouth care and fun ways to take medicines; never force-feed",
  ] },
  { type: "h", text: "3 · Family-centred care" },
  { type: "list", items: [
    "Give honest information at the child's level; involve parents in care",
    "Support siblings, who may feel neglected or guilty",
    "Help with schooling (hospital school, homework), friendships and normal routines",
    "Address cost, transport and traditional beliefs that lead to **treatment abandonment**; link with social welfare and charities",
    "Palliative and bereavement care when cure is not possible",
  ] },
  { type: "h", text: "4 · Late effects in survivors" },
  { type: "list", items: [
    "Growth and puberty problems, infertility",
    "Heart damage (anthracyclines), hearing loss (cisplatin)",
    "Learning difficulties after cranial radiotherapy",
    "Second cancers; psychological effects — need long-term follow-up clinics",
  ] },
]);

export const ONC_HN_LUNG_SKIN_LESSON = L("head-neck-lung-skin", "Head and neck, lung and skin cancers",
  "Oral, laryngeal and nasopharyngeal cancers; laryngectomy and tracheostomy care; lung cancer and pleural effusion; melanoma, skin cancer in albinism and Kaposi sarcoma.", 12, [
  { type: "h", text: "1 · Head and neck cancers" },
  { type: "list", items: [
    "Risks: tobacco (smoked and chewed), alcohol, HPV (oropharynx), EBV and salted fish (nasopharynx)",
    "Signs: non-healing mouth ulcer, white or red patches, hoarseness > 3 weeks, painful swallowing, neck lump, one-sided deafness or nosebleeds",
    "Treatment: surgery, radiotherapy, chemoradiation (cisplatin)",
  ] },
  { type: "h", text: "2 · Laryngectomy care" },
  { type: "list", items: [
    "Total laryngectomy creates a **permanent end tracheostoma** — the patient breathes only through the neck and cannot be ventilated through the mouth or nose",
    "Humidify air; suction as needed; clean the stoma; cover with a stoma bib or filter (HME)",
    "Communication: writing board before surgery, then electrolarynx, oesophageal speech or voice prosthesis",
    "Nutrition: NG or gastrostomy feeding until swallowing is safe",
    "Safety: avoid water entering the stoma (showering, no swimming); medical alert card for neck breathers",
  ] },
  { type: "h", text: "3 · Lung cancer" },
  { type: "list", items: [
    "Types: non-small cell (most) and small cell (aggressive, early spread, SIADH)",
    "Signs: persistent cough, haemoptysis, breathlessness, chest pain, weight loss, hoarseness, finger clubbing",
    "Complications: **superior vena cava obstruction**, pleural effusion, hypercalcaemia, SIADH, brain metastases",
    "Malignant pleural effusion: chest drain and pleurodesis — monitor drain, pain relief, sit upright",
  ] },
  { type: "h", text: "4 · Skin cancers" },
  { type: "table", head: ["Cancer", "Features", "Nursing"], rows: [
    ["Squamous cell carcinoma", "Non-healing ulcer on sun-exposed skin or on old scars and chronic ulcers (Marjolin ulcer)", "Biopsy any chronic ulcer that changes"],
    ["Basal cell carcinoma", "Pearly nodule with rolled edge, slow growing", "Excision; rarely spreads"],
    ["Melanoma", "ABCDE changes in a mole; in Africans often on soles, palms and nails (acral)", "Early excision; aggressive spread"],
    ["Kaposi sarcoma", "Purple patches/nodules on skin, mouth, gut; linked to HIV and HHV-8", "ART plus chemotherapy; skin and mouth care"],
  ] },
  { type: "tip", text: "People with **albinism** lack protective melanin and develop skin cancers from their teens and twenties. Teach sun avoidance, wide-brimmed hats, long sleeves, sunscreen, and 3–6-monthly skin checks." },
]);

export const ONC_VAD_NUTRITION_LESSON = L("vascular-access-nutrition", "Vascular access devices and nutrition in cancer",
  "Types of central venous access devices and their care, complications, and nutritional assessment and support for people with cancer.", 12, [
  { type: "h", text: "1 · Vascular access devices" },
  { type: "table", head: ["Device", "Description", "Use"], rows: [
    ["Peripheral cannula", "Short catheter in a hand/forearm vein", "Short courses; fresh cannula for vesicants"],
    ["PICC", "Inserted in an upper arm vein, tip in the lower SVC", "Weeks to months of treatment"],
    ["Skin-tunnelled catheter (Hickman)", "Tunnelled under the chest skin with a cuff; external lumens", "Months; transplant, intensive treatment"],
    ["Implanted port", "Reservoir under the skin accessed with a Huber needle", "Months to years; least visible; less infection"],
  ] },
  { type: "h", text: "2 · Care principles" },
  { type: "list", items: [
    "**Aseptic non-touch technique** for every access; scrub the hub with 2% chlorhexidine in 70% alcohol for 15–30 seconds",
    "Flush with 0.9% saline using a **10 ml or larger syringe**, push–pause; lock as per policy",
    "Transparent dressing changed every 7 days (sooner if loose, wet or soiled); needleless connector changed weekly",
    "Check blood return before giving vesicants",
    "PICC: measure arm circumference and external catheter length; never take BP on that arm",
  ] },
  { type: "h", text: "3 · Complications" },
  { type: "table", head: ["Complication", "Signs", "Action"], rows: [
    ["Infection (exit site or bloodstream)", "Redness, pus; fever or rigors on flushing", "Swab, blood cultures from line and periphery, antibiotics; may need removal"],
    ["Occlusion", "Cannot flush or aspirate", "Check clamps and kinks; reposition; never force; thrombolytic as prescribed"],
    ["Thrombosis", "Arm/neck swelling, pain, distended veins", "Report; Doppler; anticoagulation"],
    ["Catheter damage or migration", "Leak, change in external length, arrhythmia", "Clamp above damage; X-ray; report"],
    ["Air embolism", "Sudden breathlessness, chest pain, hypotension", "Clamp, left lateral head-down position, oxygen, emergency call"],
  ] },
  { type: "h", text: "4 · Nutrition in cancer" },
  { type: "list", items: [
    "Malnutrition affects up to 80% of some cancer patients; it reduces tolerance to treatment, healing and survival",
    "Screen at diagnosis and regularly: weight, BMI, % weight loss, appetite, MUAC, albumin (limited)",
    "Causes: tumour (cachexia), nausea, mucositis, taste change, dysphagia, bowel obstruction, depression, poverty",
    "Support: small frequent energy- and protein-dense meals, fortified local foods (e.g. adding groundnut paste, eggs, milk powder), oral supplements",
    "Treat symptoms: antiemetics, mouth care, analgesia before meals",
    "Enteral feeding (NG, gastrostomy) when the gut works but swallowing is unsafe; parenteral nutrition only when the gut cannot be used",
    "Food safety during neutropenia: well-cooked food, boiled water, washed and peeled fruit",
    "In the last weeks of life, focus on comfort and pleasure of eating, not weight gain",
  ] },
  { type: "warn", text: "Herbal mixtures and 'detox' diets can interact with chemotherapy or delay effective treatment. Ask every patient what they are taking, without judging." },
]);

export const ONC_PSYCHOSOCIAL_LESSON = L("psychosocial-survivorship", "Psychosocial care, communication and survivorship",
  "Emotional reactions to cancer, communication skills, family and spiritual care, stigma and finances, rehabilitation and survivorship care.", 11, [
  { type: "h", text: "1 · Reactions to a cancer diagnosis" },
  { type: "list", items: [
    "Shock, disbelief, fear of death and pain, anger, guilt, sadness — these are normal",
    "About 1 in 3 patients develop significant anxiety or depression — screen and refer",
    "Fear of recurrence continues after treatment",
    "Beliefs about cancer as a curse, punishment or 'spiritual attack' can delay treatment — respond respectfully with information",
  ] },
  { type: "h", text: "2 · Communication skills" },
  { type: "list", items: [
    "Sit down, give time, use open questions ('How are you coping with all this?')",
    "Listen more than you talk; acknowledge emotions ('I can see this is frightening')",
    "Use simple language and check understanding (teach-back)",
    "Avoid false reassurance; be honest but kind; never take away all hope",
    "Respect confidentiality — the patient decides what family are told",
    "Handle collusion (family asks you not to tell the patient) by exploring their fears and the patient's right to know",
  ] },
  { type: "h", text: "3 · Social, financial and spiritual needs" },
  { type: "list", items: [
    "Most cancer care in Nigeria is paid out of pocket — link patients with NHIA (health insurance), cancer support funds, NGOs and social workers",
    "Stigma and isolation: involve support groups and survivors",
    "Spiritual care: respect beliefs, invite chaplains or imams if wished, allow prayer",
    "Work, schooling and childcare problems",
  ] },
  { type: "h", text: "4 · Rehabilitation and survivorship" },
  { type: "list", items: [
    "Survivorship begins at diagnosis and continues for life",
    "Follow-up to detect recurrence and late effects (heart, lungs, fertility, second cancers)",
    "Physical rehabilitation: exercise, physiotherapy, lymphoedema care, prostheses, speech therapy",
    "Healthy lifestyle: no smoking, healthy weight, physical activity, limited alcohol",
    "Return to work and sexual health counselling",
    "A written survivorship care plan summarises treatment and follow-up",
  ] },
  { type: "tip", text: "Distress thermometer: ask the patient to rate distress 0–10 over the past week. A score of 4 or more needs further assessment and support." },
]);

export const ONC_CONTROL_ETHICS_LESSON = L("cancer-control-ethics-research", "Cancer control, research and ethics",
  "Cancer registries and epidemiology terms, national cancer control, clinical trials, ethical issues in oncology, and the oncology nurse's roles.", 11, [
  { type: "h", text: "1 · Epidemiology terms" },
  { type: "key", items: [
    ["Incidence", "Number of new cases in a population in a period (e.g. per 100,000 per year)"],
    ["Prevalence", "Number of people living with the disease at a point in time"],
    ["Mortality rate", "Deaths from the cancer per population per year"],
    ["5-year survival", "Percentage of patients alive 5 years after diagnosis"],
    ["Cancer registry", "Systematic collection of data on all cancer cases. Hospital-based or population-based (e.g. Ibadan, Abuja registries)"],
  ] },
  { type: "h", text: "2 · Cancer control" },
  { type: "list", items: [
    "WHO cancer control: prevention, early detection, diagnosis and treatment, palliative care, and surveillance/research",
    "Nigeria: National Cancer Control Plan; **National Institute for Cancer Research and Treatment (NICRAT)**; HPV vaccine in routine immunisation; Cancer Health Fund support for some patients",
    "Barriers: late presentation, few radiotherapy machines, cost, poor access to opioids, myths and stigma",
    "Nurses lead community education, screening, treatment, palliative care and advocacy",
  ] },
  { type: "h", text: "3 · Clinical trials" },
  { type: "table", head: ["Phase", "Purpose"], rows: [
    ["I", "Safety and dose in a small group"],
    ["II", "Does it work against this cancer; more on side effects"],
    ["III", "Compare with standard treatment in a large group (often randomised)"],
    ["IV", "Monitoring after approval"],
  ] },
  { type: "list", items: [
    "Informed consent, voluntary participation, right to withdraw without losing care",
    "Ethics committee approval; confidentiality",
    "Nurses support consent, give treatment per protocol and report side effects accurately",
  ] },
  { type: "h", text: "4 · Ethical issues in oncology" },
  { type: "list", items: [
    "**Autonomy and truth-telling**: the patient has the right to know the diagnosis and to make choices",
    "**Beneficence and non-maleficence**: balance benefits of treatment against harm; avoid futile treatment",
    "**Justice**: fair access to scarce drugs, radiotherapy and palliative care",
    "**Confidentiality** and consent for sharing information with family",
    "End-of-life decisions: DNACPR, withdrawing treatment, advance directives — euthanasia and assisted suicide are illegal in Nigeria",
    "Safe and fair use of opioids for pain is an ethical duty",
  ] },
  { type: "h", text: "5 · Roles of the oncology nurse" },
  { type: "list", items: [
    "Caregiver, educator, counsellor, advocate, coordinator of care, researcher, manager and leader",
    "Specialist roles: chemotherapy nurse, stoma nurse, breast care nurse, palliative care nurse, nurse navigator",
  ] },
]);

export const ONC_DEPTH_MODULE = {
  id: "onc-depth", title: "Oncology in Depth", icon: "🔬",
  description: "Cancer-by-cancer nursing (breast, gynaecological, urological, GI, blood, children, head and neck, lung, skin) and specialist topics: vascular access, nutrition, psychosocial care, cancer control and ethics.",
  lessons: [ONC_BREAST_LESSON, ONC_GYN_LESSON, ONC_URO_LESSON, ONC_GI_LESSON, ONC_HAEM_LESSON, ONC_PAEDS_LESSON, ONC_HN_LUNG_SKIN_LESSON, ONC_VAD_NUTRITION_LESSON, ONC_PSYCHOSOCIAL_LESSON, ONC_CONTROL_ETHICS_LESSON],
};
