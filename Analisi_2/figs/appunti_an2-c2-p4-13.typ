// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// assi cartesiani
const axisOpts = { stroke: "#4a5568", width: 0.55 };
line(-3.4, 0, 3.8, 0, axisOpts);
line(0, -3.1, 0, 3.2, axisOpts);

// circonferenza centrata nell'origine
const R = 1.8;
const vecLen = 1.2;
circle(0, 0, R, { stroke: "#1f53a4", width: 0.95 });

// vettori radiali uscenti di modulo uniforme
const angles = [14, 43, 72, 104, 140, 168, 215, 245, 290, 342];

for (const deg of angles) {
  arrow(polar(R, deg), polar(R + vecLen, deg), {
    stroke: "#0f3a7d",
    width: 1.0,
    headSize: 0.19,
    headAngle: 23,
  });
}
```)
