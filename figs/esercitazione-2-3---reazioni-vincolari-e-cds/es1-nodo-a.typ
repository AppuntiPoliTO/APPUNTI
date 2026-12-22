// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const A = [0, 0];
const rNode = 0.08;
const lenAB = 5.0;
const lenAE = 3.15;
const lenVA = 1.45;
const rArc = 0.85;

const C_NODE = "#000000";
const C_VA = "#1f4e8c";
const C_AXIAL = "#2e6b3e";
const C_ARC = "#666666";

arc(A[0], A[1], rArc, 0, 45, { stroke: C_ARC, width: 0.65 });

arrow([0, -lenVA], [0, -rNode], {
  stroke: C_VA,
  width: 1.0,
  headSize: 0.17,
  headAngle: 24
});

arrow([rNode, 0], [lenAB, 0], {
  stroke: C_AXIAL,
  width: 1.0,
  headSize: 0.17,
  headAngle: 24
});

arrow(polar(rNode, 45, A), polar(lenAE, 45, A), {
  stroke: C_AXIAL,
  width: 1.0,
  headSize: 0.17,
  headAngle: 24
});

circle(A, rNode, { fill: "white", stroke: C_NODE, width: 0.95 });

label("$A$", A, { anchor: "left", dx: -0.35, size: 8.5, color: C_NODE });
label("$V_A$", [0, -0.78], { anchor: "right", dx: 0.28, size: 8.5, color: C_VA });
label("$F_(A B)$", [lenAB, 0], { anchor: "right", dx: 0.28, size: 8.5, color: C_AXIAL });
label("$F_(A E)$", polar(lenAE, 45, A), { anchor: "above-right", dx: 0.22, dy: 0.22, size: 8.5, color: C_AXIAL });
label("$alpha$", polar(1.32, 22.5, A), { anchor: "center", size: 8.5, color: C_ARC });
```)
