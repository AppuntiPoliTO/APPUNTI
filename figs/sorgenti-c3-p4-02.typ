// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const thetaV = 74;
const phi2 = 40;
const thetaI = thetaV - phi2;

const L_V = 4.4;
const L_I = 4.5;
const L_R = 1.75;

const O = [0, 0];
const A = polar(L_V, thetaV);
const I_end = polar(L_I, thetaI);
const Q = vadd(A, polar(L_R, thetaI));

const L_X = Q[0] / Math.sin(rad(thetaI));
const P = vadd(Q, polar(L_X, thetaI + 90));
const R_OP = P[1];

const B = polar(L_V + L_R * Math.cos(rad(phi2)), thetaV);
const C = polar(R_OP * Math.sin(rad(thetaV)), thetaV);
const D = polar(R_OP, thetaV);

// --- Palette e stili ---
const COL_AXIS = "#000000";
const COL_I = "#1f4e8c";
const COL_V = "#2e6b3e";
const COL_DV = "#8c3824";
const COL_DASH = "#666666";

const HEAD = { headSize: 0.15, headAngle: 25 };
const ST_DASH = { stroke: COL_DASH, width: 0.5, dash: "dashed" };
const ST_ARC = { stroke: COL_DASH, width: 0.5 };
const ST_NODE = { fill: "white", stroke: COL_AXIS, width: 0.6 };

// --- Costruzioni geometriche e proiezioni ---
line(A, D, { stroke: COL_AXIS, width: 0.65 });
line(Q, B, ST_DASH);
line(P, C, ST_DASH);
arc(0, 0, R_OP, thetaV, 90, { stroke: COL_V, width: 0.55, dash: "dashed" });

// --- Archi angolo phi_2 ---
arcArrow(0, 0, 1.55, thetaV, thetaI, { stroke: COL_AXIS, width: 0.5, headSize: 0.13, headAngle: 25 });
arc(A[0], A[1], 0.62, thetaI, thetaV, ST_ARC);
arc(P[0], P[1], 0.72, thetaI - 90, thetaV - 90, ST_ARC);

// --- Fasori principali e cadute di tensione ---
arrow(O, P, { stroke: COL_V, width: 1.0, ...HEAD });
arrow(O, A, { stroke: COL_V, width: 1.0, ...HEAD });
arrow(O, I_end, { stroke: COL_I, width: 0.9, ...HEAD });

arrow(A, Q, { stroke: COL_DV, width: 0.9, ...HEAD });
arrow(Q, P, { stroke: COL_DV, width: 0.9, ...HEAD });
arrow(A, P, { stroke: COL_DV, width: 0.9, ...HEAD });

// --- Nodi geometrici ---
circle(O, 0.055, ST_NODE);
circle(A, 0.055, ST_NODE);
circle(B, 0.05, ST_NODE);
circle(C, 0.05, ST_NODE);
circle(P, 0.055, ST_NODE);

// --- Etichette punti ---
label("$O$", O, { anchor: "below-left", dx: -0.14, dy: -0.1, size: 9, color: COL_AXIS });
label("$A$", A, { anchor: "below-right", dx: 0.16, dy: -0.14, size: 9, color: COL_AXIS });
label("$B$", B, { anchor: "above-left", dx: -0.15, dy: 0.08, size: 9, color: COL_AXIS });
label("$C$", C, { anchor: "below-right", dx: 0.16, dy: -0.06, size: 9, color: COL_AXIS });
label("$D$", D, { anchor: "above-right", dx: 0.16, dy: 0.06, size: 9, color: COL_AXIS });
label("$P$", P, { anchor: "above-left", dx: -0.14, dy: 0.1, size: 9, color: COL_AXIS });

// --- Etichette fasori e angoli ---
label("$overline(V)_(2 0)$", mid(O, P, 0.78), { anchor: "left", dx: -0.18, size: 9, color: COL_V });
label("$overline(V)_2$", perp(O, A, -0.22, 0.52), { anchor: "right", size: 9, color: COL_V });
label("$overline(I)_2$", I_end, { anchor: "above-right", dx: 0.1, dy: 0.1, size: 9, color: COL_I });
label("$phi_2$", polar(1.9, (thetaV + thetaI) / 2), { anchor: "center", size: 9, color: COL_AXIS });

label(`$R''_"cc" overline(I)_2$`, perp(A, Q, -0.22, 0.55), { anchor: "below-right", size: 9, color: COL_DV });
label(`$j X''_"cc" overline(I)_2$`, perp(Q, P, -0.45, 0.24), { anchor: "right", dx: 0.14, size: 9, color: COL_DV });
label("$Delta overline(V)$", perp(A, P, 0.16, 0.26), { anchor: "left", size: 9, color: COL_DV });
```)
