// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R_SHAFT = 0.62;
const R_R_SLOT_IN = 1.12;
const R_R_SLOT_OUT = 1.51;
const R_R_OUT = 1.58;
const R_S_IN = 1.67;
const R_S_SLOT_OUT = 2.48;
const R_S_OUT = 3.18;
const R_FRAME_OUT = 3.34;
const R_FIN_TIP = 4.02;
const R_TRAFERRO = (R_R_OUT + R_S_IN) / 2;

const COL_CORE = "#e6e6e6";
const COL_SHAFT = "#c8c8c8";
const COL_FRAME_FILL = "#d0e1f9";
const COL_RED = "#8c3824";
const COL_BLUE = "#1f4e8c";

const ST_CORE_OUT = { width: 1.0, stroke: "black" };
const ST_SLOT = { width: 0.9, stroke: "black", fill: "white" };
const ST_AXIS = { width: 0.5, stroke: "black", dash: "dash-dotted" };
const ST_LEADER_RED = { width: 0.7, stroke: COL_RED };
const ST_LEADER_BLUE = { width: 0.7, stroke: COL_BLUE };
const ARROW_OPTS = { width: 0.9, headSize: 0.14, headAngle: 24 };

// --- Helper geometrici ---
function locToGlobal(xLoc, yLoc, degAng) {
  const c = Math.cos(rad(degAng));
  const s = Math.sin(rad(degAng));
  return [xLoc * c - yLoc * s, xLoc * s + yLoc * c];
}

function sampleArc(r, a1, a2, stepDeg) {
  const pts = [];
  const n = Math.max(2, Math.ceil(Math.abs(a2 - a1) / stepDeg));
  for (let i = 0; i <= n; i++) {
    pts.push(polar(r, lerp(a1, a2, i / n)));
  }
  return pts;
}

function cubicPts(p0, p1, p2, p3, n) {
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const t = i / n;
    const u = 1 - t;
    const x = u * u * u * p0[0] + 3 * u * u * t * p1[0] + 3 * u * t * t * p2[0] + t * t * t * p3[0];
    const y = u * u * u * p0[1] + 3 * u * u * t * p1[1] + 3 * u * t * t * p2[1] + t * t * t * p3[1];
    pts.push([x, y]);
  }
  return pts;
}

function statorSlotHalfLoc(sideSign) {
  const wLip = 0.048;
  const x0 = Math.sqrt(R_S_IN * R_S_IN - wLip * wLip);
  const x1 = R_S_IN + 0.075;
  const x2 = R_S_IN + 0.165;
  const y2 = 0.165;
  const x3 = R_S_SLOT_OUT - 0.12;
  const y3 = 0.275;

  const cap = cubicPts(
    [x3, sideSign * y3],
    [x3 + 0.09, sideSign * (y3 + 0.018)],
    [R_S_SLOT_OUT, sideSign * 0.15],
    [R_S_SLOT_OUT, 0],
    8
  );
  const pts = [[x0, sideSign * wLip], [x1, sideSign * wLip], [x2, sideSign * y2], ...cap];
  return pts;
}

function rotorSlotHalfLoc(sideSign) {
  const wR = 0.08;
  const rc = 0.045;
  const pts = [];
  for (let i = 0; i <= 6; i++) {
    const a = lerp(0, 90, i / 6);
    pts.push([
      R_R_SLOT_OUT - rc + rc * Math.cos(rad(a)),
      sideSign * (wR - rc + rc * Math.sin(rad(a)))
    ]);
  }
  for (let i = 0; i <= 6; i++) {
    const a = lerp(90, 180, i / 6);
    pts.push([
      R_R_SLOT_IN + rc + rc * Math.cos(rad(a)),
      sideSign * (wR - rc + rc * Math.sin(rad(a)))
    ]);
  }
  return pts;
}

