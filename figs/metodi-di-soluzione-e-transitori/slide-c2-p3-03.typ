// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xMin = -0.5;
const xMax = 6.2;
const yMin = -0.5;
const yMax = 4.1;

const yE = 2.9;
const xIcc = 4.6;
const mGen = -yE / xIcc;
const mLoad = 1.05;

const xP = yE / (mLoad - mGen);
const yP = mLoad * xP;
const xLoadEnd = 3.25;
const yLoadEnd = mLoad * xLoadEnd;

const ST_AXIS = { stroke: "#000000", width: 0.5, headSize: 0.14 };
const ST_DASH = { stroke: "#666666", width: 0.5, dash: "dashed" };
const ST_GEN = { stroke: "#2e6b3e", width: 0.9 };
const ST_LOAD = { stroke: "#1f4e8c", width: 0.9 };
const ST_DOT = { fill: "#000000", stroke: null };
const ST_WORK = { fill: "#8c3824", stroke: null };

// --- Proiezioni del punto di lavoro ---
line(xP, 0, xP, yP, ST_DASH);
line(0, yP, xP, yP, ST_DASH);

// --- Assi cartesiani ---
arrow([xMin, 0], [xMax, 0], ST_AXIS);
arrow([0, yMin], [0, yMax], ST_AXIS);

// --- Caratteristiche del generatore e del carico ---
line(0, yE, xIcc, 0, ST_GEN);
line(0, 0, xLoadEnd, yLoadEnd, ST_LOAD);

// --- Punti notevoli ---
circle(0, yE, 0.05, ST_DOT);
circle(xIcc, 0, 0.05, ST_DOT);
circle(xP, yP, 0.06, ST_WORK);

// --- Etichette ---
label("$I$", [xMax, 0], { anchor: "right", dx: 0.15, size: 9 });
label("$V$", [0, yMax], { anchor: "above", dy: 0.15, size: 9 });

label("$E$", [0, yE], { anchor: "left", dx: -0.16, size: 9 });
label('$I_("cc") = E / R$', [xIcc, 0], { anchor: "below", dy: -0.18, size: 9 });

label("$I_P$", [xP, 0], { anchor: "below", dy: -0.16, size: 9 });
label("$V_P$", [0, yP], { anchor: "left", dx: -0.16, size: 9 });
label("$P$", [xP, yP], { anchor: "above", dy: 0.18, size: 9, color: "#8c3824" });

label("$V = E - R I$", perp([0, yE], [xIcc, 0], 0.22, 0.62), {
  anchor: "above-right",
  size: 9,
  color: "#2e6b3e"
});
label("$V = R_u I$", [xLoadEnd, yLoadEnd], {
  anchor: "above-right",
  dx: 0.12,
  dy: 0.06,
  size: 9,
  color: "#1f4e8c"
});
```)
