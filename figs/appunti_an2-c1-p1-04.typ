// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 1.1;
const proj = (x, y, z) => vadd([y * s, z * s], polar(x * 0.72 * s, -135));

const axisColor = "#334155";
const mainBlue = "#1d4ed8";
const hatchColor = "#2563eb";
const planeFill = "#93c5fd38";

const lowerHatches = [
  [0.5, -1.1, -0.5, 1.1],
  [-0.2, 1.15, -0.7, 1.1],
  [-0.2, 2.05, -0.6, 1.1],
];
for (const [x, y, z0, z1] of lowerHatches) {
  line(proj(x, y, z0), proj(x, y, z1), {
    stroke: hatchColor,
    width: 0.55,
    opacity: 0.75,
  });
}

line(proj(0, 0, -0.9), proj(0, 0, 2), { stroke: axisColor, width: 0.85 });
arrow(proj(0, 0, 0), proj(3.0, 0, 0), {
  stroke: axisColor,
  width: 0.85,
  headSize: 0.15,
});
arrow(proj(0, 0, 0), proj(0, 3.6, 0), {
  stroke: axisColor,
  width: 0.85,
  headSize: 0.15,
});

const pxMin = -1.1;
const pxMax = 1.1;
const pyMin = -1.8;
const pyMax = 2.4;
const planePts = [
  proj(pxMin, pyMin, 2),
  proj(pxMin, pyMax, 2),
  proj(pxMax, pyMax, 2),
  proj(pxMax, pyMin, 2),
];
polygon(planePts, {
  fill: planeFill,
  stroke: mainBlue,
  width: 0.85,
  dash: "dashed",
});

arrow(proj(0, 0, 2), proj(0, 0, 3.7), {
  stroke: axisColor,
  width: 0.85,
  headSize: 0.15,
});

const pZ2 = proj(0, 0, 2);
circle(pZ2, 0.055, { fill: mainBlue, stroke: null });

const upperHatches = [
  [-0.35, -1.25, 2, 3.4],
  [0.45, -0.55, 2, 3.4],
  [-0.35, 0.85, 2, 3.4],
  [-0.35, 1.70, 2, 3.4],
];
for (const [x, y, z0, z1] of upperHatches) {
  line(proj(x, y, z0), proj(x, y, z1), {
    stroke: hatchColor,
    width: 0.55,
    opacity: 0.75,
  });
}

const pLeaderStart = proj(-0.15, 1.95, 2);
const pLeaderEnd = vadd(pLeaderStart, [1.25 * s, 0.52 * s]);
arrow(pLeaderStart, pLeaderEnd, {
  stroke: mainBlue,
  width: 0.8,
  headSize: 0.15,
});

label("$x$", proj(3.0, 0, 0), {
  anchor: "below-left",
  dx: -0.05,
  dy: -0.05,
  color: axisColor,
});
label("$y$", proj(0, 3.6, 0), {
  anchor: "below-right",
  dx: 0.05,
  dy: -0.06,
  color: axisColor,
});
label("$z$", proj(0, 0, 3.7), {
  anchor: "above-left",
  dx: -0.06,
  dy: 0.03,
  color: axisColor,
});
label("$2$", pZ2, {
  anchor: "above-right",
  dx: 0.08,
  dy: 0.04,
  color: mainBlue,
});
label("$z = 2$", pLeaderEnd, {
  anchor: "right",
  dx: 0.08,
  color: mainBlue,
});
```)
