// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// assi cartesiani
axes(-0.7, 7.0, -0.5, 4.5, {
  xStep: false,
  yStep: false,
  headSize: 0.14,
  stroke: "#334155",
  width: 0.7,
});

// rettangolo A
const R = rect(1.3, 1.3, 5.2, 2.8, {
  fill: "#dbeafe",
  fillOpacity: 0.4,
  stroke: "#1d4ed8",
  width: 1.05,
});

// curve chiuse annidate (contrazione verso un punto)
const blob = (cx, cy, rx, ry, shapeFn, opts = {}) =>
  parametric(
    (t) => {
      const r = shapeFn(t);
      return [cx + rx * r * Math.cos(t), cy + ry * r * Math.sin(t)];
    },
    0,
    2 * Math.PI,
    { samples: 240, closed: true, ...opts },
  );

blob(
  4.1,
  2.85,
  1.35,
  0.85,
  (t) =>
    1.0 -
    0.08 * Math.cos(t) -
    0.16 * Math.cos(4 * t) -
    0.08 * Math.cos(3 * t) +
    0.05 * Math.sin(t),
  { stroke: "#15803d", width: 0.95 },
);

blob(
  4.0,
  2.82,
  0.58,
  0.34,
  (t) => 1.0 + 0.22 * Math.cos(2 * t) + 0.12 * Math.sin(2 * t),
  { stroke: "#475569", width: 0.9 },
);

blob(
  4.05,
  2.82,
  0.28,
  0.08,
  (t) => 1.0 + 0.1 * Math.cos(2 * t) + 0.06 * Math.sin(t),
  { stroke: "#b91c1c", width: 0.85 },
);

// etichetta
label("$A$", mid(R.east, R.se, 0.3), {
  anchor: "right",
  dx: 0.2,
  color: "#1d4ed8",
});
```)