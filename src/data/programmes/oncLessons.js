// Learning for the Oncology Nursing site: "Oncology Explained" lessons written
// for the post-basic oncology nursing syllabus, plus related lessons already in
// the app (sepsis, anaphylaxis, transfusion, ethics, nursing process).
import { SEPSIS_LESSON } from "../lessons/sepsisExplained.js";
import { ANAPHYLAXIS_LESSON } from "../lessons/anaphylaxisExplained.js";
import { HAEM_LESSON } from "../lessons/gapLessons.js";
import { ETHICS_LEGAL_LESSON } from "../lessons/ethicsLegalExplained.js";
import { NURSING_PROCESS_LESSON } from "../lessons/nursingProcessPlanning.js";
import { SURG_NUTRITION_LESSON } from "../lessons/surgicalNutrition.js";
import { ONC_DEPTH_MODULE } from "./oncLessons2.js";
import { ONC_NOTES_MODULE } from "./oncLessons3.js";
import { ONC_ILLUSTRATED_MODULE } from "./oncIllustrated.js";
import { ONC_ILLUSTRATED2_MODULE } from "./oncIllustrated2.js";

const L = (id, title, summary, minutes, blocks) => ({ id: "onc-" + id, title, summary, minutes, blocks });

export const ONC_BASICS_LESSON = L("cancer-basics", "Cancer basics: biology, causes and the Nigerian picture",
  "What cancer is, benign versus malignant, naming of tumours, how cancer grows and spreads, causes and risk factors, warning signs and the commonest cancers in Nigeria.", 12, [
  { type: "p", text: "**Cancer** is a group of diseases in which abnormal cells divide without control, **invade** nearby tissue and can **spread (metastasise)** to distant parts of the body through blood and lymph." },
  { type: "h", text: "1 · Benign versus malignant" },
  { type: "table", head: ["Feature", "Benign", "Malignant"], rows: [
    ["Growth", "Slow", "Often fast"],
    ["Capsule", "Usually encapsulated", "Not encapsulated; invades"],
    ["Cells", "Well differentiated (look normal)", "Poorly differentiated, abnormal nuclei"],
    ["Spread", "Never metastasises", "Metastasises via lymph and blood"],
    ["Recurrence after removal", "Rare", "Common"],
    ["Danger", "By pressure (e.g. in the skull)", "Local destruction, spread, cachexia, death"],
  ] },
  { type: "h", text: "2 · Naming tumours" },
  { type: "key", items: [
    ["Carcinoma", "From epithelium — most adult cancers (breast, cervix, lung, colon, prostate)"],
    ["Adenocarcinoma", "Carcinoma of glandular epithelium"],
    ["Sarcoma", "From connective tissue — bone (osteosarcoma), muscle, fat"],
    ["Leukaemia", "From blood-forming cells in the bone marrow"],
    ["Lymphoma", "From lymphoid tissue (Hodgkin, non-Hodgkin, Burkitt)"],
    ["Carcinoma in situ", "Malignant cells not yet through the basement membrane — curable locally"],
  ] },
  { type: "h", text: "3 · How cancer develops" },
  { type: "list", items: [
    "DNA damage (mutation) accumulates over years — that is why cancer is commoner with age",
    "**Oncogenes** are growth genes stuck 'on' (like an accelerator jammed down)",
    "**Tumour suppressor genes** (p53, BRCA1/2) normally act as brakes; losing both copies removes control",
    "Cancer cells evade **apoptosis** (programmed death), grow new blood vessels (**angiogenesis**) and escape the immune system",
  ] },
  { type: "h", text: "4 · Causes and risk factors" },
  { type: "table", head: ["Group", "Examples", "Linked cancers"], rows: [
    ["Lifestyle", "Tobacco, alcohol, obesity, inactivity, low-fibre diet", "Lung, mouth, oesophagus, bladder, breast, colorectal"],
    ["Infections", "HPV; hepatitis B and C; EBV; HIV with HHV-8; H. pylori; Schistosoma haematobium", "Cervix; liver; Burkitt and nasopharynx; Kaposi sarcoma; stomach; bladder"],
    ["Chemicals and environment", "Aflatoxin (mouldy grains), asbestos, benzene, sunlight", "Liver; mesothelioma; leukaemia; skin (very high risk in albinism)"],
    ["Radiation", "Previous radiotherapy, nuclear exposure", "Leukaemia, thyroid, breast"],
    ["Hormones and reproduction", "Early menarche, late menopause, no breastfeeding, unopposed oestrogen", "Breast, endometrium"],
    ["Genetics", "BRCA1/2, family history", "Breast, ovary, prostate"],
  ] },
  { type: "h", text: "5 · Warning signs — CAUTION" },
  { type: "list", items: [
    "**C**hange in bowel or bladder habit",
    "**A** sore that does not heal",
    "**U**nusual bleeding or discharge",
    "**T**hickening or lump in the breast or elsewhere",
    "**I**ndigestion or difficulty swallowing",
    "**O**bvious change in a wart or mole",
    "**N**agging cough or hoarseness",
  ] },
  { type: "h", text: "6 · Cancer in Nigeria" },
  { type: "list", items: [
    "Women: **breast** cancer is commonest, then **cervical** cancer",
    "Men: **prostate** cancer is commonest; liver and colorectal cancers are also common",
    "Children: leukaemia, lymphoma (Burkitt), retinoblastoma, Wilms tumour",
    "Most patients present **late** (stage III–IV) because of fear, cost, stigma, distance and use of traditional remedies first",
    "The national cancer control plan covers prevention, early detection, treatment, palliative care and cancer registries",
  ] },
  { type: "tip", text: "Exam favourites: carcinoma vs sarcoma, benign vs malignant features, CAUTION signs, and infection–cancer links (HPV → cervix, HBV → liver, EBV → Burkitt, HHV-8 → Kaposi, schistosomiasis → bladder)." },
]);

