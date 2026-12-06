// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 1.6;
const a = 1 * s;
const b = 3 * s;
const k = (4 * (Math.SQRT2 - 1)) / 3;

const axisCol = "#334155";
const strokeCol = "#b91c1c";
const fillCol = "#dbeafe";
const domCol = "#1d4ed8";
const tickCol = "#475569";

axes(-0.8, 4.5, -0.7, 5.4, {
  xStep: false,
  yStep: false,
  xLabel: "$x$",
  yLabel: "$y$",
  stroke: axisCol,
  width: 0.7,
  headSize: 0.16,
});

// Quarto di ellisse D nel primo quadrante
const region = path({
  fill: fillCol,
  fillOpacity: 0.55,
  stroke: strokeCol,
  width: 1.1,
  join: "round",
});
region.moveTo(0, 0).lineTo(a, 0).curveTo(a, k * b, k * a, b, 0, b).close();

// Frecce di orientamento positivo (antiorario) sul bordo
const arrowOpts = {
  stroke: strokeCol,
  width: 1.1,
  headSize: 0.22,
  headAngle: 25,
};

arrow([0.38 * a, 0], [0.62 * a, 0], arrowOpts);
arrow([0, 0.62 * b], [0, 0.38 * b], arrowOpts);

const p0 = [a, 0];
const c1 = [a, k * b];
const c2 = [k * a, b];
const p3 = [0, b];
const t = 0.5;
const u = 1 - t;
const arcPt = vadd(
  vadd(vmul(p0, u * u * u), vmul(c1, 3 * u * u * t)),
  vadd(vmul(c2, 3 * u * t * t), vmul(p3, t * t * t))
);
const arcDir = vnorm(
  vadd(
    vadd(vmul(vsub(c1, p0), 3 * u * u), vmul(vsub(c2, c1), 6 * u * t)),
    vmul(vsub(p3, c2), 3 * t * t)
  )
);
arrow(vsub(arcPt, vmul(arcDir, 0.11)), vadd(arcPt, vmul(arcDir, 0.11)), arrowOpts);

// Etichette
label("$1$", [a, 0], { anchor: "below", dy: -0.12, color: tickCol });
label("$3$", [0, b], { anchor: "left", dx: -0.12, color: tickCol });
label("$D$", [0.42 * a, 0.36 * b], { anchor: "center", color: domCol });
label("$x^2 + y^2 / 9 <= 1$", [3.0, 4.1], { anchor: "right", color: domCol });
```)