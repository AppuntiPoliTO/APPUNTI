// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const S = 2.2;

axes(-3.5, 3.8, -3.3, 3.5, {
  xStep: false,
  yStep: false,
  stroke: "#333333",
  width: 0.7,
  headSize: 0.16,
});

rect(-S, -S, 2 * S, 2 * S, {
  stroke: "#1a5fb4",
  width: 1.0,
});

label("$1$", [0, S], { anchor: "above-left", dx: -0.08, dy: 0.08 });
label("$1$", [S, 0], { anchor: "below-right", dx: 0.08, dy: -0.08 });

const pt = [S, 0.42 * S];
const r = 0.21 * S;

circle(pt, r, { stroke: "#1a5fb4", width: 0.9 });
circle(pt, 0.075, { fill: "#1a5fb4", stroke: null });

arrow(polar(r + 1.25, 38, pt), polar(r + 0.03, 38, pt), {
  stroke: "#1a5fb4",
  width: 0.85,
  headSize: 0.16,
});
```)
