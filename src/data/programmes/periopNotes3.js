// Perioperative Nursing — "Course Notes III": lessons written from the class
// notes and seminars of the post-basic perioperative programme (urological
// surgery PON 421F: kidney, bladder and urethra disorders and pyelolithotomy;
// paediatric surgery; thoracic incisions; the neurosurgical theatre; lateral
// violence; Leininger's transcultural nursing).

const L = (id, title, summary, minutes, blocks) => ({ id: "periop-cn3-" + id, title, summary, minutes, blocks });

export const PCN3_KIDNEY_1 = L("kidney-trauma-congenital", "Kidney disorders I: renal trauma and congenital kidney disease",
  "Causes and grades of renal injury, investigations and nursing care; hereditary and congenital kidney disorders — polycystic kidney disease, medullary cystic disease, Alport syndrome, ectopic, horseshoe, malrotated and duplex kidneys.", 13, [
  { type: "p", text: "Urological disorders affect the **kidneys, ureters, bladder, urethra** and, in men, the **prostate**. Causes include congenital, traumatic, infective, neoplastic, obstructive, metabolic, immunological and neurological problems." },
  { type: "h", text: "1 · Renal trauma" },
  { type: "list", items: [
    "The kidney is injured in up to **10%** of patients with significant abdominal trauma, and accounts for about **65%** of genitourinary injuries",
    "Most victims are **young men (under 30)**",
    "Causes: **blunt** (road traffic crashes, falls, sport — the commonest) and **penetrating** (gunshot, stab wounds), plus injury during surgery",
    "Suspect it with **haematuria**, flank pain or bruising, fractured lower ribs or lumbar transverse processes",
  ] },
  { type: "table", head: ["Grade", "Injury"], rows: [
    ["I", "Contusion and/or non-expanding subcapsular haematoma"],
    ["II", "Laceration **< 1 cm** deep, collecting system spared; non-expanding perirenal haematoma"],
    ["III", "Laceration **> 1 cm** deep, collecting system spared (no urine leak)"],
    ["IV", "Laceration into the **collecting system** (urine leak) and/or main renal vessel injury with contained bleeding"],
    ["V", "**Shattered kidney** or avulsion of the renal hilum / renal artery thrombosis"],
  ] },
  { type: "list", items: [
    "Investigations: **contrast CT** is the investigation of choice in a stable patient (also checks the other kidney — always confirm a working opposite kidney); ultrasound, IVU, angiography",
    "Management: most blunt injuries (grades I–III, many IV) are treated **conservatively** — bed rest, IV fluids, analgesia, antibiotics, serial Hb; angio-embolisation for bleeding; surgery (repair, partial or total nephrectomy) for instability or grade V",
  ] },
  { type: "key", items: [
    ["Nursing care", "Monitor vital signs and watch for **shock**; strict intake and output; save serial urine samples to see if **haematuria** is clearing; check for **myoglobinuria** (dark urine after crush injury); bed rest until urine clears; pain relief; check the flank for an enlarging mass"],
  ] },
  { type: "h", text: "2 · Key genetic terms" },
  { type: "key", items: [
    ["Congenital", "Present at birth"],
    ["Hereditary", "Passed from parents through the germ line, so it runs in families"],
    ["Mutation", "A permanent change in DNA"],
    ["Gene / chromosome", "A gene is a unit of DNA at a fixed place (locus) on a chromosome; humans have about 20,000–25,000 genes"],
    ["Phenotype", "The observable characteristics — appearance, development and behaviour"],
  ] },
  { type: "h", text: "3 · Hereditary kidney disease" },
  { type: "table", head: ["Disorder", "Key facts", "Management"], rows: [
    ["Adult polycystic kidney disease (ADPKD)", "**Autosomal dominant** — 50% chance for each child of an affected parent; both kidneys fill with cysts; usually shows at **30–40 years**; hypertension, haematuria, flank heaviness, UTI, stones, enlarged kidneys; a common cause of end-stage kidney disease", "No cure: control BP, treat UTIs, pain relief; nephrectomy for chronic pain, bleeding or infection; dialysis and transplant"],
    ["Infantile (autosomal recessive) PKD", "Presents in the newborn or child with huge kidneys; many die early from lung hypoplasia", "Supportive, dialysis, transplant"],
    ["Medullary cystic disease / nephronophthisis", "Inherited cysts at the corticomedullary junction; **polyuria, salt wasting**, anaemia, progressive kidney failure (juvenile form recessive, adult form dominant)", "Supportive; salt and water replacement; dialysis/transplant"],
    ["Alport syndrome (hereditary nephritis)", "Usually **X-linked**: **haematuria**, **sensorineural deafness** and eye (lens) abnormalities; males more severely affected", "Supportive (BP control, ACE inhibitors); steroids and cytotoxics do not help; transplant"],
  ] },
  { type: "h", text: "4 · Congenital anomalies of position and form" },
  { type: "table", head: ["Anomaly", "What happens"], rows: [
    ["Ectopic (pelvic) kidney", "Kidney fails to ascend; lies in the pelvis, supplied by several small arteries; usually works but is easily injured or obstructed"],
    ["Horseshoe kidney", "The **lower poles are joined** by an isthmus across the midline; the commonest fusion anomaly; prone to stones, infection and PUJ obstruction"],
    ["Malrotated (unrotated) kidney", "Normally the kidney turns **90°** so the pelvis faces medially; if not, the pelvis stays anterior — looks odd but usually works"],
    ["Duplex kidney", "Double renal pelvis with partial or complete double ureter — probably the **commonest urinary tract anomaly**; disease often affects one half, treated by **heminephrectomy**"],
    ["Intrarenal pelvis", "Pelvis lies inside the renal sinus — matters to the surgeon in pyelolithotomy (harder access)"],
    ["Congenital hydronephrosis", "Dilated pelvis and calyces, often from PUJ obstruction; may need pyeloplasty"],
  ] },
]);

export const PCN3_KIDNEY_2 = L("kidney-infection-tumours", "Kidney disorders II: pyelonephritis and kidney tumours",
  "Organisms causing UTI, acute pyelonephritis — predisposing factors, features, investigations, complications and care; benign and malignant kidney tumours, risk factors, presentation, Robson staging and treatment.", 11, [
  { type: "h", text: "1 · Urinary tract infection" },
  { type: "list", items: [
    "Commonest organism: **Escherichia coli**; others — Klebsiella, Enterococcus, Enterobacter, **Proteus**, Pseudomonas, Staphylococcus, Candida",
    "**Lower** UTI (cystitis, urethritis) vs **upper** UTI (pyelonephritis — kidney parenchyma, pelvis and ureter), which causes fever, chills and flank pain",
  ] },
  { type: "h", text: "2 · Acute pyelonephritis" },
  { type: "list", items: [
    "Infection of the **renal parenchyma and collecting system**, usually **ascending** from the bladder",
    "Predisposing factors: **vesicoureteric reflux**, obstruction (stones, BPH, stricture), pregnancy, diabetes, **indwelling catheters**, poorly functioning kidney",
    "Features: sudden **fever with chills**, **flank (loin) pain** and costovertebral angle tenderness, vomiting, malaise, plus cystitis symptoms (dysuria, urgency, frequency)",
    "Investigations: urinalysis (pyuria, bacteriuria, nitrites), **urine culture before antibiotics**, FBC (leucocytosis), blood cultures if septic, ultrasound/CT for obstruction",
    "Treatment: antibiotics (oral for mild cases; IV and admission if vomiting, dehydrated or septic) for about **10–14 days**; fluids, analgesia, antipyretics; drain any obstruction",
    "Complications: **urosepsis**, renal abscess, pyonephrosis (pus in an obstructed kidney — emergency drainage), scarring and **chronic pyelonephritis**, impaired renal function",
  ] },
  { type: "warn", text: "An **infected, obstructed kidney** is a urological emergency: the obstruction must be relieved urgently by a **nephrostomy tube or ureteric stent** — antibiotics alone will not work." },
  { type: "h", text: "3 · Kidney tumours" },
  { type: "table", head: ["Benign", "Malignant"], rows: [
    ["Papillary adenoma, **oncocytoma**, **angiomyolipoma** — often found by chance on scans", "**Renal cell carcinoma** (adenocarcinoma — from the cortex, commonest in adults); **urothelial (transitional cell) carcinoma** of the renal pelvis; **Wilms' tumour** (nephroblastoma) in children"],
  ] },
  { type: "list", items: [
    "Renal cell carcinoma: about **twice as common in men**, usually **50–70 years**",
    "Risk factors: **cigarette smoking** (the most important), obesity, hypertension, acquired cystic disease in dialysis patients, family history, asbestos, cadmium, petrol exposure",
    "Often silent until late. Presentation: **haematuria**, flank pain, a mass (the classic triad is uncommon), weight loss, fever, hypertension, anaemia (or polycythaemia)",
    "Spread: lungs, liver, bones; can grow into the **renal vein and inferior vena cava**",
    "Investigations: ultrasound, **CT (staging)**, MRI, chest imaging; urinalysis, FBC, U&E",
  ] },
  { type: "table", head: ["Robson stage", "Extent"], rows: [
    ["I", "Confined within the renal capsule"],
    ["II", "Into perinephric fat, still within Gerota's fascia"],
    ["III", "Into the renal vein/IVC and/or regional lymph nodes"],
    ["IV", "Into adjacent organs or distant metastases"],
  ] },
  { type: "list", items: [
    "Treatment: **radical nephrectomy** (kidney, perinephric fat, adrenal ± nodes) for stages I–II and selected III; **partial nephrectomy** for small tumours",
    "Ablation when surgery is unsafe: **cryoablation** (freezing through a probe) or **radiofrequency ablation** (heat)",
    "Radiotherapy is palliative (bone and lung secondaries); targeted drugs and immunotherapy for metastatic disease (RCC responds poorly to standard chemotherapy)",
  ] },
  { type: "key", items: [
    ["Nephrectomy nursing", "Lateral (flank) position with kidney bridge; watch for haemorrhage, **pneumothorax** (pleura near the 11th–12th ribs), paralytic ileus; strict urine output (one kidney left); deep breathing and splinting the flank incision"],
  ] },
]);

