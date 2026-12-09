// Perioperative Nursing lessons written from the class notes students sent in
// December 2026 (ENT, gynaecological and obstetric surgery, neurosurgery,
// paediatric surgery and neural tube defects, cleft lip/palate and eye,
// orthopaedics, colour coding of emergency cases, ergonomics and healthy ageing).
// Matching practice questions: supabase/seed_periop_class_notes_dec2026.sql.

export const ENT_SURGERY_LESSON = {
  id: "periop-notes-ent-surgery",
  title: "ENT surgery: ear, nose, throat and tracheostomy",
  summary: "Ear anatomy, mastoidectomy (simple, radical, modified radical), myringotomy and ear repairs, SMR and septoplasty, Caldwell-Luc, polypectomy and FESS, adenoidectomy and tonsillectomy, tracheostomy care, tumours and preparing the ENT theatre.",
  minutes: 20,
  blocks: [
    { type: "p", text: "**Otorhinolaryngology** = ear (oto), nose (rhino) and throat (laryngo). ENT theatre work shares the airway with the surgeon, so the nurse must think **airway, bleeding and nerves** in every case." },
    { type: "key", items: [["Nasal packs out", "48 h"], ["Tonsillectomy position", "Rose (neck extended)"], ["After tonsillectomy", "lateral, head low"], ["Theatre", "20–24 °C, humidity 50–55%"]] },

    { type: "h", text: "1 · The ear" },
    { type: "list", items: [
      "Hearing is the **watchdog of the senses**: the last sense to go when falling asleep and the first to return.",
      "**External ear:** auricle (pinna) and an **S-shaped canal ≈ 2.5 cm** lined with wax (cerumen), which traps debris and is mildly acidic.",
      "**Eardrum (tympanic membrane):** outer skin layer, middle **fibrous** layer, inner mucous layer.",
      "**Middle ear:** air-filled; the **Eustachian tube** links it to the nasopharynx and balances pressure; it connects backwards to the mastoid air cells through the antrum.",
      "**Inner ear:** the **cochlea** (hearing) and the **labyrinth** (balance: vestibule and three semicircular canals).",
      "**Conductive** hearing loss = outer or middle ear problem; **sensorineural** = hair cells or nerve.",
    ] },

    { type: "h", text: "2 · Ear operations" },
    { type: "table", head: ["Operation", "What it does", "Key point"], rows: [
      ["Simple mastoidectomy", "Removes diseased mastoid air cells", "Middle ear untouched, so hearing is kept; not for cholesteatoma"],
      ["Radical mastoidectomy", "Mastoid, middle ear and canal made into one cavity", "All ossicles out except the **stapes footplate**; life-long cavity cleaning"],
      ["Modified radical", "Removes disease, keeps or rebuilds hearing", "For unsafe CSOM with attic cholesteatoma"],
      ["Myringotomy", "Incision of the drum (posteroinferior) to drain fluid", "± grommet; cotton plug in the ear afterwards"],
      ["Myringoplasty / ossiculoplasty / tympanoplasty", "Repair of the drum / of the ossicles / of the whole hearing mechanism", "Tympanomastoidectomy = tympanoplasty + mastoid clearance"],
    ] },
    { type: "list", items: [
      "**Macewen's triangle** is the surface marking of the mastoid antrum (≈ 1.5 cm deep).",
      "**Position:** supine, operative ear up on a head ring, the other ear padded.",
      "**Instruments:** Mollison's self-retaining retractor, mastoid gouges and hammer, drill and burrs, facial nerve protector, fine suction, gelfoam and bone wax.",
      "**Sinus plate bleed** → gelfoam under pressure. **Dural (tegmen) tear with CSF leak** → pack, head up, lower CSF pressure, antibiotics.",
    ] },
    { type: "warn", text: "Facial palsy present **as soon as the patient wakes** suggests nerve injury and needs **urgent decompression**. Palsy that appears **24–48 hours later** is usually oedema and is treated with steroids and antibiotics." },

    { type: "h", text: "3 · The nose and sinuses" },
    { type: "list", items: [
      "**SMR (submucous resection)** for a symptomatic deviated septum. Not under 18 years (use **septoplasty**, which keeps cartilage for growth), not if asymptomatic, not during an acute URTI.",
      "After SMR: antibiotics and analgesia, **packs out at 48 h**, no forceful nose blowing or straining. Watch for haematoma, abscess, perforation, adhesions and **CSF rhinorrhoea** (cribriform plate).",
      "**Caldwell-Luc:** opens the **anterior wall of the maxillary antrum** through the mouth. Not in children (unerupted permanent teeth). Injury to the **infraorbital nerve** numbs the cheek.",
      "Local infiltration: **2% lignocaine with adrenaline** — less bleeding and a longer block.",
      "**Polypectomy** (Luc's and Tilley's forceps): nothing by mouth for 3 h after local anaesthesia; antihistamines; watch for recurrence.",
      "**FESS** opens the ostiomeatal complex so the sinuses drain. Risks come from neighbours: **orbit, optic nerve, internal carotid**, CSF leak. Invasive fungal disease needs an external approach.",
    ] },

    { type: "h", text: "4 · Adenoids and tonsils" },
    { type: "list", items: [
      "**Adenoidectomy** for mouth breathing with **adenoid facies**, sleep apnoea, recurrent sinusitis or glue ear. **Not** with a cleft or short palate (nasal speech afterwards).",
      "Instruments: **Boyle-Davis (or McIvor) gag**, **St Clair-Thompson curette**. It is a blind procedure, so tissue may be left behind.",
      "**Tonsillectomy** for recurrent tonsillitis (more than 4 attacks a year), obstruction, sleep apnoea, suspected tumour. **Not** under 5 years, **not during acute tonsillitis**, not with bleeding disorders.",
      "**Rose position:** supine with a sandbag under the shoulders (neck extended).",
    ] },
    { type: "table", head: ["Bleeding after tonsillectomy", "When", "Cause"], rows: [
      ["Primary", "During surgery", "Cut vessels; controlled on the table"],
      ["Reactionary", "Within 24–48 h", "BP rises, adrenaline wears off, ligature slips"],
      ["Secondary", "About day 5–10", "Infection of the tonsil bed"],
    ] },
    { type: "tip", text: "Nurse the child in the **tonsillar position** (lateral, head low). **Frequent swallowing and a rising pulse** mean hidden bleeding. Give **cold, non-fizzy** food and drinks for 48 hours, then a lukewarm soft diet." },

    { type: "h", text: "5 · Tracheostomy" },
    { type: "list", items: [
      "An opening in the trachea, usually around the **3rd ring**, best **below the thyroid isthmus**. Neck extended with a sandbag under the shoulders.",
      "**High** tracheostomy before a planned laryngectomy; **low** in laryngeal papillomatosis (avoids seeding). **Chemical tracheostomy** = high-dose steroids for inflammatory oedema.",
      "A few drops of **4% lignocaine** into the trachea stop violent coughing as the tube goes in.",
      "**Apnoea** after opening a long-blocked airway = CO₂ wash-out; the notes advise **carbogen**.",
      "**Care:** secure tapes; suction **only while withdrawing**; **humidify** (the nose is bypassed); keep cuff pressure low; call bell, pen and paper, **spare tube and dilator** at the bedside.",
      "The patient loses speech and smell and must not swim. **Decannulate** after the tube has been blocked and tolerated for 24 hours.",
      "Complications: bleeding, surgical emphysema, pneumothorax, decannulation, tube blockage, **tracheal stenosis** (cuff pressure), fistula.",
    ] },

    { type: "h", text: "6 · Tumours and the ENT theatre" },
    { type: "list", items: [
      "**Benign:** slow, well differentiated, encapsulated, no metastasis. **Malignant:** fast, invades, metastasises.",
      "**TNM:** T = primary tumour size, N = regional nodes, M = distant metastasis.",
      "Surgery can be **curative, palliative, reconstructive or diagnostic** (biopsy).",
      "Prepare the room: damp-dust horizontal surfaces, check lights, suction, diathermy and the table; keep theatre at **20–24 °C and humidity 50–55%** (too dry = static sparks).",
    ] },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Which ossicle part is kept in a radical mastoidectomy and why?", "The stapes footplate, because it sits in the oval window; removing it would open the inner ear and cause deafness and vertigo."],
      ["List three signs of bleeding after tonsillectomy.", "Frequent swallowing, rising pulse, restlessness or pallor, vomiting of blood."],
      ["Why is a patient with a tracheostomy humidified?", "The nose normally warms and moistens air; without it secretions dry, crust and block the tube."],
    ] },
  ],
};

