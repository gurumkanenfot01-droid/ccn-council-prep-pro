// Illustrated scene for the home banner: a nurse at work in the programme's
// own unit (a nurse checking the ventilator in Critical Care, a scrub nurse
// at the instrument tray in theatre, a midwife with a newborn, ...). Drawn as
// flat SVG so it stays sharp, light and works on any programme colour.

const EQ = "#E8F0F6", EQ2 = "#B9CBDA", SCREEN = "#0A1824";
const GREEN = "#4BE38F", YELLOW = "#FFD34D", CYAN = "#6FD3FF";
const SKIN = ["#8A5A3C", "#6E4329", "#A46E4A"];
const HAIR = "#1E1410", FLOOR = 122;

// A person, feet at (0,0) in local units, facing right (flip faces left).
// armF / armB: hand positions for the front and back arm.
function Person({ x, y = FLOOR, s = 1, flip, skin = SKIN[0], top = "#fff", bottom = "#2B3A4A", hair = "bun", hairColor = HAIR,
  cap, scrubCap, mask, glove, badge, seated, dress, armF = [16, -46], armB = [-15, -46], children }) {
  const hip = seated ? -30 : -38, sh = hip - 40, hd = sh - 15;
  const elbow = ([hx, hy], sx) => [sx + (hx - sx) * 0.5 + (hx > sx ? -2 : 2), sh + (hy - sh) * 0.5 + 9];
  const arm = (to, sx, key) => {
    const e = elbow(to, sx);
    return (
      <g key={key}>
        <polyline points={`${sx},${sh + 4} ${e[0]},${e[1]}`} fill="none" stroke={top} strokeWidth="7.5" strokeLinecap="round" />
        <polyline points={`${e[0]},${e[1]} ${to[0]},${to[1]}`} fill="none" stroke={skin} strokeWidth="5.5" strokeLinecap="round" />
        <circle cx={to[0]} cy={to[1]} r="3.4" fill={glove || skin} />
      </g>
    );
  };
  const hem = dress ? -6 : hip + 6;
  return (
    <g transform={`translate(${x} ${y}) scale(${flip ? -s : s} ${s})`}>
      {arm(armB, -11, "b")}
      {seated ? (
        <g fill="none" strokeLinecap="round" strokeLinejoin="round">
          <polyline points={`-6,${hip + 3} 15,${hip + 3} 17,-2`} stroke={bottom} strokeWidth="9" />
          <ellipse cx="20" cy="-1" rx="6" ry="2.6" fill="#141414" stroke="none" />
        </g>
      ) : (
        <g>
          <rect x="-9" y={hip} width="7.5" height={-hip - 2} rx="3" fill={bottom} />
          <rect x="1.5" y={hip} width="7.5" height={-hip - 2} rx="3" fill={bottom} />
          <ellipse cx="-4" cy="-1.5" rx="6" ry="2.6" fill="#141414" />
          <ellipse cx="7" cy="-1.5" rx="6" ry="2.6" fill="#141414" />
        </g>
      )}
      <path d={`M-12 ${sh} L12 ${sh} Q17 ${sh + 2} 17 ${sh + 10} L${dress ? 20 : 18} ${hem} L${dress ? -20 : -18} ${hem} L-17 ${sh + 10} Q-17 ${sh + 2} -12 ${sh}Z`} fill={top} />
      {badge && <rect x="5" y={sh + 9} width="6" height="8" rx="1" fill={badge} />}
      <rect x="-3.5" y={sh - 6} width="7" height="8" fill={skin} />
      <circle cx="-1" cy={hd - 1.5} r="11" fill={hairColor} />
      {hair === "bun" && <circle cx="-10" cy={hd - 7} r="4.6" fill={hairColor} />}
      <circle cx="2" cy={hd + 1} r="9.6" fill={skin} />
      <circle cx="-2" cy={hd + 2} r="2" fill={skin} stroke="rgba(0,0,0,0.15)" strokeWidth="0.8" />
      <circle cx="7.4" cy={hd - 0.5} r="1.15" fill="#1a1a1a" />
      {!mask && <path d={`M5.5 ${hd + 5} Q8 ${hd + 6.8} 10 ${hd + 4.6}`} fill="none" stroke="#3a1f12" strokeWidth="1" strokeLinecap="round" />}
      {mask && <rect x="2.5" y={hd + 1.5} width="10" height="7" rx="2.2" fill="#BFE3F5" />}
      {scrubCap && <path d={`M-11 ${hd - 1} Q-9 ${hd - 15} 3 ${hd - 13} Q13 ${hd - 11} 12 ${hd - 2} Z`} fill={scrubCap} />}
      {cap && <path d={`M-6 ${hd - 10} L9 ${hd - 10} L7 ${hd - 16} L-4 ${hd - 16} Z`} fill="#fff" stroke="rgba(0,0,0,0.12)" strokeWidth="0.6" />}
      {arm(armF, 11, "f")}
      {children}
    </g>
  );
}

