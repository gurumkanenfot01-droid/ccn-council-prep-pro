// Perioperative Nursing Illustrated II: lessons explained point by point.
// Figures are drawn in src/data/po2Figures.jsx (painLadder is shared).

const K = "📖 KEY POINT";
const E = (line, simple, nurse) => ({ type: "explain", label: K, line, simple, ...(nurse ? { nurse } : {}) });
const L = (id, title, summary, minutes, blocks) => ({ id: "periop-ill2-" + id, title, summary, minutes, blocks });

export const PO2_STERIL = L("sterilisation", "Sterilisation and disinfection",
  "Cleaning, disinfection and sterilisation, the Spaulding classification, steam sterilisation cycles, sterility indicators and storage of sterile packs. Drawn diagrams and exam questions.", 12, [
  E("Cleaning removes dirt and organic material; disinfection kills most microorganisms; sterilisation kills all microorganisms including bacterial spores.",
    "Cleaning always comes first, because blood and tissue protect organisms from steam and chemicals."),
  { type: "figure", name: "spaulding", caption: "The level of decontamination depends on what the item touches." },
  { type: "figure", name: "sterilMethods", caption: "Boiling is disinfection, not sterilisation." },
  { type: "figure", name: "autoclave", caption: "Steam under pressure is the most reliable and cheapest method." },
  E("Sterile packs are stored on clean, dry shelves away from the floor, ceiling and outer walls.",
    "A pack that is wet, torn, dropped or with a broken seal is not sterile. Rotate stock: first in, first out.",
    "Check the indicator, the date, and that the pack is dry and intact before opening it onto the sterile field."),
  { type: "qa", items: [
    ["What does sterilisation kill that disinfection may not?", "**Bacterial spores**."],
    ["What is the holding time at 134 °C in a steam autoclave?", "About **3 minutes**."],
    ["Which test proves that sterilisation actually worked?", "The **biological (spore) indicator**."],
    ["Which Spaulding class are surgical instruments?", "**Critical**: they must be sterile."],
  ] },
]);

export const PO2_INSTRUMENTS = L("instruments-sutures", "Surgical instruments, sutures and needles",
  "Instrument groups and examples, care of instruments, absorbable vs non-absorbable sutures, suture sizes, needle types and when sutures are removed. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "instrumentGroups", caption: "Group instruments by what they do to learn them quickly." },
  E("Instruments are handed to the surgeon firmly into the palm, handle first, in the position they will be used.",
    "Pass the scalpel in a kidney dish or neutral zone, never hand to hand, to avoid sharps injuries."),
  { type: "figure", name: "sutures", caption: "Choose the suture by how long the tissue needs support." },
  E("Suture size is given in zeros: the more zeros, the finer the thread.",
    "For example 6-0 is very fine (face, vessels) while 1 or 0 is thick (abdominal wall closure). Monofilament sutures pass through tissue smoothly and carry less infection risk; braided ones are easier to tie."),
  E("Needles are either round-bodied or cutting.",
    "**Round-bodied** needles separate tissue without cutting: bowel, vessels, muscle. **Cutting** needles have sharp edges for tough tissue: skin, tendon. **Blunt** needles are used for liver and to reduce needle-stick injury."),
  E("Skin sutures are removed at different times depending on blood supply.",
    "Face and neck 3–5 days; scalp 7–10 days; abdomen 7–10 days; limbs and back 10–14 days. Remove alternate sutures first if the wound is under tension."),
  { type: "qa", items: [
    ["Which suture is finer: 2-0 or 5-0?", "**5-0** (more zeros, finer)."],
    ["Which needle is used for bowel?", "A **round-bodied** needle."],
    ["Give an example of an absorbable suture.", "**Polyglactin (Vicryl)**, PDS or catgut."],
    ["How is a scalpel passed safely?", "In a **kidney dish or neutral zone**, not hand to hand."],
  ] },
]);

