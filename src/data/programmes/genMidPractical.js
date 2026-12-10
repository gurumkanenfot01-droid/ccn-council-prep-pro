// OSCE stations, viva equipment and quick-reference topics for the General
// Nursing (gen) and Midwifery (mid) sites. Loaded only by those sites.

function station(practiceCategory, meta, sections) {
  let n = 0, total = 0;
  const out = sections.map(([label, rows]) => ({
    label,
    steps: rows.map(([marks, activity, explanation]) => { n += 1; total += marks; return { no: n, marks, activity, explanation }; }),
  }));
  return { source: "Practical checklist (standard nursing/midwifery practice)", practiceCategory, diagramIds: [], ...meta, totalMarks: total, sections: out };
}

const OPEN = ["Introduction and preparation", [
  [1, "Greet the patient, introduce yourself and confirm identity (name, date of birth, ID band)", "Correct identification prevents errors and builds trust."],
  [1, "Explain the procedure and obtain consent", "Patients have the right to understand and agree."],
  [1, "Perform hand hygiene and provide privacy", "Hand hygiene prevents infection; privacy maintains dignity."],
  [1, "Gather and check equipment", "Prepared equipment saves time and prevents leaving the patient."],
]];
const CLOSE = ["Completion", [
  [1, "Leave the patient comfortable and safe with the call bell in reach", "Comfort and safety are part of every procedure."],
  [1, "Dispose of waste and sharps correctly and perform hand hygiene", "Prevents injury and infection."],
  [1, "Document findings and report abnormalities", "Records are legal evidence and allow continuity of care."],
]];

const FOUND = "GNS 111–221 · Foundation of Nursing", MED = "GNS 122–320 · Medical-Surgical Nursing", PHARM = "GNS 125–223 · Pharmacology", INF = "GNS 124 · Microbiology & Infection Control", MCH = "GNS 312/321 · Child Health";

