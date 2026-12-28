import React, { useState, useEffect, useRef, useMemo } from "react";
import { AppCtx, useApp, Card, IconBadge, StatCard, Button, Chip, Modal, SectionHeader, EmptyState, Field } from "./ui/kit.jsx";
import { loadJSON, saveJSON, fetchQuestionBank, fetchStudyNotes, fetchSubscription, setCurrentUserId, applyPendingReferralCode, flushOutbox, watchOutbox } from "./lib/dataStore.js";
import { supabase } from "./lib/supabase.js";
import { clockIsWrong, CLOCK_WARNING_MESSAGE, SESSION_LOST_MESSAGE } from "./lib/authNotice.js";
import AuthScreen, { NewPasswordScreen } from "./screens/AuthScreen.jsx";
import AboutScreen from "./screens/AboutScreen.jsx";
import WelcomeScreen, { welcomeSeen } from "./screens/WelcomeScreen.jsx";
import ExamRoomScreen from "./screens/ExamRoomScreen.jsx";
import LogoMark from "./ui/Logo.jsx";
import SubscribeScreen from "./screens/SubscribeScreen.jsx";
import PaywallGate from "./screens/PaywallGate.jsx";
import NewQuestionsScreen from "./screens/NewQuestionsScreen.jsx";
import SupportScreen, { WHATSAPP_NUMBER, WHATSAPP_DISPLAY, TELEGRAM_URL, TELEGRAM_HANDLE } from "./screens/SupportScreen.jsx";
import UpsellModal from "./screens/UpsellModal.jsx";
import StudyPlannerScreen, { TodayPlanCard } from "./screens/StudyPlannerScreen.jsx";
import { SpacedReviewScreen, ReviewDueCard, WeeklyMockScreen, PictureQuizScreen, ProgressReportScreen, SchoolDashboardScreen, ExplainButtons, ReferralRewardsNote, submitWeeklyResult } from "./screens/NurseTools3Screens.jsx";
import { DrugCalcScreen, SbarScreen, QotdScreen, QotdCard, PastQuestionsScreen, CertificateScreen, OfflineScreen } from "./screens/NurseTools2Screens.jsx";
import { DrugGuideScreen, ReadinessScreen, CarePlanScreen, GlossaryScreen, LogbookScreen, AchievementsScreen, FocusTimerScreen, NurseToolkit } from "./screens/NurseToolsScreens.jsx";
import SchoolPicker from "./ui/SchoolPicker.jsx";
import { PROGRAMME, viewEnabled } from "./programmes.js";
import HeroArt from "./ui/HeroArt.jsx";
import { isPushSupported, isPushSubscribed, subscribeToPush, unsubscribeFromPush } from "./lib/push.js";
import {
  Home, ClipboardList, Layers, BookOpen, Bookmark, BarChart3, Trophy, User,
  Search, Sun, Moon, Clock, Flag, ChevronLeft, ChevronRight, CheckCircle2, XCircle,
  Calculator, Type, Award, TrendingUp, Zap, RotateCcw, Menu, X, Star, Target,
  Calendar, ListChecks, RefreshCw, GraduationCap, Mail, Camera, Shuffle,
  PlayCircle, PauseCircle, ArrowRight, Sparkles, Flame, ChevronDown, ChevronUp,
  Grid3x3, Hash, Timer as TimerIcon, TrendingDown, Medal, Crown, Lock,
  Stethoscope, Microscope, Info, Compass, ClipboardCheck, BadgePlus, LifeBuoy, CalendarCheck, Bell, BellOff, WifiOff, Download, Share,
  LayoutDashboard, Copy, Gift, Eye, Heart, Send,
  Pill, FlaskConical, ClipboardPen, BookA, NotebookPen, MessagesSquare, HelpCircle, ScrollText,
  Repeat, Share2, Image as ImageIcon, Users,
} from "lucide-react";
import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, LineChart, Line } from "recharts";
// Bigger screens load only when first opened, so the first download is smaller
// on slow mobile data. A failed download retries once by itself, then shows a
// Try again button instead of crashing the app.
function lazyScreen(loader) {
  const make = () => React.lazy(() => loader().catch(() => new Promise(r => setTimeout(r, 1500)).then(loader)));
  let Lazy = make();
  return function LazyScreen(props) {
    const [attempt, setAttempt] = useState(0);
    return (
      <ScreenBoundary key={attempt} onRetry={() => { Lazy = make(); setAttempt(a => a + 1); }}>
        <React.Suspense fallback={<ScreenLoading />}><Lazy {...props} /></React.Suspense>
      </ScreenBoundary>
    );
  };
}

class ScreenBoundary extends React.Component {
  constructor(props) { super(props); this.state = { failed: false }; }
  static getDerivedStateFromError() { return { failed: true }; }
  render() { return this.state.failed ? <ScreenRetry onRetry={this.props.onRetry} /> : this.props.children; }
}

function ScreenLoading() {
  const { t } = useApp();
  return (
    <div role="status" style={{ display: "flex", alignItems: "center", justifyContent: "center", gap: 10, padding: "60px 0", color: t.textMuted, fontSize: 13.5, fontWeight: 600 }}>
      <span className="screen-spinner" style={{ width: 18, height: 18, borderRadius: "50%", border: `2.5px solid ${t.cardBorder}`, borderTopColor: t.navy }} />
      Loading…
    </div>
  );
}

function ScreenRetry({ onRetry }) {
  const { t } = useApp();
  return (
    <div style={{ textAlign: "center", padding: "48px 20px", background: t.card, border: `1px solid ${t.cardBorder}`, borderRadius: 16 }}>
      <WifiOff size={28} color={t.textMuted} />
      <div style={{ fontSize: 16, fontWeight: 800, color: t.text, margin: "10px 0 6px" }}>This page didn't load</div>
      <div style={{ fontSize: 13.5, color: t.textMuted, marginBottom: 16 }}>Your connection may be weak. Check your data or Wi-Fi and try again.</div>
      <button type="button" onClick={onRetry} className="press" style={{ background: t.navy, color: "#fff", border: "none", borderRadius: 12, padding: "11px 22px", fontSize: 14, fontWeight: 700, cursor: "pointer", display: "inline-flex", alignItems: "center", gap: 8 }}>
        <RefreshCw size={15} /> Try again
      </button>
    </div>
  );
}

const AdminOverviewScreen = lazyScreen(() => import("./screens/AdminOverviewScreen.jsx"));
const AdminReviewScreen = lazyScreen(() => import("./screens/AdminReviewScreen.jsx"));
const AdminQuestionsScreen = lazyScreen(() => import("./screens/AdminQuestionsScreen.jsx"));
const AdminResultsScreen = lazyScreen(() => import("./screens/AdminResultsScreen.jsx"));
const AdminUsersScreen = lazyScreen(() => import("./screens/AdminUsersScreen.jsx"));
const OSCEScreen = lazyScreen(() => import("./screens/OSCEScreen.jsx"));
const VivaScreen = lazyScreen(() => import("./screens/VivaScreen.jsx"));
const TopicsScreen = lazyScreen(() => import("./screens/TopicsScreen.jsx"));
const LearningScreen = lazyScreen(() => import("./screens/LearningScreen.jsx"));
const MidwiferyScreen = lazyScreen(() => import("./screens/MidwiferyScreen.jsx"));
const CalculatorsScreen = lazyScreen(() => import("./screens/CalculatorsScreen.jsx"));
const AdminNotifyScreen = lazyScreen(() => import("./screens/AdminNotifyScreen.jsx"));

// Filled at login from the server (or the copy saved on this device; see
// fetchQuestionBank). The bank used to be built into the app as well, which
// added about 220 KB (compressed) to the first download on slow mobile data.
export let QUESTION_BANK = [];
let STUDY_NOTES = [];
// (imports are prepended separately at file assembly time)

function computeCategoryList(bank) {
  return Array.from(new Set(bank.map(q => q.category)))
    .map(name => ({
      name,
      icon: bank.find(q => q.category === name).categoryIcon,
      count: bank.filter(q => q.category === name).length,
    }))
    .sort((a, b) => b.count - a.count);
}
export let CATEGORY_LIST = [];

const LETTERS = ["A", "B", "C", "D"];

function shuffle(arr, seed) {
  let a = arr.slice();
  let s = seed;
  function rnd() { s |= 0; s = (s + 0x6D2B79F5) | 0; let t = Math.imul(s ^ (s >>> 15), 1 | s); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; }
  for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rnd() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
  return a;
}

function dailySeed() {
  const d = new Date();
  return d.getFullYear() * 10000 + (d.getMonth() + 1) * 100 + d.getDate();
}

function buildQuizSet(count, categoryFilter, seed, idPool) {
  let pool = idPool ? QUESTION_BANK.filter(q => idPool.includes(q.id)) : (categoryFilter === "All" ? QUESTION_BANK : QUESTION_BANK.filter(q => q.category === categoryFilter));
  let picked = shuffle(pool, seed).slice(0, Math.min(count, pool.length));
  return picked.map((q, i) => {
    const order = shuffle([0, 1, 2, 3], seed + i * 7 + 3);
    const opts = order.map(oi => q.opts[oi]);
    const ansIdx = order.indexOf(q.ansIdx);
    return { ...q, opts, ansIdx };
  });
}

// Builds a weighted-random pool of question IDs spanning every category (course),
// used for the Paper 1 / Paper 2 mock exam mode so a 250-question paper still
// draws proportionally from every part of the curriculum rather than clustering
// in the largest categories.
function buildPaperIdPool(seed, targetCount) {
  const cats = CATEGORY_LIST;
  if (!cats.length) return [];
  const minPerCat = 3;
  let remaining = targetCount;
  const alloc = {};
  cats.forEach(c => { const m = Math.min(minPerCat, c.count); alloc[c.name] = m; remaining -= m; });

  if (remaining > 0) {
    const weights = cats.map(c => Math.max(0, c.count - alloc[c.name]));
    const totalWeight = weights.reduce((a, b) => a + b, 0) || 1;
    let distributed = 0;
    cats.forEach((c, i) => {
      const room = c.count - alloc[c.name];
      const add = Math.min(Math.floor(remaining * weights[i] / totalWeight), room);
      alloc[c.name] += add;
      distributed += add;
    });
    let leftover = remaining - distributed;
    let guard = 0;
    while (leftover > 0 && guard < 100000) {
      guard++;
      const c = cats[guard % cats.length];
      if (alloc[c.name] < c.count) { alloc[c.name]++; leftover--; }
    }
  }

  let pool = [];
  cats.forEach((c, i) => {
    const catQs = QUESTION_BANK.filter(q => q.category === c.name);
    const picked = shuffle(catQs, seed + i * 97 + 13).slice(0, alloc[c.name]);
    pool = pool.concat(picked.map(q => q.id));
  });
  return pool;
}

function formatTime(sec) {
  const h = Math.floor(sec / 3600);
  const m = Math.floor((sec % 3600) / 60).toString().padStart(2, "0");
  const s = Math.floor(sec % 60).toString().padStart(2, "0");
  return h > 0 ? `${h}:${m}:${s}` : `${m}:${s}`;
}

function estimateMinutes(count) { return Math.round(count * 0.75); }

function dateKey(iso) { return new Date(iso).toISOString().slice(0, 10); }

function computeStreak(history) {
  if (!history.length) return 0;
  const days = Array.from(new Set(history.map(h => dateKey(h.date)))).sort().reverse();
  let streak = 0;
  let cursor = new Date();
  for (let i = 0; i < days.length; i++) {
    const expected = new Date(cursor);
    expected.setDate(expected.getDate() - i);
    const key = expected.toISOString().slice(0, 10);
    if (days.includes(key)) streak++;
    else if (i === 0) continue;
    else break;
  }
  return streak;
}

// ===== Persistent storage: real Supabase-backed implementation, see src/lib/dataStore.js =====

// ===== Theme tokens =====
const THEME = {
  light: {
    bg: "#F4F6F8", bgAlt: "#FFFFFF", card: "#FFFFFF", cardBorder: "#E4E8EC",
    text: "#0B1F33", textMuted: "#5B6B7C", textFaint: "#8B98A6",
    navy: PROGRAMME.brand.main, navyDark: PROGRAMME.brand.dark, navySoft: PROGRAMME.brand.soft,
    emerald: "#1B8A5A", emeraldSoft: "#E6F5EE",
    red: "#C0392B", redSoft: "#FCEAE8",
    amber: "#B8860B", amberSoft: "#FBF3DF",
    shadow: "0 1px 2px rgba(11,31,51,0.06), 0 4px 16px rgba(11,31,51,0.06)",
    shadowLg: "0 8px 30px rgba(11,31,51,0.10)",
  },
  dark: {
    bg: "#0B1420", bgAlt: "#111C2B", card: "#131E2E", cardBorder: "#233246",
    text: "#EAF0F6", textMuted: "#9FB0C2", textFaint: "#6C7C8D",
    navy: PROGRAMME.brand.darkMain, navyDark: PROGRAMME.brand.main, navySoft: PROGRAMME.brand.darkSoft,
    emerald: "#39C88B", emeraldSoft: "#0F2A20",
    red: "#F0685C", redSoft: "#2E1616",
    amber: "#E0B84A", amberSoft: "#2B2412",
    shadow: "0 1px 2px rgba(0,0,0,0.3), 0 4px 20px rgba(0,0,0,0.35)",
    shadowLg: "0 8px 34px rgba(0,0,0,0.45)",
  }
};

function GlobalStyle({ t }) {
  return (
    <style>{`
      * { box-sizing: border-box; }
      body { margin: 0; font-family: 'Manrope', system-ui, -apple-system, 'Segoe UI', Roboto, sans-serif; -webkit-font-smoothing: antialiased; }
      .f-sans { font-family: 'Manrope', system-ui, sans-serif; }
      .f-serif { font-family: 'Manrope', system-ui, sans-serif; letter-spacing: -0.02em; }
      .f-mono { font-family: 'JetBrains Mono', monospace; }
      .scroll-thin::-webkit-scrollbar { width: 6px; height: 6px; }
      .scroll-thin::-webkit-scrollbar-thumb { background: ${t.cardBorder}; border-radius: 3px; }
      .card-hover { transition: transform 0.18s ease, box-shadow 0.18s ease, border-color 0.18s ease; }
      .card-hover:hover { transform: translateY(-2px); box-shadow: ${t.shadowLg}; }
      .press { transition: transform 0.1s ease; }
      .press:active { transform: scale(0.97); }
      .fade-in { animation: fadeIn 0.3s ease; }
      .slide-up { animation: slideUp 0.35s cubic-bezier(0.16,1,0.3,1); }
      .pop { animation: pop 0.25s cubic-bezier(0.34,1.56,0.64,1); }
      @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
      @keyframes slideUp { from { opacity: 0; transform: translateY(14px); } to { opacity: 1; transform: translateY(0); } }
      @keyframes pop { from { opacity: 0; transform: scale(0.92); } to { opacity: 1; transform: scale(1); } }
      .screen-spinner { display: inline-block; animation: spin 0.8s linear infinite; }
      @keyframes spin { to { transform: rotate(360deg); } }
      @keyframes shimmer { 0% { background-position: -200px 0; } 100% { background-position: 200px 0; } }
      .ecg-pulse { stroke-dasharray: 34 480; animation: ecgTravel 3.6s linear infinite; }
      @keyframes ecgTravel { from { stroke-dashoffset: 480; } to { stroke-dashoffset: -34; } }
      .tile-watermark { transition: transform 0.25s ease, opacity 0.25s ease; }
      .card-hover:hover .tile-watermark { transform: scale(1.08) rotate(-4deg); opacity: 0.12 !important; }
      ::selection { background: ${t.navy}33; }
      button { font-family: inherit; }
      input, textarea { font-family: inherit; }
      button:focus-visible, [tabindex]:focus-visible { outline: 2px solid ${t.navy}; outline-offset: 2px; }
      @media (prefers-reduced-motion: reduce) { .card-hover, .press, .fade-in, .slide-up, .pop, .ecg-pulse { animation: none !important; transition: none !important; } }
    `}</style>
  );
}

function ProgressRing({ pct, size = 148, stroke = 14, color, trackColor, label, sub, light = false }) {
  const { t } = useApp();
  const r = (size - stroke) / 2;
  const c = 2 * Math.PI * r;
  const offset = c - (Math.min(100, Math.max(0, pct)) / 100) * c;
  const ringColor = color || (pct >= 50 ? t.emerald : t.red);
  return (
    <div style={{ position: "relative", width: size, height: size }}>
      <svg width={size} height={size} style={{ transform: "rotate(-90deg)" }}>
        <circle cx={size / 2} cy={size / 2} r={r} fill="none" stroke={trackColor || (light ? "rgba(255,255,255,0.18)" : t.cardBorder)} strokeWidth={stroke} />
        <circle cx={size / 2} cy={size / 2} r={r} fill="none" stroke={ringColor} strokeWidth={stroke}
          strokeDasharray={c} strokeDashoffset={offset} strokeLinecap="round"
          style={{ transition: "stroke-dashoffset 0.9s cubic-bezier(0.16,1,0.3,1)" }} />
      </svg>
      <div style={{ position: "absolute", inset: 0, display: "flex", flexDirection: "column", alignItems: "center", justifyContent: "center" }}>
        <div className="f-mono" style={{ fontSize: size * 0.22, fontWeight: 800, color: light ? "#fff" : t.text, lineHeight: 1 }}>{pct}%</div>
        {label && <div style={{ fontSize: 11, color: light ? "rgba(255,255,255,0.75)" : t.textMuted, marginTop: 4, fontWeight: 600 }}>{label}</div>}
        {sub && <div style={{ fontSize: 10.5, color: t.textFaint, marginTop: 1 }}>{sub}</div>}
      </div>
    </div>
  );
}

