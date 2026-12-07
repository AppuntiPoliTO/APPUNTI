// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cLvl = "#1d4ed8";
const cMin = "#15803d";

const contours = [
  { center: [0, 0.06], a: 1.15, b: 0.98, phi: 35, val: "$12$", deg: 10, anchor: "above-right", dx: 0.08, dy: 0.05 },
  { center: [-0.12, -0.04], a: 2.25, b: 1.9, phi: 35, val: "$15$", deg: 22, anchor: "above-right", dx: 0.06, dy: 0.06 },
  { center: [-0.22, -0.12], a: 3.4, b: 2.85, phi: 35, val: "$21$", deg: 4, anchor: "above-right", dx: 0.08, dy: 0.04 },
];

function contourPt(c, deg) {
  const m = 1 + 0.025 * Math.cos(rad(3 * deg + 30));
  const u = c.a * m * Math.cos(rad(deg));
  const v = c.b * m * Math.sin(rad(deg));
  return vadd(c.center, vadd(polar(u, c.phi), polar(v, c.phi + 90)));
}

// curve di livello (blu)
for (const c of contours) {
  parametric((t) => contourPt(c, t), 0, 360, { samples: 240, closed: true, stroke: cLvl, width: 1.0 });
  label(c.val, contourPt(c, c.deg), { anchor: c.anchor, dx: c.dx, dy: c.dy, color: cLvl });
}

// punto di minimo (verde)
const peak = [0, -0.06];
circle(peak, 0.11, { fill: cMin, stroke: null });
label("$10$", peak, { anchor: "above", dy: 0.16, color: cMin });
```)