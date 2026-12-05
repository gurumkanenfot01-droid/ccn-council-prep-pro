// Thyroid disease: anatomy and physiology, toxic goitre, non-toxic goitre and thyroid carcinoma,
// explained from the three JUTH surgery lectures (Prof A. Z. Sule).
export const THYROID_LESSON = {
  id: "thyroid-goitre-carcinoma-explained",
  title: "Thyroid gland: toxic goitre, non-toxic goitre and carcinoma explained",
  summary: "Thyroid anatomy and hormone control, classification of goitre, hyperthyroidism and its treatment, thyroidectomy complications and thyroid storm, simple and retrosternal goitre, and the types and treatment of thyroid cancer.",
  minutes: 26,
  blocks: [
    { type: "p", text: "This combines three lectures that share the same anatomy and physiology introduction. Each line is followed by **what it means in simple words** and **what the nurse does**, especially after thyroidectomy." },
    { type: "key", items: [["Graves' disease", "75% of hyperthyroidism"], ["Papillary cancer", "commonest (≈ 85%)"], ["Anaplastic cancer", "worst; survival > 6 months unusual"], ["Lugol's iodine", "10 – 15 days before surgery"], ["Free T3/T4", "only ~2% of hormone"]] },

    { type: "h", text: "1 · Anatomy" },
    { type: "explain", line: "The thyroid lies low in the midline of the anterior neck: two lobes joined by an isthmus over the upper tracheal rings, inside the pretracheal fascia; sometimes a pyramidal lobe extends towards the hyoid.", simple: "Because it is attached to the trachea by fascia, **a thyroid swelling moves up when the patient swallows**. This is how you tell it from other neck lumps." },
    { type: "image", src: "/learning/thyroid-anatomy.jpg", caption: "The thyroid and its relations (from the lecture). Note the recurrent laryngeal nerves running behind the gland: they can be damaged in surgery." },
    { type: "explain", line: "Relations: strap muscles and sternocleidomastoid in front; parathyroid glands and carotid sheath behind. Lymphatic drainage includes the Delphian (pre-laryngeal) node.", simple: "The **parathyroid glands** (which control calcium) and the **recurrent laryngeal nerves** (which move the vocal cords) sit right behind the thyroid. Both can be injured during thyroidectomy." },

    { type: "h", text: "2 · Physiology" },
    { type: "steps", items: ["**Trapping** of iodine from the blood.", "**Oxidation** and binding to tyrosine in thyroglobulin (iodotyrosines).", "**Coupling** of iodotyrosines to form T3 and T4.", "**Release** by hydrolysis of thyroglobulin."] },
    { type: "explain", line: "T3 and T4 are bound to TBG and pre-albumin; only about 2% is free. Control: hypothalamus (TRH) → pituitary (TSH) → thyroid; high T3/T4 switch TSH off (negative feedback).", simple: "TSH is like the accelerator; T3/T4 are the brake signal. In **hyperthyroidism TSH is low** (the brain tries to slow the gland); in **primary hypothyroidism TSH is high**." },
    { type: "table", head: ["Non-toxic", "Toxic", "Neoplastic", "Thyroiditis"], rows: [
      ["Diffuse, multinodular, solitary, recurrent", "Diffuse (Graves'), multinodular, solitary (toxic adenoma), recurrent", "Primary, secondary (metastatic)", "Suppurative, Hashimoto's, Riedel's, de Quervain's"],
    ] },

    { type: "h", text: "3 · Toxic goitre (hyperthyroidism)" },
    { type: "explain", line: "Hyperthyroidism is over-activity of the thyroid with increased T3 and T4. Causes: Graves' disease (75%; antibodies to the TSH receptor), toxic multinodular goitre (Plummer's, 25%), toxic adenoma (1%); others: iodine-induced (Jod-Basedow), TSH- or HCG-secreting tumours, factitious, T3 toxicosis.", simple: "In **Graves'** the immune system makes an antibody that switches on the thyroid like TSH does, so the gland keeps working flat out." },
    { type: "explain", line: "Features: weight loss with good appetite, heat intolerance, sweating, tremor, nervousness, emotional lability, palpitations, diarrhoea, menorrhagia, hair loss, muscle wasting, exophthalmos, pretibial myxoedema, vitiligo; symmetrical goitre with thrill and bruit.", simple: "Everything is **speeded up**. Eye signs: lid retraction, lid lag, proptosis (bulging eyes), eyelid oedema, conjunctival congestion, ophthalmoplegia." },
    { type: "image", src: "/learning/thyrotoxicosis-findings.jpg", caption: "How often each feature occurs in thyrotoxicosis (from the lecture): tachycardia and nervousness are almost always present." },
    { type: "explain", line: "Toxic multinodular goitre differs: later onset, slight eye signs, frequent arrhythmias and heart failure, may displace the trachea.", simple: "Older patients often present with **atrial fibrillation or heart failure** rather than the classic eye signs." },
    { type: "explain", line: "Labs: raised T3/T4, suppressed TSH, raised radioiodine uptake; TSI raised. Differentials: anxiety (normal sleeping pulse, clammy palms, normal tests), phaeochromocytoma, myasthenia, menopause.", simple: "High hormone levels with a **low TSH** confirm hyperthyroidism. Anxiety can look similar, but the sleeping pulse and thyroid tests are normal." },
    { type: "table", head: ["Treatment", "Details", "Notes"], rows: [
      ["Antithyroid drugs", "Carbimazole 15–60 mg/day, methimazole, propylthiouracil; propranolol for symptoms", "For small goitres, recurrence after surgery, preparation for surgery. Remission ~18 months. Side effects: fever, rash, **agranulocytosis**"],
      ["Radioactive iodine", "Oral drink once euthyroid", "Over 40s, poor surgical risk, recurrence. **Not in children or pregnancy**. High risk of later hypothyroidism"],
      ["Surgery (subtotal/total thyroidectomy)", "After antithyroid drugs 4–6 weeks, Lugol's iodine 10–15 days, propranolol", "Large or multinodular goitre, suspected cancer, eye disease, pregnancy, children, wish to conceive soon"],
    ] },
    { type: "warn", text: "**Agranulocytosis on carbimazole:** a sore throat, mouth ulcers or fever means stop the drug and check the white cell count urgently. Teach every patient this." },

    { type: "h", text: "4 · After thyroidectomy: complications" },
    { type: "table", head: ["Complication", "Signs", "Action"], rows: [
      ["Reactionary haemorrhage / haematoma", "Neck swelling, tight dressing, **stridor, breathing difficulty** (first 24 h)", "**Emergency:** open the skin and muscle sutures at the bedside (clip removers/stitch cutter kept at bedside) and call the surgeon"],
      ["Recurrent laryngeal nerve injury", "One side: hoarseness. Both sides: stridor and airway obstruction", "Check voice after surgery; bilateral needs re-intubation/tracheostomy"],
      ["External branch of superior laryngeal nerve", "Weak voice, cannot reach high notes", "Expectant"],
      ["Hypoparathyroidism (low calcium)", "Tingling around mouth and fingers, **Chvostek's** and **Trousseau's** signs, tetany (day 2–5)", "IV calcium gluconate 10 ml of 10%; oral calcium and vitamin D"],
      ["Thyroid storm (crisis)", "High fever, tachycardia, restlessness, delirium, sweating", "Cooling, sedation, IV fluids, β-blocker, antithyroid drug, Lugol's iodine, steroids"],
      ["Others", "Laryngeal oedema, tracheomalacia (tracheal collapse), pneumothorax, wound infection, Horner's syndrome, hypothyroidism, recurrence", "Monitor airway and voice"],
    ] },
    { type: "image", src: "/learning/trousseau-sign.jpg", caption: "Trousseau's sign (from the lecture): inflating a BP cuff on the arm produces carpal spasm when calcium is low." },
    { type: "explain", line: "Low calcium after thyroidectomy shows as Chvostek's and Trousseau's signs.", simple: "**Chvostek's sign:** tapping the facial nerve in front of the ear makes the face twitch. **Trousseau's sign:** a BP cuff above systolic for 3 minutes makes the wrist and fingers spasm.", nurse: "After thyroidectomy: sit the patient up (semi-Fowler's), support the head and neck, keep **suction, oxygen, tracheostomy set, calcium gluconate and suture/clip removers at the bedside**; check airway, voice, wound and calcium; ask the patient to speak every hour at first." },

    { type: "h", text: "5 · Non-toxic (simple) goitre" },
    { type: "explain", line: "An enlarged thyroid without toxicity. Physiological at puberty, pregnancy and menopause. Pathological: iodine deficiency (< 100 µg/day; endemic goitre), goitrogens (cassava, soya, fluoride excess, drugs such as iodides, thiocyanates, PAS, over-treatment with antithyroid drugs), and genetic enzyme defects (e.g. Pendred syndrome with deafness).", simple: "Without iodine the thyroid cannot make enough hormone; TSH rises and makes the gland grow to try harder. **Iodised salt** prevents this." },
    { type: "explain", line: "Natural history: TSH-driven diffuse hyperplasia (parenchymatous goitre) → colloid goitre if iodine becomes available → if not corrected, nodules with haemorrhage, new follicles and cysts → multinodular goitre.", simple: "Early (diffuse) goitre can shrink with thyroxine; the **nodular stage is irreversible**." },
    { type: "explain", line: "Clinically: euthyroid, smooth firm painless nodules that move on swallowing. A painful nodule or sudden growth usually means haemorrhage into a nodule, but raises suspicion of cancer.", simple: "Tests: thyroid function, thyroid antibodies, neck and thoracic inlet X-ray (tracheal deviation, calcification)." },
    { type: "list", items: [
      "**Complications:** tracheal compression (especially retrosternal goitre, sudden with haemorrhage), secondary thyrotoxicosis (30% of nodular goitres), carcinoma (usually follicular, rare).",
      "**Treatment:** prevention with iodised salt; thyroxine 0.15–0.2 mg/day for early hyperplastic goitre; surgery (subtotal/total thyroidectomy) for cosmetic reasons, pressure symptoms or a suspicious dominant nodule.",
      "**Solitary nodule:** 15% are malignant and 30–40% follicular adenomas: investigate with TFTs, antibodies, ultrasound, isotope scan, **FNAC**, laryngoscopy; treat by lobectomy if suspicious.",
      "**Retrosternal goitre:** in short-necked people; breathlessness (especially at night), cough, stridor (often misdiagnosed as asthma), dysphagia, distended neck veins. Medical treatment is **contraindicated** (can enlarge it); surgery is the treatment.",
    ] },

    { type: "h", text: "6 · Thyroid carcinoma" },
    { type: "explain", line: "Primary: papillary, follicular, Hürthle cell, medullary, anaplastic, sarcoma, lymphoma. Secondary from breast, lung, kidney, melanoma, larynx, oesophagus. Predisposing: long-standing multinodular goitre, radiation to the young thyroid, genetics (medullary).", simple: "Most thyroid cancers start in the gland itself; secondary deposits from other cancers are rare." },
    { type: "table", head: ["Type", "Who", "Spread", "Key facts", "Treatment / outlook"], rows: [
      ["Papillary (~85%)", "Young adults", "Lymphatics (neck nodes, Delphian)", "Psammoma bodies; slow; TSH-stimulated", "Total thyroidectomy, node clearance, thyroxine suppression, radioiodine. **Best outlook**"],
      ["Follicular (~10%)", "Middle-aged women", "**Blood** (bone, lung); ~50% present with metastases", "Hard to tell from adenoma on cytology; takes up radioiodine", "Total thyroidectomy, radioiodine"],
      ["Hürthle cell", "Variant of follicular", "Lymph nodes more often", "Does **not** take up radioiodine", "Worse than papillary"],
      ["Medullary (~7%)", "Any age; 25% familial (MEN with phaeochromocytoma, parathyroid adenoma)", "Lymphatics", "From C cells; high **calcitonin**; amyloid", "Surgery with node clearance; radioiodine does not help"],
      ["Anaplastic (~1%)", "Women over 60", "Direct invasion: airway, oesophagus, nerves", "Very rapid; hard fixed mass", "Rarely resectable; radiotherapy for relief. Survival > 6 months unusual"],
    ] },
    { type: "explain", line: "Presentation: a lateral neck lymph node, a solitary nodule, a clinically malignant hard irregular fixed gland, or distant (bone) metastasis. Diagnosis: FNAC; isotope scan (cold nodules ~20% malignant, hot rarely); ultrasound; CT/MRI for extent.", simple: "A **cold** nodule does not take up the isotope (non-functioning) and is more likely to be cancer than a **hot** one." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Classify goitre.", "Non-toxic (diffuse, multinodular, solitary, recurrent), toxic (Graves' diffuse, toxic multinodular, toxic adenoma, recurrent), neoplastic (primary, secondary), thyroiditis (suppurative, Hashimoto's, Riedel's, de Quervain's)."],
      ["List the clinical features of Graves' disease.", "Weight loss with increased appetite, heat intolerance, sweating, tremor, nervousness, palpitations/tachycardia, diarrhoea, menstrual changes, muscle wasting, exophthalmos and other eye signs, pretibial myxoedema, symmetrical goitre with bruit."],
      ["How is a thyrotoxic patient prepared for thyroidectomy?", "Antithyroid drugs (carbimazole) for 4–6 weeks to make them euthyroid, propranolol for symptoms, and Lugol's iodine for 10–15 days before surgery to reduce vascularity."],
      ["List the complications of thyroidectomy and the nursing care.", "Haemorrhage/haematoma with airway obstruction, recurrent laryngeal nerve injury, hypoparathyroidism (tetany), thyroid storm, laryngeal oedema, tracheomalacia, infection, hypothyroidism. Care: semi-Fowler's position, airway and voice checks, suction/oxygen/tracheostomy set and clip removers at bedside, calcium monitoring and calcium gluconate ready, wound observation."],
      ["What is thyroid storm and how is it treated?", "A life-threatening surge of thyroid hormone (fever, tachycardia, restlessness, delirium, sweating). Treatment: cooling, IV fluids, sedation, β-blocker, antithyroid drugs, Lugol's iodine, steroids."],
      ["State three causes of simple goitre.", "Iodine deficiency, goitrogens (cassava, soya, drugs), genetic enzyme defects (dyshormonogenesis); physiological at puberty and pregnancy."],
      ["Compare papillary and follicular carcinoma.", "Papillary: commonest, young adults, lymphatic spread, psammoma bodies, best prognosis. Follicular: middle-aged women, blood-borne spread to bone and lung, takes up radioiodine, worse prognosis than papillary."],
      ["Which thyroid cancer produces calcitonin?", "Medullary carcinoma (from parafollicular C cells), sometimes familial with MEN syndromes."],
    ] },
  ],
};