export const ONC_SCREENING_LESSON = L("prevention-diagnosis", "Prevention, screening, diagnosis and staging",
  "Levels of prevention, screening tests, how cancer is diagnosed, TNM staging and grading, tumour markers, performance status and breaking bad news.", 12, [
  { type: "h", text: "1 · Levels of prevention" },
  { type: "table", head: ["Level", "Aim", "Examples"], rows: [
    ["Primary", "Stop cancer starting", "No tobacco, HPV vaccine (girls 9–14), hepatitis B vaccine at birth, healthy diet, sun protection, safe grain storage"],
    ["Secondary", "Find it early", "Cervical screening (VIA, HPV test, Pap), clinical breast examination, mammography, faecal occult blood/colonoscopy, PSA with counselling"],
    ["Tertiary", "Limit damage and disability", "Rehabilitation, prostheses, lymphoedema care, palliative care"],
  ] },
  { type: "h", text: "2 · Screening programmes" },
  { type: "table", head: ["Cancer", "Test", "Who and how often"], rows: [
    ["Cervix", "HPV test or VIA (screen-and-treat with thermal ablation/cryotherapy)", "From 30 years (25 if HIV-positive); every 5–10 years with HPV test, about every 3 years with VIA"],
    ["Breast", "Breast awareness, clinical breast examination, mammography", "Monthly self-examination about a week after the period starts; mammography where available from 40–50"],
    ["Colorectal", "Faecal occult blood test, colonoscopy", "From about 45–50 years"],
    ["Liver", "Ultrasound and alpha-fetoprotein", "People with chronic hepatitis B or cirrhosis, every 6 months"],
  ] },
  { type: "h", text: "3 · Making the diagnosis" },
  { type: "steps", items: [
    "History and examination (lumps, nodes, weight loss, performance status)",
    "Blood tests: FBC, kidney and liver function, calcium, tumour markers",
    "Imaging: X-ray, ultrasound, CT, MRI, bone scan, mammography",
    "**Biopsy and histology — the only way to confirm cancer** (FNAC, core biopsy, excision biopsy, bone marrow aspirate)",
    "Staging to plan treatment, then a multidisciplinary team decision",
  ] },
  { type: "h", text: "4 · Staging and grading" },
  { type: "key", items: [
    ["T", "Size and local extent of the primary tumour (T1–T4)"],
    ["N", "Regional lymph node involvement (N0–N3)"],
    ["M", "Distant metastasis (M0 none, M1 present)"],
    ["Stage I–IV", "Combines T, N and M; stage IV means distant spread"],
    ["Grade", "How abnormal the cells look (well → poorly differentiated). High grade grows faster"],
  ] },
  { type: "h", text: "5 · Tumour markers" },
  { type: "table", head: ["Marker", "Main use"], rows: [
    ["PSA", "Prostate cancer"],
    ["CA-125", "Ovarian cancer"],
    ["AFP", "Liver cancer, germ-cell tumours"],
    ["CEA", "Colorectal cancer"],
    ["β-hCG", "Germ-cell tumours, choriocarcinoma"],
    ["CA 15-3", "Breast cancer monitoring"],
  ] },
  { type: "warn", text: "Tumour markers are mainly for **monitoring** response and recurrence. They are not specific enough to diagnose cancer on their own." },
  { type: "h", text: "6 · Performance status (ECOG)" },
  { type: "table", head: ["Score", "Meaning"], rows: [
    ["0", "Fully active"],
    ["1", "Restricted in strenuous activity but walks and does light work"],
    ["2", "Up and about more than half the day; cannot work"],
    ["3", "In bed or chair more than half the day"],
    ["4", "Completely disabled, bed-bound"],
  ] },
  { type: "h", text: "7 · Breaking bad news — SPIKES" },
  { type: "list", items: [
    "**S**etting: private room, sit down, phones off, relative present if the patient wishes",
    "**P**erception: ask what they already know",
    "**I**nvitation: ask how much they want to know",
    "**K**nowledge: give information in small, clear chunks; warn first ('I'm afraid the results are not what we hoped')",
    "**E**motions: allow silence and tears; acknowledge feelings",
    "**S**trategy and summary: agree the next steps and follow-up",
  ] },
]);

