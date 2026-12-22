// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 5.1;
const h5 = 0.65;
const h7 = h5 * Math.SQRT2;
const w10 = 2 * h5;
const rNode = 0.085;
const cCross = 0.13;

const C_DIAG = "#2e6b3e";
const C_FILL = "#d0e1f9";
const C_TRUSS = "#000000";

const ST_DIAG = { stroke: C_DIAG, width: 0.75, fill: C_FILL, fillOpacity: 0.65 };
const ST_TRUSS = { stroke: C_TRUSS, width: 1.2, cap: "round", join: "round" };
const ST_NODE = { fill: "white", stroke: C_TRUSS, width: 1.0 };
const ST_CROSS = { stroke: C_DIAG, width: 1.0, cap: "round" };

// --- Nodi ---
const A = [-L, 0];
const B = [0, 0];
const C = [L, 0];
const E = [0, L];
const D = mid(A, E);
const F = mid(E, C);

// --- Helper geometrici ---
function diagramRect(p1, p2, dist) {
  polygon([p1, p2, perp(p1, p2, dist, 1), perp(p1, p2, dist, 0)], ST_DIAG);
}

function zeroCross(p) {
  line(p[0] - cCross, p[1], p[0] + cCross, p[1], ST_CROSS);
  line(p[0], p[1] - cCross, p[0], p[1] + cCross, ST_CROSS);
}

// --- Livello 1: Rettangoli del diagramma N ---
diagramRect(A, B, h5);
diagramRect(B, C, h5);
diagramRect(A, D, h7);
diagramRect(D, E, h7);
diagramRect(E, F, h7);
diagramRect(F, C, h7);
diagramRect(B, E, -w10);

// --- Livello 2: Aste della travatura ---
line(A, C, ST_TRUSS);
line(A, E, ST_TRUSS);
line(E, C, ST_TRUSS);
line(B, E, ST_TRUSS);
line(B, D, ST_TRUSS);
line(B, F, ST_TRUSS);

// --- Livello 3: Crocette di sforzo nullo ---
const pCrossBD = mid(B, D, 0.55);
const pCrossBF = mid(B, F, 0.60);
zeroCross(pCrossBD);
zeroCross(pCrossBF);

// --- Livello 4: Nodi ---
circle(A, rNode, ST_NODE);
circle(B, rNode, ST_NODE);
circle(C, rNode, ST_NODE);
circle(D, rNode, ST_NODE);
circle(E, rNode, ST_NODE);
circle(F, rNode, ST_NODE);

// --- Livello 5: Etichette nodi, titolo, segni e valori ---
label("$N$", [-L + 0.1, L + 0.25], { anchor: "center", size: 9.5, color: C_DIAG });

label("$A$", A, { anchor: "below-left", dx: -0.06, dy: -0.10, size: 8.5 });
label("$B$", B, { anchor: "below", dy: -0.14, size: 8.5 });
label("$C$", C, { anchor: "below-right", dx: 0.06, dy: -0.10, size: 8.5 });
label("$D$", D, { anchor: "right", dx: 0.16, size: 8.5 });
label("$E$", E, { anchor: "above", dy: 0.16, size: 8.5 });
label("$F$", F, { anchor: "left", dx: -0.16, size: 8.5 });

label("$+$", [mid(A, B)[0], h5 * 0.5], { anchor: "center", size: 8.5 });
label("$+$", [mid(B, C)[0], h5 * 0.5], { anchor: "center", size: 8.5 });
label('$+5000 "N"$', mid(A, B), { anchor: "below", dy: -0.14, size: 8.5 });
label('$+5000 "N"$', mid(B, C), { anchor: "below", dy: -0.14, size: 8.5 });

label("$-$", perp(A, D, h7 * 0.5), { anchor: "center", size: 8.5 });
label("$-$", perp(D, E, h7 * 0.5), { anchor: "center", size: 8.5 });
label('$-7071 "N"$', perp(A, E, h7 + 0.12), { anchor: "above-left", size: 8.5 });

label("$-$", perp(E, F, h7 * 0.5), { anchor: "center", size: 8.5 });
label("$-$", perp(F, C, h7 * 0.5), { anchor: "center", size: 8.5 });
label('$-7071 "N"$', perp(E, C, h7 + 0.12), { anchor: "above-right", size: 8.5 });

label("$+$", [w10 * 0.5, L * 0.56], { anchor: "center", size: 8.5 });
label('$+10000 "N"$', [w10 * 0.5, L * 0.44], { anchor: "center", size: 8.5 });

label('$0 "N"$', perp(B, D, -0.20, 0.55), { anchor: "above-right", size: 8.5 });
label('$0 "N"$', perp(B, F, -0.20, 0.60), { anchor: "below-right", size: 8.5 });
```)
