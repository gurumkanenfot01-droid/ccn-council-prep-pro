import { useEffect, useState } from "react";
import { ArrowLeft, ArrowRight, Lightbulb, AlertTriangle, CheckCircle2, Play, RotateCcw, Eye, FlaskConical, PartyPopper, Clock, Loader2 } from "lucide-react";
import { byKey, LESSONS, xpFor } from "../data/curriculum.js";
import { useProgress, completeLesson, saveQuiz, saveCode, setLast } from "../lib/progress.js";
import { runPython, warmUp, onReady, pythonReady } from "../lib/python.js";
import Rich from "../components/Rich.jsx";
import CodeBlock from "../components/CodeBlock.jsx";
import Editor from "../components/Editor.jsx";
import Output from "../components/Output.jsx";
import TrackIcon from "../components/TrackIcon.jsx";

function Block({ b }) {
  if (b.t === "p") return <p><Rich text={b.x} /></p>;
  if (b.t === "h") return <h3>{b.x}</h3>;
  if (b.t === "list") return <ul>{b.x.map((x, i) => <li key={i}><Rich text={x} /></li>)}</ul>;
  if (b.t === "tip") return <div className="callout tip"><Lightbulb size={18} /><div><Rich text={b.x} /></div></div>;
  if (b.t === "warn") return <div className="callout warn"><AlertTriangle size={18} /><div><Rich text={b.x} /></div></div>;
  if (b.t === "code") return <CodeBlock code={b.x} run={b.run !== false} />;
  return null;
}

export function usePythonStatus() {
  const [ready, setReady] = useState(pythonReady);
  useEffect(() => { warmUp(); return onReady(setReady); }, []);
  return ready;
}

function Exercise({ lesson, onPass, passedBefore }) {
  const ex = lesson.exercise;
  const prog = useProgress();
  const [src, setSrc] = useState(prog.code[lesson.key] ?? ex.starter);
  const [result, setResult] = useState(null);
  const [busy, setBusy] = useState(false);
  const [hint, setHint] = useState(false);
  const [sol, setSol] = useState(false);
  const allPass = result?.results?.every((r) => r.pass);

  useEffect(() => {
    const t = setTimeout(() => saveCode(lesson.key, src), 400);
    return () => clearTimeout(t);
  }, [src, lesson.key]);

  const check = async () => {
    setBusy(true);
    const r = await runPython(src, { tests: ex.tests });
    setResult(r);
    setBusy(false);
    if (r.results?.every((x) => x.pass)) onPass();
  };
  const runOnly = async () => {
    setBusy(true);
    setResult(await runPython(src));
    setBusy(false);
  };

  return (
    <section className="card" style={{ marginTop: 32 }}>
      <div className="panel-title">
        <span className="swatch" style={{ width: 36, height: 36, background: "var(--brand)" }}><FlaskConical size={18} /></span>
        <h2 className="grow" style={{ fontSize: "1.25rem" }}>Your turn</h2>
        {passedBefore && <span className="chip ok"><CheckCircle2 size={13} /> Solved</span>}
      </div>
      <p style={{ marginTop: 0 }}><Rich text={ex.prompt} /></p>
      <Editor value={src} onChange={setSrc} onRun={check} minLines={8} label="Exercise code" />
      <div className="runner-bar">
        <button className="btn primary" onClick={check} disabled={busy}><CheckCircle2 size={17} /> Check my code</button>
        <button className="btn" onClick={runOnly} disabled={busy}><Play size={16} /> Run</button>
        <span className="grow" />
        <button className="btn sm ghost" onClick={() => setHint((h) => !h)}><Lightbulb size={15} /> Hint</button>
        <button className="btn sm ghost" onClick={() => { setSrc(ex.starter); setResult(null); }}><RotateCcw size={15} /> Reset</button>
      </div>
      <div className="faint" style={{ fontSize: ".8rem", marginTop: 6 }}>Tip: press Ctrl+Enter (⌘+Enter on Mac) to check.</div>
      {hint && <div className="callout tip" style={{ marginTop: 12 }}><Lightbulb size={18} /><div><Rich text={ex.hint} /></div></div>}
      <Output result={result} running={busy} />
      {allPass && !busy && <div className="success" style={{ marginTop: 12 }}><PartyPopper size={22} /> All tests passed. Great work!</div>}
      {(result && !allPass) || sol ? (
        <div style={{ marginTop: 14 }}>
          {!sol ? (
            <button className="btn sm ghost" onClick={() => setSol(true)}><Eye size={15} /> Show a solution</button>
          ) : (
            <>
              <div className="faint" style={{ fontSize: ".85rem", marginBottom: 6 }}>One possible solution (try to understand it, then type it yourself):</div>
              <CodeBlock code={ex.solution} />
            </>
          )}
        </div>
      ) : null}
    </section>
  );
}

