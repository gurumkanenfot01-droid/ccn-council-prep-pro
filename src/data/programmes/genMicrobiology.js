// Microbiology & Infection Control (GNS 124): illustrated lessons explained
// point by point. Figures are drawn in src/data/mbFigures.jsx.

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "gen-mb-" + id, title, summary, minutes, blocks });

export const MB_MICROBES_LESSON = L("microbes", "Micro-organisms: bacteria, viruses, fungi and parasites",
  "Types of micro-organism, bacterial shapes and the Gram stain, normal flora, how microbes cause disease, and collecting specimens correctly. Drawn diagrams and exam questions.", 13, [
  { type: "figure", name: "microbeTypes", caption: "Different germs need different treatments." },
  E("Bacteria are single cells without a nucleus that multiply by binary fission.",
    "Some form **spores** that survive boiling and disinfectants (Clostridium tetani, C. difficile, Bacillus anthracis), which is why instruments are sterilised in an autoclave."),
  { type: "figure", name: "bacteriaShapes", caption: "Bacteria are named partly by their shape." },
  E("The Gram stain divides bacteria into Gram-positive (purple) and Gram-negative (pink).",
    "Gram-positive bacteria have a thick wall that holds the crystal violet stain (Staphylococcus, Streptococcus). Gram-negative bacteria have a thin wall and outer membrane (E. coli, Salmonella, Pseudomonas). TB bacilli need the **Ziehl–Neelsen** (acid-fast) stain."),
  E("Viruses can only reproduce inside living cells and are not killed by antibiotics.",
    "They are much smaller than bacteria. Antivirals, vaccines and immunity control them."),
  E("Normal flora are microbes that live harmlessly on the skin and in the gut, mouth and vagina.",
    "They protect us by competing with harmful germs. Broad-spectrum antibiotics can kill them, allowing thrush or C. difficile diarrhoea. Normal flora can also cause infection if they reach the wrong site (e.g. E. coli in the bladder)."),
  E("Pathogenicity is the ability to cause disease; virulence is how severe the disease is.",
    "Germs cause disease by invading tissues and making **toxins**. Exotoxins (tetanus, diphtheria, cholera) are released by living bacteria; endotoxins from Gram-negative cell walls cause septic shock."),
  E("Collect specimens correctly so the laboratory result is accurate.",
    "Use sterile containers, collect before antibiotics where possible, avoid contamination, label with name, date, time and site, complete the request form, and send promptly.",
    "Blood cultures: clean the skin and bottle tops, do not touch after cleaning, fill correctly. Sputum: early morning, deep cough, not saliva."),
  { type: "qa", items: [
    ["Which microbes are not killed by antibiotics?", "**Viruses**."],
    ["What colour do Gram-negative bacteria stain?", "**Pink/red**."],
    ["Which stain is used for TB bacilli?", "**Ziehl–Neelsen** (acid-fast)."],
    ["Why do some bacteria survive boiling?", "They form **spores**."],
  ] },
]);

export const MB_CHAIN_IMMUNITY_LESSON = L("chain-immunity", "The chain of infection and immunity",
  "The six links of the chain of infection and how to break each one, modes of transmission, the body's defences, types of immunity and vaccines. Drawn diagrams and exam questions.", 13, [
  { type: "figure", name: "chainOfInfection", caption: "Infection control works by breaking one or more links." },
  E("The chain of infection has six links: agent, reservoir, portal of exit, mode of transmission, portal of entry and susceptible host.",
    "Break each link: treat the agent (antibiotics), clean the reservoir (environment, equipment), cover the portal of exit (cough etiquette, dressings), stop transmission (hand hygiene, PPE), protect the portal of entry (aseptic technique), and protect the host (vaccination, nutrition)."),
  E("The main modes of transmission are contact, droplet, airborne, vehicle and vector.",
    "**Contact:** hands, equipment (MRSA). **Droplet:** large droplets within 1–2 m (flu, meningitis). **Airborne:** tiny particles that stay in the air (TB, measles). **Vehicle:** food, water, blood (cholera, hepatitis B). **Vector:** insects (malaria by mosquitoes)."),
  E("Healthcare-associated infections are infections acquired in hospital that were not present on admission.",
    "Common ones: urinary tract infections from catheters, surgical site infections, pneumonia (especially on ventilators) and bloodstream infections from IV lines. Hand hygiene is the single most important way to prevent them."),
  { type: "figure", name: "immunityTypes", caption: "Vaccines give active immunity; immunoglobulin gives passive immunity." },
  E("Vaccines train the immune system without causing disease.",
    "**Live attenuated** (BCG, measles, oral polio, yellow fever): strong immunity, but not for severely immunosuppressed people. **Inactivated/subunit/toxoid** (hepatitis B, tetanus toxoid, pentavalent): safe, often need boosters."),
  E("Herd immunity protects people who cannot be vaccinated when enough of the community is immune.",
    "For measles about 95% coverage is needed. Every missed child weakens the protection."),
  { type: "qa", items: [
    ["Name the six links of the chain of infection.", "**Agent, reservoir, portal of exit, mode of transmission, portal of entry, susceptible host**."],
    ["How is malaria transmitted?", "By a **vector** (female Anopheles mosquito)."],
    ["What type of immunity does a vaccine give?", "**Active artificial** immunity."],
    ["What is the single most important way to prevent hospital infections?", "**Hand hygiene**."],
  ] },
]);

