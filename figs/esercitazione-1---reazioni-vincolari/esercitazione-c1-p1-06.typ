// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 3.9;
const qH = 0.50;
const nQ = 13;
const triW = 0.26;
const triH = 0.24;
const pinR = 0.045;
const wheelR = 0.05;
const hatchDepth = 0.10;
const yDimBottom = -triH - hatchDepth;

const ST_FRAME = { stroke: "#000000", width: 1.2, join: "miter" };
const ST_LOAD = { stroke: "#8c3824", width: 0.9, headSize: 0.14, headAngle: 25 };
const ST_SUP = { stroke: "#000000", width: 0.75, fill: "white" };
const ST_GROUND = { stroke: "#000000", width: 0.85 };
const ST_HATCH = { stroke: "#000000", width: 0.55 };

// --- Helper vincoli ---
function drawGround(cx, y, w) {
  line(cx - w / 2, y, cx + w / 2, y, ST_GROUND);
  const n = 5;
  const step = (w - 0.10) / (n - 1);
  const xStart = cx - (w - 0.10) / 2 + 0.02;
  for (let i = 0; i < n; i++) {
    const x = xStart + i * step;
    line(x, y, x - 0.09, y - hatchDepth, ST_HATCH);
  }
}

function drawHinge(p) {
  const [cx, cy] = p;
  polygon([[cx, cy], [cx - triW / 2, cy - triH], [cx + triW / 2, cy - triH]], ST_SUP);
  drawGround(cx, cy - triH, 0.46);
  circle(cx, cy, pinR, ST_SUP);
}

function drawRoller(p) {
  const [cx, cy] = p;
  const baseY = cy - triH;
  polygon([[cx, cy], [cx - triW / 2, baseY], [cx + triW / 2, baseY]], ST_SUP);
  circle(cx - triW * 0.26, baseY - wheelR, wheelR, ST_SUP);
  circle(cx + triW * 0.26, baseY - wheelR, wheelR, ST_SUP);
  drawGround(cx, baseY - 2 * wheelR, 0.46);
  circle(cx, cy, pinR, ST_SUP);
}

// --- Quote ---
dimension([0, 0], [0, L], "$l$", {
  offset: 0.6,
  gap: 0.18,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

dimension([0, yDimBottom], [L, yDimBottom], "$l$", {
  offset: -0.6,
  gap: 0.06,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

dimension([L, L], [L, L / 2], "$l/2$", {
  offset: 0.6,
  gap: 0.14,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

// --- Portale e vincoli ---
polyline([[0, 0], [0, L], [L, L], [L, L / 2]], ST_FRAME);
drawHinge([0, 0]);
drawRoller([L, L / 2]);

// --- Carichi ---
for (let i = 0; i < nQ; i++) {
  const x = (i / (nQ - 1)) * L;
  arrow([x, L + qH], [x, L + 0.03], ST_LOAD);
}
arrow([L + 0.52, L], [L + 0.03, L], ST_LOAD);

// --- Etichette ---
label("$A$", [0, 0], { anchor: "right", dx: 0.18, dy: -0.06, size: 9 });
label("$B$", [L, L / 2], { anchor: "above-left", dx: -0.14, dy: 0.04, size: 9 });
label("$q$", [0, L + qH], { anchor: "left", dx: -0.14, dy: -0.06, size: 9, color: "#8c3824" });
label("$F$", [L + 0.28, L], { anchor: "above", dy: 0.12, size: 9, color: "#8c3824" });
```)
