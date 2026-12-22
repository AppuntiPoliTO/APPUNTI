// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 1.65;
const triW = 0.24;
const triH = 0.22;
const pinR = 0.045;
const wheelR = 0.045;
const hatchDepth = 0.09;
const groundW = 0.42;
const xM = 2 * L - 0.24;
const rM = 0.20;

const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_LOAD = { stroke: "#8c3824", width: 1.0, headSize: 0.15, headAngle: 25 };
const ST_SUP = { stroke: "#000000", width: 0.75, fill: "white" };
const ST_GROUND = { stroke: "#000000", width: 0.85 };
const ST_HATCH = { stroke: "#000000", width: 0.50 };
const ST_DIM = {
  offset: -0.75,
  gap: 0.45,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 9 }
};

// --- Helper vincoli ---
function drawGround(cx, y) {
  line(cx - groundW / 2, y, cx + groundW / 2, y, ST_GROUND);
  const n = 5;
  const step = (groundW - 0.08) / (n - 1);
  const xStart = cx - (groundW - 0.08) / 2 + 0.02;
  for (let i = 0; i < n; i++) {
    const x = xStart + i * step;
    line(x, y, x - 0.08, y - hatchDepth, ST_HATCH);
  }
}

function drawRoller(cx, cy) {
  const baseY = cy - triH;
  polygon([[cx, cy], [cx - triW / 2, baseY], [cx + triW / 2, baseY]], ST_SUP);
  circle(cx - triW * 0.26, baseY - wheelR, wheelR, ST_SUP);
  circle(cx + triW * 0.26, baseY - wheelR, wheelR, ST_SUP);
  drawGround(cx, baseY - 2 * wheelR);
  circle(cx, cy, pinR, ST_SUP);
}

function drawHinge(cx, cy) {
  const baseY = cy - triH;
  polygon([[cx, cy], [cx - triW / 2, baseY], [cx + triW / 2, baseY]], ST_SUP);
  drawGround(cx, baseY);
  circle(cx, cy, pinR, ST_SUP);
}

// --- Quote ---
dimension([0, 0], [2 * L, 0], "$2 l$", ST_DIM);
dimension([2 * L, 0], [3 * L, 0], "$l$", ST_DIM);
dimension([3 * L, 0], [4 * L, 0], "$l$", ST_DIM);
dimension([4 * L, 0], [5 * L, 0], "$l$", ST_DIM);
line([2 * L, -0.09], [2 * L, -0.45], { stroke: "#000000", width: 0.55 });
line([4 * L, -0.06], [4 * L, -0.45], { stroke: "#000000", width: 0.55 });

// --- Trave e vincoli ---
line([0, 0], [5 * L, 0], ST_BEAM);
drawRoller(0, 0);
circle(2 * L, 0, pinR, ST_SUP);
drawRoller(3 * L, 0);
drawHinge(5 * L, 0);

// --- Carichi ---
arrow([-0.10, 0], [-0.80, 0], ST_LOAD);
arcArrow(xM, 0, rM, 75, 315, ST_LOAD);
arrow([4 * L, 0.72], [4 * L, 0.04], ST_LOAD);

// --- Etichette ---
label("$A$", [0, 0], { anchor: "above", dy: 0.12, size: 9 });
label("$P$", [2 * L, 0], { anchor: "above", dy: 0.12, size: 9 });
label("$B$", [3 * L, 0], { anchor: "above", dy: 0.12, size: 9 });
label("$C$", [5 * L, 0], { anchor: "above", dy: 0.12, size: 9 });
label("$2 F$", [-0.48, 0], { anchor: "above", dy: 0.12, size: 9, color: "#8c3824" });
label("$M$", [xM - rM * 0.72, -rM * 0.72], { anchor: "below-left", dx: -0.06, dy: -0.05, size: 9, color: "#8c3824" });
label("$F$", [4 * L, 0.44], { anchor: "left", dx: -0.10, size: 9, color: "#8c3824" });
```)
