// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R1 = 3.6;
const R2 = 8.4;
const ha1 = 0.52;
const ha2 = 0.50;
const Ra1 = R1 + ha1;
const Ra2 = R2 + ha2;
const alphaDeg = 22;
const alphaRad = rad(alphaDeg);

const Rb1 = R1 * Math.cos(alphaRad);
const Rb2 = R2 * Math.cos(alphaRad);

const P = [0, 0];
const O1 = [0, R1];
const O2 = [0, -R2];

const u = [Math.cos(alphaRad), -Math.sin(alphaRad)];
const n = [Math.sin(alphaRad), Math.cos(alphaRad)];

const dT1 = R1 * Math.sin(alphaRad);
const dT2 = R2 * Math.sin(alphaRad);
const T1 = vmul(u, -dT1);
const T2 = vmul(u, dT2);

const ta = dT2 - Math.sqrt(Ra2 * Ra2 - Rb2 * Rb2);
const tb = -dT1 + Math.sqrt(Ra1 * Ra1 - Rb1 * Rb1);
const ptA = vmul(u, ta);
const ptB = vmul(u, tb);

const ST_CIRCLE = { stroke: "black", width: 0.75 };
const ST_PITCH = { stroke: "#222222", width: 0.65, dash: [6.5, 3.2] };
const ST_LINE = { stroke: "black", width: 0.7 };
const ST_SQ = { stroke: "black", width: 0.55 };
const ST_ARROW = { stroke: "black", width: 0.7, headSize: 0.18, headAngle: 18 };
const ST_DOT = { fill: "black", stroke: null };

// --- Circonferenze primitive (tratteggiate) ---
arc(O1[0], O1[1], R1, -145, -35, ST_PITCH);
arc(O2[0], O2[1], R2, 67, 113, ST_PITCH);

// --- Circonferenze di testa (continue) ---
arc(O1[0], O1[1], Ra1, -155, -25, ST_CIRCLE);
arc(O2[0], O2[1], Ra2, 62, 118, ST_CIRCLE);

// --- Retta d'azione e segmenti radiali di tangenza ---
const lineStart = vmul(u, -3.35);
const lineEnd = vmul(u, 3.45);
line(lineStart, lineEnd, ST_LINE);

const T1Top = vadd(T1, vmul(n, 1.65));
const T2Bot = vadd(T2, vmul(n, -0.88));
line(T1, T1Top, ST_LINE);
line(T2, T2Bot, ST_LINE);

// --- Simboli di ortogonalita ---
const sq = 0.24;
polyline([
  vadd(T1, vmul(u, -sq)),
  vadd(vadd(T1, vmul(u, -sq)), vmul(n, sq)),
  vadd(T1, vmul(n, sq)),
], ST_SQ);

polyline([
  vadd(T2, vmul(u, -sq)),
  vadd(vadd(T2, vmul(u, -sq)), vmul(n, -sq)),
  vadd(T2, vmul(n, -sq)),
], ST_SQ);

// --- Frecce di rotazione ---
arcArrow(O1[0], O1[1], 2.65, -80, -40, ST_ARROW);
arcArrow(O2[0], O2[1], 7.45, 115, 96, ST_ARROW);

// --- Punti notevoli ---
for (const pt of [T1, ptA, P, ptB, T2]) {
  circle(pt, 0.055, ST_DOT);
}

// --- Etichette ---
label("$T_1$", [T1[0] - 0.14, T1[1] - 0.16], { anchor: "below", size: 8.5 });
label("$a$", ptA, { anchor: "above-right", dx: 0.08, dy: 0.06, size: 8.5 });
label("$P$", P, { anchor: "below", dy: -0.14, size: 8.5 });
label("$b$", ptB, { anchor: "below", dy: -0.14, size: 8.5 });
label("$T_2$", T2, { anchor: "above", dy: 0.12, size: 8.5 });
label("$omega_1$", [0.36, 1.08], { anchor: "left", dx: -0.06, size: 9 });
label("$omega_2$", [-2.05, -1.16], { anchor: "above", dy: 0.08, size: 9 });
label("Ruota condotta", [-0.35, -1.68], { anchor: "below", size: 9.5 });
```)
