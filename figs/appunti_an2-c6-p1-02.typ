// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const domCol = "#1d4ed8";
const holeCol = "#b91c1c";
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
    [0.45, 0.55],
    [1.85, 0.25],
    [3.65, 0.52],
    [5.15, 1.30],
    [6.18, 2.75],
    [6.50, 4.15],
    [5.95, 5.15],
    [4.75, 5.42],
    [3.35, 5.00],
    [1.95, 3.95],
    [0.95, 2.45],
    [0.45, 1.35],
  ];
  closedSpline(boundary, { stroke: domCol, width: 1.0, fill: "#dbeafe", fillOpacity: 0.4 });

  // ostacolo interno tratteggiato
  const holeCenter = [3.50, 2.65];
  const holeR = 0.70;
  group(() => {
    translate(holeCenter[0], holeCenter[1]);
    rotate(15);
    circle(0, 0, holeR, { fill: "#fee2e2", stroke: holeCol, width: 1.0 });
    for (const d of [-0.42, -0.14, 0.14, 0.42]) {
      const half = Math.sqrt(holeR * holeR - d * d);
      line(-half, d, half, d, { stroke: holeCol, width: 0.65 });
    }
  });

  // arco interno
  const a = [3.82, 1.20];
  const m = [5.36, 2.95];
  const b = [3.82, 4.15];

  const curve = path({ stroke: arcCol, width: 1.15, cap: "round" });
  curve.moveTo(a[0], a[1]);
  curve.curveTo(4.55, 1.45, 5.36, 2.25, m[0], m[1]);
  curve.curveTo(5.36, 3.65, 4.75, 3.92, b[0], b[1]);

  // estremi dell'arco
  circle(a, 0.09, { fill: ptCol, stroke: null });
  circle(b, 0.09, { fill: ptCol, stroke: null });

  // etichetta del dominio
  label("$Omega$", [2.25, 1.45], { anchor: "center", size: 24, color: domCol });
});
```)