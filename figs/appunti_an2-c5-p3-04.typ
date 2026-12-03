// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 2.6;
const r = s * Math.SQRT2;
const p11 = [s, s];
const pTop = [0, r];
const curveColor = "#1f5fa8";

// assi cartesiani
axes(-2.3, 4.7, -1.1, 4.6, {
  xStep: false,
  yStep: false,
  stroke: "#444444",
  width: 0.6,
  headSize: 0.14,
});

// proiezione di (1, 1) sull'asse orizzontale
line(p11, [s, 0], {
  stroke: "#666666",
  width: 0.5,
  dash: "dashed",
});

// curve gamma_1, gamma_2, gamma_3
line([0, 0], p11, { stroke: curveColor, width: 1.2, cap: "round" });
arc(0, 0, r, 45, 90, { stroke: curveColor, width: 1.2, cap: "round" });
line([0, 0], pTop, { stroke: curveColor, width: 1.2, cap: "round" });

// punto (1, 1)
circle(p11, 0.065, { fill: curveColor, stroke: null });

// richiami ed etichette delle curve
const g1Tip = perp([0, 0], p11, -0.14, 0.52);
const g1Tail = perp([0, 0], p11, -0.62, 0.52);
arrow(g1Tail, g1Tip, { stroke: curveColor, width: 0.55, headSize: 0.11 });
label("$gamma_1$", g1Tail, {
  anchor: "below-right",
  dx: 0.02,
  dy: -0.02,
  color: curveColor,
});

const g2Tip = polar(r + 0.14, 67.5);
const g2Tail = polar(r + 0.62, 67.5);
arrow(g2Tail, g2Tip, { stroke: curveColor, width: 0.55, headSize: 0.11 });
label("$gamma_2$", g2Tail, {
  anchor: "above-right",
  dx: 0.02,
  dy: 0.02,
  color: curveColor,
});

const g3Tip = [-0.14, r * 0.5];
const g3Tail = [-0.72, r * 0.5];
arrow(g3Tail, g3Tip, { stroke: curveColor, width: 0.55, headSize: 0.11 });
label("$gamma_3$", g3Tail, {
  anchor: "left",
  dx: -0.06,
  color: curveColor,
});

// etichette dei punti
label("$1$", [s, 0], { anchor: "below", dy: -0.12 });
label("$(1, 1)$", p11, { anchor: "right", dx: 0.14 });
```)
