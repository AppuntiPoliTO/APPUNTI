// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 1.4;
const r1 = 1 * s;
const r2 = 2 * s;
const ang1 = 30;
const ang2 = 60;
const domCol = "#1d4ed8";
const rayCol = "#15803d";
const radCol = "#475569";
const axisCol = "#334155";

// assi cartesiani
axes(-2.5 * s, 3.0 * s, -2.4 * s, 2.5 * s, {
  xStep: false,
  yStep: false,
  xLabel: "$x$",
  yLabel: "$y$",
  stroke: axisCol,
  width: 0.65,
  headSize: 0.14
});

// regione D (riempimento e tratteggio)
const sector = path({ fill: "#dbeafe", fillOpacity: 0.55, stroke: null });
sector.moveTo(...polar(r1, ang1))
  .lineTo(...polar(r2, ang1))
  .arc(0, 0, r2, ang1, ang2)
  .lineTo(...polar(r1, ang2))
  .arc(0, 0, r1, ang2, ang1)
  .close();

const hatchAng = 75;
const u = polar(1, hatchAng);
const n = [-u[1], u[0]];
const dMin = r2 * Math.sin(rad(ang1 - hatchAng));
const dMax = r1 * Math.sin(rad(ang2 - hatchAng));
const step = 0.22;

for (let d = dMin + 0.12; d <= dMax - 0.05; d += step) {
  const tAng1 = -d / Math.tan(rad(hatchAng - ang1));
  const tAng2 = -d / Math.tan(rad(hatchAng - ang2));
  const tR1 = Math.abs(d) < r1 ? Math.sqrt(r1 * r1 - d * d) : 0;
  const tR2 = Math.sqrt(r2 * r2 - d * d);
  const tMin = Math.max(tAng1, tR1);
  const tMax = Math.min(tAng2, tR2);
  if (tMax - tMin > 0.03) {
    const pStart = vadd(vmul(n, d), vmul(u, tMin));
    const pEnd = vadd(vmul(n, d), vmul(u, tMax));
    line(pStart, pEnd, { stroke: domCol, width: 0.45, opacity: 0.55 });
  }
}

// circonferenze concentriche
circle(0, 0, r1, { stroke: radCol, width: 0.85, dash: "dashed" });
circle(0, 0, r2, { stroke: radCol, width: 0.85, dash: "dashed" });

// semirette
const ray1End = polar(3.15 * s, ang1);
const ray2End = polar(2.9 * s, ang2);
line([0, 0], ray1End, { stroke: rayCol, width: 0.9 });
line([0, 0], ray2End, { stroke: rayCol, width: 0.9 });

// contorno netto del settore D
arc(0, 0, r1, ang1, ang2, { stroke: domCol, width: 1.2 });
arc(0, 0, r2, ang1, ang2, { stroke: domCol, width: 1.2 });
line(polar(r1, ang1), polar(r2, ang1), { stroke: domCol, width: 1.2 });
line(polar(r1, ang2), polar(r2, ang2), { stroke: domCol, width: 1.2 });

// richiamo regione D
const pIn = polar(1.55 * s, 45);
const pOut = polar(2.35 * s, 44);
circle(pIn, 0.04, { fill: domCol, stroke: null });
line(pIn, pOut, { stroke: domCol, width: 0.6 });

// etichette
label("$1$", [r1, 0], { anchor: "below-right", dx: 0.06, dy: -0.06, color: radCol });
label("$2$", [r2, 0], { anchor: "below-right", dx: 0.06, dy: -0.06, color: radCol });
label("$D$", pOut, { anchor: "above-right", dx: 0.04, dy: 0.02, color: domCol });
label("$y = sqrt(3) x$", ray2End, { anchor: "right", dx: 0.08, color: rayCol });
label("$y = sqrt(3)/3 x$", ray1End, { anchor: "right", dx: 0.08, color: rayCol });
```)