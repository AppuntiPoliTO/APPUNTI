// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisColor = "#334155";
const rhoColor = "#475569";
const thetaColor = "#15803d";
const ptColor = "#1d4ed8";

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
label("$y$", 0, 3.3, { anchor: "left", dx: -0.12, color: axisColor });
label("$x$", 6.0, 0, { anchor: "below", dy: -0.12, color: axisColor });

// proiezione verticale e raggio vettore
line(P, [P[0], 0], { stroke: "#64748b", width: 0.65, dash: "dashed" });
line([0, 0], P, { stroke: rhoColor, width: 1.15 });

// arco dell'angolo theta
const rArc = 1.65;
arcArrow(0, 0, rArc, 0, thetaDeg, {
  stroke: thetaColor,
  width: 0.9,
  headSize: 0.14
});

// punto P ed etichette
circle(P, 0.07, { fill: ptColor, stroke: null });
label("$P = (x, y)$", P, { anchor: "above-right", dx: 0.12, dy: 0.1, color: ptColor });
label("$rho$", perp([0, 0], P, 0.1, 0.45), { anchor: "above-left", color: rhoColor });
label("$theta$", polar(rArc + 0.12, thetaDeg * 0.48), { anchor: "right", dx: 0.05, color: thetaColor });
```)