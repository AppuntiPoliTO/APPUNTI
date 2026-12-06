// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const r = 2;
const axisCol = "#334155";
const g1Col = "#b91c1c";
const g2Col = "#15803d";
const ptCol = "#475569";

// Assi cartesiani
style({ stroke: axisCol, width: 0.7 });
arrow([-3.3, 0], [3.3, 0], { headSize: 0.14 });
arrow([0, -1.2], [0, 3.2], { headSize: 0.14 });

// Semicirconferenza gamma_1 e segmento gamma_2
arc(0, 0, r, 0, 180, { stroke: g1Col, width: 1.4, cap: "round" });
line([-r, 0], [r, 0], { stroke: g2Col, width: 1.4, cap: "round" });

// Estremi
circle([-r, 0], 0.055, { fill: ptCol, stroke: null });
circle([r, 0], 0.055, { fill: ptCol, stroke: null });

// Etichette
label("$-2$", [-r, 0], { anchor: "below", dy: -0.12, color: ptCol });
label("$2$", [r, 0], { anchor: "below", dy: -0.12, color: ptCol });
label("$gamma_1$", polar(r, 45), { anchor: "above-right", dx: 0.10, dy: 0.10, color: g1Col });
label("$gamma_2$", [-0.9, 0], { anchor: "below", dy: -0.14, color: g2Col });
```)