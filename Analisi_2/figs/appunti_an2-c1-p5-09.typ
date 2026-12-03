// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisColor = "#1e3a8a";
const vecColor = "#1d4ed8";

const halfW = 1.35;
const halfH = 1.20;
const o1 = [0, 0];
const o2 = [4.3, 0];

function drawAxes(origin) {
  const [ox, oy] = origin;
  group(() => {
    style({ stroke: axisColor, width: 0.75, cap: "round" });
    line(ox - halfW, oy, ox + halfW, oy);
    line(ox, oy - halfH, ox, oy + halfH);
  });
}

// sistema sinistro: frecce radiali uscenti dall'origine
drawAxes(o1);
const outward = [
  [36, 0.90],
  [62, 0.90],
  [122, 0.85],
  [-144, 0.90],
  [-118, 0.90],
  [-58, 0.85],
];
const vecOpts = { stroke: vecColor, width: 0.9, headSize: 0.13, headAngle: 22, cap: "round" };
for (const [deg, rEnd] of outward) {
  arrow(polar(0.05, deg, o1), polar(rEnd, deg, o1), vecOpts);
}

// sistema destro: frecce radiali entranti verso l'origine
drawAxes(o2);
const rIn = 0.28;
const inward = [
  [25, 1.15],
  [48, 1.15],
  [70, 1.15],
  [122, 1.05],
  [-132, 1.35],
  [-55, 1.10],
];
for (const [deg, rStart] of inward) {
  arrow(polar(rStart, deg, o2), polar(rIn, deg, o2), vecOpts);
}
```)
