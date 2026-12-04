import { useCallback, useEffect, useRef, useState } from "react";
import { reloadNow } from "../lib/update.js";
import { newVersionReady } from "../lib/net.js";
import { KeyRound, ArrowRight, ShieldCheck, Clock, PlayCircle, Hourglass, CheckCircle2, XCircle, LogOut, RefreshCw, Video, Lock, RotateCcw, Smartphone, Download } from "lucide-react";
import { api, serverNow, fmtClock, ExamError } from "../lib/api.js";
import { loginDeviceId } from "../lib/device.js";
import { useCamera, enterFullscreen, exitFullscreen, virtualCameraLabel } from "../lib/proctor.js";
import { snapshot, loadFaceModels } from "../lib/face.js";
import { specialtyLabel, studentTitle } from "../lib/specialty.js";
import { APP_DOWNLOAD_URL, DESKTOP_DOWNLOAD_URL, isAndroidBrowser, isWindowsBrowser } from "../lib/app.js";
import { PermissionHelp, Spinner, fmtDateTime } from "../ui.jsx";
import Liveness from "./Liveness.jsx";
import ExamScreen from "./ExamScreen.jsx";
import RoomCheck from "./RoomCheck.jsx";
import ExamNumberCard from "./ExamNumberCard.jsx";
import PlanCard from "./PlanCard.jsx";
import TonightCard from "./TonightCard.jsx";
import HelpLine from "./HelpLine.jsx";

export const ADMIN_WHATSAPP = "2347073813109";
export const ADMIN_WHATSAPP_DISPLAY = "+234 707 381 3109";

export const CODE_KEY = "exam-room-code";
// Where students subscribe to unlock the paid exams (the CCN Council Prep app).
export const SUBSCRIBE_URL = "https://ccn-council-prep-pro.vercel.app/#subscribe";

// The app's "Open Exam Room" button links here with the code: #/?code=ABCD2345
function codeFromLink() {
  const m = /[?&]code=([A-Za-z0-9]{6,12})/.exec(window.location.hash + window.location.search);
  if (!m) return "";
  try { window.history.replaceState(null, "", window.location.pathname + "#/"); } catch (e) { /* keep the link */ }
  return m[1].toUpperCase();
}

function Header({ name, onLogout }) {
  return (
    <header className="topbar">
      <div className="brand">
        <span className="brand-mark"><ShieldCheck size={20} /></span>
        <div>
          <div className="serif" style={{ fontWeight: 700, fontSize: 17 }}>Nursing Exam Room</div>
          {name && <div className="faint" style={{ fontSize: 12 }}>{name}</div>}
        </div>
      </div>
      {onLogout && <button className="btn btn-ghost btn-sm" onClick={onLogout}><LogOut size={14} /> Log out</button>}
    </header>
  );
}

function CodeScreen({ onLogin }) {
  const [code, setCode] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  async function submit(e) {
    e.preventDefault();
    setBusy(true); setError("");
    try { await onLogin(code.trim().toUpperCase()); } catch (err) { setError(err.message); } finally { setBusy(false); }
  }
  return (
    <main className="wrap" style={{ minHeight: "100vh", display: "flex", alignItems: "center" }}>
      <div className="narrow" style={{ width: "100%" }}>
        <div style={{ textAlign: "center", marginBottom: 22 }}>
          <div className="brand-mark" style={{ margin: "0 auto 10px", width: 52, height: 52, borderRadius: 16 }}><ShieldCheck size={26} /></div>
          <h1 className="serif" style={{ fontSize: 24, margin: "0 0 4px" }}>Nursing Exam Room</h1>
          <p className="muted" style={{ margin: 0, fontSize: 14 }}>Enter the personal access code your administrator gave you.</p>
        </div>
        <form className="card" onSubmit={submit} style={{ display: "flex", flexDirection: "column", gap: 14 }}>
          <div className="field">
            <label htmlFor="code"><KeyRound size={11} /> Access code</label>
            <input id="code" className="code-input" value={code} onChange={e => setCode(e.target.value.replace(/[^a-z0-9]/gi, "").slice(0, 12))}
              autoCapitalize="characters" autoCorrect="off" spellCheck={false} autoComplete="one-time-code" inputMode="text" required />
          </div>
          {error && <div className="error" role="alert">{error}</div>}
          <button className="btn btn-primary btn-full" disabled={busy || code.length < 6}>
            {busy ? "Checking…" : "Continue"} {!busy && <ArrowRight size={16} />}
          </button>
          <p className="faint" style={{ fontSize: 12.5, margin: 0, display: "flex", gap: 6 }}>
            <Lock size={14} style={{ flex: "none", marginTop: 2 }} />
            Your code is personal. Don’t share it with anyone.
          </p>
        </form>
        <p className="muted" style={{ textAlign: "center", fontSize: 14, marginTop: 14 }}>
          No code yet? <a href="https://ccn-council-prep-pro.vercel.app/#examroom" target="_blank" rel="noreferrer"><strong>Get one free in the CCN Council Prep app</strong></a>
        </p>
        <div style={{ marginTop: 12 }}><HelpLine /></div>
        {isWindowsBrowser() && (
          <p className="muted" style={{ textAlign: "center", fontSize: 13.5, marginTop: 14 }}>
            On a Windows laptop? <a href={DESKTOP_DOWNLOAD_URL}><Download size={13} /> Download the Nursing Exam Room app</a>
          </p>
        )}
        {isAndroidBrowser() && (
          <p className="muted" style={{ textAlign: "center", fontSize: 13.5, marginTop: 14 }}>
            On Android? <a href={APP_DOWNLOAD_URL}><Download size={13} /> Download the Nursing Exam Room app</a>
          </p>
        )}
      </div>
    </main>
  );
}

