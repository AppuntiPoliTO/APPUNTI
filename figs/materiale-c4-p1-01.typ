// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_RED = "#8c3824";
const C_GREEN = "#2e6b3e";
const C_BLUE = "#1f4e8c";
const C_FACE_FRONT = "#e6e6e6";
const C_FACE_SEC = "#d0d0d0";
const C_FACE_TOP = "#f2f2f2";

const W_BODY = 1.0;
const W_VEC = 0.9;
const W_AXIS = 0.55;
const HEAD_SIZE = 0.15;
const HEAD_ANGLE = 24;
const LABEL_SIZE = 9;

// Dimensioni tronco di trave (cm)
const L = 5.4;
const H = 1.65;
const B = 0.72;

// --- Proiezione prospettica 3D ---
const CAM = [6.5, 2.0, 9.5];
const TGT = [-1.5, 0.0, 0.0];
const ROLL = rad(24);

function dot3(a, b) {
  return a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
}
function sub3(a, b) {
  return [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
}
function cross3(a, b) {
  return [
    a[1] * b[2] - a[2] * b[1],
    a[2] * b[0] - a[0] * b[2],
    a[0] * b[1] - a[1] * b[0]
  ];
}
function norm3(a) {
  const m = Math.hypot(a[0], a[1], a[2]);
  return [a[0] / m, a[1] / m, a[2] / m];
}

const FWD = norm3(sub3(TGT, CAM));
const RIGHT0 = norm3(cross3(FWD, [0, 1, 0]));
const UP0 = cross3(RIGHT0, FWD);
const ZC0 = dot3(sub3([0, 0, 0], CAM), FWD);
const COS_R = Math.cos(ROLL);
const SIN_R = Math.sin(ROLL);

function projRaw(x, y, z) {
  const p = sub3([x, y, z], CAM);
  const zc = dot3(p, FWD);
  const s = ZC0 / zc;
  const x0 = dot3(p, RIGHT0) * s;
  const y0 = dot3(p, UP0) * s;
  return [x0 * COS_R - y0 * SIN_R, x0 * SIN_R + y0 * COS_R];
}

const O_RAW = projRaw(0, 0, 0);
function P(x, y, z) {
  const q = projRaw(x, y, z);
  return [q[0] - O_RAW[0], q[1] - O_RAW[1]];
}

// --- Helper archi di momento 3D ---
function sampleArc3D(fn, aStart, aEnd, n) {
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const t = aStart + (aEnd - aStart) * (i / n);
    const q = fn(t);
    pts.push(P(q[0], q[1], q[2]));
  }
  return pts;
}

function drawArcWithHead(pts, color) {
  const pEnd = pts[pts.length - 1];
  const pPrev = pts[pts.length - 2];
  const tDir = vnorm(vsub(pEnd, pPrev));
  const pHeadStart = vsub(pEnd, vmul(tDir, HEAD_SIZE));

  // Taglia la coda del tratto dentro la base della punta
  const cutDist = HEAD_SIZE * 0.65;
  let k = pts.length - 1;
  while (k > 1 && vdist(pts[k], pEnd) < cutDist) k--;
  const shaft = pts.slice(0, k + 1);
  shaft.push(vsub(pEnd, vmul(tDir, cutDist)));

  polyline(shaft, { stroke: color, width: W_VEC, cap: "round", join: "round" });
  arrow(pHeadStart, pEnd, {
    stroke: color,
    width: W_VEC,
    headSize: HEAD_SIZE,
    headAngle: HEAD_ANGLE
  });
}

// --- Livello 1: Tronco di trave 3D ---
const h2 = H / 2;
const b2 = B / 2;

const fFront = [
  P(-L, -h2, b2),
  P(0, -h2, b2),
  P(0, h2, b2),
  P(-L, h2, b2)
];
const fTop = [
  P(-L, h2, b2),
  P(0, h2, b2),
  P(0, h2, -b2),
  P(-L, h2, -b2)
];
const fSec = [
  P(0, -h2, b2),
  P(0, -h2, -b2),
  P(0, h2, -b2),
  P(0, h2, b2)
];

