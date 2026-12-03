// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisColor = "#1e293b";
const curveColor = "#1d4ed8";

// assi cartesiani
style({ stroke: axisColor, width: 0.75 });
line(-3.3, 0, 3.3, 0);
line(0, -2.6, 0, 2.9);

// spirale uscente dall'origine
const rMax = 2.55;
const theta0 = 20;
const sweep = 725;

parametric(
  (t) => polar(rMax * Math.pow(t, 0.7), theta0 + sweep * t),
  0,
  1,
  { samples: 320, stroke: curveColor, width: 1.1 }
);

// punto nell'origine
circle(0, 0, 0.065, { fill: curveColor, stroke: null });
```)