export const GYN_OBS_SURGERY_LESSON = {
  id: "periop-notes-gyn-obs-surgery",
  title: "Gynaecological and obstetric surgery: theatre nursing",
  summary: "Pelvic anatomy, assessment and positioning, prepping, hysteroscopy fluid safety, D&C and suction curettage, vaginal repairs and fistulas, hysterectomy and myomectomy, laparoscopy, ectopic pregnancy, cerclage, caesarean section and the main drugs.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Most gynaecological surgery is done in **lithotomy**, close to the **bladder, ureters and rectum**. The nurse protects nerves and joints, keeps the vaginal and abdominal fields separate and watches fluids and blood loss." },
    { type: "key", items: [["Hysteroscopy deficit", "report ≥ 500 ml"], ["Suction cannula", "1 mm per week"], ["Cerclage removal", "≈ 37 weeks"], ["Maternal arrest", "deliver within 5 min"]] },

    { type: "h", text: "1 · Anatomy that matters in theatre" },
    { type: "list", items: [
      "**Vulva** = external genitalia; **Bartholin's glands** at the lower vagina, **Skene's** beside the urethra.",
      "**Uterus:** perimetrium, myometrium, endometrium. **Cardinal ligaments** give the strongest support; **round ligament** → deep inguinal ring.",
      "**Adnexa** = tubes and ovaries. The **ampulla** is the commonest ectopic site. The **corpus luteum** makes progesterone.",
      "**Posterior fornix** touches the **pouch of Douglas**. The **ureter** passes under the uterine artery near the cervix — it must be identified before clamping.",
      "Blood supply: **internal iliac** branches plus **ovarian arteries** from the aorta.",
    ] },

    { type: "h", text: "2 · Assessment, positioning and prepping" },
    { type: "list", items: [
      "Assess in private with open questions; take menstrual, obstetric (G, T, P, A, L) and medication history; screen gently for **intimate partner violence**.",
      "**Lithotomy:** enough helpers, **raise and lower both legs together**, padded stirrups (peroneal nerve).",
      "Arms on boards **< 90°, palms up**; if tucked, pad the elbows and tuck the sheet **under the patient**.",
      "Long **steep Trendelenburg** reduces lung compliance and FRC.",
      "**Prep the abdomen first, then the vagina**, with **separate trays**; remove clots and blood first.",
      "Instruments that touch the cervix and vagina in an abdominal hysterectomy go into a **discard basin**.",
    ] },

    { type: "h", text: "3 · Procedures" },
    { type: "table", head: ["Procedure", "Nursing points"], rows: [
      ["D&C", "Uterine sound, Hegar dilators, curettes; fractional curettage keeps endocervical and endometrial specimens separate"],
      ["Suction curettage", "Laminaria to dilate; cannula **1 mm per week of pregnancy**; treatment of choice for **molar pregnancy**; oxytocics ready"],
      ["Hysteroscopy", "Measure fluid in and out; deficit **≥ 500 ml** → tell the surgeon and anaesthetist (**hyponatraemia**); rinse dextran off at once"],
      ["Anterior / posterior repair", "Cystocele (bladder) / rectocele (rectum); fresh gloves after a rectal examination"],
      ["Fistula repair", "Vesicovaginal, urethrovaginal, rectovaginal; layers closed in different directions; fill the bladder to test for leaks"],
      ["Marsupialisation", "Bartholin's cyst opened and edges sutured to make a pouch"],
      ["Hysterectomy (TAH, vaginal, LAVH, robotic)", "Catheter, separate preps, ureter care; vasopressin (Pitressin) reduces bleeding"],
      ["Myomectomy", "Keeps fertility; Lupron beforehand may shrink fibroids"],
      ["Radical (Wertheim) hysterectomy / exenteration", "Cancer surgery; measure blood loss carefully (weigh packs)"],
    ] },

    { type: "h", text: "4 · Laparoscopy and ectopic pregnancy" },
    { type: "list", items: [
      "Veress needle test: **blood** = vessel, **bowel contents/foul gas** = bowel, **nothing** = free in the peritoneum.",
      "**CO₂** is used because it is non-flammable and rapidly absorbed. Watch for **subcutaneous emphysema**, hypercarbia and (rarely) gas embolism.",
      "**Chromotubation** (methylene blue) checks tubal patency.",
      "**Ruptured ectopic:** severe pain, tachycardia, hypotension, **shoulder-tip pain** (blood under the diaphragm). Emergency surgery; **methotrexate** may be used for unruptured cases, then weekly hCG.",
      "**Tubal ligation:** bipolar coagulation of **at least 3 cm**, clips or bands; Pomeroy gives a specimen.",
    ] },

    { type: "h", text: "5 · Obstetric surgery" },
    { type: "list", items: [
      "Pregnant patient: **wedge under the right hip** (left uterine displacement) to relieve aortocaval compression; monitor the fetal heart.",
      "**Cerclage** for an incompetent cervix: Shirodkar (buried at the internal os) or McDonald (not buried); removed at about **37 weeks**.",
      "**Caesarean section:** under general anaesthesia, prep and drape **before induction** so the baby is delivered quickly; oxytocin after delivery; counts before closing the uterus.",
      "If the first count was skipped in an emergency, **X-ray before the patient leaves theatre** and document why.",
      "**Maternal cardiac arrest:** displace the uterus, paddles **one rib space higher**, deliver within **5 minutes**.",
      "**Amniotic fluid embolism:** sudden breathlessness, hypotension, collapse and bleeding — call for help, oxygen, CPR with left tilt, fluids and blood.",
    ] },
    { type: "table", head: ["Drug", "Use", "Watch"], rows: [
      ["Oxytocin (Pitocin)", "Contracts the uterus", "Do not confuse with Pitressin"],
      ["Methylergonovine", "Postpartum bleeding", "Raises BP; caution in heart disease"],
      ["Magnesium sulphate", "Eclampsia, tocolysis", "**Knee reflexes**; antidote **calcium gluconate**"],
      ["Terbutaline, ritodrine", "Tocolytics (relax the uterus)", "Tachycardia, low potassium"],
      ["Methotrexate", "Ectopic, molar pregnancy", "Mouth care, follow hCG"],
      ["Vasopressin (Pitressin)", "Reduces uterine bleeding", "Verify the dilution"],
    ] },
    { type: "tip", text: "After a miscarriage, say **\"I am sorry for your loss\"**. Avoid phrases like \"you can have others\" or \"I know how you feel\"." },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Why is fluid measured during hysteroscopy?", "Distension fluid can be absorbed, causing fluid overload and hyponatraemia; a deficit of 500 ml or more must be reported."],
      ["Why is the abdomen prepped before the vagina?", "The vagina is not sterile; prepping it first, or with the same tray, would carry organisms to the abdominal incision."],
      ["State two signs of magnesium toxicity and the antidote.", "Loss of knee reflexes and reduced breathing; calcium gluconate."],
    ] },
  ],
};