function hatchPolygon(polyPts, step, angleDeg, opts) {
  const c = Math.cos(rad(-angleDeg));
  const s = Math.sin(rad(-angleDeg));
  const cBack = Math.cos(rad(angleDeg));
  const sBack = Math.sin(rad(angleDeg));
  const rot = polyPts.map(([x, y]) => [x * c - y * s, x * s + y * c]);
  let yMin = Infinity;
  let yMax = -Infinity;
  for (const [, y] of rot) {
    if (y < yMin) yMin = y;
    if (y > yMax) yMax = y;
  }
  const n = rot.length;
  for (let ys = yMin + step * 0.5; ys < yMax; ys += step) {
    const xs = [];
    for (let i = 0; i < n; i++) {
      const [xi, yi] = rot[i];
      const [xj, yj] = rot[(i + 1) % n];
      if ((yi <= ys && yj > ys) || (yj <= ys && yi > ys)) {
        xs.push(xi + ((ys - yi) / (yj - yi)) * (xj - xi));
      }
    }
    xs.sort((a, b) => a - b);
    for (let k = 0; k + 1 < xs.length; k += 2) {
      const p1 = [xs[k] * cBack - ys * sBack, xs[k] * sBack + ys * cBack];
      const p2 = [xs[k + 1] * cBack - ys * sBack, xs[k + 1] * sBack + ys * cBack];
      line(p1, p2, opts);
    }
  }
}

// --- Carcassa alettata (Livello 1) ---
const finAngles = [47, 36, 25, 14, 3, -8];
const dBase = deg(0.115 / R_FRAME_OUT);
const dTip = deg(0.065 / R_FIN_TIP);
const thetaTopInner = finAngles[0] + dBase + 1.2;
const thetaBotInner = -18.5;
const thetaBotOuter = -12.2;

const framePts = [];
framePts.push(polar(R_S_OUT, thetaTopInner));
for (let i = 0; i < finAngles.length; i++) {
  const a = finAngles[i];
  if (i > 0) {
    const prevEnd = finAngles[i - 1] - dBase;
    framePts.push(...sampleArc(R_FRAME_OUT, prevEnd, a + dBase, 1.5));
  }
  framePts.push(polar(R_FIN_TIP, a + dTip));
  framePts.push(polar(R_FIN_TIP, a - dTip));
  framePts.push(polar(R_FRAME_OUT, a - dBase));
}
framePts.push(...sampleArc(R_FRAME_OUT, finAngles[finAngles.length - 1] - dBase, thetaBotOuter, 1.5));
framePts.push(...sampleArc(R_S_OUT, thetaBotInner, thetaTopInner, 1.5));

polygon(framePts, { fill: COL_FRAME_FILL, stroke: null });
hatchPolygon(framePts, 0.13, 45, { width: 0.35, stroke: COL_BLUE, strokeOpacity: 0.5 });
hatchPolygon(framePts, 0.13, -45, { width: 0.35, stroke: COL_BLUE, strokeOpacity: 0.5 });
polygon(framePts, { fill: null, stroke: "black", width: 1.0 });

// --- Corona, denti e cave di statore (Livello 2) ---
const dThetaS = 180 / 7;
const alphaLipS = deg(Math.asin(0.048 / R_S_IN));
const statorInnerPts = [];

for (let k = 7; k >= 0; k--) {
  const theta = 90 - k * dThetaS;
  if (k < 7) {
    const prevTheta = 90 - (k + 1) * dThetaS;
    statorInnerPts.push(...sampleArc(R_S_IN, prevTheta + alphaLipS, theta - alphaLipS, 1.5));
  }
  if (k === 7) {
    const halfOut = statorSlotHalfLoc(1).reverse();
    for (const [xl, yl] of halfOut) statorInnerPts.push(locToGlobal(xl, yl, theta));
  } else if (k === 0) {
    const halfIn = statorSlotHalfLoc(-1);
    for (const [xl, yl] of halfIn) statorInnerPts.push(locToGlobal(xl, yl, theta));
  } else {
    const sideIn = statorSlotHalfLoc(-1);
    const sideOut = statorSlotHalfLoc(1).slice(0, -1).reverse();
    for (const [xl, yl] of sideIn) statorInnerPts.push(locToGlobal(xl, yl, theta));
    for (const [xl, yl] of sideOut) statorInnerPts.push(locToGlobal(xl, yl, theta));
  }
}

const statorFillPts = [...sampleArc(R_S_OUT, 90, -90, 1.5), ...statorInnerPts];
polygon(statorFillPts, { fill: COL_CORE, stroke: null });
arc(0, 0, R_S_OUT, -90, 90, ST_CORE_OUT);
polyline(statorInnerPts, ST_CORE_OUT);

// --- Corona, denti e cave di rotore (Livello 3) ---
const rotorFillPts = [[0, -R_R_OUT], ...sampleArc(R_R_OUT, -90, 90, 1.5)];
polygon(rotorFillPts, { fill: COL_CORE, stroke: null });
arc(0, 0, R_R_OUT, -90, 90, ST_CORE_OUT);