export const MB_HAND_PPE_LESSON = L("hand-hygiene-ppe", "Hand hygiene, standard precautions and PPE",
  "The five moments for hand hygiene, hand rub vs soap and water, standard precautions, choosing and using PPE, and safe sharps practice. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "fiveMoments", caption: "WHO: clean your hands at these five moments." },
  E("Alcohol hand rub is the first choice when hands are not visibly dirty; use soap and water when they are dirty or after C. difficile or diarrhoea.",
    "Alcohol does not remove dirt and does not kill C. difficile spores. Rub for 20–30 seconds covering all surfaces; wash with soap for 40–60 seconds.",
    "Keep nails short and natural, no rings or wrist watches, sleeves above the elbow."),
  E("Standard precautions are used for every patient, whether or not an infection is known.",
    "Any patient's blood or body fluids may be infectious (HIV, hepatitis B and C can be present without signs)."),
  E("Choose PPE by the risk of the task.",
    "**Gloves** for contact with blood, body fluids, mucous membranes or broken skin. **Apron/gown** if clothing may be splashed. **Mask and eye protection** if splashing to the face is likely. Gloves are not a substitute for hand hygiene and must be changed between patients."),
  { type: "figure", name: "ppeOrder", caption: "Take off the most contaminated items first, and clean hands in between." },
  E("Never recap used needles; drop them straight into a sharps box at the point of use.",
    "Most needlestick injuries happen during recapping and disposal. Close the sharps box when it is three-quarters full.",
    "After a needlestick: let it bleed, wash with soap and water, report at once, and start HIV post-exposure prophylaxis within 72 hours (ideally within 2 hours) if indicated."),
  { type: "qa", items: [
    ["When is soap and water used instead of hand rub?", "When hands are **visibly dirty** or after **C. difficile/diarrhoea**."],
    ["Which item of PPE is removed first?", "**Gloves**."],
    ["Should used needles be recapped?", "**No**."],
    ["How soon should HIV PEP be started after exposure?", "Within **72 hours**, ideally within 2 hours."],
  ] },
]);

export const MB_ISOLATION_LESSON = L("isolation", "Isolation and transmission-based precautions",
  "Contact, droplet and airborne precautions with examples, protective isolation for immunocompromised patients, and the patient's emotional needs in isolation. Drawn diagram and exam questions.", 10, [
  { type: "figure", name: "precautions", caption: "Transmission-based precautions are added on top of standard precautions." },
  E("Contact precautions are used for germs spread by touch.",
    "Use gloves and apron/gown for all contact with the patient and their surroundings; keep equipment such as BP cuffs for that patient only; clean the room daily."),
  E("Droplet precautions are used for germs spread by large droplets from coughing and sneezing.",
    "Wear a surgical mask within 1–2 metres; give the patient a mask when outside the room; cough etiquette."),
  E("Airborne precautions are used for germs that stay suspended in the air.",
    "TB, measles and chickenpox: an **N95 respirator** (fit-checked), a single room with the door closed and good ventilation or negative pressure, and limited visitors."),
  E("Protective (reverse) isolation protects immunocompromised patients from infection.",
    "Used for patients with very low white cells (after chemotherapy) or severe burns: strict hand hygiene, no visitors with infections, no fresh flowers, careful food hygiene."),
  E("Isolation can make patients lonely, anxious and stigmatised.",
    "Explain why isolation is needed and how long it will last, visit often, keep a call bell within reach, and allow safe communication with family."),
  { type: "qa", items: [
    ["Which precautions are used for pulmonary TB?", "**Airborne** precautions (N95, single room)."],
    ["Which precautions are used for MRSA?", "**Contact** precautions."],
    ["Within what distance is a mask needed for droplet precautions?", "**1–2 metres**."],
    ["What is protective isolation?", "Isolation that protects an **immunocompromised** patient from infection."],
  ] },
]);

