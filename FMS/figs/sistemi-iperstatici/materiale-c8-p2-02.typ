// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 6.4;
const xA = 0.0;
const xB = L;
const xMid = L / 2;

const beamH = 0.08;
const wallTop = 0.88;
const wallBot = 0.72;

const hatchStep = 0.20;
const hatchLen = 0.16;
const hatchDx = hatchLen * Math.SQRT1_2;

const qGap = 0.07;
const qH = 0.72;
const arrowStep = 0.40;

const dpOffset = 0.04;
const dpHalfH = 0.20;
const dpLen = 0.88;
const rPin = 0.065;

const y2 = 0.0;
const y1 = 2.55;

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";

const HEAD_SIZE = 0.13;
const HEAD_ANGLE = 22;

const ST_BEAM = { fill: COL_MAIN, stroke: COL_MAIN, width: 1.0 };
const ST_WALL = { stroke: COL_MAIN, width: 1.0 };
const ST_HATCH = { stroke: COL_MAIN, width: 0.5 };
const ST_LINK = { stroke: COL_MAIN, width: 0.8 };
const ST_PIN = { fill: "white", stroke: COL_MAIN, width: 0.8 };
const ST_EXT = { stroke: COL_MAIN, width: 0.5 };
const ST_DIM = { stroke: COL_MAIN, width: 0.5, head: "both", headSize: HEAD_SIZE, headAngle: HEAD_ANGLE };
const ST_LOAD_LINE = { stroke: COL_LOAD, width: 0.9 };
const ST_LOAD_ARROW = { stroke: COL_LOAD, width: 0.9, head: "end", headSize: HEAD_SIZE, headAngle: HEAD_ANGLE };

// --- Helper geometrici ---
function drawWall(x, yBot, yTop, side) {
  line(x, yBot, x, yTop, ST_WALL);
  const dir = side === "left" ? -1 : 1;
  for (let y = yBot + 0.06; y <= yTop - 0.02; y += hatchStep) {
    line(x, y, x + dir * hatchDx, y + hatchDx, ST_HATCH);
  }
}

function drawDistributedLoad(x0, x1, yBeam) {
  const yBot = yBeam + beamH / 2 + qGap;
  const yTop = yBot + qH;
  line(x0, yTop, x1, yTop, ST_LOAD_LINE);
  const n = Math.round((x1 - x0) / arrowStep) + 1;
  for (let i = 0; i < n; i++) {
    const x = lerp(x0, x1, i / (n - 1));
    arrow([x, yTop], [x, yBot], ST_LOAD_ARROW);
  }
  label("$q$", [(x0 + x1) / 2, yTop], { anchor: "above", dy: 0.16, size: 9, color: COL_LOAD });
}

function drawDoublePendulum(xEnd, yBeam) {
  const xPlate = xEnd + dpOffset;
  const xPinL = xPlate + rPin;
  const xWallR = xPlate + dpLen;
  const xPinR = xWallR - rPin;
  const yTop = yBeam + dpHalfH;
  const yBot = yBeam - dpHalfH;

  line(xEnd, yBeam, xPlate, yBeam, ST_WALL);
  line(xPlate, yBot, xPlate, yTop, ST_WALL);
  line(xPinL, yTop, xPinR, yTop, ST_LINK);
  line(xPinL, yBot, xPinR, yBot, ST_LINK);

  circle(xPinL, yTop, rPin, ST_PIN);
  circle(xPinL, yBot, rPin, ST_PIN);
  circle(xPinR, yTop, rPin, ST_PIN);
  circle(xPinR, yBot, rPin, ST_PIN);

  drawWall(xWallR, yBot - 0.22, yTop + 0.22, "right");
}

// --- Schema superiore: trave doppiamente incastrata ---
drawWall(xA, y1 - wallBot, y1 + wallTop, "left");
drawWall(xB, y1 - wallBot, y1 + wallTop, "right");
rect(xA, y1 - beamH / 2, L, beamH, ST_BEAM);
drawDistributedLoad(xA, xB, y1);

const yDim1 = y1 - 0.42;
arrow([xA, yDim1], [xB, yDim1], ST_DIM);
label("$l$", [xMid, yDim1], { anchor: "below", dy: -0.15, size: 9, color: COL_MAIN });

// --- Schema inferiore: sistema ridotto con doppio pendolo ---
drawWall(xA, y2 - wallBot, y2 + wallTop, "left");
rect(xA, y2 - beamH / 2, L / 2, beamH, ST_BEAM);
drawDistributedLoad(xA, xMid, y2);
drawDoublePendulum(xMid, y2);

const yDim2 = y2 - 0.48;
line(xMid, y2 - beamH / 2 - 0.05, xMid, yDim2 - 0.08, ST_EXT);
arrow([xA, yDim2], [xMid, yDim2], ST_DIM);
label("$l / 2$", [(xA + xMid) / 2, yDim2], { anchor: "below", dy: -0.16, size: 9, color: COL_MAIN });

// --- Condizioni al contorno sul doppio pendolo ---
label("$T_y = 0, thick u = 0, thick psi = 0$", [xMid + 0.25, y2 - 0.78], {
  anchor: "right",
  dx: 0.0,
  size: 9,
  color: COL_MAIN
});
```)
