// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 0.8cm, ```js
// --- Parametri e stili ---
const W = 6.4;
const H = 5.6;
const O = [0, 0];
const A = [W, 0];
const B = [W, H];
const phiDeg = deg(Math.atan2(H, W));
const rArc = 1.9;

const COL_PQ = "#2e6b3e";
const COL_S = "#1f4e8c";
const COL_INK = "#000000";

const ST_PQ = { stroke: COL_PQ, width: 1.0, join: "miter", cap: "round" };
const ST_S = { stroke: COL_S, width: 1.0, cap: "round" };
const ST_ARC = { stroke: COL_INK, width: 0.5, headSize: 0.14 };

// --- Triangolo delle potenze ---
polyline([O, A, B], ST_PQ);
line(O, B, ST_S);

// --- Arco orientato dell'angolo ---
arcArrow(0, 0, rArc, 0, phiDeg, ST_ARC);

// --- Etichette ---
label("$P$", mid(O, A), { anchor: "below", dy: -0.2, size: 9, color: COL_PQ });
label("$Q$", mid(A, B), { anchor: "right", dx: 0.2, size: 9, color: COL_PQ });
label("$S$", perp(O, B, 0.22, 0.52), { anchor: "above-left", size: 9, color: COL_S });
label("$phi$", polar(rArc + 0.55, phiDeg * 0.43), { anchor: "center", size: 9, color: COL_INK });
```)
