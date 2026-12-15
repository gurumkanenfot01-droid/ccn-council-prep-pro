"""Generate oncology calculation questions (exact answers, common-error distractors)
in the build_gen DSL. Usage: python3 gen_calc.py out.txt"""
import random, math, sys

random.seed(20261215)
CAT = "Oncology · Pharmacology & Calculations"
out = [f"## {CAT}", ""]
seen = set()

def fmt(x, unit):
    if abs(x - round(x)) < 1e-9:
        s = str(int(round(x)))
    else:
        s = f"{x:.2f}".rstrip("0").rstrip(".")
    return f"{s} {unit}".strip()

def add(q, ans, why, wrongs):
    if q in seen:
        return False
    ws = []
    for w, wwhy in wrongs:
        if w != ans and w not in [x for x, _ in ws]:
            ws.append((w, wwhy))
    if len(ws) < 3:
        return False
    seen.add(q)
    out.append(f"Q: {q}")
    out.append(f"A: {ans} || {why}")
    for w, wwhy in ws[:3]:
        out.append(f"W: {w} || {wwhy}")
    out.append("")
    return True

def run(n, make):
    made = tries = 0
    while made < n and tries < n * 50:
        tries += 1
        if make():
            made += 1

drugs_m2 = [("doxorubicin", [50, 60, 75]), ("cyclophosphamide", [500, 600, 750]), ("paclitaxel", [80, 135, 175]),
            ("docetaxel", [60, 75, 100]), ("cisplatin", [40, 50, 75]), ("5-fluorouracil", [400, 500, 600]),
            ("etoposide", [100, 120]), ("gemcitabine", [1000, 1250]), ("oxaliplatin", [85, 130]), ("irinotecan", [180, 350])]

def bsa_dose():
    drug, doses = random.choice(drugs_m2)
    d = random.choice(doses)
    b = random.choice([1.4, 1.5, 1.55, 1.6, 1.65, 1.7, 1.75, 1.8, 1.85, 1.9, 2.0, 2.1])
    ans = b * d
    return add(f"A patient with a BSA of {b} m² is prescribed {drug} {d} mg/m². What is the dose?",
               fmt(ans, "mg"), f"Dose = BSA × dose per m² = {b} × {d} = {fmt(ans, 'mg')}. A second nurse must independently check the calculation.",
               [(fmt(d, "mg"), "This ignores the BSA."), (fmt(ans * 10, "mg"), "A tenfold error."), (fmt(d / b, "mg"), "Divides instead of multiplying."), (fmt(ans / 10, "mg"), "A tenfold error.")])

def kg_dose():
    kg = random.choice([8, 10, 12, 14, 15, 16, 18, 20, 22, 25, 28, 30, 35, 40])
    per = random.choice([0.05, 0.1, 0.15, 0.2, 0.5, 1, 1.5, 2, 2.5, 5, 10, 15])
    ans = kg * per
    return add(f"A child weighing {kg} kg is prescribed a drug at {fmt(per, 'mg/kg')}. What is the dose?",
               fmt(ans, "mg"), f"Dose = weight × dose per kg = {kg} × {fmt(per, '')} = {fmt(ans, 'mg')}. Paediatric doses are always double-checked.",
               [(fmt(per, "mg"), "This ignores the weight."), (fmt(ans * 10, "mg"), "A tenfold error."), (fmt(kg / per, "mg"), "Divides instead of multiplying."), (fmt(kg + per, "mg"), "Adds instead of multiplying.")])

def calvert():
    auc = random.choice([4, 5, 6])
    gfr = random.choice([40, 45, 50, 55, 60, 65, 70, 75, 80, 85, 90, 95, 100, 110, 120])
    ans = auc * (gfr + 25)
    return add(f"Carboplatin is prescribed at AUC {auc}. The GFR is {gfr} ml/min. Using the Calvert formula, what is the dose?",
               fmt(ans, "mg"), f"Dose = AUC × (GFR + 25) = {auc} × ({gfr} + 25) = {auc} × {gfr + 25} = {fmt(ans, 'mg')}.",
               [(fmt(auc * gfr, "mg"), "Forgets to add 25 to the GFR."), (fmt(auc + gfr + 25, "mg"), "Adds instead of multiplying."), (fmt(auc * (gfr - 25), "mg"), "Subtracts 25 instead of adding."), (fmt(ans * 10, "mg"), "A tenfold error.")])