// Full name typed by a student with a blank code: first name and surname.
function validName(n) { return /\p{L}.*\s.*\p{L}/u.test(n.trim()) && n.trim().length >= 3 && n.trim().length <= 80; }

// Blank code with face registration turned off: only the student's name is needed.
function NameScreen({ code, onDone, onLogout }) {
  const [fullName, setFullName] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  async function save(e) {
    e.preventDefault();
    if (!validName(fullName)) { setError("Type your full name (first name and surname)."); return; }
    setBusy(true); setError("");
    try { await api.enroll(code, null, null, fullName.trim().replace(/\s+/g, " ")); onDone(); }
    catch (err) { setError(err.message); } finally { setBusy(false); }
  }
  return (
    <main className="wrap">
      <Header onLogout={onLogout} />
      <form className="narrow card" onSubmit={save} style={{ display: "flex", flexDirection: "column", gap: 12 }}>
        <h1 className="serif" style={{ fontSize: 22, margin: 0 }}>Your name</h1>
        <div className="field">
          <label htmlFor="fullname-only">Your full name (as on your school records)</label>
          <input id="fullname-only" value={fullName} onChange={e => setFullName(e.target.value)} placeholder="e.g. Amina Bello" autoComplete="name" maxLength={80} />
          <span className="faint" style={{ fontSize: 12.5 }}>First name and surname. You can't change it later, so check the spelling.</span>
        </div>
        {error && <div className="error" role="alert">{error}</div>}
        <button className="btn btn-primary btn-full" disabled={busy || !validName(fullName)}>{busy ? "Saving…" : "Continue"} {!busy && <ArrowRight size={16} />}</button>
      </form>
    </main>
  );
}

function EnrollScreen({ name, nameNeeded, code, cam, faceMode, night = false, onEnrolled, onLogout }) {
  const [started, setStarted] = useState(false);
  const [error, setError] = useState("");
  const [fullName, setFullName] = useState("");
  const nameOk = !nameNeeded || validName(fullName);
  async function begin() {
    if (!nameOk) { setError("Type your full name (first name and surname) first."); return; }
    setError(""); setStarted(true); await cam.start();
  }
  async function finish({ descriptor, photo }) {
    try { await api.enroll(code, descriptor, photo, nameNeeded ? fullName.trim().replace(/\s+/g, " ") : null); cam.stop(); onEnrolled(); }
    catch (e) { setError(e.message); setStarted(false); cam.stop(); }
  }
  return (
    <main className="wrap">
      <Header name={name} onLogout={onLogout} />
      <div className="narrow">
        <h1 className="serif" style={{ fontSize: 22, margin: "0 0 6px" }}>Register your face</h1>
        {faceMode === "start" ? (
          <p className="muted" style={{ marginTop: 0 }}>
            This is done once. Your face will be checked when you start each exam, so nobody else can use your code.
          </p>
        ) : faceMode === "easy" ? (
          <p className="muted" style={{ marginTop: 0 }}>
            This is done once: one quick photo of your face for your exam record. You can start your exams straight after.
          </p>
        ) : (
          <p className="muted" style={{ marginTop: 0 }}>
            This is done once. Your face will be checked at the start of every exam and every minute during it,
            so nobody else can use your code. An administrator will approve your registration.
          </p>
        )}
        <ul className="muted" style={{ fontSize: 14, paddingLeft: 18 }}>
          {night
            ? <li>Face the camera with nothing covering your face. At night or in a dark room, tap <strong>Use screen light</strong>: your screen turns white and lights up your face.</li>
            : <li>Sit in good light, facing the camera, with nothing covering your face.</li>}
          <li>Make sure you are alone in view.</li>
        </ul>
        {error && <div className="banner banner-bad">{error}</div>}
        {nameNeeded && !started && (
          <div className="field" style={{ marginBottom: 14 }}>
            <label htmlFor="fullname">Your full name (as on your school records)</label>
            <input id="fullname" value={fullName} onChange={e => setFullName(e.target.value)}
              placeholder="e.g. Amina Bello" autoComplete="name" maxLength={80} />
            <span className="faint" style={{ fontSize: 12.5 }}>First name and surname. You can't change it later, so check the spelling.</span>
          </div>
        )}
        {!started || cam.camera !== "on" ? (
          <>
            <PermissionHelp camera={cam.camera} mic={cam.mic} />
            <button className="btn btn-primary btn-full" onClick={begin} disabled={cam.camera === "starting" || !nameOk}>
              <Video size={16} /> Turn on camera &amp; start
            </button>
          </>
        ) : (
          <div className="card"><Liveness cam={cam} night={night} onDone={finish} actionLabel="Saving your registration" /></div>
        )}
      </div>
    </main>
  );
}

function useCountdown() {
  const [, setTick] = useState(0);
  useEffect(() => { const t = setInterval(() => setTick(x => x + 1), 1000); return () => clearInterval(t); }, []);
  return serverNow();
}

// Re-draws the "tonight" box every second (countdown).
function TonightTicker({ exams }) {
  const now = useCountdown();
  return <TonightCard exams={exams} now={now} />;
}

