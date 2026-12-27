// Oncology Nursing Illustrated II: lessons explained point by point.
// Figures are drawn in src/data/on2Figures.jsx.

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "onc-ill2-" + id, title, summary, minutes, blocks });

export const ON2_BLOOD = L("blood-cancers", "Blood cancers and stem cell transplant",
  "Leukaemias, lymphomas and myeloma, how they present and are diagnosed, the stem cell transplant journey and graft-versus-host disease. Drawn diagrams and exam questions.", 13, [
  E("Blood cancers start in the bone marrow or lymph tissue and crowd out normal blood cells.",
    "This causes the triad of bone marrow failure: **anaemia** (tiredness, pallor, breathlessness), **neutropenia** (infections, fever) and **thrombocytopenia** (bruising, bleeding gums, petechiae)."),
  { type: "figure", name: "leukaemias", caption: "Acute leukaemias come on quickly; chronic ones may be found by chance." },
  E("Diagnosis of leukaemia is by full blood count and blood film, then bone marrow aspiration and trephine biopsy.",
    "Cytogenetics and flow cytometry identify the exact type and guide treatment. Lumbar puncture checks for spread to the CSF in ALL."),
  { type: "figure", name: "lymphomas", caption: "Both present with painless lymph node swelling." },
  E("Multiple myeloma is a cancer of plasma cells in older adults, remembered as CRAB.",
    "**C**alcium high, **R**enal failure, **A**naemia, **B**one pain and fractures. Paraprotein is found in blood or urine (Bence Jones protein). Encourage 3 litres of fluid a day to protect the kidneys and handle the patient gently."),
  { type: "figure", name: "stemCellTransplant", caption: "The weeks without blood cells are the most dangerous time." },
  { type: "qa", items: [
    ["What is the commonest childhood cancer?", "**Acute lymphoblastic leukaemia** (ALL)."],
    ["Which chromosome is found in CML?", "The **Philadelphia chromosome** (BCR-ABL)."],
    ["Which cells are typical of Hodgkin lymphoma?", "**Reed-Sternberg cells**."],
    ["What does CRAB stand for in myeloma?", "**Calcium, Renal failure, Anaemia, Bone** disease."],
  ] },
]);

export const ON2_CHILD = L("childhood-cancers", "Childhood cancers",
  "Common childhood cancers in Nigeria, early warning signs, Burkitt lymphoma, Wilms tumour, retinoblastoma, caring for the child and family, and late effects. Drawn diagram and exam questions.", 11, [
  { type: "figure", name: "childCancers", caption: "Many childhood cancers are curable if found early." },
  E("Early warning signs of cancer in children are easy to mistake for common illnesses.",
    "Remember them: unexplained pallor, bruising or bleeding, a lump or swelling, a white spot in the eye, persistent bone pain or limp, unexplained fever or weight loss, and headaches with morning vomiting."),
  E("Burkitt lymphoma grows very fast but responds well to chemotherapy.",
    "Because so many tumour cells die at once, the child is at high risk of tumour lysis syndrome: give IV fluids and allopurinol, monitor urine output, potassium, phosphate and uric acid."),
  E("Children with cancer need care that fits their age and involves the family.",
    "Use play and simple words, allow parents to stay, keep up schooling, give numbing cream before needles, and support siblings. Doses are calculated by weight or body surface area and double-checked."),
  E("Childhood cancer survivors need long-term follow-up for late effects of treatment.",
    "These include poor growth, infertility, heart damage (anthracyclines), hearing loss (cisplatin), learning difficulties after brain radiotherapy, and second cancers."),
  { type: "qa", items: [
    ["What is the warning sign of retinoblastoma?", "A **white pupil** (leukocoria) or squint."],
    ["Why must a Wilms tumour not be palpated repeatedly?", "It may **rupture** and spread."],
    ["Which virus is linked with Burkitt lymphoma?", "**Epstein-Barr virus** (EBV)."],
    ["Name one late effect of anthracyclines.", "**Heart damage** (cardiomyopathy)."],
  ] },
]);

