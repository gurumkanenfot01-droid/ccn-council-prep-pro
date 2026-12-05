// The unconscious patient, GCS and raised intracranial pressure, explained line by line
// (CCN 412 neurology; CCN 421 care of the unconscious patient).
export const UNCONSCIOUS_LESSON = {
  id: "unconscious-explained",
  title: "Unconscious patient, GCS and raised ICP explained",
  summary: "Glasgow Coma Scale scoring, pupils, causes of coma, raised intracranial pressure, Cushing's triad and full nursing care of the unconscious patient.",
  minutes: 20,
  blocks: [
    { type: "p", text: "Each line is followed by **what it means in simple words** and **what the nurse does**. The unconscious patient cannot protect any of their own needs: the nurse does it all." },
    { type: "key", items: [["GCS range", "3 – 15"], ["Coma", "GCS ≤ 8"], ["Normal ICP", "5 – 15 mmHg"], ["CPP", "MAP − ICP; target 60 – 70"], ["Head of bed", "30°, neck straight"]] },

    { type: "h", text: "1 · What unconsciousness is" },
    { type: "explain", line: "Unconsciousness is a state of depressed cerebral function in which the patient cannot respond to sensory stimuli.", simple: "The brain is \"switched down\". The deeper it is, the stronger the stimulus needed to get any response, until there is none at all (coma)." },
    { type: "explain", line: "Causes: remember AEIOU TIPS.", simple: "• **A**lcohol · **E**pilepsy, electrolytes, encephalopathy · **I**nsulin (hypo/hyperglycaemia) · **O**verdose, oxygen lack · **U**raemia.\n• **T**rauma, temperature · **I**nfection (meningitis, sepsis) · **P**sychiatric, poisoning · **S**troke, shock, space-occupying lesion.", nurse: "**Check blood glucose in every unconscious patient straight away.** Hypoglycaemia is quick to fix and kills brain cells if missed." },

    { type: "h", text: "2 · Glasgow Coma Scale (GCS)" },
    { type: "figure", name: "gcsScale", caption: "Score each part separately, then add them up. Always report the parts, e.g. E2 V3 M5 = 10." },
    { type: "table", head: ["Score", "Eyes (E)", "Verbal (V)", "Motor (M)"], rows: [
      ["6", "—", "—", "Obeys commands"],
      ["5", "—", "Orientated", "Localises pain"],
      ["4", "Open spontaneously", "Confused", "Withdraws from pain"],
      ["3", "Open to voice", "Inappropriate words", "Abnormal flexion (decorticate)"],
      ["2", "Open to pain", "Incomprehensible sounds", "Extension (decerebrate)"],
      ["1", "None", "None", "None"],
    ] },
    { type: "explain", line: "Apply a central painful stimulus (trapezius squeeze or supraorbital pressure) when the patient does not respond to voice.", simple: "A central stimulus tests the **brain**. Pressing a fingernail tests a spinal reflex, which can move the hand even if the brain is not working." },
    { type: "explain", line: "Intubated patients: record the verbal score as \"T\" (e.g. E3 VT M5).", simple: "A patient with a tube cannot speak, so the verbal part cannot be scored. Write T instead of guessing." },
    { type: "explain", line: "A fall of 2 or more points is a significant deterioration.", simple: "The trend matters more than one score. A drop from 14 to 12 can mean a bleed is expanding.", nurse: "Report it immediately, check pupils and vital signs, and keep the airway safe." },
    { type: "tip", text: "**Abnormal flexion (decorticate)** = arms bent inwards to the \"core\". **Extension (decerebrate)** = arms straight and turned out: a worse sign, meaning the brainstem is affected." },

    { type: "h", text: "3 · Pupils" },
    { type: "explain", line: "Check size, equality and reaction to light in both pupils.", simple: "Normal pupils are 2–5 mm, equal and brisk to light.\n• **One large, fixed pupil**: the 3rd nerve is squeezed on that side, often by a bleed causing brain herniation: **emergency**.\n• **Both pinpoint**: opioid overdose or pontine bleed.\n• **Both fixed and dilated**: severe brain damage or very late stage." },

    { type: "h", text: "4 · Raised intracranial pressure (ICP)" },
    { type: "explain", line: "The skull is a closed box containing brain, blood and CSF (Monro–Kellie doctrine).", simple: "The skull cannot stretch. If one part grows (a bleed, swelling, tumour), something else must leave. When the spare space is used up, the pressure rises quickly and squeezes the brain." },
    { type: "explain", line: "Cerebral perfusion pressure (CPP) = MAP − ICP.", simple: "This is the pressure that actually pushes blood into the brain. Example: MAP 80, ICP 25 → CPP 55, **too low**. So in raised ICP we must keep the BP up, not just lower the ICP." },
    { type: "explain", line: "Early signs: headache, vomiting, restlessness, falling GCS. Late sign: Cushing's triad.", simple: "**Cushing's triad:** rising (widening) **BP**, **slow pulse** and **irregular breathing**. It means the brainstem is being compressed and herniation is close.", nurse: "This is an emergency: call the doctor at once, protect the airway, prepare mannitol or hypertonic saline as ordered." },
    { type: "h", text: "How the nurse keeps the ICP down" },
    { type: "list", items: [
      "**Head of bed 30°** with the head in the midline, so venous blood drains from the brain.",
      "**Nothing tight around the neck:** loosen ETT ties and collars; avoid neck flexion.",
      "**Avoid hip flexion above 90°**, coughing, straining and the Valsalva manoeuvre (stool softeners).",
      "**Suction only when needed**, 10–15 seconds, pre-oxygenate.",
      "**Keep PaCO₂ 35–40 mmHg:** high CO₂ widens brain vessels and raises ICP.",
      "**Normal temperature and glucose; treat seizures fast.**",
      "**Space out care** and keep the room calm: clustered care raises ICP.",
      "**Osmotic therapy as ordered:** mannitol 0.25–1 g/kg; monitor urine output and serum osmolality.",
    ] },

    { type: "h", text: "5 · Nursing care of the unconscious patient (head to toe)" },
    { type: "table", head: ["Need", "What the nurse does"], rows: [
      ["Airway", "Lateral (recovery) position or airway adjunct; suction; intubate if GCS ≤ 8"],
      ["Breathing", "O₂ as prescribed, SpO₂, ABG, chest physiotherapy"],
      ["Circulation", "Vital signs, fluid balance chart, DVT prophylaxis"],
      ["Neuro", "GCS and pupils hourly (or as ordered); seizure precautions"],
      ["Eyes", "Tape lids closed or use eye pads; lubricating drops; check for corneal drying"],
      ["Mouth", "Oral care 2–4 hourly; chlorhexidine; keep lips moist"],
      ["Nutrition", "NG tube feeding; check tube position before each feed"],
      ["Skin", "Turn every 2 hours; pressure-relieving mattress; Braden score"],
      ["Bladder/bowel", "Catheter care; bowel chart; prevent constipation"],
      ["Joints", "Passive range-of-motion exercises; splints to prevent foot drop"],
      ["Safety", "Cot sides; never leave on the back without airway protection"],
      ["Communication", "Talk to the patient during care: hearing may remain; support the family"],
    ] },
    { type: "warn", text: "Never give anything by mouth to an unconscious patient: they cannot swallow safely, so it goes into the lungs (aspiration pneumonia)." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["A patient opens the eyes to pain, makes incomprehensible sounds and withdraws from pain. What is the GCS?", "E2 V2 M4 = 8. This is coma: the airway must be protected."],
      ["What are the three components of Cushing's triad?", "Hypertension (widening pulse pressure), bradycardia and irregular respiration: a late sign of raised ICP and impending herniation."],
      ["Calculate the CPP when MAP is 90 mmHg and ICP 30 mmHg.", "CPP = MAP − ICP = 90 − 30 = 60 mmHg (lower limit of the target)."],
      ["List six nursing measures to reduce ICP.", "Head of bed 30° with head midline; avoid neck and hip flexion; loosen tight ties; avoid straining (stool softeners); suction briefly with pre-oxygenation; keep PaCO₂ normal; treat fever and seizures; cluster care carefully and keep calm; give osmotic therapy as ordered."],
      ["Why must blood glucose be checked in every unconscious patient?", "Hypoglycaemia is a common, rapidly reversible cause of coma that causes permanent brain damage if missed."],
      ["Outline the eye care of the unconscious patient.", "The blink reflex is lost: keep the lids closed with tape or pads, instil lubricating drops/ointment as prescribed, and check for redness or corneal ulcer."],
      ["What does a unilateral fixed dilated pupil indicate?", "Compression of the third cranial nerve on that side, usually from an expanding lesion causing tentorial herniation: an emergency."],
    ] },
  ],
};
