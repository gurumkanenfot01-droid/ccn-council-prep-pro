"""Second oncology calculation bank: weight loss %, BMI, corrected calcium,
Cockcroft-Gault creatinine clearance, dose reductions, cumulative anthracycline
dose, concentration, fluid balance. Usage: python3 gen_calc2.py out.txt"""
import random, sys

random.seed(20261216)
CAT = "Oncology · Pharmacology & Calculations"
out = [f"## {CAT}", ""]
seen = set()

def f(x, unit, dp=1):
    if abs(x - round(x)) < 1e-9:
        s = str(int(round(x)))
    else:
        s = f"{x:.{dp}f}".rstrip("0").rstrip(".")
    return f"{s} {unit}".strip()

def add(q, ans, why, wrongs):
    if q in seen:
        return False
    ws = []
    for w, wy in wrongs:
        if w != ans and w not in [x for x, _ in ws]:
            ws.append((w, wy))
    if len(ws) < 3:
        return False
    seen.add(q)
    out.append(f"Q: {q}")
    out.append(f"A: {ans} || {why}")
    for w, wy in ws[:3]:
        out.append(f"W: {w} || {wy}")
    out.append("")
    return True

def run(n, mk):
    made = tries = 0
    while made < n and tries < n * 60:
        tries += 1
        if mk():
            made += 1

def weight_loss():
    usual = random.choice([50, 55, 60, 64, 70, 72, 75, 80, 85, 90])
    lost = random.choice([3, 4, 5, 6, 7, 8, 9, 10, 12])
    cur = usual - lost
    pct = lost / usual * 100
    sig = "clinically significant (more than 5% in 3–6 months suggests malnutrition risk)" if pct > 5 else "below the usual 5% threshold, but should still be monitored"
    return add(f"A patient's usual weight was {usual} kg; she now weighs {cur} kg. What is the percentage weight loss?",
               f(pct, "%"), f"Weight loss % = (usual − current) ÷ usual × 100 = {lost} ÷ {usual} × 100 = {f(pct, '%')} — {sig}.",
               [(f(lost / cur * 100, "%"), "Divides by the current weight instead of the usual weight."), (f(lost, "%"), "Gives kilograms, not a percentage."), (f(cur / usual * 100, "%"), "That is the percentage of weight remaining."), (f(pct / 10, "%"), "A tenfold error.")])

def bmi():
    h = random.choice([1.50, 1.55, 1.60, 1.65, 1.70, 1.75, 1.80])
    w = random.choice([40, 45, 50, 55, 60, 65, 70, 80, 90])
    b = w / (h * h)
    cls = "underweight (below 18.5)" if b < 18.5 else ("normal (18.5–24.9)" if b < 25 else ("overweight (25–29.9)" if b < 30 else "obese (30 or more)"))
    return add(f"A patient weighs {w} kg and is {h:.2f} m tall. What is the BMI?",
               f(b, "kg/m²"), f"BMI = weight ÷ height² = {w} ÷ ({h:.2f} × {h:.2f}) = {w} ÷ {h*h:.2f} = {f(b, 'kg/m²')} — {cls}.",
               [(f(w / h, "kg/m²"), "Divides by height instead of height squared."), (f(w * h * h, "kg/m²"), "Multiplies instead of dividing."), (f(b * 2, "kg/m²"), "Double the correct value."), (f(h * h / w * 100, "kg/m²"), "Divides the wrong way.")])

def corr_ca():
    ca = random.choice([2.30, 2.40, 2.50, 2.60, 2.70, 2.80, 2.90, 3.00])
    alb = random.choice([20, 22, 25, 28, 30, 32, 35])
    c = ca + 0.02 * (40 - alb)
    status = "hypercalcaemia" if c > 2.6 else "within the normal range"
    return add(f"Total calcium is {ca:.2f} mmol/L and albumin is {alb} g/L. What is the corrected calcium?",
               f"{c:.2f} mmol/L", f"Corrected Ca = total Ca + 0.02 × (40 − albumin) = {ca:.2f} + 0.02 × {40 - alb} = {c:.2f} mmol/L — {status} (normal 2.2–2.6).",
               [(f"{ca:.2f} mmol/L", "Uncorrected total calcium."), (f"{ca - 0.02 * (40 - alb):.2f} mmol/L", "Subtracts the correction instead of adding."), (f"{ca + 0.2 * (40 - alb):.2f} mmol/L", "Uses 0.2 instead of 0.02."), (f"{ca + (40 - alb):.2f} mmol/L", "Forgets the 0.02 factor.")])

