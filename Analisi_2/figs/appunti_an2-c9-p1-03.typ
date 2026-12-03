// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const xMin = -2.5;
const xMax = 3.9;
const xPos = 1.8;
const rPos = 3.0;
const tickH = 0.12;
const barY = 0.32;
const dotR = 0.085;
const arcY = -0.90;
const rArc = 2.8;
const accent = "#1f5fa8";

// asse reale e tacche
line(xMin, 0, xMax, 0, { stroke: "black", width: 0.9 });

const ticks = [
  { x: 0, text: "$0$" },
  { x: xPos, text: "$x$" },
  { x: rPos, text: "$R$" },
];

for (const t of ticks) {
  line(t.x, -tickH, t.x, tickH, { stroke: "black", width: 0.8 });
  label(t.text, t.x, -tickH, { anchor: "below", dy: -0.08 });
}

// intervallo evidenziato sopra [x, R]
line(xPos, barY, rPos, barY, { stroke: accent, width: 2.0, cap: "round" });

// punto nell'intervallo (x, R)
const pDot = mid([xPos, 0], [rPos, 0], 0.58);
circle(pDot, dotR, { fill: accent, stroke: accent, width: 0.5 });

// freccia curva verso sinistra da R a x
const xLeft = xPos - 0.25;
const xRight = rPos + 0.15;
const cxArc = (xLeft + xRight) / 2;
const halfSpan = (xRight - xLeft) / 2;
const halfDeg = deg(Math.asin(halfSpan / rArc));
const cyArc = arcY + Math.sqrt(rArc * rArc - halfSpan * halfSpan);
arcArrow(cxArc, cyArc, rArc, 270 + halfDeg, 270 - halfDeg, {
  stroke: accent,
  width: 0.85,
  headSize: 0.15,
});

// freccia verso l'etichetta dell'insieme di convergenza
const arrowStart = [pDot[0], -dotR - 0.03];
const arrowEnd = [pDot[0], -1.45];
arrow(arrowStart, arrowEnd, {
  stroke: accent,
  width: 0.85,
  headSize: 0.15,
});
label("$in$ ins. di converg.", arrowEnd[0] - 0.12, arrowEnd[1], {
  anchor: "below-right",
  dy: -0.08,
});
```)