export const PCN3_BLADDER_ANATOMY = L("bladder-urethra-anatomy", "Anatomy of the urinary bladder and urethra",
  "Position, shape, parts, relations and ligaments of the bladder, the trigone and urothelium, capacity and micturition, blood, nerve and lymph supply, development, and the male and female urethra.", 12, [
  { type: "p", text: "The **urinary bladder** is a muscular, distensible reservoir that stores urine at low pressure and empties it voluntarily. It lies in the **anterior part of the lesser pelvis**, just behind the **pubic symphysis**." },
  { type: "h", text: "1 · Position and shape" },
  { type: "list", items: [
    "Behind the bladder: the **rectum** in men, the **uterus and vagina** in women",
    "In **children** it is an **abdominopelvic** organ; after puberty it lies entirely in the pelvis",
    "Empty: **tetrahedral** (pyramid-shaped) and within the pelvis. Full: **ovoid**, rising towards the umbilicus — this is why a full bladder can be felt above the pubis and why a **suprapubic catheter** can be placed without entering the peritoneum",
  ] },
  { type: "h", text: "2 · Parts of the empty bladder" },
  { type: "table", head: ["Part", "Description"], rows: [
    ["Apex", "Points forward, behind the top of the symphysis; attached to the **median umbilical ligament** (the remnant of the **urachus**)"],
    ["Base (posterior surface)", "Triangular, faces back and down; the **ureters** enter at its upper corners. Separated from the rectum by the **rectovesical pouch** (men; seminal vesicles and vas deferens lie here) and from the uterus by the **vesicouterine pouch** (women)"],
    ["Neck", "The **lowest and most fixed** part, where the urethra leaves; rests on the **prostate** in men and on the pelvic fascia/urogenital diaphragm in women"],
    ["Surfaces", "One **superior** surface (covered by peritoneum; ileum and sigmoid colon, and the uterus in women, lie on it) and two **inferolateral** surfaces"],
  ] },
  { type: "list", items: [
    "**Retropubic space (of Retzius)**: fat-filled space between the bladder and pubis — opened in retropubic prostatectomy and suprapubic approaches",
    "**True ligaments** (fibrous, supportive): **lateral ligaments**, **puboprostatic** (men) / **pubovesical** (women), **median umbilical ligament**, posterior ligaments. **False ligaments** are peritoneal folds with no real support",
  ] },
  { type: "h", text: "3 · Inside the bladder" },
  { type: "list", items: [
    "**Trigone**: smooth triangle between the two **ureteric orifices** and the **internal urethral orifice**; does not change shape on filling; very sensitive; derived partly from mesoderm",
    "Rest of the mucosa is folded (rugae) when empty and smooth when full",
    "Lining = **transitional epithelium (urothelium)** — stretches from many cell layers to a few as the bladder fills, and resists absorption of urine",
    "Muscle = **detrusor**, interlacing smooth muscle that contracts to empty the bladder",
  ] },
  { type: "key", items: [
    ["Urine output", "About **1,500 ml/day** in adults; less is made at night because of ADH"],
    ["First urge", "About **200–300 ml**"],
    ["Discomfort", "About **400–600 ml**"],
    ["Usual capacity", "About **400–600 ml**; can over-distend much more in retention"],
  ] },
  { type: "h", text: "4 · Blood, nerve and lymph supply" },
  { type: "list", items: [
    "Arteries: **superior and inferior vesical arteries** from the **anterior division of the internal iliac artery** (in women the vaginal artery replaces the inferior vesical); small branches from obturator and inferior gluteal arteries",
    "Veins: the **vesical venous plexus** (with the prostatic plexus in men) drains to the **internal iliac veins** — veins do not follow the arteries",
    "Lymph: mainly **external iliac** nodes, also internal iliac and obturator nodes",
  ] },
  { type: "table", head: ["Nerves", "Origin", "Action"], rows: [
    ["Parasympathetic (pelvic splanchnic, nervi erigentes)", "**S2, S3, S4**", "**Contracts the detrusor** and relaxes the internal sphincter — causes **emptying**"],
    ["Sympathetic", "**T11/T12–L1/L2**", "Relaxes the detrusor and **contracts the bladder neck** — helps **storage**; also closes the bladder neck during ejaculation"],
    ["Somatic (pudendal nerve)", "S2, S3, S4", "Voluntary control of the **external urethral sphincter**"],
  ] },
  { type: "tip", text: "Memory aid: \"**S2, 3, 4 keeps the pee off the floor**.\" Spinal cord injury above this level gives a reflex (spastic) bladder; injury to the sacral cord or cauda equina gives a flaccid, over-filling bladder." },
  { type: "p", text: "Development: most of the bladder comes from the **urogenital sinus** (vesicourethral canal); the apex from the **allantois/urachus**. A urachus that stays open causes a **urachal fistula** (urine leaking at the umbilicus) or cyst." },
  { type: "h", text: "5 · The urethra" },
  { type: "table", head: ["", "Male", "Female"], rows: [
    ["Length", "About **18–20 cm**", "About **4 cm**"],
    ["Function", "Urine and semen", "Urine only"],
    ["Parts", "**Prostatic** (widest, most dilatable), **membranous** (shortest, narrowest part apart from the meatus; passes through the external sphincter; torn in pelvic fractures), **spongy/penile** (longest, in the corpus spongiosum)", "Runs from the bladder neck to the external meatus, which opens **in front of the vagina**"],
    ["Clinical point", "Curves make catheterisation harder; strictures common after infection, trauma or instrumentation", "Short length and closeness to the anus explain why **women get far more UTIs**"],
  ] },
]);

