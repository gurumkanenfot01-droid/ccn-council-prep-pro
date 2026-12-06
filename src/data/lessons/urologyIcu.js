// Enlarged prostate, prostatectomy and ICU care, and urinary tract obstruction,
// explained from the JUTH urology lectures.
export const UROLOGY_LESSON = {
  id: "prostate-urinary-obstruction-icu-explained",
  title: "Enlarged prostate, prostatectomy and urinary tract obstruction explained",
  summary: "Prostate anatomy, BPH causes, LUTS, investigations, effects and indications for surgery, types of prostatectomy, pre-, intra- and post-operative and ICU care; causes, pathophysiology, emergencies and treatment of urinary tract obstruction.",
  minutes: 22,
  blocks: [
    { type: "p", text: "This combines two urology lectures. Each line is followed by **what it means in simple words** and **what the nurse does**." },
    { type: "key", items: [["BPH starts", "from ~40 years"], ["Catheter after open prostatectomy", "remove ~day 10"], ["Bladder irrigation", "3-way catheter (22 Fr)"], ["Protein in obstruction + uraemia", "0.6 g/kg/day"], ["Blood to cross-match", "3 – 4 units"]] },

    { type: "h", text: "1 · The prostate" },
    { type: "image", src: "/learning/prostate-anatomy.jpg", caption: "Male pelvic anatomy (from the lecture): the prostate sits below the bladder and surrounds the urethra." },
    { type: "explain", line: "The prostate is a compressed inverted cone around the urethra below the bladder, with peripheral, central and periurethral zones. Periurethral glands give rise to BPH; the peripheral zone gives rise to cancer.", simple: "Because the prostate **wraps around the urethra**, even a small enlargement in the central part squeezes the urine pipe. Cancer usually starts in the outer (peripheral) part, which is why it is felt on rectal examination." },
    { type: "explain", line: "Prostatic fluid contains calcium, citric acid, acid phosphatase, zinc, spermine, fibrinolysin and electrolytes.", simple: "It forms part of semen and helps the sperm survive and move." },

    { type: "h", text: "2 · Benign prostatic enlargement (BPH)" },
    { type: "image", src: "/learning/prostate-bph.jpg", caption: "Normal prostate compared with BPH (from the lecture): the enlarged gland narrows the urethra and pushes into the bladder." },
    { type: "explain", line: "Growth increases from age 40, but only 1 in 10 men at 50 have symptoms. Causes: age, testosterone, increased 5-alpha reductase, family history, genetics, oestrogen imbalance, growth factors.", simple: "5-alpha reductase converts testosterone into a stronger hormone (DHT) that makes the prostate grow. Drugs such as finasteride block it." },
    { type: "table", head: ["Voiding (obstructive) LUTS", "Storage (irritative) LUTS", "Complications"], rows: [
      ["Hesitancy, poor stream, straining, intermittency, incomplete emptying, terminal dribbling", "Frequency, nocturia, urgency, urge incontinence", "Acute/chronic retention, haematuria, recurrent UTI"],
    ] },
    { type: "explain", line: "Signs: renal (anaemia, oedema, dehydration, raised BP), full bladder, hernias (from straining); digital rectal examination for size, consistency, symmetry, contour and nodules.", simple: "A smooth, rubbery, enlarged prostate suggests BPH; a hard, irregular, nodular one suggests cancer." },
    { type: "explain", line: "Investigations: FBC, urine MCS, electrolytes/urea/creatinine, PSA, abdominal ultrasound, fasting blood sugar, uroflowmetry.", simple: "**PSA** (prostate-specific antigen) rises in cancer but also in BPH and infection; ultrasound shows prostate size, residual urine and kidney swelling." },
    { type: "explain", line: "Effects of BPH: urethra narrowed and lengthened; bladder hypertrophy, trabeculation, sacculation, diverticula, atony; hydroureter; hydronephrosis and renal failure.", simple: "The bladder muscle thickens from pushing against the blockage, then eventually tires. The pressure backs up to the kidneys and slowly destroys them." },
    { type: "image", src: "/learning/hydronephrosis.jpg", caption: "Back-pressure from obstruction (from the lecture): dilated ureters (hydroureter) and swollen kidneys (hydronephrosis)." },
    { type: "tip", text: "**Indications for prostatectomy:** recurrent retention, incontinence, renal insufficiency, recurrent UTI, urosepsis, gross haematuria, bladder stones, bladder diverticula." },

    { type: "h", text: "3 · Prostatectomy" },
    { type: "table", head: ["Method", "Notes"], rows: [
      ["Suprapubic (Freyer)", "Open, through the bladder"],
      ["Retropubic (Millin)", "Open, through the prostate capsule"],
      ["Perineal (Young)", "Open, through the perineum"],
      ["TURP", "Through the urethra with a resectoscope; no abdominal wound"],
      ["HoLEP", "Holmium laser enucleation of the prostate"],
    ] },
    { type: "image", src: "/learning/turp.jpg", caption: "Transurethral resection of the prostate (TURP): a resectoscope passed up the urethra shaves away the obstructing tissue." },
    { type: "explain", line: "Pre-operative: treat co-morbidities (hypertension, heart failure, COPD, diabetes), UTI, uraemia, anaemia and malnutrition; stop aspirin and warfarin; PCV, urinalysis, MCS, CXR, ECG, echo; cross-match 3–4 units; DVT prophylaxis; remove dentures; overnight fast; label; shave; counsel and consent.", simple: "Most patients are elderly men with heart, lung or kidney problems, so these must be controlled before surgery to reduce risk.", nurse: "Prepare the patient physically and emotionally; explain the catheter, irrigation and possible effects on ejaculation; ensure consent is signed." },
    { type: "explain", line: "Intra-operative: spinal or GA; antibiotics at induction; enucleate the prostate; haemostasis; 22 Fr 3-way haematuria Foley catheter; bladder irrigation; close in layers with a drain.", simple: "The **3-way catheter** has one channel for the balloon, one for irrigation fluid going in, and one for urine and fluid coming out." },
    { type: "explain", line: "Post-op: send tissue for histology; analgesics and DVT prophylaxis; NPO with IV fluids for 24 h; continuous bladder irrigation; open prostatectomy: drain out at 48 h, catheter at 10 days, sutures at 7–10 days.", simple: "Histology checks for hidden cancer in the removed tissue.", nurse: "• Run irrigation fast enough to keep the output **light pink** (rosé), not red and not clotty.\n• **Irrigation chart:** urine output = total out − irrigation in.\n• Check for clot retention: no flow, painful distended bladder → milk the tubing or do a bladder washout as ordered.\n• Keep the catheter taped to the thigh; encourage fluids once eating; watch for bleeding and signs of infection." },
    { type: "table", head: ["Early complications", "Intermediate / late"], rows: [
      ["Haemorrhage, clot retention, UTI, epididymo-orchitis, wound infection", "Vesicocutaneous fistula, incontinence, retrograde ejaculation, infertility, bladder neck stenosis, erectile dysfunction"],
    ] },
    { type: "warn", text: "**TURP syndrome:** absorption of large amounts of irrigation fluid causes fluid overload and **low sodium**: confusion, nausea, slow pulse, high BP, fits. Report confusion after TURP at once and check sodium." },

    { type: "h", text: "4 · ICU care after prostatectomy" },
    { type: "explain", line: "Indications: organ support, invasive monitoring, age, physical status/BMI, co-morbidities, emergency surgery, obstructive sleep apnoea, large blood loss, prolonged surgery.", simple: "Most prostatectomy patients go back to the ward; ICU is for the high-risk few (old, sick, heavy bleeding, emergency)." },
    { type: "explain", line: "On admission take a history: age, co-morbidities, elective or emergency, details of surgery, active drains, ventilator settings, medications, access lines, anaesthetic course, complications such as blood loss.", simple: "This is the **handover** from theatre: never accept a patient without it." },
    { type: "list", items: [
      "**Review trends:** SpO₂, pulse, BP, urine output, medications, fluid balance, transfusions; selected labs (CBC, ABG, CXR, clotting, ECG).",
      "**Optimise** BP and heart rate; fluids, vasopressors and inotropes as needed; restore oxygen saturation; maintain urine output.",
      "**Prevent:** DVT/VTE, stress ulcers, nosocomial pneumonia; control blood glucose; nutritional support.",
    ] },

    { type: "h", text: "5 · Urinary tract obstruction" },
    { type: "explain", line: "Obstruction to the flow of urine that may cause deterioration of renal function.", simple: "Classify by **level** (upper/lower tract), **duration** (acute/chronic), **degree** (partial/complete), **side** (unilateral/bilateral), and whether the cause is inside the lumen, in the wall or pressing from outside." },
    { type: "table", head: ["Level", "Causes from the lecture"], rows: [
      ["Kidney", "Polycystic kidney, PUJ obstruction, cysts; Wilms' tumour, renal cell and transitional carcinoma; TB, hydatid; **stones**; sloughed papillae, trauma"],
      ["Ureter", "Stricture, ureterocele, reflux, retrocaval ureter; ureteric and metastatic cancer; TB, **schistosomiasis**; endometriosis, radiation, retroperitoneal fibrosis, pregnancy, aortic aneurysm"],
      ["Bladder and urethra", "Posterior/anterior urethral valves, phimosis, meatal stenosis; **BPH**, prostate, bladder, urethral and penile cancer; **urethral stricture**; neurogenic bladder"],
    ] },
    { type: "explain", line: "Pathophysiology below the block: straining, urethral dilatation, abscess, fistulae (watering-can perineum). Bladder: hypertrophy, trabeculation, diverticula, residual urine, stasis, infection, failure to void. Upper tract: ureteric hypertrophy then dilatation (hydroureter). Kidney: rising pressure reduces blood flow and GFR, nephrons are lost, hydronephrosis, stones, infection, hypertension and renal failure.", simple: "Everything **above** the block swells and is damaged by back-pressure. Urine production falls but **never fully stops**, so the pressure keeps building." },
    { type: "warn", text: "**Emergencies in obstruction:** hyperkalaemia, metabolic acidosis, uraemia, obstruction with infection (pyonephrosis/urosepsis), renal colic, acute urinary retention. An infected obstructed kidney must be drained urgently." },
    { type: "explain", line: "Upper tract: loin pain (colicky or dull), fever and rigors, flank mass, haematuria. Lower tract: LUTS, haematuria, retention, bladder mass, fistulae. Plus uraemia and features of the cause.", simple: "Where the pain and symptoms are tells you where the blockage is: the loin for kidney/ureter, below the navel for bladder/urethra." },
    { type: "explain", line: "Investigations: urine microscopy (schistosome ova, RBCs, pus cells, casts, crystals), culture (including TB), U&E, creatinine, acid-base, calcium, uric acid; ultrasound (best first test for hydronephrosis), plain X-ray (stones), IVU, retrograde/antegrade pyelogram, CT urography, MRI; isotope renogram (MAG3, DTPA) shows split function and is safe in renal failure.", simple: "Iodinated contrast (IVU, CT) can harm failing kidneys, so ultrasound and isotope scans are preferred when creatinine is high." },
    { type: "explain", line: "Treatment: resuscitate (rehydrate, antibiotics, analgesia, transfuse, protein 0.6 g/kg/day, correct hyperkalaemia and acidosis, dialysis if needed); relieve obstruction (lower tract: urethral catheter or suprapubic catheter; upper tract: JJ stent, percutaneous nephrostomy, ureterostomy); treat the cause.", simple: "First make the patient safe (fluids, potassium, infection), then unblock, then fix the cause.", nurse: "**Post-obstructive diuresis:** after the block is relieved, the kidneys may pass very large volumes (litres). Measure urine hourly, replace fluids as ordered, check electrolytes, and watch for dehydration and low potassium." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["List the lower urinary tract symptoms of BPH.", "Voiding: hesitancy, poor stream, straining, intermittency, incomplete emptying, terminal dribbling. Storage: frequency, nocturia, urgency, urge incontinence. Also retention, haematuria, recurrent UTI."],
      ["State six indications for prostatectomy.", "Recurrent urinary retention, incontinence, renal insufficiency, recurrent UTI, urosepsis, gross haematuria, bladder calculi, bladder diverticula."],
      ["Name the methods of prostatectomy.", "Open: suprapubic (Freyer), retropubic (Millin), perineal (Young); transurethral resection (TURP); holmium laser enucleation (HoLEP)."],
      ["Describe the nursing care of continuous bladder irrigation after prostatectomy.", "Maintain flow through a 3-way catheter to keep output light pink; keep accurate irrigation/output chart (true urine = output − irrigant); watch for clot retention and do washouts as ordered; secure catheter; monitor bleeding, vital signs and sodium (TURP syndrome); analgesia; fluids."],
      ["List early and late complications of prostatectomy.", "Early: haemorrhage, clot retention, UTI, epididymo-orchitis, wound infection. Late: vesicocutaneous fistula, incontinence, retrograde ejaculation, infertility, bladder neck stenosis, erectile dysfunction."],
      ["Classify the causes of urinary tract obstruction with examples.", "By level: kidney (stones, PUJ obstruction, tumours), ureter (stricture, schistosomiasis, retroperitoneal fibrosis, pregnancy), bladder/urethra (BPH, urethral stricture, posterior urethral valves, neurogenic bladder). Also by duration, degree, side, and intraluminal/intrinsic/extrinsic."],
      ["What are the emergencies of urinary tract obstruction?", "Hyperkalaemia, metabolic acidosis, uraemia, obstruction with infection, renal colic, acute urinary retention."],
      ["How is obstruction relieved?", "Lower tract: urethral or suprapubic catheter. Upper tract: JJ stent, percutaneous nephrostomy or ureterostomy; then treat the cause."],
    ] },
  ],
};
