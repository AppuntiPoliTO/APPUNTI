// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const L = 3.5;
const h = 2.7;

const xA = 0;
const xC = L;
const xE = 2 * L;
const yBase = 0;
const yTop = h;

const rHinge = 0.085;
const hw = 0.21;
const hTri = 0.34;
const gw = 0.36;
const hHatch = 0.14;
const yDimBase = yBase - hTri - hHatch - 0.06;

const xM = xC - 0.16;
const rM = 0.32;

// --- Stili ---
const ST_FRAME = { stroke: "#000000", width: 1.2, join: "miter" };
const ST_SUP = { stroke: "#000000", width: 0.95, fill: "white", join: "round" };
const ST_LINE = { stroke: "#000000", width: 0.95 };
const ST_HATCH = { stroke: "#000000", width: 0.6 };
const ST_MOMENT = { stroke: "#8c3824", width: 1.0, head: "end", headSize: 0.16, headAngle: 26 };
const ST_DIM_BASE = {
  extension: 0.12,
  gap: 0.06,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.6,
  labelOpts: { size: 9, color: "#000000" }
};

// --- Helper vincoli ---
function drawPin(cx, yApex) {
  const yG = yApex - hTri;
  line(cx - gw, yG, cx + gw, yG, ST_LINE);
  const step = 0.10;
  for (let t = -gw + 0.05; t <= gw + hHatch; t += step) {
    const xTop = cx + t;
    const sMin = Math.max(0, xTop - (cx + gw));
    const sMax = Math.min(hHatch, xTop - (cx - gw));
    if (sMax - sMin > 1e-4) {
      line(xTop - sMin, yG - sMin, xTop - sMax, yG - sMax, ST_HATCH);
    }
  }
  polygon([
    [cx, yApex],
    [cx - hw, yG],
    [cx + hw, yG]
  ], ST_SUP);
}

// --- Vincoli alla base ---
drawPin(xA, yBase);
drawPin(xE, yBase);

// --- Portale e cerniera interna C ---
polyline([
  [xA, yBase],
  [xA, yTop],
  [xE, yTop],
  [xE, yBase]
], ST_FRAME);

circle(xC, yTop, rHinge, ST_SUP);

// --- Coppia concentrata oraria M ---
arcArrow(xM, yTop, rM, 300, 65, ST_MOMENT);

// --- Quote ---
dimension([xA, yBase], [xA, yTop], "$h$", { ...ST_DIM_BASE, offset: 0.65 });
dimension([xA, yDimBase], [xC, yDimBase], "$l$", { ...ST_DIM_BASE, offset: -0.45 });
dimension([xC, yDimBase], [xE, yDimBase], "$l$", { ...ST_DIM_BASE, offset: -0.45 });

// --- Etichette ---
label("$A$", [xA, yBase], { anchor: "above-right", dx: 0.26, dy: 0.25, size: 9, color: "#000000" });
label("$E$", [xE, yBase], { anchor: "above-left", dx: -0.26, dy: 0.25, size: 9, color: "#000000" });
label("$B$", [xA, yTop], { anchor: "above-left", dx: -0.25, dy: 0.25, size: 9, color: "#000000" });
label("$D$", [xE, yTop], { anchor: "above-right", dx: 0.25, dy: 0.25, size: 9, color: "#000000" });
label("$C$", [xC, yTop], { anchor: "above-right", dx: 0.26, dy: 0.25, size: 9, color: "#000000" });
label("$M$", [xM - rM * 0.707, yTop + rM * 0.707], { anchor: "above-left", dx: -0.20, dy: 0.20, size: 9, color: "#8c3824" });
```)
