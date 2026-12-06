// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// figura sinistra: punto P0 nel piano xy con direzione v
axes(-0.8, 3.2, -0.7, 2.5, {
  xStep: false,
  yStep: false,
  xLabel: "$x$",
  yLabel: "$y$",
  stroke: "#334155",
  width: 0.8,
  headSize: 0.13
});

const P0_L = [1.2, 1.3];
const vEnd = polar(1.4, 18, P0_L);

arrow(P0_L, vEnd, { stroke: "#1e40af", width: 0.95, headSize: 0.14 });
circle(P0_L, 0.06, { fill: "#1e40af", stroke: null });
label("$P_0$", P0_L, { anchor: "below", dy: -0.12 });
label("$arrow(v)$", perp(P0_L, vEnd, 0.14), { anchor: "above" });

// figura destra: fascio di direzioni uscenti da P0
const P0_R = [6.3, 1.1];
const dirs = [
  [92, 1.15],
  [48, 1.25],
  [14, 1.15],
  [202, 1.15],
  [235, 1.25]
];

for (const [ang, len] of dirs) {
  arrow(polar(0.10, ang, P0_R), polar(len, ang, P0_R), {
    stroke: "#1e40af",
    width: 0.95,
    headSize: 0.14
  });
}

circle(P0_R, 0.06, { fill: "#1e40af", stroke: null });
label("$P_0$", P0_R, { anchor: "below-right", dx: 0.14, dy: -0.14 });
```)