export const ONC_CHEMO_LESSON = L("chemotherapy", "Chemotherapy: principles, drugs and safe administration",
  "Aims and timing of chemotherapy, cycles and dosing by body surface area, the main drug groups and their key toxicities, and the nurse's checks before, during and after treatment.", 14, [
  { type: "p", text: "Chemotherapy drugs kill **rapidly dividing cells**. Cancer cells divide fast, but so do normal cells in the **bone marrow, gut lining, hair follicles, skin and gonads** — this explains most side effects." },
  { type: "h", text: "1 · Aims and timing" },
  { type: "key", items: [
    ["Curative", "Aims to eradicate cancer (e.g. lymphoma, testicular cancer, childhood ALL)"],
    ["Neoadjuvant", "Before surgery or radiotherapy to shrink the tumour"],
    ["Adjuvant", "After surgery to kill microscopic disease left behind"],
    ["Palliative", "To control symptoms and prolong good-quality life"],
    ["Combination", "Several drugs with different actions: more kill, less resistance, toxicities spread out (CHOP, AC-T, ABVD)"],
  ] },
  { type: "p", text: "Treatment is given in **cycles** (e.g. every 21 days) so that normal cells — especially the bone marrow — can recover. Doses are usually calculated from **body surface area (BSA, m²)** using height and weight; carboplatin uses kidney function." },
  { type: "h", text: "2 · Key drugs and toxicities" },
  { type: "table", head: ["Drug", "Main uses", "Toxicity to watch", "Nursing point"], rows: [
    ["Doxorubicin", "Breast, lymphoma, sarcoma", "Cardiotoxicity (lifetime dose limit), vesicant, red urine", "Echo before treatment; check blood return often"],
    ["Cyclophosphamide / ifosfamide", "Breast, lymphoma, sarcoma", "Haemorrhagic cystitis", "Mesna, high fluids, frequent voiding"],
    ["Cisplatin", "Cervix, head and neck, lung, testis", "Kidney damage, hearing loss, severe vomiting, low magnesium", "Pre/post-hydration, strict output, strong antiemetics"],
    ["Vincristine", "Leukaemia, lymphoma", "Neuropathy, constipation, vesicant", "**IV only — fatal if intrathecal**"],
    ["Paclitaxel / docetaxel", "Breast, ovary, lung", "Hypersensitivity, neuropathy, neutropenia", "Premedication; watch first minutes closely"],
    ["5-FU / capecitabine", "Colorectal, breast", "Mucositis, diarrhoea, hand–foot syndrome", "Mouth care; report diarrhoea early"],
    ["Methotrexate", "Leukaemia, choriocarcinoma, breast", "Mucositis, marrow and kidney toxicity", "Folinic acid rescue; avoid NSAIDs and co-trimoxazole"],
    ["Bleomycin", "Lymphoma, testis", "Lung fibrosis, fever", "Report cough/breathlessness; lifetime limit"],
  ] },
  { type: "h", text: "3 · Before each cycle" },
  { type: "list", items: [
    "**Informed consent**: aims, benefits, side effects, alternatives",
    "Height, weight and BSA; check the prescription against the protocol",
    "Blood results: **neutrophils** (usually ≥ 1.0–1.5 × 10⁹/L) and **platelets** (usually ≥ 100 × 10⁹/L), kidney and liver function",
    "Performance status, allergies, previous reactions, pregnancy test where relevant",
    "Patent IV access (central line or freshly sited cannula for vesicants)",
    "Pre-medication: antiemetics, steroids, antihistamines as prescribed; hydration",
  ] },
  { type: "h", text: "4 · During administration" },
  { type: "steps", items: [
    "Two-nurse independent check: patient ID, drug, dose, route, rate, expiry, volume, BSA",
    "Wear PPE (chemo gloves, gown); use closed systems where available",
    "Check blood return before and during vesicants; give vesicants first through a free-flowing line",
    "Observe for hypersensitivity (first 15 minutes), extravasation, pain at the site",
    "Flush between drugs with compatible fluid",
  ] },
  { type: "h", text: "5 · Patient teaching after treatment" },
  { type: "list", items: [
    "**Fever ≥ 38 °C, chills or feeling unwell — come immediately** (neutropenic sepsis)",
    "Nadir (lowest counts) about **7–14 days** after treatment",
    "Bleeding, bruising, mouth ulcers, diarrhoea, breathlessness, numbness — report",
    "Contraception during treatment; fertility preservation discussed before",
    "Body fluids contain drug for about 48 hours — flush toilet twice with lid down",
  ] },
  { type: "warn", text: "Chemotherapy is never given on a verbal order. Any doubt about the dose, calculation or blood results → stop and check with the prescriber and pharmacist." },
]);

