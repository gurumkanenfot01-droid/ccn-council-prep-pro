-- Perioperative Nursing: practice questions written from the class notes sent on 9 Dec 2026
-- (98 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative app sees these.
--   PON 413 · Principles & Practice of Perioperative Nursing: 47
--   PON 415 · Otorhinolaryngology (ENT): 3
--   PON 416 · General Surgery: 13
--   PON 417 · Ophthalmic Surgery: 2
--   PON 417 · Trauma & Orthopaedics: 9
--   PON 421 · Obstetric & Gynaecological Surgery: 8
--   PON 423 · Cardiothoracic Surgery: 7
--   PON 423 · Neurosurgery: 6
--   PON 423 · Urology: 3
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 413 · Principles & Practice of Perioperative Nursing', 'Surgical instruments are commonly grouped by function. Which is the correct set of groups?', '["Cutting/dissecting, grasping/holding, clamping/occluding, retracting/exposing, suturing, suctioning and dilating/probing", "Sharp, blunt, heavy and light only", "Metal and plastic only", "Disposable and reusable only"]'::jsonb, 0, '✔ Cutting/dissecting, grasping/holding, clamping/occluding, retracting/exposing, suturing, suctioning and dilating/probing: Knowing the function group helps the scrub nurse anticipate what the surgeon needs at each stage of the operation.

Why the other options are wrong:
✘ Sharp, blunt, heavy and light only: Too vague; groups are based on function.
✘ Disposable and reusable only: That describes how instruments are supplied, not their function.
✘ Metal and plastic only: That describes material, not function.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'On a ringed instrument such as an artery forceps, the hinged joint where the two halves cross is the', '["Box lock", "Ratchet", "Shank", "Jaw"]'::jsonb, 0, '✔ Box lock: Debris collects in the box lock, so it must be opened and cleaned carefully and inspected for cracks.

Why the other options are wrong:
✘ Ratchet: The interlocking teeth near the finger rings that hold the jaws closed.
✘ Shank: The part between the box lock and the finger rings.
✘ Jaw: The working tip that holds tissue.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The interlocking teeth near the finger rings that keep the jaws of a clamp closed are called the', '["Box lock", "Ratchet", "Shank", "Serrations"]'::jsonb, 1, '✔ Ratchet: Clamps are stored and sterilised with the ratchet open (or on the first click) to prevent stress cracks in the box lock.

Why the other options are wrong:
✘ Box lock: The hinged joint of the instrument.
✘ Serrations: Grooves on the jaws that grip tissue.
✘ Shank: The arm between the box lock and the rings.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Gold-coloured finger rings on a needle holder or scissors usually mean that the instrument has', '["Been condemned for repair", "Tungsten carbide inserts in the jaws or blades", "Been made from gold metal", "Been sterilised already"]'::jsonb, 1, '✔ Tungsten carbide inserts in the jaws or blades: Tungsten carbide is harder than stainless steel, so the jaws grip needles better and blades stay sharp longer. The inserts can be replaced.

Why the other options are wrong:
✘ Been sterilised already: Colour does not show sterility.
✘ Been made from gold metal: Only the handles are coloured.
✘ Been condemned for repair: Repair is usually shown by a tag, not gold handles.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Black-handled scissors (e.g. "Supercut" Metzenbaum) indicate that', '["The scissors are not sterile", "The scissors are for cutting wire", "One blade has a fine, razor-sharp edge for very smooth cutting", "The scissors are disposable"]'::jsonb, 2, '✔ One blade has a fine, razor-sharp edge for very smooth cutting: These are premium scissors that must be handled and sharpened carefully.

Why the other options are wrong:
✘ The scissors are disposable: They are reusable.
✘ The scissors are for cutting wire: Wire cutters or heavy scissors are used for wire.
✘ The scissors are not sterile: Handle colour does not indicate sterility.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A dull (satin or ebonised) finish on some instruments is used mainly to', '["Show that the instrument is disposable", "Reduce glare from theatre lights and laser reflection", "Make it heavier", "Make the instrument cheaper"]'::jsonb, 1, '✔ Reduce glare from theatre lights and laser reflection: A mirror finish reflects light into the surgeon''s eyes; black (ebonised) finishes are used near lasers.

Why the other options are wrong:
✘ Make the instrument cheaper: Not the reason.
✘ Show that the instrument is disposable: Not the meaning.
✘ Make it heavier: Finish does not change weight.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Most surgical instruments are made of stainless steel because it', '["Cannot rust under any condition", "Resists corrosion, is strong and can be repeatedly sterilised", "Is lighter than plastic", "Never needs cleaning"]'::jsonb, 1, '✔ Resists corrosion, is strong and can be repeatedly sterilised: A passive chromium oxide layer protects the surface. Harder (martensitic) steel is used for cutting edges; tougher (austenitic) steel for retractors.

Why the other options are wrong:
✘ Cannot rust under any condition: Stainless steel can still stain, pit and rust if mishandled (e.g. saline, bleach).
✘ Is lighter than plastic: It is heavier.
✘ Never needs cleaning: All instruments must be cleaned.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Instruments should NOT be soaked in normal saline because', '["The chloride ions cause pitting and corrosion of stainless steel", "Saline makes instruments too sharp", "Saline changes the colour of the handles only", "Saline sterilises them too quickly"]'::jsonb, 0, '✔ The chloride ions cause pitting and corrosion of stainless steel: Wipe instruments with sterile water during the case and keep blood from drying on them.

Why the other options are wrong:
✘ Saline makes instruments too sharp: Not true.
✘ Saline sterilises them too quickly: Saline does not sterilise.
✘ Saline changes the colour of the handles only: The damage is corrosion and pitting.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'During surgery, the scrub nurse keeps instruments clean by', '["Wiping them with a moist sponge and sterile water, and flushing lumens to stop blood and tissue drying on them", "Soaking them in saline throughout", "Letting blood dry and removing it later", "Rubbing them with steel wool"]'::jsonb, 0, '✔ Wiping them with a moist sponge and sterile water, and flushing lumens to stop blood and tissue drying on them: Dried blood is hard to remove and can protect micro-organisms from sterilisation.

Why the other options are wrong:
✘ Letting blood dry and removing it later: Dried debris is difficult to clean.
✘ Soaking them in saline throughout: Saline causes corrosion.
✘ Rubbing them with steel wool: Damages the protective surface.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'An ultrasonic cleaner removes debris from instruments by', '["Scrubbing with rotating brushes", "Heating instruments to 134 °C", "Cavitation, in which high-frequency sound waves make tiny bubbles that implode and dislodge debris from crevices", "Spraying ethylene oxide gas"]'::jsonb, 2, '✔ Cavitation, in which high-frequency sound waves make tiny bubbles that implode and dislodge debris from crevices: It is used after gross debris is removed. Lensed instruments and power tools are not put in it.

Why the other options are wrong:
✘ Heating instruments to 134 °C: That is steam sterilisation.
✘ Spraying ethylene oxide gas: That is low-temperature sterilisation.
✘ Scrubbing with rotating brushes: Not how ultrasonic cleaners work.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'When arranging instruments in a tray for sterilisation, the nurse should', '["Place heavy retractors on top of fine scissors", "Open ratchets and box locks, disassemble multi-part instruments and place heavy items at the bottom", "Keep instruments assembled with screws tightened", "Close all ratchets fully"]'::jsonb, 1, '✔ Open ratchets and box locks, disassemble multi-part instruments and place heavy items at the bottom: Steam must reach all surfaces; heavy items on top damage delicate ones.

Why the other options are wrong:
✘ Close all ratchets fully: Causes stress cracks and blocks steam contact.
✘ Place heavy retractors on top of fine scissors: Damages fine instruments.
✘ Keep instruments assembled with screws tightened: Steam cannot reach all parts.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Scissors are tested for sharpness by checking that they', '["Cut paper towels only at the hinge", "Make a loud click when closed", "Can cut through wire", "Cut cleanly through test material using the distal third of the blades without snagging"]'::jsonb, 3, '✔ Cut cleanly through test material using the distal third of the blades without snagging: Dull or misaligned scissors tear tissue and must be sent for sharpening.

Why the other options are wrong:
✘ Make a loud click when closed: Not a sharpness test.
✘ Cut paper towels only at the hinge: Not the standard test.
✘ Can cut through wire: Cutting wire damages tissue scissors.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A clamp''s ratchet is checked by closing it on the first tooth and gently tapping the jaws against a surface. The ratchet is faulty if', '["It stays closed", "The finger rings are clean", "It springs open", "The jaws meet evenly"]'::jsonb, 2, '✔ It springs open: A ratchet that opens can release a vessel during surgery and cause bleeding.

Why the other options are wrong:
✘ It stays closed: That is correct function.
✘ The jaws meet evenly: That is correct.
✘ The finger rings are clean: Not a fault.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'How should the scrub nurse pass a ringed instrument such as artery forceps to the surgeon?', '["Placing it on the patient''s chest for the surgeon to pick up", "Holding it by the rings and pointing the tips at the surgeon", "Firmly into the surgeon''s palm with the rings first and the curve in the direction of use, so it can be used without adjusting", "By throwing it gently onto the field"]'::jsonb, 2, '✔ Firmly into the surgeon''s palm with the rings first and the curve in the direction of use, so it can be used without adjusting: A firm "slap" lets the surgeon know the instrument has been passed without looking away.

Why the other options are wrong:
✘ By throwing it gently onto the field: Unsafe.
✘ Holding it by the rings and pointing the tips at the surgeon: Dangerous and the surgeon must turn it around.
✘ Placing it on the patient''s chest for the surgeon to pick up: Instruments may slip or be lost.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Scalpel blades for a No. 3 handle include', '["Blades No. 10, 11, 12 and 15", "Blades No. 30–40", "Only No. 22", "Blades No. 20–25"]'::jsonb, 0, '✔ Blades No. 10, 11, 12 and 15: A No. 4 handle takes larger blades (No. 20–25). A No. 7 handle is a long, slim handle for deep work with small blades.

Why the other options are wrong:
✘ Blades No. 20–25: These fit a No. 4 handle.
✘ Only No. 22: Fits a No. 4 handle.
✘ Blades No. 30–40: Not standard blades.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A pointed No. 11 blade is used mainly for', '["Cutting bone", "Stab incisions, e.g. to insert a drain or open an abscess", "Fine plastic surgery curves", "Long skin incisions on the abdomen"]'::jsonb, 1, '✔ Stab incisions, e.g. to insert a drain or open an abscess: Its sharp point pierces tissue easily.

Why the other options are wrong:
✘ Long skin incisions on the abdomen: A No. 10 or No. 20-series blade is used.
✘ Cutting bone: Bone cutting uses saws, osteotomes and rongeurs.
✘ Fine plastic surgery curves: A No. 15 blade is used.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Small, curved artery forceps used to clamp very small bleeding vessels are', '["Mosquito (Halsted) forceps", "Kocher (Ochsner) forceps", "Foerster sponge forceps", "Rochester-Pean forceps"]'::jsonb, 0, '✔ Mosquito (Halsted) forceps: They are delicate and used in superficial tissues, children and plastic surgery.

Why the other options are wrong:
✘ Kocher (Ochsner) forceps: Heavy toothed forceps.
✘ Rochester-Pean forceps: Large clamps for thick tissue.
✘ Foerster sponge forceps: Hold sponges.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The difference between Crile and Kelly artery forceps is that', '["Crile are used only on bone", "Crile jaws are serrated along their whole length, while Kelly jaws are serrated only on the distal half", "Kelly are self-retaining retractors", "Crile have teeth at the tip, Kelly do not"]'::jsonb, 1, '✔ Crile jaws are serrated along their whole length, while Kelly jaws are serrated only on the distal half: Both are medium-sized haemostats used to clamp vessels.

Why the other options are wrong:
✘ Crile have teeth at the tip, Kelly do not: Neither has teeth.
✘ Kelly are self-retaining retractors: Kelly forceps are haemostats.
✘ Crile are used only on bone: Used on vessels.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Kocher (Ochsner) forceps differ from ordinary artery forceps because they have', '["Ring-shaped jaws for sponges", "Interlocking teeth at the tip for grasping tough, slippery tissue such as fascia", "Smooth jaws for bowel", "Blades for cutting"]'::jsonb, 1, '✔ Interlocking teeth at the tip for grasping tough, slippery tissue such as fascia: They are traumatic and not used on delicate tissue or vessels.

Why the other options are wrong:
✘ Smooth jaws for bowel: Babcock and Doyen are atraumatic.
✘ Ring-shaped jaws for sponges: That is sponge forceps.
✘ Blades for cutting: Kocher forceps do not cut.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Right-angled forceps (Mixter or Lahey) are mainly used to', '["Dissect around and pass ligatures behind vessels and ducts", "Clamp the bowel without injury", "Retract the abdominal wall", "Hold the skin edges for suturing"]'::jsonb, 0, '✔ Dissect around and pass ligatures behind vessels and ducts: The right-angled tip goes around structures such as the cystic duct or a vessel before tying.

Why the other options are wrong:
✘ Hold the skin edges for suturing: Toothed dissecting forceps are used.
✘ Clamp the bowel without injury: Doyen clamps are used.
✘ Retract the abdominal wall: Retractors are used.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Toothed dissecting forceps such as Adson forceps are used to', '["Cut sutures", "Hold skin and tough tissue during suturing", "Clamp arteries", "Handle bowel and blood vessels"]'::jsonb, 1, '✔ Hold skin and tough tissue during suturing: Teeth give a secure grip. Non-toothed forceps (e.g. DeBakey) are used on delicate tissue and vessels.

Why the other options are wrong:
✘ Handle bowel and blood vessels: Teeth would damage them.
✘ Clamp arteries: Clamps (haemostats) are used.
✘ Cut sutures: Scissors are used.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'DeBakey forceps are designed to be', '["Atraumatic, with fine longitudinal serrations for holding blood vessels and delicate tissue", "Ring-jawed for holding sponges", "Self-retaining for wound edges", "Heavily toothed for fascia"]'::jsonb, 0, '✔ Atraumatic, with fine longitudinal serrations for holding blood vessels and delicate tissue: They are widely used in vascular, cardiac and general surgery.

Why the other options are wrong:
✘ Heavily toothed for fascia: That describes Kocher forceps.
✘ Ring-jawed for holding sponges: That describes sponge forceps.
✘ Self-retaining for wound edges: That describes retractors.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Foerster (sponge-holding) forceps have ring-shaped jaws and are used to', '["Cut sutures", "Clamp the aorta", "Hold folded gauze for skin preparation and for blunt dissection or absorbing blood in deep areas", "Hold needles for suturing"]'::jsonb, 2, '✔ Hold folded gauze for skin preparation and for blunt dissection or absorbing blood in deep areas: Swabs on sponge forceps must be included in the count.

Why the other options are wrong:
✘ Clamp the aorta: Vascular clamps are used.
✘ Cut sutures: Scissors are used.
✘ Hold needles for suturing: A needle holder is used.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Backhaus towel clips are used to', '["Secure drapes and hold tubing on the sterile field", "Hold bowel without injury", "Retract skin edges", "Clamp bleeding vessels"]'::jsonb, 0, '✔ Secure drapes and hold tubing on the sterile field: Penetrating clips pierce the drape and the tip becomes contaminated if it goes through; non-penetrating clips avoid this.

Why the other options are wrong:
✘ Clamp bleeding vessels: Haemostats are used.
✘ Hold bowel without injury: Babcock forceps are used.
✘ Retract skin edges: Retractors are used.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which needle holder is a fine, spring-handled instrument without a ratchet, used in eye and microsurgery?', '["Kocher forceps", "Castroviejo needle holder", "Mayo-Hegar needle holder", "Crile-Wood needle holder"]'::jsonb, 1, '✔ Castroviejo needle holder: Its spring action and fine jaws hold very small needles; it is held like a pencil.

Why the other options are wrong:
✘ Mayo-Hegar needle holder: A general-purpose ringed needle holder.
✘ Crile-Wood needle holder: A heavier ringed needle holder.
✘ Kocher forceps: Not a needle holder.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'When loading a needle onto a needle holder, the needle is clamped', '["Deep in the jaws near the box lock", "At the very point of the needle", "About one-third of the way from the swaged end, near the tip of the jaws", "Exactly at the swaged end"]'::jsonb, 2, '✔ About one-third of the way from the swaged end, near the tip of the jaws: Clamping too near the swage can break the needle or suture; too near the point bends it.

Why the other options are wrong:
✘ At the very point of the needle: Bends and blunts the point.
✘ Exactly at the swaged end: Weakens the needle–suture join.
✘ Deep in the jaws near the box lock: Gives poor control and may bend the needle.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A hand-held, double-ended retractor used for superficial wounds is the', '["Balfour retractor", "Gelpi retractor", "Finochietto retractor", "Army-Navy retractor"]'::jsonb, 3, '✔ Army-Navy retractor: Other superficial hand-held retractors include Senn (one end rake) and Langenbeck.

Why the other options are wrong:
✘ Balfour retractor: A self-retaining abdominal retractor.
✘ Finochietto retractor: A rib spreader.
✘ Gelpi retractor: A self-retaining retractor for deep narrow wounds.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A self-retaining retractor with sharp single points, used to hold open deep narrow wounds such as in spinal and hip surgery, is the', '["Richardson retractor", "Deaver retractor", "Gelpi retractor", "Army-Navy retractor"]'::jsonb, 2, '✔ Gelpi retractor: Its sharp points must be handled carefully; a Weitlaner retractor (with rake prongs) is used for more superficial wounds.

Why the other options are wrong:
✘ Army-Navy retractor: Hand-held.
✘ Deaver retractor: Hand-held curved abdominal retractor.
✘ Richardson retractor: Hand-held abdominal retractor.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The main advantage of self-retaining retractors is that they', '["Cut tissue as they open", "Are always disposable", "Hold the wound open by themselves, freeing the assistant''s hands", "Never cause tissue pressure injury"]'::jsonb, 2, '✔ Hold the wound open by themselves, freeing the assistant''s hands: Examples are Balfour, Weitlaner, Gelpi and table-mounted systems (e.g. Bookwalter).

Why the other options are wrong:
✘ Cut tissue as they open: They do not cut.
✘ Are always disposable: Most are reusable.
✘ Never cause tissue pressure injury: They can compress tissue; position and time must be watched.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A flexible "ribbon" (malleable) retractor is useful because it', '["Holds the skin by sharp teeth", "Cuts tissue easily", "Can be bent to the shape needed to protect organs and retract in deep areas", "Locks with a ratchet"]'::jsonb, 2, '✔ Can be bent to the shape needed to protect organs and retract in deep areas: It is often used to protect the bowel during abdominal closure.

Why the other options are wrong:
✘ Cuts tissue easily: It does not cut.
✘ Holds the skin by sharp teeth: It is smooth.
✘ Locks with a ratchet: It has no ratchet.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A Poole suction tip differs from a Yankauer suction tip because it', '["Is used only for nose and ear surgery", "Is a disposable syringe", "Has a perforated outer sleeve that prevents tissue and omentum blocking the tip during abdominal suction", "Has a thumb vent to control suction"]'::jsonb, 2, '✔ Has a perforated outer sleeve that prevents tissue and omentum blocking the tip during abdominal suction: Large volumes of fluid (e.g. ascites, irrigation) can be removed. The Yankauer is rigid with a single opening.

Why the other options are wrong:
✘ Is used only for nose and ear surgery: The Frazier tip is used there.
✘ Is a disposable syringe: It is a suction device.
✘ Has a thumb vent to control suction: The Frazier tip has a thumb vent.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A fine, angled suction tip with a thumb-controlled vent, used in neurosurgery and ENT, is the', '["Ryle''s tube", "Poole suction tip", "Frazier suction tip", "Yankauer suction tip"]'::jsonb, 2, '✔ Frazier suction tip: Covering the vent increases suction; the stylet clears blockages.

Why the other options are wrong:
✘ Poole suction tip: Abdominal suction with a sleeve.
✘ Yankauer suction tip: Oral and general suction.
✘ Ryle''s tube: A nasogastric tube.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Instrument counts are performed', '["Only if the surgeon asks", "Only at the end of the operation", "Before the operation starts, before closing a cavity, before skin closure, and when staff change", "Only for swabs, not instruments"]'::jsonb, 2, '✔ Before the operation starts, before closing a cavity, before skin closure, and when staff change: Retained instruments, swabs and needles are serious, preventable events. Count with the circulating nurse, aloud and recorded.

Why the other options are wrong:
✘ Only at the end of the operation: Too late to prevent retained items in a closed cavity.
✘ Only if the surgeon asks: Counts are mandatory.
✘ Only for swabs, not instruments: Instruments, sharps and swabs are counted.'),
('PON 416 · General Surgery', 'Doyen intestinal clamps are described as non-crushing because they', '["Have flexible blades with longitudinal serrations that occlude bowel without damaging it", "Are used on skin edges", "Have sharp teeth to grip the bowel firmly", "Cut the bowel as they close"]'::jsonb, 0, '✔ Have flexible blades with longitudinal serrations that occlude bowel without damaging it: Used to prevent spillage from bowel ends during anastomosis. Crushing clamps (e.g. Payr) are placed on bowel that will be removed.

Why the other options are wrong:
✘ Have sharp teeth to grip the bowel firmly: That would injure bowel.
✘ Cut the bowel as they close: They do not cut.
✘ Are used on skin edges: Used on bowel.'),
('PON 416 · General Surgery', 'Crushing intestinal clamps such as Payr clamps are applied', '["To the healthy bowel that will be anastomosed", "To the segment of bowel that is going to be removed", "To the aorta", "To skin edges"]'::jsonb, 1, '✔ To the segment of bowel that is going to be removed: They crush and seal the bowel end; non-crushing clamps protect the bowel that remains.

Why the other options are wrong:
✘ To the healthy bowel that will be anastomosed: Non-crushing clamps are used there.
✘ To the aorta: Vascular clamps are used.
✘ To skin edges: Not used on skin.'),
('PON 416 · General Surgery', 'A curved, hand-held retractor commonly used to retract the liver or abdominal organs in deep abdominal surgery is the', '["Volkmann retractor", "Senn retractor", "Weitlaner retractor", "Deaver retractor"]'::jsonb, 3, '✔ Deaver retractor: It is shaped like a question mark and comes in different widths.

Why the other options are wrong:
✘ Senn retractor: A small superficial retractor.
✘ Weitlaner retractor: A self-retaining superficial retractor.
✘ Volkmann retractor: A rake retractor for superficial tissue.'),
('PON 416 · General Surgery', 'A large, heart-shaped retractor used to hold up the liver or costal margin in upper abdominal surgery is the', '["Senn retractor", "Army-Navy retractor", "Gelpi retractor", "Harrington (\"sweetheart\") retractor"]'::jsonb, 3, '✔ Harrington ("sweetheart") retractor: Its heart-shaped blade spreads pressure over a wide area.

Why the other options are wrong:
✘ Army-Navy retractor: Small superficial retractor.
✘ Gelpi retractor: Self-retaining with sharp points.
✘ Senn retractor: Small superficial retractor.'),
('PON 416 · General Surgery', 'A Veress needle, used in laparoscopy, has', '["A balloon to block the bowel", "A cutting blade to open the skin", "A camera at its tip", "A spring-loaded blunt inner stylet that springs forward once the needle enters the peritoneal cavity"]'::jsonb, 3, '✔ A spring-loaded blunt inner stylet that springs forward once the needle enters the peritoneal cavity: This protects the bowel while CO₂ is insufflated to create the pneumoperitoneum.

Why the other options are wrong:
✘ A cutting blade to open the skin: A scalpel is used.
✘ A camera at its tip: The laparoscope carries the camera.
✘ A balloon to block the bowel: Not its design.'),
('PON 416 · General Surgery', 'In the open (Hasson) technique for laparoscopy, the first port is inserted', '["Through a small incision under direct vision, then sutured in place to seal the gas", "Blindly using a sharp trocar with no incision", "Through the anus", "Only after the abdomen is closed"]'::jsonb, 0, '✔ Through a small incision under direct vision, then sutured in place to seal the gas: It reduces the risk of blind injury to the bowel or vessels.

Why the other options are wrong:
✘ Blindly using a sharp trocar with no incision: That is not the open technique.
✘ Through the anus: Not laparoscopic access.
✘ Only after the abdomen is closed: The port is needed during surgery.'),
('PON 416 · General Surgery', 'During laparoscopic surgery, CO₂ insufflation pressure in adults is usually kept at about', '["40–50 mmHg", "100 mmHg", "12–15 mmHg", "1–2 mmHg"]'::jsonb, 2, '✔ 12–15 mmHg: Higher pressures reduce venous return and ventilation and can cause gas embolism.

Why the other options are wrong:
✘ 40–50 mmHg: Dangerously high.
✘ 1–2 mmHg: Too low to create working space.
✘ 100 mmHg: Dangerously high.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A single-tooth tenaculum is used in gynaecological procedures to', '["Clamp the uterine arteries", "Dilate the cervix", "Grasp and steady the cervix", "Measure the length of the uterine cavity"]'::jsonb, 2, '✔ Grasp and steady the cervix: It holds the anterior lip of the cervix, for example during dilatation and curettage or IUD insertion.

Why the other options are wrong:
✘ Measure the length of the uterine cavity: A uterine sound is used.
✘ Dilate the cervix: Hegar dilators are used.
✘ Clamp the uterine arteries: Heaney or other hysterectomy clamps are used.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Graduated metal rods used to dilate the cervix are', '["Hank sponge forceps", "Langenbeck retractors", "Hegar dilators", "Van Buren sounds"]'::jsonb, 2, '✔ Hegar dilators: They are passed in increasing size. A uterine sound is first used to measure the depth and direction of the uterine cavity.

Why the other options are wrong:
✘ Van Buren sounds: Used to dilate the urethra.
✘ Hank sponge forceps: Not a dilator.
✘ Langenbeck retractors: Retractors.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A weighted vaginal speculum that retracts the posterior vaginal wall, used in vaginal surgery, is the', '["Cusco (bivalve) speculum", "Sims speculum", "Auvard speculum", "Killian nasal speculum"]'::jsonb, 2, '✔ Auvard speculum: Its weight holds it in place, freeing an assistant''s hand.

Why the other options are wrong:
✘ Cusco (bivalve) speculum: Self-retaining bivalve speculum for examination.
✘ Killian nasal speculum: Used in the nose.
✘ Sims speculum: A hand-held duck-billed speculum, not weighted.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Heavy clamps with strong, curved jaws used to clamp the vascular pedicles and ligaments during hysterectomy are', '["Adson forceps", "Mosquito forceps", "Babcock forceps", "Heaney (hysterectomy) clamps"]'::jsonb, 3, '✔ Heaney (hysterectomy) clamps: They hold firmly to prevent slipping before the pedicles are cut and tied.

Why the other options are wrong:
✘ Mosquito forceps: Too fine.
✘ Babcock forceps: Atraumatic, for bowel and tubes.
✘ Adson forceps: Dissecting forceps.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'During caesarean section, a large retractor with a broad, curved blade placed over the bladder is the', '["Finochietto retractor", "Senn retractor", "Gelpi retractor", "Doyen (bladder) retractor"]'::jsonb, 3, '✔ Doyen (bladder) retractor: It pushes the bladder down to protect it and expose the lower uterine segment.

Why the other options are wrong:
✘ Gelpi retractor: Self-retaining with sharp points.
✘ Finochietto retractor: A rib spreader.
✘ Senn retractor: Small superficial retractor.'),
('PON 417 · Trauma & Orthopaedics', 'A rongeur is an instrument used to', '["Hold bone fragments together", "Drill holes in bone", "Measure screw length", "Bite away (nibble) small pieces of bone"]'::jsonb, 3, '✔ Bite away (nibble) small pieces of bone: Examples are the double-action Leksell rongeur in orthopaedics and the Kerrison rongeur in spinal surgery.

Why the other options are wrong:
✘ Hold bone fragments together: Bone-holding forceps are used.
✘ Drill holes in bone: A drill is used.
✘ Measure screw length: A depth gauge is used.'),
('PON 417 · Trauma & Orthopaedics', 'The difference between an osteotome and a chisel is that', '["An osteotome is bevelled on both sides of the blade, while a chisel is bevelled on one side", "A chisel is used only in dentistry", "An osteotome cuts skin and a chisel cuts bone", "There is no difference"]'::jsonb, 0, '✔ An osteotome is bevelled on both sides of the blade, while a chisel is bevelled on one side: Both are driven with a mallet to cut or shape bone.

Why the other options are wrong:
✘ An osteotome cuts skin and a chisel cuts bone: Both cut bone.
✘ A chisel is used only in dentistry: Chisels are used in orthopaedics.
✘ There is no difference: The bevel differs.'),
('PON 417 · Trauma & Orthopaedics', 'A periosteal elevator is used to', '["Strip periosteum and soft tissue from bone", "Cut through bone", "Measure bone length", "Remove screws"]'::jsonb, 0, '✔ Strip periosteum and soft tissue from bone: Examples are the Cobb (spine) and the fine Freer elevator.

Why the other options are wrong:
✘ Cut through bone: Saws and osteotomes are used.
✘ Remove screws: A screwdriver is used.
✘ Measure bone length: Rulers and gauges are used.'),
('PON 417 · Trauma & Orthopaedics', 'Lane or Verbrugge forceps in orthopaedic surgery are used to', '["Hold bone fragments in position during fracture fixation", "Suture tendons", "Retract skin", "Cut bone"]'::jsonb, 0, '✔ Hold bone fragments in position during fracture fixation: They grip bone firmly while plates and screws are applied.

Why the other options are wrong:
✘ Cut bone: Saws and osteotomes are used.
✘ Retract skin: Retractors are used.
✘ Suture tendons: Needle holders are used.'),
('PON 417 · Trauma & Orthopaedics', 'Smooth stainless-steel wires drilled across bone to hold small fragments are', '["Bone wax", "Gigli saw wires", "Kirschner wires (K-wires)", "Suture needles"]'::jsonb, 2, '✔ Kirschner wires (K-wires): Thicker pins (e.g. Steinmann pins) are used for skeletal traction and larger fragments.

Why the other options are wrong:
✘ Gigli saw wires: A flexible saw.
✘ Suture needles: Not used in bone.
✘ Bone wax: Seals bleeding bone.'),
('PON 423 · Neurosurgery', 'A flexible, toothed wire saw used with handles to cut bone, for example between burr holes in craniotomy, is the', '["Osteotome", "Kerrison rongeur", "Gigli saw", "Sternal saw"]'::jsonb, 2, '✔ Gigli saw: It is passed under the bone using a guide to protect the dura.

Why the other options are wrong:
✘ Sternal saw: Powered saw for median sternotomy.
✘ Kerrison rongeur: Bites bone in the spine.
✘ Osteotome: Driven by a mallet.'),
('PON 423 · Neurosurgery', 'In spinal surgery, the Kerrison rongeur is used to', '["Suture the dura", "Close the skin", "Retract the spinal cord", "Remove bone from the lamina and enlarge the spinal canal or foramina"]'::jsonb, 3, '✔ Remove bone from the lamina and enlarge the spinal canal or foramina: Its thin footplate slides under the bone edge and bites upwards, protecting the dura.

Why the other options are wrong:
✘ Retract the spinal cord: The cord must never be retracted with it.
✘ Suture the dura: Needle holders are used.
✘ Close the skin: Not used for closure.'),
('PON 423 · Neurosurgery', 'Small, blunt instruments with flat ends used to separate brain tissue and dura are', '["Kocher forceps", "Mayo scissors", "Penfield dissectors", "Hegar dilators"]'::jsonb, 2, '✔ Penfield dissectors: They come in numbered shapes for delicate blunt dissection.

Why the other options are wrong:
✘ Mayo scissors: Heavy scissors.
✘ Kocher forceps: Heavy toothed forceps.
✘ Hegar dilators: Gynaecological dilators.'),
('PON 423 · Cardiothoracic Surgery', 'A rib spreader used to open the chest in thoracotomy is the', '["Finochietto retractor", "Doyen retractor", "Army-Navy retractor", "Gelpi retractor"]'::jsonb, 0, '✔ Finochietto retractor: It is a self-retaining retractor with a crank; a sternal retractor is used after median sternotomy.

Why the other options are wrong:
✘ Doyen retractor: A bladder/abdominal retractor.
✘ Gelpi retractor: A small self-retaining retractor.
✘ Army-Navy retractor: A superficial hand-held retractor.'),
('PON 423 · Cardiothoracic Surgery', 'A Satinsky clamp is a curved, side-biting vascular clamp used to', '["Crush the bowel", "Hold the cervix", "Partially occlude a large vessel such as the aorta or vena cava while blood continues to flow", "Close the skin"]'::jsonb, 2, '✔ Partially occlude a large vessel such as the aorta or vena cava while blood continues to flow: This allows an anastomosis to be made on the side of the vessel.

Why the other options are wrong:
✘ Crush the bowel: Payr clamps are used.
✘ Hold the cervix: A tenaculum is used.
✘ Close the skin: Not used for closure.'),
('PON 423 · Cardiothoracic Surgery', 'Small, spring-loaded clamps used to occlude blood vessels temporarily with minimal trauma are', '["Heaney clamps", "Bulldog clamps", "Backhaus towel clips", "Payr clamps"]'::jsonb, 1, '✔ Bulldog clamps: They are used in vascular and microvascular surgery and must be counted.

Why the other options are wrong:
✘ Payr clamps: Crushing bowel clamps.
✘ Backhaus towel clips: Hold drapes.
✘ Heaney clamps: Hysterectomy clamps.'),
('PON 423 · Cardiothoracic Surgery', 'Fine, angled scissors used to open an artery and extend an arteriotomy are', '["Potts (Potts-Smith) scissors", "Wire cutters", "Mayo scissors", "Bandage scissors"]'::jsonb, 0, '✔ Potts (Potts-Smith) scissors: Their angled blades cut along the vessel wall precisely.

Why the other options are wrong:
✘ Mayo scissors: Too heavy.
✘ Bandage scissors: For dressings.
✘ Wire cutters: For wire.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A Killian speculum is used to', '["Hold the mouth open for tonsillectomy", "Examine the ear drum", "Examine the vagina", "Open and examine the nasal cavity during nasal surgery"]'::jsonb, 3, '✔ Open and examine the nasal cavity during nasal surgery: Long blades give access to the septum and turbinates.

Why the other options are wrong:
✘ Examine the vagina: Vaginal speculums are used.
✘ Hold the mouth open for tonsillectomy: A Boyle-Davis gag is used.
✘ Examine the ear drum: An aural speculum and otoscope are used.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Fine artery forceps with long, curved jaws used to clamp tonsillar bleeding points are', '["Kocher forceps", "Mosquito forceps", "Negus or Birkett (tonsil) artery forceps", "Foerster sponge forceps"]'::jsonb, 2, '✔ Negus or Birkett (tonsil) artery forceps: Their length and curve reach the tonsillar bed.

Why the other options are wrong:
✘ Mosquito forceps: Too short.
✘ Kocher forceps: Toothed heavy forceps.
✘ Foerster sponge forceps: Hold sponges.'),
('PON 417 · Ophthalmic Surgery', 'An eyelid speculum is used to', '["Cut the cornea", "Measure eye pressure", "Remove the lens", "Hold the eyelids open during eye surgery"]'::jsonb, 3, '✔ Hold the eyelids open during eye surgery: It keeps the operating field exposed; care is taken not to press on the globe.

Why the other options are wrong:
✘ Measure eye pressure: A tonometer is used.
✘ Cut the cornea: A blade is used.
✘ Remove the lens: Phaco or other instruments are used.'),
('PON 423 · Urology', 'Curved metal rods of graduated size used to dilate a urethral stricture are', '["Van Buren (urethral) sounds", "Bulldog clamps", "Hegar dilators", "Kirschner wires"]'::jsonb, 0, '✔ Van Buren (urethral) sounds: They are passed gently, increasing in size, with plenty of lubricant.

Why the other options are wrong:
✘ Hegar dilators: Used to dilate the cervix.
✘ Kirschner wires: Used in bone.
✘ Bulldog clamps: Used on vessels.'),
('PON 423 · Urology', 'A resectoscope is used to', '["Open the chest", "Remove prostate or bladder tissue through the urethra with a cutting loop (e.g. TURP, TURBT)", "Examine the stomach", "Dilate the cervix"]'::jsonb, 1, '✔ Remove prostate or bladder tissue through the urethra with a cutting loop (e.g. TURP, TURBT): Non-conductive or saline irrigation is used depending on the diathermy type; fluid absorption (TUR syndrome) must be watched.

Why the other options are wrong:
✘ Examine the stomach: A gastroscope is used.
✘ Open the chest: A rib spreader is used.
✘ Dilate the cervix: Hegar dilators are used.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The "neutral zone" technique for sharps in theatre means', '["Leaving sharps on the patient''s drapes", "Placing sharps in a designated tray or area so that the scrub nurse and surgeon never hand them directly to each other", "Re-sheathing needles with two hands", "Passing every scalpel hand to hand quickly"]'::jsonb, 1, '✔ Placing sharps in a designated tray or area so that the scrub nurse and surgeon never hand them directly to each other: It reduces needle-stick and scalpel injuries. The scrub nurse announces "sharp" when placing an item.

Why the other options are wrong:
✘ Passing every scalpel hand to hand quickly: That increases injuries.
✘ Leaving sharps on the patient''s drapes: Dangerous and they may be lost.
✘ Re-sheathing needles with two hands: Two-handed re-sheathing causes injuries.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A scalpel blade should be attached to and removed from the handle using', '["A needle holder or a blade-removal device, never the fingers", "Bare fingers to feel the blade fits", "The teeth of tissue forceps", "Scissors"]'::jsonb, 0, '✔ A needle holder or a blade-removal device, never the fingers: Holding the blade with fingers causes cuts and contamination.

Why the other options are wrong:
✘ Bare fingers to feel the blade fits: Causes injuries.
✘ Scissors: Not the correct tool and unsafe.
✘ The teeth of tissue forceps: Can slip and cause injury.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Large bandage scissors with a blunt, angled lower blade, used to cut dressings and bandages without injuring the skin, are', '["Metzenbaum scissors", "Potts scissors", "Lister bandage scissors", "Iris scissors"]'::jsonb, 2, '✔ Lister bandage scissors: The blunt knob on the lower blade slides under the dressing safely.

Why the other options are wrong:
✘ Metzenbaum scissors: Fine dissecting scissors for tissue.
✘ Iris scissors: Fine sharp scissors for eye and plastic surgery.
✘ Potts scissors: Angled vascular scissors.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A small superficial retractor with a rake at one end and a flat blade at the other is the', '["Balfour retractor", "Harrington retractor", "Bookwalter retractor", "Senn retractor"]'::jsonb, 3, '✔ Senn retractor: It is used in small superficial incisions such as hand and plastic surgery.

Why the other options are wrong:
✘ Balfour retractor: A self-retaining abdominal retractor.
✘ Harrington retractor: A large deep retractor.
✘ Bookwalter retractor: A table-mounted system.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A self-retaining retractor with blunt or sharp rake prongs, commonly used in superficial incisions such as thyroid or hernia surgery, is the', '["Weitlaner retractor", "Finochietto retractor", "Doyen retractor", "Deaver retractor"]'::jsonb, 0, '✔ Weitlaner retractor: It is opened with a ratchet; sharp prongs must be handled with care.

Why the other options are wrong:
✘ Finochietto retractor: A rib spreader.
✘ Deaver retractor: Hand-held abdominal retractor.
✘ Doyen retractor: Bladder retractor.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A table-mounted retractor system with a ring and interchangeable blades, used in major abdominal surgery, is the', '["Bookwalter retractor", "Mosquito forceps", "Army-Navy retractor", "Senn retractor"]'::jsonb, 0, '✔ Bookwalter retractor: It provides wide, stable exposure without tiring assistants. Count all its parts.

Why the other options are wrong:
✘ Army-Navy retractor: Hand-held.
✘ Senn retractor: Small hand-held.
✘ Mosquito forceps: A haemostat, not a retractor.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A rake-shaped retractor with several prongs, used to hold back skin and subcutaneous tissue, is the', '["Malleable retractor", "Volkmann (rake) retractor", "Doyen retractor", "Harrington retractor"]'::jsonb, 1, '✔ Volkmann (rake) retractor: Sharp-prong versions grip well but can puncture gloves and tissue.

Why the other options are wrong:
✘ Malleable retractor: A smooth bendable blade.
✘ Harrington retractor: A large smooth deep blade.
✘ Doyen retractor: Bladder blade.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A hand-held retractor with a right-angled blade, often used in pairs to open the abdominal wall, is the', '["Richardson retractor", "Auvard speculum", "Gelpi retractor", "Killian speculum"]'::jsonb, 0, '✔ Richardson retractor: It is a medium-to-large hand-held retractor for abdominal and pelvic surgery.

Why the other options are wrong:
✘ Gelpi retractor: Self-retaining with sharp points.
✘ Killian speculum: For the nose.
✘ Auvard speculum: Weighted vaginal speculum.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Langenbeck retractors are', '["Hand-held right-angled retractors with a narrow blade, used for small and medium incisions", "Self-retaining rib spreaders", "Ring-jawed sponge forceps", "Weighted vaginal retractors"]'::jsonb, 0, '✔ Hand-held right-angled retractors with a narrow blade, used for small and medium incisions: They are often used in pairs in general and orthopaedic surgery.

Why the other options are wrong:
✘ Self-retaining rib spreaders: That is the Finochietto.
✘ Weighted vaginal retractors: That is the Auvard.
✘ Ring-jawed sponge forceps: That is the Foerster.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A retractor with a narrow, curved, pointed tip placed around bone to expose it, used in orthopaedic surgery, is the', '["Doyen retractor", "Hohmann retractor", "Senn retractor", "Deaver retractor"]'::jsonb, 1, '✔ Hohmann retractor: The tip is hooked under or around the bone to lever soft tissue away.

Why the other options are wrong:
✘ Deaver retractor: Abdominal.
✘ Doyen retractor: Bladder.
✘ Senn retractor: Small superficial.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Before assembling an instrument tray for sterilisation, each instrument is inspected for', '["Only the colour of the handles", "Only the weight of the tray", "Cleanliness, cracks (especially at the box lock), alignment of jaws, sharpness and correct ratchet function", "Only the expiry date of the tray wrap"]'::jsonb, 2, '✔ Cleanliness, cracks (especially at the box lock), alignment of jaws, sharpness and correct ratchet function: Damaged instruments are removed and sent for repair; dirty instruments cannot be sterilised.

Why the other options are wrong:
✘ Only the colour of the handles: Not enough.
✘ Only the weight of the tray: Not enough.
✘ Only the expiry date of the tray wrap: Inspection includes the instruments themselves.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which instruments should be kept out of the ultrasonic cleaner?', '["Retractors", "Lensed instruments (telescopes) and powered equipment", "Stainless steel scissors", "Artery forceps"]'::jsonb, 1, '✔ Lensed instruments (telescopes) and powered equipment: Cavitation can damage lenses, seals and electrical parts. Follow the manufacturer''s instructions.

Why the other options are wrong:
✘ Stainless steel scissors: Can be cleaned ultrasonically.
✘ Artery forceps: Can be cleaned ultrasonically.
✘ Retractors: Can be cleaned ultrasonically.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Instrument milk (lubricant) is applied to instruments after cleaning to', '["Sterilise the instruments", "Make instruments sharper", "Lubricate hinges and box locks so they move freely and resist rust", "Remove blood stains"]'::jsonb, 2, '✔ Lubricate hinges and box locks so they move freely and resist rust: It must be water-soluble so steam can still reach the surfaces during sterilisation.

Why the other options are wrong:
✘ Sterilise the instruments: It does not sterilise.
✘ Remove blood stains: Cleaning removes blood.
✘ Make instruments sharper: It does not sharpen.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Rust-coloured staining on instruments after sterilisation is most often caused by', '["Opening the box locks before sterilisation", "Using sterile water to wipe instruments", "Residues from poor cleaning, chlorides (saline, bleach) or poor water quality, or contact with damaged rusting instruments", "Using instrument milk correctly"]'::jsonb, 2, '✔ Residues from poor cleaning, chlorides (saline, bleach) or poor water quality, or contact with damaged rusting instruments: Find and remove the cause and separate damaged instruments.

Why the other options are wrong:
✘ Using sterile water to wipe instruments: Sterile water is recommended.
✘ Opening the box locks before sterilisation: That is correct practice.
✘ Using instrument milk correctly: That prevents rust.'),
('PON 416 · General Surgery', 'A Maryland dissector is a laparoscopic instrument with', '["A cutting stapler head", "A camera at the tip", "Curved, fine jaws used for blunt dissection and grasping, often with diathermy", "A rib-spreading crank"]'::jsonb, 2, '✔ Curved, fine jaws used for blunt dissection and grasping, often with diathermy: It is used, for example, to dissect Calot''s triangle in laparoscopic cholecystectomy.

Why the other options are wrong:
✘ A camera at the tip: The laparoscope carries the camera.
✘ A cutting stapler head: Staplers are separate.
✘ A rib-spreading crank: A rib spreader is used in open thoracotomy.'),
('PON 416 · General Surgery', 'In laparoscopic surgery, a clip applier is used to', '["Remove specimens without a bag", "Insufflate CO₂", "Retract the liver", "Place clips across small vessels and ducts (e.g. cystic artery and duct) before they are divided"]'::jsonb, 3, '✔ Place clips across small vessels and ducts (e.g. cystic artery and duct) before they are divided: Clips must be counted and checked.

Why the other options are wrong:
✘ Insufflate CO₂: The insufflator and Veress needle are used.
✘ Retract the liver: A liver retractor is used.
✘ Remove specimens without a bag: A retrieval bag is used.'),
('PON 416 · General Surgery', 'Before using a laparoscope, the scrub nurse checks the camera image by', '["Turning off the light source until surgery ends", "White balancing and focusing the camera against a white swab, and defogging the lens", "Cleaning the lens with a dry abrasive pad", "Placing the scope in the ultrasonic cleaner first"]'::jsonb, 1, '✔ White balancing and focusing the camera against a white swab, and defogging the lens: This gives true colours and a clear view.

Why the other options are wrong:
✘ Cleaning the lens with a dry abrasive pad: Scratches the lens.
✘ Placing the scope in the ultrasonic cleaner first: Damages the lens.
✘ Turning off the light source until surgery ends: The light is needed to see.'),
('PON 416 · General Surgery', 'A light cable connected to a light source must never be left resting on the drapes with its end uncovered because', '["It makes the light dimmer", "It wastes battery power only", "The end becomes very hot and can burn the drapes or the patient", "It contaminates the light source"]'::jsonb, 2, '✔ The end becomes very hot and can burn the drapes or the patient: Turn the light source to standby or place the cable end safely when not attached to the scope.

Why the other options are wrong:
✘ It wastes battery power only: Light sources are mains-powered.
✘ It contaminates the light source: The main risk is burns and fire.
✘ It makes the light dimmer: The risk is heat.'),
('PON 416 · General Surgery', 'A triangular, fenestrated forceps used to grasp and hold haemorrhoids or tissue edges is the', '["Mixter forceps", "Pennington forceps", "Bulldog clamp", "Kocher forceps"]'::jsonb, 1, '✔ Pennington forceps: Its triangular, smooth jaws hold tissue with little trauma.

Why the other options are wrong:
✘ Kocher forceps: Toothed and traumatic.
✘ Bulldog clamp: Vascular clamp.
✘ Mixter forceps: Right-angled dissector.'),
('PON 416 · General Surgery', 'A thyroid tenaculum used to grasp and retract thyroid tissue during thyroidectomy is the', '["Doyen intestinal clamp", "Single-tooth cervical tenaculum", "Foerster sponge forceps", "Lahey tenaculum (thyroid traction forceps)"]'::jsonb, 3, '✔ Lahey tenaculum (thyroid traction forceps): Its sharp hooked prongs grip the gland firmly.

Why the other options are wrong:
✘ Single-tooth cervical tenaculum: Used on the cervix.
✘ Foerster sponge forceps: Hold sponges.
✘ Doyen intestinal clamp: Holds bowel.'),
('PON 423 · Cardiothoracic Surgery', 'A lung-holding forceps with triangular, smooth, fenestrated jaws that grasp lung tissue without tearing it is the', '["Gigli saw", "Kocher forceps", "Duval lung clamp", "Allis forceps"]'::jsonb, 2, '✔ Duval lung clamp: It holds and retracts lung lobes during thoracic surgery.

Why the other options are wrong:
✘ Kocher forceps: Toothed and traumatic.
✘ Allis forceps: Toothed; would tear lung tissue.
✘ Gigli saw: A bone saw.'),
('PON 423 · Cardiothoracic Surgery', 'A median sternotomy is performed using', '["Mayo scissors", "A Gigli saw only", "A powered sternal saw, followed by a sternal retractor", "A Kerrison rongeur"]'::jsonb, 2, '✔ A powered sternal saw, followed by a sternal retractor: The sternum is later closed with stainless steel sternal wires.

Why the other options are wrong:
✘ A Gigli saw only: Used mainly in craniotomy and amputation.
✘ Mayo scissors: Cannot cut bone.
✘ A Kerrison rongeur: Used in the spine.'),
('PON 423 · Cardiothoracic Surgery', 'Sternal wires after cardiac surgery are cut using', '["Wire cutters", "Metzenbaum scissors", "Iris scissors", "A No. 15 blade"]'::jsonb, 0, '✔ Wire cutters: Tissue scissors must never be used to cut wire, as it damages their blades.

Why the other options are wrong:
✘ Metzenbaum scissors: Damaged by wire.
✘ Iris scissors: Damaged by wire.
✘ A No. 15 blade: Cannot cut wire.'),
('PON 423 · Neurosurgery', 'Bayonet-shaped forceps used in neurosurgery and ENT, so that the surgeon''s hand does not block the view down a narrow opening, are', '["Mosquito forceps", "Kocher forceps", "Cushing (bayonet) forceps", "Foerster sponge forceps"]'::jsonb, 2, '✔ Cushing (bayonet) forceps: The offset handle keeps the hand out of the line of sight, for example through a microscope.

Why the other options are wrong:
✘ Kocher forceps: Straight toothed forceps.
✘ Mosquito forceps: Small haemostats.
✘ Foerster sponge forceps: Hold sponges.'),
('PON 423 · Neurosurgery', 'Plastic or metal clips applied to the scalp edges to control bleeding during craniotomy are', '["Towel clips", "Michel skin clips", "Bulldog clamps", "Raney scalp clips"]'::jsonb, 3, '✔ Raney scalp clips: They are applied with a special applier and must be counted and removed.

Why the other options are wrong:
✘ Michel skin clips: Used for skin closure.
✘ Bulldog clamps: Vascular clamps.
✘ Towel clips: Hold drapes.'),
('PON 423 · Neurosurgery', 'Bone wax is used in neurosurgery and orthopaedics to', '["Dissolve bone", "Lubricate drills", "Glue the skin closed", "Control bleeding from the cut surface of bone by sealing it mechanically"]'::jsonb, 3, '✔ Control bleeding from the cut surface of bone by sealing it mechanically: It is a sterile beeswax mixture; small amounts are used because it can delay bone healing and act as a focus for infection.

Why the other options are wrong:
✘ Dissolve bone: It does not dissolve bone.
✘ Glue the skin closed: Skin adhesives are different.
✘ Lubricate drills: Not its use.'),
('PON 417 · Trauma & Orthopaedics', 'A spoon-shaped instrument with sharp edges used to scrape bone or remove infected or dead tissue is the', '["Periosteal elevator", "Osteotome", "Hohmann retractor", "Bone curette (Volkmann spoon)"]'::jsonb, 3, '✔ Bone curette (Volkmann spoon): It is used in osteomyelitis, bone cysts and debridement.

Why the other options are wrong:
✘ Osteotome: Used to cut bone with a mallet.
✘ Hohmann retractor: Retracts tissue around bone.
✘ Periosteal elevator: Strips periosteum.'),
('PON 417 · Trauma & Orthopaedics', 'Before a screw is placed in cortical bone, the nurse passes the drill, then the depth gauge, then often the tap. The depth gauge is used to', '["Cut threads in the bone", "Measure the length of the drill hole so that a screw of the correct length is chosen", "Remove broken screws", "Hold the plate on the bone"]'::jsonb, 1, '✔ Measure the length of the drill hole so that a screw of the correct length is chosen: Too long a screw can injure soft tissue; too short will not hold.

Why the other options are wrong:
✘ Cut threads in the bone: That is the tap.
✘ Remove broken screws: Extraction sets are used.
✘ Hold the plate on the bone: Plate-holding or bone-holding forceps are used.'),
('PON 417 · Trauma & Orthopaedics', 'A heavy instrument with long handles and sharp jaws used to cut through bone, for example ribs or in amputation, is the', '["Liston bone cutter", "Penfield dissector", "Mosquito forceps", "Iris scissors"]'::jsonb, 0, '✔ Liston bone cutter: It cuts bone with a powerful shearing action.

Why the other options are wrong:
✘ Iris scissors: Fine and delicate.
✘ Penfield dissector: Blunt neurosurgical dissector.
✘ Mosquito forceps: Small haemostat.'),
('PON 417 · Trauma & Orthopaedics', 'A mallet in orthopaedic theatre is used to', '["Drive osteotomes, chisels, gouges and impactors", "Cut sutures", "Retract muscles", "Measure bone density"]'::jsonb, 0, '✔ Drive osteotomes, chisels, gouges and impactors: Eye protection is advised because bone fragments can fly.

Why the other options are wrong:
✘ Measure bone density: Not its use.
✘ Retract muscles: Retractors are used.
✘ Cut sutures: Scissors are used.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Before dilating the cervix in a D&C, a malleable, graduated metal rod is passed to measure the depth and direction of the uterine cavity. This is the', '["Hegar dilator", "Sims speculum", "Uterine sound", "Van Buren sound"]'::jsonb, 2, '✔ Uterine sound: It reduces the risk of perforation by showing the direction of the uterus.

Why the other options are wrong:
✘ Hegar dilator: Dilates the cervix.
✘ Van Buren sound: Dilates the urethra.
✘ Sims speculum: Exposes the vagina.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A sharp or blunt curette used in gynaecology is mainly for', '["Removing tissue from the lining of the uterus (curettage), e.g. for retained products or biopsy", "Retracting the bladder", "Dilating the cervix", "Cutting the umbilical cord"]'::jsonb, 0, '✔ Removing tissue from the lining of the uterus (curettage), e.g. for retained products or biopsy: Blunt curettes are often used in the pregnant uterus to reduce perforation risk.

Why the other options are wrong:
✘ Cutting the umbilical cord: Cord scissors are used.
✘ Dilating the cervix: Dilators are used.
✘ Retracting the bladder: A bladder retractor is used.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Obstetric forceps such as Neville-Barnes or Wrigley''s forceps are used to', '["Assist delivery of the baby''s head in the second stage of labour", "Remove the placenta from the abdomen", "Hold the cervix for IUD insertion", "Clamp the umbilical cord"]'::jsonb, 0, '✔ Assist delivery of the baby''s head in the second stage of labour: Wrigley''s are short forceps for a low head (e.g. at caesarean or outlet delivery).

Why the other options are wrong:
✘ Clamp the umbilical cord: Cord clamps are used.
✘ Hold the cervix for IUD insertion: A tenaculum is used.
✘ Remove the placenta from the abdomen: Not their use.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A thin, flat instrument used to elevate the mucoperichondrium during septoplasty is the', '["Deaver retractor", "Freer elevator", "Hegar dilator", "Gigli saw"]'::jsonb, 1, '✔ Freer elevator: It has a sharp and a blunt end for fine elevation in nasal surgery.

Why the other options are wrong:
✘ Gigli saw: Cuts bone.
✘ Hegar dilator: Dilates the cervix.
✘ Deaver retractor: Abdominal retractor.'),
('PON 417 · Ophthalmic Surgery', 'Very fine, spring-action scissors used for delicate tissue in eye surgery are', '["Lister bandage scissors", "Liston bone cutters", "Westcott (or Vannas) scissors", "Mayo scissors"]'::jsonb, 2, '✔ Westcott (or Vannas) scissors: They are opened by squeezing the spring handles and cut very fine tissue such as conjunctiva.

Why the other options are wrong:
✘ Mayo scissors: Too heavy.
✘ Lister bandage scissors: For dressings.
✘ Liston bone cutters: Cut bone.'),
('PON 423 · Urology', 'A cystoscope is used to', '["Look inside the stomach", "Cut bone", "Measure bladder pressure only", "Look inside the urethra and bladder and allow biopsies, stone removal or stent insertion"]'::jsonb, 3, '✔ Look inside the urethra and bladder and allow biopsies, stone removal or stent insertion: It is a lensed instrument and must not be placed in an ultrasonic cleaner.

Why the other options are wrong:
✘ Look inside the stomach: A gastroscope is used.
✘ Measure bladder pressure only: Urodynamics are used.
✘ Cut bone: Not its use.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Surgical Instrumentation Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );

select count(*) as periop_instrument_questions
  from public.questions
 where programme = 'periop' and source = 'Surgical Instrumentation Notes (Dec 2026)';

commit;