def pump_rate():
    vol = random.choice([100, 150, 250, 500, 1000])
    hrs = random.choice([0.5, 1, 2, 3, 4, 6, 8])
    ans = vol / hrs
    if abs(ans - round(ans)) > 1e-9 and abs(ans * 10 - round(ans * 10)) > 1e-9:
        return False
    t = f"{int(hrs * 60)} minutes" if hrs < 1 else f"{fmt(hrs, '')} hour{'s' if hrs != 1 else ''}"
    return add(f"{vol} ml of fluid is to be infused over {t} by volumetric pump. What rate should be set?",
               fmt(ans, "ml/h"), f"Rate = volume ÷ time in hours = {vol} ÷ {fmt(hrs, '')} = {fmt(ans, 'ml/h')}.",
               [(fmt(vol * hrs, "ml/h"), "Multiplies instead of dividing."), (fmt(vol / (hrs * 60), "ml/h"), "Divides by minutes instead of hours."), (fmt(vol, "ml/h"), "Ignores the time."), (fmt(ans / 2, "ml/h"), "Half the correct rate.")])

def drip_rate():
    vol = random.choice([250, 500, 1000])
    hrs = random.choice([1, 2, 3, 4, 6, 8, 12])
    df = random.choice([15, 20, 60])
    ans = vol * df / (hrs * 60)
    r = round(ans)
    setname = {15: "a blood giving set (15 drops/ml)", 20: "a standard giving set (20 drops/ml)", 60: "a paediatric burette (60 drops/ml)"}[df]
    return add(f"{vol} ml is to run over {hrs} hour{'s' if hrs > 1 else ''} using {setname}. What is the drip rate?",
               f"{r} drops/min", f"Drops/min = volume × drop factor ÷ time in minutes = {vol} × {df} ÷ {hrs * 60} = {ans:.1f}, about {r} drops/min.",
               [(f"{round(vol / hrs)} drops/min", "This is ml/h, not drops/min."), (f"{round(vol * df / hrs)} drops/min", "Uses hours instead of minutes."), (f"{round(vol * df / 60)} drops/min", "Forgets to divide by the number of hours."), (f"{round(ans * 2)} drops/min", "Double the correct rate.")])

def breakthrough():
    total = random.choice([30, 36, 40, 48, 60, 72, 90, 120, 150, 180, 240])
    ans = total / 6
    return add(f"A patient takes a total of {total} mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?",
               fmt(ans, "mg"), f"Breakthrough dose ≈ one-sixth of the 24-hour dose = {total} ÷ 6 = {fmt(ans, 'mg')}.",
               [(fmt(total, "mg"), "That is the whole daily dose."), (fmt(total / 2, "mg"), "Half the daily dose is far too much."), (fmt(total / 24, "mg"), "Divides by hours, not 6."), (fmt(total / 60, "mg"), "Far too small.")])

def oral_to_sc():
    total = random.choice([20, 30, 40, 50, 60, 80, 90, 100, 120, 160, 200])
    ans = total / 2
    return add(f"A patient on {total} mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?",
               fmt(ans, "mg"), f"SC morphine is about twice as potent as oral, so divide by 2: {total} ÷ 2 = {fmt(ans, 'mg')} over 24 hours (by syringe driver).",
               [(fmt(total, "mg"), "Ignores the conversion."), (fmt(total * 2, "mg"), "Doubles instead of halving."), (fmt(total / 6, "mg"), "That is a breakthrough dose."), (fmt(total / 10, "mg"), "Divides by 10 wrongly.")])

def codeine():
    dose = random.choice([30, 60])
    times = random.choice([3, 4])
    total = dose * times
    ans = total / 10
    return add(f"A patient takes codeine {dose} mg {'three' if times == 3 else 'four'} times a day. What is the approximate equivalent daily dose of oral morphine?",
               fmt(ans, "mg"), f"Total codeine = {dose} × {times} = {total} mg. Codeine is about one-tenth as potent as morphine: {total} ÷ 10 = {fmt(ans, 'mg')} oral morphine per day.",
               [(fmt(total, "mg"), "Ignores the conversion."), (fmt(dose / 10, "mg"), "Converts only one dose."), (fmt(total / 2, "mg"), "Uses the SC conversion wrongly."), (fmt(total * 10, "mg"), "Multiplies instead of dividing.")])

