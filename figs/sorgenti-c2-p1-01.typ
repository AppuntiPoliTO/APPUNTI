// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici e stili ---
const HM = 3.2;
const BM = 2.6;
const Hc = 0.75;
const aLin = 0.22;
const pExp = 1.25;

const xMin = -3.85;
const xMax = 4.05;
const yMin = -3.15;
const yMax = 3.25;

const C_AXIS = "#000000";
const C_CURVE = "#2e6b3e";
const C_PT = "#8c3824";
const C_CONST = "#666666";
const C_LOOP_FILL = "#d0e1f9";
const C_RET_FILL = "#e6e6e6";

const ST_CURVE = { stroke: C_CURVE, width: 0.9, join: "round", cap: "round" };
const ST_DASH = { stroke: C_CONST, width: 0.5, dash: "dashed" };
const ST_HATCH = { stroke: C_CONST, width: 0.38 };

// --- Modello parametrico del ciclo di isteresi ---
function Hmid(u) {
  return HM * (aLin * u + (1 - aLin) * u * u * u);
}

function dH(u) {
  return Hc * Math.pow(Math.max(0, 1 - u * u), pExp);
}

function Hup(u) {
  return Hmid(u) - dH(u);
}

function Hdown(u) {
  return Hmid(u) + dH(u);
}

function Hinit(u) {
  return Hmid(u) + 0.42 * Hc * u * (1 - u) * (1 - u);
}

// Calcolo esatto di u_Br dove Hup(u) = 0
let lo = 0;
let hi = 1;
for (let i = 0; i < 40; i++) {
  const m = 0.5 * (lo + hi);
  if (Hup(m) < 0) lo = m;
  else hi = m;
}
const uBr = 0.5 * (lo + hi);
const Br = uBr * BM;

// Campionamento rami
const N = 140;
const us = linspace(-1, 1, N);
const upperPts = us.map(u => [Hup(u), u * BM]);
const lowerPts = us.map(u => [Hdown(u), u * BM]);
const loopPoly = upperPts.concat(lowerPts.slice().reverse());

const Ninit = 80;
const initPts = linspace(0, 1, Ninit).map(u => [Hinit(u), u * BM]);

// Poligoni delle aree di energia restituita in diseccitazione
const Nret = 60;
const retUpperCurve = linspace(uBr, 1, Nret).map(u => [Hup(u), u * BM]);
const retUpperPoly = [[0, BM]].concat(retUpperCurve.slice().reverse());
const retLowerPoly = retUpperPoly.map(([x, y]) => [-x, -y]);

// --- Livello 1: campiture delle aree ---
polygon(loopPoly, { fill: C_LOOP_FILL, stroke: null });
polygon(retUpperPoly, { fill: C_RET_FILL, stroke: null });
polygon(retLowerPoly, { fill: C_RET_FILL, stroke: null });

// Tratteggio obliquo a -45 gradi dentro le due aree di diseccitazione
const cMin = Br;
const cMax = HM + BM;
const hStep = 0.22;
for (let c = cMin + hStep; c < cMax - 0.04; c += hStep) {
  let a = uBr;
  let b = 1;
  for (let i = 0; i < 32; i++) {
    const m = 0.5 * (a + b);
    if (Hup(m) + m * BM < c) a = m;
    else b = m;
  }
  const uStar = 0.5 * (a + b);
  const pCurve = [Hup(uStar), uStar * BM];
  const pBound = c <= BM ? [0, c] : [c - BM, BM];
  line(pBound, pCurve, ST_HATCH);
  line([-pBound[0], -pBound[1]], [-pCurve[0], -pCurve[1]], ST_HATCH);
}

// --- Livello 2: linee di costruzione tratteggiate ---
line([HM, BM], [HM, 0], ST_DASH);
line([HM, BM], [0, BM], ST_DASH);
line([-HM, -BM], [-HM, 0], ST_DASH);
line([-HM, -BM], [0, -BM], ST_DASH);

// --- Livello 3: assi coordinati ---
axes(xMin, xMax, yMin, yMax, {
  xStep: false,
  yStep: false,
  width: 0.5,
  stroke: C_AXIS,
  headSize: 0.14
});

// --- Livello 4: curve del ciclo (senso antiorario) e prima magnetizzazione tratteggiata ---
polyline(upperPts, ST_CURVE);
polyline(lowerPts, ST_CURVE);
polyline(initPts, { stroke: "#1f4e8c", width: 0.8, dash: "dashed" });

// Frecce di percorrenza in senso antiorario sul ciclo chiuso
arrow([Hdown(0.14), 0.14 * BM], [Hdown(0.36), 0.36 * BM], { stroke: C_CURVE, width: 0.95, headSize: 0.14, headAngle: 24 });
arrow([Hup(-0.14), -0.14 * BM], [Hup(-0.36), -0.36 * BM], { stroke: C_CURVE, width: 0.95, headSize: 0.14, headAngle: 24 });

// --- Livello 5: punti notevoli ---
const axisDots = [
  [0, 0],
  [-Hc, 0],
  [Hc, 0],
  [0, Br],
  [0, -Br],
  [0, BM],
  [0, -BM]
];
for (const pt of axisDots) {
  circle(pt, 0.045, { fill: C_AXIS, stroke: null });
}
circle([HM, BM], 0.055, { fill: C_PT, stroke: null });
circle([-HM, -BM], 0.055, { fill: C_PT, stroke: null });

// --- Livello 6: etichette ---
label("$H$", [xMax, 0], { anchor: "above", dx: -0.06, dy: 0.16, size: 9, color: C_AXIS });
label("$B$", [0, yMax], { anchor: "right", dx: 0.16, dy: -0.06, size: 9, color: C_AXIS });

label("$-H_M$", [-HM, 0], { anchor: "above", dy: 0.16, size: 9, color: C_AXIS });
label("$+H_M$", [HM, 0], { anchor: "below", dy: -0.16, size: 9, color: C_AXIS });
label("$-H_c$", [-Hc, 0], { anchor: "above-left", dx: -0.15, dy: 0.16, size: 9, color: C_AXIS });
label("$+H_c$", [Hc, 0], { anchor: "below-right", dx: 0.15, dy: -0.16, size: 9, color: C_AXIS });

label("$+B_M$", [0, BM], { anchor: "left", dx: -0.16, size: 9, color: C_AXIS });
label("$-B_M$", [0, -BM], { anchor: "right", dx: 0.16, size: 9, color: C_AXIS });
label("$+B_r$", [0, Br], { anchor: "left", dx: -0.18, dy: 0.04, size: 9, color: C_AXIS });
label("$-B_r$", [0, -Br], { anchor: "right", dx: 0.18, dy: -0.04, size: 9, color: C_AXIS });
```)
