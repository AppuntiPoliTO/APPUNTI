// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xP = -0.75;
const xMax = 6.8;
const yMax = 4.6;
const xVN = 3.5;

const COL_AXIS = "#000000";
const COL_I = "#1f4e8c";
const COL_P = "#2e6b3e";
const COL_PT = "#8c3824";
const COL_DASH = "#666666";

const ST_AXIS = { stroke: COL_AXIS, width: 0.5, headSize: 0.15, headAngle: 25 };
const ST_DASH = { stroke: COL_DASH, width: 0.5, dash: "dashed" };

// --- Funzioni caratteristiche ---
const fP = (x) => 0.105 * x * x + 0.04 * x;
const fI = (x) => 0.18 * x + 0.000032 * Math.pow(x, 7.2);

const yP0 = fP(xVN);
const yI0 = fI(xVN);

// --- Linee tratteggiate di riferimento ---
line([xP, 0], [0, 0], ST_DASH);
line([xVN, 0], [xVN, yP0 + 0.45], ST_DASH);
line([xP, yP0], [xVN, yP0], ST_DASH);
line([0, yI0], [xVN, yI0], ST_DASH);

// --- Assi cartesiani ---
arrow([xP, 0], [xP, yMax], ST_AXIS);
arrow([0, 0], [0, yMax], ST_AXIS);
arrow([0, 0], [xMax, 0], ST_AXIS);

// --- Tacche sugli assi ---
line([xVN, -0.07], [xVN, 0.07], { stroke: COL_AXIS, width: 0.5 });
line([xP - 0.06, yP0], [xP + 0.06, yP0], { stroke: COL_AXIS, width: 0.5 });
line([-0.06, yI0], [0.06, yI0], { stroke: COL_AXIS, width: 0.5 });

// --- Curve della prova a vuoto ---
plot(fP, 0, 6.05, {
  samples: 200,
  yMinClip: 0,
  yMaxClip: yMax - 0.1,
  stroke: COL_P,
  width: 0.9
});
plot(fI, 0, 5.03, {
  samples: 200,
  yMinClip: 0,
  yMaxClip: yMax - 0.1,
  stroke: COL_I,
  width: 0.9
});

// --- Punti notevoli ---
circle([xVN, 0], 0.065, { fill: COL_AXIS, stroke: null });
circle([xVN, yP0], 0.06, { fill: COL_PT, stroke: null });
circle([xVN, yI0], 0.06, { fill: COL_PT, stroke: null });

// --- Etichette ---
label('$P_0$ [W]', [xP, yMax], { anchor: "left", dx: -0.16, size: 9, color: COL_AXIS });
label('$I_(1 0)$ [A]', [0, yMax], { anchor: "right", dx: 0.16, size: 9, color: COL_AXIS });
label('$V_(1 "prova")$ [V]', [xMax - 0.1, 0], { anchor: "above-left", dy: 0.16, size: 9, color: COL_AXIS });

label('$V_(1 N)$', [xVN, 0], { anchor: "below", dy: -0.16, size: 9, color: COL_AXIS });
label('$P_0$', [xP, yP0], { anchor: "left", dx: -0.16, size: 9, color: COL_AXIS });
label('$I_(1 0)$', [0, yI0], { anchor: "below-right", dx: 0.15, dy: -0.12, size: 9, color: COL_AXIS });

label('$I_(1 0)(V_(1 "prova"))$', [5.0, 4.35], { anchor: "left", dx: -0.18, size: 9, color: COL_I });
label('$P_0(V_(1 "prova"))$', [6.05, 4.05], { anchor: "right", dx: 0.16, size: 9, color: COL_P });
```)
