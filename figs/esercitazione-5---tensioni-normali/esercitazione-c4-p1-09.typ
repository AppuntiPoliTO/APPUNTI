// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 3.0;
const U1 = 1.15;
const Utot = 1.725;
const rPlus = 0.19;
const rCross = 0.10;

const yDim = -0.10;
const dimOffset = -0.64;

const xIncDim = 2 * L + 0.36;
const xTotDim = 2 * L + 0.86;
const xWitnessEnd1 = xIncDim + 0.10;
const xWitnessEnd2 = xTotDim + 0.10;

const ST_BASE = { stroke: "#000000", width: 1.4, cap: "square" };
const ST_CURVE = { stroke: "#1f4e8c", width: 1.1, join: "miter" };
const ST_DASH = { stroke: "#666666", width: 0.6, dash: "dashed" };
const ST_LEADER = { stroke: "#666666", width: 0.55 };
const ST_CIRC = { fill: "white", stroke: "#1f4e8c", width: 0.85 };
const ST_PLUS = { stroke: "#1f4e8c", width: 0.95, cap: "round" };

function drawPlusCircle(cx, cy) {
  circle(cx, cy, rPlus, ST_CIRC);
  line(cx - rCross, cy, cx + rCross, cy, ST_PLUS);
  line(cx, cy - rCross, cx, cy + rCross, ST_PLUS);
}

// --- Riempimento diagramma ---
polygon([[0, 0], [L, U1], [2 * L, Utot], [2 * L, 0]], { fill: "#d0e1f9", stroke: null });

// --- Linee interne di riferimento ---
line(L, 0, L, U1, ST_DASH);
line(L, U1, 2 * L, U1, ST_DASH);

// --- Contorno e curva bilineare u(x) ---
polyline([[0, 0], [L, U1], [2 * L, Utot], [2 * L, 0]], ST_CURVE);

// --- Linea di riferimento orizzontale ---
line(0, 0, 2 * L, 0, ST_BASE);

// --- Segni + cerchiati ---
drawPlusCircle(0.68 * L, 0.33 * U1);
drawPlusCircle(1.50 * L, 0.50 * U1);

// --- Quote orizzontali L ---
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

// --- Quote verticali e linee di richiamo ---
const xWitStart = 2 * L + 0.06;
line(xWitStart, 0, xWitnessEnd2, 0, ST_LEADER);
line(xWitStart, U1, xWitnessEnd1, U1, ST_LEADER);
line(xWitStart, Utot, xWitnessEnd2, Utot, ST_LEADER);

arrow([xIncDim, U1], [xIncDim, Utot], { ...ST_LEADER, head: "both", headSize: 0.12, headAngle: 24 });
arrow([xTotDim, 0], [xTotDim, Utot], { ...ST_LEADER, head: "both", headSize: 0.12, headAngle: 24 });

const pU1Target = [L, U1];
const pU1Elbow = [0.58 * L, Utot + 0.18];
const pU1End = [0.44 * L, Utot + 0.18];
polyline([pU1Target, pU1Elbow, pU1End], ST_LEADER);
circle(pU1Target, 0.045, { fill: "#1f4e8c", stroke: "white", width: 0.5 });

const pDu2Start = [xIncDim, 0.5 * (U1 + Utot)];
const pDu2Elbow = [xTotDim - 0.12, Utot + 0.18];
const pDu2End = [xTotDim + 0.06, Utot + 0.18];
polyline([pDu2Start, pDu2Elbow, pDu2End], ST_LEADER);

// --- Etichette ---
label("$u (x)$", [0, 0.5 * U1], { anchor: "left", dx: -0.16, size: 9.5, color: "#000000" });
label('$u_1 = 0.19 "mm"$', pU1End, { anchor: "left", dx: -0.08, size: 8.5, color: "#1f4e8c" });
label('$Delta u_2 = 0.095 "mm"$', pDu2End, { anchor: "right", dx: 0.08, size: 8.5, color: "#1f4e8c" });
label('$u_("tot") = 0.286 "mm"$', [xTotDim, 0.5 * Utot], { anchor: "right", dx: 0.12, size: 8.5, color: "#1f4e8c" });
```)
