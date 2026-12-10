// Perioperative OSCE stations: theatre procedure checklists with marks and the
// reason for every step. Shown on the OSCE screen of the Perioperative app
// instead of the Critical Care (ICU) stations. Marks follow common school
// checklists; your school's checklist may differ slightly.

const SRC = "Perioperative Nursing practical checklist (standard theatre practice)";
const PAR = "PON 413 · Principles & Practice of Perioperative Nursing";

// Build sections from compact rows: [marks, activity, explanation].
function station(meta, sections) {
  let n = 0, total = 0;
  const out = sections.map(([label, rows]) => ({
    label,
    steps: rows.map(([marks, activity, explanation]) => { n += 1; total += marks; return { no: n, marks, activity, explanation }; }),
  }));
  return { source: SRC, practiceCategory: PAR, diagramIds: [], ...meta, totalMarks: total, sections: out };
}

export const PERIOP_OSCE_PROCEDURES = [
  station({ slug: "periop-surgical-scrub", title: "Surgical hand scrub (antisepsis)", category: "Asepsis",
    scenario: "You are the scrub nurse for an elective laparotomy. Demonstrate the surgical hand scrub before gowning and gloving, and explain each step." }, [
    ["A. Preparation", [
      [1, "Wear theatre attire, cap covering all hair and a well-fitted mask before scrubbing", "The cap and mask must be on first because touching them after the scrub would contaminate the hands."],
      [1, "Remove rings, watch and bracelets; nails short, clean, no varnish or artificial nails", "Jewellery and long or artificial nails harbour bacteria that the scrub cannot reach."],
      [1, "Inspect hands and forearms for cuts or skin lesions", "Broken skin carries bacteria and exposes you to blood-borne infection; report it before scrubbing."],
      [1, "Check the scrub solution (chlorhexidine 4% or povidone iodine 7.5%), sterile brush/nail pick and that the tap is elbow, knee or sensor operated", "Hands-free taps avoid re-contaminating clean hands."],
    ]],
    ["B. The scrub", [
      [1, "Adjust water to a comfortable temperature and wet hands and forearms, keeping hands above the elbows", "Water must run from the cleanest area (fingertips) down to the elbows, never back onto the hands."],
      [1, "Clean under each nail with the nail pick under running water", "Most bacteria on the hands live under the nails."],
      [2, "Apply antiseptic and wash using a systematic technique: palms, backs, between fingers, backs of fingers, thumbs, fingertips, wrists and forearms to 5 cm above the elbow", "A fixed order ensures no surface is missed; the forearms are covered because they touch the gown cuffs."],
      [1, "Treat each finger as having four sides and each arm in thirds", "Thinking of four sides prevents missed areas between and along the fingers."],
      [1, "Rinse from fingertips to elbows, one direction only, hands kept up", "Rinsing towards the elbows carries contaminated water away from the hands."],
      [1, "Complete the scrub for the recommended time (about 3–5 minutes for the first scrub of the day)", "Antiseptic needs contact time to reduce skin bacteria."],
      [1, "Turn off the tap with the elbow (or step away from the sensor)", "Touching the tap with the hands would re-contaminate them."],
    ]],
    ["C. Drying and entering theatre", [
      [1, "Enter theatre backwards, pushing the door with the back, hands held up and away from the body", "Prevents touching the door with clean hands."],
      [1, "Pick up the sterile towel from the gown pack without dripping on the pack", "Water dripping onto the pack can make it unsterile (strike-through)."],
      [1, "Dry each hand and arm with a separate end of the towel, fingertips to elbow, never going back", "Going back up the arm brings bacteria from the less clean elbow to the hand."],
      [1, "Discard the towel into the linen skip without lowering the hands below the waist", "Hands below waist level are considered contaminated."],
    ]],
  ]),

  station({ slug: "periop-gown-glove-closed", title: "Gowning and closed gloving", category: "Asepsis",
    scenario: "After the surgical scrub, put on a sterile gown and gloves using the closed gloving technique, then gown and glove the surgeon." }, [
    ["A. Gowning", [
      [1, "Pick up the folded gown by the inside of the neckline from the sterile pack", "Only the inside of the gown may be touched with bare hands; the outside must stay sterile."],
      [1, "Step back into a clear space and let the gown unfold, holding it away from the body", "The gown must not touch you, the floor or any unsterile surface as it opens."],
      [1, "Slide both arms into the sleeves, keeping hands inside the cuffs", "In closed gloving the bare hands never come out of the cuffs."],
      [1, "The circulating nurse ties the back neck and inside ties, touching only the inside/back", "The back of the gown is not sterile, so the circulator can fasten it."],
    ]],
    ["B. Closed gloving", [
      [1, "Through the sleeve, pick up the first glove and place it palm-to-palm on the opposite sleeve, fingers pointing to the elbow", "Positioning the glove on the cuff lets you pull it over the cuff without touching it with skin."],
      [1, "Grasp the glove cuff through the gown and turn it over the hand, then pull the sleeve to push the fingers in", "This keeps the hand covered by the gown or glove at all times."],
      [1, "Repeat for the second hand using the gloved hand", "The gloved hand can now handle the second glove's outside."],
      [1, "Adjust the fingers; check gloves for holes; double-glove where policy requires", "Double gloving reduces the risk of blood contact through glove perforation."],
    ]],
    ["C. Wrap-around tie and sterile field", [
      [1, "Pass the tie card (tag) to the circulator, turn round, take back the tie and fasten it at the side", "The wrap-around back of the gown now becomes sterile only while you keep the sterile zone in front."],
      [1, "Keep hands between chest and waist level in front, never folded under the arms", "Sterile areas of the gown are the front from chest to table level and the sleeves to 5 cm above the elbow."],
    ]],
    ["D. Gowning and gloving the surgeon", [
      [1, "Hand the gown to the surgeon by holding it by the outside shoulders with your hands protected under the gown", "Your sterile gloves touch only the sterile outside; the surgeon puts arms in."],
      [1, "Open-glove the surgeon: hold the glove open with fingers under the cuff, thumb away, and let the surgeon push the hand in", "Your gloved fingers stay under the everted cuff so they do not touch the surgeon's skin."],
      [1, "If a glove or gown is contaminated, say so and change it", "Admitting and correcting a break in technique is a key OSCE mark and protects the patient."],
    ]],
  ]),

  station({ slug: "periop-instrument-trolley", title: "Setting up the instrument trolley (Mayo and back table)", category: "Asepsis",
    image: "/osce/periop-instrument-trolley.jpg",
    scenario: "Prepare the sterile field and set the instrument trolley for an appendicectomy. Explain the rules of the sterile field as you work." }, [
    ["A. Preparation", [
      [1, "Damp-dust the trolley and check it is clean, dry and at the right height", "Dust carries bacteria; a dry surface prevents strike-through of drapes."],
      [1, "Check sterile packs: name, expiry date, sterilisation indicator change, packaging intact and dry", "A torn, wet or expired pack, or an unchanged indicator, is treated as unsterile."],
      [1, "Circulator opens the outer wrapper away from themselves first, then sides, then towards self", "Opening the far flap first avoids reaching over the sterile area."],
    ]],
    ["B. Setting the trolley", [
      [1, "Scrub nurse (gowned and gloved) opens inner wraps and drapes the trolley; only the top surface is sterile", "The edges and sides that hang below the trolley top are not sterile."],
      [1, "Arrange instruments in order of use and by group (cutting, holding, clamping, retracting, suturing)", "An organised trolley speeds passing instruments and helps counting."],
      [1, "Receive extra items (sutures, blades, swabs) from the circulator by the flip or hand-over technique without reaching over", "The circulator must never reach over the sterile field."],
      [1, "Load the blade onto the scalpel handle with a needle holder, never with fingers", "Prevents sharps injury."],
      [1, "Set up a neutral zone (kidney dish) for passing sharps", "A hands-free passing zone reduces needle and blade injuries."],
      [1, "Pour lotions with the circulator pouring slowly from a height without splashing; label all solutions and syringes", "Splashes wet the drapes (strike-through); unlabelled solutions cause drug errors."],
    ]],
    ["C. Maintaining the field", [
      [1, "Never turn your back on the sterile field; face it at all times", "You cannot watch for contamination behind you."],
      [1, "Sterile persons pass each other back to back or front to front", "Avoids sterile fronts touching unsterile backs."],
      [1, "If in doubt about sterility, consider it contaminated and replace it", "Sterility is absolute: an item is either sterile or not."],
      [1, "Cover the trolley if it must be left, and do not leave it unattended", "An unattended field cannot be guaranteed sterile."],
    ]],
  ]),

  station({ slug: "periop-swab-instrument-count", title: "Swab, sharps and instrument count", category: "Patient safety",
    scenario: "You are the scrub nurse for a caesarean section. Perform and document the counts with the circulating nurse." }, [
    ["A. Initial count", [
      [1, "Count with the circulating nurse together, aloud, before the incision", "Two people counting aloud reduces errors and creates a baseline."],
      [1, "Count swabs in bundles of five, separating each one and checking the X-ray detectable strip", "Swabs can stick together; the strip lets a retained swab be found on X-ray."],
      [1, "Count sharps (needles, blades) and instruments, including parts of multi-part instruments", "Small parts like screws or tips can be left behind."],
      [1, "Record the counts on the count board/record", "Written records allow comparison at closure."],
    ]],
    ["B. During surgery", [
      [1, "Add any extra items to the count immediately and record them", "Unrecorded extras cause a false 'correct' count at the end."],
      [1, "Use only X-ray detectable swabs in the wound; do not cut swabs", "Cut pieces are easily lost and impossible to count."],
      [1, "Keep used swabs in a swab rack, bagged in fives, until the final count", "Displaying swabs makes them easy to count and blood loss easy to estimate."],
    ]],
    ["C. Closing counts", [
      [1, "Count before closing a cavity (e.g. the uterus), before closing the peritoneum/fascia and at skin closure", "Each layer closed hides any retained item deeper."],
      [1, "Count in the same order: operative field, trolley, then discarded items", "A fixed order avoids missing items."],
      [1, "Tell the surgeon the count is correct (or incorrect) clearly", "The surgeon must know before closing."],
    ]],
    ["D. Incorrect count", [
      [1, "Inform the surgeon at once; stop closure; search the field, floor, linen and bins", "A missing item may still be in the patient."],
      [1, "If still missing, request an X-ray before the patient leaves theatre", "X-ray detects radio-opaque swabs and instruments."],
      [1, "Document the incident and actions taken and complete an incident report", "Records protect the patient and staff and support learning."],
    ]],
  ]),

  station({ slug: "periop-receive-patient", title: "Receiving the patient into theatre (pre-operative checks)", category: "Patient safety",
    scenario: "A 45-year-old woman arrives in the theatre reception for an abdominal hysterectomy. Receive her and complete the pre-operative checks." }, [
    ["A. Greeting and identity", [
      [1, "Greet the patient, introduce yourself and check comfort and privacy", "Reduces anxiety and builds trust."],
      [2, "Confirm identity: ask full name and date of birth and check against the ID band and case notes", "Asking the patient to state details avoids leading questions and wrong-patient surgery."],
      [1, "Confirm the procedure and site with the patient and the consent form; check site marking", "Prevents wrong-site and wrong-procedure surgery."],
    ]],
    ["B. Checklist", [
      [1, "Check the signed, valid consent form", "Surgery without valid consent is unlawful."],
      [1, "Check fasting time (food 6 h, clear fluids 2 h)", "Reduces the risk of aspiration under anaesthesia."],
      [1, "Check allergies (drugs, latex, plaster, iodine)", "Allergens must be removed from the theatre plan."],
      [1, "Check removal of jewellery, prostheses, dentures, make-up and nail varnish; hearing aid may stay until induction", "Metal can cause diathermy burns; nail varnish hides cyanosis; loose dentures may block the airway."],
      [1, "Check vital signs, weight, investigations (Hb, group and cross-match, blood available)", "Baseline values guide anaesthesia and fluid management."],
      [1, "Check bladder emptied or catheter, pre-medication given and time", "A full bladder can be injured in pelvic surgery."],
      [1, "Check pregnancy status where relevant and any implants or pacemaker", "Affects drugs, X-ray and diathermy use."],
    ]],
    ["C. Handover", [
      [1, "Take handover from the ward nurse and sign the theatre checklist", "Formal handover transfers responsibility safely."],
      [1, "Explain what will happen next and stay with the patient", "A nurse's presence reduces anxiety."],
    ]],
  ]),

  station({ slug: "periop-who-checklist", title: "WHO Surgical Safety Checklist", category: "Patient safety",
    scenario: "Lead the WHO Surgical Safety Checklist for a patient having an open reduction and internal fixation of the femur." }, [
    ["A. Sign In (before induction)", [
      [1, "Patient confirms identity, site, procedure and consent", "The patient is the best check of their own details."],
      [1, "Site marked (or not applicable)", "Marking prevents wrong-side surgery, especially in limbs."],
      [1, "Anaesthesia safety check complete; pulse oximeter on and working", "Machine and monitoring checks prevent avoidable anaesthetic harm."],
      [1, "Known allergy? Difficult airway or aspiration risk? Risk of > 500 ml blood loss (7 ml/kg in children)?", "Allows the team to prepare equipment, help and blood in advance."],
    ]],
    ["B. Time Out (before skin incision)", [
      [1, "All team members introduce themselves by name and role", "People speak up more readily when they know each other."],
      [1, "Confirm patient, site and procedure aloud", "A final check just before the irreversible step."],
      [1, "Antibiotic prophylaxis given within the last 60 minutes", "Tissue levels must be adequate at incision to prevent infection."],
      [1, "Anticipated critical events: surgeon (steps, duration, blood loss), anaesthetist (concerns), nursing (sterility confirmed, equipment issues)", "Shared planning prevents surprises."],
      [1, "Essential imaging displayed", "Needed for correct side and implant planning."],
    ]],
    ["C. Sign Out (before the patient leaves theatre)", [
      [1, "Nurse confirms aloud: name of procedure, counts complete, specimens labelled, equipment problems", "Confirms nothing is retained, specimens are not lost and faults are fixed."],
      [1, "Team reviews key concerns for recovery and management", "Ensures a safe handover to PACU."],
    ]],
  ]),

  station({ slug: "periop-positioning-lithotomy", title: "Positioning the patient: lithotomy and supine with arm boards", category: "Patient safety",
    scenario: "Position an anaesthetised patient in lithotomy for a vaginal hysterectomy, protecting her from injury." }, [
    ["A. Preparation", [
      [1, "Check the table, stirrups and padding are working and clean; have enough staff", "At least two people are needed to lift legs together safely."],
      [1, "Get the anaesthetist's permission before moving the patient and protect the airway, lines and catheter", "Movement can dislodge the tube or cannulas."],
    ]],
    ["B. Positioning", [
      [2, "Lift both legs together, flexing hips and knees slowly into the stirrups", "Lifting one leg at a time strains the pelvis, hips and lower back."],
      [1, "Pad the stirrups and the outer knee (fibular head)", "Pressure on the common peroneal nerve causes foot drop."],
      [1, "Buttocks at the table edge, not hanging over it", "Hanging buttocks strain the lumbosacral area."],
      [1, "Arms on arm boards abducted less than 90°, palms up, or tucked with elbows padded", "Over-abduction stretches the brachial plexus; elbow pressure injures the ulnar nerve."],
      [1, "Keep fingers clear of the table break when the foot section is lowered", "Fingers can be crushed."],
      [1, "Check that skin does not touch metal parts", "Contact with metal can cause diathermy burns."],
    ]],
    ["C. Ending the procedure", [
      [2, "Lower both legs together slowly and inform the anaesthetist", "Lowering suddenly causes a drop in blood pressure as blood pools in the legs."],
      [1, "Check skin, pressure areas and nerve function; document position, padding and findings", "Documentation shows care was taken and records any injury."],
    ]],
  ]),

  station({ slug: "periop-diathermy-plate", title: "Applying the diathermy (patient return) plate", category: "Patient safety",
    scenario: "Prepare and apply the patient return electrode for monopolar diathermy for a laparotomy." }, [
    ["A. Checks", [
      [1, "Check the diathermy machine and alarms are working and leads are intact", "Faulty equipment causes burns or shocks."],
      [1, "Ask about pacemakers, implants and metal prostheses", "Current near a pacemaker or metal can cause malfunction or burns; bipolar may be preferred."],
      [1, "Check the plate expiry date and gel; use a single-use plate once", "Dry gel reduces contact and causes burns."],
    ]],
    ["B. Application", [
      [2, "Apply to clean, dry, hairless skin over a well-perfused muscle mass (e.g. thigh or buttock), as close to the operative site as possible", "Good contact over muscle spreads current and avoids heat build-up."],
      [1, "Avoid bony prominences, scars, metal implants and areas where fluid may pool", "These reduce contact or concentrate current."],
      [1, "Ensure full contact with no wrinkles and connect the lead", "Partial contact concentrates current and burns."],
      [1, "Ensure the patient does not touch metal parts of the table", "Current can exit through small metal contact points."],
      [1, "Let alcohol-based skin prep dry fully before drapes and diathermy", "Alcohol vapour pooling under drapes can ignite (theatre fire)."],
    ]],
    ["C. During and after", [
      [1, "Keep the active electrode in an insulated holster when not in use", "Prevents accidental activation and burns."],
      [1, "After surgery, peel the plate off slowly and inspect the skin; document", "Detects and records any burn."],
    ]],
  ]),

  station({ slug: "periop-skin-prep-drape", title: "Skin preparation and draping", category: "Asepsis",
    scenario: "Prepare the skin and drape the patient for a right inguinal hernia repair." }, [
    ["A. Before prepping", [
      [1, "Confirm the site and remove hair only if needed, with clippers, not razors", "Razors cause tiny cuts that increase infection."],
      [1, "Check for allergy to the antiseptic (iodine, chlorhexidine)", "Prevents skin reactions and anaphylaxis."],
      [1, "Protect dependent areas from pooling of solution", "Pooled solution burns skin and may ignite with diathermy."],
    ]],
    ["B. Prepping", [
      [2, "Paint from the incision site outward in widening circles, never returning to the centre with a used swab", "Moves bacteria away from the incision."],
      [1, "Use a fresh swab on a sponge holder for each application; dirty areas (umbilicus, groin) last", "Avoids carrying bacteria from dirty to clean areas."],
      [1, "Prep a wide enough area to allow extension of the incision and drains", "The surgeon may need a bigger incision."],
      [1, "Allow the antiseptic to dry completely", "Drying gives contact time and removes the fire risk from alcohol."],
    ]],
    ["C. Draping", [
      [1, "Hold drapes high and unfold them away from you, protecting gloved hands under a cuff", "Keeps gloves sterile and avoids touching the patient."],
      [1, "Place drapes from the incision outward; once placed, do not move a drape towards the incision", "Moving it inward drags bacteria onto the site."],
      [1, "Secure with non-penetrating clips; if a drape is contaminated, cover it or replace it", "Penetrating clips puncture the barrier."],
    ]],
  ]),

  station({ slug: "periop-pacu-handover", title: "Receiving a patient in the recovery room (PACU)", category: "Recovery",
    scenario: "A patient arrives in PACU after a laparotomy under general anaesthesia. Receive the handover and give immediate care." }, [
    ["A. Immediate care", [
      [2, "Check airway first: patency, oxygen by mask, jaw thrust/airway adjunct if needed, suction ready", "Airway obstruction (usually by the tongue) is the commonest early danger."],
      [1, "Assess breathing: rate, depth, SpO₂, chest movement", "Detects respiratory depression from opioids or residual paralysis."],
      [1, "Assess circulation: pulse, BP, colour, capillary refill, wound and drain losses", "Detects bleeding and shock early."],
      [1, "Assess consciousness, pain and temperature", "Restlessness may mean hypoxia; hypothermia and pain need treatment."],
    ]],
    ["B. Handover", [
      [1, "Receive handover from the anaesthetist: procedure, anaesthetic, drugs, fluids, blood loss, problems, orders", "The recovery nurse needs full information to plan care."],
      [1, "Receive handover from the scrub nurse: wound, drains, catheter, packs, counts", "Confirms what was done and what to watch."],
    ]],
    ["C. Ongoing care and discharge", [
      [1, "Observe every 5–15 minutes and document", "Early changes are picked up quickly."],
      [1, "Position on the side (if not contraindicated) when drowsy", "Protects the airway from vomit and secretions."],
      [1, "Treat pain (pain score) and nausea as prescribed; keep warm", "Comfort and normal temperature speed recovery."],
      [2, "Discharge to the ward when criteria are met (e.g. Aldrete ≥ 9: awake, breathing well, stable vital signs, SpO₂ normal, pain and nausea controlled)", "Objective criteria make discharge safe."],
    ]],
  ]),

  station({ slug: "periop-specimen-handling", title: "Handling and labelling surgical specimens", category: "Patient safety",
    scenario: "The surgeon hands you a gallbladder and a lymph node for histology. Handle, label and dispatch the specimens." }, [
    ["A. Receiving", [
      [1, "Receive the specimen in a suitable container, not on a swab", "Specimens on swabs can be discarded by mistake."],
      [1, "Confirm with the surgeon the specimen name, site and side, and test required", "Wrong labels give wrong diagnoses."],
      [1, "Use the correct medium: formalin for histology; dry, sterile container for microbiology or frozen section", "Formalin kills organisms and spoils frozen section."],
    ]],
    ["B. Labelling and dispatch", [
      [2, "Label the container (not the lid) with full patient details, specimen, site, date and time", "Lids are separated from containers."],
      [1, "Complete the request form with clinical details and match it with the label", "The pathologist needs clinical information."],
      [1, "Record in the specimen register and sign out at Sign Out", "Prevents loss of specimens."],
      [1, "Handle formalin with gloves and avoid spills; bag the specimen", "Formalin is toxic and irritant."],
    ]],
  ]),

  station({ slug: "periop-tourniquet", title: "Applying a pneumatic tourniquet", category: "Orthopaedics",
    scenario: "Apply a pneumatic tourniquet to the thigh for knee arthroscopy and describe its safe use." }, [
    ["A. Before application", [
      [1, "Check the machine, cuff, tubing and pressure gauge", "A leaking cuff gives a bloody field or uneven pressure."],
      [1, "Check contraindications: peripheral vascular disease, DVT, sickle cell, poor skin", "Ischaemia or clots could cause harm."],
      [1, "Choose the correct cuff size; place padding (wool) smoothly without wrinkles", "Wrinkles cause skin blisters and pinching."],
    ]],
    ["B. Application", [
      [1, "Place the cuff on the upper part of the limb, away from nerves at bony points", "Protects nerves from compression."],
      [1, "Protect the cuff from skin prep fluid", "Fluid under the cuff causes chemical burns."],
      [1, "Exsanguinate the limb (elevation or Esmarch bandage) as directed, then inflate to the prescribed pressure", "Removing blood gives a bloodless field."],
      [2, "Record the inflation time and pressure; tell the surgeon at 1 hour; keep total time under about 2 hours for a leg", "Prolonged ischaemia damages nerves and muscles."],
    ]],
    ["C. Removal", [
      [1, "Deflate on the surgeon's instruction and tell the anaesthetist", "Reperfusion releases acid and potassium and can drop BP."],
      [1, "Check skin, pulses and limb colour; document deflation time", "Detects tourniquet injury."],
    ]],
  ]),

  station({ slug: "periop-instrument-identification", title: "Instrument identification station (name, parts, uses, care)", category: "Instruments",
    image: "/viva-periop/artery-forceps.jpg",
    scenario: "You are shown a tray with Mayo scissors, Metzenbaum scissors, artery (Péan/mosquito) forceps, Kocher's, Allis and Babcock forceps, a needle holder, Adson's and dressing forceps. Pick up the instrument the examiner points to, identify it and answer questions on it." }, [
    ["A. Approach", [
      [1, "Hand hygiene and wear gloves before handling the instruments", "Instruments may be contaminated; gloves protect you and the instrument."],
      [1, "Pick the instrument up correctly (by the shanks or finger rings, tips pointing down and away)", "Safe handling avoids injury and shows familiarity."],
    ]],
    ["B. Identification (for each instrument)", [
      [2, "State the correct name and type (e.g. \"This is a curved Mayo scissors, a heavy dissecting scissors\")", "Correct naming is the main mark in an instrument station."],
      [2, "Describe its parts: tips/jaws, box lock or pivot, shanks, ratchet, finger rings", "Examiners ask you to point to the parts, as in the labelled posters."],
      [2, "Give its uses (e.g. Babcock — atraumatic holding of bowel and fallopian tube; Allis — tough tissue; Péan — clamping vessels)", "Knowing the use shows you can anticipate the surgeon's needs."],
      [1, "Distinguish it from look-alikes (Mayo vs Metzenbaum; Péan vs Kocher's; Allis vs Babcock; needle holder vs artery forceps; toothed vs dressing forceps)", "Mixing look-alikes is the commonest mistake in this station."],
    ]],
    ["C. Care and safety", [
      [1, "Check function: jaws meet, ratchet holds, scissors cut cleanly, no cracks at the box lock", "Faulty instruments must be removed and reported before surgery."],
      [1, "State correct use: tissue scissors not for sutures; toothed forceps never on bowel or vessels", "Misuse damages tissue and instruments."],
      [1, "Describe decontamination: open the box locks and ratchets, clean, inspect, pack and autoclave (134 °C 3 min or 121 °C 15 min)", "Closed joints trap debris and stop steam reaching all surfaces."],
      [1, "Include the instrument in the count", "Every instrument on the trolley must be counted."],
    ]],
  ]),

  station({ slug: "periop-passing-instruments", title: "Passing instruments to the surgeon", category: "Instruments",
    image: "/viva-periop/needle-holder.jpg",
    scenario: "You are scrubbed for a laparotomy. Demonstrate how you pass a scalpel, artery forceps, scissors, a loaded needle holder and dissecting forceps to the surgeon." }, [
    ["A. General rules", [
      [1, "Anticipate the next instrument by following the operation", "A good scrub nurse has the instrument ready before it is asked for."],
      [1, "Pass firmly into the surgeon's open palm so the surgeon need not look away from the wound", "A firm 'slap' lets the surgeon feel the instrument arrive without taking eyes off the field."],
      [1, "Pass in the position of use, with tips/curve pointing the way it will be used", "The surgeon can use it without turning it over."],
    ]],
    ["B. Specific instruments", [
      [2, "Scalpel: pass in a kidney dish (neutral zone) or handle first with blade down and away; announce 'sharp'", "Hand-to-hand passing of blades causes injuries."],
      [1, "Ratcheted instruments (artery forceps, Allis, Babcock, Kocher's): pass closed on the first ratchet, rings into the palm, curve up", "The surgeon can open it with one hand."],
      [1, "Scissors: pass closed, finger rings into the palm, tips curved in the direction of use", "Open scissors can cut the surgeon or drapes."],
      [2, "Needle holder: needle clamped one-third from the swage, point facing up and towards the surgeon's thumb, suture end controlled", "The surgeon can start suturing at once and the loose suture does not drag across the field."],
      [1, "Dissecting forceps: pass with tips closed and pointing down, handle towards the surgeon", "Held like a pen."],
    ]],
    ["C. Afterwards", [
      [1, "Receive used instruments back, wipe them clean with a moist swab and return them to their place", "Blood dries on instruments and makes them sticky and hard to clean."],
      [1, "Keep track of every instrument and needle for the count", "Nothing must be left in the patient."],
    ]],
  ]),
];

