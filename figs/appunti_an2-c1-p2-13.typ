// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const P0 = [0, 0];
const r1 = 0.42;
const r2 = 0.90;
const P = [2.45, 1.90];
const cDom   = "#1d4ed8";
const cCurve = "#b91c1c";
const cGreen = "#15803d";
const cPurp  = "#1d4ed8";
const cAxis  = "#334155";

const cubic = (p0, c1, c2, p1, t) => {
  const u = 1 - t;
  return [0, 1].map(
    (i) =>
      u * u * u * p0[i] +
      3 * u * u * t * c1[i] +
      3 * u * t * t * c2[i] +
      t * t * t * p1[i]
  );
};

// intorni concentrici di P_0 (blu)
circle(P0, r2, { stroke: cDom, width: 0.85, fill: "#dbeafe", fillOpacity: 0.28 });
circle(P0, r1, { stroke: cDom, width: 0.85 });
circle(P0, 0.11, { fill: cDom, stroke: null });
label("$P_0$", [0.15, -r2], { anchor: "below-right", dx: 0.08, dy: -0.1, color: cDom });

// punto P (bordeaux)
circle(P, 0.08, { fill: cCurve, stroke: null });
label("$P$", P, { anchor: "above-right", dx: 0.08, dy: 0.06, color: cCurve });

// traiettoria rettilinea da P a P_0 (grafite)
line(P, P0, { stroke: cAxis, width: 0.9 });
arrow(mid(P, P0, 0.35), mid(P, P0, 0.45), { stroke: cAxis, width: 0.9, headSize: 0.16 });

// traiettoria curva dall'alto da P verso P_0 (bordeaux)
const topC1 = [1.45, 2.9];
const topC2 = [-0.45, 3.0];
const topEnd = [0.12, 0.4];
bezier(P[0], P[1], topC1[0], topC1[1], topC2[0], topC2[1], topEnd[0], topEnd[1], {
  stroke: cCurve,
  width: 0.9,
});
arrow(
  cubic(P, topC1, topC2, topEnd, 0.88),
  cubic(P, topC1, topC2, topEnd, 0.93),
  { stroke: cCurve, width: 0.9, headSize: 0.16 }
);

// traiettoria ad ansa da sinistra da P verso P_0 (viola)
const loopMid = [-2.4, 1.5];
const loopC1 = [0.45, 2.25];
const loopC2 = [-2.4, 2.25];
const loopC3 = [-2.4, 0.72];
const loopC4 = [-1.1, 0.88];
const loopEnd = [-0.28, 0.35];
bezier(P[0], P[1], loopC1[0], loopC1[1], loopC2[0], loopC2[1], loopMid[0], loopMid[1], {
  stroke: cPurp,
  width: 0.9,
});
bezier(loopMid[0], loopMid[1], loopC3[0], loopC3[1], loopC4[0], loopC4[1], loopEnd[0], loopEnd[1], {
  stroke: cPurp,
  width: 0.9,
});
arrow(
  cubic(loopMid, loopC3, loopC4, loopEnd, 0.90),
  loopEnd,
  { stroke: cPurp, width: 0.9, headSize: 0.16 }
);

// traiettoria ondulata da sinistra (verde)
parametric(
  (t) => [
    -3.5 + 3.08 * t,
    0.9 * Math.pow(1 - t, 6) - 0.28 * Math.sin(2.5 * Math.PI * t) * (1 - t) + 0.05,
  ],
  0,
  1,
  { stroke: cGreen, width: 0.9 }
);

// freccia da basso-sinistra (grafite)
arrow(polar(3.4, 222, P0), polar(r2, 222, P0), {
  stroke: cAxis,
  width: 0.9,
  headSize: 0.18,
});

// freccia dal basso (grafite)
arrow([-0.22, -2.75], [-0.14, -0.89], {
  stroke: cAxis,
  width: 0.9,
  headSize: 0.18,
});

// traiettoria da destra (verde)
const rightStart = [3.5, 0.58];
const rightC1 = [2.7, 0.1];
const rightC2 = [1.85, 0.24];
const rightEnd = [0.9, 0.05];
bezier(
  rightStart[0],
  rightStart[1],
  rightC1[0],
  rightC1[1],
  rightC2[0],
  rightC2[1],
  rightEnd[0],
  rightEnd[1],
  { stroke: cGreen, width: 0.9 }
);
arrow(
  cubic(rightStart, rightC1, rightC2, rightEnd, 0.88),
  rightEnd,
  { stroke: cGreen, width: 0.9, headSize: 0.18 }
);
```)