def anc():
    wcc = random.choice([1.2, 1.5, 1.8, 2.0, 2.4, 2.5, 3.0, 3.5, 4.0, 5.0, 6.0])
    neut = random.choice([20, 25, 30, 40, 50, 60, 70])
    bands = random.choice([0, 0, 5, 10])
    ans = wcc * (neut + bands) / 100
    status = "severe neutropenia (below 0.5)" if ans < 0.5 else ("moderate neutropenia (0.5–1.0)" if ans < 1.0 else ("mild neutropenia (1.0–1.5)" if ans < 1.5 else "not neutropenic by the usual threshold of 1.5"))
    btxt = f" and {bands}% band forms" if bands else ""
    return add(f"WCC is {wcc} × 10⁹/L with {neut}% neutrophils{btxt}. What is the absolute neutrophil count (ANC)?",
               f"{ans:.2f} × 10⁹/L".replace(".00 ", " "), f"ANC = WCC × (% neutrophils + % bands) = {wcc} × {(neut + bands) / 100:.2f} = {ans:.2f} × 10⁹/L — {status}.",
               [(f"{wcc + (neut + bands) / 100:.2f} × 10⁹/L", "Adds instead of multiplying."), (f"{wcc * (neut + bands):.1f} × 10⁹/L", "Forgets to convert the percentage."), (f"{wcc:.2f} × 10⁹/L", "That is the total white count."), (f"{ans * 10:.2f} × 10⁹/L", "A tenfold error.")])

def volume_draw():
    conc = random.choice([1, 2, 5, 10, 20, 50])
    dose = conc * random.choice([1.5, 2, 2.5, 3, 4, 5, 6, 8, 10, 12, 15, 20])
    ans = dose / conc
    return add(f"A drug is supplied as {conc} mg/ml. The dose is {fmt(dose, 'mg')}. What volume should be drawn up?",
               fmt(ans, "ml"), f"Volume = dose ÷ concentration = {fmt(dose, '')} ÷ {conc} = {fmt(ans, 'ml')}.",
               [(fmt(dose * conc, "ml"), "Multiplies instead of dividing."), (fmt(dose, "ml"), "Confuses mg with ml."), (fmt(ans * 10, "ml"), "A tenfold error."), (fmt(conc / dose, "ml"), "Divides the wrong way.")])

def mosteller():
    h = random.choice([150, 155, 160, 165, 170, 175, 180, 185])
    w = random.choice([45, 50, 55, 60, 65, 70, 75, 80, 90, 100])
    raw = h * w / 3600
    ans = math.sqrt(raw)
    return add(f"Using the Mosteller formula, what is the BSA of a patient {h} cm tall weighing {w} kg?",
               f"{ans:.2f} m²", f"BSA = √(height × weight ÷ 3600) = √({h} × {w} ÷ 3600) = √{raw:.2f} = {ans:.2f} m².",
               [(f"{raw:.2f} m²", "Forgets the square root."), (f"{math.sqrt(h * w / 360):.2f} m²", "Divides by 360 instead of 3600."), (f"{(h + w) / 100:.2f} m²", "Not the formula."), (f"{ans * 2:.2f} m²", "Double the correct value.")])

def infusion_time():
    vol = random.choice([250, 500, 1000])
    rate = random.choice([50, 100, 125, 250])
    ans = vol / rate
    if abs(ans * 2 - round(ans * 2)) > 1e-9:
        return False
    return add(f"{vol} ml is running at {rate} ml/h. How long will the infusion take?",
               fmt(ans, "hours"), f"Time = volume ÷ rate = {vol} ÷ {rate} = {fmt(ans, 'hours')}.",
               [(fmt(rate / vol, "hours"), "Divides the wrong way."), (fmt(vol * rate / 1000, "hours"), "Not the formula."), (fmt(ans * 2, "hours"), "Double the correct time."), (fmt(ans / 2, "hours"), "Half the correct time.")])

for fn, n in [(bsa_dose, 25), (kg_dose, 15), (calvert, 15), (pump_rate, 12), (drip_rate, 15), (breakthrough, 10),
              (oral_to_sc, 10), (codeine, 4), (anc, 15), (volume_draw, 15), (mosteller, 12), (infusion_time, 8)]:
    run(n, fn)

open(sys.argv[1], "w").write("\n".join(out) + "\n")
print(len(seen), "questions")
