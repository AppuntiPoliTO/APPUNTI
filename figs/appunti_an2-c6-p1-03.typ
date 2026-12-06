// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const leftCol = "#1d4ed8";
const rightCol = "#15803d";
const blockedCol = "#b91c1c";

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

// componente sinistra di Omega
const leftBoundary = [
  [0.50, 0.25],
  [1.55, 0.60],
  [2.60, 1.38],
  [3.15, 2.35],
  [2.68, 3.25],
  [1.95, 3.45],
  [1.10, 2.90],
  [0.45, 1.85],
  [0.25, 0.90],
];
closedSpline(leftBoundary, { stroke: leftCol, width: 1.0, fill: "#dbeafe", fillOpacity: 0.45 });

const a = [1.55, 1.95];
path({ stroke: blockedCol, width: 1.0, cap: "round" })
  .moveTo(a[0], a[1])
  .curveTo(1.90, 1.86, 2.25, 1.92, 2.55, 1.96);
circle(a, 0.09, { fill: blockedCol, stroke: null });

// componente destra di Omega
const rightBoundary = [
  [5.38, 1.05],
  [6.20, 0.85],
  [7.30, 1.28],
  [8.15, 2.15],
  [8.35, 2.95],
  [7.88, 3.72],
  [6.95, 3.60],
  [6.00, 3.00],
  [5.35, 2.20],
  [5.22, 1.55],
];
closedSpline(rightBoundary, { stroke: rightCol, width: 1.0, fill: "#dcfce7", fillOpacity: 0.45 });

const b = [6.75, 2.40];
path({ stroke: blockedCol, width: 1.0, cap: "round" })
  .moveTo(b[0], b[1])
  .curveTo(6.42, 2.26, 6.08, 2.16, 5.75, 2.15);
circle(b, 0.09, { fill: blockedCol, stroke: null });

// etichetta del dominio
label("$Omega$", [4.50, 4.10], { anchor: "center", size: 24, color: "#334155" });
```)