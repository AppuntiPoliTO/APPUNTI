// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 1.75;
const H = L;

const COL_INK = "#000000";
const COL_LOAD = "#8c3824";

const ST_BODY = { stroke: COL_INK, width: 1.0 };
const ST_THIN = { stroke: COL_INK, width: 0.5 };
const ST_AXIS = { stroke: COL_INK, width: 0.9, headSize: 0.13, headAngle: 22 };
const ST_LOAD = { stroke: COL_LOAD, width: 0.9, headSize: 0.13, headAngle: 22 };

const rPin = 0.055;
const rHingeInt = 0.07;
const triH = 0.28;
const triHalfW = 0.18;
const rRoll = 0.06;
const groundHalfW = 0.34;

const qTopH = 0.62;
const qSideW = 0.55;

const ox = -1.45;
const oy = 0.0;
const axLen = 0.55;

// --- Helper vincoli e terreno ---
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

function drawHingeSupport(cx, cy) {
  const yBase = cy - triH;
  polygon([
    [cx, cy],
    [cx - triHalfW, yBase],
    [cx + triHalfW, yBase]
  ], { stroke: COL_INK, width: 1.0, fill: "white" });
  groundLine(cx, yBase);
}

function drawRollerSupport(cx, cy) {
  const yBase = cy - triH;
  const yRoll = yBase - rRoll;
  const yGround = yBase - 2 * rRoll;
  polygon([
    [cx, cy],
    [cx - triHalfW, yBase],
    [cx + triHalfW, yBase]
  ], { stroke: COL_INK, width: 1.0, fill: "white" });
  circle(cx - 0.095, yRoll, rRoll, { stroke: COL_INK, width: 1.0, fill: "white" });
  circle(cx + 0.095, yRoll, rRoll, { stroke: COL_INK, width: 1.0, fill: "white" });
  groundLine(cx, yGround);
}

// --- Vincoli esterni ---
drawHingeSupport(0, 0);
drawRollerSupport(L, H);
drawRollerSupport(4 * L, 0);

// --- Portale A-F-B-C-D-E ---
polyline([
  [0, 0],
  [0, H],
  [4 * L, H],
  [4 * L, 0]
], { stroke: COL_INK, width: 1.2, join: "miter" });

// Perni vincoli esterni e cerniera interna C
circle(0, 0, rPin, { stroke: COL_INK, width: 0.9, fill: "white" });
circle(L, H, rPin, { stroke: COL_INK, width: 0.9, fill: "white" });
circle(4 * L, 0, rPin, { stroke: COL_INK, width: 0.9, fill: "white" });
circle(2 * L, H, rHingeInt, { stroke: COL_INK, width: 0.9, fill: "white" });

// --- Carico distribuito q su BD ---
const yLoadTop = H + qTopH;
line(L, yLoadTop, 4 * L, yLoadTop, { stroke: COL_LOAD, width: 0.7 });
for (const x of linspace(L, 4 * L, 13)) {
  arrow(x, yLoadTop, x, H + 0.05, ST_LOAD);
}

// --- Carico distribuito q su DE ---
const xLoadLeft = 4 * L - qSideW;
const yLoadMin = 0.12;
const yLoadMax = H - 0.12;
line(xLoadLeft, yLoadMin, xLoadLeft, yLoadMax, { stroke: COL_LOAD, width: 0.7 });
for (const y of linspace(yLoadMin, yLoadMax, 6)) {
  arrow(xLoadLeft, y, 4 * L - 0.05, y, ST_LOAD);
}

// --- Sistema di riferimento x, y ---
arrow(ox, oy, ox + axLen, oy, ST_AXIS);
arrow(ox, oy, ox, oy + axLen, ST_AXIS);

// --- Quote ---
const dimOpts = {
  extension: 0.12,
  gap: 0.06,
  headSize: 0.13,
  stroke: COL_INK,
  width: 0.5,
  labelOpts: { size: 9, color: COL_INK }
};

// Quota verticale L
dimension([0, 0], [0, H], "$L$", { ...dimOpts, offset: 0.55, gap: 0.15 });

// Quote orizzontali L, L, 2L
const yDimRef = -1.05;
const hDimOpts = { ...dimOpts, offset: -0.38 };
dimension([0, yDimRef], [L, yDimRef], "$L$", hDimOpts);
dimension([L, yDimRef], [2 * L, yDimRef], "$L$", hDimOpts);
dimension([2 * L, yDimRef], [4 * L, yDimRef], "$2L$", hDimOpts);

// --- Etichette ---
const yGroundRoller = -triH - 2 * rRoll;

label("$A$", [0, -triH - 0.14], { anchor: "below", dy: -0.15, size: 9, color: COL_INK });
label("$F$", [0, H], { anchor: "above", dy: 0.18, size: 9, color: COL_INK });
label("$B$", [L, H + yGroundRoller - 0.14], { anchor: "below", dy: -0.15, size: 9, color: COL_INK });
label("$C$", [2 * L, H], { anchor: "below", dy: -0.18, size: 9, color: COL_INK });
label("cerniera interna", [2 * L, H - 0.52], { anchor: "below", dy: -0.05, size: 8, color: COL_INK });
label("$D$", [4 * L, H], { anchor: "right", dx: 0.18, size: 9, color: COL_INK });
label("$E$", [4 * L, yGroundRoller - 0.14], { anchor: "below", dy: -0.15, size: 9, color: COL_INK });

label("$q$", [L, H + qTopH / 2], { anchor: "left", dx: -0.20, size: 9, color: COL_LOAD });
label("$q$", [xLoadLeft, H / 2], { anchor: "left", dx: -0.20, size: 9, color: COL_LOAD });

label("$y$", [ox, oy + axLen - 0.08], { anchor: "right", dx: 0.15, size: 9, color: COL_INK });
label("$x$", [ox + axLen - 0.08, oy], { anchor: "below", dy: -0.15, size: 9, color: COL_INK });
```)