export const ONC_SAFE_HANDLING_LESSON = L("safe-handling", "Safe handling of cytotoxics, spills and extravasation",
  "Protecting staff and patients: preparation, PPE, waste, body fluids, spill management and how to recognise and manage extravasation of vesicant drugs.", 10, [
  { type: "p", text: "Cytotoxic drugs can be absorbed through the **skin**, **inhaled** as aerosols or **swallowed** from contaminated hands. Long-term exposure is linked to infertility, miscarriage, birth defects and cancer in staff." },
  { type: "h", text: "1 · Hierarchy of protection" },
  { type: "list", items: [
    "Preparation in a **biological safety cabinet** or isolator by trained pharmacy/nursing staff",
    "**Closed-system transfer devices**; luer-lock connections; prime lines with non-drug fluid",
    "**PPE**: two pairs of chemotherapy-tested gloves, long-sleeved impermeable gown, eye and face protection when splashing is possible",
    "Pregnant or breastfeeding staff should not prepare or give cytotoxics",
    "No eating, drinking or applying cosmetics in preparation areas",
  ] },
  { type: "h", text: "2 · Waste and body fluids" },
  { type: "list", items: [
    "All bags, lines, gloves and sharps go in **labelled cytotoxic waste containers** for high-temperature incineration",
    "Body fluids (urine, faeces, vomit) are handled with gloves and apron for about **48 hours** (some drugs up to 7 days)",
    "Linen soiled during this time is bagged as contaminated",
    "Oral cytotoxics: do not crush; carers wear gloves; store away from children",
  ] },
  { type: "h", text: "3 · Managing a spill" },
  { type: "steps", items: [
    "Warn others and cordon off the area",
    "Put on full PPE from the **spill kit** (gloves, gown, goggles, mask)",
    "Absorb liquid with pads, working from the **outside towards the centre**; pick up glass with a scoop",
    "Clean the area with detergent and water three times",
    "Place everything in cytotoxic waste; remove PPE carefully; wash hands",
    "Skin contact: wash with soap and water for 15 minutes. Eye contact: irrigate with water or saline for 15 minutes and seek medical review",
    "Report and document the incident",
  ] },
  { type: "h", text: "4 · Extravasation" },
  { type: "p", text: "**Extravasation** is leakage of drug into the tissues. **Vesicants** (doxorubicin, epirubicin, vincristine, vinblastine, mitomycin) cause blistering and tissue necrosis; **irritants** cause pain and inflammation without necrosis." },
  { type: "table", head: ["Warning signs", "Risk factors"], rows: [
    ["Pain, burning or stinging at the site", "Small, fragile or previously used veins"],
    ["Swelling, redness, blanching", "Cannula over a joint or hand dorsum"],
    ["Loss of blood return; slowing infusion", "Confused or restless patient; multiple punctures"],
  ] },
  { type: "steps", items: [
    "**Stop** the infusion immediately; do not flush",
    "Leave the cannula in; **aspirate** as much drug as possible; then remove it",
    "Mark the area, photograph, and inform the doctor",
    "Apply the drug-specific measure: **cold** compress for anthracyclines (doxorubicin), **warm** compress for vinca alkaloids (vincristine) and use the antidote if available (e.g. dexrazoxane for anthracyclines, hyaluronidase for vincas)",
    "Elevate the limb; give analgesia; follow up for necrosis; refer to plastic surgery if needed",
    "Complete the extravasation record and incident report",
  ] },
  { type: "tip", text: "Prevention is best: use a fresh cannula in a large forearm vein, check blood return every few mL of a vesicant push, and ask the patient to report any discomfort at once." },
]);

export const ONC_OTHER_TREATMENTS_LESSON = L("radiotherapy-surgery-other", "Radiotherapy, surgery, hormonal, targeted and immunotherapy",
  "How radiotherapy works and its nursing care, radiation safety, surgical oncology, hormone therapy, targeted drugs, immunotherapy and stem cell transplantation.", 12, [
  { type: "h", text: "1 · Radiotherapy" },
  { type: "list", items: [
    "Ionising radiation damages DNA; given in small daily **fractions** (e.g. 5 days a week for several weeks) so normal tissue can recover",
    "**External beam** (linear accelerator): the patient is **not radioactive**; skin marks/tattoos guide treatment",
    "**Brachytherapy**: a sealed radioactive source placed inside or next to the tumour (e.g. cervix) — the patient is a radiation source while it is in place",
    "Side effects are mostly **local** to the treated area: early (skin reaction, fatigue, mucositis, diarrhoea) and late (fibrosis, dry mouth, infertility, second cancers)",
  ] },
  { type: "table", head: ["Area treated", "Common effects", "Nursing care"], rows: [
    ["Skin (any)", "Redness, dryness, moist desquamation", "Lukewarm water, mild soap, pat dry, loose cotton, avoid sun, heat, perfume and tape; do not remove marks"],
    ["Head and neck", "Mucositis, dry mouth, taste loss, dental decay", "Dental check first, mouth care, fluoride, soft diet, sips of water"],
    ["Chest", "Oesophagitis, pneumonitis", "Soft food, analgesia, report cough and breathlessness"],
    ["Pelvis/abdomen", "Diarrhoea, cystitis, vaginal narrowing", "Fluids, low-residue diet, dilators later"],
  ] },
  { type: "h", text: "2 · Radiation safety — time, distance, shielding" },
  { type: "list", items: [
    "**Time**: plan care to spend the shortest time near the patient with a sealed source",
    "**Distance**: work from as far away as is practical",
    "**Shielding**: use lead shields; single room with warning sign",
    "No pregnant staff or visitors; children should not visit; time-limited visits",
    "A dislodged source is picked up with **long-handled forceps** into the lead container — never by hand — and reported",
  ] },
  { type: "h", text: "3 · Surgical oncology" },
  { type: "list", items: [
    "Purposes: **diagnosis** (biopsy), **staging**, **cure** (removing tumour with clear margins and nodes), **reconstruction**, **palliation** (e.g. stent, bypass, stoma) and **prevention** (e.g. removing polyps)",
    "Mastectomy with axillary clearance: drain care, arm exercises, **no BP, injections or cannulas on that arm**, lymphoedema advice, prosthesis and body image support",
    "Stoma: pink and moist stoma, measuring and bag fitting, skin care, diet and stoma nurse referral",
    "Laryngectomy: permanent tracheostoma, humidification, communication aids, speech therapy",
  ] },
  { type: "h", text: "4 · Hormonal, targeted and immunotherapy" },
  { type: "table", head: ["Treatment", "Examples", "Key side effects"], rows: [
    ["Anti-oestrogen", "Tamoxifen (ER-positive breast)", "Hot flushes, DVT, endometrial changes"],
    ["Aromatase inhibitors", "Letrozole, anastrozole (postmenopausal)", "Joint pain, bone loss"],
    ["Androgen deprivation", "Goserelin, bicalutamide, orchidectomy (prostate)", "Hot flushes, impotence, bone loss"],
    ["Monoclonal antibodies", "Trastuzumab (HER2+), rituximab (lymphoma), bevacizumab", "Infusion reactions; trastuzumab → heart function"],
    ["Tyrosine kinase inhibitors", "Imatinib (CML)", "Oedema, rash, nausea; daily oral adherence"],
    ["Immune checkpoint inhibitors", "Pembrolizumab, nivolumab", "Immune colitis, pneumonitis, hepatitis, thyroid problems"],
  ] },
  { type: "h", text: "5 · Stem cell (bone marrow) transplant" },
  { type: "list", items: [
    "High-dose chemotherapy ± radiation destroys the marrow, then stem cells are infused (own = autologous; donor = allogeneic)",
    "Weeks of profound neutropenia → **protective isolation**, strict hand hygiene, food safety, transfusion support",
    "Allogeneic transplant risk: **graft-versus-host disease** (rash, diarrhoea, jaundice)",
  ] },
]);

