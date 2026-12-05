// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
function arrowHead(x, y, angleDeg, color, len) {
  const hw = len * 0.32;
  const a = rad(angleDeg);
  const ca = Math.cos(a), sa = Math.sin(a);
  const bx = x - len * ca, by = y - len * sa;
  const px = -sa * hw, py = ca * hw;
  polygon([
    [x, y],
    [bx + px, by + py],
    [bx - px, by - py]
  ], { fill: color, stroke: null });
}

function monotoneSpline(pts, stepsPerSeg) {
  const n = pts.length;
  const d = [];
  for (let i = 0; i < n - 1; i++) {
    d.push((pts[i + 1][1] - pts[i][1]) / (pts[i + 1][0] - pts[i][0]));
  }
  const m = new Array(n).fill(0);
  m[0] = d[0];
  m[n - 1] = d[n - 2];
  for (let i = 1; i < n - 1; i++) {
    if (d[i - 1] * d[i] > 0) {
      m[i] = 2 / (1 / d[i - 1] + 1 / d[i]);
    }
  }
  for (let i = 0; i < n - 1; i++) {
    if (d[i] === 0) {
      m[i] = 0;
      m[i + 1] = 0;
    } else {
      const a = m[i] / d[i], b = m[i + 1] / d[i];
      const s = a * a + b * b;
      if (s > 9) {
        const tau = 3 / Math.sqrt(s);
        m[i] = tau * a * d[i];
        m[i + 1] = tau * b * d[i];
      }
    }
  }
  const out = [];
  for (let i = 0; i < n - 1; i++) {
    const x0 = pts[i][0], y0 = pts[i][1];
    const x1 = pts[i + 1][0], y1 = pts[i + 1][1];
    const h = x1 - x0;
    const count = i === n - 2 ? stepsPerSeg + 1 : stepsPerSeg;
    for (let k = 0; k < count; k++) {
      const t = k / stepsPerSeg;
      const t2 = t * t, t3 = t2 * t;
      const h00 = 2 * t3 - 3 * t2 + 1;
      const h10 = t3 - 2 * t2 + t;
      const h01 = -2 * t3 + 3 * t2;
      const h11 = t3 - t2;
      out.push([x0 + h * t, h00 * y0 + h10 * h * m[i] + h01 * y1 + h11 * h * m[i + 1]]);
    }
  }
  return out;
}

// Assi cartesiani
line(1.4, 0.9, 9.6, 0.9, { stroke: "#000000", width: 0.9 });
arrowHead(9.8, 0.9, 0, "#000000", 0.3);

line(1.4, 0.9, 1.4, 5.5, { stroke: "#000000", width: 0.9 });
arrowHead(1.4, 5.7, 90, "#000000", 0.3);

// Proiezioni verticali tratteggiate
line(2.3, 2.3, 2.3, 0.9, { stroke: "#666666", width: 0.5, dash: "dashed" });
line(3.85, 2.3, 3.85, 0.9, { stroke: "#666666", width: 0.5, dash: "dashed" });

// Retta orizzontale peso P
line(1.4, 2.3, 9.4, 2.3, { stroke: "#2e6b3e", width: 0.9 });

// Curva viscosa di Prandtl (continua)
const ptsPrandtl = [
  [1.4, 0.9],
  [2.3, 2.3],
  [3.2, 3.1],
  [4.2, 2.0],
  [6.5, 1.25],
  [9.2, 1.0]
];
polyline(monotoneSpline(ptsPrandtl, 20), { stroke: "#8c3824", width: 0.9 });

// Curva di Bernoulli (tratteggiata)
const ptsBernoulli = [
  [2.1, 5.4],
  [2.8, 3.6],
  [3.85, 2.3],
  [4.2, 2.0],
  [6.5, 1.25],
  [9.2, 1.0]
];
polyline(monotoneSpline(ptsBernoulli, 20), { stroke: "#1f4e8c", width: 0.9, dash: "dashed" });

// Pallini di equilibrio (diametro 0.14 cm => raggio 0.07 cm)
circle(2.3, 2.3, 0.07, { fill: "#8c3824", stroke: null });
circle(3.85, 2.3, 0.07, { fill: "#1f4e8c", stroke: null });

// Etichette
label("$h$", 9.9, 0.65, { anchor: "center", size: 9, color: "#000000" });
label("$F$", 1.05, 5.6, { anchor: "center", size: 9, color: "#000000" });
label("$P$", 8.6, 2.55, { anchor: "center", size: 9, color: "#2e6b3e" });
label("Bernoulli ($1 / h^2$)", 2.9, 4.9, { anchor: "west", size: 9, color: "#1f4e8c" });
label("Prandtl (viscoso)", 3.6, 3.45, { anchor: "west", size: 9, color: "#8c3824" });
label("$h_\"eq\"$", 2.3, 0.55, { anchor: "center", size: 9, color: "#000000" });
```)
