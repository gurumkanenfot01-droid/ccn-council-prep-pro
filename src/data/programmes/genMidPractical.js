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
  station(FOUND, { slug: "gen-occupied-bed", title: "Changing an occupied bed", category: "Basic care",
    source: "NMCN General Nursing examination May 2021, procedure station 1 (style)",
    scenario: "Mr B is on complete bed rest. Change his bed linen while he remains in bed." }, [
    ["Preparation", [
      [0.25, "Explain the purpose and procedure to the client", "Gains cooperation."],
      [0.25, "Perform hand hygiene and gather clean linen in the order of use", "Prevents cross-infection and saves time."],
      [0.25, "Close the door or curtain and screen the bed", "Privacy and dignity."],
      [0.25, "Put the client's belongings safely in the locker", "Prevents loss or damage."],
    ]],
    ["First side", [
      [0.5, "Move the pillow to one side and help the client turn towards the far side; leave the top sheet covering them", "The client stays covered and safe."],
      [0.5, "Loosen the bottom linen on the near side and fanfold (roll) the soiled linen close to the client's back", "Soiled linen is contained."],
      [0.25, "Wipe the mattress with a damp cloth and dry it", "Cleanliness."],
      [0.5, "Place the clean bottom sheet with the centre fold near the client's back; tuck in at the head with a mitred corner, then at the foot and along the side", "Mitred corners keep the sheet tight and smooth."],
      [0.5, "Place the mackintosh and draw sheet and tuck them in together", "Protects the mattress."],
    ]],
    ["Second side", [
      [0.5, "Help the client roll over the folded linen to the clean side; readjust the pillow and top sheet; move to the other side", "Safe turning."],
      [0.5, "Remove the soiled linen into the linen bag without shaking it or holding it against your uniform", "Prevents spreading microorganisms."],
      [0.5, "Pull the clean linen through, pull taut, tuck in and mitre the corners; tuck in the mackintosh and draw sheet", "Wrinkles cause pressure injuries."],
    ]],
    ["Completion", [
      [0.5, "Return the client to the centre of the bed, change the pillow case and top linen, leave a toe pleat", "Comfort and freedom of foot movement."],
      [0.25, "Put the bed in the low position, raise side rails if needed and place the call bell within reach", "Safety."],
      [0.25, "Dispose of linen correctly, perform hand hygiene and document", "Infection control and records."],
    ]],
  ]),
  station(FOUND, { slug: "gen-oral-care-unconscious", title: "Oral care for an unconscious patient", category: "Basic care",
    source: "NMCN General Nursing examination May 2021, procedure station 3 (style)",
    scenario: "Mrs C is unconscious after a stroke. Give her oral (mouth) care." }, [
    ["Preparation", [
      [0.5, "Introduce yourself, tell the patient what you are going to do (hearing may be intact) and provide privacy", "Respect and dignity."],
      [0.5, "Position her on her side (or head turned to the side) with the head of the bed slightly raised", "Lets fluid drain out of the mouth and prevents aspiration."],
      [0.5, "Wash hands and put on gloves", "Infection control."],
      [0.5, "Place a mackintosh or towel under the chin and a kidney dish under the cheek", "Protects bedding and collects fluid."],
    ]],
    ["Procedure", [
      [0.5, "Open the mouth gently with a padded tongue depressor; never put your fingers in an unconscious patient's mouth", "She may bite involuntarily."],
      [0.5, "Inspect the teeth, gums, tongue and mucosa with a torch; note bleeding, ulcers, coating or dryness", "Baseline assessment."],
      [1, "Clean the teeth from gum to crown, then the gums, cheeks, palate and tongue from inside outwards using moistened swabs, one swab per stroke", "Removes debris without pushing it to the back of the throat."],
      [0.5, "Use only a small amount of fluid and suction the mouth as needed", "Prevents aspiration."],
      [0.5, "Apply petroleum jelly or lip balm to the lips", "Prevents cracking."],
    ]],
    ["Completion", [
      [0.5, "Return her to a comfortable lateral position, raise side rails and lower the bed", "Safety."],
      [0.5, "Discard swabs and gloves, wash hands", "Infection control."],
      [0.5, "Document the condition of the mouth and the care given; repeat at least every 2–4 hours", "Unconscious patients mouth-breathe and their mouths dry quickly."],
    ]],
  ]),
  station(PHARM, { slug: "gen-intradermal-injection", title: "Administering an intradermal injection (e.g. Mantoux test)", category: "Medication",
    source: "NMCN General Nursing examination May 2021, procedure station 5 (style)",
    scenario: "Mrs D needs a tuberculin (Mantoux) skin test. Give the intradermal injection." }, [
    ["Preparation", [
      [0.5, "Verify the order and check the drug, dose and expiry date", "The rights of medication."],
      [0.5, "Draw up the dose (usually 0.1 ml) aseptically in a 1 ml (tuberculin) syringe with a 25–27 G needle", "Small, precise volume."],
      [0.5, "Explain the procedure, perform hand hygiene and put on gloves", "Consent and infection control."],
      [0.5, "Select the site: inner (ventral) forearm, about a hand's width below the elbow, free of hair and lesions", "Easy to read and to see reactions."],
      [0.5, "Clean the site with an alcohol swab and allow it to dry", "Wet alcohol can interfere with the reaction."],
    ]],
    ["Procedure", [
      [0.5, "Stretch the skin taut and insert the needle bevel up at an angle of 5–15° until the bevel is just under the epidermis", "The drug must stay in the dermis."],
      [1, "Inject slowly until a small pale bleb (wheal) forms", "A wheal confirms intradermal placement."],
      [0.5, "Withdraw the needle; do not massage the site", "Massaging disperses the drug and spoils the result."],
      [0.5, "Circle the site with a pen and tell the patient not to scratch or wash it hard", "Makes reading possible."],
    ]],
    ["Completion", [
      [0.5, "Observe for adverse reactions; dispose of sharps immediately without recapping", "Safety."],
      [0.5, "Document drug, site and time; for the Mantoux test, read the induration (not redness) after 48–72 hours", "The result is read in mm of induration."],
    ]],
  ]),
  station(INF, { slug: "gen-sterile-gloves-ppe", title: "Donning and removing sterile gloves and PPE", category: "Infection control",
    source: "NMCN General Nursing examination May 2021, stations 7 & 8 (style)",
    scenario: "Put on and remove a pair of sterile gloves correctly, then explain the order for putting on and removing full PPE." }, [
    ["Sterile gloves – putting on", [
      [0.5, "Remove jewellery and wrist watch; wash hands for at least 20 seconds and dry", "Reduces contamination."],
      [0.5, "Open the outer pack and place the inner wrapper on a clean, dry surface at waist level; open it touching only the outer edges", "Keeps the gloves sterile."],
      [1, "Pick up the first glove by its folded cuff (inside surface) and pull it on, touching only the inside", "The bare hand must touch only the inside of the glove."],
      [1, "Slide the gloved fingers under the cuff of the second glove (outside surface) and pull it on; adjust fingers, touching sterile to sterile only", "Gloved hand touches only the sterile outside."],
    ]],
    ["Sterile gloves – removing", [
      [1, "Grasp the outside of one glove at the wrist and peel it off inside out; hold it in the gloved hand", "Contaminated surfaces stay inside."],
      [1, "Slide an ungloved finger under the cuff of the remaining glove and peel it off over the first glove", "Bare skin touches only the clean inside."],
      [0.5, "Discard and perform hand hygiene", "Gloves are not a substitute for hand hygiene."],
    ]],
    ["Full PPE", [
      [1, "Putting on: gown → mask/respirator → goggles or face shield → gloves", "Gloves go on last so they cover the gown cuffs."],
      [1, "Removing: gloves → goggles/face shield → gown → mask/respirator (outside the room), then hand hygiene", "The most contaminated items come off first; the respirator is removed last, outside the room."],
    ]],
  ]),
  station(FOUND, { slug: "gen-bedpan", title: "Assisting a patient with a bedpan", category: "Elimination",
    source: "NMCN General Nursing examination May 2021, procedure station 9 (style)",
    scenario: "Mrs E is on bed rest and wants to pass stool. Help her to use the bedpan." }, [
    ["Preparation", [
      [0.25, "Greet the patient and explain what you will do", "Reduces embarrassment."],
      [0.25, "Wash hands and put on gloves; screen the bed and close windows", "Infection control and privacy."],
      [0.5, "Warm a metal bedpan with warm water and dry it; place toilet paper in the pan", "A cold pan is uncomfortable; paper makes cleaning easier."],
      [0.5, "Place a mackintosh and draw sheet under the buttocks", "Protects the bed."],
    ]],
    ["Placing the bedpan", [
      [0.5, "Lower the bed, ask the patient to lie on her back with knees bent and feet flat", "Safe position for lifting the hips."],
      [1, "Ask her to raise her hips (support the lower back with one hand) and slide the bedpan under with the wide end towards the back; if she cannot lift, roll her to the side, place the pan against the buttocks and roll her back", "Correct placement prevents spillage and skin injury."],
      [0.5, "Raise the head of the bed about 30–45° (if not contraindicated)", "A natural sitting position helps defecation."],
      [0.5, "Cover her, place toilet paper and the call bell within reach and give privacy, checking back in a few minutes", "Dignity and safety."],
    ]],
    ["Removing the bedpan", [
      [0.5, "With clean gloves, lower the head of the bed, hold the pan steady and remove it as she raises her hips or rolls", "Prevents spillage."],
      [0.5, "Clean the perineal area from front to back (help her if needed) and let her wash her hands", "Hygiene and prevention of UTI."],
      [0.5, "Observe the contents (colour, amount, consistency, blood, odour) before emptying; collect a specimen if ordered", "Important assessment data."],
      [0.5, "Empty and clean the pan, remove gloves, wash hands, leave her comfortable and document", "Infection control and records."],
    ]],
  ]),
  station(MED, { slug: "gen-oxygen", title: "Oxygen administration by nasal cannula", category: "Respiratory",
    source: "Class OSCE guide (procedure station 1)",
    scenario: "Mrs F has an asthmatic attack. Administer oxygen by nasal cannula as prescribed." }, [
    ["Preparation", [
      [0.5, "Verify the prescription: method, flow rate (e.g. 2–4 L/min) or target saturation", "Oxygen is a drug."],
      [0.5, "Place a 'No smoking – oxygen in use' sign; remove sources of sparks or flames", "Oxygen strongly supports combustion."],
      [0.5, "Wash hands, explain the procedure and obtain consent", "Cooperation and infection control."],
      [0.5, "Sit the patient up in semi- or high-Fowler's position", "Improves lung expansion."],
    ]],
    ["Procedure", [
      [0.5, "Attach the cannula to the humidifier/flowmeter and set the prescribed flow; check that oxygen flows", "Correct dose."],
      [0.5, "Insert the prongs into the nostrils, curve pointing down; loop tubing over the ears and adjust under the chin", "Comfort and secure fit."],
      [0.5, "Check SpO₂, respiratory rate, colour and pulse before and after starting", "Evaluates the response."],
    ]],
    ["Ongoing care", [
      [0.5, "Inspect nostrils, cheeks and ears for pressure areas and dryness at least every 4 hours; give mouth care", "Prevents skin breakdown and dry mucosa."],
      [0.5, "Monitor for signs of hypoxia and oxygen toxicity; in COPD aim for SpO₂ 88–92%", "Too much oxygen can depress breathing in CO₂ retainers."],
      [0.5, "Wash hands and document flow rate, method, observations and response", "Records."],
    ]],
  ]),
  station(FOUND, { slug: "gen-tepid-sponging", title: "Tepid sponging of a febrile patient", category: "Basic care",
    source: "Class OSCE practicals",
    scenario: "Master G has a temperature of 39.8 °C. Give tepid sponging." }, [
    ["Preparation", [
      [0.5, "Explain the procedure, gain consent, screen the bed and close windows", "Privacy and prevents chills."],
      [0.5, "Wash hands; take and record the baseline temperature", "Allows evaluation."],
      [0.5, "Prepare tepid water (about 27–32 °C; test with a bath thermometer or the elbow)", "Cold water causes shivering, which raises temperature."],
      [0.5, "Undress the patient, keep the genital area covered and place a bath towel underneath", "Dignity and protects bedding."],
    ]],
    ["Procedure", [
      [0.5, "Sponge the face, leaving drops of water to evaporate; place a cool wet flannel on the forehead", "Evaporation removes heat."],
      [1, "Sponge the arms, chest, abdomen and legs with long gentle strokes, leaving the skin damp; place cool compresses in the axillae and groins", "Large superficial vessels lie in the axillae and groins."],
      [0.5, "Turn the patient and sponge the back and buttocks", "Covers a large surface area."],
      [0.5, "Change the water when it warms; stop if the patient shivers or looks pale/cyanosed", "Shivering generates heat."],
    ]],
    ["Completion", [
      [0.5, "Dry lightly, dress in light clothing and cover with a sheet only", "Avoids overheating again."],
      [0.5, "Give oral fluids and any prescribed antipyretic", "Fever increases fluid loss."],
      [0.5, "Recheck temperature after 30 minutes, record and report; repeat if needed", "Evaluates the effect."],
    ]],
  ]),
  station(MED, { slug: "gen-urine-testing", title: "Ward urine testing (urinalysis with reagent strip)", category: "Elimination",
    source: "Class OSCE practicals",
    scenario: "Test this urine specimen and report your findings." }, [
    ["Preparation", [
      [0.5, "Check requirements: fresh urine in a clean container, reagent strips within expiry, gloves, colour chart, urinometer, litmus paper", "Accurate results need fresh urine and valid strips."],
      [0.5, "Wash hands and put on gloves", "Infection control."],
    ]],
    ["Physical examination", [
      [1, "Observe the colour, clarity, deposits and odour", "E.g. cloudy urine suggests infection; tea-coloured urine suggests bilirubin."],
      [0.5, "Measure the volume", "Shows output."],
      [1, "Measure specific gravity with a urinometer (normal 1.010–1.030)", "Shows concentration."],
      [0.5, "Test the reaction with litmus: blue → red = acid; red → blue = alkaline", "Normal urine is slightly acidic."],
    ]],
    ["Reagent strip test", [
      [0.5, "Remove one strip and close the bottle immediately", "Moisture spoils the strips."],
      [1, "Dip the strip briefly in the urine, tap off the excess and hold it horizontally", "Prevents mixing of reagents."],
      [1, "Read each pad against the colour chart at the stated time (protein, glucose, ketones, blood, pH, SG, leucocytes, nitrites)", "Reading too early or late gives false results."],
    ]],
    ["Completion", [
      [0.5, "Discard the strip and urine properly, clean equipment, wash hands", "Infection control."],
      [1, "Document and report abnormal findings (e.g. protein in a pregnant woman, glucose, ketones)", "Abnormal results need action."],
    ]],
  ]),
  station(MED, { slug: "gen-ear-irrigation", title: "Ear irrigation (syringing)", category: "ENT",
    source: "NMCN 2019 / class OSCE practicals",
    scenario: "Mr H has impacted wax in the left ear that has been softened with oil drops for 3 days. Irrigate the ear." }, [
    ["Preparation", [
      [0.5, "Confirm the order; ask about ear surgery, perforation or discharge (contraindications)", "Irrigation through a perforation can cause infection."],
      [0.5, "Explain, gain consent, screen, wash hands and put on gloves", "Cooperation and infection control."],
      [0.5, "Seat the patient with the head tilted towards the affected side; cover the shoulder with a towel and ask him to hold the receiver under the ear", "Fluid drains into the receiver."],
      [0.5, "Warm the solution to body temperature (about 37 °C)", "Cold or hot fluid causes dizziness and nausea."],
    ]],
    ["Procedure", [
      [0.5, "Inspect the ear with an otoscope", "Confirms wax and an intact drum."],
      [1, "Straighten the canal by pulling the pinna upwards and backwards (downwards and backwards in young children)", "Allows fluid to reach the wax."],
      [1, "Direct a gentle steady stream along the roof of the canal; let fluid flow out freely; stop if pain or dizziness occurs", "Fluid gets behind the wax without hitting the drum."],
      [0.5, "Re-inspect and repeat as needed; dry the outer ear", "Confirms clearance."],
    ]],
    ["Completion", [
      [0.5, "Ask the patient to lie on the treated side for a few minutes to drain", "Removes remaining fluid."],
      [0.5, "Observe the returned fluid, clean equipment, wash hands", "Assessment and infection control."],
      [0.5, "Document the result and the patient's response", "Records."],
    ]],
  ]),
  station(MED, { slug: "gen-tracheostomy-care", title: "Tracheostomy care and suctioning", category: "Respiratory",
    source: "Class OSCE guide (procedure station 5)",
    scenario: "Mr I has a tracheostomy with an inner cannula. Suction the tube and give tracheostomy care." }, [
    ["Preparation", [
      [0.25, "Introduce yourself, confirm identity, explain and provide privacy", "The patient cannot speak; give a way to communicate."],
      [0.25, "Wash hands; place in semi-Fowler's position", "Lung expansion."],
      [0.5, "Set up a sterile field: saline, cleaning solution, brush, suction catheters, dressing and ties; check the suction works (adults 80–150 mmHg)", "Preparation for asepsis."],
    ]],
    ["Suctioning", [
      [0.5, "Pre-oxygenate if needed; put on sterile glove(s)", "Prevents hypoxia."],
      [1, "Insert the catheter without suction until resistance or cough, withdraw slightly, then apply intermittent suction while rotating and withdrawing; no more than 10–15 seconds", "Limits hypoxia and mucosal damage."],
      [0.5, "Allow rest and reoxygenation between passes; note amount, colour and consistency of secretions", "Assessment."],
    ]],
    ["Inner cannula and stoma care", [
      [0.5, "Unlock and remove the inner cannula along its curve; soak, clean with a brush and sterile saline, inspect against the light, rinse and reinsert and lock (or replace a disposable one)", "Keeps the airway clear."],
      [0.5, "Clean around the stoma with saline-moistened gauze, one wipe per gauze, from the stoma outwards", "Prevents infection."],
      [0.5, "Apply a pre-cut (keyhole) tracheostomy dressing under the flange; never cut ordinary gauze", "Loose fibres can be inhaled."],
      [0.5, "Change ties with an assistant holding the tube; one finger should fit under the ties", "Prevents accidental decannulation."],
    ]],
    ["Completion", [
      [0.25, "Make the patient comfortable with the call bell and a communication board within reach; keep a spare tube and tracheal dilator at the bedside", "Emergency readiness."],
      [0.25, "Dispose of waste, wash hands and document", "Records."],
    ]],
  ]),
  station(MED, { slug: "gen-enema", title: "Administering a cleansing enema", category: "Elimination",
    source: "Class OSCE guide (procedure station 11) / NMCN 2019",
    scenario: "Mrs J is to have a soap and water enema before a procedure. Administer it." }, [
    ["Preparation", [
      [0.5, "Check the order; explain the procedure and gain consent; screen", "Dignity."],
      [0.5, "Prepare the solution at about 40 °C (test on the wrist); usual adult volume 500–1000 ml", "Too hot burns the mucosa; too cold causes cramps."],
      [0.5, "Wash hands, put on gloves, place a mackintosh under the buttocks, bedpan or commode at hand", "Protects bedding."],
      [0.5, "Position in left lateral (Sims') with the right knee flexed", "Follows the anatomy of the rectum and sigmoid colon."],
    ]],
    ["Procedure", [
      [0.5, "Expel air from the tubing; lubricate the tip", "Air causes distension and cramps."],
      [1, "Ask her to breathe out slowly and insert the tube gently about 7.5–10 cm towards the umbilicus", "Relaxes the anal sphincter."],
      [1, "Hold the can 30–45 cm above the anus and run fluid slowly; lower it or pause if cramping", "Slow flow reduces discomfort."],
      [0.5, "Withdraw the tube and ask her to retain the fluid for 5–10 minutes if possible", "Better results."],
    ]],
    ["Completion", [
      [0.5, "Help her to the bedpan, commode or toilet; keep the call bell at hand", "Safety."],
      [0.5, "Observe the result (colour, amount, consistency); clean and make comfortable", "Assessment."],
      [0.5, "Wash hands and document the result", "Records."],
    ]],
  ]),
  station(MED, { slug: "gen-colostomy-care", title: "Care of a colostomy (changing the bag)", category: "Elimination",
    source: "NMCN 2019 OSCE checklist (style)",
    scenario: "Mr K has a sigmoid colostomy. Change his colostomy bag and teach him stoma care." }, [
    OPEN,
    ["Procedure", [
      [0.5, "Put on gloves; place a protective pad; remove the old bag gently from top to bottom, supporting the skin", "Prevents skin stripping."],
      [0.5, "Empty/discard the bag; note the amount and nature of the effluent", "Assessment."],
      [1, "Clean the stoma and skin with warm water and dry gently (no soap with oils, no alcohol)", "Stoma tissue is delicate; residue stops the bag sticking."],
      [1, "Inspect the stoma: normally moist and pink-red; report pale, dusky/black, retracted, prolapsed stoma or sore skin", "Early detection of ischaemia and complications."],
      [1, "Measure the stoma and cut the flange about 2–3 mm larger than the stoma; apply and press for 30 seconds", "Too large exposes skin to faeces; too small injures the stoma."],
    ]],
    ["Teaching", [
      [1, "Teach diet (regular meals, fluids, avoid excess gas-forming food), when to empty (one-third to half full), and signs to report", "Promotes independence and body image."],
    ]],
    CLOSE,
  ]),
  station(FOUND, { slug: "gen-recovery-position", title: "Putting an unconscious patient in the recovery position", category: "Emergency",
    source: "NMCN 2019 OSCE checklist (style)",
    scenario: "Mr L is unconscious but breathing normally. Place him in the recovery position." }, [
    ["Assessment", [
      [0.5, "Check the scene is safe, check responsiveness, call for help", "Safety first."],
      [1, "Open the airway (head tilt–chin lift) and check breathing for up to 10 seconds", "If not breathing normally, start CPR instead."],
    ]],
    ["Procedure", [
      [1, "Kneel beside him, remove glasses and bulky items; place the near arm at right angles with the palm up", "Prepares for a safe roll."],
      [1, "Bring the far arm across the chest and hold the back of the hand against the near cheek", "Supports the head during the roll."],
      [1, "With the other hand, lift the far knee so the foot is flat on the ground, then pull on the knee to roll him towards you", "Uses the leg as a lever."],
      [1, "Adjust the upper leg so hip and knee are at right angles; tilt the head back to keep the airway open", "A stable position with an open airway; fluid drains from the mouth."],
    ]],
    ["After", [
      [1, "Monitor breathing continuously; turn to the other side after 30 minutes; document and hand over", "Prevents pressure on the lower arm and detects deterioration."],
    ]],
  ]),
  station(MED, { slug: "gen-eye-irrigation", title: "Eye irrigation (chemical splash)", category: "Emergency",
    source: "NMCN 2019 OSCE checklist (style)",
    scenario: "Mrs M had a chemical splashed into her right eye. Irrigate the eye." }, [
    ["Preparation", [
      [0.5, "Act immediately; explain, gain consent, wash hands, put on gloves", "Chemical burns need urgent irrigation."],
      [0.5, "Instil a local anaesthetic eye drop if prescribed and available (do not delay irrigation)", "Allows the eye to be held open."],
      [0.5, "Position with the head tilted towards the affected side; towel and receiver at the cheek", "Fluid runs away from the other eye."],
    ]],
    ["Procedure", [
      [1, "Hold the lids open and irrigate with normal saline (or clean water) from the inner canthus to the outer canthus", "Prevents contaminating the other eye or tear duct."],
      [1, "Keep the nozzle 2–3 cm from the eye; ask her to look in all directions; evert the lids to wash the fornices", "Removes trapped particles."],
      [1, "Continue for at least 15–30 minutes (or until pH is neutral if tested)", "Alkali burns need prolonged irrigation."],
    ]],
    ["Completion", [
      [0.5, "Dry the face, cover the eye with a pad if ordered and refer to the eye doctor", "Further assessment."],
      [0.5, "Document the chemical, duration, fluid used and response", "Records."],
    ]],
  ]),
  station(MED, { slug: "gen-sputum-specimen", title: "Collecting a sputum specimen", category: "Respiratory",
    source: "NMCN 2019 OSCE checklist (style)",
    scenario: "Mr N has had a cough for 3 weeks. Collect a sputum specimen for AFB." }, [
    ["Preparation", [
      [0.5, "Check the request, label the sterile container (name, number, date, test)", "Prevents mix-ups."],
      [0.5, "Explain that sputum comes from deep in the chest, not saliva; collect early morning before eating if possible", "Early morning samples are richest."],
      [0.5, "Collect in a well-ventilated area or outdoors, away from others; wear a respirator mask", "TB is airborne."],
    ]],
    ["Procedure", [
      [0.5, "Ask him to rinse the mouth with water (no antiseptic)", "Reduces food and mouth bacteria; antiseptic kills organisms."],
      [1, "Ask him to take 2–3 deep breaths, then cough deeply and spit into the container without touching the inside", "Produces a true sputum sample."],
      [0.5, "Collect at least 2–5 ml; close the lid tightly", "Enough for testing; prevents spills."],
    ]],
    ["Completion", [
      [0.5, "Send to the laboratory promptly with the request form", "Delay alters results."],
      [0.5, "Wash hands, document colour, amount and consistency", "Records."],
    ]],
  ]),
];