export const GEN_OSCE = [
  station(FOUND, { slug: "gen-vital-signs", title: "Taking vital signs (TPR and BP)", category: "Assessment",
    scenario: "Mr A, 54 years, was admitted with fever. Check and record his temperature, pulse, respiration and blood pressure, and interpret your findings." }, [
    OPEN,
    ["Measurement", [
      [1, "Take the temperature with the correct method (e.g. axillary for 3–5 min or digital/tympanic as per device)", "Correct technique gives accurate readings."],
      [2, "Count the radial pulse for a full minute, noting rate, rhythm and volume", "Counting a full minute detects irregularities."],
      [2, "Count respirations for a full minute without the patient knowing, noting depth and pattern", "Patients change their breathing when they know it is being counted."],
      [1, "Apply the correct cuff size on the bare upper arm at heart level, 2–3 cm above the antecubital fossa", "Wrong cuff size or arm position gives false readings."],
      [2, "Palpate the brachial pulse, inflate 20–30 mmHg above where it disappears, deflate 2–3 mmHg per second and record systolic (first sound) and diastolic (sound disappears)", "Slow deflation gives an accurate reading."],
    ]],
    ["Interpretation", [
      [2, "Compare with normal values (T 36.5–37.5 °C, P 60–100, R 12–20, BP ≈ 120/80) and report abnormal results", "The nurse must act on abnormal findings."],
    ]],
    CLOSE,
  ]),
  station(INF, { slug: "gen-handwashing", title: "Hand washing (WHO technique)", category: "Infection control",
    scenario: "Demonstrate social/clinical hand washing before carrying out a dressing." }, [
    ["Preparation", [
      [1, "Remove rings and watch, roll sleeves to the elbows, nails short", "Jewellery and long nails harbour bacteria."],
      [1, "Wet hands under running water and apply enough soap to cover all surfaces", "Adequate soap is needed to reach every surface."],
    ]],
    ["The six steps", [
      [1, "Palm to palm", "Cleans the palms."], [1, "Right palm over left dorsum with fingers interlaced and vice versa", "Cleans the backs of the hands."],
      [1, "Palm to palm with fingers interlaced", "Cleans between the fingers."], [1, "Backs of fingers to opposing palms with fingers interlocked", "Cleans the knuckles."],
      [1, "Rotational rubbing of each thumb", "Thumbs are often missed."], [1, "Rotational rubbing of fingertips in the opposite palm", "Fingertips carry the most bacteria."],
    ]],
    ["Finish", [
      [1, "Rinse thoroughly and dry with a single-use towel; turn off the tap with the towel/elbow", "Prevents re-contamination."],
      [1, "State the duration (40–60 seconds for soap and water) and the 5 moments of hand hygiene", "Shows knowledge of when to wash hands."],
    ]],
  ]),
  station(INF, { slug: "gen-wound-dressing", title: "Aseptic wound dressing", category: "Infection control",
    scenario: "Mrs B had a laparotomy 3 days ago. Clean and dress the wound using aseptic technique." }, [
    OPEN,
    ["Procedure", [
      [1, "Assess pain and give analgesia if needed beforehand", "Comfort and cooperation."],
      [1, "Clean the trolley; open the sterile pack without touching the inside", "Creates a sterile field."],
      [1, "Remove the old dressing with clean gloves, observe it, discard, then hand hygiene and sterile gloves", "The old dressing is contaminated."],
      [2, "Assess the wound: size, edges, exudate, colour, smell, signs of infection", "Assessment guides treatment."],
      [2, "Clean from the cleanest to the dirtiest area (incision outwards), one swab per stroke", "Prevents bringing bacteria into the wound."],
      [1, "Apply a sterile dressing and secure it", "Protects the wound."],
    ]],
    CLOSE,
  ]),
  station(PHARM, { slug: "gen-im-injection", title: "Intramuscular injection", category: "Medication",
    scenario: "Give ceftriaxone 1 g IM as prescribed to Mr C. Demonstrate safe administration." }, [
    OPEN,
    ["Checks", [
      [2, "Check the prescription: right patient, drug, dose, route, time; check allergies and expiry", "The rights of administration prevent errors."],
      [1, "Reconstitute/draw up correctly with a new needle and syringe", "Sterility and accurate dose."],
    ]],
    ["Administration", [
      [2, "Choose the site (ventrogluteal preferred, or deltoid/vastus lateralis) and locate landmarks", "Correct site avoids nerves and vessels (e.g. sciatic nerve)."],
      [1, "Clean the site, stretch the skin (or Z-track), insert at 90°", "Z-track reduces leakage and irritation."],
      [1, "Inject slowly about 1 ml per 10 seconds; withdraw and apply gentle pressure", "Reduces pain."],
      [1, "Dispose of the needle immediately into the sharps box without recapping", "Prevents needlestick injury."],
      [1, "Observe for reactions (anaphylaxis) for at least 15–30 minutes", "Antibiotics can cause anaphylaxis."],
    ]],
    CLOSE,
  ]),
  station(MED, { slug: "gen-catheterisation", title: "Female urethral catheterisation", category: "Elimination",
    scenario: "Mrs D has acute urinary retention. Pass an indwelling urethral catheter." }, [
    OPEN,
    ["Procedure", [
      [1, "Position supine with knees bent and apart; protect the bed", "Gives access and dignity."],
      [2, "Open the sterile pack, put on sterile gloves, clean the labia and meatus front to back with one swab per stroke", "Front to back avoids carrying bowel organisms to the urethra."],
      [1, "Lubricate the catheter (anaesthetic gel) and insert gently until urine flows, then advance a further 2–3 cm", "Ensures the balloon is in the bladder before inflation."],
      [1, "Inflate the balloon with sterile water to the stated volume and gently withdraw until resistance is felt", "Water (not saline) avoids crystal blockage."],
      [1, "Connect to a closed drainage bag below bladder level and secure to the thigh", "Prevents back-flow and traction."],
      [1, "Record the residual volume, catheter size, balloon volume and date", "Documentation for review and removal."],
    ]],
    CLOSE,
  ]),
  station(MED, { slug: "gen-ng-tube", title: "Passing a nasogastric tube", category: "Nutrition",
    scenario: "Mr E needs nasogastric feeding after a stroke. Pass an NG tube and confirm its position." }, [
    OPEN,
    ["Procedure", [
      [1, "Sit the patient upright with the head slightly flexed", "Eases passage into the oesophagus."],
      [1, "Measure the tube from nose tip to earlobe to xiphisternum (NEX) and mark it", "Ensures the tip reaches the stomach."],
      [1, "Lubricate the tip and pass gently along the floor of the nostril; ask the patient to swallow (sips of water if safe)", "Swallowing closes the airway."],
      [2, "Stop and withdraw if coughing, cyanosis or distress occurs", "These suggest the tube is in the airway."],
      [2, "Confirm position by aspirating and testing pH (≤ 5.5) or by X-ray; never use the 'whoosh' test alone", "Feeding into the lungs is fatal."],
      [1, "Secure the tube and record the length at the nostril", "Detects displacement later."],
    ]],
    CLOSE,
  ]),
  station(MCH, { slug: "gen-immunisation", title: "Giving a vaccine to a child (immunisation clinic)", category: "Child health",
    scenario: "A 6-week-old baby attends the clinic. Give the due vaccines and counsel the mother." }, [
    OPEN,
    ["Assessment", [
      [1, "Check the child health card for vaccines due (6 weeks: Penta 1, OPV 1, PCV 1, Rota 1, IPV)", "Ensures the right vaccines at the right age."],
      [1, "Screen for contraindications (severe illness, previous severe reaction)", "Minor illness is not a reason to delay."],
      [1, "Check vaccines: name, expiry, vaccine vial monitor, cold chain", "Heat-damaged vaccines do not protect."],
    ]],
    ["Administration", [
      [1, "Give oral vaccines first (OPV drops, rotavirus)", "Oral vaccines before injections keep the baby calm."],
      [2, "Give Penta and PCV IM into the anterolateral thighs (different thighs) with correct technique", "The vastus lateralis is the safe site in infants."],
      [1, "Dispose of syringes in a safety box without recapping", "Prevents injuries."],
    ]],
    ["Counselling", [
      [1, "Explain common side effects (fever, soreness) and paracetamol use as advised", "Reduces anxiety and drop-out."],
      [1, "Record on the card and register and give the next appointment (10 weeks)", "Ensures completion of the schedule."],
    ]],
  ]),
];

const ANC = "Midwifery · Antenatal Care", LAB = "Midwifery · Labour & Delivery", NB = "Midwifery · Care of the Newborn", EMG = "Midwifery · Obstetric Emergencies", PUER = "Midwifery · Puerperium & Breastfeeding";