function Bed({ x, w = 150, skin = SKIN[1], blanket = "#CFE2F1", lying = true, face }) {
  return (
    <g>
      <rect x={x + 6} y="96" width="4" height="22" fill={EQ2} />
      <rect x={x + w - 10} y="96" width="4" height="22" fill={EQ2} />
      <circle cx={x + 8} cy="119" r="3" fill="#5B6B7C" /><circle cx={x + w - 8} cy="119" r="3" fill="#5B6B7C" />
      <rect x={x} y="92" width={w} height="6" rx="2" fill={EQ2} />
      <rect x={x} y="82" width={w} height="11" rx="4" fill="#F5F8FB" />
      <rect x={x - 4} y="62" width="6" height="36" rx="2" fill={EQ2} />
      {lying && (
        <g>
          <ellipse cx={x + 17} cy="80" rx="14" ry="4.5" fill="#fff" />
          <circle cx={x + 18} cy="73" r="8.5" fill={skin} />
          <path d={`M${x + 10} 71 Q${x + 14} 62 ${x + 24} 66`} fill="none" stroke={HAIR} strokeWidth="4" strokeLinecap="round" />
          <path d={`M${x + 27} 84 L${x + 27} 74 Q${x + 50} 65 ${x + 80} 71 Q${x + 112} 75 ${x + 132} 71 Q${x + 146} 71 ${x + 146} 84 Z`} fill={blanket} />
          <polyline points={`${x + 34},78 ${x + 56},76 ${x + 66},79`} fill="none" stroke={skin} strokeWidth="4.5" strokeLinecap="round" />
          {face}
        </g>
      )}
    </g>
  );
}

const Monitor = ({ x, y, w = 56, h = 34 }) => (
  <g>
    <rect x={x} y={y} width={w} height={h} rx="3" fill={SCREEN} stroke={EQ2} strokeWidth="2" />
    <polyline points={`${x + 4},${y + 11} ${x + 14},${y + 11} ${x + 17},${y + 4} ${x + 20},${y + 17} ${x + 23},${y + 11} ${x + 34},${y + 11} ${x + 37},${y + 4} ${x + 40},${y + 17} ${x + 43},${y + 11} ${x + w - 4},${y + 11}`} fill="none" stroke={GREEN} strokeWidth="1.4" />
    <path d={`M${x + 4} ${y + 26} q4 -7 8 0 t8 0 t8 0 t8 0 t8 0`} fill="none" stroke={CYAN} strokeWidth="1.3" />
    <text x={x + w - 4} y={y + h - 4} textAnchor="end" fontSize="7" fontWeight="700" fill={GREEN} fontFamily="monospace">88</text>
  </g>
);

const Wheels = ({ x, w }) => (
  <g>
    <rect x={x} y="114" width={w} height="3" rx="1.5" fill={EQ2} />
    <circle cx={x + 3} cy="119" r="3" fill="#5B6B7C" /><circle cx={x + w - 3} cy="119" r="3" fill="#5B6B7C" />
  </g>
);