const ANC = "Midwifery · Antenatal Care", FP = "Midwifery · Family Planning & Reproductive Health", LAB = "Midwifery · Labour & Delivery", NB = "Midwifery · Care of the Newborn", EMG = "Midwifery · Obstetric Emergencies", PUER = "Midwifery · Puerperium & Breastfeeding";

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
  station(EMG, { slug: "mid-pph", title: "Management of postpartum haemorrhage", category: "Midwifery · Emergencies",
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
  station(EMG, { slug: "mid-nasg", title: "Application and removal of the non-pneumatic anti-shock garment (NASG)", category: "Midwifery · Emergencies",
    source: "NMCN-style procedure checklist (class OSCE practicals)",
    scenario: "Mrs M had a postpartum haemorrhage and is going into shock. Apply the non-pneumatic anti-shock garment, then explain and demonstrate how it is removed. Report as you go along.",
  }, [
    ["Preparation", [
      [0.5, "Greet the woman, introduce yourself, explain the procedure and obtain consent", "Even in an emergency, a brief explanation reassures her and respects her rights."],
      [1, "State the indication: obstetric haemorrhage with shock, e.g. PPH, APH, post-abortion bleeding, ruptured ectopic, while awaiting definitive treatment or transfer", "The NASG is a first-aid device that buys time; it does not replace oxytocics, fluids, blood or surgery."],
      [1, "State the mechanism: circumferential pressure on the legs, pelvis and abdomen pushes blood from the lower body to the heart, brain and lungs and reduces blood flow to the pelvis and uterus", "Auto-transfusion of up to about 30% of blood volume to vital organs, and less bleeding from the uterus."],
      [1, "State the contraindications: pregnancy with a live viable baby, bleeding above the diaphragm, mitral stenosis, heart failure or pulmonary hypertension", "Pressure on a pregnant uterus reduces blood flow to a live baby; bleeding above the diaphragm would be made worse; heart disease may be worsened by the extra return of blood."],
      [0.5, "Wear gloves and apron; check the garment is complete and clean, open it flat and place the woman on it with the top segment (6) at the level of the lowest rib", "Correct position ensures the pressure ball sits over the umbilicus."],
      [0.5, "Explain it is applied on a flat surface and can be applied by one person, one segment at a time, both legs at once if two people are available", "Speed matters; one trained person can apply it."],
    ]],
    ["Application (segments 1 → 6)", [
      [1, "Segment 1: wrap and secure tightly around each ankle; check for a firm grip (fold segment 1 into 2 if she is short)", "Starting at the ankles pushes blood upwards towards the heart."],
      [1, "Segment 2: around each calf; Segment 3: around each thigh, leaving the knees free so she can bend her legs", "Free knees allow movement and prevent discomfort."],
      [1, "Segment 4: around the pelvis, lower edge at the level of the pubic bone", "Compresses the pelvic vessels."],
      [2, "Segment 5: around the abdomen with the pressure ball directly over the umbilicus; then secure segment 6 over it", "The ball compresses the abdominal aorta and uterus, reducing pelvic blood flow."],
      [1, "Check tightness: it should be firm, two fingers should just fit under the edge, and the Velcro makes a crackling sound when pulled", "Too loose is ineffective; too tight can cause breathing difficulty."],
      [1, "Monitor pulse, BP, breathing, urine output and bleeding every 15 minutes; continue resuscitation (IV fluids, oxytocics, blood) and arrange definitive care", "The NASG supports, but does not treat, the cause of bleeding."],
    ]],
    ["Removal", [
      [1, "State the removal criteria: bleeding controlled (less than 50 ml/hour), pulse below 100 and systolic BP above 100 mmHg for at least 2 hours", "Removing it too early can bring back shock."],
      [1, "Remove one segment at a time starting at the ankles (1, then 2, 3, 4, then 5 and 6 together), checking pulse and BP 15 minutes after each segment", "Gradual removal allows the circulation to adjust."],
      [1, "If pulse rises by 20 or more, or systolic BP falls by 20 mmHg or more after a segment is removed, reapply the whole garment and seek help", "This signals ongoing bleeding; reassess for the cause."],
      [0.5, "Wait about 15 minutes after the last segment before letting her sit up", "Prevents postural hypotension."],
    ]],
    ["Completion", [
      [0.5, "Reassure and thank the woman, make her comfortable", "Good communication reduces fear."],
      [0.5, "Remove gloves, wash hands, decontaminate the garment (it is reusable) and tidy up", "Infection prevention and readiness for the next emergency."],
      [0.5, "Document time of application, observations and time of removal of each segment", "Records allow continuity and are legal evidence."],
    ]],
  ]),
  station(LAB, { slug: "mid-breech-mechanism", title: "Mechanism of labour: breech presentation (right sacro-anterior)", category: "Midwifery · Labour",
    source: "Midwifery procedure checklist (class OSCE practicals)",
    scenario: "Using the pelvis and doll provided, demonstrate the mechanism of labour for a right sacro-anterior (RSA) breech. Report as you carry out the procedure." }, [
    ["Preparation", [
      [0.5, "Position the pelvis correctly (as the mother lies)", "Shows you can relate the model to the woman."],
      [0.5, "Handle the doll correctly", "Correct handling is part of the marks."],
      [0.5, "Pick the doll and position it well, flexing the breech correctly (complete flexion)", "Shows the attitude of the fetus before you start."],
    ]],
    ["Describe the presentation", [
      [4, "Lie longitudinal; attitude complete flexion; presentation breech; position right sacro-anterior; denominator sacrum", "The denominator for breech is the sacrum."],
      [1.5, "Presenting part: the anterior (right) buttock; engaging diameter: bitrochanteric 10 cm, entering the right oblique diameter of the brim", "The sacrum points to the right ilio-pectineal eminence."],
    ]],
    ["Buttocks", [
      [0.5, "Descent with increasing compaction as the limbs flex more", "Contractions and retraction push the breech down."],
      [0.5, "The anterior buttock reaches the pelvic floor first and rotates 1/8 of a circle forward to lie under the symphysis pubis", "Internal rotation of the buttocks."],
      [1, "The anterior buttock escapes under the symphysis, the posterior buttock sweeps the perineum and the buttocks are born by lateral flexion", "Lateral flexion of the body follows the curve of Carus."],
      [0.5, "Restitution: the anterior buttock turns slightly to the mother's right side", "The body untwists in line with the shoulders."],
    ]],
    ["Shoulders", [
      [0.5, "The shoulders enter the pelvis in the same (right) oblique diameter", "The bisacromial diameter follows the bitrochanteric."],
      [2, "The anterior shoulder reaches the pelvic floor, rotates 1/8 forward, escapes under the symphysis; the posterior shoulder sweeps the perineum and the shoulders are born", "Internal rotation and delivery of the shoulders."],
    ]],
    ["Head", [
      [0.5, "The head enters the pelvis with the sagittal suture in the transverse diameter of the brim", "The head follows the shoulders."],
      [1, "The occiput reaches the pelvic floor first and rotates forward to lie under the symphysis pubis", "This internal rotation is essential; the back now faces up (external rotation of the body)."],
      [0.5, "The chin, face and sinciput sweep the perineum and the head is born by flexion", "Controlled flexion (e.g. Mauriceau-Smellie-Veit) prevents a rapid, damaging delivery of the head."],
      [1, "Movement of the doll through the pelvis and your report are coordinated throughout", "Examiners mark the link between what you say and what you show."],
    ]],
  ]),
  station(FP, { slug: "mid-jadelle-removal", title: "Removal of Jadelle implant", category: "Midwifery · Family planning",
    source: "NMCN Professional Examination for Midwives, March 2017 (station 5) style checklist",
    scenario: "Mrs O had a Jadelle implant inserted 4 years ago and now wants it removed. Remove the implant." }, [
    ["Preparation", [
      [0.25, "Explain the procedure to the examiner and gain permission to proceed", "Professional conduct."],
      [0.25, "Ask the client why she wants it removed", "Side effects, wish to conceive or end of the 5-year life all guide counselling."],
      [0.25, "Explain the removal procedure and what to expect (local anaesthetic, small cut, slight pressure)", "Reduces anxiety and obtains informed consent."],
      [0.5, "Cover the procedure table or arm support with a clean, dry cloth and position her arm on it", "Provides a clean, stable working area."],
      [0.5, "Ensure all instruments are present and in good condition (scalpel, curved mosquito forceps, antiseptic, local anaesthetic, syringe, gauze, plaster)", "Prevents interruptions mid-procedure."],
      [0.5, "Palpate and locate both rods; mark the end of each rod near the insertion site with a marker", "Confirms both rods are present and plans the incision."],
      [0.5, "Arrange supplies so they are easily accessible", "Efficiency and asepsis."],
    ]],
    ["Asepsis and anaesthesia", [
      [0.5, "Wash hands thoroughly with soap and water, dry with a clean cloth and put on sterile gloves", "Prevents infection."],
      [0.5, "Clean the removal site with antiseptic using sponge-holding forceps, from the incision site outwards in a circular motion", "Cleaning from clean to less clean avoids bringing germs to the incision."],
      [0.5, "Inject local anaesthetic (e.g. 1% lidocaine) under the ends of the rods", "Lifts the rod ends and makes the procedure painless."],
    ]],
    ["Removal", [
      [0.5, "Check the anaesthetic has worked, then make a small (about 2 mm) transverse incision near the marked ends with the scalpel", "A small incision heals with minimal scarring."],
      [1.5, "Push each rod towards the incision, grasp with curved mosquito forceps and pull the rods out one after the other; confirm both are complete", "Both rods must be removed; count and show them to the client."],
      [0.5, "Clean around the incision with antiseptic", "Reduces infection."],
      [0.5, "Hold the edges of the incision together with gauze for 10–15 seconds to reduce bleeding, then cover with a sterile plaster or butterfly strip and a pressure bandage", "Haemostasis and wound protection."],
    ]],
    ["Counselling and completion", [
      [0.25, "Discuss a new contraceptive method if she wishes (a new implant can be inserted through the same incision)", "Fertility returns quickly after removal."],
      [0.25, "Give wound care instructions: keep dry for 2 days, remove pressure bandage after 24–48 hours, return if signs of infection", "Prevents complications."],
      [0.25, "Dispose of sharps and waste, wash hands, document, and tidy the work field for the next candidate", "Safety and record-keeping."],
    ]],
  ]),
  station(NB, { slug: "mid-newborn-exam", title: "Physical examination of the newborn", category: "Midwifery · Newborn",
    source: "NMCN Professional Examination for Midwives, September 2019 (station 7) and class checklist",
    scenario: "Conduct a physical examination on this newborn baby and report your findings as you go along." }, [
    ["Preparation", [
      [0.5, "Greet the mother, explain the procedure and seek her consent; provide privacy", "The mother is part of the examination and should hear the findings."],
      [0.5, "State the purpose: to assess the baby's transition to extra-uterine life and to detect congenital anomalies and disease early", "Shows understanding of why it is done (within the first 24 hours, and before discharge)."],
      [0.5, "Wash, dry and warm your hands; place the baby on a warm, flat surface; expose one area at a time", "Prevents hypothermia and infection."],
      [0.5, "Examine systematically from head to toe; listen to the heart and chest while the baby is quiet", "A crying baby makes auscultation difficult."],
    ]],
    ["General and head", [
      [0.5, "General: posture (flexed limbs), colour (tongue and lips pink, no cyanosis), jaundice (jaundice within 24 hours suggests haemolysis), activity and cry", "Overall wellbeing first."],
      [0.5, "Head: moulding, caput succedaneum (crosses suture lines) versus cephalhaematoma (limited by sutures), injuries; measure head circumference (33–35 cm at term)", "Distinguishes normal birth changes from abnormalities."],
      [0.5, "Fontanelles: anterior and posterior soft and flat (not bulging or sunken); sutures", "Bulging suggests raised pressure; sunken suggests dehydration."],
      [0.5, "Eyes: discharge, swelling, redness, size; ears: position (low-set ears suggest a chromosomal problem); nose: patency", "Identifies infection and syndromes such as Down syndrome."],
      [0.5, "Mouth with a good light: cleft lip and palate, tongue-tie, natal teeth", "Clefts affect feeding."],
    ]],
    ["Chest, abdomen and limbs", [
      [0.5, "Chest: shape, breast swelling, nipples; respiratory rate 40–60/min without grunting or recession; heart rate 120–160/min", "Persistent HR below 100 or above 160 needs review."],
      [0.5, "Abdomen and cord: shape, distension, cord clamp secure, no oozing, 3 vessels (2 arteries, 1 vein)", "A single umbilical artery is linked to other anomalies."],
      [0.5, "Arms and hands move freely; count fingers, look for webbing or extra digits and single palmar crease", "A single palmar crease may suggest Down syndrome."],
      [0.5, "Legs and feet: count toes, look for talipes; check hips for dislocation (Barlow and Ortolani)", "Early treatment of hip dysplasia prevents lifelong disability."],
    ]],
    ["Back, genitalia and anus", [
      [0.5, "Turn the baby and inspect the spine for defects (spina bifida, dimples, tufts of hair)", "Neural tube defects need early referral."],
      [0.5, "Genitalia: female (vaginal opening, discharge); male (testes descended, position of the urethral meatus for hypospadias)", "Detects ambiguous genitalia, undescended testes and hypospadias."],
      [0.5, "Anus: check patency and whether meconium has been passed", "Imperforate anus needs urgent surgery."],
    ]],
    ["Completion", [
      [0.25, "Measure the length (and weight if not done); assess tone and reflexes (Moro, rooting, sucking, grasp)", "Neurological wellbeing."],
      [0.25, "Dress the baby, hand over to the mother and thank her; explain the findings", "Warmth and reassurance."],
      [0.5, "Wash hands, record findings and report any abnormality", "Documentation and continuity."],
    ]],
  ]),
  station(FP, { slug: "mid-fp-health-talk", title: "Health education on family planning methods", category: "Midwifery · Family planning",
    source: "NMCN Professional Examination for Midwives, September 2019 (station 5) style checklist",
    scenario: "Health educate this postnatal client on family planning methods." }, [
    ["Introduction", [
      [0.5, "Greet and introduce yourself to the client; ensure privacy and comfort", "Builds trust; family planning is a sensitive subject."],
    ]],
    ["Introduce the methods", [
      [0.5, "Natural methods: abstinence, symptothermal and ovulation (Billings) methods, lactational amenorrhoea (exclusive breastfeeding)", "LAM works only if the baby is under 6 months, exclusively breastfed and her periods have not returned."],
      [0.5, "Artificial methods: barrier (condoms), combined and progestogen-only pills, injectables, implants, IUCD, and surgical (tubal ligation, vasectomy)", "Shows the full range so she can make an informed choice."],
    ]],
    ["Explain each method", [
      [0.5, "How it works (action)", "For example, implants and injectables mainly stop ovulation and thicken cervical mucus."],
      [0.5, "Advantages", "For example, implants last 3–5 years and fertility returns quickly after removal."],
      [0.5, "Disadvantages and side effects", "For example, irregular bleeding with progestogen methods; condoms must be used every time."],
      [0.5, "Contraindications", "Breastfeeding women should avoid combined (oestrogen) pills before 6 months; progestogen-only methods and IUCD are suitable postpartum."],
      [0.5, "Effectiveness", "Implants and IUCD are more than 99% effective; condoms and natural methods depend on correct use."],
    ]],
    ["Precautions and understanding", [
      [0.5, "Inform her of precautions and warning signs for each method (e.g. heavy bleeding, severe abdominal pain, missed pills)", "Safety and correct use."],
      [0.5, "Allow her to ask questions and answer them correctly", "Two-way communication."],
      [0.5, "Ask her questions to check her understanding and help her choose a method; arrange follow-up", "Confirms learning and supports her decision."],
    ]],
  ]),
  station(ANC, { slug: "mid-booking-history", title: "Antenatal booking history and risk assessment", category: "Midwifery · Antenatal",
    scenario: "Mrs A, 26 years, has come to book for antenatal care at 12 weeks. Take a booking history, calculate her expected date of delivery and identify any risk factors." }, [
    OPEN,
    ["Personal and social history", [
      [1, "Name, age, address, occupation, education, marital status, religion and next of kin", "Age below 18 or above 35 is a risk factor; social details guide support and referral."],
      [1, "Husband's occupation and support at home; ask privately about violence", "Domestic violence often starts or worsens in pregnancy."],
    ]],
    ["Present pregnancy", [
      [2, "Ask the first day of the last menstrual period (LMP) and cycle regularity; calculate the EDD by Naegele's rule (LMP + 7 days − 3 months + 1 year)", "Accurate dating guides every later decision (growth, preterm, post-term)."],
      [1, "Ask about bleeding, vomiting, fever, abdominal pain and drugs taken since conception", "Detects threatened abortion, hyperemesis, malaria and teratogen exposure."],
    ]],
    ["Obstetric history", [
      [2, "Record gravidity and parity; for each pregnancy ask year, place, gestation, mode of delivery, complications, birth weight and whether the child is alive", "Previous caesarean, PPH, stillbirth, pre-eclampsia or obstructed labour raise the risk now."],
    ]],
    ["Medical, surgical, family and drug history", [
      [1, "Ask about hypertension, diabetes, sickle cell disease, asthma, heart and kidney disease, HIV, TB, epilepsy and previous surgery", "Pre-existing disease needs joint care with a doctor."],
      [1, "Ask about twins, diabetes, hypertension and congenital abnormalities in the family; drug allergies", "Family history raises some risks; allergies affect treatment."],
    ]],
    ["Booking examination and investigations", [
      [1, "Weight, height, BP, pallor, oedema, breasts, heart and lungs", "Baseline values to compare against later visits."],
      [1, "Request Hb/PCV, blood group and Rhesus, genotype, urinalysis, HIV, hepatitis B, syphilis (VDRL) and ultrasound", "Screening allows early treatment (e.g. PMTCT, anti-D)."],
    ]],
    ["Plan", [
      [1, "Classify as low or high risk and refer high-risk women to a doctor", "Right care in the right place."],
      [1, "Give routine drugs and advice: iron and folic acid, IPTp-SP from 13 weeks, tetanus-diphtheria vaccine, LLIN, danger signs, birth preparedness, next appointment", "Prevents anaemia, malaria and tetanus; prepares the family."],
    ]],
    CLOSE,
  ]),
  station(LAB, { slug: "mid-vaginal-exam", title: "Vaginal examination in labour", category: "Midwifery · Labour",
    scenario: "Mrs B, G2P1 at term, has regular contractions. Perform a vaginal examination to assess progress and report your findings." }, [
    OPEN,
    ["Before the examination", [
      [1, "Confirm the indication and exclude contraindications (antepartum bleeding or known placenta praevia)", "A VE in placenta praevia can cause torrential bleeding."],
      [1, "Ask her to empty her bladder; perform an abdominal palpation first (descent in fifths)", "A full bladder hinders descent; abdominal findings are compared with the VE."],
      [1, "Position her in the dorsal position with knees flexed and apart, covered", "Comfort and dignity."],
    ]],
    ["Aseptic technique", [
      [1, "Wash hands and put on sterile gloves", "Prevents ascending infection."],
      [1, "Swab the vulva front to back with antiseptic, using each swab once", "Clean to dirty."],
      [1, "Inspect the vulva for discharge, bleeding, liquor, oedema, warts, FGM scars or varicosities", "Abnormal findings change management."],
    ]],
    ["Findings", [
      [1, "Separate the labia and insert two lubricated fingers gently, between contractions", "Reduces discomfort."],
      [2, "Assess the cervix: dilatation (cm), effacement, consistency and application to the presenting part", "Dilatation measures progress."],
      [1, "Membranes intact or ruptured; colour of liquor (clear, meconium, blood)", "Meconium may mean fetal distress."],
      [2, "Presenting part, position (sutures and fontanelles), station relative to the ischial spines, caput and moulding", "Detects malposition and obstruction."],
      [1, "Assess the pelvis (sacral curve, spines, subpubic arch) and exclude cord prolapse", "Cord prolapse is an emergency."],
    ]],
    ["After", [
      [1, "Listen to the fetal heart after the examination", "VE can occasionally cause cord compression or bradycardia."],
      [1, "Explain findings to the woman and plot them on the partograph / Labour Care Guide", "She has a right to know; plotting shows progress."],
    ]],
    CLOSE,
  ]),
  station(LAB, { slug: "mid-labour-care-guide", title: "Using the WHO Labour Care Guide", category: "Midwifery · Labour",
    scenario: "Mrs C is in active labour at 5 cm. Complete the WHO Labour Care Guide with the observations given, identify any alerts and state your actions." }, [
    ["Starting the guide", [
      [1, "Start the Labour Care Guide when the woman enters the active first stage (5 cm or more)", "The LCG replaced the 4 cm start of the old partograph."],
      [1, "Record identification, parity, labour onset, ruptured membranes time and risk factors", "Context for decisions."],
    ]],
    ["Supportive care and baby", [
      [1, "Record companion present, pain relief, oral fluids and posture (mobile / supine)", "Respectful care is part of the guide."],
      [2, "Record baseline FHR and decelerations every 30 minutes (every 15 in the second stage), amniotic fluid, fetal position, caput and moulding", "FHR below 110 or 160 and above, or late decelerations, are alerts."],
    ]],
    ["Woman and labour progress", [
      [1, "Record pulse, BP, temperature and urine (protein, acetone)", "Pulse below 60 or 120 and above, systolic BP below 80 or 140 and above, diastolic 90 and above, and temperature below 35 or 37.5 °C and above are alerts."],
      [2, "Record contractions per 10 minutes and duration, cervical dilatation and descent of the head", "2 or fewer, or more than 5, contractions in 10 minutes is an alert."],
      [2, "Compare time at each dilatation with the time limits (e.g. 5 cm ≥ 6 h, 6 cm ≥ 5 h, 7 cm ≥ 3 h, 8 cm ≥ 2.5 h, 9 cm ≥ 2 h)", "No progress for longer than these limits triggers review."],
    ]],
    ["Medication and decision", [
      [1, "Record oxytocin, drugs and IV fluids given", "Complete record."],
      [2, "Circle any value in the alert column, write the assessment and the plan (e.g. reposition, hydrate, call doctor), and review", "The LCG is a decision tool, not just a chart."],
    ]],
  ]),
  station(LAB, { slug: "mid-placenta-exam", title: "Examination of the placenta and membranes", category: "Midwifery · Labour",
    scenario: "The placenta has just been delivered. Examine it and report your findings." }, [
    ["Preparation", [
      [1, "Wear gloves and apron; place the placenta on a flat tray in good light", "Blood is infectious; good light shows defects."],
    ]],
    ["Membranes", [
      [1, "Hold the placenta by the cord and let the membranes hang to identify the hole the baby passed through", "A torn rim may hide missing pieces."],
      [2, "Check the amnion and chorion are complete; look for vessels running into the membranes that end abruptly (succenturiate lobe)", "A missing succenturiate lobe left in the uterus causes PPH and infection."],
    ]],
    ["Maternal surface", [
      [2, "Check that all cotyledons are present and fit together; note any missing pieces, clots, infarcts or calcification", "Retained cotyledons cause PPH; old clots suggest abruption."],
    ]],
    ["Fetal surface and cord", [
      [1, "Inspect the fetal surface and the cord insertion (central, eccentric, marginal / battledore, velamentous)", "Velamentous insertion risks vasa praevia."],
      [1, "Count the cord vessels (2 arteries, 1 vein) and note length, knots and haematomas", "A single umbilical artery is linked with fetal abnormalities."],
    ]],
    ["Completion", [
      [1, "Weigh the placenta (about one-sixth of the baby's weight) and estimate blood loss", "Very large or small placentas need comment."],
      [1, "Report incomplete placenta immediately, dispose according to policy/culture and document", "Incomplete placenta needs exploration of the uterus."],
    ]],
  ]),
  station(LAB, { slug: "mid-perineal-repair", title: "Episiotomy and repair of perineal tear", category: "Midwifery · Labour",
    scenario: "Mrs D has delivered and has a second-degree tear. Repair it." }, [
    OPEN,
    ["Assessment", [
      [2, "Inspect in good light with the woman in lithotomy; do a rectal examination to grade the tear (1st skin, 2nd muscle, 3rd/4th anal sphincter / mucosa)", "Third- and fourth-degree tears need a doctor and theatre."],
      [1, "Check the uterus is contracted and bleeding is controlled before starting", "PPH takes priority."],
    ]],
    ["Preparation", [
      [1, "Clean and drape; count swabs and needles; insert a tampon with tape above the apex if bleeding obscures", "Retained swabs are a serious error."],
      [1, "Infiltrate 1% lignocaine (up to 10 ml), aspirating before injecting, and test effect", "Pain-free repair; aspiration avoids IV injection."],
    ]],
    ["Repair", [
      [2, "Vaginal mucosa: start 1 cm above the apex with continuous absorbable suture down to the hymenal ring", "Anchoring above the apex controls bleeding vessels."],
      [2, "Perineal muscles: interrupted or continuous sutures without leaving dead space", "Dead space collects blood (haematoma)."],
      [1, "Skin: subcuticular or interrupted sutures, not too tight", "Tight sutures cause pain as oedema develops."],
    ]],
    ["Checks", [
      [1, "Remove the tampon; rectal examination to ensure no sutures through the rectum; count swabs and needles", "A stitch in the rectum can cause a fistula."],
      [1, "Advise on hygiene, pad changes, pain relief, pelvic floor exercises and signs of infection", "Promotes healing."],
    ]],
    CLOSE,
  ]),
  station(EMG, { slug: "mid-eclampsia-mgso4", title: "Management of eclampsia and magnesium sulphate", category: "Midwifery · Emergencies",
    scenario: "Mrs E, 35 weeks, BP 170/112, has just had a fit. Manage the situation and give magnesium sulphate." }, [
    ["Immediate care during the fit", [
      [2, "Shout for help; do not leave her; place her on her left side and protect her from injury", "Left lateral position keeps the airway clear and protects the fetus."],
      [1, "Clear the airway, give oxygen 4–6 L/min; do not put anything in her mouth", "Hypoxia worsens the outcome."],
      [1, "Insert an IV cannula and take blood (FBC, platelets, LFTs, U&E, clotting, group and save)", "HELLP and DIC are complications."],
    ]],
    ["Magnesium sulphate (Pritchard regimen)", [
      [2, "Loading dose: 4 g of 20% solution IV slowly over 5–20 minutes PLUS 10 g of 50% solution deep IM (5 g in each buttock with 1 ml 2% lignocaine)", "Magnesium is the drug of choice to stop and prevent fits."],
      [1, "Maintenance: 5 g of 50% solution deep IM into alternate buttocks every 4 hours for 24 hours after delivery or the last fit", "Continues protection."],
      [2, "Before each dose check: respiration ≥ 16/min, patellar reflexes present, urine output ≥ 30 ml/h (100 ml in 4 h)", "Magnesium toxicity causes respiratory arrest."],
      [1, "Keep calcium gluconate 1 g (10 ml of 10%) IV ready as the antidote", "Reverses respiratory depression."],
    ]],
    ["Further care", [
      [1, "Give an antihypertensive if diastolic ≥ 110 (e.g. hydralazine IV or nifedipine oral)", "Reduces the risk of stroke."],
      [1, "Catheterise and keep a fluid balance chart (restrict to about 80 ml/h)", "Fluid overload causes pulmonary oedema."],
      [1, "Plan delivery within 12 hours of the fit; monitor fetal heart", "Delivery is the cure."],
      [1, "Record observations every 15–30 minutes and document all drugs and times", "Detects deterioration."],
    ]],
  ]),
  station(EMG, { slug: "mid-shoulder-dystocia", title: "Management of shoulder dystocia (HELPERR)", category: "Midwifery · Emergencies",
    scenario: "The head has delivered but the shoulders do not follow with gentle traction, and the head is pulled back against the perineum (turtle sign). Manage the situation." }, [
    ["Recognition", [
      [1, "Recognise shoulder dystocia: turtle sign and failure of the shoulders with routine traction; note the time the head delivered", "Brain damage can occur after about 5 minutes."],
    ]],
    ["HELPERR", [
      [1, "H – call for Help (senior midwife, doctor, paediatrician); tell her to stop pushing", "Pushing impacts the shoulder further."],
      [1, "E – Evaluate for episiotomy (to make room for internal manoeuvres)", "Shoulder dystocia is a bony problem, but space helps the hand."],
      [2, "L – Legs: McRoberts manoeuvre (hyperflex the thighs onto the abdomen)", "Flattens the sacrum and frees most shoulders."],
      [2, "P – suprapubic Pressure on the posterior aspect of the anterior shoulder (CPR-like, continuous then rocking) with gentle traction", "Adducts and rotates the shoulder under the pubis."],
      [1, "E – Enter: internal rotational manoeuvres (Rubin II, Woods screw)", "Rotates the shoulders into the oblique diameter."],
      [1, "R – Remove the posterior arm", "Reduces the shoulder diameter."],
      [1, "R – Roll onto all fours (Gaskin manoeuvre)", "Changes pelvic dimensions and uses gravity."],
    ]],
    ["After delivery", [
      [1, "Avoid fundal pressure and strong downward traction", "These cause brachial plexus injury and uterine rupture."],
      [1, "Be ready for neonatal resuscitation and PPH; examine the baby for Erb's palsy and fractured clavicle", "Common complications."],
      [1, "Document the times, manoeuvres, which shoulder was anterior and staff present; debrief the parents", "Legal record and support."],
    ]],
  ]),
  station(EMG, { slug: "mid-cord-prolapse", title: "Management of cord prolapse", category: "Midwifery · Emergencies",
    scenario: "During a vaginal examination after spontaneous rupture of membranes you feel the umbilical cord in the vagina. Manage the situation." }, [
    ["Immediate actions", [
      [2, "Call for help and note the time; do not remove your fingers — push the presenting part up off the cord", "Relieves compression of the cord."],
      [1, "Handle the cord as little as possible; if outside the vagina, replace gently or wrap in warm saline-soaked gauze", "Handling and cold cause the vessels to spasm."],
      [2, "Position: knee–chest or exaggerated Sims (left lateral with hips raised on a pillow)", "Gravity moves the fetus away from the cord."],
      [1, "Alternatively fill the bladder with 500 ml saline through a catheter (clamp it)", "A full bladder lifts the presenting part and frees the midwife's hands."],
    ]],
    ["Further care", [
      [1, "Listen to the fetal heart continuously", "Shows whether the fetus is compromised."],
      [1, "Stop oxytocin; tocolysis (e.g. terbutaline) may be given if ordered", "Reduces contractions pressing on the cord."],
      [2, "Arrange immediate delivery: caesarean section, or assisted vaginal delivery if fully dilated", "Delivery is the definitive treatment."],
      [1, "Prepare for neonatal resuscitation; explain to the woman; document times and actions", "The baby may be hypoxic; record is vital."],
    ]],
  ]),
  station(PUER, { slug: "mid-postnatal-exam", title: "Postnatal examination of the mother", category: "Midwifery · Postnatal",
    scenario: "Mrs K delivered vaginally 2 days ago. Perform a postnatal examination and give advice." }, [
    OPEN,
    ["General", [
      [1, "Ask how she feels, sleep, pain, mood, passing urine and bowels", "Detects retention, constipation and early depression."],
      [1, "Check temperature, pulse, BP and pallor", "Fever suggests infection; high BP may mean postpartum pre-eclampsia."],
    ]],
    ["Head-to-toe (BUBBLE-HE)", [
      [1, "Breasts: nipples, engorgement, signs of mastitis; observe a feed", "Breastfeeding problems are common in the first days."],
      [2, "Uterus: fundal height (falls about 1 cm/day; not palpable by about 10–14 days), firmness and tenderness", "Slow involution suggests retained tissue or infection."],
      [1, "Bladder and bowels", "Retention and constipation are common."],
      [1, "Lochia: colour (rubra, serosa, alba), amount and smell", "Offensive or heavy lochia suggests infection or retained products."],
      [1, "Episiotomy/perineum: oedema, redness, discharge, wound healing", "Early detection of infection or breakdown."],
      [1, "Legs: Homans' sign, calf tenderness, swelling", "Detects deep vein thrombosis."],
      [1, "Emotions: baby blues versus postnatal depression or psychosis", "Severe mood change needs referral."],
    ]],
    ["Advice", [
      [1, "Nutrition, rest, hygiene, exclusive breastfeeding, family planning, immunisation for the baby and the 6-week check", "Prepares her for home."],
      [1, "Danger signs: heavy bleeding, fever, offensive lochia, severe headache, fits, breathing difficulty, calf pain", "She must return immediately."],
    ]],
    CLOSE,
  ]),
  station(NB, { slug: "mid-essential-newborn-care", title: "Essential newborn care at birth and cord care", category: "Midwifery · Newborn",
    scenario: "A healthy term baby has just been born and is crying. Give essential newborn care." }, [
    ["First minutes", [
      [2, "Dry the baby immediately and thoroughly, remove the wet cloth and place skin-to-skin on the mother's chest, covered with a cap", "Prevents hypothermia, the main early danger."],
      [1, "Assess breathing and colour; note the APGAR score at 1 and 5 minutes", "Identifies babies needing help."],
      [1, "Clamp and cut the cord after 1–3 minutes with sterile instruments; tie 2 cm from the skin", "Delayed clamping improves iron stores."],
    ]],
    ["Within the first hour", [
      [1, "Support breastfeeding within the first hour", "Colostrum protects against infection."],
      [1, "Apply chlorhexidine 7.1% gel to the cord stump (as per Nigerian guideline) and keep it clean and dry", "Reduces cord infection and neonatal deaths."],
      [1, "Give tetracycline eye ointment and vitamin K 1 mg IM", "Prevents ophthalmia neonatorum and haemorrhagic disease."],
    ]],
    ["Examination and records", [
      [1, "Weigh, measure head circumference and length, examine for abnormalities and check the anus", "Early detection of problems."],
      [1, "Give birth doses of BCG, OPV0 and hepatitis B, or refer to the immunisation clinic", "Protects from birth."],
      [1, "Delay the first bath for at least 24 hours; label the baby and document", "Bathing early causes hypothermia."],
      [1, "Teach the mother danger signs: not feeding, fast breathing, fever or cold, convulsions, yellow palms/soles, red or pus-discharging cord", "Early care-seeking."],
    ]],
  ]),
  station(NB, { slug: "mid-kangaroo-care", title: "Kangaroo mother care for a low-birth-weight baby", category: "Midwifery · Newborn",
    scenario: "Baby L weighs 1.7 kg and is stable. Teach the mother kangaroo mother care." }, [
    OPEN,
    ["Eligibility", [
      [1, "Confirm the baby is stable: breathing well without oxygen, no danger signs", "KMC is for stable small babies."],
    ]],
    ["Positioning", [
      [2, "Baby in nappy, cap and socks only, placed upright between the mother's breasts, chest to chest, head turned to one side and slightly extended", "Skin contact keeps the baby warm; the head position keeps the airway open."],
      [1, "Hold the baby with a binder/wrap firmly, with the top under the baby's ear; the mother's clothes cover both", "Secure and warm."],
      [1, "Encourage continuous contact for as many hours as possible, day and night; others (father) can take turns", "Longer contact gives more benefit."],
    ]],
    ["Feeding and monitoring", [
      [1, "Breastfeed every 2–3 hours; cup feed expressed milk if sucking is weak", "Small babies tire and need frequent feeds."],
      [1, "Check temperature, breathing and colour; weigh daily (expect gain of 15–20 g/kg/day once established)", "Shows the baby is thriving."],
    ]],
    ["Advice", [
      [1, "Teach danger signs: apnoea, cold, poor feeding, fast breathing, convulsions", "Prompt return to hospital."],
      [1, "Explain benefits: warmth, breastfeeding, fewer infections, bonding, earlier discharge", "Motivates the mother."],
    ]],
    CLOSE,
  ]),
  station(FP, { slug: "mid-implant-insertion", title: "Insertion of a contraceptive implant", category: "Midwifery · Family planning",
    scenario: "Mrs N has chosen a two-rod implant (Jadelle). Counsel her and insert it." }, [
    OPEN,
    ["Counselling and screening", [
      [1, "Confirm her choice and that she is not pregnant (WHO pregnancy checklist or test)", "Implant is not inserted in pregnancy."],
      [1, "Explain effectiveness (over 99%), duration (5 years for Jadelle, 3 years for Implanon), bleeding changes and quick return to fertility", "Informed choice improves continuation."],
      [1, "Screen for contraindications: unexplained vaginal bleeding, current breast cancer, severe liver disease", "Safety."],
    ]],
    ["Insertion", [
      [1, "Position the non-dominant arm, mark the site 8 cm above the medial epicondyle, in the groove between biceps and triceps", "Avoids nerves and vessels."],
      [1, "Clean the skin, drape and infiltrate local anaesthetic along the insertion track", "Asepsis and pain control."],
      [2, "Insert the trocar just under the skin (tenting it), advance and release each rod in a V shape, pointing towards the shoulder", "Subdermal placement makes removal easy."],
      [1, "Feel both rods under the skin and show the woman", "Confirms correct insertion."],
    ]],
    ["After", [
      [1, "Apply a band-aid and pressure bandage for 24–48 hours; keep dry", "Reduces bruising and infection."],
      [1, "Give a card with the type, date and removal date; tell her to return with pain, pus, an expelled rod or if she wants removal", "Follow-up and her right to remove at any time."],
    ]],
    CLOSE,
  ]),
  station(FP, { slug: "mid-iucd-insertion", title: "Interval IUCD (Copper T 380A) insertion", category: "Midwifery · Family planning",
    scenario: "Mrs O, para 3, has chosen the Copper T IUCD. Counsel her and insert it." }, [
    OPEN,
    ["Counselling and screening", [
      [1, "Confirm she is not pregnant and screen for current pelvic infection, STI risk, unexplained bleeding and cervical cancer", "Insertion in infection causes PID."],
      [1, "Explain: effective for up to 12 years, heavier periods at first, check the strings, return if pain, fever or missing strings", "Informed choice."],
    ]],
    ["Pelvic examination", [
      [1, "Bimanual examination to find the size and position of the uterus", "Prevents perforation."],
      [1, "Insert a speculum, inspect the cervix and clean it with antiseptic", "Asepsis."],
    ]],
    ["Insertion (no-touch technique)", [
      [1, "Load the IUCD in the sterile package (arms folded into the tube)", "Keeps it sterile."],
      [1, "Hold the cervix with a tenaculum and apply gentle traction; sound the uterus (usually 6–9 cm)", "Straightens the canal and measures depth."],
      [1, "Set the blue depth gauge to the sound measurement", "Ensures fundal placement."],
      [2, "Insert to the fundus, withdraw the insertion tube while holding the rod still to release the arms, then remove the rod and tube", "Correct fundal placement prevents expulsion."],
      [1, "Cut the strings 3–4 cm from the cervix", "She can feel them; long strings irritate the partner."],
    ]],
    ["After", [
      [1, "Watch for fainting or pain; teach how to check the strings; review after 3–6 weeks or after the next period", "Detects expulsion early."],
    ]],
    CLOSE,
  ]),
  station(ANC, { slug: "mid-health-talk-anc", title: "Health talk on danger signs in pregnancy and birth preparedness", category: "Midwifery · Antenatal",
    scenario: "Give a health talk to a group of pregnant women at the antenatal clinic on danger signs and birth preparedness." }, [
    ["Introduction", [
      [0.5, "Greet the group, introduce yourself and the topic; seat them comfortably", "Good rapport improves learning."],
      [0.5, "Ask what they already know", "Starts from what they know."],
    ]],
    ["Danger signs in pregnancy", [
      [1, "Vaginal bleeding", "May mean abortion, placenta praevia or abruption."],
      [1, "Severe headache, blurred vision, swelling of face and hands, fits", "Pre-eclampsia/eclampsia."],
      [1, "Fever, severe abdominal pain, fast or difficult breathing", "Infection, malaria, abruption or heart failure."],
      [1, "Reduced or absent fetal movements; leaking of fluid", "Fetal compromise; ruptured membranes."],
      [0.5, "Go to the health facility immediately if any occurs", "Reduces the first delay."],
    ]],
    ["Birth preparedness and complication readiness", [
      [1, "Choose a skilled attendant and the place of birth", "Skilled care reduces deaths."],
      [1, "Save money, arrange transport, identify a blood donor and a companion", "Removes the first and second delays."],
      [0.5, "Prepare clean items: wrappers, pads, baby clothes, soap", "Clean birth."],
      [0.5, "Know the signs of labour: regular painful contractions, show, rupture of membranes", "Arrives in time."],
    ]],
    ["Conclusion", [
      [0.5, "Use simple language and visual aids; allow questions", "Two-way communication."],
      [0.5, "Ask questions to check understanding; summarise and thank them", "Confirms learning."],
    ]],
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