export const ONC_SIDE_EFFECTS_LESSON = L("side-effects", "Managing side effects and symptoms",
  "Bone marrow suppression, neutropenic and bleeding precautions, nausea and vomiting, mucositis, diarrhoea and constipation, fatigue, nutrition and cachexia, hair loss, fertility, sexuality and psychological care.", 13, [
  { type: "h", text: "1 · Bone marrow suppression" },
  { type: "table", head: ["Problem", "Danger level", "Nursing care and teaching"], rows: [
    ["Neutropenia", "Neutrophils < 1.0; severe < 0.5 × 10⁹/L", "Hand hygiene, avoid sick contacts, food safety, no rectal temps/suppositories, check temperature; fever = emergency"],
    ["Thrombocytopenia", "Platelets < 50; high bleeding risk < 20 × 10⁹/L", "Soft toothbrush, electric razor, no IM injections, aspirin or NSAIDs; report bleeding; platelet transfusion"],
    ["Anaemia", "Hb falling; symptoms", "Pace activities, iron/folate if deficient, transfusion when indicated"],
  ] },
  { type: "h", text: "2 · Nausea and vomiting" },
  { type: "list", items: [
    "Types: **acute** (first 24 h), **delayed** (after 24 h, e.g. cisplatin), **anticipatory** (before treatment, learned)",
    "Prevent rather than treat: give antiemetics **before** chemotherapy as prescribed",
    "Drugs: **ondansetron/granisetron** (5-HT3), **dexamethasone**, **aprepitant** (NK1) for highly emetogenic drugs, metoclopramide, lorazepam for anticipatory",
    "Small frequent bland meals, cold foods, ginger, avoid strong smells, relaxation",
    "Monitor fluid balance and electrolytes",
  ] },
  { type: "h", text: "3 · Mouth care and mucositis" },
  { type: "list", items: [
    "Assess the mouth daily (WHO oral mucositis grade 0–4)",
    "Soft toothbrush, saline or bicarbonate mouthwashes several times a day",
    "**Avoid** alcohol mouthwashes, spicy, acidic, hot or rough foods",
    "Analgesia (including before meals); treat **thrush** (nystatin, fluconazole) and herpes",
    "Sucking ice during 5-FU bolus can reduce mucositis",
  ] },
  { type: "h", text: "4 · Bowels" },
  { type: "list", items: [
    "**Diarrhoea** (5-FU, capecitabine, irinotecan, pelvic radiotherapy): fluids, ORS, loperamide as prescribed, report > 4–6 stools a day or blood",
    "**Constipation** (vincristine, opioids, antiemetics, immobility): regular laxatives, fluids, fibre, mobility",
  ] },
  { type: "h", text: "5 · Fatigue, nutrition and cachexia" },
  { type: "list", items: [
    "Fatigue is the commonest symptom: treat causes (anaemia, pain, depression, poor sleep), balance rest with **gentle exercise**",
    "Weigh regularly; **cachexia** = weight loss with muscle wasting not reversed by normal feeding",
    "Small frequent energy- and protein-rich meals, oral supplements, dietitian review; manage taste change and mouth pain",
    "Tube feeding where swallowing is impaired (head and neck, oesophageal cancer)",
  ] },
  { type: "h", text: "6 · Hair, skin, nerves" },
  { type: "list", items: [
    "**Alopecia** starts 2–3 weeks after chemo and is usually temporary: prepare beforehand, gentle hair care, scarves or wigs",
    "**Hand–foot syndrome** (capecitabine, 5-FU): emollients, avoid heat and friction, report blistering",
    "**Peripheral neuropathy** (vincristine, taxanes, oxaliplatin, cisplatin): assess before each dose; protect hands and feet; oxaliplatin → avoid cold drinks and cold objects",
  ] },
  { type: "h", text: "7 · Fertility, sexuality and psychological care" },
  { type: "list", items: [
    "Discuss fertility **before** treatment: sperm banking, egg/embryo freezing where available",
    "Effective contraception during treatment (drugs can harm a fetus)",
    "Give private opportunities to discuss sexuality, body image and relationships",
    "Screen for distress, anxiety and depression (e.g. distress thermometer); refer to counselling, support groups, spiritual care",
  ] },
]);

