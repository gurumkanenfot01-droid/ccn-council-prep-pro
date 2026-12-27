-- General Nursing Practice Bank 23: Microbiology & Infection Control (GNS 124), matched to the new illustrated lessons
-- (41 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 124 · Microbiology & Infection Control: 41
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 124 · Microbiology & Infection Control', 'Bacteria reproduce mainly by', '["Binary fission, one cell dividing into two", "Mitosis with a nucleus", "Spores only", "Only inside host cells like viruses"]'::jsonb, 0, '✔ Binary fission, one cell dividing into two: Under good conditions some bacteria divide every 20 minutes, so infections can spread quickly.

Why the other options are wrong:
✘ Mitosis with a nucleus: Bacteria have no true nucleus.
✘ Only inside host cells like viruses: Most bacteria can live outside cells.
✘ Spores only: Spores are a resting form, not the usual reproduction.'),
('GNS 124 · Microbiology & Infection Control', 'Streptococci are arranged in', '["Chains of round cells (cocci)", "Grape-like clusters", "Spirals", "Long rods"]'::jsonb, 0, '✔ Chains of round cells (cocci): Staphylococci form grape-like clusters.

Why the other options are wrong:
✘ Grape-like clusters: That is staphylococci.
✘ Spirals: That is spirilla.
✘ Long rods: That is bacilli.'),
('GNS 124 · Microbiology & Infection Control', 'Treponema pallidum, which causes syphilis, is an example of a', '["Coccus", "Spiral-shaped bacterium (spirochaete)", "Fungus", "Virus"]'::jsonb, 1, '✔ Spiral-shaped bacterium (spirochaete): Syphilis is treated with benzathine penicillin.

Why the other options are wrong:
✘ Coccus: Not correct.
✘ Virus: It is a bacterium.
✘ Fungus: It is a bacterium.'),
('GNS 124 · Microbiology & Infection Control', 'Normal flora of the body are important because they', '["Should be removed by daily antibiotics", "Compete with harmful organisms and protect against infection", "Are only found in the blood", "Always cause disease"]'::jsonb, 1, '✔ Compete with harmful organisms and protect against infection: Broad-spectrum antibiotics can destroy them, allowing thrush or C. difficile overgrowth.

Why the other options are wrong:
✘ Always cause disease: They are usually harmless.
✘ Are only found in the blood: Blood is normally sterile.
✘ Should be removed by daily antibiotics: This would cause harm.'),
('GNS 124 · Microbiology & Infection Control', 'An exotoxin is', '["A harmless sugar", "A type of antibiotic", "A poison released by living bacteria, such as tetanus, diphtheria or cholera toxin", "A part of the Gram-negative cell wall released when bacteria die"]'::jsonb, 2, '✔ A poison released by living bacteria, such as tetanus, diphtheria or cholera toxin: Toxoid vaccines (tetanus toxoid) train the body against them.

Why the other options are wrong:
✘ A part of the Gram-negative cell wall released when bacteria die: That is endotoxin.
✘ A type of antibiotic: Not correct.
✘ A harmless sugar: Not correct.'),
('GNS 124 · Microbiology & Infection Control', 'Endotoxins from Gram-negative bacteria can cause', '["Watery diarrhoea only", "Fever and septic shock", "Immunity to all infections", "Lockjaw"]'::jsonb, 1, '✔ Fever and septic shock: They are part of the outer membrane released when the bacteria die.

Why the other options are wrong:
✘ Lockjaw: Tetanus exotoxin.
✘ Watery diarrhoea only: Cholera exotoxin.
✘ Immunity to all infections: Not correct.'),
('GNS 124 · Microbiology & Infection Control', 'Before collecting blood cultures, the nurse should', '["Collect from an existing IV drip line", "Clean the skin and bottle tops with antiseptic, allow to dry, avoid touching the site, and collect before antibiotics where possible", "Use any non-sterile container", "Wait until antibiotics have been given for 3 days"]'::jsonb, 1, '✔ Clean the skin and bottle tops with antiseptic, allow to dry, avoid touching the site, and collect before antibiotics where possible: Contaminated cultures give false results.

Why the other options are wrong:
✘ Collect from an existing IV drip line: Contaminated.
✘ Use any non-sterile container: Not appropriate.
✘ Wait until antibiotics have been given for 3 days: Reduces yield.'),
('GNS 124 · Microbiology & Infection Control', 'A good sputum specimen for TB should be', '["An early-morning sample coughed up deeply from the chest, not saliva", "Saliva from the mouth", "Left at room temperature for a week", "Collected after brushing with toothpaste only"]'::jsonb, 0, '✔ An early-morning sample coughed up deeply from the chest, not saliva: Collect in a well-ventilated area or outside.

Why the other options are wrong:
✘ Saliva from the mouth: Not suitable.
✘ Collected after brushing with toothpaste only: Not the key point.
✘ Left at room temperature for a week: Should be sent promptly.'),
('GNS 124 · Microbiology & Infection Control', 'A reservoir in the chain of infection is', '["Where the organism lives and multiplies, such as people, animals, water, soil or equipment", "The person who becomes infected", "The way the germ leaves the body", "The disease name"]'::jsonb, 0, '✔ Where the organism lives and multiplies, such as people, animals, water, soil or equipment: Cleaning and treating reservoirs breaks the chain.

Why the other options are wrong:
✘ The way the germ leaves the body: That is the portal of exit.
✘ The person who becomes infected: That is the susceptible host.
✘ The disease name: Not correct.'),
('GNS 124 · Microbiology & Infection Control', 'Covering the mouth when coughing breaks which link of the chain of infection?', '["The infectious agent", "The susceptible host", "The portal of exit", "The reservoir"]'::jsonb, 2, '✔ The portal of exit: It stops respiratory droplets leaving the infected person.

Why the other options are wrong:
✘ The susceptible host: Not this link.
✘ The reservoir: Not this link.
✘ The infectious agent: Not this link.'),
('GNS 124 · Microbiology & Infection Control', 'Malaria is transmitted by', '["Coughing", "The bite of an infected female Anopheles mosquito (a vector)", "Shaking hands", "Drinking dirty water"]'::jsonb, 1, '✔ The bite of an infected female Anopheles mosquito (a vector): Bed nets, indoor spraying and removing breeding sites break transmission.

Why the other options are wrong:
✘ Drinking dirty water: That spreads cholera and typhoid.
✘ Coughing: Not correct.
✘ Shaking hands: Not correct.'),
('GNS 124 · Microbiology & Infection Control', 'The most common healthcare-associated infection linked to devices is', '["Measles", "Malaria", "Ringworm", "Catheter-associated urinary tract infection"]'::jsonb, 3, '✔ Catheter-associated urinary tract infection: Remove catheters as soon as possible and keep a closed drainage system.

Why the other options are wrong:
✘ Malaria: Not healthcare-associated in this way.
✘ Measles: Not device-related.
✘ Ringworm: Not device-related.'),
('GNS 124 · Microbiology & Infection Control', 'Passive natural immunity is obtained by', '["Having measles", "An injection of antitetanus immunoglobulin", "A baby receiving antibodies from the mother through the placenta and breast milk", "Receiving a vaccine"]'::jsonb, 2, '✔ A baby receiving antibodies from the mother through the placenta and breast milk: It protects for the first few months but is short-lived.

Why the other options are wrong:
✘ Having measles: That is active natural immunity.
✘ Receiving a vaccine: That is active artificial immunity.
✘ An injection of antitetanus immunoglobulin: That is passive artificial immunity.'),
('GNS 124 · Microbiology & Infection Control', 'An example of a live attenuated vaccine is', '["Pentavalent vaccine", "Hepatitis B vaccine", "Measles vaccine (also BCG, oral polio and yellow fever)", "Tetanus toxoid"]'::jsonb, 2, '✔ Measles vaccine (also BCG, oral polio and yellow fever): Live vaccines are generally avoided in pregnancy and severe immunosuppression.

Why the other options are wrong:
✘ Tetanus toxoid: A toxoid, not live.
✘ Hepatitis B vaccine: A subunit vaccine.
✘ Pentavalent vaccine: Inactivated components.'),
('GNS 124 · Microbiology & Infection Control', 'Alcohol-based hand rub should be used for', '["20–30 seconds, covering all hand surfaces, when hands are not visibly soiled", "Instead of washing visibly dirty hands", "Only after leaving the hospital", "2 seconds"]'::jsonb, 0, '✔ 20–30 seconds, covering all hand surfaces, when hands are not visibly soiled: Soap and water for 40–60 seconds is needed when hands are dirty.

Why the other options are wrong:
✘ 2 seconds: Too short.
✘ Only after leaving the hospital: Use at every moment of hand hygiene.
✘ Instead of washing visibly dirty hands: Wash with soap and water instead.'),
('GNS 124 · Microbiology & Infection Control', 'Wearing gloves', '["Allows the same gloves to be used for several patients", "Does not replace hand hygiene, which is needed before putting gloves on and after removing them", "Is needed for every patient contact including handshakes", "Replaces hand hygiene completely"]'::jsonb, 1, '✔ Does not replace hand hygiene, which is needed before putting gloves on and after removing them: Gloves can have tiny holes and hands are contaminated during removal.

Why the other options are wrong:
✘ Replaces hand hygiene completely: Not correct.
✘ Allows the same gloves to be used for several patients: Change between patients.
✘ Is needed for every patient contact including handshakes: Not needed for intact skin contact.'),
('GNS 124 · Microbiology & Infection Control', 'The correct order for removing PPE begins with', '["Gloves, then hand hygiene, then eye protection, gown and finally the mask, with hand hygiene at the end", "Mask first", "Eye protection first with dirty gloves", "Gown first while still gloved, never cleaning hands"]'::jsonb, 0, '✔ Gloves, then hand hygiene, then eye protection, gown and finally the mask, with hand hygiene at the end: The most contaminated items are removed first.

Why the other options are wrong:
✘ Mask first: The mask is removed last, outside the room.
✘ Gown first while still gloved, never cleaning hands: Hand hygiene is required.
✘ Eye protection first with dirty gloves: Gloves come off first.'),
('GNS 124 · Microbiology & Infection Control', 'After a needlestick injury, the first action is to', '["Wait a week before reporting", "Encourage bleeding, wash the area with soap and running water, then report immediately for risk assessment and post-exposure prophylaxis", "Ignore it if the patient looks healthy", "Suck the wound"]'::jsonb, 1, '✔ Encourage bleeding, wash the area with soap and running water, then report immediately for risk assessment and post-exposure prophylaxis: Do not suck the wound or apply bleach.

Why the other options are wrong:
✘ Suck the wound: Not recommended.
✘ Ignore it if the patient looks healthy: HIV and hepatitis may not show.
✘ Wait a week before reporting: PEP works best early.'),
('GNS 124 · Microbiology & Infection Control', 'A sharps container should be closed and replaced when it is', '["Empty", "About three-quarters full", "Completely overflowing", "Only once a year"]'::jsonb, 1, '✔ About three-quarters full: Overfilling causes needlestick injuries.

Why the other options are wrong:
✘ Completely overflowing: Dangerous.
✘ Empty: Not necessary.
✘ Only once a year: Replace when three-quarters full.'),
('GNS 124 · Microbiology & Infection Control', 'Contact precautions are required for a patient with', '["MRSA, C. difficile or scabies", "Measles", "Influenza", "Pulmonary TB"]'::jsonb, 0, '✔ MRSA, C. difficile or scabies: Use gloves and apron or gown and dedicated equipment.

Why the other options are wrong:
✘ Pulmonary TB: Needs airborne precautions.
✘ Measles: Needs airborne precautions.
✘ Influenza: Needs droplet precautions.'),
('GNS 124 · Microbiology & Infection Control', 'Droplet precautions are appropriate for', '["Malaria", "Influenza, pertussis and meningococcal meningitis", "Hepatitis B", "TB and measles"]'::jsonb, 1, '✔ Influenza, pertussis and meningococcal meningitis: A surgical mask is worn within about 1–2 metres.

Why the other options are wrong:
✘ TB and measles: These need airborne precautions.
✘ Hepatitis B: Blood-borne; standard precautions.
✘ Malaria: Not person-to-person.'),
('GNS 124 · Microbiology & Infection Control', 'A health worker caring for a patient with measles should wear', '["An N95 respirator, as measles is spread by the airborne route", "No mask", "Gloves only", "A surgical mask only"]'::jsonb, 0, '✔ An N95 respirator, as measles is spread by the airborne route: The patient is nursed in a single room with the door closed.

Why the other options are wrong:
✘ A surgical mask only: Not enough for airborne spread.
✘ No mask: Unsafe.
✘ Gloves only: Not adequate.'),
('GNS 124 · Microbiology & Infection Control', 'Protective (reverse) isolation is used for', '["All elderly patients", "Patients with TB to protect staff", "Immunocompromised patients, such as those with severe neutropenia after chemotherapy", "Patients with fractures"]'::jsonb, 2, '✔ Immunocompromised patients, such as those with severe neutropenia after chemotherapy: It protects the patient from infection.

Why the other options are wrong:
✘ Patients with TB to protect staff: That is airborne isolation.
✘ All elderly patients: Not routine.
✘ Patients with fractures: Not required.'),
('GNS 124 · Microbiology & Infection Control', 'To reduce loneliness in an isolated patient, the nurse should', '["Explain the reasons and expected duration, visit regularly, keep the call bell within reach and support safe contact with family", "Avoid talking to the patient", "Keep the reason secret", "Visit only once a day"]'::jsonb, 0, '✔ Explain the reasons and expected duration, visit regularly, keep the call bell within reach and support safe contact with family: Isolation can cause anxiety and depression.

Why the other options are wrong:
✘ Visit only once a day: Increases isolation.
✘ Avoid talking to the patient: Harmful.
✘ Keep the reason secret: Explanation reduces anxiety.'),
('GNS 124 · Microbiology & Infection Control', 'Sterilisation differs from disinfection because sterilisation', '["Kills only viruses", "Kills all micro-organisms including bacterial spores", "Only removes visible dirt", "Is done with soap and water"]'::jsonb, 1, '✔ Kills all micro-organisms including bacterial spores: Disinfection kills most germs but not necessarily spores.

Why the other options are wrong:
✘ Only removes visible dirt: That is cleaning.
✘ Is done with soap and water: Not sterilisation.
✘ Kills only viruses: It kills all organisms.'),
('GNS 124 · Microbiology & Infection Control', 'Before disinfecting or sterilising instruments, they must first be', '["Dried in the sun only", "Left dirty to save time", "Cleaned to remove blood and organic material", "Soaked in tea"]'::jsonb, 2, '✔ Cleaned to remove blood and organic material: Organic matter protects germs and blocks steam or chemicals.

Why the other options are wrong:
✘ Left dirty to save time: Sterilisation will fail.
✘ Soaked in tea: Not appropriate.
✘ Dried in the sun only: Not decontamination.'),
('GNS 124 · Microbiology & Infection Control', 'According to the Spaulding classification, a vaginal speculum (touches mucous membranes) is', '["Non-critical", "Disposable after cleaning only", "Critical requiring no processing", "Semi-critical, needing at least high-level disinfection"]'::jsonb, 3, '✔ Semi-critical, needing at least high-level disinfection: Critical items (entering sterile tissue) need sterilisation.

Why the other options are wrong:
✘ Non-critical: It touches mucous membranes.
✘ Critical requiring no processing: Not correct.
✘ Disposable after cleaning only: Must be disinfected or sterilised.'),
('GNS 124 · Microbiology & Infection Control', 'A BP cuff is classified as', '["Sterile", "Semi-critical", "Non-critical, needing cleaning and low-level disinfection", "Critical"]'::jsonb, 2, '✔ Non-critical, needing cleaning and low-level disinfection: It touches only intact skin.

Why the other options are wrong:
✘ Critical: Not correct.
✘ Semi-critical: Not correct.
✘ Sterile: Not needed.'),
('GNS 124 · Microbiology & Infection Control', 'A common autoclave cycle for sterilising instruments is', '["60 °C for 1 minute", "100 °C boiling for 1 minute", "121 °C for 15–20 minutes (or 134 °C for 3–4 minutes) under steam pressure", "Room temperature for 24 hours"]'::jsonb, 2, '✔ 121 °C for 15–20 minutes (or 134 °C for 3–4 minutes) under steam pressure: Indicator tape and biological indicators check the process.

Why the other options are wrong:
✘ 60 °C for 1 minute: Too low.
✘ 100 °C boiling for 1 minute: Does not kill spores.
✘ Room temperature for 24 hours: Not sterilisation.'),
('GNS 124 · Microbiology & Infection Control', 'A sterile pack that is wet or torn should be', '["Dried in the sun and used", "Used if it looks clean", "Treated as not sterile and reprocessed", "Used only for children"]'::jsonb, 2, '✔ Treated as not sterile and reprocessed: Moisture and tears allow germs to enter.

Why the other options are wrong:
✘ Used if it looks clean: Not safe.
✘ Dried in the sun and used: Not safe.
✘ Used only for children: Not safe.'),
('GNS 124 · Microbiology & Infection Control', 'The recommended chlorine concentration for cleaning blood spills is', '["50%", "0.005%", "0.5%", "Plain water"]'::jsonb, 2, '✔ 0.5%: Wear gloves, cover the spill with absorbent material, apply chlorine, wait, then clean.

Why the other options are wrong:
✘ 50%: Too strong and dangerous.
✘ 0.005%: Too weak.
✘ Plain water: Not a disinfectant.'),
('GNS 124 · Microbiology & Infection Control', 'Seventy per cent alcohol is commonly used for', '["Drinking", "Sterilising surgical instruments", "Hand rub and disinfecting small clean surfaces and skin before injections", "Cleaning blood spills on its own"]'::jsonb, 2, '✔ Hand rub and disinfecting small clean surfaces and skin before injections: It does not remove dirt or kill spores.

Why the other options are wrong:
✘ Sterilising surgical instruments: Not a sterilant.
✘ Cleaning blood spills on its own: Chlorine is used.
✘ Drinking: Toxic.'),
('GNS 124 · Microbiology & Infection Control', 'Blood-soaked dressings should be disposed of in', '["The sharps box", "The black general waste bag", "The infectious waste bag (yellow or red as per local colour code)", "An open bucket"]'::jsonb, 2, '✔ The infectious waste bag (yellow or red as per local colour code): General waste goes in black bags; sharps go in sharps boxes.

Why the other options are wrong:
✘ The black general waste bag: Not correct.
✘ The sharps box: For sharps only.
✘ An open bucket: Unsafe.'),
('GNS 124 · Microbiology & Infection Control', 'Lassa fever is spread by', '["Contact with urine or droppings of infected Mastomys rats, and person to person through body fluids", "Air over long distances", "Mosquito bites", "Drinking cow milk"]'::jsonb, 0, '✔ Contact with urine or droppings of infected Mastomys rats, and person to person through body fluids: Health workers are at risk without PPE.

Why the other options are wrong:
✘ Mosquito bites: Not correct.
✘ Drinking cow milk: Not correct.
✘ Air over long distances: Not mainly airborne.'),
('GNS 124 · Microbiology & Infection Control', 'Lassa fever should be suspected when', '["A patient has a mild cold", "A patient''s fever does not respond to antimalarials and antibiotics, especially with sore throat, bleeding or facial swelling", "A patient has a broken leg", "A child has measles rash"]'::jsonb, 1, '✔ A patient''s fever does not respond to antimalarials and antibiotics, especially with sore throat, bleeding or facial swelling: Use full PPE and report immediately.

Why the other options are wrong:
✘ A patient has a mild cold: Not typical.
✘ A patient has a broken leg: Not related.
✘ A child has measles rash: Not typical.'),
('GNS 124 · Microbiology & Infection Control', 'The antiviral used early in Lassa fever is', '["Aciclovir", "Penicillin", "Chloroquine", "Ribavirin"]'::jsonb, 3, '✔ Ribavirin: It works best when started within the first 6 days of illness.

Why the other options are wrong:
✘ Penicillin: An antibiotic, not effective.
✘ Chloroquine: An antimalarial.
✘ Aciclovir: Used for herpes viruses.'),
('GNS 124 · Microbiology & Infection Control', 'The main treatment of cholera is', '["Painkillers only", "Antimalarials", "Withholding fluids", "Rapid rehydration with ORS or IV Ringer''s lactate for severe dehydration"]'::jsonb, 3, '✔ Rapid rehydration with ORS or IV Ringer''s lactate for severe dehydration: Antibiotics such as doxycycline shorten the illness.

Why the other options are wrong:
✘ Antimalarials: Not effective.
✘ Withholding fluids: Fatal.
✘ Painkillers only: Inadequate.'),
('GNS 124 · Microbiology & Infection Control', '"U = U" in HIV care means', '["Universal = Untreatable", "Unknown = Unsafe", "Urine = Unclean", "Undetectable = Untransmittable, meaning a person with a suppressed viral load on ART does not pass HIV sexually"]'::jsonb, 3, '✔ Undetectable = Untransmittable, meaning a person with a suppressed viral load on ART does not pass HIV sexually: It reduces stigma and encourages adherence.

Why the other options are wrong:
✘ Unknown = Unsafe: Not the meaning.
✘ Urine = Unclean: Not the meaning.
✘ Universal = Untreatable: Not the meaning.'),
('GNS 124 · Microbiology & Infection Control', 'Hepatitis B is more infectious than HIV after a needlestick because', '["It is present in much higher amounts in blood and survives longer outside the body", "It is spread by mosquitoes", "HIV is more resistant to drying", "It is spread only by food"]'::jsonb, 0, '✔ It is present in much higher amounts in blood and survives longer outside the body: Vaccination protects health workers.

Why the other options are wrong:
✘ It is spread by mosquitoes: Not correct.
✘ HIV is more resistant to drying: The opposite.
✘ It is spread only by food: Not correct.'),
('GNS 124 · Microbiology & Infection Control', 'Suspected cases of Lassa fever, cholera or measles must be reported to', '["Only the patient''s family", "Social media", "The LGA Disease Surveillance and Notification Officer and NCDC", "No one, to avoid panic"]'::jsonb, 2, '✔ The LGA Disease Surveillance and Notification Officer and NCDC: Early reporting allows contact tracing and outbreak control.

Why the other options are wrong:
✘ Only the patient''s family: Not sufficient.
✘ No one, to avoid panic: Reporting is required.
✘ Social media: Not appropriate.'),
('GNS 124 · Microbiology & Infection Control', 'During an outbreak, contact tracing means', '["Closing all hospitals", "Treating everyone in the country", "Finding, listing and following up people exposed to a case to detect and manage new infections early", "Tracing the patient''s phone calls"]'::jsonb, 2, '✔ Finding, listing and following up people exposed to a case to detect and manage new infections early: It is key in Lassa, Ebola, TB and mpox control.

Why the other options are wrong:
✘ Tracing the patient''s phone calls: Not the meaning.
✘ Treating everyone in the country: Not the meaning.
✘ Closing all hospitals: Not the meaning.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 23 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 23 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 23 (Dec 2026)'
 group by programme order by programme;

commit;
