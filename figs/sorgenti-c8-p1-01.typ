// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_IRON = "#e6e6e6";
const C_SHAFT = "#cccccc";
const C_FRAME_FILL = "#d0e1f9";
const C_BLUE = "#1f4e8c";
const C_RED = "#b91c1c";
const C_BLACK = "#000000";

const R_SHAFT = 0.86;
const KEY_HW = 0.10;
const KEY_OUT = 0.09;

const R_ROT_OUT = 2.02;
const R_GAP = 2.065;
const R_STAT_IN = 2.11;
const R_STAT_OUT = 3.50;
const R_CASE = 3.74;

const ROT_SLOTS = [90, 72, 54, 36, 18, 0, -18, -36, -54, -72];
const STAT_SLOTS = linspace(-90, 90, 8);

const FIN_ANGLES = [-11, -1.5, 8, 17.5, 27, 36.5, 46];
const FIN_RADII = [4.46, 4.46, 4.46, 4.46, 4.46, 4.58, 4.72];
const FIN_HT = 0.065;

// --- Helper geometrici ---
function halfAnnulusPts(rIn, rOut, aStart, aEnd, nSteps) {
  const pts = [];
  for (const a of linspace(aStart, aEnd, nSteps)) pts.push(polar(rIn, a));
  for (const a of linspace(aEnd, aStart, nSteps)) pts.push(polar(rOut, a));
  return pts;
}

function rotPt(u, v, degAngle) {
  const r = rad(degAngle);
  const c = Math.cos(r);
  const s = Math.sin(r);
  return [u * c - v * s, u * s + v * c];
}

function hatchPolygon(pts, angleDeg, step, opts) {
  const r = rad(-angleDeg);
  const c = Math.cos(r);
  const s = Math.sin(r);
  const rPts = pts.map(([x, y]) => [x * c - y * s, x * s + y * c]);
  let yMin = Infinity;
  let yMax = -Infinity;
  for (const [, y] of rPts) {
    if (y < yMin) yMin = y;
    if (y > yMax) yMax = y;
  }
  const rc = Math.cos(-r);
  const rs = Math.sin(-r);
  const n = rPts.length;
  for (let y = yMin + step * 0.5; y < yMax; y += step) {
    const xs = [];
    for (let i = 0; i < n; i++) {
      const [x1, y1] = rPts[i];
      const [x2, y2] = rPts[(i + 1) % n];
      if ((y1 <= y && y2 > y) || (y2 <= y && y1 > y)) {
        xs.push(x1 + ((y - y1) * (x2 - x1)) / (y2 - y1));
      }
    }
    xs.sort((a, b) => a - b);
    for (let k = 0; k + 1 < xs.length; k += 2) {
      const p1 = [xs[k] * rc - y * rs, xs[k] * rs + y * rc];
      const p2 = [xs[k + 1] * rc - y * rs, xs[k + 1] * rs + y * rc];
      line(p1, p2, opts);
    }
  }
}

function buildFramePolygon() {
  const pts = [];
  const uBase = Math.sqrt(R_CASE * R_CASE - FIN_HT * FIN_HT);
  const dBase = deg(Math.asin(FIN_HT / R_CASE));

  pts.push(polar(R_STAT_OUT, -21));
  pts.push(polar(R_CASE, -14.5));

  for (let i = 0; i < FIN_ANGLES.length; i++) {
    const a = FIN_ANGLES[i];
    const rTip = FIN_RADII[i];
    pts.push(rotPt(uBase, -FIN_HT, a));
    pts.push(rotPt(rTip, -FIN_HT, a));
    pts.push(rotPt(rTip, FIN_HT, a));
    pts.push(rotPt(uBase, FIN_HT, a));
    if (i + 1 < FIN_ANGLES.length) {
      const a0 = a + dBase;
      const a1 = FIN_ANGLES[i + 1] - dBase;
      for (const am of linspace(a0, a1, 5).slice(1, -1)) {
        pts.push(polar(R_CASE, am));
      }
    }
  }

  pts.push(polar(R_STAT_OUT, 51));
  for (const a of linspace(51, -21, 24).slice(1, -1)) {
    pts.push(polar(R_STAT_OUT, a));
  }
  return pts;
}

