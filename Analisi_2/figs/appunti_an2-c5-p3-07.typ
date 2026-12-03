// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const r = 2.1;
const curveColor = "#1f5fa8";

// dominio D
arc(0, 0, r, -90, 90, {
  mode: "chord",
  fill: "#1f5fa814",
  stroke: null,
});

// assi cartesiani
axes(-2.8, 3.9, -2.9, 2.9, {
  xStep: false,
  yStep: false,
  stroke: "#444444",
  width: 0.6,
  headSize: 0.14,
});

// bordo orientato gamma_1 (arco semicircolare in senso antiorario)
arcArrow(0, 0, r, -90, 35, {
  stroke: curveColor,
  width: 1.2,
  headSize: 0.18,
});
arc(0, 0, r, 35, 90, {
  stroke: curveColor,
  width: 1.2,
});

// bordo orientato gamma_2 (segmento verticale verso il basso)
arrow([0, r], [0, 0.48 * r], {
  stroke: curveColor,
  width: 1.2,
  headSize: 0.18,
});
line([0, 0.48 * r], [0, -r], {
  stroke: curveColor,
  width: 1.2,
});

// richiami ed etichette
const g1Tip = polar(r + 0.16, 52);
const g1Tail = [r + 0.35, r * 0.98];
arrow(g1Tail, g1Tip, {
  stroke: curveColor,
  width: 0.55,
  headSize: 0.11,
});
label("$gamma_1$", g1Tail, {
  anchor: "above-right",
  dx: 0.06,
  dy: 0.02,
  color: curveColor,
});

const g2Tip = [-0.16, 0.26 * r];
const g2Tail = [-1.15, 0.26 * r];
arrow(g2Tail, g2Tip, {
  stroke: curveColor,
  width: 0.55,
  headSize: 0.11,
});
label("$gamma_2$", g2Tail, {
  anchor: "left",
  dx: -0.08,
  color: curveColor,
});

label("$D$", [0.42 * r, 0.28 * r], {
  anchor: "center",
  color: curveColor,
});
```)
