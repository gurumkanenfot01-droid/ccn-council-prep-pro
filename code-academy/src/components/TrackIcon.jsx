import { Sprout, Zap, Puzzle, Table, Brain, Rocket } from "lucide-react";
const ICONS = { Sprout, Zap, Puzzle, Table, Brain, Rocket };
const COLORS = { violet: "var(--violet)", blue: "var(--blue)", orange: "var(--orange)", teal: "var(--teal)", pink: "var(--pink)", lime: "var(--limec)" };
export const trackColor = (t) => COLORS[t.color] || "var(--violet)";
export default function TrackIcon({ track, size = 44 }) {
  const I = ICONS[track.icon] || Sprout;
  return <span className="swatch" style={{ background: trackColor(track), width: size, height: size }}><I size={size * 0.5} /></span>;
}