export const ON2_CANCERS = L("other-cancers", "Lung, colorectal, prostate and liver cancers",
  "Warning signs, risk factors, screening and treatment of lung, colorectal, prostate, liver, head and neck cancers, and stoma care. Drawn diagram and exam questions.", 12, [
  { type: "figure", name: "otherCancerSigns", caption: "Any of these lasting more than 3 weeks needs referral." },
  E("Lung cancer is the leading cause of cancer death worldwide; most cases are caused by smoking.",
    "Small cell lung cancer grows fast and can cause hormone syndromes (SIADH, Cushing's). Superior vena cava obstruction and hypercalcaemia are emergencies to watch for."),
  E("Colorectal cancer may need surgery with a stoma.",
    "A **colostomy** gives formed stool, usually on the left side; an **ileostomy** gives liquid output on the right and risks dehydration. A healthy stoma is pink-red and moist; a dark or black stoma means poor blood supply and must be reported.",
    "Measure the stoma and cut the bag 2–3 mm larger than it; teach the patient to empty and change the bag and protect the skin."),
  E("Prostate cancer is very common in Black men and is often hormone-sensitive.",
    "Treatments include active surveillance, radical prostatectomy, radiotherapy and androgen deprivation (goserelin, bicalutamide), which can cause hot flushes, weight gain and loss of bone density."),
  E("Hepatocellular carcinoma is common in Nigeria because of hepatitis B and aflatoxin.",
    "Prevent with hepatitis B vaccination at birth, screening of carriers with ultrasound and AFP, and storing grains dry to prevent mould."),
  { type: "qa", items: [
    ["What is the main cause of lung cancer?", "**Smoking**."],
    ["What colour is a healthy stoma?", "**Pink-red and moist**."],
    ["Which tumour marker is raised in liver cancer?", "**AFP** (alpha-fetoprotein)."],
    ["Which stoma carries the higher risk of dehydration?", "An **ileostomy**."],
  ] },
]);

export const ON2_LINES = L("lines-nutrition", "Central venous access and nutrition",
  "PICC lines and implanted ports, flushing and dressing, line infection and blockage, cancer cachexia, nutrition screening and feeding support. Drawn diagrams and exam questions.", 11, [
  E("Central venous access devices (CVADs) end in a large vein near the heart, so irritant drugs such as vesicants are diluted quickly.",
    "Types: PICC lines, tunnelled lines (Hickman), and implanted ports. A chest X-ray confirms the tip position before first use."),
  { type: "figure", name: "centralLines", caption: "Choose the device by how long treatment will last and patient preference." },
  { type: "figure", name: "centralLineCare", caption: "Most line infections come from the hub, so scrub the hub every time." },
  E("If a line will not flush, never force it, because it can rupture the catheter or push a clot into the circulation.",
    "Check clamps and kinks, change the patient's position, and report; a clot-busting drug (alteplase) may be prescribed."),
  { type: "figure", name: "cachexia", caption: "Weight loss before treatment predicts poorer outcome." },
  E("Taste changes, mouth sores, nausea and early fullness all reduce eating during cancer treatment.",
    "Offer cold foods, plastic cutlery for a metallic taste, frequent small meals, and food the patient likes. Neutropenic patients avoid raw eggs, undercooked meat and unwashed fruit."),
  { type: "qa", items: [
    ["What confirms the tip position of a new central line?", "A **chest X-ray**."],
    ["What size of syringe is used to flush a CVAD?", "**10 ml or larger**."],
    ["Which needle is used to access an implanted port?", "A **non-coring (Huber)** needle."],
    ["What is cancer cachexia?", "Muscle and weight loss **not reversed by normal eating**."],
  ] },
]);

