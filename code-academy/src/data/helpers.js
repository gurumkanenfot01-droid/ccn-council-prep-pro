// Small helpers to write lessons compactly.
// Code uses String.raw so Python backslashes (\n) stay as typed.
const trim = (s) => s.replace(/^\n/, "").replace(/\s+$/, "");
export const py = (strings, ...vals) => trim(String.raw({ raw: strings.raw }, ...vals));
export const p = (x) => ({ t: "p", x });
export const h = (x) => ({ t: "h", x });
export const code = (x, opts = {}) => ({ t: "code", x, ...opts });
export const tip = (x) => ({ t: "tip", x });
export const warn = (x) => ({ t: "warn", x });
export const list = (...x) => ({ t: "list", x });
export const test = (name, code) => ({ name, code: trim(code) });
export const q = (q, options, answer, why) => ({ q, options, answer, why });