export const ONC_EMERGENCIES_LESSON = L("oncologic-emergencies", "Oncologic emergencies",
  "Recognition and first actions for febrile neutropenia, tumour lysis syndrome, hypercalcaemia, spinal cord compression, superior vena cava obstruction, SIADH, cardiac tamponade, hyperviscosity and infusion reactions.", 13, [
  { type: "p", text: "These complications can kill or disable within hours. Nurses are often the first to notice them — **recognise, act, escalate**." },
  { type: "h", text: "1 · Febrile (neutropenic) sepsis" },
  { type: "list", items: [
    "Temperature **≥ 38 °C** (or signs of sepsis) with neutrophils **< 0.5 × 10⁹/L** (or expected to fall)",
    "Signs may be minimal — no pus or redness because there are no neutrophils",
    "**Door-to-antibiotic within 1 hour**: blood cultures (peripheral and line), FBC, U&E, lactate, then IV broad-spectrum antibiotics (e.g. piperacillin–tazobactam)",
    "Fluids, oxygen, observations (NEWS), urine output; protective isolation",
  ] },
  { type: "h", text: "2 · Tumour lysis syndrome (TLS)" },
  { type: "list", items: [
    "Rapid death of tumour cells releases contents: **↑ potassium, ↑ uric acid, ↑ phosphate, ↓ calcium** → kidney failure, arrhythmias, seizures",
    "High risk: Burkitt lymphoma, acute leukaemia with high white cell count, bulky chemo-sensitive tumours, poor kidney function",
    "Prevention: **IV hydration** (high urine output), **allopurinol** or **rasburicase**, electrolytes 6–12 hourly, cardiac monitoring",
  ] },
  { type: "h", text: "3 · Hypercalcaemia of malignancy" },
  { type: "list", items: [
    "Causes: bone metastases and tumour PTH-related protein (breast, lung, myeloma, kidney)",
    "\"**Bones, stones, groans, moans**\": bone pain, kidney stones, constipation, nausea, abdominal pain, confusion, polyuria and thirst",
    "Treatment: **IV normal saline** rehydration, then **bisphosphonate** (zoledronic acid); monitor calcium, U&E, fluid balance",
  ] },
  { type: "h", text: "4 · Metastatic spinal cord compression (MSCC)" },
  { type: "list", items: [
    "Common with breast, prostate, lung cancer and myeloma",
    "Early sign: **back pain**, worse lying flat, coughing or straining; band-like pain",
    "Late: leg weakness, sensory level, urinary retention, constipation/incontinence",
    "Actions: lie flat with spinal precautions, **dexamethasone 16 mg** as prescribed, **urgent MRI within 24 hours**, radiotherapy or surgery",
  ] },
  { type: "warn", text: "Outcome depends on mobility at diagnosis. A patient who walks in usually walks out; a paralysed patient rarely recovers. New back pain in a cancer patient is MSCC until proven otherwise." },
  { type: "h", text: "5 · Other emergencies" },
  { type: "table", head: ["Emergency", "Recognise", "First actions"], rows: [
    ["Superior vena cava obstruction", "Swollen face, neck and arms, distended chest veins, breathlessness, headache", "Sit upright, oxygen, steroids as prescribed, stent or radiotherapy"],
    ["SIADH", "Low sodium, confusion, fits; concentrated urine (small-cell lung cancer)", "Fluid restriction, careful sodium correction, treat the cancer"],
    ["Cardiac tamponade", "Low BP, distended neck veins, muffled heart sounds, pulsus paradoxus", "Urgent pericardiocentesis"],
    ["Hyperviscosity / leukostasis", "Headache, blurred vision, breathlessness, confusion with very high white count or paraprotein", "Hydration, cytoreduction or plasmapheresis; avoid transfusion until counts fall"],
    ["Infusion/hypersensitivity reaction", "Flushing, rigors, wheeze, rash, hypotension during infusion", "Stop infusion, keep line open, vital signs, call doctor; antihistamine, steroid, adrenaline 0.5 mg IM for anaphylaxis"],
    ["Major bleeding (fungating tumour, low platelets)", "Visible bleeding, shock", "Pressure, haemostatic dressings, tranexamic acid, transfusion; dark towels; palliative radiotherapy"],
  ] },
]);

