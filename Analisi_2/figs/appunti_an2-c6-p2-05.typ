// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// sistema di riferimento in alto a sinistra
const O1 = [1.9, 5.8];
style({ stroke: "#333333", width: 0.7 });
arrow(O1, vadd(O1, [0, 2.0]), { headSize: 0.12 });
arrow(O1, vadd(O1, [3.0, 0.05]), { headSize: 0.12 });
arrow(O1, polar(2.1, 222, O1), { headSize: 0.12 });

circle(O1, 0.08, { fill: "#1b4f9c", stroke: null });

// superficie chiusa attorno all'origine
parametric(
  (t) => {
    const r =
      1.0 +
      0.14 * Math.cos(t - 0.5) -
      0.12 * Math.cos(2 * t + 0.3) +
      0.08 * Math.sin(3 * t);
    return [2.05 + 0.95 * r * Math.cos(t), 6.1 + 1.15 * r * Math.sin(t)];
  },
  0,
  2 * Math.PI,
  { samples: 220, closed: true, stroke: "#1b4f9c", width: 0.9 },
);

// freccia superiore
arrow([3.18, 6.72], [4.55, 7.28], {
  stroke: "#1b4f9c",
  width: 0.9,
  headSize: 0.16,
});

// curve annidate in alto a destra
const blobTopRight = (cx, cy, rx, ry, fn, width = 0.75) =>
  parametric(
    (t) => {
      const r = fn(t);
      return [cx + rx * r * Math.cos(t), cy + ry * r * Math.sin(t)];
    },
    0,
    2 * Math.PI,
    { samples: 200, closed: true, stroke: "#1b4f9c", width },
  );

blobTopRight(
  6.0,
  7.5,
  0.85,
  1.35,
  (t) => 1.0 - 0.12 * Math.cos(2 * t) + 0.08 * Math.sin(t) + 0.05 * Math.cos(3 * t),
  0.9,
);
blobTopRight(6.02, 7.62, 0.36, 0.62, (t) => 1.0 - 0.1 * Math.cos(2 * t) + 0.08 * Math.sin(t));
blobTopRight(6.04, 7.68, 0.17, 0.3, () => 1.0);
ellipse(6.05, 7.7, 0.08, 0.13, { stroke: "#1b4f9c", width: 0.7 });
circle(6.05, 7.7, 0.035, { fill: "#1b4f9c", stroke: null });

// sistema di riferimento in basso a destra
const O3 = [5.3, 2.3];
style({ stroke: "#333333", width: 0.7 });
arrow(O3, vadd(O3, [0, 1.8]), { headSize: 0.12 });
arrow(O3, vadd(O3, [1.9, 0.05]), { headSize: 0.12 });
arrow(O3, polar(2.0, 222, O3), { headSize: 0.12 });

// sfera nell'origine
circle(O3, 0.25, {
  fill: radialGradient(["#5c8ee6", "#1b4f9c", "#0f2d5e"], { center: [0.35, 0.7] }),
  stroke: "#1b4f9c",
  width: 0.8,
});

// superficie chiusa in basso a destra
parametric(
  (t) => [
    5.25 + 0.72 * Math.cos(t) - 0.28 * Math.sin(2 * t) - 0.18 * Math.sin(t),
    2.9 + 1.5 * Math.sin(t),
  ],
  0,
  2 * Math.PI,
  { samples: 220, closed: true, stroke: "#1b4f9c", width: 0.9 },
);

// freccia inferiore
arcArrow(2.6, 4.4, 2.95, -55, -87, {
  stroke: "#1b4f9c",
  width: 0.9,
  headSize: 0.16,
});

// curve annidate in basso a sinistra
blobTopRight(
  1.15,
  1.7,
  0.85,
  1.45,
  (t) => 1.0 - 0.12 * Math.cos(2 * t) - 0.05 * Math.sin(3 * t),
  0.9,
);
blobTopRight(
  1.15,
  1.72,
  0.42,
  0.95,
  (t) => 1.0 - 0.25 * Math.cos(2 * t) + 0.06 * Math.sin(t),
);
blobTopRight(1.15, 1.74, 0.2, 0.58, (t) => 1.0 - 0.28 * Math.cos(2 * t));
ellipse(1.15, 1.76, 0.06, 0.12, { stroke: "#1b4f9c", width: 0.7 });
circle(1.15, 1.76, 0.03, { fill: "#1b4f9c", stroke: null });
```)
