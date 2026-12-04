// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
function arrowHead(x, y, ang, color) {
  const len = 0.12;
  const hw = 0.042;
  const ca = Math.cos(ang);
  const sa = Math.sin(ang);
  const bx = x - len * ca;
  const by = y - len * sa;
  polygon([
    [x, y],
    [bx - hw * sa, by + hw * ca],
    [bx + hw * sa, by - hw * ca],
  ], { fill: color, stroke: null });
}

function drawAxis(x1, y1, x2, y2) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const shrink = 0.09;
  line(x1, y1, x2 - shrink * Math.cos(ang), y2 - shrink * Math.sin(ang), {
    stroke: "#000000",
    width: 0.9,
  });
  arrowHead(x2, y2, ang, "#000000");
}

function catmullRom(pts, stepsPerSeg = 14) {
  const n = pts.length;
  const ext = [
    [2 * pts[0][0] - pts[1][0], 2 * pts[0][1] - pts[1][1]],
    ...pts,
    [2 * pts[n - 1][0] - pts[n - 2][0], 2 * pts[n - 1][1] - pts[n - 2][1]],
  ];
  const out = [];
  for (let i = 0; i < n - 1; i++) {
    const p0 = ext[i];
    const p1 = ext[i + 1];
    const p2 = ext[i + 2];
    const p3 = ext[i + 3];
    const count = i === n - 2 ? stepsPerSeg : stepsPerSeg - 1;
    for (let j = 0; j <= count; j++) {
      const t = j / stepsPerSeg;
      const t2 = t * t;
      const t3 = t2 * t;
      const x = 0.5 * (
        2 * p1[0] +
        (-p0[0] + p2[0]) * t +
        (2 * p0[0] - 5 * p1[0] + 4 * p2[0] - p3[0]) * t2 +
        (-p0[0] + 3 * p1[0] - 3 * p2[0] + p3[0]) * t3
      );
      const y = 0.5 * (
        2 * p1[1] +
        (-p0[1] + p2[1]) * t +
        (2 * p0[1] - 5 * p1[1] + 4 * p2[1] - p3[1]) * t2 +
        (-p0[1] + 3 * p1[1] - 3 * p2[1] + p3[1]) * t3
      );
      out.push([x, y]);
    }
  }
  return out;
}

function polylineArrow(samples, frac, color) {
  const k = clamp(Math.round(frac * (samples.length - 1)), 1, samples.length - 2);
  const ang = Math.atan2(
    samples[k + 1][1] - samples[k - 1][1],
    samples[k + 1][0] - samples[k - 1][0]
  );
  arrowHead(samples[k][0], samples[k][1], ang, color);
}

function tiltedEllipse(cx, cy, a, b, tiltDeg, n = 72) {
  const ca = Math.cos(rad(tiltDeg));
  const sa = Math.sin(rad(tiltDeg));
  const pts = [];
  for (let i = 0; i < n; i++) {
    const th = (2 * Math.PI * i) / n;
    const lx = a * Math.cos(th);
    const ly = b * Math.sin(th);
    pts.push([cx + lx * ca - ly * sa, cy + lx * sa + ly * ca]);
  }
  return pts;
}

// assi dello spazio delle fasi
const ox = 0.9, oy = 0.8;
const xEnd = [ox + 2.2 * Math.cos(rad(-15)), oy + 2.2 * Math.sin(rad(-15))];
const yEnd = [ox + 2.0 * Math.cos(rad(20)), oy + 2.0 * Math.sin(rad(20))];
const zEnd = [ox, oy + 3.6];

drawAxis(ox, oy, xEnd[0], xEnd[1]);
drawAxis(ox, oy, yEnd[0], yEnd[1]);
drawAxis(ox, oy, zEnd[0], zEnd[1]);

// spire sottili di sfondo dell'attrattore strano
const scales = [0.42, 0.62, 0.82, 1.02];
for (const s of scales) {
  polygon(tiltedEllipse(2.6, 2.7, 1.10 * s, 0.86 * s, 112), {
    stroke: "#666666",
    width: 0.5,
    fill: null,
  });
  polygon(tiltedEllipse(4.8, 2.9, 1.12 * s, 0.88 * s, 68), {
    stroke: "#666666",
    width: 0.5,
    fill: null,
  });
}

// prima traiettoria (#8c3824): lobo sinistro orario, poi arco esterno sul lobo destro
const redPts = [
  [3.65, 1.35],
  [3.65, 1.85],
  [3.55, 2.28],
  [3.20, 2.22],
  [2.68, 1.92],
  [2.08, 2.05],
  [1.82, 2.68],
  [2.05, 3.42],
  [2.75, 3.74],
  [3.48, 3.55],
  [4.15, 3.94],
  [4.95, 4.14],
  [5.68, 3.85],
  [6.02, 3.10],
  [5.86, 2.28],
  [5.22, 1.74],
  [4.48, 1.74],
];
const redCurve = catmullRom(redPts);
polyline(redCurve, { stroke: "#8c3824", width: 0.9, join: "round", cap: "round" });
polylineArrow(redCurve, 0.375, "#8c3824");
polylineArrow(redCurve, 0.625, "#8c3824");
polylineArrow(redCurve, 0.845, "#8c3824");

// seconda traiettoria (#1f4e8c): due spire antiorarie sul lobo destro
const bluePts = [
  [3.73, 1.38],
  [3.74, 1.85],
  [3.82, 2.25],
  [4.28, 2.04],
  [5.02, 2.08],
  [5.58, 2.65],
  [5.48, 3.45],
  [4.88, 3.78],
  [4.22, 3.52],
  [3.98, 2.92],
  [4.25, 2.38],
  [4.88, 2.32],
  [5.34, 2.78],
  [5.22, 3.38],
  [4.74, 3.52],
  [4.32, 3.22],
  [4.26, 2.76],
  [4.62, 2.54],
];
const blueCurve = catmullRom(bluePts);
polyline(blueCurve, { stroke: "#1f4e8c", width: 0.9, join: "round", cap: "round" });
polylineArrow(blueCurve, 0.305, "#1f4e8c");
polylineArrow(blueCurve, 0.44, "#1f4e8c");
polylineArrow(blueCurve, 0.76, "#1f4e8c");

// punti di stato iniziale
circle(3.65, 1.35, 0.045, { fill: "#8c3824", stroke: null });
circle(3.73, 1.38, 0.045, { fill: "#1f4e8c", stroke: null });

// richiamo stato iniziale
line(4.28, 0.92, 3.80, 1.30, { stroke: "#666666", width: 0.5 });

// etichette
label("$x$", xEnd[0] + 0.08, xEnd[1] - 0.02, { anchor: "west", size: 9, color: "#000000" });
label("$y$", yEnd[0] + 0.06, yEnd[1] - 0.06, { anchor: "north-west", size: 9, color: "#000000" });
label("$z$", zEnd[0], zEnd[1] + 0.10, { anchor: "south", size: 9, color: "#000000" });
label("stato iniziale", 4.33, 0.86, { anchor: "west", size: 9, color: "#000000" });
```)
