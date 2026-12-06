// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ink = "#164488";

// assi cartesiani 3D
const origin = [1.40, 1.30];
style({ stroke: ink, width: 0.75, cap: "round" });
line(origin, [1.40, 3.65]);
line(origin, [4.55, 1.35]);
line(origin, [0.15, 0.15]);

// dominio D nel piano xy
ellipse(3.15, 0.65, 1.35, 0.44, {
  stroke: ink,
  width: 0.9,
  fill: "#eef5fd",
});
label("$D$", [3.15, 0.65], { color: ink });

// contorno chiuso della superficie Sigma (senso antiorario)
const pts = [
  [1.90, 2.22],
  [2.60, 2.52],
  [3.60, 2.82],
  [4.62, 2.84],
  [4.90, 3.15],
  [4.25, 3.52],
  [3.20, 3.45],
  [2.22, 2.95],
];

const N = pts.length;
const segs = [];
for (let i = 0; i < N; i++) {
  const p0 = pts[(i - 1 + N) % N];
  const p1 = pts[i];
  const p2 = pts[(i + 1) % N];
  const p3 = pts[(i + 2) % N];
  segs.push({
    p1,
    c1: [p1[0] + (p2[0] - p0[0]) / 6, p1[1] + (p2[1] - p0[1]) / 6],
    c2: [p2[0] - (p3[0] - p1[0]) / 6, p2[1] - (p3[1] - p1[1]) / 6],
    p2,
  });
}

function evalBoundary(idx, t) {
  const { p1, c1, c2, p2 } = segs[idx];
  const u = 1 - t;
  const x = u * u * u * p1[0] + 3 * u * u * t * c1[0] + 3 * u * t * t * c2[0] + t * t * t * p2[0];
  const y = u * u * u * p1[1] + 3 * u * u * t * c1[1] + 3 * u * t * t * c2[1] + t * t * t * p2[1];
  const dx = 3 * u * u * (c1[0] - p1[0]) + 6 * u * t * (c2[0] - c1[0]) + 3 * t * t * (p2[0] - c2[0]);
  const dy = 3 * u * u * (c1[1] - p1[1]) + 6 * u * t * (c2[1] - c1[1]) + 3 * t * t * (p2[1] - c2[1]);
  return { pt: [x, y], tan: vnorm([dx, dy]) };
}

// superficie Sigma (grafico di g)
const surf = path({
  stroke: ink,
  width: 1.0,
  fill: linearGradient(["#f4f8fe", "#dceafa"], { angle: -70 }),
  fillOpacity: 0.9,
});
surf.moveTo(segs[0].p1[0], segs[0].p1[1]);
for (const s of segs) {
  surf.curveTo(s.c1[0], s.c1[1], s.c2[0], s.c2[1], s.p2[0], s.p2[1]);
}
surf.close();

// orientazione del bordo dSigma
const dirMarks = [
  { seg: 0, t: 0.65 },
  { seg: 1, t: 0.55 },
  { seg: 2, t: 0.65 },
  { seg: 5, t: 0.45 },
];
for (const m of dirMarks) {
  const { pt, tan } = evalBoundary(m.seg, m.t);
  arrow(vsub(pt, vmul(tan, 0.14)), vadd(pt, vmul(tan, 0.06)), {
    stroke: ink,
    width: 0.95,
    headSize: 0.15,
    headAngle: 26,
  });
}

// vettori normali n
const normals = [
  { base: [2.35, 2.72], deg: 110 },
  { base: [2.88, 2.98], deg: 100, labeled: true },
  { base: [3.42, 3.12], deg: 92 },
  { base: [3.98, 3.16], deg: 86 },
  { base: [4.45, 3.10], deg: 68 },
];

for (const n of normals) {
  const tip = polar(0.95, n.deg, n.base);
  arrow(n.base, tip, { stroke: ink, width: 0.85, headSize: 0.15, headAngle: 24 });
  if (n.labeled) {
    label("$bar(n)$", mid(n.base, tip, 0.72), { anchor: "left", dx: 0.12, color: ink });
  }
}

// richiamo ed etichetta Sigma : grafico di g
const gEnd = [5.25, 3.30];
bezier(4.62, 3.12, 4.92, 3.26, gEnd[0], gEnd[1], { stroke: ink, width: 0.65 });
label("$Sigma$: grafico di $g$", gEnd, { anchor: "right", dx: 0.10, color: ink });

// richiamo ed etichetta dSigma
const { pt: bPt } = evalBoundary(3, 0.45);
const bEnd = [5.18, 2.35];
bezier(bPt[0], bPt[1], bPt[0] + 0.18, bPt[1] - 0.30, bEnd[0], bEnd[1], {
  stroke: ink,
  width: 0.65,
});
label("$partial Sigma$", bEnd, { anchor: "right", dx: 0.10, color: ink });
```)
