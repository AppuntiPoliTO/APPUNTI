// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// assi cartesiani
const axisOpts = { stroke: "#4a5568", width: 0.55 };
line(-2.8, 0, 3.3, 0, axisOpts);
line(0, -2.5, 0, 2.8, axisOpts);

// circonferenza centrata nell'origine
const R = 1.5;
circle(0, 0, R, { stroke: "#1f53a4", width: 0.95 });

// vettori radiali uscenti
const vectors = [
  [12, 1.15],
  [33, 2.20],
  [52, 0.85],
  [73, 1.55],
  [102, 0.95],
  [142, 1.25],
  [214, 2.80],
  [238, 1.15],
  [288, 2.40],
  [342, 1.05],
];

for (const [deg, len] of vectors) {
  const start = polar(R, deg);
  const end = polar(R + len, deg);
  arrow(start, end, {
    stroke: "#0f3a7d",
    width: 1.0,
    headSize: 0.19,
    headAngle: 23,
  });
}
```)
