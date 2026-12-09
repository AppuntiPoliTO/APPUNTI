// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
// --- Parametri e stili ---
const L = 6.2;
const u = 0.42;
const fMax = 0.95;

const hTri = 0.34;
const wTri = 0.34;
const rRoll = 0.075;
const yRoll = -hTri - rRoll;
const yGroundA = -hTri - 2 * rRoll;
const yGroundB = -hTri;

const xAxisEnd = 2.05;
const yAxisEnd = 1.05;
const xY = 2.15;
const yDimL = 1.52;
const yU = -0.90;

const C_BLACK = "#000000";
const C_LOAD = "#8c3824";
const C_AUX = "#666666";

const HEAD = { headSize: 0.14, headAngle: 22 };
const ST_BEAM = { stroke: C_BLACK, width: 1.2, cap: "round" };
const ST_BODY = { stroke: C_BLACK, width: 1.0, fill: "white", join: "round" };
const ST_THIN = { stroke: C_BLACK, width: 0.5 };
const ST_DASH = { stroke: C_BLACK, width: 0.5, dash: [3.2, 2.0] };
const ST_DEF = { stroke: C_AUX, width: 0.85, dash: [4.0, 2.4] };
const ST_AXIS = { stroke: C_BLACK, width: 0.9, ...HEAD };
const ST_LOAD = { stroke: C_LOAD, width: 0.9, ...HEAD };

// --- Helper geometrici ---
function groundHatch(x1, x2, y) {
  const step = 0.2;
  const d = 0.16 * Math.SQRT1_2;
  line(x1, y, x2, y, { stroke: C_BLACK, width: 1.0 });
  for (let x = x1 + 0.12; x <= x2 + 1e-6; x += step) {
    line(x, y, x - d, y - d, ST_THIN);
  }
}

function yDef(x) {
  return -fMax * Math.sin((Math.PI * (x - u)) / (L - u));
}

// --- Livello 1: terreni e tratteggi ---
groundHatch(-0.34, u + 0.36, yGroundA);
groundHatch(L - 0.36, L + 0.36, yGroundB);

// --- Livello 2: configurazione deformata e carrello spostato ---
plot(yDef, u, L, { samples: 160, ...ST_DEF });

polygon([
  [u, 0],
  [u - wTri / 2, -hTri],
  [u + wTri / 2, -hTri],
], { stroke: C_AUX, width: 0.65, dash: [2.8, 1.8], fill: null, join: "round" });
circle(u - 0.085, yRoll, rRoll, { stroke: C_AUX, width: 0.65, dash: [2.2, 1.5], fill: null });
circle(u + 0.085, yRoll, rRoll, { stroke: C_AUX, width: 0.65, dash: [2.2, 1.5], fill: null });

// --- Livello 3: vincoli in A e B e asta indeformata ---
polygon([
  [0, 0],
  [-wTri / 2, -hTri],
  [wTri / 2, -hTri],
], ST_BODY);
circle(-0.085, yRoll, rRoll, ST_BODY);
circle(0.085, yRoll, rRoll, ST_BODY);

polygon([
  [L, 0],
  [L - wTri / 2, -hTri],
  [L + wTri / 2, -hTri],
], ST_BODY);

line(0, 0, L, 0, ST_BEAM);
circle(0, 0, 0.055, ST_BODY);
circle(L, 0, 0.055, ST_BODY);

// --- Livello 4: assi e freccia di inflessione y(x) ---
arrow([0, 0.055], [0, yAxisEnd], ST_AXIS);
arrow([0.055, 0], [xAxisEnd, 0], ST_AXIS);

const yAtX = yDef(xY);
arrow([xY, -0.02], [xY, yAtX], { stroke: C_BLACK, width: 0.7, head: "both", ...HEAD });

// --- Livello 5: carico P e quote l, u ---
arrow([-1.35, 0], [-0.10, 0], ST_LOAD);

line(0, yAxisEnd + 0.14, 0, yDimL + 0.12, ST_DASH);
line(L, 0.22, L, yDimL + 0.12, ST_DASH);
arrow([L / 2 - 0.26, yDimL], [0, yDimL], { ...ST_THIN, ...HEAD });
arrow([L / 2 + 0.26, yDimL], [L, yDimL], { ...ST_THIN, ...HEAD });

line(0, yGroundA, 0, yU - 0.16, ST_DASH);
line(u, yGroundA, u, yU - 0.16, ST_DASH);
arrow([-0.42, yU], [0, yU], { ...ST_THIN, ...HEAD });
arrow([u + 0.42, yU], [u, yU], { ...ST_THIN, ...HEAD });

// --- Livello 6: etichette ---
label("$P$", [-0.76, 0], { anchor: "above", dy: 0.18, size: 9, color: C_LOAD });
label("$l$", [L / 2, yDimL], { anchor: "center", size: 9 });
label("$y$", [0, 0.76], { anchor: "left", dx: -0.16, size: 9 });
label("$x$", [xAxisEnd, 0], { anchor: "above", dy: 0.18, size: 9 });
label("$y(x)$", [xY, yAtX / 2], { anchor: "right", dx: 0.16, size: 9 });
label("$A$", [-0.28, -0.34], { anchor: "left", dx: -0.12, size: 9 });
label("$B$", [L, 0], { anchor: "right", dx: 0.20, size: 9 });
label("$u$", [u / 2, yU - 0.16], { anchor: "below", dy: -0.06, size: 9 });
```)