export const PCN3_BLADDER_TRAUMA = L("bladder-injury-repair", "Bladder injuries: diagnosis, repair and perioperative care",
  "Contusion and rupture, intraperitoneal vs extraperitoneal injury, signs and diagnosis by retrograde cystography, catheter vs surgical treatment, the steps of repair, post-operative care, follow-up and complications.", 12, [
  { type: "h", text: "1 · Types" },
  { type: "list", items: [
    "**Contusion** — bruised bladder wall, no leak",
    "**Extraperitoneal rupture** — urine leaks into the space around the bladder; usually from **pelvic fractures** (bony spicules); the **commonest** type",
    "**Intraperitoneal rupture** — tear in the **dome** when a **full bladder** is hit (seat belt, kick, fall); urine leaks into the peritoneal cavity (**uroascites**)",
    "Iatrogenic — during hysterectomy, caesarean section, hernia repair, TURBT or laparoscopy",
  ] },
  { type: "h", text: "2 · Signs and diagnosis" },
  { type: "list", items: [
    "Suprapubic pain and tenderness, **inability to void**, **gross haematuria**, distension, shock; peritoneal signs with intraperitoneal rupture",
    "Blunt bladder rupture almost always comes with a **pelvic fracture** and **gross haematuria**",
    "During surgery: urine in the wound, sudden bleeding, the catheter balloon seen in the wound, or **gas filling the urine bag** at laparoscopy",
    "Confirm with **retrograde cystography** — fill the bladder with at least **300–350 ml** of dilute contrast (usually **CT cystography**, which also shows other injuries)",
    "Do a **rectal** (and in women a **vaginal**) examination — blood suggests bowel or vaginal injury",
  ] },
  { type: "warn", text: "**Blood at the urethral meatus** in a man with pelvic trauma means possible **urethral injury**: do **not** pass a urethral catheter until a **retrograde urethrogram** has been done. A suprapubic catheter may be needed." },
  { type: "h", text: "3 · Treatment" },
  { type: "table", head: ["Injury", "Treatment"], rows: [
    ["Contusion", "Catheter drainage until the haematuria clears"],
    ["Extraperitoneal, uncomplicated", "**Catheter drainage** (urethral or suprapubic) for **10–14 days**, then cystogram; about 85% heal in 7–10 days and nearly all within 3 weeks"],
    ["Extraperitoneal with bladder neck injury, bone in the bladder, rectal or vaginal tear, or other surgery needed", "**Surgical repair**"],
    ["Intraperitoneal (and all penetrating injuries)", "**Always surgical repair** — urine keeps leaking into the abdomen even with a catheter"],
  ] },
  { type: "h", text: "4 · Repair in theatre" },
  { type: "steps", items: [
    "ATLS first; broad-spectrum IV antibiotics; consent where possible",
    "Supine position; **lower midline** incision",
    "Inspect pelvic organs, ureters, bowel and vessels — **leave a pelvic haematoma undisturbed** (opening it can cause torrential bleeding)",
    "Open the bladder dome (cystotomy), look inside, remove foreign bodies, confirm **both ureteric orifices** are intact and draining",
    "Debride dead tissue to healthy bleeding edges",
    "Place a large **suprapubic tube** through a separate stab cystotomy",
    "Close the bladder **watertight in two layers of absorbable suture** (never non-absorbable — it forms stones); an omental flap may protect the repair",
    "**Fill the bladder with saline** to test for leaks",
    "Closed suction drain in the pelvis; close the abdomen; sterile dressing",
  ] },
  { type: "key", items: [
    ["Instruments", "Laparotomy set, urology extras (bladder retractors, Babcock's), catheters of various sizes (Foley, suprapubic), plenty of irrigation fluid, good suction"],
  ] },
  { type: "h", text: "5 · After surgery and follow-up" },
  { type: "list", items: [
    "IV antibiotics; monitor vital signs, urine output and colour, drain output",
    "Remove the pelvic drain when output is low (usually **48–72 hours**)",
    "Keep urethral and suprapubic catheters for **10–14 days**; do a **cystogram** before removing them",
    "Staple removal at 7–10 days; if the cystogram is normal, remove the urethral catheter, do a **voiding trial** with the suprapubic catheter clamped, then remove it",
    "Normal activity after **4–6 weeks**",
    "Complications: persistent urine leak, wound dehiscence, haemorrhage, **pelvic abscess**, UTI, **small bladder capacity** with urgency (usually improves)",
    "Mortality from traumatic bladder rupture (up to about 20%) is mostly due to **associated injuries**, not the bladder itself",
  ] },
]);

export const PCN3_BLADDER_DISORDERS = L("bladder-congenital-infection", "Bladder disorders: diverticula, exstrophy, neurogenic bladder and cystitis",
  "Congenital and acquired diverticula and diverticulectomy, bladder exstrophy and newborn care, megacystis and neurogenic bladder, cystitis — causes, symptoms, when to refer, treatment and prevention.", 11, [
  { type: "h", text: "1 · Bladder diverticulum" },
  { type: "list", items: [
    "A pouch of bladder mucosa pushing out through the muscle wall. **Most are acquired**, caused by high pressure from **bladder outlet obstruction** (BPH, urethral stricture, posterior urethral valves); congenital ones occur near the ureteric orifice",
    "The wall has little or no muscle, so it **does not empty** — urine **stagnates**, causing **infection, stones** and sometimes **tumour**",
    "Investigations: ultrasound, **cystoscopy and cystography** (show size, position and relation to the ureteric orifice), urine m/c/s",
    "Treatment: relieve the obstruction; **diverticulectomy** for large, infected or stone-bearing diverticula",
  ] },
  { type: "steps", items: [
    "Suprapubic incision; open the bladder",
    "**Pass a ureteric catheter** into the nearby ureter first, to protect it",
    "Invaginate the diverticulum into the bladder, excise it at its neck and close the defect",
    "If it is stuck to the rectum, part of it may be left rather than risk a rectal fistula",
  ] },
  { type: "h", text: "2 · Bladder exstrophy" },
  { type: "list", items: [
    "Rare (about **1 in 30,000–50,000** births): the bladder is **open and exposed** on the lower abdominal wall, with separated pubic bones and epispadias",
    "Before surgery: cover the exposed bladder with **clean plastic film or a moist non-adherent dressing** (dry gauze sticks and damages the mucosa); keep warm; no umbilical clamp near the bladder (use a tie)",
    "Closure is ideally within the **first 48–72 hours**, when the pelvis is still pliable; further operations for continence and the genitalia follow later",
    "Most children can be reconstructed successfully with early, staged surgery",
    "Nursing: strict asepsis, **warmth**, accurate intake/output, protect the repair (traction or splints for the pelvis), **teach the parents**",
  ] },
  { type: "h", text: "3 · Megacystis and neurogenic bladder" },
  { type: "list", items: [
    "**Megacystis**: an unusually large, thin-walled bladder (may be with reflux or valves)",
    "**Neurogenic bladder**: dysfunction from nerve damage (spinal cord injury, spina bifida, diabetes, MS) — **spastic** (small, overactive, urgency, reflex incontinence) or **flaccid** (large, retention with overflow)",
    "Management: **clean intermittent self-catheterisation**, anticholinergic drugs, treat infections, protect the kidneys",
  ] },
  { type: "h", text: "4 · Cystitis (bladder infection)" },
  { type: "list", items: [
    "Usually **E. coli** from the bowel ascending the urethra; far commoner in **women** (short urethra close to the vagina and anus)",
    "Symptoms: suprapubic pain, **dysuria**, **frequency** (day and night), **urgency**, cloudy, smelly or bloody urine",
    "Causes and risks: sexual activity, spermicides and diaphragms, **menopause**, **urinary catheters**, **diabetes**, incomplete emptying (stones, enlarged prostate, pregnancy), wiping back to front, prolapse, spinal cord injury",
    "See a doctor if: symptoms last over 2–3 days, blood in urine, pregnancy, age over 65, fever or vomiting, loin pain, recurrent attacks, diabetes. **Every man with cystitis** should be assessed (often prostate-related)",
    "Treatment: send **urine for culture**, then antibiotics — **complete the course**; fluids, mild analgesia",
    "If antibiotics fail and cultures are negative, think of **interstitial cystitis** (chronic non-infective inflammation)",
  ] },
  { type: "key", items: [
    ["Prevention advice", "Plenty of fluids; pass urine when you feel the urge and after intercourse; wipe front to back; avoid douches, perfumed products and spermicides; cotton underwear and loose clothes; showers rather than baths; reduce alcohol and caffeine"],
  ] },
]);