export const NEURO_LESSON = {
  id: "periop-notes-neuro-investigations-theatre",
  title: "Neurosurgery: investigations and the neuro theatre",
  summary: "Clinical neurological examination, CT, MRI, PET, EEG, EMG and nerve conduction, lumbar puncture, angiography and the nurse's preparation role; integrated, digital and hybrid operating rooms; behaviour in the neuro theatre.",
  minutes: 12,
  blocks: [
    { type: "p", text: "Many neurological conditions look alike, so the team combines **examination** with **special tests**. The nurse prepares the patient safely and records a **baseline**." },
    { type: "h", text: "1 · Investigations" },
    { type: "table", head: ["Test", "Shows / used for", "Nurse's preparation"], rows: [
      ["Clinical examination", "Consciousness, cranial nerves, motor, sensory, reflexes (Babinski = pathological)", "Baseline GCS before any test"],
      ["CT", "Fast; bleeds, fractures, stroke — best in emergencies", "Contrast allergy, renal function if contrast used"],
      ["MRI", "Soft-tissue detail: spinal cord, tumours, MS", "Screen for **metal, pacemaker, claustrophobia**"],
      ["PET", "Brain **metabolism**: epilepsy, tumours, dementia", "Explain the procedure"],
      ["EEG", "Brain electrical activity: epilepsy, coma, brain death", "**Wash hair, no caffeine**, stay awake if asked"],
      ["EMG / nerve conduction", "Muscle and nerve function: neuropathy, **carpal tunnel**", "Explain mild discomfort"],
      ["Lumbar puncture", "CSF: meningitis, SAH, MS", "Consent; avoid if a mass raises ICP; **lie flat** afterwards"],
      ["Cerebral angiography", "Aneurysm, AVM, stroke", "Consent, fasting, contrast allergy, renal function; lie flat, check the puncture site"],
      ["Neuropsychological tests", "Memory, language, attention", "Quiet setting"],
    ] },
    { type: "h", text: "2 · The neurosurgical operating room" },
    { type: "list", items: [
      "Typical equipment: **operating microscope, C-arm, intraoperative CT/MRI**, anaesthetic machine, navigation.",
      "**Integrated OR:** many devices (video, lights, imaging) controlled from one console.",
      "**Digital OR:** a central hub for images, video and data linked to the hospital IT system — replaces the old light box.",
      "**Hybrid OR:** large imaging (CT, MRI, C-arm) **inside the theatre**, so the patient is scanned during surgery **without being moved**. Two- or three-room set-ups mean moving the patient, which can affect navigation accuracy.",
      "Routine: building and equipment maintenance, cleaning, sterilisation, and stock control so consumables never run out.",
    ] },
    { type: "warn", text: "Disruptive behaviour in theatre includes lateness, yelling, laughing at the wrong time, contaminating the sterile field, moving about haphazardly and **sharing the patient's identity or procedure without permission**." },
    { type: "p", text: "Remember **primary** brain injury (at impact) and **secondary** injury (hypoxia, hypotension, swelling, raised ICP) — secondary injury is preventable, which is why speed matters." },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Name two safety checks before MRI.", "Metal implants or objects and pacemakers; also claustrophobia and pregnancy."],
      ["What is a hybrid operating room?", "A theatre with large imaging equipment so scans can be done during surgery without moving the patient."],
    ] },
  ],
};

