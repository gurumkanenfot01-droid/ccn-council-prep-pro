import { useState } from "react";
import { Search, Check, PenLine } from "lucide-react";
import { useApp } from "./kit.jsx";
import { SCHOOL_DETAILS as CCN_SCHOOL_DETAILS, CCN_SCHOOLS } from "../data/ccnSchools.js";
import { PROGRAMME } from "../programmes.js";

// Only Critical Care has a checked school list so far; other programmes type the name.
const SCHOOL_DETAILS = PROGRAMME.isCcn ? CCN_SCHOOL_DETAILS : [];

// Tap-to-pick list of schools: big rows with the short code students know
// (JUTH, LUTH…), a search box, and "My school isn't listed" for typing a name.
// `value` is the saved school name; `onChange(name)` gets the new one.
export default function SchoolPicker({ value, onChange, label = "Your school / college" }) {
  const { t } = useApp();
  const listed = PROGRAMME.isCcn && CCN_SCHOOLS.includes(value) && value !== "Other";
  const [typing, setTyping] = useState(!!value && !listed);
  const [query, setQuery] = useState("");
  // Once a listed school is chosen, show just that one (with Change) so the
  // form stays short.
  const [expanded, setExpanded] = useState(!listed);
  const collapsed = listed && !typing && !expanded;
  if (!SCHOOL_DETAILS.length) {
    return (
      <div>
        <div style={{ fontSize: 11.5, fontWeight: 700, color: t.textMuted, marginBottom: 6, textTransform: "uppercase", letterSpacing: 0.4 }}>{label}</div>
        <input value={value || ""} onChange={e => onChange(e.target.value)} placeholder="Type your school's full name" aria-label={label}
          style={{ width: "100%", border: `1px solid ${t.cardBorder}`, borderRadius: 10, padding: "11px 12px", background: t.bgAlt, fontSize: 14, color: t.text, outline: "none", fontFamily: "inherit" }} />
      </div>
    );
  }
  const q = query.trim().toLowerCase();
  const rows = SCHOOL_DETAILS.filter(s => !q || `${s.name} ${s.code} ${s.city}`.toLowerCase().includes(q));

  const row = (selected) => ({
    display: "flex", alignItems: "center", gap: 12, width: "100%", textAlign: "left",
    padding: "11px 12px", borderRadius: 12, cursor: "pointer", fontFamily: "inherit",
    border: `1.5px solid ${selected ? t.navy : t.cardBorder}`,
    background: selected ? t.navySoft : t.card, color: t.text,
  });

  return (
    <div>
      <div style={{ fontSize: 11.5, fontWeight: 700, color: t.textMuted, marginBottom: 6, textTransform: "uppercase", letterSpacing: 0.4 }}>{label}</div>
      {collapsed ? (() => {
        const s = SCHOOL_DETAILS.find(x => x.name === value);
        return (
          <div style={{ ...row(true), cursor: "default" }}>
            <span style={{ minWidth: 62, textAlign: "center", fontSize: 11.5, fontWeight: 800, color: "#fff", background: t.navy, borderRadius: 8, padding: "5px 6px" }}>{s.code}</span>
            <span style={{ flex: 1, minWidth: 0, fontSize: 13.5, fontWeight: 700, lineHeight: 1.3 }}>{s.name.replace(/\s*\([^)]*\)/, "")}</span>
            <button type="button" onClick={() => setExpanded(true)} style={{ background: "none", border: "none", color: t.navy, fontWeight: 800, fontSize: 13, cursor: "pointer", padding: 4 }}>Change</button>
          </div>
        );
      })() : (<>
      <div style={{ display: "flex", alignItems: "center", gap: 8, border: `1px solid ${t.cardBorder}`, borderRadius: 10, padding: "9px 12px", background: t.bgAlt, marginBottom: 8 }}>
        <Search size={14} color={t.textFaint} />
        <input value={query} onChange={e => setQuery(e.target.value)} placeholder="Search: JUTH, Lagos, Kano…" aria-label="Search schools"
          style={{ border: "none", outline: "none", background: "transparent", fontSize: 14, color: t.text, width: "100%" }} />
      </div>
      <div role="radiogroup" aria-label={label} style={{ display: "flex", flexDirection: "column", gap: 7 }}>
        {rows.map(s => {
          const selected = !typing && value === s.name;
          return (
            <button key={s.name} type="button" role="radio" aria-checked={selected} className="press" style={row(selected)}
              onClick={() => { setTyping(false); setExpanded(false); setQuery(""); onChange(s.name); }}>
              <span style={{ minWidth: 62, textAlign: "center", fontSize: 11.5, fontWeight: 800, letterSpacing: 0.3, color: selected ? "#fff" : t.navy, background: selected ? t.navy : t.navySoft, borderRadius: 8, padding: "5px 6px" }}>{s.code}</span>
              <span style={{ flex: 1, minWidth: 0 }}>
                <span style={{ display: "block", fontSize: 13.5, fontWeight: 700, lineHeight: 1.3 }}>{s.name.replace(/\s*\([^)]*\)/, "").replace(/,\s*[^,]+$/, "")}</span>
                <span style={{ display: "block", fontSize: 12, color: t.textMuted }}>{s.city}</span>
              </span>
              {selected && <Check size={18} color={t.navy} />}
            </button>
          );
        })}
        {rows.length === 0 && <div style={{ fontSize: 13, color: t.textMuted, padding: "4px 2px" }}>No match. Tap "My school isn't listed" below.</div>}
        <button type="button" role="radio" aria-checked={typing} className="press" style={row(typing)}
          onClick={() => { setTyping(true); if (listed) onChange(""); }}>
          <span style={{ minWidth: 62, display: "flex", justifyContent: "center" }}><PenLine size={16} color={t.navy} /></span>
          <span style={{ flex: 1, fontSize: 13.5, fontWeight: 700 }}>My school isn't listed</span>
          {typing && <Check size={18} color={t.navy} />}
        </button>
      </div>
      </>)}
      {typing && (
        <input value={listed ? "" : (value || "")} onChange={e => onChange(e.target.value)} placeholder="Type your school's full name" aria-label="Your school's name" autoFocus
          style={{ marginTop: 8, width: "100%", border: `1px solid ${t.cardBorder}`, borderRadius: 10, padding: "11px 12px", background: t.bgAlt, fontSize: 14, color: t.text, outline: "none", fontFamily: "inherit" }} />
      )}
    </div>
  );
}
