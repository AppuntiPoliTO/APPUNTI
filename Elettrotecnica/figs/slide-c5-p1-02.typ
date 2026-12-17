// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 0.8cm, ```js
// --- Parametri ---
const E = 3.6;
const O = [0, 0];
const P1 = polar(E, 0);
const P2 = polar(E, -120);
const P3 = polar(E, 120);
const H = mid(P2, P1);

const COL_TEXT = "#000000";
const COL_PHASE = "#2e6b3e";
const COL_LINE = "#8c3824";
const COL_AUX = "#666666";

const ST_PHASE = { stroke: COL_PHASE, width: 0.9, head: "end", headSize: 0.16, headAngle: 24 };
const ST_LINE = { stroke: COL_LINE, width: 0.9, head: "end", headSize: 0.16, headAngle: 24 };
const ST_AUX_DASH = { stroke: COL_AUX, width: 0.5, dash: "dashed" };
const ST_AUX_SOLID = { stroke: COL_AUX, width: 0.5 };

// --- Costruzioni: altezza OH, angolo retto in H, arco 30° in 1 ---
line(O, H, ST_AUX_DASH);

const sq = 0.22;
const uHO = vnorm(vsub(O, H));
const uH1 = vnorm(vsub(P1, H));
const q1 = vadd(H, vmul(uHO, sq));
const q2 = vadd(q1, vmul(uH1, sq));
const q3 = vadd(H, vmul(uH1, sq));
polyline([q1, q2, q3], ST_AUX_SOLID);

const rAng = 0.95;
arc(P1[0], P1[1], rAng, 180, 210, ST_AUX_SOLID);

// --- Triangolo delle tensioni concatenate ---
arrow(P2, P1, ST_LINE);
arrow(P3, P2, ST_LINE);
arrow(P1, P3, ST_LINE);

// --- Terna delle tensioni di fase ---
arrow(O, P1, ST_PHASE);
arrow(O, P2, ST_PHASE);
arrow(O, P3, ST_PHASE);

// --- Etichette vertici e punti ---
label("$O$", O, { anchor: "above-right", dx: 0.10, dy: 0.14, size: 9, color: COL_TEXT });
label("$1$", P1, { anchor: "right", dx: 0.18, size: 9, color: COL_TEXT });
label("$2$", P2, { anchor: "below-left", dx: -0.10, dy: -0.14, size: 9, color: COL_TEXT });
label("$3$", P3, { anchor: "above-left", dx: -0.10, dy: 0.14, size: 9, color: COL_TEXT });
label("$H$", perp(P2, P1, -0.16, 0.5), { anchor: "below-right", dx: 0.04, dy: -0.04, size: 9, color: COL_TEXT });

// --- Etichette fasori e angolo ---
label("$overline(E)_1$", mid(O, P1, 0.52), { anchor: "above", dy: 0.16, size: 9, color: COL_PHASE });
label("$overline(E)_2$", perp(O, P2, 0.18, 0.62), { anchor: "below-right", size: 9, color: COL_PHASE });
label("$overline(E)_3$", perp(O, P3, -0.18, 0.55), { anchor: "above-right", size: 9, color: COL_PHASE });

label("$overline(V)_(1 2)$", perp(P2, P1, -0.18, 0.76), { anchor: "below-right", size: 9, color: COL_LINE });
label("$overline(V)_(2 3)$", mid(P3, P2, 0.55), { anchor: "left", dx: -0.18, size: 9, color: COL_LINE });
label("$overline(V)_(3 1)$", perp(P1, P3, -0.18, 0.55), { anchor: "above-right", size: 9, color: COL_LINE });

label("$30 degree$", polar(1.48, 195, P1), { anchor: "center", size: 8.5, color: COL_TEXT });
```)
