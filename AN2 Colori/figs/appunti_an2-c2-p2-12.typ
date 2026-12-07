// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cAxis = "#334155";
const cSep  = "#475569";
const cPos  = "#15803d";
const cNeg  = "#b91c1c";

// assi cartesiani
polyline([[0, 7.2], [0, 0], [8.0, 0]], { stroke: cAxis, width: 0.9 });

const S = [3.9, 3.8];
const eR = polar(1, -16);
const eU = polar(1, 78);
const d1 = vnorm(vadd(eR, eU));
const d2 = vnorm(vsub(eU, eR));

function hypPt(dirA, dirB, r, s) {
  return vadd(S, vadd(vmul(dirA, r * Math.cosh(s)), vmul(dirB, r * Math.sinh(s))));
}

// separatrici di livello 4 (ambra)
const arms = [
  { end: vadd(S, vmul(d1, 3.2)), dist: 0.1, anchor: "above-left" },
  { end: vadd(S, vmul(d1, -2.8)), dist: -0.1, anchor: "above-left" },
  { end: vadd(S, vmul(d2, 3.1)), dist: -0.1, anchor: "above-right" },
  { end: vadd(S, vmul(d2, -3.2)), dist: -0.1, anchor: "below-left" },
];

for (const arm of arms) {
  line(S, arm.end, { stroke: cSep, width: 1.0, dash: "dashed" });
  for (const t of [0.28, 0.52, 0.76]) {
    label("$4$", perp(S, arm.end, arm.dist, t), { anchor: arm.anchor, size: 9, color: cSep });
  }
}

// punto di sella (ambra)
circle(S, 0.1, { fill: cSep, stroke: "white", width: 0.6 });

// settore destro (5, 7, 9, +) -> verde (> f(P_0))
const rightCurves = [
  { r: 0.85, sMin: -1.55, sMax: 1.55, lbl: "$5$" },
  { r: 1.45, sMin: -1.25, sMax: 1.25, lbl: "$7$" },
  { r: 2.45, sMin: -0.75, sMax: 0.85, lbl: "$9$" },
];
for (const c of rightCurves) {
  parametric((s) => hypPt(eR, eU, c.r, s), c.sMin, c.sMax, { samples: 120, stroke: cPos, width: 0.95 });
  label(c.lbl, hypPt(eR, eU, c.r, c.sMax), { anchor: "above-right", dx: 0.06, dy: 0.04, color: cPos });
}
label("$+$", vadd(S, vmul(eR, 3.25)), { size: 15, color: cPos });

// settore sinistro (+) -> verde
const leftCurves = [
  { r: 1.85, sMin: -0.85, sMax: 0.75 },
  { r: 2.55, sMin: -0.65, sMax: 0.55 },
];
for (const c of leftCurves) {
  parametric((s) => hypPt(vmul(eR, -1), eU, c.r, s), c.sMin, c.sMax, { samples: 120, stroke: cPos, width: 0.95 });
}
label("$+$", vadd(S, vmul(eR, -1.2)), { size: 15, color: cPos });

// settore superiore (2, 1, -) -> bordeaux (< f(P_0))
const topCurves = [
  { r: 1.05, sMax: 1.2, lbl: "$2$" },
  { r: 1.75, sMax: 0.85, lbl: "$1$" },
];
for (const c of topCurves) {
  parametric((s) => hypPt(eU, eR, c.r, s), -c.sMax, c.sMax, { samples: 120, stroke: cNeg, width: 0.95 });
  label(c.lbl, hypPt(eU, eR, c.r, 0), { anchor: "above", dy: 0.08, color: cNeg });
}
label("$-$", vadd(S, vmul(eU, 2.55)), { size: 15, color: cNeg });

// settore inferiore (2, 0, -) -> bordeaux
parametric((s) => hypPt(vmul(eU, -1), eR, 1.05, s), -1.25, 1.25, { samples: 120, stroke: cNeg, width: 0.95 });
label("$2$", hypPt(vmul(eU, -1), eR, 1.05, 0), { anchor: "below", dy: -0.08, color: cNeg });

parametric((s) => hypPt(vmul(eU, -1), eR, 1.85, s), -0.9, 0.85, { samples: 120, stroke: cNeg, width: 0.95 });
label("$0$", hypPt(vmul(eU, -1), eR, 1.85, 0.25), { anchor: "above-right", dx: 0.06, dy: 0.04, color: cNeg });

label("$-$", vadd(S, vmul(eU, -2.65)), { size: 15, color: cNeg });
```)