import { Flame, Star, Award, RotateCcw, Sprout, Code2, Brain, Rocket, Trophy, Target } from "lucide-react";
import { TRACKS, LESSONS } from "../data/curriculum.js";
import { useProgress, streak, levelFor, resetAll, LEVELS } from "../lib/progress.js";
import TrackIcon, { trackColor } from "../components/TrackIcon.jsx";

const trackDone = (t, done) => t.lessons.every((l) => done[`${t.id}/${l.id}`]);

export default function Progress() {
  const prog = useProgress();
  const lvl = levelFor(prog.xp);
  const s = streak(prog.days);
  const doneN = Object.keys(prog.done).length;
  const pctLevel = lvl.next ? Math.round(((prog.xp - lvl.base) / (lvl.next - lvl.base)) * 100) : 100;

  const last28 = Array.from({ length: 28 }, (_, i) => {
    const d = new Date(); d.setDate(d.getDate() - (27 - i));
    return d.toISOString().slice(0, 10);
  });
  const days = new Set(prog.days);

  const badges = [
    [Sprout, "First step", "Finish your first lesson", doneN >= 1],
    [Code2, "Pythonista", "Finish Python Foundations", trackDone(TRACKS[0], prog.done)],
    [Target, "Problem solver", "Finish Problem Solving", trackDone(TRACKS[2], prog.done)],
    [Brain, "ML explorer", "Finish AI Fundamentals", trackDone(TRACKS[4], prog.done)],
    [Rocket, "AI builder", "Finish Building with AI", trackDone(TRACKS[5], prog.done)],
    [Flame, "On fire", "Learn 3 days in a row", s >= 3],
    [Star, "1,000 XP", "Earn 1,000 XP", prog.xp >= 1000],
    [Trophy, "Graduate", "Finish every lesson", doneN === LESSONS.length],
  ];

  return (
    <div style={{ marginTop: 32 }}>
      <div className="eyebrow">Progress</div>
      <h1 style={{ fontSize: "2.2rem", marginTop: 6 }}>Your journey</h1>

      <div className="grid g2" style={{ marginTop: 24 }}>
        <div className="card">
          <div className="row">
            <span className="swatch" style={{ background: "var(--violet)" }}><Award size={22} /></span>
            <div className="grow">
              <div className="faint" style={{ fontSize: ".85rem", fontWeight: 600 }}>Level {lvl.index} of {LEVELS.length}</div>
              <h2>{lvl.name}</h2>
            </div>
            <div className="display" style={{ fontSize: "1.6rem", fontWeight: 700 }}>{prog.xp} XP</div>
          </div>
          <div className="bar" style={{ marginTop: 16, height: 12 }}><i style={{ width: `${pctLevel}%` }} /></div>
          <div className="faint" style={{ fontSize: ".85rem", marginTop: 8 }}>
            {lvl.next ? `${lvl.next - prog.xp} XP to ${levelFor(lvl.next).name}` : "Top level reached!"}
          </div>
        </div>
        <div className="card">
          <div className="row">
            <Flame color="var(--orange)" />
            <h3 className="grow">{s}-day streak</h3>
            <span className="faint" style={{ fontSize: ".85rem" }}>last 4 weeks</span>
          </div>
          <div className="days" style={{ marginTop: 14 }}>
            {last28.map((d) => <div key={d} className={`day ${days.has(d) ? "on" : ""}`} title={d} />)}
          </div>
        </div>
      </div>

      <section className="section">
        <h2 style={{ marginBottom: 16 }}>Tracks</h2>
        <div className="card stack">
          {TRACKS.map((t) => {
            const n = t.lessons.filter((l) => prog.done[`${t.id}/${l.id}`]).length;
            return (
              <a key={t.id} href={`#/learn/${t.id}`} className="row">
                <TrackIcon track={t} size={36} />
                <div className="grow">
                  <div className="row" style={{ justifyContent: "space-between" }}><strong>{t.title}</strong><span className="faint" style={{ fontSize: ".85rem" }}>{n}/{t.lessons.length}</span></div>
                  <div className="bar" style={{ marginTop: 6 }}><i style={{ width: `${(n / t.lessons.length) * 100}%`, background: trackColor(t) }} /></div>
                </div>
              </a>
            );
          })}
        </div>
      </section>

      <section className="section">
        <h2 style={{ marginBottom: 16 }}>Badges</h2>
        <div className="grid g4">
          {badges.map(([I, name, how, got]) => (
            <div key={name} className={`badge ${got ? "got" : ""}`}>
              <span className="swatch"><I size={22} /></span>
              <strong>{name}</strong>
              <span className="faint" style={{ fontSize: ".8rem" }}>{how}</span>
            </div>
          ))}
        </div>
      </section>

      <section className="section" style={{ textAlign: "center" }}>
        <p className="faint" style={{ fontSize: ".85rem" }}>Progress is saved in this browser only.</p>
        <button className="btn sm ghost" onClick={() => { if (confirm("Reset all progress? This can't be undone.")) resetAll(); }}><RotateCcw size={15} /> Reset progress</button>
      </section>
    </div>
  );
}