function drawStatorSlot(angleDeg, vNeck, u0, u1, u2, v2, u3, v3, u4, rc) {
  const drawHalf = (fillOnly) => {
    const p = path(
      fillOnly
        ? { fill: "white", stroke: null }
        : { fill: null, stroke: C_BLACK, width: 0.9, join: "round" }
    );
    p.moveTo(...rotPt(u0, vNeck, angleDeg));
    p.lineTo(...rotPt(u1, vNeck, angleDeg));
    p.lineTo(...rotPt(u2, v2, angleDeg));
    p.lineTo(...rotPt(u3, v3, angleDeg));
    p.quadTo(
      ...rotPt(u4, v3, angleDeg),
      ...rotPt(u4, v3 - rc, angleDeg)
    );
    p.quadTo(
      ...rotPt(u4 + 0.025, 0, angleDeg),
      ...rotPt(u4, -(v3 - rc), angleDeg)
    );
    p.quadTo(
      ...rotPt(u4, -v3, angleDeg),
      ...rotPt(u3, -v3, angleDeg)
    );
    p.lineTo(...rotPt(u2, -v2, angleDeg));
    p.lineTo(...rotPt(u1, -vNeck, angleDeg));
    p.lineTo(...rotPt(u0, -vNeck, angleDeg));
    if (fillOnly) p.close();
  };
  drawHalf(true);
  drawHalf(false);
}

function drawRotorSlot(angleDeg) {
  const uIn = 1.44;
  const uOut = 1.94;
  const hw = 0.115;
  const rc = 0.075;
  const p = path({ fill: "white", stroke: C_BLACK, width: 0.85, join: "round" });
  p.moveTo(...rotPt(uIn + rc, hw, angleDeg));
  p.lineTo(...rotPt(uOut - rc, hw, angleDeg));
  p.quadTo(...rotPt(uOut, hw, angleDeg), ...rotPt(uOut, hw - rc, angleDeg));
  p.lineTo(...rotPt(uOut, -(hw - rc), angleDeg));
  p.quadTo(...rotPt(uOut, -hw, angleDeg), ...rotPt(uOut - rc, -hw, angleDeg));
  p.lineTo(...rotPt(uIn + rc, -hw, angleDeg));
  p.quadTo(...rotPt(uIn, -hw, angleDeg), ...rotPt(uIn, -(hw - rc), angleDeg));
  p.lineTo(...rotPt(uIn, hw - rc, angleDeg));
  p.quadTo(...rotPt(uIn, hw, angleDeg), ...rotPt(uIn + rc, hw, angleDeg));
  p.close();
}

// --- Livello 1: nuclei ferromagnetici e carcassa ---
polygon(halfAnnulusPts(R_STAT_IN, R_STAT_OUT, 90, -90, 56), {
  fill: C_IRON,
  stroke: null
});
polygon(halfAnnulusPts(R_SHAFT, R_ROT_OUT, 90, -90, 48), {
  fill: C_IRON,
  stroke: null
});

const framePts = buildFramePolygon();
polygon(framePts, { fill: C_FRAME_FILL, stroke: null });
hatchPolygon(framePts, 45, 0.15, {
  stroke: C_BLUE,
  width: 0.35,
  strokeOpacity: 0.72
});
hatchPolygon(framePts, -45, 0.15, {
  stroke: C_BLUE,
  width: 0.35,
  strokeOpacity: 0.55
});
polygon(framePts, { fill: null, stroke: C_BLACK, width: 1.0, join: "round" });

// --- Livello 2-3: cave, contorni principali, albero e chiavetta ---
const V_NECK = 0.085;
const THETA_NECK = deg(Math.asin(V_NECK / R_STAT_IN));
const U0 = Math.sqrt(R_STAT_IN * R_STAT_IN - V_NECK * V_NECK);

for (const a of STAT_SLOTS) {
  drawStatorSlot(a, V_NECK, U0, 2.21, 2.27, 0.165, 2.91, 0.255, 3.01, 0.10);
}
for (let i = 0; i + 1 < STAT_SLOTS.length; i++) {
  arc(0, 0, R_STAT_IN, STAT_SLOTS[i] + THETA_NECK, STAT_SLOTS[i + 1] - THETA_NECK, {
    stroke: C_BLACK,
    width: 1.0
  });
}
arc(0, 0, R_STAT_OUT, -90, 90, { stroke: C_BLACK, width: 1.0 });