export const MID_OSCE = [
  station(ANC, { slug: "mid-abdominal-exam", title: "Antenatal abdominal examination", category: "Midwifery · Antenatal",
    scenario: "Mrs F is 34 weeks pregnant. Perform an abdominal examination and report your findings." }, [
    OPEN,
    ["Preparation", [
      [1, "Ask her to empty her bladder; position semi-recumbent with a wedge (left tilt)", "A full bladder alters findings; tilt prevents supine hypotension."],
    ]],
    ["Inspection and palpation", [
      [1, "Inspect: size, shape, scars, striae, linea nigra, fetal movements", "Scars matter for future labour; shape suggests lie."],
      [1, "Measure symphysis–fundal height in cm", "Should equal gestation in weeks ± 2."],
      [1, "Fundal palpation: identify the part in the fundus (breech is soft, broad)", "Helps determine presentation."],
      [1, "Lateral palpation: find the back and limbs", "Determines lie and position."],
      [2, "Pelvic palpation: identify presentation and engagement in fifths", "Engagement suggests the pelvis is adequate for the head."],
      [2, "Auscultate the fetal heart over the anterior shoulder for one minute (normal 110–160)", "Confirms fetal wellbeing."],
    ]],
    ["Report", [
      [1, "Summarise: lie, presentation, position, engagement, FHR and fundal height compared with dates", "A structured report shows understanding."],
    ]],
    CLOSE,
  ]),
  station(LAB, { slug: "mid-conduct-delivery", title: "Conducting a normal vertex delivery", category: "Midwifery · Labour",
    scenario: "Mrs G is fully dilated with the head visible. Conduct the delivery and manage the third stage." }, [
    ["Preparation", [
      [1, "Prepare delivery set, oxytocin 10 IU, resuscitation equipment and a warm area for the baby", "Readiness for mother and baby."],
      [1, "Wash hands, wear PPE and sterile gloves; clean the perineum", "Protects mother, baby and midwife."],
    ]],
    ["Second stage", [
      [2, "Control the head with gentle pressure to keep it flexed and support the perineum; ask her to pant as it crowns", "Slow delivery of the head reduces tears."],
      [1, "Feel for the cord around the neck; loosen or slip over the head", "A tight cord can restrict blood flow."],
      [1, "Allow restitution and external rotation", "Follows the mechanism of labour."],
      [2, "Deliver the anterior shoulder with gentle downward traction, then the posterior shoulder upward, then the body", "Avoids shoulder injury and tears."],
      [1, "Place the baby skin-to-skin, dry and assess breathing", "Warmth and early assessment."],
    ]],
    ["Third stage (AMTSL)", [
      [2, "Exclude a second baby, then give oxytocin 10 IU IM within 1 minute", "Prevents postpartum haemorrhage."],
      [1, "Clamp and cut the cord after 1–3 minutes", "Delayed clamping improves the baby's iron stores."],
      [2, "Controlled cord traction with counter-pressure above the pubis during a contraction", "Prevents uterine inversion."],
      [1, "Massage the uterus after the placenta and check placenta and membranes are complete", "Retained tissue causes PPH."],
      [1, "Inspect the perineum and estimate blood loss; document", "Identifies tears and PPH early."],
    ]],
  ]),
  station(LAB, { slug: "mid-partograph", title: "Plotting and interpreting a partograph", category: "Midwifery · Labour",
    scenario: "Using the observations given, plot the partograph for Mrs H and state your actions." }, [
    ["Fetal condition", [
      [1, "Record FHR every 30 minutes in the active first stage", "Detects fetal distress."],
      [1, "Record liquor (I, C, M, B, A) and moulding (0, +, ++, +++)", "Meconium and severe moulding are warning signs."],
    ]],
    ["Progress of labour", [
      [2, "Plot cervical dilatation with an X and start on the alert line in the active phase", "Shows the rate of progress."],
      [1, "Plot descent in fifths palpable with an O", "Descent confirms progress."],
      [1, "Record contractions in 10 minutes and their duration", "Assesses uterine activity."],
    ]],
    ["Maternal condition and interpretation", [
      [1, "Record pulse (30 min), BP and temperature (4-hourly), urine, drugs and fluids", "Detects maternal problems."],
      [2, "Interpret: progress to the right of the alert line needs closer watch; crossing the action line needs action/referral", "The partograph guides decisions."],
    ]],
  ]),
  station(NB, { slug: "mid-newborn-resus", title: "Newborn resuscitation (Helping Babies Breathe)", category: "Midwifery · Newborn",
    scenario: "A baby is born not crying and floppy. Demonstrate resuscitation." }, [
    ["Golden minute", [
      [1, "Call for help and note the time", "Help and accurate timing."],
      [2, "Dry thoroughly, remove the wet cloth and keep warm", "Drying stimulates breathing; hypothermia is dangerous."],
      [1, "Clear the airway only if secretions block it", "Routine suction is not needed."],
      [1, "Stimulate by rubbing the back", "Many babies start breathing."],
    ]],
    ["Ventilation", [
      [1, "If not breathing, cut the cord and move to the ventilation area within 1 minute", "Ventilation must start within the golden minute."],
      [2, "Position the head in neutral (slight extension), apply the correct mask size and ventilate 40 breaths/min watching chest rise", "Chest rise shows effective ventilation."],
      [1, "If no chest rise: reposition, reapply mask, clear airway, open mouth", "Corrects common errors."],
      [1, "Check heart rate after 1 minute; if < 60/min continue ventilation and start chest compressions with advanced help (3:1)", "Compressions support circulation."],
    ]],
    ["After", [
      [1, "Monitor the baby, keep warm, support breastfeeding and explain to the mother; document", "Post-resuscitation care and communication."],
    ]],
  ]),
  station(EMG, { slug: "mid-pph", title: "Management of postpartum haemorrhage", category: "Midwifery · Emergency",
    scenario: "Ten minutes after delivery Mrs J is bleeding heavily. Manage the situation." }, [
    ["Immediate actions", [
      [2, "Call for help and rub up the uterus (fundal massage)", "Uterine atony is the commonest cause."],
      [2, "ABC: oxygen, two large-bore cannulas, bloods for Hb and cross-match, IV fluids", "Restore circulating volume."],
      [1, "Give oxytocin 20–40 IU in IV infusion (or ergometrine/misoprostol as indicated)", "Contracts the uterus."],
      [1, "Empty the bladder (catheter)", "A full bladder stops the uterus contracting."],
      [1, "Give tranexamic acid 1 g IV within 3 hours", "Reduces deaths from bleeding."],
    ]],
    ["Find the cause (4 Ts)", [
      [2, "Check the placenta and membranes, inspect for tears, assess clotting", "Treatment depends on the cause."],
      [1, "Bimanual compression or aortic compression if bleeding continues; non-pneumatic anti-shock garment", "Buys time while preparing for surgery."],
    ]],
    ["Monitoring", [
      [1, "Monitor pulse, BP, blood loss and urine output; document times and drugs", "Detects shock and response to treatment."],
    ]],
  ]),
  station(PUER, { slug: "mid-breastfeeding", title: "Helping a mother with breastfeeding", category: "Midwifery · Postnatal",
    scenario: "A first-time mother has sore nipples on day 2. Observe a feed and help her." }, [
    OPEN,
    ["Assessment", [
      [1, "Observe a feed: position, attachment, suckling", "Sore nipples usually come from poor attachment."],
      [1, "Examine the breasts and nipples", "Detects cracks, engorgement or mastitis."],
    ]],
    ["Positioning and attachment", [
      [2, "Baby's head and body in line, facing the breast, close to the mother, whole body supported", "Good position allows good attachment."],
      [2, "Signs of good attachment: mouth wide open, lower lip out, chin touching breast, more areola above than below", "These prevent pain and ensure milk transfer."],
      [1, "Slow deep sucks with pauses and audible swallowing", "Shows effective feeding."],
    ]],
    ["Counselling", [
      [1, "Feed on demand, exclusively for 6 months; express a little milk on the nipple after feeds", "Breast milk helps healing."],
      [1, "Danger signs: baby not feeding, fever, red painful breast", "Early treatment of mastitis."],
    ]],
    CLOSE,
  ]),
];