export const PERIOP_OSCE_KEY_POINTS = [
  ["Catheterisation in theatre", "Aseptic technique, lubricate, empty bladder before pelvic surgery, secure the catheter, record size and urine output."],
  ["Taking off gown and gloves", "Gown first (pulled off from the shoulders, rolled inside out away from the body), then gloves glove-to-glove, skin-to-skin; hand hygiene."],
  ["Laparoscopy set-up", "Check camera, light source, insufflator (CO₂ cylinder, pressure 12–15 mmHg), white balance, defog scope; Veress needle aspiration test."],
  ["Plaster of Paris application", "Pad bony points, soak roll until bubbles stop, apply without tension, mould with palms not fingers, check circulation (5 Ps) and elevate."],
  ["Wound dressing at end of surgery", "Apply the dressing before removing the drapes; record drains; check for bleeding."],
  ["Fire in theatre", "Stop gas flow, remove burning material, smother with a wet towel or use a CO₂ extinguisher, look after the patient, raise the alarm (RACE)."],
  ["Needle-stick injury in theatre", "Let it bleed, wash, report, risk-assess the source, start PEP as soon as possible, record the incident."],
  ["Malignant hyperthermia", "Rising ETCO₂, tachycardia, rigidity, then fever: stop volatile agent, 100% O₂, call for help, dantrolene 2.5 mg/kg, cool the patient."],
];

export const PERIOP_OSCE_TIPS = [
  "Read the scenario twice. Marks are given only for steps the examiner sees or hears.",
  "Talk as you work: \"I am now checking the expiry date and indicator because…\".",
  "Easy marks every time: greet, identify, explain, check consent, hand hygiene, privacy; at the end dispose of sharps and waste safely, hand hygiene, document and report.",
  "Asepsis is the theme of most theatre stations: hands above the waist, never turn your back on the field, if in doubt it is contaminated.",
  "Quote numbers: arm abduction < 90°, fasting 6 h food / 2 h clear fluids, antibiotics within 60 min, tourniquet tell surgeon at 1 h.",
  "If you make a mistake, say so and correct it: \"I have contaminated my glove; I will change it.\"",
];
