// Nephrectomy and renal transplant: CCU management, explained from the JUTH renal unit lectures (2026).
export const RENAL_TX_LESSON = {
  id: "nephrectomy-renal-transplant-ccu-explained",
  title: "Nephrectomy and renal transplant: CCU management explained",
  summary: "Indications and procedure for nephrectomy and its CCU care; types, indications and contraindications of renal transplant, work-up, surgery, post-op care, immunosuppressants, complications, delayed graft function, rejection and survival.",
  minutes: 18,
  blocks: [
    { type: "p", text: "This combines the two renal unit lectures. Each line is followed by **what it means in simple words** and **what the nurse does**." },
    { type: "key", items: [["Vital signs", "½-hourly for 24 h"], ["Urine", "hourly"], ["Weight", "daily"], ["Transplant listing", "GFR < 20 ml/min"], ["Catheter out", "day 3; ureteric stent out at 6 weeks"]] },

    { type: "h", text: "1 · Nephrectomy" },
    { type: "explain", line: "Nephrectomy is surgical removal of one or both kidneys. First performed by Gustav Simon in 1869, who showed one healthy kidney is enough.", simple: "One kidney can do the work of two, which is why people can safely donate a kidney." },
    { type: "list", items: [
      "**Renal cell carcinoma** (increasingly partial nephrectomy).",
      "**Non-functioning kidney** (which may cause high blood pressure or infection).",
      "**Painful, swollen small kidney** pressing on nerves.",
      "**Living donor transplantation.**",
      "**Nephro-ureterectomy** (kidney + whole ureter + bladder cuff) for urothelial cancer.",
      "**Trauma** (shattered kidney: see urological trauma lesson).",
    ] },
    { type: "explain", line: "Under general anaesthesia, open (flank or midline incision) or laparoscopic (3–4 small cuts; kidney bagged and removed through an enlarged incision; single-port through the umbilicus). Alternatives: renal embolisation (poor surgical candidates) or partial nephrectomy.", simple: "Laparoscopic surgery means less pain, faster recovery and a shorter stay." },
    { type: "explain", line: "CCU care: CXR, FBC, electrolytes/urea/creatinine, eGFR; vital signs ½-hourly for 24 h; hourly urine; daily weight; analgesia; IV fluids; careful fluid and electrolyte monitoring. Stay 2–7 days.", simple: "The remaining kidney may not take over all function at once.", nurse: "Report urine below 0.5 ml/kg/h, rising creatinine or potassium; watch the wound and drain for bleeding; encourage deep breathing (flank incisions are painful and limit breathing)." },
    { type: "explain", line: "Complications (15–25% after partial nephrectomy): bleeding, infection, urinary leak.", simple: "A urine leak shows as clear fluid from the drain or wound, or a collection on ultrasound." },

    { type: "h", text: "2 · Renal transplantation" },
    { type: "explain", line: "A form of renal replacement therapy, more complete than dialysis: a kidney from a donor is transplanted into a recipient.", simple: "Dialysis only cleans the blood; a working transplant also restores hormones (erythropoietin, vitamin D), acid-base, BP control and drug excretion: a **near-normal life**." },
    { type: "table", head: ["Donor type", "Notes"], rows: [
      ["Living related", "Best results, especially identical twins"],
      ["Living non-related", "Emotionally motivated (spouse, friend)"],
      ["Deceased (formerly \"cadaveric\")", "Donation after brain death (DBD) or after cardiac death (DCD)"],
    ] },
    { type: "explain", line: "Indications: all patients with end-stage renal disease and advanced CKD; listed when GFR < 20 ml/min; best outcomes when done before or soon after starting dialysis (pre-emptive). No fixed age limit. Transplant is a treatment, not a cure.", simple: "The earlier a patient is assessed, the better: transplanting before dialysis starts gives the best results." },
    { type: "table", head: ["Absolute contraindications", "Relative contraindications"], rows: [
      ["Active cancer, active infection (UTI, TB), irreversible heart, lung or liver failure, active systemic disease (SLE, SCD, Wegener's), limited life expectancy, unstable psychiatric/psychosocial state or major non-compliance", "HIV, hepatitis B or C, morbid obesity, atherosclerosis, heart disease, uncontrolled hypertension, smoking, unresolved psychosocial issues"],
    ] },
    { type: "explain", line: "Work-up (donor and recipient): history and examination, psychosocial evaluation, blood group compatibility, FBC, ESR, U/E/Cr, glucose, creatinine clearance, LFT, lipids, VDRL, hepatitis B and C, HIV, CMV, urinalysis and culture, CXR, ECG, abdominal ultrasound; donor also IVU and renal angiogram/CT. Histocompatibility: ABO, HLA (MHC), panel reactive antibodies, cross-match.", simple: "A **positive cross-match** means the recipient already has antibodies against the donor: transplanting would cause immediate (hyperacute) rejection." },
    { type: "explain", line: "Surgery takes 2–3 hours; the kidney is placed in the right iliac fossa near the bladder; a ureteric stent is removed at 6 weeks and the Foley catheter on day 3.", simple: "The old kidneys are usually **left in place**; the new kidney sits low in the front of the abdomen where it can be felt and biopsied." },

    { type: "h", text: "3 · Post-operative CCU care" },
    { type: "table", head: ["", "Donor", "Recipient"], rows: [
      ["Monitoring", "Vital signs ½-hourly 24 h, hourly urine, daily weight", "Same"],
      ["Tests", "CXR, FBC, U/E/Cr, creatinine clearance", "FBC, U/E/Cr, glucose 12-hourly then daily, cyclosporine levels"],
      ["Follow-up", "", "3×/week month 1, 2×/week month 2, weekly month 3, then monthly"],
    ] },
    { type: "explain", line: "Medications: immunosuppression (cyclosporine, azathioprine, prednisolone), Paludrine, omeprazole, Septrin, aspirin, antifungals, antihypertensives, aciclovir.", simple: "The extra drugs prevent the infections that immunosuppressed patients get: **Septrin** (PCP pneumonia), **aciclovir** (herpes/CMV), **antifungals** (thrush), **Paludrine** (malaria).", nurse: "Give immunosuppressants **exactly on time**; strict asepsis and hand hygiene; watch for infection (fever may be subtle); measure urine hourly; teach the patient lifelong adherence." },
    { type: "table", head: ["Immunosuppressant class", "Examples"], rows: [
      ["Steroids", "Prednisolone, methylprednisolone"],
      ["Calcineurin inhibitors", "Cyclosporine, tacrolimus (monitor levels; nephrotoxic)"],
      ["mTOR inhibitors", "Sirolimus"],
      ["Anti-lymphocyte antibodies", "Thymoglobulin"],
      ["Antiproliferatives", "Azathioprine, mycophenolate mofetil"],
      ["Anti-IL-2 receptor antibodies", "Basiliximab, daclizumab"],
    ] },
    { type: "table", head: ["Donor complications", "Recipient complications"], rows: [
      ["Pneumothorax, anaemia, wound pain/numbness, haemorrhage, paralytic ileus", "Hypertension, diabetes (steroids/tacrolimus), acute rejection, acute tubular necrosis, CMV, UTI, pneumonia, sepsis, pulmonary oedema, heart failure, MI, polycythaemia, acne, gastroenteritis, chronic allograft nephropathy"],
    ] },

    { type: "h", text: "4 · Delayed graft function and rejection" },
    { type: "explain", line: "Delayed graft function (needing dialysis in the first week) occurs in 25% of deceased and 5% of living donor kidneys. Risks: older donor, long ischaemia time, high PRA, diabetic ESRD, HLA mismatch, ischaemia-reperfusion injury. Causes: ATN, antibody-mediated rejection, cortical necrosis, endothelial damage, calcineurin inhibitor toxicity.", simple: "A kidney that has been without blood for a long time is \"stunned\" and may take days to start working." },
    { type: "table", head: ["Rejection", "Timing", "Mechanism"], rows: [
      ["Hyperacute", "Minutes to hours", "Pre-formed antibodies, complement; rare with negative cross-match"],
      ["Accelerated acute", "1–4 days", "Prior sensitisation; cellular and antibody"],
      ["Acute", "Days to weeks", "90% cellular (T cells), cytokines (TNF-α, IL-1, IL-2)"],
      ["Chronic", "Months to years", "Immune and non-immune: drug toxicity, ischaemia, repeated acute rejection"],
    ] },
    { type: "warn", text: "**Signs of acute rejection:** falling urine output, rising creatinine, fever, tenderness or swelling over the graft, weight gain and rising BP. Report at once: early treatment (high-dose steroids) can save the kidney." },
    { type: "table", head: ["5-year survival", "%"], rows: [
      ["Living related donor transplant", "≈ 90%"],
      ["Deceased donor transplant", "≈ 79%"],
      ["Dialysis", "≈ 28%"],
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define nephrectomy and list four indications.", "Surgical removal of one or both kidneys. Indications: renal cell carcinoma, non-functioning kidney, painful small kidney, living donor transplantation, urothelial cancer (nephro-ureterectomy), severe trauma."],
      ["Outline the CCU care after nephrectomy.", "Vital signs ½-hourly for 24 h, hourly urine, daily weight, analgesia, IV fluids, fluid and electrolyte monitoring, U/E/Cr and eGFR, watch for bleeding, infection and urine leak, chest physiotherapy."],
      ["Name the types of renal transplant donors.", "Living related, living non-related, deceased donors (donation after brain death or after cardiac death)."],
      ["List five absolute contraindications to renal transplantation.", "Active malignancy, active uncontrolled infection (UTI, TB), irreversible heart, lung or liver failure, active systemic disease (SLE, sickle cell disease), limited life expectancy, unstable psychosocial condition/non-compliance."],
      ["State the benefits of renal transplantation over dialysis.", "Better quality and length of life; restores waste removal, fluid, electrolyte and acid-base balance, erythropoietin and vitamin D production, drug excretion and BP control."],
      ["Classify transplant rejection.", "Hyperacute (minutes–hours, pre-formed antibodies), accelerated acute (1–4 days, prior sensitisation), acute (days–weeks, mainly cellular), chronic (months–years, multifactorial)."],
      ["Why do transplant recipients receive Septrin, aciclovir and antifungals?", "Immunosuppression increases the risk of opportunistic infections: Septrin prevents PCP pneumonia, aciclovir prevents herpes/CMV, antifungals prevent candidiasis."],
    ] },
  ],
};
