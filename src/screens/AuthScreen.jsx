import { useEffect, useState } from "react";
import { Mail, Lock, GraduationCap, ArrowRight, User } from "lucide-react";
import SchoolPicker from "../ui/SchoolPicker.jsx";
import { PROGRAMME } from "../programmes.js";
import { Card, Button, Field } from "../ui/kit.jsx";
import { supabase } from "../lib/supabase.js";
import { PLANS, OFFER_ON } from "../lib/paystack.js";

export default function AuthScreen({ t, signOutNotice }) {
  const [mode, setMode] = useState("login"); // login | signup | forgot

  // Capture ?ref=CODE from a shared referral link. Stored in localStorage
  // (not applied yet — there's no session until sign-up/email-confirm
  // completes) so App.jsx's boot flow can apply it once the user is
  // actually logged in, via applyPendingReferralCode().
  useEffect(() => {
    const ref = new URLSearchParams(window.location.search).get("ref");
    try {
      if (ref) window.localStorage.setItem("pending-referral-code", ref.trim().toUpperCase());
    } catch (e) { /* storage blocked (e.g. Safari "Block All Cookies") — skip the referral */ }
  }, []);
  // The email used last time on this device is filled in, so a returning
  // student only types their password.
  const [rawEmail, setEmail] = useState(() => { try { return localStorage.getItem("last-login-email") || ""; } catch (e) { return ""; } });
  const [password, setPassword] = useState("");
  // Name and school are asked at sign-up and saved with the account, so they
  // reach the profile even when the student confirms by email on another phone.
  const [fullName, setFullName] = useState("");
  const [school, setSchool] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  // Explains a sign-out the student didn't ask for (wrong clock, session lost).
  useEffect(() => { if (signOutNotice && signOutNotice.text) setError(signOutNotice.text); }, [signOutNotice]);
  const [notice, setNotice] = useState("");
  const [unconfirmedEmail, setUnconfirmedEmail] = useState("");
  // Browsers built into WhatsApp, Facebook, Instagram etc. often forget logins
  // when closed, which looks like being logged out at random.
  const inAppBrowser = typeof navigator !== "undefined" && /FBAN|FBAV|Instagram|WhatsApp|Line\/|; wv\)/i.test(navigator.userAgent || "");

  // Turn Supabase/Safari error text into something a student can act on.
  function friendlyError(err) {
    const msg = (err && err.message) || "";
    if (/invalid login credentials/i.test(msg)) return "Wrong email or password. Check the spelling of your email, or tap \"Forgot password?\" below. If the reset email doesn't come, message your admin, who can set a new password for you.";
    if (/already registered|already been registered|user already exists/i.test(msg)) return "This email already has an account. Tap \"Log In\" above and use your password. Forgot it? Message your admin, who can set a new one for you.";
    if (/rate limit|too many|security purposes/i.test(msg)) return "Too many attempts in a short time. Please wait about 5 minutes, then try again.";
    if (/password should be at least|weak password/i.test(msg)) return "Choose a password with at least 6 characters.";
    if (/invalid email|unable to validate email/i.test(msg)) return "That email address doesn't look right. Check it and try again.";
    if (/load failed|failed to fetch|networkerror|network request failed/i.test(msg)) return "Couldn't reach the server. Check your internet connection and try again.";
    return msg || "Something went wrong.";
  }

  async function submit(e) {
    e.preventDefault();
    // Autofill and iPad keyboards often add a trailing space or a capital letter.
    const email = rawEmail.trim().toLowerCase();
    setError("");
    setNotice("");
    if (mode === "signup" && !fullName.trim()) { setError("Please enter your full name."); return; }
    if (mode === "signup" && !school.trim()) { setError("Please tap your school, or choose \"My school isn't listed\" and type it."); return; }
    setBusy(true);
    try {
      try { localStorage.setItem("last-login-email", email); } catch (e) { /* storage blocked */ }
      if (mode === "login") {
        const { error } = await supabase.auth.signInWithPassword({ email, password });
        if (error) {
          if (/email not confirmed/i.test(error.message || "")) {
            setUnconfirmedEmail(email);
            throw new Error("Your email isn't confirmed yet. Check your inbox and spam for the confirmation link, or tap \"Resend confirmation email\" below. Still nothing? Message your admin, who can confirm your account.");
          }
          throw error;
        }
      } else if (mode === "signup") {
        const { data, error } = await supabase.auth.signUp({
          email, password,
          // Confirmation link returns to the site they signed up on (each
          // programme has its own site; the address must be in Supabase's Redirect URLs).
          options: { data: { name: fullName.trim(), school: school.trim(), programme: PROGRAMME.id }, emailRedirectTo: window.location.origin },
        });
        if (error) throw error;
        // With email confirmation on, Supabase answers a sign-up for an existing
        // email with a fake success (no identities) instead of an error.
        if (data.user && Array.isArray(data.user.identities) && data.user.identities.length === 0) {
          throw new Error("User already registered");
        }
        if (!data.session) {
          setUnconfirmedEmail(email);
          setNotice("Account created — check your email for a confirmation link before logging in.");
        } else {
          setNotice("Account created — you're signed in.");
        }
      } else if (mode === "forgot") {
        const { error } = await supabase.auth.resetPasswordForEmail(email, {
          redirectTo: window.location.origin,
        });
        if (error) throw error;
        setNotice("If that email has an account, a reset link is on its way. Check your inbox and spam folder. No email after 10 minutes? Message your admin, who can set a new password for you.");
      }
    } catch (err) {
      setError(friendlyError(err));
    } finally {
      setBusy(false);
    }
  }

  async function resendConfirmation() {
    setError("");
    setNotice("");
    setBusy(true);
    try {
      const { error } = await supabase.auth.resend({ type: "signup", email: unconfirmedEmail, options: { emailRedirectTo: window.location.origin } });
      if (error) throw error;
      setNotice("Confirmation email resent — check your inbox (and spam folder).");
    } catch (err) {
      setError(err.message || "Couldn't resend the email.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="f-sans" style={{ minHeight: "100vh", background: t.bg, display: "flex", alignItems: "center", justifyContent: "center", padding: 20 }}>
      <div style={{ width: "100%", maxWidth: 380 }}>
        <div style={{ display: "flex", flexDirection: "column", alignItems: "center", gap: 8, marginBottom: 24 }}>
          <div style={{ width: 52, height: 52, borderRadius: 16, background: t.navy, display: "flex", alignItems: "center", justifyContent: "center" }}>
            <GraduationCap size={26} color="#fff" />
          </div>
          <div className="f-serif" style={{ fontSize: 19, fontWeight: 700, color: t.text }}>{PROGRAMME.fullName.replace(" Pro", "")}</div>
          <div style={{ fontSize: 12.5, color: t.textMuted }}>{PROGRAMME.name}</div>
        </div>

        {inAppBrowser && (
          <div role="note" style={{ fontSize: 12.5, fontWeight: 600, color: "#1a1400", background: t.amber, borderRadius: 12, padding: "10px 12px", marginBottom: 12 }}>
            You opened this inside another app (like WhatsApp), which may not keep you logged in.
            Tap the ⋮ menu and choose "Open in Chrome" (or "Open in browser"), then log in there.
          </div>
        )}
        <Card style={{ padding: 26 }}>
          <div style={{ display: "flex", gap: 6, marginBottom: 20, background: t.bgAlt, borderRadius: 12, padding: 4 }}>
            {[
              { id: "login", label: "Log In" },
              { id: "signup", label: "Sign Up" },
            ].map(m => (
              <button key={m.id} type="button" onClick={() => { setMode(m.id); setError(""); setNotice(""); setUnconfirmedEmail(""); }}
                style={{
                  flex: 1, padding: "9px 0", borderRadius: 9, border: "none", cursor: "pointer",
                  fontSize: 13.5, fontWeight: 700,
                  background: mode === m.id ? t.navy : "transparent",
                  color: mode === m.id ? "#fff" : t.textMuted,
                }}>
                {m.label}
              </button>
            ))}
          </div>

          <form onSubmit={submit} style={{ display: "flex", flexDirection: "column", gap: 14 }}>
            {mode === "signup" && <Field label="Full name" icon={User} value={fullName} onChange={v => { setFullName(v); setError(""); }} autoComplete="name" />}
            <Field label="Email" icon={Mail} value={rawEmail} onChange={setEmail} type="email" autoComplete="username" />
            {mode !== "forgot" && (
              <Field label="Password" icon={Lock} value={password} onChange={setPassword} type="password"
                autoComplete={mode === "signup" ? "new-password" : "current-password"} />
            )}
            {mode === "signup" && <SchoolPicker value={school} onChange={v => { setSchool(v); setError(""); }} />}

            {error && <div style={{ fontSize: 13, color: t.red, fontWeight: 600 }}>{error}</div>}
            {notice && <div style={{ fontSize: 13, color: t.emerald, fontWeight: 600 }}>{notice}</div>}

            <Button variant="primary" full icon={ArrowRight} disabled={busy} style={{ marginTop: 4 }}>
              {busy ? "Please wait…" : mode === "login" ? "Log In" : mode === "signup" ? "Create Account" : "Send Reset Link"}
            </Button>
          </form>

          {unconfirmedEmail && (
            <div style={{ textAlign: "center", marginTop: 14 }}>
              <button type="button" onClick={resendConfirmation} disabled={busy}
                style={{ background: "none", border: "none", cursor: "pointer", fontSize: 12.5, color: t.navy, fontWeight: 700 }}>
                Resend confirmation email
              </button>
            </div>
          )}

          {mode === "login" && (
            <div style={{ textAlign: "center", marginTop: 14 }}>
              <button type="button" onClick={() => { setMode("forgot"); setError(""); setNotice(""); }}
                style={{ background: "none", border: "none", cursor: "pointer", fontSize: 12.5, color: t.textMuted, fontWeight: 600 }}>
                Forgot password?
              </button>
            </div>
          )}
          {mode === "forgot" && (
            <div style={{ textAlign: "center", marginTop: 14 }}>
              <button type="button" onClick={() => { setMode("login"); setError(""); setNotice(""); }}
                style={{ background: "none", border: "none", cursor: "pointer", fontSize: 12.5, color: t.textMuted, fontWeight: 600 }}>
                Back to log in
              </button>
            </div>
          )}
        </Card>
        <LegalFooter t={t} />
      </div>
    </div>
  );
}

// What the service is, its prices, and links to the policy pages (public/legal/),
// readable without an account.
export function LegalFooter({ t }) {
  const links = [["pricing", "Pricing"], ["terms", "Terms"], ["refund-policy", "Refund Policy"], ["privacy-policy", "Privacy"], ["contact", "Contact"]];
  return (
    <div style={{ textAlign: "center", marginTop: 18, fontSize: 12, color: t.textFaint, lineHeight: 1.6 }}>
      <div>Online exam preparation for the {PROGRAMME.name} Council examination. Free preview; full access from ₦{PLANS["6month"].amountNaira.toLocaleString()} (6 months) or ₦{PLANS["1year"].amountNaira.toLocaleString()} (1 year){OFFER_ON ? " — holiday price until 31 December 2026" : ""}, one-time payment via Paystack.</div>
      <div style={{ marginTop: 8, display: "flex", flexWrap: "wrap", justifyContent: "center", gap: "4px 12px" }}>
        {links.map(([href, label]) => (
          <a key={href} href={`/legal/${href}.html`} style={{ color: t.navy, fontWeight: 600, textDecoration: "none" }}>{label}</a>
        ))}
      </div>
      <div style={{ marginTop: 6 }}>CCN Prep Pro Learning Services · Jos, Plateau State, Nigeria · gurumkanenfot01@gmail.com</div>
    </div>
  );
}

// Shown after a student opens the link in a password-reset email: Supabase has
// signed them in for recovery, and they must choose a new password now.
export function NewPasswordScreen({ t, onDone }) {
  const [password, setPassword] = useState("");
  const [confirm, setConfirm] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");

  async function submit(e) {
    e.preventDefault();
    setError("");
    if (password.length < 6) return setError("Use at least 6 characters.");
    if (password !== confirm) return setError("The two passwords don't match.");
    setBusy(true);
    const { error: err } = await supabase.auth.updateUser({ password });
    setBusy(false);
    if (err) return setError(err.message || "Couldn't save the new password. Try again.");
    onDone();
  }

  return (
    <div className="f-sans" style={{ minHeight: "100vh", background: t.bg, display: "flex", alignItems: "center", justifyContent: "center", padding: 20 }}>
      <div style={{ width: "100%", maxWidth: 380 }}>
        <div style={{ display: "flex", flexDirection: "column", alignItems: "center", gap: 8, marginBottom: 24 }}>
          <div style={{ width: 52, height: 52, borderRadius: 16, background: t.navy, display: "flex", alignItems: "center", justifyContent: "center" }}>
            <Lock size={24} color="#fff" />
          </div>
          <div className="f-serif" style={{ fontSize: 19, fontWeight: 700, color: t.text }}>Choose a new password</div>
          <div style={{ fontSize: 12.5, color: t.textMuted, textAlign: "center" }}>You'll use it to log in from now on.</div>
        </div>
        <Card style={{ padding: 26 }}>
          <form onSubmit={submit} style={{ display: "flex", flexDirection: "column", gap: 14 }}>
            <Field label="New password" icon={Lock} value={password} onChange={setPassword} type="password" autoComplete="new-password" />
            <Field label="Type it again" icon={Lock} value={confirm} onChange={setConfirm} type="password" autoComplete="new-password" />
            {error && <div style={{ fontSize: 13, color: t.red, fontWeight: 600 }}>{error}</div>}
            <Button variant="primary" full icon={ArrowRight} disabled={busy}>{busy ? "Saving…" : "Save new password"}</Button>
          </form>
        </Card>
      </div>
    </div>
  );
}
