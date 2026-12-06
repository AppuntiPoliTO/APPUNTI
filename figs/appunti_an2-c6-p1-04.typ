// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const curveColor = "#1b4f9c";

const P = [0.8, 0.8];
const M = [2.4, 2.15];
const Q = [4.0, 3.55];

const gamma = path({ stroke: curveColor, width: 1.0, cap: "round" });
gamma
  .moveTo(P[0], P[1])
  .curveTo(1.45, 1.7, 2.4, 0.2, M[0], M[1])
  .curveTo(2.4, 3.95, 3.35, 1.75, Q[0], Q[1]);

arrow(M[0], M[1] - 0.12, M[0], M[1] + 0.12, {
  stroke: curveColor,
  width: 1.0,
  headSize: 0.22,
  headAngle: 26,
});

circle(P, 0.055, { fill: curveColor, stroke: null });
circle(Q, 0.055, { fill: curveColor, stroke: null });

label("$P$", P, { anchor: "below-left", dx: -0.06, dy: -0.06 });
label("$Q$", Q, { anchor: "below-right", dx: 0.1, dy: -0.04 });

label("$F = nabla U$", [4.9, 2.45], { anchor: "west" });
label("$L = U(Q) - U(P)$", [4.9, 1.45], { anchor: "west" });
```)