export const PCN3_BLADDER_CANCER = L("bladder-cancer-urethra", "Bladder cancer and urethral disorders",
  "Types and risk factors of bladder cancer, painless haematuria, cystoscopy, TURBT and fulguration, laser, cystectomy and urinary diversion, intravesical BCG and chemotherapy; urethral disorders — causes, investigations, urethral stricture and urethroplasty, nursing care.", 12, [
  { type: "h", text: "1 · Bladder cancer" },
  { type: "list", items: [
    "Most common at **60–70 years**, about **3 times more common in men**",
    "Commonest type: **urothelial (transitional cell) carcinoma**, often papillary",
    "**Squamous cell carcinoma** follows chronic irritation — **schistosomiasis (Schistosoma haematobium)**, long-term catheters, chronic stones and infection — important in Africa",
    "Risk factors: **cigarette smoking** (the most important), aromatic amines in **dyes, rubber and cable industries**, pelvic radiotherapy, **cyclophosphamide**, chronic catheter and infection",
  ] },
  { type: "warn", text: "**Painless haematuria** in an adult is bladder (or kidney) cancer until proved otherwise — it must be investigated with **cystoscopy** and imaging." },
  { type: "list", items: [
    "Other symptoms: dysuria, frequency, urgency (bladder irritability)",
    "Investigations: urine cytology and tumour markers, ultrasound, CT urogram, MRI; **cystoscopy and biopsy** is the most reliable test",
  ] },
  { type: "h", text: "2 · Treatment" },
  { type: "table", head: ["Treatment", "Used for", "Points"], rows: [
    ["**TURBT** (transurethral resection of bladder tumour) with fulguration", "Diagnosis and treatment of superficial (non-muscle-invasive) tumours; controls bleeding", "Resectoscope with a diathermy loop; irrigation with a non-conducting fluid (glycine) for monopolar or **saline for bipolar**"],
    ["Laser photocoagulation", "Small superficial tumours", "Little bleeding, low perforation risk, often no catheter needed"],
    ["**Intravesical therapy**", "Reduce recurrence of superficial tumours; **BCG** is the treatment of choice for **carcinoma in situ**", "Weekly for about 6 weeks, then maintenance"],
    ["Partial cystectomy", "Single tumour away from the trigone", "Removes the tumour with a margin of normal bladder"],
    ["**Radical cystectomy** with urinary diversion", "Muscle-invasive tumours or tumours at the trigone, without distant spread", "Men: bladder, **prostate and seminal vesicles**. Women: bladder, uterus, cervix, ovaries, anterior vagina and urethra. Diversion: **ileal conduit** (stoma), neobladder"],
    ["Radiotherapy ± chemotherapy", "Inoperable, refused surgery, or with cystectomy; metastases", "Cisplatin-based combinations (e.g. with methotrexate, vinblastine, doxorubicin)"],
  ] },
  { type: "h", text: "3 · Giving intravesical therapy" },
  { type: "steps", items: [
    "Ask the patient to **empty the bladder** (or drain it by catheter)",
    "Instil the drug through a urethral catheter, then remove it (wear PPE — BCG is a live organism and cytotoxics are hazardous)",
    "Patient **holds it for about 2 hours**; change position every 15 minutes if instructed so it reaches all bladder walls",
    "Void sitting down; for BCG, add bleach to the toilet for 15 minutes before flushing (per local policy) and drink plenty of fluids",
  ] },
  { type: "list", items: [
    "Side effects: irritative symptoms, haemorrhagic cystitis; BCG — flu-like illness, haematuria, rarely **systemic BCG infection**; thiotepa can lower white cells and platelets",
    "Systemic chemotherapy effects such as hair loss and vomiting are **not usually seen** with intravesical therapy",
    "Nursing: encourage fluids, **stop smoking**, watch for UTI, stress **regular surveillance cystoscopy** — recurrence is very common (about two-thirds within 5 years), address sexual and body-image concerns",
  ] },
  { type: "h", text: "4 · Urethral disorders" },
  { type: "list", items: [
    "Conditions: **urethritis**, **urethral stricture**, trauma, congenital anomalies (hypospadias, epispadias, posterior urethral valves)",
    "Risk factors: UTI, **sexually transmitted infections** (gonorrhoea), **catheterisation and instrumentation**, pelvic trauma, poor hygiene, multiple partners",
    "Symptoms: dysuria, burning, frequency, urgency, **weak or spraying stream**, straining, discharge, haematuria, retention",
    "Investigations: urinalysis and culture, urethral swab, NAAT for STIs, ultrasound, **retrograde urethrogram** (the key test for strictures), voiding cystourethrogram, cystoscopy, **uroflowmetry**, urodynamics",
  ] },
  { type: "table", head: ["Treatment", "What it involves"], rows: [
    ["Medical", "Antibiotics (treat partners for STIs), analgesia, fluids"],
    ["Urethral dilatation", "Graduated **sounds** stretch the stricture — often needs repeating"],
    ["Optical internal urethrotomy", "The stricture is cut endoscopically"],
    ["**Urethroplasty**", "Open repair — excision and reconnection or a graft (buccal mucosa); the best long-term result"],
  ] },
  { type: "list", items: [
    "Nursing: monitor urine output and retention, catheter care (fix the catheter to avoid traction), pain assessment, fluids, hygiene teaching, medication adherence, emotional support",
    "Complications: retention, recurrent UTI, stricture recurrence, bladder dysfunction, kidney damage, **sepsis**, infertility, incontinence",
  ] },
]);

export const PCN3_STONES = L("renal-stones-pyelolithotomy", "Renal stones and pyelolithotomy",
  "Urolithiasis terms, stone types, risk factors, renal colic and other features, investigations, open pyelolithotomy and its alternatives, perioperative nursing in the flank position, complications and prevention of recurrence.", 13, [
  { type: "key", items: [
    ["Urolithiasis", "Stones anywhere in the urinary tract — kidney (**nephrolithiasis**), ureter, bladder (cystolithiasis), urethra"],
    ["Pyelolithotomy", "Incision into the **renal pelvis** (pyelos = pelvis, lithos = stone, tome = cutting) to remove stones"],
    ["Nephrolithotomy", "Incision through the kidney **substance** to remove stones in the calyces"],
    ["Staghorn calculus", "A large branched stone filling the pelvis and calyces — usually **struvite** (infection) stone"],
  ] },
  { type: "h", text: "1 · Stone types and causes" },
  { type: "table", head: ["Stone", "Key facts"], rows: [
    ["**Calcium oxalate** (± phosphate)", "Commonest (about 75–80%); hypercalciuria, hyperoxaluria, low citrate, hyperparathyroidism; radio-opaque"],
    ["**Struvite** (magnesium ammonium phosphate, triple phosphate)", "**Infection stones** from **urease-producing bacteria** (**Proteus**, Klebsiella, Pseudomonas); alkaline urine; grow fast into **staghorn** stones"],
    ["**Uric acid**", "Gout, high purine diet, chemotherapy; **acidic urine**; **radiolucent** on plain X-ray"],
    ["Cystine", "Inherited cystinuria; recurrent from childhood"],
  ] },
  { type: "list", items: [
    "Risk factors: **low fluid intake** (concentrated urine; hot climates), high salt and animal protein, high-oxalate foods (spinach, nuts, chocolate, tea), obesity, **men 2–3 times more than women**, family history, recurrent UTI, anatomical problems (**PUJ obstruction, horseshoe kidney**, medullary sponge kidney), immobility",
    "Stones lodge at the three narrow points of the ureter: **pelviureteric junction**, **pelvic brim** (crossing the iliac vessels) and **vesicoureteric junction** (the narrowest)",
  ] },
  { type: "h", text: "2 · Clinical features" },
  { type: "list", items: [
    "**Renal colic**: sudden, severe, spasmodic flank pain radiating to the **groin**, testis or labia; the patient **cannot keep still**; nausea and vomiting",
    "**Haematuria** in about 85%; frequency and dysuria with low ureteric stones",
    "**Fever with obstruction** = infected obstructed kidney (pyonephrosis) — an emergency",
    "Staghorn stones may be silent or cause dull ache, recurrent UTI and gradual loss of kidney function",
  ] },
  { type: "h", text: "3 · Investigations" },
  { type: "list", items: [
    "Urinalysis (blood, pH — alkaline suggests struvite, acidic suggests uric acid), **urine culture** before surgery",
    "FBC, urea, creatinine, electrolytes, calcium, uric acid, phosphate, clotting, group and save; PTH if calcium is high",
    "**Non-contrast CT KUB** — the gold standard (over 95% sensitive)",
    "Ultrasound (no radiation — **pregnancy and children**), plain KUB X-ray, IVU, isotope scan for split function; stone analysis and 24-hour urine afterwards",
  ] },
  { type: "h", text: "4 · Treatment options" },
  { type: "table", head: ["Option", "Use"], rows: [
    ["Analgesia + medical expulsive therapy", "NSAIDs (diclofenac) first-line for colic; **tamsulosin** helps stones under about 10 mm pass"],
    ["ESWL (shock-wave lithotripsy)", "Smaller kidney and upper ureteric stones"],
    ["Ureteroscopy (URS) ± laser", "Ureteric and small renal stones"],
    ["PCNL (percutaneous nephrolithotomy)", "Large (> 2 cm) and staghorn stones — now usually first choice where available"],
    ["**Open pyelolithotomy** / nephrolithotomy", "Large or complex stones when minimally invasive methods are unavailable, unsuitable or have failed; anatomical abnormality needing repair at the same time"],
  ] },
  { type: "h", text: "5 · Open pyelolithotomy" },
  { type: "list", items: [
    "General anaesthesia; **lateral (flank/kidney) position**: patient on the side, kidney bridge raised and table broken to open the space between the ribs and iliac crest; lower leg flexed, upper leg straight with a pillow between; arm supports; **pad the common peroneal nerve**, axillary roll; secure with straps",
    "Flank incision **below the 12th rib**, retroperitoneal approach; the renal pelvis is opened lengthwise and the stone removed with **stone forceps** (e.g. Randall's), irrigation and sometimes a nephroscope",
    "For complete staghorn stones: **anatrophic nephrolithotomy** through the avascular **Brödel's line** with the renal artery clamped and the kidney cooled with **ice slush**",
    "A **ureteric stent (JJ)** and/or **nephrostomy** tube, a retroperitoneal drain and a urethral catheter are often left",
    "Scrub nurse: count stones and keep them as a **specimen** for analysis; X-ray or nephroscopy checks for residual fragments",
  ] },
  { type: "h", text: "6 · After surgery" },
  { type: "list", items: [
    "Vital signs for **haemorrhage** and **sepsis**; strict output from catheter, nephrostomy and drain — falling nephrostomy drainage may mean a blocked or displaced tube",
    "Watch for **pneumothorax** (pleura near the 12th rib — breathlessness, reduced breath sounds) and **paralytic ileus**",
    "Pain control (the flank incision is very painful); deep breathing, coughing with the wound splinted, early mobilisation",
    "Complications: bleeding, **urine leak**/fistula, infection, retained stones, ileus, pneumothorax; late — incisional hernia, hypertension, reduced kidney function, **stone recurrence** (the most common long-term problem)",
  ] },
  { type: "key", items: [
    ["Prevention", "Drink enough to pass **at least 2–2.5 litres of urine a day**; reduce salt and animal protein; **do not cut dietary calcium** (normal calcium binds oxalate in the gut); limit high-oxalate foods; treat infections fully; drugs by stone type — thiazides (hypercalciuria), potassium citrate (low citrate, uric acid stones), allopurinol (uric acid)"],
  ] },
]);

