// Anatomy and physiology of the skin (2026 lecture), explained.
export const SKIN_LESSON = {
  id: "skin-anatomy-physiology-2026-explained",
  title: "Anatomy and physiology of the skin explained",
  summary: "Size of the skin, epidermis layers and cells, dermis, blood and nerve supply, protection, thermoregulation and sensation, and the ageing skin, with diagrams.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and why it matters in **burns, pressure ulcers and ICU skin care**." },
    { type: "key", items: [["Surface area", "≈ 2 m²"], ["Weight", "12 – 15% of body weight (4.5 – 5 kg)"], ["Epidermis", "< 0.1 mm (eyelids) to 1.5 mm (palms, soles)"], ["Dermis", "1 – 5 mm"], ["Epidermal turnover", "28 – 42 days"]] },

    { type: "h", text: "1 · The largest organ" },
    { type: "explain", line: "The skin and its appendages form the largest organ in the body: surface area about 2 m², 12–15% of body weight (4.5–5 kg in an adult). Palms, soles and fingerprints are thick skin; the rest is thin skin.", simple: "It covers and protects the whole body and receives information from the outside world (touch, pain, temperature)." },
    { type: "image", src: "/learning/skin-structure.jpg", caption: "Structure of the skin (from the lecture): epidermis, dermis with hair follicles, sweat and sebaceous glands, vessels and nerves, and the fatty hypodermis." },

    { type: "h", text: "2 · Epidermis" },
    { type: "explain", line: "The epidermis is a keratinised stratified squamous epithelium, mostly keratinocytes, and it is avascular.", simple: "The outer layer has **no blood vessels**: it is fed by diffusion from the dermis. That is why a superficial graze does not bleed, but a deeper cut does." },
    { type: "explain", line: "Thin skin has four layers; thick skin has five: stratum corneum, (lucidum, only in thick skin), granulosum, spinosum (prickle cell) and basale (germinativum).", simple: "From the surface down: **C**ome **L**et's **G**et **S**un **B**urned = Corneum, Lucidum, Granulosum, Spinosum, Basale." },
    { type: "image", src: "/learning/epidermis-layers.jpg", caption: "Layers of the epidermis (from the lecture). New cells form in the stratum basale and move up until they are shed from the stratum corneum." },
    { type: "table", head: ["Cell", "Share", "Job"], rows: [
      ["Keratinocytes", "~95%", "Form in the basale and rise to the surface in 28–42 days; make keratin and lipids (water barrier); help vitamin D production with UVB"],
      ["Melanocytes", "In the basale", "Make melanin: eumelanin (darker skin), pheomelanin (lighter skin); built-in sunscreen"],
      ["Langerhans cells", "Scattered", "Immune defence: antigen-presenting dendritic cells from bone marrow"],
      ["Merkel cells", "In the basale", "Mechanoreceptors for light touch"],
    ] },

    { type: "h", text: "3 · Dermis and supply" },
    { type: "explain", line: "The dermis is much thicker (1–5 mm), nourishes the epidermis, protects against injury and is important in wound healing. It contains sweat glands, hair follicles, muscles, nerves and vessels. Two layers: superficial papillary (loose connective tissue) and reticular (dense collagen).", simple: "**Collagen** in the dermis gives skin its strength. Burns that destroy the dermis (full thickness) cannot heal on their own and need grafting." },
    { type: "explain", line: "Blood supply: a superficial plexus near the epidermis and a deep plexus at the subcutaneous border. Lymphatics conserve plasma proteins and remove foreign material and bacteria.", simple: "The skin's small vessels are easily squeezed shut by pressure.", nurse: "Pressure over a bony point squeezes these small vessels shut. After about 2 hours tissue starts to die: that is a **pressure ulcer**. Turning every 2 hours restores the blood flow." },
    { type: "explain", line: "About 1 million nerve fibres: Pacinian corpuscles (pressure, vibration), Meissner's corpuscles (light touch, mostly fingertips); autonomic nerves to vessels, sweat glands and arrector pili muscles.", simple: "Goosebumps are the arrector pili muscles pulling the hairs upright." },

    { type: "h", text: "4 · Functions" },
    { type: "table", head: ["Function", "How"], rows: [
      ["Protection", "Barrier against injury, heat, harmful agents, loss of water and protein, UV; immune surveillance"],
      ["Thermoregulation", "Hot: vessels dilate, skin flushes, sweat evaporates (heat loss). Cold: vessels constrict (heat kept)"],
      ["Sensation", "Touch, pressure, pain and temperature receptors protect us and let us interact with the world"],
      ["Others", "Vitamin D synthesis, excretion (sweat), identity and appearance"],
    ] },
    { type: "explain", line: "Loss of skin means loss of all these functions.", simple: "When the skin is lost (big burns), these functions fail: the patient loses fluid and protein, gets cold and gets infected.", nurse: "That is why burn patients need large fluid volumes, a warm environment and strict asepsis." },

    { type: "h", text: "5 · The ageing skin" },
    { type: "explain", line: "Skin ageing results from chronological ageing, photo-ageing, hormonal deficiency and environmental factors. Fibroblasts and vessels decrease, causing laxity and wrinkles; melanocytes fall by 10–20% per decade after 30.", simple: "Intrinsic: genetics, dermis 20% thinner (paper-thin skin), fewer cells, less fat under the skin. Extrinsic: sun, smoking, pollution, diet." },
    { type: "warn", text: "**Elderly ICU patients** have thin, fragile skin with poor blood supply: they tear easily (skin tears from tape), develop pressure ulcers quickly and heal slowly. Use gentle tape removal, moisturisers, pressure-relieving mattresses and frequent turning." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Name the layers of the epidermis from the surface inwards.", "Stratum corneum, stratum lucidum (thick skin only), stratum granulosum, stratum spinosum (prickle cell layer), stratum basale (germinativum)."],
      ["List the cells of the epidermis and their functions.", "Keratinocytes (keratin, lipid water barrier, vitamin D), melanocytes (melanin, UV protection), Langerhans cells (immune defence, antigen presentation), Merkel cells (light touch)."],
      ["Describe the dermis.", "The thick inner layer (1–5 mm) of papillary (loose) and reticular (dense collagen) layers containing vessels, nerves, sweat glands, hair follicles and muscles; it nourishes the epidermis, protects and aids wound healing."],
      ["State three main functions of the skin and explain thermoregulation.", "Protection, thermoregulation and sensation. In heat, skin vessels dilate and sweat evaporates to lose heat; in cold, vessels constrict to conserve heat."],
      ["Mention four changes in the ageing skin.", "Thinner dermis (20%), fewer fibroblasts and less collagen (wrinkles, laxity), fewer melanocytes (paler, less UV protection), less subcutaneous fat, reduced blood supply and immunity."],
    ] },
  ],
};
