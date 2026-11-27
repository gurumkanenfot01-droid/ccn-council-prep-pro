import { ArrowLeft, Check, Clock, Code2, HelpCircle } from "lucide-react";
import { TRACKS } from "../data/curriculum.js";
import { useProgress } from "../lib/progress.js";
import TrackIcon from "../components/TrackIcon.jsx";
import { TrackCard } from "./Home.jsx";

export default function Learn({ trackId }) {
  const prog = useProgress();
  const track = TRACKS.find((t) => t.id === trackId);

  if (!track) {
    return (
      <div style={{ marginTop: 32 }}>
        <div className="eyebrow">Curriculum</div>
        <h1 style={{ fontSize: "2.2rem", marginTop: 6 }}>Learning tracks</h1>
        <p className="muted" style={{ maxWidth: 620 }}>Work through them in order, or jump to what you need. Each lesson takes 5–15 minutes and ends with a hands-on exercise or quiz.</p>
        <div className="grid g2" style={{ marginTop: 24 }}>
          {TRACKS.map((t) => <TrackCard key={t.id} track={t} done={prog.done} />)}
        </div>
      </div>
    );
  }

  const n = track.lessons.filter((l) => prog.done[`${track.id}/${l.id}`]).length;
  return (
    <div className="lesson" style={{ marginTop: 24 }}>
      <a href="#/learn" className="btn sm ghost" style={{ paddingLeft: 0 }}><ArrowLeft size={16} /> All tracks</a>
      <div className="row" style={{ marginTop: 12, alignItems: "flex-start" }}>
        <TrackIcon track={track} size={56} />
        <div className="grow">
          <div className="faint" style={{ fontWeight: 600, fontSize: ".85rem" }}>{track.level} · {n} of {track.lessons.length} done</div>
          <h1 style={{ fontSize: "2rem" }}>{track.title}</h1>
          <p className="muted" style={{ margin: "8px 0 0" }}>{track.blurb}</p>
        </div>
      </div>
      <div className="stack" style={{ marginTop: 24 }}>
        {track.lessons.map((l, i) => {
          const key = `${track.id}/${l.id}`;
          const done = !!prog.done[key];
          return (
            <a key={l.id} href={`#/lesson/${key}`} className="lesson-row">
              <span className={`lesson-num ${done ? "done" : ""}`}>{done ? <Check size={17} /> : i + 1}</span>
              <div className="grow">
                <div style={{ fontWeight: 600 }}>{l.title}</div>
                <div className="row faint" style={{ gap: 12, fontSize: ".82rem" }}>
                  <span className="row" style={{ gap: 4 }}><Clock size={13} />{l.minutes} min</span>
                  {l.exercise && <span className="row" style={{ gap: 4 }}><Code2 size={13} />Exercise</span>}
                  {l.quiz && <span className="row" style={{ gap: 4 }}><HelpCircle size={13} />Quiz</span>}
                </div>
              </div>
              {done && <span className="chip ok">Done</span>}
            </a>
          );
        })}
      </div>
    </div>
  );
}