export const PAEDS_NTD_LESSON = {
  id: "periop-notes-paeds-ntd",
  title: "Paediatric surgery and neural tube defects",
  summary: "Congenital anomalies needing surgery, pre-, intra- and post-operative care of children, working with parents, and spina bifida and myelomeningocele from prevention to theatre and after.",
  minutes: 15,
  blocks: [
    { type: "p", text: "Children are not small adults: they **lose heat fast**, need **weight-based fluids and drugs**, and come with **parents** who must be informed and involved." },
    { type: "h", text: "1 · Congenital anomalies (about 6% of births)" },
    { type: "table", head: ["System", "Examples"], rows: [
      ["Gut", "Cleft lip/palate, atresias, malrotation, Hirschsprung's disease, anorectal malformation, omphalocele/gastroschisis"],
      ["Urogenital", "Hypospadias, posterior urethral valves, PUJ obstruction, imperforate hymen"],
      ["CNS", "Hydrocephalus, encephalocele, spina bifida, tethered cord"],
      ["Heart and chest", "ASD, VSD, PDA, tetralogy of Fallot, tracheo-oesophageal fistula, diaphragmatic hernia"],
      ["Limbs and face", "Club foot, polydactyly, syndactyly, torticollis, scoliosis"],
    ] },
    { type: "h", text: "2 · Peri-operative care of children" },
    { type: "list", items: [
      "**Before:** resuscitate, correct fluids and electrolytes, check haemoglobin, NG tube and catheter if needed, **vitamin K**, antibiotics, nutrition, fasting.",
      "**Temperature:** radiant heaters, incubators, warm blankets, **fluid warmers**.",
      "**During:** anaesthesia monitoring, fluids and calories, warmth, pain control, wound care.",
      "**After:** sepsis control, wound and stoma care, fluids, pain assessment, warmth, psychological care, monitoring.",
      "**Five Steps to Safer Surgery:** briefing, sign in, time out, sign out, debriefing.",
    ] },
    { type: "tip", text: "**Treat the child, satisfy the parents.** Explain the process, listen for anxiety, encourage questions, be honest, keep confidentiality and use language they understand." },

    { type: "h", text: "3 · Neural tube defects" },
    { type: "list", items: [
      "The neural tube forms and closes on **days 17–28** after conception.",
      "Commonest: **anencephaly** and **spina bifida**. Encephalocele = brain through a skull defect.",
      "**Spina bifida occulta:** closed, skin intact, lumbosacral. **Meningocele:** meninges only. **Myelomeningocele:** cord and meninges in the sac (commonest open form).",
      "Risks: **lack of folate**, valproate and carbamazepine, diabetes, obesity, overheating/fever, genetics.",
      "Prevention: **folic acid 400 micrograms daily** for women of child-bearing age (higher dose after an affected pregnancy, on medical advice).",
      "Prenatal diagnosis: **raised AFP** at 16–18 weeks, ultrasound, amniocentesis. Fetal surgery may be offered at 19–26 weeks.",
    ] },
    { type: "h", text: "4 · Myelomeningocele repair" },
    { type: "list", items: [
      "Repair within **48 hours** — not beyond **72 hours** (risk of ventriculitis about 37%).",
      "Before surgery: protect the sac (prone or side-lying, sterile moist dressing, donut ring).",
      "In theatre: general anaesthesia, then **prone on firm chest rolls**, pressure points padded, **mild head-down** (less CSF loss and pneumocephalus), strict warming.",
      "Prep the skin with povidone iodine **but not the placode** — clean the placode with **saline**.",
      "The surgeon frees the placode, removes skin remnants, **cuts the filum terminale** (prevents tethering), rebuilds the neural tube, dura, fascia and skin.",
      "After: **prone with hips slightly higher than the head**, plastic drape between the anus and the wound, dressing every 48 h, IV antibiotics, watch for **CSF leak and hydrocephalus**.",
    ] },
    { type: "warn", text: "**Assume latex allergy** in every child with spina bifida — use latex-free gloves, catheters and equipment." },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Why must the placode not be painted with povidone iodine?", "Antiseptic damages the delicate neural tissue; it is cleaned with saline instead."],
      ["Give the folic acid dose for preventing neural tube defects.", "400 micrograms daily, started before conception."],
      ["What is the commonest complication after myelomeningocele repair?", "Wound breakdown, usually from CSF leak."],
    ] },
  ],
};

