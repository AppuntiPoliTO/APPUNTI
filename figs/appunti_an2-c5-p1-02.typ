// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const curveColor = "#b91c1c";
const intColor = "#15803d";
const mapColor = "#475569";
const axisColor = "#334155";

// intervallo [a, b]
const tA = [0.2, 0.7];
const tB = [2.0, 0.7];
const tickH = 0.14;
style({ stroke: intColor, width: 1.05 });
line(tA, tB);
line(tA[0], tA[1] - tickH, tA[0], tA[1] + tickH);
line(tB[0], tB[1] - tickH, tB[0], tB[1] + tickH);

label("$a$", [tA[0], tA[1] - tickH], { anchor: "below", dy: -0.07, color: intColor });
label("$b$", [tB[0], tB[1] - tickH], { anchor: "below", dy: -0.07, color: intColor });
label("$t$", mid(tA, tB), { anchor: "below", dy: -0.10, color: intColor });

// freccia di mappatura gamma
const arcC = [4.3, -2.6];
const arcR = 4.6;
arcArrow(arcC[0], arcC[1], arcR, 128, 88, {
  stroke: mapColor,
  width: 0.9,
  headSize: 0.16,
  headAngle: 24,
});
label("$gamma$", polar(arcR + 0.08, 108, arcC), { anchor: "above", dy: 0.05, color: mapColor });

// terna cartesiana 3D
const O = [5.1, 1.05];
style({ stroke: axisColor, width: 0.75 });
line(O, [5.1, 3.05]);
line(O, [7.65, 1.05]);
line(O, polar(1.5, 225, O));

// curva parametrizzata gamma(t)
const cubicPt = ([p0, p1, p2, p3], t) => {
  const u = 1 - t;
  const b0 = u * u * u;
  const b1 = 3 * u * u * t;
  const b2 = 3 * u * t * t;
  const b3 = t * t * t;
  return [
    b0 * p0[0] + b1 * p1[0] + b2 * p2[0] + b3 * p3[0],
    b0 * p0[1] + b1 * p1[1] + b2 * p2[1] + b3 * p3[1],
  ];
};

const cubicTan = ([p0, p1, p2, p3], t) => {
  const u = 1 - t;
  const a0 = 3 * u * u;
  const a1 = 6 * u * t;
  const a2 = 3 * t * t;
  return vnorm([
    a0 * (p1[0] - p0[0]) + a1 * (p2[0] - p1[0]) + a2 * (p3[0] - p2[0]),
    a0 * (p1[1] - p0[1]) + a1 * (p2[1] - p1[1]) + a2 * (p3[1] - p2[1]),
  ]);
};

const P0 = [5.65, 1.80];
const P1 = [6.55, 2.88];
const P2 = [7.35, 2.12];
const P3 = [8.18, 2.58];
const P5 = [6.52, 1.78];
const P6 = [7.88, 1.44];

const seg1 = [P0, [5.95, 2.22], [6.28, 2.88], P1];
const seg2 = [P1, [6.82, 2.88], [6.95, 2.12], P2];
const X = cubicPt(seg2, 0.55);
const seg3 = [P2, [7.80, 2.12], [8.18, 2.24], P3];
const c2_4 = [7.55, 3.02];
const seg4 = [P3, [8.18, 3.04], c2_4, X];
const seg5 = [X, vadd(X, vmul(vsub(X, c2_4), 0.58)), [6.52, 1.98], P5];
const seg6 = [P5, [6.52, 1.50], [7.15, 1.42], P6];

style({ stroke: curveColor, width: 1.1 });
parametric((t) => cubicPt(seg1, t), 0, 1, { samples: 60 });
parametric((t) => cubicPt(seg2, t), 0, 1, { samples: 60 });
parametric((t) => cubicPt(seg3, t), 0, 1, { samples: 60 });
parametric((t) => cubicPt(seg4, t), 0, 0.94, { samples: 60 });
parametric((t) => cubicPt(seg5, t), 0.10, 1, { samples: 60 });
parametric((t) => cubicPt(seg6, t), 0, 1, { samples: 60 });

// frecce direzionali lungo la curva
const curveArrow = (seg, t) => {
  const p = cubicPt(seg, t);
  const d = cubicTan(seg, t);
  arrow(vsub(p, vmul(d, 0.08)), vadd(p, vmul(d, 0.08)), {
    stroke: curveColor,
    width: 1.1,
    head: "end",
    headSize: 0.15,
    headAngle: 24,
  });
};

curveArrow(seg1, 0.45);
curveArrow(seg3, 0.55);
curveArrow(seg4, 0.55);
curveArrow(seg6, 0.45);

// estremi gamma(a) e gamma(b)
circle(P0, 0.06, { fill: mapColor, stroke: null });
circle(P6, 0.06, { fill: mapColor, stroke: null });
label("$gamma(a)$", P0, { anchor: "below-right", dx: 0.05, dy: -0.05, color: mapColor });
label("$gamma(b)$", P6, { anchor: "below-right", dx: 0.06, dy: -0.04, color: mapColor });
```)