function Toggle({ on, onClick, label }) {
  const { t } = useApp();
  return (
    <div onClick={onClick} style={{ display: "flex", alignItems: "center", gap: 10, cursor: "pointer" }}>
      {label && <span style={{ fontSize: 13.5, color: t.text, fontWeight: 600 }}>{label}</span>}
      <div style={{ width: 40, height: 22, borderRadius: 999, background: on ? t.navy : t.cardBorder, position: "relative", transition: "background 0.2s" }}>
        <div style={{ width: 18, height: 18, borderRadius: "50%", background: "#fff", position: "absolute", top: 2, left: on ? 20 : 2, transition: "left 0.2s", boxShadow: "0 1px 3px rgba(0,0,0,0.3)" }} />
      </div>
    </div>
  );
}
function InstallAppBanner() {
  const { t, canInstall, isAppInstalled, promptInstall } = useApp();
  // Closing it hides it for two weeks, not forever: an installed app keeps the
  // login much longer (iPhone Safari wipes a website's saved login after about
  // 7 days without a visit; Home Screen apps are exempt).
  const [dismissed, setDismissed] = useState(() => {
    try {
      const v = localStorage.getItem("install-banner-dismissed");
      return !!v && v !== "1" && Date.now() - Number(v) < 14 * 24 * 3600 * 1000;
    } catch (e) { return false; }
  });
  const [showIOSHelp, setShowIOSHelp] = useState(false);
  const isIOS = /iPad|iPhone|iPod/.test(navigator.userAgent) && !window.MSStream;

  if (isAppInstalled || dismissed) return null;
  if (!canInstall && !isIOS) return null;

  function dismiss() {
    setDismissed(true);
    try { localStorage.setItem("install-banner-dismissed", String(Date.now())); } catch (e) { /* storage blocked */ }
  }

  return (
    <>
      <Card style={{ padding: "14px 18px", marginBottom: 22, display: "flex", alignItems: "center", justifyContent: "space-between", gap: 14, background: t.navySoft, border: `1px solid ${t.navy}22` }}>
        <div style={{ display: "flex", alignItems: "center", gap: 12 }}>
          <IconBadge icon={Download} color={t.navy} bg={t.card} size={38} />
          <div>
            <div style={{ fontSize: 13.5, fontWeight: 700, color: t.text }}>Install this app</div>
            <div style={{ fontSize: 11.5, color: t.textFaint }}>Add it to your home screen to stay logged in, open it faster and use it offline</div>
          </div>
        </div>
        <div style={{ display: "flex", alignItems: "center", gap: 8, flexShrink: 0 }}>
          <button onClick={dismiss} className="press" style={{ background: "none", border: "none", cursor: "pointer", padding: 4 }}>
            <X size={16} color={t.textFaint} />
          </button>
          <Button size="sm" variant="soft" onClick={() => canInstall ? promptInstall() : setShowIOSHelp(true)}>Install</Button>
        </div>
      </Card>
      {showIOSHelp && (
        <Modal onClose={() => setShowIOSHelp(false)} width={340}>
          <div className="f-serif" style={{ fontSize: 17, fontWeight: 700, marginBottom: 10, color: t.text }}>Install on iPhone / iPad</div>
          <div style={{ fontSize: 13, color: t.textMuted, lineHeight: 1.9 }}>
            <div style={{ display: "flex", alignItems: "center", gap: 8 }}>1. Tap the <Share size={14} color={t.navy} /> <strong>Share</strong> icon at the bottom of Safari</div>
            <div>2. Scroll down and tap <strong>"Add to Home Screen"</strong></div>
            <div>3. Tap <strong>"Add"</strong> in the top right</div>
          </div>
          <Button full variant="primary" style={{ marginTop: 16 }} onClick={() => setShowIOSHelp(false)}>Got it</Button>
        </Modal>
      )}
    </>
  );
}

// JUTH students are excluded from the private-class promotion.
const isJuth = p => /\bJUTH\b|Jos University Teaching Hospital/i.test(`${p?.school || ""} ${p?.hospital || ""}`);
// Change this id to show a new private-class announcement to everyone again.
const CLASS_POPUP_ID = "private-class-2026-11";
const CLASS_WA_TEXT = "Hello, I want to join the one-week private preparation class.";

function PrivateClassPopup() {
  const { t, profile, isAdmin } = useApp();
  const [open, setOpen] = useState(false);
  useEffect(() => {
    // Admins always see it once (as a preview), even if their own profile says JUTH.
    if (!["ccn", "periop", "anaes", "neph"].includes(PROGRAMME.id)) return; // the class covers these four
    if (!profile?.email || (!isAdmin && isJuth(profile))) return;
    let seen = false;
    try { seen = localStorage.getItem(CLASS_POPUP_ID) === "1"; } catch { /* storage blocked */ }
    if (!seen) { const id = setTimeout(() => setOpen(true), 1200); return () => clearTimeout(id); }
  }, [isAdmin, profile]);
  function close() { setOpen(false); try { localStorage.setItem(CLASS_POPUP_ID, "1"); } catch { /* ignore */ } }
  if (!open) return null;
  return (
    <Modal onClose={close} width={420}>
      <div style={{ textAlign: "center" }}>
        <IconBadge icon={CalendarCheck} color={t.amber} bg={t.amberSoft} size={52} />
        <div className="f-serif" style={{ fontSize: 20, fontWeight: 700, color: t.text, margin: "12px 0 6px" }}>One-Week Private Preparation Class</div>
        <div style={{ fontSize: 13, color: t.textMuted, lineHeight: 1.6, marginBottom: 12 }}>
          New batch now open for <b>Critical Care, Perioperative, Anaesthesia and Nephrology Nursing</b>.
        </div>
        <div style={{ textAlign: "left", fontSize: 13, color: t.text, lineHeight: 1.75, background: t.bgAlt, borderRadius: 12, padding: "10px 14px", marginBottom: 14 }}>
          ✓ Full timed mock exams every day<br />
          ✓ Your whole curriculum with council-style past questions<br />
          ✓ Answers and explanations after every question<br />
          ✓ Free 5-question Test Run before you join
        </div>
        <a href={`https://wa.me/${WHATSAPP_NUMBER}?text=${encodeURIComponent(CLASS_WA_TEXT)}`} target="_blank" rel="noopener noreferrer"
           onClick={close} style={{ display: "block", textDecoration: "none", background: "#25D366", color: "#fff", fontWeight: 700, fontSize: 14.5, padding: "12px 16px", borderRadius: 12, marginBottom: 8 }}>
          Chat with the admin on WhatsApp ({WHATSAPP_DISPLAY})
        </a>
        <button type="button" onClick={close} style={{ background: "none", border: "none", color: t.textFaint, fontSize: 13, cursor: "pointer", padding: 6 }}>Not now</button>
      </div>
    </Modal>
  );
}

// Members who never chose a school get a one-tap way to add it on Home.
function SchoolNudge() {
  const { t, profile, setProfile } = useApp();
  const [open, setOpen] = useState(false);
  const [school, setSchool] = useState("");
  const [hidden, setHidden] = useState(false);
  if (profile.school || hidden) return null;
  function save() {
    const next = { ...profile, school: school.trim() };
    setProfile(next);
    saveJSON("profile", next, false);
  }
  return (
    <Card style={{ padding: 16, marginBottom: 18, border: `1.5px solid ${t.navy}33` }}>
      <div style={{ display: "flex", alignItems: "center", gap: 12 }}>
        <IconBadge icon={GraduationCap} color={t.navy} bg={t.navySoft} size={40} />
        <div style={{ flex: 1, minWidth: 0 }}>
          <div style={{ fontSize: 14, fontWeight: 800, color: t.text }}>Which school are you in?</div>
          <div style={{ fontSize: 12, color: t.textMuted }}>One tap. It helps us add content for your school.</div>
        </div>
        {!open && <button type="button" onClick={() => setOpen(true)} className="press" style={{ background: t.navy, color: "#fff", border: "none", borderRadius: 10, padding: "9px 14px", fontSize: 13, fontWeight: 700, cursor: "pointer" }}>Choose</button>}
        <button type="button" aria-label="Not now" onClick={() => setHidden(true)} style={{ background: "none", border: "none", cursor: "pointer", color: t.textFaint, padding: 4, display: "flex" }}><X size={16} /></button>
      </div>
      {open && (
        <div style={{ marginTop: 14 }}>
          <SchoolPicker value={school} onChange={setSchool} />
          <div style={{ marginTop: 12 }}>
            <Button variant="primary" full disabled={!school.trim()} onClick={save}>Save my school</Button>
          </div>
        </div>
      )}
    </Card>
  );
}

function HomeScreen({ go, startQuiz }) {
  const { t, profile, bookmarks, history, wrongBank, streak, isAdmin, freeAccessOpen, isSubscribed } = useApp();
  const preCouncilCount = QUESTION_BANK.filter(q => q.category === "Pre-Council").length;
  const totalAttempts = history.length;
  const avgPct = totalAttempts ? Math.round(history.reduce((s, h) => s + h.pct, 0) / totalAttempts) : 0;
  const inProgress = useApp().inProgress;
  const hideScore = isAdmin && profile.showScoreOnDashboard === false;
  const hour = new Date().getHours();
  const greeting = hour < 12 ? "Good morning" : hour < 17 ? "Good afternoon" : "Good evening";

  return (
    <div className="fade-in">
      {/* Hero: greeting, progress and the main action */}
      <div style={{
        background: `radial-gradient(circle at 90% 0%, ${PROGRAMME.brand.bright} 0%, ${PROGRAMME.brand.main} 48%, ${PROGRAMME.brand.deep} 100%)`,
        borderRadius: 24, padding: "22px 20px 18px", marginBottom: 18, color: "#fff", position: "relative", overflow: "hidden",
      }}>
        <div style={{ display: "flex", alignItems: "center", gap: 16 }}>
          <div style={{ flex: 1, minWidth: 0 }}>
            <div style={{ fontSize: 13.5, opacity: 0.8, fontWeight: 600 }}>{greeting}{profile.name ? `, ${profile.name.split(" ")[0]}` : ""} 👋</div>
            <div style={{ fontSize: 24, fontWeight: 800, lineHeight: 1.2, letterSpacing: -0.5, margin: "4px 0 0" }}>Ready for today's practice?</div>
          </div>
          {!hideScore && <ProgressRing pct={avgPct} size={78} stroke={8} label="Avg" light />}
        </div>
        <div style={{ margin: "14px 0 0" }}><HeroArt id={PROGRAMME.id} brand={PROGRAMME.brand} label={PROGRAMME.unit} photos={PROGRAMME.photos} /></div>
        {freeAccessOpen && !isSubscribed && (
          <div style={{ marginTop: 12, padding: "9px 12px", borderRadius: 12, background: "rgba(255,255,255,0.16)", border: "1px solid rgba(255,255,255,0.22)", fontSize: 13, fontWeight: 700, lineHeight: 1.4 }}>
            🎉 Everything is free for everyone until Saturday 12 December, midnight. Enjoy!
          </div>
        )}
        <div style={{ display: "flex", gap: 8, flexWrap: "wrap", margin: "14px 0 16px" }}>
          {[[ClipboardList, `${totalAttempts} exam${totalAttempts === 1 ? "" : "s"} taken`], [Flame, `${streak || 0}-day streak`], [Bookmark, `${bookmarks.length} saved`]].map(([I, txt], i) => (
            <div key={i} style={{ display: "flex", alignItems: "center", gap: 6, background: "rgba(255,255,255,0.12)", border: "1px solid rgba(255,255,255,0.14)", padding: "6px 10px", borderRadius: 999, fontSize: 12.5, fontWeight: 700 }}>
              <I size={14} color={i === 1 ? "#FFB84D" : PROGRAMME.brand.chip} /> {txt}
            </div>
          ))}
        </div>
        <div style={{ display: "flex", gap: 10, flexWrap: "wrap" }}>
          <button onClick={() => go("setup")} className="press" style={{ flex: "1 1 160px", display: "flex", alignItems: "center", justifyContent: "center", gap: 8, padding: "13px 16px", borderRadius: 14, border: "none", background: "#34C77B", color: "#062A1A", fontWeight: 800, fontSize: 15, cursor: "pointer" }}>
            <PlayCircle size={18} /> Start Mock Exam
          </button>
          {inProgress && (
            <button onClick={() => go("quiz-resume")} className="press" style={{ flex: "1 1 140px", display: "flex", alignItems: "center", justifyContent: "center", gap: 8, padding: "13px 16px", borderRadius: 14, border: "1px solid rgba(255,255,255,0.3)", background: "rgba(255,255,255,0.12)", color: "#fff", fontWeight: 700, fontSize: 14.5, cursor: "pointer" }}>
              <RotateCcw size={17} /> Continue exam
            </button>
          )}
        </div>
        <svg viewBox="0 0 460 40" preserveAspectRatio="none" style={{ width: "100%", height: 22, marginTop: 14, display: "block" }}>
          <polyline points="0,22 130,22 150,6 168,34 186,22 460,22" fill="none" stroke="rgba(255,255,255,0.12)" strokeWidth="2" />
          <polyline className="ecg-pulse" points="0,22 130,22 150,6 168,34 186,22 460,22" fill="none" stroke="#34C77B" strokeWidth="2.5" strokeLinecap="round" />
        </svg>
      </div>

      <InstallAppBanner />
      <RenewalBanner go={go} />
      <SchoolNudge />

      {/* Featured: the big four */}
      <div style={{ display: "grid", gridTemplateColumns: "repeat(2, minmax(0, 1fr))", gap: 12, marginBottom: 22 }}>
        {PROGRAMME.features.learning
          ? <FeatureCard icon={GraduationCap} title="Learning" text="Lectures explained in simple words" grad="linear-gradient(145deg, #1FA866 0%, #0F6B41 100%)" onClick={() => go("learning")} />
          : <FeatureCard icon={ClipboardList} title="Mock Exam" text="Pick a topic, number and time" grad="linear-gradient(145deg, #1FA866 0%, #0F6B41 100%)" onClick={() => go("setup")} />}
        {PROGRAMME.features.examRoom
          ? <FeatureCard icon={ClipboardCheck} title="Exam Room" text="Timed exams · Days 1–3 free" grad="linear-gradient(145deg, #F0A030 0%, #B8660B 100%)" onClick={() => go("examroom")} />
          : <FeatureCard icon={Sparkles} title="Daily Challenge" text="10 fresh questions a day" grad="linear-gradient(145deg, #F0A030 0%, #B8660B 100%)" onClick={() => go("daily")} />}
        {preCouncilCount > 0
          ? <FeatureCard icon={Award} title="Pre-Council" text={`${preCouncilCount} past questions`} grad={`linear-gradient(145deg, ${PROGRAMME.brand.bright} 0%, ${PROGRAMME.brand.main} 100%)`} onClick={() => go("setup", { category: "Pre-Council" })} />
          : <FeatureCard icon={Award} title="Mock Papers" text="Full Paper 1 and Paper 2" grad={`linear-gradient(145deg, ${PROGRAMME.brand.bright} 0%, ${PROGRAMME.brand.main} 100%)`} onClick={() => go("papers")} />}
        {PROGRAMME.features.osce
          ? <FeatureCard icon={Stethoscope} title="OSCE & Viva" text="Procedures and instruments" grad="linear-gradient(145deg, #8E4BC2 0%, #5B2C83 100%)" onClick={() => go("osce")} />
          : <FeatureCard icon={Layers} title="Flashcards" text="Quick memory practice" grad="linear-gradient(145deg, #8E4BC2 0%, #5B2C83 100%)" onClick={() => go("flashcards")} />}
      </div>

      {PROGRAMME.features.midwifery && (
        <div onClick={() => go("midwifery")} role="button" tabIndex={0} onKeyDown={e => { if (e.key === "Enter") go("midwifery"); }} className="card-hover press"
          style={{ display: "flex", alignItems: "center", gap: 14, padding: "14px 16px", borderRadius: 18, marginBottom: 14, cursor: "pointer", color: "#fff", background: "linear-gradient(135deg, #C2417A 0%, #8E2C5E 100%)" }}>
          <div style={{ width: 44, height: 44, borderRadius: 12, background: "rgba(255,255,255,0.22)", display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0, fontSize: 24 }}>🤰</div>
          <div style={{ flex: 1, minWidth: 0 }}>
            <div style={{ fontSize: 16, fontWeight: 800 }}>Midwifery Section</div>
            <div style={{ fontSize: 12.5, opacity: 0.92, lineHeight: 1.35 }}>Midwifery lessons, questions, OSCE and equipment in one place</div>
          </div>
        </div>
      )}

      {/* Clinical calculators (free) */}
      <div onClick={() => go("calculators")} role="button" tabIndex={0} onKeyDown={e => { if (e.key === "Enter") go("calculators"); }} className="card-hover press"
        style={{ display: "flex", alignItems: "center", gap: 14, padding: "14px 16px", borderRadius: 18, marginBottom: 22, cursor: "pointer", color: "#fff", background: "linear-gradient(135deg, #D9534F 0%, #E07B39 55%, #F0A030 100%)" }}>
        <div style={{ width: 44, height: 44, borderRadius: 12, background: "rgba(255,255,255,0.22)", display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0 }}><Calculator size={22} /></div>
        <div style={{ flex: 1, minWidth: 0 }}>
          <div style={{ fontSize: 16, fontWeight: 800 }}>Clinical Calculators</div>
          <div style={{ fontSize: 12.5, opacity: 0.92, lineHeight: 1.35 }}>Fluids, burns (Parkland), drip rate, drug doses, infusions, GCS, ABG and more</div>
        </div>
        <ChevronRight size={20} />
      </div>

      <TodayPlanCard go={go} />

      {PROGRAMME.features.nurseTools && <ReviewDueCard go={go} />}
      {PROGRAMME.features.nurseTools && <QotdCard go={go} />}
      {PROGRAMME.features.nurseTools && <NurseToolkit go={go} />}

      {/* Practise */}
      <SectionHeader icon={Zap} title="Practise" />
      <div style={{ display: "grid", gridTemplateColumns: "repeat(3, minmax(0, 1fr))", gap: 10, marginBottom: 24 }}>
        <QuickTile icon={ClipboardList} label="Mock Exam" color={t.navy} bg={t.navySoft} onClick={() => go("setup")} />
        <QuickTile icon={Grid3x3} label="Categories" color={t.emerald} bg={t.emeraldSoft} onClick={() => go("categories")} />
        <QuickTile icon={Sparkles} label="Daily" color={t.amber} bg={t.amberSoft} onClick={() => go("daily")} />
        <QuickTile icon={Shuffle} label="Random" color={t.emerald} bg={t.emeraldSoft} onClick={() => go("random")} />
        <QuickTile icon={Layers} label="Flashcards" color={t.red} bg={t.redSoft} onClick={() => go("flashcards")} />
        {PROGRAMME.features.studyNotes && <QuickTile icon={BookOpen} label="Notes" color={t.navy} bg={t.navySoft} onClick={() => go("notes")} />}
        <QuickTile icon={XCircle} label="Wrong" desc={`${Object.keys(wrongBank).length}`} color={t.red} bg={t.redSoft} onClick={() => go("wrongreview")} />
        <QuickTile icon={BarChart3} label="Progress" color={t.emerald} bg={t.emeraldSoft} onClick={() => go("performance")} />
        <QuickTile icon={Trophy} label="Ranking" color={t.amber} bg={t.amberSoft} onClick={() => go("leaderboard")} />
      </div>

      {/* Help and private class, side by side */}
      <PrivateClassPopup />
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(240px, 1fr))", gap: 10, marginBottom: 24 }}>
        <Card hover onClick={() => go("support")} style={{ padding: "14px 16px", display: "flex", alignItems: "center", gap: 12 }}>
          <IconBadge icon={LifeBuoy} color={t.navy} bg={t.navySoft} size={40} />
          <div style={{ flex: 1, minWidth: 0 }}>
            <div style={{ fontSize: 14, fontWeight: 800, color: t.text }}>Need help?</div>
            <div style={{ fontSize: 12.5, color: t.textMuted }}>WhatsApp or email Customer Care</div>
          </div>
          <ChevronRight size={17} color={t.textFaint} />
        </Card>
        <a href={TELEGRAM_URL} target="_blank" rel="noopener noreferrer" style={{ textDecoration: "none" }}>
          <Card hover style={{ padding: "14px 16px", display: "flex", alignItems: "center", gap: 12, height: "100%", boxSizing: "border-box" }}>
            <IconBadge icon={Send} color="#fff" bg="#229ED9" size={40} />
            <div style={{ flex: 1, minWidth: 0 }}>
              <div style={{ fontSize: 14, fontWeight: 800, color: t.text }}>Join our Telegram</div>
              <div style={{ fontSize: 12.5, color: t.textMuted }}>Daily questions and updates · {TELEGRAM_HANDLE}</div>
            </div>
            <ChevronRight size={17} color={t.textFaint} />
          </Card>
        </a>
        {(isAdmin || !isJuth(profile)) && (
          <a href={`https://wa.me/${WHATSAPP_NUMBER}?text=${encodeURIComponent(CLASS_WA_TEXT)}`} target="_blank" rel="noopener noreferrer" style={{ textDecoration: "none" }}>
            <Card hover style={{ padding: "14px 16px", display: "flex", alignItems: "center", gap: 12, height: "100%", boxSizing: "border-box" }}>
              <IconBadge icon={CalendarCheck} color={t.amber} bg={t.amberSoft} size={40} />
              <div style={{ flex: 1, minWidth: 0 }}>
                <div style={{ fontSize: 14, fontWeight: 800, color: t.text }}>1-week private class</div>
                <div style={{ fontSize: 12.5, color: t.textMuted }}>Intensive prep · WhatsApp {WHATSAPP_DISPLAY}</div>
              </div>
              <ChevronRight size={17} color={t.textFaint} />
            </Card>
          </a>
        )}
      </div>

      {/* Recent activity */}
      {!hideScore && (
        <>
          <SectionHeader icon={Clock} title="Recent Activity" />
          <Card style={{ padding: history.length ? 6 : 0 }}>
            {history.length === 0 ? (
              <EmptyState icon={ClipboardList} text="No exams yet" sub="Start your first mock exam to see activity here" />
            ) : (
              history.slice(0, 5).map((h, i) => (
                <div key={i} style={{
                  display: "flex", alignItems: "center", justifyContent: "space-between", padding: "12px 14px 12px 12px",
                  borderBottom: i < Math.min(4, history.length - 1) ? `1px solid ${t.cardBorder}` : "none",
                  borderLeft: `3px solid ${h.pct >= 50 ? t.emerald : t.red}`, marginBottom: 1,
                }}>
                  <div style={{ display: "flex", alignItems: "center", gap: 12 }}>
                    <IconBadge icon={h.pct >= 50 ? CheckCircle2 : XCircle} color={h.pct >= 50 ? t.emerald : t.red} bg={h.pct >= 50 ? t.emeraldSoft : t.redSoft} size={34} />
                    <div>
                      <div style={{ fontSize: 13.5, fontWeight: 700, color: t.text }}>{h.category || "Mixed"} &middot; {h.total} questions</div>
                      <div style={{ fontSize: 12, color: t.textFaint }}>{new Date(h.date).toLocaleDateString("en-GB", { month: "short", day: "numeric", hour: "2-digit", minute: "2-digit" })}</div>
                    </div>
                  </div>
                  <div className="f-mono" style={{ fontWeight: 800, fontSize: 15, color: h.pct >= 50 ? t.emerald : t.red }}>{h.pct}%</div>
                </div>
              ))
            )}
          </Card>
        </>
      )}
    </div>
  );
}