arc(0, 0, R_ROT_OUT, -90, 90, { stroke: C_BLACK, width: 1.0 });
for (const a of ROT_SLOTS) {
  drawRotorSlot(a);
}

rect(-KEY_HW, R_SHAFT - 0.06, 2 * KEY_HW, 0.06 + KEY_OUT, {
  fill: C_SHAFT,
  stroke: C_BLACK,
  width: 0.9
});
circle(0, 0, R_SHAFT, { fill: C_SHAFT, stroke: C_BLACK, width: 1.0 });

// --- Livello 4: assi e arco traferro ---
line([0, -3.75], [0, 3.80], { stroke: C_BLACK, width: 0.5, dash: "dash-dotted" });
line([-1.15, 0], [4.75, 0], { stroke: C_BLACK, width: 0.5, dash: "dash-dotted" });
arc(0, 0, R_GAP, -90, -110, { stroke: C_BLACK, width: 0.5, dash: "dash-dotted" });

// --- Livello 5: frecce e linee di richiamo ---
const arrowOpts = (c) => ({ stroke: c, width: 0.9, headSize: 0.14, headAngle: 24 });

arrow([0, 0], polar(R_GAP, -102), arrowOpts(C_RED));
arrow([-0.85, -2.80], [0.24, -1.80], arrowOpts(C_RED));
arrow([1.75, -3.75], polar(1.70, -54), arrowOpts(C_BLUE));

const pDenteStat = polar(2.52, -25.714);
line(pDenteStat, [3.65, -1.75], { stroke: C_RED, width: 0.9 });
circle(pDenteStat, 0.055, { fill: C_RED, stroke: null });

const pCavaStat = polar(2.56, -38.571);
line(pCavaStat, [3.25, -2.75], { stroke: C_BLUE, width: 0.9 });
circle(pCavaStat, 0.055, { fill: C_BLUE, stroke: null });

line([0.45, 3.26], [-0.14, 3.26], { stroke: C_BLACK, width: 0.55 });
circle([0.45, 3.26], 0.045, { fill: C_BLACK, stroke: null });

line([0.42, 1.22], [-0.14, 1.22], { stroke: C_BLACK, width: 0.55 });
circle([0.42, 1.22], 0.045, { fill: C_BLACK, stroke: null });

line([-0.45, 0.25], [-1.00, 0.36], { stroke: C_BLACK, width: 0.55 });
circle([-0.45, 0.25], 0.045, { fill: C_BLACK, stroke: null });

// --- Livello 6: etichette ---
label("Corona statore", [-0.22, 3.26], { anchor: "left", size: 9, color: C_BLACK });
label("Corona rotore", [-0.22, 1.22], { anchor: "left", size: 9, color: C_BLACK });
label("Albero", [-1.08, 0.36], { anchor: "left", size: 9, color: C_BLACK });

label("Raggio", [-0.55, -1.24], { anchor: "left", size: 9, color: C_RED });
label("traferro", [-0.55, -1.54], { anchor: "left", size: 9, color: C_RED });

label("Dente", [-0.95, -2.85], { anchor: "left", size: 9, color: C_RED });
label("rotore", [-0.95, -3.15], { anchor: "left", size: 9, color: C_RED });

label("Cava rotore", [1.75, -3.86], { anchor: "below", size: 9, color: C_BLUE });

label("Cava", [3.35, -2.60], { anchor: "right", size: 9, color: C_BLUE });
label("statore", [3.35, -2.90], { anchor: "right", size: 9, color: C_BLUE });

label("Dente", [3.75, -1.60], { anchor: "right", size: 9, color: C_RED });
label("statore", [3.75, -1.90], { anchor: "right", size: 9, color: C_RED });

label("Carcassa", [3.52, 3.92], { anchor: "right", size: 9, color: C_BLUE });
label("con alettatura", [3.52, 3.62], { anchor: "right", size: 9, color: C_BLUE });
```)
