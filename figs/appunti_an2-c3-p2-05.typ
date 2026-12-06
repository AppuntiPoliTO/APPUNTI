// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const sx = 1.15;
const sy = 0.65;
const pt = (x, y) => [x * sx, y * sy];

const axisCol = "#334155";
const paraCol = "#15803d";
const lineCol = "#b91c1c";
const ptsCol = "#475569";

// Regione D
const domainPts = [
  pt(0, 0),
  ...linspace(1, 0, 60).map(x => pt(x, 3 - x * x)),
];
polygon(domainPts, { fill: "#dbeafe", fillOpacity: 0.5, stroke: null });

// Tratteggio interno a D
const hatchSlope = 0.28;
for (let b = 0.25; b <= 2.85; b += 0.22) {
  const xLine = b / (2 - hatchSlope);
  const xPara = (-hatchSlope + Math.sqrt(hatchSlope * hatchSlope + 4 * (3 - b))) / 2;
  const xEnd = Math.min(xLine, xPara);
  if (xEnd > 0.03) {
    line(pt(0, b), pt(xEnd, hatchSlope * xEnd + b), {
      stroke: "#1d4ed8",
      width: 0.45,
      opacity: 0.45,
    });
  }
}

// Assi cartesiani
arrow(pt(-3.4, 0), pt(2.8, 0), { stroke: axisCol, width: 0.7, headSize: 0.14 });
arrow(pt(0, -6.5), pt(0, 3.8), { stroke: axisCol, width: 0.7, headSize: 0.14 });
label("$x$", pt(2.8, 0), { anchor: "below-left", dx: -0.05, dy: -0.08, color: axisCol });
label("$y$", pt(0, 3.8), { anchor: "below-right", dx: 0.1, dy: -0.05, color: axisCol });

// Retta y = 2x e parabola y = 3 - x^2
line(pt(-3.2, -6.4), pt(1.9, 3.8), { stroke: lineCol, width: 1.05 });
parametric(t => pt(t, 3 - t * t), -3, 0, {
  stroke: paraCol,
  width: 0.85,
  dash: "dashed",
});
parametric(t => pt(t, 3 - t * t), 0, 1.35, {
  stroke: paraCol,
  width: 1.15,
});

// Proiezione del punto di intersezione (1, 2)
const pInt = pt(1, 2);
const pTick = pt(1, 0);
line(pInt, pTick, { stroke: ptsCol, width: 0.6, dash: "dashed" });
line(vadd(pTick, [0, -0.06]), vadd(pTick, [0, 0.06]), { stroke: ptsCol, width: 0.75 });

// Punti notevoli
circle(pt(0, 3), 0.058, { fill: ptsCol, stroke: null });
circle(pInt, 0.058, { fill: ptsCol, stroke: null });
circle(pt(-3, -6), 0.058, { fill: ptsCol, stroke: null });

// Etichette
label("$3$", pt(0, 3), { anchor: "left", dx: -0.12, color: ptsCol });
label("$1$", pTick, { anchor: "below", dy: -0.1, color: ptsCol });
label("$y = 2x$", pt(1.7, 3.4), { anchor: "right", dx: 0.12, color: lineCol });
label("$y = 3 - x^2$", pt(1.28, 1.35), { anchor: "right", dx: 0.10, color: paraCol });

const pDLabel = pt(-0.75, 1.4);
const pDTarget = pt(0.45, 1.65);
line(pDLabel, pDTarget, { stroke: "#1d4ed8", width: 0.55 });
label("$D$", pDLabel, { anchor: "left", dx: -0.06, color: "#1d4ed8" });
```)