function ExamCard({ exam, onStart }) {
  const now = useCountdown();
  const starts = new Date(exam.starts_at).getTime();
  const ends = new Date(exam.ends_at).getTime();
  const finished = exam.session_status && exam.session_status !== "in_progress";
  const r = exam.result;
  let action;
  const used = exam.attempts_used || 0;
  const allowed = exam.attempts_allowed || 1;
  // Students with 'anytime' access can take any exam whenever they like.
  const anytime = !!exam.anytime;
  const open = (anytime || (now >= starts && now < ends)) && !exam.paused;
  if (exam.locked) {
    action = (
      <div className="row" style={{ flexWrap: "wrap", gap: 8 }}>
        <span className="pill pill-off"><Lock size={13} /> Subscribers only</span>
        <a className="btn btn-sm btn-primary" href={SUBSCRIBE_URL} target="_blank" rel="noreferrer">Unlock all exams</a>
      </div>
    );
  } else if (finished) {
    action = (
      <div style={{ display: "flex", flexDirection: "column", gap: 8 }}>
      <div className="row">
        <span className={`pill ${r.status === "submitted" ? "pill-ok" : "pill-bad"}`}>
          {r.status === "submitted" ? <CheckCircle2 size={13} /> : <XCircle size={13} />}
          {r.status === "submitted" ? "Submitted" : r.status === "auto_submitted" ? "Auto-submitted" : "Ended"}
        </span>
        {r.show_score && <strong>{r.score} / {r.total}</strong>}
        {r.reason && r.status !== "submitted" && <span className="muted" style={{ fontSize: 13 }}>{r.reason}</span>}
      </div>
      {exam.can_retake ? (
        <button className="btn btn-primary" style={{ alignSelf: "flex-start" }} onClick={() => onStart(exam)}>
          <RotateCcw size={16} /> {anytime ? "Retake exam" : `Retake exam (attempt ${used + 1} of ${allowed})`}
        </button>
      ) : open && (
        <span className="faint" style={{ fontSize: 13 }}>
          {r.status === "terminated"
            ? "Only your administrator can allow a retake."
            : used >= allowed ? `No attempts left (${used} of ${allowed} used). Ask your administrator if you need another try.` : ""}
        </span>
      )}
      </div>
    );
  } else if (exam.session_status === "in_progress" && !exam.paused) {
    // Already started (or the administrator let them continue): always resumable.
    action = (
      <button className="btn btn-primary" onClick={() => onStart(exam)}>
        <PlayCircle size={16} /> Continue exam
      </button>
    );
  } else if (anytime && !exam.paused) {
    action = (
      <button className="btn btn-primary" onClick={() => onStart(exam)}>
        <PlayCircle size={16} /> Start exam
      </button>
    );
  } else if (now < starts) {
    action = <span className="pill pill-off"><Hourglass size={13} /> Opens in {fmtClock(starts - now)}</span>;
  } else if (now >= ends) {
    action = <span className="pill pill-off">Closed</span>;
  } else if (exam.paused) {
    action = <span className="pill pill-warn">Paused by administrator</span>;
  } else if (!exam.question_count && exam.session_status !== "in_progress") {
    // Open, but the questions aren't loaded yet. Shows Start by itself once they are (the list refreshes every 30 s).
    action = <span className="pill pill-warn waiting-q"><Hourglass size={13} /> Waiting for questions to be decided — please hold on</span>;
  } else {
    action = (
      <button className="btn btn-primary" onClick={() => onStart(exam)}>
        <PlayCircle size={16} /> {exam.session_status === "in_progress" ? "Resume exam" : "Start exam"}
      </button>
    );
  }
  return (
    <div className="card exam-card">
      <div className="row"><strong style={{ fontSize: 16 }}>{studentTitle(exam.title)}</strong>{exam.free && <span className="pill pill-ok" style={{ marginLeft: 8 }}>Free</span>}</div>
      <div className="muted" style={{ fontSize: 13.5 }}>
        <Clock size={13} /> {anytime ? "Available anytime" : `${fmtDateTime(exam.starts_at)} – ${fmtDateTime(exam.ends_at)}`} · {exam.duration_minutes} min{exam.question_count ? ` · ${exam.question_count} questions` : ""}
        {allowed > 1 && ` · ${allowed} attempts allowed`}
      </div>
      <div>{action}</div>
    </div>
  );
}

// Extra rules every paid (council) student sees before starting.
const COUNCIL_RULES = [
  "No talking at any time. Turning your head away from the screen for more than 45 seconds counts as a warning.",
  "On a laptop the exam stays in full screen: leaving full screen, a second screen or moving the mouse off the exam hides the question and counts as a warning.",
  "Your access code works on ONE device at a time. Sharing it is not allowed — it is locked to you and your face.",
];