const item = (category, icon, name, sayFirst, description, uses, howTo, nursing, qa) =>
  ({ category, icon, name, sayFirst, description, uses, howTo, nursing, qa, photos: [], drawing: null, diagrams: [], ten: {}, complications: [], precautions: [] });
const number = list => list.map((x, i) => ({ ...x, num: i + 1, slug: x.name.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "") }));

export const GEN_VIVA = number([
  item("Assessment", "🩺", "Sphygmomanometer and stethoscope", "“This is a sphygmomanometer with a stethoscope, used to measure blood pressure.”", "Cuff with bladder, inflation bulb and valve, manometer (aneroid, digital or mercury); stethoscope with diaphragm and bell.", ["Measuring blood pressure", "Auscultation of heart, lungs and bowel sounds"], ["Correct cuff size (bladder 80% of arm circumference)", "Arm at heart level; deflate 2–3 mmHg/s"], ["Calibrate regularly", "Clean the cuff and earpieces between patients"], [["What happens if the cuff is too small?", "The reading is falsely high."], ["What are Korotkoff sounds?", "Sounds heard over the brachial artery during deflation; the first is systolic, disappearance is diastolic."]]),
  item("Assessment", "🌡️", "Clinical thermometer", "“This is a digital clinical thermometer, used to measure body temperature.”", "Digital probe with display; other types include tympanic and infrared.", ["Measuring temperature orally, axillary, rectally or tympanic"], ["Oral: under the tongue, lips closed; axillary: dry axilla, arm across chest"], ["Clean between patients; avoid oral route in unconscious patients and young children"], [["Normal body temperature?", "36.5–37.5 °C."]]),
  item("Assessment", "⚖️", "Weighing scale and height measure", "“This is a weighing scale, used to measure body weight.”", "Bathroom, standing beam or baby scale.", ["Monitoring weight, drug doses, nutrition, fluid status, BMI"], ["Zero the scale; same time and clothing each day"], ["Daily weight in heart and kidney failure (1 kg ≈ 1 L fluid)"], [["How is BMI calculated?", "Weight (kg) divided by height (m) squared."]]),
  item("Procedures", "💉", "Syringes and needles", "“These are syringes and hypodermic needles of different sizes, used to give injections and take samples.”", "Syringe: barrel, plunger, tip (Luer). Needle: hub, shaft, bevel; gauge — larger number = finer needle.", ["IM, SC, ID and IV injections", "Drawing blood and fluids"], ["IM 21–23G, 90°; SC 25G, 45°; ID 26G, 10–15° bevel up"], ["Never recap; sharps box at point of use; single use only"], [["Which gauge is finer, 21G or 25G?", "25G."], ["At what angle is an intradermal injection given?", "About 10–15° with the bevel up (e.g. BCG, Mantoux)."]]),
  item("Procedures", "💧", "IV infusion giving set and cannula", "“This is an intravenous giving set with a cannula, used to give fluids and drugs into a vein.”", "Spike, drip chamber, roller clamp, tubing, injection port; cannula colours (e.g. green 18G, pink 20G, blue 22G).", ["Fluids, blood (blood set with filter), IV drugs"], ["Prime to remove air; calculate drip rate (adult set 20 drops/ml)"], ["Check the site for phlebitis and infiltration; change as per policy; aseptic handling"], [["Give the drip-rate formula.", "Drops/min = volume (ml) × drop factor ÷ time (min)."]]),
  item("Procedures", "🚽", "Foley catheter and urine bag", "“This is a Foley indwelling urinary catheter with a drainage bag.”", "Catheter with balloon, inflation channel and drainage channel; closed drainage bag.", ["Urinary retention, accurate output, surgery, incontinence in selected cases"], ["Aseptic insertion; inflate with sterile water"], ["Keep bag below bladder; empty regularly; catheter care; remove as early as possible"], [["Why use sterile water to inflate the balloon?", "Saline can crystallise and block the channel."]]),
  item("Procedures", "🥢", "Nasogastric tube", "“This is a nasogastric (Ryle's) tube, passed through the nose into the stomach.”", "Flexible tube with markings, radio-opaque line and side holes.", ["Feeding, drainage/decompression, gastric lavage, drug administration"], ["Measure NEX; confirm pH ≤ 5.5 or X-ray"], ["Check position before every use; mouth and nostril care"], [["How do you confirm NG position?", "Aspirate and test pH (≤ 5.5) or chest X-ray; never rely on the whoosh test."]]),
  item("Procedures", "🫁", "Oxygen delivery devices", "“These are oxygen delivery devices: nasal cannula, simple face mask and non-rebreather mask.”", "Nasal cannula (1–4 L/min, 24–40%), simple mask (5–10 L/min, 40–60%), non-rebreather with reservoir (10–15 L/min, up to 90%), Venturi (fixed %).", ["Hypoxaemia, shock, respiratory distress"], ["Humidify high flows; check flow meter and SpO₂"], ["Oxygen is a drug — prescribe and target SpO₂; no smoking or naked flames"], [["Which device gives the highest oxygen?", "Non-rebreather mask with reservoir bag at 15 L/min."]]),
  item("Procedures", "🧽", "Suction machine and catheter", "“This is a suction machine with catheter, used to clear secretions from the airway.”", "Motor/pipeline, collection jar, tubing, Yankauer or soft suction catheter.", ["Clearing airway in unconscious patients, tracheostomy care"], ["Pressure 80–120 mmHg adults; suction on withdrawal for max 10–15 s"], ["Pre-oxygenate; sterile technique for tracheal suction"], [["How long should each suction pass last?", "No more than 10–15 seconds."]]),
  item("Infection control", "🧤", "Personal protective equipment", "“This is personal protective equipment: gloves, apron/gown, mask, goggles.”", "Gloves, plastic aprons, gowns, surgical masks, N95 respirators, eye protection.", ["Protection from blood, body fluids, droplets and airborne infection"], ["Donning: hand hygiene, gown, mask, goggles, gloves; doffing: gloves, goggles, gown, mask, hand hygiene"], ["Use N95 for TB and airborne diseases"], [["In what order is PPE removed?", "Gloves first, then goggles/face shield, gown, mask, then hand hygiene."]]),
]);

