// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisCol = "#334155";
const rhoCol = "#475569";
const thetaCol = "#15803d";
const zCol = "#b91c1c";
const ptCol = "#1d4ed8";

const O = [0, 0];
const xDeg = -135;
const ex = polar(0.75, xDeg);
const ey = [1, 0];
const proj = (x, y, z = 0) => [x * ex[0] + y * ey[0], x * ex[1] + y * ey[1] + z];

const px = 3.2;
const py = 3.6;
const pz = 3.5;

const xAxisEnd = proj(3.9, 0, 0);
const yAxisEnd = proj(0, 4.4, 0);
const zAxisEnd = proj(0, 0, 2.4);

const Px0 = proj(px, 0, 0);
const Py0 = proj(0, py, 0);
const Q = proj(px, py, 0);
const P = proj(px, py, pz);

// assi
style({ stroke: axisCol, width: 0.8 });
arrow(O, xAxisEnd, { headSize: 0.15 });
arrow(O, yAxisEnd, { headSize: 0.15 });
arrow(O, zAxisEnd, { headSize: 0.15 });

// proiezioni nel piano xy
line(Px0, Q, { stroke: "#64748b", width: 0.6, dash: "dashed" });
line(Py0, Q, { stroke: "#64748b", width: 0.6, dash: "dashed" });

// raggio polare e altezza
line(O, Q, { stroke: rhoCol, width: 1.3 });
line(Q, P, { stroke: zCol, width: 1.05 });

// angolo theta
const qDeg = deg(Math.atan2(Q[1], Q[0]));
const thetaR = 0.72;
arcArrow(O[0], O[1], thetaR, xDeg, qDeg, { stroke: thetaCol, width: 0.9, headSize: 0.13 });

// punti
circle(Px0, 0.048, { fill: axisCol, stroke: null });
circle(Q, 0.06, { fill: rhoCol, stroke: null });
circle(P, 0.065, { fill: ptCol, stroke: null });

// etichette
label("$x$", xAxisEnd, { anchor: "below-left", dx: -0.05, dy: -0.05, color: axisCol });
label("$y$", yAxisEnd, { anchor: "above", dy: 0.08, color: axisCol });
label("$z$", zAxisEnd, { anchor: "left", dx: -0.1, color: axisCol });
label("$P = (x, y, z)$", P, { anchor: "above-right", dx: 0.08, dy: 0.08, color: ptCol });
label("$Q(x, y, 0)$", Q, { anchor: "below-right", dx: 0.1, dy: -0.02, color: rhoCol });
label("$theta$", polar(thetaR, (xDeg + qDeg) / 2), { anchor: "below", dy: -0.08, color: thetaCol });
label("$rho$", perp(O, Q, 0.12, 0.55), { anchor: "above-right", dx: 0.02, dy: 0.02, color: rhoCol });
label("$z$", mid(Q, P), { anchor: "right", dx: 0.1, color: zCol });
```)