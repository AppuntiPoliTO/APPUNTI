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
polygon([[0, 0], [L, 0], [0, L]], { fill: null, stroke: "#1d4ed8", width: 0.95 });
for (const p of [[0, 0], [L, 0], [0, L]]) {
  circle(p, 0.065, { fill: "#1d4ed8", stroke: null });
}

// etichette
label("$1$", L, 0, { anchor: "below", dy: -0.10, size: 10, color: "#1e3a8a" });
label("$D$", L / 3, L / 3, { anchor: "center", size: 11, color: "#1e3a8a" });
```)
