// Oncology Nursing: illustrated lessons explained point by point.
// Figures are drawn in src/data/onFigures.jsx (painLadder is shared).

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "onc-ill-" + id, title, summary, minutes, blocks });

export const ONC_ILL_BIOLOGY = L("biology", "Cancer biology: how cancer starts and grows",
  "Normal and abnormal cell growth, the cell cycle, benign vs malignant tumours, carcinogens, oncogenes and tumour suppressor genes, and how cancer spreads. Drawn diagrams and exam questions.", 11, [
  E("Cancer is a group of diseases in which abnormal cells divide without control and can invade other tissues.",
    "It starts when changes (mutations) in a cell's DNA build up. Oncogenes act like a stuck accelerator; damaged tumour suppressor genes (such as p53 and BRCA1/2) are like failed brakes."),
  { type: "figure", name: "cancerHallmarks", caption: "The main features that make a cell cancerous." },
  { type: "figure", name: "cellCycle", caption: "Chemotherapy and radiotherapy work best on cells that are dividing." },
  E("Benign tumours are encapsulated, grow slowly and do not spread; malignant tumours invade and metastasise.",
    "Carcinoma comes from epithelium (skin, lining of organs), sarcoma from connective tissue (bone, muscle), leukaemia and lymphoma from blood-forming and lymph tissue."),
  E("Carcinogens are agents that cause cancer.",
    "**Chemical:** tobacco smoke, aflatoxin (mouldy groundnuts and grains, linked to liver cancer), benzene. **Physical:** UV and ionising radiation. **Biological:** HPV (cervix), hepatitis B and C (liver), H. pylori (stomach), EBV (Burkitt lymphoma), HIV (Kaposi sarcoma)."),
  E("Cancer spreads by direct invasion, through the lymph, through the blood and across body cavities (seeding).",
    "Common sites of metastasis are the lymph nodes, liver, lungs, bones and brain."),
  { type: "qa", items: [
    ["What do we call a cancer arising from epithelial tissue?", "A **carcinoma**."],
    ["Which virus causes most cervical cancer?", "**Human papillomavirus** (HPV 16 and 18)."],
    ["Name a food contaminant linked with liver cancer.", "**Aflatoxin**."],
    ["What is apoptosis?", "**Programmed cell death**, which cancer cells avoid."],
  ] },
]);

export const ONC_ILL_STAGING = L("staging-screening", "Warning signs, screening, diagnosis and staging",
  "The CAUTION warning signs, screening tests, how cancer is diagnosed, TNM staging and grading, and performance status. Drawn diagrams and exam questions.", 11, [
  { type: "figure", name: "cautionSigns", caption: "Any of these lasting more than 2 weeks needs to be checked." },
  E("Screening looks for cancer or pre-cancer in people with no symptoms, when treatment works best.",
    "Examples: mammography for breast cancer, Pap smear, VIA or HPV testing for cervical cancer, faecal occult blood test or colonoscopy for bowel cancer, PSA with care for prostate cancer."),
  E("Diagnosis is confirmed by biopsy and histology, which show the cell type and grade.",
    "Imaging (ultrasound, CT, MRI, PET) shows size and spread. Tumour markers help monitoring more than diagnosis: PSA (prostate), CA-125 (ovary), AFP (liver, testis), CEA (bowel)."),
  { type: "figure", name: "tnmStaging", caption: "Stage tells how far the cancer has spread; grade tells how abnormal the cells look." },
  E("Performance status (ECOG 0–4) describes how well a patient can carry out daily activities.",
    "ECOG 0 is fully active; 4 is completely bedbound. It helps decide whether a patient can tolerate chemotherapy."),
  { type: "qa", items: [
    ["What does the M in TNM mean?", "**Metastasis** (distant spread)."],
    ["What test confirms a diagnosis of cancer?", "**Biopsy** with histology."],
    ["Which tumour marker is used in ovarian cancer?", "**CA-125**."],
    ["What does ECOG 0 mean?", "**Fully active**, no restriction."],
  ] },
]);