export const CLEFT_EYE_LESSON = {
  id: "periop-notes-cleft-eye",
  title: "Cleft lip and palate, dental anomalies and common eye disorders",
  summary: "Hypodontia and hyperdontia, cleft classification and timing of repair, repair techniques, feeding and nursing care; congenital, infective, traumatic, neoplastic, metabolic and degenerative eye disorders including glaucoma.",
  minutes: 12,
  blocks: [
    { type: "h", text: "1 · Dental anomalies" },
    { type: "table", head: ["Term", "Meaning"], rows: [
      ["Anodontia", "No teeth"], ["Hypodontia", "1–6 teeth missing"], ["Oligodontia", "6 or more missing"], ["Hyperdontia", "Extra (supernumerary) teeth — often extracted"],
    ] },
    { type: "h", text: "2 · Cleft lip and palate" },
    { type: "list", items: [
      "About **1 in 1000 births**; second commonest congenital deformity after club foot.",
      "Problems: feeding, speech, hearing (ear infections), teeth, facial growth, appearance and emotions.",
      "**Nagpur classification:** I lip; Ia lip + alveolus; II palate; III lip + alveolus + palate.",
      "**Rule of 10** for lip repair: about 10 weeks, Hb 10 g/dl, 10 lb, WBC under 10,000.",
      "**Lip first (≈ 3 months), palate later (≈ 10–18 months)**, before speech develops.",
      "Lip techniques: **Millard rotation-advancement**, Tennison-Randall triangular flap, Noordhoff, straight-line (bilateral). Palate: Veau-Wardill-Kilner, intravelar veloplasty, **Furlow double opposing Z-plasty**.",
      "**Early complications:** airway obstruction and bleeding. **Late:** fistula, poor palate movement, small midface, velopharyngeal insufficiency.",
    ] },
    { type: "tip", text: "Feed **upright**, slowly, burp often. **Haberman or Pigeon** nipples work by **compression**, not suction. Main nursing diagnoses: imbalanced nutrition, **risk for aspiration**, impaired communication, parental anxiety, risk for infection." },
    { type: "h", text: "3 · Common eye disorders" },
    { type: "table", head: ["Group", "Examples"], rows: [
      ["Congenital", "Anophthalmia, congenital cataract, megalocornea, microcornea, **buphthalmos** (congenital glaucoma), strabismus, ptosis, ankyloblepharon"],
      ["Infective", "Ectropion (e.g. trachoma), symblepharon, dacryocystitis (watering), corneal scarring after ophthalmia neonatorum"],
      ["Trauma", "Traumatic cataract, mechanical ptosis, symblepharon after burns"],
      ["Tumour", "**Retinoblastoma** (0–5 years)"],
      ["Metabolic", "Vitamin A deficiency (**xerophthalmia**), diabetic maculopathy and cataract"],
      ["Degenerative", "Senile cataract, presbyopia, arcus senilis, macular degeneration, pinguecula, **pterygium**"],
    ] },
    { type: "list", items: [
      "**Glaucoma:** raised eye pressure damaging the optic nerve; **second cause of blindness after cataract**; commoner in Black people; managed, not cured.",
      "**Open-angle:** painless, found only on examination (the \"silent thief\"). **Angle-closure:** sudden severe eye pain, headache, vomiting — an emergency.",
      "Risk factors: family history, trauma, **steroid misuse**.",
    ] },
    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["State the rule of 10 for cleft lip repair.", "About 10 weeks of age, haemoglobin 10 g/dl, weight 10 lb and white cell count under 10,000."],
      ["Differentiate open-angle from angle-closure glaucoma.", "Open-angle is painless and gradual; angle-closure is sudden, painful and an emergency."],
    ] },
  ],
};

