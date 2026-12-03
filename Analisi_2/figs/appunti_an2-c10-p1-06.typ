// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const P = 0.95;
const A = 1.0;

const xMin = -2.95 * P;
const xMax = 4.95 * P;
const yMin = -1.25 * A;
const yMax = 1.35 * A;

axes(xMin, xMax, yMin, yMax, {
  xStep: false,
  yStep: false,
  headSize: 0.13,
  width: 0.6,
  stroke: "#222222",
});

// tacche su -pi e pi
style({ stroke: "#222222", width: 0.5 });
line(-P, -0.07, -P, 0.07);
line(P, -0.07, P, 0.07);

// linee verticali tratteggiate di discontinuità
style({ stroke: "#4b5563", width: 0.5, dash: "dashed" });
for (const k of [-1, 1, 3]) {
  line(k * P, -A, k * P, A);
}

// onda a dente di sega
const segs = [
  [-2.75, -1, -1],
  [-1, 1, 0],
  [1, 3, 1],
  [3, 4.65, 2],
];

style({ stroke: "#1d4ed8", width: 1.05, cap: "round" });
for (const [t0, t1, k] of segs) {
  const y0 = (t0 - 2 * k) * A;
  const y1 = (t1 - 2 * k) * A;
  line(t0 * P, y0, t1 * P, y1);
}

// etichette
label("$-pi$", [-P, 0], { anchor: "below-left", dx: -0.05, dy: -0.08 });
label("$pi$", [P, 0], { anchor: "below-right", dx: 0.05, dy: -0.08 });
label("$x$", perp([0, 0], [P, A], 0.14, 0.62), { anchor: "above-left" });
label("onda a \\ dente \\ di sega", [xMax + 0.15, 0], {
  anchor: "right",
  dx: 0.05,
});
```)