export const ON2_IMMUNO = L("targeted-immuno", "Targeted therapy, hormone therapy and immunotherapy",
  "How targeted drugs, monoclonal antibodies, hormone therapy and immune checkpoint inhibitors work, their side effects, infusion reactions and nursing care. Drawn diagram and exam questions.", 11, [
  E("Targeted therapies act on a specific feature of cancer cells, so they spare more normal cells than chemotherapy.",
    "Examples: **imatinib** (BCR-ABL in CML), **trastuzumab** (HER2 in breast cancer; check heart function), **rituximab** (CD20 on B-cell lymphoma), **bevacizumab** (blocks new blood vessels; can cause high BP, bleeding and poor wound healing)."),
  E("Monoclonal antibodies can cause infusion reactions, especially with the first dose.",
    "Fever, chills, rash, low BP or breathlessness. Give premedication (paracetamol, antihistamine, sometimes steroid), start slowly, monitor observations, and stop the infusion if a reaction occurs."),
  E("Hormone therapy blocks hormones that some cancers need to grow.",
    "**Tamoxifen** blocks oestrogen receptors (clot and endometrial cancer risk). **Aromatase inhibitors** (anastrozole, letrozole) stop oestrogen production after menopause (joint pain, bone loss). **Androgen deprivation** is used in prostate cancer."),
  { type: "figure", name: "immunoSideEffects", caption: "Immunotherapy side effects are treated very differently from chemotherapy ones." },
  E("Checkpoint inhibitors such as pembrolizumab and nivolumab take the brakes off the immune system so it attacks the cancer.",
    "They rarely cause hair loss or vomiting, but they can inflame any organ. Patients must report new diarrhoea, cough, rash, tiredness or headache at once, even months after treatment."),
  { type: "qa", items: [
    ["Which receptor does trastuzumab target?", "**HER2**."],
    ["Which drug is used in CML?", "**Imatinib**."],
    ["What is the main treatment of immunotherapy colitis?", "**Steroids**."],
    ["Name a side effect of aromatase inhibitors.", "**Joint pain** or bone loss."],
  ] },
]);

export const ON2_PSYCHO = L("psychosocial", "Psychosocial care, communication and ethics",
  "The emotional impact of cancer, breaking bad news with SPIKES, body image, sexuality and fertility, spiritual care, ethical principles and research consent. Drawn diagram and exam questions.", 11, [
  E("A cancer diagnosis brings fear, grief and uncertainty for the patient and family.",
    "Common reactions: shock, denial, anger, bargaining, depression and acceptance (Kübler-Ross). Screen for distress and depression, listen, give honest information, and refer to counselling or support groups."),
  { type: "figure", name: "spikes", caption: "A structured approach helps both the patient and the professional." },
  E("Cancer and its treatment can change body image, sexuality and fertility.",
    "Hair loss, mastectomy, stomas and weight change affect self-esteem. Discuss fertility before treatment (sperm or egg storage) and contraception during chemotherapy, because the drugs can harm a baby."),
  E("Spiritual and cultural care matters to many patients in Nigeria.",
    "Respect beliefs and prayer, allow religious leaders to visit, and gently address fears that cancer is a curse or that hospital treatment conflicts with faith. Delayed presentation because of traditional remedies is common; counsel without blame."),
  E("Ethical principles guide oncology care: autonomy, beneficence, non-maleficence and justice.",
    "Patients have the right to accept or refuse treatment after full information. In clinical trials, informed consent must be voluntary and the patient may withdraw at any time without losing care."),
  { type: "qa", items: [
    ["What does the K in SPIKES stand for?", "**Knowledge**: giving the information."],
    ["When should fertility be discussed?", "**Before** treatment starts."],
    ["Name the stages of grief described by Kübler-Ross.", "**Denial, anger, bargaining, depression, acceptance**."],
    ["Can a patient leave a clinical trial?", "**Yes, at any time**, without losing care."],
  ] },
]);

export const ONC_ILLUSTRATED2_MODULE = {
  id: "onc-illustrated-2",
  title: "Oncology Nursing Illustrated II: Explained Point by Point",
  icon: "🩸",
  featured: true,
  description: "More oncology nursing explained point by point with drawn diagrams: blood cancers and transplant, childhood cancers, lung, colorectal, prostate and liver cancers, central lines and nutrition, targeted and immunotherapy, and psychosocial care.",
  lessons: [ON2_BLOOD, ON2_CHILD, ON2_CANCERS, ON2_LINES, ON2_IMMUNO, ON2_PSYCHO],
};