export const ORTHO_TERMS_LESSON = {
  id: "periop-notes-orthopaedic-terms",
  title: "Orthopaedic surgery: terms, movements and history",
  summary: "What orthopaedic surgery covers, common procedures and goals, the axial and appendicular skeleton, essential terms and abbreviations, body movements and spinal curves, and the history of orthopaedics.",
  minutes: 10,
  blocks: [
    { type: "p", text: "Orthopaedics treats the **musculoskeletal system** — bones, joints, ligaments, tendons, muscles and nerves — from casts and braces to joint replacement, arthroscopy, fracture fixation and tumour surgery." },
    { type: "key", items: [["Adult bones", "206"], ["Axial", "80"], ["Appendicular", "126"], ["Children", "≈ 270–300"]] },
    { type: "list", items: [
      "Common operations: **THR, TKR, ORIF, arthroscopy, spinal fusion**.",
      "Goals: relieve pain, restore function, correct deformity, manage fractures, prevent progression, improve stability and quality of life.",
    ] },
    { type: "h", text: "Terms" },
    { type: "table", head: ["Term", "Meaning"], rows: [
      ["Arthroplasty", "Joint reconstruction or replacement"], ["Arthroscopy", "Looking into a joint with a scope"], ["Arthrotomy", "Incision into a joint"], ["Arthrodesis", "Fusion of a joint"],
      ["Osteotomy", "Cutting a bone"], ["Debridement", "Removing dead or foreign tissue"], ["Reduction", "Restoring a fractured bone's position (open or closed)"],
      ["ORIF", "Open reduction and internal fixation (plates, screws, wires, nails)"], ["IM nail", "Nail inside the medullary canal of a long bone"],
      ["External fixator / LRS", "Frame outside the skin; LRS lengthens and corrects deformity"], ["AVN", "Bone death from lost blood supply"], ["Subluxation", "Partial dislocation"],
      ["Bursitis", "Inflamed bursa"], ["Meniscus", "Cushioning cartilage in the knee"], ["Carpal tunnel", "Median nerve compression at the wrist"], ["Discectomy", "Removing herniated disc material"],
    ] },
    { type: "list", items: [
      "**Weight bearing:** NWB (none), TTWB (toe-touch), PWB (partial), WBAT (as tolerated). **AROM** active, **PROM** passive range of motion.",
      "**Movements:** abduction (away from midline), adduction (toward), flexion (angle smaller), extension (angle larger), supination (palm up), pronation (palm down), circumduction (all in sequence).",
      "**Curves:** kyphosis (thoracic hump), lordosis (lumbar swayback), scoliosis (sideways).",
    ] },
    { type: "h", text: "History in one minute" },
    { type: "list", items: [
      "Egyptians used splints and crutches; **Hippocrates** set out fracture and dislocation principles; **Galen** described skeletal anatomy and named scoliosis.",
      "**Nicolas Andry (1741)** coined \"orthopaedics\" (= **straight child**); his crooked tree tied to a stake is the symbol of orthopaedics.",
      "**Hugh Owen Thomas** — father of British orthopaedics, the **Thomas splint**. Antisepsis (Lister), anaesthesia and X-rays made modern bone surgery possible.",
    ] },
  ],
};

