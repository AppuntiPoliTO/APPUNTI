// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const alpha = 26;
const Lz = 5.0;
const Ly = 3.2;
const La = 4.6;
const Lb = 3.15;
const rAlpha = 2.35;

const P = [-1.85, 0.85];
const dAw = 0.50;
const dAh = 0.38;

const O = [0, 0];
const zEnd = [-Lz, 0];
const yEnd = [0, Ly];
const aEnd = polar(La, 180 + alpha);
const bEnd = polar(Lb, 90 + alpha);

const ea = polar(1, 180 + alpha);
const eb = polar(1, 90 + alpha);
const Pz = [P[0], 0];
const Py = [0, P[1]];
const Pa = vmul(ea, P[0] * ea[0] + P[1] * ea[1]);
const Pb = vmul(eb, P[0] * eb[0] + P[1] * eb[1]);

const HEAD = { headSize: 0.14, headAngle: 24 };
const ST_SECTION = { fill: "#e6e6e6", stroke: "#000000", width: 1.0 };
const ST_AXIS_ZY = { stroke: "#000000", width: 0.9, ...HEAD };
const ST_AXIS_AB = { stroke: "#1f4e8c", width: 0.9, ...HEAD };
const ST_PROJ_ZY = { stroke: "#666666", width: 0.5, dash: "dashed" };
const ST_PROJ_AB = { stroke: "#1f4e8c", width: 0.5 };
const ST_ARC = { stroke: "#1f4e8c", width: 0.5, ...HEAD };

// --- Contorno della sezione A ---
const blobCx = -1.05;
const blobCy = 0.35;
const blobRx = 3.15;
const blobRy = 1.92;
const blobPt = (t) => {
  const rMod = 1 + 0.05 * Math.cos(2 * t - 0.5) + 0.04 * Math.sin(3 * t + 0.4) - 0.03 * Math.cos(t + 0.3);
  return [blobCx + blobRx * rMod * Math.cos(t), blobCy + blobRy * rMod * Math.sin(t)];
};

parametric(blobPt, 0, 2 * Math.PI, { samples: 180, closed: true, ...ST_SECTION });

// --- Elemento dA e proiezioni ortogonali ---
rect(P[0] - dAw / 2, P[1] - dAh / 2, dAw, dAh, { fill: "#d0e1f9", stroke: "#000000", width: 0.6 });

line(P, Pz, ST_PROJ_ZY);
line(P, Py, ST_PROJ_ZY);
line(P, Pa, ST_PROJ_AB);
line(P, Pb, ST_PROJ_AB);

// --- Assi cartesiani (z, y) e ruotati (a, b) ---
arrow(O, zEnd, ST_AXIS_ZY);
arrow(O, yEnd, ST_AXIS_ZY);
arrow(O, aEnd, ST_AXIS_AB);
arrow(O, bEnd, ST_AXIS_AB);

// --- Arco angolo alpha ---
arcArrow(0, 0, rAlpha, 180, 180 + alpha, ST_ARC);

// --- Etichette ---
label("$A$", blobPt(rad(38)), { anchor: "above-right", dx: 0.16, dy: 0.14, size: 9, color: "#000000" });
label("$O$", O, { anchor: "below-right", dx: 0.15, dy: -0.15, size: 9, color: "#000000" });
label("$z$", zEnd, { anchor: "above", dy: 0.16, size: 9, color: "#000000" });
label("$y$", yEnd, { anchor: "right", dx: 0.16, size: 9, color: "#000000" });
label("$a$", aEnd, { anchor: "below-right", dx: 0.12, dy: -0.15, size: 9, color: "#000000" });
label("$b$", bEnd, { anchor: "left", dx: -0.16, dy: 0.06, size: 9, color: "#000000" });
label("$alpha$", polar(rAlpha, 180 + alpha / 2), { anchor: "left", dx: -0.18, size: 9, color: "#000000" });
label("$dif A$", [P[0] - dAw / 2, P[1]], { anchor: "left", dx: -0.16, size: 9, color: "#1f4e8c" });
```)