export const PCN3_PAED_TERMS = L("paediatric-terms-investigations", "Paediatric surgery: terms, conditions and investigations",
  "The meaning of common paediatric surgical terms — age groups, surgical jaundice, pyloric stenosis, malrotation and volvulus, intussusception, cystic hygroma, omphalocele, Wilms' tumour, procedures — and the laboratory and imaging investigations used in children.", 13, [
  { type: "h", text: "1 · Age groups" },
  { type: "key", items: [
    ["Preterm", "Born before **37 completed weeks**"],
    ["Newborn / neonate", "First **28 days** of life"],
    ["Infant", "From birth to **1 year**"],
    ["SCBU", "Special Care Baby Unit — nursery for sick and small babies"],
  ] },
  { type: "h", text: "2 · Conditions" },
  { type: "table", head: ["Term", "Meaning and key points"], rows: [
    ["Incarcerated hernia", "Hernia that **cannot be pushed back**; can become **strangulated** (blood supply cut) — urgent surgery"],
    ["Biliary atresia", "Bile ducts blocked or absent: **persistent jaundice with pale stools and dark urine** after 2 weeks; **Kasai operation** best before about **60 days** of age"],
    ["Surgical (obstructive, cholestatic) jaundice", "Jaundice from blocked bile flow (atresia, choledochal cyst) — needs surgery, not phototherapy alone"],
    ["Choledochal cyst", "Cystic dilatation of the bile duct: jaundice, pain, mass; excised with a bile duct reconstruction"],
    ["Neonatal intestinal obstruction", "Bilious vomiting, distension, failure to pass meconium — atresias, malrotation, Hirschsprung's, meconium ileus"],
    ["Malrotation with **volvulus**", "Gut twists on a narrow mesentery: **bilious (green) vomiting** in a baby is volvulus until proved otherwise — emergency **Ladd's procedure**"],
    ["Infantile hypertrophic **pyloric stenosis**", "Thick pylorus at **2–8 weeks**: **projectile non-bilious vomiting**, hungry baby, visible peristalsis, **olive-shaped mass**; **hypochloraemic hypokalaemic metabolic alkalosis** — correct fluids and electrolytes **before** **Ramstedt pyloromyotomy**"],
    ["**Intussusception**", "Bowel telescopes into itself, usually at **6–18 months**: colicky pain with drawing up of legs, vomiting, **red-currant jelly stool**, **sausage-shaped mass**; ultrasound target sign; **air (pneumatic) or hydrostatic enema reduction**, surgery if it fails or peritonitis"],
    ["Cystic hygroma", "Lymphatic malformation, soft swelling usually in the neck; can compress the airway; **sclerotherapy** or excision"],
    ["Branchial cyst", "Remnant of the embryonic branchial arches — swelling at the front of the sternomastoid"],
    ["Omphalocele (exomphalos)", "Gut and sometimes liver in a **membrane sac** at the umbilicus; often with other anomalies (heart, chromosomes)"],
    ["Wilms' tumour (nephroblastoma)", "Kidney cancer of young children: **abdominal mass**, haematuria, hypertension; **avoid repeated palpation** (risk of rupture)"],
    ["Rhabdomyosarcoma", "Malignant tumour of skeletal muscle origin in children — head and neck, bladder, vagina"],
    ["Rectal prolapse / polyps", "Rectal mucosa protruding (often with constipation, worms, cystic fibrosis); juvenile polyps cause painless rectal bleeding"],
    ["Labial agglutination (synechia)", "Labia minora stuck together in little girls; usually oestrogen cream, rarely separation"],
    ["Hypoglycaemia", "Low blood sugar — common in sick, cold or fasted babies; check glucose often"],
    ["Severe sepsis / MOD", "Infection with organ dysfunction; **MOD = multiple organ dysfunction**"],
  ] },
  { type: "h", text: "3 · Procedures" },
  { type: "key", items: [
    ["Debridement", "Removal of dead or infected tissue"],
    ["Venous cutdown", "Surgical exposure of a vein (e.g. long saphenous at the ankle) for IV access when cannulation fails"],
    ["Umbilical catheterisation", "Catheter into the umbilical vein or artery of a newborn for fluids, drugs or monitoring"],
    ["Decompression", "Relieving pressure — e.g. NG tube for a distended stomach"],
    ["Rectal washout", "Saline washouts to empty the bowel in Hirschsprung's disease"],
    ["Gastric lavage", "Washing out the stomach"],
    ["Debulking", "Removing most of a tumour that cannot be fully removed"],
    ["Reduction", "Returning a part to its normal position (hernia, intussusception, prolapse)"],
    ["Top-up transfusion", "Small volume of blood (e.g. **10–20 ml/kg**) to raise Hb"],
    ["Curative / palliative", "Aimed at cure / aimed at relieving symptoms when cure is not possible"],
  ] },
  { type: "h", text: "4 · Investigations" },
  { type: "p", text: "Investigations may be **diagnostic, screening, monitoring or prognostic**; **bedside or advanced**; **non-invasive or invasive**. In children explain to parents, use the smallest blood volumes, and give sedation where needed." },
  { type: "table", head: ["Department", "Examples"], rows: [
    ["Haematology", "FBC, blood group and cross-match, clotting profile, blood film, **G6PD assay**, **Hb electrophoresis** (sickle cell), bone marrow aspiration"],
    ["Chemical pathology", "U&E and creatinine, LFTs and bilirubin, urinalysis, blood sugar, CRP, ESR, thyroid function, hormones"],
    ["Microbiology", "m/c/s of blood, urine, stool, wound swab, CSF, sputum; sputum AFB"],
    ["Histopathology", "Cytology, histology, immunohistochemistry, receptor status, post-mortem"],
    ["Immunology / serology", "HIV (rapid test, viral load), hepatitis B and C, Lassa and other haemorrhagic fevers, **Mantoux** (TB)"],
    ["Radiology", "Ultrasound (abdomen, **transfontanelle** for the infant brain, swellings), plain X-rays, contrast studies, CT, MRI"],
  ] },
  { type: "table", head: ["Contrast study", "Used for"], rows: [
    ["Barium swallow / meal / follow-through", "Oesophagus, stomach, small bowel (e.g. malrotation)"],
    ["Contrast enema", "Hirschsprung's disease (transition zone), meconium ileus"],
    ["**Distal colostogram**", "Before PSARP — shows the level of the rectum and any fistula in anorectal malformation"],
    ["**MCUG** (micturating cystourethrogram)", "**Posterior urethral valves**, vesicoureteric reflux"],
    ["IVU, sinogram, angiogram", "Kidneys and ureters; sinus tracts; vessels"],
  ] },
]);

