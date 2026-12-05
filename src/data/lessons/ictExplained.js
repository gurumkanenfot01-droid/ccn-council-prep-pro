// Information Communication Technology, Units 1 & 2, explained line by line from the course notes.
export const ICT_LESSON = {
  id: "ict-units-1-2-explained",
  title: "ICT Units 1 & 2: computers and networks explained",
  summary: "Data, characteristics and classification of computers, hardware and software, RAM vs ROM, binary, programming languages and computer networks, in simple words.",
  minutes: 22,
  blocks: [
    { type: "p", text: "Each line from your ICT notes is followed by **what it means in simple words**, with hospital examples. The comparison tables (RAM vs ROM, low vs high level, LAN/MAN/WAN, peer-to-peer vs client-server) are the favourite exam questions." },
    { type: "key", items: [["Bit", "one binary digit: 0 or 1"], ["Nibble", "4 bits"], ["Byte", "8 bits"], ["Computer system", "hardware + software + liveware"], ["Network elements", "message, sender, receiver, medium, protocol"]] },

    { type: "h", text: "1 · Data and the computer" },
    { type: "explain", line: "Data is the value of the different characteristics (attributes) of an entity.", simple: "An **entity** is anything we collect data about: a patient, a student, a ward. An **attribute** is one property of it: name, age, registration number. The **data** is the actual value, e.g. \"Musa\", \"23 years\".\n💡 In a hospital: entity = patient; attributes = name, hospital number, blood group; data = \"Amina\", \"JUTH/0291\", \"O+\"." },
    { type: "explain", line: "A computer is an electronic device that accepts data, processes it, stores it and gives out information.", simple: "Four jobs: **input → process → store → output**. Raw data goes in; useful information comes out. Example: you type vital signs (data) and the system draws a trend chart (information)." },
    { type: "explain", line: "Characteristics: speed, portability, storage, accuracy, efficiency, versatility, diligence, reliability.", simple: "• **Speed** – millions of calculations per second.\n• **Accuracy** – errors are usually human (\"garbage in, garbage out\").\n• **Storage** – huge amounts of records in a small space.\n• **Diligence** – does the same task again and again without tiring.\n• **Versatility** – used for many jobs: records, ECG, CT scans, teaching.\n• **Reliability** – gives the same result every time." },

    { type: "h", text: "2 · Classification of computers" },
    { type: "table", head: ["By", "Types", "Hospital example"], rows: [
      ["Function (kind of data)", "Digital (discrete numbers), analog (continuous measurement), hybrid (both)", "Digital: PC, phone · Analog: mercury thermometer, sphygmomanometer · Hybrid: ultrasound machine"],
      ["Purpose", "Special purpose (one task), general purpose (many tasks)", "Special: BP machine, ATM · General: laptop"],
      ["Size", "Micro, mini, mainframe, super", "Micro: laptop · Mini: server running the hospital EMR · Mainframe: bank · Super: weather, NASA"],
      ["Generation", "1st to 5th", "See below"],
    ] },
    { type: "explain", line: "Hybrid computers combine the counting ability of a digital computer with the measuring ability of an analog computer.", simple: "An ultrasound machine **measures** sound waves (analog) and turns them into a **digital** picture on the screen. ICU monitors work the same way." },
    { type: "table", head: ["Generation", "Years", "Technology", "Key feature"], rows: [
      ["1st", "1940s–50s", "Vacuum tubes, punched cards", "Huge, hot, slow, high power"],
      ["2nd", "1950s–60s", "Transistors", "Smaller, still slow"],
      ["3rd", "1960s–70s", "Integrated circuits", "Faster, less power, smaller"],
      ["4th", "1970s–80s", "Microprocessor", "Personal computers, easy to use"],
      ["5th", "1980s–now", "Microprocessor, embedded systems, AI", "Fastest, smallest, most accurate"],
    ] },
    { type: "tip", text: "**Memory aid:** \"Very Tired Itchy Monkeys Eat\" = Vacuum tubes, Transistors, Integrated circuits, Microprocessor, Embedded/AI." },

    { type: "h", text: "3 · Components of a computer system" },
    { type: "explain", line: "A computer system has three components: hardware, software and liveware (humanware).", simple: "**Hardware** = the parts you can touch. **Software** = the instructions. **Liveware** = the human user who gives the commands. Without any one of them, the system does not work." },
    { type: "figure", name: "computerParts", caption: "Data flows from input devices to the CPU and out through output devices. Storage keeps it." },
    { type: "explain", line: "Input devices convert data from a human form into a form the computer understands.", simple: "Keyboard, mouse, scanner, microphone, camera, barcode reader (e.g. scanning a patient's wristband), light pen, joystick, OCR." },
    { type: "explain", line: "The CPU is made up of the Arithmetic and Logic Unit (ALU) and the Control Unit.", simple: "The CPU is the **brain**. The **ALU** does sums and comparisons (is the BP above 140?). The **Control Unit** is the traffic warden that directs data around the computer." },
    { type: "explain", line: "Output devices convert information into a form humans understand.", simple: "Monitor (VDU), printer, speaker, projector, plotter, Braille embosser (for the blind)." },

    { type: "h", text: "4 · Memory: RAM vs ROM" },
    { type: "table", head: ["RAM", "ROM"], rows: [
      ["Random Access Memory", "Read Only Memory"],
      ["Volatile: data lost when power goes off", "Non-volatile: keeps data without power"],
      ["Working memory: holds what you are doing now", "Holds start-up (boot) instructions"],
      ["Can be read and written", "Can only be read; very hard to write"],
      ["Temporary storage", "Permanent storage"],
      ["Large", "Small"],
    ] },
    { type: "explain", line: "Secondary (auxiliary) memory cannot be accessed directly by the CPU; data must first be loaded into primary memory.", simple: "Think of RAM as the **desk** you work on and the hard disk as the **filing cabinet**. You take a file from the cabinet and put it on the desk to work on it. Examples: hard disk, flash drive, magnetic tape, DVD." },
    { type: "warn", text: "Because RAM is volatile, **save your work often**. A power cut erases anything that was only in RAM, e.g. an unsaved nursing report." },

    { type: "h", text: "5 · Binary: the computer's language" },
    { type: "explain", line: "Computers only understand binary (base 2): 0 and 1. Humans use decimal (base 10): 0–9.", simple: "Inside the computer every switch is either **off (0)** or **on (1)**. Every letter, picture and number is stored as a pattern of 0s and 1s." },
    { type: "explain", line: "Converting decimal to binary: divide by 2 repeatedly and write the remainders from bottom to top.", simple: "Example: **13** → 13 ÷ 2 = 6 r **1**; 6 ÷ 2 = 3 r **0**; 3 ÷ 2 = 1 r **1**; 1 ÷ 2 = 0 r **1**. Read upwards: **1101**.\nCheck: 8 + 4 + 0 + 1 = 13 ✓" },
    { type: "tip", text: "**Bit** = 1 binary digit (smallest unit). **Nibble** = 4 bits (e.g. 1010). **Byte** = 8 bits (enough for one letter)." },

    { type: "h", text: "6 · Programs and programming languages" },
    { type: "explain", line: "A program is a set of instructions that the computer follows to solve a problem. It is like a recipe.", simple: "The **ingredients** are the variables (the data) and the **directions** are the statements. Without programs a computer is useless." },
    { type: "table", head: ["", "Machine language", "Assembly language", "High-level language"], rows: [
      ["Level", "Low", "Low", "High"],
      ["Looks like", "0s and 1s", "Short codes (mov, add)", "English words (print, if)"],
      ["Translator", "None needed", "Assembler", "Compiler or interpreter"],
      ["Speed", "Fastest", "Fast", "Slower (must be translated)"],
      ["Ease of writing", "Hardest", "Moderate", "Easiest"],
      ["Examples", "0000 0100", "mov A1, #061h", "C, C++, Java, Python, BASIC, COBOL, PHP"],
    ] },

    { type: "h", text: "7 · Software" },
    { type: "explain", line: "System software manages the computer's resources: operating system, utilities, firmware and translators.", simple: "• **Operating system** – the manager between you and the hardware (Windows, Android, macOS).\n• **Utilities** – maintenance tools (antivirus, drivers, disk defragmenter).\n• **Firmware** – software built into a device by the maker that cannot easily be deleted (a smartwatch, an infusion pump).\n• **Translators** – compilers, interpreters, assemblers." },
    { type: "explain", line: "Application software solves specific user problems.", simple: "• **Spreadsheets** (Excel, Google Sheets) – fluid-balance charts, calculations, budgets.\n• **Word processors** (Word, Google Docs) – reports, care plans.\n• **Databases** (Access, FileMaker) – linked records such as patients and their admissions.\n• **Graphics** (Photoshop, CorelDRAW) – posters and health-education materials.\n• **EMRs** (OpenEMR, Health in a Box) – the patient's digital chart." },
    { type: "explain", line: "Electronic Medical Records are digital versions of a patient's chart: diagnoses, medications, lab results, immunisations.", simple: "Benefits: legible records, fewer medication errors, results available anywhere in the hospital, easier audit and research.", nurse: "Log out after use, never share your password, and document in real time: an EMR entry is a legal record, just like a paper chart." },

    { type: "h", text: "8 · Computer networks" },
    { type: "explain", line: "A network is two or more computers (nodes) connected through a medium to share resources.", simple: "Resources shared: **hardware** (one printer for the whole ward), **software**, **data** and **services**. When the lab enters a result and it appears on the ICU computer, that is a network." },
    { type: "explain", line: "Advantages: cost saving, better communication, increased productivity, efficiency, data redundancy, easy setup.", simple: "**Data redundancy** here is a good thing: the same data is stored in more than one place, so if one copy is lost or damaged the records survive." },
    { type: "explain", line: "Five elements: message, sender, receiver, transmission medium and protocol.", simple: "• **Message** – the data sent (a lab result).\n• **Sender (source)** – the device sending it.\n• **Receiver (sink)** – the device getting it.\n• **Medium** – the path: cable (Ethernet, fibre optic) or wireless (Wi-Fi, Bluetooth, infrared).\n• **Protocol** – the rules both sides agree on (TCP/IP). Without it, two devices are like an Igbo speaker and a Berom speaker who cannot understand each other." },
    { type: "table", head: ["Type", "Covers", "Example"], rows: [
      ["LAN – Local Area Network", "A room, a building, a school", "Hospital ward computers"],
      ["MAN – Metropolitan Area Network", "A city", "Hospitals across Jos linked together"],
      ["WAN – Wide Area Network", "Beyond a city, countries", "The Internet (the largest WAN)"],
    ] },
    { type: "table", head: ["Peer-to-peer (P2P)", "Client-server"], rows: [
      ["All computers equal; no one in charge", "Central server provides; clients request"],
      ["Cheap and easy to set up", "Expensive; needs experts"],
      ["Little security", "Central security and backups"],
      ["Homes, small offices", "Hospitals, banks, the Internet, email"],
      ["One computer failing affects only itself", "Server down = whole network down (single point of failure)"],
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define a computer and list five characteristics.", "An electronic device that accepts data, processes it, stores it and gives out information. Characteristics: speed, accuracy, storage, diligence, versatility, reliability, efficiency, portability."],
      ["Classify computers by function with one example each.", "Digital (PC, smartphone), analog (thermometer, sphygmomanometer, speedometer), hybrid (ultrasound machine)."],
      ["State four differences between RAM and ROM.", "RAM is volatile, read-write, temporary and large (working memory); ROM is non-volatile, read-only, permanent and small (boot instructions)."],
      ["Convert 25 to binary.", "25 ÷ 2 = 12 r1; 12 ÷ 2 = 6 r0; 6 ÷ 2 = 3 r0; 3 ÷ 2 = 1 r1; 1 ÷ 2 = 0 r1 → 11001 (16 + 8 + 1 = 25)."],
      ["Differentiate system software from application software with examples.", "System software manages the computer and its resources (operating system, utilities, firmware, translators). Application software performs specific user tasks (Word, Excel, Access, Photoshop, EMR)."],
      ["Name the five elements of a computer network.", "Message, sender (source), receiver (sink), transmission medium and protocol."],
      ["Differentiate LAN, MAN and WAN.", "LAN covers a small area such as a building; MAN covers a city; WAN covers a very wide area beyond a city, e.g. the Internet."],
      ["Give two advantages and two disadvantages of a client-server network.", "Advantages: central administration, security and backup; scalable. Disadvantages: single point of failure; expensive to set up and maintain; the server can become a bottleneck."],
      ["Mention three uses of computers in the ICU.", "Electronic medical records, patient monitoring (ECG, ventilators), lab and radiology results, drug calculation and infusion pumps, teaching and research."],
    ] },
  ],
};
