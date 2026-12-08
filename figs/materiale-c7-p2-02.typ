// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.4cm, ```js
// --- Parametri ---
const a = 2.2;
const xA = 0;
const xM = a;
const xB = 2 * a;
const xC = 3 * a;

const yDim = -1.05;
const fVertLen = 1.12;
const fHorizLen = 1.42;

const rPin = 0.055;
const supH = 0.36;
const supHalfW = 0.18;
const rWheel = 0.055;
const groundHalfW = 0.38;
const hatchStep = 0.2;
const hatchLen = 0.16;

// --- Stili ---
const C_BLK = "#000000";
const C_LOAD = "#8c3824";

const HEAD = { headSize: 0.13, headAngle: 22 };
const ST_BEAM = { stroke: C_BLK, width: 1.2 };
const ST_SUP = { stroke: C_BLK, width: 0.85, fill: "white" };
const ST_GROUND = { stroke: C_BLK, width: 0.9 };
const ST_HATCH = { stroke: C_BLK, width: 0.5 };
const ST_DIM = { stroke: C_BLK, width: 0.5 };
const ST_LOAD = { stroke: C_LOAD, width: 0.95, ...HEAD };

// --- Helper geometrici ---
function drawGround(cx, yg) {
  line(cx - groundHalfW, yg, cx + groundHalfW, yg, ST_GROUND);
  const d = hatchLen * Math.SQRT1_2;
  for (let x = cx - groundHalfW + 0.08; x <= cx + groundHalfW + 1e-6; x += hatchStep) {
    line(x, yg, x - d, yg - d, ST_HATCH);
  }
}

function drawRoller(x) {
  const yPin = -rPin;
  const yBase = yPin - supH;
  const yWheel = yBase - rWheel;
  const yGnd = yBase - 2 * rWheel;
  polygon([
    [x, yPin],
    [x - supHalfW, yBase],
    [x + supHalfW, yBase]
  ], ST_SUP);
  circle(x - supHalfW * 0.55, yWheel, rWheel, ST_SUP);
  circle(x + supHalfW * 0.55, yWheel, rWheel, ST_SUP);
  drawGround(x, yGnd);
  circle(x, yPin, rPin, ST_SUP);
}

function drawHinge(x) {
  const yPin = -rPin;
  const yBase = yPin - supH;
  polygon([
    [x, yPin],
    [x - supHalfW, yBase],
    [x + supHalfW, yBase]
  ], ST_SUP);
  drawGround(x, yBase);
  circle(x, yPin, rPin, ST_SUP);
}

// --- Vincoli e trave ---
drawRoller(xA);
drawHinge(xB);
line(xA, 0, xC, 0, ST_BEAM);

// --- Carichi ---
arrow([xM, fVertLen], [xM, 0.04], ST_LOAD);
arrow([xC, fVertLen], [xC, 0.04], ST_LOAD);
arrow([xC + 0.04, 0], [xC + fHorizLen, 0], ST_LOAD);

// --- Quote ---
const yExtEnd = yDim - 0.14;
line(xA, -0.72, xA, yExtEnd, ST_DIM);
line(xM, -0.82, xM, yExtEnd, ST_DIM);
line(xB, -0.62, xB, yExtEnd, ST_DIM);
line(xC, -0.68, xC, yExtEnd, ST_DIM);

arrow([xA, yDim], [xM, yDim], { ...ST_DIM, head: "both", ...HEAD });
arrow([xM, yDim], [xB, yDim], { ...ST_DIM, head: "both", ...HEAD });
arrow([xB, yDim], [xC, yDim], { ...ST_DIM, head: "both", ...HEAD });

// --- Etichette ---
label("$A$", [xA, 0], { anchor: "above", dx: 0.08, dy: 0.18, size: 9 });
label("$B$", [xB, 0], { anchor: "above", dx: 0.08, dy: 0.18, size: 9 });
label("$C$", [xC, 0], { anchor: "below", dy: -0.18, size: 9 });

label("$F_1$", [xM, 0.65], { anchor: "left", dx: -0.16, size: 9, color: C_LOAD });
label("$F_2$", [xC, 0.65], { anchor: "left", dx: -0.16, size: 9, color: C_LOAD });
label("$F_3$", [xC + 0.78, 0], { anchor: "below", dy: -0.18, size: 9, color: C_LOAD });

label("$a$", [(xA + xM) / 2, yDim], { anchor: "above", dy: 0.15, size: 9 });
label("$a$", [(xM + xB) / 2, yDim], { anchor: "above", dy: 0.15, size: 9 });
label("$a$", [(xB + xC) / 2, yDim], { anchor: "above", dy: 0.15, size: 9 });
```)
