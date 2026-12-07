// Nigerian institutions running an NMCN-accredited Post Basic Critical Care
// Nursing programme. Verified against the NMCN "Updated List of Approved
// Colleges of Nursing and Departments of Nursing" (@ December 2025) — every
// entry below is directly confirmed in that document, except University of
// Benin Teaching Hospital (UBTH) and Lagos University Teaching Hospital
// (LUTH), which aren't listed there but are included per direct confirmation
// that the programme is currently running there (LUTH in particular has a
// large real membership base in this app already).
// Ordered roughly by how many current members attend each school, so the
// schools people actually need are at the top of the tap list.
// "Other" is always available so no one is locked out.
// Each entry: the full name saved on the profile (unchanged, so existing
// members keep matching), a short code and city for the tap list, and other
// ways students type the name, used to group admin counts.
export const SCHOOL_DETAILS = [
  { name: "Jos University Teaching Hospital (JUTH), Jos", code: "JUTH", city: "Jos", aliases: ["juth", "jos university"] },
  { name: "University of Abuja Teaching Hospital (UATH), Gwagwalada", code: "UATH", city: "Gwagwalada, Abuja", aliases: ["uath", "gwagwalada", "university of abuja"] },
  { name: "Lagos University Teaching Hospital (LUTH), Lagos", code: "LUTH", city: "Lagos", aliases: ["luth", "lagos university"] },
  { name: "Alex Ekwueme Federal University Teaching Hospital (AEFUTHA), Abakaliki", code: "AEFUTHA", city: "Abakaliki", aliases: ["aefutha", "alex ekwueme", "fetha"] },
  { name: "Aminu Kano Teaching Hospital (AKTH), Kano", code: "AKTH", city: "Kano", aliases: ["akth", "aminu kano"] },
  { name: "University of Benin Teaching Hospital (UBTH), Benin City", code: "UBTH", city: "Benin City", aliases: ["ubth", "university of benin"] },
  { name: "University of Maiduguri Teaching Hospital (UMTH), Maiduguri", code: "UMTH", city: "Maiduguri", aliases: ["umth", "maiduguri"] },
  { name: "Federal Teaching Hospital, Gombe", code: "FTH", city: "Gombe", aliases: ["fth gombe", "federal teaching hospital gombe", "gombe"] },
];

export const CCN_SCHOOLS = [...SCHOOL_DETAILS.map(s => s.name), "Other"];

// Matches a typed school name to a listed school (e.g. "SCHOOL OF POSTBASIC
// LUTH" -> LUTH). Returns the listed full name, or null if nothing matches.
export function matchSchool(text) {
  const v = ` ${(text || "").toLowerCase().replace(/[^a-z0-9]+/g, " ").trim()} `;
  if (!v.trim()) return null;
  for (const s of SCHOOL_DETAILS) {
    if (s.name.toLowerCase() === (text || "").trim().toLowerCase()) return s.name;
    if (s.aliases.some(a => v.includes(` ${a} `))) return s.name;
  }
  return null;
}