export const ONC_ILL_CHEMO = L("chemotherapy", "Chemotherapy: drugs, safe handling and extravasation",
  "Aims of chemotherapy, drug classes with key side effects, safe handling and spills, giving chemotherapy safely and managing extravasation. Drawn diagrams and exam questions.", 13, [
  E("Chemotherapy may aim to cure, to control the disease, or to relieve symptoms (palliation).",
    "**Adjuvant** chemotherapy is given after surgery to kill remaining cells; **neoadjuvant** is given before surgery to shrink the tumour."),
  { type: "figure", name: "chemoClasses", caption: "Know one example and one key side effect for each class." },
  E("Before each cycle, check the patient, the blood counts and the prescription.",
    "Check FBC (neutrophils usually at least 1.0–1.5 and platelets at least 100), kidney and liver function, height and weight for body surface area, consent and allergy. Two qualified nurses check the drug, dose, route and patient.",
    "Never give vincristine intrathecally: it is fatal. It is given only as an IV infusion in a minibag."),
  { type: "figure", name: "cytoSafeHandling", caption: "Cytotoxic drugs can harm staff as well as patients." },
  E("A vesicant drug causes blistering and tissue death if it leaks out of the vein (extravasation).",
    "Examples: doxorubicin, vincristine, vinblastine, mitomycin. Use a fresh cannula in a large vein of the forearm, or a central line, and check blood return before and during the infusion."),
  { type: "figure", name: "extravasation", caption: "Act at once. Speed reduces tissue damage." },
  { type: "qa", items: [
    ["What is neoadjuvant chemotherapy?", "Chemotherapy given **before surgery** to shrink the tumour."],
    ["What drug protects the bladder from cyclophosphamide/ifosfamide?", "**Mesna**."],
    ["By which route must vincristine never be given?", "**Intrathecal** (into the spine)."],
    ["What is the first action in extravasation?", "**Stop the infusion** and leave the cannula in."],
  ] },
]);

export const ONC_ILL_RADIO = L("radiotherapy", "Radiotherapy and other treatments",
  "How radiotherapy works, external beam vs brachytherapy, radiation safety, skin care and side effects, surgery, hormone therapy, immunotherapy and stem cell transplant. Drawn diagram and exam questions.", 11, [
  E("Radiotherapy uses ionising radiation to damage the DNA of cancer cells in a target area.",
    "It is given in small daily doses (fractions) so that normal tissue can recover between treatments. Side effects are mostly in the area treated, apart from tiredness."),
  E("External beam radiotherapy comes from a machine outside the body; the patient is not radioactive.",
    "Brachytherapy places a sealed source inside or next to the tumour (for example in the cervix). While the source is in place the patient is radioactive."),
  E("Radiation safety for staff is based on time, distance and shielding.",
    "With a sealed implant: single room with a warning sign, limited visiting time, no pregnant staff or children visiting, long forceps and a lead container nearby in case the source falls out.",
    "Never pick up a dislodged source with your hands."),
  { type: "figure", name: "radioSkin", caption: "Skin reactions are most common where skin folds or is moist." },
  E("Other treatments are often combined with chemotherapy and radiotherapy.",
    "**Surgery:** biopsy, cure, debulking or palliation. **Hormone therapy:** tamoxifen for receptor-positive breast cancer, anti-androgens for prostate cancer. **Immunotherapy:** checkpoint inhibitors can cause immune inflammation of the bowel, lungs, liver or glands. **Stem cell transplant:** rescues the bone marrow after high-dose treatment."),
  { type: "qa", items: [
    ["Is a patient receiving external beam radiotherapy radioactive?", "**No**."],
    ["What are the three principles of radiation protection?", "**Time, distance and shielding**."],
    ["What should you do if a brachytherapy source falls out?", "Pick it up with **long forceps** into the **lead container**; never by hand."],
    ["What is the commonest general side effect of radiotherapy?", "**Fatigue**."],
  ] },
]);

export const ONC_ILL_EMERG = L("emergencies", "Oncological emergencies",
  "Neutropenic sepsis, spinal cord compression, hypercalcaemia, tumour lysis syndrome, superior vena cava obstruction and other emergencies. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "oncEmergencies", caption: "Each of these can kill or disable within hours or days." },
  { type: "figure", name: "neutropenicSepsis", caption: "Treat first; the blood count result can come later." },
  E("Metastatic spinal cord compression must be treated within 24 hours to save walking.",
    "Early sign: new back pain, often worse lying down or at night. Late signs: leg weakness, numbness and loss of bladder or bowel control.",
    "Keep the spine flat and aligned, give high-dose dexamethasone as prescribed, arrange urgent MRI and prepare for radiotherapy or surgery."),
  E("Hypercalcaemia of malignancy causes \"bones, stones, groans and moans\".",
    "Bone pain, kidney stones, abdominal pain and constipation, confusion and depression, plus thirst and passing a lot of urine. Treat with IV 0.9% saline then a bisphosphonate (zoledronic acid)."),
  E("Tumour lysis syndrome happens when many cancer cells die quickly after treatment, mostly in leukaemia and lymphoma.",
    "The contents spill out: high potassium (arrhythmias), high phosphate, high uric acid (kidney failure) and low calcium (cramps, tetany). Prevent with IV fluids and allopurinol or rasburicase; monitor bloods and urine output."),
  { type: "qa", items: [
    ["How soon should antibiotics be given in neutropenic sepsis?", "**Within 1 hour**."],
    ["What is the earliest sign of spinal cord compression?", "**Back pain**."],
    ["What is the first treatment for hypercalcaemia?", "**IV 0.9% saline** (then a bisphosphonate)."],
    ["Which electrolyte is low in tumour lysis syndrome?", "**Calcium**."],
  ] },
]);

