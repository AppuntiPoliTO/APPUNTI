// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const theta = 23;
const P0 = [0, 0];
const Ph = polar(1.65, theta);

// assi cartesiani
axes(-1.8, 5.2, -1.0, 3.0, {
  xStep: false,
  yStep: false,
  stroke: "#334155",
  width: 0.75,
  headSize: 0.14,
});

// retta per P0 parallela a v
const lineStart = polar(-0.9, theta);
const lineEnd = polar(4.1, theta);
line(lineStart, lineEnd, { stroke: "#1d4ed8", width: 0.95 });

// versori v paralleli alla retta
const v1a = [3.6, 2.2];
const v1b = vadd(v1a, polar(1.2, theta));
arrow(v1a, v1b, { stroke: "#1d4ed8", width: 0.95, headSize: 0.15 });

const v2a = [2.6, 0.62];
const v2b = vadd(v2a, polar(1.1, theta));
arrow(v2a, v2b, { stroke: "#1d4ed8", width: 0.95, headSize: 0.15 });

// punti P0 e P0 + h v
circle(P0, 0.055, { fill: "#1d4ed8", stroke: "white", width: 0.6 });
circle(Ph, 0.055, { fill: "#1d4ed8", stroke: "white", width: 0.6 });

// etichette
label("$P_0$", P0, { anchor: "below-left", dx: -0.08, dy: -0.08, size: 9.5 });
label("$P_0 + h arrow(v)$", perp(P0, Ph, 0.15, 1.0), { anchor: "above-left", size: 9.5 });
label("$arrow(v)$", perp(v1a, v1b, -0.1, 0.55), { anchor: "below-right", dx: 0.02, dy: -0.02, size: 9.5 });
label("$arrow(v)$", perp(v2a, v2b, -0.1, 0.55), { anchor: "below-right", dx: 0.02, dy: -0.02, size: 9.5 });
```)