function rulesFor(level, faceMode = "full") {
  if (faceMode === "mic" || faceMode === "start") {
    return [
      ...(faceMode === "start" ? ["Your face is checked once when you begin. After that the camera only shows you your own picture — nothing is captured."] : []),
      faceMode === "mic" ? "Your microphone stays on for the whole exam. The camera is not used." : "Your microphone stays on for the whole exam.",
      "Keep this page open. Switching apps, opening notifications or another tab counts as a warning.",
      level === "maximum"
        ? "MAXIMUM SECURITY: keep completely silent. Even a whisper or a short sound counts as a warning straight away. The exam stays in full screen: if you leave it, the question is hidden and it counts as a warning. On a laptop, use one screen only (no second monitor) and keep the mouse on the exam. Turning your head away from the screen for a few seconds counts as a warning. Before you start you will show both ears (no earphones or earbuds) and slowly turn the camera around the room."
        : level === "strict"
        ? "Keep completely quiet. Any talking or noise counts as a warning."
        : level === "normal"
          ? "Keep quiet. Talking or loud noise counts as a warning."
          : "Quiet murmuring is fine. Loud talking or loud noise counts as a warning.",
      "Screenshots, copying and printing are blocked and count as warnings. Your name is shown across the screen.",
      faceMode === "mic" ? "Your administrator may listen live during the exam. Nothing is recorded." : "Your administrator may watch your camera and listen live during the exam. Nothing is recorded.",
    ];
  }
  return [
    faceMode === "full"
      ? "Stay alone and in view of the camera for the whole exam. Your face is checked every minute."
      : "Stay alone and in view of the camera for the whole exam.",
    "Keep this page open. Switching apps, opening notifications or another tab counts as a warning.",
    "No phones in view of the camera — a phone seen by the camera ENDS your exam immediately.",
    level === "maximum"
      ? "MAXIMUM SECURITY: stay silent and keep your whole face in the camera at all times. A whisper, a short sound, or your face leaving the camera for a few seconds counts as a warning straight away. The exam stays in full screen: if you leave it, the question is hidden and it counts as a warning. On a laptop, use one screen only (no second monitor) and keep the mouse on the exam. Turning your head away from the screen for a few seconds counts as a warning. Before you start you will show both ears (no earphones or earbuds) and slowly turn the camera around the room."
      : level === "strict"
      ? "Keep completely quiet and face the screen. Any talking, noise or looking away counts as a warning."
      : level === "normal"
        ? "Keep quiet. Talking, loud noise or looking away for a long time counts as a warning."
        : "Quiet murmuring and turning your head are fine. Loud talking or loud noise counts as a warning.",
    "Screenshots, copying and printing are blocked and count as warnings. Your name is shown across the screen.",
    "Your administrator may watch your camera and listen live during the exam. Nothing is recorded.",
    faceMode === "full"
      ? "If someone else appears in view, or your face doesn't match, the exam ends immediately."
      : "If someone else appears in view, the exam ends immediately.",
  ];
}

// Android phones / Windows laptops must take exams in the app when the administrator requires it.
function AppRequired({ kind }) {
  const windows = kind === "windows";
  return (
    <div className="card" style={{ marginBottom: 12, borderColor: "#0B3C5D" }}>
      <h2 style={{ fontSize: 16, marginTop: 0 }}><Smartphone size={17} /> Use the Nursing Exam Room app</h2>
      <p style={{ margin: "0 0 10px" }}>On {windows ? "Windows laptops" : "Android phones"}, exams must be taken in the Nursing Exam Room app.</p>
      {windows ? (
        <ol style={{ margin: "0 0 12px", paddingLeft: 20 }}>
          <li>Click <strong>Download the app</strong> below.</li>
          <li>Open the downloaded file. If Windows says <strong>“Windows protected your PC”</strong>, click <strong>More info</strong> → <strong>Run anyway</strong>.</li>
          <li>The app opens by itself (later, use the <strong>Nursing Exam Room</strong> icon on your desktop). Log in with your code and start the exam there.</li>
        </ol>
      ) : (
        <ol style={{ margin: "0 0 12px", paddingLeft: 20 }}>
          <li>Tap <strong>Download the app</strong> below.</li>
          <li>Open the downloaded file. If asked, allow <strong>Install unknown apps</strong> for your browser, then tap <strong>Install</strong>.</li>
          <li>Open <strong>Nursing Exam Room</strong> from your apps, log in with your code and start the exam there.</li>
        </ol>
      )}
      <a className="btn btn-primary" href={windows ? DESKTOP_DOWNLOAD_URL : APP_DOWNLOAD_URL}><Download size={16} /> Download the app</a>
    </div>
  );
}

const RESUME_KEY = "ccn-exam-resume";

