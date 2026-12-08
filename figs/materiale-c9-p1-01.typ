// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e proiezione 3D ---
const P3 = (x, y, z) => [y - 0.78 * x, z - 0.56 * x];

const ax = 2.3;
const ay = 3.1;
const az = 2.8;

const O = P3(0, 0, 0);
const Ax = P3(ax, 0, 0);
const Ay = P3(0, ay, 0);
const Az = P3(0, 0, az);

const Xend = P3(ax + 1.05, 0, 0);
const Yend = P3(0, ay + 1.0, 0);
const Zend = P3(0, 0, az + 1.05);

// --- Stili condivisi ---
const COL_BLACK = "#000000";
const COL_LOAD = "#8c3824";
const COL_NORM = "#1f4e8c";
const COL_STRESS = "#2e6b3e";
const COL_AUX = "#666666";
const COL_FILL = "#e6e6e6";

const ST_EDGE = { stroke: COL_BLACK, width: 1.0, join: "round", cap: "round" };
const ST_AXIS = { stroke: COL_BLACK, width: 0.9, cap: "round" };
const ST_HIDDEN = { stroke: COL_BLACK, width: 0.75, dash: [4.5, 3.0], cap: "round" };
const ST_LEADER = { stroke: COL_AUX, width: 0.5, cap: "round" };

const ARROW_NORM = { stroke: COL_NORM, width: 0.9, headSize: 0.16, headAngle: 22 };
const ARROW_STRESS = { stroke: COL_STRESS, width: 0.9, headSize: 0.16, headAngle: 22 };
const ARROW_LOAD = { stroke: COL_LOAD, width: 0.9, headSize: 0.16, headAngle: 22 };

// --- Livello 1: faccia obliqua semitrasparente ---
polygon([Ax, Ay, Az], { fill: COL_FILL, fillOpacity: 0.45, stroke: null });

// --- Livello 2: spigoli nascosti del tetraedro lungo gli assi ---
line(O, Ax, ST_HIDDEN);
line(O, Ay, ST_HIDDEN);
line(O, Az, ST_HIDDEN);

// --- Livello 3: contorni visibili del tetraedro e assi esterni ---
polygon([Ax, Ay, Az], { fill: null, ...ST_EDGE });
line(Ax, Xend, ST_AXIS);
line(Ay, Yend, ST_AXIS);
line(Az, Zend, ST_AXIS);

// --- Livello 4: punto P e linea di richiamo dA ---
circle(O, 0.095, { fill: COL_BLACK, stroke: null });

const dATip = [0.28, 1.48];
const dAStart = [-1.25, 2.75];
line(dAStart, dATip, ST_LEADER);
circle(dATip, 0.032, { fill: COL_AUX, stroke: null });

// --- Livello 5: vettori tensione, normale e forza di volume ---
// Applicazione sulla faccia obliqua
const Cobl = [0.82, 0.96];
const nEnd = vadd(Cobl, polar(2.35, 34));
const tEnd = vadd(Cobl, polar(1.75, 19));

arrow(Cobl, nEnd, ARROW_NORM);
arrow(Cobl, tEnd, ARROW_STRESS);

// Vettore t_x sulla faccia posteriore (x = 0)
const txStart = vadd(mid(Az, Ay, 0.34), [0.06, 0.12]);
const txEnd = vadd(txStart, polar(1.35, 53));
arrow(txStart, txEnd, ARROW_STRESS);

// Vettore t_y sulla faccia laterale sinistra (y = 0)
const tyStart = vadd(mid(Ax, Az, 0.68), [-0.16, 0.02]);
const tyEnd = vadd(tyStart, polar(1.45, 168));
arrow(tyStart, tyEnd, ARROW_STRESS);

// Vettore t_z sulla faccia inferiore (z = 0)
const tzStart = vadd(mid(Ax, Ay, 0.56), [0.02, -0.22]);
const tzEnd = vadd(tzStart, polar(1.25, -43));
arrow(tzStart, tzEnd, ARROW_STRESS);

// Forza di volume Phi_V applicata in P
const phiStart = [0, -0.10];
const phiEnd = [0, -1.62];
arrow(phiStart, phiEnd, ARROW_LOAD);

// --- Livello 6: etichette ---
label("$z$", Zend, { anchor: "right", dx: 0.16, dy: -0.05, size: 9, color: COL_BLACK });
label("$y$", Yend, { anchor: "below", dx: -0.12, dy: -0.16, size: 9, color: COL_BLACK });
label("$x$", Xend, { anchor: "below-right", dx: 0.16, dy: -0.08, size: 9, color: COL_BLACK });
label("$P$", O, { anchor: "above-right", dx: 0.15, dy: 0.14, size: 9, color: COL_BLACK });

label("$dif A$", dAStart, { anchor: "above-left", dx: -0.05, dy: 0.08, size: 9, color: COL_BLACK });

label("$bold(n)$", nEnd, { anchor: "above-right", dx: 0.12, dy: 0.08, size: 9, color: COL_NORM });
label("$bold(t)$", tEnd, { anchor: "right", dx: 0.16, dy: -0.04, size: 9, color: COL_STRESS });

label("$bold(t)_x$", perp(txStart, txEnd, 0.24, 0.65), { anchor: "left", size: 9, color: COL_STRESS });
label("$bold(t)_y$", mid(tyStart, tyEnd, 0.62), { anchor: "below", dy: -0.22, size: 9, color: COL_STRESS });
label("$bold(t)_z$", perp(tzStart, tzEnd, 0.26, 0.35), { anchor: "above-right", size: 9, color: COL_STRESS });

label("$bold(Phi)_V$", phiEnd, { anchor: "below", dy: -0.16, size: 9, color: COL_LOAD });
```)
