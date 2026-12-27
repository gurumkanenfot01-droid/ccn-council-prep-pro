-- Perioperative Nursing: practice questions for the "Perioperative Nursing Illustrated II" lessons
-- (53 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative app sees these.
--   PON 413 · Principles & Practice of Perioperative Nursing: 22
--   PON 415 · Post-Anaesthesia Care (PACU): 9
--   PON 416 · General Surgery: 22
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which process kills all microorganisms including bacterial spores?', '["Sterilisation", "Cleaning", "Hand washing", "Low-level disinfection"]'::jsonb, 0, '✔ Sterilisation: Only sterilisation destroys spores; disinfection may leave them.

Why the other options are wrong:
✘ Cleaning: Cleaning removes dirt and organic material but does not reliably kill organisms.
✘ Low-level disinfection: Low-level disinfection kills many bacteria but not spores.
✘ Hand washing: Hand washing removes transient organisms only.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why must instruments be cleaned before they are sterilised?', '["Blood and tissue protect microorganisms from steam and chemicals", "Cleaning makes the autoclave cycle shorter", "Dirty instruments rust in the autoclave only", "Cleaning is not necessary before steam sterilisation"]'::jsonb, 0, '✔ Blood and tissue protect microorganisms from steam and chemicals: Organic matter blocks contact between the sterilant and the organism.

Why the other options are wrong:
✘ Cleaning makes the autoclave cycle shorter: Cycle time is fixed by the method.
✘ Dirty instruments rust in the autoclave only: Rust is not the main reason.
✘ Cleaning is not necessary before steam sterilisation: Cleaning is always the first step.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In the Spaulding classification, a laryngoscope blade or endoscope that touches mucous membranes is', '["Critical and must be sterile", "Semi-critical and needs at least high-level disinfection", "Single-use only by definition", "Non-critical and needs only cleaning"]'::jsonb, 1, '✔ Semi-critical and needs at least high-level disinfection: Semi-critical items touch mucous membranes or broken skin.

Why the other options are wrong:
✘ Critical and must be sterile: Critical items enter sterile tissue or the bloodstream.
✘ Non-critical and needs only cleaning: Non-critical items touch intact skin only.
✘ Single-use only by definition: Many semi-critical items are reusable after reprocessing.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A BP cuff belongs to which Spaulding category?', '["Sterile only", "Non-critical", "Semi-critical", "Critical"]'::jsonb, 1, '✔ Non-critical: It touches intact skin only, so cleaning or low-level disinfection is enough.

Why the other options are wrong:
✘ Critical: It does not enter sterile tissue.
✘ Semi-critical: It does not touch mucous membranes.
✘ Sterile only: Sterilisation is not required.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'What are the common steam sterilisation holding times?', '["180 °C for 2 minutes in steam", "60 °C for 1 hour", "121 °C for 15 minutes or 134 °C for 3 minutes", "100 °C for 10 minutes"]'::jsonb, 2, '✔ 121 °C for 15 minutes or 134 °C for 3 minutes: Higher temperature needs a shorter holding time.

Why the other options are wrong:
✘ 100 °C for 10 minutes: This is boiling, which is not sterilisation.
✘ 60 °C for 1 hour: This is far too cool to sterilise.
✘ 180 °C for 2 minutes in steam: 180 °C is used in dry heat, for much longer.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'What does the Bowie-Dick test check in a pre-vacuum steam steriliser?', '["That the pack is the correct weight", "Effective air removal and steam penetration", "The expiry date of the pack", "That the spores have been killed"]'::jsonb, 1, '✔ Effective air removal and steam penetration: Trapped air stops steam reaching surfaces; the test is done daily before the first load.

Why the other options are wrong:
✘ That the spores have been killed: Spore (biological) tests check this.
✘ That the pack is the correct weight: Weight is not tested.
✘ The expiry date of the pack: The date is checked by staff.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Autoclave tape has changed colour on a pack. What does this show?', '["The contents are definitely sterile", "The pack has been exposed to the sterilising process, but it does not prove sterility", "The pack has expired", "The pack is contaminated"]'::jsonb, 1, '✔ The pack has been exposed to the sterilising process, but it does not prove sterility: Chemical indicators show exposure; biological indicators prove sterility.

Why the other options are wrong:
✘ The contents are definitely sterile: Colour change alone does not prove sterility.
✘ The pack has expired: Tape colour does not show expiry.
✘ The pack is contaminated: Colour change is expected after processing.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which method is used to sterilise heat-sensitive plastic items in hospital?', '["Ethylene oxide or low-temperature hydrogen peroxide plasma", "Boiling for 10 minutes", "Washing with soap and water", "Dry heat at 160 °C"]'::jsonb, 0, '✔ Ethylene oxide or low-temperature hydrogen peroxide plasma: These sterilise at low temperatures; ethylene oxide items need aeration.

Why the other options are wrong:
✘ Boiling for 10 minutes: Boiling is disinfection and can damage plastics.
✘ Dry heat at 160 °C: Dry heat melts plastics.
✘ Washing with soap and water: Washing is only cleaning.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which is true about boiling instruments at 100 °C?', '["It is disinfection, not sterilisation, because some spores survive", "It sterilises in 1 minute", "It is the best method of sterilisation", "It is suitable for implants"]'::jsonb, 0, '✔ It is disinfection, not sterilisation, because some spores survive: Boiling kills most organisms but not all spores.

Why the other options are wrong:
✘ It is the best method of sterilisation: Steam under pressure is better.
✘ It sterilises in 1 minute: Boiling never reliably sterilises.
✘ It is suitable for implants: Implants must be sterile.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A sterile pack is found to be damp on the shelf. What should the nurse do?', '["Use it only for minor cases", "Dry it in the sun and use it", "Treat it as unsterile and send it for reprocessing", "Use it if the tape has changed colour"]'::jsonb, 2, '✔ Treat it as unsterile and send it for reprocessing: Moisture allows organisms to pass through the wrap.

Why the other options are wrong:
✘ Dry it in the sun and use it: Drying does not restore sterility.
✘ Use it if the tape has changed colour: Damp packs are unsterile whatever the tape shows.
✘ Use it only for minor cases: Contaminated packs should not be used.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'How should a scalpel be passed to the surgeon?', '["Thrown gently onto the trolley", "In a kidney dish or neutral zone, not hand to hand", "Hand to hand with the blade pointing at the nurse", "Blade first into the surgeon''s palm"]'::jsonb, 1, '✔ In a kidney dish or neutral zone, not hand to hand: A hands-free technique reduces sharps injuries.

Why the other options are wrong:
✘ Blade first into the surgeon''s palm: This risks cutting the surgeon.
✘ Thrown gently onto the trolley: Throwing is unsafe.
✘ Hand to hand with the blade pointing at the nurse: Hand-to-hand passing of sharps is avoided.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which instrument is mainly used to clamp bleeding vessels?', '["Metzenbaum scissors", "Langenbeck retractor", "Needle holder", "Artery forceps such as Spencer Wells"]'::jsonb, 3, '✔ Artery forceps such as Spencer Wells: Haemostats clamp vessels before they are tied or coagulated.

Why the other options are wrong:
✘ Langenbeck retractor: Retractors hold tissues apart.
✘ Metzenbaum scissors: Scissors cut and dissect.
✘ Needle holder: A needle holder grips the suture needle.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Babcock forceps are designed to hold', '["Bone fragments", "Swabs for skin preparation", "Delicate tissue such as bowel without crushing it", "The skin edges for closure"]'::jsonb, 2, '✔ Delicate tissue such as bowel without crushing it: Their rounded, fenestrated jaws grip gently.

Why the other options are wrong:
✘ Bone fragments: Bone-holding forceps are used for this.
✘ The skin edges for closure: Toothed forceps are used on skin.
✘ Swabs for skin preparation: Swab-holding (Rampley) forceps do this.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which retractor is self-retaining?', '["Morris retractor", "Deaver retractor", "Balfour retractor", "Langenbeck retractor"]'::jsonb, 2, '✔ Balfour retractor: It is held open by itself, freeing the assistant''s hands.

Why the other options are wrong:
✘ Langenbeck retractor: Langenbeck is hand-held.
✘ Deaver retractor: Deaver is hand-held.
✘ Morris retractor: Morris is hand-held.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which suture is finest?', '["6-0", "1", "0", "2-0"]'::jsonb, 0, '✔ 6-0: The more zeros, the finer the suture.

Why the other options are wrong:
✘ 2-0: 2-0 is thicker than 6-0.
✘ 0: 0 is a thick suture.
✘ 1: 1 is thicker still, for abdominal closure.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which of these is an absorbable suture?', '["Polypropylene (Prolene)", "Polyglactin (Vicryl)", "Silk", "Nylon"]'::jsonb, 1, '✔ Polyglactin (Vicryl): It is broken down by hydrolysis in about 60–90 days.

Why the other options are wrong:
✘ Nylon: Nylon is non-absorbable.
✘ Polypropylene (Prolene): Prolene is non-absorbable.
✘ Silk: Silk is non-absorbable.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which type of needle is used to suture bowel?', '["Round-bodied needle", "Reverse cutting needle", "Hypodermic needle", "Blunt needle only"]'::jsonb, 0, '✔ Round-bodied needle: It separates tissue without cutting, leaving a small hole that seals.

Why the other options are wrong:
✘ Reverse cutting needle: Cutting needles are for skin and tough tissue.
✘ Blunt needle only: Blunt needles are used mainly for liver and friable organs.
✘ Hypodermic needle: A hypodermic needle is for injections.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'When are sutures on the face usually removed?', '["Facial sutures are never removed", "After 3–5 days", "After 24 hours", "After 14–21 days"]'::jsonb, 1, '✔ After 3–5 days: The face has a good blood supply and heals quickly; early removal reduces scarring.

Why the other options are wrong:
✘ After 14–21 days: This is too long and causes marks.
✘ After 24 hours: The wound has not healed enough.
✘ Facial sutures are never removed: Non-absorbable skin sutures must be removed.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which describes informed consent correctly?', '["Agreement obtained after the patient is sedated", "Voluntary agreement by a person with capacity who understands the procedure, risks, benefits and alternatives", "Any signature on the form", "Agreement given by the nurse for the patient"]'::jsonb, 1, '✔ Voluntary agreement by a person with capacity who understands the procedure, risks, benefits and alternatives: All these parts are needed for valid consent.

Why the other options are wrong:
✘ Any signature on the form: A signature without understanding is not informed consent.
✘ Agreement obtained after the patient is sedated: Sedation affects capacity.
✘ Agreement given by the nurse for the patient: The patient, or a legal guardian, consents.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'What is the nurse''s usual role in surgical consent?', '["Witnessing the signature and checking the patient understands", "Signing for the patient", "Deciding which operation is best", "Explaining the operation and its risks in place of the surgeon"]'::jsonb, 0, '✔ Witnessing the signature and checking the patient understands: The surgeon explains and obtains consent.

Why the other options are wrong:
✘ Explaining the operation and its risks in place of the surgeon: This is the surgeon''s duty.
✘ Signing for the patient: Nurses do not consent on the patient''s behalf.
✘ Deciding which operation is best: This is a medical decision with the patient.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why is hair removed with clippers rather than a razor before surgery?', '["Hair must always be removed before surgery", "Razors cause small cuts that increase surgical site infection", "Razors are too slow", "Clippers remove hair permanently"]'::jsonb, 1, '✔ Razors cause small cuts that increase surgical site infection: Clipping on the day of surgery, only if needed, is safer.

Why the other options are wrong:
✘ Clippers remove hair permanently: Clippers cut hair short; they do not remove the root.
✘ Razors are too slow: Speed is not the reason.
✘ Hair must always be removed before surgery: Hair is removed only if it interferes.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why is nail polish removed before surgery?', '["So the pulse oximeter reads accurately and the nail-bed colour can be seen", "It causes allergic reactions to anaesthetics", "To make the patient comfortable", "Because it is flammable in theatre only"]'::jsonb, 0, '✔ So the pulse oximeter reads accurately and the nail-bed colour can be seen: Dark polish affects SpO₂ readings and hides cyanosis.

Why the other options are wrong:
✘ Because it is flammable in theatre only: Fire risk is not the main reason.
✘ It causes allergic reactions to anaesthetics: There is no such link.
✘ To make the patient comfortable: Comfort is not the reason.'),
('PON 416 · General Surgery', 'A clean surgical wound with edges brought together by sutures heals by', '["Tertiary intention", "Secondary intention", "Primary intention", "Fibrosis only"]'::jsonb, 2, '✔ Primary intention: The edges are closed, leaving a small scar.

Why the other options are wrong:
✘ Secondary intention: Secondary intention is healing of an open wound from the base.
✘ Tertiary intention: Tertiary is delayed closure after a few days.
✘ Fibrosis only: Fibrosis is part of scar formation, not the type of healing.'),
('PON 416 · General Surgery', 'An abscess cavity left open after drainage heals by', '["Secondary intention", "Tertiary intention", "First intention", "Primary intention"]'::jsonb, 0, '✔ Secondary intention: The cavity fills with granulation tissue from the base.

Why the other options are wrong:
✘ Primary intention: The edges are not brought together.
✘ Tertiary intention: The wound is not closed later.
✘ First intention: First intention means primary intention.'),
('PON 416 · General Surgery', 'In which phase of wound healing is granulation tissue formed?', '["Maturation", "Proliferation", "Haemostasis", "Inflammation"]'::jsonb, 1, '✔ Proliferation: New capillaries and collagen form red, granular tissue from about day 4.

Why the other options are wrong:
✘ Haemostasis: This phase stops bleeding.
✘ Inflammation: This phase clears debris and bacteria.
✘ Maturation: In maturation the scar remodels.'),
('PON 416 · General Surgery', 'Which nutrient deficiency most directly delays collagen formation?', '["Vitamin D", "Vitamin A excess", "Vitamin C", "Sodium"]'::jsonb, 2, '✔ Vitamin C: Vitamin C is needed to make stable collagen.

Why the other options are wrong:
✘ Vitamin A excess: Vitamin A deficiency, not excess, is a concern.
✘ Sodium: Sodium is not directly involved in collagen formation.
✘ Vitamin D: Vitamin D mainly affects bone and calcium.'),
('PON 416 · General Surgery', 'Which factor delays wound healing?', '["Good nutrition", "Early mobilisation", "Well-controlled blood glucose", "Smoking"]'::jsonb, 3, '✔ Smoking: Nicotine constricts vessels and carbon monoxide lowers oxygen to the wound.

Why the other options are wrong:
✘ Good nutrition: Good nutrition promotes healing.
✘ Well-controlled blood glucose: Good control improves healing.
✘ Early mobilisation: Mobility improves circulation.'),
('PON 416 · General Surgery', 'Which topical agent is used to control bleeding from cut bone?', '["Chlorhexidine", "Normal saline", "Bone wax", "Povidone-iodine"]'::jsonb, 2, '✔ Bone wax: It plugs bleeding channels in bone mechanically.

Why the other options are wrong:
✘ Povidone-iodine: This is an antiseptic.
✘ Normal saline: Saline does not stop bone bleeding.
✘ Chlorhexidine: Chlorhexidine is a skin antiseptic.'),
('PON 416 · General Surgery', 'Which is a closed suction surgical drain?', '["Corrugated drain", "Penrose drain", "Redivac drain", "Gauze wick"]'::jsonb, 2, '✔ Redivac drain: It uses a vacuum bottle and is a closed system with lower infection risk.

Why the other options are wrong:
✘ Corrugated drain: This is an open, passive drain.
✘ Penrose drain: This is an open, passive drain.
✘ Gauze wick: A wick is an open drainage method.'),
('PON 416 · General Surgery', 'Where should an underwater-seal chest drain bottle be kept?', '["Hung above the patient", "On the bed beside the patient''s head", "Below the level of the patient''s chest", "It does not matter"]'::jsonb, 2, '✔ Below the level of the patient''s chest: This prevents fluid siphoning back into the chest.

Why the other options are wrong:
✘ On the bed beside the patient''s head: Raising it risks back-flow.
✘ Hung above the patient: This would let fluid flow into the chest.
✘ It does not matter: Position is critical.'),
('PON 416 · General Surgery', 'When does reactionary haemorrhage occur after surgery?', '["During the operation only", "7–14 days after surgery", "Within 24 hours, as BP rises and a ligature slips or a clot dislodges", "Only after 6 weeks"]'::jsonb, 2, '✔ Within 24 hours, as BP rises and a ligature slips or a clot dislodges: It follows recovery from anaesthesia when blood pressure returns to normal.

Why the other options are wrong:
✘ During the operation only: That is primary haemorrhage.
✘ 7–14 days after surgery: That is secondary haemorrhage.
✘ Only after 6 weeks: Haemorrhage this late is not reactionary.'),
('PON 416 · General Surgery', 'Secondary haemorrhage 7–14 days after surgery is usually caused by', '["Too much early mobilisation", "Rising BP after anaesthesia", "Infection eroding a blood vessel", "Surgical error during the operation"]'::jsonb, 2, '✔ Infection eroding a blood vessel: Infection weakens the vessel wall.

Why the other options are wrong:
✘ Rising BP after anaesthesia: This causes reactionary haemorrhage.
✘ Surgical error during the operation: That causes primary haemorrhage.
✘ Too much early mobilisation: Mobilisation does not cause it.'),
('PON 416 · General Surgery', 'What is the commonest cause of a low-grade fever on the first day after surgery?', '["Deep vein thrombosis", "Wound infection", "Atelectasis", "Urinary tract infection"]'::jsonb, 2, '✔ Atelectasis: Collapse of small airways from shallow breathing is common in the first 48 hours.

Why the other options are wrong:
✘ Wound infection: Wound infection usually appears on days 3–7.
✘ Deep vein thrombosis: DVT usually appears later.
✘ Urinary tract infection: UTI usually appears after a few days.'),
('PON 416 · General Surgery', 'Which measure best prevents atelectasis after abdominal surgery?', '["Good pain relief with deep breathing, coughing and early mobilisation", "Restricting fluids", "Keeping the patient flat for 3 days", "Withholding analgesia to keep the patient alert"]'::jsonb, 0, '✔ Good pain relief with deep breathing, coughing and early mobilisation: Patients in pain breathe shallowly, letting airways collapse.

Why the other options are wrong:
✘ Keeping the patient flat for 3 days: Lying flat worsens atelectasis.
✘ Withholding analgesia to keep the patient alert: Pain reduces deep breathing.
✘ Restricting fluids: Dehydration thickens secretions.'),
('PON 416 · General Surgery', 'A patient on day 5 after surgery suddenly becomes breathless with chest pain and a fast heart rate. What is suspected?', '["Paralytic ileus", "Pulmonary embolism", "Urinary retention", "Wound infection"]'::jsonb, 1, '✔ Pulmonary embolism: A clot from a leg vein can travel to the lungs.

Why the other options are wrong:
✘ Paralytic ileus: Ileus causes abdominal distension and vomiting.
✘ Urinary retention: Retention causes a full, painful bladder.
✘ Wound infection: Infection does not cause sudden breathlessness and chest pain.'),
('PON 416 · General Surgery', 'Which measure prevents deep vein thrombosis after surgery?', '["Reducing fluid intake", "Strict bed rest with legs crossed", "Massaging a swollen painful calf", "Early mobilisation with stockings and low-molecular-weight heparin as prescribed"]'::jsonb, 3, '✔ Early mobilisation with stockings and low-molecular-weight heparin as prescribed: These keep blood moving and reduce clotting.

Why the other options are wrong:
✘ Strict bed rest with legs crossed: Immobility and crossed legs increase risk.
✘ Massaging a swollen painful calf: Massage could dislodge a clot.
✘ Reducing fluid intake: Dehydration increases clot risk.'),
('PON 416 · General Surgery', 'Signs of paralytic ileus after abdominal surgery include', '["Sudden chest pain", "Diarrhoea with loud bowel sounds", "Passing flatus normally", "Abdominal distension, vomiting and absent bowel sounds"]'::jsonb, 3, '✔ Abdominal distension, vomiting and absent bowel sounds: The bowel stops moving temporarily.

Why the other options are wrong:
✘ Diarrhoea with loud bowel sounds: This suggests active bowel.
✘ Passing flatus normally: Passing flatus means the bowel is working.
✘ Sudden chest pain: This suggests PE or cardiac cause.'),
('PON 416 · General Surgery', 'How is paralytic ileus usually managed?', '["Immediate further surgery in every case", "Encourage a heavy meal to stimulate the bowel", "Give laxatives by mouth", "Nil by mouth, nasogastric tube on free drainage and IV fluids with electrolyte correction"]'::jsonb, 3, '✔ Nil by mouth, nasogastric tube on free drainage and IV fluids with electrolyte correction: The bowel is rested until movement returns.

Why the other options are wrong:
✘ Encourage a heavy meal to stimulate the bowel: Food worsens vomiting.
✘ Give laxatives by mouth: Oral laxatives do not help and worsen vomiting.
✘ Immediate further surgery in every case: Most cases settle with supportive care.'),
('PON 416 · General Surgery', 'Which low electrolyte can make paralytic ileus worse?', '["Potassium", "Sodium excess", "Glucose", "Bicarbonate excess"]'::jsonb, 0, '✔ Potassium: Hypokalaemia reduces smooth muscle activity in the bowel.

Why the other options are wrong:
✘ Sodium excess: High sodium is not a typical cause.
✘ Glucose: Glucose is not an electrolyte.
✘ Bicarbonate excess: This is not the usual cause.'),
('PON 416 · General Surgery', 'What often comes before wound dehiscence?', '["A dry, healing wound", "Itching only", "A pink serous discharge from the wound", "Low blood sugar"]'::jsonb, 2, '✔ A pink serous discharge from the wound: This warning sign appears a day or two before the wound opens.

Why the other options are wrong:
✘ A dry, healing wound: A dry wound is reassuring.
✘ Low blood sugar: This is not a sign.
✘ Itching only: Itching is part of normal healing.'),
('PON 416 · General Surgery', 'Bowel loops have come through an abdominal wound. What should the nurse do first?', '["Sit the patient upright and give a drink", "Cover with dry gauze", "Cover with sterile saline-soaked dressings and call the surgeon urgently", "Push the bowel back inside"]'::jsonb, 2, '✔ Cover with sterile saline-soaked dressings and call the surgeon urgently: Keep the bowel moist and protected; the patient needs urgent surgery.

Why the other options are wrong:
✘ Push the bowel back inside: This can damage the bowel and introduce infection.
✘ Cover with dry gauze: Dry gauze sticks and damages the bowel.
✘ Sit the patient upright and give a drink: Sitting up increases pressure; the patient must be nil by mouth.'),
('PON 416 · General Surgery', 'How is a cholecystectomy wound classified?', '["Contaminated", "Dirty", "Clean-contaminated", "Clean"]'::jsonb, 2, '✔ Clean-contaminated: A hollow organ (the biliary tract) is opened under controlled conditions.

Why the other options are wrong:
✘ Clean: Clean means no hollow organ is opened.
✘ Contaminated: Contaminated means gross spillage or fresh trauma.
✘ Dirty: Dirty means pus or perforation is present.'),
('PON 416 · General Surgery', 'An appendicectomy for a perforated appendix with pus is classified as a', '["Clean wound", "Sterile wound", "Dirty wound", "Clean-contaminated wound"]'::jsonb, 2, '✔ Dirty wound: Pus and perforation are present before surgery, so infection risk is highest.

Why the other options are wrong:
✘ Clean wound: A clean wound has no hollow organ opened.
✘ Clean-contaminated wound: This would be an uncomplicated appendix.
✘ Sterile wound: No surgical wound is called sterile.'),
('PON 416 · General Surgery', 'When should the prophylactic antibiotic be given before surgery?', '["Only if the wound becomes infected", "The day after surgery", "One week before surgery", "Within 60 minutes before the skin incision"]'::jsonb, 3, '✔ Within 60 minutes before the skin incision: Tissue levels are highest when bacteria enter the wound.

Why the other options are wrong:
✘ The day after surgery: This is too late for prophylaxis.
✘ One week before surgery: Levels would be gone by surgery.
✘ Only if the wound becomes infected: That is treatment, not prophylaxis.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Signs of surgical site infection usually appear', '["Only after 6 months", "Only during the operation", "Within the first hour", "About 3–7 days after surgery"]'::jsonb, 3, '✔ About 3–7 days after surgery: Bacteria need several days to multiply and cause inflammation and pus.

Why the other options are wrong:
✘ Within the first hour: Immediate signs are not infection.
✘ Only after 6 months: Most SSIs appear within 30 days.
✘ Only during the operation: Infection develops after surgery.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which is a sign of surgical site infection?', '["A dry wound with a thin scab", "Mild itching on day 10", "Pink healthy wound edges", "Increasing redness, swelling, pain and offensive discharge"]'::jsonb, 3, '✔ Increasing redness, swelling, pain and offensive discharge: These show inflammation caused by infection.

Why the other options are wrong:
✘ A dry wound with a thin scab: This is normal healing.
✘ Mild itching on day 10: Itching is part of normal healing.
✘ Pink healthy wound edges: These are normal.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'What is meant by multimodal analgesia?', '["Combining drugs that act in different ways so each can be given at a lower dose", "Using only non-drug methods", "Giving the highest dose of one opioid", "Giving analgesia only when the patient cries"]'::jsonb, 0, '✔ Combining drugs that act in different ways so each can be given at a lower dose: Paracetamol, NSAIDs, local anaesthetic and opioids together give better relief with fewer side effects.

Why the other options are wrong:
✘ Giving the highest dose of one opioid: This increases side effects.
✘ Using only non-drug methods: Non-drug methods help but are not multimodal analgesia.
✘ Giving analgesia only when the patient cries: Analgesia should be regular.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'What prevents overdose with a PCA pump?', '["The lockout time and dose limit set on the pump", "The patient''s relatives watching", "Turning off the oxygen", "Giving the opioid by mouth as well"]'::jsonb, 0, '✔ The lockout time and dose limit set on the pump: The pump will not give another dose until the lockout time has passed.

Why the other options are wrong:
✘ The patient''s relatives watching: Relatives are not a safety control.
✘ Giving the opioid by mouth as well: This increases risk.
✘ Turning off the oxygen: Oxygen does not prevent overdose.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which observations are essential for a patient on morphine PCA?', '["Respiratory rate, sedation score, oxygen saturation and pain score", "Blood glucose hourly only", "Weight daily only", "Temperature only"]'::jsonb, 0, '✔ Respiratory rate, sedation score, oxygen saturation and pain score: Opioids can depress breathing; sedation is an early warning.

Why the other options are wrong:
✘ Temperature only: Temperature does not detect opioid toxicity.
✘ Weight daily only: Weight is not the key observation.
✘ Blood glucose hourly only: Glucose is not the main concern.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A patient on morphine PCA is very drowsy with a respiratory rate of 7 per minute. What drug may be needed?', '["More morphine", "Flumazenil", "Naloxone", "Neostigmine"]'::jsonb, 2, '✔ Naloxone: Naloxone reverses opioid respiratory depression; stop the PCA and give oxygen.

Why the other options are wrong:
✘ Flumazenil: Flumazenil reverses benzodiazepines.
✘ Neostigmine: Neostigmine reverses muscle relaxants.
✘ More morphine: More opioid would worsen it.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which should be monitored in a patient with an epidural for post-operative pain?', '["Hair growth", "Hearing only", "BP, block height, leg movement and the insertion site", "Visual acuity only"]'::jsonb, 2, '✔ BP, block height, leg movement and the insertion site: Epidurals can cause low BP, too high a block, motor weakness and infection or haematoma.

Why the other options are wrong:
✘ Visual acuity only: Vision is not the main concern.
✘ Hearing only: Hearing is not routinely monitored.
✘ Hair growth: This is irrelevant.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A patient with an epidural develops new leg weakness and severe back pain. What may this indicate?', '["Opioid withdrawal", "Urinary infection", "Normal effect of a top-up only", "An epidural haematoma or abscess, needing urgent review"]'::jsonb, 3, '✔ An epidural haematoma or abscess, needing urgent review: These compress the spinal cord and need urgent imaging.

Why the other options are wrong:
✘ Normal effect of a top-up only: New severe pain with weakness must be reported urgently.
✘ Opioid withdrawal: This does not cause these signs.
✘ Urinary infection: UTI does not cause leg weakness.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which is the best tool for assessing post-operative pain in an alert adult?', '["The amount of blood loss", "The nurse''s guess from facial expression only", "A 0–10 numerical rating scale at rest and on movement", "The length of the wound alone"]'::jsonb, 2, '✔ A 0–10 numerical rating scale at rest and on movement: Patients report their own pain, which is the most accurate measure.

Why the other options are wrong:
✘ The nurse''s guess from facial expression only: Self-report is more accurate.
✘ The amount of blood loss: Blood loss does not measure pain.
✘ The length of the wound alone: Wound size does not predict pain.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Perioperative Nursing Illustrated II (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );

select count(*) as new_class_note_questions
  from public.questions
 where programme = 'periop' and source = 'Perioperative Nursing Illustrated II (Dec 2026)';

commit;
