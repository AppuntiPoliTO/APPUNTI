// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici (cm) ---
const R_SHAFT = 0.88;
const R_SLOT_BOT = 2.72;
const R_ROT = 3.72;
const R_SHOE = 3.92;
const R_IN = 5.55;
const R_OUT = 6.80;

const X_OCT_OUT = 3.98;
const T_YOKE = R_OUT - R_IN;
const S_OUT = R_OUT + X_OCT_OUT;
const S_IN = S_OUT - T_YOKE * Math.SQRT2;
const X_OCT_IN = S_IN - R_IN;
const U_YOKE = S_IN / Math.SQRT2;

const W_POLE = 1.08;
const Y_SHOE_TOP = 4.40;
const X_SHOE_STEP = 1.56;
const THETA_TIP = 58;
const TIP_EXTRA = 0.14;

const SLOT_ANGLE = 79;
const SLOT_HALF_W = 0.21;

// --- Stili condivisi ---
const COL_CORE = "#e6e6e6";
const COL_AUX = "#1f4e8c";
const COL_AUX_FILL = "#d0e1f9";
const COL_POLE_LBL = "#8c3824";
const COL_AXIS = "#666666";

const ST_MAIN = { stroke: "#000000", width: 1.0, join: "round", cap: "round" };
const ST_THIN = { stroke: "#000000", width: 0.55, join: "round", cap: "round" };
const ST_HATCH = { stroke: "#222222", width: 0.42 };
const ST_AUX = { stroke: COL_AUX, width: 1.0, join: "round", cap: "round" };
const ST_AUX_HATCH = { stroke: COL_AUX, width: 0.45 };
const ST_AXIS = { stroke: COL_AXIS, width: 0.5, dash: "dash-dotted" };
const ST_DASH = { stroke: "#000000", width: 0.5, dash: "dashed" };

// --- Helper geometrici ---
function uvToXY(u, v) {
  const s = Math.SQRT1_2;
  return [(u - v) * s, (u + v) * s];
}

function mirror45(pt) {
  return [pt[1], pt[0]];
}

function roundedRectPoints(x, y, w, h, r, segs = 5) {
  const pts = [];
  const corners = [
    [x + w - r, y + r, -90, 0],
    [x + w - r, y + h - r, 0, 90],
    [x + r, y + h - r, 90, 180],
    [x + r, y + r, 180, 270]
  ];
  for (const [cx, cy, a0, a1] of corners) {
    for (let i = 0; i <= segs; i++) {
      const a = rad(lerp(a0, a1, i / segs));
      pts.push([cx + r * Math.cos(a), cy + r * Math.sin(a)]);
    }
  }
  return pts;
}

function hatchPolygon(pts, angleDeg, step, opts) {
  const a = rad(angleDeg);
  const c = Math.cos(a);
  const s = Math.sin(a);
  const rot = pts.map(([x, y]) => [x * c + y * s, -x * s + y * c]);
  let yMin = Infinity;
  let yMax = -Infinity;
  for (const [, y] of rot) {
    if (y < yMin) yMin = y;
    if (y > yMax) yMax = y;
  }
  const n = rot.length;
  for (let y = yMin + step * 0.5; y < yMax - 1e-6; y += step) {
    const xs = [];
    for (let i = 0; i < n; i++) {
      const [x1, y1] = rot[i];
      const [x2, y2] = rot[(i + 1) % n];
      if ((y1 <= y && y2 > y) || (y2 <= y && y1 > y)) {
        const t = (y - y1) / (y2 - y1);
        xs.push(x1 + t * (x2 - x1));
      }
    }
    xs.sort((p, q) => p - q);
    for (let k = 0; k + 1 < xs.length; k += 2) {
      const p1 = [xs[k] * c - y * s, xs[k] * s + y * c];
      const p2 = [xs[k + 1] * c - y * s, xs[k + 1] * s + y * c];
      line(p1, p2, opts);
    }
  }
}

function arcPoints(r, a0, a1, n = 28) {
  const pts = [];
  for (let i = 0; i <= n; i++) {
    pts.push(polar(r, lerp(a0, a1, i / n)));
  }
  return pts;
}