function MiniStatRow({ icon: Icon, label, value, color, onClick }) {
  const { t } = useApp();
  return (
    <div onClick={onClick} className="press" style={{ display: "flex", alignItems: "center", justifyContent: "space-between", padding: "8px 4px", cursor: "pointer" }}>
      <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
        <IconBadge icon={Icon} color={color} bg={color + "18"} size={30} />
        <span style={{ fontSize: 13, color: t.textMuted, fontWeight: 600 }}>{label}</span>
      </div>
      <div style={{ display: "flex", alignItems: "center", gap: 2 }}>
        <span className="f-mono" style={{ fontSize: 15, fontWeight: 800, color: t.text }}>{value}</span>
        <ChevronRight size={14} color={t.textFaint} />
      </div>
    </div>
  );
}

function QuickTile({ icon: Icon, label, desc, color, bg, onClick }) {
  const { t } = useApp();
  return (
    <Card hover onClick={onClick} style={{ padding: "14px 8px 12px", display: "flex", flexDirection: "column", alignItems: "center", gap: 8, textAlign: "center", position: "relative" }}>
      <IconBadge icon={Icon} color={color} bg={bg} size={42} />
      <div style={{ fontSize: 12.5, fontWeight: 700, color: t.text, lineHeight: 1.2 }}>{label}</div>
      {desc && <div style={{ position: "absolute", top: 8, right: 8, minWidth: 18, padding: "1px 6px", borderRadius: 999, background: color, color: "#fff", fontSize: 10.5, fontWeight: 800 }}>{desc}</div>}
    </Card>
  );
}
// Plans are one-time payments (no auto-renewal): warn 14 days before access ends,
// and after it has ended. Paying again adds the new plan on top of the days left.
function RenewalBanner({ go }) {
  const { t, subscription, isAdmin } = useApp();
  if (!subscription || !subscription.expiresAt || isAdmin) return null;
  const end = new Date(subscription.expiresAt);
  const days = Math.ceil((end - Date.now()) / 86400000);
  if (days > 14) return null;
  const ended = days <= 0;
  const when = end.toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric" });
  const c = ended ? t.red : t.amber;
  return (
    <Card hover onClick={() => go("subscribe")} style={{ padding: "14px 16px", marginBottom: 14, display: "flex", alignItems: "center", gap: 12, background: ended ? t.redSoft : t.amberSoft, border: `1px solid ${c}55` }}>
      <IconBadge icon={ended ? XCircle : Clock} color={c} bg={t.card} size={42} />
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontSize: 14.5, fontWeight: 800, color: t.text }}>
          {ended ? "Your subscription has ended" : days === 1 ? "Your subscription ends tomorrow" : `Your subscription ends in ${days} days`}
        </div>
        <div style={{ fontSize: 12.5, color: t.textMuted, lineHeight: 1.45 }}>
          {ended ? `It ended on ${when}. Renew to unlock everything again.` : `Access ends on ${when}. Renew now: the new plan is added on top of the days you have left.`}
        </div>
      </div>
      <div style={{ flexShrink: 0, background: c, color: "#fff", fontWeight: 800, fontSize: 13, padding: "8px 12px", borderRadius: 10 }}>Renew</div>
    </Card>
  );
}
function FeatureCard({ icon: Icon, title, text, grad, onClick }) {
  return (
    <div onClick={onClick} role="button" tabIndex={0} onKeyDown={e => { if (e.key === "Enter") onClick(); }} className="card-hover press"
      style={{ background: grad, borderRadius: 20, padding: "16px 14px", color: "#fff", cursor: "pointer", position: "relative", overflow: "hidden", minHeight: 118, display: "flex", flexDirection: "column", justifyContent: "space-between", boxShadow: "0 8px 22px rgba(0,0,0,0.18)" }}>
      <Icon size={84} strokeWidth={1.3} style={{ position: "absolute", right: -16, bottom: -18, opacity: 0.16 }} />
      <div style={{ width: 40, height: 40, borderRadius: 12, background: "rgba(255,255,255,0.2)", display: "flex", alignItems: "center", justifyContent: "center" }}><Icon size={21} /></div>
      <div style={{ position: "relative", marginTop: 12 }}>
        <div style={{ fontSize: 16, fontWeight: 800, letterSpacing: -0.2 }}>{title}</div>
        <div style={{ fontSize: 12, opacity: 0.9, lineHeight: 1.35, marginTop: 2 }}>{text}</div>
      </div>
    </div>
  );
}
function SetupScreen({ go, startQuiz, presetCategory }) {
  const { t, wrongBank, isAdmin, hasGrandfatheredAccess, freeTrialRemaining } = useApp();
  // Free-trial students can try any topic; the questions count against their
  // free allowance (FREE_TRIAL_LIMIT), enforced in startQuiz.
  const onFreeTrial = !isAdmin && !hasGrandfatheredAccess;
  const isFreeCategory = () => true;
  const [count, setCount] = useState(onFreeTrial ? 20 : 50);
  const [category, setCategory] = useState(presetCategory || "All");
  const [topic, setTopic] = useState("All");
  const [weakOnly, setWeakOnly] = useState(false);
  const presets = [20, 50, 100, 150, 200, 250];
  const topicList = category === "All" ? [] : Array.from(new Set(QUESTION_BANK.filter(q => q.category === category).map(q => q.topic))).sort();
  const scopedByCategory = category === "All" ? QUESTION_BANK : QUESTION_BANK.filter(q => q.category === category);
  const scopedByTopic = topic === "All" ? scopedByCategory : scopedByCategory.filter(q => q.topic === topic);
  const poolSize = scopedByTopic.length;
  const weakIds = Object.keys(wrongBank).map(Number);
  const effectivePool = weakOnly ? weakIds.length : poolSize;

  useEffect(() => { if (presetCategory) setCategory(presetCategory); }, [presetCategory]);
  useEffect(() => { setTopic("All"); }, [category]);

  return (
    <div className="fade-in">
      <SectionHeader icon={ClipboardList} title="Set Up Your Mock Exam" />
      {onFreeTrial && (
        <Card style={{ padding: 14, marginBottom: 16, background: t.emeraldSoft, border: `1px solid ${t.emerald}` }}>
          <div style={{ fontSize: 13.5, fontWeight: 700, color: t.text }}>
            Free trial: try any topic — {freeTrialRemaining} of {FREE_TRIAL_LIMIT} free questions left.
          </div>
          <div style={{ fontSize: 12.5, color: t.textMuted, marginTop: 4 }}>
            Every question you answer counts towards your free allowance. Subscribe for unlimited questions.
          </div>
        </Card>
      )}

      <Card style={{ padding: 20, marginBottom: 20 }}>
        <div style={{ fontSize: 13, fontWeight: 700, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 12 }}>Number of Questions</div>
        <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(76px, 1fr))", gap: 10, marginBottom: 12 }}>
          {presets.map(p => (
            <button key={p} onClick={() => setCount(p)} className="press"
              style={{
                padding: "16px 8px", borderRadius: 12, cursor: "pointer", textAlign: "center",
                border: count === p ? `2px solid ${t.navy}` : `1px solid ${t.cardBorder}`,
                background: count === p ? t.navySoft : t.bgAlt,
              }}>
              <div className="f-mono" style={{ fontSize: 20, fontWeight: 800, color: count === p ? t.navy : t.text }}>{p}</div>
              <div style={{ fontSize: 10.5, color: t.textFaint, marginTop: 2 }}>~{estimateMinutes(p)} min</div>
            </button>
          ))}
        </div>
        <div style={{ display: "flex", alignItems: "center", gap: 10, border: `1px solid ${t.cardBorder}`, borderRadius: 10, padding: "8px 14px", background: t.bgAlt }}>
          <Hash size={15} color={t.textFaint} />
          <span style={{ fontSize: 13, color: t.textMuted }}>Custom</span>
          <input type="number" min="5" max={effectivePool || 5} value={count}
            onChange={e => setCount(Math.max(5, Math.min(effectivePool || 5, Number(e.target.value) || 5)))}
            className="f-mono" style={{ width: 70, border: "none", outline: "none", background: "transparent", fontSize: 15, fontWeight: 700, color: t.navy }} />
          <span style={{ fontSize: 12, color: t.textFaint }}>questions &middot; est. {estimateMinutes(count)} min</span>
        </div>
      </Card>

      <Card style={{ padding: 20, marginBottom: 20 }}>
        <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: 12 }}>
          <div style={{ fontSize: 13, fontWeight: 700, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5 }}>Focus Area</div>
          <div className="f-mono" style={{ fontSize: 12, color: t.textFaint }}>{weakOnly ? weakIds.length : poolSize} available</div>
        </div>
        <div style={{ display: "flex", flexWrap: "wrap", gap: 8, marginBottom: topicList.length > 1 ? 12 : 14 }}>
          <Chip active={category === "All" && !weakOnly} onClick={() => { if (onFreeTrial && !isFreeCategory("All")) { go("subscribe"); return; } setCategory("All"); setWeakOnly(false); }}>{onFreeTrial && !isFreeCategory("All") ? "🔒 " : "📚 "}Mixed &middot; All Categories</Chip>
          {CATEGORY_LIST.map(c => {
            const locked = onFreeTrial && !isFreeCategory(c.name);
            return (
              <Chip key={c.name} active={category === c.name && !weakOnly} onClick={() => { if (locked) { go("subscribe"); return; } setCategory(c.name); setWeakOnly(false); }} icon={locked ? "🔒" : c.icon}>{c.name}</Chip>
            );
          })}
        </div>
        {topicList.length > 1 && !weakOnly && (
          <div style={{ display: "flex", flexWrap: "wrap", gap: 6, marginBottom: 14, paddingLeft: 4 }}>
            <Chip active={topic === "All"} onClick={() => setTopic("All")}>All units</Chip>
            {topicList.map(tp => (
              <Chip key={tp} active={topic === tp} onClick={() => setTopic(tp)}>{tp}</Chip>
            ))}
          </div>
        )}
        <div style={{ borderTop: `1px solid ${t.cardBorder}`, paddingTop: 14, display: "flex", alignItems: "center", justifyContent: "space-between" }}>
          <div>
            <div style={{ fontSize: 13.5, fontWeight: 700, color: t.text }}>Weak topics only</div>
            <div style={{ fontSize: 12, color: t.textFaint }}>Only questions you've previously gotten wrong</div>
          </div>
          <Toggle on={weakOnly} onClick={() => setWeakOnly(w => !w)} />
        </div>
      </Card>

      <Button full size="lg" variant="accent" icon={PlayCircle}
        disabled={effectivePool === 0}
        onClick={() => startQuiz({
          count: Math.min(count, effectivePool),
          category: weakOnly ? "Weak Topics" : (topic === "All" ? category : topic),
          idPool: weakOnly ? weakIds : (topic === "All" ? null : scopedByTopic.map(q => q.id)),
        })}>
        {effectivePool === 0 ? "No questions available" : `Begin Exam \u2014 ${Math.min(count, effectivePool)} Questions`}
      </Button>
    </div>
  );
}

function PapersScreen({ startQuiz }) {
  const { t } = useApp();
  const PAPER_LEN = 250;
  const totalAvailable = QUESTION_BANK.length;

  function begin(label) {
    const seed = Math.floor(Math.random() * 1e9);
    const idPool = buildPaperIdPool(seed, Math.min(PAPER_LEN, totalAvailable));
    startQuiz({ count: idPool.length, category: label, idPool });
  }

  const papers = [
    { id: "Paper 1", desc: "A fresh 250-question draw balanced across every course in the curriculum — just like sitting the real Paper 1." },
    { id: "Paper 2", desc: "A second, independently drawn 250-question set covering the same full curriculum spread — use it as a second full-length mock." },
  ];

  return (
    <div className="fade-in">
      <SectionHeader icon={Award} title="Mock Exam Papers" />
      <Card style={{ padding: "14px 18px", marginBottom: 20, background: t.navySoft, border: `1px solid ${t.navy}22` }}>
        <div style={{ fontSize: 13, color: t.textMuted, lineHeight: 1.5 }}>
          Each paper draws <strong>{PAPER_LEN} questions</strong> proportionally from every category in the question bank across all {CATEGORY_LIST.length} categories, so no single topic dominates — questions really can come from anywhere in the curriculum, same as the real exam. Every attempt pulls a new random set, so you can retake either paper as many times as you like.
        </div>
      </Card>

      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(260px, 1fr))", gap: 16 }}>
        {papers.map(p => (
          <Card key={p.id} style={{ padding: 22 }}>
            <div style={{ display: "flex", alignItems: "center", gap: 10, marginBottom: 10 }}>
              <IconBadge icon={Award} />
              <div className="f-serif" style={{ fontSize: 17, fontWeight: 700, color: t.text }}>{p.id}</div>
            </div>
            <div style={{ fontSize: 13, color: t.textMuted, lineHeight: 1.5, marginBottom: 14 }}>{p.desc}</div>
            <div style={{ display: "flex", gap: 14, marginBottom: 16 }}>
              <div>
                <div className="f-mono" style={{ fontSize: 18, fontWeight: 800, color: t.navy }}>{Math.min(PAPER_LEN, totalAvailable)}</div>
                <div style={{ fontSize: 11, color: t.textFaint }}>Questions</div>
              </div>
              <div>
                <div className="f-mono" style={{ fontSize: 18, fontWeight: 800, color: t.navy }}>~{estimateMinutes(PAPER_LEN)}</div>
                <div style={{ fontSize: 11, color: t.textFaint }}>Minutes</div>
              </div>
            </div>
            <Button full variant="accent" icon={PlayCircle} onClick={() => begin(p.id)}>
              Begin {p.id}
            </Button>
          </Card>
        ))}
      </div>
    </div>
  );
}

function CategoriesScreen({ go, startQuiz }) {
  const { t } = useApp();
  return (
    <div className="fade-in">
      <SectionHeader icon={Grid3x3} title="Browse by Category" />
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(200px, 1fr))", gap: 14 }}>
        {CATEGORY_LIST.map(c => (
          <Card key={c.name} hover onClick={() => go("setup", { category: c.name })} style={{ padding: 20 }}>
            <div style={{ fontSize: 30, marginBottom: 10 }}>{c.icon}</div>
            <div style={{ fontSize: 14.5, fontWeight: 700, color: t.text, marginBottom: 4, lineHeight: 1.3 }}>{c.name}</div>
            <div style={{ fontSize: 12.5, color: t.textFaint }}>{c.count} questions</div>
          </Card>
        ))}
      </div>
    </div>
  );
}
function CalculatorModal({ onClose }) {
  const { t } = useApp();
  const [expr, setExpr] = useState("");
  function press(v) { setExpr(e => e + v); }
  function evalExpr() {
    try {
      if (!/^[0-9+\-*/.() ]+$/.test(expr)) return;
      // eslint-disable-next-line no-new-func
      const result = Function(`"use strict"; return (${expr})`)();
      setExpr(String(result));
    } catch (e) { setExpr("Error"); }
  }
  const keys = ["7","8","9","/","4","5","6","*","1","2","3","-","0",".","=","+"];
  return (
    <Modal onClose={onClose} width={300}>
      <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: 14 }}>
        <div className="f-serif" style={{ fontWeight: 700, fontSize: 16, color: t.text }}>Calculator</div>
        <button onClick={onClose} style={{ background: "none", border: "none", cursor: "pointer" }}><X size={18} color={t.textMuted} /></button>
      </div>
      <div className="f-mono" style={{ background: t.bgAlt, border: `1px solid ${t.cardBorder}`, borderRadius: 10, padding: "14px", fontSize: 22, textAlign: "right", marginBottom: 12, minHeight: 30, color: t.text, overflowX: "auto" }}>{expr || "0"}</div>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(4, 1fr)", gap: 8 }}>
        {keys.map(k => (
          <button key={k} onClick={() => k === "=" ? evalExpr() : press(k)} className="press"
            style={{ padding: "14px 0", borderRadius: 8, border: `1px solid ${t.cardBorder}`, background: k === "=" ? t.navy : t.bgAlt, color: k === "=" ? "#fff" : t.text, fontWeight: 700, fontSize: 16, cursor: "pointer" }}>
            {k}
          </button>
        ))}
      </div>
      <button onClick={() => setExpr("")} className="press" style={{ width: "100%", marginTop: 8, padding: "10px", borderRadius: 8, border: `1px solid ${t.cardBorder}`, background: t.bgAlt, color: t.textMuted, fontWeight: 700, cursor: "pointer" }}>Clear</button>
    </Modal>
  );
}

