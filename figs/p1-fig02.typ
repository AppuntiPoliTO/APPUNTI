// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e coordinate chiave (cm) ---
const xO = -2.216;
const yO = -1.502;
const xAxisMin = -2.50;
const xAxisMax = 3.20;
const yAxisMin = -1.92;
const yAxisMax = 2.193;

const ptO = [xO, yO];
const ptA = [-1.89, -0.10];
const ptPeak = [-1.72, 0.03];
const ptB = [-1.56, -0.03];
const ptC = [0.602, 1.202];
const ptD = [1.86, 0.84];

// --- Stili condivisi ---
const COL_TEXT = "#334155";
const COL_LEADER = "#475569";

const ST_AXIS = { stroke: "black", width: 0.85, headSize: 0.24, headAngle: 16 };
const ST_CURVE = { stroke: "black", width: 1.35, cap: "round", join: "round" };
const ST_PROJ = { stroke: "#555555", width: 0.45 };
const ST_LEADER = { stroke: COL_LEADER, width: 0.55 };

// --- Linee di proiezione del punto C ---
line([xAxisMin, ptC[1]], ptC, ST_PROJ);
line(ptC, [ptC[0], yO - 0.06], ST_PROJ);

// --- Assi cartesiani ---
arrow([xO, yAxisMin], [xO, yAxisMax], ST_AXIS);
arrow([xAxisMin, yO], [xAxisMax, yO], ST_AXIS);

// --- Curva sforzo-deformazione (O-A-B-C-D) ---
path(ST_CURVE)
  .moveTo(ptO[0], ptO[1])
  .lineTo(ptA[0], ptA[1])
  .curveTo(-1.855, 0.04, -1.78, 0.03, ptPeak[0], ptPeak[1])
  .curveTo(-1.65, 0.03, -1.60, -0.03, ptB[0], ptB[1])
  .curveTo(-0.95, 0.78, -0.15, ptC[1], ptC[0], ptC[1])
  .curveTo(1.05, ptC[1], 1.50, 1.00, ptD[0], ptD[1]);

// --- Linee di richiamo ---
line([-3.18, -0.71], [-2.05, -0.74], ST_LEADER);
line([-2.98, 0.67], [-1.67, 0.19], ST_LEADER);
line([-1.34, 1.32], [-0.89, 0.66], ST_LEADER);
line([ptC[0], 1.94], [ptC[0], 1.56], ST_LEADER);
line([2.02, 1.67], [1.25, 1.15], ST_LEADER);

// --- Etichette dei punti notevoli e degli assi ---
label("O", ptO, { anchor: "below-left", dx: -0.05, dy: -0.06, size: 10.5 });
label("A", [-1.92, -0.01], { anchor: "left", dx: -0.05, size: 10 });
label("B", [-1.50, -0.06], { anchor: "below-right", dx: 0.04, dy: -0.03, size: 10 });
label("C", ptC, { anchor: "above", dy: 0.07, size: 10 });
label("D", ptD, { anchor: "right", dx: 0.12, dy: 0.07, size: 10 });
label("$epsilon$", [2.98, yO], { anchor: "below", dy: -0.10, size: 11 });

// --- Etichette descrittive delle zone ---
label("zona di \\ elasticità", [-3.18, -0.82], {
  anchor: "left", dx: -0.10, size: 9.5, color: COL_TEXT
});
label("#align(right)[zona di \\ snervamento]", [-2.98, 0.67], {
  anchor: "left", dx: -0.10, size: 9.5, color: COL_TEXT
});
label("zona di \\ incrudimento", [-2.06, 1.38], {
  anchor: "above-right", dx: 0.0, dy: 0.04, size: 9.5, color: COL_TEXT
});
label("strizione provino", [ptC[0], 1.96], {
  anchor: "above", dy: 0.06, size: 9.5, color: COL_TEXT
});
label("zona di \\ snervamento locale", [2.05, 1.70], {
  anchor: "right", dx: 0.06, size: 9.5, color: COL_TEXT
});
label("cedimento finale \\ del provino", [2.27, -0.14], {
  anchor: "right", dx: 0.0, size: 9.5, color: COL_TEXT
});
```)
