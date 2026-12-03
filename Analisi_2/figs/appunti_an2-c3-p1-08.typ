// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const primary = "#1e40af";
const axisColor = "#334155";
const labelColor = "#1e3a8a";

const xAxisY = 0.7;
const yAxisX = 0.8;
const a = 1.75;
const b = 5.45;

function alpha(x) {
  const t = (x - a) / (b - a);
  return 1.40 + 2.20 * t - 5.90 * t * t + 4.35 * t * t * t;
}

function beta(x) {
  const t = (x - a) / (b - a);
  return 3.42 + 0.55 * Math.sin(1.9 * Math.PI * t + 0.15) - 0.52 * t;
}

// assi cartesiani
style({ stroke: axisColor, width: 0.75 });
arrow([0.2, xAxisY], [6.3, xAxisY], { headSize: 0.14 });
arrow([yAxisX, 0.2], [yAxisX, 4.35], { headSize: 0.14 });

// dominio D tra a e b
const xs = linspace(a, b, 100);
const domainPts = [
  ...xs.map(x => [x, alpha(x)]),
  ...xs.slice().reverse().map(x => [x, beta(x)])
];
polygon(domainPts, { fill: "#dbeafe", fillOpacity: 0.45, stroke: null });

plot(alpha, a, b, { stroke: primary, width: 0.95 });
plot(beta, a, b, { stroke: primary, width: 0.95 });

line([a, xAxisY], [a, beta(a)], { stroke: primary, width: 0.75 });
line([b, xAxisY], [b, beta(b)], { stroke: primary, width: 0.75 });

label("$a$", [a, xAxisY], { anchor: "below", dy: -0.10, color: labelColor });
label("$b$", [b, xAxisY], { anchor: "below", dy: -0.10, color: labelColor });
label("$D$", [3.36, 2.52], { color: labelColor });

// sezioni verticali evidenziate
const x1 = a + 0.27 * (b - a);
const x2 = a + 0.60 * (b - a);
for (const xSlice of [x1, x2]) {
  const yLo = alpha(xSlice);
  const yHi = beta(xSlice);
  line([xSlice, yLo - 0.35], [xSlice, yHi + 0.35], { stroke: primary, width: 0.6 });
  line([xSlice, yLo], [xSlice, yHi], { stroke: primary, width: 2.2 });
  circle([xSlice, yLo], 0.055, { fill: primary, stroke: null });
  circle([xSlice, yHi], 0.055, { fill: primary, stroke: null });
}

// punti interni e proiezioni sull'asse x
const xp1 = a + 0.13 * (b - a);
const yp1 = 2.85;
circle([xp1, yp1], 0.055, { fill: primary, stroke: null });
arrow([xp1, yp1], [xp1, xAxisY], { stroke: primary, width: 0.7, headSize: 0.13 });

const xp2 = a + 0.84 * (b - a);
const yp2 = 2.18;
circle([xp2, yp2], 0.055, { fill: primary, stroke: null });
arrow([xp2, yp2], [xp2, xAxisY], { stroke: primary, width: 0.7, headSize: 0.13 });

// richiami per beta(x) e alpha(x)
const arcCenter = [6.945, -0.32];
const arcRadius = 4.0;
const pBetaEnd = polar(arcRadius, 101.54, arcCenter);
arcArrow(arcCenter[0], arcCenter[1], arcRadius, 129.18, 101.54, {
  stroke: primary,
  width: 0.7,
  headSize: 0.14
});
label("$beta(x)$", pBetaEnd, { anchor: "right", dx: 0.10, color: labelColor });

const xAlphaLead = a + 0.85 * (b - a);
const pAlphaStart = [xAlphaLead, alpha(xAlphaLead)];
const pAlphaEnd = [5.85, 1.35];
bezier(pAlphaStart[0], pAlphaStart[1], 5.05, 1.42, 5.45, 1.35, pAlphaEnd[0], pAlphaEnd[1], {
  stroke: primary,
  width: 0.65
});
label("$alpha(x)$", pAlphaEnd, { anchor: "right", dx: 0.08, color: labelColor });
```)
