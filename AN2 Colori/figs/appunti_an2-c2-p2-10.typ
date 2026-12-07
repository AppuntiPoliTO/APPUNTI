// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cLvl = "#15803d";
const cPeak = "#b91c1c";

const contours = [
  { center: [0, 0.08], a: 1.2, b: 0.9, phi: 32, val: "$7$", deg: -12, anchor: "right", dx: 0.1, dy: 0 },
  { center: [-0.18, -0.05], a: 2.35, b: 1.75, phi: 32, val: "$6$", deg: 2, anchor: "above-right", dx: 0.08, dy: 0.04 },
  { center: [-0.32, -0.15], a: 3.55, b: 2.6, phi: 32, val: "$4$", deg: -18, anchor: "right", dx: 0.1, dy: 0 },
];

function contourPt(c, deg) {
  const m = 1 + 0.03 * Math.cos(rad(3 * deg - 20));
  const u = c.a * m * Math.cos(rad(deg));
  const v = c.b * m * Math.sin(rad(deg));
  return vadd(c.center, vadd(polar(u, c.phi), polar(v, c.phi + 90)));
}

// curve di livello (verde)
for (const c of contours) {
  parametric((t) => contourPt(c, t), 0, 360, { samples: 240, closed: true, stroke: cLvl, width: 1.0 });
  label(c.val, contourPt(c, c.deg), { anchor: c.anchor, dx: c.dx, dy: c.dy, color: cLvl });
}

// punto di massimo (bordeaux)
const peak = [0, -0.08];
circle(peak, 0.11, { fill: cPeak, stroke: null });
label("$10$", peak, { anchor: "above", dy: 0.18, color: cPeak });
```)