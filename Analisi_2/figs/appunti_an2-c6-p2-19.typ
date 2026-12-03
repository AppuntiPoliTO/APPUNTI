// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const col = "#1d4ea3";
style({ stroke: col, cap: "round", join: "round" });

// curva esterna gamma_2 (orientata in senso antiorario)
const cOut = [3.4, 3.6];
function outerPt(t) {
  return [
    cOut[0] + 3.15 * Math.cos(t) + 0.12 * Math.cos(2 * t),
    cOut[1] + 3.55 * Math.sin(t) + 0.10 * Math.sin(2 * t)
  ];
}
parametric(outerPt, 0, 2 * Math.PI, { closed: true, samples: 240, width: 1.0 });
const pOutArrow = outerPt(-0.15);
arrow(outerPt(-0.21), pOutArrow, { width: 1.0, headSize: 0.20 });

// curva interna overline(gamma)_1 (orientata in senso orario)
const cIn = [3.15, 3.15];
function innerPt(t) {
  return [
    cIn[0] + 1.48 * Math.cos(t) + 0.05 * Math.cos(2 * t),
    cIn[1] + 1.68 * Math.sin(t) + 0.05 * Math.sin(2 * t)
  ];
}
parametric(innerPt, 0, 2 * Math.PI, { closed: true, samples: 200, width: 1.0 });
arrow(innerPt(-0.09), innerPt(-0.15), { width: 1.0, headSize: 0.20 });

// punto centrale
circle([3.10, 3.05], 0.08, { fill: col, stroke: col });

// etichette D, overline(gamma)_1, gamma_2
label("$D$", mid(innerPt(2.35), outerPt(2.35)), { anchor: "center", color: col, size: 12 });
label("$overline(gamma)_1$", innerPt(0.95), {
  anchor: "above-right",
  dx: 0.14,
  dy: 0.12,
  color: col,
  size: 11
});
label("$gamma_2$", pOutArrow, { anchor: "right", dx: 0.22, color: col, size: 11 });
```)