function PrepScreen({ exam, name, code, cam, faceMode, night = false, onStarted, onBack }) {
  const [agreed, setAgreed] = useState(false);
  // Council: all the rules pop up first, before the student can begin.
  const [showRules, setShowRules] = useState(night);
  const [checking, setChecking] = useState(false);
  const [error, setError] = useState("");
  const [roomCheck, setRoomCheck] = useState(false);
  const checks = useRef([]); // ear check / room scan photos, sent once the exam starts
  const maximum = exam.proctor_level === "maximum" && faceMode !== "mic";
  async function begin() {
    setError("");
    enterFullscreen(); // must happen straight from the tap
    await cam.start({ video: faceMode !== "mic" });
    // Fake (virtual) cameras are never allowed.
    const vt = faceMode !== "mic" && cam.getTracks().find(t => t.kind === "video");
    const fake = vt ? virtualCameraLabel(vt.label) : "";
    if (fake) {
      cam.stop(); exitFullscreen();
      setError(`“${fake}” is a fake (virtual) camera, which is not allowed. Close the virtual camera program, choose your real camera in the browser (camera icon in the address bar), then try again.`);
      return;
    }
    if (maximum) { setRoomCheck(true); return; }
    await afterChecks();
  }
  async function afterChecks() {
    setRoomCheck(false);
    if (faceMode !== "full" && faceMode !== "start") { await startWithoutMatch(); return; }
    setChecking(true);
  }
  // Easy/Off: no face matching. Take one photo for the record (if the camera
  // gives a frame in time) and open the exam.
  async function startWithoutMatch() {
    setChecking(true);
    let photo = null;
    for (let i = 0; i < 10 && !photo && faceMode !== "mic"; i++) {
      await new Promise(r => setTimeout(r, 300));
      photo = snapshot(cam.getVideo());
    }
    await verified({ descriptor: null, photo });
  }
  async function verified({ descriptor, photo }) {
    try {
      const session = await api.start(code, exam.id, descriptor, photo);
      onStarted({ ...session, checks: checks.current });
    } catch (e) {
      setError(e.message); setChecking(false); exitFullscreen();
    }
  }
  const ready = (cam.camera === "on" || faceMode === "mic") && cam.mic === "on";
  const allRules = [
    ...(night ? COUNCIL_RULES : []),
    ...rulesFor(exam.proctor_level, faceMode),
    "Use one device only. Opening this exam on another phone, laptop or browser tab locks this one and counts as a warning. Fake (virtual) cameras are not allowed.",
    `You answer one question at a time and can’t go back.${exam.show_answers ? " The correct answer is shown right after you answer." : ""}`,
    `Reaching ${exam.max_warnings} warnings submits your exam automatically.`,
  ];
  return (
    <main className="wrap">
      <Header name={name} />
      <div className="narrow" style={{ maxWidth: 560 }}>
        <button className="btn btn-ghost btn-sm" onClick={() => { cam.stop(); exitFullscreen(); onBack(); }} style={{ marginBottom: 12 }}>← Back</button>
        <h1 className="serif" style={{ fontSize: 22, margin: "0 0 4px" }}>{studentTitle(exam.title)}</h1>
        <p className="muted" style={{ marginTop: 0 }}>
          {exam.question_count} questions · {exam.duration_minutes} minutes
          {exam.per_question_seconds ? ` · ${exam.per_question_seconds} seconds per question` : ""}
          {" · "}{exam.max_warnings} warnings allowed
          {(exam.attempts_allowed || 1) > 1 && ` · attempt ${Math.min((exam.attempts_used || 0) + (exam.session_status === "in_progress" ? 0 : 1), exam.attempts_allowed)} of ${exam.attempts_allowed}`}
        </p>
        {exam.instructions && <div className="card" style={{ marginBottom: 12, whiteSpace: "pre-wrap" }}>{exam.instructions}</div>}
        {showRules && (
          <div className="overlay rules-pop" role="alertdialog" aria-modal="true" aria-labelledby="rp-h">
            <div className="card">
              <div className="rp-devices" id="rp-h"><Smartphone size={22} /> YOU CANNOT USE 2 DEVICES</div>
              <p className="rp-sub">Your code works on <strong>ONE phone or laptop only</strong>. Opening the exam on a second device locks it and counts as a warning. Do not share your code.</p>
              <h3 style={{ margin: "14px 0 6px", fontSize: 16 }}>Exam rules — read before you start</h3>
              <ol className="rp-list">{allRules.map(r => <li key={r}>{r}</li>)}</ol>
              <button className="btn btn-primary btn-full" onClick={() => setShowRules(false)}><CheckCircle2 size={16} /> I have read the rules</button>
            </div>
          </div>
        )}
        <div className="card" style={{ marginBottom: 12 }}>
          <div className="row" style={{ justifyContent: "space-between" }}>
            <strong>Exam rules</strong>
            {night && <button className="btn btn-ghost btn-sm" onClick={() => setShowRules(true)}>Read the rules again</button>}
          </div>
          {night && <div className="rp-devices small"><Smartphone size={16} /> YOU CANNOT USE 2 DEVICES</div>}
          <ul style={{ margin: "8px 0 0", paddingLeft: 18, fontSize: 14 }}>
            {allRules.map(r => <li key={r} style={{ marginBottom: 4 }}>{r}</li>)}
          </ul>
        </div>
        {night && <div style={{ marginBottom: 12 }}><HelpLine name={name} /></div>}
        {error && <div className="banner banner-bad">{error}</div>}
        {roomCheck && ready ? (
          <RoomCheck cam={cam} onDone={photos => { checks.current = photos; afterChecks(); }} />
        ) : !checking || !ready ? (
          <>
            <PermissionHelp camera={cam.camera} mic={cam.mic} />
            <label className="toggle-row" style={{ marginBottom: 12 }}>
              <input type="checkbox" checked={agreed} onChange={e => setAgreed(e.target.checked)} />
              I understand the rules and I am the person registered to code {code}.
            </label>
            <button className="btn btn-primary btn-full" disabled={!agreed || showRules || cam.camera === "starting"} onClick={begin}>
              <ShieldCheck size={16} /> {faceMode === "full" || faceMode === "start" ? <>Verify my face &amp; begin</> : "Begin exam"}
            </button>
          </>
        ) : faceMode === "full" || faceMode === "start" ? (
          <div className="card"><Liveness cam={cam} night={night} onDone={verified} actionLabel="Matching your face and opening the exam" /></div>
        ) : (
          <div className="card" style={{ textAlign: "center" }}><Spinner size={24} /><p className="muted">Opening the exam…</p></div>
        )}
      </div>
    </main>
  );
}