const Tube = ({ d, color = "#D7E9F7", dash = "#8EAFC6", w = 4 }) => (
  <g fill="none" strokeLinecap="round">
    <path d={d} stroke={color} strokeWidth={w} />
    {dash && <path d={d} stroke={dash} strokeWidth={w} strokeDasharray="1.4 2.6" />}
  </g>
);

function Ventilator({ x }) {
  return (
    <g>
      <rect x={x + 20} y="92" width="4" height="24" fill={EQ2} />
      <Wheels x={x + 4} w={36} />
      <rect x={x} y="34" width="44" height="60" rx="5" fill={EQ} />
      <rect x={x + 4} y="38" width="36" height="27" rx="2" fill={SCREEN} />
      <path d={`M${x + 6} 50 l4 0 l1 -8 l6 0 l2 8 l6 0 l1 -8 l6 0 l2 8 l4 0`} fill="none" stroke={YELLOW} strokeWidth="1.3" />
      <path d={`M${x + 6} 59 q3 -6 6 0 q3 4 6 0 q3 -6 6 0 q3 4 6 0 q3 -6 6 0`} fill="none" stroke={GREEN} strokeWidth="1.3" />
      {[10, 22, 34].map(d => <circle key={d} cx={x + d} cy="73" r="3.2" fill="#fff" stroke={EQ2} strokeWidth="1.5" />)}
      <circle cx={x + 12} cy="86" r="2.4" fill={EQ2} /><circle cx={x + 32} cy="86" r="2.4" fill={EQ2} />
    </g>
  );
}