export const ONC_COMMON_CANCERS_LESSON = L("common-cancers", "Common cancers: features, treatment and nursing",
  "Breast, cervical, prostate, liver, colorectal, lung and oesophageal cancers, leukaemias, lymphomas, myeloma, Kaposi sarcoma and the common childhood cancers.", 14, [
  { type: "h", text: "1 · Adult solid tumours" },
  { type: "table", head: ["Cancer", "Key risk factors", "Presentation", "Main treatment"], rows: [
    ["Breast", "Female, age, early menarche/late menopause, no breastfeeding, BRCA, obesity", "Painless lump, skin dimpling, peau d'orange, nipple retraction, axillary node", "Surgery, chemotherapy, radiotherapy, hormonal (ER+), trastuzumab (HER2+)"],
    ["Cervix", "Persistent high-risk HPV, early sex, many partners, HIV, smoking", "Post-coital, intermenstrual or postmenopausal bleeding, offensive discharge", "Early: surgery; advanced: chemoradiation + brachytherapy"],
    ["Prostate", "Age, African ancestry, family history", "Hesitancy, poor stream, nocturia; bone pain from metastases", "Surgery, radiotherapy, androgen deprivation"],
    ["Liver (HCC)", "Hepatitis B and C, aflatoxin, alcohol, cirrhosis", "Right upper pain, mass, weight loss, jaundice, ascites; raised AFP", "Resection, ablation; often palliative"],
    ["Colorectal", "Age, low fibre, red/processed meat, polyps, family history", "Change in bowel habit, rectal bleeding, iron-deficiency anaemia", "Surgery (stoma), chemotherapy, radiotherapy for rectal"],
    ["Lung", "Smoking, asbestos", "Persistent cough, haemoptysis, breathlessness, weight loss, hoarseness", "Surgery, chemoradiation, targeted/immunotherapy"],
    ["Oesophagus", "Smoking, alcohol, very hot drinks", "Progressive dysphagia (solids then liquids), weight loss", "Surgery, chemoradiation, stent for palliation"],
    ["Endometrium", "Obesity, unopposed oestrogen, nulliparity, tamoxifen", "Postmenopausal bleeding", "Hysterectomy ± radiotherapy"],
    ["Ovary", "Age, BRCA, nulliparity", "Vague bloating, early fullness, pelvic mass; CA-125", "Surgery and chemotherapy"],
  ] },
  { type: "h", text: "2 · Blood cancers" },
  { type: "table", head: ["Cancer", "Features", "Notes"], rows: [
    ["Acute leukaemia (ALL, AML)", "Pallor, fever/infections, bruising and bleeding, bone pain, nodes, hepatosplenomegaly", "ALL is the commonest childhood cancer; diagnosis by blood film and marrow; TLS risk"],
    ["Chronic myeloid leukaemia", "Very high WCC, massive spleen, Philadelphia chromosome", "Daily oral imatinib"],
    ["Hodgkin lymphoma", "Painless rubbery neck nodes, fever, night sweats, weight loss; Reed–Sternberg cells", "Highly curable (ABVD)"],
    ["Non-Hodgkin / Burkitt lymphoma", "Burkitt: rapidly growing jaw or abdominal mass in a child (EBV, malaria belt)", "Very chemo-sensitive; very high TLS risk"],
    ["Multiple myeloma", "Bone pain, anaemia, kidney failure, high calcium in older adults", "Paraprotein on electrophoresis; lytic lesions"],
  ] },
  { type: "h", text: "3 · Childhood cancers to recognise early" },
  { type: "list", items: [
    "**Retinoblastoma**: white pupil reflex (leukocoria), squint — refer urgently",
    "**Wilms tumour**: painless abdominal mass not crossing the midline in a 2–5 year old — **do not palpate repeatedly**",
    "**Burkitt lymphoma**: jaw or abdominal swelling that grows within days",
    "**Leukaemia**: pallor, bruising, fever, bone pain",
    "Support the family: honest information, play, schooling, nutrition and financial/social help",
  ] },
  { type: "h", text: "4 · HIV-associated cancers" },
  { type: "list", items: [
    "AIDS-defining: **Kaposi sarcoma**, **non-Hodgkin lymphoma**, **invasive cervical cancer**",
    "Kaposi sarcoma: purple patches or nodules on skin, mouth, gut; ART is the cornerstone, plus chemotherapy",
    "Women living with HIV need more frequent cervical screening (from age 25)",
  ] },
]);