function DoneScreen({ result, name, onBack }) {
  const ok = result.status === "submitted";
  return (
    <main className="wrap">
      <Header name={name} />
      <div className="narrow card" style={{ textAlign: "center" }}>
        {ok ? <CheckCircle2 size={40} color="var(--emerald)" /> : <XCircle size={40} color="var(--red)" />}
        <h1 className="serif" style={{ fontSize: 22, margin: "8px 0 4px" }}>
          {ok ? "Exam submitted" : result.status === "auto_submitted" ? "Exam submitted automatically" : "Exam ended"}
        </h1>
        {result.reason && <p className="muted" style={{ margin: "0 0 10px" }}>{result.reason}</p>}
        {result.show_score
          ? <p style={{ fontSize: 28, fontWeight: 800, margin: "6px 0" }}>{result.score} / {result.total}</p>
          : <p className="muted">Your result will be shared by your administrator.</p>}
        <p className="faint" style={{ fontSize: 13 }}>Answered {result.answered} of {result.total} · {result.warnings} warning{result.warnings === 1 ? "" : "s"} · Your camera is off.</p>
        <button className="btn btn-primary" onClick={onBack}>Back to my exams</button>
      </div>
    </main>
  );
}

// The administrator can give a student their own strictness, warning limit and
// "app only" rule. They replace the exam's own settings for that student.
function withSecurity(data, sec) {
  const security = sec && typeof sec === "object" ? sec : {};
  return {
    ...data,
    security,
    exams: (data.exams || []).map(e => ({
      ...e,
      proctor_level: security.level || e.proctor_level,
      max_warnings: security.max_warnings || e.max_warnings,
    })),
  };
}
function sessionWithSecurity(s, security) {
  if (!security) return s;
  return { ...s, proctor_level: security.level || s.proctor_level, max_warnings: security.max_warnings || s.max_warnings, exempt: Array.isArray(security.exempt) ? security.exempt : [] };
}

