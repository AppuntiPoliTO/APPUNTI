// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 4.0;
const H_LEFT = L;
const H_RIGHT = L / 2;

const A = [0, 0];
const C = [0, H_LEFT];
const D = [L, H_LEFT];
const B = [L, H_LEFT - H_RIGHT];

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";

const ST_FRAME = { stroke: COL_MAIN, width: 1.2, join: "miter", cap: "round" };
const ST_SUPPORT = { stroke: COL_MAIN, width: 0.6, fill: "white", join: "round" };
const ST_GROUND = { stroke: COL_MAIN, width: 0.6, cap: "round" };
const ST_DIM = { stroke: COL_MAIN, width: 0.6, extension: 0.12, headSize: 0.12 };

const PAD = 0.26;
const LBL_MAIN = { size: 9, color: COL_MAIN };
const LBL_LOAD = { size: 9, color: COL_LOAD };

// --- Helper vincoli ---
function drawGround(cx, yLine, halfW) {
  line(cx - halfW, yLine, cx + halfW, yLine, ST_GROUND);
  const nHatch = 6;
  const xs = linspace(cx - halfW + 0.08, cx + halfW - 0.02, nHatch);
  for (const x of xs) {
    line(x, yLine, x - 0.14, yLine - 0.14, ST_GROUND);
  }
}

function drawPin(pt) {
  const [x, y] = pt;
  const h = 0.34;
  const hw = 0.20;
  polygon([[x, y], [x - hw, y - h], [x + hw, y - h]], ST_SUPPORT);
  drawGround(x, y - h, 0.32);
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
}

// --- Struttura e vincoli ---
polyline([A, C, D, B], ST_FRAME);
drawPin(A);
drawRoller(B);

// --- Carichi ---
const qTop = H_LEFT + 0.60;
const qTip = H_LEFT + 0.04;
const qCount = 13;
for (const x of linspace(0, L, qCount)) {
  arrow(x, qTop, x, qTip, { stroke: COL_LOAD, width: 0.9, headSize: 0.13, headAngle: 24 });
}

const fTail = [L + 1.05, H_LEFT];
const fTip = [L + 0.05, H_LEFT];
arrow(fTail, fTip, { stroke: COL_LOAD, width: 1.0, headSize: 0.18, headAngle: 25 });

// --- Quote ---
dimension(A, C, "", { ...ST_DIM, offset: 0.85, gap: 0.12 });
dimension(A, [L, 0], "", { ...ST_DIM, offset: -0.95, gap: 0.56 });
dimension(D, B, "", { ...ST_DIM, offset: 1.45, gap: 1.15 });

// --- Etichette ---
label("$l$", [-0.85, H_LEFT / 2], { ...LBL_MAIN, anchor: "left", dx: -PAD });
label("$l$", [L / 2, -0.95], { ...LBL_MAIN, anchor: "below", dy: -PAD });
label("$l/2$", [L + 1.45, H_LEFT - H_RIGHT / 2], { ...LBL_MAIN, anchor: "right", dx: PAD });

label("$q$", [L / 2, qTop], { ...LBL_LOAD, anchor: "above", dy: PAD });
label("$F$", [L + 0.58, H_LEFT], { ...LBL_LOAD, anchor: "above", dy: PAD });

label("$A$", A, { ...LBL_MAIN, anchor: "right", dx: PAD, dy: 0.08 });
label("$B$", B, { ...LBL_MAIN, anchor: "left", dx: -PAD, dy: 0.08 });
label("$C$", C, { ...LBL_MAIN, anchor: "below-right", dx: PAD, dy: -PAD });
label("$D$", D, { ...LBL_MAIN, anchor: "below-left", dx: -PAD, dy: -PAD });
```)
