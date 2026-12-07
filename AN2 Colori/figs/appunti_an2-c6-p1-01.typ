// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const domCol = "#1d4ed8";
const arcCol = "#15803d";
const ptCol = "#475569";

function closedSpline(pts, opts) {
  const n = pts.length;
  const p = path(opts);
  p.moveTo(pts[0][0], pts[0][1]);
  for (let i = 0; i < n; i++) {
    const p0 = pts[(i - 1 + n) % n];
    const p1 = pts[i];
    const p2 = pts[(i + 1) % n];
    const p3 = pts[(i + 2) % n];
    p.curveTo(
      p1[0] + (p2[0] - p0[0]) / 6,
      p1[1] + (p2[1] - p0[1]) / 6,
      p2[0] - (p3[0] - p1[0]) / 6,
      p2[1] - (p3[1] - p1[1]) / 6,
      p2[0],
      p2[1]
    );
  }
  p.close();
  return p;
}

group(() => {
  scale(1.15);

  // dominio Omega
  const boundary = [
    [0.45, 0.45],
    [1.65, 0.22],
    [3.40, 0.52],
    [4.95, 1.38],
    [5.85, 2.60],
    [6.42, 4.35],
    [5.90, 5.60],
    [4.45, 6.28],
    [2.75, 5.65],
    [1.25, 4.35],
    [0.45, 2.85],
    [0.28, 1.45],
  ];
  closedSpline(boundary, { stroke: domCol, width: 1.0, fill: "#dbeafe", fillOpacity: 0.4 });

  // arco interno
  const a = [1.18, 1.65];
  const m1 = [3.35, 3.90];
  const m2 = [4.25, 3.72];
  const b = [5.32, 4.48];

  const curve = path({ stroke: arcCol, width: 1.15, cap: "round" });
  curve.moveTo(a[0], a[1]);
  curve.curveTo(1.75, 2.25, 2.50, 3.90, m1[0], m1[1]);
  curve.curveTo(3.70, 3.90, 3.90, 3.72, m2[0], m2[1]);
  curve.curveTo(4.50, 3.72, 4.75, 4.08, b[0], b[1]);

  // estremi dell'arco
  circle(a, 0.09, { fill: ptCol, stroke: null });
  circle(b, 0.09, { fill: ptCol, stroke: null });

  // etichetta del dominio
  label("$Omega$", [2.95, 1.40], { anchor: "center", size: 24, color: domCol });
});
```)