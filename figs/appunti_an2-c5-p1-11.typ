// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ink = "#1b4f9c";
const textCol = "#111827";

function cPt(p0, c1, c2, p1, t) {
  const u = 1 - t;
  return [
    u * u * u * p0[0] + 3 * u * u * t * c1[0] + 3 * u * t * t * c2[0] + t * t * t * p1[0],
    u * u * u * p0[1] + 3 * u * u * t * c1[1] + 3 * u * t * t * c2[1] + t * t * t * p1[1],
  ];
}

function cTan(p0, c1, c2, p1, t) {
  const u = 1 - t;
  return [
    3 * u * u * (c1[0] - p0[0]) + 6 * u * t * (c2[0] - c1[0]) + 3 * t * t * (p1[0] - c2[0]),
    3 * u * u * (c1[1] - p0[1]) + 6 * u * t * (c2[1] - c1[1]) + 3 * t * t * (p1[1] - c2[1]),
  ];
}

function rightNormal(tan) {
  const n = vnorm(tan);
  return [n[1], -n[0]];
}

function offsetCubicPt(p0, c1, c2, p1, t, d) {
  return vadd(cPt(p0, c1, c2, p1, t), vmul(rightNormal(cTan(p0, c1, c2, p1, t)), d));
}

// punti principali della curva
const pStart = [0.5, 1.85];
const P = [3.8, 2.25];
const loopTop = [4.75, 4.85];
const pEnd = [7.4, 0.95];

const v1 = [1.0, 0.35];
const v2 = [0.68, -0.75];

const s1c1 = [1.8, 1.85];
const s1c2 = vsub(P, vmul(v1, 1.1));

const s2c1 = vadd(P, vmul(v1, 1.8));
const s2c2 = [6.05, 4.85];

const s3c1 = [3.15, 4.85];
const s3c2 = vsub(P, vmul(v2, 1.65));

const s4c1 = vadd(P, vmul(v2, 1.35));
const s4c2 = [5.85, 0.9];

// curva gamma autointersecante
style({ stroke: ink, width: 1.0, cap: "round" });
bezier(pStart[0], pStart[1], s1c1[0], s1c1[1], s1c2[0], s1c2[1], P[0], P[1]);
bezier(P[0], P[1], s2c1[0], s2c1[1], s2c2[0], s2c2[1], loopTop[0], loopTop[1]);
bezier(loopTop[0], loopTop[1], s3c1[0], s3c1[1], s3c2[0], s3c2[1], P[0], P[1]);
bezier(P[0], P[1], s4c1[0], s4c1[1], s4c2[0], s4c2[1], pEnd[0], pEnd[1]);

circle(pStart, 0.045, { fill: ink, stroke: null });
circle(P, 0.1, { fill: ink, stroke: null });

// verso di percorrenza iniziale verso gamma(t1)
const gOffset = 0.42;
const arrowPts = linspace(0.05, 0.34, 15).map((t) => offsetCubicPt(pStart, s1c1, s1c2, P, t, gOffset));
polyline(arrowPts.slice(0, -1), { stroke: ink, width: 0.75 });
arrow(arrowPts[arrowPts.length - 2], arrowPts[arrowPts.length - 1], { stroke: ink, width: 0.75, headSize: 0.15 });

const dotPts = linspace(0.4, 0.88, 25).map((t) => offsetCubicPt(pStart, s1c1, s1c2, P, t, gOffset));
polyline(dotPts, { stroke: ink, width: 0.75, dash: "dotted" });

// freccia ed etichetta gamma(t1)
const t1Tail = [P[0], P[1] - 1.2];
arrow(t1Tail, [P[0], P[1] - 0.16], { stroke: ink, width: 0.75, headSize: 0.15 });
label("$gamma(t_1)$", t1Tail, { anchor: "below", dy: -0.08, size: 10, color: textCol });

// traiettoria tratteggiata esterna lungo il cappio verso gamma(t2)
const dLoop = 0.38;
const outerPts = [
  ...linspace(0.25, 1.0, 28).map((t) => offsetCubicPt(P, s2c1, s2c2, loopTop, t, dLoop)),
  ...linspace(0.02, 0.54, 24).map((t) => offsetCubicPt(loopTop, s3c1, s3c2, P, t, dLoop)),
];
polyline(outerPts, { stroke: ink, width: 0.7, dash: "dashed" });

// freccia curva finale ed etichetta gamma(t2)
const t2ArrowPts = linspace(0.58, 0.82, 16).map((t) => offsetCubicPt(loopTop, s3c1, s3c2, P, t, dLoop));
polyline(t2ArrowPts.slice(0, -1), { stroke: ink, width: 0.75 });
arrow(t2ArrowPts[t2ArrowPts.length - 2], t2ArrowPts[t2ArrowPts.length - 1], {
  stroke: ink,
  width: 0.75,
  headSize: 0.15,
});

const t2LabelAnchor = t2ArrowPts[Math.floor(t2ArrowPts.length / 2)];
label("$gamma(t_2)$", t2LabelAnchor, { anchor: "left", dx: -0.14, size: 10, color: textCol });
```)