function scene(id, s) {
  const N = { cap: true, badge: s.bright };
  switch (id) {
    case "anaes": return (
      <g>
        <Bed x={190} w={140} face={<ellipse cx={213} cy={75} rx="5" ry="5.5" fill="#BFE3F5" opacity="0.9" />} />
        <rect x="100" y="28" width="62" height="70" rx="5" fill={EQ} />
        <rect x="106" y="33" width="26" height="17" rx="2" fill={SCREEN} />
        <polyline points="108,43 113,43 115,37 118,48 120,43 130,43" fill="none" stroke={GREEN} strokeWidth="1.2" />
        <rect x="136" y="33" width="5" height="22" rx="1" fill="#fff" stroke={EQ2} /><rect x="144" y="33" width="5" height="22" rx="1" fill="#fff" stroke={EQ2} /><rect x="152" y="33" width="5" height="22" rx="1" fill="#fff" stroke={EQ2} />
        <circle cx="138.5" cy="44" r="1.6" fill="#2D6CDF" /><circle cx="146.5" cy="40" r="1.6" fill="#22A35A" /><circle cx="154.5" cy="47" r="1.6" fill="#444" />
        <rect x="106" y="58" width="11" height="20" rx="3" fill="#9B6FE0" /><rect x="120" y="58" width="11" height="20" rx="3" fill={YELLOW} />
        <rect x="104" y="98" width="10" height="16" rx="3" fill="#2D6CDF" /><rect x="116" y="98" width="10" height="16" rx="3" fill="#222" /><rect x="116" y="98" width="10" height="5" rx="2" fill="#fff" />
        <Wheels x={100} w={62} />
        <Tube d="M162 70 C182 66 196 60 210 72" />
        <ellipse cx="170" cy="86" rx="6.5" ry="9.5" fill="#5B8BD9" /><line x1="170" y1="70" x2="170" y2="77" stroke="#D7E9F7" strokeWidth="3" />
        <Person x={64} top={s.bright} bottom={s.main} {...N} armF={[40, -50]} armB={[30, -42]} />
      </g>
    );
    case "periop": return (
      <g>
        <polygon points="196,28 168,84 300,84 262,28" fill="#FFF6C9" opacity="0.13" />
        <line x1="229" y1="0" x2="229" y2="14" stroke={EQ2} strokeWidth="3" />
        <ellipse cx="229" cy="22" rx="34" ry="9" fill={EQ} /><ellipse cx="229" cy="24" rx="24" ry="5" fill="#FFF6C9" />
        <rect x="200" y="96" width="8" height="18" fill={EQ2} /><rect x="292" y="96" width="8" height="18" fill={EQ2} />
        <rect x="186" y="110" width="128" height="5" rx="2" fill={EQ2} />
        <rect x="170" y="86" width="160" height="10" rx="3" fill={EQ2} />
        <circle cx="188" cy="76" r="8" fill={SKIN[2]} /><path d="M180 74 Q186 64 196 72Z" fill="#7FC8E8" />
        <path d="M196 86 L196 76 Q240 66 290 72 Q320 74 330 76 L334 92 L192 92 Z" fill="#3E8E77" />
        <rect x="100" y="70" width="52" height="5" rx="1.5" fill={EQ} /><rect x="102" y="66" width="48" height="5" rx="1" fill="#3E8E77" />
        <rect x="124" y="75" width="4" height="40" fill={EQ2} /><Wheels x={110} w={32} />
        <g stroke="#F4F8FB" strokeWidth="1.6" strokeLinecap="round" fill="none">
          <line x1="106" y1="64" x2="120" y2="62" /><circle cx="104" cy="65" r="1.6" /><circle cx="104" cy="61" r="1.6" />
          <line x1="124" y1="64" x2="138" y2="64" /><line x1="126" y1="62" x2="140" y2="60" />
          <path d="M142 64 l8 -1" strokeWidth="2.4" />
        </g>
        <Person x={62} top="#2F8F8A" bottom="#2F8F8A" scrubCap="#2F8F8A" mask hair="short" glove="#E9D9B8" armF={[44, -60]} armB={[34, -52]}>
          <g stroke="#F4F8FB" strokeWidth="1.6" fill="none"><line x1="46" y1="-61" x2="56" y2="-68" /><circle cx="44" cy="-58" r="1.8" /></g>
        </Person>
      </g>
    );
    case "neph": return (
      <g>
        <Bed x={190} w={140} />
        <rect x="104" y="22" width="44" height="92" rx="5" fill={EQ} />
        <rect x="108" y="26" width="36" height="22" rx="2" fill={SCREEN} />
        <text x="126" y="41" textAnchor="middle" fontSize="8" fontWeight="700" fill={GREEN} fontFamily="monospace">250</text>
        <circle cx="117" cy="62" r="7.5" fill="#fff" stroke={EQ2} strokeWidth="2" /><circle cx="135" cy="62" r="7.5" fill="#fff" stroke={EQ2} strokeWidth="2" />
        <path d="M113 62 h8 M117 58 v8" stroke="#C0392B" strokeWidth="1.6" /><path d="M131 62 h8" stroke="#2D6CDF" strokeWidth="1.6" />
        <rect x="150" y="52" width="8" height="30" rx="3" fill="#F5F8FB" stroke={EQ2} />
        <rect x="150" y="52" width="8" height="5" rx="2" fill="#C0392B" /><rect x="150" y="77" width="8" height="5" rx="2" fill="#2D6CDF" />
        <Wheels x={104} w={44} />
        <path d="M154 52 C170 30 200 60 226 79" fill="none" stroke="#D9443A" strokeWidth="2.4" />
        <path d="M154 82 C176 96 204 92 232 80" fill="none" stroke="#3F7BE0" strokeWidth="2.4" />
        <Person x={66} top={s.bright} bottom={s.main} {...N} armF={[42, -76]} armB={[30, -44]} />
      </g>
    );
    case "onc": return (
      <g>
        <Bed x={190} w={140} />
        <line x1="150" y1="18" x2="150" y2="114" stroke={EQ2} strokeWidth="3" />
        <path d="M140 18 h20" stroke={EQ2} strokeWidth="3" strokeLinecap="round" /><Wheels x={136} w={28} />
        <rect x="140" y="22" width="18" height="26" rx="5" fill="#FFF7D6" /><rect x="142" y="30" width="14" height="8" rx="1" fill="#8B5CF6" />
        <rect x="147" y="48" width="5" height="7" rx="1" fill="#E8F0F6" />
        <rect x="136" y="60" width="24" height="18" rx="3" fill={EQ} /><rect x="139" y="63" width="14" height="8" rx="1" fill={SCREEN} />
        <text x="146" y="70" textAnchor="middle" fontSize="6" fill={GREEN} fontFamily="monospace">42</text>
        <path d="M149.5 55 L149.5 60 M154 78 C170 96 200 92 220 79" fill="none" stroke="#F4F8FB" strokeWidth="1.5" />
        <Person x={86} top={s.bright} bottom={s.main} {...N} glove="#7C5CE0" armF={[56, -54]} armB={[40, -48]}>
          <path d="M-16 -70 L16 -70 L18 -30 L-18 -30 Z" fill="#fff" opacity="0.28" />
        </Person>
        <circle cx="44" cy="40" r="10" fill="#fff" opacity="0.12" /><path d="M40 34 q4 -6 8 0 l-4 14z" fill={s.chip} opacity="0.5" />
      </g>
    );
    case "mid": case "gen": {
      if (id === "gen") return (
        <g>
          <Bed x={190} w={140} />
          <Monitor x={230} y={18} />
          <rect x="150" y="34" width="30" height="22" rx="3" fill={EQ} /><rect x="153" y="37" width="24" height="13" rx="1.5" fill={SCREEN} />
          <text x="165" y="46.5" textAnchor="middle" fontSize="6.5" fontWeight="700" fill={GREEN} fontFamily="monospace">120/80</text>
          <line x1="165" y1="56" x2="165" y2="114" stroke={EQ2} strokeWidth="3" /><Wheels x={152} w={26} />
          <path d="M176 56 C186 74 196 74 210 77" fill="none" stroke="#5B8BD9" strokeWidth="1.8" />
          <rect x="216" y="73" width="10" height="8" rx="2" fill="#5B8BD9" />
          <Person x={110} top="#fff" bottom={s.main} {...N} armF={[22, -58]} armB={[14, -54]}>
            <rect x="12" y="-70" width="14" height="18" rx="1.5" fill="#F5F8FB" stroke={EQ2} transform="rotate(-12 19 -61)" />
            <line x1="15" y1="-64" x2="23" y2="-65.5" stroke={s.bright} strokeWidth="1.2" /><line x1="15" y1="-60" x2="23" y2="-61.5" stroke={EQ2} strokeWidth="1.2" />
            <path d="M-12 -78 L12 -78" stroke={s.bright} strokeWidth="3" />
          </Person>
          <g transform="translate(40 30)"><rect x="-9" y="-3" width="18" height="6" rx="2" fill="#fff" opacity="0.85" /><rect x="-3" y="-9" width="6" height="18" rx="2" fill="#fff" opacity="0.85" /></g>
        </g>
      );
      return (
        <g>
          <Bed x={180} w={150} blanket="#F7D2E2" />
          <rect x="66" y="78" width="50" height="16" rx="5" fill="#F5F8FB" /><rect x="66" y="94" width="4" height="22" fill={EQ2} /><rect x="112" y="94" width="4" height="22" fill={EQ2} />
          <path d="M66 78 Q91 66 116 78" fill="none" stroke={EQ2} strokeWidth="2" />
          <Person x={150} top={s.bright} bottom={s.main} {...N} skin={SKIN[2]} armF={[24, -62]} armB={[22, -55]}>
            <ellipse cx="24" cy="-62" rx="13" ry="7.5" fill="#FFE1EC" />
            <circle cx="35" cy="-64" r="5" fill={SKIN[0]} />
          </Person>
          <g fill="#fff" opacity="0.8"><path d="M300 30 c-4 -6 -12 -2 -8 4 l8 8 l8 -8 c4 -6 -4 -10 -8 -4z" /><path d="M276 18 c-2 -3 -6 -1 -4 2 l4 4 l4 -4 c2 -3 -2 -5 -4 -2z" /></g>
        </g>
      );
    }
    case "ae": return (
      <g>
        <Bed x={190} w={140} blanket="#F2C9BE" />
        <rect x="104" y="58" width="44" height="34" rx="4" fill="#F3A13B" />
        <rect x="108" y="62" width="26" height="18" rx="2" fill={SCREEN} />
        <polyline points="110,71 114,66 117,76 120,64 123,77 126,67 129,73 132,70" fill="none" stroke={YELLOW} strokeWidth="1.2" />
        <circle cx="141" cy="66" r="3.5" fill="#C0392B" /><rect x="137" y="74" width="8" height="5" rx="1" fill="#fff" />
        <rect x="102" y="92" width="48" height="5" rx="1.5" fill={EQ2} /><rect x="124" y="97" width="4" height="16" fill={EQ2} /><Wheels x={108} w={36} />
        <path d="M134 84 C160 104 200 100 226 80" fill="none" stroke="#2B2B2B" strokeWidth="1.5" />
        <rect x="222" y="74" width="10" height="7" rx="2" fill="#F3A13B" />
        <g transform="translate(286 28)"><rect x="-14" y="-4.5" width="28" height="9" rx="2" fill="#fff" /><rect x="-4.5" y="-14" width="9" height="28" rx="2" fill="#fff" /><rect x="-12" y="-2.5" width="24" height="5" fill="#E0473B" /><rect x="-2.5" y="-12" width="5" height="24" fill="#E0473B" /></g>
        <ellipse cx="214" cy="20" rx="12" ry="7" fill="#FF6B4A" opacity="0.35" /><rect x="208" y="16" width="12" height="8" rx="3" fill="#FF6B4A" />
        <Person x={66} top={s.bright} bottom="#2B3A4A" {...N} armF={[44, -50]} armB={[30, -44]} />
      </g>
    );
    case "phn": return (
      <g>
        <circle cx="330" cy="20" r="11" fill="#FFD34D" opacity="0.9" />
        <path d="M236 70 L270 44 L304 70 Z" fill="#C4703A" /><rect x="242" y="70" width="56" height="44" fill="#F1E3C8" />
        <rect x="263" y="88" width="14" height="26" fill="#7A4A2A" /><rect x="248" y="78" width="10" height="9" fill="#8EC7E8" /><rect x="284" y="78" width="10" height="9" fill="#8EC7E8" />
        <rect x="327" y="84" width="5" height="30" fill="#7A4A2A" /><circle cx="330" cy="76" r="14" fill="#4E9A3A" />
        <rect x="20" y="84" width="22" height="18" rx="3" fill="#2D6CDF" /><rect x="20" y="84" width="22" height="5" rx="2" fill="#5B8BD9" />
        <path d="M31 90 v8 M27 94 h8" stroke="#fff" strokeWidth="2" />
        <Person x={196} flip top="#E8A33A" bottom="#C2417A" dress hair="bun" skin={SKIN[1]} armF={[30, -54]} armB={[22, -48]} />
        <Person x={160} flip s={0.55} top="#5FB8E8" bottom="#2B3A4A" hair="short" skin={SKIN[2]} armF={[18, -46]} armB={[-12, -46]} />
        <Person x={86} top={s.bright} bottom={s.main} {...N} armF={[42, -26]} armB={[-18, -42]}>
          <g transform="rotate(-20 46 -26)"><rect x="40" y="-28" width="12" height="4" rx="1" fill="#F5F8FB" /><line x1="52" y1="-26" x2="58" y2="-26" stroke="#F5F8FB" strokeWidth="1" /></g>
        </Person>
      </g>
    );
    case "paed": return (
      <g>
        <Bed x={170} w={160} lying={false} />
        <rect x="290" y="14" width="18" height="60" rx="2" fill="#fff" opacity="0.9" />
        {[0, 1, 2, 3, 4, 5].map(i => <line key={i} x1="290" y1={20 + i * 9} x2={i % 2 ? 296 : 300} y2={20 + i * 9} stroke={s.main} strokeWidth="1.4" />)}
        <circle cx="262" cy="22" r="8" fill="#FF8FA3" /><line x1="262" y1="30" x2="262" y2="48" stroke="#fff" strokeWidth="1" />
        <circle cx="246" cy="30" r="7" fill="#6FD3FF" /><line x1="246" y1="37" x2="250" y2="52" stroke="#fff" strokeWidth="1" />
        <Person x={206} y={100} flip s={0.6} seated top="#FFD34D" bottom="#3F7BE0" hair="short" skin={SKIN[0]} armF={[18, -46]} armB={[10, -40]}>
          <circle cx="20" cy="-44" r="7" fill="#B07A47" /><circle cx="15" cy="-50" r="3" fill="#B07A47" /><circle cx="25" cy="-50" r="3" fill="#B07A47" />
        </Person>
        <Person x={116} top={s.bright} bottom={s.main} {...N} armF={[52, -78]} armB={[20, -46]}>
          <rect x="50" y="-82" width="10" height="4" rx="2" fill="#F5F8FB" />
        </Person>
        <g fill="#FFD34D" opacity="0.85"><path d="M40 28 l3 6 l7 1 l-5 5 l1 7 l-6 -3 l-6 3 l1 -7 l-5 -5 l7 -1z" /><path d="M70 14 l2 4 l4 0.6 l-3 3 l0.6 4 l-3.6 -2 l-3.6 2 l0.6 -4 l-3 -3 l4 -0.6z" /></g>
      </g>
    );
    case "geri": return (
      <g>
        <rect x="200" y="20" width="60" height="44" rx="3" fill="#BFE3F5" opacity="0.5" /><line x1="230" y1="20" x2="230" y2="64" stroke="#fff" strokeWidth="2" opacity="0.6" />
        <line x1="20" y1="72" x2="340" y2="72" stroke={EQ2} strokeWidth="3" opacity="0.6" />
        <Person x={196} top="#7FA3C2" bottom="#4A4A5A" hair="short" hairColor="#DADADA" skin={SKIN[1]} armF={[34, -54]} armB={[28, -50]} />
        <g stroke="#E8F0F6" strokeWidth="3" fill="none" strokeLinecap="round"><path d="M222 118 L226 64 L250 64 L254 118" /><line x1="224" y1="88" x2="252" y2="88" /></g>
        <Person x={150} top={s.bright} bottom={s.main} {...N} armF={[40, -66]} armB={[34, -52]} />
        <rect x="290" y="96" width="22" height="20" rx="3" fill="#9C6B3E" /><circle cx="301" cy="86" r="12" fill="#4E9A3A" />
      </g>
    );
    case "psych": return (
      <g>
        <circle cx="180" cy="26" r="10" fill="#fff" opacity="0.85" /><path d="M180 26 v-6 M180 26 h5" stroke={s.main} strokeWidth="1.8" strokeLinecap="round" />
        <g fill={EQ2}><rect x="80" y="90" width="36" height="6" rx="2" /><rect x="80" y="62" width="6" height="34" rx="2" /><rect x="82" y="96" width="4" height="20" /><rect x="110" y="96" width="4" height="20" /></g>
        <g fill={EQ2}><rect x="226" y="90" width="36" height="6" rx="2" /><rect x="256" y="62" width="6" height="34" rx="2" /><rect x="228" y="96" width="4" height="20" /><rect x="254" y="96" width="4" height="20" /></g>
        <Person x={96} seated top={s.bright} bottom={s.main} {...N} armF={[20, -40]} armB={[10, -38]}>
          <rect x="14" y="-46" width="12" height="15" rx="1.5" fill="#F5F8FB" transform="rotate(-20 20 -38)" />
        </Person>
        <Person x={244} seated flip top="#E8A33A" bottom="#3B4A5A" hair="short" skin={SKIN[1]} armF={[18, -40]} armB={[14, -36]} />
        <g fill="#fff"><rect x="118" y="20" width="34" height="18" rx="9" /><path d="M126 36 l-4 8 l10 -6z" /><rect x="198" y="34" width="30" height="16" rx="8" opacity="0.85" /><path d="M220 48 l4 7 l-10 -5z" opacity="0.85" /></g>
        <g fill={s.main}><circle cx="127" cy="29" r="2" /><circle cx="135" cy="29" r="2" /><circle cx="143" cy="29" r="2" /></g>
        <path d="M213 39 c-2 -3 -6 -1 -4 2 l4 4 l4 -4 c2 -3 -2 -5 -4 -2z" fill="#E0473B" />
        <rect x="306" y="96" width="20" height="20" rx="3" fill="#9C6B3E" /><path d="M316 96 q-14 -16 -4 -30 q2 14 4 30 q4 -18 14 -24 q-6 14 -14 24" fill="#4E9A3A" />
      </g>
    );
    default: return (
      <g>
        <Bed x={180} w={150} face={<path d="M196 76 l6 2" stroke="#F4F8FB" strokeWidth="2.4" strokeLinecap="round" />} />
        <Monitor x={252} y={16} />
        <Ventilator x={104} />
        <Tube d="M148 84 C168 106 184 96 200 78" />
        <Person x={66} top={s.bright} bottom={s.main} {...N} armF={[40, -66]} armB={[30, -46]} />
        <rect x="186" y="20" width="44" height="14" rx="7" fill="#fff" opacity="0.14" />
        <text x="208" y="30" textAnchor="middle" fontSize="8" fontWeight="800" fill="#fff" opacity="0.8">ICU</text>
      </g>
    );
  }
}