function QuizScreen({ quiz, idx, setIdx, answers, selectAnswer, flagged, toggleFlag, elapsed, submitExam, exitExam }) {
  const { t, isMobile } = useApp();
  const [showPalette, setShowPalette] = useState(false);
  const [showCalc, setShowCalc] = useState(false);
  const [confirmSubmit, setConfirmSubmit] = useState(false);
  const [confirmExit, setConfirmExit] = useState(false);
  const [fontSize, setFontSize] = useState(1);
  const fontScales = [15.5, 17.5, 19.5];
  const q = quiz[idx];
  const selected = answers[q.id];
  const isFlagged = !!flagged[q.id];
  const answeredCount = Object.keys(answers).length;

  return (
    <div style={{ minHeight: "100vh", background: t.bg }}>
      {/* Sticky top bar */}
      <div style={{ position: "sticky", top: 0, zIndex: 10, background: t.navy, color: "#fff", padding: "12px 16px" }}>
        <div style={{ maxWidth: 900, margin: "0 auto", display: "flex", justifyContent: "space-between", alignItems: "center", flexWrap: "wrap", gap: 10 }}>
          <div style={{ display: "flex", alignItems: "center", gap: 12 }}>
            <button onClick={() => setConfirmExit(true)} style={{ background: "rgba(255,255,255,0.12)", border: "none", borderRadius: 8, padding: "6px 10px", color: "#fff", cursor: "pointer", display: "flex", alignItems: "center" }}><X size={15} /></button>
            <div style={{ fontSize: 13.5, fontWeight: 700 }}>Q{idx + 1} <span style={{ opacity: 0.6, fontWeight: 400 }}>/ {quiz.length}</span></div>
          </div>
          <div style={{ display: "flex", alignItems: "center", gap: 8 }}>
            <div className="f-mono" style={{ display: "flex", alignItems: "center", gap: 5, fontSize: 13, background: "rgba(255,255,255,0.12)", padding: "5px 10px", borderRadius: 8 }}>
              <TimerIcon size={13} /> {formatTime(elapsed)}
            </div>
            <IconBtn icon={Calculator} onClick={() => setShowCalc(true)} />
            <IconBtn icon={Type} onClick={() => setFontSize(f => (f + 1) % 3)} />
            <IconBtn icon={Grid3x3} onClick={() => setShowPalette(p => !p)} active={showPalette} />
          </div>
        </div>
      </div>
      <div style={{ height: 4, background: "rgba(0,0,0,0.15)" }}>
        <div style={{ height: "100%", width: `${((idx + 1) / quiz.length) * 100}%`, background: "#C0392B", transition: "width 0.25s" }} />
      </div>

      <div style={{ maxWidth: 900, margin: "0 auto", display: "flex", gap: 20, padding: "22px 16px 100px", alignItems: "flex-start" }}>
        <div style={{ flex: 1, minWidth: 0 }} className="fade-in" key={q.id}>
          <Card style={{ padding: 24 }}>
            <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: 14 }}>
              <div style={{ fontSize: 12, fontWeight: 700, color: "#C0392B", textTransform: "uppercase", letterSpacing: 0.5 }}>{q.categoryIcon} {q.category}</div>
              <button onClick={toggleFlag} className="press" style={{ display: "flex", alignItems: "center", gap: 5, background: isFlagged ? t.redSoft : "transparent", border: isFlagged ? `1px solid ${t.red}` : `1px solid ${t.cardBorder}`, borderRadius: 8, padding: "5px 10px", fontSize: 12, cursor: "pointer", color: isFlagged ? t.red : t.textMuted }}>
                <Flag size={12} /> {isFlagged ? "Flagged" : "Flag"}
              </button>
            </div>

            <div className="f-serif" style={{ fontSize: fontScales[fontSize], fontWeight: 600, lineHeight: 1.55, marginBottom: 22, color: t.text }}>{q.q}</div>

            <div style={{ display: "flex", flexDirection: "column", gap: 10 }}>
              {q.opts.map((opt, i) => (
                <button key={i} onClick={() => selectAnswer(i)} className="press"
                  style={{
                    display: "flex", alignItems: "flex-start", gap: 12, textAlign: "left",
                    padding: "14px 16px", borderRadius: 12, cursor: "pointer", transition: "border-color 0.15s, background 0.15s",
                    border: selected === i ? `2px solid ${t.navy}` : `1px solid ${t.cardBorder}`,
                    background: selected === i ? t.navySoft : t.bgAlt, fontSize: fontScales[fontSize] - 3.5, lineHeight: 1.45, color: t.text,
                  }}>
                  <span className="f-mono" style={{
                    width: 24, height: 24, borderRadius: 7, flexShrink: 0, display: "flex", alignItems: "center", justifyContent: "center",
                    fontWeight: 800, fontSize: 12.5, background: selected === i ? t.navy : t.cardBorder, color: selected === i ? "#fff" : t.textMuted,
                  }}>{LETTERS[i]}</span>
                  <span style={{ paddingTop: 2 }}>{opt}</span>
                </button>
              ))}
            </div>
          </Card>

          <div style={{ display: "flex", justifyContent: "space-between", marginTop: 20, gap: 10 }}>
            <Button variant="ghost" icon={ChevronLeft} onClick={() => setIdx(i => Math.max(0, i - 1))} disabled={idx === 0}>Previous</Button>
            {idx < quiz.length - 1 ? (
              <Button variant="primary" onClick={() => setIdx(i => Math.min(quiz.length - 1, i + 1))} style={{ flexDirection: "row-reverse" }} icon={ChevronRight}>Next</Button>
            ) : (
              <Button variant="accent" icon={CheckCircle2} onClick={() => setConfirmSubmit(true)}>Submit Exam</Button>
            )}
          </div>
        </div>

        {/* Palette panel (desktop side, mobile drawer) */}
        {showPalette && (
          <div style={{ position: isMobile ? "fixed" : "static", inset: isMobile ? 0 : "auto", background: isMobile ? "rgba(8,16,26,0.55)" : "transparent", zIndex: 30, display: isMobile ? "flex" : "block", alignItems: "flex-end" }} onClick={() => isMobile && setShowPalette(false)}>
            <div onClick={e => e.stopPropagation()} className="slide-up" style={{ width: isMobile ? "100%" : 230, background: t.card, border: `1px solid ${t.cardBorder}`, borderRadius: isMobile ? "18px 18px 0 0" : 16, padding: 18, boxShadow: t.shadowLg, maxHeight: isMobile ? "70vh" : "none", overflowY: "auto" }}>
              <div style={{ fontSize: 12.5, fontWeight: 700, color: t.textMuted, marginBottom: 12, textTransform: "uppercase", letterSpacing: 0.5 }}>Question Palette</div>
              <div style={{ display: "grid", gridTemplateColumns: "repeat(6, 1fr)", gap: 6, marginBottom: 14 }}>
                {quiz.map((qq, i) => {
                  const isAns = answers[qq.id] !== undefined;
                  const isFlag = !!flagged[qq.id];
                  return (
                    <button key={qq.id} onClick={() => { setIdx(i); if (isMobile) setShowPalette(false); }} className="press"
                      style={{
                        width: 32, height: 32, borderRadius: 8, fontSize: 11.5, cursor: "pointer", fontWeight: 700, position: "relative",
                        border: i === idx ? `2px solid ${t.navy}` : isFlag ? `1.5px solid ${t.red}` : `1px solid ${t.cardBorder}`,
                        background: isAns ? t.navy : t.bgAlt, color: isAns ? "#fff" : t.textMuted,
                      }}>{i + 1}</button>
                  );
                })}
              </div>
              <div style={{ display: "flex", flexDirection: "column", gap: 6, fontSize: 12, color: t.textMuted }}>
                <LegendRow color={t.navy} label="Answered" filled />
                <LegendRow color={t.cardBorder} label="Not answered" />
                <LegendRow color={t.red} label="Flagged" outline />
              </div>
              <div style={{ marginTop: 14, paddingTop: 14, borderTop: `1px solid ${t.cardBorder}`, fontSize: 12.5, color: t.textMuted }}>
                {answeredCount}/{quiz.length} answered
              </div>
            </div>
          </div>
        )}
      </div>

      {showCalc && <CalculatorModal onClose={() => setShowCalc(false)} />}

      {confirmSubmit && (
        <Modal onClose={() => setConfirmSubmit(false)} width={360}>
          <div className="f-serif" style={{ fontSize: 18, fontWeight: 700, marginBottom: 10, color: t.text }}>Submit your exam?</div>
          <div style={{ fontSize: 14, color: t.textMuted, marginBottom: 20 }}>You've answered {answeredCount} of {quiz.length} questions. Unanswered questions will be marked wrong.</div>
          <div style={{ display: "flex", gap: 10 }}>
            <Button full variant="ghost" onClick={() => setConfirmSubmit(false)}>Keep reviewing</Button>
            <Button full variant="accent" onClick={submitExam}>Submit</Button>
          </div>
        </Modal>
      )}
      {confirmExit && (
        <Modal onClose={() => setConfirmExit(false)} width={360}>
          <div className="f-serif" style={{ fontSize: 18, fontWeight: 700, marginBottom: 10, color: t.text }}>Exit exam?</div>
          <div style={{ fontSize: 14, color: t.textMuted, marginBottom: 20 }}>Your progress will be saved and you can continue later from the home screen.</div>
          <div style={{ display: "flex", gap: 10 }}>
            <Button full variant="ghost" onClick={() => setConfirmExit(false)}>Stay</Button>
            <Button full variant="primary" onClick={exitExam}>Save & Exit</Button>
          </div>
        </Modal>
      )}
    </div>
  );
}

function IconBtn({ icon: Icon, onClick, active }) {
  return (
    <button onClick={onClick} className="press" style={{ background: active ? "rgba(255,255,255,0.25)" : "rgba(255,255,255,0.12)", border: "none", borderRadius: 8, padding: "6px 8px", color: "#fff", cursor: "pointer", display: "flex", alignItems: "center" }}>
      <Icon size={15} />
    </button>
  );
}
function LegendRow({ color, label, filled, outline }) {
  return (
    <div style={{ display: "flex", alignItems: "center", gap: 8 }}>
      <div style={{ width: 12, height: 12, borderRadius: 4, background: filled ? color : "transparent", border: outline ? `1.5px solid ${color}` : `1px solid ${color}` }} />
      {label}
    </div>
  );
}

function ResultsScreen({ quiz, answers, flagged, elapsed, goHome, retakeWrong }) {
  const { t } = useApp();
  const [reviewFilter, setReviewFilter] = useState("all");
  const total = quiz.length;
  const correctCount = quiz.filter(q => answers[q.id] === q.ansIdx).length;
  const skippedCount = quiz.filter(q => answers[q.id] === undefined).length;
  const wrongCount = total - correctCount - skippedCount;
  const pct = total > 0 ? Math.round((correctCount / total) * 1000) / 10 : 0;
  const passed = pct >= 50;

  const bySource = {};
  quiz.forEach(q => {
    if (!bySource[q.category]) bySource[q.category] = { correct: 0, total: 0, icon: q.categoryIcon };
    bySource[q.category].total++;
    if (answers[q.id] === q.ansIdx) bySource[q.category].correct++;
  });
  const sourceArr = Object.entries(bySource).map(([name, v]) => ({ name, pct: Math.round((v.correct / v.total) * 100), ...v })).sort((a, b) => b.pct - a.pct);
  const strongest = sourceArr[0];
  const weakest = sourceArr[sourceArr.length - 1];

  const chartData = sourceArr.map(s => ({ name: s.name.length > 12 ? s.name.slice(0, 11) + "\u2026" : s.name, score: s.pct }));

  const reviewList = quiz.filter(q => {
    if (reviewFilter === "wrong") return answers[q.id] !== q.ansIdx;
    if (reviewFilter === "flagged") return !!flagged[q.id];
    return true;
  });

  return (
    <div className="fade-in">
      <SectionHeader icon={Award} title="Exam Results" />

      <Card style={{ padding: 28, marginBottom: 20, display: "flex", flexWrap: "wrap", gap: 26, alignItems: "center", justifyContent: "center" }}>
        <ProgressRing pct={pct} label={passed ? "PASSED" : "BELOW PASS MARK"} sub="50% required" />
        <div style={{ display: "grid", gridTemplateColumns: "repeat(2, auto)", gap: "14px 34px" }}>
          <ResultStat icon={CheckCircle2} color={t.emerald} label="Correct" value={correctCount} />
          <ResultStat icon={XCircle} color={t.red} label="Wrong" value={wrongCount} />
          <ResultStat icon={ListChecks} color={t.amber} label="Skipped" value={skippedCount} />
          <ResultStat icon={Clock} color={t.navy} label="Time Spent" value={formatTime(elapsed)} mono />
        </div>
      </Card>

      {weakest && strongest && weakest.name !== strongest.name && (
        <Card style={{ padding: 18, marginBottom: 20, display: "flex", gap: 14, flexWrap: "wrap" }}>
          <div style={{ flex: 1, minWidth: 220 }}>
            <div style={{ fontSize: 12, fontWeight: 700, color: t.emerald, textTransform: "uppercase", marginBottom: 4 }}>Strongest area</div>
            <div style={{ fontSize: 14, fontWeight: 700, color: t.text }}>{strongest.icon} {strongest.name} &middot; {strongest.pct}%</div>
          </div>
          <div style={{ flex: 1, minWidth: 220 }}>
            <div style={{ fontSize: 12, fontWeight: 700, color: t.red, textTransform: "uppercase", marginBottom: 4 }}>Needs work</div>
            <div style={{ fontSize: 14, fontWeight: 700, color: t.text }}>{weakest.icon} {weakest.name} &middot; {weakest.pct}%</div>
          </div>
        </Card>
      )}

      {chartData.length > 1 && (
        <Card style={{ padding: 20, marginBottom: 20 }}>
          <div style={{ fontSize: 13, fontWeight: 700, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 14 }}>Score by Category</div>
          <ResponsiveContainer width="100%" height={Math.max(160, chartData.length * 34)}>
            <BarChart data={chartData} layout="vertical" margin={{ left: 6, right: 20 }}>
              <CartesianGrid strokeDasharray="3 3" stroke={t.cardBorder} horizontal={false} />
              <XAxis type="number" domain={[0, 100]} tick={{ fontSize: 11, fill: t.textFaint }} />
              <YAxis type="category" dataKey="name" width={110} tick={{ fontSize: 11.5, fill: t.textMuted }} />
              <Tooltip contentStyle={{ background: t.card, border: `1px solid ${t.cardBorder}`, borderRadius: 8, fontSize: 12 }} />
              <Bar dataKey="score" radius={[0, 6, 6, 0]} fill={t.navy} />
            </BarChart>
          </ResponsiveContainer>
        </Card>
      )}

      {weakest && (
        <Card style={{ padding: 18, marginBottom: 24, background: t.amberSoft, border: `1px solid ${t.amber}44` }}>
          <div style={{ display: "flex", gap: 10 }}>
            <Sparkles size={18} color={t.amber} style={{ flexShrink: 0, marginTop: 1 }} />
            <div style={{ fontSize: 13.5, color: t.text, lineHeight: 1.5 }}>
              <strong>Study suggestion:</strong> Focus your next session on <strong>{weakest.name}</strong> ({weakest.pct}% this attempt). Try a focused practice set from Categories, or revisit the Study Notes for this topic.
            </div>
          </div>
        </Card>
      )}

      <div style={{ display: "flex", gap: 10, marginBottom: 32, flexWrap: "wrap" }}>
        <Button variant="primary" icon={RotateCcw} onClick={goHome}>Back to Home</Button>
        {wrongCount > 0 && <Button variant="soft" icon={XCircle} onClick={retakeWrong}>Retake Wrong Answers</Button>}
      </div>

      <SectionHeader icon={ListChecks} title="Review Answers" />
      <div style={{ display: "flex", gap: 8, marginBottom: 16 }}>
        <Chip active={reviewFilter === "all"} onClick={() => setReviewFilter("all")}>All</Chip>
        <Chip active={reviewFilter === "wrong"} onClick={() => setReviewFilter("wrong")}>Wrong only</Chip>
        <Chip active={reviewFilter === "flagged"} onClick={() => setReviewFilter("flagged")}>Flagged</Chip>
      </div>
      <div style={{ display: "flex", flexDirection: "column", gap: 14 }}>
        {reviewList.map(q => {
          const given = answers[q.id];
          const isCorrect = given === q.ansIdx;
          return (
            <Card key={q.id} style={{ padding: 18, borderColor: isCorrect ? t.emerald + "55" : t.red + "55" }}>
              <div style={{ display: "flex", justifyContent: "space-between", gap: 10, marginBottom: 8 }}>
                <div style={{ fontSize: 14.5, fontWeight: 700, lineHeight: 1.45, color: t.text }}>{q.q}</div>
                {isCorrect ? <CheckCircle2 size={19} color={t.emerald} style={{ flexShrink: 0 }} /> : <XCircle size={19} color={t.red} style={{ flexShrink: 0 }} />}
              </div>
              <div style={{ display: "flex", flexDirection: "column", gap: 4, marginBottom: 10 }}>
                {q.opts.map((opt, oi) => {
                  let bg = "transparent", color = t.textMuted, weight = 400, strike = false;
                  if (oi === q.ansIdx) { bg = t.emeraldSoft; color = t.emerald; weight = 700; }
                  else if (oi === given) { bg = t.redSoft; color = t.red; strike = true; }
                  return <div key={oi} style={{ padding: "6px 10px", borderRadius: 8, fontSize: 13, background: bg, color, fontWeight: weight, textDecoration: strike ? "line-through" : "none" }}>{LETTERS[oi]}) {opt}</div>;
                })}
                {given === undefined && <div style={{ fontSize: 12, color: t.amber, fontStyle: "italic" }}>Not answered</div>}
              </div>
              <div style={{ fontSize: 14.5, lineHeight: 1.6, whiteSpace: "pre-line", color: t.text, background: t.bgAlt, padding: "10px 13px", borderRadius: 8 }}>
                <span style={{ fontWeight: 700, color: t.navy }}>Why: </span>{q.exp}
              </div>
              <ExplainButtons q={q} />
            </Card>
          );
        })}
        {reviewList.length === 0 && <EmptyState icon={CheckCircle2} text="Nothing to show here" />}
      </div>
    </div>
  );
}