export const COLOUR_CODING_LESSON = {
  id: "periop-notes-colour-coding",
  title: "Colour coding of emergency surgery and humour in theatre",
  summary: "Red, yellow, green and blue categories with time limits and examples, upgrading and re-categorising cases, colour states during surgery, and the right and wrong times for humour.",
  minutes: 7,
  blocks: [
    { type: "p", text: "A shared colour code tells everyone **how fast** a case must reach theatre. It shortens the **decision-to-theatre time** and helps share rooms and staff fairly." },
    { type: "table", head: ["Colour", "Category", "Time", "Examples"], rows: [
      ["🔴 Red", "Acute emergency", "**2 hours**", "Threatened airway, unstable trauma, extradural haematoma, torsion of testis, compartment syndrome, acute limb ischaemia"],
      ["🟡 Yellow", "Emergency", "**8 hours**", "Perforated viscus, intestinal obstruction, necrotising fasciitis, leaking ectopic, compound fracture, blocked VP shunt"],
      ["🟢 Green", "Urgent", "**24 hours**", "Acute appendicitis, abscess, cholecystitis, laceration, chronic subdural haematoma"],
      ["🔵 Blue", "Semi-urgent", "**72 hours**", "Secondary suturing, tracheostomy for prolonged ventilation"],
    ] },
    { type: "list", items: [
      "**Upgrade** for high medical/anaesthetic risk, extremes of age (infants, ≥ 80 years) or waiting **more than double** the time (yellow > 16 h, green > 48 h).",
      "A case not done in its time must be **re-categorised** by the surgeon.",
      "**During surgery:** red = crisis (bleeding, arrest, airway) — speed, accuracy, **no jokes**; yellow = routine; green = successful end; blue = suturing, applying casts.",
    ] },
    { type: "tip", text: "Humour can relieve anxiety and build the team — **at the right time** and never at the patient's expense." },
  ],
};

