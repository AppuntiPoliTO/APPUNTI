// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 1.25;
const pt = (x, y) => [x * s, y * s];

const axisColor = "#334155";
const mainBlue = "#1d4ed8";
const hatchColor = "#2563eb";
const fillBlue = "#3b82f618";

const xHatchStart = -1.05;
const xHatchEnd = 3.55;
const hatchH = 1.65;

polygon([
  pt(xHatchStart, xHatchStart - 1),
  pt(xHatchEnd, xHatchEnd - 1),
  pt(xHatchEnd, xHatchEnd - 1 + hatchH),
  pt(xHatchStart, xHatchStart - 1 + hatchH),
], { fill: fillBlue, stroke: null });

const labelX = 0.84;
for (let x = -0.84; x <= 3.40; x += 0.28) {
  if (Math.abs(x) < 0.05) continue;
  const y0 = x - 1;
  const y1 = Math.abs(x - labelX) < 0.15 ? 1.0 : y0 + hatchH;
  line(pt(x, y0), pt(x, y1), { stroke: hatchColor, width: 0.45, opacity: 0.75 });
}

axes(-1.7 * s, 4.1 * s, -2.2 * s, 3.7 * s, {
  xStep: false,
  yStep: false,
  headSize: 0.14,
  stroke: axisColor,
  width: 0.7,
});

line(pt(-1.15, -2.15), pt(3.75, 2.75), { stroke: mainBlue, width: 1.0 });

const pY = pt(0, -1);
const pX = pt(1, 0);
circle(pY, 0.055, { fill: mainBlue, stroke: null });
circle(pX, 0.055, { fill: mainBlue, stroke: null });

label("$-1$", pY, { anchor: "below-right", dx: 0.08, dy: -0.05, color: mainBlue });
label("$1$", pX, { anchor: "below-right", dx: 0.06, dy: -0.08, color: mainBlue });
label("$D$", pt(labelX, 1.05), { anchor: "above", dy: 0.06, color: mainBlue, size: 11 });

const [acx, acy] = pt(0.6, 1.0);
arcArrow(acx, acy, 2.15 * s, -18, 10, {
  stroke: mainBlue,
  width: 0.85,
  headSize: 0.16,
});
```)
