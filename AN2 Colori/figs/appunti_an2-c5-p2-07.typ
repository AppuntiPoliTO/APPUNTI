// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Intervallo [a, b] suddiviso
const yBar = 1.45;
const xA = 0.45, xB = 3.15;
const ticks = linspace(xA, xB, 13);

line([xA, yBar], [xB, yBar], { stroke: "#1e40af", width: 0.9 });
for (let i = 0; i < ticks.length; i++) {
  const x = ticks[i];
  const h = (i === 0 || i === ticks.length - 1) ? 0.16 : 0.10;
  line([x, yBar - h], [x, yBar + h], {
    stroke: "#1e40af",
    width: (i === 0 || i === ticks.length - 1) ? 0.9 : 0.7
  });
}

label("$a$", [xA, yBar - 0.16], { anchor: "below", dy: -0.10 });
label("$b$", [xB, yBar - 0.16], { anchor: "below", dy: -0.10 });

const xTn = ticks[5], xTn1 = ticks[6];
const qTn = [xTn - 0.30, yBar - 0.70];
const qTn1 = [xTn1 + 0.28, yBar - 0.70];
line([xTn - 0.02, yBar - 0.20], qTn, { stroke: "#1e40af", width: 0.65 });
line([xTn1 + 0.02, yBar - 0.20], qTn1, { stroke: "#1e40af", width: 0.65 });
label("$t_n$", qTn, { anchor: "below", dy: -0.08 });
label("$t_(n+1)$", qTn1, { anchor: "below", dy: -0.08 });

// Freccia curva di parametrizzazione gamma
const mapP0 = [2.25, 2.20];
const mapPc = [3.30, 2.85];
const mapP1 = [4.45, 3.05];
const mapPt = u => [
  (1 - u) ** 2 * mapP0[0] + 2 * (1 - u) * u * mapPc[0] + u ** 2 * mapP1[0],
  (1 - u) ** 2 * mapP0[1] + 2 * (1 - u) * u * mapPc[1] + u ** 2 * mapP1[1]
];
polyline(linspace(0, 0.96, 40).map(mapPt), { stroke: "#1e40af", width: 0.75 });
arrow(mapPt(0.92), mapP1, { stroke: "#1e40af", width: 0.75, headSize: 0.15 });
label("$gamma$", mapPt(0.5), { anchor: "above", dy: 0.12 });

// Curva gamma nello spazio
const cy = x => 2.45 + 0.48 * (x - 6.5) + 0.60 * Math.cos(1.85 * (x - 6.55));
const dcy = x => 0.48 - 0.60 * 1.85 * Math.sin(1.85 * (x - 6.55));

const curvePts = linspace(5.00, 8.95, 100).map(x => [x, cy(x)]);
polyline(curvePts, { stroke: "#1e40af", width: 1.0, cap: "round" });

const x1 = 5.38, x2 = 6.72;
const P1 = [x1, cy(x1)];
const P2 = [x2, cy(x2)];

// Corda tra gamma(t_n) e gamma(t_{n+1})
line(P1, P2, { stroke: "#1e40af", width: 0.85 });

circle(P1, 0.055, { fill: "#1e3a8a", stroke: null });
circle(P2, 0.055, { fill: "#1e3a8a", stroke: null });
label("$gamma(t_n)$", P1, { anchor: "below-right", dx: 0.08, dy: -0.06 });
label("$gamma(t_(n+1))$", P2, { anchor: "below-right", dx: 0.06, dy: -0.08 });

// Freccia di spostamento lungo l'arco
const offsetPt = (x, dist) => {
  const m = dcy(x);
  const len = Math.hypot(m, 1);
  return [x - dist * m / len, cy(x) + dist / len];
};
const dispXs = linspace(x1 + 0.14, x2 - 0.10, 40);
const dispPts = dispXs.map(x => offsetPt(x, 0.20));
polyline(dispPts.slice(0, -1), { stroke: "#2563eb", width: 0.65 });
arrow(dispPts[dispPts.length - 3], dispPts[dispPts.length - 1], {
  stroke: "#2563eb",
  width: 0.65,
  headSize: 0.13
});

// Richiamo spostamento S_n
const sStart = offsetPt(6.50, 0.24);
const sEnd = [7.25, 3.85];
bezier(sStart[0], sStart[1], 6.75, 3.60, sEnd[0], sEnd[1], {
  stroke: "#2563eb",
  width: 0.6
});
label("spost. $S_n$", sEnd, { anchor: "above-right", dx: 0.05, dy: 0.03 });

// Vettore forza F e campo lungo l'arco
const fTip = polar(0.75, 120, P1);
arrow(P1, fTip, { stroke: "#1e3a8a", width: 1.3, headSize: 0.16 });
label("$F$", mid(P1, fTip, 0.55), { anchor: "left", dx: -0.10 });

const fieldXs = linspace(x1, x2, 6).slice(1, -1);
fieldXs.forEach((x, idx) => {
  const base = [x, cy(x)];
  const ang = 114 - idx * 4;
  arrow(base, polar(0.60, ang, base), {
    stroke: "#1e40af",
    width: 0.7,
    headSize: 0.13
  });
});
```)