// --- Livello 1: Riempimenti dei nuclei ferromagnetici ---
// Statore (corona ottagonale)
const yokeFillPts = [
  [0, R_OUT],
  [X_OCT_OUT, R_OUT],
  [R_OUT, X_OCT_OUT],
  [R_OUT, 0],
  [R_IN, 0],
  [R_IN, X_OCT_IN],
  [X_OCT_IN, R_IN],
  [0, R_IN]
];
polygon(yokeFillPts, { fill: COL_CORE, stroke: null });

// Polo principale N
const tipN = polar(R_SHOE, THETA_TIP);
const tipNOut = [tipN[0] + TIP_EXTRA, tipN[1]];
const poleNPts = [
  [0, R_IN],
  [W_POLE, R_IN],
  [W_POLE, Y_SHOE_TOP],
  [X_SHOE_STEP, Y_SHOE_TOP],
  tipNOut,
  ...arcPoints(R_SHOE, THETA_TIP, 90, 24)
];
polygon(poleNPts, { fill: COL_CORE, stroke: null });

// Polo principale S (simmetrico rispetto a 45°)
const poleSPts = poleNPts.map(mirror45).reverse();
polygon(poleSPts, { fill: COL_CORE, stroke: null });

// Rotore (corona circolare nel primo quadrante)
const rotorFillPts = [
  ...arcPoints(R_ROT, 0, 90, 48),
  ...arcPoints(R_SHAFT, 90, 0, 24)
];
polygon(rotorFillPts, { fill: COL_CORE, stroke: null });

// --- Livello 2: Cava rotorica e conduttori ---
const dthSlot = deg(Math.asin(SLOT_HALF_W / R_ROT));
const slotDir = polar(1, SLOT_ANGLE);
const slotPerp = polar(1, SLOT_ANGLE + 90);
function slotXY(r, t) {
  return [slotDir[0] * r + slotPerp[0] * t, slotDir[1] * r + slotPerp[1] * t];
}

const rSlotTop = Math.sqrt(R_ROT * R_ROT - SLOT_HALF_W * SLOT_HALF_W);
const slotCutPts = [
  slotXY(rSlotTop + 0.04, SLOT_HALF_W),
  slotXY(R_SLOT_BOT + 0.08, SLOT_HALF_W),
  slotXY(R_SLOT_BOT, SLOT_HALF_W - 0.08),
  slotXY(R_SLOT_BOT, -(SLOT_HALF_W - 0.08)),
  slotXY(R_SLOT_BOT + 0.08, -SLOT_HALF_W),
  slotXY(rSlotTop + 0.04, -SLOT_HALF_W)
];
polygon(slotCutPts, { fill: "#ffffff", stroke: null });

// Contorno cava
polyline([
  slotXY(rSlotTop, SLOT_HALF_W),
  slotXY(R_SLOT_BOT + 0.08, SLOT_HALF_W),
  slotXY(R_SLOT_BOT, SLOT_HALF_W - 0.08),
  slotXY(R_SLOT_BOT, -(SLOT_HALF_W - 0.08)),
  slotXY(R_SLOT_BOT + 0.08, -SLOT_HALF_W),
  slotXY(rSlotTop, -SLOT_HALF_W)
], ST_MAIN);

// Due fasci di conduttori sovrapposti nella cava
for (const [r0, r1] of [[2.79, 3.18], [3.26, 3.65]]) {
  const localCoil = roundedRectPoints(r0, -0.145, r1 - r0, 0.29, 0.04, 4);
  const coilPts = localCoil.map(([r, t]) => slotXY(r, t));
  polygon(coilPts, { fill: "#ffffff", stroke: null });
  hatchPolygon(coilPts, SLOT_ANGLE + 90, 0.08, ST_HATCH);
  polygon(coilPts, { ...ST_THIN, fill: null });
}

// --- Livello 3: Contorni principali di rotore e statore ---
arc(0, 0, R_SHAFT, 0, 90, ST_MAIN);
arc(0, 0, R_SLOT_BOT, 0, SLOT_ANGLE - dthSlot - 1.0, ST_DASH);
arc(0, 0, R_SLOT_BOT, SLOT_ANGLE + dthSlot + 1.0, 90, ST_DASH);
arc(0, 0, R_ROT, 0, SLOT_ANGLE - dthSlot, ST_MAIN);
arc(0, 0, R_ROT, SLOT_ANGLE + dthSlot, 90, ST_MAIN);