for (let k = 0; k <= 12; k++) {
  const theta = 90 - k * 15;
  if (k === 0) {
    const pts = rotorSlotHalfLoc(-1).map(([xl, yl]) => locToGlobal(xl, yl, theta));
    polygon(pts, { fill: "white", stroke: null });
    polyline(pts, { width: 0.9, stroke: "black" });
  } else if (k === 12) {
    const pts = rotorSlotHalfLoc(1).map(([xl, yl]) => locToGlobal(xl, yl, theta));
    polygon(pts, { fill: "white", stroke: null });
    polyline(pts, { width: 0.9, stroke: "black" });
  } else {
    const p1 = rotorSlotHalfLoc(-1);
    const p2 = rotorSlotHalfLoc(1).reverse();
    const pts = [...p1, ...p2].map(([xl, yl]) => locToGlobal(xl, yl, theta));
    polygon(pts, ST_SLOT);
  }
}

// --- Albero e linguetta ---
rect(-0.085, R_SHAFT - 0.05, 0.17, 0.135, { fill: COL_SHAFT, stroke: "black", width: 0.9 });
circle(0, 0, R_SHAFT, { fill: COL_SHAFT, stroke: "black", width: 1.0 });

// --- Assi di simmetria e costruzione traferro (Livello 4) ---
line(-1.05, 0, R_FIN_TIP + 0.32, 0, ST_AXIS);
line(0, -R_S_OUT - 0.32, 0, R_S_OUT + 0.32, ST_AXIS);
arc(0, 0, R_TRAFERRO, -108, -90, ST_AXIS);

// --- Frecce e linee di richiamo (Livello 5) ---
arrow([0, 0], polar(R_TRAFERRO, -101), { ...ARROW_OPTS, stroke: COL_RED });

const pToothR = polar(1.42, -82.5);
arrow([-0.88, -2.48], pToothR, { ...ARROW_OPTS, stroke: COL_RED });

const pSlotR = polar(1.32, -75);
arrow([0.85, -3.34], pSlotR, { ...ARROW_OPTS, stroke: COL_BLUE });

const pCrownS = polar(2.86, 68);
line([-0.20, 3.12], pCrownS, { width: 0.7, stroke: "black" });
circle(pCrownS, 0.04, { fill: "black", stroke: null });

const pCrownR = polar(0.88, 56);
line([-0.20, 1.02], pCrownR, { width: 0.7, stroke: "black" });
circle(pCrownR, 0.04, { fill: "black", stroke: null });

const pSlotS = polar(2.15, -90 + dThetaS);
const pSlotSLbl = [2.42, -2.90];
line(pSlotSLbl, pSlotS, ST_LEADER_BLUE);
circle(pSlotS, 0.045, { fill: COL_BLUE, stroke: null });

const pToothS = polar(2.12, -90 + 1.5 * dThetaS);
const pToothSLbl = [3.15, -2.18];
line(pToothSLbl, pToothS, ST_LEADER_RED);
circle(pToothS, 0.045, { fill: COL_RED, stroke: null });

// --- Etichette (Livello 6) ---
label("Albero", [0, 0.24], { anchor: "center", size: 9, color: "black" });
label("Corona statore", [-0.26, 3.12], { anchor: "left", size: 9, color: "black" });
label("Corona rotore", [-0.26, 1.02], { anchor: "left", size: 9, color: "black" });

label("Carcassa", [3.28, 3.34], { anchor: "right", size: 9, color: COL_BLUE });
label("alettata", [3.28, 2.97], { anchor: "right", size: 9, color: COL_BLUE });

label("Raggio", [-0.36, -0.92], { anchor: "left", size: 9, color: "black" });
label("traferro", [-0.36, -1.29], { anchor: "left", size: 9, color: "black" });

label("Dente", [-0.94, -2.52], { anchor: "left", size: 9, color: COL_RED });
label("rotore", [-0.94, -2.89], { anchor: "left", size: 9, color: COL_RED });

label("Cava rotore", [0.85, -3.44], { anchor: "below", size: 9, color: COL_BLUE });

label("Cava", [2.48, -2.82], { anchor: "right", size: 9, color: COL_BLUE });
label("statore", [2.48, -3.19], { anchor: "right", size: 9, color: COL_BLUE });

label("Dente", [3.22, -2.06], { anchor: "right", size: 9, color: COL_RED });
label("statore", [3.22, -2.43], { anchor: "right", size: 9, color: COL_RED });
```)
