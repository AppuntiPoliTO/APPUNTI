// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 2.3;
const a = 2.85;
const H = 2 * l;

const A = [0, 0];
const M = [0, l];
const D = [0, H];
const B = [a, H];

const xDimR = a + 1.35;
const yDimB = -0.95;

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";

const ST_FRAME = { stroke: COL_MAIN, width: 1.2, join: "miter", cap: "round" };
const ST_SUPPORT = { stroke: COL_MAIN, width: 0.6, fill: "white", join: "round" };
const ST_GROUND = { stroke: COL_MAIN, width: 0.6, cap: "round" };
const ST_PROJ = { stroke: "#333333", width: 0.5, dash: "dotted" };
const ST_DIM = { stroke: COL_MAIN, width: 0.6, head: "both", headSize: 0.12 };

const PAD = 0.26;
const LBL_MAIN = { size: 9, color: COL_MAIN };
const LBL_LOAD = { size: 9, color: COL_LOAD };

// --- Helper vincoli ---
function drawGround(cx, yLine, halfW) {
  line(cx - halfW, yLine, cx + halfW, yLine, ST_GROUND);
  for (const x of linspace(cx - halfW + 0.08, cx + halfW - 0.02, 6)) {
    line(x, yLine, x - 0.14, yLine - 0.14, ST_GROUND);
  }
}

function drawPin(pt) {
  const [x, y] = pt;
  const h = 0.34;
  const hw = 0.20;
  polygon([[x, y], [x - hw, y - h], [x + hw, y - h]], ST_SUPPORT);
  drawGround(x, y - h, 0.32);
  circle(x, y, 0.055, { fill: COL_MAIN, stroke: null });
}

function drawRoller(pt) {
  const [x, y] = pt;
  const h = 0.34;
  const hw = 0.20;
  const r = 0.06;
  const yBase = y - h;
  const yGround = yBase - 2 * r;
  polygon([[x, y], [x - hw, yBase], [x + hw, yBase]], ST_SUPPORT);
  circle(x - 0.105, yBase - r, r, ST_SUPPORT);
  circle(x + 0.105, yBase - r, r, ST_SUPPORT);
  drawGround(x, yGround, 0.32);
  circle(x, y, 0.055, { fill: COL_MAIN, stroke: null });
}

// --- Linee di proiezione ---
line(0, 0, xDimR + 0.12, 0, ST_PROJ);
line(0, l, xDimR + 0.12, l, ST_PROJ);
line(a, H, xDimR + 0.12, H, ST_PROJ);
line(0, 0, 0, yDimB - 0.12, ST_PROJ);
line(a, H, a, yDimB - 0.12, ST_PROJ);

// --- Struttura e vincoli ---
polyline([A, D, B], ST_FRAME);
drawRoller(A);
drawPin(B);

// --- Carichi ---
const yQTop = H + 0.58;
const yQTip = H + 0.04;
line(0, yQTop, a, yQTop, { stroke: COL_LOAD, width: 0.9, cap: "round" });
for (const x of linspace(0, a, 7)) {
  arrow(x, yQTop, x, yQTip, { stroke: COL_LOAD, width: 0.9, headSize: 0.13, headAngle: 24 });
}

arrow(-1.55, l, -0.06, l, { stroke: COL_LOAD, width: 1.0, headSize: 0.16, headAngle: 25 });
arcArrow(0, H, 0.44, 245, 115, { stroke: COL_LOAD, width: 0.95, headSize: 0.14, headAngle: 25 });

// --- Quote ---
arrow([xDimR, 0], [xDimR, l], ST_DIM);
arrow([xDimR, l], [xDimR, H], ST_DIM);
arrow([0, yDimB], [a, yDimB], ST_DIM);

// --- Etichette ---
label("$A$", A, { ...LBL_MAIN, anchor: "above-left", dx: -PAD, dy: 0.18 });
label("$B$", B, { ...LBL_MAIN, anchor: "above-right", dx: PAD, dy: 0.18 });
label("$D$", D, { ...LBL_MAIN, anchor: "below-right", dx: PAD, dy: -PAD });

label("$P$", [-0.82, l], { ...LBL_LOAD, anchor: "above", dy: 0.25 });
label("$q$", [a / 2, yQTop], { ...LBL_LOAD, anchor: "above", dy: 0.25 });
label("$C$", polar(0.44, 160, D), { ...LBL_LOAD, anchor: "above-left", dx: -0.25, dy: 0.25 });

label("$l$", [xDimR, l / 2], { ...LBL_MAIN, anchor: "right", dx: PAD });
label("$l$", [xDimR, 1.5 * l], { ...LBL_MAIN, anchor: "right", dx: PAD });
label("$a$", [a / 2, yDimB], { ...LBL_MAIN, anchor: "below", dy: -PAD });
```)
