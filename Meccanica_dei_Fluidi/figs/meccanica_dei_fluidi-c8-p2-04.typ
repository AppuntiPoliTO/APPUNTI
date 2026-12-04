// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// sistema di coordinate doppio logaritmico
const DX = 1.7;
const DY = 1.6;
const xRe = (re) => Math.log10(re) * DX;
const yCd = (cd) => (Math.log10(cd) + 1) * DY;

const X_PLOT = xRe(1e6);
const Y_PLOT = yCd(1e2);
const X_AXIS = X_PLOT + 0.75;
const Y_AXIS = Y_PLOT + 0.55;

function arrow(x1, y1, x2, y2, opts) {
  const dx = x2 - x1;
  const dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  const ux = dx / len;
  const uy = dy / len;
  const headL = 0.20;
  const headW = 0.065;
  const bx = x2 - ux * headL;
  const by = y2 - uy * headL;
  line(x1, y1, bx, by, opts);
  polygon(
    [
      [x2, y2],
      [bx - uy * headW, by + ux * headW],
      [bx + uy * headW, by - ux * headW],
    ],
    { fill: opts.stroke || "#000000", stroke: null }
  );
}

function sampleSmooth(dataPts, samplesPerSeg = 14) {
  const pts = dataPts.map(([re, cd]) => [xRe(re), yCd(cd)]);
  const n = pts.length;
  const xs = pts.map((p) => p[0]);
  const ys = pts.map((p) => p[1]);
  const dx = [];
  const dy = [];
  const m = [];
  for (let i = 0; i < n - 1; i++) {
    dx.push(xs[i + 1] - xs[i]);
    dy.push(ys[i + 1] - ys[i]);
    m.push(dy[i] / dx[i]);
  }
  const t = new Array(n);
  t[0] = m[0];
  t[n - 1] = m[n - 2];
  for (let i = 1; i < n - 1; i++) {
    if (m[i - 1] * m[i] <= 0) {
      t[i] = 0;
    } else {
      const w1 = 2 * dx[i] + dx[i - 1];
      const w2 = dx[i] + 2 * dx[i - 1];
      t[i] = (w1 + w2) / (w1 / m[i - 1] + w2 / m[i]);
    }
  }
  const out = [];
  for (let i = 0; i < n - 1; i++) {
    const h = dx[i];
    for (let j = 0; j < samplesPerSeg; j++) {
      const s = j / samplesPerSeg;
      const s2 = s * s;
      const s3 = s2 * s;
      const h00 = 2 * s3 - 3 * s2 + 1;
      const h10 = s3 - 2 * s2 + s;
      const h01 = -2 * s3 + 3 * s2;
      const h11 = s3 - s2;
      out.push([
        xs[i] + s * h,
        h00 * ys[i] + h10 * h * t[i] + h01 * ys[i + 1] + h11 * h * t[i + 1],
      ]);
    }
  }
  out.push([xs[n - 1], ys[n - 1]]);
  return out;
}

// griglia ausiliaria sulle decadi
for (let k = 1; k <= 6; k++) {
  const x = xRe(Math.pow(10, k));
  line(x, 0, x, Y_PLOT, { stroke: "#666666", width: 0.4, strokeOpacity: 0.35 });
}
for (let m = 0; m <= 2; m++) {
  const y = yCd(Math.pow(10, m));
  line(0, y, X_PLOT, y, { stroke: "#666666", width: 0.4, strokeOpacity: 0.35 });
}

// linea verticale tratteggiata a Re_cr
const xCr = xRe(3e5);
line(xCr, 0, xCr, yCd(0.62), { stroke: "#666666", width: 0.5, dash: "dashed" });

// retta di Stokes 24/Re
line(xRe(1), yCd(24), xRe(1e2), yCd(0.24), {
  stroke: "#666666",
  width: 0.7,
  dash: "dashed",
});

// assi ortogonali e tacche
arrow(0, 0, X_AXIS, 0, { stroke: "#000000", width: 1 });
arrow(0, 0, 0, Y_AXIS, { stroke: "#000000", width: 1 });

for (let k = 0; k <= 6; k++) {
  const x = xRe(Math.pow(10, k));
  line(x, 0, x, -0.10, { stroke: "#000000", width: 0.8 });
}
for (const val of [0.1, 0.5, 1, 10, 100]) {
  const y = yCd(val);
  line(0, y, -0.10, y, { stroke: "#000000", width: 0.8 });
}

// curva sfera liscia
const smoothPts = sampleSmooth([
  [1, 24],
  [3, 10.2],
  [10, 4.3],
  [30, 2.1],
  [100, 1.1],
  [300, 0.65],
  [1000, 0.47],
  [3000, 0.45],
  [1e4, 0.46],
  [6e4, 0.48],
  [1.8e5, 0.48],
  [2.5e5, 0.44],
  [2.8e5, 0.34],
  [3.0e5, 0.25],
  [3.25e5, 0.15],
  [3.5e5, 0.10],
  [4.5e5, 0.115],
  [7.0e5, 0.16],
  [1.0e6, 0.20],
]);
polyline(smoothPts, { stroke: "#8c3824", width: 1.1, join: "round" });

// curva sfera rugosa
const roughPts = sampleSmooth([
  [1.2e4, 0.46],
  [1.8e4, 0.43],
  [2.4e4, 0.35],
  [3.0e4, 0.26],
  [3.8e4, 0.22],
  [6.0e4, 0.215],
  [1.5e5, 0.218],
  [3.5e5, 0.225],
  [6.5e5, 0.238],
  [1.0e6, 0.25],
]);
polyline(roughPts, {
  stroke: "#1f4e8c",
  width: 1,
  dash: "dashed",
  join: "round",
});

// freccia spostamento della crisi con la rugosità
arrow(xRe(3e5), yCd(0.25), xRe(3e4), yCd(0.25), {
  stroke: "#2e6b3e",
  width: 0.9,
});

// etichette assi e tacche
for (let k = 0; k <= 6; k++) {
  label("$10^" + k + "$", xRe(Math.pow(10, k)), -0.18, {
    anchor: "below",
    size: 9,
  });
}
label('$Re_"cr"$', xCr, -0.18, { anchor: "below", size: 9 });
label("$Re$", X_AXIS, -0.18, { anchor: "below", size: 9 });

label("$0.1$", -0.18, yCd(0.1), { anchor: "left", size: 9 });
label("$0.5$", -0.18, yCd(0.5), { anchor: "left", size: 9 });
label("$10^0$", -0.18, yCd(1), { anchor: "left", size: 9 });
label("$10^1$", -0.18, yCd(10), { anchor: "left", size: 9 });
label("$10^2$", -0.18, yCd(100), { anchor: "left", size: 9 });
label("$C_D$", -0.18, Y_AXIS - 0.10, { anchor: "left", size: 9 });

// etichette curve e fenomeni
label("liscia", xCr + 0.18, yCd(0.38), {
  anchor: "right",
  color: "#8c3824",
  size: 9,
});
label("rugosa", xRe(2.1e4), yCd(0.25), {
  anchor: "left",
  color: "#1f4e8c",
  size: 9,
});
label("crisi della resistenza", xRe(1.9e5), yCd(0.62), {
  anchor: "above",
  color: "#000000",
  size: 9,
});
```)