function Quiz({ lesson, onDone }) {
  const [picks, setPicks] = useState({});
  const [submitted, setSubmitted] = useState(false);
  const qs = lesson.quiz;
  const score = qs.filter((q, i) => picks[i] === q.answer).length;
  const submit = () => {
    setSubmitted(true);
    saveQuiz(lesson.key, score, qs.length);
    onDone(score / qs.length >= 0.5);
  };
  return (
    <section className="card" style={{ marginTop: 32 }}>
      <div className="panel-title">
        <span className="swatch" style={{ width: 36, height: 36, background: "var(--pink)" }}><Lightbulb size={18} /></span>
        <h2 className="grow" style={{ fontSize: "1.25rem" }}>Quick check</h2>
        {submitted && <span className={`chip ${score / qs.length >= 0.5 ? "ok" : ""}`}>{score}/{qs.length}</span>}
      </div>
      {qs.map((q, i) => (
        <div key={i} className="quiz-q">
          <div style={{ fontWeight: 600 }}>{i + 1}. <Rich text={q.q} /></div>
          <div className="opts">
            {q.options.map((o, j) => {
              let cls = "opt";
              if (submitted) { if (j === q.answer) cls += " right"; else if (picks[i] === j) cls += " wrong"; }
              else if (picks[i] === j) cls += " picked";
              return <button key={j} className={cls} disabled={submitted} onClick={() => setPicks({ ...picks, [i]: j })}><Rich text={o} /></button>;
            })}
          </div>
          {submitted && <div className="why"><Rich text={q.why} /></div>}
        </div>
      ))}
      <div className="runner-bar" style={{ marginTop: 16 }}>
        {!submitted ? (
          <button className="btn primary" disabled={Object.keys(picks).length < qs.length} onClick={submit}>Submit answers</button>
        ) : (
          <button className="btn" onClick={() => { setPicks({}); setSubmitted(false); }}><RotateCcw size={15} /> Try again</button>
        )}
        {submitted && score / qs.length < 0.5 && <span className="muted">Get at least half right to complete the lesson.</span>}
      </div>
    </section>
  );
}

export default function Lesson({ lessonKey }) {
  const lesson = byKey[lessonKey];
  const prog = useProgress();
  const ready = usePythonStatus();
  const done = lesson && !!prog.done[lesson.key];
  const [exOk, setExOk] = useState(false);
  const [quizOk, setQuizOk] = useState(false);
  const [toast, setToast] = useState(null);

  useEffect(() => { if (lesson) setLast(lesson.key); }, [lesson]);

  useEffect(() => {
    if (!lesson || done) return;
    const needEx = !!lesson.exercise, needQuiz = !!lesson.quiz;
    if ((!needEx || exOk) && (!needQuiz || quizOk)) {
      const xp = xpFor(lesson);
      if (completeLesson(lesson.key, xp)) {
        setToast(`Lesson complete! +${xp} XP`);
        setTimeout(() => setToast(null), 3500);
      }
    }
  }, [exOk, quizOk, lesson, done]);

  if (!lesson) return <div className="card" style={{ marginTop: 32 }}>Lesson not found. <a href="#/learn" style={{ color: "var(--brand)" }}>Back to tracks</a></div>;

  const i = LESSONS.indexOf(lesson);
  const prev = LESSONS[i - 1], next = LESSONS[i + 1];
  const t = lesson.track;
  const stillNeeded = !done && [lesson.exercise && !exOk && "pass the exercise", lesson.quiz && !quizOk && "complete the quick check"].filter(Boolean);

  return (
    <article className="lesson" style={{ marginTop: 24 }}>
      <a href={`#/learn/${t.id}`} className="btn sm ghost" style={{ paddingLeft: 0 }}><ArrowLeft size={16} /> {t.title}</a>
      <div className="row" style={{ marginTop: 12 }}>
        <TrackIcon track={t} size={40} />
        <div className="faint" style={{ fontSize: ".85rem", fontWeight: 600 }}>
          Lesson {lesson.index + 1} of {t.lessons.length} · <Clock size={12} style={{ verticalAlign: -1 }} /> {lesson.minutes} min
        </div>
        <span className="grow" />
        {done ? <span className="chip ok"><CheckCircle2 size={13} /> Completed</span>
          : !ready && <span className="chip"><Loader2 size={13} className="spin" /> Starting Python…</span>}
      </div>
      <h1 style={{ fontSize: "clamp(1.8rem, 4vw, 2.4rem)", marginTop: 14 }}>{lesson.title}</h1>

      <div className="lesson-body" style={{ marginTop: 20 }}>
        {lesson.blocks.map((b, k) => <Block key={k} b={b} />)}
      </div>

      {lesson.exercise && <Exercise lesson={lesson} passedBefore={done} onPass={() => setExOk(true)} />}
      {lesson.quiz && <Quiz lesson={lesson} onDone={setQuizOk} />}

      {stillNeeded && stillNeeded.length > 0 && (
        <p className="muted" style={{ textAlign: "center", marginTop: 24 }}>To complete this lesson: {stillNeeded.join(" and ")}.</p>
      )}

      <nav className="row" style={{ marginTop: 32, justifyContent: "space-between" }}>
        {prev ? <a className="btn" href={`#/lesson/${prev.key}`}><ArrowLeft size={16} /> Previous</a> : <span />}
        {next && <a className={`btn ${done ? "primary" : ""}`} href={`#/lesson/${next.key}`}>Next: {next.title} <ArrowRight size={16} /></a>}
      </nav>
      {toast && <div className="toast"><PartyPopper size={18} />{toast}</div>}
    </article>
  );
}
