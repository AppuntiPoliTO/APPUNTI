// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 3.25;
const H = 3.6;
const sinT = 0.28;
const cosT = Math.sqrt(1 - sinT ** 2);

const ryEq = R * sinT;
const HApp = Math.sqrt((H * cosT) ** 2 + (R * sinT) ** 2);

const colMain = "#1e40af";
const colFiber = "#1d4ed8";

// Contorno dell'ellissoide
ellipse(0, 0, R, HApp, {
  fill: "#93c5fd",
  fillOpacity: 0.1,
  stroke: colMain,
  width: 1.0
});

// Disco equatoriale
ellipse(0, 0, R, ryEq, {
  fill: "#60a5fa",
  fillOpacity: 0.2,
  stroke: null
});
parametric(
  a => [R * Math.cos(rad(a)), ryEq * Math.sin(rad(a))],
  0, 180,
  { samples: 60, stroke: colMain, width: 0.7, dash: "dashed", strokeOpacity: 0.65 }
);
parametric(
  a => [R * Math.cos(rad(a)), ryEq * Math.sin(rad(a))],
  180, 360,
  { samples: 60, stroke: colMain, width: 0.9 }
);

// Fili verticali interni tra calotta inferiore e superiore
const fibers = [
  [-1.25, -0.9],
  [-0.1, -0.35],
  [1.3, 0.7]
];

for (const [x0, y0] of fibers) {
  const z0 = H * Math.sqrt(1 - (x0 / R) ** 2 - (y0 / R) ** 2);
  const syEq = -y0 * sinT;
  const syBot = -z0 * cosT + syEq;
  const syTop = z0 * cosT + syEq;
  const syFront = -ryEq * Math.sqrt(1 - (x0 / R) ** 2);

  if (syBot < syFront) {
    line(x0, syBot, x0, Math.min(syFront, syEq), { stroke: colFiber, width: 0.8 });
  }
  const hiddenStart = Math.max(syBot, syFront);
  if (hiddenStart < syEq) {
    line(x0, hiddenStart, x0, syEq, {
      stroke: colFiber,
      width: 0.7,
      dash: "dashed",
      strokeOpacity: 0.55
    });
  }
  line(x0, syEq, x0, syTop, { stroke: colFiber, width: 0.8 });

  circle(x0, syBot, 0.045, { fill: colMain, stroke: null });
  circle(x0, syEq, 0.045, { fill: colFiber, stroke: null });
  circle(x0, syTop, 0.045, { fill: colMain, stroke: null });
}
```)
