// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
// --- Parametri e stili ---
const tau = 1.35;
const dyGrid = 0.42;
const y0 = 1 * dyGrid;
const yInf = 5 * dyGrid;
const yGridTop = 5.45 * dyGrid;
const yAxisEnd = 6.15 * dyGrid;
const tCurveEnd = 5.4 * tau;
const xAxisEnd = 5.75 * tau;

const ST_AXIS = { stroke: "#000000", width: 0.5, headSize: 0.14 };
const ST_GRID = { stroke: "#dddddd", width: 0.35 };
const ST_DASH = { stroke: "#666666", width: 0.5, dash: "dashed" };
const ST_CURVE = { stroke: "#2e6b3e", width: 0.9, samples: 200 };
const ST_DOT = { fill: "#000000", stroke: null };

const xOfT = (t) => yInf + (y0 - yInf) * Math.exp(-t / tau);
const y4 = xOfT(4 * tau);
const y5 = xOfT(5 * tau);

// --- Griglia di sfondo ---
for (let k = 1; k <= 5; k++) {
  line(k * tau, 0, k * tau, yGridTop, ST_GRID);
}
for (let j = 1; j <= 4; j++) {
  line(0, j * dyGrid, tCurveEnd, j * dyGrid, ST_GRID);
}

// --- Asintoti e linee di costruzione ---
line(0, yInf, tCurveEnd + 0.12, yInf, ST_DASH);
line(0, y0, tau, y0, ST_DASH);
line(4 * tau, 0, 4 * tau, y4, ST_DASH);
line(5 * tau, 0, 5 * tau, y5, ST_DASH);

// --- Assi cartesiani ---
arrow([0, 0], [xAxisEnd, 0], ST_AXIS);
arrow([0, 0], [0, yAxisEnd], ST_AXIS);

// --- Curva del transitorio ---
plot(xOfT, 0, tCurveEnd, ST_CURVE);

// --- Punti a 4 tau e 5 tau ---
circle(4 * tau, y4, 0.045, ST_DOT);
circle(5 * tau, y5, 0.045, ST_DOT);

// --- Etichette ---
label("$x$", [0, yAxisEnd], { anchor: "above", dy: 0.15, size: 9 });
label("$t$", [xAxisEnd, 0], { anchor: "right", dx: 0.15, size: 9 });
label("$x_infinity$", [0, yInf], { anchor: "left", dx: -0.15, size: 9 });
label("$x_0$", [0, y0], { anchor: "left", dx: -0.15, size: 9 });

label("$tau$", [tau, 0], { anchor: "below", dy: -0.15, size: 9 });
label("$2 tau$", [2 * tau, 0], { anchor: "below", dy: -0.15, size: 9 });
label("$3 tau$", [3 * tau, 0], { anchor: "below", dy: -0.15, size: 9 });
label("$4 tau$", [4 * tau, 0], { anchor: "below", dy: -0.15, size: 9 });
label("$5 tau$", [5 * tau, 0], { anchor: "below", dy: -0.15, size: 9 });

label("98%", [4 * tau, 2.5 * dyGrid], { anchor: "left", dx: -0.16, size: 9 });
label("99%", [5 * tau, 2.5 * dyGrid], { anchor: "right", dx: 0.16, size: 9 });
```)
