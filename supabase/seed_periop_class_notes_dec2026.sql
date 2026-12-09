-- Perioperative Nursing: practice questions written from the class notes sent on 9 Dec 2026
-- (270 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- It also adds 11 Study Notes cards.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative app sees these.
--   GSO 410 · Occupational Health & Ergonomics: 14
--   PON 413 · Principles & Practice of Perioperative Nursing: 8
--   PON 415 · Otorhinolaryngology (ENT): 71
--   PON 417 · Maxillofacial Surgery: 12
--   PON 417 · Ophthalmic Surgery: 12
--   PON 417 · Trauma & Orthopaedics: 22
--   PON 421 · Obstetric & Gynaecological Surgery: 83
--   PON 423 · Neurosurgery: 22
--   PON 423 · Paediatric Surgery: 26
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 415 · Otorhinolaryngology (ENT)', 'Otorhinolaryngology is the specialty that deals with the:', '["Ear, nose and throat", "Eye, ear and teeth", "Ear, skin and hair", "Nose, lungs and oesophagus"]'::jsonb, 0, '✔ Ear, nose and throat: "Oto" means ear, "rhino" means nose and "laryngo" refers to the larynx (throat), so the word itself spells out ear, nose and throat. The specialty also covers related head and neck structures.

Why the other options are wrong:
✘ Eye, ear and teeth: The eye is ophthalmology and the teeth are dental/maxillofacial surgery; neither is part of the word otorhinolaryngology.
✘ Nose, lungs and oesophagus: The lungs belong to respiratory/thoracic medicine. The oesophagus is examined in ENT theatre (oesophagoscopy) but it is not what the name means.
✘ Ear, skin and hair: Skin and hair belong to dermatology; only the ear is correct here.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Hearing is often called the "watchdog of the senses" because it is:', '["The last sense to go when falling asleep and the first to return on waking", "The only sense that works during general anaesthesia", "The sense with the most nerve endings in the body", "The first sense to develop after birth"]'::jsonb, 0, '✔ The last sense to go when falling asleep and the first to return on waking: The notes describe hearing as the sense that stays "on guard" longest, which is why we talk to patients during induction and recovery as hearing persists and returns early.

Why the other options are wrong:
✘ The only sense that works during general anaesthesia: No sense works normally under adequate general anaesthesia; the point is that hearing fades last and returns first.
✘ The sense with the most nerve endings in the body: Touch (skin) has far more receptors; the nickname is about timing, not the number of nerve endings.
✘ The first sense to develop after birth: The nickname refers to falling asleep and waking, not to development after birth.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The tympanic membrane has three layers. Its middle layer is:', '["Cartilage, giving it shape", "Fibrous, giving strength and support", "Mucous membrane continuous with the middle ear", "Muscle, allowing it to contract"]'::jsonb, 1, '✔ Fibrous, giving strength and support: The eardrum has an outer squamous (skin) layer continuous with the canal skin, a middle fibrous layer for strength, and an inner mucous layer continuous with the middle-ear lining.

Why the other options are wrong:
✘ Cartilage, giving it shape: There is no cartilage layer in the eardrum; cartilage forms the outer part of the auricle and canal.
✘ Muscle, allowing it to contract: The eardrum has no muscle layer; small muscles (tensor tympani, stapedius) act on the ossicles, not as a layer of the drum.
✘ Mucous membrane continuous with the middle ear: This is the innermost (medial) layer, not the middle one.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Cerumen (ear wax) protects the external auditory canal mainly because it:', '["Is made by the inner ear to cushion the cochlea", "Traps foreign material and its mildly acidic pH reduces bacteria", "Equalises pressure between the middle ear and throat", "Produces sound waves that reach the eardrum"]'::jsonb, 1, '✔ Traps foreign material and its mildly acidic pH reduces bacteria: Cerumen is secreted in the outer third of the canal; it lubricates, traps dust and debris and its slight acidity discourages bacterial growth.

Why the other options are wrong:
✘ Produces sound waves that reach the eardrum: Wax does not produce sound; it can actually block sound if impacted.
✘ Equalises pressure between the middle ear and throat: Pressure equalisation is the job of the Eustachian tube, not cerumen.
✘ Is made by the inner ear to cushion the cochlea: Cerumen is made by glands in the outer canal; the inner ear contains fluids (endolymph and perilymph), not wax.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The Eustachian tube connects the middle ear to the:', '["Cochlea", "Mastoid antrum", "Nasopharynx (throat)", "External auditory canal"]'::jsonb, 2, '✔ Nasopharynx (throat): Air flows from the nasopharynx through the Eustachian tube into the middle ear, keeping middle-ear pressure equal to outside pressure so the eardrum can vibrate properly.

Why the other options are wrong:
✘ External auditory canal: The external canal is separated from the middle ear by the eardrum; there is no tube between them.
✘ Mastoid antrum: The middle ear (epitympanum) communicates with the mastoid air cells through the mastoid antrum, but that is not the Eustachian tube.
✘ Cochlea: The cochlea is in the inner ear and is fluid filled; it connects to the middle ear only through the oval and round windows.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The adult external auditory canal is approximately:', '["5 cm long and funnel-shaped", "2.5 cm long and S-shaped", "10 cm long and spiral", "1 cm long and straight"]'::jsonb, 1, '✔ 2.5 cm long and S-shaped: The notes describe an S-shaped canal of about 2.5 cm in adults, which is why the pinna is pulled up and back in adults to straighten it for examination.

Why the other options are wrong:
✘ 1 cm long and straight: It is longer than 1 cm and curved, not straight.
✘ 5 cm long and funnel-shaped: 5 cm is double the normal length.
✘ 10 cm long and spiral: A spiral (snail) shape describes the cochlea, not the canal.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The surface landmark for the mastoid antrum used during mastoid surgery is:', '["Calot''s triangle", "Macewen''s triangle", "Hesselbach''s triangle", "Triangle of Koch"]'::jsonb, 1, '✔ Macewen''s triangle: Macewen''s (suprameatal) triangle is bounded by the posterosuperior meatal wall in front, the supramastoid crest above and a tangent from the back of the canal behind. The antrum lies about 1.5 cm deep to it.

Why the other options are wrong:
✘ Calot''s triangle: Calot''s triangle is in the abdomen (gallbladder surgery), containing the cystic artery.
✘ Hesselbach''s triangle: Hesselbach''s triangle is in the groin and relates to direct inguinal hernias.
✘ Triangle of Koch: The triangle of Koch is in the right atrium of the heart (site of the AV node).'),
('PON 415 · Otorhinolaryngology (ENT)', 'A simple (cortical) mastoidectomy removes the diseased mastoid air cells but:', '["Leaves the middle ear untouched, so hearing is preserved", "Removes the eardrum and all the ossicles", "Is done mainly for cholesteatoma in the middle ear", "Always causes permanent conductive deafness"]'::jsonb, 0, '✔ Leaves the middle ear untouched, so hearing is preserved: In simple mastoidectomy only the mastoid cells are cleared; the eardrum and ossicles are not disturbed, so hearing is not affected.

Why the other options are wrong:
✘ Removes the eardrum and all the ossicles: Removal of the drum and ossicles (except the stapes footplate) is radical mastoidectomy.
✘ Always causes permanent conductive deafness: Conductive deafness is a known result of radical mastoidectomy, not simple mastoidectomy.
✘ Is done mainly for cholesteatoma in the middle ear: Cholesteatoma in the middle ear and mastoid is a contraindication to simple mastoidectomy; it needs radical or modified radical surgery.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Which of the following is a CONTRAINDICATION to simple mastoidectomy?', '["Cholesteatoma in the middle ear and mastoid", "Approach for cochlear implant", "Acute coalescent mastoiditis not responding to treatment", "Refractory secretory otitis media"]'::jsonb, 0, '✔ Cholesteatoma in the middle ear and mastoid: Cholesteatoma involves the middle ear, so a simple operation that leaves the middle ear alone would leave disease behind; a radical or modified radical operation is needed.

Why the other options are wrong:
✘ Acute coalescent mastoiditis not responding to treatment: This is an indication for simple mastoidectomy.
✘ Approach for cochlear implant: The mastoid route is used as an approach for cochlear implants, so this is an indication.
✘ Refractory secretory otitis media: Refractory secretory otitis media is listed among the indications.'),
('PON 415 · Otorhinolaryngology (ENT)', 'During mastoidectomy the sinus plate is injured and venous bleeding starts. The usual first measure is:', '["Increasing the blood pressure to flush the sinus", "Immediate ligation of the carotid artery", "Gelfoam (gelatin sponge) held under pressure for a few minutes", "Pouring hydrogen peroxide into the cavity"]'::jsonb, 2, '✔ Gelfoam (gelatin sponge) held under pressure for a few minutes: Bleeding from the sigmoid sinus plate is venous and low pressure, so a gelatin sponge pressed on it for a few minutes usually controls it. The scrub nurse should have gelfoam ready.

Why the other options are wrong:
✘ Immediate ligation of the carotid artery: The sinus bleeding is venous; carotid ligation is not used for this.
✘ Pouring hydrogen peroxide into the cavity: Peroxide is not a haemostatic for a torn venous sinus and may cause air/foam to enter the vessel.
✘ Increasing the blood pressure to flush the sinus: Raising blood pressure would increase bleeding, not stop it.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The tegmen (dural) plate is breached during mastoid surgery and CSF leaks. Management includes:', '["Nothing, as CSF leaks never cause problems", "Packing with gelfoam, raising the head, drugs to lower CSF pressure and antibiotics", "Immediate removal of all packing to let the CSF drain", "Lying the patient head-down to keep CSF inside"]'::jsonb, 1, '✔ Packing with gelfoam, raising the head, drugs to lower CSF pressure and antibiotics: A dural plate breach lets CSF escape; packing it, nursing head-up and reducing CSF pressure help it seal, and antibiotics protect against meningitis.

Why the other options are wrong:
✘ Lying the patient head-down to keep CSF inside: Head-down raises CSF pressure and makes the leak worse.
✘ Nothing, as CSF leaks never cause problems: CSF leak can lead to meningitis, so it must be treated.
✘ Immediate removal of all packing to let the CSF drain: Removing packing would encourage the leak; the aim is to seal it.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Facial nerve palsy noticed IMMEDIATELY after mastoid surgery usually requires:', '["Steroids alone and review in 6 months", "Only reassurance, as it always recovers within an hour", "Removal of the ear canal skin", "Urgent facial nerve decompression/exploration"]'::jsonb, 3, '✔ Urgent facial nerve decompression/exploration: Paralysis present as soon as the patient wakes suggests direct injury to the nerve during surgery, so it needs urgent exploration. Palsy that appears 24 to 48 hours later is usually oedema and is treated with steroids and antibiotics.

Why the other options are wrong:
✘ Only reassurance, as it always recovers within an hour: Immediate palsy suggests a real injury and is not simply reassured.
✘ Steroids alone and review in 6 months: Steroids are used for delayed palsy from oedema, not immediate palsy from suspected injury.
✘ Removal of the ear canal skin: This would not help the nerve and is not a treatment.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Radical mastoidectomy converts the mastoid, middle ear and external canal into one cavity and removes all ossicles EXCEPT:', '["The malleus", "The whole stapes including the footplate", "The footplate of the stapes", "The incus"]'::jsonb, 2, '✔ The footplate of the stapes: The stapes footplate sits in the oval window of the inner ear; removing it would open the inner ear and risk total deafness and vertigo, so it is left.

Why the other options are wrong:
✘ The malleus: The malleus is removed with the other diseased ossicles.
✘ The incus: The incus is removed in radical mastoidectomy.
✘ The whole stapes including the footplate: The footplate is deliberately preserved.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Which is a recognised LATE problem after radical mastoidectomy?', '["It can never cause meningitis", "The eardrum grows back with full hearing", "The patient needs repeated visits to clean the mastoid cavity", "Hearing always improves to normal"]'::jsonb, 2, '✔ The patient needs repeated visits to clean the mastoid cavity: The open cavity collects wax and debris, so the patient must return repeatedly for cleaning; conductive deafness can also increase because the drum and ossicles are removed.

Why the other options are wrong:
✘ Hearing always improves to normal: Hearing usually worsens because the drum and ossicles are removed.
✘ The eardrum grows back with full hearing: The drum is removed and does not regrow to restore the mechanism.
✘ It can never cause meningitis: Meningitis and dural injury are listed complications.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Modified radical mastoidectomy differs from radical mastoidectomy in that:', '["The hearing mechanism is preserved or reconstructed while still removing the disease", "It removes the cochlea", "It leaves all the disease behind", "It is done only under local anaesthesia"]'::jsonb, 0, '✔ The hearing mechanism is preserved or reconstructed while still removing the disease: The modified operation removes disease completely but keeps or rebuilds the drum and ossicles, so hearing is better than after a radical operation.

Why the other options are wrong:
✘ It is done only under local anaesthesia: General anaesthesia is preferred for modified radical mastoidectomy.
✘ It leaves all the disease behind: Disease removal is not compromised; only the hearing structures are preserved.
✘ It removes the cochlea: The cochlea is never removed in either operation.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Position for mastoid surgery is supine with:', '["Lithotomy with legs in stirrups", "The head turned so the operative ear faces up, on a headrest, with the other ear padded", "Sitting upright at 90 degrees", "Prone with the face in a horseshoe rest"]'::jsonb, 1, '✔ The head turned so the operative ear faces up, on a headrest, with the other ear padded: The affected ear is uppermost; the dependent ear is padded to prevent pressure injury, and the surgeon sits at the head.

Why the other options are wrong:
✘ Prone with the face in a horseshoe rest: Prone is used for posterior spine and some neurosurgery, not routine mastoid surgery.
✘ Lithotomy with legs in stirrups: Lithotomy is for perineal, vaginal and urological surgery.
✘ Sitting upright at 90 degrees: The sitting position is not routine for mastoidectomy.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Myringotomy is:', '["An incision into the tympanic membrane to drain fluid", "Removal of diseased mastoid air cells", "Reconstruction of the ossicular chain", "Repair of a perforated eardrum"]'::jsonb, 0, '✔ An incision into the tympanic membrane to drain fluid: Myringotomy opens the eardrum (usually the posteroinferior part) to drain pus or fluid; a grommet (ventilation tube) may be placed.

Why the other options are wrong:
✘ Removal of diseased mastoid air cells: That is mastoidectomy.
✘ Repair of a perforated eardrum: Repair of the drum alone is myringoplasty.
✘ Reconstruction of the ossicular chain: That is ossiculoplasty.'),
('PON 415 · Otorhinolaryngology (ENT)', 'In myringotomy, the incision is usually made in the:', '["Through the bony canal wall", "Posteroinferior part of the eardrum", "Pars flaccida at the top", "Posterosuperior part, over the ossicles"]'::jsonb, 1, '✔ Posteroinferior part of the eardrum: The posteroinferior quadrant is away from the ossicles and the chorda tympani region above, so incision there is safest for draining fluid.

Why the other options are wrong:
✘ Posterosuperior part, over the ossicles: The posterosuperior part lies over the incus and stapes, which could be injured.
✘ Pars flaccida at the top: This area is associated with attic disease and is not the routine site.
✘ Through the bony canal wall: The incision is in the drum, not through bone.'),
('PON 415 · Otorhinolaryngology (ENT)', 'An instrument specific to myringotomy is:', '["Mastoid gouge and hammer", "Grommet holding forceps", "Boyle-Davis mouth gag", "Luc''s forceps"]'::jsonb, 1, '✔ Grommet holding forceps: After the drum is incised, a grommet (ventilation tube) may be inserted with fine grommet forceps; an ear speculum, myringotomy knife and suction are also used.

Why the other options are wrong:
✘ Boyle-Davis mouth gag: The mouth gag is for tonsillectomy and adenoidectomy.
✘ Mastoid gouge and hammer: These are used in mastoidectomy to remove bone.
✘ Luc''s forceps: Luc''s forceps are nasal forceps used in nasal and sinus surgery.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Match the ear operation: repair of the ossicular chain WITHOUT repairing the eardrum is called:', '["Ossiculoplasty", "Tympanomastoidectomy", "Myringotomy", "Myringoplasty"]'::jsonb, 0, '✔ Ossiculoplasty: Ossiculoplasty rebuilds the ossicles alone. Myringoplasty repairs the drum alone; tympanoplasty reconstructs the whole hearing mechanism.

Why the other options are wrong:
✘ Myringoplasty: Myringoplasty repairs only a perforation of the eardrum.
✘ Tympanomastoidectomy: This combines tympanoplasty with removal of mastoid disease.
✘ Myringotomy: Myringotomy is an incision in the drum for drainage, not a repair.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Tympanoplasty means:', '["Removal of the tonsils", "Reconstruction of the hearing mechanism (drum and/or ossicles)", "Removal of the mastoid air cells only", "Cutting the drum to drain pus"]'::jsonb, 1, '✔ Reconstruction of the hearing mechanism (drum and/or ossicles): Tympanoplasty restores the sound-conducting apparatus of the middle ear and may include grafting the drum and rebuilding the ossicles.

Why the other options are wrong:
✘ Cutting the drum to drain pus: That is myringotomy.
✘ Removal of the mastoid air cells only: That is simple mastoidectomy.
✘ Removal of the tonsils: That is tonsillectomy.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Submucous resection (SMR) of the nasal septum is indicated for:', '["A symptomatic deviated nasal septum causing blockage or recurrent sinusitis", "A child of 8 years with a mild deviation", "Acute upper respiratory tract infection", "An asymptomatic deviated septum found by chance"]'::jsonb, 0, '✔ A symptomatic deviated nasal septum causing blockage or recurrent sinusitis: SMR removes deviated cartilage and bone under the mucosa when the deviation causes symptoms such as nasal blockage, recurrent sinusitis, epistaxis or headache.

Why the other options are wrong:
✘ An asymptomatic deviated septum found by chance: An asymptomatic deviation is a contraindication; no operation is needed.
✘ A child of 8 years with a mild deviation: Age below 18 years is a contraindication for SMR (septoplasty is preferred in children).
✘ Acute upper respiratory tract infection: Acute URTI is a contraindication; surgery is delayed until it resolves.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Why is septoplasty preferred to SMR in children?', '["It removes more cartilage than SMR", "It is quicker and needs no anaesthesia", "It is more conservative and preserves septal cartilage needed for facial growth", "Children cannot have nasal packs"]'::jsonb, 2, '✔ It is more conservative and preserves septal cartilage needed for facial growth: Septoplasty respects the septal cartilage, which acts as a growth centre for the nose and midface; SMR removes more cartilage and is avoided under 18 years.

Why the other options are wrong:
✘ It is quicker and needs no anaesthesia: Septoplasty still needs anaesthesia and is not chosen for speed.
✘ It removes more cartilage than SMR: It removes less cartilage, not more.
✘ Children cannot have nasal packs: Nasal packs can be used in children; this is not the reason.'),
('PON 415 · Otorhinolaryngology (ENT)', 'After SMR, nasal packs are usually removed after about:', '["48 hours", "2 weeks", "They are never removed", "2 hours"]'::jsonb, 0, '✔ 48 hours: The notes state packs are removed after 48 hours; the patient avoids forceful nose blowing, straining and vigorous exercise.

Why the other options are wrong:
✘ 2 hours: Packs left only 2 hours would not control oozing from the raised flaps.
✘ 2 weeks: Leaving packs for 2 weeks greatly increases infection and toxic shock risk.
✘ They are never removed: Nasal packs are always removed.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A complication of SMR caused by injury to the mucoperichondrial flaps is:', '["Hypothyroidism", "Septal perforation", "Facial nerve palsy", "Conductive deafness from ossicle damage"]'::jsonb, 1, '✔ Septal perforation: If both flaps are torn opposite each other, a hole can form in the septum. Septal haematoma and abscess are other complications.

Why the other options are wrong:
✘ Facial nerve palsy: The facial nerve is not in the field of septal surgery.
✘ Conductive deafness from ossicle damage: The ossicles are in the ear, not the nose.
✘ Hypothyroidism: The thyroid is unrelated to septal surgery.'),
('PON 415 · Otorhinolaryngology (ENT)', 'CSF rhinorrhoea after nasal surgery suggests injury to the:', '["Maxillary sinus wall", "Inferior turbinate", "Cribriform plate", "Hard palate"]'::jsonb, 2, '✔ Cribriform plate: The cribriform plate of the ethmoid forms the roof of the nose; breaching it lets CSF leak from the anterior cranial fossa into the nose.

Why the other options are wrong:
✘ Inferior turbinate: The inferior turbinate is on the lateral nasal wall and does not border the brain.
✘ Hard palate: The hard palate is the floor of the nose; injury causes an oronasal problem, not CSF leak.
✘ Maxillary sinus wall: The maxillary sinus does not border the cranial cavity.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The Caldwell-Luc operation opens the maxillary antrum through its:', '["Roof through the orbit", "Posterior wall through the neck", "Medial wall only through the nostril", "Anterior wall (via the mouth under the upper lip)"]'::jsonb, 3, '✔ Anterior wall (via the mouth under the upper lip): The surgeon opens the anterior wall of the maxillary sinus through a sublabial incision, removes the disease and creates an antrostomy for drainage. It is also called radical antrostomy.

Why the other options are wrong:
✘ Roof through the orbit: The orbital floor is the sinus roof; entering it would endanger the eye.
✘ Medial wall only through the nostril: That describes intranasal antrostomy, not Caldwell-Luc.
✘ Posterior wall through the neck: The posterior wall faces the pterygopalatine fossa and is not opened through the neck.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Caldwell-Luc operation is contraindicated in young children because:', '["Children never get maxillary sinusitis", "Children cannot have general anaesthesia", "The secondary (permanent) teeth have not yet erupted and could be damaged", "Children have no maxillary sinus at all"]'::jsonb, 2, '✔ The secondary (permanent) teeth have not yet erupted and could be damaged: Unerupted permanent tooth buds lie in the maxilla, so opening the anterior wall risks injuring them.

Why the other options are wrong:
✘ Children have no maxillary sinus at all: The sinus is small in children but present; the problem is the developing teeth.
✘ Children cannot have general anaesthesia: Children routinely have general anaesthesia.
✘ Children never get maxillary sinusitis: Children can get sinusitis.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Numbness of the cheek after a Caldwell-Luc operation is due to injury of the:', '["Facial nerve", "Hypoglossal nerve", "Infraorbital nerve", "Recurrent laryngeal nerve"]'::jsonb, 2, '✔ Infraorbital nerve: The infraorbital nerve runs in the roof/anterior wall of the maxillary sinus and supplies the cheek and upper lip; stretching or injury gives infraorbital paraesthesia.

Why the other options are wrong:
✘ Facial nerve: The facial nerve is motor to the face; injury would cause weakness, not numbness.
✘ Hypoglossal nerve: The hypoglossal nerve moves the tongue.
✘ Recurrent laryngeal nerve: The recurrent laryngeal nerve supplies the larynx.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The local anaesthetic commonly infiltrated for Caldwell-Luc under local anaesthesia is:', '["20% lipid emulsion", "Plain sterile water", "2% lignocaine (xylocaine) with adrenaline", "Bupivacaine 0.5% with heavy dextrose"]'::jsonb, 2, '✔ 2% lignocaine (xylocaine) with adrenaline: Adrenaline causes vasoconstriction, which reduces bleeding and prolongs the anaesthetic effect; lignocaine provides the block.

Why the other options are wrong:
✘ Plain sterile water: Water has no anaesthetic effect and causes pain when injected.
✘ 20% lipid emulsion: Lipid emulsion treats local anaesthetic toxicity; it is not an anaesthetic.
✘ Bupivacaine 0.5% with heavy dextrose: Heavy bupivacaine is for spinal anaesthesia, not tissue infiltration in the face.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Functional endoscopic sinus surgery (FESS) works mainly by:', '["Removing all the sinus mucosa", "Opening the skull to reach the sinuses", "Removing obstruction at the sinus openings (ostiomeatal complex) to restore mucociliary drainage", "Packing the sinuses permanently"]'::jsonb, 2, '✔ Removing obstruction at the sinus openings (ostiomeatal complex) to restore mucociliary drainage: FESS opens the natural drainage pathways so mucus can clear, treating chronic sinusitis while preserving healthy mucosa.

Why the other options are wrong:
✘ Removing all the sinus mucosa: FESS preserves mucosa; stripping it all is not functional surgery.
✘ Opening the skull to reach the sinuses: FESS is done through the nose with endoscopes; no craniotomy.
✘ Packing the sinuses permanently: Permanent packing would block drainage.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Which is a serious complication specific to FESS because of the nearby anatomy?', '["Hypocalcaemia from parathyroid removal", "Facial nerve palsy from parotid injury", "Orbital injury or optic nerve injury", "Pneumothorax"]'::jsonb, 2, '✔ Orbital injury or optic nerve injury: The ethmoid sinuses are separated from the orbit by thin bone (lamina papyracea), so orbital haematoma or optic nerve injury can occur; internal carotid injury is also possible.

Why the other options are wrong:
✘ Facial nerve palsy from parotid injury: The parotid gland is not in the operative field.
✘ Pneumothorax: The chest is not involved in FESS.
✘ Hypocalcaemia from parathyroid removal: Parathyroids are in the neck, not the nose.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Aggressive fungal sinus infection such as mucormycosis usually requires:', '["Simple polypectomy", "Only nasal saline drops", "An external (open) surgical approach rather than FESS", "Myringotomy"]'::jsonb, 2, '✔ An external (open) surgical approach rather than FESS: The notes list aggressive fungal infection as a contraindication to FESS; extensive necrotic tissue needs wide external debridement.

Why the other options are wrong:
✘ Only nasal saline drops: Mucormycosis is life threatening and needs surgery plus antifungals.
✘ Simple polypectomy: Polypectomy does not clear invasive fungal disease.
✘ Myringotomy: Myringotomy is an ear procedure.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Adenoidectomy is contraindicated in a child with:', '["Cleft palate or short palate", "Obstructive sleep apnoea from adenoids", "Enlarged adenoids with mouth breathing", "Secretory otitis media"]'::jsonb, 0, '✔ Cleft palate or short palate: The adenoid pad helps close the nasopharynx during speech in a child with a short or cleft palate; removing it can cause nasal speech and regurgitation (velopharyngeal insufficiency).

Why the other options are wrong:
✘ Enlarged adenoids with mouth breathing: This is a main indication for adenoidectomy.
✘ Secretory otitis media: This is an indication.
✘ Obstructive sleep apnoea from adenoids: Sleep apnoea from enlarged adenoids is an indication.'),
('PON 415 · Otorhinolaryngology (ENT)', '"Adenoid facies" describes a child with:', '["Round face from steroid use", "Long face and open mouth from chronic mouth breathing", "Drooping of one side of the face", "Bulging eyes"]'::jsonb, 1, '✔ Long face and open mouth from chronic mouth breathing: Large adenoids block the nasal airway, so the child breathes through the mouth, giving the long-face, open-mouth appearance.

Why the other options are wrong:
✘ Round face from steroid use: A round face from steroids is Cushingoid, not adenoid facies.
✘ Drooping of one side of the face: One-sided droop suggests facial nerve palsy.
✘ Bulging eyes: Bulging eyes suggest thyroid eye disease.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The instrument used to remove adenoids is the:', '["Thudichum''s speculum", "Myringotomy knife", "Mastoid gouge", "St Clair-Thompson adenoid curette"]'::jsonb, 3, '✔ St Clair-Thompson adenoid curette: The adenoid curette (with or without guard) scrapes the adenoid tissue from the nasopharynx with the mouth held open by a Boyle-Davis gag.

Why the other options are wrong:
✘ Myringotomy knife: That is for incising the eardrum.
✘ Mastoid gouge: That is for removing mastoid bone.
✘ Thudichum''s speculum: That is a nasal speculum used to look inside the nostril.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Adenoidectomy is often called a "blind" procedure, which explains why a common complication is:', '["Septal perforation", "Facial nerve palsy", "Pneumothorax", "Incomplete removal of adenoid tissue"]'::jsonb, 3, '✔ Incomplete removal of adenoid tissue: The curette is used without direct vision, so some tissue may be left; this can cause reactionary bleeding and recurrence.

Why the other options are wrong:
✘ Facial nerve palsy: The facial nerve is not near the nasopharynx.
✘ Pneumothorax: The chest is not involved.
✘ Septal perforation: The septum is not operated on.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Tonsillectomy is generally AVOIDED in children under 5 years because:', '["Tonsillectomy can only be done under local anaesthesia in children", "Children under 5 cannot bleed", "The tonsils do not exist before age 5", "The tonsils have an important immune function at that age"]'::jsonb, 3, '✔ The tonsils have an important immune function at that age: Under about 5 years the tonsils play an active role in immunity, so routine removal is avoided unless there is a strong indication.

Why the other options are wrong:
✘ Children under 5 cannot bleed: Children can bleed, and bleeding is the main risk.
✘ The tonsils do not exist before age 5: The tonsils are present from early life.
✘ Tonsillectomy can only be done under local anaesthesia in children: Children have tonsillectomy under general anaesthesia.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Which of the following is a CONTRAINDICATION to tonsillectomy?', '["Acute tonsillitis at the time of surgery", "More than 4 attacks of tonsillitis a year", "Sleep apnoea due to enlarged tonsils", "Peritonsillar foreign body that cannot be removed"]'::jsonb, 0, '✔ Acute tonsillitis at the time of surgery: The tissue is inflamed and very vascular during an acute attack, increasing bleeding; surgery is deferred until 2 to 3 weeks after the infection settles.

Why the other options are wrong:
✘ More than 4 attacks of tonsillitis a year: Recurrent attacks are a classic indication.
✘ Sleep apnoea due to enlarged tonsils: This is an indication.
✘ Peritonsillar foreign body that cannot be removed: A tonsil foreign body that cannot be removed otherwise is an indication.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The "Rose position" used for tonsillectomy is:', '["Lateral with knees bent", "Sitting with the head flexed forward", "Supine with the neck extended by a sandbag under the shoulders", "Prone with head turned"]'::jsonb, 2, '✔ Supine with the neck extended by a sandbag under the shoulders: Extending the neck brings the oropharynx into view and lets blood pool in the nasopharynx rather than run into the larynx.

Why the other options are wrong:
✘ Lateral with knees bent: The lateral (tonsillar) position is used AFTER surgery for recovery.
✘ Prone with head turned: Prone gives no access to the mouth.
✘ Sitting with the head flexed forward: Flexion closes the view of the oropharynx.'),
('PON 415 · Otorhinolaryngology (ENT)', 'After tonsillectomy, the patient is nursed in the tonsillar (lateral, head-low) position because it:', '["Reduces pain in the throat", "Keeps the patient awake", "Lets blood and secretions drain out of the mouth instead of being aspirated", "Increases venous return to stop bleeding"]'::jsonb, 2, '✔ Lets blood and secretions drain out of the mouth instead of being aspirated: With the head low and turned to the side, blood runs out of the mouth; this protects the airway while the patient recovers from anaesthesia.

Why the other options are wrong:
✘ Increases venous return to stop bleeding: Positioning does not stop bleeding; it protects the airway.
✘ Keeps the patient awake: Position does not keep the patient awake.
✘ Reduces pain in the throat: The purpose is airway protection, not pain relief.'),
('PON 415 · Otorhinolaryngology (ENT)', 'After tonsillectomy, which sign most suggests hidden bleeding?', '["Crying for the parent", "Asking for ice cream", "Frequent swallowing with a rising pulse", "Falling pulse and warm dry skin"]'::jsonb, 2, '✔ Frequent swallowing with a rising pulse: The child may swallow the blood, so repeated swallowing and a rising pulse are early signs of haemorrhage even when no blood is seen.

Why the other options are wrong:
✘ Falling pulse and warm dry skin: A falling pulse does not suggest bleeding.
✘ Crying for the parent: Distress is common and not specific to bleeding.
✘ Asking for ice cream: Cold foods are allowed and encouraged early after tonsillectomy.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Reactionary haemorrhage after tonsillectomy occurs within 24 to 48 hours. A recognised cause is:', '["Infection of the tonsil bed 7 to 10 days later", "Eating ice cream", "Wearing off of adrenaline with a post-operative rise in blood pressure", "Cutting an artery during surgery"]'::jsonb, 2, '✔ Wearing off of adrenaline with a post-operative rise in blood pressure: When the vasoconstrictor wears off and BP rises, vessels that were not bleeding at the end of surgery may open; a slipped ligature is another cause.

Why the other options are wrong:
✘ Infection of the tonsil bed 7 to 10 days later: That causes SECONDARY haemorrhage, which occurs around day 5 to 10.
✘ Cutting an artery during surgery: Bleeding during surgery is PRIMARY haemorrhage.
✘ Eating ice cream: Cold foods do not cause bleeding; they reduce discomfort.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Diet advice for the first 48 hours after tonsillectomy is:', '["Fizzy soft drinks only", "Hot spicy pepper soup", "Nothing at all for 7 days", "Cold items such as ice cream, cold drinks without fizz"]'::jsonb, 3, '✔ Cold items such as ice cream, cold drinks without fizz: Cold soothes the throat and causes local vasoconstriction; fizzy drinks and spicy foods irritate the raw tonsil bed. After 48 hours a lukewarm soft diet is started.

Why the other options are wrong:
✘ Hot spicy pepper soup: Hot and spicy foods irritate the wound and may increase bleeding.
✘ Nothing at all for 7 days: Early oral intake helps healing and prevents dehydration and secondary infection.
✘ Fizzy soft drinks only: Carbonated drinks sting the raw area.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The mouth gag used during tonsillectomy and adenoidectomy is the:', '["Thudichum''s speculum", "Graves bivalve speculum", "Mollison''s retractor", "Boyle-Davis (or McIvor) mouth gag"]'::jsonb, 3, '✔ Boyle-Davis (or McIvor) mouth gag: The gag holds the mouth open and the tongue blade presses the tongue down; it is supported on a Draffin bipod stand.

Why the other options are wrong:
✘ Mollison''s retractor: Mollison''s retractor is a self-retaining post-aural retractor for mastoid surgery.
✘ Thudichum''s speculum: That is a nasal speculum.
✘ Graves bivalve speculum: That is a vaginal speculum.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Tracheostomy is usually performed through the:', '["Thyroid cartilage", "First tracheal ring next to the cricoid", "Cricothyroid membrane as a long-term airway", "2nd to 4th tracheal rings, below the thyroid isthmus when possible"]'::jsonb, 3, '✔ 2nd to 4th tracheal rings, below the thyroid isthmus when possible: The notes describe the tracheal opening at about the 3rd ring; a low or mid tracheostomy below the isthmus is the most satisfactory site.

Why the other options are wrong:
✘ Thyroid cartilage: Incising the thyroid cartilage damages the larynx.
✘ First tracheal ring next to the cricoid: Using the first ring risks damaging the cricoid and causing subglottic stenosis.
✘ Cricothyroid membrane as a long-term airway: The cricothyroid membrane is for emergency cricothyroidotomy, not long-term tracheostomy.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A "low" tracheostomy (below the thyroid isthmus) is specially indicated in:', '["Laryngeal papillomatosis, to avoid seeding papillomas into the trachea", "Every emergency case regardless of cause", "Carcinoma of the larynx when laryngectomy is planned", "Tonsillectomy"]'::jsonb, 0, '✔ Laryngeal papillomatosis, to avoid seeding papillomas into the trachea: Papillomas caused by HPV may implant into a high stoma, so the opening is placed low and away from them.

Why the other options are wrong:
✘ Carcinoma of the larynx when laryngectomy is planned: A HIGH tracheostomy is used here so the stoma is removed with the larynx later.
✘ Every emergency case regardless of cause: In true emergencies the fastest safe airway is used; low placement is a specific choice.
✘ Tonsillectomy: Routine tonsillectomy needs no tracheostomy.'),
('PON 415 · Otorhinolaryngology (ENT)', '"Chemical tracheostomy" means:', '["Giving high-dose steroids to relieve airway obstruction from inflammatory oedema", "Making the tracheal opening with acid", "Using a tracheostomy after chemical burns only", "Cleaning the tube with bleach"]'::jsonb, 0, '✔ Giving high-dose steroids to relieve airway obstruction from inflammatory oedema: Steroids reduce swelling of the airway, sometimes avoiding the need for a surgical tracheostomy.

Why the other options are wrong:
✘ Making the tracheal opening with acid: No chemicals are used to open the trachea.
✘ Cleaning the tube with bleach: Tubes are cleaned with appropriate solutions, but that is not the meaning.
✘ Using a tracheostomy after chemical burns only: Burns may be an indication, but this is not the meaning of the term.'),
('PON 415 · Otorhinolaryngology (ENT)', 'For tracheostomy, the patient is positioned supine with a sandbag under the shoulders because neck extension:', '["Brings the trachea closer to the surface and lengthens the neck", "Closes the larynx", "Allows the patient to speak during surgery", "Prevents bleeding from the thyroid"]'::jsonb, 0, '✔ Brings the trachea closer to the surface and lengthens the neck: Extension makes the trachea more superficial and increases the distance between the chin and suprasternal notch, giving better access.

Why the other options are wrong:
✘ Prevents bleeding from the thyroid: Positioning does not control thyroid bleeding.
✘ Allows the patient to speak during surgery: Positioning does not allow speech.
✘ Closes the larynx: Extension does not close the larynx.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Just before the trachea is opened, a few drops of 4% lignocaine are injected into it to:', '["Thin the secretions", "Stop bleeding from the trachea", "Prevent severe coughing when the trachea is incised", "Sterilise the trachea"]'::jsonb, 2, '✔ Prevent severe coughing when the trachea is incised: Topical anaesthetic in the trachea suppresses the cough reflex, so the patient does not cough violently as the tube goes in.

Why the other options are wrong:
✘ Stop bleeding from the trachea: Lignocaine is not a haemostatic.
✘ Sterilise the trachea: Lignocaine does not sterilise.
✘ Thin the secretions: Sodium bicarbonate drops (not lignocaine) are used to thin secretions.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Sudden apnoea after opening the trachea in a patient with long-standing airway obstruction is explained by:', '["The tracheostomy tube being too large", "Over-sedation from lignocaine drops", "Sudden wash-out of CO2, which was driving respiration", "Air embolism in every case"]'::jsonb, 2, '✔ Sudden wash-out of CO2, which was driving respiration: In chronic obstruction the high CO2 acts as the respiratory stimulus; when the airway opens and CO2 falls quickly, breathing may stop. The notes advise giving carbogen (about 95% O2 + 5% CO2).

Why the other options are wrong:
✘ Air embolism in every case: Air embolism is a separate rare complication from a cut major vein.
✘ Over-sedation from lignocaine drops: A few drops of topical lignocaine do not cause apnoea.
✘ The tracheostomy tube being too large: Tube size does not explain this pattern.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Suctioning a tracheostomy, the nurse applies suction ONLY while:', '["The catheter is held still at the carina for 1 minute", "The patient is asleep only", "Inserting the catheter", "Withdrawing the catheter"]'::jsonb, 3, '✔ Withdrawing the catheter: Suction is applied on withdrawal to avoid sucking the tracheal mucosa into the catheter, which injures it.

Why the other options are wrong:
✘ Inserting the catheter: Suction on insertion traumatises the mucosa and removes oxygen unnecessarily.
✘ The catheter is held still at the carina for 1 minute: Prolonged suction causes hypoxia; each pass should be brief.
✘ The patient is asleep only: Suctioning is done when needed, awake or asleep.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The purpose of humidification for a patient with a tracheostomy is to:', '["Allow the patient to speak", "Increase the oxygen concentration", "Prevent crusting of secretions because the nose is bypassed", "Prevent bleeding from the stoma"]'::jsonb, 2, '✔ Prevent crusting of secretions because the nose is bypassed: The nose normally warms and moistens air; with a tracheostomy the air is dry, so secretions crust and block the tube unless air is humidified.

Why the other options are wrong:
✘ Increase the oxygen concentration: Humidification adds water vapour, not oxygen.
✘ Allow the patient to speak: Speech needs air through the larynx (e.g. a speaking valve), not humidity.
✘ Prevent bleeding from the stoma: Humidity does not stop bleeding.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Which consequence follows a tracheostomy because the larynx and nose are bypassed?', '["Loss of the sense of smell and loss of normal speech", "Loss of hearing", "Permanent paralysis of the arms", "Loss of taste on the tongue"]'::jsonb, 0, '✔ Loss of the sense of smell and loss of normal speech: Air no longer passes through the larynx (speech) or nose (smell). The patient also must avoid swimming and direct showers.

Why the other options are wrong:
✘ Loss of hearing: Hearing is unaffected.
✘ Loss of taste on the tongue: Taste buds still work, although flavour (which depends on smell) may be reduced.
✘ Permanent paralysis of the arms: There is no link.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A late complication of tracheostomy caused by an over-inflated cuff or badly placed tube is:', '["Otitis media", "Septal haematoma", "Tracheal stenosis", "Infraorbital paraesthesia"]'::jsonb, 2, '✔ Tracheal stenosis: Pressure from the cuff or tube can cause mucosal necrosis, then scarring and narrowing of the trachea; cuff pressure must be kept low and checked.

Why the other options are wrong:
✘ Otitis media: The ear is not affected by the cuff.
✘ Septal haematoma: This is a complication of nasal surgery.
✘ Infraorbital paraesthesia: This follows Caldwell-Luc surgery.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Before decannulating a tracheostomy, the tube is:', '["Left in place for life in every patient", "Partially then fully blocked, and if tolerated for 24 hours it is removed", "Changed to a larger size", "Removed immediately on the first post-operative day in all patients"]'::jsonb, 1, '✔ Partially then fully blocked, and if tolerated for 24 hours it is removed: Gradual blocking shows whether the patient can breathe through the natural airway; if the patient tolerates full blocking for 24 hours, removal is safe.

Why the other options are wrong:
✘ Removed immediately on the first post-operative day in all patients: Early removal without a trial risks airway obstruction.
✘ Changed to a larger size: A larger tube does not test the natural airway.
✘ Left in place for life in every patient: Most tracheostomies are temporary.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Accidental decannulation of a fresh tracheostomy is more likely if:', '["The tube is too small or poorly secured, or the tracheal opening is wrong", "The patient has a call bell", "The ribbon tapes are tied firmly", "The patient is humidified"]'::jsonb, 0, '✔ The tube is too small or poorly secured, or the tracheal opening is wrong: Proper size and securing the tube with tapes reduce the risk; a spare tube and tracheal dilator must be kept at the bedside.

Why the other options are wrong:
✘ The ribbon tapes are tied firmly: Firm tapes reduce, not increase, the risk.
✘ The patient is humidified: Humidification does not dislodge the tube.
✘ The patient has a call bell: A call bell is a safety measure, not a cause.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Which bedside item is essential for a patient with a new tracheostomy?', '["An ear syringe", "A plaster of Paris roll", "A Boyle-Davis gag", "A call bell and a means of writing, plus a spare tube and dilator"]'::jsonb, 3, '✔ A call bell and a means of writing, plus a spare tube and dilator: The patient cannot speak, so a call bell and paper/pen let them ask for help; a spare tube and tracheal dilator allow quick replacement if the tube comes out.

Why the other options are wrong:
✘ A Boyle-Davis gag: That is a theatre instrument for tonsillectomy.
✘ An ear syringe: Not needed for tracheostomy care.
✘ A plaster of Paris roll: That is for casting fractures.'),
('PON 415 · Otorhinolaryngology (ENT)', 'In TNM staging of a tumour, "N" describes:', '["Necrosis in the tumour", "Number of tumours", "Regional lymph node involvement", "Nerve invasion"]'::jsonb, 2, '✔ Regional lymph node involvement: T = size of the primary tumour, N = spread to regional lymph nodes, M = distant metastasis.

Why the other options are wrong:
✘ Number of tumours: N refers to nodes, not number.
✘ Necrosis in the tumour: Necrosis is a histological feature, not the N category.
✘ Nerve invasion: Nerve invasion is described by the pathologist, but N in TNM means nodes.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Which feature distinguishes a MALIGNANT tumour from a benign one?', '["Its cells are well differentiated and uniform", "It grows slowly and is encapsulated", "It never recurs after surgery", "It invades surrounding tissue and can metastasise"]'::jsonb, 3, '✔ It invades surrounding tissue and can metastasise: Malignant tumours invade nerves, vessels and lymphatics and spread to distant sites; benign tumours are usually encapsulated and do not metastasise.

Why the other options are wrong:
✘ It grows slowly and is encapsulated: These are features of benign tumours.
✘ Its cells are well differentiated and uniform: Uniform, well-differentiated cells are typical of benign tumours.
✘ It never recurs after surgery: Malignant tumours can recur.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Surgery done to make a patient comfortable when cure is not possible, e.g. toileting a fungating breast cancer, is called:', '["Palliative surgery", "Reconstructive surgery", "Curative surgery", "Diagnostic surgery"]'::jsonb, 0, '✔ Palliative surgery: Palliative surgery improves quality of life (reducing smell, pain or obstruction) without aiming to cure.

Why the other options are wrong:
✘ Curative surgery: Curative surgery aims to remove all the tumour in early disease.
✘ Diagnostic surgery: Diagnostic surgery is a biopsy to establish the diagnosis and stage.
✘ Reconstructive surgery: Reconstructive surgery restores form after tumour removal.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The recommended operating room temperature and humidity in the ENT theatre notes are:', '["10 to 12 °C with humidity 10%", "20 to 24 °C with humidity about 50 to 55%", "30 to 35 °C with humidity 90%", "Any temperature, as it does not matter"]'::jsonb, 1, '✔ 20 to 24 °C with humidity about 50 to 55%: This range keeps the team comfortable, limits bacterial growth and, with adequate humidity, reduces static sparks that could ignite flammable agents.

Why the other options are wrong:
✘ 30 to 35 °C with humidity 90%: Too hot and humid: tires staff and encourages microbial growth.
✘ 10 to 12 °C with humidity 10%: Too cold for the patient and too dry, which increases static and fire risk.
✘ Any temperature, as it does not matter: Temperature and humidity affect safety and infection control.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Why is a very dry operating room atmosphere dangerous?', '["It makes the diathermy stop working", "Static electricity sparks may ignite oxygen or flammable agents", "It prevents anaesthetic gases being given", "It causes bacteria to multiply faster"]'::jsonb, 1, '✔ Static electricity sparks may ignite oxygen or flammable agents: Low humidity allows static to build up; where oxygen or flammable agents are present, a spark can cause fire or explosion.

Why the other options are wrong:
✘ It causes bacteria to multiply faster: Bacteria multiply more in warm, humid conditions, not dry ones.
✘ It makes the diathermy stop working: Diathermy works regardless of humidity.
✘ It prevents anaesthetic gases being given: Gases can still be delivered.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Conductive hearing loss is caused by a problem in the:', '["Outer or middle ear", "Cochlear hair cells", "Brain''s hearing centre", "Auditory nerve"]'::jsonb, 0, '✔ Outer or middle ear: Conductive loss means sound is not conducted to the inner ear, e.g. wax, perforation, fluid or ossicle problems.

Why the other options are wrong:
✘ Cochlear hair cells: Damage to hair cells or the nerve causes sensorineural hearing loss.
✘ Auditory nerve: Nerve damage is sensorineural.
✘ Brain''s hearing centre: Central lesions are not conductive.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The cochlea is the:', '["Organ of balance made of three semicircular canals", "Bone behind the ear", "Snail-shaped organ of hearing in the inner ear", "Canal linking the middle ear and throat"]'::jsonb, 2, '✔ Snail-shaped organ of hearing in the inner ear: The cochlea contains hair cells that turn sound vibration into nerve impulses.

Why the other options are wrong:
✘ Organ of balance made of three semicircular canals: That is the labyrinth (vestibular system).
✘ Canal linking the middle ear and throat: That is the Eustachian tube.
✘ Bone behind the ear: That is the mastoid.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A cochlear implant helps some deaf people by:', '["Making sound louder in the ear canal", "Replacing the eardrum", "Removing ear wax", "Bypassing damaged inner-ear structures and stimulating the auditory nerve directly"]'::jsonb, 3, '✔ Bypassing damaged inner-ear structures and stimulating the auditory nerve directly: The implant converts sound into electrical signals that stimulate the auditory nerve, so it helps when the hair cells are damaged.

Why the other options are wrong:
✘ Making sound louder in the ear canal: That is a hearing aid.
✘ Replacing the eardrum: Eardrum repair is myringoplasty.
✘ Removing ear wax: Wax removal does not need an implant.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The abbreviation CSOM stands for:', '["Chronic suppurative otitis media", "Chronic serous otitis membrane", "Cerebrospinal otorrhoea management", "Cochlear sensory organ malfunction"]'::jsonb, 0, '✔ Chronic suppurative otitis media: CSOM is long-standing middle-ear infection with discharge through a perforated drum; unsafe (attic) CSOM with cholesteatoma may need mastoid surgery.

Why the other options are wrong:
✘ Chronic serous otitis membrane: This is not a recognised term.
✘ Cochlear sensory organ malfunction: Not the meaning of CSOM.
✘ Cerebrospinal otorrhoea management: Not the meaning of CSOM.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The recurrent laryngeal nerve (RLN) is important in ENT and neck surgery because injury causes:', '["Hoarseness or airway problems from vocal cord paralysis", "Deafness", "Loss of smell", "Facial droop"]'::jsonb, 0, '✔ Hoarseness or airway problems from vocal cord paralysis: The RLN supplies most muscles that move the vocal cords; one-sided injury causes hoarseness, both sides can cause stridor and airway obstruction needing tracheostomy.

Why the other options are wrong:
✘ Loss of smell: Smell is the olfactory nerve.
✘ Facial droop: That is the facial nerve.
✘ Deafness: Hearing is the vestibulocochlear nerve.'),
('PON 415 · Otorhinolaryngology (ENT)', 'In ENT terminology, ageusia means:', '["Loss of the sense of smell", "Loss of the sense of taste", "Ringing in the ears", "Loss of voice"]'::jsonb, 1, '✔ Loss of the sense of taste: "A-" means without and "geusia" refers to taste.

Why the other options are wrong:
✘ Loss of the sense of smell: That is anosmia.
✘ Loss of voice: That is aphonia.
✘ Ringing in the ears: That is tinnitus.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Ludwig''s angina, an indication for tracheostomy, is:', '["A spreading infection of the floor of the mouth, often after a dental abscess", "Bleeding from the nose", "Chest pain from heart disease", "Tonsillitis in children under 5"]'::jsonb, 0, '✔ A spreading infection of the floor of the mouth, often after a dental abscess: The swelling pushes the tongue up and back and can block the airway, so tracheostomy may be needed.

Why the other options are wrong:
✘ Chest pain from heart disease: Despite the name, it is not cardiac angina.
✘ Tonsillitis in children under 5: That is acute tonsillitis.
✘ Bleeding from the nose: That is epistaxis.'),
('PON 415 · Otorhinolaryngology (ENT)', 'After nasal polypectomy under local anaesthesia, oral intake is usually withheld for about:', '["3 hours, until the anaesthetised throat recovers its swallowing reflex", "3 days", "No restriction at all", "3 minutes"]'::jsonb, 0, '✔ 3 hours, until the anaesthetised throat recovers its swallowing reflex: The notes advise nothing orally for 3 hours after local anaesthesia, as the topical anaesthetic dulls the throat and risks aspiration.

Why the other options are wrong:
✘ 3 days: That is far longer than needed.
✘ 3 minutes: The throat would still be numb.
✘ No restriction at all: Feeding while the throat is numb risks aspiration.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The external female genitalia are collectively called the:', '["Cul-de-sac", "Vulva", "Perineal body", "Adnexa"]'::jsonb, 1, '✔ Vulva: The vulva includes the mons pubis, labia majora and minora, clitoris, vestibule, vestibular glands and the urethral and vaginal openings.

Why the other options are wrong:
✘ Adnexa: The adnexa are the ovaries and fallopian tubes.
✘ Cul-de-sac: The cul-de-sac (pouch of Douglas) is the peritoneal pouch behind the uterus.
✘ Perineal body: The perineal body is the fibromuscular area between the vagina and anus, only one part of the region.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Bartholin''s glands are located:', '["Beside the urethral meatus", "In the cervix", "On each side of the lower end of the vagina, opening on the inner labia minora", "Inside the ovary"]'::jsonb, 2, '✔ On each side of the lower end of the vagina, opening on the inner labia minora: They secrete mucus; if the duct blocks, a cyst or abscess forms and may need marsupialisation.

Why the other options are wrong:
✘ Beside the urethral meatus: Those are Skene''s (paraurethral) glands.
✘ In the cervix: The cervix has endocervical glands, not Bartholin''s glands.
✘ Inside the ovary: The ovary contains follicles, not Bartholin''s glands.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The ovaries and fallopian tubes together are called the:', '["Vestibule", "Adnexa", "Fornices", "Parametrium"]'::jsonb, 1, '✔ Adnexa: Adnexa means "appendages"; adnexal masses are ovarian or tubal masses.

Why the other options are wrong:
✘ Fornices: The fornices are the vaginal recesses around the cervix.
✘ Parametrium: The parametrium is the connective tissue beside the uterus.
✘ Vestibule: The vestibule is the area within the labia minora.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The longest and widest part of the fallopian tube, where ectopic pregnancies most often implant, is the:', '["Isthmus", "Interstitial (uterine) part", "Ampulla", "Infundibulum"]'::jsonb, 2, '✔ Ampulla: The ampulla forms more than half the tube; it is thin-walled and tortuous, and is the commonest site of fertilisation and tubal ectopic pregnancy.

Why the other options are wrong:
✘ Isthmus: The isthmus is the narrow, cylindrical third near the uterus.
✘ Infundibulum: The infundibulum is the trumpet-shaped end with fimbriae opening into the abdomen.
✘ Interstitial (uterine) part: This is the 1 cm part passing through the uterine wall.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The three layers of the uterine wall from outside to inside are:', '["Myometrium, endometrium, serosa", "Endometrium, perimetrium, myometrium", "Perimetrium (serosa), myometrium, endometrium", "Cortex, medulla, capsule"]'::jsonb, 2, '✔ Perimetrium (serosa), myometrium, endometrium: The serous peritoneal layer is outermost, the muscular myometrium is in the middle, and the mucosal endometrium lines the cavity and is shed in menstruation.

Why the other options are wrong:
✘ Endometrium, perimetrium, myometrium: The endometrium is the innermost layer, not the outermost.
✘ Myometrium, endometrium, serosa: The muscle layer lies between the serosa and endometrium.
✘ Cortex, medulla, capsule: These describe the ovary or kidney, not the uterus.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Progesterone, essential for implantation of the fertilised ovum, is secreted mainly by the:', '["Anterior pituitary", "Graafian follicle before ovulation", "Corpus luteum", "Myometrium"]'::jsonb, 2, '✔ Corpus luteum: After ovulation the follicle becomes the corpus luteum, which secretes progesterone to prepare and maintain the endometrium.

Why the other options are wrong:
✘ Graafian follicle before ovulation: The developing follicle mainly secretes oestrogen.
✘ Anterior pituitary: The pituitary secretes FSH and LH, not progesterone.
✘ Myometrium: The uterine muscle does not secrete progesterone.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Which ligament gives the strongest support to the uterus?', '["Ovarian ligament", "Round ligament", "Broad ligament", "Cardinal ligament"]'::jsonb, 3, '✔ Cardinal ligament: The cardinal (Mackenrodt''s) ligaments are made of connective tissue with smooth muscle and provide strong lateral support of the cervix and uterus.

Why the other options are wrong:
✘ Round ligament: The round ligament keeps the uterus tilted forward but gives little support.
✘ Broad ligament: The broad ligament is a peritoneal fold and is not a strong support.
✘ Ovarian ligament: The ovarian ligament attaches the ovary to the uterus.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The round ligament passes from the uterus to the:', '["Umbilicus", "Deep inguinal ring", "Sacrum", "Ischial spine"]'::jsonb, 1, '✔ Deep inguinal ring: It runs forward and laterally between the layers of the broad ligament to enter the deep inguinal ring and ends in the labium majus.

Why the other options are wrong:
✘ Sacrum: The uterosacral ligaments pass to the sacrum.
✘ Ischial spine: The cervix lies at the level of the ischial spines, but the round ligament does not attach there.
✘ Umbilicus: The round ligament of the uterus does not reach the umbilicus.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The posterior vaginal fornix is in contact with the:', '["Pubic symphysis", "Bladder", "Pouch of Douglas (rectouterine pouch)", "Ovary"]'::jsonb, 2, '✔ Pouch of Douglas (rectouterine pouch): Because the posterior fornix lies against the pouch of Douglas, fluid or blood there can be reached or drained through the posterior fornix.

Why the other options are wrong:
✘ Bladder: The bladder lies in front of the anterior vaginal wall.
✘ Ovary: The ovaries lie laterally on the pelvic wall.
✘ Pubic symphysis: The symphysis is anterior.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The blood supply of the female pelvis comes mainly from branches of the:', '["Femoral artery", "Internal iliac artery, supplemented by the ovarian arteries from the aorta", "Superior mesenteric artery", "External iliac artery only"]'::jsonb, 1, '✔ Internal iliac artery, supplemented by the ovarian arteries from the aorta: The uterine artery is a branch of the internal iliac; the ovarian arteries arise directly from the aorta.

Why the other options are wrong:
✘ External iliac artery only: The external iliac supplies the leg, not the pelvic organs.
✘ Superior mesenteric artery: The SMA supplies the midgut.
✘ Femoral artery: The femoral artery supplies the thigh.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The surgeon must identify the ureters during hysterectomy because they:', '["Produce the vaginal discharge", "Lie inside the uterine cavity", "Are attached to the ovaries", "Run close to the cervix and uterine arteries and can be clamped or cut"]'::jsonb, 3, '✔ Run close to the cervix and uterine arteries and can be clamped or cut: The ureter passes under the uterine artery near the cervix ("water under the bridge"), so it is at risk when the uterine vessels are clamped.

Why the other options are wrong:
✘ Lie inside the uterine cavity: The ureters are outside the uterus.
✘ Are attached to the ovaries: They are not attached to the ovaries.
✘ Produce the vaginal discharge: The ureters carry urine only.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'When a pelvic procedure involves both an abdominal and a vaginal prep, the nurse should:', '["Use one tray for both to save time", "Prep the vagina first with the same sponge, then the abdomen", "Prep the abdomen first, then the vagina, using separate prep trays", "Prep only the abdomen as the vagina is sterile"]'::jsonb, 2, '✔ Prep the abdomen first, then the vagina, using separate prep trays: The abdomen is the cleaner area; doing it first and using separate sets avoids carrying vaginal organisms onto the abdominal site.

Why the other options are wrong:
✘ Prep the vagina first with the same sponge, then the abdomen: This carries contamination from the vagina to the incision site.
✘ Prep only the abdomen as the vagina is sterile: The vagina is not sterile.
✘ Use one tray for both to save time: Separate trays prevent cross-contamination.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Before vaginal prep in a patient who has been bleeding, the nurse should first:', '["Prep over the clots to save time", "Pack the vagina tightly with dry gauze", "Remove clots and gross blood from the vault, vulva and thighs", "Wait for bleeding to stop completely before any prep"]'::jsonb, 2, '✔ Remove clots and gross blood from the vault, vulva and thighs: Blood and clots stop the antiseptic touching the skin; they must be removed for the prep to work.

Why the other options are wrong:
✘ Pack the vagina tightly with dry gauze: Packing before prep would block the antiseptic.
✘ Prep over the clots to save time: The antiseptic cannot reach tissue under the clots.
✘ Wait for bleeding to stop completely before any prep: Prep is done after removing clots; bleeding may continue until surgery.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'When lifting a patient''s legs into lithotomy, the most important safety rule is:', '["Raise and lower both legs at the same time with enough help", "Lift the left leg fully first, then the right", "Hang the legs by the ankles only for comfort", "Ask the anaesthetised patient to lift her own legs"]'::jsonb, 0, '✔ Raise and lower both legs at the same time with enough help: Moving legs together avoids hip dislocation, back strain and nerve injury; lowering together also prevents a sudden drop in blood pressure.

Why the other options are wrong:
✘ Lift the left leg fully first, then the right: Lifting one leg at a time strains the pelvis and hips.
✘ Hang the legs by the ankles only for comfort: Unsupported legs risk nerve and vascular injury.
✘ Ask the anaesthetised patient to lift her own legs: An anaesthetised patient cannot help.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'To prevent brachial plexus injury when arms are on armboards, the arm should be:', '["Hanging off the table edge", "Abducted more than 120 degrees for access", "Abducted less than 90 degrees, palm up", "Tightly strapped with the elbow on the metal rail"]'::jsonb, 2, '✔ Abducted less than 90 degrees, palm up: Abduction over 90 degrees stretches the brachial plexus; palm up reduces pressure on the ulnar nerve.

Why the other options are wrong:
✘ Abducted more than 120 degrees for access: Over-abduction stretches the plexus.
✘ Hanging off the table edge: The arm could be injured on the rail.
✘ Tightly strapped with the elbow on the metal rail: Pressure on the ulnar groove injures the ulnar nerve.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'When the arms are tucked at the patient''s side, the draw sheet should be tucked:', '["Not used at all", "Under the mattress tightly", "Loosely over the arm only", "Snugly under the patient, not under the mattress"]'::jsonb, 3, '✔ Snugly under the patient, not under the mattress: Tucking under the patient keeps the arm from slipping down against the metal table rail during surgery.

Why the other options are wrong:
✘ Under the mattress tightly: The arm can still slide against the rail.
✘ Loosely over the arm only: The arm can fall off the table.
✘ Not used at all: Without a drape the arm is not secured.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Prolonged steep Trendelenburg position in gynaecological surgery increases risk because it:', '["Increases blood flow to the legs", "Makes the patient breathe more easily", "Lowers intracranial pressure", "Reduces lung compliance and functional residual capacity"]'::jsonb, 3, '✔ Reduces lung compliance and functional residual capacity: Abdominal contents push on the diaphragm, reducing lung volumes and making ventilation harder, especially in long procedures.

Why the other options are wrong:
✘ Increases blood flow to the legs: Head-down reduces, not increases, leg blood flow.
✘ Lowers intracranial pressure: Head-down tends to raise intracranial and intraocular pressure.
✘ Makes the patient breathe more easily: Breathing becomes harder.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'During hysteroscopy the perioperative nurse closely measures fluid in and out because absorbed distension fluid may cause:', '["Hypothermia only", "Hypernatraemia and dehydration", "Hyperglycaemia only", "Fluid overload and hyponatraemia"]'::jsonb, 3, '✔ Fluid overload and hyponatraemia: Fluid absorbed through open vessels (intravasation) dilutes sodium, causing confusion, nausea, bradycardia and seizures. A deficit of 500 ml or more must be reported to the surgeon and anaesthetist.

Why the other options are wrong:
✘ Hypernatraemia and dehydration: The problem is too much water, which lowers sodium.
✘ Hyperglycaemia only: Glucose solutions may raise sugar, but the key danger is fluid overload and low sodium.
✘ Hypothermia only: Cold fluids can cool the patient, but the main reason for measuring is absorption.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A fluid deficit (inflow minus outflow) of how much during hysteroscopy must be reported to the surgeon and anaesthetist?', '["5 ml", "500 ml or more", "50 ml", "Only when 5 litres are absorbed"]'::jsonb, 1, '✔ 500 ml or more: The notes state discrepancies of 500 ml or more must be communicated so absorption can be stopped before dangerous hyponatraemia develops.

Why the other options are wrong:
✘ 5 ml: 5 ml is trivial and expected.
✘ 50 ml: 50 ml is a small difference.
✘ Only when 5 litres are absorbed: Waiting for 5 litres would allow severe harm.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'If Hyskon (dextran) is used as a distension medium, the instruments must be:', '["Rinsed immediately in hot water, as dextran hardens when it dries", "Soaked in cold saline for a week", "Discarded after one use", "Left to dry overnight before cleaning"]'::jsonb, 0, '✔ Rinsed immediately in hot water, as dextran hardens when it dries: Dried dextran is difficult to remove and can damage scopes and channels.

Why the other options are wrong:
✘ Left to dry overnight before cleaning: Allowing it to dry makes cleaning much harder.
✘ Soaked in cold saline for a week: This does not prevent hardening and delays reprocessing.
✘ Discarded after one use: Hysteroscopes are reusable once properly cleaned.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In D&C, the cervix is dilated with:', '["Graduated Hegar (or Hank) dilators", "Deaver retractors only", "Spencer Wells forceps", "Langenbeck retractors"]'::jsonb, 0, '✔ Graduated Hegar (or Hank) dilators: Dilators of increasing size open the cervical canal gradually so the curette can be inserted; a uterine sound first checks the direction and depth.

Why the other options are wrong:
✘ Langenbeck retractors: These retract abdominal wall tissue.
✘ Spencer Wells forceps: These are artery forceps.
✘ Deaver retractors only: A Deaver may retract the vaginal wall but does not dilate the cervix.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The instrument used to measure the depth and direction of the uterine cavity before dilation is the:', '["Tenaculum", "Auvard speculum", "Uterine sound", "Sharp curette"]'::jsonb, 2, '✔ Uterine sound: The graduated uterine sound shows the length and direction of the cavity, reducing the risk of perforating the uterus.

Why the other options are wrong:
✘ Tenaculum: The tenaculum grasps and steadies the cervix.
✘ Sharp curette: The curette scrapes the endometrium.
✘ Auvard speculum: The Auvard speculum is a weighted speculum that retracts the posterior vaginal wall.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In a fractional D&C the endocervix is curetted first and kept separate because:', '["It shows whether disease (e.g. cancer) comes from the cervix or the uterine body", "The uterus cannot be curetted after the cervix", "It is quicker to send one mixed specimen", "The endocervical tissue is always normal"]'::jsonb, 0, '✔ It shows whether disease (e.g. cancer) comes from the cervix or the uterine body: Separate specimens let the pathologist locate the site of disease.

Why the other options are wrong:
✘ The endocervical tissue is always normal: It is not assumed normal; that is why it is sampled.
✘ It is quicker to send one mixed specimen: Mixing specimens loses the site information.
✘ The uterus cannot be curetted after the cervix: Both are curetted; the order and separation matter.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Laminaria tents are inserted into the cervix before suction curettage to:', '["Gradually dilate the cervix", "Measure the depth of the uterus", "Prevent infection", "Stop uterine bleeding"]'::jsonb, 0, '✔ Gradually dilate the cervix: Laminaria absorb fluid and swell, slowly widening the cervical canal over 4 to 24 hours; they are removed before the prep.

Why the other options are wrong:
✘ Stop uterine bleeding: They are not haemostatic.
✘ Prevent infection: They do not prevent infection.
✘ Measure the depth of the uterus: A uterine sound does that.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'During suction curettage the cervix is dilated allowing about:', '["No dilation at all", "1 mm of cannula diameter for each week of pregnancy", "The same 2 mm cannula for every case", "1 cm for each week of pregnancy"]'::jsonb, 1, '✔ 1 mm of cannula diameter for each week of pregnancy: For example, at 8 weeks an 8 mm cannula is used; this matches the cannula to the size of the pregnancy.

Why the other options are wrong:
✘ 1 cm for each week of pregnancy: That would greatly over-dilate the cervix.
✘ The same 2 mm cannula for every case: The cannula size depends on gestation.
✘ No dilation at all: Some dilation is needed to pass the cannula.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Suction curettage is the treatment of choice for:', '["Ovarian cyst", "Cervical incompetence", "Hydatidiform (molar) pregnancy", "Endometrial cancer"]'::jsonb, 2, '✔ Hydatidiform (molar) pregnancy: A molar pregnancy forms grape-like fluid-filled vesicles; suction evacuates it with less risk of perforation and bleeding. hCG is then followed up.

Why the other options are wrong:
✘ Endometrial cancer: Cancer is treated by hysterectomy, not suction.
✘ Ovarian cyst: Ovarian cysts are removed laparoscopically or at laparotomy.
✘ Cervical incompetence: That is treated by cervical cerclage.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Hydatidiform mole results from:', '["A fibroid degenerating", "Twisting of an ovarian cyst", "An infected Bartholin''s gland", "Abnormal fertilisation (an egg with no nucleus, or two sperm fertilising one egg)"]'::jsonb, 3, '✔ Abnormal fertilisation (an egg with no nucleus, or two sperm fertilising one egg): This produces abnormal trophoblastic tissue that forms clusters of grape-like vesicles.

Why the other options are wrong:
✘ A fibroid degenerating: Fibroid degeneration is a different condition.
✘ An infected Bartholin''s gland: Unrelated.
✘ Twisting of an ovarian cyst: That is ovarian torsion.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Cervical intraepithelial neoplasia grade 3 (CIN 3) means:', '["Normal cervical cells", "Severe dysplasia up to carcinoma in situ", "Mild inflammation only", "Invasive cancer spreading to the bladder"]'::jsonb, 1, '✔ Severe dysplasia up to carcinoma in situ: CIN 1 is mild, CIN 2 moderate and CIN 3 severe dysplasia to carcinoma in situ; it is pre-invasive but needs treatment such as cone biopsy.

Why the other options are wrong:
✘ Invasive cancer spreading to the bladder: Invasive spread is beyond CIN.
✘ Normal cervical cells: CIN is abnormal.
✘ Mild inflammation only: Mild change is CIN 1.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The most common gynaecological cancer, often presenting as postmenopausal bleeding, is:', '["Vulvar cancer", "Fallopian tube cancer", "Endometrial cancer", "Vaginal cancer"]'::jsonb, 2, '✔ Endometrial cancer: Endometrial cancer is the commonest gynaecological malignancy; postmenopausal bleeding must always be investigated.

Why the other options are wrong:
✘ Fallopian tube cancer: Tubal cancer is very rare (under 1%).
✘ Vaginal cancer: Vaginal cancer is rare and usually spreads from other sites.
✘ Vulvar cancer: Vulvar cancer is the fourth most common.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The leading cause of DEATH from gynaecological cancer is:', '["Ovarian cancer", "Endometrial cancer", "Bartholin''s cyst", "Cervical polyps"]'::jsonb, 0, '✔ Ovarian cancer: Ovarian cancer often has vague symptoms, so it is found late, giving a poor prognosis.

Why the other options are wrong:
✘ Endometrial cancer: It is the most common but usually found early because it bleeds.
✘ Cervical polyps: Polyps are benign.
✘ Bartholin''s cyst: Bartholin''s cysts are benign.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Vulvar condylomata acuminata (genital warts) are caused by:', '["Human papillomavirus (HPV)", "Candida albicans", "Herpes simplex virus only", "Treponema pallidum"]'::jsonb, 0, '✔ Human papillomavirus (HPV): HPV causes warty lesions; some strains are linked to dysplasia and cancer of the vulva and cervix.

Why the other options are wrong:
✘ Herpes simplex virus only: Herpes causes painful ulcers, not warts.
✘ Candida albicans: Candida causes thrush.
✘ Treponema pallidum: That causes syphilis; condylomata LATA (not acuminata) are a syphilis sign.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Colposcopy is indicated mainly for a woman with:', '["An abnormal Pap smear suggesting dysplasia", "Normal Pap smears every year", "Ectopic pregnancy", "Uterine fibroids"]'::jsonb, 0, '✔ An abnormal Pap smear suggesting dysplasia: The colposcope magnifies the cervix, vagina and vulva so abnormal areas can be biopsied.

Why the other options are wrong:
✘ Normal Pap smears every year: A normal smear needs routine screening only.
✘ Uterine fibroids: Fibroids are assessed by ultrasound.
✘ Ectopic pregnancy: Ectopic pregnancy is diagnosed by hCG and ultrasound.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Before vestibulectomy, painful areas of the vestibule are identified by:', '["Biopsy under general anaesthesia only", "Pressing with a cotton-tipped applicator while the patient is awake and marking them", "Blood tests", "X-ray of the pelvis"]'::jsonb, 1, '✔ Pressing with a cotton-tipped applicator while the patient is awake and marking them: The patient points out the tender areas before anaesthesia, and the surgeon marks them with a sterile marker for excision.

Why the other options are wrong:
✘ Biopsy under general anaesthesia only: The patient cannot report pain when anaesthetised.
✘ X-ray of the pelvis: X-ray cannot show vestibular tenderness.
✘ Blood tests: Blood tests do not locate tender areas.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A cystocele is herniation of the:', '["Bladder into the anterior vaginal wall", "Small bowel into the pouch of Douglas", "Uterus through the cervix", "Rectum into the posterior vaginal wall"]'::jsonb, 0, '✔ Bladder into the anterior vaginal wall: The bladder bulges into the anterior wall; it may cause pressure and voiding difficulty and is repaired by anterior colporrhaphy.

Why the other options are wrong:
✘ Rectum into the posterior vaginal wall: That is a rectocele.
✘ Small bowel into the pouch of Douglas: That is an enterocele.
✘ Uterus through the cervix: Descent of the uterus is uterine prolapse.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A rectocele is repaired by:', '["Cervical cerclage", "Anterior colporrhaphy", "Tubal ligation", "Posterior colporrhaphy"]'::jsonb, 3, '✔ Posterior colporrhaphy: Posterior repair restores support between the rectum and vagina; the surgeon may need a fresh pair of gloves after a rectal examination.

Why the other options are wrong:
✘ Anterior colporrhaphy: Anterior repair is for a cystocele.
✘ Tubal ligation: Unrelated.
✘ Cervical cerclage: Unrelated.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'During a rectocele repair, the surgeon performs a digital rectal examination. The scrub nurse should:', '["Let the surgeon continue with the same gloves", "End the operation immediately", "Pour antiseptic over the gloves", "Provide a fresh pair of sterile gloves afterwards"]'::jsonb, 3, '✔ Provide a fresh pair of sterile gloves afterwards: The glove that entered the rectum is contaminated and must be changed before touching the field again.

Why the other options are wrong:
✘ Let the surgeon continue with the same gloves: This contaminates the operative field.
✘ Pour antiseptic over the gloves: This does not make the gloves sterile.
✘ End the operation immediately: Changing gloves is enough.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A vesicovaginal fistula is an abnormal opening between the:', '["Rectum and vagina", "Ureter and skin", "Bladder and vagina", "Urethra and rectum"]'::jsonb, 2, '✔ Bladder and vagina: Urine leaks into the vagina; causes include obstetric trauma (prolonged obstructed labour), radiation and pelvic surgery.

Why the other options are wrong:
✘ Rectum and vagina: That is a rectovaginal fistula.
✘ Urethra and rectum: That is a rectourethral fistula.
✘ Ureter and skin: That is a ureterocutaneous fistula.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'At the end of a urethrovaginal fistula repair, the bladder is filled with sterile saline to:', '["Stop bleeding", "Wash out the ureters", "Check for leaks in the repair", "Measure urine output"]'::jsonb, 2, '✔ Check for leaks in the repair: Distending the bladder shows any leak before closure is complete; an indwelling catheter then rests the repair.

Why the other options are wrong:
✘ Wash out the ureters: Ureters are not washed out this way.
✘ Measure urine output: Urine output is measured with the catheter later.
✘ Stop bleeding: Saline filling is not for haemostasis.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In a fistula repair, the bladder and vaginal layers are closed:', '["Not closed at all", "In different directions so the suture lines do not lie on top of each other", "Only one layer is closed", "In exactly the same line for neatness"]'::jsonb, 1, '✔ In different directions so the suture lines do not lie on top of each other: Overlapping suture lines heal poorly and re-form a fistula; offsetting them gives a stronger repair.

Why the other options are wrong:
✘ In exactly the same line for neatness: Superimposed suture lines increase recurrence.
✘ Only one layer is closed: Multiple layers are closed.
✘ Not closed at all: The fistula must be closed.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Stress urinary incontinence is loss of urine:', '["Only at night in children", "Continuously from a fistula", "When coughing, sneezing or laughing", "With a sudden overwhelming urge to void"]'::jsonb, 2, '✔ When coughing, sneezing or laughing: Raised abdominal pressure overcomes a weak bladder neck and urethral support.

Why the other options are wrong:
✘ With a sudden overwhelming urge to void: That is urge incontinence.
✘ Continuously from a fistula: Continuous leakage suggests a fistula.
✘ Only at night in children: That is nocturnal enuresis.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The Shirodkar cervical cerclage is performed for:', '["Ectopic pregnancy", "An incompetent cervix causing repeated mid-trimester miscarriage", "Postpartum haemorrhage", "Cervical cancer"]'::jsonb, 1, '✔ An incompetent cervix causing repeated mid-trimester miscarriage: A tape placed around the cervix at the internal os keeps it closed; it is usually removed at about 37 weeks.

Why the other options are wrong:
✘ Postpartum haemorrhage: PPH is treated with uterotonics and other measures, not cerclage.
✘ Ectopic pregnancy: Ectopic pregnancy is in the tube.
✘ Cervical cancer: Cerclage does not treat cancer.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The main difference between the McDonald and Shirodkar cerclage is that in McDonald:', '["It is used to treat hydatidiform mole", "The suture is not buried under the cervical mucosa", "No suture is used", "It is done only through the abdomen"]'::jsonb, 1, '✔ The suture is not buried under the cervical mucosa: McDonald places a purse-string around the cervix without dissecting back the bladder or burying the suture, while Shirodkar buries the tape submucosally at the internal os.

Why the other options are wrong:
✘ No suture is used: Both use a suture or tape.
✘ It is done only through the abdomen: Both are vaginal approaches; an abdominal cerclage is a separate operation.
✘ It is used to treat hydatidiform mole: Cerclage is not for molar pregnancy.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A vaginal cerclage is usually removed at about:', '["37 weeks of gestation", "12 weeks", "6 months after delivery", "20 weeks"]'::jsonb, 0, '✔ 37 weeks of gestation: Removal at term allows labour; if a caesarean is planned it may be removed then.

Why the other options are wrong:
✘ 12 weeks: This is too early; the cervix would be unsupported in the second trimester.
✘ 20 weeks: This is still too early.
✘ 6 months after delivery: The suture must come out before labour.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A pregnant woman having surgery is positioned with a wedge under the RIGHT hip because it:', '["Displaces the uterus off the vena cava and aorta, improving placental blood flow", "Prevents aspiration of stomach contents", "Makes the right ovary easier to reach", "Stops the baby from moving"]'::jsonb, 0, '✔ Displaces the uterus off the vena cava and aorta, improving placental blood flow: Lying flat lets the heavy uterus compress the great vessels, lowering cardiac output and placental perfusion (supine hypotension).

Why the other options are wrong:
✘ Makes the right ovary easier to reach: The wedge is for circulation, not surgical access.
✘ Prevents aspiration of stomach contents: Aspiration prevention needs rapid-sequence induction and antacids.
✘ Stops the baby from moving: It does not affect fetal movement.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In CPR on a woman in late pregnancy, defibrillator paddles are placed:', '["In exactly the same place as a man", "One rib space higher than usual", "On the abdomen over the uterus", "Defibrillation is never allowed in pregnancy"]'::jsonb, 1, '✔ One rib space higher than usual: The enlarged uterus pushes the heart upward, so the paddles are moved up; the uterus is also displaced laterally.

Why the other options are wrong:
✘ On the abdomen over the uterus: Paddles go on the chest, never over the uterus.
✘ In exactly the same place as a man: The heart is displaced, so placement is adjusted.
✘ Defibrillation is never allowed in pregnancy: Defibrillation is given when indicated.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In maternal cardiac arrest, delivery of the fetus within how many minutes gives the best chance of intact survival?', '["Delivery has no effect on outcome", "5 minutes", "30 minutes", "60 minutes"]'::jsonb, 1, '✔ 5 minutes: Delivery within 5 minutes of arrest (perimortem caesarean) improves fetal survival and helps maternal resuscitation; beyond 15 minutes impairment or death is likely.

Why the other options are wrong:
✘ 30 minutes: Survival chances are poor by then.
✘ 60 minutes: Far too late.
✘ Delivery has no effect on outcome: Timely delivery improves both maternal and fetal outcomes.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Ectopic pregnancy occurs most commonly in the:', '["Uterine cavity", "Bladder", "Vagina", "Fallopian tube"]'::jsonb, 3, '✔ Fallopian tube: About 95% of ectopic pregnancies are tubal; others occur in the cervix, ovary, caesarean scar or peritoneum.

Why the other options are wrong:
✘ Uterine cavity: A pregnancy in the uterine cavity is normal (not ectopic).
✘ Bladder: Very rare.
✘ Vagina: Not a usual site.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Shoulder-tip pain in a woman with ruptured ectopic pregnancy is due to:', '["Blood in the abdomen irritating the diaphragm (referred via the phrenic nerve)", "Shoulder dislocation from a fall", "Breast engorgement", "Heart attack"]'::jsonb, 0, '✔ Blood in the abdomen irritating the diaphragm (referred via the phrenic nerve): The phrenic nerve (C3 to C5) shares spinal segments with the shoulder skin, so diaphragmatic irritation is felt in the shoulder.

Why the other options are wrong:
✘ Shoulder dislocation from a fall: It is referred pain, not a joint injury.
✘ Heart attack: Not cardiac in this setting.
✘ Breast engorgement: Unrelated.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A ruptured ectopic pregnancy typically presents with:', '["Painless gradual weight gain", "Severe abdominal pain, tachycardia and hypotension", "Slow pulse and high blood pressure", "Itching of the vulva"]'::jsonb, 1, '✔ Severe abdominal pain, tachycardia and hypotension: Rupture causes internal bleeding (haemoperitoneum) and shock; it is a surgical emergency.

Why the other options are wrong:
✘ Slow pulse and high blood pressure: Bleeding causes a fast pulse and low BP.
✘ Painless gradual weight gain: Not a feature.
✘ Itching of the vulva: Unrelated.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Methotrexate is used in ectopic pregnancy because it:', '["Stops bleeding by clotting blood", "Contracts the uterus to expel the pregnancy", "Destroys rapidly dividing trophoblastic cells", "Relaxes the uterus to prevent labour"]'::jsonb, 2, '✔ Destroys rapidly dividing trophoblastic cells: It stops DNA and RNA synthesis in dividing cells, ending the pregnancy without surgery, or clearing remaining tissue after surgery; hCG levels are followed weekly.

Why the other options are wrong:
✘ Contracts the uterus to expel the pregnancy: That is the action of oxytocics.
✘ Stops bleeding by clotting blood: It is not a haemostatic.
✘ Relaxes the uterus to prevent labour: That is the action of tocolytics.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'During laparoscopy, a syringe test on the Veress needle aspirates nothing. This indicates:', '["The needle is in the bowel", "The equipment is broken", "The needle is in a blood vessel", "The needle tip is free in the peritoneal cavity"]'::jsonb, 3, '✔ The needle tip is free in the peritoneal cavity: If blood is aspirated a vessel has been entered; bowel contents or foul gas means bowel injury; nothing means the needle is free.

Why the other options are wrong:
✘ The needle is in a blood vessel: Blood would be aspirated.
✘ The needle is in the bowel: Bowel contents or gas would be aspirated.
✘ The equipment is broken: An empty aspirate is the expected safe result.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'CO2 is the gas usually used for pneumoperitoneum because it is:', '["Flammable and cheap", "Less soluble than air", "Not absorbed at all", "Non-flammable, highly soluble in blood and rapidly absorbed"]'::jsonb, 3, '✔ Non-flammable, highly soluble in blood and rapidly absorbed: Its solubility reduces the risk of gas embolism and its non-flammability makes diathermy safe.

Why the other options are wrong:
✘ Flammable and cheap: CO2 is not flammable; flammable gases would be dangerous with diathermy.
✘ Not absorbed at all: CO2 is absorbed rapidly; that is an advantage.
✘ Less soluble than air: CO2 is much more soluble than air.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A known complication of CO2 insufflation is:', '["Cataract", "Deafness", "Subcutaneous emphysema", "Hypoglycaemia"]'::jsonb, 2, '✔ Subcutaneous emphysema: Gas can track into the tissues, causing crackling swelling; other effects include hypercarbia, cardiovascular changes and rarely gas embolism.

Why the other options are wrong:
✘ Hypoglycaemia: CO2 insufflation does not lower blood sugar.
✘ Cataract: Unrelated.
✘ Deafness: Unrelated.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Chromotubation during laparoscopy uses diluted methylene blue to check:', '["Ureteric injury only", "Bowel perforation", "Patency of the fallopian tubes", "The level of blood sugar"]'::jsonb, 2, '✔ Patency of the fallopian tubes: Dye injected through the cervix should spill from the fimbrial ends if the tubes are open; this is used in infertility work-up.

Why the other options are wrong:
✘ The level of blood sugar: Unrelated.
✘ Ureteric injury only: Methylene blue can test the ureters, but chromotubation specifically tests the tubes.
✘ Bowel perforation: Not its purpose.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Total abdominal hysterectomy (TAH) removes:', '["The whole uterus including the cervix", "The fallopian tubes only", "The ovaries only", "The uterine body only, leaving the cervix"]'::jsonb, 0, '✔ The whole uterus including the cervix: TAH removes the uterine body and cervix; when combined with removal of both tubes and ovaries it is TAH with bilateral salpingo-oophorectomy.

Why the other options are wrong:
✘ The uterine body only, leaving the cervix: That is a subtotal (supracervical) hysterectomy.
✘ The ovaries only: That is oophorectomy.
✘ The fallopian tubes only: That is salpingectomy.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'During TAH, instruments that touched the cervix and vagina are:', '["Reused for closing the abdomen", "Left inside the abdomen", "Placed in a discard basin and removed from the field", "Passed back to the scrub nurse''s tray for later"]'::jsonb, 2, '✔ Placed in a discard basin and removed from the field: The vagina is not sterile; separating these instruments prevents contaminating the pelvis.

Why the other options are wrong:
✘ Reused for closing the abdomen: This would carry vaginal organisms into the wound.
✘ Passed back to the scrub nurse''s tray for later: They must be kept separate.
✘ Left inside the abdomen: Never.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Vasopressin (Pitressin) injected into the uterus during myomectomy or hysterectomy is used to:', '["Relax the uterus", "Make the uterus contract after delivery", "Reduce bleeding by vasoconstriction", "Increase urine output"]'::jsonb, 2, '✔ Reduce bleeding by vasoconstriction: It constricts vessels. Never confuse Pitressin (vasopressin) with Pitocin (oxytocin).

Why the other options are wrong:
✘ Make the uterus contract after delivery: That is oxytocin (Pitocin).
✘ Relax the uterus: That is a tocolytic.
✘ Increase urine output: Vasopressin is antidiuretic.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Myomectomy rather than hysterectomy is chosen mainly for a woman who:', '["Has a ruptured ectopic pregnancy", "Is postmenopausal with no symptoms", "Wants to keep her fertility", "Has endometrial cancer"]'::jsonb, 2, '✔ Wants to keep her fertility: Myomectomy shells out the fibroids and repairs the uterus, preserving it for future pregnancy.

Why the other options are wrong:
✘ Has endometrial cancer: Cancer requires hysterectomy.
✘ Is postmenopausal with no symptoms: Asymptomatic fibroids after menopause usually need no surgery.
✘ Has a ruptured ectopic pregnancy: That needs salpingectomy or salpingostomy.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Lupron (a GnRH agonist) may be given before myomectomy to:', '["Prevent infection", "Induce labour", "Increase oestrogen levels", "Shrink fibroids by lowering oestrogen and reducing their blood supply"]'::jsonb, 3, '✔ Shrink fibroids by lowering oestrogen and reducing their blood supply: Lowering oestrogen mimics menopause, shrinking fibroids and reducing blood loss at surgery.

Why the other options are wrong:
✘ Increase oestrogen levels: It lowers oestrogen.
✘ Prevent infection: It is not an antibiotic.
✘ Induce labour: It does not induce labour.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Radical (Wertheim) hysterectomy is performed for:', '["Bartholin''s cyst", "Gynaecological malignancy such as cervical cancer", "Simple fibroids in a young woman", "Incompetent cervix"]'::jsonb, 1, '✔ Gynaecological malignancy such as cervical cancer: It removes the uterus, tubes, ovaries, supporting ligaments, upper vagina and pelvic lymph nodes en bloc.

Why the other options are wrong:
✘ Simple fibroids in a young woman: Myomectomy or simple hysterectomy is used.
✘ Incompetent cervix: That needs cerclage.
✘ Bartholin''s cyst: That needs marsupialisation.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'During pelvic exenteration, laparotomy packs are weighed because:', '["It is the only way to count them", "Heavier packs are reused", "It helps estimate blood loss accurately", "To check they are sterile"]'::jsonb, 2, '✔ It helps estimate blood loss accurately: Weighing packs (1 g ≈ 1 ml blood) plus measuring irrigation and suction gives a better estimate of blood loss in this very bloody operation.

Why the other options are wrong:
✘ It is the only way to count them: Packs are counted, not weighed, for counts.
✘ Heavier packs are reused: Used packs are not reused.
✘ To check they are sterile: Weight does not show sterility.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Marsupialisation of a Bartholin''s cyst means:', '["Injecting the cyst with steroids", "Opening the cyst and suturing its wall edges to the skin to make a permanent pouch", "Removing the whole vulva", "Closing the gland duct permanently"]'::jsonb, 1, '✔ Opening the cyst and suturing its wall edges to the skin to make a permanent pouch: This keeps the cyst open so it drains and does not recur.

Why the other options are wrong:
✘ Removing the whole vulva: That is vulvectomy.
✘ Injecting the cyst with steroids: Not the treatment.
✘ Closing the gland duct permanently: Closing it would cause a recurrence.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In a vaginal hysterectomy, the uterine arteries are:', '["Doubly clamped, cut and ligated", "Cut without clamping", "Left intact", "Cauterised with a tiny diathermy tip only"]'::jsonb, 0, '✔ Doubly clamped, cut and ligated: Double clamping secures these large vessels so the pedicle does not bleed after cutting.

Why the other options are wrong:
✘ Left intact: The uterus cannot be removed with its arteries intact.
✘ Cauterised with a tiny diathermy tip only: These vessels are too large for simple coagulation alone.
✘ Cut without clamping: This would cause severe bleeding.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Bipolar coagulation for laparoscopic tubal sterilisation destroys at least how much of the tube?', '["Nothing; the tube is only marked", "3 cm", "The whole uterus", "3 mm"]'::jsonb, 1, '✔ 3 cm: Destroying at least 3 cm prevents the tube from rejoining (recanalising) and reduces failure.

Why the other options are wrong:
✘ 3 mm: Too little; recanalisation would be likely.
✘ The whole uterus: Only the tube is treated.
✘ Nothing; the tube is only marked: Coagulation destroys tissue.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The Pomeroy method of tubal ligation:', '["Places a titanium coil inside the tube through the cervix", "Removes the uterus", "Uses only a laser to cut the ovary", "Ties a loop of tube and removes a segment, giving a specimen for pathology"]'::jsonb, 3, '✔ Ties a loop of tube and removes a segment, giving a specimen for pathology: The cut ends separate as the ligature absorbs; the removed segment confirms the tube was divided.

Why the other options are wrong:
✘ Places a titanium coil inside the tube through the cervix: That is the Essure (hysteroscopic) method.
✘ Removes the uterus: That is hysterectomy.
✘ Uses only a laser to cut the ovary: Not the Pomeroy method.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Infertility is usually defined as failure to conceive after:', '["Five years", "One year of regular unprotected intercourse", "One month", "One failed IVF cycle"]'::jsonb, 1, '✔ One year of regular unprotected intercourse: About 80% of couples conceive within a year; beyond that, both partners are investigated.

Why the other options are wrong:
✘ One month: Too short; many fertile couples take longer.
✘ Five years: Too long to wait before investigating.
✘ One failed IVF cycle: IVF is a treatment, not the definition.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In vitro fertilisation (IVF) means:', '["Eggs are fertilised with sperm in the laboratory and embryos placed in the uterus", "Sperm is placed directly in the uterus", "Eggs and sperm are placed in the fallopian tube", "A single sperm is injected into an egg"]'::jsonb, 0, '✔ Eggs are fertilised with sperm in the laboratory and embryos placed in the uterus: "In vitro" means "in glass"; fertilisation happens outside the body.

Why the other options are wrong:
✘ Sperm is placed directly in the uterus: That is intrauterine insemination (IUI).
✘ A single sperm is injected into an egg: That is ICSI.
✘ Eggs and sperm are placed in the fallopian tube: That is GIFT.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Amniotic fluid embolism typically presents with:', '["Sudden breathlessness followed by severe hypotension and collapse", "Slow onset of leg swelling over weeks", "Itching of the palms", "High fever and rash"]'::jsonb, 0, '✔ Sudden breathlessness followed by severe hypotension and collapse: Amniotic fluid debris enters the maternal circulation, blocking pulmonary vessels and causing cardiovascular collapse and coagulopathy.

Why the other options are wrong:
✘ Slow onset of leg swelling over weeks: That suggests oedema or DVT.
✘ High fever and rash: Not typical.
✘ Itching of the palms: That suggests obstetric cholestasis.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'When oxytocin is given during caesarean section, it is to:', '["Sedate the mother", "Treat infection", "Make the uterus contract and reduce blood loss", "Relax the uterus before delivery"]'::jsonb, 2, '✔ Make the uterus contract and reduce blood loss: Oxytocin is given IV after delivery of the baby (often after the shoulders) as directed, helping the uterus contract.

Why the other options are wrong:
✘ Relax the uterus before delivery: It contracts rather than relaxes.
✘ Sedate the mother: It has no sedative effect.
✘ Treat infection: It is not an antibiotic.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Magnesium sulphate toxicity is recognised early by:', '["Loss of the patellar (knee) reflexes", "Increased reflexes", "High fever", "Excess urine output"]'::jsonb, 0, '✔ Loss of the patellar (knee) reflexes: Reflexes are lost before respiratory depression; calcium gluconate must be available as the antidote.

Why the other options are wrong:
✘ Increased reflexes: Magnesium reduces reflexes.
✘ High fever: Not a sign of toxicity.
✘ Excess urine output: Reduced urine output increases toxicity risk.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The antidote that should be ready when a patient is on magnesium sulphate is:', '["Protamine", "Naloxone", "Calcium gluconate", "Vitamin K"]'::jsonb, 2, '✔ Calcium gluconate: Calcium reverses magnesium''s effects on nerves and muscles, including respiratory depression.

Why the other options are wrong:
✘ Naloxone: Naloxone reverses opioids.
✘ Vitamin K: Vitamin K reverses warfarin.
✘ Protamine: Protamine reverses heparin.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Methylergonovine (Methergine) must be used with caution in patients with heart disease or hypertension because it:', '["Lowers blood pressure dangerously", "Has no side effects", "Causes vasoconstriction and can raise blood pressure", "Causes severe bleeding"]'::jsonb, 2, '✔ Causes vasoconstriction and can raise blood pressure: As an ergot drug it constricts vessels, including coronary arteries, which can worsen hypertension and angina.

Why the other options are wrong:
✘ Lowers blood pressure dangerously: It tends to raise blood pressure.
✘ Causes severe bleeding: It reduces bleeding by contracting the uterus.
✘ Has no side effects: It has several, including nausea and chest pain.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Terbutaline and ritodrine are tocolytics. Tocolytics:', '["Treat hypertension in pregnancy only", "Reduce uterine contractions to prevent preterm labour", "Increase uterine contractions", "Destroy trophoblastic tissue"]'::jsonb, 1, '✔ Reduce uterine contractions to prevent preterm labour: They relax uterine smooth muscle, for example during surgery in pregnancy or fetal surgery.

Why the other options are wrong:
✘ Increase uterine contractions: That is the role of oxytocics.
✘ Treat hypertension in pregnancy only: Not their main use.
✘ Destroy trophoblastic tissue: That is methotrexate.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In an emergency caesarean section, if the initial count could not be done, the patient should:', '["Wait 6 weeks for a scan", "Have the abdomen reopened routinely", "Be discharged without further action", "Have an abdominal X-ray before leaving theatre and the reason documented"]'::jsonb, 3, '✔ Have an abdominal X-ray before leaving theatre and the reason documented: This checks for retained items when counts were omitted due to urgency.

Why the other options are wrong:
✘ Be discharged without further action: A retained item could be missed.
✘ Have the abdomen reopened routinely: Not routine; X-ray is used first.
✘ Wait 6 weeks for a scan: Retained items must be excluded before leaving theatre.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In general anaesthesia for caesarean section, prep, draping and gowning are completed BEFORE induction because:', '["The mother wants to see the drapes", "Speed after induction reduces the baby''s exposure to anaesthetic drugs", "It reduces blood loss", "Induction is impossible after draping"]'::jsonb, 1, '✔ Speed after induction reduces the baby''s exposure to anaesthetic drugs: Drugs cross the placenta; delivering quickly after induction prevents an "anaesthetised" baby.

Why the other options are wrong:
✘ The mother wants to see the drapes: Not the reason.
✘ It reduces blood loss: The aim is fetal drug exposure, not blood loss.
✘ Induction is impossible after draping: Induction can be done after draping; that is the point.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'The patient is screened for intimate partner violence during gynaecological assessment. A cue suggesting abuse is:', '["Asking questions about surgery", "A single well-explained sports injury", "Injuries at different stages of healing with vague explanations", "Having a support person present at her request"]'::jsonb, 2, '✔ Injuries at different stages of healing with vague explanations: Delay in seeking care, vague stories, a partner who won''t leave her alone and injuries of different ages suggest abuse.

Why the other options are wrong:
✘ A single well-explained sports injury: A clear explanation without other cues is less suggestive.
✘ Asking questions about surgery: This is normal.
✘ Having a support person present at her request: A support person is not a red flag by itself.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'For a woman who has had a miscarriage, a supportive phrase is:', '["\"I am sorry for your loss.\"", "\"I know exactly how you feel.\"", "\"Be thankful you have another child.\"", "\"You are young; you can have others.\""]'::jsonb, 0, '✔ "I am sorry for your loss.": It acknowledges her grief without minimising it.

Why the other options are wrong:
✘ "You are young; you can have others.": This minimises her loss.
✘ "Be thankful you have another child.": This dismisses her grief.
✘ "I know exactly how you feel.": It assumes her experience and may feel insincere.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Uterine artery embolisation treats fibroids by:', '["Blocking the blood supply to the fibroids so they shrink", "Injecting hormones directly into the fibroid", "Removing the uterus through the vagina", "Burning the endometrium"]'::jsonb, 0, '✔ Blocking the blood supply to the fibroids so they shrink: Particles injected through a catheter in the femoral artery occlude the uterine arteries; fibroids degenerate and shrink over months.

Why the other options are wrong:
✘ Removing the uterus through the vagina: That is vaginal hysterectomy.
✘ Burning the endometrium: That is endometrial ablation.
✘ Injecting hormones directly into the fibroid: Not the method.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Post-embolisation syndrome after uterine artery embolisation includes:', '["Immediate deafness", "Bleeding from the gums only", "Bradycardia with high fever above 41 °C", "Pelvic pain, low-grade fever, vomiting and malaise within 48 hours"]'::jsonb, 3, '✔ Pelvic pain, low-grade fever, vomiting and malaise within 48 hours: These follow tissue death in the fibroids; it occurs in a small percentage of patients.

Why the other options are wrong:
✘ Immediate deafness: Unrelated.
✘ Bradycardia with high fever above 41 °C: Not typical.
✘ Bleeding from the gums only: Not typical.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'Endometrial ablation is NOT suitable for a woman who:', '["Wants to have children in future", "Has heavy menstrual bleeding", "Wants to avoid hysterectomy", "Has completed her family"]'::jsonb, 0, '✔ Wants to have children in future: Ablation destroys the endometrium and is not compatible with future pregnancy.

Why the other options are wrong:
✘ Has heavy menstrual bleeding: That is its main indication.
✘ Wants to avoid hysterectomy: It is a hysterectomy alternative.
✘ Has completed her family: She is a suitable candidate.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'In balloon endometrial ablation, the balloon is filled with fluid heated to about:', '["200 °C for 1 second", "87 °C, held for 8 to 10 minutes", "0 °C (ice) for 1 hour", "37 °C (body temperature)"]'::jsonb, 1, '✔ 87 °C, held for 8 to 10 minutes: The heated fluid destroys the endometrium by thermal action; no hysteroscope is needed.

Why the other options are wrong:
✘ 37 °C (body temperature): Body temperature would not destroy tissue.
✘ 0 °C (ice) for 1 hour: Cold is not used in this technique.
✘ 200 °C for 1 second: Not the stated technique.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'After hysterectomy, patient education includes:', '["Use tampons from day one", "Avoid heavy lifting and vigorous exercise for about 6 weeks", "Resume heavy lifting the next day", "Periods will continue as before"]'::jsonb, 1, '✔ Avoid heavy lifting and vigorous exercise for about 6 weeks: Healing tissues need time; she should also avoid intercourse and tub baths until review and report bleeding or signs of infection.

Why the other options are wrong:
✘ Resume heavy lifting the next day: This risks wound and vault breakdown.
✘ Periods will continue as before: She will no longer menstruate.
✘ Use tampons from day one: Vaginal penetration is avoided until review.'),
('PON 421 · Obstetric & Gynaecological Surgery', 'A dermoid cyst (benign cystic teratoma) of the ovary may contain:', '["Hair, sebaceous material and teeth", "Only clear fluid", "Urine", "Blood clots from menstruation only"]'::jsonb, 0, '✔ Hair, sebaceous material and teeth: It arises from germ cells and contains tissues from different germ layers; spilled contents irritate the peritoneum, so the field is protected with packs.

Why the other options are wrong:
✘ Only clear fluid: Clear fluid suggests a simple follicular cyst.
✘ Blood clots from menstruation only: Endometriomas contain old blood.
✘ Urine: Not an ovarian content.'),
('PON 423 · Neurosurgery', 'The usual FIRST step in investigating a neurological patient is:', '["Cerebral angiography", "Brain biopsy", "PET scan", "A clinical neurological examination with history"]'::jsonb, 3, '✔ A clinical neurological examination with history: History and examination (consciousness, cranial nerves, motor, sensory and reflexes) guide which special tests are needed.

Why the other options are wrong:
✘ Brain biopsy: Biopsy is invasive and used only for selected cases.
✘ Cerebral angiography: Angiography is a later, specific test for vascular problems.
✘ PET scan: PET is a specialised test, not the first step.'),
('PON 423 · Neurosurgery', 'The Babinski reflex is an example of a:', '["Pathological reflex", "Pupillary light reflex", "Deep tendon reflex", "Superficial abdominal reflex"]'::jsonb, 0, '✔ Pathological reflex: An upgoing big toe on stroking the sole in an adult suggests an upper motor neurone lesion.

Why the other options are wrong:
✘ Deep tendon reflex: Deep tendon reflexes include the knee and ankle jerks.
✘ Superficial abdominal reflex: Abdominal reflexes are superficial reflexes.
✘ Pupillary light reflex: That tests cranial nerves II and III.'),
('PON 423 · Neurosurgery', 'Which scan is fastest and most useful in a head-injury emergency to detect bleeding or skull fracture?', '["Nerve conduction study", "EEG", "MRI scan", "CT scan"]'::jsonb, 3, '✔ CT scan: CT uses X-rays, is quick and widely available, and shows haemorrhage and fractures well.

Why the other options are wrong:
✘ MRI scan: MRI is more detailed for soft tissue but slower and less available in emergencies.
✘ EEG: EEG records electrical activity, not structure.
✘ Nerve conduction study: This tests peripheral nerves.'),
('PON 423 · Neurosurgery', 'MRI is better than CT for:', '["Soft-tissue detail such as spinal cord lesions and multiple sclerosis", "Speed in an unstable trauma patient", "Patients with old pacemakers", "Showing bone fractures in an emergency"]'::jsonb, 0, '✔ Soft-tissue detail such as spinal cord lesions and multiple sclerosis: MRI uses magnetic fields and radio waves and gives detailed images of nervous tissue.

Why the other options are wrong:
✘ Speed in an unstable trauma patient: CT is faster.
✘ Patients with old pacemakers: Many pacemakers are unsafe in MRI.
✘ Showing bone fractures in an emergency: CT is preferred for acute fractures.'),
('PON 423 · Neurosurgery', 'Before an MRI scan, the nurse''s key safety check is for:', '["Recent meals only", "Hair washing", "Caffeine intake only", "Metal implants, pacemakers and other metal objects"]'::jsonb, 3, '✔ Metal implants, pacemakers and other metal objects: The strong magnet can move metal objects or interfere with devices; claustrophobia is also screened.

Why the other options are wrong:
✘ Recent meals only: Fasting is not usually needed for plain MRI.
✘ Hair washing: Hair washing is for EEG.
✘ Caffeine intake only: Caffeine avoidance is advice for EEG.'),
('PON 423 · Neurosurgery', 'PET scanning shows:', '["Speed of nerve impulses", "Only bony anatomy", "Electrical activity of muscles", "Metabolic activity of brain tissue"]'::jsonb, 3, '✔ Metabolic activity of brain tissue: PET shows how active tissues are; it is used in epilepsy, tumours and dementia.

Why the other options are wrong:
✘ Only bony anatomy: That is X-ray or CT.
✘ Electrical activity of muscles: That is EMG.
✘ Speed of nerve impulses: That is a nerve conduction study.'),
('PON 423 · Neurosurgery', 'EEG is used to:', '["Show blood vessels of the brain", "Measure CSF pressure", "Diagnose epilepsy and help confirm brain death", "Measure muscle strength"]'::jsonb, 2, '✔ Diagnose epilepsy and help confirm brain death: EEG records brain electrical activity through scalp electrodes; it also monitors coma.

Why the other options are wrong:
✘ Measure muscle strength: Muscle activity is tested by EMG.
✘ Show blood vessels of the brain: That is angiography.
✘ Measure CSF pressure: That is done by lumbar puncture manometry.'),
('PON 423 · Neurosurgery', 'Before an EEG, the patient should be told to:', '["Drink contrast dye", "Remove all metal and have no pacemaker", "Fast for 24 hours", "Wash the hair and avoid caffeine"]'::jsonb, 3, '✔ Wash the hair and avoid caffeine: Clean hair helps electrodes stick; caffeine alters brain activity.

Why the other options are wrong:
✘ Fast for 24 hours: Long fasting is not required.
✘ Remove all metal and have no pacemaker: That is MRI preparation.
✘ Drink contrast dye: No dye is used.'),
('PON 423 · Neurosurgery', 'Carpal tunnel syndrome is best confirmed by:', '["Nerve conduction study", "Cerebral angiography", "PET scan", "EEG"]'::jsonb, 0, '✔ Nerve conduction study: It measures how fast impulses travel along the median nerve; slowing at the wrist confirms compression.

Why the other options are wrong:
✘ EEG: EEG tests the brain.
✘ PET scan: Not used for carpal tunnel.
✘ Cerebral angiography: Not relevant.'),
('PON 423 · Neurosurgery', 'Lumbar puncture is indicated in suspected:', '["Meningitis", "Raised intracranial pressure from a large brain tumour", "Carpal tunnel syndrome", "Simple ankle fracture"]'::jsonb, 0, '✔ Meningitis: CSF analysis (protein, glucose, white cells and organisms) confirms meningitis; it is also used for subarachnoid haemorrhage and MS.

Why the other options are wrong:
✘ Raised intracranial pressure from a large brain tumour: LP can cause brain herniation (coning) when there is a mass with raised pressure.
✘ Simple ankle fracture: Not related.
✘ Carpal tunnel syndrome: Not related.'),
('PON 423 · Neurosurgery', 'After lumbar puncture or cerebral angiography, a common post-procedure instruction is to:', '["Sit upright with legs crossed", "Avoid drinking fluids", "Walk briskly immediately", "Lie flat for the recommended period"]'::jsonb, 3, '✔ Lie flat for the recommended period: Lying flat reduces headache after LP and protects the arterial puncture site after angiography.

Why the other options are wrong:
✘ Walk briskly immediately: This increases headache and bleeding risk.
✘ Sit upright with legs crossed: Not advised.
✘ Avoid drinking fluids: Fluids are usually encouraged.'),
('PON 423 · Neurosurgery', 'Cerebral angiography is used to show:', '["Memory loss in dementia", "Vitamin B12 levels", "Muscle wasting", "Aneurysms and arteriovenous malformations"]'::jsonb, 3, '✔ Aneurysms and arteriovenous malformations: Contrast dye in the cerebral vessels outlines vascular abnormalities.

Why the other options are wrong:
✘ Memory loss in dementia: That is neuropsychological testing.
✘ Muscle wasting: That is EMG.
✘ Vitamin B12 levels: That is a blood test.'),
('PON 423 · Neurosurgery', 'Before cerebral angiography the nurse must check:', '["That the patient is not claustrophobic only", "That the patient has drunk coffee", "Hair is washed", "Allergy to contrast dye, renal function and consent"]'::jsonb, 3, '✔ Allergy to contrast dye, renal function and consent: Contrast can cause allergic reactions and kidney injury; informed consent is required for an invasive test.

Why the other options are wrong:
✘ That the patient has drunk coffee: Not relevant.
✘ Hair is washed: Not needed for angiography.
✘ That the patient is not claustrophobic only: That is an MRI concern.'),
('PON 423 · Neurosurgery', 'Neuropsychological tests assess:', '["Bone density", "Memory, language, attention and problem-solving", "Brain blood flow only", "CSF glucose"]'::jsonb, 1, '✔ Memory, language, attention and problem-solving: They help diagnose dementia, brain injury and cognitive disorders.

Why the other options are wrong:
✘ CSF glucose: That is CSF analysis.
✘ Bone density: That is a DEXA scan.
✘ Brain blood flow only: That is angiography or perfusion imaging.'),
('PON 423 · Neurosurgery', 'The nurse''s role in neurological investigations includes establishing a baseline. This means:', '["Recording GCS, cranial nerves and motor/sensory function before the test", "Ordering the test", "Giving the patient breakfast", "Interpreting the scan alone"]'::jsonb, 0, '✔ Recording GCS, cranial nerves and motor/sensory function before the test: A baseline lets any change after the procedure be detected quickly.

Why the other options are wrong:
✘ Giving the patient breakfast: Not a baseline assessment.
✘ Ordering the test: Ordering is a medical decision.
✘ Interpreting the scan alone: Interpretation is done by the radiologist/doctor.'),
('PON 423 · Neurosurgery', 'A hybrid operating room is one that:', '["Has no imaging at all", "Contains large imaging equipment such as CT, MRI or C-arm for scans during surgery", "Is used only for dental surgery", "Is a ward converted to a theatre"]'::jsonb, 1, '✔ Contains large imaging equipment such as CT, MRI or C-arm for scans during surgery: Imaging during surgery means the patient need not be moved, and the surgeon can operate with up-to-date images.

Why the other options are wrong:
✘ Has no imaging at all: That is a conventional theatre.
✘ Is used only for dental surgery: Hybrid ORs serve vascular, spine and neurosurgery among others.
✘ Is a ward converted to a theatre: That is not its meaning.'),
('PON 423 · Neurosurgery', 'The main benefit of a hybrid operating room in neurosurgery is that:', '["Surgery is done without sterile technique", "It is always cheaper than a normal theatre", "No anaesthesia is needed", "The patient can be scanned during surgery without being moved"]'::jsonb, 3, '✔ The patient can be scanned during surgery without being moved: Immediate images allow safe work in high-risk areas such as the brain and reduce the risk of movement and transport.

Why the other options are wrong:
✘ It is always cheaper than a normal theatre: Hybrid rooms are expensive.
✘ No anaesthesia is needed: Anaesthesia is still needed.
✘ Surgery is done without sterile technique: Asepsis is always required.'),
('PON 423 · Neurosurgery', 'In a two- or three-room hybrid configuration, a disadvantage is that:', '["The imaging is always poorer than in a fixed room", "No scans can be done during surgery", "The patient must be moved to the scanner, risking movement of the reference system", "It cannot be used for neurosurgery"]'::jsonb, 2, '✔ The patient must be moved to the scanner, risking movement of the reference system: Moving the patient can reduce navigation accuracy and adds transport risk.

Why the other options are wrong:
✘ The imaging is always poorer than in a fixed room: A fixed scanner in an adjacent room can give high-quality images.
✘ No scans can be done during surgery: Scans can be done but involve moving the patient.
✘ It cannot be used for neurosurgery: It can.'),
('PON 423 · Neurosurgery', 'A digital operating room mainly provides:', '["A lightbox on the wall for X-ray films", "Automatic surgery without a surgeon", "Paper charts only", "A central hub that integrates images, video and data and links to the hospital IT system"]'::jsonb, 3, '✔ A central hub that integrates images, video and data and links to the hospital IT system: All data are displayed on chosen screens and stored centrally, replacing the old light box.

Why the other options are wrong:
✘ A lightbox on the wall for X-ray films: That is the old system the digital OR replaces.
✘ Automatic surgery without a surgeon: Surgeons still operate.
✘ Paper charts only: A digital OR is not paper-based.'),
('PON 423 · Neurosurgery', 'Equipment typical of a neurosurgical suite includes:', '["Operating microscope, C-arm and intraoperative CT/MRI", "Boyle-Davis gag and adenoid curette", "Plaster of Paris rolls only", "Delivery forceps and cord clamps"]'::jsonb, 0, '✔ Operating microscope, C-arm and intraoperative CT/MRI: Neurosurgery needs magnification and imaging for precise, safe work.

Why the other options are wrong:
✘ Boyle-Davis gag and adenoid curette: These are ENT instruments.
✘ Delivery forceps and cord clamps: These are obstetric instruments.
✘ Plaster of Paris rolls only: Casting is orthopaedic.'),
('PON 423 · Neurosurgery', 'Which is an example of disruptive behaviour in the neurosurgical OR?', '["Arriving early and preparing the room", "Reporting a break in sterile technique", "Sharing the patient''s identity or procedure details without permission", "Speaking quietly and only when necessary"]'::jsonb, 2, '✔ Sharing the patient''s identity or procedure details without permission: This breaches confidentiality. Lateness, yelling, contaminating the field and moving haphazardly are also disruptive.

Why the other options are wrong:
✘ Arriving early and preparing the room: This is good practice.
✘ Speaking quietly and only when necessary: This is appropriate.
✘ Reporting a break in sterile technique: This is professional and protects the patient.'),
('PON 423 · Neurosurgery', 'Primary brain injury is damage caused at the moment of impact, while secondary brain injury is:', '["The same as concussion", "Injury caused by the surgeon", "Damage that happens only to the spinal cord", "Further damage afterwards from hypoxia, hypotension, swelling or raised ICP"]'::jsonb, 3, '✔ Further damage afterwards from hypoxia, hypotension, swelling or raised ICP: Secondary injury is preventable, which is why oxygen, blood pressure and urgent treatment matter.

Why the other options are wrong:
✘ Damage that happens only to the spinal cord: Secondary injury refers to the brain.
✘ Injury caused by the surgeon: Not the definition.
✘ The same as concussion: Concussion is a mild primary injury.'),
('PON 423 · Paediatric Surgery', 'The neural tube forms and closes between about:', '["After birth", "Weeks 20 and 24 of pregnancy", "The last month of pregnancy", "Days 17 and 28 after conception"]'::jsonb, 3, '✔ Days 17 and 28 after conception: Failure of closure in this window causes neural tube defects; it often happens before a woman knows she is pregnant, so folic acid must be taken before conception.

Why the other options are wrong:
✘ Weeks 20 and 24 of pregnancy: The neural tube has closed long before this.
✘ The last month of pregnancy: Far too late.
✘ After birth: The neural tube forms in the embryo.'),
('PON 423 · Paediatric Surgery', 'The two most common neural tube defects are:', '["Hydrocephalus and microcephaly", "Anencephaly and spina bifida", "Cleft lip and club foot", "Hirschsprung''s disease and malrotation"]'::jsonb, 1, '✔ Anencephaly and spina bifida: Anencephaly is absence of a major part of the brain and skull; spina bifida is incomplete closure of the vertebral arches.

Why the other options are wrong:
✘ Cleft lip and club foot: These are not neural tube defects.
✘ Hydrocephalus and microcephaly: Hydrocephalus is often associated with spina bifida but is not itself a primary NTD.
✘ Hirschsprung''s disease and malrotation: These are gut anomalies.'),
('PON 423 · Paediatric Surgery', 'Folic acid for preventing neural tube defects is advised at a dose of:', '["400 mg daily", "400 micrograms daily for women of reproductive age", "4 micrograms weekly", "Only after the 20th week of pregnancy"]'::jsonb, 1, '✔ 400 micrograms daily for women of reproductive age: Folate before and in early pregnancy reduces NTDs; women with a previous affected pregnancy are given a higher dose on medical advice.

Why the other options are wrong:
✘ 400 mg daily: That is 1000 times the advised dose.
✘ 4 micrograms weekly: Far too little.
✘ Only after the 20th week of pregnancy: Too late; the neural tube closes by day 28.'),
('PON 423 · Paediatric Surgery', 'Which anti-seizure drug is associated with neural tube defects?', '["Paracetamol", "Iron sulphate", "Valproic acid", "Folic acid"]'::jsonb, 2, '✔ Valproic acid: Valproate (and carbamazepine) taken in early pregnancy raises NTD risk; women should be counselled before conception.

Why the other options are wrong:
✘ Paracetamol: Not linked to NTDs in normal doses.
✘ Folic acid: Folic acid prevents NTDs.
✘ Iron sulphate: Not linked.'),
('PON 423 · Paediatric Surgery', 'Spina bifida occulta is:', '["A closed defect with incomplete vertebral arches, usually lumbosacral, often without symptoms", "An open sac containing spinal cord and nerves", "Absence of the brain", "Protrusion of brain through the skull"]'::jsonb, 0, '✔ A closed defect with incomplete vertebral arches, usually lumbosacral, often without symptoms: The skin is intact; there may be a tuft of hair or dimple over the area.

Why the other options are wrong:
✘ An open sac containing spinal cord and nerves: That is myelomeningocele.
✘ Absence of the brain: That is anencephaly.
✘ Protrusion of brain through the skull: That is encephalocele.'),
('PON 423 · Paediatric Surgery', 'In myelomeningocele:', '["Only the meninges protrude, with no neural tissue", "The skull is absent", "The meninges and spinal cord protrude through a vertebral defect", "The skin over the spine is normal and intact"]'::jsonb, 2, '✔ The meninges and spinal cord protrude through a vertebral defect: It is the most common open (aperta) form of spina bifida and usually causes nerve damage below the level.

Why the other options are wrong:
✘ Only the meninges protrude, with no neural tissue: That is a meningocele.
✘ The skull is absent: That is anencephaly.
✘ The skin over the spine is normal and intact: That is spina bifida occulta.'),
('PON 423 · Paediatric Surgery', 'A raised maternal serum alpha-fetoprotein (AFP) at 16 to 18 weeks suggests:', '["A normal pregnancy in every case", "A possible open neural tube defect", "Gestational diabetes", "Pre-eclampsia"]'::jsonb, 1, '✔ A possible open neural tube defect: AFP leaks from the fetus with an open defect into the amniotic fluid and maternal blood; ultrasound confirms.

Why the other options are wrong:
✘ Gestational diabetes: AFP is not a diabetes test.
✘ Pre-eclampsia: AFP is not the screening test for pre-eclampsia.
✘ A normal pregnancy in every case: A high level needs further investigation.'),
('PON 423 · Paediatric Surgery', 'Myelomeningocele repair should ideally be done within:', '["Only after the child starts walking", "2 weeks of birth", "6 months of birth", "48 hours of birth, and not later than 72 hours"]'::jsonb, 3, '✔ 48 hours of birth, and not later than 72 hours: After 72 hours the risk of ventriculitis rises to about 37%, and delay risks worsening nerve and bladder function.

Why the other options are wrong:
✘ 6 months of birth: Far too late; infection risk is high.
✘ 2 weeks of birth: Too late.
✘ Only after the child starts walking: The defect must be closed early.'),
('PON 423 · Paediatric Surgery', 'While waiting for surgery, a newborn with myelomeningocele is positioned:', '["Supine directly on the sac", "Prone or on the side, with the sac protected by a sterile moist dressing or ring support", "Sitting upright", "In lithotomy"]'::jsonb, 1, '✔ Prone or on the side, with the sac protected by a sterile moist dressing or ring support: Lying on the sac could rupture or contaminate it.

Why the other options are wrong:
✘ Supine directly on the sac: This compresses and may rupture the sac.
✘ Sitting upright: This puts strain on the defect.
✘ In lithotomy: Not appropriate.'),
('PON 423 · Paediatric Surgery', 'During myelomeningocele surgery, a mild Trendelenburg (head-down) position is used to:', '["Help the baby breathe faster", "Improve the surgeon''s view of the brain", "Reduce CSF escape from the spinal canal and the risk of pneumocephalus", "Lower the baby''s blood pressure"]'::jsonb, 2, '✔ Reduce CSF escape from the spinal canal and the risk of pneumocephalus: Keeping the head slightly lower reduces CSF loss and air entering the head.

Why the other options are wrong:
✘ Lower the baby''s blood pressure: Not the aim.
✘ Help the baby breathe faster: Not the aim.
✘ Improve the surgeon''s view of the brain: The operation is on the spine.'),
('PON 423 · Paediatric Surgery', 'During skin preparation for myelomeningocele repair, the placode (exposed neural tissue) should be:', '["Kept free of povidone iodine and cleaned gently with saline", "Scrubbed with povidone iodine like the skin", "Dried with alcohol", "Left uncleaned"]'::jsonb, 0, '✔ Kept free of povidone iodine and cleaned gently with saline: Antiseptic can damage the delicate neural tissue.

Why the other options are wrong:
✘ Scrubbed with povidone iodine like the skin: This could injure the neural tissue.
✘ Dried with alcohol: Alcohol damages tissue.
✘ Left uncleaned: It is cleaned with saline.'),
('PON 423 · Paediatric Surgery', 'Cutting the filum terminale during myelomeningocele repair is done to:', '["Allow the child to walk immediately", "Reduce the risk of the cord becoming tethered later", "Stop bleeding", "Remove the whole spinal cord"]'::jsonb, 1, '✔ Reduce the risk of the cord becoming tethered later: A tethered cord is stretched as the child grows, causing nerve damage.

Why the other options are wrong:
✘ Stop bleeding: Not its purpose.
✘ Allow the child to walk immediately: Not a result of this step.
✘ Remove the whole spinal cord: The cord is preserved.'),
('PON 423 · Paediatric Surgery', 'Children with spina bifida should be treated as:', '["Allergic to saline", "Allergic to all antibiotics", "Needing no special precautions", "Latex allergic, using latex-free equipment"]'::jsonb, 3, '✔ Latex allergic, using latex-free equipment: Repeated exposure (catheters, surgery) makes latex allergy very common, and reactions can be severe.

Why the other options are wrong:
✘ Allergic to all antibiotics: Not true.
✘ Needing no special precautions: Latex precautions are needed.
✘ Allergic to saline: Not true.'),
('PON 423 · Paediatric Surgery', 'After myelomeningocele repair, the baby is nursed prone with the lower back slightly higher than the head to:', '["Prevent the baby from crying", "Allow breastfeeding", "Reduce the risk of CSF leak from the wound", "Encourage the wound to drain CSF"]'::jsonb, 2, '✔ Reduce the risk of CSF leak from the wound: Lower pressure at the wound helps it heal; CSF collection or leak may signal hydrocephalus needing urgent treatment.

Why the other options are wrong:
✘ Encourage the wound to drain CSF: Drainage of CSF from the wound is a complication, not a goal.
✘ Prevent the baby from crying: Not the reason.
✘ Allow breastfeeding: Not the reason.'),
('PON 423 · Paediatric Surgery', 'The commonest complication after myelomeningocele repair is:', '["Wound breakdown, usually from CSF leak", "Pneumothorax", "Deafness from ossicle damage", "Cleft palate"]'::jsonb, 0, '✔ Wound breakdown, usually from CSF leak: CSF leak impairs healing; meningitis with sepsis is the most dangerous, though rarer, complication.

Why the other options are wrong:
✘ Cleft palate: Unrelated.
✘ Deafness from ossicle damage: Unrelated.
✘ Pneumothorax: Unrelated.'),
('PON 423 · Paediatric Surgery', 'A condition commonly associated with myelomeningocele that may need a ventriculoperitoneal shunt is:', '["Cleft lip", "Hypospadias", "Hydrocephalus", "Pyloric stenosis"]'::jsonb, 2, '✔ Hydrocephalus: Abnormal CSF flow (often with Chiari II malformation) causes CSF to build up in the ventricles.

Why the other options are wrong:
✘ Hypospadias: A urogenital anomaly.
✘ Cleft lip: A facial anomaly.
✘ Pyloric stenosis: A gastric outlet problem.'),
('PON 423 · Paediatric Surgery', 'Fetal surgery for myelomeningocele is considered when the pregnancy is:', '["Before 8 weeks", "A single baby between 19 and 26 weeks, without other anomalies or maternal illness", "Any stage including labour", "Twins at 36 weeks"]'::jsonb, 1, '✔ A single baby between 19 and 26 weeks, without other anomalies or maternal illness: Surgery before 26 weeks may preserve nerve function and reduce the need for a shunt.

Why the other options are wrong:
✘ Twins at 36 weeks: Too late and not a singleton.
✘ Any stage including labour: Not appropriate.
✘ Before 8 weeks: The defect is not yet suitable for surgery.'),
('PON 423 · Paediatric Surgery', 'Which is a gastrointestinal congenital anomaly that may need surgery?', '["Hirschsprung''s disease", "Tetralogy of Fallot", "Talipes (club foot)", "Hypospadias"]'::jsonb, 0, '✔ Hirschsprung''s disease: Absent nerve cells in part of the bowel cause obstruction; surgery removes the abnormal segment.

Why the other options are wrong:
✘ Hypospadias: That is urogenital.
✘ Talipes (club foot): That is musculoskeletal.
✘ Tetralogy of Fallot: That is cardiac.'),
('PON 423 · Paediatric Surgery', 'Hypospadias is a congenital anomaly in which:', '["The oesophagus ends blindly", "The bowel protrudes through the umbilicus", "The skull is absent", "The urethral opening is on the underside of the penis"]'::jsonb, 3, '✔ The urethral opening is on the underside of the penis: It is repaired surgically, and circumcision is avoided because the foreskin may be needed for the repair.

Why the other options are wrong:
✘ The bowel protrudes through the umbilicus: That is omphalocele or gastroschisis.
✘ The oesophagus ends blindly: That is oesophageal atresia.
✘ The skull is absent: That is anencephaly.'),
('PON 423 · Paediatric Surgery', 'Congenital diaphragmatic hernia is classified among:', '["Urogenital anomalies", "Central nervous system anomalies", "Craniofacial anomalies", "Cardiorespiratory anomalies"]'::jsonb, 3, '✔ Cardiorespiratory anomalies: Abdominal organs move into the chest through a defect in the diaphragm, compressing the lungs.

Why the other options are wrong:
✘ Central nervous system anomalies: The diaphragm is not part of the CNS.
✘ Urogenital anomalies: Not urogenital.
✘ Craniofacial anomalies: Not craniofacial.'),
('PON 423 · Paediatric Surgery', 'Before surgery, a newborn''s clotting may be improved by giving:', '["Vitamin K", "Insulin", "Iron", "Vitamin C"]'::jsonb, 0, '✔ Vitamin K: Newborns have low vitamin K-dependent clotting factors; vitamin K reduces bleeding risk.

Why the other options are wrong:
✘ Vitamin C: Not related to clotting.
✘ Iron: Iron treats anaemia, not clotting.
✘ Insulin: Not related.'),
('PON 423 · Paediatric Surgery', 'Temperature control in neonatal surgery uses radiant heaters, incubators, warm blankets and fluid warmers because neonates:', '["Produce too much heat", "Cannot get hypothermia", "Need to be cooled during surgery", "Lose heat quickly through a large surface area and little fat"]'::jsonb, 3, '✔ Lose heat quickly through a large surface area and little fat: Hypothermia increases oxygen use, acidosis and clotting problems.

Why the other options are wrong:
✘ Cannot get hypothermia: They are especially prone to it.
✘ Produce too much heat: They lose heat easily.
✘ Need to be cooled during surgery: Routine cooling is not used.'),
('PON 423 · Paediatric Surgery', 'The "Five Steps to Safer Surgery" (NPSA, 2010) are:', '["Scrub, gown, glove, drape and cut", "Plan, do, check, act and repeat", "Airway, breathing, circulation, disability and exposure", "Briefing, sign in, time out, sign out and debriefing"]'::jsonb, 3, '✔ Briefing, sign in, time out, sign out and debriefing: These extend the WHO checklist with a team briefing before the list and a debriefing after it.

Why the other options are wrong:
✘ Scrub, gown, glove, drape and cut: These are sterile preparation steps.
✘ Airway, breathing, circulation, disability and exposure: That is the ABCDE assessment.
✘ Plan, do, check, act and repeat: That is a quality improvement cycle.'),
('PON 423 · Paediatric Surgery', 'Family-centred care in paediatric surgery means:', '["Making all decisions without the parents", "Treating parents as patients", "Involving parents closely and continuously in the child''s care", "Keeping parents away from the child to reduce stress"]'::jsonb, 2, '✔ Involving parents closely and continuously in the child''s care: Parents usually make decisions and judge satisfaction, so communication with them is essential.

Why the other options are wrong:
✘ Keeping parents away from the child to reduce stress: Separation increases stress.
✘ Treating parents as patients: The child is the patient; parents are partners.
✘ Making all decisions without the parents: Parents give consent for children.'),
('PON 423 · Paediatric Surgery', 'When dealing with anxious parents of a surgical child, the nurse should:', '["Use medical jargon so they trust you", "Explain the process, listen to their concerns, encourage questions and be honest", "Avoid answering questions to save time", "Share the child''s information with other parents"]'::jsonb, 1, '✔ Explain the process, listen to their concerns, encourage questions and be honest: Clear, honest communication in language they understand builds trust.

Why the other options are wrong:
✘ Avoid answering questions to save time: This increases anxiety.
✘ Use medical jargon so they trust you: Jargon confuses parents; health literacy matters.
✘ Share the child''s information with other parents: This breaks confidentiality.'),
('PON 423 · Paediatric Surgery', 'In paediatric care, patient satisfaction mainly reflects:', '["The child''s written feedback only", "The hospital''s profit", "The parents'' experience", "The surgeon''s opinion"]'::jsonb, 2, '✔ The parents'' experience: Parents complete evaluations and make decisions, so "treat the child, satisfy the parents" is the guiding idea.

Why the other options are wrong:
✘ The child''s written feedback only: Young children cannot usually complete evaluations.
✘ The surgeon''s opinion: Satisfaction reflects the family''s experience.
✘ The hospital''s profit: Not a measure of satisfaction.'),
('PON 417 · Maxillofacial Surgery', 'Hypodontia is the congenital absence of:', '["None; it means extra teeth", "All the teeth", "Up to six permanent teeth", "Six or more teeth"]'::jsonb, 2, '✔ Up to six permanent teeth: Hypodontia means 1 to 6 teeth fail to develop; oligodontia is 6 or more missing; anodontia is complete absence.

Why the other options are wrong:
✘ All the teeth: That is anodontia.
✘ Six or more teeth: That is oligodontia.
✘ None; it means extra teeth: Extra teeth is hyperdontia.'),
('PON 417 · Maxillofacial Surgery', 'Hyperdontia means:', '["Large teeth", "Extra (supernumerary) teeth beyond 20 baby or 32 adult teeth", "Very sensitive teeth", "Missing teeth"]'::jsonb, 1, '✔ Extra (supernumerary) teeth beyond 20 baby or 32 adult teeth: Extra teeth may cause crowding or impaction and are often extracted; it is linked with cleft lip/palate, Down syndrome and Gardner''s syndrome.

Why the other options are wrong:
✘ Very sensitive teeth: That is dentine hypersensitivity.
✘ Missing teeth: That is hypodontia.
✘ Large teeth: That is macrodontia.'),
('PON 417 · Maxillofacial Surgery', 'Facial clefting is the second most common congenital deformity after:', '["Club foot", "Hydrocephalus", "Hypospadias", "Polydactyly"]'::jsonb, 0, '✔ Club foot: The notes state clefting affects about 1 in 1000 births and is second only to club foot.

Why the other options are wrong:
✘ Hydrocephalus: Not as stated in the notes.
✘ Hypospadias: Not as stated.
✘ Polydactyly: Not as stated.'),
('PON 417 · Maxillofacial Surgery', 'In the Nagpur classification, Group III is:', '["Cleft palate only", "Cleft lip with alveolus only", "Cleft lip with cleft alveolus and cleft palate", "Cleft lip only"]'::jsonb, 2, '✔ Cleft lip with cleft alveolus and cleft palate: Group I is cleft lip only, Ia lip plus alveolus, II palate only, III lip plus alveolus plus palate.

Why the other options are wrong:
✘ Cleft lip only: That is Group I.
✘ Cleft palate only: That is Group II.
✘ Cleft lip with alveolus only: That is Group Ia.'),
('PON 417 · Maxillofacial Surgery', 'The "rule of 10" for cleft lip repair includes:', '["About 10 weeks of age, 10 g/dl haemoglobin, 10 lb weight and WBC under 10,000", "10 days of fasting before surgery", "10 hours old and 10 g weight", "10 years of age and 10 kg weight"]'::jsonb, 0, '✔ About 10 weeks of age, 10 g/dl haemoglobin, 10 lb weight and WBC under 10,000: Meeting these makes the infant fit for safer anaesthesia and repair.

Why the other options are wrong:
✘ 10 years of age and 10 kg weight: That is far too late for lip repair.
✘ 10 hours old and 10 g weight: Not realistic.
✘ 10 days of fasting before surgery: Never appropriate for an infant.'),
('PON 417 · Maxillofacial Surgery', 'Cleft palate repair is commonly planned at around:', '["10 to 18 months, before speech develops", "10 years", "The first day of life", "Adulthood only"]'::jsonb, 0, '✔ 10 to 18 months, before speech develops: Early repair (under 24 months) gives better speech and hearing; the soft palate may be repaired earlier.

Why the other options are wrong:
✘ 10 years: Too late for speech development.
✘ The first day of life: Too early; anaesthesia risk is high and tissues are small.
✘ Adulthood only: Speech would already be badly affected.'),
('PON 417 · Maxillofacial Surgery', 'When a baby has both cleft lip and cleft palate, the usual order of repair is:', '["Lip first, then palate later", "Both are left until adulthood", "Only the palate is repaired", "Palate first, then lip after 5 years"]'::jsonb, 0, '✔ Lip first, then palate later: The lip is repaired at about 3 months; the palate is repaired later, before speech develops.

Why the other options are wrong:
✘ Palate first, then lip after 5 years: Not the usual order.
✘ Both are left until adulthood: Early repair is standard.
✘ Only the palate is repaired: Both are repaired.'),
('PON 417 · Maxillofacial Surgery', 'The Millard technique for unilateral cleft lip repair uses:', '["Rotation-advancement flaps", "Bone grafting of the skull", "A double opposing Z-plasty of the palate", "A straight-line closure only"]'::jsonb, 0, '✔ Rotation-advancement flaps: The medial lip is rotated down and the lateral lip advanced across to close the cleft with a natural-looking lip.

Why the other options are wrong:
✘ A straight-line closure only: Straight-line repair is used mainly for bilateral clefts.
✘ A double opposing Z-plasty of the palate: That is the Furlow palatoplasty.
✘ Bone grafting of the skull: Not related.'),
('PON 417 · Maxillofacial Surgery', 'Furlow palatoplasty is also known as:', '["Caldwell-Luc operation", "Millard rotation-advancement", "Double opposing Z-plasty", "Tennison-Randall triangular flap"]'::jsonb, 2, '✔ Double opposing Z-plasty: It lengthens the soft palate and repositions the muscles to improve speech.

Why the other options are wrong:
✘ Millard rotation-advancement: That is a lip repair.
✘ Tennison-Randall triangular flap: That is a lip repair.
✘ Caldwell-Luc operation: That is a maxillary sinus operation.'),
('PON 417 · Maxillofacial Surgery', 'An EARLY complication after cleft palate repair that the nurse must watch for is:', '["Airway obstruction and bleeding", "Underdeveloped facial skeleton", "Oronasal fistula after months", "Velopharyngeal insufficiency years later"]'::jsonb, 0, '✔ Airway obstruction and bleeding: Swelling of the palate and tongue can block the airway in a small infant.

Why the other options are wrong:
✘ Velopharyngeal insufficiency years later: That is a late complication.
✘ Underdeveloped facial skeleton: A late complication.
✘ Oronasal fistula after months: A late complication.'),
('PON 417 · Maxillofacial Surgery', 'Feeding a baby with a cleft palate is helped by special nipples (Haberman or Pigeon) which work by:', '["Compression (positive pressure) instead of suction", "Feeding lying flat on the back", "Nasogastric tube in every case", "Strong suction from the baby"]'::jsonb, 0, '✔ Compression (positive pressure) instead of suction: The baby cannot form a seal to suck, so the nipple delivers milk when squeezed.

Why the other options are wrong:
✘ Strong suction from the baby: The cleft prevents effective suction.
✘ Nasogastric tube in every case: Many babies feed with special bottles.
✘ Feeding lying flat on the back: Babies are fed upright to reduce nasal regurgitation and aspiration.'),
('PON 417 · Maxillofacial Surgery', 'A priority nursing diagnosis for an infant with cleft palate is:', '["Constipation related to immobility", "Risk for falls related to walking", "Risk for aspiration related to difficulty coordinating swallowing", "Risk for hypertension"]'::jsonb, 2, '✔ Risk for aspiration related to difficulty coordinating swallowing: Milk can enter the nose and airway; feed upright, slowly, with frequent burping.

Why the other options are wrong:
✘ Risk for falls related to walking: Infants do not walk.
✘ Risk for hypertension: Not a priority problem.
✘ Constipation related to immobility: Not the priority.'),
('PON 417 · Ophthalmic Surgery', 'Anophthalmia is:', '["Being born with a very small cornea", "Being born without an eyeball", "Large cornea at birth", "Drooping of the upper lid"]'::jsonb, 1, '✔ Being born without an eyeball: The socket is empty; the child may need orbital expanders or a prosthesis.

Why the other options are wrong:
✘ Being born with a very small cornea: That is microcornea.
✘ Drooping of the upper lid: That is ptosis.
✘ Large cornea at birth: That is megalocornea.'),
('PON 417 · Ophthalmic Surgery', 'Buphthalmos ("ox eye") is:', '["Congenital glaucoma in children 0 to 5 years", "Absence of the eye", "Squint", "Cataract after trauma"]'::jsonb, 0, '✔ Congenital glaucoma in children 0 to 5 years: Raised pressure stretches the soft infant eye, making it large.

Why the other options are wrong:
✘ Absence of the eye: That is anophthalmia.
✘ Cataract after trauma: That is traumatic cataract.
✘ Squint: That is strabismus.'),
('PON 417 · Ophthalmic Surgery', 'Ptosis is:', '["Drooping of the upper eyelid", "Adhesion between the lids", "Misalignment of the eyes", "Outward turning of the lid margin"]'::jsonb, 0, '✔ Drooping of the upper eyelid: It may be congenital (maldeveloped levator palpebrae superioris) or due to injury.

Why the other options are wrong:
✘ Outward turning of the lid margin: That is ectropion.
✘ Adhesion between the lids: That is ankyloblepharon.
✘ Misalignment of the eyes: That is strabismus.'),
('PON 417 · Ophthalmic Surgery', 'Symblepharon is an adhesion between the:', '["Iris and lens", "Palpebral (lid) conjunctiva and bulbar (eyeball) conjunctiva", "Lens and cornea", "Upper and lower eyelid margins"]'::jsonb, 1, '✔ Palpebral (lid) conjunctiva and bulbar (eyeball) conjunctiva: It follows poor healing after chemical or thermal burns or infection.

Why the other options are wrong:
✘ Upper and lower eyelid margins: That is ankyloblepharon.
✘ Lens and cornea: Not the definition.
✘ Iris and lens: That is a posterior synechia.'),
('PON 417 · Ophthalmic Surgery', 'Retinoblastoma is:', '["A cataract in old age", "An age-related corneal ring", "Inflammation of the eyelid", "A malignant tumour of the retina in children aged about 0 to 5 years"]'::jsonb, 3, '✔ A malignant tumour of the retina in children aged about 0 to 5 years: It may show as a white pupil (leukocoria) and is linked to genetic changes.

Why the other options are wrong:
✘ A cataract in old age: That is senile cataract.
✘ Inflammation of the eyelid: That is blepharitis.
✘ An age-related corneal ring: That is arcus senilis.'),
('PON 417 · Ophthalmic Surgery', 'Glaucoma is called the "silent thief of sight" because:', '["Open-angle glaucoma often has no symptoms until vision is lost", "It can be completely cured with one injection", "It affects only children", "It always causes severe pain from the start"]'::jsonb, 0, '✔ Open-angle glaucoma often has no symptoms until vision is lost: Damage to the optic nerve and visual field happens gradually and painlessly, so it is found only on eye examination.

Why the other options are wrong:
✘ It always causes severe pain from the start: Acute angle-closure is painful, but the common open-angle type is painless.
✘ It can be completely cured with one injection: Glaucoma can be managed but not cured.
✘ It affects only children: It affects all ages.'),
('PON 417 · Ophthalmic Surgery', 'Glaucoma is the second leading cause of blindness after:', '["Conjunctivitis", "Retinoblastoma", "Ptosis", "Cataract"]'::jsonb, 3, '✔ Cataract: The notes state cataract is the leading cause and glaucoma is second; glaucoma is more common in Black people.

Why the other options are wrong:
✘ Retinoblastoma: Not as stated.
✘ Ptosis: Ptosis rarely causes blindness.
✘ Conjunctivitis: Not as stated.'),
('PON 417 · Ophthalmic Surgery', 'Acute angle-closure glaucoma typically presents with:', '["Gradual painless loss over years", "Itching of the lids only", "Severe eye pain, headache, nausea or abdominal pain and a sudden rise in pressure", "No symptoms at all"]'::jsonb, 2, '✔ Severe eye pain, headache, nausea or abdominal pain and a sudden rise in pressure: The drainage angle is blocked suddenly; it is an emergency that can threaten the eye.

Why the other options are wrong:
✘ No symptoms at all: That describes open-angle glaucoma.
✘ Gradual painless loss over years: That is open-angle glaucoma.
✘ Itching of the lids only: Not typical.'),
('PON 417 · Ophthalmic Surgery', 'A drug-related cause of glaucoma is:', '["Folic acid", "Indiscriminate use of steroids", "Vitamin A", "Paracetamol"]'::jsonb, 1, '✔ Indiscriminate use of steroids: Long-term steroid eye drops or systemic steroids can raise intraocular pressure.

Why the other options are wrong:
✘ Folic acid: Not a cause.
✘ Vitamin A: Not a cause.
✘ Paracetamol: Not a cause.'),
('PON 417 · Ophthalmic Surgery', 'Xerophthalmia in children is due to deficiency of:', '["Vitamin D", "Vitamin K", "Vitamin A", "Vitamin C"]'::jsonb, 2, '✔ Vitamin A: Vitamin A deficiency dries the conjunctiva and cornea and can cause blindness.

Why the other options are wrong:
✘ Vitamin C: Causes scurvy.
✘ Vitamin D: Causes rickets.
✘ Vitamin K: Causes bleeding.'),
('PON 417 · Ophthalmic Surgery', 'Pterygium is:', '["A wing-shaped fold of conjunctiva growing onto the cornea", "Inflammation of the lacrimal sac", "A white ring around the cornea in old age", "A yellow patch on the conjunctiva that does not reach the cornea"]'::jsonb, 0, '✔ A wing-shaped fold of conjunctiva growing onto the cornea: It grows in the exposed area between the lids, often linked with sun and dust exposure.

Why the other options are wrong:
✘ A yellow patch on the conjunctiva that does not reach the cornea: That is pinguecula.
✘ A white ring around the cornea in old age: That is arcus senilis.
✘ Inflammation of the lacrimal sac: That is dacryocystitis.'),
('PON 417 · Ophthalmic Surgery', 'Dacryocystitis presents with watering of the eye (epiphora) because:', '["The retina is detached", "The lacrimal drainage (nasolacrimal duct) is blocked or infected", "The eyelid droops", "The lens is cloudy"]'::jsonb, 1, '✔ The lacrimal drainage (nasolacrimal duct) is blocked or infected: Tears cannot drain to the nose, so they overflow onto the cheek.

Why the other options are wrong:
✘ The lens is cloudy: That is cataract.
✘ The eyelid droops: That is ptosis.
✘ The retina is detached: Detachment causes flashes and a curtain over vision, not watering.'),
('PON 417 · Trauma & Orthopaedics', 'The adult human skeleton has:', '["206 bones", "80 bones", "106 bones", "300 bones"]'::jsonb, 0, '✔ 206 bones: Adults have 206 bones; children have more (about 270 to 300) because some bones fuse as they grow.

Why the other options are wrong:
✘ 106 bones: Too few.
✘ 300 bones: This is closer to the number in a newborn.
✘ 80 bones: This is the number in the axial skeleton only.'),
('PON 417 · Trauma & Orthopaedics', 'The axial skeleton (80 bones) includes:', '["The skull, vertebral column and rib cage", "Only the skull", "The shoulders and pelvis", "The arms and legs"]'::jsonb, 0, '✔ The skull, vertebral column and rib cage: These form the central axis and protect the brain, spinal cord and thoracic organs.

Why the other options are wrong:
✘ The arms and legs: These are appendicular.
✘ The shoulders and pelvis: These girdles are appendicular.
✘ Only the skull: The axial skeleton is more than the skull.'),
('PON 417 · Trauma & Orthopaedics', 'The appendicular skeleton (126 bones) mainly enables:', '["Breathing only", "Production of hormones", "Movement", "Protection of the brain"]'::jsonb, 2, '✔ Movement: It includes the upper and lower limbs, shoulder girdle and pelvis.

Why the other options are wrong:
✘ Protection of the brain: The skull (axial) protects the brain.
✘ Breathing only: The rib cage (axial) mainly assists breathing.
✘ Production of hormones: Not its main role.'),
('PON 417 · Trauma & Orthopaedics', 'Arthrodesis means:', '["Replacement of a joint", "Surgical fusion of a joint to eliminate motion", "Incision into a joint", "Looking into a joint with an endoscope"]'::jsonb, 1, '✔ Surgical fusion of a joint to eliminate motion: It relieves pain from a destroyed joint at the cost of movement.

Why the other options are wrong:
✘ Replacement of a joint: That is arthroplasty.
✘ Looking into a joint with an endoscope: That is arthroscopy.
✘ Incision into a joint: That is arthrotomy.'),
('PON 417 · Trauma & Orthopaedics', 'Arthroplasty is:', '["Cutting a bone", "Surgical reconstruction or replacement of a joint", "Fusion of a joint", "Removal of dead tissue"]'::jsonb, 1, '✔ Surgical reconstruction or replacement of a joint: Total hip and knee replacements are arthroplasties.

Why the other options are wrong:
✘ Fusion of a joint: That is arthrodesis.
✘ Cutting a bone: That is osteotomy.
✘ Removal of dead tissue: That is debridement.'),
('PON 417 · Trauma & Orthopaedics', 'ORIF stands for:', '["Osteotomy with rigid internal fusion", "Orthopaedic review in forty days", "Open reduction and internal fixation", "Open removal of internal fragments"]'::jsonb, 2, '✔ Open reduction and internal fixation: The fracture is exposed, realigned and held with plates, screws, wires or nails.

Why the other options are wrong:
✘ Orthopaedic review in forty days: Not a meaning.
✘ Open removal of internal fragments: Not the meaning.
✘ Osteotomy with rigid internal fusion: Not the meaning.'),
('PON 417 · Trauma & Orthopaedics', 'Intramedullary nailing involves:', '["Wrapping the limb in plaster of Paris", "Inserting a nail into the medullary canal of a long bone", "Placing pins outside the skin connected to a frame", "Cutting and realigning a bone"]'::jsonb, 1, '✔ Inserting a nail into the medullary canal of a long bone: It is used for femoral and tibial shaft fractures and allows early mobilisation.

Why the other options are wrong:
✘ Placing pins outside the skin connected to a frame: That is external fixation.
✘ Wrapping the limb in plaster of Paris: That is casting.
✘ Cutting and realigning a bone: That is osteotomy.'),
('PON 417 · Trauma & Orthopaedics', 'An external fixator is a device that:', '["Holds bone fragments with pins connected to a frame outside the skin", "Is placed inside the bone marrow cavity", "Replaces a joint", "Is a plaster cast"]'::jsonb, 0, '✔ Holds bone fragments with pins connected to a frame outside the skin: It is useful in open fractures and soft-tissue injury; pin sites need regular care to prevent infection.

Why the other options are wrong:
✘ Is placed inside the bone marrow cavity: That is an intramedullary nail.
✘ Is a plaster cast: A cast is external but not a fixator.
✘ Replaces a joint: That is an arthroplasty.'),
('PON 417 · Trauma & Orthopaedics', 'The LRS (Limb Reconstruction System) is:', '["A type of plaster cast", "An internal knee replacement", "A spinal brace", "A modular monolateral external fixator for lengthening, deformity correction and complex fractures"]'::jsonb, 3, '✔ A modular monolateral external fixator for lengthening, deformity correction and complex fractures: It can compress or distract bone with clamps and screws.

Why the other options are wrong:
✘ A type of plaster cast: It is an external fixator.
✘ An internal knee replacement: It is external.
✘ A spinal brace: Not the definition.'),
('PON 417 · Trauma & Orthopaedics', 'Avascular necrosis (AVN) is:', '["Bone death due to loss of blood supply", "Partial dislocation", "Infection of bone", "Inflammation of a bursa"]'::jsonb, 0, '✔ Bone death due to loss of blood supply: The femoral head after a displaced neck-of-femur fracture is a classic site.

Why the other options are wrong:
✘ Inflammation of a bursa: That is bursitis.
✘ Partial dislocation: That is subluxation.
✘ Infection of bone: That is osteomyelitis.'),
('PON 417 · Trauma & Orthopaedics', 'Subluxation means:', '["A fracture through the joint", "Partial dislocation of a joint", "Fusion of a joint", "Complete separation of the joint surfaces"]'::jsonb, 1, '✔ Partial dislocation of a joint: The joint surfaces are still partly in contact, unlike a full dislocation.

Why the other options are wrong:
✘ Complete separation of the joint surfaces: That is dislocation.
✘ A fracture through the joint: That is an intra-articular fracture.
✘ Fusion of a joint: That is arthrodesis.'),
('PON 417 · Trauma & Orthopaedics', 'Carpal tunnel syndrome is compression of the:', '["Sciatic nerve", "Ulnar nerve at the elbow", "Median nerve at the wrist", "Radial nerve in the arm"]'::jsonb, 2, '✔ Median nerve at the wrist: It causes pain, tingling and weakness in the thumb, index and middle fingers.

Why the other options are wrong:
✘ Ulnar nerve at the elbow: That is cubital tunnel syndrome.
✘ Radial nerve in the arm: Radial nerve palsy causes wrist drop.
✘ Sciatic nerve: That causes sciatica.'),
('PON 417 · Trauma & Orthopaedics', 'The abbreviation NWB on an orthopaedic order means:', '["Neurovascular well-being", "Normal weight bearing", "No wound bandage", "Non-weight bearing"]'::jsonb, 3, '✔ Non-weight bearing: The patient must put no weight on the limb; TTWB is toe-touch, PWB partial and WBAT weight bearing as tolerated.

Why the other options are wrong:
✘ Normal weight bearing: Not the meaning.
✘ No wound bandage: Not the meaning.
✘ Neurovascular well-being: Not the meaning.'),
('PON 417 · Trauma & Orthopaedics', 'In orthopaedics, PROM means:', '["Prone rest on mattress", "Passive range of motion", "Post-reduction orthopaedic management", "Partial range of motion"]'::jsonb, 1, '✔ Passive range of motion: The limb is moved by someone else (or a machine) without the patient''s effort; AROM is active range of motion.

Why the other options are wrong:
✘ Partial range of motion: Not the meaning.
✘ Post-reduction orthopaedic management: Not the meaning.
✘ Prone rest on mattress: Not the meaning.'),
('PON 417 · Trauma & Orthopaedics', 'Abduction is movement:', '["That turns the palm up", "Toward the midline", "That decreases the angle at a joint", "Away from the midline of the body"]'::jsonb, 3, '✔ Away from the midline of the body: For example, lifting the arm out to the side; adduction brings it back toward the midline.

Why the other options are wrong:
✘ Toward the midline: That is adduction.
✘ That decreases the angle at a joint: That is flexion.
✘ That turns the palm up: That is supination.'),
('PON 417 · Trauma & Orthopaedics', 'Supination of the forearm:', '["Turns the palm downward", "Bends the elbow", "Moves the arm away from the body", "Turns the palm upward or forward"]'::jsonb, 3, '✔ Turns the palm upward or forward: Like holding a bowl of soup; pronation turns the palm downward.

Why the other options are wrong:
✘ Turns the palm downward: That is pronation.
✘ Bends the elbow: That is flexion.
✘ Moves the arm away from the body: That is abduction.'),
('PON 417 · Trauma & Orthopaedics', 'Kyphosis is:', '["Fusion of vertebrae", "Sideways curve of the spine", "Excessive outward rounding of the thoracic spine (hump)", "Excessive inward curve of the lumbar spine"]'::jsonb, 2, '✔ Excessive outward rounding of the thoracic spine (hump): Lordosis is an exaggerated inward lumbar curve; scoliosis is a sideways curve.

Why the other options are wrong:
✘ Excessive inward curve of the lumbar spine: That is lordosis ("swayback").
✘ Sideways curve of the spine: That is scoliosis.
✘ Fusion of vertebrae: That is spinal fusion.'),
('PON 417 · Trauma & Orthopaedics', 'Discectomy is:', '["Fusion of two vertebrae", "Removal of a meniscus", "Removal of the herniated part of an intervertebral disc pressing on a nerve root or spinal cord", "Inserting a nail into a long bone"]'::jsonb, 2, '✔ Removal of the herniated part of an intervertebral disc pressing on a nerve root or spinal cord: It relieves nerve compression causing pain or weakness.

Why the other options are wrong:
✘ Fusion of two vertebrae: That is spinal fusion.
✘ Removal of a meniscus: That is meniscectomy.
✘ Inserting a nail into a long bone: That is intramedullary nailing.'),
('PON 417 · Trauma & Orthopaedics', 'The word "orthopaedics" comes from Greek words meaning:', '["\"Bone healer\"", "\"Old bones\"", "\"Joint cutter\"", "\"Straight child\""]'::jsonb, 3, '✔ "Straight child": Orthos = straight, paidios = child; the term was coined by Nicolas Andry in 1741, focused on correcting children''s deformities.

Why the other options are wrong:
✘ "Bone healer": Not the literal meaning.
✘ "Joint cutter": Not the meaning.
✘ "Old bones": Not the meaning.'),
('PON 417 · Trauma & Orthopaedics', 'The person who coined the term "orthopaedics" in 1741 is:', '["Hugh Owen Thomas", "Joseph Lister", "Nicolas Andry", "Hippocrates"]'::jsonb, 2, '✔ Nicolas Andry: His book "Orthopédie" was about preventing and correcting deformities in children; his "Andry tree" (crooked sapling tied to a stake) became the symbol of orthopaedics.

Why the other options are wrong:
✘ Hippocrates: Hippocrates set out early principles of fracture and dislocation management.
✘ Hugh Owen Thomas: Known as the father of British orthopaedics; he designed the Thomas splint.
✘ Joseph Lister: Lister introduced antiseptic surgery.'),
('PON 417 · Trauma & Orthopaedics', 'Hugh Owen Thomas is best known for:', '["Coining the word orthopaedics", "The Thomas splint, which greatly reduced deaths from femoral fractures", "Discovering X-rays", "Inventing the operating microscope"]'::jsonb, 1, '✔ The Thomas splint, which greatly reduced deaths from femoral fractures: He is called the father of British orthopaedics and revolutionised fracture immobilisation.

Why the other options are wrong:
✘ Coining the word orthopaedics: That was Nicolas Andry.
✘ Discovering X-rays: That was Wilhelm Röntgen.
✘ Inventing the operating microscope: Not related.'),
('PON 417 · Trauma & Orthopaedics', 'The core goals of orthopaedic surgery include:', '["Avoiding all casts and braces", "Removing all joints in old age", "Relieving pain, restoring function and improving quality of life", "Keeping all patients on bed rest"]'::jsonb, 2, '✔ Relieving pain, restoring function and improving quality of life: Aims also include correcting deformity, treating injuries and managing degenerative disease.

Why the other options are wrong:
✘ Removing all joints in old age: Not a goal.
✘ Keeping all patients on bed rest: Early mobility is usually encouraged.
✘ Avoiding all casts and braces: Non-operative care is part of orthopaedics.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Colour coding of emergency surgical cases is mainly used to:', '["Choose the colour of theatre gowns", "Decide the patient''s diet", "Label medication syringes", "Communicate urgency and shorten the decision-to-theatre time"]'::jsonb, 3, '✔ Communicate urgency and shorten the decision-to-theatre time: A shared colour language helps theatre teams prioritise cases and allocate staff and rooms.

Why the other options are wrong:
✘ Choose the colour of theatre gowns: Not the purpose.
✘ Label medication syringes: Syringe labels use a separate colour system.
✘ Decide the patient''s diet: Not related.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In the colour coding system, a RED case must reach theatre within:', '["72 hours", "24 hours", "8 hours", "2 hours"]'::jsonb, 3, '✔ 2 hours: Red is an acute emergency threatening life or limb, e.g. extradural haemorrhage, threatened airway, unstable trauma, torsion of the testis.

Why the other options are wrong:
✘ 8 hours: That is yellow.
✘ 24 hours: That is green.
✘ 72 hours: That is blue.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A haemodynamically stable patient with a perforated viscus or leaking ectopic pregnancy is coded:', '["Red (within 2 hours)", "Green (within 24 hours)", "Blue (within 72 hours)", "Yellow (within 8 hours)"]'::jsonb, 3, '✔ Yellow (within 8 hours): Yellow cases are stable but need surgery soon or life is threatened or morbidity increased.

Why the other options are wrong:
✘ Red (within 2 hours): Red is for immediate threat to life or limb, e.g. an unstable patient.
✘ Green (within 24 hours): Green is for conditions like acute appendicitis or an abscess.
✘ Blue (within 72 hours): Blue is semi-urgent, e.g. secondary suturing.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Acute appendicitis in a stable patient is usually coded:', '["Green (within 24 hours)", "Red (within 2 hours)", "Not coded at all", "Blue (within 72 hours)"]'::jsonb, 0, '✔ Green (within 24 hours): Green cases need surgery within 24 hours to avoid increased morbidity, e.g. abscess, cholecystitis, laceration.

Why the other options are wrong:
✘ Red (within 2 hours): Not usually immediately life threatening.
✘ Blue (within 72 hours): Waiting 72 hours risks perforation.
✘ Not coded at all: It is an urgent case.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Secondary suturing or tracheostomy for prolonged ventilation is coded:', '["Red", "Blue (within 72 hours)", "Yellow", "Green"]'::jsonb, 1, '✔ Blue (within 72 hours): Blue is semi-urgent: stable patients who should not leave hospital without the operation.

Why the other options are wrong:
✘ Red: Not life or limb threatening.
✘ Yellow: Not that urgent.
✘ Green: Green is within 24 hours.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A case can be UPGRADED in category when:', '["The surgeon is tired", "The theatre is free in the evening", "The patient is a staff member", "The patient has significant medical/anaesthetic risk, is at an age extreme, or has waited more than double the recommended time"]'::jsonb, 3, '✔ The patient has significant medical/anaesthetic risk, is at an age extreme, or has waited more than double the recommended time: For example, yellow waiting over 16 hours or green over 48 hours.

Why the other options are wrong:
✘ The surgeon is tired: Not a reason.
✘ The theatre is free in the evening: Not a reason.
✘ The patient is a staff member: Priority is clinical, not personal.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'During surgery, a "red" situation such as cardiac arrest or airway obstruction requires:', '["Soft background music and relaxed chatting", "Waiting for the end of the case", "Leaving the room", "Speed, accuracy and no jokes"]'::jsonb, 3, '✔ Speed, accuracy and no jokes: Everyone focuses on the crisis; humour is inappropriate at such times.

Why the other options are wrong:
✘ Soft background music and relaxed chatting: That suits a routine (yellow) phase.
✘ Leaving the room: Staff must stay and help.
✘ Waiting for the end of the case: Crises need immediate action.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Appropriate use of humour in the operating room can:', '["Replace safety checks", "Relieve anxiety and build team relationships when used at the right time", "Be used to mock unconscious patients", "Be used during a cardiac arrest"]'::jsonb, 1, '✔ Relieve anxiety and build team relationships when used at the right time: Humour must never be at the patient''s expense or during critical moments.

Why the other options are wrong:
✘ Replace safety checks: Never.
✘ Be used during a cardiac arrest: Inappropriate during emergencies.
✘ Be used to mock unconscious patients: Unprofessional and disrespectful.'),
('GSO 410 · Occupational Health & Ergonomics', 'Workstation design means:', '["Making every worker stand all day", "Buying the most expensive chair", "Choosing the colour of the walls", "Arranging equipment and tools so the worker can reach them without undue physical strain"]'::jsonb, 3, '✔ Arranging equipment and tools so the worker can reach them without undue physical strain: A good workstation is healthy, comfortable and efficient.

Why the other options are wrong:
✘ Choosing the colour of the walls: Colour is only one small factor.
✘ Buying the most expensive chair: Fit to the user and task matters more than cost.
✘ Making every worker stand all day: Positions should suit the task and person.'),
('GSO 410 · Occupational Health & Ergonomics', 'A principle of workstation design is that frequently used items should be:', '["Kept in another room", "Placed conveniently within easy reach", "Stored on the highest shelf", "Arranged randomly"]'::jsonb, 1, '✔ Placed conveniently within easy reach: This reduces unnecessary motion and strain.

Why the other options are wrong:
✘ Stored on the highest shelf: Reaching high repeatedly strains the shoulders.
✘ Kept in another room: This increases movement and fatigue.
✘ Arranged randomly: Items used in sequence should be grouped in order of use.'),
('GSO 410 · Occupational Health & Ergonomics', 'The recommended computer screen height is:', '["On the floor", "Well above eye level", "At, but not higher than, eye level", "Behind the user"]'::jsonb, 2, '✔ At, but not higher than, eye level: A higher screen forces neck extension; bifocal wearers may need it lower.

Why the other options are wrong:
✘ Well above eye level: This strains the neck.
✘ On the floor: This forces static neck flexion.
✘ Behind the user: Not usable.'),
('GSO 410 · Occupational Health & Ergonomics', 'Keyboard and mouse height should allow:', '["Shoulders raised and wrists bent back", "Typing with elbows above the head", "Arms fully stretched forward", "Relaxed shoulders, elbows bent and forearms and wrists about parallel to the floor"]'::jsonb, 3, '✔ Relaxed shoulders, elbows bent and forearms and wrists about parallel to the floor: Neutral wrist position reduces strain injuries.

Why the other options are wrong:
✘ Shoulders raised and wrists bent back: This causes neck, shoulder and wrist strain.
✘ Arms fully stretched forward: This increases static load.
✘ Typing with elbows above the head: Not ergonomic.'),
('GSO 410 · Occupational Health & Ergonomics', 'Fatigue from static load (holding one position for long) is reduced by:', '["Lifting heavier items", "Leaning forward constantly", "Changing position and orientation of the work area regularly", "Staying still for as long as possible"]'::jsonb, 2, '✔ Changing position and orientation of the work area regularly: Movement relieves muscles held in one position.

Why the other options are wrong:
✘ Staying still for as long as possible: This increases static load.
✘ Lifting heavier items: This adds force, not relief.
✘ Leaning forward constantly: This increases disc pressure and neck strain.'),
('GSO 410 · Occupational Health & Ergonomics', 'A danger of poor workstation design is:', '["Better posture", "Improved productivity", "Musculoskeletal disorders of the neck and shoulders from static neck flexion and repeated arm elevation", "Fewer errors"]'::jsonb, 2, '✔ Musculoskeletal disorders of the neck and shoulders from static neck flexion and repeated arm elevation: These are common work-related injuries.

Why the other options are wrong:
✘ Improved productivity: Poor design lowers productivity.
✘ Better posture: Poor design worsens posture.
✘ Fewer errors: Poor design increases errors.'),
('GSO 410 · Occupational Health & Ergonomics', 'A good chair at a workstation should:', '["Be the same height for everyone", "Have no back rest", "Support the lower back and avoid pressure on the back of the thighs", "Press firmly behind the knees"]'::jsonb, 2, '✔ Support the lower back and avoid pressure on the back of the thighs: Lumbar support and correct seat depth reduce back pain and circulation problems.

Why the other options are wrong:
✘ Have no back rest: This removes support.
✘ Press firmly behind the knees: This compresses vessels and nerves.
✘ Be the same height for everyone: Seating should be adjustable.'),
('GSO 410 · Occupational Health & Ergonomics', 'According to research on healthy ageing, by 2030 how many people in the world will be aged 60 or over?', '["9 in 10", "1 in 6", "1 in 2", "1 in 100"]'::jsonb, 1, '✔ 1 in 6: The WHO projects 1 in 6 people will be 60 or over by 2030, with most older people living in low- and middle-income countries by 2050.

Why the other options are wrong:
✘ 1 in 100: Far too low.
✘ 1 in 2: Too high.
✘ 9 in 10: Not realistic.'),
('GSO 410 · Occupational Health & Ergonomics', 'Loss of muscle mass and strength with age is called:', '["Sarcopenia", "Arthrodesis", "Osteoporosis", "Kyphosis"]'::jsonb, 0, '✔ Sarcopenia: Regular exercise, especially resistance training, reduces sarcopenia.

Why the other options are wrong:
✘ Osteoporosis: That is loss of bone density.
✘ Arthrodesis: That is joint fusion.
✘ Kyphosis: That is spinal rounding.'),
('GSO 410 · Occupational Health & Ergonomics', 'Irisin, an exercise-induced hormone, benefits the ageing brain by:', '["Increasing amyloid-beta deposits", "Raising insulin resistance", "Converting brown fat to white fat", "Increasing BDNF in the hippocampus, improving memory and neuronal survival"]'::jsonb, 3, '✔ Increasing BDNF in the hippocampus, improving memory and neuronal survival: Exercise raises FNDC5/irisin, which supports learning and may suppress amyloid-beta build-up.

Why the other options are wrong:
✘ Increasing amyloid-beta deposits: Irisin suppresses amyloid build-up.
✘ Converting brown fat to white fat: It converts white fat to brown fat.
✘ Raising insulin resistance: It lowers insulin resistance.'),
('GSO 410 · Occupational Health & Ergonomics', 'Which type of exercise is reported as most beneficial for thinking (neurocognition) in mild cognitive impairment?', '["Aerobic exercise", "Only video games", "Only stretching", "No exercise at all"]'::jsonb, 0, '✔ Aerobic exercise: Studies cited found aerobic exercise more helpful for cognition than strength training alone.

Why the other options are wrong:
✘ No exercise at all: Sedentary behaviour is linked to lower cognitive performance.
✘ Only stretching: Stretching alone was not highlighted as best.
✘ Only video games: Not an exercise.'),
('GSO 410 · Occupational Health & Ergonomics', 'Research cited in the healthy ageing notes found that each additional 1000 daily steps is associated with about:', '["90% lower mortality", "15% higher mortality", "No change in mortality", "15% lower mortality"]'::jsonb, 3, '✔ 15% lower mortality: A 500-step increase was linked to about 7% lower mortality.

Why the other options are wrong:
✘ 15% higher mortality: More steps lower, not raise, mortality.
✘ No change in mortality: More steps were associated with lower mortality.
✘ 90% lower mortality: Overstated.'),
('GSO 410 · Occupational Health & Ergonomics', 'The healthy ageing notes recommend physical activity of at least:', '["30 minutes a month", "30 minutes a day", "Only in childhood", "5 minutes a week"]'::jsonb, 1, '✔ 30 minutes a day: Daily activity reduces sedentary time and protects against obesity, diabetes, heart disease and high blood pressure.

Why the other options are wrong:
✘ 30 minutes a month: Far too little.
✘ 5 minutes a week: Far too little.
✘ Only in childhood: Activity should continue throughout life.'),
('GSO 410 · Occupational Health & Ergonomics', 'Senile emphysema in older adults results from:', '["Smoking only", "Increased lung elasticity", "Degeneration of elastic fibres around alveolar ducts with early small airway closure and air trapping", "Excess surfactant"]'::jsonb, 2, '✔ Degeneration of elastic fibres around alveolar ducts with early small airway closure and air trapping: This starts around age 50 and reduces vital capacity.

Why the other options are wrong:
✘ Smoking only: It occurs with age even without smoking.
✘ Increased lung elasticity: Elasticity decreases.
✘ Excess surfactant: Not the cause.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Perioperative Class Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );


-- Study Notes: 11 new revision cards from the same class notes.
insert into public.study_notes (banner, bullets, sort_order, programme)
values
('PON 415: ENT EAR SURGERY (MASTOID, MYRINGOTOMY)', '["Hearing = ''watchdog of the senses'': last to go at sleep, first to return. Eardrum layers: skin, fibrous, mucous.", "Eustachian tube links middle ear to nasopharynx (pressure balance). Adult ear canal ≈ 2.5 cm, S-shaped; wax is acidic and traps debris.", "Macewen''s triangle = surface marking of the mastoid antrum (antrum ≈ 1.5 cm deep).", "Simple mastoidectomy clears mastoid cells, middle ear untouched (hearing kept). Radical: one cavity, all ossicles out except the stapes footplate. Modified radical keeps/rebuilds hearing.", "Sinus plate bleed → gelfoam under pressure. Tegmen (dural) breach → CSF leak: pack, head up, antibiotics.", "Facial palsy immediately after surgery → urgent decompression; palsy after 24–48 h = oedema → steroids.", "Myringotomy = incision of the drum (posteroinferior) ± grommet. Myringoplasty = drum repair; ossiculoplasty = ossicles; tympanoplasty = hearing mechanism."]'::jsonb, 17, 'periop'),
('PON 415: ENT NOSE & SINUS SURGERY', '["SMR for symptomatic deviated septum; not under 18 yrs, not asymptomatic, not in acute URTI. Septoplasty is conservative (children).", "Nasal packs out at 48 h; no forceful nose blowing or straining. Complications: haematoma, abscess, perforation, adhesions, CSF rhinorrhoea (cribriform plate).", "Caldwell-Luc: opens the anterior wall of the maxillary antrum (sublabial). Not in children (unerupted teeth). Infraorbital nerve injury → numb cheek.", "Local infiltration: 2% lignocaine with adrenaline (less bleeding, longer block).", "FESS clears the ostiomeatal complex to restore drainage. Risks: orbital/optic nerve/carotid injury, CSF leak, adhesions. Mucormycosis needs an external approach.", "Polypectomy under LA: nothing by mouth for 3 h; complications include bleeding, adhesions, recurrence."]'::jsonb, 18, 'periop'),
('PON 415: TONSILS, ADENOIDS & TRACHEOSTOMY', '["Adenoidectomy: St Clair-Thompson curette, Boyle-Davis gag; contraindicated in cleft/short palate. Blind procedure → incomplete removal possible.", "Tonsillectomy: Rose position (neck extended, sandbag under shoulders). Not under 5 yrs or during acute tonsillitis.", "After tonsillectomy: tonsillar (lateral, head-low) position; frequent swallowing + rising pulse = bleeding. Reactionary bleed < 48 h; secondary ≈ day 5–10 (infection).", "Diet: cold, non-fizzy items for 48 h, then lukewarm soft diet.", "Tracheostomy: neck extended; opening at about the 3rd ring, below the thyroid isthmus. High = before laryngectomy; low = laryngeal papillomatosis.", "Suction only while withdrawing; humidify (nose bypassed); call bell, pen and paper, spare tube and dilator at bedside.", "Complications: bleeding, apnoea from CO₂ wash-out (give carbogen), surgical emphysema, decannulation, stenosis. Decannulate after 24 h of tolerated blocking."]'::jsonb, 19, 'periop'),
('PON 421: GYNAECOLOGICAL SURGERY ESSENTIALS', '["Adnexa = tubes + ovaries. Ampulla = commonest ectopic site. Cardinal ligament = strongest uterine support; round ligament → deep inguinal ring.", "Ureter runs under the uterine artery near the cervix: identify before clamping.", "Prep the abdomen before the vagina with separate trays; remove clots before vaginal prep.", "Lithotomy: raise and lower both legs together; armboards < 90°, palms up.", "Hysteroscopy: watch fluid in/out; report a deficit ≥ 500 ml (hyponatraemia). Rinse dextran (Hyskon) off instruments at once.", "D&C: uterine sound, Hegar dilators, curette. Suction curettage: 1 mm cannula per week of pregnancy; treatment of choice for molar pregnancy.", "Cystocele = bladder (anterior repair); rectocele = rectum (posterior repair); enterocele = small bowel in the pouch."]'::jsonb, 20, 'periop'),
('PON 421: OBSTETRIC SURGERY & DRUGS', '["Pregnant patient: wedge under the right hip (left tilt) to relieve aortocaval compression.", "Maternal arrest: paddles one rib space higher; deliver within 5 minutes for the best outcome.", "Cerclage (Shirodkar buried at the internal os; McDonald not buried) for an incompetent cervix; remove at ≈ 37 weeks.", "Ruptured ectopic: severe pain, tachycardia, hypotension, shoulder-tip pain. Methotrexate destroys trophoblast; follow hCG.", "Oxytocin (Pitocin) contracts the uterus. Vasopressin (Pitressin) reduces bleeding. Never confuse them.", "Magnesium sulphate: check knee reflexes (lost first in toxicity); calcium gluconate is the antidote.", "Emergency CS with no initial count → X-ray before leaving theatre. Amniotic fluid embolism: sudden dyspnoea, hypotension, collapse."]'::jsonb, 21, 'periop'),
('PON 423: NEUROLOGICAL INVESTIGATIONS & THE NEURO THEATRE', '["First step: history and neurological examination (GCS, cranial nerves, motor, sensory, reflexes; Babinski = pathological).", "CT: fast, best in emergencies (bleeds, fractures). MRI: soft-tissue detail; screen for metal/pacemaker/claustrophobia.", "PET = brain metabolism. EEG = epilepsy, brain death (wash hair, no caffeine). EMG = muscle; nerve conduction = carpal tunnel.", "LP for meningitis/SAH; avoid with raised ICP from a mass. Angiography for aneurysm/AVM: check contrast allergy, renal function, consent; lie flat after.", "Hybrid OR = imaging (CT/MRI/C-arm) in theatre so the patient is not moved. Digital OR = central hub for images and data.", "Disruptive behaviour: lateness, yelling, contaminating the field, sharing patient identity without permission."]'::jsonb, 22, 'periop'),
('PON 423: NEURAL TUBE DEFECTS & PAEDIATRIC SURGERY', '["Neural tube closes on days 17–28. Commonest NTDs: anencephaly and spina bifida. Folic acid 400 mcg daily before conception.", "Risks: folate lack, valproate/carbamazepine, diabetes, obesity, overheating. Raised AFP at 16–18 weeks suggests an open NTD.", "Myelomeningocele = cord + meninges in the sac; occulta = closed, skin intact. Repair within 48 h (not beyond 72 h: ventriculitis).", "In theatre: prone on chest rolls, mild head-down, keep warm; no povidone iodine on the placode (saline only). Cut the filum to prevent tethering.", "Assume LATEX ALLERGY. After repair: prone, hips slightly higher than head; watch for CSF leak and hydrocephalus.", "Neonates: vitamin K, warmth (radiant heater, incubator, fluid warmers), fluids and sepsis control. Five steps: briefing, sign in, time out, sign out, debrief.", "Family-centred care: explain, listen, encourage questions, be honest, keep confidentiality."]'::jsonb, 23, 'periop'),
('PON 417: MAXILLOFACIAL & EYE CONDITIONS', '["Hypodontia 1–6 missing teeth; oligodontia ≥ 6; anodontia none; hyperdontia extra teeth.", "Cleft: 1 in 1000 births. Nagpur: I lip; Ia lip + alveolus; II palate; III lip + alveolus + palate.", "Rule of 10 for lip repair: 10 weeks, Hb 10 g/dl, 10 lb, WBC < 10,000. Palate at 10–18 months. Lip first, palate later.", "Millard = rotation-advancement; Furlow = double opposing Z-plasty. Early complications: airway obstruction and bleeding.", "Feed upright with Haberman/Pigeon nipples (compression, not suction); risk of aspiration.", "Eye: buphthalmos = congenital glaucoma; ptosis = droopy lid; symblepharon = lid-to-globe adhesion; retinoblastoma 0–5 yrs.", "Glaucoma: 2nd cause of blindness after cataract; open-angle is silent; angle-closure = painful emergency; steroids can cause it. Vitamin A lack → xerophthalmia."]'::jsonb, 24, 'periop'),
('PON 417: ORTHOPAEDIC TERMS', '["206 bones in adults: axial 80 (skull, spine, ribs), appendicular 126 (limbs, girdles).", "Arthroplasty = joint replacement; arthrodesis = fusion; arthrotomy = incision; arthroscopy = scope; osteotomy = cutting bone.", "ORIF = open reduction internal fixation; IM nail into the medullary canal; external fixator outside the skin (pin-site care); LRS for lengthening/deformity.", "AVN = bone death from lost blood supply; subluxation = partial dislocation; carpal tunnel = median nerve.", "NWB, TTWB, PWB, WBAT; AROM = active, PROM = passive range of motion.", "Kyphosis = thoracic hump; lordosis = lumbar swayback; scoliosis = sideways curve.", "Orthopaedics = ''straight child'' (Nicolas Andry, 1741); Hugh Owen Thomas: Thomas splint."]'::jsonb, 25, 'periop'),
('PON 413: COLOUR CODING OF EMERGENCY CASES', '["RED = acute emergency, within 2 h (life/limb: threatened airway, extradural haematoma, unstable trauma, torsion).", "YELLOW = emergency, within 8 h (stable but serious: perforated viscus, obstruction, leaking ectopic, compound fracture).", "GREEN = urgent, within 24 h (appendicitis, abscess, cholecystitis, laceration).", "BLUE = semi-urgent, within 72 h (secondary suturing, tracheostomy for long ventilation).", "Upgrade for high medical risk, extremes of age, or waiting more than double the time (yellow > 16 h, green > 48 h). Re-categorise if overdue.", "In a crisis (red) no jokes; humour has a time and place."]'::jsonb, 26, 'periop'),
('GSO 410: ERGONOMICS & HEALTHY AGEING', '["Workstation design: tools within easy reach, no undue strain; most important and frequently used items closest.", "Screen at but not above eye level; relaxed shoulders, elbows bent, wrists neutral; chair supports the lower back.", "Avoid static load: change position often. Poor design → neck and shoulder disorders.", "By 2030, 1 in 6 people will be ≥ 60. Sarcopenia = age-related muscle loss.", "Exercise raises irisin → hippocampal BDNF (memory). Aerobic exercise best for cognition in mild cognitive impairment.", "Every 1000 extra steps/day ≈ 15% lower mortality. Aim for at least 30 minutes of activity daily."]'::jsonb, 27, 'periop')
on conflict (banner) do update
  set bullets = excluded.bullets, sort_order = excluded.sort_order, programme = excluded.programme;

select (select count(*) from public.questions where programme = 'periop' and source = 'Perioperative Class Notes (Dec 2026)') as new_class_note_questions,
       (select count(*) from public.study_notes where programme = 'periop') as perioperative_notes;

commit;
