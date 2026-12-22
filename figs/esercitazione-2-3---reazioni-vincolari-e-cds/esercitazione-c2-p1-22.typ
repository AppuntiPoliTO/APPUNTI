// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const a = 1.55;
const b = 2.60;

const xA = 0.00;
const xF1 = xA + 2 * a;
const xB = xF1 + 2 * a;
const xC = xB + a;
const xF2 = xC + b;
const xD = xF2 + b;

const hTri = 0.36;
const wTri = 0.22;
const rWheel = 0.075;
const rHinge = 0.085;
const yNodeLabel = 0.48;
const yForceTop = 1.35;
const yDimBase = -0.88;

const COLOR_MAIN = "#000000";
const COLOR_FORCE = "#8c3824";

const ST_BEAM = { stroke: COLOR_MAIN, width: 1.2, cap: "butt" };
const ST_SUPPORT = { stroke: COLOR_MAIN, width: 0.6, fill: "white" };
const ST_GROUND = { stroke: COLOR_MAIN, width: 0.6 };
const ST_FORCE = { stroke: COLOR_FORCE, width: 1.0, headSize: 0.20, headAngle: 25 };
const ST_DIM = {
  offset: -0.55,
  extension: 0.16,
  gap: 0.04,
  headSize: 0.13,
  stroke: COLOR_MAIN,
  width: 0.6,
  labelOpts: { anchor: "above", dy: 0.08, size: 9, color: COLOR_MAIN }
};

// --- Helper vincoli ---
function drawGround(cx, yLine, halfSpan) {
  line([cx - halfSpan, yLine], [cx + halfSpan, yLine], ST_GROUND);
  const step = 0.13;
  const depth = 0.13;
  for (let x = cx - halfSpan + 0.08; x <= cx + halfSpan - 0.02; x += step) {
    line([x, yLine], [x - depth, yLine - depth], ST_GROUND);
  }
}

function drawPinSupport(cx) {
  polygon([[cx, 0], [cx - wTri, -hTri], [cx + wTri, -hTri]], ST_SUPPORT);
  drawGround(cx, -hTri, 0.40);
}

function drawRollerSupport(cx) {
  polygon([[cx, 0], [cx - wTri, -hTri], [cx + wTri, -hTri]], ST_SUPPORT);
  const yWheel = -hTri - rWheel;
  circle(cx - 0.12, yWheel, rWheel, ST_SUPPORT);
  circle(cx + 0.12, yWheel, rWheel, ST_SUPPORT);
  drawGround(cx, -hTri - 2 * rWheel, 0.40);
}

// --- Vincoli e trave ---
drawRollerSupport(xA);
drawPinSupport(xC);
drawRollerSupport(xD);

line([xA, 0], [xD, 0], ST_BEAM);
circle(xB, 0, rHinge, { fill: "white", stroke: COLOR_MAIN, width: 0.85 });

// --- Forze esterne ---
arrow([xF1, yForceTop], [xF1, 0], ST_FORCE);
arrow([xF2, yForceTop], [xF2, 0], ST_FORCE);

// --- Quote ---
dimension([xA, yDimBase], [xF1, yDimBase], "$2a$", ST_DIM);
dimension([xF1, yDimBase], [xB, yDimBase], "$2a$", ST_DIM);
dimension([xB, yDimBase], [xC, yDimBase], "$a$", ST_DIM);
dimension([xC, yDimBase], [xF2, yDimBase], "$b$", ST_DIM);
dimension([xF2, yDimBase], [xD, yDimBase], "$b$", ST_DIM);

// --- Etichette ---
label("$A$", [xA, yNodeLabel], { anchor: "above", size: 9, color: COLOR_MAIN });
label("$B$", [xB, yNodeLabel], { anchor: "above", size: 9, color: COLOR_MAIN });
label("$C$", [xC, yNodeLabel], { anchor: "above", size: 9, color: COLOR_MAIN });
label("$D$", [xD, yNodeLabel], { anchor: "above", size: 9, color: COLOR_MAIN });

label("$F$", [xF1, 0.92], { anchor: "right", dx: 0.14, size: 9, color: COLOR_FORCE });
label("$F$", [xF2, 0.92], { anchor: "right", dx: 0.14, size: 9, color: COLOR_FORCE });
```)