export const PCN3_PAED_EMERGENCIES = L("paediatric-emergencies-anomalies", "Paediatric surgical emergencies and congenital anomalies requiring surgery",
  "Definitions, abdominal, thoracic, musculoskeletal, urological and CNS emergencies in children with first-line nursing actions; how congenital anomalies are grouped by urgency and body system.", 13, [
  { type: "p", text: "A **paediatric surgical emergency** is a condition in a child that needs urgent surgical care to **save life, organ, limb or tissue**, prevent or reduce disability, or relieve suffering." },
  { type: "h", text: "1 · Abdominal emergencies" },
  { type: "table", head: ["Condition", "Clues", "First nursing actions"], rows: [
    ["Duodenal atresia", "Bilious vomiting from day 1; **double-bubble** on X-ray; associated with **Down syndrome**", "NBM, NG tube on free drainage, IV fluids, warmth"],
    ["Jejunoileal atresia", "Bilious vomiting, distension, no meconium", "As above"],
    ["Anorectal malformation (ARM)", "**No anal opening** seen at the first check; meconium from urethra or perineum", "Do not take rectal temperature; NG tube, IV fluids; colostomy for high lesions"],
    ["Malrotation with volvulus", "Sudden **bilious vomiting**", "Emergency — NG, fluids, theatre"],
    ["Hirschsprung's disease", "**Delayed meconium (> 48 h)**, distension, enterocolitis", "Rectal washouts, antibiotics if enterocolitis"],
    ["**Gastroschisis** / ruptured omphalocele", "Exposed bowel (**gastroschisis — no sac**, to the right of the cord)", "Wrap bowel in **cling film / bowel bag**, keep the baby on its **side** to avoid kinking the vessels, NG tube, warm IV fluids, prevent heat and fluid loss"],
    ["Intussusception", "Colicky pain, red-currant jelly stool", "IV fluids, NG tube, prepare for enema reduction"],
    ["Generalised peritonitis", "Perforated **typhoid** ileal ulcer or appendicitis", "Resuscitate, antibiotics, NG tube, catheter, theatre"],
    ["Incarcerated / strangulated inguinal hernia", "Irreducible tender groin lump, vomiting", "Analgesia, gentle reduction by the surgeon, urgent herniotomy"],
    ["Pyloric stenosis", "Projectile non-bilious vomiting", "Correct fluids and electrolytes first — **not a surgical emergency until alkalosis is corrected**"],
    ["Trauma, massive ascites, uncontrolled GI fistula", "", "ABC, fluids, monitoring"],
  ] },
  { type: "h", text: "2 · Thoracic emergencies" },
  { type: "list", items: [
    "**Tracheo-oesophageal fistula / oesophageal atresia**: frothy saliva, choking and cyanosis with feeds, the NG tube **coils** in the pouch on X-ray — **no feeds**, head-up, continuous suction of the pouch (**Replogle tube**)",
    "**Congenital diaphragmatic hernia**: respiratory distress, **scaphoid (sunken) abdomen**, bowel sounds in the chest — **avoid bag-and-mask ventilation** (inflates the gut), intubate, NG decompression",
    "Pleural effusion, **empyema thoracis**, haemothorax, pneumothorax (chest drain), traumatic diaphragmatic hernia",
  ] },
  { type: "h", text: "3 · Musculoskeletal, urological and CNS emergencies" },
  { type: "list", items: [
    "MSS: **burns**, infected wounds, **open fractures**, gunshot and stab wounds, wounds with tetanus risk (immunisation status, tetanus prophylaxis)",
    "Urological: **posterior urethral valves** (poor stream, distended bladder, renal failure — catheterise, then valve ablation or vesicostomy), PUJ obstruction, ruptured bladder, severe urological injuries, testicular torsion",
    "CNS: traumatic intracranial bleeding (**extradural** and **subdural haematoma**), **acute hydrocephalus** (bulging fontanelle, vomiting, sunset eyes — shunt or drain)",
  ] },
  { type: "h", text: "4 · Congenital anomalies requiring surgery" },
  { type: "p", text: "Congenital anomalies (birth defects) are **structural, functional or biochemical** disorders arising during intrauterine life. They affect about **6% of births** worldwide and are a major cause of infant death and disability." },
  { type: "table", head: ["Severity", "Approach"], rows: [
    ["Life-threatening", "**Emergency** treatment — medical stabilisation then surgery (definitive or palliative), e.g. atresias, CDH, gastroschisis"],
    ["Gross but stable", "**Elective** surgery, early or later (e.g. cleft lip, hypospadias, club foot)"],
    ["Minor", "May need no treatment, or monitoring for years or for life"],
  ] },
  { type: "table", head: ["System", "Anomalies needing surgery"], rows: [
    ["Gut", "Cleft lip/palate, duodenal, jejunoileal and colonic **atresia**, malrotation, Hirschsprung's, **ARM** (high, intermediate, low), omphalocele/gastroschisis, prune belly syndrome"],
    ["Urogenital", "**Hypospadias** / epispadias, chordee, posterior urethral valves, PUJ obstruction, urogenital sinus, vaginal septum / **imperforate hymen**, bicornuate uterus"],
    ["CNS", "Hydrocephalus, microcephaly, encephalocele, **spina bifida**, tethered cord, arteriovenous malformations"],
    ["Heart and chest", "ASD, VSD, PDA, tetralogy of Fallot, transposition; TOF, CDH, eventration of the diaphragm, bronchogenic cyst, tracheomalacia, cystic adenomatoid malformation"],
    ["Face and limbs", "Club foot (talipes), facial clefts, polydactyly, syndactyly, macrodactyly, torticollis, scoliosis"],
  ] },
  { type: "tip", text: "**Prune belly syndrome**: absent abdominal wall muscles (wrinkled abdomen), dilated urinary tract and undescended testes. **Imperforate hymen** presents at puberty with cyclical pain and no periods (haematocolpos)." },
]);

export const PCN3_PAED_OPERATIONS = L("paediatric-operations-care", "Common paediatric operations, specific care, safety and working with parents",
  "Classifying paediatric surgery; diet, wound care, thermoregulation and activity before, during and after surgery; specific care for circumcision, herniotomy, orchidopexy, appendicectomy, stomas, urethroplasty, laparotomy, PSARP and pull-through; protecting children from harm; family-centred care.", 14, [
  { type: "h", text: "1 · Classifying paediatric surgery" },
  { type: "list", items: [
    "**Minor / intermediate / major**; **day case** or admission (ward, HDU or ICU)",
    "**Emergency** or **elective**; **open** or **minimally invasive**; **definitive** or **palliative**",
    "Principles of safe surgery: **asepsis**, **gentle tissue handling**, appropriate anaesthesia and monitoring, post-operative care, readiness for unexpected complications",
  ] },
  { type: "h", text: "2 · General care in every phase" },
  { type: "table", head: ["Area", "Before", "During", "After"], rows: [
    ["Diet and fluids", "Fasting by age (clear fluids up to 1–2 h, breast milk 4 h, formula/solids 6 h); IV fluids and glucose; correct dehydration, electrolytes and anaemia; nutrition (parenteral if needed)", "Weight-based fluids, glucose and electrolytes; record losses", "Restart feeds early when bowel allows; watch glucose"],
    ["Thermoregulation", "**Radiant heaters, incubators**, warm blankets; cover the head", "Warm theatre, **warming mattress, fluid warmers**, cover exposed parts", "Warm environment; check temperature — cold babies become **hypoglycaemic, acidotic** and bleed more"],
    ["Wound care", "Skin preparation, bath", "Gentle handling, careful suturing, dressing", "Keep dry and clean; watch for infection (clean, clean-contaminated, contaminated, dirty wounds)"],
    ["Activity", "Play preparation", "Safe positioning and padding", "Early mobility; limit rough play after hernia or abdominal surgery"],
  ] },
  { type: "list", items: [
    "Before: **resuscitate** (IV fluids, NG tube, catheter, blood transfusion), **vitamin K** to improve clotting, **bowel preparation** where needed, IV antibiotics, oxygen (nasal prongs, head box/tent, intubation)",
    "After: sepsis control, wound and **stoma care**, fluids and calories, **pain assessment and treatment**, warmth, **psychological care**, monitoring",
    "**Five Steps to Safer Surgery** (NPSA, 2010): **briefing → sign in → time out → sign out → debriefing**",
  ] },
  { type: "h", text: "3 · Specific operations" },
  { type: "table", head: ["Operation", "Indication", "Specific care"], rows: [
    ["Circumcision", "Phimosis, recurrent balanitis, religious/cultural", "**Never if hypospadias** (foreskin needed for repair); bleeding check; passes urine; petroleum jelly"],
    ["**Herniotomy**", "Inguinal hernia (open processus vaginalis) — common in preterm boys", "Sac ligation only (no floor repair in children); scrotal swelling check; incarcerated hernia — operate soon; bilateral risk in preterms"],
    ["**Orchidopexy**", "Undescended testis", "Best done at **6–18 months** to protect fertility and allow checking for cancer; scrotal support, check the wound and testis position"],
    ["Appendicectomy", "Appendicitis", "Children perforate early — fluids, antibiotics; drain care if perforated"],
    ["Colostomy / ileostomy / gastrostomy / vesicostomy / oesophagostomy", "ARM, Hirschsprung's, perforation; feeding; PUV; oesophageal atresia", "Stoma colour (pink, moist), output, skin protection, teach parents; vesicostomy drains into the nappy"],
    ["Pneumatic reduction of intussusception", "Intussusception without peritonitis", "IV access, surgeon ready in case of perforation, observe for recurrence"],
    ["Urethroplasty (hypospadias repair)", "Hypospadias", "Catheter or stent care, dressing, double nappy, avoid straddling toys; watch for **fistula**"],
    ["Exploratory laparotomy", "Peritonitis, obstruction, trauma", "NG tube, fluids, analgesia, drains, ileus watch"],
    ["**PSARP** (posterior sagittal anorectoplasty, Peña)", "Anorectal malformation — usually after a colostomy", "Prone jack-knife position; no rectal temperatures; **anal dilatations** taught to parents; colostomy closed later"],
    ["Transanal pull-through", "Hirschsprung's disease", "Biopsy confirms ganglion cells; post-op watch for enterocolitis; perianal skin care"],
    ["Sclerotherapy", "Cystic hygroma, haemangioma", "Watch airway after neck injection"],
    ["Biopsy (incisional/excisional)", "Lumps, tumours", "Label specimen correctly; send in correct medium"],
  ] },
  { type: "h", text: "4 · Protecting children from harm" },
  { type: "list", items: [
    "\"**To err is human**\" — paediatric errors are mostly **avoidable**; quality care is a child's right",
    "Common errors: **misidentification** and diagnostic errors, **medication errors** (weight-based doses — a misplaced decimal point gives a tenfold overdose), unintended harm, **healthcare-associated infections**",
    "Safety actions: **hand hygiene** before and after care, correct PPE, sensible antibiotic use, obey precaution signs, **verify every procedure** (name bands, weight, consent, site), teamwork, monitoring technology, protect **privacy and confidentiality**, make sure families understand the treatment",
    "Paediatric care can be bound by tradition and resistant to change — evidence-based practice must be promoted",
  ] },
  { type: "h", text: "5 · Working with parents" },
  { type: "list", items: [
    "Care has shifted to **family-centred care** — parents are continuously involved; they give consent, make decisions and judge satisfaction",
    "\"**Treat the child, interact with and satisfy the parents.**\"",
    "Explain the process in language they understand (watch **health literacy**), listen for signs of **anxiety**, encourage questions, be **honest and open**, respect their views, show concern for their wellbeing, keep confidentiality",
    "Acknowledge their intentions but **set boundaries** on how they speak to the team",
    "Allow parents at induction and in recovery where possible; prepare the child with play and simple explanation",
  ] },
]);