// Contorno esterno statore
polyline([
  [0, R_OUT],
  [X_OCT_OUT, R_OUT],
  [R_OUT, X_OCT_OUT],
  [R_OUT, 0]
], ST_MAIN);

// Contorno interno giogo + giunzioni poli principali
polyline([
  [0, R_IN],
  [X_OCT_IN, R_IN],
  [R_IN, X_OCT_IN],
  [R_IN, 0]
], ST_MAIN);

// Contorno polo principale N
polyline([
  [W_POLE, R_IN],
  [W_POLE, Y_SHOE_TOP],
  [X_SHOE_STEP, Y_SHOE_TOP],
  tipNOut,
  tipN
], ST_MAIN);
arc(0, 0, R_SHOE, THETA_TIP, 90, ST_MAIN);

// Contorno polo principale S
const tipS = mirror45(tipN);
const tipSOut = mirror45(tipNOut);
polyline([
  [R_IN, W_POLE],
  [Y_SHOE_TOP, W_POLE],
  [Y_SHOE_TOP, X_SHOE_STEP],
  tipSOut,
  tipS
], ST_MAIN);
arc(0, 0, R_SHOE, 0, 90 - THETA_TIP, ST_MAIN);

// --- Avvolgimenti di eccitazione sui poli principali ---
const coilN = roundedRectPoints(W_POLE + 0.08, Y_SHOE_TOP + 0.08, 2.00, R_IN - Y_SHOE_TOP - 0.16, 0.15, 5);
polygon(coilN, { fill: "#ffffff", stroke: null });
hatchPolygon(coilN, 0, 0.11, ST_HATCH);
hatchPolygon(coilN, 90, 0.11, ST_HATCH);
polygon(coilN, { ...ST_THIN, fill: null });

const coilS = coilN.map(mirror45);
polygon(coilS, { fill: "#ffffff", stroke: null });
hatchPolygon(coilS, 0, 0.11, ST_HATCH);
hatchPolygon(coilS, 90, 0.11, ST_HATCH);
polygon(coilS, { ...ST_THIN, fill: null });

// --- Polo ausiliario e relativo avvolgimento (lungo 45°) ---
const W_AUX = 0.21;
const auxCoreUV = [
  [U_YOKE, W_AUX],
  [4.56, W_AUX],
  [4.42, 0.40],
  [4.06, 0.20],
  [4.06, -0.20],
  [4.42, -0.40],
  [4.56, -W_AUX],
  [U_YOKE, -W_AUX]
];
const auxCoreXY = auxCoreUV.map(([u, v]) => uvToXY(u, v));
polygon(auxCoreXY, { fill: COL_AUX_FILL, stroke: null });
polyline(auxCoreXY, ST_AUX);

// Due sezioni dell'avvolgimento ausiliario
for (const side of [1, -1]) {
  const v0 = side > 0 ? W_AUX + 0.07 : -(W_AUX + 0.35);
  const localUV = roundedRectPoints(4.66, v0, 1.56, 0.28, 0.05, 4);
  const coilAuxXY = localUV.map(([u, v]) => uvToXY(u, v));
  polygon(coilAuxXY, { fill: "#ffffff", stroke: null });
  hatchPolygon(coilAuxXY, 0, 0.095, ST_AUX_HATCH);
  polygon(coilAuxXY, { ...ST_AUX, width: 0.7, fill: null });
}

// --- Livello 4: Assi di simmetria e asse neutro interpolare (45°) ---
line([0, -0.25], [0, R_OUT + 0.32], ST_AXIS);
line([-0.25, 0], [R_OUT + 0.32, 0], ST_AXIS);
line([0, 0], polar(U_YOKE + 1.40, 45), ST_AXIS);

// --- Livello 5: Freccia indicatrice ed etichette ---
const pArrowStart = [5.12, 6.86];
const pArrowEnd = uvToXY(5.88, 0.03);
arrow(pArrowStart, pArrowEnd, {
  stroke: COL_AUX,
  width: 0.9,
  headSize: 0.16,
  headAngle: 24
});

label("*N*", [0.46, 4.98], { anchor: "center", size: 11, color: COL_POLE_LBL });
label("*S*", [4.98, 0.46], { anchor: "center", size: 11, color: COL_POLE_LBL });
label("Polo ausiliario", pArrowStart, { anchor: "above", dy: 0.12, size: 9.5, color: COL_AUX });
```)
