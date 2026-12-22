// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 3.8;
const H = 1.15;
const rPlus = 0.24;
const rCross = 0.125;

const yDim = -0.10;
const dimOffset = -0.66;

const ST_BASE = { stroke: "#000000", width: 1.4, cap: "square" };
const ST_DIAG = { stroke: "#2e6b3e", width: 1.0, join: "miter" };
const ST_SPLIT = { stroke: "#666666", width: 0.6, dash: "dashed" };
const ST_CIRC = { fill: "white", stroke: "#2e6b3e", width: 0.85 };
const ST_PLUS = { stroke: "#2e6b3e", width: 0.95, cap: "round" };

// --- Riempimento diagramma ---
rect(0, 0, 2 * L, H, { fill: "#d0e1f9", stroke: null });

// --- Cambio sezione e contorno diagramma ---
line(L, 0, L, H, ST_SPLIT);
polyline([[0, 0], [0, H], [2 * L, H], [2 * L, 0]], ST_DIAG);

// --- Linea di riferimento orizzontale ---
line(0, 0, 2 * L, 0, ST_BASE);

// --- Segno + cerchiato ---
const yc = H / 2;
circle(L, yc, rPlus, ST_CIRC);
line(L - rCross, yc, L + rCross, yc, ST_PLUS);
line(L, yc - rCross, L, yc + rCross, ST_PLUS);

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
label("$N (x)$", [0, yc], { anchor: "left", dx: -0.16, size: 9.5, color: "#000000" });
label('$+50 "kN"$', [2 * L, H], { anchor: "right", dx: 0.14, size: 9, color: "#2e6b3e" });
```)