export default function StudentApp({ updateReady = false }) {
  // The code is remembered on this device until the student taps Log out, so
  // closing the browser doesn't mean typing it again. Their face is still
  // checked before every exam, so a remembered code alone can't sit an exam.
  const [code, setCode] = useState(() => {
    const linked = codeFromLink();
    if (linked) { try { localStorage.setItem(CODE_KEY, linked); } catch (e) { /* used for this visit only */ } return linked; }
    try { return localStorage.getItem(CODE_KEY) || sessionStorage.getItem(CODE_KEY) || ""; } catch (e) { return ""; }
  });
  const [restoreError, setRestoreError] = useState("");
  const [profile, setProfile] = useState(null);
  const [view, setView] = useState("exams"); // exams | prep | exam | done
  const [exam, setExam] = useState(null);
  const [session, setSession] = useState(null);

  // A newer version went live: reload straight away when the student isn't
  // in the middle of an exam (the update bar asks them otherwise).
  useEffect(() => {
    if (!(updateReady && profile && (view === "exams" || view === "done"))) return undefined;
    let alive = true, t;
    const attempt = async () => {
      if (await newVersionReady()) { if (alive) reloadNow(); } else if (alive) t = setTimeout(attempt, 60000);
    };
    attempt();
    return () => { alive = false; clearTimeout(t); };
  }, [updateReady, profile, view]);
  // While the student is on their exam list, quietly download the face check
  // (about 8 MB, kept by the browser afterwards), so "Start" opens at once
  // even on a weak network.
  useEffect(() => {
    if (!profile || view !== "exams") return undefined;
    const mode = profile.face_mode || "full";
    if (mode === "off" || mode === "mic" || profile.no_face) return undefined;
    const t = setTimeout(() => { loadFaceModels().catch(() => { /* tried again when needed */ }); }, 4000);
    return () => clearTimeout(t);
  }, [profile, view]);
  // During an exam, give them a minute to tap Refresh, then refresh anyway so
  // nobody stays on an old version (answers and time are kept on the server).
  useEffect(() => {
    if (!updateReady || view !== "exam") return undefined;
    let t;
    const attempt = async () => {
      // Only refresh once the new version has downloaded; with a bad signal,
      // stay on this page and try again in a minute.
      if (!(await newVersionReady())) { t = setTimeout(attempt, 60000); return; }
      // Come straight back to this exam after the refresh.
      try { sessionStorage.setItem(RESUME_KEY, exam ? exam.id : ""); } catch (e) { /* ignore */ }
      reloadNow();
    };
    t = setTimeout(attempt, 60000);
    return () => clearTimeout(t);
  }, [updateReady, view, exam]);
  // After an automatic refresh during an exam, open that exam's start screen
  // again so the student only has to tap once to continue.
  // Also when the page is reloaded for any reason: an exam already in progress
  // opens straight away (only on the first load, so "Back" still works).
  const autoResumed = useRef(false);
  useEffect(() => {
    if (!profile || view !== "exams" || autoResumed.current) return;
    autoResumed.current = true;
    let id = "";
    try { id = sessionStorage.getItem(RESUME_KEY) || ""; sessionStorage.removeItem(RESUME_KEY); } catch (e) { /* ignore */ }
    const live = (profile.exams || []).filter(x => x.session_status === "in_progress" && !x.paused);
    const ex = live.find(x => x.id === id) || live[0];
    if (ex) { setExam(ex); setView("prep"); }
  }, [profile, view]);
  const [result, setResult] = useState(null);
  const [loading, setLoading] = useState(!!code);
  const [refreshError, setRefreshError] = useState("");
  const cam = useCamera();

  const [blocked, setBlocked] = useState(false); // code in use on another device
  const refresh = useCallback(async (c = code) => {
    // One device at a time: this device must hold the code (or be allowed to take it).
    const dev = await api.loginDevice(c, loginDeviceId());
    if (dev && dev.blocked) throw new ExamError("second_device");
    const [raw, sec] = await Promise.all([api.login(c), api.mySecurity(c)]);
    const data = withSecurity(raw, sec);
    setProfile(data);
    setRefreshError("");
    return data;
  }, [code]);

  async function login(c) {
    await refresh(c);
    setCode(c);
    try { localStorage.setItem(CODE_KEY, c); } catch (e) {
      try { sessionStorage.setItem(CODE_KEY, c); } catch (e2) { /* not kept across reloads */ }
    }
  }

  function logout() {
    if (code) api.logoutDevice(code, loginDeviceId());
    setBlocked(false);
    cam.stop(); exitFullscreen();
    try { localStorage.removeItem(CODE_KEY); sessionStorage.removeItem(CODE_KEY); } catch (e) { /* ignore */ }
    setCode(""); setProfile(null); setView("exams"); setSession(null);
  }

  // Restore when the site is opened again. A connection problem keeps the code
  // and offers Try again; only a code that's no longer valid logs out.
  function restore() {
    setLoading(true); setRestoreError("");
    refresh(code)
      .catch(e => {
        if (e && e.code === "network") setRestoreError(e.message);
        else if (e && e.code === "second_device") setBlocked(true);
        else logout();
      })
      .finally(() => setLoading(false));
  }
  useEffect(() => {
    if (!code || profile) return;
    restore();
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  // Keep this device signed in (every 30 s, also during an exam). If another
  // device took the code while this one was away, stop here.
  useEffect(() => {
    if (!profile || !code) return undefined;
    const t = setInterval(() => {
      api.loginDevice(code, loginDeviceId()).then(r => { if (r && r.blocked) { cam.stop(); exitFullscreen(); setBlocked(true); } });
    }, 30000);
    return () => clearInterval(t);
  }, [profile, code]); // eslint-disable-line react-hooks/exhaustive-deps

  // Keep the exam list current (start times, pauses, results).
  useEffect(() => {
    if (!profile || view !== "exams") return undefined;
    const t = setInterval(() => refresh().catch(e => setRefreshError(e.message)), 30000);
    return () => clearInterval(t);
  }, [profile, view, refresh]);

  if (loading) return <main className="wrap" style={{ textAlign: "center", paddingTop: 80 }}><Spinner size={28} /></main>;
  if (blocked) {
    return (
      <main className="wrap" style={{ minHeight: "100vh", display: "flex", alignItems: "center" }}>
        <div className="narrow card" style={{ width: "100%", textAlign: "center" }}>
          <div className="brand-mark" style={{ margin: "0 auto 10px", width: 48, height: 48, borderRadius: 14 }}><Smartphone size={24} /></div>
          <h1 className="serif" style={{ fontSize: 20, margin: "0 0 8px" }}>Code in use on another device</h1>
          <p className="muted" style={{ marginTop: 0 }}>
            This code is signed in on another phone or computer. Only one device can use a code at a time.
            Log out on the other device, or close it and wait 2 minutes, then tap <strong>Try again</strong>.
          </p>
          <p className="faint" style={{ fontSize: 13 }}>Lost that device? Message the administrator ({ADMIN_WHATSAPP_DISPLAY}).</p>
          <div className="row" style={{ justifyContent: "center" }}>
            <button className="btn btn-ghost" onClick={logout}>Use a different code</button>
            <button className="btn btn-primary" onClick={() => { setBlocked(false); setProfile(null); restore(); }}><RefreshCw size={16} /> Try again</button>
          </div>
        </div>
      </main>
    );
  }
  if (restoreError && !profile) {
    return (
      <main className="wrap" style={{ minHeight: "100vh", display: "flex", alignItems: "center" }}>
        <div className="narrow card" style={{ width: "100%", textAlign: "center" }}>
          <h1 className="serif" style={{ fontSize: 20, margin: "0 0 8px" }}>Couldn't connect</h1>
          <p className="muted" style={{ marginTop: 0 }}>{restoreError}</p>
          <div className="row" style={{ justifyContent: "center" }}>
            <button className="btn btn-ghost" onClick={logout}>Use a different code</button>
            <button className="btn btn-primary" onClick={restore}><RefreshCw size={16} /> Try again</button>
          </div>
        </div>
      </main>
    );
  }
  if (!profile) return <CodeScreen onLogin={login} />;

  const faceMode = profile.face_mode || "full";
  const appOnly = !!(profile.security && profile.security.app_only);
  const needApp = ((!!profile.require_app || appOnly) && isAndroidBrowser()) ? "android"
    : ((!!profile.require_desktop_app || appOnly) && isWindowsBrowser()) ? "windows" : null;
  const noFace = faceMode === "off" || faceMode === "mic";
  if (noFace && profile.name_needed) {
    return <NameScreen code={code} onDone={() => refresh()} onLogout={logout} />;
  }
  if (!noFace && (profile.face_status === "none" || profile.face_status === "rejected")) {
    return (
      <>
        {profile.face_status === "rejected" && <div className="wrap" style={{ paddingBottom: 0 }}><div className="banner banner-bad">Your last face registration wasn’t approved. Please register again in good light.</div></div>}
        <EnrollScreen name={profile.name} nameNeeded={!!profile.name_needed} code={code} cam={cam} faceMode={faceMode} night={profile.specialty === "council"} onEnrolled={() => refresh()} onLogout={logout} />
      </>
    );
  }

  if (view === "exam" && session) {
    return (
      <ExamScreen cam={cam} session={session} code={code} council={profile.specialty === "council"}
        onFinished={r => { cam.stop(); exitFullscreen(); setResult(r); setView("done"); refresh().catch(() => {}); }} />
    );
  }
  if (view === "done" && result) return <DoneScreen result={result} name={profile.name} onBack={() => setView("exams")} />;
  if (view === "prep" && exam) {
    return <PrepScreen exam={exam} name={profile.name} code={code} cam={cam} faceMode={faceMode} night={profile.specialty === "council"}
      onStarted={s => { setSession(sessionWithSecurity(s, profile.security)); setView("exam"); }} onBack={() => { setView("exams"); refresh().catch(() => {}); }} />;
  }

  return (
    <main className="wrap">
      <Header name={profile.name} onLogout={logout} />
      <h1 className="serif" style={{ fontSize: 24, margin: "0 0 4px" }}>Welcome, {profile.name.split(" ")[0]}</h1>
      {profile.specialty !== "council" && <p className="muted" style={{ margin: "0 0 12px", fontSize: 13.5 }}>{specialtyLabel(profile.specialty)}</p>}
      {faceMode === "full" && profile.face_status === "pending" && (
        <div className="banner banner-warn"><Hourglass size={16} /> Your face registration is waiting for approval. You can start exams once it’s approved.</div>
      )}
      {profile.app_signup && profile.full_access === false && (
        <div className="banner banner-info" style={{ flexWrap: "wrap" }}>
          <Lock size={16} />
          <span style={{ flex: 1, minWidth: 200 }}><strong>Day 1, Day 2 and Day 3 are free.</strong> Subscribe in the CCN Council Prep app (₦4,000 for 6 months or ₦8,000 for 1 year) to unlock every exam, then tap Refresh.</span>
          <a className="btn btn-sm btn-success" href={SUBSCRIBE_URL} target="_blank" rel="noreferrer">Subscribe</a>
        </div>
      )}
      {!profile.app_signup && profile.full_access === false && (profile.exams.some(e => e.session_status && e.session_status !== "in_progress") ? (
        <div className="banner banner-info" style={{ flexWrap: "wrap" }}>
          <CheckCircle2 size={16} />
          <span style={{ flex: 1, minWidth: 200 }}>You have finished the <strong>Test Run</strong> (5 questions). Your full mock exams will appear here once the administrator gives you full access. Message the administrator on WhatsApp ({ADMIN_WHATSAPP_DISPLAY}) to get full access, then tap Refresh.</span>
          <a className="btn btn-sm btn-success" href={`https://wa.me/${ADMIN_WHATSAPP}?text=${encodeURIComponent(`Hello, I have finished the Test Run on the Nursing Exam Room. My name is ${profile.name}. Please give me full access.`)}`} target="_blank" rel="noreferrer">Message admin</a>
        </div>
      ) : (
        <div className="banner banner-warn"><Hourglass size={16} /> Start with the <strong>Test Run</strong> below (5 questions) to see how the exams work. Your full mock exams will appear here once the administrator gives you full access.</div>
      ))}
      {profile.specialty === "council" && <div style={{ marginBottom: 14, display: "flex", flexDirection: "column", gap: 12 }}><TonightTicker exams={profile.exams} /><HelpLine name={profile.name} /><PlanCard code={code} name={profile.name} /><ExamNumberCard code={code} /></div>}
      {profile.specialty !== "council" && !profile.app_signup && !profile.exams.some(e => !e.session_status || e.session_status === "in_progress") && (
        <div className="banner banner-info" style={{ flexWrap: "wrap" }}>
          <Lock size={16} />
          <span style={{ flex: 1, minWidth: 200 }}>The mock exams are closed for now. <strong>Paid for the exams?</strong> They use a different access code, not this one.</span>
          <a className="btn btn-sm btn-primary" href="#/claim" onClick={() => { cam.stop(); }}>Get my exam code</a>
        </div>
      )}
      {refreshError && <div className="banner banner-warn">{refreshError}</div>}
      {needApp && <AppRequired kind={needApp} />}
      <div className="row" style={{ marginBottom: 10 }}>
        <h2 style={{ fontSize: 16, margin: 0 }}>Your exams</h2>
        <span className="spacer" />
        <button className="btn btn-ghost btn-sm" onClick={() => refresh().catch(e => setRefreshError(e.message))}><RefreshCw size={14} /> Refresh</button>
      </div>
      {profile.exams.length === 0 ? (
        <div className="card muted">No exams are scheduled for you right now.</div>
      ) : (
        <div style={{ display: "flex", flexDirection: "column", gap: 12 }}>
          {profile.exams.map(e => (
            <ExamCard key={e.id} exam={e}
              onStart={ex => { if (needApp) { setRefreshError("Install and open the Nursing Exam Room app to start this exam."); return; } if (faceMode === "full" && profile.face_status !== "approved") { setRefreshError("Your face registration must be approved first."); return; } setExam(ex); setView("prep"); }} />
          ))}
        </div>
      )}
    </main>
  );
}
