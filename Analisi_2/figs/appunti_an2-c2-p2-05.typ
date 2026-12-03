// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const r = 1.1;

parametric(
  t => [
    -0.45 + 3.75 * Math.cos(t) - 0.45 * Math.sin(t),
    -0.20 * Math.cos(t) + 1.95 * Math.sin(t) + 0.12 * Math.sin(2 * t),
  ],
  0,
  2 * Math.PI,
  {
    samples: 240,
    closed: true,
    stroke: "#1565c0",
    width: 1.0,
  }
);

circle(0, 0, r, {
  stroke: "#1565c0",
  width: 0.9,
  fill: "#dbeafe",
  fillOpacity: 0.3,
});

const a1 = 76;
const a2 = 24;

line(polar(1.65, a1 + 180), polar(2.2, a1), { stroke: "#334155", width: 0.75 });
line(polar(2.1, a2 + 180), polar(3.9, a2), { stroke: "#334155", width: 0.75 });

line(polar(r, a1 + 180), polar(r, a1), { stroke: "#1565c0", width: 1.7 });
line(polar(r, a2 + 180), polar(r, a2), { stroke: "#1565c0", width: 1.7 });

circle(0, 0, 0.08, { fill: "#1565c0", stroke: null });

label("$P_0$", [0, 0], { anchor: "above-left", dx: -0.14, dy: 0.14 });
```)
