-- Perioperative Nursing: practice questions for the "Theatre Nursing in Depth" lessons
-- (97 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative app sees these.
--   GSE 420 · Ethico-legal Aspects: 8
--   PAN 414 · Anaesthesia: 19
--   PON 413 · Principles & Practice of Perioperative Nursing: 29
--   PON 415 · Post-Anaesthesia Care (PACU): 8
--   PON 416 · General Surgery: 22
--   PON 423 · Cardiothoracic Surgery: 3
--   PON 423 · Neurosurgery: 2
--   PON 423 · Reconstructive (Plastic) Surgery: 2
--   PON 423 · Urology: 4
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 413 · Principles & Practice of Perioperative Nursing', 'According to the usual fasting guidance, an adult for elective surgery may drink clear fluids until:', '["2 hours before anaesthesia", "6 hours before anaesthesia", "30 minutes before anaesthesia", "Midnight the night before, for every patient"]'::jsonb, 0, '✔ 2 hours before anaesthesia: Clear fluids leave the stomach quickly, so allowing them until 2 hours before reduces thirst and dehydration without raising aspiration risk.

Why the other options are wrong:
✘ 6 hours before anaesthesia: 6 hours is the limit for food and formula, not clear fluids.
✘ Midnight the night before, for every patient: "Nil by mouth from midnight" causes needless dehydration and is outdated advice.
✘ 30 minutes before anaesthesia: Too close to induction; the stomach may still contain fluid.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A patient with severe systemic disease that limits activity but is not a constant threat to life is graded:', '["ASA III", "ASA I", "ASA II", "ASA V"]'::jsonb, 0, '✔ ASA III: ASA I is healthy, II mild disease, III severe disease, IV severe disease that is a constant threat to life, V moribund, VI brain-dead donor.

Why the other options are wrong:
✘ ASA I: ASA I is a normal healthy patient.
✘ ASA II: ASA II is mild systemic disease, e.g. controlled hypertension.
✘ ASA V: ASA V is a moribund patient not expected to survive without the operation.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The letter "E" added to an ASA grade (e.g. ASA IIIE) means:', '["The patient is elderly", "The operation is an emergency", "The patient is having elective surgery", "The patient has epilepsy"]'::jsonb, 1, '✔ The operation is an emergency: Emergency surgery carries extra risk, so it is marked with E.

Why the other options are wrong:
✘ The patient is elderly: Age is not shown by the letter E.
✘ The patient has epilepsy: Medical conditions are not coded by letters.
✘ The patient is having elective surgery: Elective cases have no letter.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which is the nurse''s main role in surgical consent?', '["Giving the premedication before checking consent", "Checking that the consent form is signed, valid, matches the procedure and side, and that the patient understands", "Signing the form on behalf of the patient", "Explaining the surgical risks instead of the surgeon"]'::jsonb, 1, '✔ Checking that the consent form is signed, valid, matches the procedure and side, and that the patient understands: The surgeon explains risks and benefits; the nurse checks and acts as advocate, reporting any doubts before premedication.

Why the other options are wrong:
✘ Explaining the surgical risks instead of the surgeon: The person doing the procedure (or a trained delegate) must explain risks.
✘ Signing the form on behalf of the patient: The patient (or legal guardian) signs; the nurse does not consent for them.
✘ Giving the premedication before checking consent: Consent must be valid before sedative premedication, which can impair understanding.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Hair at the operation site, if it must be removed, should be removed:', '["Always, for every operation", "With depilatory cream applied in theatre after draping", "With clippers on the day of surgery", "With a razor the night before"]'::jsonb, 2, '✔ With clippers on the day of surgery: Razors cause tiny cuts where bacteria grow, increasing surgical site infection.

Why the other options are wrong:
✘ With a razor the night before: Shaving the night before allows bacteria to multiply in the small cuts.
✘ With depilatory cream applied in theatre after draping: Cream is not applied after draping and can cause skin reactions.
✘ Always, for every operation: Hair is removed only when it interferes with surgery.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why are patients asked to remove nail varnish before surgery?', '["It carries MRSA", "It hides cyanosis and can interfere with pulse oximetry", "It affects the anaesthetic drugs", "Varnish is flammable and always catches fire"]'::jsonb, 1, '✔ It hides cyanosis and can interfere with pulse oximetry: The nail bed is used to observe colour and the oximeter probe reads light through the nail.

Why the other options are wrong:
✘ Varnish is flammable and always catches fire: Fire risk is not the main reason.
✘ It carries MRSA: Not the reason.
✘ It affects the anaesthetic drugs: Varnish does not affect drugs.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which criterion is required before a patient can go home after day-case general anaesthesia?', '["The patient must drive home to show alertness", "A responsible adult to escort them home and stay with them for 24 hours", "The patient must have had no pain at all for 48 hours", "The patient must sign legal documents to prove capacity"]'::jsonb, 1, '✔ A responsible adult to escort them home and stay with them for 24 hours: Effects of anaesthesia can last a day; someone must be available if problems arise.

Why the other options are wrong:
✘ The patient must drive home to show alertness: Patients must not drive for 24 hours after general anaesthesia.
✘ The patient must have had no pain at all for 48 hours: Day-case patients go home the same day; pain need only be controlled.
✘ The patient must sign legal documents to prove capacity: Patients are advised not to sign legal documents for 24 hours.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Before major surgery, the combined oral contraceptive pill is often stopped about 4 weeks earlier because it:', '["Increases the risk of deep vein thrombosis", "Interacts with all anaesthetic drugs", "Makes fasting impossible", "Causes post-operative bleeding"]'::jsonb, 0, '✔ Increases the risk of deep vein thrombosis: Oestrogen increases clotting; surgery and immobility add to the risk.

Why the other options are wrong:
✘ Interacts with all anaesthetic drugs: That is not the reason.
✘ Causes post-operative bleeding: It increases clotting rather than bleeding.
✘ Makes fasting impossible: Unrelated.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Patients on warfarin having elective surgery usually:', '["Stop warfarin about 5 days before, with INR checked and bridging heparin if at high risk", "Continue warfarin unchanged for all operations", "Double the dose the night before", "Stop it only on the morning of surgery"]'::jsonb, 0, '✔ Stop warfarin about 5 days before, with INR checked and bridging heparin if at high risk: Warfarin''s effect lasts days; stopping early and checking INR reduces bleeding, while heparin protects high-risk patients from clots.

Why the other options are wrong:
✘ Double the dose the night before: This would increase bleeding.
✘ Continue warfarin unchanged for all operations: Most major surgery is unsafe with a high INR.
✘ Stop it only on the morning of surgery: Too late; the effect persists for days.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In planning the operating list, a latex-allergic patient should be placed:', '["After any infected (dirty) case", "Last on the list", "First on the list", "Anywhere, as latex allergy only matters with gloves"]'::jsonb, 2, '✔ First on the list: At the start of the day the room has not had latex particles in the air from earlier cases.

Why the other options are wrong:
✘ Last on the list: By then latex particles from earlier cases are in the air.
✘ Anywhere, as latex allergy only matters with gloves: Airborne latex particles can trigger reactions.
✘ After any infected (dirty) case: Order should be latex-free first; dirty cases go last.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In general, infected ("dirty") cases on a list are done:', '["In the middle of the list", "Last, after clean cases", "In the recovery room", "First, to get them out of the way"]'::jsonb, 1, '✔ Last, after clean cases: This prevents carrying infection to clean wounds; the room is then fully cleaned.

Why the other options are wrong:
✘ First, to get them out of the way: This would expose following clean cases to contamination.
✘ In the middle of the list: There is no benefit.
✘ In the recovery room: Surgery is done in the operating room.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The usual number of air changes per hour in a conventional operating room is about:', '["200", "2", "None; windows are opened instead", "20"]'::jsonb, 3, '✔ 20: Frequent filtered air changes with positive pressure dilute and remove airborne bacteria.

Why the other options are wrong:
✘ 2: Far too few.
✘ 200: Far more than standard.
✘ None; windows are opened instead: Windows must not be opened in theatre.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Laminar (ultra-clean) air flow is especially important for:', '["Dental extraction", "Endoscopy of the stomach", "Joint replacement surgery", "Incision of a small abscess"]'::jsonb, 2, '✔ Joint replacement surgery: Implant infections are devastating; ultra-clean air reduces airborne bacteria landing in the wound.

Why the other options are wrong:
✘ Dental extraction: Not required.
✘ Incision of a small abscess: A dirty case; laminar flow is not essential.
✘ Endoscopy of the stomach: Not a sterile cavity procedure.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why should theatre doors be kept closed during surgery?', '["To reduce noise for the surgeon only", "To stop the patient escaping", "Opening them disturbs positive-pressure air flow and lets less clean air in", "To keep the theatre warm only"]'::jsonb, 2, '✔ Opening them disturbs positive-pressure air flow and lets less clean air in: Each opening increases airborne contamination.

Why the other options are wrong:
✘ To keep the theatre warm only: Temperature is controlled by air conditioning; infection control is the main reason.
✘ To stop the patient escaping: Not the reason.
✘ To reduce noise for the surgeon only: Noise is a minor issue; air flow is the key reason.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A broken piece of equipment found in theatre should be:', '["Removed from use, labelled \"do not use\" and reported for repair", "Repaired by the nurse with tape", "Used carefully until the list ends", "Hidden in the store to avoid blame"]'::jsonb, 0, '✔ Removed from use, labelled "do not use" and reported for repair: Labelling prevents another person using it and harming a patient.

Why the other options are wrong:
✘ Hidden in the store to avoid blame: This is unsafe and dishonest.
✘ Used carefully until the list ends: Faulty equipment can harm patients.
✘ Repaired by the nurse with tape: Only qualified engineers should repair medical equipment.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'For a patient on the prone position, the most important additional protection is for the:', '["Occiput only", "Eyes and face", "Sacrum only", "Heels only"]'::jsonb, 1, '✔ Eyes and face: Pressure on the eyes can cause blindness; the head must rest on a proper support with eyes free.

Why the other options are wrong:
✘ Heels only: Heels are a pressure point mainly in the supine position.
✘ Occiput only: The occiput is a pressure point in supine.
✘ Sacrum only: The sacrum is at risk in supine, not prone.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A patient in steep Trendelenburg for laparoscopic pelvic surgery is at risk of:', '["Reduced lung volumes, raised intracranial and eye pressure and sliding on the table", "Low intracranial pressure", "Foot drop from lithotomy only", "Better lung expansion"]'::jsonb, 0, '✔ Reduced lung volumes, raised intracranial and eye pressure and sliding on the table: Abdominal organs press on the diaphragm; head-down raises pressure in the head; non-slip mats help.

Why the other options are wrong:
✘ Low intracranial pressure: Head-down raises, not lowers, intracranial pressure.
✘ Better lung expansion: Lung expansion is reduced.
✘ Foot drop from lithotomy only: Foot drop relates to the peroneal nerve in lithotomy.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Reverse Trendelenburg (head-up) used for laparoscopic cholecystectomy carries a risk of:', '["Brachial plexus injury from shoulder braces", "Venous pooling in the legs and hypotension", "Aspiration because the head is down", "Raised intracranial pressure"]'::jsonb, 1, '✔ Venous pooling in the legs and hypotension: Blood collects in the legs when head-up; a footboard and DVT prevention are used.

Why the other options are wrong:
✘ Raised intracranial pressure: Head-up tends to lower intracranial pressure.
✘ Aspiration because the head is down: The head is up.
✘ Brachial plexus injury from shoulder braces: Braces are a Trendelenburg issue.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Wrist drop after surgery suggests injury to the:', '["Common peroneal nerve", "Radial nerve, e.g. from the arm pressed against a screen pole", "Ulnar nerve", "Facial nerve"]'::jsonb, 1, '✔ Radial nerve, e.g. from the arm pressed against a screen pole: The radial nerve winds round the humerus and supplies the wrist extensors.

Why the other options are wrong:
✘ Ulnar nerve: Ulnar injury causes a claw hand and numb little finger.
✘ Common peroneal nerve: That causes foot drop.
✘ Facial nerve: That causes facial weakness.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In the lateral position for a thoracotomy, an axillary roll is placed under the chest to:', '["Protect the brachial plexus and vessels of the lower arm from compression", "Hold the patient''s head", "Keep the patient warm", "Raise the operative lung"]'::jsonb, 0, '✔ Protect the brachial plexus and vessels of the lower arm from compression: It lifts the chest so the dependent shoulder and axilla are not crushed.

Why the other options are wrong:
✘ Raise the operative lung: Not its purpose.
✘ Hold the patient''s head: The head has its own support.
✘ Keep the patient warm: Not its purpose.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The sitting (beach-chair) position for posterior fossa surgery carries a particular risk of:', '["Retinal haemorrhage from head-down", "Venous air embolism", "Aspiration of gastric contents in every case", "Foot drop"]'::jsonb, 1, '✔ Venous air embolism: The operative site is above the heart, so open veins can draw in air.

Why the other options are wrong:
✘ Foot drop: Not a specific risk of sitting.
✘ Aspiration of gastric contents in every case: Not the specific risk.
✘ Retinal haemorrhage from head-down: The head is up.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In the kidney (lateral with bridge) position, the bridge is lowered before closing because:', '["Closing with the bridge up puts the wound under tension", "It is needed to remove the drains", "It stops the patient sliding", "It makes the anaesthetist''s work easier"]'::jsonb, 0, '✔ Closing with the bridge up puts the wound under tension: Lowering it relaxes the flank so the layers close without tension; it also stops caval compression.

Why the other options are wrong:
✘ It makes the anaesthetist''s work easier: Not the main reason.
✘ It is needed to remove the drains: Unrelated.
✘ It stops the patient sliding: Not the reason.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In the monopolar diathermy circuit, the current leaves the patient through the:', '["Surgeon''s glove", "Active pencil tip", "Patient return electrode (plate)", "ECG electrodes"]'::jsonb, 2, '✔ Patient return electrode (plate): The plate collects the current over a large area so it does not heat the skin.

Why the other options are wrong:
✘ Active pencil tip: The pencil is where current enters the tissue.
✘ Surgeon''s glove: Current must not pass through staff.
✘ ECG electrodes: Current exiting through ECG electrodes causes burns — that is a hazard.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The best site for the diathermy plate is:', '["Clean, dry, hairless skin over well-perfused muscle near the operative site", "Over a metal hip replacement", "Over a scar", "Over a bony prominence"]'::jsonb, 0, '✔ Clean, dry, hairless skin over well-perfused muscle near the operative site: Muscle conducts well and spreads current; closeness shortens the current path.

Why the other options are wrong:
✘ Over a bony prominence: Bone has little blood flow, giving poor conduction and burns.
✘ Over a metal hip replacement: Metal concentrates current and can cause internal burns.
✘ Over a scar: Scar tissue conducts poorly.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why must alcohol-based skin preparation be allowed to dry completely before draping and using diathermy?', '["Alcohol is only effective when wet", "Alcohol vapour trapped under drapes can ignite", "Wet skin makes drapes slip", "Alcohol stops the diathermy working"]'::jsonb, 1, '✔ Alcohol vapour trapped under drapes can ignite: Diathermy sparks plus alcohol fuel plus oxygen can cause a surgical fire.

Why the other options are wrong:
✘ Wet skin makes drapes slip: A minor issue; fire is the danger.
✘ Alcohol stops the diathermy working: It does not.
✘ Alcohol is only effective when wet: Antiseptic action continues as it dries.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Surgical smoke from diathermy should be removed with smoke evacuators because it:', '["Is always flammable", "Makes the theatre too warm", "Contains toxic chemicals and may contain viral and cell particles", "Stops the camera working"]'::jsonb, 2, '✔ Contains toxic chemicals and may contain viral and cell particles: Inhaling it regularly may harm staff.

Why the other options are wrong:
✘ Makes the theatre too warm: Not the reason.
✘ Stops the camera working: A minor problem in laparoscopy only.
✘ Is always flammable: The concern is staff health.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Eye protection during laser surgery must be:', '["Ordinary prescription spectacles", "Needed only for the surgeon", "Sunglasses", "Specific to the wavelength of the laser in use"]'::jsonb, 3, '✔ Specific to the wavelength of the laser in use: Each laser type needs a matching filter; wrong glasses do not protect the retina.

Why the other options are wrong:
✘ Ordinary prescription spectacles: These do not filter laser light.
✘ Sunglasses: They do not provide rated protection.
✘ Needed only for the surgeon: Patient and all staff in the room need protection.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The extinguisher recommended for an electrical fire in theatre is:', '["Sand only", "Foam", "Carbon dioxide (CO₂)", "Water"]'::jsonb, 2, '✔ Carbon dioxide (CO₂): CO₂ does not conduct electricity and leaves no residue.

Why the other options are wrong:
✘ Water: Water conducts electricity and risks electrocution.
✘ Foam: Foam is not recommended for live electrical equipment.
✘ Sand only: Not practical for equipment fires.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In the RACE fire response, the "C" stands for:', '["Call the surgeon", "Continue surgery", "Contain — close doors to limit spread", "Count the swabs"]'::jsonb, 2, '✔ Contain — close doors to limit spread: RACE: Rescue, Alarm, Contain, Extinguish or Evacuate.

Why the other options are wrong:
✘ Call the surgeon: The alarm is the "A".
✘ Continue surgery: Patient safety comes first.
✘ Count the swabs: Counting is not part of the fire response.'),
('PON 416 · General Surgery', 'Which instrument is atraumatic and used to hold the appendix or fallopian tube?', '["Allis forceps", "Kocher''s forceps", "Babcock forceps", "Backhaus towel clip"]'::jsonb, 2, '✔ Babcock forceps: Their smooth, rounded fenestrated jaws encircle tubular structures without crushing them.

Why the other options are wrong:
✘ Kocher''s forceps: Kocher''s have teeth and crush tissue.
✘ Allis forceps: Allis have small teeth and cause some trauma.
✘ Backhaus towel clip: Towel clips secure drapes.'),
('PON 416 · General Surgery', 'A self-retaining abdominal retractor is the:', '["Langenbeck retractor", "Deaver retractor", "Balfour retractor", "Morris retractor"]'::jsonb, 2, '✔ Balfour retractor: It holds the wound open by itself, freeing the assistant''s hands.

Why the other options are wrong:
✘ Langenbeck retractor: Langenbeck is hand-held.
✘ Deaver retractor: Deaver is hand-held.
✘ Morris retractor: Morris is hand-held.'),
('PON 416 · General Surgery', 'A needle holder is distinguished from an artery forceps by:', '["Having teeth at the tip", "Having no ratchet", "Short, broad jaws with criss-cross serrations, often with gold handles", "Always being curved"]'::jsonb, 2, '✔ Short, broad jaws with criss-cross serrations, often with gold handles: Artery forceps have longer jaws with transverse serrations.

Why the other options are wrong:
✘ Having no ratchet: Both have ratchets.
✘ Always being curved: Both can be straight or curved.
✘ Having teeth at the tip: Teeth are a feature of Kocher''s.'),
('PON 416 · General Surgery', 'Before sterilisation, the first and most important step in decontaminating instruments is:', '["Storing them overnight in the sluice", "Packing them wet", "Thorough cleaning to remove blood and tissue", "Spraying with alcohol only"]'::jsonb, 2, '✔ Thorough cleaning to remove blood and tissue: Dried organic matter shields micro-organisms from steam.

Why the other options are wrong:
✘ Packing them wet: Wet packs cannot be sterilised properly.
✘ Storing them overnight in the sluice: Delay lets blood dry on.
✘ Spraying with alcohol only: Alcohol does not clean off organic debris.'),
('PON 416 · General Surgery', 'During cleaning and sterilising, ratcheted instruments must be:', '["Opened (unlocked)", "Oiled heavily with cooking oil", "Locked on the last ratchet", "Taped closed"]'::jsonb, 0, '✔ Opened (unlocked): Closed box locks and ratchets trap debris and block steam.

Why the other options are wrong:
✘ Locked on the last ratchet: This hides surfaces from cleaning.
✘ Taped closed: Tape blocks steam.
✘ Oiled heavily with cooking oil: Only approved instrument lubricant is used.'),
('PON 416 · General Surgery', 'A standard steam sterilisation cycle is:', '["100 °C for 1 minute", "134 °C for 3 minutes or 121 °C for 15 minutes", "60 °C for 1 hour", "200 °C for 1 second"]'::jsonb, 1, '✔ 134 °C for 3 minutes or 121 °C for 15 minutes: Higher temperature needs a shorter holding time to kill spores.

Why the other options are wrong:
✘ 100 °C for 1 minute: Boiling does not reliably kill spores.
✘ 60 °C for 1 hour: This is a washing temperature, not sterilisation.
✘ 200 °C for 1 second: Not a recognised cycle.'),
('PON 416 · General Surgery', 'Traceability in decontamination means:', '["Tracing the surgeon''s name on the list", "Labelling swabs with a marker", "Counting instruments at the end of surgery", "Being able to tell which instrument set was used on which patient"]'::jsonb, 3, '✔ Being able to tell which instrument set was used on which patient: This allows patients to be traced if a sterilisation failure or infection occurs.

Why the other options are wrong:
✘ Labelling swabs with a marker: Not the meaning.
✘ Counting instruments at the end of surgery: That is the count, not traceability.
✘ Tracing the surgeon''s name on the list: Not the meaning.'),
('PON 416 · General Surgery', 'Which suture is absorbable and monofilament, often used for abdominal wall mass closure?', '["Vicryl Rapide", "Silk", "Nylon", "PDS (polydioxanone)"]'::jsonb, 3, '✔ PDS (polydioxanone): It keeps strength for weeks and is absorbed over about 6 months, suitable for the abdominal wall.

Why the other options are wrong:
✘ Silk: Silk is non-absorbable and braided.
✘ Nylon: Nylon is non-absorbable.
✘ Vicryl Rapide: It is absorbed too quickly for the abdominal wall.'),
('PON 416 · General Surgery', 'A disadvantage of braided sutures compared with monofilament is that they:', '["Cannot be used on skin", "Are impossible to tie", "Are always non-absorbable", "Can harbour bacteria between the strands"]'::jsonb, 3, '✔ Can harbour bacteria between the strands: The spaces in braided sutures can hold bacteria, raising infection risk.

Why the other options are wrong:
✘ Are impossible to tie: Braided sutures tie easily.
✘ Are always non-absorbable: Vicryl is braided and absorbable.
✘ Cannot be used on skin: Some braided sutures can be.'),
('PON 416 · General Surgery', 'Suture size 6-0 compared with 2-0 is:', '["Finer (thinner)", "Thicker", "The same thickness", "Always absorbable"]'::jsonb, 0, '✔ Finer (thinner): The more zeros, the thinner the suture; 6-0 is used for vessels and the face.

Why the other options are wrong:
✘ Thicker: More zeros means thinner.
✘ The same thickness: They differ.
✘ Always absorbable: Size does not indicate absorbability.'),
('PON 416 · General Surgery', 'Skin sutures on the face are usually removed after about:', '["14 days", "1 day", "3–5 days", "21 days"]'::jsonb, 2, '✔ 3–5 days: The face has a good blood supply and heals quickly; early removal reduces scarring.

Why the other options are wrong:
✘ 14 days: That is for areas over joints.
✘ 21 days: Far too long.
✘ 1 day: Too soon for healing.'),
('PON 416 · General Surgery', 'Which needle is preferred for suturing skin?', '["Straight hollow needle", "Blunt needle", "Cutting (or reverse cutting) needle", "Round-bodied needle"]'::jsonb, 2, '✔ Cutting (or reverse cutting) needle: Skin is tough; a cutting edge passes through it easily.

Why the other options are wrong:
✘ Round-bodied needle: Round-bodied needles are for soft tissues like bowel.
✘ Blunt needle: Blunt needles are for friable organs like liver.
✘ Straight hollow needle: Not a suturing needle.'),
('PON 416 · General Surgery', 'A swaged (atraumatic) needle is one that:', '["Has a blunt tip", "Is made of plastic", "Is attached to the suture without an eye", "Has a large eye for threading"]'::jsonb, 2, '✔ Is attached to the suture without an eye: Without an eye the needle and suture pass through tissue as one, causing less trauma.

Why the other options are wrong:
✘ Has a large eye for threading: That is an eyed needle, which causes more trauma.
✘ Has a blunt tip: That is a blunt needle.
✘ Is made of plastic: Surgical needles are steel.'),
('PON 416 · General Surgery', 'Gelfoam and Surgicel are examples of:', '["Antibiotics", "Sutures", "Topical haemostatic agents", "Skin adhesives"]'::jsonb, 2, '✔ Topical haemostatic agents: They provide a framework for clotting on oozing surfaces.

Why the other options are wrong:
✘ Antibiotics: They are not antibiotics.
✘ Skin adhesives: Not skin glues.
✘ Sutures: They are not sutures.'),
('PON 416 · General Surgery', 'In estimating blood loss, a used swab that weighs 50 g more than its dry weight contains about:', '["0.5 ml", "5 ml", "500 ml", "50 ml of blood"]'::jsonb, 3, '✔ 50 ml of blood: 1 g of blood is about 1 ml.

Why the other options are wrong:
✘ 5 ml: Underestimates tenfold.
✘ 500 ml: Overestimates tenfold.
✘ 0.5 ml: Far too low.'),
('PON 416 · General Surgery', 'An advantage of a closed suction drain (Redivac) over an open corrugated drain is:', '["It can be left forever", "It works without a vacuum", "It needs no securing", "Lower infection risk and measurable drainage"]'::jsonb, 3, '✔ Lower infection risk and measurable drainage: The closed system keeps bacteria out and collects fluid in a graduated bottle.

Why the other options are wrong:
✘ It needs no securing: All drains must be secured.
✘ It can be left forever: Drains are removed as soon as drainage stops.
✘ It works without a vacuum: Closed suction drains rely on vacuum.'),
('PON 416 · General Surgery', 'The usual insufflation pressure for adult laparoscopy is about:', '["50 mmHg", "1–2 mmHg", "120 mmHg", "12–15 mmHg"]'::jsonb, 3, '✔ 12–15 mmHg: Higher pressures reduce venous return and breathing; lower pressures may give poor view.

Why the other options are wrong:
✘ 50 mmHg: Dangerous: severely reduces venous return.
✘ 1–2 mmHg: Too low to create a working space.
✘ 120 mmHg: Extremely dangerous.'),
('PON 416 · General Surgery', 'White balancing the laparoscopic camera means:', '["Calibrating it against a white object so colours appear true", "Turning the light source to maximum", "Cleaning the lens with a white swab", "Covering the camera with a white drape"]'::jsonb, 0, '✔ Calibrating it against a white object so colours appear true: Correct colours help the surgeon judge tissue and bleeding.

Why the other options are wrong:
✘ Cleaning the lens with a white swab: Not the meaning.
✘ Turning the light source to maximum: Not the meaning.
✘ Covering the camera with a white drape: That is draping, not white balancing.'),
('PON 416 · General Surgery', 'Shoulder-tip pain after laparoscopy is caused by:', '["Residual CO₂ irritating the diaphragm, referred via the phrenic nerve", "Positioning of the arms only", "The light cable burning the shoulder", "Infection of the port site"]'::jsonb, 0, '✔ Residual CO₂ irritating the diaphragm, referred via the phrenic nerve: Expelling as much gas as possible at the end reduces it.

Why the other options are wrong:
✘ Positioning of the arms only: Arm position may cause other pain, but shoulder-tip pain is referred.
✘ Infection of the port site: Not the usual cause.
✘ The light cable burning the shoulder: Not the cause.'),
('PON 416 · General Surgery', 'Which is a recognised complication of laparoscopy at the time of trocar entry?', '["Injury to major blood vessels or bowel", "Hypoglycaemia", "Hearing loss", "Retinal detachment"]'::jsonb, 0, '✔ Injury to major blood vessels or bowel: Blind entry with the Veress needle or trocar can puncture vessels or bowel.

Why the other options are wrong:
✘ Retinal detachment: Unrelated.
✘ Hearing loss: Unrelated.
✘ Hypoglycaemia: Unrelated.'),
('PON 416 · General Surgery', 'Why should a laparotomy set be available during every laparoscopic operation?', '["It is never needed", "Because laparoscopic instruments cannot be sterilised", "In case of conversion to open surgery for bleeding or difficulty", "To count against laparoscopic instruments"]'::jsonb, 2, '✔ In case of conversion to open surgery for bleeding or difficulty: Rapid conversion can save life.

Why the other options are wrong:
✘ Because laparoscopic instruments cannot be sterilised: They can be.
✘ To count against laparoscopic instruments: Not the reason.
✘ It is never needed: It may be needed urgently.'),
('PON 416 · General Surgery', 'The light cable end should never be laid on the drapes while switched on because:', '["It switches off the camera", "It contaminates the cable", "The intense light produces heat that can burn the patient or ignite drapes", "It wastes battery"]'::jsonb, 2, '✔ The intense light produces heat that can burn the patient or ignite drapes: Fibre-optic cable tips become very hot.

Why the other options are wrong:
✘ It wastes battery: Light sources are mains powered.
✘ It contaminates the cable: The reason is burns and fire.
✘ It switches off the camera: Unrelated.'),
('PAN 414 · Anaesthesia', 'The earliest sign of malignant hyperthermia under anaesthesia is usually:', '["Low blood pressure only", "Slow heart rate", "High body temperature at the start", "An unexplained rise in end-tidal CO₂ with tachycardia"]'::jsonb, 3, '✔ An unexplained rise in end-tidal CO₂ with tachycardia: Muscle hypermetabolism produces CO₂ first; high temperature is a late sign.

Why the other options are wrong:
✘ High body temperature at the start: Fever often comes later.
✘ Low blood pressure only: Not the earliest specific sign.
✘ Slow heart rate: Tachycardia, not bradycardia, is typical.'),
('PAN 414 · Anaesthesia', 'The specific drug treatment for malignant hyperthermia is:', '["Paracetamol only", "Suxamethonium", "Dantrolene 2.5 mg/kg IV", "Neostigmine"]'::jsonb, 2, '✔ Dantrolene 2.5 mg/kg IV: Dantrolene stops calcium release in muscle; repeat doses may be needed.

Why the other options are wrong:
✘ Suxamethonium: Suxamethonium is a trigger, not a treatment.
✘ Paracetamol only: Fever treatment does not stop the muscle reaction.
✘ Neostigmine: Neostigmine reverses non-depolarising muscle relaxants.'),
('PAN 414 · Anaesthesia', 'Which drugs trigger malignant hyperthermia?', '["Volatile anaesthetic agents and suxamethonium", "Propofol and fentanyl", "Paracetamol", "Local anaesthetics"]'::jsonb, 0, '✔ Volatile anaesthetic agents and suxamethonium: Susceptible patients react to these; trigger-free anaesthesia (TIVA) is used for them.

Why the other options are wrong:
✘ Propofol and fentanyl: These are safe in MH-susceptible patients.
✘ Local anaesthetics: They do not trigger MH.
✘ Paracetamol: Not a trigger.'),
('PAN 414 · Anaesthesia', 'The first adrenaline dose for adult anaphylaxis given intramuscularly is:', '["5 mg IV push", "0.05 mg orally", "0.5 mg (0.5 ml of 1:1000)", "1 mg of 1:1000 IV rapidly"]'::jsonb, 2, '✔ 0.5 mg (0.5 ml of 1:1000): IM into the outer thigh; repeat after 5 minutes if needed. Anaesthetists may titrate IV doses.

Why the other options are wrong:
✘ 5 mg IV push: Dangerous overdose.
✘ 0.05 mg orally: Not effective in anaphylaxis.
✘ 1 mg of 1:1000 IV rapidly: IV 1:1000 is too concentrated and dangerous.'),
('PAN 414 · Anaesthesia', 'Which is a common cause of anaphylaxis in theatre?', '["Warmed blankets", "Muscle relaxants, antibiotics, latex or chlorhexidine", "Oxygen", "Normal saline"]'::jsonb, 1, '✔ Muscle relaxants, antibiotics, latex or chlorhexidine: These are the leading triggers during anaesthesia.

Why the other options are wrong:
✘ Normal saline: Saline does not cause anaphylaxis.
✘ Oxygen: Not a cause.
✘ Warmed blankets: Not a cause.'),
('PAN 414 · Anaesthesia', 'Early symptoms of local anaesthetic systemic toxicity include:', '["Tingling around the mouth, metallic taste and tinnitus", "Slow onset of fever", "Increased urine output", "Itchy rash only"]'::jsonb, 0, '✔ Tingling around the mouth, metallic taste and tinnitus: These CNS signs may progress to fits and cardiac arrhythmias or arrest.

Why the other options are wrong:
✘ Increased urine output: Not a feature.
✘ Itchy rash only: Suggests allergy rather than toxicity.
✘ Slow onset of fever: Not a feature.'),
('PAN 414 · Anaesthesia', 'The specific treatment of severe local anaesthetic toxicity is:', '["Naloxone", "Flumazenil", "More local anaesthetic", "20% lipid emulsion 1.5 ml/kg IV"]'::jsonb, 3, '✔ 20% lipid emulsion 1.5 ml/kg IV: Lipid binds the local anaesthetic and helps restore heart function.

Why the other options are wrong:
✘ More local anaesthetic: This worsens toxicity.
✘ Naloxone: Naloxone reverses opioids.
✘ Flumazenil: Flumazenil reverses benzodiazepines.'),
('PAN 414 · Anaesthesia', 'The first action in laryngospasm after extubation is:', '["Lie the patient flat and leave them", "Give oral fluids", "Remove the stimulus and give 100% oxygen with CPAP and jaw thrust", "Remove the oxygen mask"]'::jsonb, 2, '✔ Remove the stimulus and give 100% oxygen with CPAP and jaw thrust: This often breaks the spasm; deepen anaesthesia or give suxamethonium if it continues.

Why the other options are wrong:
✘ Give oral fluids: The airway is obstructed.
✘ Lie the patient flat and leave them: Urgent action is needed.
✘ Remove the oxygen mask: Oxygen is essential.'),
('PAN 414 · Anaesthesia', 'Venous air embolism is suggested by:', '["Increased urine output", "A slow rise in temperature", "Rising end-tidal CO₂", "A sudden fall in end-tidal CO₂ and blood pressure"]'::jsonb, 3, '✔ A sudden fall in end-tidal CO₂ and blood pressure: Air blocks the pulmonary circulation so less CO₂ reaches the lungs.

Why the other options are wrong:
✘ A slow rise in temperature: Not a feature.
✘ Increased urine output: Not a feature.
✘ Rising end-tidal CO₂: A rise suggests MH or hypoventilation, not embolism.'),
('PAN 414 · Anaesthesia', 'When air embolism is suspected during surgery, the surgical team should:', '["Flood the field with saline and lower the head", "Increase nitrous oxide", "Raise the head higher", "Continue normally"]'::jsonb, 0, '✔ Flood the field with saline and lower the head: This stops more air entering open veins.

Why the other options are wrong:
✘ Raise the head higher: This increases air entry.
✘ Continue normally: Urgent action is needed.
✘ Increase nitrous oxide: Nitrous oxide expands air bubbles; it should be stopped.'),
('PAN 414 · Anaesthesia', 'In a "can''t intubate, can''t oxygenate" emergency, the final step in the airway plan is:', '["More attempts at intubation indefinitely", "Front-of-neck access (cricothyroidotomy)", "Waiting for the patient to wake", "Giving more muscle relaxant only"]'::jsonb, 1, '✔ Front-of-neck access (cricothyroidotomy): When all other methods fail, a surgical airway through the cricothyroid membrane provides oxygen.

Why the other options are wrong:
✘ Waiting for the patient to wake: The patient may die of hypoxia first.
✘ More attempts at intubation indefinitely: Repeated attempts cause swelling and delay.
✘ Giving more muscle relaxant only: Does not provide oxygen.'),
('PAN 414 · Anaesthesia', 'During a massive haemorrhage in theatre, the scrub nurse should:', '["Leave the sterile field to fetch blood", "Provide packs, keep accurate counts and weigh swabs, and prepare for rapid closure", "Throw used swabs away immediately", "Stop counting swabs to save time"]'::jsonb, 1, '✔ Provide packs, keep accurate counts and weigh swabs, and prepare for rapid closure: Control of bleeding and accurate counts remain vital during the emergency.

Why the other options are wrong:
✘ Stop counting swabs to save time: Counts must continue, otherwise swabs may be retained.
✘ Leave the sterile field to fetch blood: The circulator fetches; the scrub nurse stays sterile.
✘ Throw used swabs away immediately: They are kept for counting and blood-loss estimation.'),
('PAN 414 · Anaesthesia', 'Hypothermia in surgical patients increases:', '["Bleeding, wound infection and cardiac problems", "Wound healing speed", "Comfort after surgery", "Drug clearance"]'::jsonb, 0, '✔ Bleeding, wound infection and cardiac problems: Cold impairs clotting and immunity and stresses the heart.

Why the other options are wrong:
✘ Wound healing speed: It slows healing.
✘ Drug clearance: It slows drug metabolism.
✘ Comfort after surgery: Shivering and discomfort increase.'),
('PAN 414 · Anaesthesia', 'Adult blood volume is approximately:', '["7 ml/kg", "20 ml/kg", "70 ml/kg", "700 ml/kg"]'::jsonb, 2, '✔ 70 ml/kg: A 70 kg adult has about 5 litres; children about 80 ml/kg.

Why the other options are wrong:
✘ 7 ml/kg: Far too low.
✘ 700 ml/kg: Far too high.
✘ 20 ml/kg: Too low.'),
('PAN 414 · Anaesthesia', 'In a suspected acute haemolytic transfusion reaction, the first action is:', '["Speed up the transfusion to finish it", "Give the next unit", "Discard the bag and samples", "Stop the transfusion and keep the vein open with normal saline"]'::jsonb, 3, '✔ Stop the transfusion and keep the vein open with normal saline: Stopping limits the amount of incompatible blood; the IV line is needed for treatment.

Why the other options are wrong:
✘ Speed up the transfusion to finish it: This gives more incompatible blood.
✘ Give the next unit: Dangerous until investigated.
✘ Discard the bag and samples: They must be sent to the blood bank for investigation.'),
('PAN 414 · Anaesthesia', 'A red cell unit should be completed within:', '["4 hours of leaving controlled storage", "24 hours", "12 hours", "30 minutes always"]'::jsonb, 0, '✔ 4 hours of leaving controlled storage: Longer risks bacterial growth.

Why the other options are wrong:
✘ 24 hours: Too long at room temperature.
✘ 30 minutes always: Usually unnecessary unless in an emergency.
✘ 12 hours: Too long.'),
('PAN 414 · Anaesthesia', 'Under general anaesthesia, the sign of an ABO-incompatible transfusion may be:', '["Unexplained hypotension and bleeding/oozing from the wound", "Increased urine clarity", "Loin pain reported by the patient", "Hypertension and bradycardia only"]'::jsonb, 0, '✔ Unexplained hypotension and bleeding/oozing from the wound: The awake symptoms (fever, loin pain) cannot be reported, so watch for hypotension and abnormal bleeding.

Why the other options are wrong:
✘ Loin pain reported by the patient: An anaesthetised patient cannot report pain.
✘ Hypertension and bradycardia only: Not typical.
✘ Increased urine clarity: Haemoglobinuria (red urine) may occur.'),
('PAN 414 · Anaesthesia', 'Cell salvage is useful in:', '["Surgery with gross bowel contamination", "Major orthopaedic, vascular and obstetric bleeding", "Routine dental extractions", "Minor skin excisions"]'::jsonb, 1, '✔ Major orthopaedic, vascular and obstetric bleeding: The patient''s own blood is collected, washed and returned, reducing donor blood use.

Why the other options are wrong:
✘ Surgery with gross bowel contamination: Contaminated blood is generally not re-infused.
✘ Minor skin excisions: Blood loss is too small.
✘ Routine dental extractions: Not needed.'),
('PAN 414 · Anaesthesia', 'The minimum urine output that shows adequate perfusion in adults is about:', '["0.5 ml/kg/hour", "50 ml/kg/hour", "5 ml/kg/hour", "0.05 ml/kg/hour"]'::jsonb, 0, '✔ 0.5 ml/kg/hour: Lower output suggests hypovolaemia or kidney problems.

Why the other options are wrong:
✘ 5 ml/kg/hour: This is high, not the minimum.
✘ 0.05 ml/kg/hour: Far too low.
✘ 50 ml/kg/hour: Unrealistic.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Multimodal analgesia means:', '["Combining drugs and techniques that work in different ways, such as paracetamol, NSAIDs, opioids and local anaesthetic", "Using only one strong opioid in high doses", "Using many opioids at once", "Giving pain relief only when the patient screams"]'::jsonb, 0, '✔ Combining drugs and techniques that work in different ways, such as paracetamol, NSAIDs, opioids and local anaesthetic: Better pain relief with smaller doses and fewer side effects.

Why the other options are wrong:
✘ Using only one strong opioid in high doses: That increases side effects.
✘ Giving pain relief only when the patient screams: Pain should be assessed and treated early.
✘ Using many opioids at once: Combining opioids increases respiratory depression.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The earliest warning sign of opioid overdose is usually:', '["Diarrhoea", "Increasing sedation (drowsiness)", "Hypertension", "A high temperature"]'::jsonb, 1, '✔ Increasing sedation (drowsiness): Drowsiness comes before a falling respiratory rate; monitor sedation scores.

Why the other options are wrong:
✘ A high temperature: Not a sign.
✘ Diarrhoea: Opioids cause constipation.
✘ Hypertension: Not typical.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Who should press the button of a patient-controlled analgesia (PCA) pump?', '["The nurse every 5 minutes", "Relatives when the patient sleeps", "Only the patient", "Anyone who thinks the patient is in pain"]'::jsonb, 2, '✔ Only the patient: The safety of PCA depends on a drowsy patient being unable to press; others pressing can cause overdose.

Why the other options are wrong:
✘ The nurse every 5 minutes: This defeats the safety design.
✘ Relatives when the patient sleeps: Dangerous: "PCA by proxy" causes overdose.
✘ Anyone who thinks the patient is in pain: Only the patient.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The antidote to opioid-induced respiratory depression is:', '["Protamine", "Naloxone", "Atropine", "Dantrolene"]'::jsonb, 1, '✔ Naloxone: It reverses opioid effects quickly; it is short-acting, so repeated doses may be needed.

Why the other options are wrong:
✘ Atropine: Treats bradycardia.
✘ Dantrolene: Treats malignant hyperthermia.
✘ Protamine: Reverses heparin.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which is a risk factor for post-operative nausea and vomiting (Apfel score)?', '["Smoking", "Regional anaesthesia without opioids", "Female sex", "Male sex"]'::jsonb, 2, '✔ Female sex: The four Apfel factors are female sex, non-smoker, history of PONV/motion sickness and post-operative opioids.

Why the other options are wrong:
✘ Smoking: Smokers have a lower risk.
✘ Male sex: Males are at lower risk.
✘ Regional anaesthesia without opioids: This reduces PONV risk.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Metoclopramide should be avoided in:', '["Diabetic patients always", "Post-operative nausea in general", "Bowel obstruction", "Children over 12 always"]'::jsonb, 2, '✔ Bowel obstruction: It increases gut movement, which can worsen obstruction.

Why the other options are wrong:
✘ Post-operative nausea in general: It can be used in PONV.
✘ Diabetic patients always: Not an absolute contraindication.
✘ Children over 12 always: Not the main contraindication.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Pain is assessed in a baby or non-verbal patient using a:', '["Blood pressure alone", "Numeric 0–10 scale only", "Behavioural scale such as FLACC (face, legs, activity, cry, consolability)", "Temperature chart"]'::jsonb, 2, '✔ Behavioural scale such as FLACC (face, legs, activity, cry, consolability): They cannot give a number, so behaviour is scored.

Why the other options are wrong:
✘ Numeric 0–10 scale only: Requires the patient to speak.
✘ Blood pressure alone: BP alone is unreliable.
✘ Temperature chart: Not a pain measure.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Why is good pain control important after abdominal surgery?', '["It is only for comfort and has no clinical effect", "Pain speeds wound healing", "Pain relief causes chest infection", "Pain stops deep breathing, coughing and walking, causing chest infection and DVT"]'::jsonb, 3, '✔ Pain stops deep breathing, coughing and walking, causing chest infection and DVT: Pain relief allows recovery activities.

Why the other options are wrong:
✘ Pain speeds wound healing: Pain does not help healing.
✘ Pain relief causes chest infection: Under-treated pain does.
✘ It is only for comfort and has no clinical effect: It affects complications.'),
('PON 423 · Urology', 'During continuous bladder irrigation after TURP, the urine should ideally be:', '["Thick and brown", "Light pink (rosé)", "Dark red with clots", "Completely absent"]'::jsonb, 1, '✔ Light pink (rosé): Darker red or clots mean the flow should be increased or bleeding reported.

Why the other options are wrong:
✘ Dark red with clots: This suggests bleeding or inadequate irrigation.
✘ Completely absent: No output suggests catheter blockage.
✘ Thick and brown: Abnormal.'),
('PON 423 · Urology', 'TURP syndrome results from:', '["Infection of the catheter", "Too little irrigation fluid", "Absorption of irrigation fluid causing hyponatraemia", "High sodium levels"]'::jsonb, 2, '✔ Absorption of irrigation fluid causing hyponatraemia: Confusion, bradycardia, BP changes, nausea and fits can follow.

Why the other options are wrong:
✘ Too little irrigation fluid: The problem is absorption.
✘ High sodium levels: Sodium is diluted.
✘ Infection of the catheter: Not TURP syndrome.'),
('PON 423 · Urology', 'A nephrectomy is usually performed in the:', '["Sitting position", "Lateral (kidney) position with the table bridge raised", "Prone position", "Lithotomy position"]'::jsonb, 1, '✔ Lateral (kidney) position with the table bridge raised: This opens the space between the ribs and pelvis.

Why the other options are wrong:
✘ Lithotomy position: Used for TURP and cystoscopy.
✘ Prone position: Used for PCNL and spine surgery.
✘ Sitting position: Not used for nephrectomy.'),
('PON 423 · Urology', 'Percutaneous nephrolithotomy (PCNL) is usually done in the:', '["Sitting position", "Lithotomy only", "Trendelenburg supine", "Prone position"]'::jsonb, 3, '✔ Prone position: Access to the kidney is through the back.

Why the other options are wrong:
✘ Lithotomy only: Used for ureteroscopy, but PCNL access is through the back.
✘ Trendelenburg supine: Not standard.
✘ Sitting position: Not used.'),
('PON 423 · Cardiothoracic Surgery', 'A double-lumen endotracheal tube is used in thoracic surgery to:', '["Drain the chest", "Give two different anaesthetic gases", "Ventilate one lung while the other is collapsed", "Prevent all post-operative pain"]'::jsonb, 2, '✔ Ventilate one lung while the other is collapsed: One-lung ventilation gives the surgeon a still, deflated lung to work on.

Why the other options are wrong:
✘ Give two different anaesthetic gases: Not the purpose.
✘ Prevent all post-operative pain: Not its role.
✘ Drain the chest: Chest drains do that.'),
('PON 423 · Cardiothoracic Surgery', 'During cardiopulmonary bypass, heparin is given and at the end it is reversed with:', '["Naloxone", "Vitamin K", "Protamine", "Dantrolene"]'::jsonb, 2, '✔ Protamine: Protamine binds heparin to restore clotting.

Why the other options are wrong:
✘ Vitamin K: Reverses warfarin.
✘ Naloxone: Reverses opioids.
✘ Dantrolene: Treats malignant hyperthermia.'),
('PON 423 · Cardiothoracic Surgery', 'A chest drain bottle must be kept:', '["Below the level of the chest with the tube end under water", "Above the patient''s head", "Clamped routinely", "Empty without water"]'::jsonb, 0, '✔ Below the level of the chest with the tube end under water: This prevents fluid and air flowing back into the chest.

Why the other options are wrong:
✘ Above the patient''s head: Fluid would siphon back.
✘ Clamped routinely: Routine clamping risks tension pneumothorax.
✘ Empty without water: The water seal is essential.'),
('PON 423 · Neurosurgery', 'After craniotomy, the head of the bed is usually raised about 15–30° to:', '["Prevent foot drop", "Increase intracranial pressure", "Improve venous drainage and reduce intracranial pressure", "Help the patient sleep only"]'::jsonb, 2, '✔ Improve venous drainage and reduce intracranial pressure: Head-up helps blood drain from the brain.

Why the other options are wrong:
✘ Increase intracranial pressure: Head-up lowers it.
✘ Prevent foot drop: Unrelated.
✘ Help the patient sleep only: The aim is ICP control.'),
('PON 423 · Neurosurgery', 'A VP shunt operation is often placed first on the list because:', '["The patient must fast less", "It is always the longest operation", "The surgeon prefers mornings", "Infection of the shunt is very serious, so a clean theatre is preferred"]'::jsonb, 3, '✔ Infection of the shunt is very serious, so a clean theatre is preferred: Shunt infection may need removal of the device.

Why the other options are wrong:
✘ It is always the longest operation: Not the reason.
✘ The surgeon prefers mornings: Infection control is the reason.
✘ The patient must fast less: Not the reason.'),
('PON 423 · Reconstructive (Plastic) Surgery', 'A flap that is blue, swollen and has very brisk capillary refill suggests:', '["Arterial insufficiency", "Infection only", "A healthy flap", "Venous congestion"]'::jsonb, 3, '✔ Venous congestion: Blood gets in but cannot drain out; report urgently.

Why the other options are wrong:
✘ Arterial insufficiency: That causes a pale, cool flap with slow refill.
✘ A healthy flap: Healthy flaps are pink with normal refill.
✘ Infection only: The signs point to venous obstruction.'),
('PON 423 · Reconstructive (Plastic) Surgery', 'Which is true of a split-thickness skin graft?', '["It has its own blood supply", "The donor site must always be sutured closed", "It contains fat and muscle", "It contains the epidermis and part of the dermis, and the donor site heals by itself"]'::jsonb, 3, '✔ It contains the epidermis and part of the dermis, and the donor site heals by itself: The donor site regenerates from remaining skin cells.

Why the other options are wrong:
✘ The donor site must always be sutured closed: That applies to full-thickness grafts.
✘ It contains fat and muscle: That describes a flap.
✘ It has its own blood supply: Grafts depend on the recipient bed; flaps carry their own supply.'),
('GSE 420 · Ethico-legal Aspects', 'To prove negligence, which four elements must be shown?', '["Duty, intention, motive and punishment", "Duty of care, breach of that duty, harm, and causation", "Consent, capacity, voluntariness and information", "Assessment, diagnosis, planning and evaluation"]'::jsonb, 1, '✔ Duty of care, breach of that duty, harm, and causation: All four must be proved.

Why the other options are wrong:
✘ Duty, intention, motive and punishment: Intention is not needed for negligence.
✘ Consent, capacity, voluntariness and information: These are elements of valid consent.
✘ Assessment, diagnosis, planning and evaluation: These are steps of the nursing process.'),
('GSE 420 · Ethico-legal Aspects', '"Res ipsa loquitur" applies when:', '["The harm itself shows negligence, e.g. a swab left in the abdomen", "Consent is given verbally", "The surgeon is absent", "The patient refuses treatment"]'::jsonb, 0, '✔ The harm itself shows negligence, e.g. a swab left in the abdomen: The thing speaks for itself; the defendant must explain how it happened without negligence.

Why the other options are wrong:
✘ The patient refuses treatment: Unrelated.
✘ Consent is given verbally: Unrelated.
✘ The surgeon is absent: Unrelated.'),
('GSE 420 · Ethico-legal Aspects', 'Operating on a patient without valid consent may amount to:', '["Battery (assault)", "Nothing, if the operation succeeds", "Defamation", "Theft"]'::jsonb, 0, '✔ Battery (assault): Touching a person without consent is a trespass to the person.

Why the other options are wrong:
✘ Theft: Not applicable.
✘ Defamation: Defamation relates to damaging reputation.
✘ Nothing, if the operation succeeds: A successful outcome does not make it lawful.'),
('GSE 420 · Ethico-legal Aspects', 'The correct way to correct an error in a written theatre record is:', '["Use correction fluid", "Scribble over it heavily", "Draw a single line through it, write the correction, and sign, date and time it", "Tear out the page"]'::jsonb, 2, '✔ Draw a single line through it, write the correction, and sign, date and time it: The original must remain readable to show honesty.

Why the other options are wrong:
✘ Use correction fluid: Hiding entries suggests tampering.
✘ Tear out the page: Removing pages is unacceptable.
✘ Scribble over it heavily: The original must remain readable.'),
('GSE 420 · Ethico-legal Aspects', 'Vicarious liability means:', '["The employer is legally responsible for employees acting within their role", "Nurses cannot be held accountable", "Only the surgeon is responsible for theatre errors", "The patient is responsible for errors"]'::jsonb, 0, '✔ The employer is legally responsible for employees acting within their role: The nurse is still professionally accountable for their own practice.

Why the other options are wrong:
✘ The patient is responsible for errors: No.
✘ Only the surgeon is responsible for theatre errors: Each professional is accountable.
✘ Nurses cannot be held accountable: Nurses are accountable to their council.'),
('GSE 420 · Ethico-legal Aspects', 'The batch (lot) number of an implant must be recorded in the theatre record so that:', '["Patients can be traced if the implant is recalled or fails", "It is optional for metal implants", "It helps the count", "The nurse can claim payment"]'::jsonb, 0, '✔ Patients can be traced if the implant is recalled or fails: Traceability protects patients.

Why the other options are wrong:
✘ The nurse can claim payment: Not the reason.
✘ It helps the count: The count is separate.
✘ It is optional for metal implants: It is required.'),
('GSE 420 · Ethico-legal Aspects', 'Taking photographs of a patient in theatre is acceptable only:', '["If the patient is unconscious", "With the patient''s consent and for clinical or educational purposes per policy", "Whenever the surgeon wants", "For social media if the face is hidden"]'::jsonb, 1, '✔ With the patient''s consent and for clinical or educational purposes per policy: Patient dignity and confidentiality must be protected.

Why the other options are wrong:
✘ For social media if the face is hidden: Social media posting breaches confidentiality.
✘ Whenever the surgeon wants: Consent and policy are required.
✘ If the patient is unconscious: Unconsciousness does not remove the need for consent.'),
('GSE 420 · Ethico-legal Aspects', 'The main purpose of incident reporting is to:', '["Hide errors from patients", "Fill in paperwork only", "Learn from errors and near misses and prevent them happening again", "Punish the person who made the mistake"]'::jsonb, 2, '✔ Learn from errors and near misses and prevent them happening again: A no-blame culture encourages honest reporting.

Why the other options are wrong:
✘ Punish the person who made the mistake: The focus is on learning.
✘ Hide errors from patients: Duty of candour requires honesty.
✘ Fill in paperwork only: It drives improvement.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Perioperative In-Depth Lessons (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );

select count(*) as new_in_depth_questions
  from public.questions
 where programme = 'periop' and source = 'Perioperative In-Depth Lessons (Dec 2026)';

commit;