export const MID_VIVA = number([
  item("Midwifery · Antenatal", "📏", "Pinard fetal stethoscope", "“This is a Pinard fetal stethoscope, used to listen to the fetal heart.”", "Trumpet-shaped wooden or metal tube with a wide bell and flat ear piece.", ["Auscultating the fetal heart from about 24 weeks"], ["Place over the fetal back (anterior shoulder), ear on the flat end, no hands, count for 1 minute while feeling the maternal pulse"], ["Normal FHR 110–160/min; Doppler from about 12 weeks"], [["Why feel the mother's pulse while counting?", "To be sure you are counting the fetal heart and not the maternal pulse."]]),
  item("Midwifery · Antenatal", "📐", "Pelvimeter and tape measure", "“This is a tape measure used to measure symphysis–fundal height.”", "Flexible tape in centimetres.", ["Symphysis–fundal height, abdominal girth"], ["From the top of the symphysis pubis to the fundus, cm side down to avoid bias"], ["SFH ≈ weeks of gestation ± 2 after 20 weeks"], [["SFH at 30 weeks should be about?", "28–32 cm."]]),
  item("Midwifery · Delivery", "✂️", "Cord scissors and cord clamps", "“These are cord scissors and cord clamps, used to clamp and cut the umbilical cord.”", "Blunt-ended scissors; plastic cord clamps or ligatures.", ["Clamping and cutting the cord after birth"], ["Clamp at 2–3 cm and 5 cm from the umbilicus; cut between with sterile scissors"], ["Check the cord for 2 arteries and 1 vein; observe for bleeding"], [["How many vessels in the cord?", "Two arteries and one vein."]]),
  item("Midwifery · Delivery", "✂️", "Episiotomy scissors", "“These are episiotomy scissors, angled scissors used to enlarge the vaginal opening.”", "Angled blunt-tipped scissors.", ["Mediolateral episiotomy when indicated (fetal distress, rigid perineum, instrumental delivery)"], ["Local anaesthetic first; cut during a contraction with fingers protecting the head"], ["Repair in layers; watch for bleeding and infection"], [["Which episiotomy is preferred and why?", "Mediolateral, because it is less likely to extend into the anal sphincter."]]),
  item("Midwifery · Delivery", "🧲", "Vacuum extractor (ventouse)", "“This is a vacuum extractor (ventouse), used to assist delivery of the baby's head.”", "Cup (metal or silicone), tubing, vacuum pump.", ["Prolonged second stage, maternal exhaustion, fetal distress (fully dilated, head engaged)"], ["Cup over the flexion point (3 cm in front of the posterior fontanelle); pull with contractions"], ["Not before full dilatation or for preterm babies < 34 weeks; watch for cephalhaematoma"], [["Where is the cup placed?", "On the flexion point, about 3 cm in front of the posterior fontanelle on the sagittal suture."]]),
  item("Midwifery · Newborn", "🎈", "Bag and mask (neonatal)", "“This is a neonatal self-inflating bag and mask, used to ventilate a newborn who is not breathing.”", "Bag (about 250–500 ml), valve, masks size 0 and 1.", ["Neonatal resuscitation"], ["Neutral head position; 40 breaths/min; watch for chest rise"], ["Test before every delivery; correct mask size covers chin, mouth and nose"], [["What breathing rate is used for newborn ventilation?", "40 breaths per minute."]]),
  item("Midwifery · Newborn", "🌡️", "Neonatal suction (penguin sucker)", "“This is a penguin sucker, used to clear the newborn's mouth and nose.”", "Silicone bulb suction that can be opened for cleaning.", ["Clearing secretions only when the airway is blocked"], ["Mouth first, then nose"], ["Routine suction is not recommended; boil/sterilise after use"], [["Why suck the mouth before the nose?", "Suctioning the nose first can make the baby gasp and inhale mouth secretions."]]),
  item("Midwifery · Labour", "📊", "Partograph", "“This is a partograph, a graphic record of labour.”", "Sections for fetal condition, progress of labour and maternal condition, with alert and action lines.", ["Monitoring the active phase of labour", "Early detection of prolonged labour"], ["Start in the active phase on the alert line"], ["Crossing the action line requires action/referral"], [["What does crossing the action line mean?", "Labour is prolonged; intervention or referral is needed."]]),
  item("Midwifery · Family planning", "🔩", "Copper IUD and implant", "“This is a copper T intrauterine device” / “This is a contraceptive implant.”", "Copper T: T-shaped plastic with copper and threads. Implant: rods containing progestogen inserted under the skin of the upper arm.", ["Long-acting reversible contraception; copper IUD also as emergency contraception within 5 days"], ["IUD inserted with aseptic technique after sounding the uterus; implant under local anaesthetic"], ["Counsel on side effects; check threads/rods; return of fertility is rapid after removal"], [["How long does a copper T380A last?", "Up to 10–12 years."]]),
  item("Midwifery · Delivery", "🧰", "Delivery pack", "“This is a delivery pack containing the instruments for a normal delivery.”", "Two artery forceps, cord scissors, episiotomy scissors, cord clamps, gauze, kidney dish, gallipot, sponge holder.", ["Conducting a normal delivery"], ["Open aseptically; arrange in order of use"], ["Count and decontaminate after use"], [["List four items in a delivery pack.", "Artery forceps, cord scissors, episiotomy scissors and cord clamps (also gauze, kidney dish, gallipot)."]]),
]);

