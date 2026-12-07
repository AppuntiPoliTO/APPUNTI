// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R2 = 1.8;
const alpha = 0.25;
const ry2 = alpha * R2;

const zOfR = r => {
  const u = Math.min(Math.abs(r) / R2, 1);
  return 1.0 * Math.pow(1 - Math.pow(u, 4), 1.5) + 1.15 * Math.exp(-Math.pow(u / 0.36, 2));
};
const Hpeak = zOfR(0);
const r1 = 0.76;
const z1 = zOfR(r1);
const ry1 = alpha * r1;

const axisColor = "#334155";
const surfColor = "#1d4ed8";
const profColor = "#b91c1c";
const lvlColor  = "#15803d";

const angX = rad(218);
const rayLenX = 1 / Math.hypot(Math.cos(angX) / R2, Math.sin(angX) / ry2);
const pExitX = polar(rayLenX, 218);
const xTip = polar(3.0, 218);
const yTip = [3.2, 0];
const zTip = [0, Hpeak + 0.85];

// ombreggiatura leggera della superficie (blu)
const profilePts = linspace(-R2, R2, 120).map(x => [x, zOfR(x)]);
const baseFront = linspace(Math.PI, 2 * Math.PI, 60).map(t => [R2 * Math.cos(t), ry2 * Math.sin(t)]);
polygon([...profilePts, ...baseFront.reverse()], {
  stroke: null,
  fill: linearGradient(
    [["rgba(29, 78, 216, 0.14)", 0], ["rgba(29, 78, 216, 0.04)", 0.5], ["rgba(29, 78, 216, 0.18)", 1]],
    { angle: 0 }
  )
});

// assi coordinati (grafite)
line([0, 0], pExitX, { stroke: axisColor, width: 0.65, dash: "dashed" });
arrow(pExitX, xTip, { stroke: axisColor, width: 0.75, headSize: 0.15 });
line([0, 0], [R2, 0], { stroke: axisColor, width: 0.65, dash: "dashed" });
arrow([R2, 0], yTip, { stroke: axisColor, width: 0.75, headSize: 0.15 });
line([0, 0], [0, Hpeak], { stroke: axisColor, width: 0.65, dash: "dashed" });
arrow([0, Hpeak], zTip, { stroke: axisColor, width: 0.75, headSize: 0.15 });

// ellisse di base (blu)
parametric(t => [R2 * Math.cos(t), ry2 * Math.sin(t)], 0, Math.PI, {
  stroke: surfColor,
  width: 0.75,
  dash: "dashed"
});
parametric(t => [R2 * Math.cos(t), ry2 * Math.sin(t)], Math.PI, 2 * Math.PI, {
  stroke: surfColor,
  width: 1.0
});

// curva di livello sul gradino intermedio (verde)
parametric(t => [r1 * Math.cos(t), z1 + ry1 * Math.sin(t)], 0, Math.PI, {
  stroke: lvlColor,
  width: 0.75,
  dash: "dashed"
});
parametric(t => [r1 * Math.cos(t), z1 + ry1 * Math.sin(t)], Math.PI, 2 * Math.PI, {
  stroke: lvlColor,
  width: 0.95
});

// profilo della superficie: lato sinistro blu, profilo generatore h(y) (y >= 0) in bordeaux!
plot(zOfR, -R2, 0, { stroke: surfColor, width: 1.05, samples: 100 });
plot(zOfR, 0, R2, { stroke: profColor, width: 1.5, samples: 100 });

// freccia di richiamo (blu)
const pFlank = [1.38, zOfR(1.38)];
const pArrowTip = [2.65, 1.45];
arrow(pFlank, pArrowTip, { stroke: surfColor, width: 0.8, headSize: 0.14 });

// etichette
label("$x$", xTip, { anchor: "below", dy: -0.08, color: axisColor });
label("$y$", yTip, { anchor: "below", dy: -0.08, color: axisColor });
label("$z$", zTip, { anchor: "right", dx: 0.08, dy: -0.04, color: axisColor });
label("$h$", [0.92, zOfR(0.92)], { anchor: "above-right", dx: 0.08, dy: 0.1, color: profColor });
label("$z = f(x, y)$", pArrowTip, { anchor: "right", dx: 0.12, dy: 0.1, color: surfColor });
label("quale $f$?", pArrowTip, { anchor: "right", dx: 0.45, dy: -0.35, color: profColor });
```)