// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const L = 2.6;

// riempimento del dominio triangolare D
polygon([[0, 0], [L, 0], [0, L]], { fill: "#dbeafe", stroke: null });

// assi cartesiani
axes(-0.8, 5.4, -0.8, 3.7, {
  xStep: false,
  yStep: false,
  xLabel: "$x$",
  yLabel: "$y$",
  headSize: 0.14,
  width: 0.75,
  stroke: "#334155",
});

// contorno del dominio e vertici
line([0, 0], [L, 0], { stroke: "#1d4ed8", width: 1.05 });
line([0, 0], [0, L], { stroke: "#1d4ed8", width: 1.05 });
line([L, 0], [0, L], { stroke: "#15803d", width: 1.15 });
for (const p of [[0, 0], [L, 0], [0, L]]) {
  circle(p, 0.065, { fill: "#475569", stroke: null });
}

// etichette
label("$1$", L, 0, { anchor: "below", dy: -0.10, size: 10, color: "#475569" });
label("$1$", 0, L, { anchor: "left", dx: -0.12, size: 10, color: "#475569" });
label("$D$", L / 3, L / 3, { anchor: "center", size: 11, color: "#1d4ed8" });
label("$y = 1 - x$", 1.48, 1.48, { anchor: "above-right", size: 9.5, color: "#15803d" });
```)