export const GEN_ORAL = [
  { title: "Foundations and medical-surgical", qa: [
    ["List five complications of immobility.", "Pressure sores, DVT, chest infection, constipation, urinary stasis/infection, muscle wasting and contractures."],
    ["What is the nursing management of a patient with high fever?", "Tepid sponging, light clothing, fluids, antipyretics as prescribed, find the cause, monitor temperature and watch for convulsions."],
    ["Differentiate hypoglycaemia from hyperglycaemia.", "Hypo: sudden, sweating, cold clammy skin, tremor, confusion, glucose < 4. Hyper/DKA: gradual, thirst, polyuria, dry skin, Kussmaul breathing, fruity breath, high glucose."],
    ["Give the health education for a hypertensive patient.", "Take drugs daily, reduce salt, weight loss, exercise, stop smoking, limit alcohol, regular BP checks, recognise danger signs."],
  ] },
  { title: "Community and maternal-child health", qa: [
    ["What are the components of primary health care?", "Health education, nutrition, water and sanitation, maternal and child health with family planning, immunisation, control of endemic diseases, treatment of common illness, essential drugs."],
    ["How do you prepare ORS at home?", "One sachet in the stated volume of clean water (usually 1 litre); use within 24 hours; give small frequent sips."],
    ["What are the general danger signs in a sick child?", "Unable to drink or breastfeed, vomits everything, convulsions, lethargic or unconscious."],
  ] },
  { title: "Professional practice", qa: [
    ["What is the role of the NMCN?", "To register and license nurses and midwives, set and maintain standards of education and practice, and discipline misconduct."],
    ["Define negligence.", "Failure to give the standard of care a reasonable nurse would give, causing harm to a patient to whom a duty of care is owed."],
  ] },
];

export const MID_ORAL = [
  { title: "Pregnancy and labour", qa: [
    ["Calculate the EDD for LMP 20 June.", "27 March of the next year (+7 days, −3 months, +1 year)."],
    ["What are the signs of true labour?", "Regular painful contractions increasing in frequency and strength with progressive cervical dilatation; show; may have rupture of membranes."],
    ["Describe active management of the third stage.", "Oxytocin 10 IU IM within a minute of birth, controlled cord traction, uterine massage after the placenta, and checking the placenta."],
    ["What is the normal duration of labour in a primigravida?", "About 12–14 hours (shorter in multigravidae, about 6–8 hours)."],
  ] },
  { title: "Emergencies", qa: [
    ["Define primary postpartum haemorrhage.", "Blood loss of 500 ml or more within 24 hours of a vaginal birth (1000 ml or more at caesarean)."],
    ["Give the immediate care of eclampsia.", "Call for help, left lateral, airway and oxygen, prevent injury, magnesium sulphate, control BP, monitor, plan delivery."],
    ["How do you manage cord prolapse?", "Call for help, keep the cord in the vagina, relieve pressure (knee-chest, push presenting part up, fill bladder) and expedite delivery."],
  ] },
  { title: "Newborn and postnatal", qa: [
    ["What is the APGAR score?", "Appearance, Pulse, Grimace, Activity, Respiration each scored 0–2 at 1 and 5 minutes; 7–10 is normal."],
    ["List the advantages of breastfeeding to the baby.", "Complete nutrition, antibodies, protection from diarrhoea and pneumonia, bonding, easily digested, always available and safe."],
  ] },
];

