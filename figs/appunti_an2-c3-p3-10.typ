// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 0.8;
const r = 3 * s;
const cx = r;
const center = [cx, 0];

// dominio D (semicerchio superiore) e circonferenza tangente all'asse y
circle(cx, 0, r, { stroke: "#1a5fb4", width: 0.9 });
arc(cx, 0, r, 0, 180, {
  mode: "chord",
  fill: "#3584e426",
  stroke: "#1a5fb4",
  width: 1.0,
});

// assi cartesiani
axes(-1.2, 6.0, -3.0, 3.4, {
  xStep: false,
  yStep: false,
  stroke: "#222222",
  width: 0.75,
  headSize: 0.14,
});

// centro del cerchio
circle(center, 0.06, { fill: "#1a5fb4", stroke: null });

// richiamo del dominio D
const dStart = polar(0.65 * r, 40, center);
const dEnd = polar(r + 0.65, 32, center);
line(dStart, dEnd, { stroke: "#1a5fb4", width: 0.6 });
circle(dStart, 0.035, { fill: "#1a5fb4", stroke: null });

// etichette
label("$x$", [6.0, 0], { anchor: "below-left", dx: -0.05, dy: -0.12 });
label("$y$", [0, 3.4], { anchor: "below-left", dx: -0.14, dy: -0.05 });
label("$3$", center, { anchor: "below", dy: -0.12 });
label("$D$", dEnd, { anchor: "above-right", dx: 0.05, dy: 0.03 });
```)
