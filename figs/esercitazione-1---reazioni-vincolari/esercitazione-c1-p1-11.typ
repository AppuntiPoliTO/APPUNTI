// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e proiezione 3D ---
const S = 1.9;
const kx = 0.92;
const ky = 0.82;
const angX = 18;
const angY = 154;

const ex = [S * kx * Math.cos(rad(angX)), S * kx * Math.sin(rad(angX))];
const ey = [S * ky * Math.cos(rad(angY)), S * ky * Math.sin(rad(angY))];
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
const C_FORCE = "#8c3824";

const ST_STRUCT = { stroke: C_BLACK, width: 1.3, join: "round", cap: "round" };
const ST_AXIS = { stroke: C_AXIS, width: 0.8, headSize: 0.15, headAngle: 25 };
const ST_FORCE = { stroke: C_FORCE, width: 1.0, headSize: 0.17, headAngle: 24 };

// --- Punti notevoli ---
const D = P(0, 0, 0);
const C = P(0, 0, 3.0);
const B = P(-1.5, 0, 3.0);
const A = P(-1.5, 0, 2.5);

const axisLen = 0.55;
const xEnd = P(axisLen, 0, 0);
const yEnd = P(0, axisLen, 0);
const zEnd = P(0, 0, axisLen);

const dPlate = 0.15;
const basePlate = [
  P(-dPlate, -dPlate, 0),
  P(dPlate, -dPlate, 0),
  P(dPlate, dPlate, 0),
  P(-dPlate, dPlate, 0)
];

// --- Base incastrata e struttura ---
polygon(basePlate, { fill: "#eaeaea", stroke: C_BLACK, width: 0.65, join: "round" });
polyline([D, C, B, A], ST_STRUCT);

// --- Terna destrorsa in D ---
arrow(D, xEnd, ST_AXIS);
arrow(D, yEnd, ST_AXIS);
arrow(D, zEnd, { stroke: C_AXIS, width: 0.8, headSize: 0.17, headAngle: 28 });

// --- Forze applicate in A ---
const lenF = 1.25;
const fyDir = vnorm(ey);
const pFyEnd = vadd(A, vmul(fyDir, lenF));
const pFzEnd = [A[0], A[1] - lenF];

arrow(A, pFyEnd, ST_FORCE);
arrow(A, pFzEnd, ST_FORCE);

// --- Quote ---
push();
style({ stroke: C_BLACK, width: 0.55 });
dimension(C, D, '$3.0 "m"$', {
  offset: 1.45,
  extension: 0.12,
  gap: 0.08,
  headSize: 0.12,
  labelOpts: { anchor: "right", dx: 0.10, size: 9, color: C_BLACK }
});
dimension(B, C, '$1.5 "m"$', {
  offset: 0.52,
  extension: 0.12,
  gap: 0.08,
  headSize: 0.12,
  labelOpts: { anchor: "above", dy: 0.08, size: 9, color: C_BLACK }
});
dimension(B, A, '$0.5 "m"$', {
  offset: 0.48,
  extension: 0.12,
  gap: 0.08,
  headSize: 0.11,
  labelOpts: { anchor: "right", dx: 0.10, size: 9, color: C_BLACK }
});
pop();

// --- Etichette ---
label("$D$", P(-dPlate, -dPlate, 0), { anchor: "below", dy: -0.08, size: 9, color: C_BLACK });
label("$C$", C, { anchor: "above-right", dx: 0.12, dy: 0.10, size: 9, color: C_BLACK });
label("$B$", B, { anchor: "left", dx: -0.15, dy: -0.02, size: 9, color: C_BLACK });
label("$A$", A, { anchor: "below-left", dx: -0.12, dy: -0.08, size: 9, color: C_BLACK });

label("$x$", xEnd, { anchor: "above-right", dx: 0.07, dy: 0.03, size: 9, color: C_AXIS });
label("$y$", yEnd, { anchor: "above-left", dx: -0.06, dy: 0.04, size: 9, color: C_AXIS });
label("$z$", zEnd, { anchor: "right", dx: 0.12, dy: -0.02, size: 9, color: C_AXIS });

label("$F_y$", perp(A, pFyEnd, -0.16, 0.55), { anchor: "above", size: 9, color: C_FORCE });
label("$F_z$", mid(A, pFzEnd), { anchor: "right", dx: 0.10, size: 9, color: C_FORCE });
```)
