// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const E = [0, 0];
const rNode = 0.08;
const lenED = 3.35;
const lenAE = 3.35;
const lenBE = 3.35;
const lenAux = 2.6;
const rArc = 0.90;

const C_NODE = "#000000";
const C_AXIAL = "#2e6b3e";
const C_AUX = "#666666";

line([-lenAux, 0], [-rNode, 0], { stroke: C_AUX, width: 0.65, dash: "dashed" });

arc(E[0], E[1], rArc, 180, 225, { stroke: C_AUX, width: 0.65 });
arc(E[0], E[1], rArc, 315, 360, { stroke: C_AUX, width: 0.65 });

arrow([rNode, 0], [lenED, 0], {
  stroke: C_AXIAL,
  width: 1.0,
  headSize: 0.17,
  headAngle: 24
});

arrow(polar(rNode, 225, E), polar(lenAE, 225, E), {
  stroke: C_AXIAL,
  width: 1.0,
  headSize: 0.17,
  headAngle: 24
});

arrow(polar(rNode, 315, E), polar(lenBE, 315, E), {
  stroke: C_AXIAL,
  width: 1.0,
  headSize: 0.17,
  headAngle: 24
});

circle(E, rNode, { fill: "white", stroke: C_NODE, width: 0.95 });

label("$E$", E, { anchor: "above", dy: 0.33, size: 8.5, color: C_NODE });
label("$F_(E D)$", [lenED, 0], { anchor: "right", dx: 0.28, size: 8.5, color: C_AXIAL });
label("$F_(A E)$", polar(lenAE, 225, E), { anchor: "below-left", dx: -0.22, dy: -0.22, size: 8.5, color: C_AXIAL });
label("$F_(B E)$", polar(lenBE, 315, E), { anchor: "below-right", dx: 0.22, dy: -0.22, size: 8.5, color: C_AXIAL });

label("$45°$", polar(1.42, 202.5, E), { anchor: "center", size: 8.5, color: C_AUX });
label("$45°$", polar(1.42, 337.5, E), { anchor: "center", size: 8.5, color: C_AUX });
```)