export const GEN_TOPICS = [
  { id: "gen-drugs", title: "Common Ward Drugs", icon: "💊", kind: "drugs", drugs: [
    { name: "Paracetamol", class: "Analgesic/antipyretic", use: "Pain and fever", points: ["Adult 1 g 6-hourly, max 4 g/day", "Liver damage in overdose — antidote N-acetylcysteine"] },
    { name: "Ibuprofen / Diclofenac", class: "NSAIDs", use: "Pain, inflammation", points: ["Give with food", "Avoid in peptic ulcer, kidney disease, asthma sensitivity"] },
    { name: "Morphine", class: "Opioid analgesic", use: "Severe pain", points: ["Respiratory depression, constipation, nausea", "Antidote naloxone; controlled drug"] },
    { name: "Amoxicillin / Ceftriaxone", class: "Antibiotics", use: "Infections", points: ["Ask about allergy", "Complete the course"] },
    { name: "Metronidazole", class: "Antibiotic/antiprotozoal", use: "Anaerobes, amoebiasis, trichomonas", points: ["No alcohol (disulfiram-like reaction)", "Metallic taste"] },
    { name: "Gentamicin", class: "Aminoglycoside", use: "Serious gram-negative infection", points: ["Ear and kidney toxicity", "Monitor levels and renal function"] },
    { name: "Furosemide", class: "Loop diuretic", use: "Oedema, heart failure", points: ["Low potassium, dehydration", "Give in the morning; daily weight"] },
    { name: "Digoxin", class: "Cardiac glycoside", use: "Heart failure, AF", points: ["Apical pulse before giving; withhold if < 60", "Toxicity: nausea, visual disturbance, arrhythmia"] },
    { name: "Insulin", class: "Hypoglycaemic", use: "Diabetes", points: ["Rotate sites; SC at 45–90°", "Hypoglycaemia — keep glucose available"] },
    { name: "Artemether-lumefantrine", class: "ACT antimalarial", use: "Uncomplicated malaria", points: ["Twice daily for 3 days", "Take with fatty food"] },
    { name: "Salbutamol", class: "Bronchodilator", use: "Asthma, wheeze", points: ["Inhaler or nebuliser", "Tremor, tachycardia"] },
    { name: "Adrenaline", class: "Emergency drug", use: "Anaphylaxis, cardiac arrest", points: ["Anaphylaxis 0.5 mg IM (1:1000) adults", "Arrest 1 mg IV every 3–5 min"] },
  ] },
  { id: "gen-normals", title: "Normal Values", icon: "📋", kind: "topics", topics: [
    { title: "Vital signs (adult)", summary: "Know these by heart.", points: ["Temperature 36.5–37.5 °C", "Pulse 60–100/min", "Respiration 12–20/min", "BP ≈ 120/80 mmHg", "SpO₂ 95–100%"] },
    { title: "Blood values", summary: "Common laboratory results.", points: ["Hb: men 13–17, women 12–15 g/dl", "WBC 4,000–11,000/mm³", "Platelets 150,000–400,000/mm³", "Fasting glucose 3.9–5.5 mmol/L", "Potassium 3.5–5.0, sodium 135–145 mmol/L"] },
    { title: "Urine", summary: "Output and appearance.", points: ["Output ≥ 0.5 ml/kg/h (≈ 30 ml/h)", "Daily 1–2 L", "Specific gravity 1.005–1.030"] },
    { title: "Children", summary: "Vital signs vary with age.", points: ["Newborn HR 120–160, RR 40–60", "Infant HR 100–160, RR 30–40", "School child HR 70–110, RR 18–25"] },
  ] },
  { id: "gen-procedures", title: "Key Procedures", icon: "🛠️", kind: "topics", topics: [
    { title: "Injection sites and angles", summary: "Route determines angle and needle.", points: ["IM 90° — ventrogluteal, deltoid (max 1–2 ml), vastus lateralis (infants)", "SC 45–90° — abdomen, upper arm", "ID 10–15° — forearm (BCG left upper arm)"] },
    { title: "Pressure area care", summary: "Prevent pressure sores.", points: ["Risk score (Waterlow/Braden)", "Turn 2-hourly", "Keep skin clean and dry", "Nutrition and hydration"] },
    { title: "Positions", summary: "Know the uses.", points: ["Fowler's: breathing difficulty", "Left lateral: enema, unconscious (recovery)", "Trendelenburg: shock (limited use)", "Lithotomy: vaginal examination and delivery", "Sims': rectal examination"] },
  ] },
];

