// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const L = 2.8;
const xA = 0;
const xD = L;
const xB = 2 * L;
const xC = 3 * L;

const yBeam = 0;
const rHinge = 0.085;
const hw = 0.26;
const hTri = 0.42;
const rWheel = 0.08;
const gw = 0.40;
const hHatch = 0.16;

const yGroundPin = yBeam - hTri;
const yGroundRoller = yBeam - hTri - 2 * rWheel;
const yDimBase = yGroundRoller - hHatch - 0.06;

const yLoadTop = 0.86;
const yLoadBot = 0.18;
const nLoadIntervals = 18;

// --- Stili ---
const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_SUP = { stroke: "#000000", width: 0.95, fill: "white", join: "round" };
const ST_LINE = { stroke: "#000000", width: 0.95 };
const ST_HATCH = { stroke: "#000000", width: 0.6 };
const ST_LOAD = { stroke: "#8c3824", width: 0.9, head: "end", headSize: 0.16, headAngle: 26 };
const ST_DIM = {
  offset: -0.50,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.6,
  labelOpts: { size: 9, color: "#000000" }
};

// --- Helper vincoli ---
function drawGround(cx, yG) {
  line(cx - gw, yG, cx + gw, yG, ST_LINE);
  const step = 0.11;
  for (let t = -gw + 0.05; t <= gw + hHatch; t += step) {
    const xTop = cx + t;
    const sMin = Math.max(0, xTop - (cx + gw));
    const sMax = Math.min(hHatch, xTop - (cx - gw));
    if (sMax - sMin > 1e-4) {
      line(xTop - sMin, yG - sMin, xTop - sMax, yG - sMax, ST_HATCH);
    }
  }
}

function drawSupportTri(cx, yTop) {
  polygon([
    [cx, yTop],
    [cx - hw, yTop - hTri],
    [cx + hw, yTop - hTri]
  ], ST_SUP);
}

function drawRoller(cx, yTop) {
  drawGround(cx, yTop - hTri - 2 * rWheel);
  drawSupportTri(cx, yTop);
  const dxWheel = 0.135;
  const yWheel = yTop - hTri - rWheel;
  circle(cx - dxWheel, yWheel, rWheel, ST_SUP);
  circle(cx + dxWheel, yWheel, rWheel, ST_SUP);
}

function drawPin(cx, yTop) {
  drawGround(cx, yTop - hTri);
  drawSupportTri(cx, yTop);
}

// --- Vincoli ---
drawRoller(xA, yBeam);
drawPin(xB, yBeam);
drawRoller(xC, yBeam);

// --- Trave e cerniere ---
line(xA, yBeam, xC, yBeam, ST_BEAM);

for (const x of [xA, xD, xB, xC]) {
  circle(x, yBeam, rHinge, ST_SUP);
}

// --- Carico distribuito q ---
for (let i = 0; i <= nLoadIntervals; i++) {
  const x = xA + (xC - xA) * (i / nLoadIntervals);
  arrow(x, yLoadTop, x, yLoadBot, ST_LOAD);
}

// --- Quote ---
dimension([xA, yDimBase], [xD, yDimBase], "$l$", ST_DIM);
dimension([xD, yDimBase], [xB, yDimBase], "$l$", ST_DIM);
dimension([xB, yDimBase], [xC, yDimBase], "$l$", ST_DIM);

// --- Etichette ---
label("$q$", [xC / 2, yLoadTop], { anchor: "above", dy: 0.25, size: 9, color: "#8c3824" });
label("$A$", [xA + hw, yBeam - 0.28], { anchor: "right", dx: 0.18, size: 9, color: "#000000" });
label("$D$", [xD, yBeam], { anchor: "below", dy: -0.34, size: 9, color: "#000000" });
label("$B$", [xB + hw, yBeam - 0.28], { anchor: "right", dx: 0.18, size: 9, color: "#000000" });
label("$C$", [xC, yBeam], { anchor: "above-right", dx: 0.26, dy: 0.08, size: 9, color: "#000000" });
```)
