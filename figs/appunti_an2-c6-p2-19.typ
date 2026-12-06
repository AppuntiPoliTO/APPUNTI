// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const outCol = "#1d4ed8";
const inCol = "#15803d";
const holeCol = "#b91c1c";
style({ cap: "round", join: "round" });

// curva esterna gamma_2 (orientata in senso antiorario)
const cOut = [3.4, 3.6];
function outerPt(t) {
  return [
    cOut[0] + 3.15 * Math.cos(t) + 0.12 * Math.cos(2 * t),
    cOut[1] + 3.55 * Math.sin(t) + 0.10 * Math.sin(2 * t)
  ];
}
parametric(outerPt, 0, 2 * Math.PI, {
  closed: true,
  samples: 240,
  fill: "#dbeafe",
  fillOpacity: 0.35,
  stroke: outCol,
  width: 1.05
});
const pOutArrow = outerPt(-0.15);
arrow(outerPt(-0.21), pOutArrow, { stroke: outCol, width: 1.05, headSize: 0.20 });

// curva interna overline(gamma)_1 (orientata in senso orario)
const cIn = [3.15, 3.15];
function innerPt(t) {
  return [
    cIn[0] + 1.48 * Math.cos(t) + 0.05 * Math.cos(2 * t),
    cIn[1] + 1.68 * Math.sin(t) + 0.05 * Math.sin(2 * t)
  ];
}
parametric(innerPt, 0, 2 * Math.PI, {
  closed: true,
  samples: 200,
  fill: "white",
  stroke: inCol,
  width: 1.05
});
arrow(innerPt(-0.09), innerPt(-0.15), { stroke: inCol, width: 1.05, headSize: 0.20 });

// punto centrale escluso
circle([3.10, 3.05], 0.09, { fill: holeCol, stroke: holeCol });

// etichette D, overline(gamma)_1, gamma_2
label("$D$", mid(innerPt(2.35), outerPt(2.35)), { anchor: "center", color: outCol, size: 12 });
label("$overline(gamma)_1$", innerPt(0.95), {
  anchor: "above-right",
  dx: 0.14,
  dy: 0.12,
  color: inCol,
  size: 11
});
label("$gamma_2$", pOutArrow, { anchor: "right", dx: 0.22, color: outCol, size: 11 });
```)