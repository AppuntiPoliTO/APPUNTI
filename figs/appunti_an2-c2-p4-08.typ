// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// linee di flusso e vettori tangenti
const curveColor = "#1f53a4";
const vectorColor = "#0f3a7d";
const vecLen = 1.35;

function cubicPoint(pts, t) {
  const [p0, p1, p2, p3] = pts;
  const u = 1 - t;
  const b0 = u * u * u;
  const b1 = 3 * u * u * t;
  const b2 = 3 * u * t * t;
  const b3 = t * t * t;
  return [
    b0 * p0[0] + b1 * p1[0] + b2 * p2[0] + b3 * p3[0],
    b0 * p0[1] + b1 * p1[1] + b2 * p2[1] + b3 * p3[1],
  ];
}

function cubicTangent(pts, t) {
  const [p0, p1, p2, p3] = pts;
  const u = 1 - t;
  const d0 = 3 * u * u;
  const d1 = 6 * u * t;
  const d2 = 3 * t * t;
  return vnorm([
    d0 * (p1[0] - p0[0]) + d1 * (p2[0] - p1[0]) + d2 * (p3[0] - p2[0]),
    d0 * (p1[1] - p0[1]) + d1 * (p2[1] - p1[1]) + d2 * (p3[1] - p2[1]),
  ]);
}

const curves = [
  {
    pts: [[0.10, 1.45], [1.40, 3.20], [4.50, 4.65], [6.70, 4.22]],
    dotT: 0.30,
    arrowT: null,
  },
  {
    pts: [[0.65, 0.85], [1.80, 2.50], [4.20, 3.20], [7.20, 3.15]],
    dotT: 0.60,
    arrowT: 0.22,
  },
  {
    pts: [[1.60, 0.60], [2.80, 1.85], [5.00, 2.35], [7.40, 2.08]],
    dotT: 0.72,
    arrowT: 0.42,
  },
  {
    pts: [[3.00, 0.05], [4.20, 1.05], [6.30, 1.45], [7.90, 0.68]],
    dotT: 0.30,
    arrowT: null,
  },
];

for (const c of curves) {
  const [p0, p1, p2, p3] = c.pts;

  // traiettoria
  bezier(p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1], {
    stroke: curveColor,
    width: 0.9,
    cap: "round",
  });

  // freccia di orientamento sulla curva
  if (c.arrowT !== null) {
    const pBefore = cubicPoint(c.pts, c.arrowT - 0.015);
    const pAt = cubicPoint(c.pts, c.arrowT);
    arrow(pBefore, pAt, {
      stroke: curveColor,
      width: 0.9,
      headSize: 0.18,
      headAngle: 28,
    });
  }

  // punto e vettore tangente
  const pDot = cubicPoint(c.pts, c.dotT);
  const dir = cubicTangent(c.pts, c.dotT);
  const pTip = vadd(pDot, vmul(dir, vecLen));

  arrow(pDot, pTip, {
    stroke: vectorColor,
    width: 1.2,
    headSize: 0.2,
    headAngle: 23,
  });
  circle(pDot, 0.06, { fill: vectorColor, stroke: null });
}
```)
