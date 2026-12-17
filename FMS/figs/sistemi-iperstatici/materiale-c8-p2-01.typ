// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 6.0;
const xA = 0.0;
const xB = L;
const xMid = L / 2;

const beamH = 0.07;
const rPin = 0.08;
const triH = 0.50;
const triHalfW = 0.28;
const rRoll = 0.085;
const groundHalf = 0.42;

const hatchStep = 0.20;
const hatchLen = 0.16;
const hatchDx = hatchLen * Math.SQRT1_2;

const qGap = 0.07;
const qH = 0.72;
const nLoadArrows = 13;

const rM = 0.62;
const mStartDeg = -108;
const mEndDeg = 108;

const y3 = 0.0;
const yPlus2 = 1.15;
const y2 = 2.60;
const yPlus1 = 3.75;
const y1 = 5.20;

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";
const COL_REAC = "#1f4e8c";

const HEAD_SIZE = 0.13;
const HEAD_ANGLE = 22;

const ST_BEAM = { fill: COL_MAIN, stroke: COL_MAIN, width: 1.0 };
const ST_SUPPORT = { fill: "white", stroke: COL_MAIN, width: 0.85, join: "round" };
const ST_GROUND = { stroke: COL_MAIN, width: 0.9 };
const ST_HATCH = { stroke: COL_MAIN, width: 0.5 };
const ST_DIM = { stroke: COL_MAIN, width: 0.5, head: "both", headSize: HEAD_SIZE, headAngle: HEAD_ANGLE };
const ST_LOAD_LINE = { stroke: COL_LOAD, width: 0.9 };
const ST_LOAD_ARROW = { stroke: COL_LOAD, width: 0.9, head: "end", headSize: HEAD_SIZE, headAngle: HEAD_ANGLE };
const ST_REAC_ARROW = { stroke: COL_REAC, width: 0.95, head: "end", headSize: HEAD_SIZE, headAngle: HEAD_ANGLE };

// --- Helper geometrici ---
function drawGround(cx, yG) {
  line(cx - groundHalf, yG, cx + groundHalf, yG, ST_GROUND);
  for (let x = cx - groundHalf + 0.08; x <= cx + groundHalf + 1e-6; x += hatchStep) {
    line(x, yG, x - hatchDx, yG - hatchDx, ST_HATCH);
  }
}

function drawHinge(x, yBeam) {
  const yPin = yBeam - beamH / 2 - rPin;
  const yBase = yPin - triH;
  polygon([
    [x, yPin],
    [x - triHalfW, yBase],
    [x + triHalfW, yBase]
  ], ST_SUPPORT);
  circle(x, yPin, rPin, ST_SUPPORT);
  drawGround(x, yBase);
  return yPin;
}

function drawRoller(x, yBeam) {
  const yPin = yBeam - beamH / 2 - rPin;
  const yBase = yPin - triH;
  const yRoll = yBase - rRoll;
  const yGround = yBase - 2 * rRoll;
  polygon([
    [x, yPin],
    [x - triHalfW, yBase],
    [x + triHalfW, yBase]
  ], ST_SUPPORT);
  circle(x, yPin, rPin, ST_SUPPORT);
  circle(x - 0.15, yRoll, rRoll, ST_SUPPORT);
  circle(x + 0.15, yRoll, rRoll, ST_SUPPORT);
  drawGround(x, yGround);
  return yPin;
}

function drawBeamScheme(yBeam) {
  const yPin = drawHinge(xA, yBeam);
  drawRoller(xB, yBeam);
  rect(xA, yBeam - beamH / 2, L, beamH, ST_BEAM);

  const yDim = yPin - triH * 0.48;
  arrow([xA, yDim], [xB, yDim], ST_DIM);
  label("$l$", [xMid, yDim], { anchor: "below", dy: -0.15, size: 9, color: COL_MAIN });
}

// --- Schema superiore: carico distribuito q ---
drawBeamScheme(y1);
const yLoadBot = y1 + beamH / 2 + qGap;
const yLoadTop = yLoadBot + qH;
line(xA, yLoadTop, xB, yLoadTop, ST_LOAD_LINE);
for (let i = 0; i < nLoadArrows; i++) {
  const x = lerp(xA, xB, i / (nLoadArrows - 1));
  arrow([x, yLoadTop], [x, yLoadBot], ST_LOAD_ARROW);
}
label("$q$", [xMid, yLoadTop], { anchor: "above", dy: 0.16, size: 9, color: COL_LOAD });
label("$A$", [xA - 0.18, y1], { anchor: "left", dx: -0.04, size: 9, color: COL_MAIN });
label("$B$", [xB + 0.18, y1], { anchor: "right", dx: 0.04, size: 9, color: COL_MAIN });

// --- Segno + superiore ---
label("$+$", [xMid, yPlus1], { anchor: "center", size: 11, color: COL_MAIN });

// --- Schema centrale: momento antiorario M_A ---
drawBeamScheme(y2);
arcArrow(xA, y2, rM, mStartDeg, mEndDeg, ST_REAC_ARROW);
label("$M_A$", [xA + rM, y2 + 0.44], { anchor: "right", dx: 0.16, size: 9, color: COL_REAC });

// --- Segno + inferiore ---
label("$+$", [xMid, yPlus2], { anchor: "center", size: 11, color: COL_MAIN });

// --- Schema inferiore: momento antiorario M_B ---
drawBeamScheme(y3);
arcArrow(xB, y3, rM, mStartDeg, mEndDeg, ST_REAC_ARROW);
label("$M_B$", [xB + rM, y3 - 0.44], { anchor: "right", dx: 0.16, size: 9, color: COL_REAC });
```)