def crcl():
    age = random.choice([30, 40, 45, 50, 55, 60, 65, 70, 75])
    wt = random.choice([50, 55, 60, 65, 70, 75, 80])
    cr = random.choice([60, 70, 80, 90, 100, 120, 150])
    sex = random.choice(["man", "woman"])
    k = 1.23 if sex == "man" else 1.04
    c = (140 - age) * wt * k / cr
    return add(f"Using the Cockcroft–Gault formula, estimate creatinine clearance for a {age}-year-old {sex} weighing {wt} kg with serum creatinine {cr} µmol/L.",
               f(c, "ml/min", 0), f"CrCl = (140 − age) × weight × {k} ÷ creatinine = {140 - age} × {wt} × {k} ÷ {cr} ≈ {f(c, 'ml/min', 0)}. ({k} is the constant for a {sex}.)",
               [(f((140 - age) * wt / cr, "ml/min", 0), "Forgets the sex constant."), (f((140 + age) * wt * k / cr, "ml/min", 0), "Adds age instead of subtracting."), (f(c * 2, "ml/min", 0), "Double the correct value."), (f((140 - age) * k / cr, "ml/min", 0), "Forgets the weight.")])

def dose_reduction():
    full = random.choice([100, 120, 150, 180, 200, 250, 300, 500, 600, 750, 1000])
    pct = random.choice([50, 75, 80, 90])
    d = full * pct / 100
    return add(f"After severe toxicity, a drug with a full dose of {full} mg is reduced to {pct}% of the dose. What is the new dose?",
               f(d, "mg"), f"New dose = {full} × {pct}% = {full} × {pct / 100} = {f(d, 'mg')}. Dose reductions are prescribed, not decided by the nurse.",
               [(f(full - pct, "mg"), "Subtracts the percentage number as milligrams."), (f(full * (100 - pct) / 100, "mg"), "Gives the amount removed, not the new dose."), (f(full, "mg"), "No reduction applied."), (f(d / 10, "mg"), "A tenfold error.")])

def cumulative():
    per = random.choice([50, 60, 75])
    cyc = random.choice([4, 6, 8])
    tot = per * cyc
    limit = 450
    rem = "below" if tot < limit else "at or above"
    return add(f"A patient receives doxorubicin {per} mg/m² every 3 weeks for {cyc} cycles. What is the cumulative dose?",
               f(tot, "mg/m²"), f"Cumulative dose = {per} × {cyc} = {f(tot, 'mg/m²')}, {rem} the commonly quoted lifetime limit of about 450–550 mg/m² for heart toxicity. Record every dose.",
               [(f(per, "mg/m²"), "That is only one cycle."), (f(per * cyc * 3, "mg/m²"), "Multiplies by the weeks as well."), (f(per + cyc, "mg/m²"), "Adds instead of multiplying."), (f(tot / 2, "mg/m²"), "Half the correct total.")])

def concentration():
    mg = random.choice([50, 100, 150, 200, 250, 300, 500, 1000])
    vol = random.choice([50, 100, 250, 500])
    c = mg / vol
    return add(f"{mg} mg of a drug is diluted in {vol} ml. What is the final concentration?",
               f(c, "mg/ml", 2), f"Concentration = amount ÷ volume = {mg} ÷ {vol} = {f(c, 'mg/ml', 2)}.",
               [(f(vol / mg, "mg/ml", 2), "Divides the wrong way."), (f(mg * vol, "mg/ml", 2), "Multiplies instead of dividing."), (f(c * 10, "mg/ml", 2), "A tenfold error."), (f(mg, "mg/ml", 2), "Ignores the volume.")])

def fluid_balance():
    iv = random.choice([1000, 1500, 2000, 2500, 3000])
    oral = random.choice([300, 500, 800, 1000])
    urine = random.choice([800, 1200, 1500, 2000, 2500])
    vomit = random.choice([0, 200, 300, 500])
    bal = iv + oral - urine - vomit
    sign = "+" if bal > 0 else ""
    meaning = "positive (more in than out)" if bal > 0 else ("negative (more out than in)" if bal < 0 else "even")
    vtxt = f" and vomited {vomit} ml" if vomit else ""
    return add(f"In 24 hours a patient received {iv} ml IV fluid and drank {oral} ml. He passed {urine} ml of urine{vtxt}. What is the fluid balance?",
               f"{sign}{bal} ml", f"Balance = input − output = ({iv} + {oral}) − ({urine}{' + ' + str(vomit) if vomit else ''}) = {sign}{bal} ml — {meaning}. Accurate balance matters in hydration for cisplatin and TLS.",
               [(f"{'+' if iv + oral + urine + vomit > 0 else ''}{iv + oral + urine + vomit} ml", "Adds output instead of subtracting."), (f"{'+' if iv - urine > 0 else ''}{iv - urine} ml", "Ignores oral intake and other losses."), (f"{'+' if -bal > 0 else ''}{-bal} ml", "Subtracts input from output."), (f"{'+' if iv + oral - urine > 0 else ''}{iv + oral - urine} ml", "Forgets the vomit."), (f"{sign}{bal * 2} ml", "Double the correct value.")])

for fn, n in [(weight_loss, 15), (bmi, 15), (corr_ca, 15), (crcl, 15), (dose_reduction, 15), (cumulative, 8), (concentration, 12), (fluid_balance, 15)]:
    run(n, fn)

open(sys.argv[1], "w").write("\n".join(out) + "\n")
print(len(seen), "questions")