export const PCN3_THORACIC_INCISIONS = L("thoracic-incisions", "Thoracic incisions in cardiothoracic surgery",
  "Median sternotomy, thoracotomy (posterolateral, anterolateral, axillary), clamshell and pacemaker incisions — uses, landmarks, muscles divided, positioning, instruments and post-operative nursing.", 10, [
  { type: "p", text: "A surgical incision is an opening into the body for an operation. The **thoracic cage** (sternum, 12 pairs of ribs, costal cartilages and thoracic vertebrae) must be opened or spread to reach the heart, lungs, great vessels and oesophagus." },
  { type: "table", head: ["Incision", "Where", "Used for", "Notes"], rows: [
    ["**Median sternotomy**", "From the **suprasternal notch to the xiphoid**, splitting the sternum with a **sternal saw**", "Open heart surgery — **CABG, valve replacement**, heart transplant, anterior mediastinal tumours", "Best access to the heart and mediastinum; closed with **steel wires**; risks — sternal wound infection, **mediastinitis**, chronic pain, scar"],
    ["**Posterolateral thoracotomy**", "Patient in **lateral decubitus**; from between the scapula and spine, around the scapula tip to the anterior axillary line, usually through the **5th intercostal space**", "Lung resection (**lobectomy, pneumonectomy**), chest wall and **oesophageal** surgery", "The **gold standard** access to the pleural cavity; divides **latissimus dorsi** and serratus anterior (± trapezius and rhomboids); very painful"],
    ["**Anterolateral thoracotomy**", "From the lateral sternal border to the mid-axillary line in the **4th–5th space**; patient supine with that side raised", "Cardiac, lung and oesophageal procedures; **emergency (resuscitative) thoracotomy** in trauma", "Divides pectoralis major and serratus anterior; quick to open; extended across both sides = **clamshell**"],
    ["**Axillary thoracotomy**", "Between pectoralis major and latissimus dorsi, 4th–5th space", "Pneumothorax surgery (pleurodesis, bullae), some lung resections", "**Muscle-sparing**, good cosmetic result, but limited exposure"],
    ["Pacemaker incision", "**4–5 cm** in the **left infraclavicular** area (horizontal, oblique or deltopectoral)", "Pacemaker or defibrillator insertion", "Creates a pocket for the generator; leads via the subclavian/cephalic vein"],
  ] },
  { type: "list", items: [
    "**VATS** (video-assisted thoracoscopic surgery) uses small ports and is increasingly used instead of open thoracotomy",
    "Instruments: sternal saw (or Lebsche knife), **Finochietto rib spreader** (thoracotomy) and sternal retractor, **Bailey rib approximator**, rib shears and periosteal elevators (Doyen raspatory), lung-grasping (Duval) forceps, long instruments, sternal wires and wire twister, chest drains",
    "Positioning for thoracotomy: lateral with axillary roll, arms supported, lower leg flexed, pillow between the legs, secured; watch the **brachial plexus** and dependent eye and ear",
  ] },
  { type: "h", text: "Post-operative nursing" },
  { type: "list", items: [
    "**Pain control** is vital (thoracic epidural, paravertebral block, PCA) so the patient can breathe deeply and cough",
    "Chest drain care (underwater seal, swinging, bubbling, output); watch for bleeding, air leak and tamponade after cardiac surgery",
    "Physiotherapy, incentive spirometry, early mobility; **shoulder and arm exercises** on the thoracotomy side to prevent a frozen shoulder",
    "After sternotomy: **sternal precautions** — no heavy lifting or pushing up with the arms for about 6–8 weeks; hug a pillow to cough; watch for sternal clicking or wound discharge",
  ] },
]);

export const PCN3_NEURO_THEATRE = L("neuro-theatre-hybrid-or", "The neurosurgical theatre: equipment, routine, nurse competencies and future operating rooms",
  "Why the neuro theatre is different, typical equipment, theatre routine, the five competency areas for the neurosurgical nurse, disruptive behaviour, and planning integrated, digital and hybrid operating rooms.", 10, [
  { type: "p", text: "Neurosurgery involves **long, complex** operations on the brain, spine and nerves. The neuro theatre needs more space and technology than an ordinary theatre, and strict safety and etiquette." },
  { type: "h", text: "1 · Typical neuro suite" },
  { type: "list", items: [
    "**Operating microscope**, neuro-navigation, **C-arm**, **intraoperative CT (iCT)** and **intraoperative MRI (iMRI)** — MRI needs **MRI-safe (non-ferromagnetic)** equipment and strict metal screening",
    "Anaesthetic machine and advanced monitoring; high-speed drill and craniotome; bipolar diathermy; ultrasonic aspirator; skull clamp (e.g. Mayfield) for fixing the head",
    "Aim: combine **neurosurgical excellence with up-to-date technology** so the quality of care is never compromised",
  ] },
  { type: "h", text: "2 · Theatre routine" },
  { type: "list", items: [
    "Building maintenance and cleaning",
    "**Planned maintenance** of equipment and instruments to avoid breakdowns",
    "Stock-keeping, storage and security — plan so spare parts and consumables never run out (some take a long time to replace)",
    "Sterilisation and disinfection procedures",
  ] },
  { type: "h", text: "3 · Competencies of the neurosurgical nurse" },
  { type: "table", head: ["Area", "Examples"], rows: [
    ["Medical knowledge", "Anatomy, physiology and pathology of the CNS and peripheral nerves; **primary vs secondary brain injury** and the need for urgency; indications for neurosurgery; X-ray, CT, MRI and angiography"],
    ["Patient care", "Assess and manage head and spine injuries; history and neurological examination (GCS, pupils, limbs) at all levels of consciousness; pre- and post-operative care"],
    ["Professionalism and systems-based practice", "Respectful, ethical care of patients and families; teamwork; the multidisciplinary role; post-hospital care"],
    ["Practice-based learning", "Use research evidence and hospital IT systems for high-quality care"],
    ["Interpersonal and communication skills", "Clear, timely information exchange — verbal, written and in the medical record"],
  ] },
  { type: "warn", text: "Disruptive behaviour in the OR: **lateness**, disrespect, inappropriate laughter in front of patients, **yelling**, **contaminating the sterile field**, moving about haphazardly, lack of interest, and **sharing the patient's identity or details of the operation without permission**." },
  { type: "h", text: "4 · Integrated, digital and hybrid ORs" },
  { type: "table", head: ["Type", "What it is", "Benefit / limit"], rows: [
    ["Integrated OR", "Video routing (from the late 1990s) linking cameras, lights, audio, patient data and equipment, controlled from **one central console**", "Central control by one operator"],
    ["Digital OR", "Software, images and video combined on one display; a **central hub** that records and sends data to the hospital IT system (replaces the old light box)", "Surgeon chooses which images to display; data stored centrally"],
    ["**Hybrid OR**", "Large imaging (CT, MRI, angiography, C-arm) **inside the theatre**", "Scans during surgery **without moving the patient**; fixed systems give best image quality; mobile systems are cheaper and flexible; 2–3-room set-ups need patient transfer (risk of movement and inaccuracy)"],
  ] },
  { type: "list", items: [
    "Planning a new OR: meet **surgeons, perioperative nurses, theatre managers** and other staff; decide the hardware, software and workflows; think **5–10 years ahead**; get an equipment planner or OR consultant",
    "Hybrid ORs suit minimally invasive, vascular and spine surgery and are often shared between departments — teamwork between surgeons, radiologists and interventionists is essential",
  ] },
]);