export const ERGO_AGEING_LESSON = {
  id: "periop-notes-ergonomics-ageing",
  title: "Ergonomics, workstation design and healthy ageing",
  summary: "Principles of workstation design, correct screen, keyboard and chair set-up, dangers of poor design, and the evidence for exercise in healthy ageing.",
  minutes: 8,
  blocks: [
    { type: "p", text: "**Workstation design** arranges equipment so the worker reaches everything **without undue strain**, keeping work healthy, comfortable and efficient." },
    { type: "list", items: [
      "Most important and **most frequently used** items closest; related tools grouped; items used in sequence placed in order.",
      "Reduce force and unnecessary motion, leave clearance, keep the environment comfortable, minimise contact stress.",
      "Avoid **static load** — change position and orientation regularly; work in a **neutral posture**.",
      "**Screen** at, not above, eye level. **Keyboard/mouse:** shoulders relaxed, elbows bent, forearms and wrists parallel to the floor.",
      "**Chair:** supports the lower back, no pressure behind the thighs; padded wrist rest; good lighting; document holders and headsets where needed.",
      "Poor design → **neck and shoulder disorders** (static neck flexion, repeated arm lifting), back pain, errors and lost productivity.",
    ] },
    { type: "h", text: "Healthy ageing" },
    { type: "list", items: [
      "By 2030, **1 in 6 people** will be 60 or over; most older people will live in low- and middle-income countries.",
      "Ageing brings stiffer arteries, higher BP, lower cardiac reserve, lower vital capacity (**senile emphysema**), **osteoporosis** and **sarcopenia**.",
      "Exercise keeps muscle and testosterone up and fat down, and raises **irisin → hippocampal BDNF** (memory). **Aerobic** exercise is best for cognition in mild cognitive impairment.",
      "Each extra **1000 steps a day ≈ 15% lower mortality** (500 steps ≈ 7%). Aim for **at least 30 minutes of activity daily** — it is never too late to start.",
    ] },
  ],
};

export const PERIOP_CLASS_NOTES_LESSONS = [ENT_SURGERY_LESSON, GYN_OBS_SURGERY_LESSON, NEURO_LESSON, PAEDS_NTD_LESSON, CLEFT_EYE_LESSON, ORTHO_TERMS_LESSON, COLOUR_CODING_LESSON, ERGO_AGEING_LESSON];
