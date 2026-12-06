// Bowel obstruction and gangrene: ICU management, explained from the JUTH surgery lecture.
export const BOWEL_LESSON = {
  id: "bowel-obstruction-gangrene-icu-explained",
  title: "Bowel obstruction and gangrene: ICU management explained",
  summary: "Mechanical vs adynamic obstruction, causes, simple vs strangulated and closed-loop obstruction, ileus, pseudo-obstruction, mesenteric infarction, cardinal features, investigations, drip-and-suck, surgery, complications and ICU considerations.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Each part of the lecture is followed by **what it means in simple words** and **what the nurse does**. Intestinal obstruction is a common surgical emergency in Nigeria (hernias, adhesions, volvulus)." },
    { type: "key", items: [["Cardinal features", "pain, vomiting, distension, constipation"], ["Mechanical", "colicky pain, loud bowel sounds"], ["Ileus", "no pain, silent abdomen"], ["Conservative care", "\"drip and suck\""], ["Strangulation", "surgical emergency"]] },

    { type: "h", text: "1 · Definition and classification" },
    { type: "image", src: "/learning/bowel-anatomy.jpg", caption: "Small and large bowel anatomy (from the lecture)." },
    { type: "explain", line: "Intestinal obstruction is interruption of the normal flow of intestinal contents.", simple: "Food, fluid and gas cannot pass along the bowel, either because something blocks it or because the bowel stops moving." },
    { type: "table", head: ["Classification", "Types"], rows: [
      ["By mechanism", "**Mechanical (dynamic):** peristalsis works against a blockage. **Adynamic (ileus):** peristalsis absent or ineffective, no blockage"],
      ["By level", "Small bowel (high or low), large bowel"],
      ["By degree", "Complete or incomplete (partial)"],
      ["By blood supply", "Simple (blood supply intact) or strangulated (blood supply cut off)"],
    ] },
    { type: "table", head: ["Site of cause", "Examples"], rows: [
      ["Outside the wall (extramural)", "**Hernias**, **adhesions** (from previous surgery), volvulus, tumour deposits, abscess, endometriosis"],
      ["In the wall (intramural)", "Atresia (newborns), strictures, tumours (e.g. colon cancer)"],
      ["Inside the lumen (intraluminal)", "Faecal impaction, swallowed foreign bodies, bezoars, gallstones, **Ascaris worms** (children)"],
      ["Adynamic", "Paralytic ileus, mesenteric vascular occlusion, pseudo-obstruction"],
    ] },
    { type: "image", src: "/learning/bowel-obstruction-causes.jpg", caption: "Common causes (from the lecture): hernia, adhesions, intussusception and volvulus." },

    { type: "h", text: "2 · What happens" },
    { type: "explain", line: "Simple obstruction: the bowel above dilates with gas and fluid, peristalsis first increases then fails, absorption falls and secretion rises.", simple: "Litres of fluid are trapped inside the swollen bowel and lost from the circulation: the patient becomes **dehydrated** even if they are not vomiting much." },
    { type: "image", src: "/learning/bowel-obstruction-pathway.jpg", caption: "Pathophysiology (from the lecture): proximal dilatation, fluid sequestration, dehydration and electrolyte loss." },
    { type: "explain", line: "Strangulation: the blood supply is compromised (hernial orifice or band, volvulus, intussusception, closed-loop obstruction, mesenteric infarction). Venous flow stops first (congestion), bacteria and toxins cross into the peritoneum and blood, then arterial supply fails → infarction and **gangrene**.", simple: "Dead bowel turns dark purple or black, may perforate, and releases bacteria into the blood (**septic shock**)." },
    { type: "image", src: "/learning/gangrenous-bowel.jpg", caption: "Gangrenous bowel at operation (from the lecture): dark, dead bowel that must be removed." },
    { type: "explain", line: "Closed-loop obstruction: the bowel is blocked at both ends, e.g. colon cancer with a competent ileocaecal valve, or volvulus.", simple: "Gas and fluid have no escape, pressure rises fast and the bowel can burst. The caecum is the commonest site of perforation." },
    { type: "explain", line: "Paralytic ileus: failure of peristalsis from neuromuscular failure. Causes: surgery, infection, spine or rib fractures, retroperitoneal bleeding, low potassium, uraemia.", simple: "No colicky pain; the abdomen is distended and **silent** (or has faint tinkling sounds)." },
    { type: "explain", line: "Pseudo-obstruction: colonic obstruction without a mechanical cause; seen in diabetes, myxoedema, uraemia, hypokalaemia, sepsis, trauma, shock and drugs (tricyclics, phenothiazines, levodopa, laxative abuse). Mesenteric infarction: thrombosis or embolism of the superior mesenteric vessels; usually fatal.", simple: "Mesenteric infarction gives **severe pain out of proportion to the examination findings**, often in an elderly patient with atrial fibrillation." },

    { type: "h", text: "3 · Clinical features and investigations" },
    { type: "table", head: ["Cardinal feature", "Notes"], rows: [
      ["Pain", "Colicky in mechanical; absent in ileus; constant and severe in strangulation"],
      ["Vomiting", "Early and bilious in high small-bowel obstruction; late and faeculent in low obstruction"],
      ["Distension", "Marked in low and large-bowel obstruction"],
      ["Absolute constipation", "No faeces or flatus; early in large-bowel obstruction"],
    ] },
    { type: "explain", line: "Examination: dehydration, fever, tachycardia, hypotension, distension, scars (adhesions), tympanic abdomen, increased bowel sounds; **check all hernial orifices**; rectal examination.", simple: "**Signs of strangulation:** fever, rising pulse, constant pain, tenderness and guarding, a tender irreducible hernia, raised white cells." },
    { type: "explain", line: "Investigations: PCV, U&E, FBC, chest X-ray (free air), erect and supine abdominal X-rays, CT abdomen.", simple: "X-ray: **dilated loops with multiple air-fluid levels**; small bowel shows rungs (valvulae) across the full width, large bowel shows haustra that do not cross." },
    { type: "image", src: "/learning/bowel-obstruction-xray.jpg", caption: "Supine and erect abdominal X-rays of intestinal obstruction (from the lecture)." },

    { type: "h", text: "4 · Management" },
    { type: "explain", line: "Problems at presentation: pain, fluid and electrolyte imbalance, acidosis or alkalosis, possible sepsis. Aims: relieve discomfort, restore fluid, acid-base and electrolytes, treat the cause.", simple: "Treat the patient first (pain, fluids, salts), then find and treat the cause." },
    { type: "list", items: [
      "**Decompression (\"suck\"):** nasogastric tube on free drainage with regular aspiration.",
      "**Replacement (\"drip\"):** IV fluids (normal saline/Ringer's) with potassium as needed; urinary catheter and hourly urine.",
      "**Special measures:** flatus tube (sigmoid volvulus), air/barium enema reduction (intussusception in children).",
      "**Analgesia, antibiotics** if strangulation suspected; nil by mouth.",
    ] },
    { type: "explain", line: "Assess the patient on conservative treatment frequently: relief of vomiting and pain, better vital signs, falling NG aspirate and abdominal girth, return of bowel sounds and flatus.", simple: "These signs tell you whether the obstruction is settling or whether surgery is needed.", nurse: "Chart NG aspirate, urine and IV fluids hourly; measure abdominal girth at the same mark each time; record pulse and temperature; report rising pulse, fever or increasing pain (strangulation)." },
    { type: "explain", line: "Surgery when: the underlying disease needs it (obstructed hernia, obstructing cancer), no improvement with conservative care, or signs of strangulation or peritonitis.", simple: "Adhesive obstruction often settles with drip and suck; a strangulated hernia never does." },
    { type: "list", items: ["Hypovolaemic and septic **shock**; dehydration.", "Low potassium and sodium; alkalosis or acidosis.", "Peritonitis and septicaemia.", "Renal, respiratory and multiple organ failure."] },

    { type: "h", text: "5 · ICU considerations" },
    { type: "explain", line: "ICU patients can develop obstruction that is diagnosed late; their illnesses are risk factors for ileus; post-operative patients may need ICU after difficult surgery; and obstruction itself can cause complications needing ICU care.", simple: "Sedated, ventilated patients cannot complain of pain, so watch for **rising NG aspirates, distension, absent bowel sounds and feed intolerance**.", nurse: "Correct potassium and magnesium, minimise opioids where possible, mobilise early, monitor intra-abdominal pressure (bladder pressure) in severe distension." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define intestinal obstruction and classify it.", "Interruption of the normal flow of intraluminal contents. Classified as mechanical (dynamic) or adynamic (ileus); small or large bowel; complete or incomplete; simple or strangulated."],
      ["List five causes of mechanical intestinal obstruction.", "Hernias, adhesions, volvulus, intussusception, tumours, strictures, faecal impaction, foreign bodies, gallstones, Ascaris worms, atresia."],
      ["What are the cardinal features of intestinal obstruction?", "Colicky abdominal pain, vomiting, abdominal distension and absolute constipation."],
      ["Differentiate mechanical obstruction from paralytic ileus.", "Mechanical: colicky pain, increased (tinkling) bowel sounds, a physical cause. Ileus: no colicky pain, absent bowel sounds, caused by neuromuscular failure (surgery, infection, hypokalaemia, uraemia)."],
      ["What are the signs of strangulation?", "Constant severe pain, fever, tachycardia, localised tenderness and guarding, tender irreducible hernia, leucocytosis, shock."],
      ["Outline the conservative management and its monitoring.", "Nil by mouth, NG decompression, IV fluid and electrolyte replacement, catheter and hourly urine, analgesia; monitor pain, vomiting, vital signs, NG aspirate, abdominal girth, bowel sounds and passage of flatus."],
      ["List the indications for surgery.", "Underlying surgical disease (obstructed hernia, obstructing carcinoma), failure of conservative treatment, signs of strangulation or peritonitis."],
    ] },
  ],
};
