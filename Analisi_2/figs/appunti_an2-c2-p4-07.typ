// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const n = 12;
const step = 0.65;
const x0 = 7.5;
const y0 = 6.5;
const arrowColor = "#3c4196";
const dotColor = "#1256b5";

// campo vettoriale a sella F(x, y) = (y - y0, x - x0)
for (let i = 0; i < n; i++) {
  for (let j = 0; j < n; j++) {
    const u = i - x0;
    const v = j - y0;
    const r = Math.hypot(u, v);
    const dir = [v / r, u / r];
    const len = Math.max(0.09, 0.056 * r);
    const center = [i * step, j * step];
    const p1 = vsub(center, vmul(dir, len / 2));
    const p2 = vadd(center, vmul(dir, len / 2));

    arrow(p1, p2, {
      stroke: arrowColor,
      width: clamp(0.55 + 0.075 * r, 0.6, 1.25),
      headSize: Math.min(0.17, 0.75 * len),
      headAngle: 22,
    });
  }
}

// punto di sella evidenziato
circle(x0 * step, y0 * step, 0.085, { fill: dotColor, stroke: null });
```)
