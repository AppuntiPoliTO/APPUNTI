// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisColor = "#222222";
const domColor = "#1a5296";
const domFill = "#1a52961c";

const R = 1.9;

// dominio D (quarto di cerchio unitario)
const arcPts = linspace(0, 90, 60).map(deg => polar(R, deg));
polygon([[0, 0]].concat(arcPts), { fill: domFill, stroke: null });

// assi cartesiani
axes(-0.4, 3.6, -0.4, 2.5, {
  xStep: false,
  yStep: false,
  headSize: 0.14,
  width: 0.75,
  stroke: axisColor
});

// arco di frontiera ed etichette
arc(0, 0, R, 0, 90, { stroke: domColor, width: 0.95 });
label("$1$", 0, R, { anchor: "left", dx: -0.1 });
label("$1$", R, 0, { anchor: "below", dy: -0.1 });
label("$D$", 0.42 * R, 0.42 * R, { anchor: "center" });

// freccia di richiamo e formula
const pStart = polar(R + 0.1, 32);
const pEnd = [2.85, 1.55];
arrow(pStart, pEnd, { stroke: domColor, width: 0.75, headSize: 0.14 });
label("$y = sqrt(1 - x^2) quad$ _brutto_", pEnd, { anchor: "right", dx: 0.12 });
```)
