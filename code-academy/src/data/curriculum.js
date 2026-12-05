import basics from "./tracks/python-basics.js";
import next from "./tracks/python-next.js";
import solving from "./tracks/problem-solving.js";
import data from "./tracks/data.js";
import ai from "./tracks/ai-fundamentals.js";
import build from "./tracks/build-ai.js";

export const TRACKS = [basics, next, solving, data, ai, build];

// Flat lookup: lesson id is "<track>/<lesson>".
export const LESSONS = [];
for (const t of TRACKS) {
  t.lessons.forEach((l, i) => {
    l.key = `${t.id}/${l.id}`;
    l.track = t;
    l.index = i;
    LESSONS.push(l);
  });
}
export const byKey = Object.fromEntries(LESSONS.map((l) => [l.key, l]));
export const xpFor = (l) => (l.exercise ? 60 : 0) + (l.quiz ? 20 : 0) + 20;
