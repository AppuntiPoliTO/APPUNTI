// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yTop = 1.19;
const yBot = -1.19;
const segLen = 2.77;
const segShift = 4.98;

const xLeft1 = -3.94;
const xRight1 = xLeft1 + segLen; // -1.17
const xLeft2 = xLeft1 + segShift; // 1.04
const xRight2 = xLeft2 + segLen; // 3.81

const xAxis0 = -4.05;
const xAxisEnd = 4.92;
const yAxisEnd = 2.38;
const zAngle = -148.5;

const C = [xRight1, 0];

const COL_X = "#e60000";
const COL_Y = "#008000";
const COL_Z = "#0080ff";

const ST_BODY = { stroke: "black", width: 1.35, fill: null, cap: "round", join: "round" };
const ST_HIDDEN = { stroke: "#222222", width: 0.65, fill: null, dash: [3.5, 2.5], cap: "round" };
const ST_AXIS = { stroke: "black", width: 0.65, headSize: 0.15, headAngle: 22 };

// --- Helper geometrici ---
function drawFrontHalf(xc, st) {
  const p = path(st);
  p.moveTo(xc + 0.29, yTop)
    .curveTo(xc - 0.15, 1.05, xc - 0.51, 0.72, xc - 0.51, 0.25)
    .curveTo(xc - 0.51, -0.10, xc - 0.28, -0.25, xc - 0.28, -0.52)
    .curveTo(xc - 0.28, -0.72, xc - 0.41, -0.88, xc - 0.36, -1.02)
    .curveTo(xc - 0.32, -1.13, xc - 0.14, -1.16, xc + 0.00, yBot);
}

function drawBackHalf(xc, st) {
  const p = path(st);
  p.moveTo(xc + 0.29, yTop)
    .curveTo(xc + 0.55, 1.12, xc + 0.77, 0.98, xc + 0.77, 0.78)
    .curveTo(xc + 0.77, 0.55, xc + 0.29, 0.42, xc + 0.29, 0.18)
    .curveTo(xc + 0.29, -0.02, xc + 0.82, 0.02, xc + 0.82, -0.35)
    .curveTo(xc + 0.82, -0.68, xc + 0.62, -0.92, xc + 0.44, -1.06)
    .curveTo(xc + 0.35, -1.13, xc + 0.16, -1.16, xc + 0.00, yBot);
}

function drawSegment(xL, xR) {
  drawBackHalf(xL, ST_HIDDEN);
  drawFrontHalf(xL, ST_BODY);
  drawFrontHalf(xR, ST_BODY);
  drawBackHalf(xR, ST_BODY);
  line(xL + 0.29, yTop, xR + 0.29, yTop, ST_BODY);
  line(xL, yBot, xR, yBot, ST_BODY);
}

function ellipticArcArrow(cx, cy, rx, ry, rotDeg, aStart, aEnd, opts) {
  const r = rad(rotDeg);
  const cr = Math.cos(r);
  const sr = Math.sin(r);

  function pt(degVal) {
    const t = rad(degVal);
    const ex = rx * Math.cos(t);
    const ey = ry * Math.sin(t);
    return [cx + ex * cr - ey * sr, cy + ex * sr + ey * cr];
  }

  function deriv(degVal) {
    const t = rad(degVal);
    const dir = aEnd >= aStart ? 1 : -1;
    const dx = -rx * Math.sin(t) * dir;
    const dy = ry * Math.cos(t) * dir;
    return [dx * cr - dy * sr, dx * sr + dy * cr];
  }

  const headSize = opts.headSize || 0.24;
  const headAngle = opts.headAngle || 24;
  const tip = pt(aEnd);
  const tang = vnorm(deriv(aEnd));
  const tangDeg = deg(Math.atan2(tang[1], tang[0]));

  // Accorcia l'arco di una frazione della punta per non sbordare
  const n = 72;
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const a = lerp(aStart, aEnd, i / n);
    const p = pt(a);
    if (i > n - 12 && vdist(p, tip) < headSize * 0.55) break;
    pts.push(p);
  }
  const basePt = vsub(tip, vmul(tang, headSize * 0.55));
  pts.push(basePt);

  polyline(pts, {
    stroke: opts.stroke,
    width: opts.width || 2.1,
    cap: "round",
    join: "round"
  });

  const leftWing = vadd(tip, polar(headSize, tangDeg + 180 - headAngle));
  const rightWing = vadd(tip, polar(headSize, tangDeg + 180 + headAngle));
  polygon([tip, leftWing, rightWing], {
    fill: opts.stroke,
    stroke: opts.stroke,
    width: 0.4,
    join: "miter"
  });
}

// --- Livello 1-3: Tronchi di trave ---
drawSegment(xLeft1, xRight1);
drawSegment(xLeft2, xRight2);

// --- Livello 4: Sistema di riferimento ---
arrow(xAxis0, 0, xAxisEnd, 0, ST_AXIS);
arrow(xAxis0, 0, xAxis0, yAxisEnd, ST_AXIS);
arrow([xAxis0, 0], vadd([xAxis0, 0], polar(1.12, zAngle)), ST_AXIS);

// --- Livello 5: Caratteristiche della sollecitazione ---
const ST_FORCE = { width: 2.35, headSize: 0.28, headAngle: 23, cap: "round" };

// Componente z (blu)
const tzEnd = vadd(C, polar(2.04, zAngle));
arrow(C, tzEnd, { ...ST_FORCE, stroke: COL_Z });
ellipticArcArrow(-2.03, -0.38, 0.34, 0.45, -5, -86, 78, {
  stroke: COL_Z, width: 2.15, headSize: 0.24, headAngle: 24
});

// Componente y (verde)
arrow(C, [C[0], 1.94], { ...ST_FORCE, stroke: COL_Y });
ellipticArcArrow(C[0], 0.78, 0.36, 0.22, 0, 195, 348, {
  stroke: COL_Y, width: 2.15, headSize: 0.24, headAngle: 24
});

// Componente x (rosso)
arrow(C, [0.22, 0], { ...ST_FORCE, stroke: COL_X });
ellipticArcArrow(-0.31, 0.08, 0.14, 0.62, 0, -138, 170, {
  stroke: COL_X, width: 2.15, headSize: 0.24, headAngle: 24
});

// --- Livello 6: Etichette ---
label("$x$", [4.75, 0.24], { anchor: "center", size: 11.5 });
label("$y$", [-3.82, 2.22], { anchor: "center", size: 11.5 });
label("$z$", [-4.62, -0.82], { anchor: "center", size: 11.5 });

label("$N_x$", [0.24, 0.30], { anchor: "center", size: 11.5, color: COL_X });
label("$M_x$", [-0.14, -0.86], { anchor: "center", size: 11.5, color: COL_X });

label("$T_y$", [-1.58, 1.84], { anchor: "center", size: 11.5, color: COL_Y });
label("$M_y$", [-0.64, 1.04], { anchor: "center", size: 11.5, color: COL_Y });

label("$T_z$", [-2.62, -0.34], { anchor: "center", size: 11.5, color: COL_Z });
label("$M_z$", [-1.85, -1.16], { anchor: "center", size: 11.5, color: COL_Z });
```)
