// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const L = 5.2;
const h = 3.2;

const xA = 0;
const yA = 0;
const xB = 0;
const yB = h;
const xC = L;
const yC = h;

const rNode = 0.045;
const rHinge = 0.085;

const lenForce = 0.95;
const gapForce = 0.10;

const xM = xC - 0.48;
const rM = 0.28;
const xMf = xC - 1.55;
const rMf = 0.28;

// --- Stili ---
const ST_FRAME = { stroke: "#000000", width: 1.2, join: "miter" };
const ST_NODE = { fill: "#000000", stroke: null };
const ST_HINGE = { stroke: "#000000", width: 0.95, fill: "white" };
const ST_BLUE = { stroke: "#1f4e8c", width: 1.0, head: "end", headSize: 0.16, headAngle: 26 };
const ST_RED = { stroke: "#8c3824", width: 1.0, head: "end", headSize: 0.16, headAngle: 26 };

// --- Semitelaio A-B-C^- ---
polyline([
  [xA, yA],
  [xB, yB],
  [xC, yC]
], ST_FRAME);

circle(xA, yA, rNode, ST_NODE);
circle(xC, yC, rHinge, ST_HINGE);

// --- Reazioni in A ---
arrow(xA - gapForce - lenForce, yA, xA - gapForce, yA, ST_BLUE);
arrow(xA, yA - gapForce, xA, yA - gapForce - lenForce, ST_BLUE);

// --- Momento interno M_f(C^-) e coppia esterna oraria M ---
arcArrow(xMf, yC, rMf, 65, 295, ST_BLUE);
arcArrow(xM, yC, rM, 295, 65, ST_RED);

// --- Etichette ---
label("$A$", [xA, yA], { anchor: "above-right", dx: 0.26, dy: 0.25, size: 8.5, color: "#000000" });
label("$B$", [xB, yB], { anchor: "above-left", dx: -0.25, dy: 0.25, size: 8.5, color: "#000000" });
label("$C$", [xC, yC], { anchor: "right", dx: 0.26, size: 8.5, color: "#000000" });

label("$O_A$", [xA - gapForce - lenForce, yA], { anchor: "left", dx: -0.25, size: 8.5, color: "#1f4e8c" });
label("$V_A$", [xA, yA - gapForce - lenForce], { anchor: "below", dy: -0.25, size: 8.5, color: "#1f4e8c" });

label("$M_f (C^-)$", [xMf, yC - rMf], { anchor: "below", dy: -0.25, size: 8.5, color: "#1f4e8c" });
label("$M$", [xM, yC + rM], { anchor: "above", dy: 0.25, size: 8.5, color: "#8c3824" });
```)
