// Urological trauma and ICU care, explained from the JUTH urology lecture.
export const URO_TRAUMA_LESSON = {
  id: "urological-trauma-icu-explained",
  title: "Urological trauma and ICU care explained",
  summary: "Kidney, ureter, bladder, urethral and genital injuries: mechanisms, haematuria, renal injury grades, imaging, conservative vs operative treatment, complications and ICU resuscitation.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Each part of the lecture is followed by **what it means in simple words** and **what the nurse does**. The most important nursing rule: **never pass a urethral catheter if urethral injury is suspected**." },
    { type: "key", items: [["GU injuries", "≈ 10% of trauma"], ["Kidney", "≈ 50% of GU injuries; 80–90% blunt"], ["Pelvic fracture with bladder injury", "≈ 90%"], ["Urethral injury sign", "blood at the meatus"], ["Target Hb in ICU", "7 – 9 g/dl"]] },

    { type: "h", text: "1 · Overview" },
    { type: "image", src: "/learning/urinary-tract-anatomy.jpg", caption: "The urinary tract (from the lecture): kidneys and ureters (upper tract), bladder and urethra (lower tract)." },
    { type: "explain", line: "Upper tract (kidney, ureter), lower tract (bladder, urethra) and external genitalia. Blunt injury (road crashes, falls, blows, sports, rapid deceleration) or penetrating (gunshots, stabs, arrows).", simple: "In Jos (2012–2017) road traffic crashes caused most urological injuries; the urethra and kidney were the commonest sites." },
    { type: "image", src: "/learning/urotrauma-jos.jpg", caption: "Distribution of urological injuries in Jos, 2012–2017 (from the lecture)." },
    { type: "explain", line: "Haematuria is the hallmark of GU trauma, but its amount does not match severity, does not show the site, and may be absent in renal artery thrombosis or pedicle avulsion.", simple: "A kidney torn completely off its blood vessels can produce **no blood in the urine at all**. Never be reassured by clear urine after major trauma." },

    { type: "h", text: "2 · Kidney injury" },
    { type: "explain", line: "Children are more prone: relatively large kidneys, little perinephric fat, weak Gerota's fascia, soft lower ribs.", simple: "A child's kidney is less protected by fat and ribs, so a smaller blow can injure it." },
    { type: "explain", line: "Features: history of trauma, haematuria, flank pain; flank bruising, lower rib or transverse process fractures, entry wounds; generalised tenderness suggests bowel perforation, haemoperitoneum or urinary peritonitis.", simple: "Bruising over the loin or broken lower ribs should make you think of an injured kidney.", nurse: "ABCDE, two large cannulas, keep systolic BP > 90 mmHg, send PCV, U&E/creatinine, cross-match, urinalysis; save every urine sample to compare colour." },
    { type: "explain", line: "Imaging: FAST shows fluid around the kidney (cannot tell blood from urine); IVU once stable (leak and function of the other kidney); **CT urography** is best (grade, other kidney, other injuries).", simple: "Before any kidney is removed, the surgeon must confirm the **other kidney** exists and works." },
    { type: "image", src: "/learning/renal-injury-grades.jpg", caption: "AAST grades of renal injury (from the lecture), from I (contusion) to V (shattered kidney or torn vessels)." },
    { type: "table", head: ["Grade", "Injury"], rows: [
      ["I", "Contusion or subcapsular haematoma, no laceration"],
      ["II", "Cortical laceration < 1 cm deep"],
      ["III", "Laceration > 1 cm, no urine leak"],
      ["IV", "Into the collecting system, or vascular injury with contained haematoma"],
      ["V", "Shattered kidney or avulsed vessels"],
    ] },
    { type: "explain", line: "Most are managed non-operatively: all grade I–II, most grade III and non-vascular IV. Only ~50% of penetrating and < 5% of blunt injuries need surgery.", simple: "The kidney has a tough capsule and often stops bleeding by itself if the patient rests.", nurse: "Conservative care: **bed rest until the urine is clear**, catheter drainage, serial PCV and urine colour, repeat imaging at 48–72 h, watch for falling BP or rising pulse." },
    { type: "explain", line: "Operate for: penetrating injury (not absolute now), blunt injury with shock, other indications for laparotomy, vascular grade IV and grade V, failed conservative care. Options: renal repair or nephrectomy (total/partial).", simple: "Late complications include delayed bleeding, AV fistula, urinary fistula, hydronephrosis, **renovascular hypertension** and renal atrophy, so BP is followed up." },

    { type: "h", text: "3 · Ureteric injury" },
    { type: "explain", line: "< 1% of urological injuries; mostly penetrating or iatrogenic (gynaecological, obstetric, colonic surgery). Signs: fever, flank or lower abdominal pain, ileus, urine leak from the wound or vagina, flank mass.", simple: "Often missed: suspect it when a patient after pelvic surgery has **prolonged ileus, fever, flank pain or watery discharge from the vagina or wound**." },
    { type: "explain", line: "Diagnosis: methylene blue during surgery, ultrasound (urinoma, hydronephrosis), IVU/retrograde study, CT urography, isotope renogram. Treatment is operative: ureteroureterostomy, ureteric reimplantation, psoas hitch, Boari flap, transureteroureterostomy, etc.", simple: "Blue dye leaking into the operative field shows where the ureter is cut." },
    { type: "image", src: "/learning/ureteroureterostomy.jpg", caption: "Ureteroureterostomy (from the lecture): the cut ends are trimmed, spatulated and sewn together over a stent." },

    { type: "h", text: "4 · Bladder injury" },
    { type: "explain", line: "Features: lower abdominal pain, inability to pass urine, haematuria, suprapubic tenderness or swelling (extraperitoneal), urinary peritonitis (intraperitoneal). Pelvic fracture in 90%.", simple: "Investigate by **cystography with 300 ml contrast** or CT cystography. Raised urea with normal creatinine suggests urine leaking into the peritoneum and being absorbed." },
    { type: "image", src: "/learning/cystogram-extraperitoneal.jpg", caption: "Extraperitoneal bladder rupture on cystogram: contrast leaks around the bladder base (flame shape)." },
    { type: "image", src: "/learning/cystogram-intraperitoneal.jpg", caption: "Intraperitoneal rupture: contrast spreads between the bowel loops." },
    { type: "table", head: ["Type", "Treatment"], rows: [
      ["Intraperitoneal", "Surgical repair in 2 layers, drain, catheter"],
      ["Extraperitoneal", "Usually urethral catheter for ~10 days; surgery if bladder neck injury, bone fragments, rectal/vaginal tear, large clots or planned pelvic fixation"],
    ] },

    { type: "h", text: "5 · Urethral injury" },
    { type: "explain", line: "Signs: inability to pass urine, **blood at the external meatus** (most important), suprapubic swelling, perineal (butterfly) haematoma, extravasation of urine, **high-riding prostate** on rectal exam.", simple: "Anterior urethra injuries usually come from falls astride (straddle); posterior injuries come with pelvic fractures." },
    { type: "image", src: "/learning/urethrogram.jpg", caption: "Retrograde urethrogram (from the lecture) showing the site of contrast leak." },
    { type: "warn", text: "**Do not ask the patient to pass urine and do not insert a urethral catheter** when urethral injury is suspected: it can infect the haematoma and turn a partial tear into a complete one. Drain the bladder with a **suprapubic catheter**; repair is delayed about 3 months." },
    { type: "explain", line: "Investigation: retrograde urethrogram with 20–30 ml water-soluble contrast (not oil-based: irritant, allergy, oil embolism); pelvic X-ray. Complications: bleeding, abscess, **stricture**, incontinence, impotence.", simple: "Contrast is gently injected up the urethra; a leak shows exactly where the tear is." },

    { type: "h", text: "6 · Continued resuscitation in the ICU" },
    { type: "list", items: [
      "Assess stability and unresolved shock; **fluids are the mainstay**; vasopressors if no response.",
      "Transfuse to Hb 7–9 g/dl; ensure oxygenation and ventilation.",
      "Assess haemostasis and correct coagulopathy; monitor urine output and haematuria.",
      "**Prevent hypothermia:** warm room, dry and covered skin, warmed fluids and blood, humidified gases.",
    ] },
    { type: "tip", text: "**Lethal triad of trauma:** hypothermia + acidosis + coagulopathy. Each worsens the others, so keeping the patient warm is a life-saving nursing action." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Why is the degree of haematuria an unreliable guide in renal trauma?", "It does not correlate with severity or localise the injury, and may be absent in renal artery thrombosis or pedicle avulsion."],
      ["Why are children more prone to renal injury?", "Relatively larger kidneys, scant perinephric fat, underdeveloped Gerota's fascia and incompletely ossified lower ribs."],
      ["Outline the grades of renal injury.", "I contusion/subcapsular haematoma; II laceration < 1 cm; III laceration > 1 cm without extravasation; IV into the collecting system or contained vascular injury; V shattered kidney or vascular avulsion."],
      ["What is the conservative management of renal trauma?", "Bed rest until urine clears, bladder drainage, serial haematocrit and haematuria monitoring, repeat imaging at 48–72 h, ultrasound for collections; JJ stenting if needed."],
      ["List the clinical features of urethral injury.", "History of trauma, inability to void, blood at the external meatus, suprapubic swelling, perineal haematoma, urine extravasation, high-riding prostate on DRE, associated pelvic fracture."],
      ["Why must a urethral catheter be avoided in suspected urethral injury and what is done instead?", "It may infect a sterile haematoma and convert a partial into a complete tear; a suprapubic cystostomy is done, with delayed urethral reconstruction at about 3 months."],
      ["Differentiate intraperitoneal from extraperitoneal bladder rupture and their treatment.", "Intraperitoneal: contrast between bowel loops, urinary peritonitis; treated by surgical repair. Extraperitoneal: contrast around the bladder base; usually treated with urethral catheter drainage for about 10 days."],
      ["How is hypothermia prevented in the trauma patient in ICU?", "Warm room, keep skin dry and covered, avoid unnecessary exposure, give warmed fluids and blood, use humidified warmed gases."],
    ] },
  ],
};
