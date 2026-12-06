// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cAxis = "#334155";
const cCurve = "#1d4ed8";
const cMin = "#15803d";

axes(-3.4, 3.5, -1.05, 2.25, {
  xStep: false,
  yStep: false,
  stroke: cAxis,
  width: 0.8,
  headSize: 0.16,
});

const s = 1.55;
const a = 1.35;
plot(y => a * (2 * (y / s) ** 2 - (y / s) ** 4), -2.38, 2.38, {
  samples: 240,
  stroke: cCurve,
  width: 1.25,
});

circle(0, 0, 0.085, { fill: cMin, stroke: "white", width: 0.6 });

label("$y$", [3.5, 0], { anchor: "right", dx: 0.1, color: cAxis });
label("$z$", [0, 2.25], { anchor: "right", dx: 0.12, dy: -0.05, color: cAxis });
```)