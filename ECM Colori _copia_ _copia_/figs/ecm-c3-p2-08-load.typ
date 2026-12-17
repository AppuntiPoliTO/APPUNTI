// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici dente singolo (stile monocromatico) ---
const Rf = 5.40;
const Rb = 5.75;
const Rp = 6.20;
const Ra = 6.75;
const O = [0, -Rp];

const halfPitchDeg = 4.2;
const inv = (phi) => Math.tan(phi) - phi;
const alpha = rad(20);
const halfBaseDeg = halfPitchDeg + deg(inv(alpha));
const tc = 90;

const ST_FILL = { fill: "#e6e6e6", stroke: null };
const ST_PROF = { stroke: "black", width: 1.15, join: "round", cap: "round" };
const ST_ARC = { stroke: "#555555", width: 0.48, dash: [6, 2.2] };
const ST_AXIS = { stroke: "#444444", width: 0.48, dash: [8, 2.5, 1.5, 2.5] };
const ST_FORCE = { stroke: "black", width: 1.4, headSize: 0.18, headAngle: 20 };
const ST_DASH = { stroke: "#444444", width: 0.48, dash: "dashed" };
const ST_DIM = { stroke: "#222222", width: 0.48, headSize: 0.11, headAngle: 22 };

function halfAngAtR(r) {
  if (r <= Rb) return halfBaseDeg;
  return halfBaseDeg - deg(inv(Math.acos(clamp(Rb / r, -1, 1))));
}

// Costruzione profilo dente simmetrico
const toothPts = [];
// Lato sinistro da root a tip
toothPts.push(polar(Rf, tc + halfBaseDeg + 1.8, O));
toothPts.push(polar(Rf + 0.18, tc + halfBaseDeg + 0.5, O));
for (const r of linspace(Rb, Ra, 16)) {
  toothPts.push(polar(r, tc + halfAngAtR(r), O));
}
// Testa
const tipHalf = halfAngAtR(Ra);
for (const ang of linspace(tc + tipHalf, tc - tipHalf, 6).slice(1)) {
  toothPts.push(polar(Ra, ang, O));
}
// Lato destro da tip a root
for (const r of linspace(Ra, Rb, 16).slice(1)) {
  toothPts.push(polar(r, tc - halfAngAtR(r), O));
}
toothPts.push(polar(Rf + 0.18, tc - halfBaseDeg - 0.5, O));
toothPts.push(polar(Rf, tc - halfBaseDeg - 1.8, O));

// Corpo corona sotto il dente
const rimPts = [
  polar(Rf, tc - halfBaseDeg - 4.8, O),
  polar(Rf - 0.65, tc - halfBaseDeg - 4.8, O),
  polar(Rf - 0.65, tc + halfBaseDeg + 4.8, O),
  polar(Rf, tc + halfBaseDeg + 4.8, O),
  ...toothPts,
  polar(Rf, tc - halfBaseDeg - 4.8, O)
];
polygon(rimPts, ST_FILL);
polyline([
  polar(Rf, tc + halfBaseDeg + 4.8, O),
  ...toothPts,
  polar(Rf, tc - halfBaseDeg - 4.8, O)
], ST_PROF);

// Circonferenze caratteristiche e asse di simmetria
arc(O[0], O[1], Ra, 81, 99, ST_ARC);
arc(O[0], O[1], Rp, 80, 100, ST_AXIS);
arc(O[0], O[1], Rf, 80, 100, ST_ARC);
line(0, -1.35, 0, 0.85, ST_AXIS);

// --- Carico mobile lungo il fianco sinistro ---
const rPos = [Ra - 0.06, Rp, Rb + 0.10];
const labelsPos = [
  "1. Testa ($l_max$)",
  "2. Primitiva ($P$)",
  "3. Inizio evolvente"
];
const dirPress = polar(1.0, -20); // direzione retta d'azione verso destra-basso

for (let i = 0; i < 3; i++) {
  const r = rPos[i];
  const pt = polar(r, tc + halfAngAtR(r), O);
  const tail = vsub(pt, vmul(dirPress, 1.15));
  arrow(tail, pt, ST_FORCE);
  circle(pt, 0.055, { fill: "black", stroke: null });
  label(labelsPos[i], tail, { anchor: "left", dx: -0.08, size: 8.0 });
}

// Braccio massimo l_max tra carico in testa e sezione di piede (a destra delle quote D)
const ptTip = polar(rPos[0], tc + halfAngAtR(rPos[0]), O);
const yRoot = polar(Rf + 0.12, tc + halfBaseDeg, O)[1];
const xDimL = 3.20;
line(ptTip[0], ptTip[1], xDimL + 0.14, ptTip[1], ST_DASH);
line(0.45, yRoot, xDimL + 0.14, yRoot, ST_DASH);
arrow([xDimL, yRoot + 0.02], [xDimL, ptTip[1] - 0.02], { ...ST_DIM, head: "both" });
rect(xDimL - 0.22, (yRoot + ptTip[1]) / 2 - 0.16, 0.44, 0.32, { fill: "white", stroke: null });
label("$l_max$", [xDimL, (yRoot + ptTip[1]) / 2], { anchor: "center", size: 8.5 });

// Evidenziazione intaglio al piede sul fianco teso (sinistro) o opposto
const pFillet = polar(Rf + 0.14, tc + halfBaseDeg + 0.8, O);
circle(pFillet, 0.22, { stroke: "black", width: 0.75, dash: "dotted", fill: null });
const pFilletLbl = [-1.45, -1.08];
arrow(pFilletLbl, [pFillet[0] - 0.16, pFillet[1] - 0.12], { ...ST_DIM, headSize: 0.11 });
label("#align(left)[Intaglio al piede \\ (picco tensionale)]", pFilletLbl, {
  anchor: "below-left", dx: 0.55, dy: -0.04, size: 7.8
});

// Etichette circonferenze a destra
label("$D_a$ (testa)", polar(Ra, 82.5, O), { anchor: "right", dx: 0.08, size: 7.5 });
label("$D$ (primitiva)", polar(Rp, 81.2, O), { anchor: "right", dx: 0.08, size: 7.5 });
label("$D_f$ (piede)", polar(Rf, 81.2, O), { anchor: "right", dx: 0.08, size: 7.5 });
```)