export const PO2_WOUNDS = L("wounds-drains", "Wound healing, haemostasis and drains",
  "Phases of wound healing, primary, secondary and tertiary intention, factors that delay healing, methods of haemostasis and care of surgical drains. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "woundHealing", caption: "Healing moves through four overlapping phases." },
  E("Wounds heal by primary, secondary or tertiary (delayed primary) intention.",
    "**Primary:** clean surgical wound with edges brought together; small scar. **Secondary:** wound left open to fill from the base with granulation tissue (abscess, pressure ulcer). **Tertiary:** wound left open for a few days because of contamination, then closed."),
  E("Factors that delay healing include infection, poor blood supply, smoking, diabetes, malnutrition (low protein, vitamin C, zinc), steroids, obesity, old age and tension on the wound.",
    "Good nutrition, glucose control and stopping smoking all improve healing."),
  E("Haemostasis during surgery stops bleeding.",
    "**Mechanical:** pressure, artery forceps, ligatures, clips, tourniquet. **Thermal:** diathermy. **Chemical/topical:** adrenaline, oxidised cellulose (Surgicel), gelatin sponge, bone wax, tranexamic acid."),
  { type: "figure", name: "drains", caption: "Record what comes out of every drain." },
  { type: "qa", items: [
    ["How does an abscess cavity heal after drainage?", "By **secondary intention**."],
    ["Name a vitamin needed for collagen formation.", "**Vitamin C**."],
    ["Which topical agent is used to stop bleeding from bone?", "**Bone wax**."],
    ["Where is a chest drain bottle kept?", "**Below the level of the chest**."],
  ] },
]);

export const PO2_PREOP = L("preop-consent", "Pre-operative preparation and consent",
  "Informed consent, the pre-operative checklist, fasting, skin preparation, bowel and bladder preparation, medicines, marking the site and handover to theatre. Exam questions.", 10, [
  E("Informed consent must be given voluntarily by a person with capacity who understands the procedure, benefits, risks and alternatives.",
    "The surgeon performing the procedure (or a trained delegate) explains and obtains consent. A nurse may witness the signature. For a child, a parent or guardian consents; in a life-threatening emergency, treatment may be given in the patient's best interest."),
  E("Pre-operative checks protect the patient from avoidable errors.",
    "Identity band, consent form, site marked, fasting time, allergies, removal of jewellery, make-up, nail polish, dentures and prostheses, recent observations, blood results and crossmatch, pregnancy test, premedication given, bladder emptied."),
  E("Skin preparation reduces infection: the patient showers with soap and hair is removed only if needed, with clippers on the day of surgery.",
    "Shaving with a razor causes tiny cuts that raise the infection rate."),
  E("Some patients need special preparation.",
    "Bowel preparation for some colorectal surgery; a urinary catheter for long or pelvic surgery; a nasogastric tube for bowel obstruction; stockings and anticoagulants to prevent DVT; diabetes plans; stopping anticoagulants as advised."),
  { type: "qa", items: [
    ["Who is responsible for obtaining informed consent?", "The **surgeon** doing the procedure (or trained delegate)."],
    ["What is the role of the nurse in consent?", "**Witnessing** the signature and checking understanding."],
    ["How should hair be removed before surgery?", "With **clippers on the day of surgery**, only if needed."],
    ["Why is nail polish removed?", "So that the **pulse oximeter** reads correctly and colour can be seen."],
  ] },
]);

