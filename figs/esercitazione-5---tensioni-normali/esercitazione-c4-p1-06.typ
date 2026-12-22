// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 3.0;
const h1 = 0.50;
const h2 = 1.00;
const wWall = 0.42;
const hWall = 1.64;
const hatchStep = 0.14;

const yX = 0.72;
const xAxisLen = 1.45;

const yDim = -0.58;
const dimOffset = -0.64;

const pFStart = [2 * L, 0];
const pFEnd = [2 * L + 1.45, 0];

const ST_WALL = { stroke: "#000000", width: 1.3, cap: "square" };
const ST_HATCH = { stroke: "#000000", width: 0.45 };
const ST_BAR = { stroke: "#000000", width: 1.0, fill: "#e6e6e6", join: "miter" };
const ST_AXIS = { stroke: "#000000", width: 0.65 };
const ST_FORCE = { stroke: "#8c3824", width: 1.25 };

// --- Incastro sinistro ---
const xMinW = -wWall;
const xMaxW = 0;
const yMinW = -hWall / 2;
const yMaxW = hWall / 2;

for (let c = yMinW + hatchStep * 0.5; c < yMaxW + wWall; c += hatchStep) {
  const tMin = Math.max(xMinW, yMinW - c);
  const tMax = Math.min(xMaxW, yMaxW - c);
  if (tMax > tMin) {
    line(tMin, tMin + c, tMax, tMax + c, ST_HATCH);
  }
}
line(0, yMinW, 0, yMaxW, ST_WALL);

// --- Asta a gradini ---
rect(0, -h1 / 2, L, h1, ST_BAR);
rect(L, -h2 / 2, L, h2, ST_BAR);

// --- Asse x e forza assiale F ---
arrow([0, yX], [xAxisLen, yX], { ...ST_AXIS, headSize: 0.15, headAngle: 24 });
arrow(pFStart, pFEnd, { ...ST_FORCE, headSize: 0.22, headAngle: 24 });

// --- Quote ---
const dimOpts = {
  offset: dimOffset,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.14,
  stroke: "#000000",
  width: 0.5,
  labelOpts: { size: 8.5, color: "#000000" }
};
dimension([0, yDim], [L, yDim], "$L$", dimOpts);
dimension([L, yDim], [2 * L, yDim], "$L$", dimOpts);

// --- Etichette ---
label("$A$", [0.5 * L, 0], { anchor: "center", size: 9, color: "#000000" });
label("$2 A$", [1.5 * L, 0], { anchor: "center", size: 9, color: "#000000" });
label("$x$", [xAxisLen, yX], { anchor: "right", dx: 0.08, size: 9, color: "#000000" });
label("$F$", mid(pFStart, pFEnd, 0.45), { anchor: "above", dy: 0.10, size: 9.5, color: "#8c3824" });
```)