export const ONC_PALLIATIVE_LESSON = L("pain-palliative-care", "Cancer pain, palliative and end-of-life care",
  "WHO principles of cancer pain control, opioids and their side effects, adjuvants, symptom control, syringe drivers, care in the last days, communication, bereavement and caring for yourself.", 14, [
  { type: "p", text: "**Palliative care** (WHO) improves the quality of life of patients and families facing life-threatening illness by preventing and relieving suffering — **physical, psychological, social and spiritual**. It starts early, alongside treatment, and neither hastens nor postpones death." },
  { type: "h", text: "1 · Assessing pain" },
  { type: "list", items: [
    "Believe the patient; use a pain scale (0–10 numeric, faces scale for children)",
    "Site, character, timing, what helps or worsens; impact on sleep, mood and activity",
    "Types: **nociceptive** (somatic — aching, well-localised; visceral — deep, cramping) and **neuropathic** (burning, shooting, tingling)",
    "**Total pain** (Cicely Saunders): physical + emotional + social + spiritual",
  ] },
  { type: "h", text: "2 · WHO analgesic principles" },
  { type: "list", items: [
    "**By the mouth** where possible",
    "**By the clock** — regular doses for constant pain, not 'as needed' only",
    "**By the ladder** — step 1 non-opioid; step 2 weak opioid (codeine, tramadol); step 3 strong opioid (morphine) ± non-opioid ± adjuvant",
    "**For the individual** — titrate to effect; no ceiling dose for morphine",
    "**Attention to detail** — written plan, review often",
  ] },
  { type: "h", text: "3 · Using morphine" },
  { type: "table", head: ["Point", "Practice"], rows: [
    ["Starting", "Oral immediate-release morphine every 4 hours (e.g. 2.5–5 mg in opioid-naive adults), adjusted to response"],
    ["Breakthrough dose", "About 1/6 (1/10–1/6) of the total 24-hour dose, as needed"],
    ["Titration", "Add up regular plus breakthrough doses daily to set the new regular dose"],
    ["Converting", "Oral to subcutaneous morphine: give **half** the oral dose SC"],
    ["Always prescribe", "A regular **laxative**; an antiemetic for the first days"],
    ["Toxicity signs", "Drowsiness, pinpoint pupils, myoclonic jerks, hallucinations, slow breathing (< 8/min)"],
    ["Antidote", "**Naloxone**, small titrated doses to restore breathing without removing all analgesia"],
  ] },
  { type: "tip", text: "Families often fear addiction or that morphine 'kills'. Explain that correctly titrated morphine for cancer pain rarely causes addiction and does not shorten life; uncontrolled pain causes real harm." },
  { type: "h", text: "4 · Adjuvant analgesics" },
  { type: "key", items: [
    ["Neuropathic pain", "Amitriptyline, gabapentin, pregabalin"],
    ["Nerve compression, raised ICP, liver capsule pain", "Dexamethasone"],
    ["Bone pain", "NSAIDs, single-fraction radiotherapy, bisphosphonates"],
    ["Colic", "Hyoscine butylbromide"],
  ] },
  { type: "h", text: "5 · Other symptoms" },
  { type: "table", head: ["Symptom", "Management"], rows: [
    ["Breathlessness", "Sit upright, fan to face, relaxation, low-dose oral morphine, treat effusion/anaemia; oxygen only if hypoxic"],
    ["Nausea/vomiting", "Find the cause; haloperidol (chemical), metoclopramide (gastric stasis), cyclizine (raised ICP/bowel)"],
    ["Malignant wounds", "Clean gently, metronidazole gel for smell, absorbent dressings, charcoal dressings; bleeding → pressure, tranexamic acid"],
    ["Anorexia", "Small attractive meals; accept reduced intake near the end"],
    ["Delirium/agitation", "Look for pain, full bladder, constipation, drugs; calm setting; haloperidol or midazolam as prescribed"],
  ] },
  { type: "h", text: "6 · Syringe driver" },
  { type: "list", items: [
    "Continuous **subcutaneous** infusion over 24 hours when the patient cannot swallow or absorb drugs",
    "Common drugs: morphine, midazolam, haloperidol, hyoscine butylbromide, metoclopramide",
    "Check the site, rate, volume remaining and the patient's comfort at least 4-hourly; label clearly",
  ] },
  { type: "h", text: "7 · The last days of life" },
  { type: "list", items: [
    "Signs: increasing sleepiness, little intake, cool mottled peripheries, changed breathing (Cheyne–Stokes, noisy secretions), falling urine output",
    "Stop unnecessary drugs and observations; prescribe anticipatory medicines (pain, agitation, secretions, nausea, breathlessness)",
    "Mouth care and lip balm; turning and pressure care for comfort; keep the patient clean and dignified",
    "Noisy secretions: reposition, explain to family, hyoscine — avoid deep suction",
    "Respect religious and cultural wishes; allow family presence and prayers",
  ] },
  { type: "h", text: "8 · Communication, ethics and bereavement" },
  { type: "list", items: [
    "Answer 'Am I dying?' by exploring what the patient understands and fears — avoid false reassurance",
    "Discuss goals of care, advance wishes, preferred place of death and DNACPR decisions early",
    "Grief (Kübler-Ross): denial, anger, bargaining, depression, acceptance — not always in order",
    "Offer bereavement support; recognise complicated grief",
    "Staff self-care: debriefs, peer support, breaks, reflection — prevents compassion fatigue and burnout",
  ] },
]);

export const ONC_LEARNING_MODULES = [
  {
    id: "onc-core", featured: true, title: "Oncology Explained", icon: "🎗️",
    description: "Cancer biology, prevention and diagnosis, chemotherapy and safe handling, radiotherapy and other treatments, side effects, emergencies, common cancers and palliative care.",
    lessons: [ONC_BASICS_LESSON, ONC_EMERGENCIES_LESSON, ONC_SCREENING_LESSON, ONC_CHEMO_LESSON, ONC_SAFE_HANDLING_LESSON, ONC_OTHER_TREATMENTS_LESSON, ONC_SIDE_EFFECTS_LESSON, ONC_COMMON_CANCERS_LESSON, ONC_PALLIATIVE_LESSON],
  },
  ONC_ILLUSTRATED_MODULE,
  ONC_ILLUSTRATED2_MODULE,
  ONC_DEPTH_MODULE,
  ONC_NOTES_MODULE,
  {
    id: "onc-related", title: "Related Nursing Lessons", icon: "🩺",
    description: "Lessons from the wider app that oncology nurses need: sepsis, anaphylaxis, blood and transfusion, nutrition, ethics and the nursing process.",
    lessons: [SEPSIS_LESSON, ANAPHYLAXIS_LESSON, HAEM_LESSON, SURG_NUTRITION_LESSON, ETHICS_LEGAL_LESSON, NURSING_PROCESS_LESSON],
  },
];