export const ONC_ILL_SYMPTOMS = L("symptoms-palliative", "Symptom control and palliative care",
  "Cancer pain and the analgesic ladder, nausea and vomiting, mucositis, fatigue, bone marrow suppression, breaking bad news and end-of-life care. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "painLadder", caption: "Give analgesia by the mouth, by the clock and by the ladder." },
  E("Opioids for cancer pain are given regularly with a breakthrough dose; side effects are prevented.",
    "Constipation always: give a laxative with every opioid. Nausea and drowsiness usually settle in a few days. Fear of addiction should not stop good pain control.",
    "Watch for opioid toxicity: pinpoint pupils, drowsiness, slow breathing, confusion and muscle jerks."),
  E("Chemotherapy-induced nausea and vomiting is prevented, not just treated.",
    "Give antiemetics before chemotherapy: ondansetron (5-HT3 blocker), dexamethasone and aprepitant for very emetogenic drugs such as cisplatin. Metoclopramide and haloperidol are also used. Small, cold, bland meals help."),
  { type: "figure", name: "mucositis", caption: "Good mouth care reduces pain and infection." },
  E("Bone marrow suppression lowers all blood cells, usually 7–14 days after chemotherapy (the nadir).",
    "Low neutrophils: infection risk. Low platelets: bleeding (soft toothbrush, no IM injections, electric razor). Low haemoglobin: tiredness and breathlessness."),
  E("Palliative care improves quality of life for patients with life-limiting illness and their families, from diagnosis onward.",
    "It covers physical, emotional, social and spiritual needs. At the end of life: mouth care, repositioning, managing secretions, agitation, pain and breathlessness, and supporting the family. Use the SPIKES approach when breaking bad news."),
  { type: "qa", items: [
    ["Which side effect of opioids always needs prevention?", "**Constipation** (give a laxative)."],
    ["When is the nadir after most chemotherapy?", "About **7–14 days** after treatment."],
    ["Name a 5-HT3 antiemetic.", "**Ondansetron**."],
    ["What protocol is used for breaking bad news?", "**SPIKES**."],
  ] },
]);

export const ONC_ILL_CANCERS = L("breast-cervical", "Breast and cervical cancer",
  "Risk factors, warning signs, screening, prevention, treatment and nursing care after mastectomy and in cervical cancer. Drawn diagram and exam questions.", 11, [
  { type: "figure", name: "breastCervical", caption: "The two commonest cancers in Nigerian women." },
  E("Breast self-examination is done monthly, about a week after the period ends.",
    "Look in a mirror for changes in shape, skin dimpling (peau d'orange), nipple changes or discharge. Feel each breast and armpit with the flat of the fingers in a set pattern. A hard, painless, fixed lump needs urgent review."),
  E("Breast cancer is diagnosed by triple assessment.",
    "Clinical examination, imaging (mammogram or ultrasound) and biopsy. Receptor tests (oestrogen, progesterone and HER2) guide hormone therapy and trastuzumab."),
  E("After mastectomy with axillary node removal, the arm on that side is at risk of lymphoedema.",
    "Elevate the arm, start gentle exercises as advised, and teach the patient to avoid injections, blood samples, BP readings and cuts on that arm for life. Watch the drain and wound and support body image.",
    "Offer a breast prosthesis or reconstruction information and emotional support."),
  E("Cervical cancer is largely preventable through HPV vaccination and screening.",
    "Early cancer is often silent; later signs are bleeding after sex, between periods or after menopause, and offensive discharge. VIA (visual inspection with acetic acid) is a cheap screening test: abnormal areas turn white and can be treated at once with cryotherapy or thermal ablation."),
  { type: "qa", items: [
    ["When should breast self-examination be done?", "**Monthly**, about a week after the period."],
    ["What is triple assessment?", "**Clinical exam, imaging and biopsy**."],
    ["What must be avoided on the arm after axillary clearance?", "**Injections, blood samples and BP readings**."],
    ["What is the commonest early symptom of cervical cancer?", "**Bleeding after sex** (post-coital bleeding)."],
  ] },
]);

export const ONC_ILLUSTRATED_MODULE = {
  id: "onc-illustrated",
  title: "Oncology Nursing Illustrated: Explained Point by Point",
  icon: "🖼️",
  featured: true,
  description: "Core oncology nursing explained point by point with drawn diagrams: cancer biology, warning signs and staging, chemotherapy and safe handling, radiotherapy, oncological emergencies, symptom control and palliative care, and breast and cervical cancer.",
  lessons: [ONC_ILL_BIOLOGY, ONC_ILL_STAGING, ONC_ILL_CHEMO, ONC_ILL_RADIO, ONC_ILL_EMERG, ONC_ILL_SYMPTOMS, ONC_ILL_CANCERS],
};
