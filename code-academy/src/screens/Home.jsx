import { ArrowRight, Flame, Play, CheckCircle2, Cpu, Sparkles, Terminal } from "lucide-react";
import { TRACKS, LESSONS, byKey } from "../data/curriculum.js";
import { useProgress, streak, levelFor } from "../lib/progress.js";
import { highlight } from "../lib/highlight.js";
import TrackIcon from "../components/TrackIcon.jsx";

const HERO_CODE = `def train(model, data):
    for epoch in range(100):
        loss = model.learn(data)
    return model

print("You can build this.")`;

export function nextLesson(done) {
  return LESSONS.find((l) => !done[l.key]);
}

export function TrackCard({ track, done }) {
  const n = track.lessons.filter((l) => done[`${track.id}/${l.id}`]).length;
  const pct = Math.round((n / track.lessons.length) * 100);
  return (
    <a href={`#/learn/${track.id}`} className="card track-card">
      <div className="row">
        <TrackIcon track={track} />
        <div className="grow">
          <div className="faint" style={{ fontSize: ".8rem", fontWeight: 600 }}>{track.level} · {track.lessons.length} lessons</div>
          <h3>{track.title}</h3>
        </div>
      </div>
      <p className="muted" style={{ margin: 0 }}>{track.blurb}</p>
      <div className="row">
        <div className="bar grow"><i style={{ width: `${pct}%` }} /></div>
        <span className="faint" style={{ fontSize: ".85rem" }}>{n}/{track.lessons.length}</span>
      </div>
    </a>
  );
}

export default function Home() {
  const prog = useProgress();
  const doneCount = Object.keys(prog.done).length;
  const next = (prog.last && byKey[prog.last] && !prog.done[prog.last] ? byKey[prog.last] : null) || nextLesson(prog.done);
  const lvl = levelFor(prog.xp);
  const s = streak(prog.days);

  return (
    <>
      <section className="hero">
        <div className="eyebrow" style={{ color: "#C6F432" }}>Python · Coding · AI skills</div>
        <h1 style={{ marginTop: 12, maxWidth: 620 }}>Learn to code. <span className="hl">Master AI.</span> In your browser.</h1>
        <p>Short lessons, real Python that runs right here, and exercises that check your code instantly. Go from your first line of code to building with AI models.</p>
        <div className="row wrap" style={{ marginTop: 24 }}>
          {next ? (
            <a className="btn lime" href={`#/lesson/${next.key}`}><Play size={17} />{doneCount ? "Continue" : "Start learning"}: {next.title}</a>
          ) : (
            <a className="btn lime" href="#/progress"><CheckCircle2 size={17} />All lessons done!</a>
          )}
          <a className="btn" href="#/play" style={{ background: "transparent", color: "#ECEDF8", borderColor: "#3A3F70" }}><Terminal size={17} />Open playground</a>
        </div>
        <pre className="hero-code" dangerouslySetInnerHTML={{ __html: highlight(HERO_CODE) }} />
      </section>

      <section className="grid g4 section" style={{ marginTop: 20 }}>
        <div className="card stat"><div className="num">{doneCount}<span className="faint" style={{ fontSize: "1rem" }}>/{LESSONS.length}</span></div><div className="lbl">Lessons done</div></div>
        <div className="card stat"><div className="num">{prog.xp}</div><div className="lbl">XP · {lvl.name}</div></div>
        <div className="card stat"><div className="num row" style={{ gap: 6 }}><Flame size={24} color="var(--orange)" />{s}</div><div className="lbl">Day streak</div></div>
        <div className="card stat"><div className="num">{TRACKS.length}</div><div className="lbl">Tracks</div></div>
      </section>

      <section className="section">
        <div className="section-head">
          <div><div className="eyebrow">Your path</div><h2>From zero to AI builder</h2></div>
          <a href="#/learn" className="btn sm">All tracks <ArrowRight size={15} /></a>
        </div>
        <div className="grid g2">
          {TRACKS.map((t) => <TrackCard key={t.id} track={t} done={prog.done} />)}
        </div>
      </section>

      <section className="section grid g2">
        {[
          [Terminal, "Real Python, no setup", "Code runs in your browser with WebAssembly. Nothing to install, and it works on a phone too."],
          [CheckCircle2, "Instant feedback", "Every exercise has tests. See exactly which check passed or failed, with a hint when you're stuck."],
          [Cpu, "Build AI from scratch", "Train a model with gradient descent, write a classifier, a neuron and a mini language model yourself."],
          [Sparkles, "Job-ready AI skills", "Prompt engineering, calling AI APIs, RAG, tool-using agents and responsible AI."],
        ].map(([I, title, text]) => (
          <div key={title} className="card row" style={{ alignItems: "flex-start" }}>
            <span className="swatch" style={{ background: "var(--brand-soft)", color: "var(--brand)" }}><I size={22} /></span>
            <div><h3>{title}</h3><p className="muted" style={{ margin: "6px 0 0" }}>{text}</p></div>
          </div>
        ))}
      </section>
    </>
  );
}
