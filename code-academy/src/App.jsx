import { useEffect, useState } from "react";
import { Home as HomeIcon, BookOpen, TerminalSquare, Trophy, Moon, Sun, Code2, Star } from "lucide-react";
import Home from "./screens/Home.jsx";
import Learn from "./screens/Learn.jsx";
import Lesson from "./screens/Lesson.jsx";
import Playground from "./screens/Playground.jsx";
import Progress from "./screens/Progress.jsx";
import { useProgress } from "./lib/progress.js";

// Tiny hash router: #/, #/learn, #/learn/<track>, #/lesson/<track>/<lesson>, #/play, #/progress
function useRoute() {
  const get = () => (location.hash.replace(/^#\/?/, "") || "").split("/").filter(Boolean);
  const [route, setRoute] = useState(get);
  useEffect(() => {
    const f = () => { setRoute(get()); window.scrollTo(0, 0); };
    addEventListener("hashchange", f);
    return () => removeEventListener("hashchange", f);
  }, []);
  return route;
}

function useTheme() {
  const [theme, setTheme] = useState(() => { try { return localStorage.getItem("ca-theme") || ""; } catch { return ""; } });
  useEffect(() => {
    if (theme) document.documentElement.dataset.theme = theme; else delete document.documentElement.dataset.theme;
    try { localStorage.setItem("ca-theme", theme); } catch { /* ignore */ }
  }, [theme]);
  const isDark = theme ? theme === "dark" : matchMedia("(prefers-color-scheme: dark)").matches;
  return [isDark, () => setTheme(isDark ? "light" : "dark")];
}

const NAV = [
  ["", "Home", HomeIcon],
  ["learn", "Learn", BookOpen],
  ["play", "Playground", TerminalSquare],
  ["progress", "Progress", Trophy],
];

export default function App() {
  const route = useRoute();
  const [isDark, toggle] = useTheme();
  const prog = useProgress();
  const top = route[0] === "lesson" ? "learn" : route[0] || "";

  let page;
  if (route[0] === "learn") page = <Learn trackId={route[1]} />;
  else if (route[0] === "lesson") page = <Lesson key={`${route[1]}/${route[2]}`} lessonKey={`${route[1]}/${route[2]}`} />;
  else if (route[0] === "play") page = <Playground />;
  else if (route[0] === "progress") page = <Progress />;
  else page = <Home />;

  return (
    <>
      <header className="topbar">
        <div className="topbar-in">
          <a href="#/" className="logo"><span className="logo-mark"><Code2 size={20} /></span>Code Academy</a>
          <nav className="nav">
            {NAV.map(([path, label, I]) => (
              <a key={path} href={`#/${path}`} className={top === path ? "on" : ""}><I size={17} />{label}</a>
            ))}
          </nav>
          <span className="xp-pill" title="Experience points"><Star size={15} color="var(--orange)" fill="var(--orange)" />{prog.xp} XP</span>
          <button className="icon-btn" onClick={toggle} aria-label={isDark ? "Switch to light mode" : "Switch to dark mode"}>
            {isDark ? <Sun size={18} /> : <Moon size={18} />}
          </button>
        </div>
      </header>
      <main className="shell">{page}</main>
      <nav className="bottom-nav">
        {NAV.map(([path, label, I]) => (
          <a key={path} href={`#/${path}`} className={top === path ? "on" : ""}><I size={20} />{label}</a>
        ))}
      </nav>
    </>
  );
}
