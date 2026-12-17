// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const s3 = 0.80;
const s2 = 4.08;
const s1 = 5.70;

const c13 = (s1 + s3) / 2;
const r13 = (s1 - s3) / 2;
const c23 = (s2 + s3) / 2;
const r23 = (s2 - s3) / 2;
const c12 = (s1 + s2) / 2;
const r12 = (s1 - s2) / 2;

const yLim = 2.68;
const xLimMin = 0.30;
const xLimMax = 7.15;
const xDim = 6.75;
const xAxisMax = 7.55;

const ST_CIRCLE = { stroke: "#1f4e8c", width: 1.05, fill: null };
const ST_AXIS = { stroke: "#000000", width: 0.75, headSize: 0.15 };
const ST_LIMIT = { stroke: "#8c3824", width: 0.9 };
const ST_HATCH_RED = { stroke: "#8c3824", width: 0.5 };
const ST_DIM = { stroke: "#000000", width: 0.5 };

// --- Rette limite di Tresca ---
line(xLimMin, yLim, xLimMax, yLim, ST_LIMIT);
line(xLimMin, -yLim, xLimMax, -yLim, ST_LIMIT);

const hatchStep = 0.20;
const hatchLen = 0.16;
for (let x = xLimMin + 0.08; x <= xLimMax - 0.14; x += hatchStep) {
  line(x, yLim, x + hatchLen, yLim + hatchLen, ST_HATCH_RED);
  line(x + hatchLen, -yLim, x, -yLim - hatchLen, ST_HATCH_RED);
}

// --- Assi ---
arrow([0, -yLim - 0.15], [0, yLim + 0.35], ST_AXIS);
arrow([0, 0], [xAxisMax, 0], ST_AXIS);

// --- Tre cerchi di Mohr ---
circle(c13, 0, r13, ST_CIRCLE);
circle(c23, 0, r23, ST_CIRCLE);
circle(c12, 0, r12, ST_CIRCLE);

// --- Raggio massimo tau_max ---
line([c13, 0], [c13, r13], { stroke: "#2e6b3e", width: 0.95 });

// --- Quote limiti +- R_eH / 2 ---
circle(xDim, 0, 0.055, { fill: "#000000", stroke: null });

line([xDim, 0], [xDim, 0.85], ST_DIM);
arrow([xDim, 1.82], [xDim, yLim], { stroke: "#000000", width: 0.5, headSize: 0.15 });

line([xDim, 0], [xDim, -0.85], ST_DIM);
arrow([xDim, -1.82], [xDim, -yLim], { stroke: "#000000", width: 0.5, headSize: 0.15 });

// --- Etichette ---
label("$sigma_T$", [0, yLim + 0.25], { anchor: "left", dx: -0.15, size: 9 });
label("$sigma_N$", [xAxisMax, 0], { anchor: "right", dx: 0.15, size: 9 });

label("$sigma_3$", [s3, 0], { anchor: "below-left", dx: -0.12, dy: -0.15, size: 9 });
label("$sigma_2$", [s2, 0], { anchor: "below-left", dx: -0.15, dy: -0.15, size: 9 });
label("$sigma_1$", [s1, 0], { anchor: "below-right", dx: 0.12, dy: -0.15, size: 9 });

label('$tau_"max"$', [c13, r13 - 0.30], { anchor: "right", dx: 0.15, size: 9, color: "#2e6b3e" });
label('$R_"eH" / 2$', [xDim, 1.34], { anchor: "center", size: 9 });
label('$-R_"eH" / 2$', [xDim, -1.34], { anchor: "center", size: 9 });
```)