function HeroPhoto({ photos, brand, label }) {
  const day = Math.floor(Date.now() / 86400000);
  const [src, pos] = photos[day % photos.length];
  return (
    <div style={{ position: "relative", borderRadius: 16, overflow: "hidden", aspectRatio: "16 / 8.5", background: brand.deep }}>
      <img src={src} alt={label ? `Nurse at work in the ${label}` : "Nurse at work"} loading="eager" decoding="async"
        style={{ width: "100%", height: "100%", objectFit: "cover", objectPosition: pos || "center", display: "block" }} />
      <div style={{ position: "absolute", inset: 0, background: `linear-gradient(180deg, rgba(0,0,0,0) 45%, ${brand.deep}B3 100%)` }} />
      {label && (
        <div style={{ position: "absolute", left: 10, bottom: 8, fontSize: 10.5, fontWeight: 800, letterSpacing: 0.4, textTransform: "uppercase",
          background: "rgba(0,0,0,0.35)", padding: "3px 8px", borderRadius: 999 }}>{label}</div>
      )}
    </div>
  );
}

export default function HeroArt({ id, brand, label, photos }) {
  if (photos && photos.length) return <HeroPhoto photos={photos} brand={brand} label={label} />;
  return (
    <div style={{ position: "relative" }}>
      <svg viewBox="0 -24 360 150" role="img" aria-label={label ? `Illustration: nurse at work in the ${label}` : "Illustration: nurse at work"}
        style={{ width: "100%", height: "auto", display: "block" }}>
        <rect x="0" y="-24" width="360" height="150" rx="16" fill="#fff" opacity="0.06" />
        <line x1="8" y1={FLOOR} x2="352" y2={FLOOR} stroke="#fff" strokeOpacity="0.22" strokeWidth="1.5" />
        {scene(id, brand)}
      </svg>
      {label && (
        <div style={{ position: "absolute", left: 10, top: 8, fontSize: 10.5, fontWeight: 800, letterSpacing: 0.4, textTransform: "uppercase",
          background: "rgba(0,0,0,0.22)", padding: "3px 8px", borderRadius: 999 }}>{label}</div>
      )}
    </div>
  );
}
