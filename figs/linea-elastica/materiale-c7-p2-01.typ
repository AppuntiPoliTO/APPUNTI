// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.4cm, ```js
// --- Parametri ---
const L = 3.6;
const a = L / 4;
const xGap = 1.4;
const xA1 = 0;
const xB1 = xA1 + L;
const xD1 = xA1 + a;
const xA2 = xB1 + xGap;
const xB2 = xA2 + L;
const xD2 = xA2 + a;

const yAxisTop = 1.65;
const xAxisExt = 0.62;
const yDim = -1.42;

const rPin = 0.055;
const supH = 0.36;
const supHalfW = 0.18;
const rWheel = 0.055;
const groundHalfW = 0.36;
const hatchStep = 0.2;
const hatchLen = 0.16;

const vMax = 0.42;

// --- Stili ---
const C_BLK = "#000000";
const C_LOAD = "#8c3824";
const C_DEF = "#666666";

const HEAD = { headSize: 0.13, headAngle: 22 };
const ST_BEAM = { stroke: C_BLK, width: 1.2 };
const ST_SUP = { stroke: C_BLK, width: 0.85, fill: "white" };
const ST_GROUND = { stroke: C_BLK, width: 0.9 };
const ST_HATCH = { stroke: C_BLK, width: 0.5 };
const ST_AXIS = { stroke: C_BLK, width: 0.55, ...HEAD };
const ST_DIM = { stroke: C_BLK, width: 0.5 };
const ST_LOAD = { stroke: C_LOAD, width: 0.95, ...HEAD };
const ST_DEF = { stroke: C_DEF, width: 0.8, dash: "dashed" };

// --- Helper geometrici ---
function drawGround(cx, yg) {
  line(cx - groundHalfW, yg, cx + groundHalfW, yg, ST_GROUND);
  const d = hatchLen * Math.SQRT1_2;
  for (let x = cx - groundHalfW + 0.08; x <= cx + groundHalfW + 1e-6; x += hatchStep) {
    line(x, yg, x - d, yg - d, ST_HATCH);
  }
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

function drawBaseScheme(xA, xD, xB) {
  // Assi x, y
  arrow([xA, 0], [xA, yAxisTop], ST_AXIS);
  arrow([xB, 0], [xB + xAxisExt, 0], ST_AXIS);

  // Vincoli
  drawHinge(xA);
  drawRoller(xB);

  // Trave
  line(xA, 0, xB, 0, ST_BEAM);

  // Quote L/4 e 3L/4
  const yExtA = -rPin - supH - 0.16;
  const yExtB = -rPin - supH - 2 * rWheel - 0.16;
  line(xA, yExtA, xA, yDim - 0.12, ST_DIM);
  line(xB, yExtB, xB, yDim - 0.12, ST_DIM);
  arrow([xA, yDim], [xD, yDim], { ...ST_DIM, head: "both", ...HEAD });
  arrow([xD, yDim], [xB, yDim], { ...ST_DIM, head: "both", ...HEAD });

  // Etichette comuni
  label("$y$", [xA, yAxisTop - 0.08], { anchor: "right", dx: 0.15, size: 9 });
  label("$x$", [xB + xAxisExt - 0.05, 0], { anchor: "below", dy: -0.15, size: 9 });
  label("$A$", [xA, 0], { anchor: "above-left", dx: -0.15, dy: 0.12, size: 9 });
  label("$B$", [xB, 0], { anchor: "above-right", dx: 0.15, dy: 0.12, size: 9 });
  label("$L/4$", [(xA + xD) / 2, yDim], { anchor: "above", dy: 0.15, size: 9 });
  label("$3 L/4$", [(xD + xB) / 2, yDim], { anchor: "above", dy: 0.15, size: 9 });
}

// Funzione linea elastica per carico concentrato in a = L/4
const alpha = 0.25;
const beta = 0.75;
const xiMax = 1 - Math.sqrt((1 - alpha * alpha) / 3);
function rawDefl(xi) {
  if (xi <= alpha) {
    return beta * xi * (1 - beta * beta - xi * xi);
  }
  const u = 1 - xi;
  return alpha * u * (1 - alpha * alpha - u * u);
}
const rawMax = rawDefl(xiMax);
function deflY(xi) {
  return -vMax * (rawDefl(xi) / rawMax);
}

// --- Schema sinistro: trave caricata ---
drawBaseScheme(xA1, xD1, xB1);
arrow([xD1, 1.25], [xD1, 0.03], ST_LOAD);
label("$P$", [xD1, 0.72], { anchor: "right", dx: 0.16, size: 9, color: C_LOAD });
label("$D$", [xD1, 0], { anchor: "below", dy: -0.16, size: 9 });

// --- Schema destro: linea elastica deformata ---
drawBaseScheme(xA2, xD2, xB2);
parametric(xi => [xA2 + xi * L, deflY(xi)], 0, 1, { samples: 120, ...ST_DEF });

const yDefD = deflY(alpha);
arrow([xD2, 0], [xD2, yDefD], { stroke: C_BLK, width: 0.9, ...HEAD });
label("$v_D$", [xD2, yDefD], { anchor: "below", dx: 0.08, dy: -0.16, size: 9 });
```)
