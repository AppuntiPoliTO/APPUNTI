// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const S = 2.1;

axes(-3.5, 3.6, -3.3, 3.4, {
  xStep: false,
  yStep: false,
  stroke: "#333333",
  width: 0.7,
  headSize: 0.16,
});

// lati superiore e inferiore (sottili)
line(-S, S, S, S, { stroke: "#1a5fb4", width: 0.8 });
line(-S, -S, S, -S, { stroke: "#1a5fb4", width: 0.8 });

// lati sinistro e destro (spessi)
line(-S, -S, -S, S, { stroke: "#1a5fb4", width: 2.6, cap: "square" });
line(S, -S, S, S, { stroke: "#1a5fb4", width: 2.6, cap: "square" });

// punto sul bordo destro
circle([S, 0.38 * S], 0.14, { fill: "#1a5fb4", stroke: null });
```)
