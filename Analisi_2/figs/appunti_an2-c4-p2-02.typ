// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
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
style({ stroke: "#222222", width: 0.85 });
arrow(O, xAxisEnd, { headSize: 0.15 });
arrow(O, yAxisEnd, { headSize: 0.15 });
arrow(O, zAxisEnd, { headSize: 0.15 });

// proiezioni nel piano xy
line(Px0, Q, { stroke: "#555555", width: 0.6, dash: "dashed" });
line(Py0, Q, { stroke: "#555555", width: 0.6, dash: "dashed" });

// raggio polare e altezza
line(O, Q, { stroke: "#1d4ed8", width: 1.3 });
line(Q, P, { stroke: "#222222", width: 0.85 });

// angolo theta
const qDeg = deg(Math.atan2(Q[1], Q[0]));
const thetaR = 0.72;
arcArrow(O[0], O[1], thetaR, xDeg, qDeg, { stroke: "#1d4ed8", width: 0.75, headSize: 0.12 });

// punti
for (const pt of [Px0, Q, P]) {
  circle(pt, 0.055, { fill: "#1d4ed8", stroke: null });
}

// etichette
label("$x$", xAxisEnd, { anchor: "below-left", dx: -0.05, dy: -0.05 });
label("$y$", yAxisEnd, { anchor: "above", dy: 0.08 });
label("$P = (x, y, z)$", P, { anchor: "above-right", dx: 0.08, dy: 0.08, color: "#1d4ed8" });
label("$Q(x, y, 0)$", Q, { anchor: "below-right", dx: 0.1, dy: -0.02, color: "#1d4ed8" });
label("$theta$", polar(thetaR, (xDeg + qDeg) / 2), { anchor: "below", dy: -0.08, color: "#1d4ed8" });
label("$rho$", perp(O, Q, 0.12, 0.55), { anchor: "above-right", dx: 0.02, dy: 0.02, color: "#1d4ed8" });
```)