function ResultStat({ icon: Icon, color, label, value, mono }) {
  const { t } = useApp();
  return (
    <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
      <Icon size={17} color={color} />
      <div>
        <div className={mono ? "f-mono" : ""} style={{ fontSize: 17, fontWeight: 800, color: t.text, lineHeight: 1.1 }}>{value}</div>
        <div style={{ fontSize: 11, color: t.textFaint }}>{label}</div>
      </div>
    </div>
  );
}
function NotesScreen() {
  const { t } = useApp();
  const [openTopic, setOpenTopic] = useState(null);
  const [query, setQuery] = useState("");
  const [bookmarkedNotes, setBookmarkedNotes] = useState({});
  const [highlights, setHighlights] = useState({});

  useEffect(() => { loadJSON("note-bookmarks", {}, false).then(setBookmarkedNotes); loadJSON("note-highlights", {}, false).then(setHighlights); }, []);
  function toggleNoteBookmark(banner) { const nb = { ...bookmarkedNotes, [banner]: !bookmarkedNotes[banner] }; setBookmarkedNotes(nb); saveJSON("note-bookmarks", nb, false); }
  function toggleHighlight(key) { const nh = { ...highlights, [key]: !highlights[key] }; setHighlights(nh); saveJSON("note-highlights", nh, false); }

  const filtered = STUDY_NOTES.filter(n => !query || n.banner.toLowerCase().includes(query.toLowerCase()) || n.bullets.some(b => b.toLowerCase().includes(query.toLowerCase())));
  const active = STUDY_NOTES.find(n => n.banner === openTopic);

  if (active) {
    return (
      <div className="fade-in">
        <button onClick={() => setOpenTopic(null)} className="press" style={{ display: "flex", alignItems: "center", gap: 6, background: "none", border: "none", color: t.navy, fontWeight: 700, fontSize: 13.5, cursor: "pointer", marginBottom: 16 }}>
          <ChevronLeft size={16} /> All Study Notes
        </button>
        <Card style={{ padding: 26 }}>
          <div style={{ display: "flex", justifyContent: "space-between", alignItems: "flex-start", gap: 12, marginBottom: 18 }}>
            <div className="f-serif" style={{ fontSize: 19, fontWeight: 700, color: t.navy, lineHeight: 1.4 }}>{active.banner}</div>
            <button onClick={() => toggleNoteBookmark(active.banner)} className="press" style={{ background: "none", border: "none", cursor: "pointer", flexShrink: 0 }}>
              <Bookmark size={20} color={bookmarkedNotes[active.banner] ? t.amber : t.textFaint} fill={bookmarkedNotes[active.banner] ? t.amber : "none"} />
            </button>
          </div>
          <div style={{ display: "flex", flexDirection: "column", gap: 12 }}>
            {active.bullets.map((b, i) => {
              const key = active.banner + "::" + i;
              return (
                <div key={i} onClick={() => toggleHighlight(key)} style={{ display: "flex", gap: 10, padding: "10px 14px", borderRadius: 10, cursor: "pointer", background: highlights[key] ? t.amberSoft : t.bgAlt, border: `1px solid ${highlights[key] ? t.amber + "66" : t.cardBorder}` }}>
                  <div style={{ width: 6, height: 6, borderRadius: "50%", background: t.navy, marginTop: 7, flexShrink: 0 }} />
                  <div style={{ fontSize: 14, lineHeight: 1.55, color: t.text }}>{b}</div>
                </div>
              );
            })}
          </div>
        </Card>
      </div>
    );
  }

  return (
    <div className="fade-in">
      <SectionHeader icon={BookOpen} title="Study Notes" />
      <div style={{ position: "relative", marginBottom: 18 }}>
        <Search size={16} color={t.textFaint} style={{ position: "absolute", left: 14, top: 13 }} />
        <input value={query} onChange={e => setQuery(e.target.value)} placeholder="Search notes..."
          style={{ width: "100%", padding: "11px 14px 11px 38px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.card, fontSize: 14, color: t.text, outline: "none" }} />
      </div>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(230px, 1fr))", gap: 12 }}>
        {filtered.map(n => (
          <Card key={n.banner} hover onClick={() => setOpenTopic(n.banner)} style={{ padding: 18 }}>
            <div style={{ display: "flex", justifyContent: "space-between", alignItems: "flex-start", gap: 8 }}>
              <div className="f-serif" style={{ fontSize: 14, fontWeight: 700, color: t.text, lineHeight: 1.4 }}>{n.banner}</div>
              {bookmarkedNotes[n.banner] && <Bookmark size={14} color={t.amber} fill={t.amber} style={{ flexShrink: 0, marginTop: 2 }} />}
            </div>
            <div style={{ fontSize: 12, color: t.textFaint, marginTop: 8 }}>{n.bullets.length} key points</div>
          </Card>
        ))}
        {filtered.length === 0 && <EmptyState icon={Search} text="No notes match your search" />}
      </div>
    </div>
  );
}

function PerformanceScreen() {
  const { t, history, streak } = useApp();
  const totalAttempts = history.length;
  const avgPct = totalAttempts ? Math.round(history.reduce((s, h) => s + h.pct, 0) / totalAttempts) : 0;
  const totalQAnswered = history.reduce((s, h) => s + h.total, 0);

  const trendData = history.slice(0, 14).reverse().map((h, i) => ({ name: `#${i + 1}`, score: h.pct }));

  // aggregate weakest/strongest across all attempts using stored bySource if present
  const agg = {};
  history.forEach(h => {
    if (h.bySource) {
      Object.entries(h.bySource).forEach(([cat, v]) => {
        if (!agg[cat]) agg[cat] = { correct: 0, total: 0 };
        agg[cat].correct += v.correct; agg[cat].total += v.total;
      });
    }
  });
  const aggArr = Object.entries(agg).map(([name, v]) => ({ name, pct: Math.round((v.correct / v.total) * 100), total: v.total })).sort((a, b) => a.pct - b.pct);

  return (
    <div className="fade-in">
      <SectionHeader icon={BarChart3} title="Performance" />

      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(150px, 1fr))", gap: 12, marginBottom: 24 }}>
        <StatCard icon={TrendingUp} label="Average Score" value={`${avgPct}%`} color={t.navy} bg={t.navySoft} />
        <StatCard icon={ClipboardList} label="Exams Taken" value={totalAttempts} color={t.emerald} bg={t.emeraldSoft} />
        <StatCard icon={Layers} label="Questions Answered" value={totalQAnswered} color={t.amber} bg={t.amberSoft} />
        <StatCard icon={Flame} label="Study Streak" value={`${streak}d`} color={t.red} bg={t.redSoft} />
      </div>

      {trendData.length > 1 && (
        <Card style={{ padding: 20, marginBottom: 20 }}>
          <div style={{ fontSize: 13, fontWeight: 700, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 14 }}>Score Trend (Recent Attempts)</div>
          <ResponsiveContainer width="100%" height={200}>
            <LineChart data={trendData}>
              <CartesianGrid strokeDasharray="3 3" stroke={t.cardBorder} />
              <XAxis dataKey="name" tick={{ fontSize: 11, fill: t.textFaint }} />
              <YAxis domain={[0, 100]} tick={{ fontSize: 11, fill: t.textFaint }} />
              <Tooltip contentStyle={{ background: t.card, border: `1px solid ${t.cardBorder}`, borderRadius: 8, fontSize: 12 }} />
              <Line type="monotone" dataKey="score" stroke={t.navy} strokeWidth={2.5} dot={{ r: 3, fill: t.navy }} />
            </LineChart>
          </ResponsiveContainer>
        </Card>
      )}

      {aggArr.length > 0 && (
        <Card style={{ padding: 20, marginBottom: 20 }}>
          <div style={{ fontSize: 13, fontWeight: 700, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 14 }}>Category Breakdown (All-Time)</div>
          <div style={{ display: "flex", flexDirection: "column", gap: 10 }}>
            {aggArr.map(a => (
              <div key={a.name} style={{ display: "flex", alignItems: "center", gap: 10 }}>
                <div style={{ width: 150, fontSize: 12.5, color: t.text, flexShrink: 0, overflow: "hidden", textOverflow: "ellipsis", whiteSpace: "nowrap" }}>{a.name}</div>
                <div style={{ flex: 1, height: 8, background: t.cardBorder, borderRadius: 4, overflow: "hidden" }}>
                  <div style={{ height: "100%", width: `${a.pct}%`, background: a.pct >= 50 ? t.emerald : t.red }} />
                </div>
                <div className="f-mono" style={{ fontSize: 11.5, width: 40, textAlign: "right", color: t.textMuted }}>{a.pct}%</div>
              </div>
            ))}
          </div>
        </Card>
      )}

      {totalAttempts === 0 && <EmptyState icon={BarChart3} text="No performance data yet" sub="Complete a mock exam to see your stats here" />}
    </div>
  );
}

function ProfileScreen() {
  const { t, profile, setProfile, history, signOut, userId, isAdmin } = useApp();
  const [form, setForm] = useState(profile);
  const [saved, setSaved] = useState(false);
  const fileRef = useRef(null);
  const [pushOn, setPushOn] = useState(false);
  const [pushBusy, setPushBusy] = useState(false);
  const [pushError, setPushError] = useState("");
  const [referredCount, setReferredCount] = useState(0);
  const [linkCopied, setLinkCopied] = useState(false);

  useEffect(() => {
    setForm(profile);
  }, [profile]);

  useEffect(() => {
    if (isPushSupported()) isPushSubscribed().then(setPushOn);
  }, []);

  useEffect(() => {
    if (!userId) return;
    supabase.from("profiles").select("id", { count: "exact", head: true }).eq("referred_by", userId)
      .then(({ count }) => setReferredCount(count || 0));
  }, [userId]);

  const referralLink = profile.referralCode ? `${window.location.origin}/?ref=${profile.referralCode}` : "";
  function copyReferralLink() {
    navigator.clipboard.writeText(referralLink).then(() => {
      setLinkCopied(true);
      setTimeout(() => setLinkCopied(false), 2000);
    });
  }

  async function togglePush() {
    setPushError(""); setPushBusy(true);
    try {
      if (pushOn) { await unsubscribeFromPush(); setPushOn(false); }
      else { await subscribeToPush(userId); setPushOn(true); }
    } catch (err) {
      setPushError(err.message || "Couldn't update notification settings.");
    } finally {
      setPushBusy(false);
    }
  }

  function handlePhoto(e) {
    const file = e.target.files[0];
    if (!file) return;
    if (file.size > 900000) { alert("Please choose a smaller image (under ~900KB)."); return; }
    const reader = new FileReader();
    reader.onload = () => setForm(f => ({ ...f, photo: reader.result }));
    reader.readAsDataURL(file);
  }

  function save() {
    setProfile(form);
    saveJSON("profile", form, false);
    setSaved(true);
    setTimeout(() => setSaved(false), 1800);
  }

  const totalAttempts = history.length;
  const avgPct = totalAttempts ? Math.round(history.reduce((s, h) => s + h.pct, 0) / totalAttempts) : 0;
  const badges = [
    { id: "first", label: "First Exam", earned: totalAttempts >= 1, icon: PlayCircle },
    { id: "ten", label: "10 Exams Completed", earned: totalAttempts >= 10, icon: Medal },
    { id: "hundred", label: "100 Questions Answered", earned: history.reduce((s, h) => s + h.total, 0) >= 100, icon: Layers },
    { id: "high", label: "Scored 90%+", earned: history.some(h => h.pct >= 90), icon: Crown },
    { id: "week", label: "7-Day Streak", earned: computeStreak(history) >= 7, icon: Flame },
  ];

  return (
    <div className="fade-in">
      <SectionHeader icon={User} title="My Profile" />

      <Card style={{ padding: 24, marginBottom: 20 }}>
        <div style={{ display: "flex", gap: 20, alignItems: "center", flexWrap: "wrap", marginBottom: 22 }}>
          <div style={{ position: "relative" }}>
            <div style={{ width: 84, height: 84, borderRadius: "50%", background: t.navySoft, display: "flex", alignItems: "center", justifyContent: "center", overflow: "hidden", border: `2px solid ${t.navy}` }}>
              {form.photo ? <img src={form.photo} alt="" style={{ width: "100%", height: "100%", objectFit: "cover" }} /> : <User size={34} color={t.navy} />}
            </div>
            <button onClick={() => fileRef.current.click()} className="press" style={{ position: "absolute", bottom: -2, right: -2, background: t.navy, border: `2px solid ${t.card}`, borderRadius: "50%", width: 30, height: 30, display: "flex", alignItems: "center", justifyContent: "center", cursor: "pointer" }}>
              <Camera size={13} color="#fff" />
            </button>
            <input ref={fileRef} type="file" accept="image/*" onChange={handlePhoto} style={{ display: "none" }} />
          </div>
          <div>
            <div className="f-serif" style={{ fontSize: 19, fontWeight: 700, color: t.text }}>{form.name || "Add your name"}</div>
            <div style={{ fontSize: 13, color: t.textFaint, marginTop: 2 }}>{form.level || "Nursing candidate"}</div>
          </div>
        </div>

        <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(200px, 1fr))", gap: 14 }}>
          <Field label="Full Name" value={form.name} onChange={v => setForm(f => ({ ...f, name: v }))} icon={User} />
          <Field label="Email" value={form.email} onChange={v => setForm(f => ({ ...f, email: v }))} icon={Mail} />
          <Field label="Hospital" value={form.hospital} onChange={v => setForm(f => ({ ...f, hospital: v }))} icon={GraduationCap} />
          <div style={{ gridColumn: "1 / -1" }}>
            <SchoolPicker value={form.school} onChange={v => setForm(f => ({ ...f, school: v }))} label="School / College (Post Basic)" />
          </div>
          <Field label="Programme Level" value={form.level} onChange={v => setForm(f => ({ ...f, level: v }))} icon={Star} />
        </div>
        <div style={{ marginTop: 18 }}>
          <Button variant="primary" onClick={save}>{saved ? "Saved \u2713" : "Save Profile"}</Button>
        </div>
      </Card>

      {isPushSupported() && (
        <Card style={{ padding: 16, marginBottom: 20, display: "flex", alignItems: "center", justifyContent: "space-between", gap: 14 }}>
          <div style={{ display: "flex", alignItems: "center", gap: 12 }}>
            <IconBadge icon={pushOn ? Bell : BellOff} color={pushOn ? t.navy : t.textFaint} bg={pushOn ? t.navySoft : t.bgAlt} size={38} />
            <div>
              <div style={{ fontSize: 13, fontWeight: 700, color: t.text }}>Push Notifications</div>
              <div style={{ fontSize: 11.5, color: t.textFaint }}>{pushOn ? "On — reminders and new-content alerts enabled" : "Off — get daily reminders and new-content alerts"}</div>
              {pushError && <div style={{ fontSize: 11, color: t.red, marginTop: 3 }}>{pushError}</div>}
            </div>
          </div>
          <Button size="sm" variant={pushOn ? "ghost" : "soft"} disabled={pushBusy} onClick={togglePush}>
            {pushBusy ? "…" : pushOn ? "Turn Off" : "Turn On"}
          </Button>
        </Card>
      )}

      {profile.referralCode && (
        <Card style={{ padding: 16, marginBottom: 20 }}>
          <div style={{ display: "flex", alignItems: "center", gap: 12, marginBottom: 12 }}>
            <IconBadge icon={Gift} color={t.amber} bg={t.amberSoft} size={38} />
            <div>
              <div style={{ fontSize: 13, fontWeight: 700, color: t.text }}>Invite Friends</div>
              <div style={{ fontSize: 11.5, color: t.textFaint }}>{referredCount} friend{referredCount === 1 ? "" : "s"} joined using your link</div>
            </div>
          </div>
          <div style={{ display: "flex", alignItems: "center", gap: 8, border: `1px solid ${t.cardBorder}`, borderRadius: 10, padding: "9px 12px", background: t.bgAlt }}>
            <div style={{ flex: 1, fontSize: 12.5, color: t.textMuted, overflow: "hidden", textOverflow: "ellipsis", whiteSpace: "nowrap" }}>{referralLink}</div>
            <button onClick={copyReferralLink} className="press" style={{ background: "none", border: "none", cursor: "pointer", display: "flex", alignItems: "center", gap: 4, color: t.navy, fontSize: 12, fontWeight: 700 }}>
              <Copy size={13} /> {linkCopied ? "Copied!" : "Copy"}
            </button>
          </div>
          <ReferralRewardsNote />
        </Card>
      )}

      {isAdmin && (
        <Card style={{ padding: 16, marginBottom: 20, display: "flex", alignItems: "center", justifyContent: "space-between", gap: 14 }}>
          <div>
            <div style={{ fontSize: 13, fontWeight: 700, color: t.text }}>Show My Score on Dashboard</div>
            <div style={{ fontSize: 11.5, color: t.textFaint }}>{form.showScoreOnDashboard !== false ? "On — your own exam stats appear on your Home screen" : "Off — your exam stats are hidden from your own Home screen"}</div>
          </div>
          <Button size="sm" variant={form.showScoreOnDashboard !== false ? "ghost" : "soft"}
            onClick={() => { const next = { ...form, showScoreOnDashboard: !(form.showScoreOnDashboard !== false) }; setForm(next); setProfile(next); saveJSON("profile", next, false); }}>
            {form.showScoreOnDashboard !== false ? "Turn Off" : "Turn On"}
          </Button>
        </Card>
      )}

      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(150px, 1fr))", gap: 12, marginBottom: 20 }}>
        <StatCard icon={ClipboardList} label="Exams Taken" value={totalAttempts} color={t.navy} bg={t.navySoft} />
        <StatCard icon={TrendingUp} label="Average Score" value={`${avgPct}%`} color={t.emerald} bg={t.emeraldSoft} />
      </div>

      <SectionHeader icon={Award} title="Achievements" />
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(160px, 1fr))", gap: 12 }}>
        {badges.map(b => (
          <Card key={b.id} style={{ padding: 16, textAlign: "center", opacity: b.earned ? 1 : 0.4 }}>
            <div style={{ display: "flex", justifyContent: "center", marginBottom: 8 }}>
              <IconBadge icon={b.earned ? b.icon : Lock} color={b.earned ? t.amber : t.textFaint} bg={b.earned ? t.amberSoft : t.bgAlt} size={40} />
            </div>
            <div style={{ fontSize: 12.5, fontWeight: 700, color: t.text }}>{b.label}</div>
          </Card>
        ))}
      </div>

      <div style={{ marginTop: 20 }}>
        <Button variant="ghost" full onClick={signOut}>Sign Out</Button>
      </div>
    </div>
  );
}

function BookmarksScreen({ startQuiz }) {
  const { t, bookmarks, toggleBookmark } = useApp();
  const qs = QUESTION_BANK.filter(q => bookmarks.includes(q.id));
  return (
    <div className="fade-in">
      <SectionHeader icon={Bookmark} title="Bookmarked Questions"
        action={qs.length > 0 && <Button size="sm" variant="soft" icon={PlayCircle} onClick={() => startQuiz({ count: qs.length, category: "Bookmarks", idPool: qs.map(q => q.id) })}>Practice All</Button>} />
      {qs.length === 0 ? (
        <EmptyState icon={Bookmark} text="No bookmarks yet" sub="Tap the bookmark icon on any question during review to save it here" />
      ) : (
        <div style={{ display: "flex", flexDirection: "column", gap: 12 }}>
          {qs.map(q => (
            <Card key={q.id} style={{ padding: 16 }}>
              <div style={{ display: "flex", justifyContent: "space-between", gap: 10, marginBottom: 8 }}>
                <div style={{ fontSize: 12, fontWeight: 700, color: t.navy }}>{q.categoryIcon} {q.category}</div>
                <button onClick={() => toggleBookmark(q.id)} style={{ background: "none", border: "none", cursor: "pointer" }}><Bookmark size={16} color={t.amber} fill={t.amber} /></button>
              </div>
              <div style={{ fontSize: 14, fontWeight: 600, color: t.text, marginBottom: 6 }}>{q.q}</div>
              <div style={{ fontSize: 12.5, color: t.emerald, fontWeight: 700 }}>Answer: {LETTERS[q.ansIdx]}) {q.opts[q.ansIdx]}</div>
            </Card>
          ))}
        </div>
      )}
    </div>
  );
}

