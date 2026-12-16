-- Perioperative Nursing: Course Notes II top-up practice questions (laser, ENT terms and tracheostomy, zygomatic fractures, nursing theories, NMCN and ethics, care of the deceased, drains, radiation protection)
-- (70 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative Nursing app sees these.
--   GSE 420 · Ethico-legal Aspects: 17
--   GSO 410 · Occupational Health & Ergonomics: 1
--   PON 413 · Principles & Practice of Perioperative Nursing: 30
--   PON 415 · Otorhinolaryngology (ENT): 10
--   PON 416 · General Surgery: 3
--   PON 417 · Maxillofacial Surgery: 6
--   PON 423 · Cardiothoracic Surgery: 3
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 413 · Principles & Practice of Perioperative Nursing', 'Laser light is described as collimated because', '["Its waves travel in a narrow parallel beam that does not spread out", "It contains many different wavelengths", "It is invisible to the human eye", "Its waves are all in step with each other"]'::jsonb, 0, '✔ Its waves travel in a narrow parallel beam that does not spread out: Collimation lets the surgeon focus all the energy on a tiny spot. Ordinary light from a bulb spreads in every direction, so its energy is diffuse.

Why the other options are wrong:
✘ It contains many different wavelengths: This describes ordinary (white) light. Laser light is the opposite, having a single wavelength (monochromatic).
✘ Its waves are all in step with each other: Waves in step describes coherence, a different property of laser light. Collimation is about the beam being parallel.
✘ It is invisible to the human eye: Some lasers are invisible (CO₂, Nd:YAG) and some are visible (argon, KTP). Visibility is not what collimation means.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Laser light is said to be coherent, which means', '["All the light waves are in phase (in step) with each other", "The beam contains several colours mixed together", "The beam bends around corners easily", "The light has low energy and is harmless to the eye"]'::jsonb, 0, '✔ All the light waves are in phase (in step) with each other: Coherence lets the waves reinforce each other, which is why laser energy is so concentrated. The other two laser properties are monochromatic (one wavelength) and collimated (parallel beam).

Why the other options are wrong:
✘ The beam contains several colours mixed together: Mixed colours describe ordinary white light. Laser light is a single wavelength.
✘ The beam bends around corners easily: A laser beam travels in a straight line and does not bend around corners. This is not a meaning of coherence.
✘ The light has low energy and is harmless to the eye: Laser energy is high and concentrated. Even reflected beams can burn the retina or cornea, which is why eyewear is compulsory.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The physics principle behind lasers, stimulated emission, was first described by', '["Theodore Maiman in 1960", "Albert Einstein in 1917", "Florence Nightingale in 1860", "Wilhelm Röntgen in 1895"]'::jsonb, 1, '✔ Albert Einstein in 1917: Einstein described stimulated emission in theory. Theodore Maiman then built the first working laser (a ruby laser) in 1960.

Why the other options are wrong:
✘ Theodore Maiman in 1960: Maiman built the first working laser, but he did not first describe stimulated emission. That was Einstein, over 40 years earlier.
✘ Wilhelm Röntgen in 1895: Röntgen discovered X-rays, not stimulated emission. X-rays are ionising radiation and are a different subject.
✘ Florence Nightingale in 1860: Nightingale wrote about the patient''s environment and nursing. She had nothing to do with laser physics.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In theatre, who is responsible for activating the laser footswitch?', '["The anaesthetist, because they control oxygen", "Only the operating surgeon using the laser", "The circulating nurse, on the surgeon''s verbal command", "Any member of the scrub team who is closest"]'::jsonb, 1, '✔ Only the operating surgeon using the laser: Only the person directing the beam should fire it, so the beam goes only where intended. Others keep the laser on standby and secure the key.

Why the other options are wrong:
✘ Any member of the scrub team who is closest: Accidental firing by someone who cannot see where the beam points can cause burns, eye injury or fire.
✘ The circulating nurse, on the surgeon''s verbal command: The circulating nurse manages the laser unit (standby, settings, logs) but does not fire the beam. Firing belongs to the surgeon directing it.
✘ The anaesthetist, because they control oxygen: The anaesthetist controls oxygen concentration to reduce fire risk, but does not fire the laser.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'When the laser is not actively being fired during an operation, it should be', '["Covered with a dry towel", "Switched off and unplugged after every shot", "Placed on standby mode", "Left in ready mode so there is no delay"]'::jsonb, 2, '✔ Placed on standby mode: Standby prevents accidental firing if the footswitch is pressed by mistake. The laser key should also be kept secure when the unit is not in use.

Why the other options are wrong:
✘ Left in ready mode so there is no delay: Ready mode with no one watching the beam is a common cause of accidental burns and fires.
✘ Switched off and unplugged after every shot: This is unnecessary and impractical. Standby gives the same safety without delaying the operation.
✘ Covered with a dry towel: A dry towel is flammable and does not stop the laser firing. It adds a fire risk.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Instruments used near a laser beam should ideally be', '["Made of plastic so they do not conduct heat", "Matte (non-reflective) or ebonised", "Wrapped in dry gauze", "Highly polished so they are easy to see"]'::jsonb, 1, '✔ Matte (non-reflective) or ebonised: Shiny instruments can reflect the beam onto staff, the patient''s eyes or flammable drapes. Matte or black-coated (ebonised) finishes scatter the beam safely.

Why the other options are wrong:
✘ Highly polished so they are easy to see: Polished surfaces act like mirrors and redirect the laser beam, causing burns or eye injury.
✘ Made of plastic so they do not conduct heat: Plastic can melt or ignite under a laser beam. Plastic is not the safety requirement.
✘ Wrapped in dry gauze: Dry gauze is a fuel that can catch fire. Wet swabs are used near laser fields, not dry ones.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Protective eyewear for laser surgery must be', '["Ordinary prescription spectacles", "Specific to the wavelength of the laser in use", "Any dark sunglasses", "Worn only by the surgeon operating the laser"]'::jsonb, 1, '✔ Specific to the wavelength of the laser in use: Each laser emits a particular wavelength, and goggles are rated (optical density) for specific wavelengths. Wrong goggles may give no protection.

Why the other options are wrong:
✘ Ordinary prescription spectacles: Normal spectacles do not filter laser wavelengths and give no real protection. Side shields are also usually missing.
✘ Any dark sunglasses: Darkness does not equal protection. Sunglasses are not rated for laser wavelengths, and some lasers are invisible.
✘ Worn only by the surgeon operating the laser: Everyone in the room needs eye protection, including the patient (wet pads or shields), because reflected beams travel anywhere.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why are doors and windows covered and warning signs posted during laser use?', '["To prevent people outside or entering the room being exposed to the beam", "To keep the theatre warm for the patient", "Because laser light is ionising like X-rays", "To meet infection control rules for airflow"]'::jsonb, 0, '✔ To prevent people outside or entering the room being exposed to the beam: Laser beams can pass through glass windows and reflect off surfaces. Signs warn people to wear goggles before entering.

Why the other options are wrong:
✘ To keep the theatre warm for the patient: Temperature control is important but is not why laser warning signs are used.
✘ To meet infection control rules for airflow: Laser signage is about radiation (beam) safety, not airflow or infection control.
✘ Because laser light is ionising like X-rays: Surgical lasers are non-ionising. The danger is concentrated light energy (burns, eye damage, fire), not ionising radiation.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Which tracheostomy level is generally avoided because of the risk of subglottic stenosis?', '["High tracheostomy (above the thyroid isthmus)", "Low tracheostomy (below the isthmus)", "Mid tracheostomy (through the isthmus)", "Percutaneous tracheostomy at any level"]'::jsonb, 0, '✔ High tracheostomy (above the thyroid isthmus): A high tracheostomy can injure the cricoid cartilage and cause subglottic stenosis. It is generally avoided except in some emergencies.

Why the other options are wrong:
✘ Mid tracheostomy (through the isthmus): This is the usual elective level and gives good access. It is not the one avoided.
✘ Low tracheostomy (below the isthmus): A low tracheostomy is deeper and closer to big vessels, but it does not cause subglottic stenosis in the same way. It is used in some children.
✘ Percutaneous tracheostomy at any level: Percutaneous is a technique, not a level. It is also placed below the cricoid, not high.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The correct position for tracheostomy is', '["Sitting upright with the chin on the chest", "Prone with head turned to the side", "Supine with shoulders raised on a sandbag and neck extended", "Lithotomy"]'::jsonb, 2, '✔ Supine with shoulders raised on a sandbag and neck extended: Extending the neck brings the trachea forward and makes it easier to reach. The head is kept in the midline.

Why the other options are wrong:
✘ Prone with head turned to the side: Prone position gives no access to the front of the neck.
✘ Lithotomy: Lithotomy is for perineal and gynaecological procedures, not neck surgery.
✘ Sitting upright with the chin on the chest: Flexing the neck pushes the trachea backwards and makes the operation harder and more dangerous.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Which instrument is used to open the tracheal incision so that the tube can be inserted?', '["Myringotomy knife", "Tracheal dilator", "Rowe disimpaction forceps", "Boyle-Davis mouth gag"]'::jsonb, 1, '✔ Tracheal dilator: The dilator spreads the edges of the tracheal opening. A tracheal hook steadies the trachea, and Langenbeck retractors hold back the soft tissue.

Why the other options are wrong:
✘ Boyle-Davis mouth gag: This holds the mouth open during tonsillectomy. It is not used in tracheostomy.
✘ Myringotomy knife: A myringotomy knife is a fine blade for incising the eardrum.
✘ Rowe disimpaction forceps: These mobilise an impacted maxilla in Le Fort fractures.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A known complication of a tracheostomy tube that rests against the front tracheal wall is erosion into the', '["Thoracic duct", "Oesophagus only, never a vessel", "Facial nerve", "Innominate (brachiocephalic) artery"]'::jsonb, 3, '✔ Innominate (brachiocephalic) artery: Tracheo-innominate fistula causes sudden, massive bleeding, often days to weeks after the operation. A small warning bleed must be reported immediately.

Why the other options are wrong:
✘ Oesophagus only, never a vessel: A tracheo-oesophageal fistula can occur from the back wall, but the front-wall erosion that kills quickly involves the innominate artery.
✘ Thoracic duct: The thoracic duct is not next to the tracheostomy site. Damage to it gives a chyle leak, usually after neck dissection.
✘ Facial nerve: The facial nerve is in the face and ear region, far from the trachea.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Air trapped under the skin of the neck and chest after tracheostomy, which crackles on touch, is called', '["Haematoma", "Tracheal stenosis", "Surgical (subcutaneous) emphysema", "Cellulitis"]'::jsonb, 2, '✔ Surgical (subcutaneous) emphysema: Air escapes from the trachea into the tissues, often when the wound is sutured or packed too tightly. Report it, as a pneumothorax may also be present.

Why the other options are wrong:
✘ Haematoma: A haematoma is a collection of blood. It feels firm and swollen, not crackly.
✘ Cellulitis: Cellulitis is infection of the skin and tissue, causing redness, warmth and tenderness, not crackling.
✘ Tracheal stenosis: Stenosis is a late narrowing of the trachea causing stridor. It does not cause crackles under the skin.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The term "otorhinolaryngology" refers to the specialty of', '["Lungs and airways only", "Mouth, jaw and face", "Ear, nose and throat (larynx)", "Eye, ear and teeth"]'::jsonb, 2, '✔ Ear, nose and throat (larynx): Oto means ear, rhino means nose and laryngo means larynx/throat. It is the full name for ENT.

Why the other options are wrong:
✘ Eye, ear and teeth: Eye is ophthalmology and teeth is dentistry. Neither is in the word.
✘ Mouth, jaw and face: This describes oral and maxillofacial surgery.
✘ Lungs and airways only: Lung disease belongs to respiratory medicine and thoracic surgery.'),
('PON 415 · Otorhinolaryngology (ENT)', 'Hearing loss caused by a problem in the outer or middle ear (such as wax, fluid or a perforated drum) is called', '["Conductive hearing loss", "Anosmia", "Central hearing loss", "Sensorineural hearing loss"]'::jsonb, 0, '✔ Conductive hearing loss: Sound cannot be conducted to the inner ear. It is often treatable with surgery such as myringotomy, grommets or tympanoplasty.

Why the other options are wrong:
✘ Sensorineural hearing loss: This comes from damage to the cochlear hair cells or the auditory nerve. It is usually permanent.
✘ Central hearing loss: This involves the brain''s auditory pathways, not the outer or middle ear.
✘ Anosmia: Anosmia is loss of smell, not hearing loss.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The Eustachian tube connects the', '["Outer ear to the middle ear", "Middle ear to the nasopharynx", "Nose to the mouth", "Inner ear to the brain"]'::jsonb, 1, '✔ Middle ear to the nasopharynx: It equalises pressure across the eardrum and drains the middle ear. When it is blocked (often by adenoids in children), glue ear can develop.

Why the other options are wrong:
✘ Inner ear to the brain: The auditory (vestibulocochlear) nerve links the inner ear to the brain. The Eustachian tube does not.
✘ Outer ear to the middle ear: The eardrum separates the outer and middle ear. No tube joins them.
✘ Nose to the mouth: The nose and mouth meet at the pharynx. This is not the Eustachian tube.'),
('PON 415 · Otorhinolaryngology (ENT)', 'The ABR (auditory brainstem response) test is especially useful because it', '["Tests hearing objectively in infants and others who cannot respond", "Measures the pressure of cerebrospinal fluid", "Requires the child to raise a hand when they hear a sound", "Tests balance by spinning the patient"]'::jsonb, 0, '✔ Tests hearing objectively in infants and others who cannot respond: Electrodes record the brain''s response to sounds, so no voluntary response is needed. It is used in newborn hearing screening.

Why the other options are wrong:
✘ Measures the pressure of cerebrospinal fluid: ABR measures electrical responses to sound, not CSF pressure.
✘ Tests balance by spinning the patient: Balance testing (vestibular tests) is different. ABR tests the hearing pathway.
✘ Requires the child to raise a hand when they hear a sound: That is pure-tone audiometry, which needs a cooperative patient. ABR needs no response.'),
('PON 415 · Otorhinolaryngology (ENT)', 'A cochlear implant helps hearing by', '["Draining fluid from the middle ear", "Directly stimulating the auditory nerve with electrical signals", "Replacing a perforated eardrum", "Making sounds louder in the ear canal"]'::jsonb, 1, '✔ Directly stimulating the auditory nerve with electrical signals: It bypasses damaged hair cells in profound sensorineural deafness. A hearing aid only makes sounds louder.

Why the other options are wrong:
✘ Making sounds louder in the ear canal: That is how a hearing aid works. A cochlear implant does not depend on amplifying sound.
✘ Replacing a perforated eardrum: Eardrum repair is myringoplasty or tympanoplasty.
✘ Draining fluid from the middle ear: A grommet (ventilation tube) does this, not a cochlear implant.'),
('PON 417 · Maxillofacial Surgery', 'A tripod (zygomaticomaxillary complex) fracture often causes numbness of the cheek and upper lip because of injury to the', '["Facial nerve", "Infraorbital nerve", "Inferior alveolar nerve", "Hypoglossal nerve"]'::jsonb, 1, '✔ Infraorbital nerve: The infraorbital nerve runs through the orbital floor and exits below the eye, so it is easily injured in zygomatic fractures. Numbness of the lower lip points instead to the inferior alveolar nerve (mandible).

Why the other options are wrong:
✘ Inferior alveolar nerve: This nerve supplies the lower lip and chin. It is injured in mandibular fractures, not zygomatic ones.
✘ Facial nerve: Facial nerve injury causes weakness of facial muscles, not numbness. It is more linked with parotid surgery and temporal bone fractures.
✘ Hypoglossal nerve: The hypoglossal nerve moves the tongue. It is not near the zygoma.'),
('PON 417 · Maxillofacial Surgery', 'Which X-ray view is classically used to show a zygomatic or midface fracture?', '["Occipitomental (Waters) view", "Chest X-ray", "Lateral cervical spine view", "Orthopantomogram (OPG)"]'::jsonb, 0, '✔ Occipitomental (Waters) view: This view projects the facial bones clear of the skull base. CT is now used for detail and for planning surgery.

Why the other options are wrong:
✘ Orthopantomogram (OPG): The OPG is best for the mandible and teeth, not the zygoma.
✘ Chest X-ray: A chest X-ray does not show facial bones.
✘ Lateral cervical spine view: This view checks the neck bones, which is important in facial trauma, but does not show the zygoma well.'),
('PON 417 · Maxillofacial Surgery', 'Difficulty opening the mouth (trismus) after a zygomatic arch fracture occurs because', '["The eye muscles are trapped", "The depressed arch presses on the coronoid process of the mandible or the temporalis muscle", "The tongue is swollen", "The teeth have all been knocked out"]'::jsonb, 1, '✔ The depressed arch presses on the coronoid process of the mandible or the temporalis muscle: The coronoid process moves under the arch when the mouth opens. A pushed-in arch blocks this movement until it is elevated.

Why the other options are wrong:
✘ The teeth have all been knocked out: Loss of teeth does not stop the jaw opening.
✘ The tongue is swollen: Tongue swelling affects the airway and speech but does not mechanically block mouth opening.
✘ The eye muscles are trapped: Trapped eye muscles (orbital floor fracture) cause double vision, not trismus.'),
('PON 417 · Maxillofacial Surgery', 'In the Gillies temporal approach for a depressed zygomatic arch, the elevator is introduced through', '["An incision in the temporal hairline, passing beneath the temporalis fascia", "The nostril", "The external ear canal", "An incision inside the mouth below the lower teeth"]'::jsonb, 0, '✔ An incision in the temporal hairline, passing beneath the temporalis fascia: The elevator slides under the arch from above and lifts it out. The scar is hidden in the hair.

Why the other options are wrong:
✘ An incision inside the mouth below the lower teeth: An intra-oral approach to the zygoma is through the upper buccal sulcus (Keen approach). Below the lower teeth is the mandible.
✘ The nostril: The nasal route is used for nasal fractures, not zygomatic arch fractures.
✘ The external ear canal: The ear canal is not used as an access route for the zygoma.'),
('PON 417 · Maxillofacial Surgery', 'Subconjunctival haemorrhage with no visible posterior limit, after facial trauma, suggests', '["Normal finding after any blow to the cheek", "Simple conjunctivitis", "A fracture involving the orbit, such as a zygomatic or orbital fracture", "Raised blood sugar"]'::jsonb, 2, '✔ A fracture involving the orbit, such as a zygomatic or orbital fracture: Blood tracks forward from the fracture so the back edge of the bleed cannot be seen. A simple subconjunctival bleed from a scratch has a visible back edge.

Why the other options are wrong:
✘ Simple conjunctivitis: Conjunctivitis makes the eye pink with discharge. It does not cause a solid red bleed.
✘ Normal finding after any blow to the cheek: It should always raise suspicion of a fracture and needs imaging.
✘ Raised blood sugar: Diabetes does not cause this pattern after trauma.'),
('PON 417 · Maxillofacial Surgery', 'In a patient with a mandibular fracture, the airway may be lost if', '["A bilateral fracture lets the tongue and the front of the jaw fall backwards", "The fracture involves only one tooth socket", "The patient has arch bars fitted correctly", "The patient is sitting up and leaning forward"]'::jsonb, 0, '✔ A bilateral fracture lets the tongue and the front of the jaw fall backwards: The tongue is attached to the front of the mandible. If both sides break, the segment loses support and the tongue can block the pharynx, especially when the patient lies flat.

Why the other options are wrong:
✘ The patient is sitting up and leaning forward: Sitting up and leaning forward is protective and lets blood and saliva drain out.
✘ The fracture involves only one tooth socket: A small alveolar fracture rarely threatens the airway.
✘ The patient has arch bars fitted correctly: Correct arch bars stabilise the jaw. The airway danger comes from vomiting, which is why wire cutters are kept at the bedside.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In nursing theory, a concept is', '["A research study with statistical results", "The basic building block of a theory, an idea or mental image such as pain, caring or stress", "A complete set of propositions that predicts outcomes", "The four central ideas of nursing"]'::jsonb, 1, '✔ The basic building block of a theory, an idea or mental image such as pain, caring or stress: Theories are built by linking concepts together through definitions and relationships.

Why the other options are wrong:
✘ A complete set of propositions that predicts outcomes: This describes a theory, which is made of many concepts.
✘ The four central ideas of nursing: This describes the metaparadigm (person, environment, health, nursing).
✘ A research study with statistical results: Research tests theories. It is not the definition of a concept.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A conceptual model (framework) in nursing is best described as', '["An individual patient''s care plan", "A drug protocol used in theatre", "An abstract framework linking concepts to guide care, research and education", "The four concepts of the metaparadigm only"]'::jsonb, 2, '✔ An abstract framework linking concepts to guide care, research and education: Models are broader and less specific than theories. Many theories grow out of models.

Why the other options are wrong:
✘ A drug protocol used in theatre: Protocols are practical rules for care, not conceptual models.
✘ The four concepts of the metaparadigm only: The metaparadigm is the broadest level. Models are built within it.
✘ An individual patient''s care plan: A care plan applies a model to one patient but is not itself a model.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which nursing theorist is linked with the environmental theory?', '["Dorothea Orem", "Madeleine Leininger", "Hildegard Peplau", "Florence Nightingale"]'::jsonb, 3, '✔ Florence Nightingale: Nightingale taught that health depends on fresh air, light, warmth, cleanliness, quiet, drainage and good diet. These are still core in theatre practice.

Why the other options are wrong:
✘ Dorothea Orem: Orem is linked with the self-care deficit theory.
✘ Hildegard Peplau: Peplau is linked with interpersonal relations theory.
✘ Madeleine Leininger: Leininger is linked with transcultural nursing (culture care theory).'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which theatre practice best applies Nightingale''s environmental theory?', '["Moving through orientation, identification, exploitation and resolution", "Classifying the patient into wholly or partly compensatory care", "Controlling ventilation, air changes, temperature, lighting and cleanliness of the theatre", "Using the Sunrise Model to assess cultural beliefs"]'::jsonb, 2, '✔ Controlling ventilation, air changes, temperature, lighting and cleanliness of the theatre: Theatre ventilation, asepsis, warming and good lighting are all modern forms of Nightingale''s fresh air, cleanliness, warmth and light.

Why the other options are wrong:
✘ Using the Sunrise Model to assess cultural beliefs: This applies Leininger''s theory.
✘ Classifying the patient into wholly or partly compensatory care: This applies Orem''s nursing systems.
✘ Moving through orientation, identification, exploitation and resolution: These are Peplau''s phases.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Nightingale''s theory places most emphasis on', '["The patient''s energy field and its helicy", "Lines of defence and resistance against stressors", "Changing the patient''s environment so that nature can heal", "The ten carative factors"]'::jsonb, 2, '✔ Changing the patient''s environment so that nature can heal: She believed the nurse''s role was to put the patient in the best condition for natural healing, mainly by managing the environment.

Why the other options are wrong:
✘ The patient''s energy field and its helicy: This is Martha Rogers''s theory.
✘ Lines of defence and resistance against stressors: This is Betty Neuman''s systems model.
✘ The ten carative factors: These belong to Jean Watson''s theory.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In Travis''s illness–wellness continuum, the treatment paradigm (drugs, surgery, therapy) applies', '["Only at the point of premature death", "Above the neutral point, towards high-level wellness", "Below the neutral point, moving the patient from illness towards the neutral point", "Only to patients with mental illness"]'::jsonb, 2, '✔ Below the neutral point, moving the patient from illness towards the neutral point: Treatment removes illness. Moving beyond the neutral point to high-level wellness needs awareness, education and growth (the wellness paradigm).

Why the other options are wrong:
✘ Above the neutral point, towards high-level wellness: Above the neutral point is the wellness paradigm, not the treatment paradigm.
✘ Only at the point of premature death: Treatment applies across the whole illness side, not only at its end.
✘ Only to patients with mental illness: The continuum applies to all aspects of health.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Travis compares illness to the tip of an iceberg because', '["Illness is always cold and slow to change", "Most illnesses cannot be seen on examination", "Underneath it lie hidden lifestyle, psychological and spiritual factors", "Only a small number of people ever get ill"]'::jsonb, 2, '✔ Underneath it lie hidden lifestyle, psychological and spiritual factors: Visible disease is only a small part. Good care looks below the surface at behaviour, stress, beliefs and environment.

Why the other options are wrong:
✘ Illness is always cold and slow to change: This is not the meaning of the metaphor.
✘ Most illnesses cannot be seen on examination: The point is not about physical examination but the hidden causes beneath the illness.
✘ Only a small number of people ever get ill: The iceberg is about the hidden causes in each person, not how common illness is.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'According to Beck''s work, symptoms of low mood, tearfulness and anxiety in the first few days after delivery that resolve by themselves are called', '["Post-traumatic stress disorder only", "Postpartum psychosis", "Maternity (postpartum) blues", "Postpartum obsessive-compulsive disorder"]'::jsonb, 2, '✔ Maternity (postpartum) blues: The blues are common, mild and short-lived (usually gone within two weeks). Postpartum depression is longer and more severe, and postpartum psychosis is an emergency.

Why the other options are wrong:
✘ Postpartum psychosis: Psychosis involves hallucinations and delusions and needs urgent care. It is not mild or self-limiting.
✘ Postpartum obsessive-compulsive disorder: This involves intrusive thoughts and compulsions, not short-lived tearfulness.
✘ Post-traumatic stress disorder only: PTSD can follow a traumatic birth, but the brief low mood described here is the blues.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Beck developed which screening tool?', '["The Braden Scale", "The Glasgow Coma Scale", "The Postpartum Depression Screening Scale (PDSS)", "The Apgar score"]'::jsonb, 2, '✔ The Postpartum Depression Screening Scale (PDSS): Beck also developed the Postpartum Depression Predictors Inventory (PDPI). The Edinburgh scale (EPDS) was developed by other researchers.

Why the other options are wrong:
✘ The Glasgow Coma Scale: The GCS measures level of consciousness, not depression.
✘ The Braden Scale: The Braden Scale assesses pressure ulcer risk.
✘ The Apgar score: The Apgar score assesses the newborn baby at birth.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which of these is a predictor of postpartum depression in Beck''s work?', '["Depression or anxiety during pregnancy and poor social support", "Breastfeeding successfully", "Having a baby boy", "Giving birth in hospital rather than at home"]'::jsonb, 0, '✔ Depression or anxiety during pregnancy and poor social support: Beck''s predictors also include previous depression, life stress, marital problems, childcare stress, unplanned pregnancy and low income.

Why the other options are wrong:
✘ Having a baby boy: The baby''s sex is not a predictor.
✘ Giving birth in hospital rather than at home: The place of birth is not one of Beck''s predictors.
✘ Breastfeeding successfully: Successful breastfeeding is not a risk factor.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Jean Watson''s term for the moment of real connection between nurse and patient is', '["The resolution phase", "The caring moment (caring occasion)", "The flexible line of defence", "Culture care repatterning"]'::jsonb, 1, '✔ The caring moment (caring occasion): It is when two people meet with genuine presence and attention. Watson says these moments can heal both the patient and the nurse.

Why the other options are wrong:
✘ The resolution phase: Resolution is Peplau''s final phase, when the relationship ends.
✘ The flexible line of defence: This is from Neuman''s systems model.
✘ Culture care repatterning: This is one of Leininger''s modes of action.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Watson''s carative factors were later renamed', '["Principles of homeodynamics", "Nursing systems", "Lines of resistance", "Caritas processes"]'::jsonb, 3, '✔ Caritas processes: Watson renamed them to stress love and caring (caritas). They guide caring actions such as instilling faith and hope and building helping–trusting relationships.

Why the other options are wrong:
✘ Nursing systems: Nursing systems belong to Orem.
✘ Lines of resistance: These belong to Neuman''s model.
✘ Principles of homeodynamics: These belong to Martha Rogers.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which of the following is one of Watson''s carative factors?', '["Tertiary prevention", "Wholly compensatory care", "Culture care accommodation", "Instilling faith and hope"]'::jsonb, 3, '✔ Instilling faith and hope: Others include humanistic–altruistic values, helping–trusting relationships, teaching–learning and providing a supportive environment.

Why the other options are wrong:
✘ Wholly compensatory care: This is one of Orem''s nursing systems.
✘ Culture care accommodation: This is one of Leininger''s modes of action.
✘ Tertiary prevention: This is a level of intervention in Neuman''s model.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A nurse who keeps an unconscious patient covered and speaks respectfully about them in theatre is applying Watson''s idea that', '["Humans are energy fields in constant change", "The environment heals by fresh air and light", "The patient must perform all their own self-care", "The patient is a whole person to be cared for, not just a case"]'::jsonb, 3, '✔ The patient is a whole person to be cared for, not just a case: Watson''s caring theory stresses dignity and human presence even when the patient cannot respond.

Why the other options are wrong:
✘ The environment heals by fresh air and light: This is Nightingale''s emphasis.
✘ The patient must perform all their own self-care: This is not possible for an unconscious patient and is not Watson''s point.
✘ Humans are energy fields in constant change: This is Rogers''s theory.'),
('GSE 420 · Ethico-legal Aspects', 'The Nigerian Nursing Council and the Midwives Board were merged into one body by', '["Decree No. 89 of 1979", "The 1999 Constitution", "The ICN Code of Ethics of 1953", "The Pharmacy Act"]'::jsonb, 0, '✔ Decree No. 89 of 1979: The merger created the Nursing and Midwifery Council of Nigeria. The current law is the Nursing and Midwifery (Registration, etc.) Act, Cap. N143, LFN 2004.

Why the other options are wrong:
✘ The 1999 Constitution: The constitution does not create the NMCN.
✘ The ICN Code of Ethics of 1953: The ICN code guides ethics internationally but did not merge Nigerian bodies.
✘ The Pharmacy Act: The Pharmacy Act regulates pharmacy practice, not nursing.'),
('GSE 420 · Ethico-legal Aspects', 'The officer who heads the administration of the NMCN is the', '["Chief Medical Director", "Minister of Health", "Registrar/Secretary-General", "President of NANNM"]'::jsonb, 2, '✔ Registrar/Secretary-General: The Registrar runs the Council''s day-to-day work, including registers, examinations and licensing.

Why the other options are wrong:
✘ Chief Medical Director: A CMD heads a teaching hospital, not the NMCN.
✘ President of NANNM: NANNM is the professional association and union, separate from the regulatory Council.
✘ Minister of Health: The Minister oversees health policy but does not head the Council''s administration.'),
('GSE 420 · Ethico-legal Aspects', 'How often must a nurse in Nigeria renew their practising licence?', '["Every 10 years", "Only once, at first registration", "Every 3 years, with evidence of Mandatory Continuing Professional Development (MCPD)", "Every year with no conditions"]'::jsonb, 2, '✔ Every 3 years, with evidence of Mandatory Continuing Professional Development (MCPD): Practising with an expired licence is illegal and can lead to discipline.

Why the other options are wrong:
✘ Every year with no conditions: Renewal is every 3 years and needs MCPD evidence.
✘ Only once, at first registration: Registration is lifelong, but the practising licence must be renewed regularly.
✘ Every 10 years: This is too long. The NMCN cycle is 3 years.'),
('GSE 420 · Ethico-legal Aspects', 'Which body disciplines nurses and midwives found guilty of professional misconduct in Nigeria?', '["The World Health Organization", "The hospital pharmacy committee", "The Nurses and Midwives Tribunal, set up under the NMCN", "NANNM"]'::jsonb, 2, '✔ The Nurses and Midwives Tribunal, set up under the NMCN: The tribunal can caution, suspend or remove a nurse from the register. NANNM handles welfare and union matters.

Why the other options are wrong:
✘ NANNM: NANNM is the association and union. It can discipline its own members but does not remove names from the register.
✘ The World Health Organization: WHO sets global health standards but does not discipline Nigerian nurses.
✘ The hospital pharmacy committee: This committee manages medicines, not professional discipline.'),
('GSE 420 · Ethico-legal Aspects', 'Which of these is a function of the NMCN?', '["Negotiating salaries and conditions of service for nurses", "Licensing pharmacies to sell drugs", "Accrediting nursing schools and clinical training areas", "Paying nurses'' monthly salaries"]'::jsonb, 2, '✔ Accrediting nursing schools and clinical training areas: The NMCN also indexes students, sets curricula, conducts examinations, keeps registers and renews licences.

Why the other options are wrong:
✘ Negotiating salaries and conditions of service for nurses: This is a union role of NANNM.
✘ Paying nurses'' monthly salaries: Employers (government or private) pay salaries.
✘ Licensing pharmacies to sell drugs: This is the role of the Pharmacists Council of Nigeria.'),
('GSE 420 · Ethico-legal Aspects', 'The ethical principle of autonomy is upheld in theatre when the nurse', '["Keeps a promise to stay with the patient at induction", "Performs swab and instrument counts", "Schedules the operating list by clinical urgency", "Makes sure the patient has given informed consent and respects a competent refusal"]'::jsonb, 3, '✔ Makes sure the patient has given informed consent and respects a competent refusal: Autonomy is the patient''s right to decide about their own body, even when the decision seems unwise to staff.

Why the other options are wrong:
✘ Performs swab and instrument counts: Counts protect the patient from harm (non-maleficence), not autonomy.
✘ Schedules the operating list by clinical urgency: Fair use of resources reflects justice.
✘ Keeps a promise to stay with the patient at induction: Keeping promises reflects fidelity.'),
('GSE 420 · Ethico-legal Aspects', 'Reporting honestly that a swab count is incorrect, even when it is uncomfortable, reflects the principle of', '["Justice", "Autonomy", "Fidelity", "Veracity (truthfulness)"]'::jsonb, 3, '✔ Veracity (truthfulness): Honesty protects the patient and is also a legal duty. Hiding an error can turn a correctable mistake into serious harm and litigation.

Why the other options are wrong:
✘ Fidelity: Fidelity means keeping promises and commitments.
✘ Justice: Justice means fairness and equal treatment.
✘ Autonomy: Autonomy is the patient''s right to self-determination.'),
('GSE 420 · Ethico-legal Aspects', 'The ethical principle of justice in theatre means', '["The nurse always does exactly what the patient asks", "Avoiding all harm to the patient", "Telling the truth to the patient", "Patients are scheduled and treated by clinical need, not wealth, status or connections"]'::jsonb, 3, '✔ Patients are scheduled and treated by clinical need, not wealth, status or connections: Justice is fair distribution of care and resources. Jumping the queue for an important person breaks this principle.

Why the other options are wrong:
✘ The nurse always does exactly what the patient asks: This overstates autonomy and ignores safety and fairness.
✘ Avoiding all harm to the patient: Avoiding harm is non-maleficence.
✘ Telling the truth to the patient: Truth-telling is veracity.'),
('GSE 420 · Ethico-legal Aspects', 'Beneficence differs from non-maleficence in that beneficence means', '["Actively doing good, while non-maleficence means avoiding harm", "Keeping patient information private", "Respecting the patient''s decisions", "Treating everyone equally"]'::jsonb, 0, '✔ Actively doing good, while non-maleficence means avoiding harm: Warming and positioning carefully is beneficence. Checking diathermy pads and counts to prevent injury is non-maleficence.

Why the other options are wrong:
✘ Respecting the patient''s decisions: This is autonomy.
✘ Keeping patient information private: This is confidentiality.
✘ Treating everyone equally: This is justice.'),
('GSE 420 · Ethico-legal Aspects', 'Taking photographs of a patient on the operating table without consent violates', '["Confidentiality and privacy", "Beneficence only", "No principle, if the patient''s face is not shown", "Justice only"]'::jsonb, 0, '✔ Confidentiality and privacy: Images are personal health information. Sharing them, even with colleagues on social media, can lead to NMCN discipline and legal action.

Why the other options are wrong:
✘ Beneficence only: The main breach is privacy, not failure to do good.
✘ Justice only: Justice is about fairness of care. Photos without consent mainly breach privacy.
✘ No principle, if the patient''s face is not shown: Photos can still identify patients (tattoos, scars, notes in view), and consent is still required.'),
('GSE 420 · Ethico-legal Aspects', 'A nurse with a religious objection to taking part in a non-emergency procedure should', '["State the objection early, arrange cover and never abandon a patient in an emergency", "Secretly delay the procedure", "Refuse to care for the patient at any stage, including after surgery", "Walk out of theatre once the operation has started"]'::jsonb, 0, '✔ State the objection early, arrange cover and never abandon a patient in an emergency: Conscience is respected only when patient care is not put at risk. In an emergency the duty of care comes first.

Why the other options are wrong:
✘ Walk out of theatre once the operation has started: Leaving mid-procedure abandons the patient and may be negligence or misconduct.
✘ Refuse to care for the patient at any stage, including after surgery: Objection covers taking part in a specific procedure, not general nursing care before or after it.
✘ Secretly delay the procedure: This is dishonest and harmful. Concerns must be raised openly.'),
('GSE 420 · Ethico-legal Aspects', 'Last offices should not be started until', '["The next shift starts", "The family has left the ward", "Death has been confirmed (certified) by a licensed medical officer", "The mortuary attendant arrives"]'::jsonb, 2, '✔ Death has been confirmed (certified) by a licensed medical officer: Only after death is confirmed may care of the body begin. The time of death and who confirmed it must be documented.

Why the other options are wrong:
✘ The family has left the ward: Families are often encouraged to stay and take part where culture allows. Their presence does not decide timing.
✘ The mortuary attendant arrives: The mortuary collects the body after last offices. They do not confirm death.
✘ The next shift starts: Care of the deceased should not be delayed for shift changes.'),
('GSE 420 · Ethico-legal Aspects', 'A patient dies in theatre during surgery. What should the nurse do with the lines, tubes and drains?', '["Cut them all short and discard the ends", "Remove only the endotracheal tube", "Leave them in place, as this is a medico-legal (coroner''s) case", "Remove all of them so the body looks presentable for the family"]'::jsonb, 2, '✔ Leave them in place, as this is a medico-legal (coroner''s) case: Death during a procedure must be reported. Lines, tubes and clothing may be evidence and should not be removed unless the coroner or police allow it.

Why the other options are wrong:
✘ Remove all of them so the body looks presentable for the family: Removing them may destroy evidence needed by the coroner or pathologist.
✘ Remove only the endotracheal tube: Even the ET tube position may be important evidence (e.g. oesophageal intubation).
✘ Cut them all short and discard the ends: Changing the devices interferes with the investigation.'),
('GSE 420 · Ethico-legal Aspects', 'Which death is a medico-legal case that must be reported to the police or coroner?', '["Death of an elderly patient from known heart failure after months of treatment", "Any death that occurs at night", "Expected death of a patient with terminal cancer under palliative care", "Death after a road traffic crash or assault"]'::jsonb, 3, '✔ Death after a road traffic crash or assault: Trauma, deaths on arrival, deaths during procedures, deaths in custody and suspicious deaths are reported for investigation.

Why the other options are wrong:
✘ Expected death of a patient with terminal cancer under palliative care: An expected death from a known natural illness is usually certified without a coroner''s case.
✘ Death of an elderly patient from known heart failure after months of treatment: This is usually a natural, certified death.
✘ Any death that occurs at night: The time of day does not make a death medico-legal.'),
('GSE 420 · Ethico-legal Aspects', 'When caring for the deceased, why is the patient''s religion and culture important?', '["It only matters if the family is paying for care", "It is not important once the patient has died", "Some faiths have specific rules on washing, who touches the body and timing of burial (e.g. early burial in Islam)", "Religion only affects the death certificate"]'::jsonb, 2, '✔ Some faiths have specific rules on washing, who touches the body and timing of burial (e.g. early burial in Islam): Respecting these practices supports the family and reflects culturally congruent care.

Why the other options are wrong:
✘ It is not important once the patient has died: Respect and dignity continue after death, and the family''s beliefs matter.
✘ It only matters if the family is paying for care: Cultural respect is a duty, not a service for those who pay.
✘ Religion only affects the death certificate: Religion affects how the body is handled, not only paperwork.'),
('PON 423 · Cardiothoracic Surgery', 'After cardiac surgery, which drain output should be reported immediately?', '["More than 200 ml per hour or bright red blood", "20 ml of serosanguineous fluid in the first hour", "Gentle tidaling in the water seal", "Gradually decreasing serous drainage on day 2"]'::jsonb, 0, '✔ More than 200 ml per hour or bright red blood: Heavy bleeding may need a return to theatre. A sudden fall in drainage can also be serious if it signals a blocked drain and tamponade.

Why the other options are wrong:
✘ 20 ml of serosanguineous fluid in the first hour: Small amounts of blood-stained fluid are expected early after surgery.
✘ Gradually decreasing serous drainage on day 2: A falling, lighter-coloured output is the expected pattern of healing.
✘ Gentle tidaling in the water seal: Tidaling shows the system is open and working.'),
('PON 423 · Cardiothoracic Surgery', 'Which drain placement after thoracic surgery mainly removes air?', '["A basal (posterior, 6th intercostal space) drain", "A T-tube in the common bile duct", "An apical (anterior, 2nd–3rd intercostal space) drain", "A nasogastric tube"]'::jsonb, 2, '✔ An apical (anterior, 2nd–3rd intercostal space) drain: Air rises to the top of the chest, so apical drains remove air. Basal (lower, posterior) drains remove fluid and blood, which settle low.

Why the other options are wrong:
✘ A basal (posterior, 6th intercostal space) drain: A basal drain mainly removes fluid, which collects at the bottom.
✘ A T-tube in the common bile duct: A T-tube drains bile, not pleural air.
✘ A nasogastric tube: An NG tube decompresses the stomach.'),
('PON 423 · Cardiothoracic Surgery', 'The best time to remove a chest drain is', '["Only when the patient is asleep", "At the end of expiration or while the patient performs a Valsalva manoeuvre", "While the patient coughs repeatedly", "During a deep inspiration with the mouth open"]'::jsonb, 1, '✔ At the end of expiration or while the patient performs a Valsalva manoeuvre: Raising pressure inside the chest during removal prevents air being sucked in. An occlusive dressing is applied and a chest X-ray done afterwards.

Why the other options are wrong:
✘ During a deep inspiration with the mouth open: Deep breathing in at removal can pull air into the pleural space (pneumothorax).
✘ While the patient coughs repeatedly: Coughing is unpredictable and the in-breath before a cough can draw air in.
✘ Only when the patient is asleep: Cooperation is needed to time removal with breathing.'),
('PON 416 · General Surgery', 'Why are open drains such as the Penrose or corrugated drain associated with a higher infection risk?', '["They drain into a dressing or bag open to the outside, so organisms can travel back into the wound", "They are removed too early", "They are made of metal", "They always use strong suction"]'::jsonb, 0, '✔ They drain into a dressing or bag open to the outside, so organisms can travel back into the wound: Closed drains such as Redivac or Jackson-Pratt drain into a sealed reservoir and have a lower infection risk.

Why the other options are wrong:
✘ They are made of metal: Open drains are soft rubber or plastic, not metal.
✘ They always use strong suction: Open drains are passive and rely on gravity and capillary action. They do not use suction.
✘ They are removed too early: Infection risk comes from their open design, not timing.'),
('PON 416 · General Surgery', 'A Redivac drain is an example of', '["A T-tube for bile", "An underwater seal chest drain", "An open passive drain", "A closed active (suction) drain using a vacuum bottle"]'::jsonb, 3, '✔ A closed active (suction) drain using a vacuum bottle: The vacuum pulls fluid out into a sealed bottle. If the vacuum indicator shows loss of suction, check for leaks or a full bottle.

Why the other options are wrong:
✘ An open passive drain: Open passive drains are Penrose and corrugated drains.
✘ A T-tube for bile: A T-tube is placed in the common bile duct.
✘ An underwater seal chest drain: A Redivac is a wound drain, not a chest drain.'),
('PON 416 · General Surgery', 'A wound drain is usually ready for removal when', '["The patient asks for it to be taken out", "The drainage is bright red and increasing", "The output is low (e.g. less than 25–50 ml in 24 hours) and serous", "It has been in place for exactly 6 hours"]'::jsonb, 2, '✔ The output is low (e.g. less than 25–50 ml in 24 hours) and serous: A low, clear output shows that bleeding and fluid collection have stopped. The surgeon''s order and the type of surgery also guide removal.

Why the other options are wrong:
✘ The drainage is bright red and increasing: This suggests active bleeding and must be reported, not treated as a sign to remove.
✘ The patient asks for it to be taken out: Patient comfort matters, but removal depends on clinical criteria.
✘ It has been in place for exactly 6 hours: There is no fixed 6-hour rule. Removal depends on output and the operation.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'According to the inverse square law, if a nurse moves from 1 metre to 3 metres away from an X-ray source, the dose falls to about', '["One-sixth (1/6)", "One-third (1/3)", "It stays the same; only lead protects", "One-ninth (1/9) of the original"]'::jsonb, 3, '✔ One-ninth (1/9) of the original: Dose falls with the square of distance. Three times the distance means 3 × 3 = 9, so one-ninth of the dose. Distance is one of the cheapest forms of protection.

Why the other options are wrong:
✘ One-third (1/3): This would be true if dose fell in a straight line. It falls with the square of distance.
✘ One-sixth (1/6): This is not how the inverse square law works.
✘ It stays the same; only lead protects: Distance greatly reduces dose even without lead.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The three basic principles of radiation protection are', '["Time, distance and shielding", "Goggles, gloves and gowns", "Speed, light and sound", "Sterility, haemostasis and asepsis"]'::jsonb, 0, '✔ Time, distance and shielding: Keep exposure short, stand as far away as possible and use lead (structural, equipment-mounted and personal shields).

Why the other options are wrong:
✘ Speed, light and sound: These are not radiation protection principles.
✘ Sterility, haemostasis and asepsis: These are surgical principles, not radiation protection.
✘ Goggles, gloves and gowns: These are protective equipment for infection and laser safety, not the framework for radiation protection.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A pregnant theatre nurse who declares her pregnancy should', '["Continue exactly as before with no changes", "Have her work reviewed so the fetal dose stays below 1 mSv for the rest of the pregnancy", "Be banned from working in any theatre", "Wear two lead aprons and stand next to the tube"]'::jsonb, 1, '✔ Have her work reviewed so the fetal dose stays below 1 mSv for the rest of the pregnancy: She may wear a dosimeter at waist level, use a well-fitting apron and avoid high-dose procedures. She is not automatically banned from theatre.

Why the other options are wrong:
✘ Be banned from working in any theatre: With proper limits and monitoring she can usually continue working.
✘ Continue exactly as before with no changes: Once declared, a fetal dose limit applies and work should be reviewed.
✘ Wear two lead aprons and stand next to the tube: Standing near the tube increases dose. Distance is still essential.'),
('GSO 410 · Occupational Health & Ergonomics', 'A thermoluminescent dosimeter (TLD) badge worn by theatre staff', '["Detects laser beams", "Records the radiation dose received by the wearer over a period", "Measures the patient''s oxygen saturation", "Protects the wearer from radiation like a shield"]'::jsonb, 1, '✔ Records the radiation dose received by the wearer over a period: It is worn at chest level (under or over the apron, per local rules) and read regularly to check staff stay within dose limits.

Why the other options are wrong:
✘ Protects the wearer from radiation like a shield: A badge measures dose. It gives no protection.
✘ Detects laser beams: TLDs measure ionising radiation, not laser light.
✘ Measures the patient''s oxygen saturation: That is a pulse oximeter.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which dimension is NOT one of the six dimensions of health in Travis''s model?', '["Financial", "Spiritual", "Emotional", "Environmental"]'::jsonb, 0, '✔ Financial: Travis''s six dimensions are physical, emotional, mental, social, environmental and spiritual. Money may affect health but is not one of his six dimensions.

Why the other options are wrong:
✘ Spiritual: This is one of the six dimensions.
✘ Environmental: This is one of the six dimensions.
✘ Emotional: This is one of the six dimensions.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Nursing knowledge has developed through eras. Which is the correct order?', '["Theory first, then practice, then research", "Evidence-based practice began with Nightingale and nothing has changed", "Practice era (Nightingale), curriculum, research, graduate education, theory and evidence-based practice", "Research era came before any formal curriculum"]'::jsonb, 2, '✔ Practice era (Nightingale), curriculum, research, graduate education, theory and evidence-based practice: Nursing began as practice, then built curricula, then research, then graduate study, and now theory and EBP.

Why the other options are wrong:
✘ Theory first, then practice, then research: Practice came first, starting with Nightingale.
✘ Research era came before any formal curriculum: The curriculum era came before the research era.
✘ Evidence-based practice began with Nightingale and nothing has changed: Nightingale used data, but modern EBP developed much later.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Peplau called her theory interpersonal because', '["It focuses mainly on drugs and procedures", "It describes the patient as an energy field", "It is about culture and the Sunrise Model", "The nurse–patient relationship itself is the therapeutic tool"]'::jsonb, 3, '✔ The nurse–patient relationship itself is the therapeutic tool: Through the relationship the patient learns, grows and becomes more independent.

Why the other options are wrong:
✘ It focuses mainly on drugs and procedures: Peplau focused on the relationship, not technical procedures.
✘ It describes the patient as an energy field: This is Rogers''s theory.
✘ It is about culture and the Sunrise Model: This is Leininger''s theory.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In Peplau''s theory, which nursing role is used when the nurse explains the operation and what will happen in the recovery room?', '["Teacher", "Stranger", "Leader", "Surrogate"]'::jsonb, 0, '✔ Teacher: The teacher role gives knowledge based on the patient''s interest and needs. Other roles include stranger, resource person, counsellor, surrogate and leader.

Why the other options are wrong:
✘ Stranger: This is the first role, when the nurse and patient first meet and treat each other with respect.
✘ Surrogate: In this role the nurse stands in for someone else (such as a parent) for the patient.
✘ Leader: In this role the nurse helps the patient take responsibility for meeting goals.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which of the following is one of Martha Rogers''s principles of homeodynamics?', '["Helicy", "Identification", "Self-care agency", "Culture care negotiation"]'::jsonb, 0, '✔ Helicy: Helicy is continuous, unpredictable and innovative change. The other principles are resonancy and integrality.

Why the other options are wrong:
✘ Self-care agency: This is from Orem.
✘ Culture care negotiation: This is from Leininger.
✘ Identification: This is a phase in Peplau''s theory.'),
('GSE 420 · Ethico-legal Aspects', 'A patient tells the circulating nurse just before induction that she does not want a blood transfusion even if she bleeds. The nurse should first', '["Ignore it, as consent was already signed", "Inform the surgeon and anaesthetist and make sure the refusal is clearly documented", "Wait until she is asleep and then tell the team", "Tell her she must accept blood or the operation will continue anyway"]'::jsonb, 1, '✔ Inform the surgeon and anaesthetist and make sure the refusal is clearly documented: A competent adult can refuse treatment. The team must know before starting so they can plan (cell salvage, other options) and respect her wishes.

Why the other options are wrong:
✘ Ignore it, as consent was already signed: Consent can be withdrawn or limited at any time. Ignoring it may lead to battery.
✘ Tell her she must accept blood or the operation will continue anyway: This is coercion and disrespects autonomy.
✘ Wait until she is asleep and then tell the team: The team must know before induction, while she can still discuss it.'),
('GSE 420 · Ethico-legal Aspects', 'A nurse documents a patient''s operation notes and makes a mistake. The correct way to correct it is to', '["Draw a single line through the error, write \"error\", initial and date it, then write the correct entry", "Scribble over the mistake until it cannot be read", "Use correction fluid and write over it", "Tear out the page and rewrite it"]'::jsonb, 0, '✔ Draw a single line through the error, write "error", initial and date it, then write the correct entry: The original entry must still be readable. Erasing, using correction fluid or tearing out pages looks like tampering with legal records.

Why the other options are wrong:
✘ Use correction fluid and write over it: Correction fluid hides the original and suggests falsification.
✘ Tear out the page and rewrite it: Removing pages destroys legal evidence.
✘ Scribble over the mistake until it cannot be read: Records must stay readable. Scribbling looks like an attempt to hide information.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Perioperative Course Notes II top-up (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );

select count(*) as periop_course_notes_2_topup_questions
  from public.questions
 where programme = 'periop' and source = 'Perioperative Course Notes II top-up (Dec 2026)';

commit;
