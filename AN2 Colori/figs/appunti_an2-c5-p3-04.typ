// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 2.6;
const r = s * Math.SQRT2;
const p11 = [s, s];
const pTop = [0, r];
const g1Col = "#15803d";
const g2Col = "#b91c1c";
const g3Col = "#1d4ed8";
const ptCol = "#475569";
const axisCol = "#334155";

// assi cartesiani
axes(-2.3, 4.7, -1.1, 4.6, {
  xStep: false,
  yStep: false,
  stroke: axisCol,
  width: 0.65,
  headSize: 0.14,
});

// proiezione di (1, 1) sull'asse orizzontale
line(p11, [s, 0], {
  stroke: ptCol,
  width: 0.55,
  dash: "dashed",
});

// curve gamma_1, gamma_2, gamma_3
line([0, 0], p11, { stroke: g1Col, width: 1.25, cap: "round" });
arc(0, 0, r, 45, 90, { stroke: g2Col, width: 1.25, cap: "round" });
line([0, 0], pTop, { stroke: g3Col, width: 1.25, cap: "round" });

// punto (1, 1)
circle(p11, 0.068, { fill: ptCol, stroke: null });

// richiami ed etichette delle curve
const g1Tip = perp([0, 0], p11, -0.14, 0.52);
const g1Tail = perp([0, 0], p11, -0.62, 0.52);
arrow(g1Tail, g1Tip, { stroke: g1Col, width: 0.6, headSize: 0.11 });
label("$gamma_1$", g1Tail, {
  anchor: "below-right",
  dx: 0.02,
  dy: -0.02,
  color: g1Col,
});

const g2Tip = polar(r + 0.14, 67.5);
const g2Tail = polar(r + 0.62, 67.5);
arrow(g2Tail, g2Tip, { stroke: g2Col, width: 0.6, headSize: 0.11 });
label("$gamma_2$", g2Tail, {
  anchor: "above-right",
  dx: 0.02,
  dy: 0.02,
  color: g2Col,
});

const g3Tip = [-0.14, r * 0.5];
const g3Tail = [-0.72, r * 0.5];
arrow(g3Tail, g3Tip, { stroke: g3Col, width: 0.6, headSize: 0.11 });
label("$gamma_3$", g3Tail, {
  anchor: "left",
  dx: -0.06,
  color: g3Col,
});

// etichette dei punti
label("$1$", [s, 0], { anchor: "below", dy: -0.12, color: ptCol });
label("$(1, 1)$", p11, { anchor: "right", dx: 0.14, color: ptCol });
```)