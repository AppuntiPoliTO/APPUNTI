// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
axes(-3.4, 3.5, -1.05, 2.25, {
  xStep: false,
  yStep: false,
  stroke: "#222222",
  width: 0.8,
  headSize: 0.16,
});

const s = 1.55;
const a = 1.35;
plot(y => a * (2 * (y / s) ** 2 - (y / s) ** 4), -2.38, 2.38, {
  samples: 240,
  stroke: "#1565c0",
  width: 1.2,
});

circle(0, 0, 0.08, { fill: "#1565c0", stroke: null });

label("$y$", [3.5, 0], { anchor: "right", dx: 0.1 });
label("$z$", [0, 2.25], { anchor: "right", dx: 0.12, dy: -0.05 });
```)
