// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const r = 2.25;
const h = 1.95;
const k = 0.26;
const R = Math.hypot(r, h);
const alpha = deg(Math.atan2(h, r));

const ellPt = (cy, t) => [r * Math.cos(rad(t)), cy + k * r * Math.sin(rad(t))];

// Assi coordinati
style({ width: 0.7, stroke: "#334155" });
line([0, 0], [0, R + 0.75]);
line([0, 0], [4.0, 0]);
line([0, 0], polar(3.5, -142));

// Circonferenza proiettata sul piano xy (curva gamma barrata)
ellipse(0, 0, r, k * r, {
  fill: "#3b82f6",
  fillOpacity: 0.12,
  stroke: "#1d4ed8",
  width: 0.95
});

// Proiezione cilindrica verticale
line([-r, h], [-r, 0], { width: 0.65, stroke: "#475569" });
line([r, h], [r, 0], { width: 0.65, stroke: "#475569" });

// Calotta sferica superiore
const capPts = [
  ...linspace(alpha, 180 - alpha, 56).map(t => polar(R, t)),
  ...linspace(180, 360, 56).map(t => ellPt(h, t))
];
polygon(capPts, { fill: "#3b82f6", fillOpacity: 0.14, stroke: null });
arc(0, 0, R, alpha, 180 - alpha, { width: 0.95, stroke: "#0f172a" });

// Bordo della calotta a quota h
ellipse(0, h, r, k * r, {
  fill: "#3b82f6",
  fillOpacity: 0.14,
  stroke: "#1d4ed8",
  width: 0.9
});

// Frecce di orientazione antioraria su entrambe le circonferenze
for (const cy of [0, h]) {
  for (const t of [244, 296]) {
    arrow(ellPt(cy, t - 4), ellPt(cy, t), {
      stroke: "#1d4ed8",
      width: 0.9,
      headSize: 0.18,
      headAngle: 26
    });
  }
}

// Origine
circle([0, 0], 0.04, { fill: "#0f172a", stroke: null });

// Richiamo ed etichetta gamma barrata
const pCurve = ellPt(0, 318);
const pLabel = [2.45, -0.82];
line(pCurve, pLabel, { width: 0.65, stroke: "#1d4ed8" });
label("$overline(gamma)$", pLabel, { anchor: "below-right", dx: 0.06, dy: -0.04, color: "#0f172a" });
```)
