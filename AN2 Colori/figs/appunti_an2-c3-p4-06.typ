// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 2.0;
const domCol = "#1d4ed8";
const pairA = "#15803d"; // y - x = +-1
const pairB = "#b91c1c"; // x + y = +-1

const N = [0, s];
const E = [s, 0];
const S = [0, -s];
const W = [-s, 0];

// riempimento e tratteggio del dominio |x| + |y| <= 1
polygon([N, E, S, W], { fill: "#dbeafe", fillOpacity: 0.5, stroke: null });

const m = 2;
const step = 0.52;
for (let b = -2 * s + 0.35; b <= 2 * s - 0.35; b += step) {
  const xMin = Math.max(-(s + b) / (1 + m), -(s + b) / (m - 1));
  const xMax = Math.min((s - b) / (1 + m), (s - b) / (m - 1));
  if (xMax - xMin > 0.03) {
    line([xMin, m * xMin + b], [xMax, m * xMax + b], { stroke: domCol, width: 0.45, opacity: 0.5 });
  }
}

// assi cartesiani
axes(-3.6, 3.6, -3.0, 3.2, {
  xStep: false,
  yStep: false,
  xLabel: "$x$",
  yLabel: "$y$",
  stroke: "#334155",
  width: 0.65,
  headSize: 0.14
});

// lati colorati per coppie parallele
line(W, N, { stroke: pairA, width: 1.15 });
line(S, E, { stroke: pairA, width: 1.15 });
line(N, E, { stroke: pairB, width: 1.15 });
line(W, S, { stroke: pairB, width: 1.15 });

// vertici
for (const p of [N, E, S, W]) {
  circle(p, 0.055, { fill: "#475569", stroke: null });
}

// etichette dei lati
label("$y = x + 1$", mid(W, N), { anchor: "above-left", dx: -0.06, dy: 0.06, color: pairA });
label("$y = 1 - x$", mid(N, E), { anchor: "above-right", dx: 0.06, dy: 0.06, color: pairB });
label("$y = x - 1$", mid(S, E), { anchor: "below-right", dx: 0.06, dy: -0.06, color: pairA });
label("$D$", [0.35, -0.35], { anchor: "center", color: domCol });
```)