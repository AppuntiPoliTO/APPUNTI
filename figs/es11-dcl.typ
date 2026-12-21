// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e proiezione 3D ---
const S = 1.7;
const angX = 16;
const angY = 154;
const ky = 0.85;

const ux = [Math.cos(rad(angX)), Math.sin(rad(angX))];
const uy = [Math.cos(rad(angY)), Math.sin(rad(angY))];

const ex = [S * ux[0], S * ux[1]];
const ey = [S * ky * uy[0], S * ky * uy[1]];
const ez = [0, S];

function P(x, y, z) {
  return [
    x * ex[0] + y * ey[0] + z * ez[0],
    x * ex[1] + y * ey[1] + z * ez[1]
  ];
}

// --- Colori e stili ---
const C_BLACK = "#000000";
const C_AXIS = "#555555";
const C_POS = "#666666";
const C_FORCE = "#8c3824";
const C_REACT = "#1f4e8c";

const ST_STRUCT = { stroke: C_BLACK, width: 1.2, join: "round", cap: "round" };
const ST_AXIS = { stroke: C_AXIS, width: 0.75, headSize: 0.14, headAngle: 25 };
const ST_FORCE = { stroke: C_FORCE, width: 1.0, headSize: 0.16, headAngle: 24 };
const ST_REACT = { stroke: C_REACT, width: 1.0, headSize: 0.16, headAngle: 24 };

function doubleArrow(p1, p2, opts) {
  const dir = vnorm(vsub(p2, p1));
  const hs = (opts && opts.headSize) || 0.16;
  const p2b = vsub(p2, vmul(dir, hs * 1.15));
  arrow(p1, p2, opts);
  arrow(p1, p2b, opts);
}

// --- Punti notevoli ---
const D = P(0, 0, 0);
const C = P(0, 0, 3.0);
const B = P(-1.5, 0, 3.0);
const A = P(-1.5, 0, 2.5);

// --- Struttura ABCD ---
polyline([D, C, B, A], ST_STRUCT);
circle(D, 0.045, { fill: C_BLACK, stroke: null });

// --- Terna destrorsa in D ---
const xAxisEnd = vadd(D, vmul(ux, 1.80));
const yAxisEnd = vadd(D, vmul(uy, 1.55));
const zAxisEnd = [0, 1.70];

arrow(D, xAxisEnd, ST_AXIS);
arrow(D, yAxisEnd, ST_AXIS);
arrow(D, zAxisEnd, { stroke: C_AXIS, width: 0.75, headSize: 0.17, headAngle: 28 });

// --- Vettore posizione tratteggiato r_DA ---
const dirDA = vnorm(vsub(A, D));
const pREnd = vsub(A, vmul(dirDA, 0.06));
const pRShaftEnd = vsub(pREnd, vmul(dirDA, 0.14));
const pRTipStart = vsub(pREnd, vmul(dirDA, 0.18));

line(D, pRShaftEnd, { stroke: C_POS, width: 0.85, dash: "dashed" });
arrow(pRTipStart, pREnd, { stroke: C_POS, width: 0.85, headSize: 0.15, headAngle: 24 });

// --- Carichi in A ---
const lenF = 1.25;
const pFyEnd = vadd(A, vmul(uy, lenF));
const pFzEnd = [A[0], A[1] - lenF];

arrow(A, pFyEnd, ST_FORCE);
arrow(A, pFzEnd, ST_FORCE);

// --- Reazioni vincolari in D ---
const pRDy1 = vadd(D, vmul(uy, -0.10));
const pRDy2 = vadd(D, vmul(uy, -1.15));
arrow(pRDy1, pRDy2, ST_REACT);

const pRDz1 = [0, -1.05];
const pRDz2 = [0, -0.10];
arrow(pRDz1, pRDz2, ST_REACT);

const nx = [-ux[1], ux[0]];
const pMDx1 = vadd(vmul(ux, 0.45), vmul(nx, 0.18));
const pMDx2 = vadd(vmul(ux, 1.40), vmul(nx, 0.18));
doubleArrow(pMDx1, pMDx2, ST_REACT);

const ny = [-uy[1], uy[0]];
const pMDy1 = vadd(vmul(uy, 0.30), vmul(ny, 0.18));
const pMDy2 = vadd(vmul(uy, 1.25), vmul(ny, 0.18));
doubleArrow(pMDy1, pMDy2, ST_REACT);

const pMDz1 = [0.24, 0.60];
const pMDz2 = [0.24, 1.55];
doubleArrow(pMDz1, pMDz2, ST_REACT);

// --- Etichette ---
label("$A$", A, { anchor: "below-left", dx: -0.12, dy: -0.08, size: 8.5, color: C_BLACK });
label("$D$", D, { anchor: "below-left", dx: -0.13, dy: -0.08, size: 8.5, color: C_BLACK });

label("$x$", xAxisEnd, { anchor: "above-right", dx: 0.06, dy: 0.03, size: 8.5, color: C_AXIS });
label("$y$", yAxisEnd, { anchor: "above-left", dx: -0.06, dy: 0.03, size: 8.5, color: C_AXIS });
label("$z$", zAxisEnd, { anchor: "left", dx: -0.12, dy: -0.02, size: 8.5, color: C_AXIS });

label("$bold(r)_(D A)$", perp(D, A, -0.15, 0.52), { anchor: "right", dx: 0.04, size: 8.5, color: C_POS });

label("$F_y$", perp(A, pFyEnd, -0.15, 0.55), { anchor: "above", size: 8.5, color: C_FORCE });
label("$F_z$", mid(A, pFzEnd), { anchor: "right", dx: 0.10, size: 8.5, color: C_FORCE });

label('$R_("D,y")$', pRDy2, { anchor: "right", dx: 0.08, dy: 0.02, size: 8.5, color: C_REACT });
label('$R_("D,z")$', mid(pRDz1, pRDz2, 0.35), { anchor: "left", dx: -0.11, size: 8.5, color: C_REACT });
label('$M_("D,x")$', perp(pMDx1, pMDx2, 0.13, 0.52), { anchor: "above", size: 8.5, color: C_REACT });
label('$M_("D,y")$', perp(pMDy1, pMDy2, 0.13, 0.50), { anchor: "below-left", size: 8.5, color: C_REACT });
label('$M_("D,z")$', mid(pMDz1, pMDz2, 0.60), { anchor: "right", dx: 0.10, size: 8.5, color: C_REACT });
```)
