// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 1.15;
const blue = "#1a4d8f";

const p = (x, y) => [x * s, y * s];
const cubic = (a, b, c, d, t) => {
  const u = 1 - t;
  return [
    u * u * u * a[0] + 3 * u * u * t * b[0] + 3 * u * t * t * c[0] + t * t * t * d[0],
    u * u * u * a[1] + 3 * u * u * t * b[1] + 3 * u * t * t * c[1] + t * t * t * d[1]
  ];
};

const P0 = p(0.0, 2.2);
const B1 = p(1.6, 0.9);
const T2 = p(4.0, 4.35);
const P3 = p(6.2, 1.7);

const C_bl1 = p(0.7, 2.1);
const C_bl2 = p(1.35, 1.5);
const C_tr1 = p(5.1, 4.25);
const C_tr2 = p(5.9, 2.9);

const x1 = B1[0];
const x2 = T2[0];
const T1 = [x1, lerp(P0[1], T2[1], (x1 - P0[0]) / (T2[0] - P0[0]))];
const B2 = [x2, lerp(B1[1], P3[1], (x2 - B1[0]) / (P3[0] - B1[0]))];

// riempimento dominio
const dom = path({ fill: "#1a4d8f14", stroke: null });
dom.moveTo(...P0)
  .lineTo(...T2)
  .curveTo(...C_tr1, ...C_tr2, ...P3)
  .lineTo(...B1)
  .curveTo(...C_bl2, ...C_bl1, ...P0)
  .close();

// contorno del dominio
style({ stroke: blue, width: 1.0, cap: "round", join: "round" });
line(P0, T2);
bezier(...T2, ...C_tr1, ...C_tr2, ...P3);
line(P3, B1);
bezier(...P0, ...C_bl1, ...C_bl2, ...B1);

// rette verticali di suddivisione
style({ stroke: blue, width: 0.7, dash: "dashed" });
line([x1, B1[1] - 0.55], [x1, T1[1] + 0.55]);
line([x2, B2[1] - 0.55], [x2, T2[1] + 0.45]);

// punti interni alle tre fasce
const blMid = cubic(P0, C_bl1, C_bl2, B1, 0.6);
const dots = [
  [blMid[0], 0.5 * (blMid[1] + lerp(P0[1], T1[1], blMid[0] / x1))],
  [0.5 * (x1 + x2), 0.5 * (lerp(B1[1], B2[1], 0.5) + lerp(T1[1], T2[1], 0.5))],
  [p(4.95, 2.5)[0], p(4.95, 2.5)[1]]
];
for (const d of dots) {
  circle(d, 0.065, { fill: blue, stroke: null });
}

// frecce verso i bordi superiore e inferiore
const trPt = cubic(T2, C_tr1, C_tr2, P3, 0.45);
const blPt = cubic(P0, C_bl1, C_bl2, B1, 0.52);

const arrows = [
  [vadd(mid(P0, T1, 0.52), [-0.15, 1.0]), vadd(mid(P0, T1, 0.52), [-0.03, 0.18])],
  [vadd(mid(T1, T2, 0.5), [0.02, 1.0]), vadd(mid(T1, T2, 0.5), [0, 0.18])],
  [vadd(trPt, [0.85, 0.85]), vadd(trPt, [0.16, 0.16])],
  [vadd(blPt, [-0.85, -0.85]), vadd(blPt, [-0.16, -0.16])],
  [vadd(mid(B1, B2, 0.5), [-0.15, -1.0]), vadd(mid(B1, B2, 0.5), [-0.02, -0.18])],
  [vadd(mid(B2, P3, 0.48), [-0.15, -1.0]), vadd(mid(B2, P3, 0.48), [-0.02, -0.18])]
];

for (const [from, to] of arrows) {
  arrow(from, to, { stroke: blue, width: 0.75, headSize: 0.17 });
}
```)
