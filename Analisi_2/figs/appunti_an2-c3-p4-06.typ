// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 2.0;
const blue = "#1a4d8f";

const N = [0, s];
const E = [s, 0];
const S = [0, -s];
const W = [-s, 0];

// riempimento e tratteggio del dominio |x| + |y| <= 1
polygon([N, E, S, W], { fill: "#1a4d8f18", stroke: null });

const m = 2;
const step = 0.52;
for (let b = -2 * s + 0.35; b <= 2 * s - 0.35; b += step) {
  const xMin = Math.max(-(s + b) / (1 + m), -(s + b) / (m - 1));
  const xMax = Math.min((s - b) / (1 + m), (s - b) / (m - 1));
  if (xMax - xMin > 0.03) {
    line([xMin, m * xMin + b], [xMax, m * xMax + b], { stroke: blue, width: 0.5 });
  }
}

// assi cartesiani
axes(-3.6, 3.6, -3.0, 3.2, {
  xStep: false,
  yStep: false,
  xLabel: "$x$",
  yLabel: "$y$",
  stroke: "#444444",
  width: 0.6,
  headSize: 0.14
});

// contorno del dominio
polygon([N, E, S, W], { stroke: blue, width: 1.0 });

// etichette dei lati
label("$y = x + 1$", mid(W, N), { anchor: "above-left", dx: -0.06, dy: 0.06, color: blue });
label("$y = 1 - x$", mid(N, E), { anchor: "above-right", dx: 0.06, dy: 0.06, color: blue });
label("$y = x - 1$", mid(S, E), { anchor: "below-right", dx: 0.06, dy: -0.06, color: blue });
```)
