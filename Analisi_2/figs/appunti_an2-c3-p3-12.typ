// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cx = 3;
const cy = 2;
const a = 3;
const b = 2;

// ellisse e dominio D (semiellisse superiore)
const ell = ellipse(cx, cy, a, b, { stroke: "#1a5fb4", width: 0.95 });
parametric(
  (t) => [cx + a * Math.cos(rad(t)), cy + b * Math.sin(rad(t))],
  0,
  180,
  {
    samples: 160,
    closed: true,
    fill: "#3584e426",
    stroke: "#1a5fb4",
    width: 1.0,
  }
);

// proiezione verticale dal centro sull'asse x
line(ell.center, ell.south, {
  stroke: "#555555",
  width: 0.6,
  dash: "dashed",
});

// assi cartesiani
axes(-0.8, 7.0, -0.8, 4.8, {
  xStep: false,
  yStep: false,
  stroke: "#222222",
  width: 0.75,
  headSize: 0.14,
});

// centro dell'ellisse
circle(ell.center, 0.06, { fill: "#1a5fb4", stroke: null });

// richiamo del dominio D
const dStart = [cx + 0.55 * a, cy + 0.55 * b];
const dEnd = [cx + a + 0.45, cy + b + 0.25];
line(dStart, dEnd, { stroke: "#1a5fb4", width: 0.6 });
circle(dStart, 0.035, { fill: "#1a5fb4", stroke: null });

// etichette
label("$2$", ell.west, { anchor: "left", dx: -0.14 });
label("$3$", ell.south, { anchor: "below", dy: -0.14 });
label("$D$", dEnd, { anchor: "above-right", dx: 0.05, dy: 0.03 });
```)
