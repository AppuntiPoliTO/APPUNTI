// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const S = 2.2;
const pt = (x, y) => [x * S, y * S];
const upper = x => 2 - (x * x) / 4;
const lower = x => Math.exp(-x);

const axisCol = "#334155";
const upperCol = "#15803d";
const lowerCol = "#b91c1c";
const boundCol = "#475569";

// Assi cartesiani
axes(-0.45 * S, 2.85 * S, -0.4 * S, 2.35 * S, {
  xStep: false,
  yStep: false,
  stroke: axisCol,
  width: 0.65,
  headSize: 0.14
});

// Regione D
const xs = linspace(0, 2, 120);
const regionPts = [
  ...xs.map(x => pt(x, upper(x))),
  ...xs.slice().reverse().map(x => pt(x, lower(x)))
];
polygon(regionPts, { fill: "#dbeafe", fillOpacity: 0.5, stroke: null });

// Retta verticale x = 2 tratteggiata e tacca sull'asse
line(pt(2, 0), pt(2, 1.45), { stroke: boundCol, width: 0.65, dash: "dashed" });
line([2 * S, -0.07], [2 * S, 0.07], { stroke: boundCol, width: 0.75 });

// Curve complete
plot(X => S * upper(X / S), 0, 2.2 * S, {
  samples: 180,
  stroke: upperCol,
  width: 0.75,
  opacity: 0.65
});
plot(X => S * lower(X / S), -0.4 * S, 2.6 * S, {
  samples: 180,
  stroke: lowerCol,
  width: 0.75,
  opacity: 0.65
});

// Contorno evidenziato di D
plot(X => S * upper(X / S), 0, 2 * S, {
  samples: 140,
  stroke: upperCol,
  width: 1.2
});
plot(X => S * lower(X / S), 0, 2 * S, {
  samples: 140,
  stroke: lowerCol,
  width: 1.2
});
line(pt(0, lower(0)), pt(0, upper(0)), { stroke: boundCol, width: 1.15 });
line(pt(2, lower(2)), pt(2, upper(2)), { stroke: boundCol, width: 1.15 });

// Punti notevoli in x = 2
const pTop = pt(2, upper(2));
const pBot = pt(2, lower(2));
circle(pTop, 0.055, { fill: boundCol, stroke: null });
circle(pBot, 0.055, { fill: boundCol, stroke: null });

// Etichette
label("$D$", pt(1.0, 1.05), { color: "#1d4ed8" });
label("$2$", pt(2, 0), { anchor: "below", dy: -0.1, color: boundCol });
label("$1$", pTop, { anchor: "right", dx: 0.14, color: boundCol });

const pE2Out = vadd(pBot, polar(0.65, 36));
line(pBot, pE2Out, { stroke: boundCol, width: 0.55 });
label("$e^(-2)$", pE2Out, { anchor: "right", dx: 0.06, dy: 0.03, color: boundCol });

const xUp = 1.75;
const pUpOn = pt(xUp, upper(xUp));
const pUpOut = vadd(pUpOn, polar(0.95, 22));
line(pUpOn, pUpOut, { stroke: upperCol, width: 0.55 });
label("$y = 2 - x^2 / 4$", pUpOut, { anchor: "right", dx: 0.08, color: upperCol });

label("$y = e^(-x)$", pt(2.6, lower(2.6)), { anchor: "right", dx: 0.12, dy: 0.06, color: lowerCol });
```)