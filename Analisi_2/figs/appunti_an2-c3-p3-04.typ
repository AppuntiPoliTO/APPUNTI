// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisColor = "#222222";
const domColor = "#1a5296";

const thetaDeg = 32;
const rho = 4.2;
const P = polar(rho, thetaDeg);

// assi cartesiani
axes(-0.55, 6.2, -0.55, 3.4, {
  xStep: false,
  yStep: false,
  headSize: 0.15,
  width: 0.75,
  stroke: axisColor
});
label("$y$", 0, 3.3, { anchor: "left", dx: -0.12 });
label("$x$", 6.0, 0, { anchor: "below", dy: -0.12 });

// proiezione verticale e raggio vettore
line(P, [P[0], 0], { stroke: "#555555", width: 0.6, dash: "dashed" });
line([0, 0], P, { stroke: domColor, width: 1.0 });

// arco dell'angolo theta
const rArc = 1.65;
arcArrow(0, 0, rArc, 0, thetaDeg, {
  stroke: domColor,
  width: 0.75,
  headSize: 0.13
});

// punto P ed etichette
circle(P, 0.065, { fill: domColor, stroke: null });
label("$P = (x, y)$", P, { anchor: "above-right", dx: 0.12, dy: 0.1 });
label("$rho$", perp([0, 0], P, 0.1, 0.45), { anchor: "above-left" });
label("$theta$", polar(rArc + 0.12, thetaDeg * 0.48), { anchor: "right", dx: 0.05 });
```)
