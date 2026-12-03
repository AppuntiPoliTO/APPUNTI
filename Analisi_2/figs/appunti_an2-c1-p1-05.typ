// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 1.15;
const r = 2.0 * s;
const rx = r;
const ry = 0.34 * r;

const axisColor = "#334155";
const mainBlue = "#1d4ed8";

const uX = polar(1, -145);
const tX2 = 1 / Math.hypot(uX[0] / rx, uX[1] / ry);
const pX2 = vmul(uX, tX2);
const pY2 = [r, 0];

parametric(deg => [polar(rx, deg)[0], polar(ry, deg)[1]], 0, 180, {
  stroke: mainBlue,
  width: 0.7,
  dash: "dashed",
  samples: 100,
});

line([0, -r], [0, r], {
  stroke: axisColor,
  width: 0.65,
  dash: "densely-dashed",
  opacity: 0.65,
});
line([0, 0], pY2, {
  stroke: axisColor,
  width: 0.65,
  dash: "densely-dashed",
  opacity: 0.65,
});
line([0, 0], pX2, {
  stroke: axisColor,
  width: 0.65,
  dash: "densely-dashed",
  opacity: 0.65,
});

circle(0, 0, r, {
  fill: radialGradient(
    [
      ["rgba(239, 246, 255, 0.55)", 0],
      ["rgba(96, 165, 250, 0.35)", 0.55],
      ["rgba(29, 78, 216, 0.42)", 1],
    ],
    { center: [0.35, 0.68], radius: 0.6 }
  ),
  stroke: mainBlue,
  width: 0.9,
});

parametric(deg => [polar(rx, deg)[0], polar(ry, deg)[1]], 180, 360, {
  stroke: mainBlue,
  width: 0.85,
  samples: 100,
});

line([0, -1.35 * r], [0, -r], { stroke: axisColor, width: 0.8 });
arrow([0, r], [0, 1.55 * r], {
  stroke: axisColor,
  width: 0.8,
  headSize: 0.14,
});
arrow(pY2, [1.75 * r, 0], {
  stroke: axisColor,
  width: 0.8,
  headSize: 0.14,
});
arrow(pX2, vmul(uX, 1.65 * r), {
  stroke: axisColor,
  width: 0.8,
  headSize: 0.14,
});

circle(pX2, 0.055, { fill: mainBlue, stroke: null });
circle(pY2, 0.055, { fill: mainBlue, stroke: null });

const pDStart = [1.45 * r, 0.82 * r];
const pDEnd = [0.35 * r, 0.32 * r];
arrow(pDStart, pDEnd, {
  stroke: mainBlue,
  width: 0.85,
  headSize: 0.15,
});

label("$2$", pX2, {
  anchor: "below-right",
  dx: 0.04,
  dy: -0.09,
  color: mainBlue,
});
label("$2$", pY2, {
  anchor: "below-right",
  dx: 0.06,
  dy: -0.06,
  color: mainBlue,
});
label("$D$", pDStart, {
  anchor: "above-right",
  dx: 0.06,
  dy: 0.04,
  color: mainBlue,
  size: 11,
});
```)
