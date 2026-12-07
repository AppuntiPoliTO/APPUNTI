// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const n = 8;
const step = 0.9;
const xStart = -((n - 1) * step) / 2;
const xMargin = 0.7;
const yBot = -1.2;
const yTop = 1.8;
const blue = "#1b4da6";

style({ stroke: blue, cap: "round", join: "round" });

// asse orizzontale
line([xStart - xMargin, 0], [-xStart + xMargin, 0], { width: 0.85 });

// curve di livello parallele
for (const i of range(n)) {
  const x = xStart + i * step;
  line([x, yBot], [x, yTop], { width: 0.9 });
}
```)
