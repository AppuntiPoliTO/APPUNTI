// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const boundary = (t) => [
  2.65 + 2.45 * Math.cos(t) + 0.2 * Math.cos(2 * t) + 0.1 * Math.sin(t),
  1.95 + 1.65 * Math.sin(t) + 0.22 * Math.cos(3 * t) - 0.12 * Math.cos(2 * t),
];

// insieme D
parametric(boundary, 0, 2 * Math.PI, {
  samples: 240,
  closed: true,
  stroke: "#1a5fb4",
  width: 1.0,
  fill: "#1a5fb410",
});

label("$D$", [1.95, 2.05], { size: 12, color: "#1a5fb4" });

// punto interno a D e intorno
const pInt = [3.85, 1.85];
circle(pInt, 0.42, { stroke: "#1a5fb4", width: 0.85 });
circle(pInt, 0.065, { fill: "#1a5fb4", stroke: null });

// punti di frontiera sul contorno
const tDots = [0.35, 0.02, -0.3, -0.62, -0.94, -1.26];
for (const t of tDots) {
  circle(boundary(t), 0.085, { fill: "#1a5fb4", stroke: null });
}

// punto interno al complementare e intorno
const pExt = [6.85, 2.65];
circle(pExt, 0.45, { stroke: "#1a5fb4", width: 0.85 });
circle(pExt, 0.065, { fill: "#1a5fb4", stroke: null });
```)
