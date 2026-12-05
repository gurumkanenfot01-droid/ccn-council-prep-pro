// Chest injury and ICU management, explained from the JUTH surgery lecture (Dr A. Z. Sule).
export const CHEST_INJURY_LESSON = {
  id: "chest-injury-icu-lecture-explained",
  title: "Chest injury and ICU management explained",
  summary: "Blunt vs penetrating injury, the deadly dozen: six immediately and six potentially life-threatening injuries with diagnosis and treatment, and ICU care of chest injuries.",
  minutes: 20,
  blocks: [
    { type: "p", text: "Each part of the lecture is followed by **what it means in simple words** and **what the nurse does**. Chest injuries kill quickly, but most can be treated with simple measures done early." },
    { type: "key", items: [["Chest injuries", "25% of all injuries"], ["Managed without surgery", "≈ 80%"], ["Needle decompression", "2nd ICS, midclavicular line"], ["Chest drain", "5th ICS, anterior/mid-axillary line"], ["Thoracotomy", "> 1500 ml at once or > 200 ml/h for 3 h"]] },

    { type: "h", text: "1 · Overview" },
    { type: "explain", line: "Thoracic injury accounts for 25% of injuries and contributes to death in another 25%; most deaths are from haemorrhage. About 80% can be managed non-operatively with early resuscitation followed by diagnosis.", simple: "Most chest injuries need only **oxygen, pain relief, a chest drain and physiotherapy**, not major surgery." },
    { type: "table", head: ["Blunt (closed)", "Penetrating (open)"], rows: [
      ["Mostly road traffic accidents", "Bullets, knives, other sharp objects"],
      ["Often with head, abdomen and limb injuries, so higher mortality", "More obvious"],
      ["Damage may be hidden: potentially the most dangerous", "Sucking wound, internal organ damage, infection"],
    ] },
    { type: "explain", line: "Severity depends on the energy transferred and the tissues it is applied to. Use the ATLS principles; life-threatening injuries form the deadly dozen: six immediate (primary survey) and six potential (secondary survey).", simple: "**Primary survey (ABCDE)**: find and treat what kills in minutes. **Secondary survey**: head-to-toe search for what kills in hours." },

    { type: "h", text: "2 · Six immediately life-threatening injuries" },
    { type: "table", head: ["Injury", "Key signs", "Immediate treatment"], rows: [
      ["Airway obstruction", "Grunting, restlessness, unconscious, face/neck injury", "Clear secretions, jaw thrust (protects the neck), intubation with C-spine control"],
      ["Tension pneumothorax", "Panic, distress, tachycardia, **distended neck veins, trachea deviated away**, hyper-resonance, absent breath sounds", "**Needle decompression** 2nd ICS midclavicular, then chest drain 5th ICS"],
      ["Open pneumothorax (sucking wound > 3 cm)", "Air sucked in through the wound, hypoxia; no distended neck veins", "Sterile occlusive dressing (taped on 3 sides), chest drain, surgical closure"],
      ["Massive haemothorax", "**Shock with flat neck veins**, absent breath sounds, dull to percussion", "Treat shock (blood), chest drain; thoracotomy if > 1500 ml at once or > 200 ml/h for 3 h"],
      ["Flail chest", "≥ 3 adjacent ribs broken in 2+ places; **paradoxical movement**", "Oxygen, strong analgesia, physiotherapy; ventilation if respiratory failure"],
      ["Cardiac tamponade", "**Beck's triad:** raised JVP, low BP, muffled heart sounds", "Needle pericardiocentesis (temporary), then surgery"],
    ] },
    { type: "explain", line: "Tension pneumothorax: a one-way valve lets air into the pleural space but not out; the lung collapses, the mediastinum shifts and venous return falls. Causes: penetrating trauma, blunt trauma with air leak, positive pressure ventilation.", simple: "This is a **clinical** diagnosis: **do not wait for an X-ray**. A ventilated patient whose airway pressure rises and BP falls suddenly may have a tension pneumothorax." },
    { type: "tip", text: "**Neck veins tell you a lot in a shocked chest patient:** distended = tension pneumothorax or tamponade (blood cannot get into the heart); flat = massive haemothorax (blood loss)." },
    { type: "explain", line: "Flail chest: a segment of the chest wall loses bony continuity and moves inwards on inspiration. The underlying pulmonary contusion and pain cause the hypoxia.", simple: "Old practice was to ventilate everyone to splint the chest. Today: **oxygen, good analgesia (often epidural) and physiotherapy**; ventilate only for respiratory failure; surgical rib fixation for selected patients." },

    { type: "h", text: "3 · Six potentially life-threatening injuries" },
    { type: "table", head: ["Injury", "Clues", "Treatment"], rows: [
      ["Thoracic aortic disruption", "Fall from height or high-speed crash; unequal limb BPs; widened mediastinum on erect CXR; confirm by CT/aortography/TOE", "Keep systolic BP < 100 mmHg; stent graft or surgical repair"],
      ["Tracheobronchial injury", "Severe subcutaneous emphysema, haemoptysis, persistent air leak/tension pneumothorax; bronchoscopy", "Chest drain, intubate the unaffected bronchus, surgical repair"],
      ["Diaphragmatic injury", "Penetrating wound at or below the 5th ICS; bowel or stomach in the chest on X-ray", "Repair via the abdomen (acute) or chest (delayed)"],
      ["Pulmonary contusion", "Under a flail segment; hypoxia worsening over 24–48 h; blood in the ETT", "Oxygen, chest toilet, analgesia, physio; ventilation if severe; **avoid fluid overload**"],
      ["Oesophageal injury", "Painful swallowing, mediastinal air, effusion, fever within 24 h", "Surgical repair and drainage"],
      ["Blunt myocardial injury", "ECG changes or arrhythmias after chest trauma", "ECG monitoring for at least 24 h"],
    ] },

    { type: "h", text: "4 · ICU management" },
    { type: "explain", line: "Patients needing continued cardiopulmonary support or invasive monitoring go to the ICU: analgesia, physiotherapy, oxygen, ventilatory support, monitoring (BP, pulse, RR, SpO₂, CVP, ECG), fluids and blood, input/output, underwater seal drainage, tracheostomy where needed.", simple: "**Pain control is treatment**: a patient who cannot breathe deeply or cough because of rib pain will develop pneumonia." },
    { type: "list", items: [
      "**Chest drain care:** keep the bottle **below chest level**, check swinging (tidaling) and bubbling, record drainage hourly, never lift the bottle above the chest, clamp only on instruction; report > 200 ml/h of blood.",
      "**If the tube disconnects:** place the end under sterile water (or clamp briefly) and reconnect; **if the drain falls out:** cover with an occlusive dressing and call the doctor.",
      "**Positioning:** sit up; encourage deep breathing, coughing and incentive spirometry.",
      "**Ventilated patients:** watch airway pressures; a sudden rise with falling BP = think tension pneumothorax.",
      "**Monitor for:** surgical emphysema, haemoptysis, rising RR and falling SpO₂, transfusion reactions.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["List the six immediately life-threatening chest injuries.", "Airway obstruction, tension pneumothorax, open (sucking) pneumothorax, massive haemothorax, flail chest, cardiac tamponade."],
      ["How do you diagnose and treat tension pneumothorax?", "Clinically: distress, tachycardia, hypotension, distended neck veins, tracheal deviation away from the affected side, hyper-resonance and absent breath sounds. Immediate needle decompression in the 2nd ICS midclavicular line, followed by a chest drain in the 5th ICS anterior/mid-axillary line."],
      ["What are the indications for thoracotomy in massive haemothorax?", "Initial drainage of more than 1500 ml of blood, or continuing loss of more than 200 ml/hour for 3 hours."],
      ["Define flail chest and describe its management.", "Three or more adjacent ribs fractured in two or more places, giving a segment that moves paradoxically. Management: oxygen, adequate analgesia, physiotherapy; mechanical ventilation for respiratory failure; surgical stabilisation in selected patients."],
      ["State Beck's triad.", "Raised JVP (distended neck veins), hypotension and muffled heart sounds: cardiac tamponade."],
      ["List the six potentially life-threatening chest injuries.", "Thoracic aortic disruption, tracheobronchial injury, diaphragmatic injury, pulmonary contusion, oesophageal injury, blunt myocardial injury."],
      ["Mention five nursing responsibilities in caring for a patient with a chest drain.", "Keep the drainage bottle below chest level and upright; observe swinging and bubbling; measure and record drainage; maintain a closed sterile system and secure connections; encourage deep breathing and coughing; give analgesia; know what to do if disconnected or dislodged."],
    ] },
  ],
};
