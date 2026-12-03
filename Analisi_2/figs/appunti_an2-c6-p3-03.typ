// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const a = 3.0;
const b = 2.6;
const r = 7.5;
const c = b / (a * r);

const f = (x) => c * (x - a) * (x - r);
const df = (x) => c * (2 * x - a - r);

const axisCol = "#475569";
const strokeCol = "#1d4ed8";
const fillCol = "#e8f1fb";
const labelCol = "#1e3a8a";

axes(-1.1, 5.4, -0.9, 4.1, {
  xStep: false,
  yStep: false,
  xLabel: "$x$",
  yLabel: "$y$",
  stroke: axisCol,
  width: 0.7,
  headSize: 0.16,
});

// Estensioni tratteggiate della curva
plot(f, -0.95, 0, { stroke: strokeCol, width: 0.8, dash: "dashed" });
plot(f, a, 4.85, { stroke: strokeCol, width: 0.8, dash: "dashed" });

// Regione D
const cx = a / 2;
const cy = (b * (r - a)) / (2 * r);
const region = path({
  fill: fillCol,
  stroke: strokeCol,
  width: 1.05,
  join: "round",
});
region.moveTo(0, 0).lineTo(0, b).quadTo(cx, cy, a, 0).close();

// Frecce di orientamento (senso orario come nello schizzo)
const arrowOpts = {
  stroke: strokeCol,
  width: 1.05,
  headSize: 0.22,
  headAngle: 25,
};

arrow([0, 0.38 * b], [0, 0.62 * b], arrowOpts);
arrow([0.62 * a, 0], [0.38 * a, 0], arrowOpts);

const mx = 0.45 * a;
const mPt = [mx, f(mx)];
const mDir = vnorm([1, df(mx)]);
arrow(vsub(mPt, vmul(mDir, 0.11)), vadd(mPt, vmul(mDir, 0.11)), arrowOpts);

// Punti di intersezione con gli assi
circle(0, b, 0.065, { fill: strokeCol, stroke: null });
circle(a, 0, 0.065, { fill: strokeCol, stroke: null });

// Etichette
label("$3/2$", [0, b], { anchor: "left", dx: -0.14, color: labelCol });
label("$D$", [0.3 * a, 0.32 * b], { anchor: "center", color: labelCol });
```)
