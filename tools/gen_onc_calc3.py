"""Third oncology calculation bank: % solutions, unit conversions, tablets,
daily totals, mcg/kg doses, remaining infusion time, MR morphine split.
Usage: python3 gen_calc3.py out.txt"""
import random, sys

random.seed(20261217)
CAT = "Oncology · Pharmacology & Calculations"
out = [f"## {CAT}", ""]
seen = set()

def f(x, unit, dp=2):
    s = str(int(round(x))) if abs(x - round(x)) < 1e-9 else f"{x:.{dp}f}".rstrip("0").rstrip(".")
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

def pct_solution():
    p = random.choice([0.5, 1, 2, 5, 8.4, 10, 20, 50])
    name = {0.5: "bupivacaine 0.5%", 1: "lidocaine 1%", 2: "lidocaine 2%", 5: "glucose 5%", 8.4: "sodium bicarbonate 8.4%", 10: "calcium gluconate 10%", 20: "magnesium sulphate 20%", 50: "magnesium sulphate 50%"}[p]
    mgml = p * 10
    return add(f"How many milligrams per millilitre are in {name}?",
               f(mgml, "mg/ml"), f"A % w/v solution has that many grams in 100 ml: {f(p, '')} g/100 ml = {f(p * 1000, '')} mg/100 ml = {f(mgml, 'mg/ml')}.",
               [(f(p, "mg/ml"), "Confuses % with mg/ml."), (f(mgml * 10, "mg/ml"), "A tenfold error."), (f(mgml / 10, "mg/ml"), "A tenfold error."), (f(p * 100, "mg/ml"), "Not correct.")])

def mg_mcg():
    mg = random.choice([0.025, 0.05, 0.1, 0.125, 0.2, 0.25, 0.4, 0.5, 0.6, 0.75, 1.5, 2.5])
    mcg = mg * 1000
    return add(f"Convert {f(mg, 'mg', 3)} to micrograms.",
               f(mcg, "micrograms"), f"1 mg = 1000 micrograms, so {f(mg, '', 3)} × 1000 = {f(mcg, 'micrograms')}. Write 'micrograms' in full to avoid errors.",
               [(f(mcg / 10, "micrograms"), "A tenfold error."), (f(mcg * 10, "micrograms"), "A tenfold error."), (f(mg * 100, "micrograms"), "Multiplies by 100 instead of 1000."), (f(mg, "micrograms"), "No conversion done.")])

def tablets():
    strength = random.choice([2, 2.5, 5, 10, 25, 50, 150, 500])
    n = random.choice([0.5, 1, 1.5, 2, 3, 4])
    dose = strength * n
    drug = {2: "dexamethasone 2 mg", 2.5: "letrozole 2.5 mg", 5: "prednisolone 5 mg", 10: "morphine MR 10 mg", 25: "amitriptyline 25 mg", 50: "tramadol 50 mg", 150: "capecitabine 150 mg", 500: "capecitabine 500 mg"}[strength]
    if n != int(n) and strength not in (2, 5, 25):
        return False  # only plain scored tablets are split
    if strength in (150, 500) and n not in (1, 2, 3, 4):
        return False
    return add(f"The prescribed dose is {f(dose, 'mg')}. Tablets available are {drug}. How many tablets are needed?",
               f(n, "tablet" if n <= 1 else "tablets"), f"Tablets = dose ÷ strength = {f(dose, '')} ÷ {f(strength, '')} = {f(n, '')}. Never split modified-release or cytotoxic tablets unless advised.",
               [(f(n * 2, "tablets"), "Double the correct number."), (f(dose * strength, "tablets"), "Multiplies instead of dividing."), (f(n + 1, "tablets"), "One too many."), (f(strength / dose, "tablets"), "Divides the wrong way.")])

def daily_total():
    dose = random.choice([4, 8, 10, 16, 25, 50, 100, 500, 1000])
    freq = random.choice([(2, "twice daily"), (3, "three times daily"), (4, "four times daily")])
    tot = dose * freq[0]
    return add(f"A patient takes {f(dose, 'mg')} {freq[1]}. What is the total daily dose?",
               f(tot, "mg"), f"Total = dose × number of doses = {dose} × {freq[0]} = {f(tot, 'mg')}. Check it does not exceed the maximum daily dose.",
               [(f(dose, "mg"), "One dose only."), (f(dose * (freq[0] + 1), "mg"), "One dose too many."), (f(dose / freq[0], "mg"), "Divides instead of multiplying."), (f(tot * 2, "mg"), "Double the total.")])

def mcg_kg():
    per = random.choice([0.5, 1, 2, 5, 10])
    kg = random.choice([10, 20, 30, 40, 50, 60, 70, 80])
    d = per * kg
    return add(f"A drug is prescribed at {f(per, 'micrograms/kg')} for a patient weighing {kg} kg. What is the dose?",
               f(d, "micrograms"), f"Dose = {f(per, '')} × {kg} = {f(d, 'micrograms')}.",
               [(f(d / 1000, "micrograms"), "Converts to mg wrongly but keeps micrograms."), (f(d * 10, "micrograms"), "A tenfold error."), (f(per + kg, "micrograms"), "Adds instead of multiplying."), (f(kg / per, "micrograms"), "Divides instead of multiplying.")])

def remaining_time():
    total = random.choice([500, 1000])
    infused = random.choice([100, 200, 250, 400, 500, 600, 750])
    rate = random.choice([50, 100, 125, 250])
    if infused >= total:
        return False
    rem = total - infused
    t = rem / rate
    if abs(t * 2 - round(t * 2)) > 1e-9:
        return False
    return add(f"A {total} ml bag is running at {rate} ml/h and {infused} ml has already been infused. How long until it finishes?",
               f(t, "hours" if t != 1 else "hour"), f"Remaining volume = {total} − {infused} = {rem} ml; time = {rem} ÷ {rate} = {f(t, 'hours' if t != 1 else 'hour')}.",
               [(f(total / rate, "hours"), "Uses the whole bag volume."), (f(infused / rate, "hours"), "Uses the volume already infused."), (f(t * 2, "hours"), "Double the correct time."), (f(rem * rate / 1000, "hours"), "Not the formula.")])

def mr_split():
    total = random.choice([20, 30, 40, 60, 80, 100, 120, 160, 200])
    half = total / 2
    return add(f"A patient's total oral morphine need is {total} mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?",
               f(half, "mg"), f"Twice-daily MR morphine = total ÷ 2 = {total} ÷ 2 = {f(half, 'mg')} every 12 hours, plus breakthrough doses of about {f(total / 6, 'mg')}.",
               [(f(total, "mg"), "Gives the whole daily dose twice."), (f(total / 6, "mg"), "That is the breakthrough dose."), (f(total / 4, "mg"), "Divides by 4."), (f(total * 2, "mg"), "Doubles the dose.")])

for fn, n in [(pct_solution, 8), (mg_mcg, 12), (tablets, 15), (daily_total, 15), (mcg_kg, 15), (remaining_time, 12), (mr_split, 9)]:
    run(n, fn)

open(sys.argv[1], "w").write("\n".join(out) + "\n")
print(len(seen), "questions")
