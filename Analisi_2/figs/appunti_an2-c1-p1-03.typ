// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 1.15;
const pt = (u, v) => [u * s, v * s];

const axisColor = "#334155";
const mainBlue = "#1d4ed8";
const hatchColor = "#2563eb";
const fillBlue = "#3b82f618";

const k = 0.75;
const uMin = -2.1;
const uMax = 2.95;
const vMin = -2.1;
const vMax = 2.3;

const regionPts = [
  pt(uMin, vMax),
  ...linspace(uMin, k / vMin, 80).map(u => pt(u, k / u)),
  pt(uMax, vMin),
  ...linspace(k / vMax, uMax, 80).reverse().map(u => pt(u, k / u)),
];
polygon(regionPts, { fill: fillBlue, stroke: null });

const m = 1.15;
for (let b = -4.55; b <= 4.55 + 1e-6; b += 0.65) {
  const lo = Math.max(uMin, (vMin - b) / m);
  const hi = Math.min(uMax, (vMax - b) / m);
  const disc = Math.sqrt(b * b + 4 * m * k);
  const r1 = (-b - disc) / (2 * m);
  const r2 = (-b + disc) / (2 * m);
  const a = Math.max(lo, r1);
  const z = Math.min(hi, r2);
  if (z - a > 0.08) {
    line(pt(a, m * a + b), pt(z, m * z + b), {
      stroke: hatchColor,
      width: 0.48,
      opacity: 0.75,
    });
  }
}

axes(-2.35 * s, 3.2 * s, -2.3 * s, 2.5 * s, {
  xStep: false,
  yStep: false,
  headSize: 0.14,
  stroke: axisColor,
  width: 0.7,
});

plot(x => (k * s * s) / x, (k / vMax) * s, uMax * s, {
  stroke: mainBlue,
  width: 1.0,
  samples: 160,
});
plot(x => (k * s * s) / x, uMin * s, (k / vMin) * s, {
  stroke: mainBlue,
  width: 1.0,
  samples: 160,
});

const arrowStart = pt(-3.3, 1.35);
const arrowEnd = pt(-2.2, 1.35);
arrow(arrowStart, arrowEnd, { stroke: mainBlue, width: 0.9, headSize: 0.16 });
label("$D$", arrowStart, { anchor: "left", dx: -0.12, color: mainBlue, size: 11 });
```)
