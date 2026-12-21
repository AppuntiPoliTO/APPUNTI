// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 2.35;
const triW = 0.28;
const triH = 0.24;
const pinR = 0.055;
const hatchDepth = 0.10;
const yExtBottom = -triH - hatchDepth - 0.02;
const fLen = 0.76;

const ST_BAR = { stroke: "#000000", width: 1.2, cap: "round", join: "round" };
const ST_LOAD = { stroke: "#8c3824", width: 1.0, headSize: 0.16, headAngle: 25 };
const ST_SUP = { stroke: "#000000", width: 0.85, fill: "white" };
const ST_GROUND = { stroke: "#000000", width: 0.9 };
const ST_HATCH = { stroke: "#000000", width: 0.55 };
const ST_PROJ = { stroke: "#444444", width: 0.45, dash: "dotted" };

// --- Helper vincoli ---
function drawHingeGround(p) {
  const [cx, cy] = p;
  const baseY = cy - triH;
  const w = 0.48;
  polygon([[cx, cy], [cx - triW / 2, baseY], [cx + triW / 2, baseY]], ST_SUP);
  line(cx - w / 2, baseY, cx + w / 2, baseY, ST_GROUND);
  const n = 5;
  const step = (w - 0.10) / (n - 1);
  const xStart = cx - (w - 0.10) / 2 + 0.02;
  for (let i = 0; i < n; i++) {
    const x = xStart + i * step;
    line(x, baseY, x - 0.09, baseY - hatchDepth, ST_HATCH);
  }
  circle(cx, cy, pinR, ST_SUP);
}

// --- Linee di proiezione da B ---
line([L, L - 0.10], [L, yExtBottom - 0.04], ST_PROJ);
line([L + 0.10, L], [2 * L + 0.14, L], ST_PROJ);

// --- Quote ---
dimension([0, yExtBottom], [L, yExtBottom], "$l$", {
  offset: -0.45,
  gap: 0.05,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 9 }
});

dimension([L, yExtBottom], [2 * L, yExtBottom], "$l$", {
  offset: -0.45,
  gap: 0.05,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 9 }
});

dimension([2 * L, L], [2 * L, 0], "$l$", {
  offset: 0.75,
  gap: 0.16,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 9 }
});

dimension([2 * L, 2 * L], [2 * L, L], "$l$", {
  offset: 0.75,
  gap: 0.16,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 9 }
});

// --- Aste e vincoli ---
line([0, 0], [2 * L, 2 * L], ST_BAR);
line([L, L], [2 * L, 0], ST_BAR);
drawHingeGround([0, 0]);
drawHingeGround([2 * L, 0]);
circle(L, L, pinR, ST_SUP);

// --- Forza applicata ---
arrow([2 * L, 2 * L + fLen], [2 * L, 2 * L + 0.04], ST_LOAD);

// --- Etichette ---
label("$A$", [0, 0], { anchor: "above-left", dx: -0.10, dy: 0.08, size: 9 });
label("$B$", [L, L], { anchor: "above-left", dx: -0.10, dy: 0.08, size: 9 });
label("$C$", [2 * L, 2 * L], { anchor: "above-left", dx: -0.10, dy: 0.04, size: 9 });
label("$D$", [2 * L, 0], { anchor: "above-right", dx: 0.10, dy: 0.08, size: 9 });
label("$F$", [2 * L, 2 * L + fLen * 0.58], { anchor: "right", dx: 0.12, size: 9, color: "#8c3824" });
```)
