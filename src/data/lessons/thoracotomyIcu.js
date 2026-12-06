// Thoracotomy and ICU management (incl. underwater-seal drainage), explained from the JUTH surgery lecture.
export const THORACOTOMY_LESSON = {
  id: "thoracotomy-icu-management-explained",
  title: "Thoracotomy and ICU management explained",
  summary: "Thoracotomy vs thoracostomy, the four standard incisions, indications, complications (atelectasis, bronchopleural fistula, AF), post-op ICU care, underwater-seal drainage and chest tube removal.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. Chest drain care is a favourite OSCE and exam topic." },
    { type: "key", items: [["Urine target", "> 30 ml/h"], ["Position", "10 – 15° head up (Fowler's)"], ["Remove drain when", "no air leak, lung expanded, < 50 ml/24 h"], ["Clamps at bedside", "2"], ["Commonest arrhythmia", "atrial fibrillation (> 50 years)"]] },

    { type: "h", text: "1 · Definitions and incisions" },
    { type: "explain", line: "Thoracotomy: an incision made to give the best access to the organs inside the chest. Thoracostomy: a small opening in the chest wall to place a chest tube for drainage of air, blood, pus or fluid.", simple: "**-otomy** = cutting into (an operation to open the chest). **-ostomy** = making an opening (a chest drain)." },
    { type: "table", head: ["Incision", "Where", "Used for"], rows: [
      ["Posterolateral", "Side and back, along a rib", "Pleura, bronchus, lungs, oesophagus, descending aorta"],
      ["Anterolateral", "Over the 5th rib, from sternum curving below the breast", "Pericardium, anterior mediastinal tumours; emergency (resuscitative) thoracotomy"],
      ["Median sternotomy", "Suprasternal notch to below the xiphoid; sternum split with a saw, bone wax for bleeding", "Heart, ascending aorta, thymus"],
      ["Thoraco-abdominal", "Lower posterolateral extended across the costal margin towards the umbilicus", "Left: oesophago-gastric surgery, ruptured spleen. Right: lacerated liver"],
    ] },
    { type: "image", src: "/learning/thoracotomy-posterolateral.jpg", caption: "Posterolateral thoracotomy incision (from the lecture)." },
    { type: "image", src: "/learning/thoracotomy-anterolateral.jpg", caption: "Anterolateral thoracotomy: curving below the breast over the 5th rib." },
    { type: "image", src: "/learning/median-sternotomy.jpg", caption: "Median sternotomy: down the middle of the breastbone." },
    { type: "explain", line: "Indications: congenital heart and lung disease, tumours of the chest organs and wall, chest infections (decortication), trauma, open cardiac surgery, open cardiac massage.", simple: "**Decortication** = peeling off the thick infected rind around a lung trapped by empyema so it can expand again." },

    { type: "h", text: "2 · Complications" },
    { type: "table", head: ["Complication", "Clues", "Management"], rows: [
      ["Haemorrhage", "Primary (during surgery), reactionary (first 24 h), secondary (7–10 days, infection)", "Replace blood; re-explore if heavy"],
      ["Sputum retention / atelectasis (commonest)", "Breathless, fast pulse, cyanosis, absent breath sounds, mediastinum pulled **towards** the collapsed side", "Physiotherapy; bronchoscopy and suction if severe"],
      ["Bronchopleural fistula", "Coughing up large amounts of blood-stained or pus-like sputum, shock, AF; fluid level in the space drops", "Drain the space, antibiotics; repair the bronchial stump"],
      ["Post-pneumonectomy empyema", "Fever, pus in the space", "Aspiration or drain, antibiotics into the space"],
      ["Arrhythmias", "AF, mostly over 50 years", "Rate control (lecture: digoxin loading)"],
      ["Cardiac arrest", "Asystole or VF; unconscious, no carotid pulse", "CPR (see BLS lesson)"],
      ["Wound disruption", "Muscle or full-thickness breakdown", "Debride and re-suture under antibiotics"],
    ] },
    { type: "warn", text: "A **bronchopleural fistula** after pneumonectomy can **drown** the patient: fluid from the empty space pours into the remaining lung. Lie the patient **on the operated side** (fistula side down) and call for help immediately." },

    { type: "h", text: "3 · Post-operative ICU care" },
    { type: "explain", line: "Aims: adequate ventilation, normal blood volume and effective renal function.", simple: "Breathing, blood and kidneys: everything in the post-op chart supports these three." },
    { type: "list", items: [
      "**Oxygen** and close vital-sign monitoring; **propped up 10–15°** (Fowler's).",
      "**Urine > 30 ml/h**; fluids (lecture: 2 L 5% dextrose + 1 L Ringer's), blood loss replaced volume for volume.",
      "**Narrow dressing** so most of the chest can be examined.",
      "**Good analgesia** (lecture: omnopon; today often epidural or PCA) so the patient can breathe deeply and cough.",
      "**Breathing and coughing exercises** with the physiotherapist as soon as conscious; bronchodilators and steam for bronchospasm.",
      "**Prophylactic antibiotics; early mobilisation.**",
      "**After pneumonectomy:** lie on the operated side; keep the mediastinum central by adjusting air in the space so pressure stays atmospheric (Maxwell box and manometer swinging equally either side of zero). **No suction** on a pneumonectomy drain.",
    ] },

    { type: "h", text: "4 · Underwater-seal drainage" },
    { type: "explain", line: "Purpose: remove fluid and air to achieve prompt, sustained re-expansion of the lung. Used after every intrathoracic operation except pneumonectomy, where fluid is needed to fill the space.", simple: "Air leak expected (e.g. lobectomy) → an **apical** tube for air plus a **basal** tube for fluid. No air leak expected → one basal tube." },
    { type: "image", src: "/learning/underwater-seal.jpg", caption: "Simple underwater-seal bottle (from the lecture): the tube from the patient ends under water, so air and fluid can leave but cannot return." },
    { type: "image", src: "/learning/three-bottle-suction.jpg", caption: "Suction system (from the lecture): water seal, suction-control (breaking) bottle and trap bottle connected to the pump." },
    { type: "explain", line: "Suction drainage: water seal next to the patient, a suction-breaking (control) bottle with a standpipe, and a trap bottle protecting the pump. The water column height in the standpipe sets the maximum suction.", simple: "The control bottle **must bubble gently** during breathing; if it does not, the suction is not reaching the set level: pump too weak, a leak in the system, or a very large air leak." },
    { type: "list", items: [
      "Bottle large enough for 500–600 ml above the initial water; **always below chest level**.",
      "**Clamp the tube** only when moving, changing or if the bottle breaks; keep **two clamps at the bedside**.",
      "Tube rigid, not too long, fixed to the dressing; **tape all junctions**.",
      "**Oscillation (swinging)** of the water column = tube patent. No swinging or sudden stop of drainage = blocked or displaced tube.",
      "Assess comfort, breathlessness, chest movement, breath sounds, amount and type of drainage; regular chest X-rays.",
    ] },
    { type: "explain", line: "Removal when: no air leak, lung fully expanded on X-ray, drainage < 50 ml/24 h. Patient breathes in deeply and holds, the tube is pulled out, a Vaseline gauze seal applied for 24 h; chest X-ray 24–48 h later.", simple: "Holding the breath at full inspiration (or a Valsalva) stops air being sucked in through the hole as the tube comes out.", nurse: "Explain and give analgesia first; have Vaseline gauze ready; observe breathing afterwards and report breathlessness (possible pneumothorax)." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate thoracotomy from thoracostomy.", "Thoracotomy is an incision to open the chest for access to intrathoracic organs; thoracostomy is a small opening in the chest wall to place a chest tube for drainage."],
      ["Name the four standard thoracotomy incisions and one use of each.", "Posterolateral (lungs, oesophagus), anterolateral (pericardium, anterior mediastinum), median sternotomy (heart, ascending aorta), thoraco-abdominal (oesophago-gastric surgery, ruptured spleen/liver)."],
      ["List six complications of thoracotomy.", "Haemorrhage, bronchospasm, sputum retention, atelectasis, bronchopleural fistula, post-pneumonectomy empyema, arrhythmias (AF), cardiac arrest, wound disruption."],
      ["Outline the post-operative care of a thoracotomy patient in ICU.", "Oxygen, vital signs, Fowler's position 10–15°, urine > 30 ml/h, fluids and blood replacement, narrow dressing, analgesia, chest physiotherapy and coughing, bronchodilators, prophylactic antibiotics, early ambulation, chest drain care; after pneumonectomy lie on the operated side and keep the mediastinum central."],
      ["Describe the care of an underwater-seal chest drain.", "Bottle below chest level with adequate capacity; two clamps at bedside, clamp only when moving/changing or broken; tubing secured, junctions taped, no kinks; check oscillation and drainage; assess patient and breath sounds; regular chest X-ray."],
      ["When and how is a chest tube removed?", "When the air leak has stopped, the lung is fully expanded and drainage is < 50 ml/24 h. The patient inspires deeply and holds the breath, the tube is withdrawn and a Vaseline gauze seal applied; chest X-ray after 24–48 h."],
      ["Why is a pneumonectomy space not routinely drained to suction?", "Fluid must fill the empty space; suction would shift the mediastinum and compress or over-expand the remaining lung."],
    ] },
  ],
};
