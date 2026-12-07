// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R1 = 3.6;
const ha1 = 0.52;
const Ra1 = R1 + ha1;
const alphaDeg = 22;
const alphaRad = rad(alphaDeg);
const Rb1 = R1 * Math.cos(alphaRad);
const m = 0.45;

const P = [0, 0];
const O1 = [0, R1];
const u = [Math.cos(alphaRad), -Math.sin(alphaRad)];
const n = [Math.sin(alphaRad), Math.cos(alphaRad)];

const dT1 = R1 * Math.sin(alphaRad);
const T1 = vmul(u, -dT1);
const ptA = [-m / Math.tan(alphaRad), m];
const tb = -dT1 + Math.sqrt(Ra1 * Ra1 - Rb1 * Rb1);
const ptB = vmul(u, tb);

const ST_CIRCLE = { stroke: "#333333", width: 0.75 };
const ST_PITCH_ARC = { stroke: "#333333", width: 0.65, dash: [6.5, 3.2] };
const ST_RACK_TOP = { stroke: "black", width: 1.15 };
const ST_RACK_PITCH = { stroke: "black", width: 0.85, dash: [8, 2.5, 1.4, 2.5] };
const ST_AXIS = { stroke: "black", width: 1.0 };
const ST_LINE = { stroke: "#333333", width: 0.7 };
const ST_SQ = { stroke: "#333333", width: 0.55 };
const ST_ARROW = { stroke: "black", width: 0.7, headSize: 0.16, headAngle: 18 };
const ST_DOT = { fill: "black", stroke: null };

// --- Circonferenza primitiva e di testa del pignone ---
arc(O1[0], O1[1], R1, -145, -35, ST_PITCH_ARC);
arc(O1[0], O1[1], Ra1, -154, -26, ST_CIRCLE);

// --- Dentiera: linea primitiva, linea di testa e asse verticale ---
line(-4.2, 0, 4.1, 0, ST_RACK_PITCH);
line(-4.3, m, 4.2, m, ST_RACK_TOP);
line(0, -1.25, 0, 1.85, ST_AXIS);

// --- Retta d'azione e raggio di tangenza in T1 ---
const lineStart = vmul(u, -3.25);
const lineEnd = vmul(u, 2.75);
line(lineStart, lineEnd, ST_LINE);

const T1Top = vadd(T1, vmul(n, 1.65));
line(T1, T1Top, ST_LINE);

// --- Simbolo di ortogonalita in T1 ---
const sq = 0.22;
polyline([
  vadd(T1, vmul(u, -sq)),
  vadd(vadd(T1, vmul(u, -sq)), vmul(n, sq)),
  vadd(T1, vmul(n, sq)),
], ST_SQ);

// --- Freccia rotazione omega_1 e traslazione v_2 ---
arcArrow(O1[0], O1[1], 2.65, -74, -38, ST_ARROW);
arrow(-1.15, -1.42, 0.28, -1.42, { stroke: "black", width: 0.9, headSize: 0.18, headAngle: 22 });

// --- Angolo di pressione phi e quota modulo m ---
const rPhi = 2.65;
arcArrow(0, 0, rPhi, 0, -alphaDeg, {
  stroke: "black",
  width: 0.65,
  head: "both",
  headSize: 0.14,
  headAngle: 22,
});

const xDimM = 3.55;
arrow(xDimM, 0, xDimM, m, {
  stroke: "black",
  width: 0.6,
  head: "both",
  headSize: 0.11,
  headAngle: 24,
});

// --- Punti notevoli ---
for (const pt of [T1, ptA, P, ptB]) {
  circle(pt, 0.055, ST_DOT);
}

// --- Etichette ---
label("$T_1$", [T1[0] - 0.18, T1[1] + 0.34], { anchor: "above", size: 9 });
label("$a$", ptA, { anchor: "above-right", dx: 0.10, dy: 0.08, size: 8.5 });
label("$P$", P, { anchor: "below-left", dx: -0.06, dy: -0.10, size: 8.5 });
label("$b$", ptB, { anchor: "below", dy: -0.16, size: 8.5 });
label("$omega_1$", [0.64, 1.12], { anchor: "left", dx: -0.05, size: 9 });
label("$v_2$", [-0.55, -1.36], { anchor: "above", dy: 0.06, size: 9.5 });
label("$alpha$", polar(rPhi + 0.24, -alphaDeg / 2), { anchor: "right", dx: 0.04, size: 9.5 });
label("$m$", [xDimM + 0.16, m / 2], { anchor: "right", size: 9.5 });
```)
