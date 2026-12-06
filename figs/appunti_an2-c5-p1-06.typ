// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisColor = "#1e293b";
const curveColor = "#1d4ed8";

const ex = polar(0.68, 225);
const ey = [1, 0];
const ez = [0, 1];
const proj = (x, y, z) =>
  vadd(vmul(ex, x), vadd(vmul(ey, y), vmul(ez, z)));

// assi cartesiani 3D
const xEnd = polar(3.6, 225);
const yEnd = [3.8, 0];
const zEnd = [0, 3.3];

style({ stroke: axisColor, width: 0.75 });
line([0, 0], zEnd);
arrow([0, 0], xEnd, { head: "end", headSize: 0.16, headAngle: 24 });
arrow([0, 0], yEnd, { head: "end", headSize: 0.16, headAngle: 24 });

label("$x$", xEnd, { anchor: "below", dy: -0.08 });
label("$y$", yEnd, { anchor: "below", dy: -0.08 });

// circonferenza di base sul piano xy
const R = 1.75;
const pitch = 1.9;

parametric(
  (deg) => {
    const p = polar(R, deg);
    return proj(p[0], p[1], 0);
  },
  0,
  360,
  { samples: 120, closed: true, stroke: curveColor, width: 0.85 }
);

// elica cilindrica
const helixPt = (deg) => {
  const p = polar(R, deg);
  return proj(p[0], p[1], (deg / 360) * pitch);
};

parametric(helixPt, 0, 440, {
  samples: 200,
  stroke: curveColor,
  width: 1.1,
});

// freccia verticale di proiezione sul piano xy
const projDeg = 340;
const pXY = polar(R, projDeg);
const pTop = helixPt(projDeg);
const pBot = proj(pXY[0], pXY[1], 0);
arrow(pTop, pBot, {
  stroke: curveColor,
  width: 0.8,
  head: "end",
  headSize: 0.16,
  headAngle: 24,
});

// punti notevoli ed etichette
const pStart = proj(R, 0, 0);
const pQuarter = proj(0, R, 0);
const pEnd = helixPt(440);

circle(pStart, 0.06, { fill: curveColor, stroke: null });
circle(pQuarter, 0.06, { fill: curveColor, stroke: null });

label("$gamma(0) = (1, 0, 0)$", pStart, {
  anchor: "below-right",
  dx: 0.10,
  dy: -0.14,
});
label("elica", pEnd, { anchor: "above-right", dx: 0.12, dy: 0.04 });
```)