export const PO2_POSTOP = L("postop-complications", "Post-operative complications",
  "When complications happen, haemorrhage types, chest complications, DVT and PE, urinary retention, paralytic ileus, wound infection and dehiscence. Drawn diagram and exam questions.", 13, [
  { type: "figure", name: "postopComplications", caption: "Knowing the timing helps you look for the right problem." },
  E("Haemorrhage is described by when it happens.",
    "**Primary:** during surgery. **Reactionary:** within 24 hours, as BP rises and a ligature slips or a clot moves. **Secondary:** 7–14 days later, usually from infection eroding a vessel."),
  E("Atelectasis (collapse of small airways) is the commonest early lung complication, often causing fever in the first 1–2 days.",
    "Prevent with good pain relief, deep breathing and coughing exercises, incentive spirometry, sitting up and early mobilisation."),
  E("Deep vein thrombosis can lead to a pulmonary embolism.",
    "DVT: calf pain, swelling, warmth. PE: sudden breathlessness, chest pain, fast heart rate, low oxygen, collapse. Prevent with early mobilisation, hydration, stockings, intermittent pneumatic compression and low-molecular-weight heparin."),
  E("Paralytic ileus is a temporary stop of bowel movement after surgery.",
    "Signs: abdominal distension, vomiting, absent bowel sounds, no flatus. Care: nil by mouth, nasogastric tube on free drainage, IV fluids and electrolyte correction (especially potassium) until bowel sounds and flatus return."),
  E("Wound dehiscence is the separation of the wound edges, usually around days 5–10.",
    "A pink serous discharge often comes first. If the bowel comes out (evisceration), lay the patient flat with knees bent, cover with sterile saline-soaked dressings, do not push the bowel back, keep nil by mouth and call the surgeon urgently."),
  { type: "qa", items: [
    ["When does reactionary haemorrhage occur?", "Within **24 hours** of surgery."],
    ["What is the commonest cause of fever on day 1 after surgery?", "**Atelectasis**."],
    ["What is the first sign that often warns of wound dehiscence?", "A **pink serous discharge**."],
    ["What should be done if bowel comes through the wound?", "Cover with **sterile saline-soaked dressings**; do not push it back."],
  ] },
]);

export const PO2_SSI_PAIN = L("ssi-pain", "Preventing surgical site infection and managing pain",
  "The SSI prevention bundle, signs of wound infection, wound classes, post-operative pain assessment, multimodal analgesia, PCA and epidural safety. Drawn diagrams and exam questions.", 12, [
  { type: "figure", name: "ssiBundle", caption: "Each step lowers the infection rate; together they work best." },
  E("Wounds are classified by contamination: clean, clean-contaminated, contaminated and dirty.",
    "**Clean:** no hollow organ opened (hernia repair). **Clean-contaminated:** a hollow organ opened under control (cholecystectomy). **Contaminated:** spillage or fresh trauma. **Dirty:** pus or perforation already present. Infection risk rises with each class."),
  E("Signs of surgical site infection usually appear 3–7 days after surgery.",
    "Redness, swelling, heat, increasing pain, pus or offensive discharge, wound opening and fever. Take a swab, inform the surgeon and treat as prescribed."),
  { type: "figure", name: "painLadder", caption: "The ladder also guides stepping down as pain improves." },
  E("Multimodal analgesia combines drugs that work in different ways, so each can be given at a lower dose.",
    "For example regular paracetamol, an NSAID if safe, local anaesthetic wound infiltration or nerve block, and an opioid for breakthrough. Assess pain with a scale (0–10) at rest and on movement, together with sedation and breathing."),
  E("Patient-controlled analgesia (PCA) lets the patient press a button for a small opioid dose, with a lockout time to prevent overdose.",
    "Only the patient presses the button. Monitor respiratory rate, sedation score and oxygen saturation; keep naloxone available. With an epidural, monitor BP, block height, leg movement and the insertion site."),
  { type: "qa", items: [
    ["What class of wound is an appendicectomy for a perforated appendix?", "**Dirty**."],
    ["When are signs of SSI usually seen?", "About **3–7 days** after surgery."],
    ["Who should press the PCA button?", "**Only the patient**."],
    ["What drug reverses opioid over-sedation?", "**Naloxone**."],
  ] },
]);

export const PERIOP_ILLUSTRATED2_MODULE = {
  id: "periop-illustrated-2",
  title: "Perioperative Nursing Illustrated II: Explained Point by Point",
  icon: "🧰",
  featured: true,
  description: "More perioperative nursing explained point by point with drawn diagrams: sterilisation, instruments and sutures, wound healing and drains, pre-operative preparation and consent, post-operative complications, infection prevention and pain management.",
  lessons: [PO2_STERIL, PO2_INSTRUMENTS, PO2_WOUNDS, PO2_PREOP, PO2_POSTOP, PO2_SSI_PAIN],
};
