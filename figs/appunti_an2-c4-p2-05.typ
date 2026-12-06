// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisCol = "#334155";
const rhoCol = "#475569";
const phiCol = "#b91c1c";
const thetaCol = "#15803d";
const auxCol = "#1d4ed8";

const ex = polar(0.7, -135);
const proj = (x, y, z) => [y + x * ex[0], z + x * ex[1]];

const x0 = 3.5, y0 = 3.8, z0 = 4.3;
const O = proj(0, 0, 0);
const Xtip = proj(4.8, 0, 0);
const Ytip = proj(0, 5.2, 0);
const Ztip = proj(0, 0, 5.4);
const X0 = proj(x0, 0, 0);
const Y0 = proj(0, y0, 0);
const Z0 = proj(0, 0, z0);
const Q = proj(x0, y0, 0);
const P = proj(x0, y0, z0);

// assi coordinati
style({ stroke: axisCol, width: 0.75 });
arrow(O, Xtip, { headSize: 0.16 });
arrow(O, Ytip, { headSize: 0.16 });
arrow(O, Ztip, { headSize: 0.16 });

// proiezioni tratteggiate
style({ stroke: "#64748b", width: 0.55, dash: "dashed" });
line(X0, Q);
line(Y0, Q);
line(Z0, P);

// raggi e verticale
line(O, P, { stroke: rhoCol, width: 1.3 });
line(O, Q, { stroke: auxCol, width: 0.95 });
line(Q, P, { stroke: auxCol, width: 0.95 });

// angoli
const opDeg = deg(Math.atan2(P[1], P[0]));
const oqDeg = deg(Math.atan2(Q[1], Q[0]));
arcArrow(O[0], O[1], 1.35, 90, opDeg, { stroke: phiCol, headSize: 0.14, width: 0.9 });
arcArrow(O[0], O[1], 1.0, -135, oqDeg, { stroke: thetaCol, headSize: 0.14, width: 0.9 });

// punti
circle(P, 0.065, { fill: auxCol, stroke: null });
circle(Q, 0.058, { fill: auxCol, stroke: null });

// etichette
label("$x$", Xtip, { anchor: "below-right", dx: 0.04, dy: -0.04, color: axisCol });
label("$y$", Ytip, { anchor: "below-right", dx: 0.04, dy: -0.05, color: axisCol });
label("$z$", Ztip, { anchor: "left", dx: -0.1, color: axisCol });

label("$x$", X0, { anchor: "left", dx: -0.1, color: axisCol });
label("$y$", Y0, { anchor: "above", dy: 0.08, color: axisCol });
label("$z$", Z0, { anchor: "left", dx: -0.1, color: axisCol });

label("$P = (x, y, z)$", P, { anchor: "above-right", dx: 0.12, dy: 0.08, color: auxCol });
label("$Q = (x, y, 0)$", Q, { anchor: "right", dx: 0.14, color: auxCol });
label("$rho$", perp(O, P, -0.12, 0.55), { anchor: "below-right", color: rhoCol });
label("$phi$", polar(1.48, (90 + opDeg) / 2), { anchor: "above-right", color: phiCol });
label("$theta$", polar(1.12, (-135 + oqDeg) / 2), { anchor: "below", color: thetaCol });
```)