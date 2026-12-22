// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 3.6;
const H1 = 1.60;
const H2 = 0.80;
const rPlus = 0.21;
const rCross = 0.11;

const yDim = -0.10;
const dimOffset = -0.66;

const ST_BASE = { stroke: "#000000", width: 1.4, cap: "square" };
const ST_DIAG = { stroke: "#2e6b3e", width: 1.0, join: "miter" };
const ST_SPLIT = { stroke: "#666666", width: 0.6, dash: "dashed" };
const ST_CIRC = { fill: "white", stroke: "#2e6b3e", width: 0.85 };
const ST_PLUS = { stroke: "#2e6b3e", width: 0.95, cap: "round" };

function drawPlusCircle(cx, cy) {
  circle(cx, cy, rPlus, ST_CIRC);
  line(cx - rCross, cy, cx + rCross, cy, ST_PLUS);
  line(cx, cy - rCross, cx, cy + rCross, ST_PLUS);
}

// --- Riempimento diagramma ---
const diagPts = [
  [0, 0],
  [0, H1],
  [L, H1],
  [L, H2],
  [2 * L, H2],
  [2 * L, 0]
];
polygon(diagPts, { fill: "#d0e1f9", stroke: null });

// --- Cambio sezione e contorno diagramma ---
line(L, 0, L, H2, ST_SPLIT);
polyline(diagPts, ST_DIAG);

// --- Linea di riferimento orizzontale ---
line(0, 0, 2 * L, 0, ST_BASE);

// --- Segni + cerchiati ---
drawPlusCircle(0.5 * L, 0.5 * H1);
drawPlusCircle(1.5 * L, 0.5 * H2);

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
label("$sigma_(x x) (x)$", [0, 0.5 * H1], { anchor: "left", dx: -0.16, size: 9.5, color: "#000000" });
label('$+133 "MPa"$', [L, H1], { anchor: "right", dx: 0.14, size: 9, color: "#2e6b3e" });
label('$+67 "MPa"$', [2 * L, H2], { anchor: "right", dx: 0.14, size: 9, color: "#2e6b3e" });
```)