polygon(fTop, { fill: C_FACE_TOP, stroke: C_BLACK, width: W_BODY, join: "round" });
polygon(fFront, { fill: C_FACE_FRONT, stroke: C_BLACK, width: W_BODY, join: "round" });
polygon(fSec, { fill: C_FACE_SEC, stroke: C_BLACK, width: W_BODY, join: "round" });

// --- Livello 2: Parti posteriori degli archi di momento ---
const mxFn = (a) => [2.85, 0.38 * Math.cos(rad(a)), 0.38 * Math.sin(rad(a))];
const myFn = (a) => [0.54 * Math.sin(rad(a)), 2.45, 0.54 * Math.cos(rad(a))];
const mzFn = (a) => [0.36 * Math.cos(rad(a)), 0.36 * Math.sin(rad(a)), 1.85];

const myBack = sampleArc3D(myFn, -155, -70, 18);
polyline(myBack, { stroke: C_GREEN, width: W_VEC, cap: "round", join: "round" });

// --- Livello 3: Terna locale x, y, z ---
const O = P(0, 0, 0);
const X_TIP = P(4.15, 0, 0);
const Y_TIP = P(0, 3.15, 0);
const Z_TIP = P(0, 0, 2.75);

arrow(O, X_TIP, { stroke: C_BLACK, width: W_AXIS, headSize: HEAD_SIZE, headAngle: HEAD_ANGLE });
arrow(O, Y_TIP, { stroke: C_BLACK, width: W_AXIS, headSize: HEAD_SIZE, headAngle: HEAD_ANGLE });
arrow(O, Z_TIP, { stroke: C_BLACK, width: W_AXIS, headSize: HEAD_SIZE, headAngle: HEAD_ANGLE });

// --- Livello 4: Vettori forza Nx, Ty, Tz ---
const NX_TIP = P(1.55, 0, 0);
const TY_TIP = P(0, 1.55, 0);
const TZ_TIP = P(0, 0, 1.15);

arrow(O, NX_TIP, { stroke: C_RED, width: W_VEC, headSize: HEAD_SIZE, headAngle: HEAD_ANGLE });
arrow(O, TY_TIP, { stroke: C_GREEN, width: W_VEC, headSize: HEAD_SIZE, headAngle: HEAD_ANGLE });
arrow(O, TZ_TIP, { stroke: C_BLUE, width: W_VEC, headSize: HEAD_SIZE, headAngle: HEAD_ANGLE });

// --- Livello 5: Parti anteriori degli archi di momento Mx, My, Mz ---
const mxPts = sampleArc3D(mxFn, 35, -195, 36);
const myFront = sampleArc3D(myFn, -70, 110, 32);
const mzPts = sampleArc3D(mzFn, -105, 135, 36);

drawArcWithHead(mxPts, C_RED);
drawArcWithHead(myFront, C_GREEN);
drawArcWithHead(mzPts, C_BLUE);

// --- Livello 6: Etichette ---
label("$x$", X_TIP, { anchor: "below", dy: -0.15, size: LABEL_SIZE, color: C_BLACK });
label("$y$", Y_TIP, { anchor: "left", dx: -0.16, size: LABEL_SIZE, color: C_BLACK });
label("$z$", Z_TIP, { anchor: "left", dx: -0.16, size: LABEL_SIZE, color: C_BLACK });

label("$N_x$", P(1.15, -0.18, 0), { anchor: "below-right", dx: 0.04, dy: -0.14, size: LABEL_SIZE, color: C_RED });
label("$M_x$", P(2.95, -0.15, -0.45), { anchor: "right", dx: 0.16, size: LABEL_SIZE, color: C_RED });

label("$T_y$", P(0, 1.18, 0), { anchor: "right", dx: 0.18, size: LABEL_SIZE, color: C_GREEN });
label("$M_y$", P(0.50, 2.25, 0), { anchor: "below-right", dx: 0.12, dy: -0.06, size: LABEL_SIZE, color: C_GREEN });

label("$T_z$", P(0, -0.34, 0.92), { anchor: "below-right", dx: 0.06, dy: -0.08, size: LABEL_SIZE, color: C_BLUE });
label("$M_z$", P(-0.30, 0.42, 1.85), { anchor: "above-left", dx: -0.08, dy: 0.10, size: LABEL_SIZE, color: C_BLUE });
```)