export const PCN3_LATERAL_VIOLENCE = L("lateral-violence", "Lateral violence in perioperative nursing",
  "Definition and forms of lateral (horizontal) violence, why theatres are high-risk, who is targeted, bully profiles, effects on nurses, patients and organisations, and strategies including zero tolerance and Code Pink.", 11, [
  { type: "p", text: "**Lateral violence** is disruptive, bullying, intimidating or hostile behaviour **between nurses or co-workers at the same level**. It is usually **non-physical** and intended to cause psychological harm. **Vertical** violence occurs across levels of power (e.g. surgeon to nurse, or involving patients)." },
  { type: "h", text: "1 · Forms" },
  { type: "list", items: [
    "**Non-verbal innuendo** — eye-rolling, faces, body language, tone of voice",
    "**Verbal affront** — rude remarks, or comments that sound polite but hide an insult",
    "**Undermining** activities and **sabotage** (setting someone up to fail)",
    "**Withholding information**",
    "Infighting, **scapegoating**, **backstabbing**, gossip, criticism, intentional exclusion, refusing to help",
    "Failure to respect privacy and **broken confidences**",
  ] },
  { type: "h", text: "2 · Why theatres are high-risk" },
  { type: "list", items: [
    "High stress, high patient acuity, fast pace, shortage of experienced staff",
    "The OR is **closed and isolated**, so behaviour is easily hidden",
    "Hierarchy, cliques, limited autonomy, gender imbalance, attitudes to training (\"see one, do one, teach one\"), four generations working together",
    "**Theory of ethical relativism**: behaviour becomes accepted because it is part of the culture — \"**nurses eat their young**\"",
    "Targets: anyone different from the group — **new graduates**, students, people of different experience, education, race or gender",
  ] },
  { type: "h", text: "3 · Three bully profiles (Keryl Egan)" },
  { type: "table", head: ["Type", "Features", "Can they change?"], rows: [
    ["**Accidental**", "Task-focused, panics and rages when work is not done; does not think about the impact", "Yes — can be **coached** out of it"],
    ["**Narcissistic**", "Grandiose, feels entitled to power; rages when reality confronts them; destructive as an expression of superiority", "Difficult"],
    ["**Serial**", "Intentional, systematic and relentless; charming but manipulative, no empathy or remorse; subtle methods that are hard to prove", "Coaching is usually **ineffective**"],
  ] },
  { type: "h", text: "4 · Effects" },
  { type: "list", items: [
    "Nurses: physical and psychological illness, low morale, absenteeism, leaving the profession",
    "Patients: disruptive behaviour is linked with **medical errors**, adverse events and deaths — frightened staff do not speak up",
    "Organisation: staff turnover, poor recruitment and retention, poor communication, teamwork and decision-making, lower professional status",
  ] },
  { type: "h", text: "5 · What can be done" },
  { type: "list", items: [
    "\"A healthy work environment is **primarily the responsibility of the leader**\" — the theatre manager sets the tone and the level of tolerance",
    "**Awareness, education and open dialogue**; a written **policy** that defines bullying exactly, with a **zero-tolerance** stance and conflict-resolution procedures",
    "Individual: be confident, rehearse responses, **confront the behaviour** calmly and early, keep records, report through the proper channels, develop coping skills",
    "Self-reflection and peer feedback on our own behaviour — \"**200% accountability**: 100% from me and 100% from you\"",
    "Accessible professional development for all staff; involve everyone in solving problems; a shared set of \"rights\"",
    "**Code Pink** (used in some hospitals): when someone is abusive in theatre (shouting, throwing instruments), available staff come and **stand silently** as witnesses until it stops",
  ] },
  { type: "tip", text: "Building blocks of a safe theatre: **communication, collaboration, respect, trust and teamwork**." },
]);

export const PCN3_LEININGER = L("leininger-transcultural", "Leininger's transcultural nursing in depth",
  "Origins and goals of transcultural nursing, key cultural terms, the three action modes, Leininger's critique of the metaparadigm, health practices across cultures, the nurse's role in the nursing process, and application in theatre.", 12, [
  { type: "p", text: "**Madeleine Leininger** noticed in the 1950s, while working in a child guidance home, that children's behaviour differed by **cultural background**. She became the **founder of transcultural nursing** and developed the **culture care theory** (a middle-range theory) aimed at **culturally congruent care**." },
  { type: "key", items: [
    ["Transcultural nursing", "Comparative study of cultures to understand **similarities (culture universals)** and **differences (culture specifics)** in caring, beliefs and practices"],
    ["Goals", "Culturally congruent care; culture-specific and universal care; help people face illness, disability or death in culturally meaningful ways"],
  ] },
  { type: "h", text: "1 · Key terms" },
  { type: "table", head: ["Term", "Meaning"], rows: [
    ["Culture", "Values, beliefs, customs and traditions of a group, **learned and passed down** through generations"],
    ["Material / non-material culture", "Objects (dress, art) / beliefs, customs, language, institutions"],
    ["Subculture", "A group with a distinct identity within a larger culture"],
    ["Bicultural", "A person who lives in two cultures"],
    ["Ethnicity / ethnic group", "Sense of belonging to a group sharing a social and cultural heritage"],
    ["Race", "Grouping by **biological** features — people of the same race do not necessarily share a culture"],
    ["Acculturation", "A minority group takes on the values and practices of the dominant society"],
    ["**Culture shock**", "Disorientation in an unfamiliar cultural environment"],
    ["**Ethnocentrism**", "Believing one's own culture is superior — a barrier to good care"],
    ["**Cultural awareness**", "Self-examination of one's own background, biases and assumptions"],
    ["**Culturally congruent care**", "Care that **fits the person's valued life patterns and meanings**, drawn from the people themselves"],
    ["**Culturally competent care**", "The ability to bridge cultural gaps and work with differences so clients achieve meaningful care"],
  ] },
  { type: "h", text: "2 · Three nursing action modes" },
  { type: "table", head: ["Mode", "Meaning", "Theatre example"], rows: [
    ["Culture care **preservation / maintenance**", "Keep helpful cultural practices", "Allow prayer before induction; a family member present at induction for a child"],
    ["Culture care **accommodation / negotiation**", "Adapt care to fit beliefs", "Same-sex staff where possible; a wedding ring taped rather than removed; return of a body part for burial"],
    ["Culture care **repatterning / restructuring**", "Help change a harmful practice respectfully", "Explaining why harmful herbal applications to a wound must stop"],
  ] },
  { type: "h", text: "3 · Leininger and the metaparadigm" },
  { type: "list", items: [
    "She **criticised** the four metaparadigm concepts",
    "**Person** — too limited and culture-bound (the concept does not exist in every culture)",
    "**Health** — not unique to nursing",
    "**Nursing** — cannot explain itself; **care/caring** is the essence and central focus of nursing",
    "**Environment** replaced by **environmental context** — events and their meanings in physical, ecological, socio-political and cultural settings",
    "**Sunrise Model** (later Sunrise Enabler) shows cultural and social factors — technology, religion, kinship, values, politics, economics, education — that shape worldview and health",
  ] },
  { type: "h", text: "4 · Health practices across cultures" },
  { type: "list", items: [
    "**Protective objects** (charms, amulets — ask before removing; tape or bag them safely)",
    "Special foods or substances (e.g. garlic), **religious practices**, **traditional remedies and healers**",
    "**Gender roles** in decision-making (who gives consent), beliefs about mental illness (evil spirits)",
    "Economic factors (poverty, no insurance), **time orientation**, **personal space**, involvement of extended family",
  ] },
  { type: "h", text: "5 · The nurse's role" },
  { type: "list", items: [
    "**Assess**: cultural heritage, **language** (use an interpreter), health beliefs about the cause of illness, home remedies, religious practices, socioeconomic status",
    "**Diagnose**: e.g. impaired verbal communication, social isolation, \"non-compliance\" that may really be cultural difference — avoid labelling and stereotyping",
    "**Plan and implement** care adapted to the patient's culture; know general group characteristics but **always individualise**",
    "**Evaluate**, including the nurse's **self-evaluation** of attitudes and emotions towards people of other cultures",
  ] },
]);

export const PERIOP_NOTES3_MODULE = {
  id: "periop-class-notes-3", title: "Course Notes III", icon: "📒",
  description: "Urological surgery (kidney, bladder, urethra, stones and pyelolithotomy), paediatric surgery in depth, thoracic incisions, the neuro theatre, lateral violence and Leininger's transcultural nursing.",
  lessons: [PCN3_KIDNEY_1, PCN3_KIDNEY_2, PCN3_BLADDER_ANATOMY, PCN3_BLADDER_TRAUMA, PCN3_BLADDER_DISORDERS, PCN3_BLADDER_CANCER, PCN3_STONES, PCN3_PAED_TERMS, PCN3_PAED_EMERGENCIES, PCN3_PAED_OPERATIONS, PCN3_THORACIC_INCISIONS, PCN3_NEURO_THEATRE, PCN3_LATERAL_VIOLENCE, PCN3_LEININGER],
};
