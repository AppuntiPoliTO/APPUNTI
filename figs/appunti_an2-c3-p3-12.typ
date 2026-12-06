// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cx = 3;
const cy = 2;
const a = 3;
const b = 2;

const axisColor = "#334155";
const domColor = "#1d4ed8";
const ellColor = "#475569";

// ellisse completa e dominio D (semiellisse superiore)
const ell = ellipse(cx, cy, a, b, { stroke: ellColor, width: 0.85, dash: "dashed" });
parametric(
  (t) => [cx + a * Math.cos(rad(t)), cy + b * Math.sin(rad(t))],
  0,
  180,
  {
    samples: 160,
    closed: true,
    fill: "#dbeafe",
    fillOpacity: 0.55,
    stroke: domColor,
    width: 1.15,
  }
);

// proiezione verticale dal centro sull'asse x
line(ell.center, ell.south, {
  stroke: ellColor,
  width: 0.65,
  dash: "dashed",
});

// assi cartesiani
axes(-0.8, 7.0, -0.8, 4.8, {
  xStep: false,
  yStep: false,
  stroke: axisColor,
  width: 0.75,
  headSize: 0.14,
});

// centro dell'ellisse
circle(ell.center, 0.065, { fill: ellColor, stroke: null });

// richiamo del dominio D
const dStart = [cx + 0.55 * a, cy + 0.55 * b];
const dEnd = [cx + a + 0.45, cy + b + 0.25];
line(dStart, dEnd, { stroke: domColor, width: 0.65 });
circle(dStart, 0.038, { fill: domColor, stroke: null });

// etichette
label("$2$", ell.west, { anchor: "left", dx: -0.14, color: ellColor });
label("$3$", ell.south, { anchor: "below", dy: -0.14, color: ellColor });
label("$D$", dEnd, { anchor: "above-right", dx: 0.05, dy: 0.03, color: domColor });
```)