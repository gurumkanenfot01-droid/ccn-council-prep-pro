import { PROGRAMME } from "../programmes.js";

// The Prep Pro mark (in the programme's own colour): graduation cap over a heartbeat line.
export default function LogoMark({ size = 36, id = "logo-g" }) {
  return (
    <svg width={size} height={size} viewBox="0 0 512 512" aria-hidden="true" style={{ display: "block", flexShrink: 0 }}>
      <defs><linearGradient id={id} x1="0" y1="0" x2="1" y2="1"><stop offset="0" stopColor={PROGRAMME.brand.bright} /><stop offset="1" stopColor={PROGRAMME.brand.dark} /></linearGradient></defs>
      <rect width="512" height="512" rx="116" fill={`url(#${id})`} />
      <polygon points="256,88 452,164 256,240 60,164" fill="#fff" />
      <path d="M142 198 L256 242 L370 198 L370 258 Q256 304 142 258 Z" fill="#fff" />
      <line x1="432" y1="172" x2="432" y2="262" stroke="#fff" strokeWidth="10" strokeLinecap="round" />
      <circle cx="432" cy="270" r="15" fill="#fff" />
      <polyline points="62,380 190,380 216,338 244,430 276,300 302,380 450,380" fill="none" stroke="#34C77B" strokeWidth="24" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
  );
}
