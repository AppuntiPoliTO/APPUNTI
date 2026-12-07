// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 0.8;
const r = 3 * s;
const cx = r;
const center = [cx, 0];

const axisColor = "#334155";
const domColor = "#1d4ed8";
const circColor = "#475569";

// circonferenza tangente all'asse y e dominio D (semicerchio superiore)
circle(cx, 0, r, { stroke: circColor, width: 0.85, dash: "dashed" });
arc(cx, 0, r, 0, 180, {
  mode: "chord",
  fill: "#dbeafe",
  fillOpacity: 0.55,
  stroke: domColor,
  width: 1.15,
});

// assi cartesiani
axes(-1.2, 6.0, -3.0, 3.4, {
  xStep: false,
  yStep: false,
  stroke: axisColor,
  width: 0.75,
  headSize: 0.14,
});

// centro del cerchio
circle(center, 0.065, { fill: circColor, stroke: null });

// richiamo del dominio D
const dStart = polar(0.65 * r, 40, center);
const dEnd = polar(r + 0.65, 32, center);
line(dStart, dEnd, { stroke: domColor, width: 0.65 });
circle(dStart, 0.038, { fill: domColor, stroke: null });

// etichette
label("$x$", [6.0, 0], { anchor: "below-left", dx: -0.05, dy: -0.12, color: axisColor });
label("$y$", [0, 3.4], { anchor: "below-left", dx: -0.14, dy: -0.05, color: axisColor });
label("$3$", center, { anchor: "below", dy: -0.12, color: circColor });
label("$D$", dEnd, { anchor: "above-right", dx: 0.05, dy: 0.03, color: domColor });
```)