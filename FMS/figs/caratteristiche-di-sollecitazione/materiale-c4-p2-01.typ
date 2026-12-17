// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const a = 2.0;
const L = 3 * a;

const COL_INK = "#000000";
const COL_LOAD = "#8c3824";

const ST_BODY = { stroke: COL_INK, width: 1.0 };
const ST_THIN = { stroke: COL_INK, width: 0.5 };
const ST_AXIS = { stroke: COL_INK, width: 0.9, headSize: 0.14, headAngle: 22 };
const ST_LOAD = { stroke: COL_LOAD, width: 0.9, headSize: 0.14, headAngle: 22 };

const rPin = 0.055;
const triH = 0.34;
const triHalfW = 0.21;
const rRoll = 0.07;
const groundHalfW = 0.36;

const ox = -1.25;
const oy = 0.0;
const axLen = 0.70;

const fVertLen = 1.15;
const fHorizLen = 1.35;

// --- Helper terreno con tratteggio a 45° ---
function groundLine(cx, y) {
  line(cx - groundHalfW, y, cx + groundHalfW, y, ST_BODY);
  const step = 0.20;
  const hLen = 0.16;
  const dx = hLen * Math.SQRT1_2;
  const dy = hLen * Math.SQRT1_2;
  for (let x = cx - 0.30; x <= cx + 0.301; x += step) {
    line(x, y, x - dx, y - dy, ST_THIN);
  }
}

// --- Vincoli ---
// Carrello in A
const yTriBaseA = -triH;
const yRollCenterA = yTriBaseA - rRoll;
const yGroundA = yTriBaseA - 2 * rRoll;

polygon([
  [0, 0],
  [-triHalfW, yTriBaseA],
  [triHalfW, yTriBaseA]
], { stroke: COL_INK, width: 1.0, fill: "white" });

circle(-0.11, yRollCenterA, rRoll, { stroke: COL_INK, width: 1.0, fill: "white" });
circle(0.11, yRollCenterA, rRoll, { stroke: COL_INK, width: 1.0, fill: "white" });
groundLine(0, yGroundA);

// Cerniera in B
const xB = 2 * a;
const yGroundB = -triH;

polygon([
  [xB, 0],
  [xB - triHalfW, yGroundB],
  [xB + triHalfW, yGroundB]
], { stroke: COL_INK, width: 1.0, fill: "white" });

groundLine(xB, yGroundB);

// --- Trave ---
line(0, 0, L, 0, { stroke: COL_INK, width: 1.2, cap: "butt" });

// Perni di cerniera in A e B
circle(0, 0, rPin, { stroke: COL_INK, width: 0.9, fill: "white" });
circle(xB, 0, rPin, { stroke: COL_INK, width: 0.9, fill: "white" });

// --- Sistema di riferimento x, y ---
arrow(ox, oy, ox + axLen, oy, ST_AXIS);
arrow(ox, oy, ox, oy + axLen, ST_AXIS);

// --- Carichi applicati ---
arrow(a, fVertLen, a, 0.04, ST_LOAD);
arrow(L, fVertLen, L, 0.04, ST_LOAD);
arrow(L + 0.06, 0, L + fHorizLen, 0, ST_LOAD);

// --- Quote ---
const yDimRef = yGroundA - 0.22;
const dimOpts = {
  offset: -0.42,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.14,
  stroke: COL_INK,
  width: 0.5,
  labelOpts: { size: 9, color: COL_INK }
};

dimension([0, yDimRef], [a, yDimRef], "$a$", dimOpts);
dimension([a, yDimRef], [2 * a, yDimRef], "$a$", dimOpts);
dimension([2 * a, yDimRef], [3 * a, yDimRef], "$a$", dimOpts);

// --- Etichette ---
label("$A$", [0, 0], { anchor: "above", dy: 0.18, size: 9, color: COL_INK });
label("$B$", [xB, 0], { anchor: "above", dy: 0.18, size: 9, color: COL_INK });

label("$y$", [ox, oy + axLen - 0.10], { anchor: "right", dx: 0.15, size: 9, color: COL_INK });
label("$x$", [ox + axLen - 0.10, oy], { anchor: "below", dy: -0.15, size: 9, color: COL_INK });

label("$F_1$", [a, 0.62], { anchor: "left", dx: -0.18, size: 9, color: COL_LOAD });
label("$F_2$", [L, 0.62], { anchor: "left", dx: -0.18, size: 9, color: COL_LOAD });
label("$F_3$", [L + 0.72, 0], { anchor: "below", dy: -0.18, size: 9, color: COL_LOAD });
```)