function LeaderboardScreen() {
  const { t, profile } = useApp();
  const [entries, setEntries] = useState([]);
  const [range, setRange] = useState("week");
  const [schoolOnly, setSchoolOnly] = useState(false);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    loadJSON("leaderboard-entries", [], true).then(e => { setEntries(e); setLoading(false); });
  }, []);

  const now = Date.now();
  const rangeMs = range === "week" ? 7 * 86400000 : 30 * 86400000;
  const mySchool = (profile.school || "").trim().toLowerCase();
  const filtered = entries.filter(e => now - new Date(e.date).getTime() < rangeMs && (!schoolOnly || (mySchool && (e.school || "").trim().toLowerCase() === mySchool)));
  const best = {};
  filtered.forEach(e => { if (!best[e.name] || e.pct > best[e.name].pct) best[e.name] = e; });
  const ranked = Object.values(best).sort((a, b) => b.pct - a.pct).slice(0, 20);

  return (
    <div className="fade-in">
      <SectionHeader icon={Trophy} title="Leaderboard" />
      <Card style={{ padding: 14, marginBottom: 16, background: t.navySoft, border: "none" }}>
        <div style={{ fontSize: 12.5, color: t.navy, lineHeight: 1.5 }}>
          Scores here are visible to everyone using this app. Set your name in <strong>Profile</strong> and submit a score from any exam results page to join in.
        </div>
      </Card>
      <div style={{ display: "flex", gap: 8, marginBottom: 18 }}>
        <Chip active={range === "week"} onClick={() => setRange("week")}>This Week</Chip>
        <Chip active={range === "month"} onClick={() => setRange("month")}>This Month</Chip>
        {profile.school && <Chip active={schoolOnly} onClick={() => setSchoolOnly(v => !v)}>🏫 My school</Chip>}
      </div>
      {schoolOnly && <div style={{ fontSize: 12.5, color: t.textMuted, margin: "-8px 0 14px" }}>Study group: students from <b>{profile.school}</b>. Scores submitted from now on carry your school.</div>}
      {loading ? (
        <EmptyState icon={Trophy} text="Loading..." />
      ) : ranked.length === 0 ? (
        <EmptyState icon={Trophy} text="No entries yet" sub="Be the first to submit a score" />
      ) : (
        <div style={{ display: "flex", flexDirection: "column", gap: 8 }}>
          {ranked.map((e, i) => (
            <Card key={e.name + i} style={{ padding: "14px 18px", display: "flex", alignItems: "center", gap: 14, borderColor: e.name === profile.name ? t.navy : t.cardBorder }}>
              <div className="f-mono" style={{ width: 26, textAlign: "center", fontWeight: 800, color: i === 0 ? t.amber : i === 1 ? t.textMuted : i === 2 ? "#B87333" : t.textFaint, fontSize: i < 3 ? 18 : 14 }}>
                {i === 0 ? <Crown size={18} color={t.amber} /> : `#${i + 1}`}
              </div>
              <div style={{ flex: 1, minWidth: 0 }}><div style={{ fontSize: 14, fontWeight: 700, color: t.text }}>{e.name}{e.name === profile.name && <span style={{ color: t.navy, fontWeight: 600 }}> (you)</span>}</div>{e.school && <div style={{ fontSize: 11.5, color: t.textFaint }}>{e.school}</div>}</div>
              <div className="f-mono" style={{ fontWeight: 800, color: t.navy, fontSize: 15 }}>{e.pct}%</div>
            </Card>
          ))}
        </div>
      )}
    </div>
  );
}

function FlashcardsScreen() {
  const { t, bookmarks } = useApp();
  const [category, setCategory] = useState("All");
  const [deck, setDeck] = useState(null);
  const [i, setI] = useState(0);
  const [flipped, setFlipped] = useState(false);

  function startDeck(cat) {
    const pool = cat === "Bookmarks" ? QUESTION_BANK.filter(q => bookmarks.includes(q.id)) : cat === "All" ? QUESTION_BANK : QUESTION_BANK.filter(q => q.category === cat);
    setDeck(shuffle(pool, Date.now() % 100000).slice(0, 25));
    setI(0); setFlipped(false); setCategory(cat);
  }

  if (!deck) {
    return (
      <div className="fade-in">
        <SectionHeader icon={Layers} title="Flashcards" />
        <div style={{ fontSize: 13.5, color: t.textMuted, marginBottom: 16 }}>Pick a category to flip through as flashcards.</div>
        <div style={{ display: "flex", flexWrap: "wrap", gap: 8 }}>
          <Chip onClick={() => startDeck("All")}>📚 Mixed &middot; All</Chip>
          {bookmarks.length > 0 && <Chip onClick={() => startDeck("Bookmarks")} icon="⭐">Bookmarks ({bookmarks.length})</Chip>}
          {CATEGORY_LIST.map(c => <Chip key={c.name} onClick={() => startDeck(c.name)} icon={c.icon}>{c.name}</Chip>)}
        </div>
      </div>
    );
  }

  const q = deck[i];
  return (
    <div className="fade-in">
      <button onClick={() => setDeck(null)} className="press" style={{ display: "flex", alignItems: "center", gap: 6, background: "none", border: "none", color: t.navy, fontWeight: 700, fontSize: 13.5, cursor: "pointer", marginBottom: 16 }}>
        <ChevronLeft size={16} /> Choose different deck
      </button>
      <div style={{ fontSize: 12.5, color: t.textFaint, textAlign: "center", marginBottom: 14 }}>Card {i + 1} of {deck.length} &middot; {category}</div>
      <div onClick={() => setFlipped(f => !f)} style={{ perspective: 1200, marginBottom: 20 }}>
        <Card hover style={{ padding: 30, minHeight: 220, display: "flex", alignItems: "center", justifyContent: "center", textAlign: "center" }}>
          {!flipped ? (
            <div>
              <div style={{ fontSize: 11, color: t.navy, fontWeight: 700, marginBottom: 14, textTransform: "uppercase" }}>{q.categoryIcon} {q.category}</div>
              <div className="f-serif" style={{ fontSize: 18, fontWeight: 600, color: t.text, lineHeight: 1.5 }}>{q.q}</div>
              <div style={{ fontSize: 12, color: t.textFaint, marginTop: 18 }}>Tap to reveal answer</div>
            </div>
          ) : (
            <div>
              <div style={{ fontSize: 15, fontWeight: 800, color: t.emerald, marginBottom: 12 }}>{LETTERS[q.ansIdx]}) {q.opts[q.ansIdx]}</div>
              <div style={{ fontSize: 15, color: t.text, lineHeight: 1.6, whiteSpace: "pre-line" }}>{q.exp}</div>
            </div>
          )}
        </Card>
      </div>
      <div style={{ display: "flex", justifyContent: "space-between", gap: 10 }}>
        <Button variant="ghost" icon={ChevronLeft} onClick={() => { setI(x => Math.max(0, x - 1)); setFlipped(false); }} disabled={i === 0}>Prev</Button>
        <Button variant="primary" style={{ flexDirection: "row-reverse" }} icon={ChevronRight} onClick={() => { setI(x => Math.min(deck.length - 1, x + 1)); setFlipped(false); }} disabled={i === deck.length - 1}>Next</Button>
      </div>
    </div>
  );
}

function DailyChallengeScreen({ startQuiz }) {
  const { t } = useApp();
  const [done, setDone] = useState(null);
  const key = `daily-${dailySeed()}`;

  useEffect(() => { loadJSON(key, null, false).then(setDone); }, [key]);

  const preview = buildQuizSet(10, "All", dailySeed());

  return (
    <div className="fade-in">
      <SectionHeader icon={Sparkles} title="Daily Challenge" />
      <Card style={{ padding: 26, textAlign: "center", background: `linear-gradient(135deg, ${t.navy}, ${t.navyDark})`, color: "#fff", border: "none" }}>
        <Sparkles size={30} color="#FFB84D" style={{ marginBottom: 10 }} />
        <div className="f-serif" style={{ fontSize: 19, fontWeight: 700, marginBottom: 6 }}>Today's 10 Questions</div>
        <div style={{ fontSize: 13, opacity: 0.8, marginBottom: 20 }}>{new Date().toLocaleDateString("en-GB", { weekday: "long", month: "long", day: "numeric" })}</div>
        {done ? (
          <div>
            <div className="f-mono" style={{ fontSize: 32, fontWeight: 800, marginBottom: 4 }}>{done.pct}%</div>
            <div style={{ fontSize: 13, opacity: 0.8 }}>Completed \u2014 come back tomorrow for a new set</div>
          </div>
        ) : (
          <Button variant="accent" icon={PlayCircle} onClick={() => startQuiz({ count: 10, category: "Daily Challenge", seedOverride: dailySeed(), dailyKey: key })}>Start Today's Challenge</Button>
        )}
      </Card>
    </div>
  );
}

function RandomQuestionScreen() {
  const { t, toggleBookmark, bookmarks } = useApp();
  const [q, setQ] = useState(() => shuffle(QUESTION_BANK, Date.now())[0]);
  const [selected, setSelected] = useState(null);
  const [tally, setTally] = useState({ correct: 0, total: 0 });

  function next() {
    setQ(shuffle(QUESTION_BANK, Date.now() + Math.random() * 1000)[0]);
    setSelected(null);
  }
  function pick(i) {
    if (selected !== null) return;
    setSelected(i);
    setTally(tt => ({ correct: tt.correct + (i === q.ansIdx ? 1 : 0), total: tt.total + 1 }));
  }

  return (
    <div className="fade-in">
      <SectionHeader icon={Shuffle} title="Random Question Drill" action={<div className="f-mono" style={{ fontSize: 13, color: t.textMuted }}>{tally.correct}/{tally.total} correct</div>} />
      <Card style={{ padding: 24 }}>
        <div style={{ display: "flex", justifyContent: "space-between", marginBottom: 14 }}>
          <div style={{ fontSize: 12, fontWeight: 700, color: t.navy }}>{q.categoryIcon} {q.category}</div>
          <button onClick={() => toggleBookmark(q.id)} style={{ background: "none", border: "none", cursor: "pointer" }}>
            <Bookmark size={17} color={bookmarks.includes(q.id) ? t.amber : t.textFaint} fill={bookmarks.includes(q.id) ? t.amber : "none"} />
          </button>
        </div>
        <div className="f-serif" style={{ fontSize: 17.5, fontWeight: 600, color: t.text, marginBottom: 20, lineHeight: 1.5 }}>{q.q}</div>
        <div style={{ display: "flex", flexDirection: "column", gap: 10, marginBottom: selected !== null ? 16 : 0 }}>
          {q.opts.map((opt, i) => {
            let border = t.cardBorder, bg = t.bgAlt, color = t.text;
            if (selected !== null) {
              if (i === q.ansIdx) { border = t.emerald; bg = t.emeraldSoft; color = t.emerald; }
              else if (i === selected) { border = t.red; bg = t.redSoft; color = t.red; }
            }
            return (
              <button key={i} onClick={() => pick(i)} className="press" style={{ textAlign: "left", padding: "13px 16px", borderRadius: 12, border: `1.5px solid ${border}`, background: bg, color, cursor: selected === null ? "pointer" : "default", fontSize: 14.5, fontWeight: selected !== null && i === q.ansIdx ? 700 : 500 }}>
                <span className="f-mono" style={{ fontWeight: 800, marginRight: 8 }}>{LETTERS[i]}</span>{opt}
              </button>
            );
          })}
        </div>
        {selected !== null && (
          <div style={{ fontSize: 15, lineHeight: 1.6, whiteSpace: "pre-line", color: t.text, background: t.bgAlt, padding: "12px 14px", borderRadius: 10, marginBottom: 16 }}>
            <span style={{ fontWeight: 700, color: t.navy }}>Why: </span>{q.exp}
            <ExplainButtons q={q} />
          </div>
        )}
        <Button full variant="primary" icon={Shuffle} onClick={next}>{selected === null ? "Skip" : "Next Question"}</Button>
      </Card>
    </div>
  );
}

function WrongReviewScreen({ startQuiz }) {
  const { t, wrongBank } = useApp();
  const ids = Object.keys(wrongBank).map(Number);
  const qs = QUESTION_BANK.filter(q => ids.includes(q.id));
  return (
    <div className="fade-in">
      <SectionHeader icon={XCircle} title="Wrong Answer Review"
        action={qs.length > 0 && <Button size="sm" variant="soft" icon={PlayCircle} onClick={() => startQuiz({ count: qs.length, category: "Wrong Answers", idPool: ids })}>Retake All</Button>} />
      {qs.length === 0 ? (
        <EmptyState icon={CheckCircle2} text="No missed questions on file" sub="Questions you get wrong in exams will appear here for extra review" />
      ) : (
        <div style={{ display: "flex", flexDirection: "column", gap: 12 }}>
          {qs.map(q => (
            <Card key={q.id} style={{ padding: 16 }}>
              <div style={{ display: "flex", justifyContent: "space-between", marginBottom: 8 }}>
                <div style={{ fontSize: 12, fontWeight: 700, color: t.navy }}>{q.categoryIcon} {q.category}</div>
                <div className="f-mono" style={{ fontSize: 11.5, color: t.red, fontWeight: 700 }}>missed \u00d7{wrongBank[q.id]?.count || 1}</div>
              </div>
              <div style={{ fontSize: 14, fontWeight: 600, color: t.text, marginBottom: 8 }}>{q.q}</div>
              <div style={{ fontSize: 12.5, color: t.emerald, fontWeight: 700, marginBottom: 6 }}>Correct: {LETTERS[q.ansIdx]}) {q.opts[q.ansIdx]}</div>
              <div style={{ fontSize: 14, color: t.text, lineHeight: 1.55, whiteSpace: "pre-line" }}>{q.exp}</div>
              <ExplainButtons q={q} />
            </Card>
          ))}
        </div>
      )}
    </div>
  );
}

