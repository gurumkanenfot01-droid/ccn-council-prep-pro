-- General Nursing & Midwifery: starter practice question bank (Basic Nursing curriculum GNS codes + Midwifery section)
-- (272 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- General Nursing & Midwifery bank (same wording) is skipped. Only the General Nursing & Midwifery app sees these.
--   GNS 110–220 · Anatomy & Physiology: 24
--   GNS 111–221 · Foundation of Nursing: 77
--   GNS 122–320 · Medical-Surgical Nursing: 48
--   GNS 123–313 · Primary Health Care & Community Health: 24
--   GNS 125–223 · Pharmacology: 12
--   GNS 312/321 · Child Health: 14
--   GNS 314 · Mental Health Nursing: 5
--   GNS 315 · Emergency & Disaster Nursing: 4
--   GST 310 · Management, Ethics & Professional Practice: 45
--   Midwifery · Antenatal Care: 6
--   Midwifery · Care of the Newborn: 1
--   Midwifery · Labour & Delivery: 4
--   Midwifery · Professional Practice: 8
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 110–220 · Anatomy & Physiology', 'The main content of blood plasma is', '["Water", "Nutrients", "Hormones", "Oxygen"]'::jsonb, 0, '✔ Water: Plasma is about 90–92% water; the rest is proteins (albumin, globulins, fibrinogen), electrolytes, nutrients, hormones and wastes.

Why the other options are wrong:
✘ Nutrients: Present, but only a small fraction of plasma.
✘ Oxygen: Mostly carried by haemoglobin in red cells, very little dissolved in plasma.
✘ Hormones: Present in tiny amounts.'),
('GNS 110–220 · Anatomy & Physiology', 'A plane that divides the body into anterior (front) and posterior (back) parts is the', '["Coronal (frontal) plane", "Median (midsagittal) plane", "Transverse plane", "Oblique plane"]'::jsonb, 0, '✔ Coronal (frontal) plane: It runs vertically from side to side, separating front from back.

Why the other options are wrong:
✘ Median (midsagittal) plane: Divides the body into equal right and left halves.
✘ Transverse plane: Divides the body into upper and lower parts.
✘ Oblique plane: Cuts at an angle; not the standard front/back division.'),
('GNS 110–220 · Anatomy & Physiology', 'Which of the following is part of the appendicular skeleton?', '["Skull", "Pelvic girdle", "Sternum", "Vertebral column"]'::jsonb, 1, '✔ Pelvic girdle: The appendicular skeleton is the limbs plus the shoulder and pelvic girdles that attach them (126 bones).

Why the other options are wrong:
✘ Skull: Axial skeleton.
✘ Vertebral column: Axial skeleton.
✘ Sternum: Axial skeleton.'),
('GNS 110–220 · Anatomy & Physiology', 'Of all the blood cells, erythrocytes make up about', '["89%", "99%", "79%", "69%"]'::jsonb, 1, '✔ 99%: Red cells vastly outnumber white cells and platelets (about 5 million RBC per mm³ versus 4,000–11,000 WBC). By volume, red cells form about 45% of whole blood (the haematocrit).

Why the other options are wrong:
✘ 69%: Too low.
✘ 79%: Too low.
✘ 89%: Too low.'),
('GNS 110–220 · Anatomy & Physiology', 'The tunica adventitia (outer coat) of an artery is made of', '["Columnar epithelium", "Squamous epithelium", "Fibrous (connective) tissue", "Muscle tissue"]'::jsonb, 2, '✔ Fibrous (connective) tissue: It anchors the vessel. The tunica media is smooth muscle and elastic tissue; the tunica intima is endothelium (squamous epithelium).

Why the other options are wrong:
✘ Muscle tissue: That is the tunica media.
✘ Squamous epithelium: That is the endothelium of the tunica intima.
✘ Columnar epithelium: Not found in vessel walls.'),
('GNS 110–220 · Anatomy & Physiology', 'Which of the following causes vasoconstriction of skin vessels?', '["Increased temperature", "Decreased (cold) temperature", "Increased cortisol secretion", "Hypoxia"]'::jsonb, 1, '✔ Decreased (cold) temperature: Cold triggers sympathetic vasoconstriction to conserve heat.

Why the other options are wrong:
✘ Hypoxia: Local hypoxia causes vasodilation (except in the lungs).
✘ Increased temperature: Heat causes vasodilation to lose heat.
✘ Increased cortisol secretion: Not the classic direct trigger in this list.'),
('GNS 110–220 · Anatomy & Physiology', 'The small mass of specialised tissue in the wall of the atrial septum, which delays the impulse before it passes to the ventricles, is the', '["Sinoatrial node", "Atrioventricular (AV) node", "Bundle of His", "Purkinje fibres"]'::jsonb, 1, '✔ Atrioventricular (AV) node: The SA node is in the right atrial wall near the superior vena cava; the AV node lies in the lower interatrial septum.

Why the other options are wrong:
✘ Sinoatrial node: In the right atrial wall; it is the pacemaker.
✘ Bundle of His: Runs from the AV node into the interventricular septum.
✘ Purkinje fibres: Spread through the ventricular walls.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal pH of arterial blood is kept between', '["7.35 and 7.45", "6.35 and 6.45", "9.35 and 9.45", "8.35 and 8.45"]'::jsonb, 0, '✔ 7.35 and 7.45: Below 7.35 is acidosis; above 7.45 is alkalosis.

Why the other options are wrong:
✘ 6.35 and 6.45: Incompatible with life.
✘ 8.35 and 8.45: Incompatible with life.
✘ 9.35 and 9.45: Incompatible with life.'),
('GNS 110–220 · Anatomy & Physiology', 'The liver does all the following EXCEPT', '["Converting amino acids to steroids", "Making prothrombin from amino acids", "Converting amino acids to glucose", "Converting excess amino acids to fat"]'::jsonb, 0, '✔ Converting amino acids to steroids: Steroid hormones are made from cholesterol (adrenal cortex, gonads), not from amino acids.

Why the other options are wrong:
✘ Converting amino acids to glucose: The liver does this (gluconeogenesis).
✘ Making prothrombin from amino acids: The liver makes clotting factors including prothrombin (vitamin K needed).
✘ Converting excess amino acids to fat: The liver can do this after deamination.'),
('GNS 110–220 · Anatomy & Physiology', 'The storage form of glucose in humans is', '["Carbohydrate", "Starch", "Glycogen", "Adipose tissue"]'::jsonb, 2, '✔ Glycogen: Stored in liver and muscle; broken down by glucagon/adrenaline when blood sugar falls.

Why the other options are wrong:
✘ Starch: The plant storage form.
✘ Adipose tissue: Stores fat (triglyceride), not glucose.
✘ Carbohydrate: A general class, not the storage form.'),
('GNS 110–220 · Anatomy & Physiology', 'Proteins that speed up chemical reactions in the body without being changed themselves are', '["Amines", "Enzymes", "Oxidising agents", "Hormones"]'::jsonb, 1, '✔ Enzymes: Biological catalysts, e.g. amylase, pepsin, lipase.

Why the other options are wrong:
✘ Hormones: Chemical messengers.
✘ Amines: A chemical group, not catalysts.
✘ Oxidising agents: Not the term for biological catalysts.'),
('GNS 110–220 · Anatomy & Physiology', 'The main atherogenic lipoprotein that carries cholesterol from the liver to the tissues is', '["Hydrogenated fats", "High-density lipoprotein", "Essential fatty acids", "Low-density lipoprotein (LDL)"]'::jsonb, 3, '✔ Low-density lipoprotein (LDL): "Bad" cholesterol; it deposits in artery walls. HDL carries cholesterol back to the liver ("good").

Why the other options are wrong:
✘ High-density lipoprotein: Protective; reverse transport to the liver.
✘ Hydrogenated fats: Trans fats raise LDL but are not lipoproteins.
✘ Essential fatty acids: Dietary fats, not carriers.'),
('GNS 110–220 · Anatomy & Physiology', 'The part of the brain that controls breathing, heart rate and blood pressure is the', '["Cerebellum", "Midbrain", "Hindbrain (medulla oblongata)", "Cerebrum"]'::jsonb, 2, '✔ Hindbrain (medulla oblongata): The medulla contains the respiratory, cardiac and vasomotor centres.

Why the other options are wrong:
✘ Cerebellum: Coordination and balance.
✘ Cerebrum: Higher functions, voluntary movement, sensation.
✘ Midbrain: Visual and auditory reflexes.'),
('GNS 110–220 · Anatomy & Physiology', 'The cochlea contains all the following EXCEPT', '["Scala tympani", "Scala media", "Scala tragus", "Scala vestibuli"]'::jsonb, 2, '✔ Scala tragus: There is no such structure; the tragus is part of the external ear.

Why the other options are wrong:
✘ Scala vestibuli: One of the three cochlear canals.
✘ Scala media: The cochlear duct containing the organ of Corti.
✘ Scala tympani: One of the three cochlear canals.'),
('GNS 110–220 · Anatomy & Physiology', 'The size of the pupil is controlled by the', '["Iris", "Lens", "Cornea", "Ciliary muscle"]'::jsonb, 0, '✔ Iris: Its sphincter (parasympathetic) constricts and its dilator (sympathetic) widens the pupil.

Why the other options are wrong:
✘ Ciliary muscle: Changes lens shape for accommodation.
✘ Cornea: Refracts light; no muscle.
✘ Lens: Focuses light; does not change pupil size.'),
('GNS 110–220 · Anatomy & Physiology', 'The stapes articulates with (fits into) the', '["Malleus", "Oval window", "Tympanic membrane", "Round window"]'::jsonb, 1, '✔ Oval window: It passes vibrations from the incus into the cochlear fluid.

Why the other options are wrong:
✘ Round window: Releases pressure from the cochlea; no ossicle attaches.
✘ Malleus: Attached to the tympanic membrane and the incus.
✘ Tympanic membrane: Attached to the malleus.'),
('GNS 110–220 · Anatomy & Physiology', 'The vestibulocochlear nerve is the', '["8th cranial nerve", "6th cranial nerve", "9th cranial nerve", "7th cranial nerve"]'::jsonb, 0, '✔ 8th cranial nerve: Hearing (cochlear part) and balance (vestibular part).

Why the other options are wrong:
✘ 6th cranial nerve: Abducens (lateral rectus).
✘ 7th cranial nerve: Facial nerve.
✘ 9th cranial nerve: Glossopharyngeal.'),
('GNS 110–220 · Anatomy & Physiology', 'Sebaceous glands produce', '["Melanin", "Sebum", "Keratin", "Sweat"]'::jsonb, 1, '✔ Sebum: Oily secretion that lubricates hair and skin.

Why the other options are wrong:
✘ Sweat: Produced by sweat (sudoriferous) glands.
✘ Keratin: Made by keratinocytes.
✘ Melanin: Made by melanocytes.'),
('GNS 110–220 · Anatomy & Physiology', 'Cardiac electrical activity depends mainly on the following ions EXCEPT', '["Potassium", "Magnesium", "Sodium", "Calcium"]'::jsonb, 1, '✔ Magnesium: The cardiac action potential depends on sodium (depolarisation), calcium (plateau and contraction) and potassium (repolarisation). Magnesium affects stability but is not one of the main current-carrying ions.

Why the other options are wrong:
✘ Sodium: Main depolarising ion.
✘ Potassium: Main repolarising ion.
✘ Calcium: Plateau phase and contraction.'),
('GNS 110–220 · Anatomy & Physiology', 'The more the ventricle fills (end-diastolic volume), the stronger it contracts and the greater the stroke volume. This is', '["Starling''s law of the heart", "Ejection law", "Cardiac law", "Contractility law"]'::jsonb, 0, '✔ Starling''s law of the heart: Stretch of the muscle fibres increases force of contraction, up to a limit.

Why the other options are wrong:
✘ Contractility law: Not the named law.
✘ Ejection law: Not a named law.
✘ Cardiac law: Not a named law.'),
('GNS 110–220 · Anatomy & Physiology', 'All are primary determinants of stroke volume EXCEPT', '["Preload (stretch before contraction)", "Heart rate", "Contractility", "Afterload"]'::jsonb, 1, '✔ Heart rate: Stroke volume is determined by preload (stretch), afterload (pressure to eject against) and contractility. Heart rate × stroke volume = cardiac output.

Why the other options are wrong:
✘ Afterload: A determinant.
✘ Contractility: A determinant.
✘ Preload (stretch before contraction): A determinant.'),
('GNS 110–220 · Anatomy & Physiology', 'The instrument for measuring intraocular pressure is the', '["Tonometer", "Otoscope", "Tonogram", "Ophthalmoscope"]'::jsonb, 0, '✔ Tonometer: Used to screen for glaucoma (normal IOP about 10–21 mmHg).

Why the other options are wrong:
✘ Ophthalmoscope: Views the retina.
✘ Otoscope: Views the ear.
✘ Tonogram: A recording, not the instrument.'),
('GNS 110–220 · Anatomy & Physiology', 'All are needed for red cell production EXCEPT', '["Vitamin B12", "Iron", "Calcium", "Folic acid"]'::jsonb, 2, '✔ Calcium: Red cell production needs iron, vitamin B12, folic acid (and erythropoietin). Calcium is for bones, clotting and muscle.

Why the other options are wrong:
✘ Iron: Needed for haemoglobin.
✘ Vitamin B12: Needed for DNA synthesis in red cell precursors.
✘ Folic acid: Needed for DNA synthesis.'),
('GNS 110–220 · Anatomy & Physiology', 'The female breast is made up of about', '["15–20 lobes", "25–30 lobes", "40–50 lobes", "5–10 lobes"]'::jsonb, 0, '✔ 15–20 lobes: Each lobe drains through a lactiferous duct to the nipple.

Why the other options are wrong:
✘ 5–10 lobes: Too few.
✘ 25–30 lobes: Too many.
✘ 40–50 lobes: Far too many.'),
('GNS 111–221 · Foundation of Nursing', 'A client mistakes a rope for a snake. This is', '["Delirium", "An illusion", "A hallucination", "Derealisation"]'::jsonb, 1, '✔ An illusion: A misinterpretation of a real stimulus. A hallucination is a perception without any stimulus.

Why the other options are wrong:
✘ A hallucination: No real stimulus exists in a hallucination.
✘ Derealisation: A feeling that surroundings are unreal.
✘ Delirium: Acute confusional state; may include illusions but is not the term for this.'),
('GNS 111–221 · Foundation of Nursing', 'A patient lying flat on the back with one pillow under the head is in the', '["Left lateral position", "Semi-recumbent position", "Dorsal (supine) position", "Prone position"]'::jsonb, 2, '✔ Dorsal (supine) position: Also called dorsal recumbent when knees are flexed.

Why the other options are wrong:
✘ Semi-recumbent position: Head raised about 45°.
✘ Prone position: Lying face down.
✘ Left lateral position: Lying on the side.'),
('GNS 111–221 · Foundation of Nursing', 'Loud snoring breathing with puffing of the cheeks is', '["Stridor", "Grunting respiration", "Sighing breathing", "Stertorous breathing"]'::jsonb, 3, '✔ Stertorous breathing: Seen with partial airway obstruction in unconscious patients (e.g. stroke).

Why the other options are wrong:
✘ Stridor: High-pitched sound from upper airway narrowing.
✘ Sighing breathing: Deep occasional breaths.
✘ Grunting respiration: Expiratory grunt, typical of respiratory distress in newborns.'),
('GNS 111–221 · Foundation of Nursing', 'When the pause in the respiratory cycle comes after inspiration instead of after expiration, it is called', '["Kussmaul breathing", "Cheyne-Stokes", "Inverse respiration", "Sighing respiration"]'::jsonb, 2, '✔ Inverse respiration: Normally there is a short pause after expiration.

Why the other options are wrong:
✘ Sighing respiration: Occasional deep breaths.
✘ Cheyne-Stokes: Cycles of increasing then decreasing depth with apnoea.
✘ Kussmaul breathing: Deep rapid breathing in acidosis.'),
('GNS 111–221 · Foundation of Nursing', 'Cheyne-Stokes respiration is breathing that', '["Is a harsh whistling sound", "Is deep and rapid throughout", "Gets deeper and faster to a peak, then shallower, then stops for a period, in cycles", "Is irregular gasps with long pauses"]'::jsonb, 2, '✔ Gets deeper and faster to a peak, then shallower, then stops for a period, in cycles: Seen in heart failure, brainstem injury, raised intracranial pressure and near death.

Why the other options are wrong:
✘ Is a harsh whistling sound: That describes stridor or wheeze.
✘ Is deep and rapid throughout: That is Kussmaul breathing.
✘ Is irregular gasps with long pauses: That is Biot''s (ataxic) breathing.'),
('GNS 111–221 · Foundation of Nursing', 'Body temperature of 37 °C in Fahrenheit is', '["99.1 °F", "97.2 °F", "98.6 °F", "80.2 °F"]'::jsonb, 2, '✔ 98.6 °F: °F = (°C × 9/5) + 32 = 66.6 + 32 = 98.6.

Why the other options are wrong:
✘ 97.2 °F: Equals 36.2 °C.
✘ 99.1 °F: Equals 37.3 °C.
✘ 80.2 °F: Far too low.'),
('GNS 111–221 · Foundation of Nursing', 'During physical examination of the eye, the nurse can observe all EXCEPT', '["Strabismus (squint)", "Ptosis (drooping lid)", "Pain", "Pupil size and reaction"]'::jsonb, 2, '✔ Pain: Pain is subjective; it is reported by the patient, not observed.

Why the other options are wrong:
✘ Strabismus (squint): Can be seen.
✘ Ptosis (drooping lid): Can be seen.
✘ Pupil size and reaction: Can be seen.'),
('GNS 111–221 · Foundation of Nursing', 'A therapeutic nurse–client relationship is', '["Based on spontaneous communication", "Spontaneous, it just happens", "Planned and goal directed", "Mutually beneficial like a friendship"]'::jsonb, 2, '✔ Planned and goal directed: It focuses on the client''s needs, with clear purpose, phases (orientation, working, termination) and boundaries.

Why the other options are wrong:
✘ Spontaneous, it just happens: It is deliberate.
✘ Mutually beneficial like a friendship: The focus is the client, not mutual benefit.
✘ Based on spontaneous communication: Communication is purposeful.'),
('GNS 111–221 · Foundation of Nursing', 'When writing nursing interventions, the best guideline is to', '["Choose only actions the nurse can do without leaving the unit", "Write them in general terms for flexibility", "Make the statements specific so care is continuous between staff", "Make nursing care take priority over all other treatment"]'::jsonb, 2, '✔ Make the statements specific so care is continuous between staff: Clear specific instructions (what, how often, how much) let every nurse give the same care.

Why the other options are wrong:
✘ Write them in general terms for flexibility: General statements lead to inconsistent care.
✘ Choose only actions the nurse can do without leaving the unit: Not a guideline.
✘ Make nursing care take priority over all other treatment: Care is coordinated with the medical plan.'),
('GNS 111–221 · Foundation of Nursing', 'In nursing theory, all are metaparadigm concepts EXCEPT', '["Diagnosis", "Environment", "Person", "Nursing"]'::jsonb, 0, '✔ Diagnosis: The four metaparadigm concepts are person, environment, health and nursing.

Why the other options are wrong:
✘ Person: A metaparadigm concept.
✘ Nursing: A metaparadigm concept.
✘ Environment: A metaparadigm concept.'),
('GNS 111–221 · Foundation of Nursing', 'Viewing a person as a combination of biological, psychological, social and spiritual parts, constantly interacting with the environment, is the', '["Simultaneity paradigm", "Totality paradigm", "Shifting paradigm", "Prevailing paradigm"]'::jsonb, 1, '✔ Totality paradigm: The simultaneity paradigm instead views the person as a unified whole greater than the sum of parts.

Why the other options are wrong:
✘ Simultaneity paradigm: The contrasting view.
✘ Shifting paradigm: Not a nursing paradigm term.
✘ Prevailing paradigm: Not the named paradigm.'),
('GNS 111–221 · Foundation of Nursing', 'The theory of interpersonal relations in nursing was developed by', '["Ernestine Wiedenbach", "Virginia Henderson", "Faye Abdellah", "Hildegard Peplau"]'::jsonb, 3, '✔ Hildegard Peplau: She described the phases of the nurse–patient relationship (orientation, identification, exploitation, resolution).

Why the other options are wrong:
✘ Virginia Henderson: 14 basic needs.
✘ Faye Abdellah: 21 nursing problems.
✘ Ernestine Wiedenbach: Helping art of clinical nursing.'),
('GNS 111–221 · Foundation of Nursing', 'The International Council of Nurses (ICN) was founded in', '["1981", "1896", "1898", "1899"]'::jsonb, 3, '✔ 1899: It is the oldest international organisation of health professionals, based in Geneva.

Why the other options are wrong:
✘ 1896: Incorrect.
✘ 1898: Incorrect.
✘ 1981: Incorrect.'),
('GNS 111–221 · Foundation of Nursing', 'A soapy or oily medicated preparation rubbed onto the skin is a', '["Patch", "Poultice", "Kaolin", "Liniment"]'::jsonb, 3, '✔ Liniment: Applied with friction, often for muscle pain.

Why the other options are wrong:
✘ Poultice: A warm moist mass applied to the skin.
✘ Kaolin: A clay used as an absorbent.
✘ Patch: A transdermal adhesive system.'),
('GNS 111–221 · Foundation of Nursing', 'All are systemic routes of drug administration EXCEPT', '["Topical", "Sublingual", "Rectal", "Oral"]'::jsonb, 0, '✔ Topical: Topical drugs act locally on skin or mucosa. Oral, sublingual and rectal drugs are absorbed into the circulation.

Why the other options are wrong:
✘ Sublingual: Systemic.
✘ Rectal: Systemic.
✘ Oral: Systemic.'),
('GNS 111–221 · Foundation of Nursing', 'A drug bought without a prescription is called', '["A brand (trade) name drug", "A controlled drug", "An over-the-counter (OTC) drug", "A generic drug"]'::jsonb, 2, '✔ An over-the-counter (OTC) drug: E.g. paracetamol, antacids.

Why the other options are wrong:
✘ A brand (trade) name drug: Refers to naming, not prescription status.
✘ A generic drug: Refers to naming.
✘ A controlled drug: Needs strict prescription and records.'),
('GNS 111–221 · Foundation of Nursing', 'The greatest effect a drug can produce, however high the dose, is its', '["Physiological effect", "Affinity", "Maximal efficacy", "Potency"]'::jsonb, 2, '✔ Maximal efficacy: Efficacy is the size of the maximum effect; potency is the dose needed to produce an effect.

Why the other options are wrong:
✘ Potency: Potency is about dose, not the maximum effect.
✘ Affinity: How strongly a drug binds its receptor.
✘ Physiological effect: A general term.'),
('GNS 111–221 · Foundation of Nursing', 'Drugs that relieve anxiety, irritability and tension in therapeutic doses are', '["Nicotine", "Opioids", "CNS depressants (e.g. anxiolytics, sedatives)", "Stimulants"]'::jsonb, 2, '✔ CNS depressants (e.g. anxiolytics, sedatives): Benzodiazepines are examples.

Why the other options are wrong:
✘ Stimulants: Increase alertness and can worsen anxiety.
✘ Nicotine: A stimulant.
✘ Opioids: Primarily analgesics.'),
('GNS 111–221 · Foundation of Nursing', 'The main goal of oxygen therapy is to', '["Treat respiratory diseases", "Prevent brain damage", "Prevent or relieve hypoxia", "Prevent cardiac arrest"]'::jsonb, 2, '✔ Prevent or relieve hypoxia: Oxygen treats low tissue oxygen; it does not treat the underlying disease.

Why the other options are wrong:
✘ Treat respiratory diseases: It supports the patient while the cause is treated.
✘ Prevent cardiac arrest: A possible benefit but not the main goal.
✘ Prevent brain damage: A consequence, not the definition of the goal.'),
('GNS 111–221 · Foundation of Nursing', 'For in-hospital cardiac arrest with a shockable rhythm, defibrillation should ideally be given within', '["2 hours", "10 minutes", "5 minutes", "3 minutes"]'::jsonb, 3, '✔ 3 minutes: Each minute of delay in VF lowers survival; early CPR and rapid defibrillation are key.

Why the other options are wrong:
✘ 10 minutes: Far too late.
✘ 5 minutes: Longer than recommended.
✘ 2 hours: Far too late.'),
('GNS 111–221 · Foundation of Nursing', 'The balance between nutrient intake and the body''s requirements is called', '["Nutritional level", "Nutritional gauge", "Nutritional standard", "Nutritional status"]'::jsonb, 3, '✔ Nutritional status: Assessed with anthropometry, biochemistry, clinical signs and diet history (ABCD).

Why the other options are wrong:
✘ Nutritional standard: Not the term.
✘ Nutritional level: Not the term.
✘ Nutritional gauge: Not the term.'),
('GNS 111–221 · Foundation of Nursing', 'Indigestible carbohydrate that does not dissolve in water is', '["Soluble fibre", "Complex carbohydrate", "Saturated carbohydrate", "Insoluble fibre"]'::jsonb, 3, '✔ Insoluble fibre: E.g. bran, vegetable skins; adds bulk and prevents constipation.

Why the other options are wrong:
✘ Soluble fibre: Dissolves in water (oats, beans) and lowers cholesterol.
✘ Complex carbohydrate: Starches; mostly digestible.
✘ Saturated carbohydrate: Not a term.'),
('GNS 111–221 · Foundation of Nursing', 'Which vitamin prevents rickets (antirachitic vitamin)?', '["Vitamin D", "Vitamin E", "Vitamin A", "Vitamin B"]'::jsonb, 0, '✔ Vitamin D: It promotes calcium and phosphate absorption for bone mineralisation.

Why the other options are wrong:
✘ Vitamin A: Vision and epithelium.
✘ Vitamin E: Antioxidant.
✘ Vitamin B: Energy metabolism, nerves, blood.'),
('GNS 111–221 · Foundation of Nursing', 'A client is on droplet precautions. When taking the temperature, the most essential item is', '["A mask", "Gown", "Goggles", "Gloves"]'::jsonb, 0, '✔ A mask: Droplets travel about 1–2 metres from coughs and sneezes; a surgical mask protects the nurse.

Why the other options are wrong:
✘ Gown: Needed for contact precautions.
✘ Gloves: For contact with body fluids, not the key droplet barrier.
✘ Goggles: Only if splashes are likely.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which assessment finding supports Cushing syndrome?', '["Weight gain with fat on the trunk, face and upper back", "Bulging eyes", "Weight loss and low blood pressure", "Darkening of the skin"]'::jsonb, 0, '✔ Weight gain with fat on the trunk, face and upper back: Excess cortisol causes moon face, buffalo hump and truncal obesity, with thin limbs, striae and high blood sugar.

Why the other options are wrong:
✘ Darkening of the skin: More typical of Addison''s disease (high ACTH).
✘ Weight loss and low blood pressure: Addison''s disease.
✘ Bulging eyes: Graves'' disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is a priority concern for a client with partial-thickness burns?', '["Absent sensation", "Fluid volume excess", "Acute pain", "Imbalanced nutrition: more than requirements"]'::jsonb, 2, '✔ Acute pain: Partial-thickness burns keep nerve endings and are very painful; full-thickness burns may be painless.

Why the other options are wrong:
✘ Fluid volume excess: The risk is fluid loss, not excess.
✘ Imbalanced nutrition: more than requirements: Burns increase needs.
✘ Absent sensation: Occurs in full-thickness burns.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The ability of the immune system to recognise "self" and not attack it is called', '["Humoral immunity", "Antigenic immunity", "Self-tolerance", "Specific immunity"]'::jsonb, 2, '✔ Self-tolerance: Failure of self-tolerance leads to autoimmune disease.

Why the other options are wrong:
✘ Specific immunity: Response to particular antigens.
✘ Antigenic immunity: Not a standard term.
✘ Humoral immunity: Antibody-mediated immunity.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Acid-fast bacilli (AFB), seen on Ziehl–Neelsen staining of sputum, usually indicate', '["Neisseria gonorrhoeae", "Escherichia coli", "Staphylococcus aureus", "Mycobacterium tuberculosis"]'::jsonb, 3, '✔ Mycobacterium tuberculosis: AFB means Acid-Fast Bacilli; they keep the stain after acid-alcohol washing.

Why the other options are wrong:
✘ Staphylococcus aureus: Gram-positive cocci.
✘ Neisseria gonorrhoeae: Gram-negative diplococci.
✘ Escherichia coli: Gram-negative rods.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The causative organism of syphilis is', '["Herpes simplex virus", "Neisseria gonorrhoeae", "Treponema pallidum", "Chlamydia trachomatis"]'::jsonb, 2, '✔ Treponema pallidum: A spirochaete; treated with benzathine penicillin.

Why the other options are wrong:
✘ Neisseria gonorrhoeae: Causes gonorrhoea.
✘ Herpes simplex virus: Causes genital herpes.
✘ Chlamydia trachomatis: Causes chlamydia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Condylomata acuminata (genital warts) are caused by', '["Human papillomavirus (HPV)", "Herpes simplex virus", "Chlamydia trachomatis", "Klebsiella granulomatis"]'::jsonb, 0, '✔ Human papillomavirus (HPV): Types 6 and 11 cause warts; types 16 and 18 cause cervical cancer.

Why the other options are wrong:
✘ Herpes simplex virus: Painful vesicles.
✘ Klebsiella granulomatis: Granuloma inguinale.
✘ Chlamydia trachomatis: Urethritis, cervicitis, lymphogranuloma venereum.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Granuloma inguinale (donovanosis) is caused by', '["Treponema pallidum", "Human papillomavirus", "Klebsiella granulomatis", "Haemophilus ducreyi"]'::jsonb, 2, '✔ Klebsiella granulomatis: Painless, beefy-red genital ulcers.

Why the other options are wrong:
✘ Treponema pallidum: Syphilis.
✘ Human papillomavirus: Genital warts.
✘ Haemophilus ducreyi: Chancroid (painful ulcers).'),
('GNS 122–320 · Medical-Surgical Nursing', 'The incubation period of chlamydia infection is about', '["29–38 days", "7–21 days", "22–28 days", "3–6 days"]'::jsonb, 1, '✔ 7–21 days: Many infections are silent, especially in women, and can cause PID and infertility.

Why the other options are wrong:
✘ 3–6 days: Closer to gonorrhoea (2–7 days).
✘ 22–28 days: Too long.
✘ 29–38 days: Too long.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Women with inherited BRCA1 or BRCA2 gene mutations have a higher risk of', '["Breast and ovarian cancers", "Breast and gastric cancers", "Breast and cervical cancers", "Breast and endometrial cancers"]'::jsonb, 0, '✔ Breast and ovarian cancers: These are tumour-suppressor genes; carriers may need screening or preventive surgery.

Why the other options are wrong:
✘ Breast and cervical cancers: Cervical cancer is linked to HPV.
✘ Breast and endometrial cancers: Endometrial cancer is more linked to unopposed oestrogen and Lynch syndrome.
✘ Breast and gastric cancers: Not the classic association.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Irregular, acyclic bleeding from the uterus between periods is called', '["Polymenorrhoea", "Menometrorrhagia", "Menorrhagia", "Metrorrhagia"]'::jsonb, 3, '✔ Metrorrhagia: Menorrhagia is heavy regular periods; menometrorrhagia is heavy and irregular; polymenorrhoea is cycles shorter than 21 days.

Why the other options are wrong:
✘ Menorrhagia: Heavy but regular periods.
✘ Polymenorrhoea: Frequent periods.
✘ Menometrorrhagia: Heavy and irregular combined.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All are positions used for gynaecological examination EXCEPT', '["Sims''", "Lithotomy", "Fowler''s position", "Dorsal recumbent"]'::jsonb, 2, '✔ Fowler''s position: Sitting up; used for breathing and comfort. Lithotomy, Sims'' and dorsal positions are used for pelvic examination.

Why the other options are wrong:
✘ Lithotomy: Used for pelvic and vaginal procedures.
✘ Sims'': Used for vaginal and rectal examination.
✘ Dorsal recumbent: Used for vaginal examination.'),
('GNS 314 · Mental Health Nursing', 'Depression is associated with a deficiency of', '["Acetylcholine", "Dopamine excess", "GABA excess", "Serotonin (5-hydroxytryptamine, 5-HT)"]'::jsonb, 3, '✔ Serotonin (5-hydroxytryptamine, 5-HT): SSRIs such as fluoxetine increase serotonin; noradrenaline is also implicated.

Why the other options are wrong:
✘ Dopamine excess: Linked to psychosis.
✘ Acetylcholine: Linked to Alzheimer''s disease.
✘ GABA excess: GABA is calming; low GABA is linked to anxiety.'),
('GNS 314 · Mental Health Nursing', 'All are features of dementia EXCEPT', '["Impaired (clouded) consciousness", "Loss of learned skills", "Impaired memory", "Loss of judgement"]'::jsonb, 0, '✔ Impaired (clouded) consciousness: Consciousness is clear in dementia; clouding of consciousness suggests delirium.

Why the other options are wrong:
✘ Impaired memory: A core feature.
✘ Loss of judgement: A feature.
✘ Loss of learned skills: A feature.'),
('GNS 314 · Mental Health Nursing', 'Susceptibility to mental illness is often related to', '["Encouragement", "Heredity", "Affection", "Guidance"]'::jsonb, 1, '✔ Heredity: Many disorders (schizophrenia, bipolar disorder) run in families, together with environmental stress.

Why the other options are wrong:
✘ Affection: Protective, not a cause.
✘ Encouragement: Not a cause.
✘ Guidance: Not a cause.'),
('GNS 312/321 · Child Health', 'Giving infants foods and liquids in addition to breast milk (from 6 months) is called', '["Balanced feeding", "Complementary feeding", "Formula feeding", "Supplementary feeding"]'::jsonb, 1, '✔ Complementary feeding: It complements breast milk, which continues to 2 years or beyond.

Why the other options are wrong:
✘ Supplementary feeding: Usually refers to extra feeding for undernourished groups.
✘ Balanced feeding: Not the term.
✘ Formula feeding: Breast-milk substitutes.'),
('GNS 312/321 · Child Health', 'The gradual introduction of solid foods while the baby is still breastfeeding is', '["Weaning", "Withdrawing", "Winning", "Weakening"]'::jsonb, 0, '✔ Weaning: It should be gradual, starting with soft, energy-rich foods at 6 months.

Why the other options are wrong:
✘ Withdrawing: Not the term.
✘ Weakening: Not the term.
✘ Winning: Not a term.'),
('GNS 312/321 · Child Health', 'All are components of the essential child survival package EXCEPT', '["Care of the newborn", "Integrated management of childhood illness", "School health", "Micronutrient supplementation"]'::jsonb, 2, '✔ School health: Child survival focuses on under-5s: newborn care, immunisation, IMCI, micronutrients, breastfeeding, ORT.

Why the other options are wrong:
✘ Care of the newborn: A component.
✘ Micronutrient supplementation: A component.
✘ Integrated management of childhood illness: A component.'),
('GNS 312/321 · Child Health', 'A child likely to have a bad outcome when exposed to the same hardship as other children is described as', '["Handicapped", "Exposed", "Unfortunate", "Vulnerable"]'::jsonb, 3, '✔ Vulnerable: Vulnerability depends on factors such as malnutrition, poverty and illness.

Why the other options are wrong:
✘ Handicapped: Refers to disability.
✘ Exposed: Exposure alone does not imply higher risk.
✘ Unfortunate: Not a technical term.'),
('GNS 312/321 · Child Health', 'Jaundice appearing in the first 24 hours of life is commonly caused by all EXCEPT', '["Breastfeeding", "Haemolysis", "Prematurity with haemolysis or infection", "Sepsis"]'::jsonb, 0, '✔ Breastfeeding: Breastfeeding and breast-milk jaundice appear later (after day 3 and after the first week). Jaundice in the first 24 hours is pathological, mostly from haemolysis (Rh/ABO incompatibility, G6PD) or sepsis.

Why the other options are wrong:
✘ Haemolysis: The commonest cause of jaundice in the first 24 hours.
✘ Sepsis: A cause.
✘ Prematurity with haemolysis or infection: Increases risk.'),
('GNS 312/321 · Child Health', 'All are features of intussusception EXCEPT', '["Withdrawal and quietness throughout", "Vomiting and lethargy", "Loud cry with knees drawn up", "Sausage-shaped abdominal mass"]'::jsonb, 0, '✔ Withdrawal and quietness throughout: Intussusception causes episodes of sudden severe pain with screaming and drawing up of the knees, vomiting, a sausage-shaped mass and "redcurrant jelly" stools.

Why the other options are wrong:
✘ Loud cry with knees drawn up: Typical colicky pain.
✘ Sausage-shaped abdominal mass: Typical sign.
✘ Vomiting and lethargy: Typical signs.'),
('GNS 312/321 · Child Health', 'A large, harsh systolic murmur with a thrill at the left lower sternal border is characteristic of', '["Atrial septal defect", "Ventricular septal defect", "Tetralogy of Fallot", "Coarctation of the aorta"]'::jsonb, 1, '✔ Ventricular septal defect: Blood shunts from the high-pressure left ventricle to the right ventricle.

Why the other options are wrong:
✘ Atrial septal defect: Soft ejection murmur with fixed split S2.
✘ Coarctation of the aorta: Weak femoral pulses, upper-limb hypertension.
✘ Tetralogy of Fallot: Cyanosis, "tet spells".'),
('GNS 312/321 · Child Health', 'After cleft lip repair, the infant should be positioned', '["On the side or back, never prone", "Head down", "Prone", "Knee–chest"]'::jsonb, 0, '✔ On the side or back, never prone: Prone positioning lets the baby rub the suture line on the sheets. Elbow restraints prevent touching the wound.

Why the other options are wrong:
✘ Prone: Risks damage to the repair.
✘ Knee–chest: Not appropriate.
✘ Head down: Not appropriate.'),
('GNS 312/321 · Child Health', 'In the early stage of nephrotic syndrome, the child''s diet should be', '["Adequate protein and low salt", "Very high protein", "High salt, high fluid", "Low potassium, low calorie"]'::jsonb, 0, '✔ Adequate protein and low salt: Salt restriction reduces oedema; protein is given at normal levels, not high.

Why the other options are wrong:
✘ Very high protein: Not recommended; it may stress the kidneys.
✘ Low potassium, low calorie: Not the focus.
✘ High salt, high fluid: Worsens oedema.'),
('Midwifery · Antenatal Care', 'Average total weight gain by the end of pregnancy is about', '["20 kg", "12.5 kg", "5 kg", "8.5 kg"]'::jsonb, 1, '✔ 12.5 kg: For a normal-weight woman the range is about 11.5–16 kg.

Why the other options are wrong:
✘ 8.5 kg: Too little for a normal-weight woman.
✘ 20 kg: Too much.
✘ 5 kg: Too little.'),
('Midwifery · Antenatal Care', 'A high-risk pregnancy is one that', '["Includes all medical conditions of the mother", "Only emergency conditions", "Threatens the health or life of the mother or her fetus", "Only pregnancy-related conditions"]'::jsonb, 2, '✔ Threatens the health or life of the mother or her fetus: Examples: hypertension, diabetes, previous caesarean, multiple pregnancy, anaemia, age extremes.

Why the other options are wrong:
✘ Includes all medical conditions of the mother: Not all conditions make a pregnancy high risk.
✘ Only emergency conditions: Many risks are chronic.
✘ Only pregnancy-related conditions: Pre-existing diseases also count.'),
('Midwifery · Antenatal Care', 'The two layers of the early embryonic disc are', '["Mesoderm and body stalk", "Ectoderm (epiblast) and endoderm (hypoblast)", "Ectoderm and placenta", "Endoderm and mesoderm"]'::jsonb, 1, '✔ Ectoderm (epiblast) and endoderm (hypoblast): The mesoderm forms later during gastrulation (week 3).

Why the other options are wrong:
✘ Ectoderm and placenta: The placenta is not a germ layer.
✘ Endoderm and mesoderm: Mesoderm comes later.
✘ Mesoderm and body stalk: Not correct.'),
('Midwifery · Labour & Delivery', 'All are indications for operative (assisted) vaginal delivery EXCEPT', '["Maternal heart disease", "Non-reassuring fetal status in the second stage", "Prolonged first stage of labour", "Maternal exhaustion"]'::jsonb, 2, '✔ Prolonged first stage of labour: Forceps or vacuum need a fully dilated cervix, so they are used only in the second stage. A prolonged first stage may need augmentation or caesarean section.

Why the other options are wrong:
✘ Maternal heart disease: Shortens the second stage to reduce maternal effort.
✘ Maternal exhaustion: An indication in the second stage.
✘ Non-reassuring fetal status in the second stage: An indication.'),
('Midwifery · Labour & Delivery', 'Fetal position describes', '["How the fetus folds itself (flexion)", "The part lying lowest in the pelvis", "The relationship of the denominator to the right or left side of the maternal pelvis", "The level of the fetus relative to the umbilicus"]'::jsonb, 2, '✔ The relationship of the denominator to the right or left side of the maternal pelvis: E.g. left occipito-anterior (LOA).

Why the other options are wrong:
✘ The part lying lowest in the pelvis: That is the presentation or presenting part.
✘ How the fetus folds itself (flexion): That is the attitude.
✘ The level of the fetus relative to the umbilicus: Not a definition used.'),
('Midwifery · Labour & Delivery', 'The main aim of emergency obstetric and newborn care (EmONC) facilities is to reduce', '["Neonatal morbidity only", "Maternal mortality only", "Maternal and neonatal mortality and morbidity", "Pregnancies"]'::jsonb, 2, '✔ Maternal and neonatal mortality and morbidity: EmONC includes parenteral antibiotics, oxytocics, anticonvulsants, manual removal of placenta, removal of retained products, assisted vaginal delivery, newborn resuscitation (and caesarean section and blood transfusion in comprehensive EmONC).

Why the other options are wrong:
✘ Maternal mortality only: Newborns are included.
✘ Neonatal morbidity only: Too narrow.
✘ Pregnancies: Not the aim.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Immunity given by a toxoid (e.g. tetanus toxoid) is', '["Herd immunity", "Passive immunity", "Innate immunity", "Artificially acquired active immunity"]'::jsonb, 3, '✔ Artificially acquired active immunity: The toxoid stimulates the body to make its own antibodies, giving long-lasting protection. Passive immunity is ready-made antibody (e.g. antitetanus immunoglobulin).

Why the other options are wrong:
✘ Passive immunity: Ready-made antibodies; short-lived.
✘ Innate immunity: Present from birth; not from vaccines.
✘ Herd immunity: Community-level protection.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Racial (genetic, species) immunity is a type of', '["Acquired immunity", "Innate (natural) immunity", "Active immunity", "Passive immunity"]'::jsonb, 1, '✔ Innate (natural) immunity: It is inborn resistance, not acquired from infection or vaccination.

Why the other options are wrong:
✘ Active immunity: Acquired by infection or vaccine.
✘ Passive immunity: Ready-made antibodies.
✘ Acquired immunity: Developed after birth.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An activity of primary prevention is', '["Treatment", "Screening", "Chemoprophylaxis (and immunisation)", "Diagnosis"]'::jsonb, 2, '✔ Chemoprophylaxis (and immunisation): Primary prevention stops disease before it starts: health promotion and specific protection such as vaccines, IPTp, prophylactic drugs.

Why the other options are wrong:
✘ Screening: Secondary prevention (early detection).
✘ Diagnosis: Secondary prevention.
✘ Treatment: Secondary or tertiary prevention.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An important activity in secondary prevention is', '["Immunisation", "Early diagnosis (with prompt treatment)", "Disinfection", "Rehabilitation"]'::jsonb, 1, '✔ Early diagnosis (with prompt treatment): Secondary prevention detects disease early, e.g. screening, case finding, Pap smear.

Why the other options are wrong:
✘ Rehabilitation: Tertiary prevention.
✘ Disinfection: Environmental/primary measure.
✘ Immunisation: Primary prevention.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The resistance of a group to the introduction and spread of an infection, because many members are immune, is', '["Resistivity", "Individual immunity", "Inherent resistance", "Herd immunity"]'::jsonb, 3, '✔ Herd immunity: When enough people are immune, transmission chains break and unvaccinated people are protected.

Why the other options are wrong:
✘ Individual immunity: Applies to a person, not a group.
✘ Inherent resistance: Not the term.
✘ Resistivity: Not a term.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Immunity is resistance usually associated with the presence of', '["Immunisation", "Antigens", "Antibodies", "Vaccines"]'::jsonb, 2, '✔ Antibodies: Antibodies (and immune cells) protect against infection. Antigens are the foreign substances that trigger them.

Why the other options are wrong:
✘ Antigens: Antigens provoke immunity; they are not the protection.
✘ Vaccines: A way to acquire immunity.
✘ Immunisation: A process, not the resistance.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The process of awakening policy makers to support and be involved in PHC is called', '["Orientation", "Mobilisation", "Advocacy", "Collaboration"]'::jsonb, 2, '✔ Advocacy: Advocacy targets decision-makers to gain political and financial support.

Why the other options are wrong:
✘ Mobilisation: Brings communities and resources together.
✘ Orientation: Introducing people to a programme.
✘ Collaboration: Working together across sectors.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The process by which community members take responsibility for their own health and development is', '["Community participation (involvement)", "Community diagnosis", "Community orientation", "Community mobilisation"]'::jsonb, 0, '✔ Community participation (involvement): A core PHC principle that promotes self-reliance.

Why the other options are wrong:
✘ Community diagnosis: Assessing community health problems.
✘ Community orientation: Informing the community.
✘ Community mobilisation: Bringing people together for action; participation is the ongoing sharing of responsibility.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A role of the PHC worker is to', '["Encourage people to keep unhealthy habits", "Limit the community''s options for solving problems", "Share scientific health knowledge with community members", "Help people choose careers"]'::jsonb, 2, '✔ Share scientific health knowledge with community members: Health education empowers communities to prevent disease.

Why the other options are wrong:
✘ Limit the community''s options for solving problems: The opposite of participation.
✘ Encourage people to keep unhealthy habits: The opposite.
✘ Help people choose careers: Not a PHC role.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is NOT a key characteristic of primary health care?', '["Acceptability", "Accessibility", "Affordability", "Accountability (as a defining characteristic)"]'::jsonb, 3, '✔ Accountability (as a defining characteristic): PHC is defined by being accessible, affordable, acceptable and appropriate, with community participation and intersectoral collaboration.

Why the other options are wrong:
✘ Accessibility: A key characteristic.
✘ Affordability: A key characteristic.
✘ Acceptability: A key characteristic.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An appropriate technology must be all EXCEPT', '["Effective", "Culturally acceptable", "Affordable", "Imported, not locally produced"]'::jsonb, 3, '✔ Imported, not locally produced: Appropriate technology should be effective, affordable, culturally acceptable and preferably locally made and maintained.

Why the other options are wrong:
✘ Effective: Required.
✘ Affordable: Required.
✘ Culturally acceptable: Required.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The main objective of community health nursing is', '["Optimal hospital care", "Optimal individual health only", "Optimal women''s health only", "Optimal individual, family and community health"]'::jsonb, 3, '✔ Optimal individual, family and community health: CHN serves both the individual and the whole community.

Why the other options are wrong:
✘ Optimal individual health only: Too narrow.
✘ Optimal women''s health only: Too narrow.
✘ Optimal hospital care: Not community nursing.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A person''s ideas, convictions and attitudes that influence their health are their', '["Health habits", "Health beliefs", "Health practices", "Health perceptions"]'::jsonb, 1, '✔ Health beliefs: The Health Belief Model explains behaviour through perceived susceptibility, severity, benefits and barriers.

Why the other options are wrong:
✘ Health habits: Routine behaviours.
✘ Health practices: Actions taken.
✘ Health perceptions: How health is viewed; not the full term.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The number of deaths per 1,000 (or 100,000) population in a year is the', '["Mortality (death) rate", "Life expectancy", "Fertility rate", "Morbidity rate"]'::jsonb, 0, '✔ Mortality (death) rate: Morbidity rate measures illness, not death.

Why the other options are wrong:
✘ Morbidity rate: Illness rate.
✘ Life expectancy: Average years of life expected.
✘ Fertility rate: Births.'),
('GNS 123–313 · Primary Health Care & Community Health', 'ASFR stands for', '["Age-specific fertility rate", "Age-standardised fatality rate", "Age-specific fertility ratio", "Age-specific fecundity rate"]'::jsonb, 0, '✔ Age-specific fertility rate: Live births per 1,000 women in a given age group per year.

Why the other options are wrong:
✘ Age-specific fecundity rate: Fecundity is biological capacity, not births.
✘ Age-specific fertility ratio: It is a rate.
✘ Age-standardised fatality rate: Incorrect.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Vibrio cholerae was isolated and identified by', '["Ronald Ross", "Louis Pasteur", "Robert Koch", "Alexander Fleming"]'::jsonb, 2, '✔ Robert Koch: In 1883 (Filippo Pacini had described it earlier in 1854).

Why the other options are wrong:
✘ Ronald Ross: Malaria transmission by mosquitoes.
✘ Alexander Fleming: Penicillin.
✘ Louis Pasteur: Germ theory, rabies and anthrax vaccines.'),
('GNS 315 · Emergency & Disaster Nursing', 'The compression-to-ventilation ratio for adult CPR is', '["30:2", "30:1", "15:1", "15:2"]'::jsonb, 0, '✔ 30:2: For one or two rescuers in adults; compress 5–6 cm at 100–120 per minute.

Why the other options are wrong:
✘ 15:2: Used for children and infants with two rescuers.
✘ 15:1: Not recommended.
✘ 30:1: Not recommended.'),
('GNS 315 · Emergency & Disaster Nursing', 'CPR is indicated in all EXCEPT', '["Simple syncope (fainting) with a pulse", "Unresponsive with no normal breathing", "Suffocation with cardiac arrest", "Drowning with no breathing or pulse"]'::jsonb, 0, '✔ Simple syncope (fainting) with a pulse: A fainted person still has breathing and a pulse; lay flat and raise the legs. CPR is for absent breathing and pulse (e.g. after drowning or suffocation).

Why the other options are wrong:
✘ Drowning with no breathing or pulse: CPR indicated.
✘ Suffocation with cardiac arrest: CPR indicated.
✘ Unresponsive with no normal breathing: CPR indicated.'),
('GNS 315 · Emergency & Disaster Nursing', 'All are components of disaster preparedness EXCEPT', '["Public education and training", "Educational qualification of residents", "Institutional framework", "Assessing vulnerability"]'::jsonb, 1, '✔ Educational qualification of residents: Preparedness includes vulnerability assessment, plans, institutional framework, warning systems, resources, public education and drills.

Why the other options are wrong:
✘ Assessing vulnerability: A component.
✘ Institutional framework: A component.
✘ Public education and training: A component.'),
('GNS 315 · Emergency & Disaster Nursing', 'Which theory is NOT concerned with crowd behaviour?', '["Convergence theory", "Emergent-norm theory", "Piaget''s theory", "Contagion theory"]'::jsonb, 2, '✔ Piaget''s theory: Piaget described cognitive development in children. Contagion, convergence and emergent-norm theories explain crowd behaviour.

Why the other options are wrong:
✘ Contagion theory: A crowd theory.
✘ Convergence theory: A crowd theory.
✘ Emergent-norm theory: A crowd theory.'),
('GST 310 · Management, Ethics & Professional Practice', 'A systematic process in which the nurse assesses the client''s needs and plans and coordinates services is', '["Advocate role", "Direct care provider", "Managerial role", "Case management"]'::jsonb, 3, '✔ Case management: The case manager coordinates care across providers for cost-effective outcomes.

Why the other options are wrong:
✘ Advocate role: Speaking up for the client.
✘ Managerial role: Managing staff and resources.
✘ Direct care provider: Hands-on care.'),
('GST 310 · Management, Ethics & Professional Practice', 'All are steps of the research process EXCEPT', '["Reviewing literature", "Condensing the findings", "Selecting a research design", "Identifying an area of interest"]'::jsonb, 1, '✔ Condensing the findings: Steps include identifying the problem, reviewing literature, formulating hypotheses, choosing a design, sampling, collecting and analysing data, interpreting and reporting.

Why the other options are wrong:
✘ Identifying an area of interest: A step.
✘ Reviewing literature: A step.
✘ Selecting a research design: A step.'),
('GST 310 · Management, Ethics & Professional Practice', 'Research is best described as', '["Reading textbooks", "Any problem-solving approach", "A systematic process that validates and refines existing knowledge and generates new knowledge", "Using questionnaires to ask people questions"]'::jsonb, 2, '✔ A systematic process that validates and refines existing knowledge and generates new knowledge: It is planned and orderly, using scientific methods.

Why the other options are wrong:
✘ Any problem-solving approach: Too broad.
✘ Using questionnaires to ask people questions: Only one data collection method.
✘ Reading textbooks: That is literature review, not research.'),
('GST 310 · Management, Ethics & Professional Practice', 'The main difference between qualitative and quantitative research is', '["Subjectivity versus objectivity", "Credibility versus validity", "Reliability versus dependability", "Generalisability versus transferability"]'::jsonb, 0, '✔ Subjectivity versus objectivity: Qualitative research explores meanings in words; quantitative research measures in numbers.

Why the other options are wrong:
✘ Credibility versus validity: These are quality criteria.
✘ Generalisability versus transferability: Quality criteria.
✘ Reliability versus dependability: Quality criteria.'),
('GST 310 · Management, Ethics & Professional Practice', 'The most appropriate sampling method in qualitative studies is', '["Purposive sampling", "Cluster sampling", "Stratified random sampling", "Simple random sampling"]'::jsonb, 0, '✔ Purposive sampling: Participants are chosen because they have experience of the topic.

Why the other options are wrong:
✘ Stratified random sampling: A probability method for quantitative studies.
✘ Cluster sampling: A probability method.
✘ Simple random sampling: A probability method.'),
('GST 310 · Management, Ethics & Professional Practice', 'A study that follows people with and without an exposure over time to see who develops an outcome is a', '["Cohort study", "Case–control study", "Randomised controlled trial", "Cross-sectional study"]'::jsonb, 0, '✔ Cohort study: It can measure incidence and relative risk.

Why the other options are wrong:
✘ Case–control study: Starts with the outcome and looks back at exposure.
✘ Cross-sectional study: One point in time.
✘ Randomised controlled trial: The investigator assigns the intervention.'),
('GST 310 · Management, Ethics & Professional Practice', 'In ethnographic research, the main data collection method is', '["Questionnaire", "Observation (participant observation)", "Secondary data", "Laboratory test"]'::jsonb, 1, '✔ Observation (participant observation): The researcher lives with or observes a cultural group.

Why the other options are wrong:
✘ Questionnaire: Mainly quantitative.
✘ Laboratory test: Not ethnographic.
✘ Secondary data: Not the main method.'),
('GST 310 · Management, Ethics & Professional Practice', 'The degree to which an instrument measures what it is meant to measure is', '["Validity", "Dependability", "Credibility", "Reliability"]'::jsonb, 0, '✔ Validity: Reliability is consistency of measurement.

Why the other options are wrong:
✘ Reliability: Consistency, not accuracy.
✘ Dependability: Qualitative equivalent of reliability.
✘ Credibility: Qualitative equivalent of internal validity.'),
('GST 310 · Management, Ethics & Professional Practice', 'Introducing the researcher''s own interest into the study, intentionally or not, is', '["Causality", "Matching", "Conformity", "Bias"]'::jsonb, 3, '✔ Bias: It distorts findings; it is reduced by randomisation, blinding and standard procedures.

Why the other options are wrong:
✘ Matching: A design technique to control confounding.
✘ Conformity: Not a research term.
✘ Causality: Cause-and-effect.'),
('GST 310 · Management, Ethics & Professional Practice', 'Height and weight are examples of', '["Discrete data", "Ordinal data", "Nominal data", "Continuous data"]'::jsonb, 3, '✔ Continuous data: They can take any value within a range (e.g. 65.3 kg).

Why the other options are wrong:
✘ Discrete data: Whole-number counts (e.g. number of children).
✘ Nominal data: Categories with no order.
✘ Ordinal data: Ordered categories.'),
('GST 310 · Management, Ethics & Professional Practice', 'Observed and expected frequencies are used to calculate', '["t-test", "Standard deviation", "Chi-square", "Correlation coefficient"]'::jsonb, 2, '✔ Chi-square: It tests association between categorical variables.

Why the other options are wrong:
✘ t-test: Compares two means.
✘ Correlation coefficient: Strength of linear relationship.
✘ Standard deviation: Spread of data.'),
('GST 310 · Management, Ethics & Professional Practice', 'The best description of the nurse''s role in research is', '["Avoiding research", "Only collecting data for experts", "Generating and using evidence-based findings", "Only ensuring generalisation"]'::jsonb, 2, '✔ Generating and using evidence-based findings: Nurses identify problems, take part in studies and apply findings to practice.

Why the other options are wrong:
✘ Only collecting data for experts: Too limited.
✘ Only ensuring generalisation: Not the role.
✘ Avoiding research: Incorrect.'),
('GST 310 · Management, Ethics & Professional Practice', 'The use of a computer to write letters, articles or reports is', '["Spreadsheet", "Word processing", "Operating system", "Data management"]'::jsonb, 1, '✔ Word processing: E.g. Microsoft Word.

Why the other options are wrong:
✘ Data management: Organising and storing data.
✘ Operating system: Software that runs the computer (e.g. Windows).
✘ Spreadsheet: For tables and calculations.'),
('GST 310 · Management, Ethics & Professional Practice', 'Which is NOT a web browser?', '["Safari", "Firefox", "Facebook", "Chrome"]'::jsonb, 2, '✔ Facebook: A social media platform. Chrome, Firefox and Safari are browsers.

Why the other options are wrong:
✘ Chrome: A browser.
✘ Firefox: A browser.
✘ Safari: A browser.'),
('GST 310 · Management, Ethics & Professional Practice', 'The modern concept of Gross Domestic Product (GDP) was developed by', '["John Maynard Keynes", "Simon Kuznets", "Adam Smith", "Karl Marx"]'::jsonb, 1, '✔ Simon Kuznets: In the 1930s; he won the Nobel Prize in Economics in 1971.

Why the other options are wrong:
✘ Adam Smith: Wrote The Wealth of Nations.
✘ John Maynard Keynes: Macroeconomic theory.
✘ Karl Marx: Political economy.'),
('GST 310 · Management, Ethics & Professional Practice', 'The normal demand curve slopes', '["Vertically", "Downward from left to right", "Upward", "Horizontally"]'::jsonb, 1, '✔ Downward from left to right: As price rises, quantity demanded falls (law of demand).

Why the other options are wrong:
✘ Upward: That is the supply curve.
✘ Horizontally: Perfectly elastic demand only.
✘ Vertically: Perfectly inelastic demand only.'),
('GST 310 · Management, Ethics & Professional Practice', 'A retail drug shop started by a nurse entrepreneur is a', '["Small-scale enterprise", "Large-scale enterprise", "Multinational enterprise", "Medium-scale enterprise"]'::jsonb, 0, '✔ Small-scale enterprise: Few staff and limited capital.

Why the other options are wrong:
✘ Large-scale enterprise: Many employees and large capital.
✘ Medium-scale enterprise: Larger than a single shop.
✘ Multinational enterprise: Operates across countries.'),
('GNS 111–221 · Foundation of Nursing', 'The functional unit of the kidney, of which each kidney has about one million, is the', '["Nephron", "Medulla", "Tubule", "Neurone"]'::jsonb, 0, '✔ Nephron: Each nephron has a glomerulus and tubules that filter blood and form urine.

Why the other options are wrong:
✘ Tubule: Part of the nephron, not the whole unit.
✘ Medulla: A region of the kidney.
✘ Neurone: The functional unit of the nervous system.'),
('GNS 111–221 · Foundation of Nursing', 'A urine output of less than 100 ml in 24 hours is', '["Polyuria", "Anuria", "Oliguria", "Enuresis"]'::jsonb, 1, '✔ Anuria: Oliguria is less than about 400 ml per day (or below 0.5 ml/kg/h); polyuria is more than about 3 litres per day.

Why the other options are wrong:
✘ Oliguria: Less than about 400 ml/day.
✘ Polyuria: Excessive urine.
✘ Enuresis: Involuntary passing of urine, e.g. bed-wetting.'),
('GNS 111–221 · Foundation of Nursing', 'The normal specific gravity of urine is about', '["1.050–1.060", "1.010–1.030", "1.030–1.040", "1.000–1.005"]'::jsonb, 1, '✔ 1.010–1.030: High values suggest concentrated urine (dehydration); a fixed low value may suggest kidney failure or diabetes insipidus.

Why the other options are wrong:
✘ 1.030–1.040: Too concentrated.
✘ 1.000–1.005: Very dilute.
✘ 1.050–1.060: Abnormal.'),
('GNS 111–221 · Foundation of Nursing', 'The normal pH range of urine is about', '["1.0–3.0", "8.5–10", "7.35–7.45", "4.5–8.0"]'::jsonb, 3, '✔ 4.5–8.0: Average about 6; diet and acid–base status affect it.

Why the other options are wrong:
✘ 1.0–3.0: Too acidic.
✘ 8.5–10: Too alkaline.
✘ 7.35–7.45: That is blood pH.'),
('GNS 111–221 · Foundation of Nursing', 'Normal urine is clear and amber (straw) coloured because of', '["Urobilin (urochrome) pigment", "Creatinine", "Oxalates", "Ammonia"]'::jsonb, 0, '✔ Urobilin (urochrome) pigment: A breakdown product of bilirubin.

Why the other options are wrong:
✘ Creatinine: A colourless waste product.
✘ Ammonia: Causes the smell of stale urine.
✘ Oxalates: Crystals, not the colour.'),
('GNS 111–221 · Foundation of Nursing', 'When testing urine with litmus paper, blue litmus turning red means the urine is', '["Neutral", "Acidic", "Alkaline", "Contains glucose"]'::jsonb, 1, '✔ Acidic: Red litmus turning blue means alkaline.

Why the other options are wrong:
✘ Alkaline: Red turns blue in alkaline urine.
✘ Neutral: Neither paper changes colour.
✘ Contains glucose: Litmus does not test for glucose.'),
('GNS 111–221 · Foundation of Nursing', 'Ketones in the urine (ketonuria) may be found in all EXCEPT', '["Starvation", "Diabetes mellitus (DKA)", "Simple urinary tract infection", "Excessive vomiting"]'::jsonb, 2, '✔ Simple urinary tract infection: Ketonuria comes from fat breakdown: diabetic ketoacidosis, starvation, prolonged vomiting (e.g. hyperemesis) and low-carbohydrate states.

Why the other options are wrong:
✘ Diabetes mellitus (DKA): A cause.
✘ Starvation: A cause.
✘ Excessive vomiting: A cause.'),
('GNS 111–221 · Foundation of Nursing', 'When using a reagent strip (e.g. Albustix) to test urine, the nurse should', '["Soak the strip in urine for 5 minutes", "Read the result at any time convenient", "Leave the bottle open for the next test", "Remove one strip, close the bottle at once, dip briefly, tap off excess and read against the colour chart at the stated time"]'::jsonb, 3, '✔ Remove one strip, close the bottle at once, dip briefly, tap off excess and read against the colour chart at the stated time: Leaving the bottle open lets moisture spoil the strips; reading too early or late gives false results.

Why the other options are wrong:
✘ Leave the bottle open for the next test: Moisture ruins the strips.
✘ Soak the strip in urine for 5 minutes: Over-soaking washes out reagents.
✘ Read the result at any time convenient: Timing matters.'),
('GNS 111–221 · Foundation of Nursing', 'A healthy adult passes about how much urine a day?', '["100–200 ml", "500 ml", "4,000–5,000 ml", "1,000–2,000 ml (about 1–1.5 litres on average)"]'::jsonb, 3, '✔ 1,000–2,000 ml (about 1–1.5 litres on average): Depends on fluid intake; at least 30 ml per hour (0.5 ml/kg/h) shows adequate kidney perfusion.

Why the other options are wrong:
✘ 100–200 ml: Oliguria/anuria.
✘ 4,000–5,000 ml: Polyuria.
✘ 500 ml: Too little for a healthy adult.'),
('GNS 111–221 · Foundation of Nursing', 'Tepid sponging is used to', '["Clean a wound", "Treat shivering", "Reduce high body temperature by evaporation of water from the skin", "Treat hypothermia"]'::jsonb, 2, '✔ Reduce high body temperature by evaporation of water from the skin: The water is tepid (about 27–32 °C), not cold, to avoid shivering, which would raise temperature.

Why the other options are wrong:
✘ Treat hypothermia: Tepid sponging cools; hypothermia needs warming.
✘ Clean a wound: Not its purpose.
✘ Treat shivering: Shivering is a reason to stop.'),
('GNS 111–221 · Foundation of Nursing', 'Why is cold water not used for sponging a feverish patient?', '["Cold water cannot evaporate", "It causes burns", "It causes shivering and vasoconstriction, which raise the temperature", "It is too expensive"]'::jsonb, 2, '✔ It causes shivering and vasoconstriction, which raise the temperature: Tepid water cools gently by evaporation.

Why the other options are wrong:
✘ It is too expensive: Not the reason.
✘ Cold water cannot evaporate: It can, but causes vasoconstriction.
✘ It causes burns: Not the reason.'),
('GNS 111–221 · Foundation of Nursing', 'After tepid sponging, the temperature is rechecked after about', '["30 minutes", "24 hours", "4 hours", "5 minutes"]'::jsonb, 0, '✔ 30 minutes: The fall is recorded on the chart; sponging may be repeated if needed.

Why the other options are wrong:
✘ 5 minutes: Too soon to see a true change.
✘ 4 hours: Too late to evaluate.
✘ 24 hours: Too late.'),
('GNS 111–221 · Foundation of Nursing', 'Body heat is lost by', '["Radiotherapy and conduction", "Shivering and vasoconstriction", "Radiation, conduction, convection and evaporation", "Metabolism and exercise"]'::jsonb, 2, '✔ Radiation, conduction, convection and evaporation: These are the four mechanisms; tepid sponging uses evaporation and conduction.

Why the other options are wrong:
✘ Radiotherapy and conduction: Radiotherapy is a cancer treatment.
✘ Metabolism and exercise: These produce heat.
✘ Shivering and vasoconstriction: These conserve or produce heat.'),
('GNS 111–221 · Foundation of Nursing', 'The part of the brain that regulates body temperature is the', '["Medulla oblongata", "Cerebellum", "Hypothalamus", "Pituitary gland"]'::jsonb, 2, '✔ Hypothalamus: It acts as the body''s thermostat.

Why the other options are wrong:
✘ Cerebellum: Coordination.
✘ Medulla oblongata: Breathing and heart rate.
✘ Pituitary gland: Endocrine gland under hypothalamic control.'),
('GNS 111–221 · Foundation of Nursing', '37.5 °C converted to Fahrenheit is', '["101.3 °F", "100.4 °F", "99.5 °F", "98.6 °F"]'::jsonb, 2, '✔ 99.5 °F: (37.5 × 9/5) + 32 = 67.5 + 32 = 99.5.

Why the other options are wrong:
✘ 98.6 °F: That is 37 °C.
✘ 100.4 °F: That is 38 °C.
✘ 101.3 °F: That is 38.5 °C.'),
('GNS 111–221 · Foundation of Nursing', '102.8 °F converted to Celsius is', '["40.5 °C", "37.5 °C", "38.0 °C", "39.3 °C"]'::jsonb, 3, '✔ 39.3 °C: (102.8 − 32) × 5/9 = 70.8 × 5/9 = 39.3.

Why the other options are wrong:
✘ 38.0 °C: Equals 100.4 °F.
✘ 40.5 °C: Equals 104.9 °F.
✘ 37.5 °C: Equals 99.5 °F.'),
('GNS 111–221 · Foundation of Nursing', 'A pressure injury (pressure ulcer) is', '["An allergic skin rash", "Localised damage to skin and underlying tissue, usually over a bony prominence, from pressure or pressure with shear", "An infection of the hair follicle", "A burn from hot water"]'::jsonb, 1, '✔ Localised damage to skin and underlying tissue, usually over a bony prominence, from pressure or pressure with shear: Friction and moisture add to the risk.

Why the other options are wrong:
✘ An infection of the hair follicle: That is a boil.
✘ A burn from hot water: A burn.
✘ An allergic skin rash: Not a pressure injury.'),
('GNS 111–221 · Foundation of Nursing', 'Which is a pressure-ulcer risk assessment scale?', '["Glasgow Coma Scale", "APGAR score", "Waterlow (also Braden and Norton) scale", "Bishop score"]'::jsonb, 2, '✔ Waterlow (also Braden and Norton) scale: These scales score risk factors such as mobility, continence, nutrition and sensation.

Why the other options are wrong:
✘ Glasgow Coma Scale: Measures level of consciousness.
✘ APGAR score: Newborn assessment.
✘ Bishop score: Cervical favourability for induction.'),
('GNS 111–221 · Foundation of Nursing', 'The most important measure to prevent pressure injuries in a bedridden patient is', '["Using ring cushions (doughnuts)", "Changing position at least every 2 hours", "Massaging red bony areas vigorously", "Keeping the patient in one comfortable position"]'::jsonb, 1, '✔ Changing position at least every 2 hours: Relieving pressure restores blood flow to the tissues. Good nutrition, dry skin and pressure-relieving mattresses also help.

Why the other options are wrong:
✘ Massaging red bony areas vigorously: Damages tissue; no longer recommended.
✘ Using ring cushions (doughnuts): They concentrate pressure around the ring.
✘ Keeping the patient in one comfortable position: Increases risk.'),
('GNS 111–221 · Foundation of Nursing', 'Gordon''s functional health patterns include all EXCEPT', '["Blood group pattern", "Coping and stress tolerance", "Nutrition and metabolism", "Sleep and rest"]'::jsonb, 0, '✔ Blood group pattern: Gordon''s 11 patterns include health perception, nutrition, elimination, activity, sleep, cognition, self-perception, roles, sexuality, coping and values/beliefs.

Why the other options are wrong:
✘ Nutrition and metabolism: A pattern.
✘ Sleep and rest: A pattern.
✘ Coping and stress tolerance: A pattern.'),
('GNS 111–221 · Foundation of Nursing', 'The legal record that gives evidence of the care a client received is the', '["Ward round book only", "Patient''s record (chart)", "Diary", "Report"]'::jsonb, 1, '✔ Patient''s record (chart): Documentation must be accurate, timely, complete, objective and confidential.

Why the other options are wrong:
✘ Report: An oral or written handover of information.
✘ Diary: Not a legal record.
✘ Ward round book only: Not the full legal record.'),
('GNS 111–221 · Foundation of Nursing', 'In the lateral (side-lying) position, a pillow under the upper arm prevents', '["Ankle oedema", "Neck flexion", "Lumbar lordosis", "Internal rotation and adduction of the shoulder, and restricted chest expansion"]'::jsonb, 3, '✔ Internal rotation and adduction of the shoulder, and restricted chest expansion: Pillows support alignment and comfort.

Why the other options are wrong:
✘ Ankle oedema: Not the purpose.
✘ Neck flexion: A pillow under the head prevents lateral neck flexion.
✘ Lumbar lordosis: Flexing the top hip and knee helps the back.'),
('GNS 111–221 · Foundation of Nursing', 'A patient after mastectomy should NOT be', '["Given a pillow under the affected arm", "Turned to lie prone on the operated side", "Nursed in semi-Fowler''s position", "Encouraged to do gentle arm exercises as instructed"]'::jsonb, 1, '✔ Turned to lie prone on the operated side: This puts pressure on the wound and drains. Semi-Fowler''s with the affected arm raised on a pillow helps drainage.

Why the other options are wrong:
✘ Nursed in semi-Fowler''s position: Appropriate.
✘ Given a pillow under the affected arm: Appropriate.
✘ Encouraged to do gentle arm exercises as instructed: Appropriate.'),
('GNS 111–221 · Foundation of Nursing', 'When transferring a patient from bed to wheelchair, the nurse should first', '["Lock the wheels of the bed and wheelchair and raise the footrests out of the way", "Ask the patient to stand quickly", "Lift the patient by the arms", "Place the wheelchair far from the bed"]'::jsonb, 0, '✔ Lock the wheels of the bed and wheelchair and raise the footrests out of the way: This prevents the chair moving and the patient falling.

Why the other options are wrong:
✘ Ask the patient to stand quickly: May cause fainting (postural hypotension).
✘ Place the wheelchair far from the bed: Increases distance and risk.
✘ Lift the patient by the arms: Can injure the shoulders.'),
('GNS 111–221 · Foundation of Nursing', 'Before standing a patient up to transfer them, the nurse lets them dangle their legs at the edge of the bed in order to', '["Check for dizziness from postural hypotension", "Exercise the legs", "Make the bed", "Warm the feet"]'::jsonb, 0, '✔ Check for dizziness from postural hypotension: Sudden standing after bed rest can cause fainting.

Why the other options are wrong:
✘ Exercise the legs: Not the main reason.
✘ Warm the feet: Not the reason.
✘ Make the bed: Not the reason.'),
('GNS 111–221 · Foundation of Nursing', 'Good body mechanics include all EXCEPT', '["Keeping the load close to the body", "Using the large leg muscles to lift", "Bending from the waist with straight knees", "A wide base of support with feet apart"]'::jsonb, 2, '✔ Bending from the waist with straight knees: This strains the back. Bend the hips and knees, keep the back straight and the load close.

Why the other options are wrong:
✘ A wide base of support with feet apart: Correct.
✘ Keeping the load close to the body: Correct.
✘ Using the large leg muscles to lift: Correct.'),
('GNS 111–221 · Foundation of Nursing', 'When irrigating the ear of an adult, the pinna is pulled', '["Upwards and backwards", "Downwards and backwards", "Straight forwards", "Downwards and forwards"]'::jsonb, 0, '✔ Upwards and backwards: This straightens the adult ear canal. In young children it is pulled downwards and backwards.

Why the other options are wrong:
✘ Downwards and backwards: For young children.
✘ Straight forwards: Does not straighten the canal.
✘ Downwards and forwards: Incorrect.'),
('GNS 111–221 · Foundation of Nursing', 'During ear irrigation, the stream of fluid should be directed', '["Using cold water", "Directly at the eardrum", "Gently along the roof (upper wall) of the canal", "With strong force"]'::jsonb, 2, '✔ Gently along the roof (upper wall) of the canal: The fluid flows behind the wax and pushes it out without hitting the eardrum.

Why the other options are wrong:
✘ Directly at the eardrum: Risks perforation and pain.
✘ With strong force: Risks injury.
✘ Using cold water: Causes dizziness (caloric effect); use body-temperature water.'),
('GNS 111–221 · Foundation of Nursing', 'Ear irrigation must NOT be done when the patient has', '["Impacted wax", "Mild itching of the ear", "A perforated eardrum or history of ear discharge/infection", "Normal hearing"]'::jsonb, 2, '✔ A perforated eardrum or history of ear discharge/infection: Fluid could enter the middle ear and cause infection.

Why the other options are wrong:
✘ Impacted wax: The usual indication (after softening).
✘ Normal hearing: Not a contraindication.
✘ Mild itching of the ear: Not a contraindication.'),
('GNS 111–221 · Foundation of Nursing', 'Oil drops are instilled into the ear before irrigation in order to', '["Treat otitis media", "Soften impacted wax", "Kill bacteria", "Numb the ear"]'::jsonb, 1, '✔ Soften impacted wax: This makes removal easier.

Why the other options are wrong:
✘ Kill bacteria: Oil is not an antibiotic.
✘ Treat otitis media: Not the purpose.
✘ Numb the ear: Not the purpose.'),
('GNS 111–221 · Foundation of Nursing', 'Infection of the external ear canal is', '["Mastoiditis", "Labyrinthitis", "Otitis media", "Otitis externa"]'::jsonb, 3, '✔ Otitis externa: Otitis media is middle ear infection.

Why the other options are wrong:
✘ Otitis media: Middle ear.
✘ Labyrinthitis: Inner ear.
✘ Mastoiditis: Mastoid air cells.'),
('GNS 111–221 · Foundation of Nursing', 'When instilling eye drops, the drops are placed in the', '["Directly onto the cornea", "Lower conjunctival sac, with the patient looking up", "Inner canthus only", "Upper eyelid"]'::jsonb, 1, '✔ Lower conjunctival sac, with the patient looking up: Avoid dropping onto the cornea and do not touch the eye with the dropper.

Why the other options are wrong:
✘ Directly onto the cornea: Causes blinking and loss of the drug; may injure the cornea.
✘ Inner canthus only: Drug drains into the tear duct.
✘ Upper eyelid: Not the correct site.'),
('GNS 111–221 · Foundation of Nursing', 'When both eye drops and eye ointment are prescribed, the nurse gives', '["Both mixed together", "The ointment first", "The drops first, then the ointment", "Only one of them"]'::jsonb, 2, '✔ The drops first, then the ointment: Ointment forms a film that would block the drops from being absorbed.

Why the other options are wrong:
✘ The ointment first: Prevents drop absorption.
✘ Both mixed together: Not done.
✘ Only one of them: Both are prescribed.'),
('GNS 111–221 · Foundation of Nursing', 'After instilling eye drops, gentle pressure on the inner canthus (nasolacrimal duct) for about 1 minute', '["Reduces systemic absorption of the drug", "Numbs the eye", "Removes the drug from the eye", "Increases tear flow"]'::jsonb, 0, '✔ Reduces systemic absorption of the drug: It stops the drug draining into the nose and throat (important with drugs such as timolol).

Why the other options are wrong:
✘ Increases tear flow: Not the purpose.
✘ Removes the drug from the eye: Not the purpose.
✘ Numbs the eye: Not the purpose.'),
('GNS 111–221 · Foundation of Nursing', 'An infusion of 250 ml is to run over 180 minutes with a giving set of 20 drops/ml. The rate is about', '["28 drops per minute", "83 drops per minute", "42 drops per minute", "14 drops per minute"]'::jsonb, 0, '✔ 28 drops per minute: Drops/min = volume × drop factor ÷ time in minutes = 250 × 20 ÷ 180 = 27.8.

Why the other options are wrong:
✘ 42 drops per minute: That would be with a 30 drops/ml set.
✘ 14 drops per minute: Too slow.
✘ 83 drops per minute: Too fast.'),
('GNS 111–221 · Foundation of Nursing', 'The nasal cannula prongs should be positioned', '["Pointing up into the nasal bridge", "Under the tongue", "Deep into the nasopharynx", "In the nostrils with the curve pointing down towards the floor of the nose"]'::jsonb, 3, '✔ In the nostrils with the curve pointing down towards the floor of the nose: The tubing is looped over the ears and adjusted under the chin; check skin of the ears and nose regularly.

Why the other options are wrong:
✘ Pointing up into the nasal bridge: Uncomfortable and less effective.
✘ Deep into the nasopharynx: That is a nasopharyngeal catheter.
✘ Under the tongue: Incorrect.'),
('GNS 111–221 · Foundation of Nursing', 'A "No smoking – oxygen in use" sign is placed because oxygen', '["Strongly supports combustion, so fires burn fiercely", "Is poisonous to visitors", "Is a flammable gas that explodes on its own", "Smells unpleasant"]'::jsonb, 0, '✔ Strongly supports combustion, so fires burn fiercely: Oxygen itself does not burn, but sparks or flames can cause rapid fires.

Why the other options are wrong:
✘ Is poisonous to visitors: Not the reason.
✘ Is a flammable gas that explodes on its own: It supports burning but is not itself fuel.
✘ Smells unpleasant: Oxygen is odourless.'),
('GNS 111–221 · Foundation of Nursing', 'Excessive oxygen in premature babies can cause', '["Hip dysplasia", "Retinopathy of prematurity (retrolental fibroplasia)", "Cleft palate", "Neonatal jaundice"]'::jsonb, 1, '✔ Retinopathy of prematurity (retrolental fibroplasia): Oxygen saturation targets are kept lower in preterm babies to prevent blindness.

Why the other options are wrong:
✘ Neonatal jaundice: Not caused by oxygen.
✘ Cleft palate: A congenital defect.
✘ Hip dysplasia: Not related.'),
('GNS 111–221 · Foundation of Nursing', 'The usual oxygen flow by nasal cannula for an adult is', '["20 litres per minute", "1–4 litres per minute (up to 6)", "10–15 litres per minute", "0.1 litres per minute"]'::jsonb, 1, '✔ 1–4 litres per minute (up to 6): Higher flows dry the mucosa without increasing concentration much; use a mask for higher needs.

Why the other options are wrong:
✘ 10–15 litres per minute: Used with a non-rebreather mask.
✘ 0.1 litres per minute: Too low for adults.
✘ 20 litres per minute: Not via nasal cannula.'),
('GNS 111–221 · Foundation of Nursing', 'Vulval swabbing is performed using', '["An aseptic technique, swabbing from front to back (downwards), each swab used once", "A clean technique with the same swab used repeatedly", "Circular movements with one swab", "Swabbing from back to front"]'::jsonb, 0, '✔ An aseptic technique, swabbing from front to back (downwards), each swab used once: This prevents carrying bacteria from the anus to the urethra and vagina.

Why the other options are wrong:
✘ A clean technique with the same swab used repeatedly: Spreads infection.
✘ Swabbing from back to front: Brings faecal bacteria forward.
✘ Circular movements with one swab: Spreads organisms.'),
('GNS 111–221 · Foundation of Nursing', 'Indications for vulval swabbing include all EXCEPT', '["Before urinary catheterisation", "After delivery (perineal care)", "Care of an episiotomy wound", "Routine care of a healthy woman with no discharge or wound"]'::jsonb, 3, '✔ Routine care of a healthy woman with no discharge or wound: Swabbing is done after delivery, for an episiotomy or perineal wound, before catheterisation, with discharge, or for a woman unable to clean herself.

Why the other options are wrong:
✘ After delivery (perineal care): Indicated.
✘ Before urinary catheterisation: Indicated.
✘ Care of an episiotomy wound: Indicated.'),
('GNS 111–221 · Foundation of Nursing', 'The usual position for vulval swabbing is', '["Dorsal recumbent (supine with knees flexed and apart)", "Standing", "Prone", "Trendelenburg"]'::jsonb, 0, '✔ Dorsal recumbent (supine with knees flexed and apart): Gives good access to the vulva and perineum.

Why the other options are wrong:
✘ Prone: No access.
✘ Trendelenburg: Not used.
✘ Standing: Not appropriate.'),
('GNS 111–221 · Foundation of Nursing', 'When caring for a tracheostomy, the inner cannula is removed and', '["Washed in tap water and soap only", "Left out until the next day", "Thrown away along with the outer tube every time", "Cleaned with sterile saline and a brush, inspected and replaced while the outer tube stays in place"]'::jsonb, 3, '✔ Cleaned with sterile saline and a brush, inspected and replaced while the outer tube stays in place: The outer cannula keeps the airway open.

Why the other options are wrong:
✘ Thrown away along with the outer tube every time: The outer tube remains in the stoma.
✘ Left out until the next day: Leaves the tube without its cleaned inner lining; secretions build up.
✘ Washed in tap water and soap only: Sterile technique is used in hospital.'),
('GNS 111–221 · Foundation of Nursing', 'When suctioning a tracheostomy, suction is applied', '["Only while withdrawing the catheter, for no more than 10–15 seconds", "While inserting the catheter", "For 1 minute continuously", "Using a non-sterile catheter"]'::jsonb, 0, '✔ Only while withdrawing the catheter, for no more than 10–15 seconds: Longer suctioning causes hypoxia; pre-oxygenate if needed.

Why the other options are wrong:
✘ While inserting the catheter: Damages the mucosa.
✘ For 1 minute continuously: Causes hypoxia.
✘ Using a non-sterile catheter: Sterile technique is required.'),
('GNS 111–221 · Foundation of Nursing', 'A patient with a new tracheostomy communicates best by', '["Speaking normally", "Shouting", "Braille", "Writing or using a picture/letter board"]'::jsonb, 3, '✔ Writing or using a picture/letter board: Air passes through the tube, not the vocal cords, so the patient cannot speak.

Why the other options are wrong:
✘ Speaking normally: Not possible with a cuffed tube.
✘ Shouting: Not possible.
✘ Braille: For visual impairment.'),
('GNS 111–221 · Foundation of Nursing', 'Tracheostomy ties are changed and checked so that', '["They are removed at night", "They are as tight as possible", "They are left loose", "One or two fingers fit under the ties"]'::jsonb, 3, '✔ One or two fingers fit under the ties: Too loose risks displacement; too tight compresses the neck.

Why the other options are wrong:
✘ They are as tight as possible: Causes skin damage and obstruction of venous return.
✘ They are left loose: The tube may come out.
✘ They are removed at night: The tube may dislodge.'),
('GNS 111–221 · Foundation of Nursing', 'Steam inhalation is given mainly to', '["Lower blood pressure", "Treat fractures", "Loosen thick secretions and relieve nasal and airway congestion", "Raise blood oxygen levels"]'::jsonb, 2, '✔ Loosen thick secretions and relieve nasal and airway congestion: Warm moist air soothes the airways. Burns must be prevented.

Why the other options are wrong:
✘ Raise blood oxygen levels: That needs oxygen therapy.
✘ Lower blood pressure: Not an effect.
✘ Treat fractures: Not related.'),
('GNS 111–221 · Foundation of Nursing', 'Steam inhalation is usually given for about', '["Continuously all day", "1 hour", "1–2 minutes", "10–20 minutes, repeated as prescribed"]'::jsonb, 3, '✔ 10–20 minutes, repeated as prescribed: Longer sessions risk burns and fatigue.

Why the other options are wrong:
✘ 1–2 minutes: Too short.
✘ 1 hour: Too long.
✘ Continuously all day: Not appropriate.'),
('GNS 111–221 · Foundation of Nursing', 'During steam inhalation with an inhaler, the main safety concern is', '["Scalding from hot water or steam", "Electric shock", "Hypothermia", "Oxygen toxicity"]'::jsonb, 0, '✔ Scalding from hot water or steam: Keep the water below the spout, position the spout away from the patient, and never leave confused patients or children alone with hot water.

Why the other options are wrong:
✘ Oxygen toxicity: Not relevant.
✘ Hypothermia: Not relevant.
✘ Electric shock: Not with a basic inhaler.'),
('GNS 111–221 · Foundation of Nursing', 'A soap and water enema is given with the patient in the', '["Left lateral position", "Right lateral position", "Sitting position", "Prone position"]'::jsonb, 0, '✔ Left lateral position: The sigmoid colon and rectum lie on the left, so fluid flows in with gravity.

Why the other options are wrong:
✘ Right lateral position: Works against the colon''s direction.
✘ Prone position: Not appropriate.
✘ Sitting position: Fluid will not flow in well.'),
('GNS 111–221 · Foundation of Nursing', 'When giving an enema, the fluid container is held about', '["At the level of the bed", "Below the patient", "1 metre above the anus", "30–45 cm (12–18 inches) above the anus"]'::jsonb, 3, '✔ 30–45 cm (12–18 inches) above the anus: Higher increases pressure and causes cramps; run it slowly.

Why the other options are wrong:
✘ 1 metre above the anus: Too high; too fast.
✘ At the level of the bed: Too low for flow.
✘ Below the patient: Fluid will not enter.'),
('GNS 111–221 · Foundation of Nursing', 'The first nursing action on admitting a patient to the ward is to', '["Collect the hospital fees", "Bathe the patient immediately", "Give all medications at once", "Greet the patient warmly, introduce yourself and confirm their identity"]'::jsonb, 3, '✔ Greet the patient warmly, introduce yourself and confirm their identity: This builds trust; orientation, observations and documentation follow.

Why the other options are wrong:
✘ Collect the hospital fees: Not a nursing role on admission.
✘ Give all medications at once: Orders must be checked first.
✘ Bathe the patient immediately: Assess first.'),
('GNS 111–221 · Foundation of Nursing', 'A document in which a patient names someone to make medical decisions for them if they cannot is', '["A discharge summary", "A living will", "A consent form", "A durable power of attorney for health care"]'::jsonb, 3, '✔ A durable power of attorney for health care: A living will states which treatments (e.g. resuscitation) the person does or does not want.

Why the other options are wrong:
✘ A living will: States treatment wishes, not a decision-maker.
✘ A consent form: Agreement to a specific procedure.
✘ A discharge summary: Written at discharge.'),
('Midwifery · Professional Practice', 'Florence Nightingale''s work during the Crimean War is regarded as the beginning of nursing research because she', '["Invented the partograph", "Collected data showing that sanitation and ventilation reduced soldiers'' deaths", "Founded the ICN", "Discovered penicillin"]'::jsonb, 1, '✔ Collected data showing that sanitation and ventilation reduced soldiers'' deaths: Her statistics led to modern infection control.

Why the other options are wrong:
✘ Discovered penicillin: Fleming did.
✘ Invented the partograph: Philpott and others developed it later.
✘ Founded the ICN: The ICN was founded in 1899 by others.'),
('Midwifery · Professional Practice', 'Research that describes findings mainly in words rather than numbers is', '["Qualitative research", "Experimental research", "Quantitative research", "Survey research"]'::jsonb, 0, '✔ Qualitative research: Quantitative research uses numbers; mixed methods combine both (triangulation).

Why the other options are wrong:
✘ Quantitative research: Uses numbers and statistics.
✘ Experimental research: A quantitative design.
✘ Survey research: Usually quantitative.'),
('Midwifery · Professional Practice', 'In the topic "Motivation and job performance of midwives", job performance is the', '["Independent variable", "Dependent variable", "Confounding variable", "Constant"]'::jsonb, 1, '✔ Dependent variable: It changes in response to the independent variable (motivation).

Why the other options are wrong:
✘ Independent variable: Motivation is the independent variable.
✘ Confounding variable: Not in this statement.
✘ Constant: It varies.'),
('Midwifery · Professional Practice', 'A study design that can establish cause and effect is', '["Case study", "Descriptive survey", "Cross-sectional study", "Experimental design"]'::jsonb, 3, '✔ Experimental design: The researcher manipulates the intervention, randomises and controls.

Why the other options are wrong:
✘ Descriptive survey: Describes; cannot prove causation.
✘ Cross-sectional study: One time point; association only.
✘ Case study: In-depth description of one case.'),
('Midwifery · Professional Practice', 'Mean, median, mode and standard deviation are examples of', '["Inferential statistics", "Sampling techniques", "Descriptive statistics", "Qualitative methods"]'::jsonb, 2, '✔ Descriptive statistics: They summarise data. Inferential statistics (t-test, chi-square) test hypotheses.

Why the other options are wrong:
✘ Inferential statistics: Test hypotheses.
✘ Sampling techniques: Ways of choosing participants.
✘ Qualitative methods: Not statistics.'),
('Midwifery · Professional Practice', 'The main ethical considerations in research include', '["Paying participants large sums", "Publishing participants'' names", "Forcing participation for the benefit of science", "Informed consent, confidentiality and the right to withdraw at any time"]'::jsonb, 3, '✔ Informed consent, confidentiality and the right to withdraw at any time: Approval from an ethics committee is also needed.

Why the other options are wrong:
✘ Paying participants large sums: Not a principle; can be coercive.
✘ Publishing participants'' names: Breaks confidentiality.
✘ Forcing participation for the benefit of science: Violates autonomy.'),
('Midwifery · Professional Practice', 'A fraction of the population selected for study is the', '["Sample", "Population", "Hypothesis", "Variable"]'::jsonb, 0, '✔ Sample: The population is the whole group of interest.

Why the other options are wrong:
✘ Population: The whole group.
✘ Variable: A characteristic that changes.
✘ Hypothesis: A testable prediction.'),
('Midwifery · Professional Practice', 'Using both qualitative and quantitative methods in one study is called', '["Purposive sampling", "Meta-analysis", "Mixed methods (triangulation)", "Pilot study"]'::jsonb, 2, '✔ Mixed methods (triangulation): It gives a fuller picture of the problem.

Why the other options are wrong:
✘ Purposive sampling: A sampling method.
✘ Pilot study: A small trial study.
✘ Meta-analysis: Pooling results of many studies.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The normal serum potassium level is', '["0.7–1.0 mmol/L", "2.2–2.6 mmol/L", "135–145 mmol/L", "3.5–5.0 mmol/L"]'::jsonb, 3, '✔ 3.5–5.0 mmol/L: Both low and high potassium can cause dangerous arrhythmias.

Why the other options are wrong:
✘ 135–145 mmol/L: That is sodium.
✘ 2.2–2.6 mmol/L: That is total calcium.
✘ 0.7–1.0 mmol/L: That is magnesium.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Tall, peaked T waves on the ECG suggest', '["Hyponatraemia", "Hypokalaemia", "Hypercalcaemia", "Hyperkalaemia"]'::jsonb, 3, '✔ Hyperkalaemia: Other changes include widened QRS and flattened P waves; it can progress to cardiac arrest. Treatment includes IV calcium gluconate (protects the heart), insulin with glucose, and stopping potassium.

Why the other options are wrong:
✘ Hypokalaemia: Causes flat T waves and U waves.
✘ Hypercalcaemia: Shortens the QT interval.
✘ Hyponatraemia: No classic ECG sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Intravenous potassium chloride must NEVER be given', '["Through an infusion pump", "As an IV push (bolus)", "Diluted in a litre of saline", "With ECG monitoring at high rates"]'::jsonb, 1, '✔ As an IV push (bolus): It can cause cardiac arrest. It is always diluted and given by controlled infusion (usually no faster than 10 mmol/hour on a general ward).

Why the other options are wrong:
✘ Diluted in a litre of saline: The correct way.
✘ Through an infusion pump: Recommended.
✘ With ECG monitoring at high rates: Recommended.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Twitching of the facial muscles when the facial nerve is tapped in front of the ear (Chvostek''s sign) suggests', '["Hypercalcaemia", "Hypocalcaemia", "Hyperkalaemia", "Hypernatraemia"]'::jsonb, 1, '✔ Hypocalcaemia: Trousseau''s sign (carpal spasm when a BP cuff is inflated) is another sign; both may occur with low magnesium. It can follow thyroid or parathyroid surgery.

Why the other options are wrong:
✘ Hypercalcaemia: Causes weakness, constipation, kidney stones and confusion.
✘ Hyperkalaemia: Causes arrhythmias and weakness.
✘ Hypernatraemia: Causes thirst and confusion.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The antidote for magnesium sulphate toxicity is', '["Naloxone", "Protamine sulphate", "Calcium gluconate (10 ml of 10% IV slowly)", "Vitamin K"]'::jsonb, 2, '✔ Calcium gluconate (10 ml of 10% IV slowly): Watch for loss of knee jerks, respirations below 12–16/min and urine output below 30 ml/h, which signal toxicity.

Why the other options are wrong:
✘ Naloxone: Reverses opioids.
✘ Vitamin K: Reverses warfarin.
✘ Protamine sulphate: Reverses heparin.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In arterial blood gases, pH 7.30 with a high PaCO₂ indicates', '["Respiratory acidosis", "Metabolic acidosis", "Respiratory alkalosis", "Metabolic alkalosis"]'::jsonb, 0, '✔ Respiratory acidosis: A low pH with high CO₂ means the lungs are retaining acid (e.g. COPD, opioid overdose, hypoventilation).

Why the other options are wrong:
✘ Metabolic acidosis: Low pH with low HCO₃⁻.
✘ Respiratory alkalosis: High pH with low CO₂ (hyperventilation).
✘ Metabolic alkalosis: High pH with high HCO₃⁻ (e.g. vomiting).'),
('GNS 122–320 · Medical-Surgical Nursing', 'Deep, rapid (Kussmaul) breathing in diabetic ketoacidosis is the body''s attempt to correct', '["Respiratory acidosis", "Hypoglycaemia", "Metabolic acidosis by blowing off CO₂", "Hypokalaemia"]'::jsonb, 2, '✔ Metabolic acidosis by blowing off CO₂: The lungs compensate for the ketoacid load.

Why the other options are wrong:
✘ Respiratory acidosis: The primary problem is metabolic.
✘ Hypoglycaemia: DKA has high glucose.
✘ Hypokalaemia: Not the purpose of the breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Normal saline (0.9% sodium chloride) is classified as', '["A colloid", "An isotonic solution", "A hypotonic solution", "A hypertonic solution"]'::jsonb, 1, '✔ An isotonic solution: It stays in the blood vessels and is used for fluid replacement and with blood transfusion.

Why the other options are wrong:
✘ A hypotonic solution: E.g. 0.45% saline; shifts water into cells.
✘ A hypertonic solution: E.g. 3% saline; draws water out of cells.
✘ A colloid: Colloids contain large molecules (e.g. albumin).'),
('GNS 122–320 · Medical-Surgical Nursing', 'The only IV fluid that can run in the same line as a blood transfusion is', '["10% dextrose", "Ringer''s lactate", "5% dextrose", "0.9% sodium chloride"]'::jsonb, 3, '✔ 0.9% sodium chloride: Dextrose causes red cells to clump and haemolyse; Ringer''s lactate contains calcium, which can cause clotting.

Why the other options are wrong:
✘ 5% dextrose: Causes haemolysis.
✘ Ringer''s lactate: Calcium may cause clotting.
✘ 10% dextrose: Causes haemolysis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'During a blood transfusion the patient develops fever, chills, back pain and low blood pressure. The FIRST action is to', '["Slow the transfusion down", "Stop the transfusion and keep the vein open with normal saline using new tubing", "Give paracetamol and continue", "Remove the cannula immediately"]'::jsonb, 1, '✔ Stop the transfusion and keep the vein open with normal saline using new tubing: Then call the doctor and blood bank, monitor vital signs and return the bag and tubing for checks.

Why the other options are wrong:
✘ Slow the transfusion down: Continuing exposes the patient to more incompatible blood.
✘ Give paracetamol and continue: Dangerous in a haemolytic reaction.
✘ Remove the cannula immediately: IV access is needed for treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient suddenly becomes breathless, cyanosed and hypotensive while an IV line is being changed; air embolism is suspected. Position the patient', '["Prone", "On the right side, head up", "On the left side with the head down (left lateral Trendelenburg)", "Sitting upright"]'::jsonb, 2, '✔ On the left side with the head down (left lateral Trendelenburg): This traps air in the right atrium away from the pulmonary artery. Clamp the line, give oxygen and call for help.

Why the other options are wrong:
✘ Sitting upright: Does not trap the air.
✘ Prone: Not recommended.
✘ On the right side, head up: The wrong side.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Redness, warmth and tenderness along the vein at an IV site, with a slow drip, suggest', '["Phlebitis", "Infiltration", "Air embolism", "Fluid overload"]'::jsonb, 0, '✔ Phlebitis: Remove the cannula, apply a warm compress and resite in the other arm.

Why the other options are wrong:
✘ Infiltration: Cool, pale, swollen site with no redness.
✘ Air embolism: Sudden breathlessness and collapse.
✘ Fluid overload: Breathlessness, crackles, raised JVP.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Signs of fluid volume overload during IV therapy include', '["Pain at the IV site only", "Breathlessness, crackles in the lungs, distended neck veins and rising blood pressure", "Dry mouth and low blood pressure", "Low body temperature"]'::jsonb, 1, '✔ Breathlessness, crackles in the lungs, distended neck veins and rising blood pressure: Slow the infusion, sit the patient up and inform the doctor (diuretics may be given).

Why the other options are wrong:
✘ Dry mouth and low blood pressure: Signs of dehydration.
✘ Pain at the IV site only: A local problem.
✘ Low body temperature: Not a sign of overload.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A stage 2 pressure injury is', '["Full-thickness skin loss into fat without exposed bone", "Non-blanching redness of intact skin", "Full-thickness loss with exposed bone", "Partial-thickness skin loss, shown as a shallow open ulcer or blister"]'::jsonb, 3, '✔ Partial-thickness skin loss, shown as a shallow open ulcer or blister: Stage 1 is intact skin with non-blanching redness; stage 3 is full-thickness skin loss into fat; stage 4 exposes muscle, tendon or bone.

Why the other options are wrong:
✘ Non-blanching redness of intact skin: Stage 1.
✘ Full-thickness loss with exposed bone: Stage 4.
✘ Full-thickness skin loss into fat without exposed bone: Stage 3.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Measles, tuberculosis and chickenpox require', '["Droplet precautions only", "Standard precautions only", "Airborne precautions (negative-pressure single room, N95 respirator)", "Contact precautions only"]'::jsonb, 2, '✔ Airborne precautions (negative-pressure single room, N95 respirator): These organisms stay suspended in the air.

Why the other options are wrong:
✘ Contact precautions only: Not enough.
✘ Droplet precautions only: A surgical mask does not stop airborne particles.
✘ Standard precautions only: Not enough.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The left side of the heart fails. The main symptoms are', '["Breathlessness, orthopnoea, crackles and a cough with frothy sputum", "Weight loss", "Raised jugular venous pressure only", "Swollen legs and ascites only"]'::jsonb, 0, '✔ Breathlessness, orthopnoea, crackles and a cough with frothy sputum: Blood backs up into the lungs. Right-sided failure causes leg oedema, raised JVP, liver enlargement and ascites.

Why the other options are wrong:
✘ Swollen legs and ascites only: Right-sided failure.
✘ Raised jugular venous pressure only: Right-sided failure.
✘ Weight loss: Heart failure usually causes weight gain from fluid.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with heart failure is weighed daily because', '["It measures heart rate", "Weight shows the cholesterol level", "A gain of 1 kg is about 1 litre of retained fluid", "Daily weight is only for diabetics"]'::jsonb, 2, '✔ A gain of 1 kg is about 1 litre of retained fluid: Report a rise of more than 1–2 kg in a day or 2–3 kg in a week. Weigh at the same time, on the same scale, in similar clothing.

Why the other options are wrong:
✘ Weight shows the cholesterol level: It does not.
✘ It measures heart rate: It does not.
✘ Daily weight is only for diabetics: Essential in heart failure and kidney disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most specific blood test for heart muscle damage in myocardial infarction is', '["Serum amylase", "Troponin", "Haemoglobin", "Myoglobin"]'::jsonb, 1, '✔ Troponin: It rises within hours and stays raised for up to 1–2 weeks.

Why the other options are wrong:
✘ Myoglobin: Rises early but is not specific to the heart.
✘ Haemoglobin: Not a cardiac marker.
✘ Serum amylase: A pancreatic enzyme.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before giving digoxin, the nurse checks the apical pulse and withholds the drug if the adult pulse is below', '["60 beats per minute", "80 beats per minute", "40 beats per minute only", "100 beats per minute"]'::jsonb, 0, '✔ 60 beats per minute: Digoxin slows the heart. Signs of toxicity include nausea, vomiting, visual disturbance (yellow-green halos) and arrhythmias, especially with low potassium.

Why the other options are wrong:
✘ 100 beats per minute: That is tachycardia.
✘ 40 beats per minute only: Too low a threshold.
✘ 80 beats per minute: Normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient taking a beta-blocker (e.g. propranolol) and insulin should be warned that the beta-blocker may', '["Increase the heart rate", "Cause hyperglycaemia only", "Cure diabetes", "Mask the warning signs of hypoglycaemia (fast heartbeat, tremor)"]'::jsonb, 3, '✔ Mask the warning signs of hypoglycaemia (fast heartbeat, tremor): They must check blood glucose more carefully. Non-selective beta-blockers can also cause bronchospasm in asthma.

Why the other options are wrong:
✘ Cause hyperglycaemia only: The main concern is masking hypos.
✘ Increase the heart rate: Beta-blockers slow it.
✘ Cure diabetes: They do not.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When mixing regular (clear) and NPH (cloudy) insulin in one syringe, the nurse draws up', '["Either order — it makes no difference", "Cloudy first, then clear", "They must never be mixed", "Clear (regular) insulin first, then cloudy (NPH)"]'::jsonb, 3, '✔ Clear (regular) insulin first, then cloudy (NPH): This avoids contaminating the clear vial with the cloudy insulin. Air is injected into the cloudy vial first, then the clear.

Why the other options are wrong:
✘ Cloudy first, then clear: Risks contaminating the regular insulin.
✘ Either order — it makes no difference: Order matters.
✘ They must never be mixed: Regular and NPH can be mixed; long-acting glargine cannot.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which insulin is given intravenously in diabetic ketoacidosis?', '["Soluble (regular/short-acting) insulin", "Premixed 70/30 insulin", "Insulin glargine", "NPH (isophane) insulin"]'::jsonb, 0, '✔ Soluble (regular/short-acting) insulin: It is the only insulin given IV, by infusion. NPH and long-acting insulins are never given IV.

Why the other options are wrong:
✘ NPH (isophane) insulin: Never IV.
✘ Insulin glargine: Never IV.
✘ Premixed 70/30 insulin: Never IV.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A conscious patient''s blood glucose is 3.0 mmol/L. The nurse should first give', '["The next dose of insulin", "A high-fat meal such as groundnuts", "Nothing, wait one hour", "15–20 g of fast-acting sugar (e.g. glucose tablets or a small glass of juice) and recheck in 15 minutes"]'::jsonb, 3, '✔ 15–20 g of fast-acting sugar (e.g. glucose tablets or a small glass of juice) and recheck in 15 minutes: Then give a snack with starch. If unconscious, give IV dextrose or IM glucagon; nothing by mouth.

Why the other options are wrong:
✘ A high-fat meal such as groundnuts: Fat slows sugar absorption.
✘ The next dose of insulin: Worsens hypoglycaemia.
✘ Nothing, wait one hour: Delay is dangerous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hyperosmolar hyperglycaemic state (HHS) differs from DKA because in HHS', '["There is severe ketoacidosis", "It occurs only in children", "Blood glucose is low", "Glucose is very high and dehydration severe, but there is little or no ketoacidosis"]'::jsonb, 3, '✔ Glucose is very high and dehydration severe, but there is little or no ketoacidosis: It is more common in older people with type 2 diabetes.

Why the other options are wrong:
✘ There is severe ketoacidosis: That is DKA.
✘ Blood glucose is low: Glucose is very high.
✘ It occurs only in children: Mostly older adults.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Bulging eyes (exophthalmos), weight loss, heat intolerance and a fast pulse suggest', '["Diabetes insipidus", "Addison''s disease", "Hyperthyroidism (e.g. Graves'' disease)", "Hypothyroidism"]'::jsonb, 2, '✔ Hyperthyroidism (e.g. Graves'' disease): Treatment includes antithyroid drugs (carbimazole, propylthiouracil), beta-blockers, radioiodine or surgery.

Why the other options are wrong:
✘ Hypothyroidism: Causes weight gain, cold intolerance and slow pulse.
✘ Addison''s disease: Causes weight loss, low BP and skin darkening.
✘ Diabetes insipidus: Causes large volumes of dilute urine.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a thyroidectomy, the nurse keeps which item at the bedside?', '["Insulin", "A tracheostomy set and calcium gluconate", "A urinary catheter only", "A spirometer only"]'::jsonb, 1, '✔ A tracheostomy set and calcium gluconate: Swelling or bleeding can obstruct the airway, and damage to the parathyroids causes low calcium (tetany). Also check voice for recurrent laryngeal nerve injury.

Why the other options are wrong:
✘ A urinary catheter only: Not the key emergency items.
✘ Insulin: Not routinely needed.
✘ A spirometer only: Not the key emergency items.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In diabetes insipidus the patient passes', '["Small amounts of concentrated urine", "Blood in the urine", "Large volumes of dilute urine with low specific gravity", "Urine containing glucose"]'::jsonb, 2, '✔ Large volumes of dilute urine with low specific gravity: There is too little ADH (or the kidney does not respond). Treatment includes desmopressin and fluid replacement.

Why the other options are wrong:
✘ Small amounts of concentrated urine: That is SIADH.
✘ Urine containing glucose: That is diabetes mellitus.
✘ Blood in the urine: Not a feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In SIADH (syndrome of inappropriate ADH) the patient develops', '["Severe dehydration", "High serum sodium", "Water retention with low serum sodium (hyponatraemia)", "Large volumes of dilute urine"]'::jsonb, 2, '✔ Water retention with low serum sodium (hyponatraemia): Fluid restriction is the main treatment; watch for confusion and seizures.

Why the other options are wrong:
✘ High serum sodium: The sodium is diluted and low.
✘ Large volumes of dilute urine: That is diabetes insipidus.
✘ Severe dehydration: Water is retained.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with COPD who retains CO₂ should usually receive oxygen', '["Only at night", "In controlled amounts to keep SpO₂ around 88–92%", "At 15 L/min by non-rebreather mask routinely", "Never"]'::jsonb, 1, '✔ In controlled amounts to keep SpO₂ around 88–92%: High-flow oxygen can reduce the drive to breathe and raise CO₂ further.

Why the other options are wrong:
✘ At 15 L/min by non-rebreather mask routinely: May cause CO₂ narcosis.
✘ Never: Oxygen is needed if hypoxic.
✘ Only at night: Given according to need.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pursed-lip breathing helps patients with COPD by', '["Keeping the airways open longer during expiration so trapped air can leave", "Increasing the amount of CO₂ retained", "Strengthening the arm muscles", "Drying secretions"]'::jsonb, 0, '✔ Keeping the airways open longer during expiration so trapped air can leave: It also slows breathing and reduces breathlessness.

Why the other options are wrong:
✘ Increasing the amount of CO₂ retained: The opposite.
✘ Strengthening the arm muscles: Not related.
✘ Drying secretions: Not the purpose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Bluish discoloration around the umbilicus (Cullen''s sign) or on the flanks (Grey Turner''s sign) may indicate', '["Peptic ulcer without complication", "Hepatitis A", "Haemorrhagic acute pancreatitis (retroperitoneal bleeding)", "Appendicitis"]'::jsonb, 2, '✔ Haemorrhagic acute pancreatitis (retroperitoneal bleeding): Raised serum amylase and lipase support the diagnosis.

Why the other options are wrong:
✘ Appendicitis: Causes right iliac fossa pain.
✘ Peptic ulcer without complication: Does not cause these signs.
✘ Hepatitis A: Causes jaundice.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Lactulose is given to a patient with liver cirrhosis mainly to', '["Lower blood ammonia and prevent hepatic encephalopathy", "Raise blood glucose", "Stop bleeding varices", "Treat ascites"]'::jsonb, 0, '✔ Lower blood ammonia and prevent hepatic encephalopathy: It traps ammonia in the gut and increases its excretion in stool; aim for 2–3 soft stools a day.

Why the other options are wrong:
✘ Treat ascites: Diuretics and paracentesis are used.
✘ Stop bleeding varices: Other treatments are used.
✘ Raise blood glucose: Not its purpose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The early warning signs of stroke are remembered as FAST:', '["Face drooping, Arm weakness, Speech difficulty, Time to call for help", "Fever, Anaemia, Sweating, Tremor", "Fainting, Asthma, Shock, Thirst", "Fatigue, Appetite loss, Sleep, Tiredness"]'::jsonb, 0, '✔ Face drooping, Arm weakness, Speech difficulty, Time to call for help: Clot-busting treatment must be given within a few hours of onset, after a scan rules out bleeding.

Why the other options are wrong:
✘ Fever, Anaemia, Sweating, Tremor: Not stroke signs.
✘ Fainting, Asthma, Shock, Thirst: Not stroke signs.
✘ Fatigue, Appetite loss, Sleep, Tiredness: Not stroke signs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A Glasgow Coma Scale score of 8 or less usually means', '["Severe brain injury; the airway is at risk and may need protecting (intubation)", "Normal consciousness", "Brain death", "Mild head injury"]'::jsonb, 0, '✔ Severe brain injury; the airway is at risk and may need protecting (intubation): GCS ranges from 3 (deep coma) to 15 (fully alert).

Why the other options are wrong:
✘ Mild head injury: Mild is 13–15.
✘ Normal consciousness: Normal is 15.
✘ Brain death: GCS alone does not define brain death.'),
('GNS 122–320 · Medical-Surgical Nursing', 'During a tonic-clonic seizure, the nurse should', '["Protect the head, loosen tight clothing, time the seizure and turn on the side when jerking stops", "Give water by mouth during the seizure", "Hold the limbs firmly to stop the movements", "Put a spoon between the teeth"]'::jsonb, 0, '✔ Protect the head, loosen tight clothing, time the seizure and turn on the side when jerking stops: Do not restrain the patient or put anything in the mouth. A seizure over 5 minutes needs emergency treatment.

Why the other options are wrong:
✘ Put a spoon between the teeth: Can break teeth and block the airway.
✘ Hold the limbs firmly to stop the movements: Causes injury.
✘ Give water by mouth during the seizure: Risks aspiration.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Using the rule of nines, burns covering the front of the trunk and the whole of one arm in an adult cover about', '["36%", "9%", "27% of body surface area", "18%"]'::jsonb, 2, '✔ 27% of body surface area: Front of trunk 18% + one arm 9% = 27%.

Why the other options are wrong:
✘ 9%: Only one arm.
✘ 18%: Only the front of the trunk.
✘ 36%: Too much.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Using the Parkland formula, a 60 kg adult with 30% burns needs how much Ringer''s lactate in the first 24 hours?', '["7,200 ml, with half (3,600 ml) in the first 8 hours from the time of the burn", "7,200 ml evenly over 24 hours", "1,800 ml in 24 hours", "3,600 ml in 24 hours"]'::jsonb, 0, '✔ 7,200 ml, with half (3,600 ml) in the first 8 hours from the time of the burn: 4 ml × 60 kg × 30% = 7,200 ml. The other half is given over the next 16 hours.

Why the other options are wrong:
✘ 3,600 ml in 24 hours: Only half the requirement.
✘ 7,200 ml evenly over 24 hours: Half must be given in the first 8 hours.
✘ 1,800 ml in 24 hours: Far too little.'),
('GNS 125–223 · Pharmacology', 'The antidote for paracetamol (acetaminophen) overdose is', '["N-acetylcysteine", "Atropine", "Flumazenil", "Naloxone"]'::jsonb, 0, '✔ N-acetylcysteine: It protects the liver; best given within 8–10 hours of ingestion.

Why the other options are wrong:
✘ Naloxone: Opioid antidote.
✘ Flumazenil: Benzodiazepine antidote.
✘ Atropine: For organophosphate poisoning and bradycardia.'),
('GNS 125–223 · Pharmacology', 'The antidote for benzodiazepine (e.g. diazepam) overdose is', '["Vitamin K", "Naloxone", "Flumazenil", "Protamine sulphate"]'::jsonb, 2, '✔ Flumazenil: It can trigger seizures in long-term users, so it is used with care.

Why the other options are wrong:
✘ Naloxone: For opioids.
✘ Protamine sulphate: For heparin.
✘ Vitamin K: For warfarin.'),
('GNS 125–223 · Pharmacology', 'Drugs ending in "-pril" (e.g. lisinopril) are', '["Beta-blockers", "ACE inhibitors", "Statins", "Calcium channel blockers"]'::jsonb, 1, '✔ ACE inhibitors: A common side effect is a dry cough; others include high potassium and, rarely, angioedema. They should not be used in pregnancy.

Why the other options are wrong:
✘ Beta-blockers: End in "-olol".
✘ Calcium channel blockers: Often end in "-dipine".
✘ Statins: End in "-statin".'),
('GNS 125–223 · Pharmacology', 'Drugs ending in "-olol" (e.g. atenolol) are', '["Beta-blockers", "ACE inhibitors", "Proton pump inhibitors", "Angiotensin receptor blockers"]'::jsonb, 0, '✔ Beta-blockers: They slow the heart and lower BP; check pulse and BP before giving and do not stop suddenly.

Why the other options are wrong:
✘ ACE inhibitors: End in "-pril".
✘ Angiotensin receptor blockers: End in "-sartan".
✘ Proton pump inhibitors: End in "-prazole".'),
('GNS 125–223 · Pharmacology', 'Drugs ending in "-prazole" (e.g. omeprazole) are', '["Proton pump inhibitors", "Antifungals", "Statins", "H2 blockers"]'::jsonb, 0, '✔ Proton pump inhibitors: They reduce stomach acid; used for ulcers and reflux; best taken before breakfast.

Why the other options are wrong:
✘ H2 blockers: End in "-tidine" (e.g. ranitidine).
✘ Antifungals: Many end in "-azole" (e.g. fluconazole) but not "-prazole".
✘ Statins: End in "-statin".'),
('GNS 125–223 · Pharmacology', 'A patient on a monoamine oxidase inhibitor (MAOI) must avoid foods rich in tyramine, such as', '["Rice and bread", "Aged cheese, cured or fermented meats and some wines", "Fresh fish", "Fresh fruits and vegetables"]'::jsonb, 1, '✔ Aged cheese, cured or fermented meats and some wines: Tyramine with an MAOI can cause a hypertensive crisis (severe headache, high BP).

Why the other options are wrong:
✘ Fresh fruits and vegetables: Generally safe.
✘ Fresh fish: Generally safe.
✘ Rice and bread: Safe.'),
('GNS 125–223 · Pharmacology', 'The usual therapeutic serum level of lithium is', '["3–5 mmol/L", "0.05–0.1 mmol/L", "135–145 mmol/L", "0.6–1.2 mmol/L"]'::jsonb, 3, '✔ 0.6–1.2 mmol/L: Toxicity (coarse tremor, vomiting, diarrhoea, confusion) becomes likely above about 1.5 mmol/L. Dehydration and low salt intake raise lithium levels.

Why the other options are wrong:
✘ 3–5 mmol/L: Toxic.
✘ 135–145 mmol/L: That is sodium.
✘ 0.05–0.1 mmol/L: Too low to be effective.'),
('GNS 125–223 · Pharmacology', 'High fever, muscle rigidity, confusion and unstable BP in a patient on haloperidol suggest', '["Neuroleptic malignant syndrome", "Serotonin syndrome", "Simple influenza", "Tardive dyskinesia"]'::jsonb, 0, '✔ Neuroleptic malignant syndrome: A medical emergency: stop the drug, cool the patient and give supportive care.

Why the other options are wrong:
✘ Tardive dyskinesia: Involuntary facial and tongue movements after long-term use.
✘ Serotonin syndrome: Linked to serotonergic drugs (SSRIs), with agitation, sweating and clonus.
✘ Simple influenza: Not linked to the drug.'),
('GNS 125–223 · Pharmacology', 'The nurse should warn a patient starting an antidepressant that', '["Alcohol increases its effect safely", "Mood improves within one hour", "It can be stopped as soon as they feel better", "The full effect may take 2–6 weeks, and suicide risk may rise early as energy returns"]'::jsonb, 3, '✔ The full effect may take 2–6 weeks, and suicide risk may rise early as energy returns: Close monitoring is important in the first weeks.

Why the other options are wrong:
✘ Mood improves within one hour: Antidepressants act slowly.
✘ It can be stopped as soon as they feel better: Must be tapered under supervision.
✘ Alcohol increases its effect safely: Alcohol should be avoided.'),
('GNS 125–223 · Pharmacology', 'A drug ordered as 3 mg is available as 2 mg scored tablets. The dose is', '["½ tablet", "3 tablets", "1½ tablets", "2 tablets"]'::jsonb, 2, '✔ 1½ tablets: 3 mg ÷ 2 mg = 1.5 tablets; only scored tablets should be broken.

Why the other options are wrong:
✘ 2 tablets: That gives 4 mg.
✘ ½ tablet: That gives 1 mg.
✘ 3 tablets: That gives 6 mg.'),
('GNS 125–223 · Pharmacology', 'Morphine 100 mg is ordered; the ampoule contains 150 mg in 2.6 ml. The volume to give is about', '["2.6 ml", "1.73 ml", "0.67 ml", "3.9 ml"]'::jsonb, 1, '✔ 1.73 ml: (100 ÷ 150) × 2.6 = 1.733 ml.

Why the other options are wrong:
✘ 2.6 ml: That is the whole ampoule (150 mg).
✘ 0.67 ml: That forgets to multiply by the volume.
✘ 3.9 ml: Inverted calculation.'),
('GNS 125–223 · Pharmacology', '1,000 ml of IV fluid is to run over 8 hours with a 20 drops/ml giving set. The rate is about', '["21 drops per minute", "63 drops per minute", "42 drops per minute", "125 drops per minute"]'::jsonb, 2, '✔ 42 drops per minute: 1,000 × 20 ÷ (8 × 60) = 20,000 ÷ 480 = 41.7.

Why the other options are wrong:
✘ 125 drops per minute: That is ml per hour.
✘ 21 drops per minute: Uses the wrong drop factor.
✘ 63 drops per minute: Incorrect.'),
('Midwifery · Antenatal Care', 'A woman pregnant for the 3rd time has a living 3-year-old born at term and had a miscarriage at 8 weeks. Her gravida and para are', '["G3 P1+1", "G1 P3", "G3 P2", "G2 P1"]'::jsonb, 0, '✔ G3 P1+1: Gravida counts all pregnancies including the present one (3). Para counts births after the age of viability (1); the miscarriage is the "+1" (abortion).

Why the other options are wrong:
✘ G2 P1: Misses the present pregnancy.
✘ G3 P2: The miscarriage before viability does not count as a birth.
✘ G1 P3: Reversed.'),
('Midwifery · Antenatal Care', 'Using Naegele''s rule, if the first day of the last menstrual period was 2 September 2025, the expected date of delivery is', '["9 May 2026", "9 June 2026", "9 July 2026", "2 June 2026"]'::jsonb, 1, '✔ 9 June 2026: Add 7 days and 9 months (or subtract 3 months and add 1 year): 2 Sept + 7 days = 9 Sept; minus 3 months = 9 June; plus 1 year = 2026.

Why the other options are wrong:
✘ 2 June 2026: Forgot to add 7 days.
✘ 9 July 2026: One month too late.
✘ 9 May 2026: One month too early.'),
('Midwifery · Antenatal Care', 'Signs such as Hegar''s sign, Chadwick''s sign (bluish cervix/vagina) and a positive pregnancy test are classified as', '["Probable signs of pregnancy", "Danger signs", "Positive (certain) signs", "Presumptive signs"]'::jsonb, 0, '✔ Probable signs of pregnancy: Positive (certain) signs are fetal heart sounds, fetal movements felt by the examiner and ultrasound of the fetus. Presumptive signs are those felt by the mother (amenorrhoea, nausea).

Why the other options are wrong:
✘ Positive (certain) signs: Only fetal heart, movements felt by examiner and ultrasound.
✘ Presumptive signs: Subjective signs reported by the woman.
✘ Danger signs: Not danger signs.'),
('Midwifery · Labour & Delivery', 'On the fetal heart tracing, late decelerations are caused by', '["Uteroplacental insufficiency", "A healthy, well-oxygenated fetus", "Cord compression", "Head compression"]'::jsonb, 0, '✔ Uteroplacental insufficiency: Remembered by VEAL–CHOP: Variable = Cord compression; Early = Head compression; Accelerations = OK; Late = Placental insufficiency. Turn the woman to her left side, stop oxytocin, give oxygen and fluids, and inform the doctor.

Why the other options are wrong:
✘ Head compression: Causes early decelerations, which are benign.
✘ Cord compression: Causes variable decelerations.
✘ A healthy, well-oxygenated fetus: Accelerations show this.'),
('Midwifery · Care of the Newborn', 'The five signs scored in the APGAR assessment are', '["Airway, Breathing, Circulation, Disability, Exposure", "Weight, Length, Head circumference, Temperature, Colour", "Appearance (colour), Pulse, Grimace (reflex irritability), Activity (tone) and Respiration", "Age, Pulse, Growth, Appetite, Reflex"]'::jsonb, 2, '✔ Appearance (colour), Pulse, Grimace (reflex irritability), Activity (tone) and Respiration: Each is scored 0–2; 7–10 is normal, 4–6 moderate depression, 0–3 needs urgent resuscitation.

Why the other options are wrong:
✘ Age, Pulse, Growth, Appetite, Reflex: Incorrect.
✘ Airway, Breathing, Circulation, Disability, Exposure: That is ABCDE assessment.
✘ Weight, Length, Head circumference, Temperature, Colour: Not the APGAR.'),
('GNS 312/321 · Child Health', 'A child with suspected epiglottitis (high fever, drooling, sitting forward in tripod position) should NOT have', '["Oxygen given in a calm way", "The throat examined with a tongue depressor", "IV antibiotics once the airway is secure", "The parent present"]'::jsonb, 1, '✔ The throat examined with a tongue depressor: This can trigger complete airway obstruction. Keep the child calm with the parent and call for urgent airway help.

Why the other options are wrong:
✘ Oxygen given in a calm way: Appropriate.
✘ The parent present: Keeps the child calm.
✘ IV antibiotics once the airway is secure: Appropriate.'),
('GNS 312/321 · Child Health', 'Aspirin should be avoided in children with viral infections such as influenza or chickenpox because of the risk of', '["Rheumatic fever", "Reye syndrome", "Kawasaki disease", "Febrile convulsions"]'::jsonb, 1, '✔ Reye syndrome: It causes brain swelling and fatty liver failure.

Why the other options are wrong:
✘ Kawasaki disease: Aspirin is actually used in Kawasaki disease under supervision.
✘ Rheumatic fever: Not caused by aspirin.
✘ Febrile convulsions: Not the specific risk.'),
('GNS 312/321 · Child Health', 'Projectile non-bile-stained vomiting in a hungry 4-week-old baby with an olive-shaped mass in the upper abdomen suggests', '["Gastroenteritis", "Intussusception", "Hypertrophic pyloric stenosis", "Hirschsprung''s disease"]'::jsonb, 2, '✔ Hypertrophic pyloric stenosis: Treated by pyloromyotomy after correcting dehydration and metabolic alkalosis.

Why the other options are wrong:
✘ Intussusception: Colicky pain with redcurrant jelly stools.
✘ Hirschsprung''s disease: Delayed meconium and constipation.
✘ Gastroenteritis: Diarrhoea and fever.'),
('GNS 312/321 · Child Health', 'A positive sweat chloride test supports the diagnosis of', '["Sickle cell disease", "Cystic fibrosis", "Asthma", "Diabetes mellitus"]'::jsonb, 1, '✔ Cystic fibrosis: It is an inherited (autosomal recessive) disease causing thick secretions in the lungs and pancreas; patients need pancreatic enzymes with meals and chest physiotherapy.

Why the other options are wrong:
✘ Asthma: Diagnosed clinically and with spirometry.
✘ Sickle cell disease: Diagnosed by haemoglobin electrophoresis.
✘ Diabetes mellitus: Diagnosed by blood glucose.'),
('GNS 312/321 · Child Health', 'A barking (seal-like) cough with inspiratory stridor, worse at night, in a 2-year-old with a cold suggests', '["Croup (laryngotracheobronchitis)", "Epiglottitis", "Pneumonia", "Bronchiolitis"]'::jsonb, 0, '✔ Croup (laryngotracheobronchitis): Usually viral; treated with steroids (dexamethasone) and nebulised adrenaline if severe.

Why the other options are wrong:
✘ Epiglottitis: Sudden high fever, drooling and no barking cough.
✘ Bronchiolitis: Wheeze in infants under 2.
✘ Pneumonia: Fever, fast breathing and crackles.'),
('GNS 314 · Mental Health Nursing', 'A patient tells the nurse there are spiders on the wall; the nurse sees none. The best response is', '["\"Let me kill the spiders for you.\"", "\"Don''t be silly, there are no spiders.\"", "\"Describe the spiders in detail.\"", "\"I don''t see spiders, but I can see you are frightened. You are safe here.\""]'::jsonb, 3, '✔ "I don''t see spiders, but I can see you are frightened. You are safe here.": Acknowledge the feeling, state reality and do not argue or agree with the hallucination.

Why the other options are wrong:
✘ "Let me kill the spiders for you.": Reinforces the hallucination.
✘ "Don''t be silly, there are no spiders.": Dismissive and argumentative.
✘ "Describe the spiders in detail.": Focuses on the hallucination.'),
('GNS 314 · Mental Health Nursing', 'The most appropriate food for a patient in an acute manic phase is', '["High-calorie finger foods they can eat while moving (sandwiches, fruit, drinks)", "No food until calm", "Only liquids by spoon", "A large formal three-course meal at the table"]'::jsonb, 0, '✔ High-calorie finger foods they can eat while moving (sandwiches, fruit, drinks): Manic patients rarely sit to eat and burn a lot of energy.

Why the other options are wrong:
✘ A large formal three-course meal at the table: They will not sit long enough.
✘ No food until calm: Risks malnutrition and dehydration.
✘ Only liquids by spoon: Not practical.'),
('GST 310 · Management, Ethics & Professional Practice', 'When a registered nurse delegates a task to a health assistant, the nurse', '["Can delegate assessment of a newly admitted patient", "Remains accountable for the overall care, even though the task is done by someone else", "Need not supervise the task", "Transfers all responsibility and accountability"]'::jsonb, 1, '✔ Remains accountable for the overall care, even though the task is done by someone else: Delegate only tasks within the person''s competence, and supervise. Assessment, care planning, evaluation and unstable patients are not delegated.

Why the other options are wrong:
✘ Transfers all responsibility and accountability: Accountability remains with the nurse.
✘ Can delegate assessment of a newly admitted patient: Assessment stays with the nurse.
✘ Need not supervise the task: Supervision is required.'),
('GST 310 · Management, Ethics & Professional Practice', 'Using Maslow''s hierarchy and ABC, which patient should the nurse see first?', '["A patient with stable chronic back pain", "A patient asking for help with a bath", "A patient with noisy breathing and falling oxygen saturation", "A patient anxious about discharge"]'::jsonb, 2, '✔ A patient with noisy breathing and falling oxygen saturation: Airway and breathing (physiological needs) come first.

Why the other options are wrong:
✘ A patient asking for help with a bath: Important but not urgent.
✘ A patient anxious about discharge: Psychosocial need; lower priority right now.
✘ A patient with stable chronic back pain: Lower priority.'),
('GST 310 · Management, Ethics & Professional Practice', 'The ethical principle of doing good for the patient is', '["Justice", "Non-maleficence", "Autonomy", "Beneficence"]'::jsonb, 3, '✔ Beneficence: Non-maleficence is avoiding harm; autonomy is respecting the patient''s choices; justice is fairness; veracity is truthfulness; fidelity is keeping promises.

Why the other options are wrong:
✘ Non-maleficence: Avoiding harm.
✘ Autonomy: Respecting self-determination.
✘ Justice: Fair distribution.'),
('GST 310 · Management, Ethics & Professional Practice', 'Health planning is best defined as', '["Treating patients in hospital", "Deciding in advance what to do, how, when and by whom, to meet health needs with the resources available", "Evaluating a programme after it ends", "Writing the annual budget only"]'::jsonb, 1, '✔ Deciding in advance what to do, how, when and by whom, to meet health needs with the resources available: Planning links health problems to goals, activities and resources before action begins.

Why the other options are wrong:
✘ Writing the annual budget only: The budget is one part of a plan.
✘ Evaluating a programme after it ends: That is evaluation.
✘ Treating patients in hospital: That is service delivery.'),
('GST 310 · Management, Ethics & Professional Practice', 'The first step in the health planning cycle is', '["Buying equipment", "Implementation", "Evaluation", "Situation analysis (assessing health needs, problems and resources)"]'::jsonb, 3, '✔ Situation analysis (assessing health needs, problems and resources): Then come setting priorities, objectives, choosing strategies, implementation, monitoring and evaluation. Planning without a situation analysis targets the wrong problems.

Why the other options are wrong:
✘ Implementation: Comes after the plan is made.
✘ Evaluation: Comes at the end, then feeds back into the next cycle.
✘ Buying equipment: A later activity.'),
('GST 310 · Management, Ethics & Professional Practice', 'Strategic planning differs from operational planning because strategic planning', '["Covers only daily ward routines", "Is done only by junior staff", "Never states goals", "Is long term (3–10 years) and sets the overall direction, mission and goals, usually by top management"]'::jsonb, 3, '✔ Is long term (3–10 years) and sets the overall direction, mission and goals, usually by top management: Operational plans are short term (often one year or less) and detail day-to-day activities to achieve the strategy.

Why the other options are wrong:
✘ Covers only daily ward routines: That is operational.
✘ Is done only by junior staff: Done mainly by top management.
✘ Never states goals: Goals are central.'),
('GST 310 · Management, Ethics & Professional Practice', 'In a SWOT analysis, strengths and weaknesses are', '["Factors that cannot be controlled", "Only financial factors", "Internal factors of the organisation", "External factors"]'::jsonb, 2, '✔ Internal factors of the organisation: Opportunities and threats are external (e.g. new funding, government policy, competing facilities).

Why the other options are wrong:
✘ External factors: Opportunities and threats are external.
✘ Only financial factors: They include staff, skills, equipment, systems.
✘ Factors that cannot be controlled: Internal factors can usually be changed.'),
('GST 310 · Management, Ethics & Professional Practice', 'A shortage of trained midwives in a health centre is, in SWOT terms, a', '["Strength", "Opportunity", "Weakness", "Threat"]'::jsonb, 2, '✔ Weakness: It is an internal limitation of the organisation.

Why the other options are wrong:
✘ Strength: It is a limitation.
✘ Opportunity: Opportunities are external chances.
✘ Threat: Threats are external (e.g. a disease outbreak, funding cuts).'),
('GST 310 · Management, Ethics & Professional Practice', 'The letters SMART for objectives stand for', '["Simple, Modern, Accurate, Rapid, Total", "Safe, Mandatory, Affordable, Ranked, Timely", "Strategic, Managed, Approved, Reviewed, Tested", "Specific, Measurable, Achievable, Relevant (realistic) and Time-bound"]'::jsonb, 3, '✔ Specific, Measurable, Achievable, Relevant (realistic) and Time-bound: For example, "Increase skilled birth attendance in Ward X from 40% to 60% by December 2027".

Why the other options are wrong:
✘ Simple, Modern, Accurate, Rapid, Total: Not the standard meaning.
✘ Strategic, Managed, Approved, Reviewed, Tested: Not the standard meaning.
✘ Safe, Mandatory, Affordable, Ranked, Timely: Not the standard meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'Which is a SMART objective?', '["Vaccinate as many children as possible", "Work hard to end measles", "Raise measles vaccination coverage among children under one in LGA X from 65% to 85% by December 2027", "Improve child health in the community"]'::jsonb, 2, '✔ Raise measles vaccination coverage among children under one in LGA X from 65% to 85% by December 2027: It states what, who, where, how much and by when.

Why the other options are wrong:
✘ Improve child health in the community: Not measurable or time-bound.
✘ Vaccinate as many children as possible: Not specific or measurable.
✘ Work hard to end measles: Vague.'),
('GST 310 · Management, Ethics & Professional Practice', 'The stages of team development described by Tuckman, in order, are', '["Norming, forming, performing, storming", "Forming, storming, norming, performing (and adjourning)", "Planning, organising, staffing, directing", "Assessing, diagnosing, planning, evaluating"]'::jsonb, 1, '✔ Forming, storming, norming, performing (and adjourning): Teams first get acquainted, then face conflict, agree on norms, then work effectively; adjourning is when the team disbands.

Why the other options are wrong:
✘ Norming, forming, performing, storming: Wrong order.
✘ Planning, organising, staffing, directing: Management functions.
✘ Assessing, diagnosing, planning, evaluating: Nursing process stages.'),
('GST 310 · Management, Ethics & Professional Practice', 'Conflict over roles and leadership within a new team is typical of Tuckman''s', '["Performing stage", "Forming stage", "Storming stage", "Norming stage"]'::jsonb, 2, '✔ Storming stage: The leader helps the team resolve conflict so it can move to norming.

Why the other options are wrong:
✘ Forming stage: Members are polite and unsure.
✘ Norming stage: Members agree on rules and roles.
✘ Performing stage: The team works smoothly.'),
('GST 310 · Management, Ethics & Professional Practice', 'PERT and the critical path method (CPM) are used in health management to', '["Diagnose disease in individuals", "Rank patients in triage", "Calculate staff salaries", "Schedule project activities and find the longest sequence of dependent tasks that sets the minimum project time"]'::jsonb, 3, '✔ Schedule project activities and find the longest sequence of dependent tasks that sets the minimum project time: Any delay on the critical path delays the whole project.

Why the other options are wrong:
✘ Diagnose disease in individuals: Clinical tools are used.
✘ Calculate staff salaries: Not their purpose.
✘ Rank patients in triage: Not their purpose.'),
('GST 310 · Management, Ethics & Professional Practice', 'A Gantt chart shows', '["Disease trends only", "Patient vital signs", "Organisation reporting lines", "Activities against a timeline, showing when each starts and ends"]'::jsonb, 3, '✔ Activities against a timeline, showing when each starts and ends: A simple planning and monitoring tool for work plans.

Why the other options are wrong:
✘ Organisation reporting lines: That is an organogram.
✘ Patient vital signs: That is an observation chart.
✘ Disease trends only: That is an epidemiological graph.'),
('GST 310 · Management, Ethics & Professional Practice', 'Comparing the money costs of a programme with the money value of its benefits is called', '["Cost-effectiveness analysis", "SWOT analysis", "Critical path analysis", "Cost-benefit analysis"]'::jsonb, 3, '✔ Cost-benefit analysis: Cost-effectiveness analysis instead compares cost per health outcome (e.g. cost per life saved) without converting benefits to money.

Why the other options are wrong:
✘ Cost-effectiveness analysis: Outcomes are in health units, not money.
✘ SWOT analysis: Looks at internal and external factors.
✘ Critical path analysis: A scheduling tool.'),
('GST 310 · Management, Ethics & Professional Practice', 'Management by Objectives (MBO), introduced by Peter Drucker, means', '["Managers and staff agree on objectives together, and performance is judged against them", "Managers set goals alone and give orders", "Only money targets are set", "Staff work without any objectives"]'::jsonb, 0, '✔ Managers and staff agree on objectives together, and performance is judged against them: It improves commitment and gives clear standards for appraisal.

Why the other options are wrong:
✘ Managers set goals alone and give orders: MBO is participatory.
✘ Staff work without any objectives: Objectives are central.
✘ Only money targets are set: Any objective can be used.'),
('GST 310 · Management, Ethics & Professional Practice', '"Unity of command" in Fayol''s principles of management means', '["All staff must belong to one union", "Each employee should receive orders from only one superior", "One manager controls the whole country", "Every team has the same goals"]'::jsonb, 1, '✔ Each employee should receive orders from only one superior: This prevents confusion and conflicting instructions.

Why the other options are wrong:
✘ All staff must belong to one union: Not the meaning.
✘ One manager controls the whole country: Not the meaning.
✘ Every team has the same goals: That is unity of direction.'),
('GST 310 · Management, Ethics & Professional Practice', 'The number of subordinates a manager can effectively supervise is called the', '["Chain of command", "Unity of command", "Scalar chain only", "Span of control"]'::jsonb, 3, '✔ Span of control: A narrow span allows closer supervision; a wide span suits experienced staff doing similar work.

Why the other options are wrong:
✘ Chain of command: The line of authority from top to bottom.
✘ Unity of command: One boss per worker.
✘ Scalar chain only: The hierarchy of authority.'),
('GST 310 · Management, Ethics & Professional Practice', 'Henri Fayol''s five functions of management are', '["Forming, storming, norming, performing, adjourning", "Inputs, activities, outputs, outcomes, impact", "Assessing, diagnosing, planning, implementing, evaluating", "Planning (forecasting), organising, commanding, coordinating and controlling"]'::jsonb, 3, '✔ Planning (forecasting), organising, commanding, coordinating and controlling: Later writers adapted this, e.g. POSDCORB (planning, organising, staffing, directing, coordinating, reporting, budgeting).

Why the other options are wrong:
✘ Forming, storming, norming, performing, adjourning: Tuckman''s team stages.
✘ Assessing, diagnosing, planning, implementing, evaluating: The nursing process.
✘ Inputs, activities, outputs, outcomes, impact: A logic model.'),
('GST 310 · Management, Ethics & Professional Practice', 'A Director of Nursing Services who sets long-term policy for the whole hospital works at the', '["First-line (supervisory) level", "Top (strategic) level of management", "Operative level", "Middle level only"]'::jsonb, 1, '✔ Top (strategic) level of management: Middle managers (e.g. heads of departments) turn policy into plans; first-line managers (ward sisters/charge nurses) supervise daily care.

Why the other options are wrong:
✘ First-line (supervisory) level: Ward-level supervisors.
✘ Middle level only: Heads of departments.
✘ Operative level: Staff who give direct care.'),
('GST 310 · Management, Ethics & Professional Practice', 'In a logic model, the number of women who attended antenatal health talks is an example of', '["The impact", "An outcome", "An input", "An output"]'::jsonb, 3, '✔ An output: Outputs are the direct products of activities. Outcomes are the changes that follow (e.g. more women delivering with a skilled attendant), and impact is the long-term effect (e.g. lower maternal mortality).

Why the other options are wrong:
✘ An input: Inputs are resources (staff, money, supplies).
✘ An outcome: Outcomes are changes in knowledge, behaviour or service use.
✘ The impact: Impact is the long-term health change.'),
('GST 310 · Management, Ethics & Professional Practice', 'The difference between monitoring and evaluation is that monitoring', '["Measures long-term impact only", "Is a continuous routine check of progress during implementation, while evaluation is a periodic assessment of results and impact", "Happens only at the end of a programme", "Is the same as evaluation"]'::jsonb, 1, '✔ Is a continuous routine check of progress during implementation, while evaluation is a periodic assessment of results and impact: Monitoring answers "are we doing things as planned?"; evaluation answers "did we achieve our objectives and why?"

Why the other options are wrong:
✘ Happens only at the end of a programme: That describes summative evaluation.
✘ Measures long-term impact only: Evaluation does this.
✘ Is the same as evaluation: They differ in timing and purpose.'),
('GST 310 · Management, Ethics & Professional Practice', 'Evaluation carried out during a programme to improve it is called', '["Impact assessment only", "Summative evaluation", "Formative evaluation", "Auditing of accounts"]'::jsonb, 2, '✔ Formative evaluation: Summative evaluation is done at the end to judge overall results.

Why the other options are wrong:
✘ Summative evaluation: Done at the end.
✘ Impact assessment only: Looks at long-term effects.
✘ Auditing of accounts: Financial review.'),
('GST 310 · Management, Ethics & Professional Practice', 'The four standards of the CDC framework for programme evaluation are', '["Inputs, process, outputs and outcomes", "Planning, organising, directing and controlling", "Strengths, weaknesses, opportunities and threats", "Utility, feasibility, propriety and accuracy"]'::jsonb, 3, '✔ Utility, feasibility, propriety and accuracy: Utility: it serves users'' information needs; feasibility: realistic and affordable; propriety: legal and ethical; accuracy: technically sound findings.

Why the other options are wrong:
✘ Inputs, process, outputs and outcomes: Elements of a logic model.
✘ Strengths, weaknesses, opportunities and threats: SWOT.
✘ Planning, organising, directing and controlling: Management functions.'),
('GST 310 · Management, Ethics & Professional Practice', 'The first step in the CDC six-step framework for programme evaluation is', '["Gathering credible evidence", "Ensuring use of findings", "Engaging stakeholders", "Justifying conclusions"]'::jsonb, 2, '✔ Engaging stakeholders: The steps are: engage stakeholders, describe the programme, focus the evaluation design, gather credible evidence, justify conclusions, and ensure use and share lessons learned.

Why the other options are wrong:
✘ Justifying conclusions: The fifth step.
✘ Gathering credible evidence: The fourth step.
✘ Ensuring use of findings: The last step.'),
('GST 310 · Management, Ethics & Professional Practice', 'Donabedian''s framework for assessing quality of care looks at', '["Planning, organising and controlling", "Inputs, budgets and salaries only", "Structure, process and outcome", "Mission, vision and values"]'::jsonb, 2, '✔ Structure, process and outcome: Structure is facilities, staff and equipment; process is how care is given; outcome is the result for patients.

Why the other options are wrong:
✘ Inputs, budgets and salaries only: Only part of structure.
✘ Planning, organising and controlling: Management functions.
✘ Mission, vision and values: Organisational statements.'),
('GST 310 · Management, Ethics & Professional Practice', 'In the quality assurance cycle, after setting standards and measuring actual practice, the next step is', '["Ignoring the results", "Stopping, because the measurement is complete", "Comparing practice with the standards and taking action to close the gap, then re-measuring", "Punishing all staff"]'::jsonb, 2, '✔ Comparing practice with the standards and taking action to close the gap, then re-measuring: This is a continuous cycle, similar to the Plan–Do–Study–Act cycle.

Why the other options are wrong:
✘ Stopping, because the measurement is complete: Quality improvement is continuous.
✘ Punishing all staff: The aim is improvement, not blame.
✘ Ignoring the results: Results must lead to action.'),
('GST 310 · Management, Ethics & Professional Practice', 'A structured decision-making method such as Kepner-Tregoe is useful because it', '["Allows decisions without stating the problem", "Makes the decision systematic and transparent by rating options against agreed criteria", "Guarantees the cheapest option is always chosen", "Removes the need for any information"]'::jsonb, 1, '✔ Makes the decision systematic and transparent by rating options against agreed criteria: Kepner-Tregoe separates situation, problem, decision and potential-problem analysis.

Why the other options are wrong:
✘ Removes the need for any information: Information is essential.
✘ Guarantees the cheapest option is always chosen: Criteria include more than cost.
✘ Allows decisions without stating the problem: The problem must be defined first.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Declaration on Primary Health Care was adopted at', '["Alma-Ata (in present-day Kazakhstan) in 1978", "Geneva in 1948", "Ottawa in 1986", "Abuja in 2001"]'::jsonb, 0, '✔ Alma-Ata (in present-day Kazakhstan) in 1978: It called for "Health for All by the year 2000". The Astana Declaration (2018) renewed this commitment.

Why the other options are wrong:
✘ Ottawa in 1986: The Ottawa Charter on health promotion.
✘ Geneva in 1948: WHO was founded in 1948.
✘ Abuja in 2001: The Abuja Declaration on health funding (15% of budgets).'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is one of the eight essential elements of primary health care in the Alma-Ata Declaration?', '["Heart transplant surgery", "Cosmetic surgery", "Private hospital insurance", "Provision of essential drugs"]'::jsonb, 3, '✔ Provision of essential drugs: The eight elements: health education; food supply and proper nutrition; safe water and sanitation; maternal and child health including family planning; immunisation; prevention and control of endemic diseases; treatment of common diseases and injuries; essential drugs.

Why the other options are wrong:
✘ Heart transplant surgery: Tertiary care, not an element of PHC.
✘ Private hospital insurance: Not an element.
✘ Cosmetic surgery: Not an element.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The principles of primary health care include', '["Equity, community participation, intersectoral collaboration and appropriate technology", "Decisions made without the community", "Hospital-based specialist care only", "Care only for those who can pay"]'::jsonb, 0, '✔ Equity, community participation, intersectoral collaboration and appropriate technology: Care should be accessible, acceptable and affordable, with a focus on prevention and promotion.

Why the other options are wrong:
✘ Care only for those who can pay: Contradicts equity.
✘ Hospital-based specialist care only: PHC is community-based first-contact care.
✘ Decisions made without the community: Community participation is a core principle.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Working with the ministries of water, education and agriculture to improve a community''s health is the PHC principle of', '["Decentralisation only", "Appropriate technology", "Equity", "Intersectoral collaboration"]'::jsonb, 3, '✔ Intersectoral collaboration: Many causes of ill health (unsafe water, poor nutrition, illiteracy) lie outside the health sector.

Why the other options are wrong:
✘ Appropriate technology: Using methods that are scientifically sound and affordable.
✘ Equity: Fair distribution of care.
✘ Decentralisation only: Transfer of authority to lower levels.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In community diagnosis, the first activity is usually', '["Starting treatment for all households", "Entering the community and meeting its leaders (community entry) to gain acceptance", "Building a hospital", "Writing the final report"]'::jsonb, 1, '✔ Entering the community and meeting its leaders (community entry) to gain acceptance: Then data are collected (survey, records, observation), analysed, problems prioritised and a plan of action is made with the community.

Why the other options are wrong:
✘ Starting treatment for all households: Diagnosis comes first.
✘ Writing the final report: Comes last.
✘ Building a hospital: Not a diagnostic step.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Data collected directly from households by the nurse using a questionnaire are', '["Secondary data", "Tertiary data", "Primary data", "Meta-analysis"]'::jsonb, 2, '✔ Primary data: Secondary data come from existing sources such as clinic registers, census reports and the health information system.

Why the other options are wrong:
✘ Secondary data: Collected previously by others.
✘ Tertiary data: Not a standard term here.
✘ Meta-analysis: A research synthesis method.'),
('GNS 123–313 · Primary Health Care & Community Health', 'When ranking community health problems for action, the planning team mainly considers', '["Only what the nurse finds interesting", "The size (magnitude) of the problem, its seriousness, whether it can be prevented or treated affordably, and community concern", "Only the cheapest problem", "Alphabetical order of the problems"]'::jsonb, 1, '✔ The size (magnitude) of the problem, its seriousness, whether it can be prevented or treated affordably, and community concern: These criteria guide which problem is tackled first.

Why the other options are wrong:
✘ Only what the nurse finds interesting: Personal preference is not a criterion.
✘ Only the cheapest problem: Cost is one factor among several.
✘ Alphabetical order of the problems: Not a valid method.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The National Primary Health Care Development Agency''s ward-level approach ensures that', '["Every ward has a teaching hospital", "PHC is managed only by the federal government", "Wards have no community health workers", "Each political ward has at least one functional primary health care centre"]'::jsonb, 3, '✔ Each political ward has at least one functional primary health care centre: This is part of "PHC Under One Roof", integrating PHC services under a single management.

Why the other options are wrong:
✘ Every ward has a teaching hospital: Teaching hospitals are tertiary.
✘ PHC is managed only by the federal government: Local governments manage PHC.
✘ Wards have no community health workers: CHEWs and JCHEWs staff PHC centres.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing & Midwifery Past Papers & OSCE Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

select count(*) as gen_past_paper_questions
  from public.questions
 where programme = 'gen' and source = 'General Nursing & Midwifery Past Papers & OSCE Notes (Dec 2026)';

commit;
