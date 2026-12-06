// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const curveColor = "#1b4f9c";

const P = [2.0, 1.0];
const Q = [6.2, 3.6];

function splineSegments(pts, tau = 0.4) {
  const n = pts.length;
  const tangents = pts.map((p, i) => {
    if (i === 0) return vmul(vsub(pts[1], p), 0.6);
    if (i === n - 1) return vmul(vsub(p, pts[n - 2]), 0.6);
    return vmul(vsub(pts[i + 1], pts[i - 1]), tau);
  });
  const segs = [];
  for (let i = 0; i < n - 1; i++) {
    const p0 = pts[i];
    const p1 = pts[i + 1];
    const c1 = vadd(p0, vmul(tangents[i], 1 / 3));
    const c2 = vsub(p1, vmul(tangents[i + 1], 1 / 3));
    segs.push([p0, c1, c2, p1]);
  }
  return segs;
}

function drawSpline(segs, opts) {
  const p = path(opts);
  p.moveTo(segs[0][0][0], segs[0][0][1]);
  for (const [, c1, c2, p1] of segs) {
    p.curveTo(c1[0], c1[1], c2[0], c2[1], p1[0], p1[1]);
  }
  return p;
}

function evalCubic(seg, t) {
  const [p0, c1, c2, p1] = seg;
  const mt = 1 - t;
  return vadd(
    vadd(vmul(p0, mt * mt * mt), vmul(c1, 3 * mt * mt * t)),
    vadd(vmul(c2, 3 * mt * t * t), vmul(p1, t * t * t))
  );
}

function arrowOnSeg(seg, t) {
  const pA = evalCubic(seg, t - 0.015);
  const pB = evalCubic(seg, t + 0.015);
  arrow(pA, pB, {
    stroke: curveColor,
    width: 1.0,
    headSize: 0.22,
    headAngle: 26,
  });
}

// curva gamma_1
const pts1 = [
  P,
  [2.85, 1.08],
  [3.6, 0.9],
  [4.25, 1.35],
  [4.85, 2.25],
  [5.45, 1.8],
  [5.95, 1.35],
  [6.6, 1.95],
  [6.55, 2.85],
  Q,
];
const segs1 = splineSegments(pts1, 0.4);
drawSpline(segs1, { stroke: curveColor, width: 1.0, cap: "round" });
arrowOnSeg(segs1[2], 0.2);
arrowOnSeg(segs1[4], 0.85);

// curva gamma_2
const pts2 = [
  P,
  [1.0, 1.65],
  [0.55, 2.45],
  [1.05, 2.85],
  [1.75, 2.5],
  [2.2, 2.95],
  [2.85, 3.4],
  [3.35, 3.25],
  [4.1, 4.05],
  [5.35, 4.95],
  [6.25, 5.05],
  [5.75, 4.45],
  [4.35, 3.5],
  [3.7, 2.9],
  [4.6, 2.95],
  Q,
];
const segs2 = splineSegments(pts2, 0.4);
drawSpline(segs2, { stroke: curveColor, width: 1.0, cap: "round" });
arrowOnSeg(segs2[4], 0.5);

// punti P e Q
circle(P, 0.06, { fill: curveColor, stroke: null });
circle(Q, 0.06, { fill: curveColor, stroke: null });

// etichette
label("$P$", P, { anchor: "below-left", dx: -0.08, dy: -0.08 });
label("$Q$", Q, { anchor: "right", dx: 0.35, dy: -0.05 });
label("$gamma_1$", [6.15, 1.25], { anchor: "below-right", dx: 0.08, dy: -0.08 });
label("$gamma_2$", [6.3, 5.0], { anchor: "right", dx: 0.14, dy: 0.02 });
```)
