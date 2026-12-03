// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const x0 = 3.6;
const y0 = 1.9;
const P0 = [x0, y0];
const rho = 2.7;
const theta = 30;
const P1 = polar(rho, theta, P0);
const rArc = 1.35;

// assi cartesiani
axes(-0.6, 6.4, -0.6, 4.0, {
  xStep: false,
  yStep: false,
  stroke: "#222222",
  width: 0.75,
  headSize: 0.14,
});

// proiezioni sugli assi
line([0, y0], P0, { stroke: "#444444", width: 0.6 });
line([x0, 0], P0, { stroke: "#444444", width: 0.6 });

// riferimento orizzontale tratteggiato
line(P0, [P1[0], y0], { stroke: "#444444", width: 0.65, dash: "dashed" });

// raggio vettore e angolo
line(P0, P1, { stroke: "#1a5fb4", width: 1.0 });
arcArrow(P0[0], P0[1], rArc, 0, theta, {
  stroke: "#1a5fb4",
  width: 0.75,
  headSize: 0.14,
});

// punti
circle(P0, 0.065, { fill: "#1a5fb4", stroke: null });
circle(P1, 0.065, { fill: "#1a5fb4", stroke: null });

// etichette
label("$y$", [0, y0], { anchor: "left", dx: -0.1 });
label("$x_0$", [x0, 0], { anchor: "below", dy: -0.1 });
label("$P_0$", P0, { anchor: "below-left", dx: -0.08, dy: -0.08 });
label("$rho$", perp(P0, P1, 0.1, 0.45), { anchor: "above-left" });
label("$theta$", polar(rArc + 0.1, theta / 2, P0), { anchor: "right" });
```)