function SearchScreen() {
  const { t } = useApp();
  const [query, setQuery] = useState("");
  const results = query.length < 3 ? [] : QUESTION_BANK.filter(q => q.q.toLowerCase().includes(query.toLowerCase())).slice(0, 40);
  const noteResults = query.length < 3 ? [] : STUDY_NOTES.filter(n => n.banner.toLowerCase().includes(query.toLowerCase()) || n.bullets.some(b => b.toLowerCase().includes(query.toLowerCase())));

  return (
    <div className="fade-in">
      <SectionHeader icon={Search} title="Search" />
      <div style={{ position: "relative", marginBottom: 20 }}>
        <Search size={16} color={t.textFaint} style={{ position: "absolute", left: 14, top: 13 }} />
        <input autoFocus value={query} onChange={e => setQuery(e.target.value)} placeholder="Search questions or notes (3+ characters)..."
          style={{ width: "100%", padding: "12px 14px 12px 38px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.card, fontSize: 14.5, color: t.text, outline: "none" }} />
      </div>
      {query.length >= 3 && (
        <div style={{ fontSize: 12.5, color: t.textFaint, marginBottom: 14 }}>{results.length} questions &middot; {noteResults.length} note topics</div>
      )}
      {noteResults.length > 0 && (
        <div style={{ marginBottom: 24 }}>
          <div style={{ fontSize: 12, fontWeight: 700, color: t.textMuted, textTransform: "uppercase", marginBottom: 10 }}>Study Notes</div>
          <div style={{ display: "flex", flexDirection: "column", gap: 8 }}>
            {noteResults.slice(0, 6).map(n => (
              <Card key={n.banner} style={{ padding: 14, fontSize: 13.5, fontWeight: 600, color: t.text }}>{n.banner}</Card>
            ))}
          </div>
        </div>
      )}
      {results.length > 0 && (
        <div>
          <div style={{ fontSize: 12, fontWeight: 700, color: t.textMuted, textTransform: "uppercase", marginBottom: 10 }}>Questions</div>
          <div style={{ display: "flex", flexDirection: "column", gap: 10 }}>
            {results.map(q => (
              <Card key={q.id} style={{ padding: 14 }}>
                <div style={{ fontSize: 11.5, fontWeight: 700, color: t.navy, marginBottom: 4 }}>{q.categoryIcon} {q.category}</div>
                <div style={{ fontSize: 13.5, color: t.text }}>{q.q}</div>
              </Card>
            ))}
          </div>
        </div>
      )}
      {query.length >= 3 && results.length === 0 && noteResults.length === 0 && <EmptyState icon={Search} text="No matches found" />}
    </div>
  );
}
const NAV_MAIN = [
  { id: "home", label: "Home", icon: Home },
  { id: "setup", label: "Mock Exam", icon: ClipboardList },
  { id: "planner", label: "Study Planner", icon: CalendarCheck },
  { id: "categories", label: "Categories", icon: Grid3x3 },
  { id: "learning", label: "Learning", icon: GraduationCap },
  { id: "calculators", label: "Calculators", icon: Calculator },
  { id: "notes", label: "Study Notes", icon: BookOpen },
  { id: "performance", label: "Performance", icon: BarChart3 },
  { id: "papers", label: "Mock Papers", icon: Award },
];
const NAV_MORE = [
  { id: "examroom", label: "Exam Room", icon: ClipboardCheck },
  { id: "welcome", label: "Getting Started", icon: Compass },
  { id: "subscribe", label: "Subscribe", icon: Crown },
  { id: "newquestions", label: "New Questions", icon: BadgePlus },
  { id: "bookmarks", label: "Bookmarks", icon: Bookmark },
  { id: "wrongreview", label: "Wrong Answers", icon: XCircle },
  { id: "flashcards", label: "Flashcards", icon: Layers },
  { id: "readiness", label: "Exam Readiness", icon: Target },
  { id: "drugs", label: "Drug Guide", icon: Pill },
  { id: "labs", label: "Lab Values", icon: FlaskConical },
  { id: "careplan", label: "Care Plan Builder", icon: ClipboardPen },
  { id: "glossary", label: "Medical Dictionary", icon: BookA },
  { id: "logbook", label: "Clinical Logbook", icon: NotebookPen },
  { id: "badges", label: "Badges & Level", icon: Award },
  { id: "focus", label: "Focus Timer", icon: TimerIcon },
  { id: "drugcalc", label: "Drug Calculation Quiz", icon: Calculator },
  { id: "sbar", label: "SBAR Handover Practice", icon: MessagesSquare },
  { id: "qotd", label: "Question of the Day", icon: HelpCircle },
  { id: "past", label: "Past Questions", icon: ScrollText },
  { id: "certificate", label: "Readiness Certificate", icon: Medal },
  { id: "offline", label: "Use Offline", icon: WifiOff },
  { id: "review", label: "Smart Review", icon: Repeat },
  { id: "weekly", label: "Weekly National Mock", icon: Trophy },
  { id: "picquiz", label: "Picture Quiz", icon: ImageIcon },
  { id: "report", label: "Progress Report", icon: Share2 },
  { id: "daily", label: "Daily Challenge", icon: Sparkles },
  { id: "random", label: "Random Question", icon: Shuffle },
  { id: "leaderboard", label: "Leaderboard", icon: Trophy },
  { id: "search", label: "Search", icon: Search },
  { id: "midwifery", label: "Midwifery Section", icon: Heart },
  { id: "osce", label: "OSCE Prep", icon: Stethoscope },
  { id: "viva", label: "Viva / Instruments", icon: Microscope },
  { id: "topics", label: ({ anaes: "Anaesthesia Topics", periop: "Theatre Topics", gen: "Nursing & Midwifery Topics", mid: "Midwifery Topics", onc: "Oncology Topics" })[PROGRAMME.id] || "ICU Topics", icon: Layers },
  { id: "profile", label: "Profile", icon: User },
  { id: "support", label: "Customer Care", icon: LifeBuoy },
  { id: "about", label: "About / Developer", icon: Info },
];
// Screens that need programme content stay hidden until that programme has it.
NAV_MAIN.splice(0, NAV_MAIN.length, ...NAV_MAIN.filter(n => viewEnabled(n.id)));
NAV_MORE.splice(0, NAV_MORE.length, ...NAV_MORE.filter(n => viewEnabled(n.id)));

// Free-preview allowlist: categories/labels a non-subscriber can still quiz on.
// "Weak Topics"/"Bookmarks"/"Wrong Answers"/"Retake" pull from a user's own prior
// history, so they stay free regardless of what category that content came from.
// Critical Care has a "Mixed Revision" category for the free trial. Other
// programmes' banks are organised by course, so their free trial is the mixed
// "All Categories" pool (still capped at FREE_TRIAL_LIMIT questions).
const FREE_CATEGORIES = PROGRAMME.isCcn ? ["Mixed Revision"] : ["All"];
const FREE_QUIZ_LABELS = ["Daily Challenge", "Weak Topics", "Bookmarks", "Wrong Answers", "Retake"];
// Lifetime cap on free-preview questions for brand-new (post-cutoff), unsubscribed
// members — see startQuiz().
const FREE_TRIAL_LIMIT = 200;
// All programmes except Critical Care are free until the start of Sunday
// 13 December 2026 (00:00 Nigeria time); subscription fees return then.
const FREE_ACCESS_UNTIL = new Date("2026-12-13T00:00:00+01:00");

// Grandfather cutoff: accounts created at or before this moment are "existing
// members" and keep free access to everything that existed in the bank as of this
// migration (questions.is_legacy = true) plus OSCE/Viva/Mock Papers, without
// subscribing. They still need to subscribe for content added after this date.
// Anyone signing up after this gets the same small free preview as always and
// must subscribe for the rest, same as this paywall already enforced.
const EXISTING_MEMBER_CUTOFF = new Date("2026-07-21T23:59:59Z");

const NAV_ADMIN = [
  { id: "admin-overview", label: "Overview", icon: LayoutDashboard },
  { id: "admin-review", label: "Review Questions", icon: Eye },
  { id: "admin-questions", label: "Manage Questions", icon: ClipboardList },
  { id: "admin-results", label: "All Users Results", icon: BarChart3 },
  { id: "admin-users", label: "Manage Users", icon: Lock },
  { id: "admin-notify", label: "Send Notification", icon: Bell },
  { id: "admin-schools", label: "Schools Dashboard", icon: Users },
];

export default function App() {
  const [themeMode, setThemeMode] = useState("light");
  // New students see the Getting Started guide first (once per device).
  // Links like ...app/#examroom or #subscribe open that page directly.
  const [view, setView] = useState(() => {
    const h = (window.location.hash || "").replace(/^#\/?/, "");
    if (["examroom", "subscribe", "learning", "calculators", "readiness", "drugs", "labs", "careplan", "glossary", "logbook", "badges", "focus", "drugcalc", "sbar", "qotd", "past", "certificate", "offline", "daily", "review", "weekly", "picquiz", "report"].includes(h) && viewEnabled(h)) return h;
    if (/^qotd\/\d+$/.test(h) && viewEnabled("qotd")) return "qotd";
    return welcomeSeen() ? "home" : "welcome";
  });
  const [viewParams, setViewParams] = useState(() => { const m = (window.location.hash || "").match(/^#\/?qotd\/(\d+)$/); return m ? { id: Number(m[1]) } : {}; });
  const [drawerOpen, setDrawerOpen] = useState(false);
  const [booted, setBooted] = useState(false);
  const [session, setSession] = useState(undefined); // undefined=checking, null=logged out, object=logged in
  // True after opening a password-reset link, until the student saves a new password.
  const [recovering, setRecovering] = useState(false);
  const [winWidth, setWinWidth] = useState(typeof window !== "undefined" ? window.innerWidth : 1200);
  const isMobile = winWidth < 900;

  useEffect(() => {
    function onResize() { setWinWidth(window.innerWidth); }
    window.addEventListener("resize", onResize);
    return () => window.removeEventListener("resize", onResize);
  }, []);

  const defaultProfile = { name: "", email: "", hospital: "", school: "", level: "", photo: null, role: "user", disabled: false, createdAt: null, referralCode: "", referredBy: null, showScoreOnDashboard: true };
  const [profile, setProfile] = useState(defaultProfile);
  const [subscription, setSubscription] = useState(null);
  const [bookmarks, setBookmarks] = useState([]);
  const [wrongBank, setWrongBank] = useState({});
  const [history, setHistory] = useState([]);
  const [inProgress, setInProgress] = useState(null);

  // active quiz runtime state
  const [quiz, setQuiz] = useState([]);
  const [idx, setIdx] = useState(0);
  const [answers, setAnswers] = useState({});
  const [flagged, setFlagged] = useState({});
  const [elapsed, setElapsed] = useState(0);
  const [lastQuizMeta, setLastQuizMeta] = useState({ category: "Mixed", dailyKey: null });
  const [leaderboardPrompt, setLeaderboardPrompt] = useState(false);
  const [showUpsell, setShowUpsell] = useState(false);
  const [isOffline, setIsOffline] = useState(!navigator.onLine);
  const [showBackOnline, setShowBackOnline] = useState(false);
  const [installPrompt, setInstallPrompt] = useState(null);
  const [isAppInstalled, setIsAppInstalled] = useState(
    window.matchMedia("(display-mode: standalone)").matches || window.navigator.standalone === true
  );
  const timerRef = useRef(null);

  useEffect(() => {
    function handleBeforeInstall(e) { e.preventDefault(); setInstallPrompt(e); }
    function handleInstalled() { setIsAppInstalled(true); setInstallPrompt(null); }
    window.addEventListener("beforeinstallprompt", handleBeforeInstall);
    window.addEventListener("appinstalled", handleInstalled);
    return () => {
      window.removeEventListener("beforeinstallprompt", handleBeforeInstall);
      window.removeEventListener("appinstalled", handleInstalled);
    };
  }, []);

  async function promptInstall() {
    if (!installPrompt) return;
    installPrompt.prompt();
    await installPrompt.userChoice;
    setInstallPrompt(null);
  }

  // Why the student was signed out without asking (wrong clock, lost session),
  // shown on the login screen. `n` makes a repeat of the same message show again.
  const [authNotice, setAuthNoticeState] = useState({ text: "", n: 0 });
  const setAuthNotice = text => setAuthNoticeState(prev => ({ text, n: prev.n + 1 }));
  const hadSession = useRef(false);
  const [clockWarning, setClockWarning] = useState(false);
  const userSignedOut = useRef(false);
  useEffect(() => {
    supabase.auth.getSession().then(({ data }) => setSession(data.session ?? null));
    // Tokens that were not just issued by the server: the login saved on this
    // device (Supabase re-sends it as INITIAL_SESSION or SIGNED_IN when the page
    // opens, and again when the tab comes back into view) and any token already
    // seen. Only a new token from a fresh sign-in or refresh can reveal a wrong clock.
    const seenTokens = new Set();
    try {
      const saved = JSON.parse(window.localStorage.getItem(supabase.auth.storageKey) || "null");
      if (saved && saved.access_token) seenTokens.add(saved.access_token);
    } catch (e) { /* storage blocked: nothing saved to reload */ }
    const { data: sub } = supabase.auth.onAuthStateChange((event, sess) => {
      const fresh = !!sess && event !== "INITIAL_SESSION" && !seenTokens.has(sess.access_token);
      if (sess) seenTokens.add(sess.access_token);
      // A wrong device clock only earns a warning; the student stays logged in.
      if (sess && clockIsWrong(sess.access_token, fresh)) setClockWarning(true);
      if (event === "PASSWORD_RECOVERY") setRecovering(true);
      if (event === "SIGNED_OUT" && hadSession.current && !userSignedOut.current) setAuthNotice(SESSION_LOST_MESSAGE);
      if (sess) { hadSession.current = true; userSignedOut.current = false; }
      setSession(sess);
    });
    return () => sub.subscription.unsubscribe();
  }, []);

  // Offline/online handling: the service worker keeps the app shell cached, and
  // fetchQuestionBank/fetchStudyNotes fall back to a locally cached copy when
  // offline, so browsing/practicing keeps working without a connection. Saves
  // that fail (exam results, bookmarks, wrong answers) wait in the dataStore
  // outbox and are retried here when the connection returns.
  const [unsynced, setUnsynced] = useState(0);
  useEffect(() => watchOutbox(setUnsynced), []);
  useEffect(() => {
    if (!booted || !session) return;
    flushOutbox();
    // Weak connections often come back without an "online" event, so also
    // retry every 30 seconds while anything is waiting.
    const timer = setInterval(() => { if (unsynced > 0) flushOutbox(); }, 30000);
    return () => clearInterval(timer);
  }, [booted, session, unsynced > 0]);
  // After login, quietly download Learning and Calculators so they open offline
  // and on weak connections (the service worker keeps the file). Skipped when
  // the phone's Data Saver is on.
  useEffect(() => {
    if (!booted || !session) return;
    const saveData = !!(navigator.connection && navigator.connection.saveData);
    if (saveData) return;
    const timer = setTimeout(() => {
      import("./screens/CalculatorsScreen.jsx").catch(() => {});
      import("./screens/LearningScreen.jsx").catch(() => {});
      if (PROGRAMME.isCcn) import("./data/learningLibrary.js").catch(() => {});
    }, 8000);
    return () => clearTimeout(timer);
  }, [booted, !!session]);
  useEffect(() => {
    function handleOffline() { setIsOffline(true); }
    function handleOnline() {
      setIsOffline(false);
      if (!session) return;
      flushOutbox();
      (async () => {
        const [bank, notes, sub] = await Promise.all([fetchQuestionBank(), fetchStudyNotes(), fetchSubscription()]);
        QUESTION_BANK = bank;
        STUDY_NOTES = notes;
        CATEGORY_LIST = computeCategoryList(bank);
        setSubscription(sub);
        setShowBackOnline(true);
        setTimeout(() => setShowBackOnline(false), 4000);
      })();
    }
    window.addEventListener("offline", handleOffline);
    window.addEventListener("online", handleOnline);
    return () => {
      window.removeEventListener("offline", handleOffline);
      window.removeEventListener("online", handleOnline);
    };
  }, [session]);

  const sessionUserKey = session === undefined ? "checking" : session ? session.user.id : "signed-out";
  // Set when loading the student's data after login fails outright (no network
  // and nothing saved), so they get a Retry button instead of an endless logo.
  const [bootError, setBootError] = useState(false);
  // Set when loading takes unusually long (a stalled mobile connection can hang
  // for minutes), so the student isn't left staring at the logo.
  const [bootSlow, setBootSlow] = useState(false);
  const [bootAttempt, setBootAttempt] = useState(0);
  useEffect(() => {
    if (session === undefined) return; // still checking
    if (session === null) { setBooted(true); return; } // logged out, nothing to load
    setCurrentUserId(session.user.id);
    setBooted(false);
    setBootError(false);
    setBootSlow(false);
    applyPendingReferralCode();
    let cancelled = false;
    const slowTimer = setTimeout(() => { if (!cancelled) setBootSlow(true); }, 20000);
    (async () => {
      let loaded;
      try {
        loaded = await Promise.all([
        fetchQuestionBank(),
        fetchStudyNotes(),
        loadJSON("profile", defaultProfile, false),
        fetchSubscription(),
        loadJSON("bookmarks", [], false),
        loadJSON("wrong-bank", {}, false),
        loadJSON("exam-history", [], false),
        loadJSON("in-progress", null, false),
        loadJSON("theme-pref", "light", false),
        ]);
      } catch (e) {
        loaded = null;
      }
      clearTimeout(slowTimer);
      if (cancelled) return;
      // No questions at all means the server couldn't be reached and nothing was
      // saved on this device yet: offer Try again rather than an empty app.
      // (A programme still being set up may genuinely have no questions yet.)
      if (!loaded || !loaded[0] || (!loaded[0].length && PROGRAMME.isCcn)) { setBootError(true); return; }
      const [bank, notes, loadedProfile, sub, b, w, h, ip, th] = loaded;
      // Name and school typed at sign-up are kept with the account; copy them
      // into a profile that doesn't have them yet.
      let p = loadedProfile;
      const meta = session.user.user_metadata || {};
      if ((!p.name && meta.name) || (!p.school && meta.school)) {
        p = { ...p, name: p.name || String(meta.name || "").slice(0, 120), school: p.school || String(meta.school || "").slice(0, 200) };
        saveJSON("profile", p, false);
      }
      QUESTION_BANK = bank;
      STUDY_NOTES = notes;
      CATEGORY_LIST = computeCategoryList(bank);
      setProfile(p); setSubscription(sub); setBookmarks(b); setWrongBank(w); setHistory(h); setInProgress(ip); setThemeMode(th);
      if (!p.name) setView("profile");
      const bootIsSubscribed = !!(sub && new Date(sub.expiresAt) > new Date());
      const bootIsExistingMember = PROGRAMME.isCcn && !!(p.createdAt && new Date(p.createdAt) <= EXISTING_MEMBER_CUTOFF);
      if (!bootIsSubscribed && !bootIsExistingMember && (PROGRAMME.isCcn || Date.now() >= FREE_ACCESS_UNTIL.getTime())) setShowUpsell(true);
      setBooted(true);
    })();
    return () => { cancelled = true; clearTimeout(slowTimer); };
    // Keyed on the user id, not the session object: Supabase hands over a new
    // session object on every hourly token refresh, which used to re-download
    // everything and flash the loading screen.
  }, [sessionUserKey, bootAttempt]);

  function signOut() {
    userSignedOut.current = true;
    supabase.auth.signOut();
    setCurrentUserId(null);
    setProfile(defaultProfile); setSubscription(null); setBookmarks([]); setWrongBank({}); setHistory([]); setInProgress(null);
    setView("home");
  }

  useEffect(() => {
    if (view === "quiz") {
      timerRef.current = setInterval(() => setElapsed(e => e + 1), 1000);
      return () => clearInterval(timerRef.current);
    }
  }, [view]);

  // autosave in-progress quiz whenever answers change during an active exam
  useEffect(() => {
    if (view === "quiz" && quiz.length > 0) {
      const snapshot = { quiz, idx, answers, flagged, elapsed, meta: lastQuizMeta };
      saveJSON("in-progress", snapshot, false);
    }
  }, [answers, idx, flagged]); // eslint-disable-line

  function go(v, params) { if (!viewEnabled(v)) v = "home"; setView(v); setViewParams(params || {}); setDrawerOpen(false); window.scrollTo(0, 0); }

  function toggleTheme() { setThemeMode(m => { const nm = m === "light" ? "dark" : "light"; saveJSON("theme-pref", nm, false); return nm; }); }

  function toggleBookmark(qid) {
    setBookmarks(bm => { const nb = bm.includes(qid) ? bm.filter(x => x !== qid) : [...bm, qid]; saveJSON("bookmarks", nb, false); return nb; });
  }

  const isSubscribed = !!(subscription && new Date(subscription.expiresAt) > new Date());
  // Early members of the original Critical Care app only; other programmes start fresh.
  const isExistingMember = PROGRAMME.isCcn && !!(profile.createdAt && new Date(profile.createdAt) <= EXISTING_MEMBER_CUTOFF);
  // Free-access window: every programme except Critical Care is free for
  // everyone until FREE_ACCESS_UNTIL; after that the paywall returns by itself.
  const freeAccessOpen = !PROGRAMME.isCcn && Date.now() < FREE_ACCESS_UNTIL.getTime();
  const hasGrandfatheredAccess = isSubscribed || isExistingMember || freeAccessOpen;

  // Brand-new (post-cutoff), unsubscribed members get a lifetime cap of
  // FREE_TRIAL_LIMIT questions across the free-preview categories/labels,
  // on top of the existing free-preview restriction — once used up, even
  // those free categories require a subscription. Grandfathered/subscribed
  // members are never subject to this cap.
  const questionsAnsweredTotal = history.reduce((s, h) => s + h.total, 0);
  const freeTrialRemaining = Math.max(0, FREE_TRIAL_LIMIT - questionsAnsweredTotal);

  function startQuiz({ count, category, idPool, seedOverride, dailyKey, weekly }) {
    const isAdminAccount = profile.role === "admin";
    // The always-free quiz types (used below for early members' access).
    const poolIsFree = Array.isArray(idPool) && idPool.length > 0 &&
      idPool.every(id => { const q = QUESTION_BANK.find(qq => qq.id === id); return q && FREE_CATEGORIES.includes(q.category); });
    const isFreePreview = FREE_QUIZ_LABELS.includes(category) || FREE_CATEGORIES.includes(category) || poolIsFree;
    // Free trial: any topic, Pre-Council question or mock paper can be tried;
    // every question counts against the FREE_TRIAL_LIMIT allowance.
    // The weekly national mock is open to everyone (it grows the ranking).
    if (!isAdminAccount && !hasGrandfatheredAccess && !weekly) {
      if (freeTrialRemaining <= 0) { go("subscribe"); return; }
      count = Math.min(count, freeTrialRemaining);
    }

    // Existing (grandfathered) members who haven't subscribed only get content that
    // existed as of the cutoff — anything added afterward (is_legacy=false) still
    // requires a subscription, even for them. Admins always get full access
    // regardless of their own subscription status.
    if (!isAdminAccount && isExistingMember && !isSubscribed && !isFreePreview) {
      idPool = idPool
        ? idPool.filter(id => { const q = QUESTION_BANK.find(qq => qq.id === id); return q && q.isLegacy; })
        : QUESTION_BANK.filter(q => (category === "All" || q.category === category) && q.isLegacy).map(q => q.id);
    }

    const seed = seedOverride || Math.floor(Math.random() * 1e9);
    // Labels like "Daily Challenge" aren't bank categories: without an idPool they
    // draw from the whole bank (filtering by the label found nothing, and the
    // quiz screen opened blank).
    const filter = category === "All" || FREE_QUIZ_LABELS.includes(category) ? "All" : category;
    const set = buildQuizSet(count, filter, seed, idPool);
    if (!set.length) {
      window.alert("No questions are available for this selection yet. Please choose another category.");
      return;
    }
    setQuiz(set); setAnswers({}); setFlagged({}); setIdx(0); setElapsed(0);
    setLastQuizMeta({ category, dailyKey: dailyKey || null, weekly: weekly || null });
    go("quiz");
  }

  function resumeQuiz() {
    if (!inProgress) return;
    // A saved snapshot embeds the full quiz array as of exam start, so a malformed
    // question saved before the fetchQuestionBank guard existed would otherwise
    // keep crashing on every resume, forever. Re-validate here too so an old stuck
    // snapshot recovers cleanly instead of staying permanently unfinishable.
    const validQuiz = (inProgress.quiz || []).filter(q => Array.isArray(q.opts) && q.opts.length === 4 && Number.isInteger(q.ansIdx) && q.ansIdx >= 0 && q.ansIdx <= 3);
    if (!validQuiz.length) { saveJSON("in-progress", null, false); setInProgress(null); return; }
    const safeIdx = Math.min(inProgress.idx, validQuiz.length - 1);
    setQuiz(validQuiz); setAnswers(inProgress.answers); setFlagged(inProgress.flagged);
    setIdx(safeIdx); setElapsed(inProgress.elapsed); setLastQuizMeta(inProgress.meta || { category: "Mixed" });
    go("quiz");
  }

  function selectAnswer(i) { setAnswers(a => ({ ...a, [quiz[idx].id]: i })); }
  function toggleFlag() { setFlagged(f => ({ ...f, [quiz[idx].id]: !f[quiz[idx].id] })); }

  async function submitExam() {
    clearInterval(timerRef.current);
    const total = quiz.length;
    let correct = 0;
    const bySource = {};
    const newWrong = { ...wrongBank };
    quiz.forEach(q => {
      const given = answers[q.id];
      const isCorrect = given === q.ansIdx;
      if (isCorrect) { correct++; delete newWrong[q.id]; }
      else { newWrong[q.id] = { count: (newWrong[q.id]?.count || 0) + 1, date: new Date().toISOString() }; }
      if (!bySource[q.category]) bySource[q.category] = { correct: 0, total: 0 };
      bySource[q.category].total++;
      if (isCorrect) bySource[q.category].correct++;
    });
    const pct = total > 0 ? Math.round((correct / total) * 1000) / 10 : 0;
    const attempt = { date: new Date().toISOString(), total, correct, pct, timeSec: elapsed, category: lastQuizMeta.category, bySource };
    const newHistory = [attempt, ...history].slice(0, 100);
    setHistory(newHistory); setWrongBank(newWrong);
    saveJSON("exam-history", newHistory, false); saveJSON("wrong-bank", newWrong, false);
    saveJSON("in-progress", null, false); setInProgress(null);
    if (lastQuizMeta.dailyKey) saveJSON(lastQuizMeta.dailyKey, { pct, date: new Date().toISOString() }, false);
    if (lastQuizMeta.weekly) submitWeeklyResult({ week: lastQuizMeta.weekly, pct, correct, total, timeSec: elapsed, name: profile.name, school: profile.school, userId: session.user.id });
    go("results");
    if (profile.name && pct >= 50) setLeaderboardPrompt(true);
  }

  function exitExam() {
    clearInterval(timerRef.current);
    const snapshot = { quiz, idx, answers, flagged, elapsed, meta: lastQuizMeta };
    saveJSON("in-progress", snapshot, false);
    setInProgress(snapshot);
    go("home");
  }

  async function submitToLeaderboard() {
    const total = quiz.length;
    const correct = quiz.filter(q => answers[q.id] === q.ansIdx).length;
    const pct = Math.round((correct / total) * 1000) / 10;
    const entries = await loadJSON("leaderboard-entries", [], true);
    entries.push({ name: profile.name, pct, correct, total, date: new Date().toISOString(), ...(profile.school ? { school: profile.school } : {}) });
    await saveJSON("leaderboard-entries", entries.slice(-500), true);
    setLeaderboardPrompt(false);
  }

  const streak = useMemo(() => computeStreak(history), [history]);
  const t = THEME[themeMode];

  if (!booted && (bootError || bootSlow)) {
    return (
      <AppCtx.Provider value={{ t }}>
      <div style={{ minHeight: "100vh", background: t.bg, display: "flex", alignItems: "center", justifyContent: "center", padding: 20 }}>
        <Card style={{ padding: 28, maxWidth: 360, textAlign: "center" }}>
          <div className="f-serif" style={{ fontSize: 17, fontWeight: 700, color: t.text, marginBottom: 8 }}>
            {bootError ? "Couldn't load your account" : "Taking longer than usual…"}
          </div>
          <div style={{ fontSize: 13.5, color: t.textMuted, marginBottom: 18 }}>
            You're still logged in. This is usually a weak internet connection. Check your data or Wi-Fi and tap Try again.
          </div>
          <Button variant="primary" full onClick={() => setBootAttempt(n => n + 1)}>Try again</Button>
        </Card>
      </div>
      </AppCtx.Provider>
    );
  }
  if (!booted) {
    return (
      <div style={{ minHeight: "100vh", background: t.bg, display: "flex", alignItems: "center", justifyContent: "center" }}>
        <GraduationCap size={40} color={t.navy} />
      </div>
    );
  }
  if (!session) return <AppCtx.Provider value={{ t }}><AuthScreen t={t} signOutNotice={authNotice} /></AppCtx.Provider>;
  if (recovering) return <AppCtx.Provider value={{ t }}><NewPasswordScreen t={t} onDone={() => setRecovering(false)} /></AppCtx.Provider>;
  if (profile.disabled) {
    return (
      <AppCtx.Provider value={{ t }}>
        <div style={{ minHeight: "100vh", background: t.bg, display: "flex", alignItems: "center", justifyContent: "center", padding: 20 }}>
          <Card style={{ padding: 28, maxWidth: 360, textAlign: "center" }}>
            <div className="f-serif" style={{ fontSize: 17, fontWeight: 700, color: t.text, marginBottom: 8 }}>Account disabled</div>
            <div style={{ fontSize: 13.5, color: t.textMuted, marginBottom: 18 }}>Your access has been disabled by an administrator. Contact your program admin if you think this is a mistake.</div>
            <Button variant="ghost" full onClick={signOut}>Sign Out</Button>
          </Card>
        </div>
      </AppCtx.Provider>
    );
  }

  const isAdmin = profile.role === "admin";
  const isFounder = isAdmin && profile.email === "gurumkanenfot01@gmail.com";
  const ctxValue = { t, theme: themeMode, profile, setProfile, subscription, setSubscription, isSubscribed, isExistingMember, hasGrandfatheredAccess, freeAccessOpen, freeTrialRemaining, freeTrialLimit: FREE_TRIAL_LIMIT, bookmarks, toggleBookmark, wrongBank, history, inProgress, streak, isMobile, session, userId: session.user.id, isAdmin, isFounder, signOut, isOffline, canInstall: !!installPrompt && !isAppInstalled, isAppInstalled, promptInstall };

  return (
    <AppCtx.Provider value={ctxValue}>
      <GlobalStyle t={t} />
      {showUpsell && <UpsellModal onClose={() => setShowUpsell(false)} go={go} />}
      {isOffline && (
        <div style={{ position: "fixed", top: 0, left: 0, right: 0, zIndex: 60, background: t.amber, color: "#1a1400", padding: "8px 16px", textAlign: "center", fontSize: 12.5, fontWeight: 700, display: "flex", alignItems: "center", justifyContent: "center", gap: 8 }}>
          <WifiOff size={14} /> You're offline: showing saved content. Your progress is kept on this phone and will sync when you're back online.
        </div>
      )}
      {clockWarning && !isOffline && (
        <div role="status" style={{ position: "fixed", bottom: 0, left: 0, right: 0, zIndex: 60, background: t.amber, color: "#1a1400", padding: "8px 40px 8px 16px", textAlign: "center", fontSize: 12.5, fontWeight: 700 }}>
          {CLOCK_WARNING_MESSAGE}
          <button type="button" aria-label="Dismiss" onClick={() => setClockWarning(false)}
            style={{ position: "absolute", right: 8, top: "50%", transform: "translateY(-50%)", background: "none", border: "none", fontSize: 18, fontWeight: 700, cursor: "pointer", color: "#1a1400" }}>×</button>
        </div>
      )}
      {showBackOnline && (
        <div style={{ position: "fixed", top: 0, left: 0, right: 0, zIndex: 60, background: t.emerald || t.navy, color: "#fff", padding: "8px 16px", textAlign: "center", fontSize: 12.5, fontWeight: 700, display: "flex", alignItems: "center", justifyContent: "center", gap: 8 }}>
          <CheckCircle2 size={14} /> Back online — content updated
        </div>
      )}
      {unsynced > 0 && !isOffline && !showBackOnline && (
        <button type="button" onClick={() => flushOutbox()} style={{ position: "fixed", bottom: "calc(78px + env(safe-area-inset-bottom, 0px))", left: "50%", transform: "translateX(-50%)", zIndex: 59, background: t.card, color: t.textMuted, border: `1px solid ${t.cardBorder}`, boxShadow: t.shadow, borderRadius: 999, padding: "5px 12px", fontSize: 11.5, fontWeight: 700, display: "flex", alignItems: "center", gap: 6, cursor: "pointer", whiteSpace: "nowrap" }}>
          <RefreshCw size={12} /> {unsynced} {unsynced === 1 ? "change" : "changes"} waiting to sync · Tap to retry
        </button>
      )}
      <div className="f-sans" style={{ minHeight: "100vh", background: t.bg, color: t.text }}>

        {view !== "quiz" && (
          <>
            {/* Top bar */}
            <div style={{ position: "sticky", top: 0, zIndex: 20, background: t.bgAlt + "F2", backdropFilter: "blur(10px)", borderBottom: `1px solid ${t.cardBorder}`, padding: "13px 18px" }}>
              <div style={{ maxWidth: 1160, margin: "0 auto", display: "flex", alignItems: "center", justifyContent: "space-between" }}>
                <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
                  <button onClick={() => setDrawerOpen(true)} className="press" style={{ display: isMobile ? "flex" : "none", background: "none", border: "none", cursor: "pointer" }}>
                    <Menu size={22} color={t.text} />
                  </button>
                  <LogoMark size={36} id="hdr-logo" />
                  <div>
                    <div style={{ fontSize: PROGRAMME.appName.length > 24 ? 11 : PROGRAMME.appName.length > 20 ? 12.5 : PROGRAMME.appName.length > 14 ? 14 : 16, fontWeight: 800, color: t.text, lineHeight: 1.1, letterSpacing: -0.3, whiteSpace: "nowrap" }}>{PROGRAMME.appName}</div>
                    <div style={{ fontSize: 10, fontWeight: 700, color: t.emerald, letterSpacing: 1.6, marginTop: 2 }}>LEARNING SERVICES</div>
                  </div>
                </div>
                <div style={{ display: "flex", alignItems: "center", gap: 8 }}>
                  <button onClick={() => go("search")} className="press" style={{ background: t.card, border: `1px solid ${t.cardBorder}`, borderRadius: 10, width: 36, height: 36, display: "flex", alignItems: "center", justifyContent: "center", cursor: "pointer" }}>
                    <Search size={16} color={t.textMuted} />
                  </button>
                  <button onClick={toggleTheme} className="press" style={{ background: t.card, border: `1px solid ${t.cardBorder}`, borderRadius: 10, width: 36, height: 36, display: "flex", alignItems: "center", justifyContent: "center", cursor: "pointer" }}>
                    {themeMode === "light" ? <Moon size={16} color={t.textMuted} /> : <Sun size={16} color={t.textMuted} />}
                  </button>
                  <button onClick={() => go("profile")} className="press" style={{ width: 36, height: 36, borderRadius: "50%", background: t.navySoft, border: `1.5px solid ${t.navy}`, display: "flex", alignItems: "center", justifyContent: "center", cursor: "pointer", overflow: "hidden" }}>
                    {profile.photo ? <img src={profile.photo} alt="" style={{ width: "100%", height: "100%", objectFit: "cover" }} /> : <User size={16} color={t.navy} />}
                  </button>
                </div>
              </div>
            </div>

            <div style={{ maxWidth: 1160, margin: "0 auto", display: "flex", gap: 26, padding: "22px 18px 90px" }}>
              {/* Sidebar (desktop) */}
              <div style={{ width: 210, flexShrink: 0, display: isMobile ? "none" : "block" }}>
                <NavList go={go} view={view} />
              </div>

              {/* Main content */}
              <div style={{ flex: 1, minWidth: 0 }}>
                {view === "home" && <HomeScreen go={go} />}
                {view === "welcome" && <WelcomeScreen go={go} />}
                {view === "examroom" && <ExamRoomScreen go={go} />}
                {view === "setup" && <SetupScreen go={go} startQuiz={startQuiz} presetCategory={viewParams.category} />}
                {view === "categories" && <CategoriesScreen go={go} startQuiz={startQuiz} />}
                {view === "papers" && (
                  // Open on the free trial too; startQuiz caps it to the free questions left.
                  <PapersScreen go={go} startQuiz={startQuiz} />
                )}
                {view === "notes" && <NotesScreen />}
                {view === "performance" && <PerformanceScreen />}
                {view === "profile" && <ProfileScreen />}
                {view === "bookmarks" && <BookmarksScreen startQuiz={startQuiz} />}
                {view === "leaderboard" && <LeaderboardScreen />}
                {view === "flashcards" && <FlashcardsScreen />}
                {view === "daily" && <DailyChallengeScreen startQuiz={startQuiz} />}
                {view === "planner" && <StudyPlannerScreen go={go} startQuiz={startQuiz} />}
                {view === "readiness" && <ReadinessScreen startQuiz={startQuiz} />}
                {view === "drugs" && <DrugGuideScreen key="drugs" initialTab="drugs" />}
                {view === "labs" && <DrugGuideScreen key="labs" initialTab="labs" />}
                {view === "careplan" && <CarePlanScreen />}
                {view === "glossary" && <GlossaryScreen />}
                {view === "logbook" && <LogbookScreen />}
                {view === "badges" && <AchievementsScreen />}
                {view === "focus" && <FocusTimerScreen />}
                {view === "drugcalc" && <DrugCalcScreen />}
                {view === "sbar" && <SbarScreen />}
                {view === "qotd" && <QotdScreen id={viewParams.id} />}
                {view === "past" && <PastQuestionsScreen startQuiz={startQuiz} />}
                {view === "certificate" && <CertificateScreen go={go} />}
                {view === "offline" && <OfflineScreen />}
                {view === "review" && <SpacedReviewScreen />}
                {view === "weekly" && <WeeklyMockScreen startQuiz={startQuiz} />}
                {view === "picquiz" && <PictureQuizScreen />}
                {view === "report" && <ProgressReportScreen />}
                {view === "admin-schools" && isAdmin && <SchoolDashboardScreen />}
                {view === "random" && <RandomQuestionScreen />}
                {view === "wrongreview" && <WrongReviewScreen startQuiz={startQuiz} />}
                {view === "search" && <SearchScreen />}
                {view === "osce" && (
                  <PaywallGate title="OSCE Prep" description="Step-by-step OSCE procedure guides with marks and diagrams are part of the subscription." go={go}>
                    <OSCEScreen startQuiz={startQuiz} />
                  </PaywallGate>
                )}
                {view === "viva" && (
                  <PaywallGate title="Viva / Instruments" description="Labeled instrument diagrams and viva prep are part of the subscription." go={go}>
                    <VivaScreen />
                  </PaywallGate>
                )}
                {view === "about" && <AboutScreen />}
                {view === "support" && <SupportScreen />}
                {view === "subscribe" && <SubscribeScreen />}
                {view === "newquestions" && (
                  <PaywallGate title="New Questions" description="Questions added after launch are a subscriber feature, even for early free members — subscribe to unlock them." go={go} requireSubscription>
                    <NewQuestionsScreen startQuiz={startQuiz} />
                  </PaywallGate>
                )}
                {view === "topics" && <TopicsScreen />}
                {view === "midwifery" && <MidwiferyScreen go={go} startQuiz={startQuiz} />}
                {view === "calculators" && <CalculatorsScreen />}
                {view === "learning" && (
                  // Free-trial students can open the first lessons of every section;
                  // LearningScreen locks the rest itself.
                  <LearningScreen go={go} initialModule={viewParams.module} />
                )}
                {view === "admin-overview" && isAdmin && <AdminOverviewScreen />}
                {view === "admin-review" && isAdmin && <AdminReviewScreen />}
                {view === "admin-questions" && isAdmin && <AdminQuestionsScreen />}
                {view === "admin-results" && isAdmin && <AdminResultsScreen />}
                {view === "admin-users" && isAdmin && <AdminUsersScreen />}
                {view === "admin-notify" && isAdmin && <AdminNotifyScreen />}
                {view === "quiz-resume" && (() => { resumeQuiz(); return null; })()}
                {view === "results" && (
                  <>
                    <ResultsScreen quiz={quiz} answers={answers} flagged={flagged} elapsed={elapsed} goHome={() => go("home")}
                      retakeWrong={() => { const wrongIds = quiz.filter(q => answers[q.id] !== q.ansIdx).map(q => q.id); startQuiz({ count: wrongIds.length, category: "Retake", idPool: wrongIds }); }} />
                    {leaderboardPrompt && (
                      <Modal onClose={() => setLeaderboardPrompt(false)} width={340}>
                        <div className="f-serif" style={{ fontSize: 17, fontWeight: 700, marginBottom: 8, color: t.text }}>Nice score! 🎉</div>
                        <div style={{ fontSize: 13.5, color: t.textMuted, marginBottom: 18 }}>Submit this result to the shared leaderboard as <strong>{profile.name}</strong>? Your name and score will be visible to other users.</div>
                        <div style={{ display: "flex", gap: 10 }}>
                          <Button full variant="ghost" onClick={() => setLeaderboardPrompt(false)}>Not now</Button>
                          <Button full variant="primary" onClick={submitToLeaderboard}>Submit</Button>
                        </div>
                      </Modal>
                    )}
                  </>
                )}
              </div>
            </div>

            {/* Mobile bottom nav */}
            <div style={{ position: "fixed", bottom: 0, left: 0, right: 0, background: t.bgAlt + "F7", backdropFilter: "blur(10px)", borderTop: `1px solid ${t.cardBorder}`, display: isMobile ? "flex" : "none", justifyContent: "space-around", padding: "8px 4px", zIndex: 15 }}>
              {NAV_MAIN.slice(0, 5).map(n => (
                <button key={n.id} onClick={() => go(n.id)} className="press" style={{ background: "none", border: "none", cursor: "pointer", display: "flex", flexDirection: "column", alignItems: "center", gap: 3, color: view === n.id ? t.navy : t.textFaint, padding: "4px 6px" }}>
                  <n.icon size={19} />
                  <span style={{ fontSize: 9.5, fontWeight: 700 }}>{n.label}</span>
                </button>
              ))}
            </div>

            {/* Mobile drawer */}
            {drawerOpen && (
              <div onClick={() => setDrawerOpen(false)} style={{ position: "fixed", inset: 0, background: "rgba(8,16,26,0.55)", zIndex: 40, display: "flex" }}>
                <div onClick={e => e.stopPropagation()} className="slide-up" style={{ width: 260, background: t.card, height: "100%", padding: 20, overflowY: "auto" }}>
                  <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: 20 }}>
                    <div className="f-serif" style={{ fontWeight: 700, fontSize: 16, color: t.text }}>Menu</div>
                    <button onClick={() => setDrawerOpen(false)} style={{ background: "none", border: "none", cursor: "pointer" }}><X size={20} color={t.textMuted} /></button>
                  </div>
                  <NavList go={go} view={view} showAll />
                </div>
              </div>
            )}
          </>
        )}

        {view === "quiz" && quiz.length > 0 && (
          <QuizScreen quiz={quiz} idx={idx} setIdx={setIdx} answers={answers} selectAnswer={selectAnswer}
            flagged={flagged} toggleFlag={toggleFlag} elapsed={elapsed} submitExam={submitExam} exitExam={exitExam} />
        )}
      </div>
    </AppCtx.Provider>
  );
}

function NavButton({ n, go, view, t }) {
  return (
    <button key={n.id} onClick={() => go(n.id)} className="press"
      style={{
        display: "flex", alignItems: "center", gap: 11, padding: "10px 12px", borderRadius: 10, border: "none",
        background: view === n.id ? t.navySoft : "transparent", color: view === n.id ? t.navy : t.textMuted,
        fontWeight: view === n.id ? 700 : 600, fontSize: 13.5, cursor: "pointer", textAlign: "left", width: "100%",
      }}>
      <n.icon size={17} /> {n.label}
    </button>
  );
}

function NavList({ go, view, showAll }) {
  const { t, isAdmin } = useApp();
  const items = showAll ? [...NAV_MAIN, ...NAV_MORE] : NAV_MAIN;
  return (
    <div style={{ display: "flex", flexDirection: "column", gap: 3 }}>
      {items.map(n => <NavButton key={n.id} n={n} go={go} view={view} t={t} />)}
      {!showAll && (
        <>
          <div style={{ height: 1, background: t.cardBorder, margin: "10px 0" }} />
          {NAV_MORE.map(n => <NavButton key={n.id} n={n} go={go} view={view} t={t} />)}
        </>
      )}
      {isAdmin && (
        <>
          <div style={{ height: 1, background: t.cardBorder, margin: "10px 0" }} />
          <div style={{ fontSize: 10.5, fontWeight: 700, color: t.textFaint, textTransform: "uppercase", letterSpacing: 0.5, padding: "0 12px 4px" }}>Admin</div>
          {NAV_ADMIN.map(n => <NavButton key={n.id} n={n} go={go} view={view} t={t} />)}
        </>
      )}
    </div>
  );
}
