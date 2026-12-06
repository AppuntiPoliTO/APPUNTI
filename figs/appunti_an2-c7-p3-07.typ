// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const r = 2.25;
const h = 1.95;
const k = 0.26;
const R = Math.hypot(r, h);
const alpha = deg(Math.atan2(h, r));

const axisCol = "#334155";
const capCol = "#1d4ed8";
const rimCol = "#b91c1c";
const projCol = "#15803d";

const ellPt = (cy, t) => [r * Math.cos(rad(t)), cy + k * r * Math.sin(rad(t))];

// Assi coordinati
style({ width: 0.7, stroke: axisCol });
line([0, 0], [0, R + 0.75]);
line([0, 0], [4.0, 0]);
line([0, 0], polar(3.5, -142));

// Circonferenza proiettata sul piano xy (curva gamma barrata)
ellipse(0, 0, r, k * r, {
  fill: "#dcfce7",
  fillOpacity: 0.45,
  stroke: projCol,
  width: 1.0
});

// Proiezione cilindrica verticale
line([-r, h], [-r, 0], { width: 0.65, stroke: "#64748b", dash: "dashed" });
line([r, h], [r, 0], { width: 0.65, stroke: "#64748b", dash: "dashed" });

// Calotta sferica superiore
const capPts = [
  ...linspace(alpha, 180 - alpha, 56).map(t => polar(R, t)),
  ...linspace(180, 360, 56).map(t => ellPt(h, t))
];
polygon(capPts, { fill: "#dbeafe", fillOpacity: 0.45, stroke: null });
arc(0, 0, R, alpha, 180 - alpha, { width: 1.05, stroke: capCol });

// Bordo della calotta a quota h
ellipse(0, h, r, k * r, {
  fill: "#fee2e2",
  fillOpacity: 0.35,
  stroke: rimCol,
  width: 1.05
});

// Frecce di orientazione antioraria su entrambe le circonferenze
for (const [cy, col] of [[0, projCol], [h, rimCol]]) {
  for (const t of [244, 296]) {
    arrow(ellPt(cy, t - 4), ellPt(cy, t), {
      stroke: col,
      width: 1.05,
      headSize: 0.18,
      headAngle: 26
    });
  }
}

// Origine
circle([0, 0], 0.045, { fill: axisCol, stroke: null });

// Richiamo ed etichetta gamma barrata
const pCurve = ellPt(0, 318);
const pLabel = [2.45, -0.82];
line(pCurve, pLabel, { width: 0.7, stroke: projCol });
label("$overline(gamma)$", pLabel, { anchor: "below-right", dx: 0.06, dy: -0.04, color: projCol });
```)