export const MID_TOPICS = [
  { id: "mid-drugs", title: "Drugs in Midwifery", icon: "💊", kind: "drugs", drugs: [
    { name: "Oxytocin", class: "Oxytocic", use: "AMTSL, induction, PPH", points: ["10 IU IM within 1 min of birth", "Hyperstimulation in labour — monitor contractions and FHR"] },
    { name: "Ergometrine", class: "Oxytocic (ergot)", use: "PPH", points: ["0.2–0.5 mg IM/IV", "Avoid in hypertension, pre-eclampsia, heart disease"] },
    { name: "Misoprostol", class: "Prostaglandin", use: "PPH, induction (low dose)", points: ["PPH 600–800 mcg", "Shivering, fever"] },
    { name: "Magnesium sulphate", class: "Anticonvulsant", use: "Eclampsia/severe pre-eclampsia", points: ["Pritchard: 4 g IV + 10 g IM loading", "Check reflexes, RR ≥ 16, urine ≥ 30 ml/h; antidote calcium gluconate"] },
    { name: "Methyldopa / Nifedipine / Labetalol / Hydralazine", class: "Antihypertensives", use: "Hypertension in pregnancy", points: ["Hydralazine IV and labetalol for severe BP", "ACE inhibitors contraindicated"] },
    { name: "Dexamethasone", class: "Corticosteroid", use: "Fetal lung maturity", points: ["Preterm labour 24–34 weeks", "6 mg IM 12-hourly × 4 doses"] },
    { name: "Sulfadoxine-pyrimethamine (SP)", class: "Antimalarial (IPTp)", use: "Malaria prevention in pregnancy", points: ["From 13 weeks, monthly", "Not with cotrimoxazole"] },
    { name: "Ferrous sulphate + folic acid", class: "Haematinics", use: "Prevent anaemia", points: ["Daily throughout pregnancy", "Black stools, constipation"] },
    { name: "Anti-D immunoglobulin", class: "Immunoglobulin", use: "Rh-negative mothers", points: ["Within 72 hours of delivery of Rh+ baby or sensitising events"] },
    { name: "Vitamin K", class: "Vitamin", use: "Newborn bleeding prevention", points: ["1 mg IM at birth (0.5 mg preterm)"] },
    { name: "Tranexamic acid", class: "Antifibrinolytic", use: "PPH", points: ["1 g IV over 10 min within 3 hours of birth", "Repeat once if bleeding continues"] },
  ] },
  { id: "mid-numbers", title: "Numbers to Know", icon: "🔢", kind: "topics", topics: [
    { title: "Pregnancy", summary: "Dates and measurements.", points: ["Naegele: LMP +7 days −3 months +1 year", "Fundus at umbilicus ≈ 20–22 weeks, xiphisternum ≈ 36 weeks", "FHR 110–160/min", "Term 37–42 weeks"] },
    { title: "Pelvis and skull", summary: "Key diameters.", points: ["Inlet AP 11, transverse 13 cm; outlet AP 13, transverse 11 cm", "Suboccipitobregmatic 9.5 cm (flexed vertex)", "Mentovertical 13.5 cm (brow)"] },
    { title: "Labour", summary: "Progress and timings.", points: ["Active phase ≈ 1 cm/h", "Action line 4 h right of alert line", "Placenta within 30 min with AMTSL", "PPH ≥ 500 ml (vaginal)"] },
    { title: "Newborn", summary: "Normal values.", points: ["Weight 2.5–4 kg", "HR 120–160, RR 40–60", "Temp 36.5–37.5 °C", "APGAR 7–10 normal"] },
  ] },
];

export const GEN_OSCE_TIPS = [
  "Read the scenario twice; marks come only for what the examiner sees or hears.",
  "Easy marks every time: greet, identify, explain, consent, hand hygiene, privacy; at the end comfort, waste disposal, hand hygiene, document and report.",
  "Talk as you work and give the reason for each step.",
  "Quote normal values: T 36.5–37.5 °C, P 60–100, R 12–20, BP ≈ 120/80, SpO₂ ≥ 95%.",
  "If you make a mistake, say so and correct it.",
];
export const MID_OSCE_TIPS = [
  "Talk to the woman throughout: explain, reassure, ask permission, keep her covered.",
  "Easy marks: greet, identify, consent, hand hygiene, privacy, left tilt for abdominal examination; document and report.",
  "Quote numbers: FHR 110–160, oxytocin 10 IU IM, PPH ≥ 500 ml, ventilate newborn at 40/min within the golden minute.",
  "In emergencies always start with \"I will call for help\" and ABC.",
];
export const GEN_KEY_POINTS = [
  ["Bed bath", "Privacy, warm water, face first, clean to dirty, check pressure areas, oral care, change linen."],
  ["Blood glucose check", "Hand hygiene, side of fingertip, wipe first drop if policy, record and act on result (< 4 = hypo)."],
  ["Oral drug round", "Rights of administration, check allergies, observe the patient swallow, record at once."],
];
export const MID_KEY_POINTS = [
  ["Vaginal examination in labour", "Consent, privacy, aseptic technique; record dilatation, effacement, station, membranes, liquor, presenting part, position, moulding; contraindicated in placenta praevia."],
  ["Episiotomy repair", "Local anaesthetic, apex first, vaginal mucosa continuous, muscle interrupted, skin subcuticular, check rectum, count swabs."],
  ["Kangaroo mother care", "Baby in nappy and cap skin-to-skin upright between breasts, wrapped, frequent breastfeeds, for stable LBW babies."],
];

// The combined General Nursing & Midwifery app (programme "gen") shows both sets;
// midwifery items are labelled "Midwifery · …" so they group together.
const renumber = list => list.map((x, i) => ({ ...x, num: i + 1 }));
export const GEN_MID_OSCE = [...GEN_OSCE, ...MID_OSCE];
export const GEN_MID_VIVA = renumber([...GEN_VIVA, ...MID_VIVA]);
export const GEN_MID_ORAL = [...GEN_ORAL, ...MID_ORAL.map(s => ({ ...s, title: `Midwifery: ${s.title}` }))];
export const GEN_MID_TOPICS = [...GEN_TOPICS, ...MID_TOPICS.map(g => ({ ...g, title: `Midwifery: ${g.title}` }))];
export const GEN_MID_TIPS = [...GEN_OSCE_TIPS, MID_OSCE_TIPS[0], MID_OSCE_TIPS[3]];
export const GEN_MID_KEY_POINTS = [...GEN_KEY_POINTS, ...MID_KEY_POINTS];