export const MB_STERILISATION_LESSON = L("sterilisation", "Cleaning, disinfection, sterilisation and waste",
  "The difference between cleaning, disinfection and sterilisation, the Spaulding classification, autoclaving, chemical disinfectants, aseptic technique, and safe healthcare waste disposal. Drawn diagrams and exam questions.", 12, [
  E("Cleaning removes dirt and most germs; disinfection kills most germs but not all spores; sterilisation kills all micro-organisms including spores.",
    "**Always clean first**: dirt and blood protect germs from disinfectants and steam."),
  { type: "figure", name: "spaulding", caption: "The risk of the item decides how it must be processed." },
  E("Autoclaving (steam under pressure) is the most common and reliable method of sterilisation.",
    "Typical cycles: 121 °C for 15–20 minutes or 134 °C for 3–4 minutes. Indicator tape changes colour; biological indicators confirm spores were killed.",
    "Check packs are dry, intact and in date before use; a wet or torn pack is not sterile."),
  E("Chemical disinfectants include chlorine, alcohol, glutaraldehyde and chlorhexidine.",
    "**Chlorine** (bleach): 0.5% for blood spills and surfaces in outbreaks, 0.05% for some uses. **Alcohol 70%**: hands and small surfaces. **Glutaraldehyde**: high-level disinfection of endoscopes. **Chlorhexidine**: skin preparation and cord care."),
  E("Aseptic technique keeps germs out of sterile sites during procedures.",
    "Hand hygiene, a sterile field, sterile gloves and equipment, and a no-touch technique for key parts, e.g. when inserting catheters, dressing wounds and preparing IV drugs."),
  { type: "figure", name: "wasteColours", caption: "Segregate waste at the point where it is produced." },
  E("Healthcare waste must be separated, contained, labelled and disposed of safely.",
    "Infectious waste is incinerated or treated (autoclaved) before disposal; sharps go in puncture-proof boxes. Mixing waste exposes cleaners and the community to infection."),
  { type: "qa", items: [
    ["Which process kills spores?", "**Sterilisation**."],
    ["A urinary catheter is which Spaulding class?", "**Critical**: must be sterile."],
    ["What is a standard autoclave cycle?", "**121 °C for 15–20 minutes** (or 134 °C for 3–4 minutes)."],
    ["What concentration of chlorine is used for blood spills?", "**0.5%**."],
  ] },
]);

export const MB_OUTBREAKS_LESSON = L("outbreaks", "Outbreak diseases in Nigeria: Lassa, cholera, TB, HIV and hepatitis",
  "Key infectious diseases in Nigeria, how they spread and are prevented, viral haemorrhagic fever precautions, disease notification and the nurse's role in an outbreak. Drawn diagram and exam questions.", 14, [
  { type: "figure", name: "outbreakDiseases", caption: "Suspect, isolate, protect yourself, report." },
  E("Lassa fever is a viral haemorrhagic fever spread by contact with rat urine or droppings and by human body fluids.",
    "Early symptoms look like malaria (fever, weakness, sore throat), so many health workers have been infected. Late signs: bleeding, facial swelling, shock.",
    "Suspect it when fever does not respond to antimalarials; use full PPE and barrier nursing; report immediately; ribavirin works best when started early."),
  E("Cholera causes sudden profuse watery (rice-water) diarrhoea and vomiting that can kill within hours.",
    "Spread by contaminated water and food. Treatment is rapid rehydration (ORS, IV Ringer's lactate for severe cases); antibiotics (doxycycline) shorten illness. Prevention: safe water, sanitation, hand washing, oral cholera vaccine."),
  E("HIV is spread through sex, blood and from mother to child; it is not spread by casual contact.",
    "Treatment is lifelong antiretroviral therapy; an undetectable viral load means the virus is not passed on sexually (U = U). Prevention: condoms, PrEP, PEP, PMTCT, safe blood and sharps."),
  E("Hepatitis B is far more infectious than HIV by needlestick and is preventable by vaccine.",
    "Three doses for health workers; birth dose for every baby within 24 hours. Chronic infection can lead to cirrhosis and liver cancer."),
  E("TB control depends on finding cases early, treating them fully and protecting contacts.",
    "Screen anyone with a cough of 2 weeks or more, test with GeneXpert, treat with DOTS, trace contacts, and use airborne precautions."),
  E("Notifiable diseases must be reported quickly to the LGA Disease Surveillance and Notification Officer and the NCDC.",
    "These include Lassa fever, cholera, measles, meningitis, yellow fever, polio (acute flaccid paralysis), mpox and Ebola. Early reporting allows contact tracing, vaccination and outbreak control.",
    "Know your facility's reporting focal person and phone number."),
  { type: "qa", items: [
    ["How is Lassa fever spread?", "**Rat urine/droppings** and **human body fluids**."],
    ["What is the main treatment of cholera?", "**Rapid rehydration** (ORS, IV fluids)."],
    ["What does U = U mean in HIV?", "**Undetectable = Untransmittable**."],
    ["To whom are notifiable diseases reported?", "The **LGA DSNO** and **NCDC**."],
  ] },
]);

export const GEN_MICROBIOLOGY_MODULE = {
  id: "gen-microbiology",
  title: "Microbiology & Infection Control (GNS 124) Explained",
  icon: "🦠",
  featured: true,
  description: "Microbiology and infection control explained point by point with drawn diagrams: types of germs, the chain of infection and immunity, hand hygiene and PPE, isolation, sterilisation and waste, and outbreak diseases in Nigeria.",
  lessons: [MB_MICROBES_LESSON, MB_CHAIN_IMMUNITY_LESSON, MB_HAND_PPE_LESSON, MB_ISOLATION_LESSON, MB_STERILISATION_LESSON, MB_OUTBREAKS_LESSON],
};
