// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const primary = "#1d4ed8";
const gridColor = "#94a3b8";
const accent = "#475569";
const accentFill = "#e2e8f0";

const dx = 0.58;
const dy = 0.58;
const x0 = 1.60;
const y0 = 1.25;

const xs = range(9).map(k => x0 + k * dx);
const ys = range(3).map(k => y0 + k * dy);

const xMin = 0.85;
const xMax = 6.95;
const yMin = 0.80;
const yMax = 3.45;

// dominio D
function domainPoint(deg) {
  const t = rad(deg);
  const x = 3.62 + 2.30 * Math.cos(t) + 0.12 * Math.sin(2 * t);
  const y = 2.14 + 0.89 * Math.sin(t) - 0.07 * Math.cos(t) + 0.06 * Math.sin(2 * t);
  return [x, y];
}

parametric(domainPoint, 0, 360, {
  samples: 140,
  closed: true,
  fill: "#dbeafe",
  fillOpacity: 0.45,
  stroke: null
});

// griglia di suddivisione
style({ stroke: gridColor, width: 0.6 });
for (const x of xs) {
  line([x, yMin], [x, yMax]);
}
for (const y of ys) {
  line([xMin, y], [xMax, y]);
}

// contorno del dominio
parametric(domainPoint, 0, 360, {
  samples: 140,
  closed: true,
  stroke: primary,
  width: 1.15
});

// cella Q_ij evidenziata
const qij = rect(xs[3], ys[1], dx, dy, {
  fill: accentFill,
  fillOpacity: 0.65,
  stroke: accent,
  width: 1.15
});

// evidenziazioni degli indici i e j
line([xs[3], ys[0]], [xs[4], ys[0]], { stroke: accent, width: 2.8, cap: "round" });
line([xs[0], ys[1]], [xs[0], ys[2]], { stroke: accent, width: 2.8, cap: "round" });

// richiamo ed etichette
const pStart = qij.center;
const pEnd = [7.45, 3.20];
bezier(pStart[0], pStart[1], 5.05, 2.72, 6.25, 3.16, pEnd[0], pEnd[1], {
  stroke: accent,
  width: 0.8
});

label("$Q_(i j)$", pEnd, { anchor: "right", dx: 0.08, color: accent });
label("$i$", [0.5 * (xs[3] + xs[4]), yMin], { anchor: "below", dy: -0.10, color: accent });
label("$j$", [xMin, 0.5 * (ys[1] + ys[2])], { anchor: "left", dx: -0.12, color: accent });
label("$D$", [5.45, 1.55], { anchor: "center", color: primary });
```)