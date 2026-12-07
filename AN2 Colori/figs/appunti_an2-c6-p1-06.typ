// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const g1Col = "#1d4ed8";
const g2Col = "#15803d";
const invCol = "#b91c1c";
const ptCol = "#475569";

const C = [4.2, 2.9];
const a = 3.4;
const b = 1.9;
const alpha = 32;

const cosA = Math.cos(rad(alpha));
const sinA = Math.sin(rad(alpha));

function ell(t, dr = 0) {
  const lx = (a + dr) * Math.cos(rad(t));
  const ly = (b + dr) * Math.sin(rad(t));
  return [C[0] + lx * cosA - ly * sinA, C[1] + lx * sinA + ly * cosA];
}

// curva chiusa divisa in gamma_1 (P -> Q) e gamma_2 (Q -> P)
parametric((s) => ell(lerp(212, 382, s)), 0, 1, {
  samples: 100,
  stroke: g1Col,
  width: 1.15,
});
parametric((s) => ell(lerp(22, 212, s)), 0, 1, {
  samples: 100,
  stroke: g2Col,
  width: 1.15,
});

// frecce di orientazione antioraria su gamma_1 e gamma_2
arrow(ell(304), ell(306), {
  stroke: g1Col,
  width: 1.15,
  headSize: 0.22,
  headAngle: 28,
});
arrow(ell(131), ell(133), {
  stroke: g2Col,
  width: 1.15,
  headSize: 0.22,
  headAngle: 28,
});

// arco interno gamma_2 barrata (verso opposto, da P verso Q)
const drIn = -0.38;
parametric((s) => ell(lerp(186, 84, s), drIn), 0, 1, {
  samples: 80,
  stroke: invCol,
  width: 1.0,
});
arrow(ell(86, drIn), ell(84, drIn), {
  stroke: invCol,
  width: 1.0,
  headSize: 0.2,
  headAngle: 26,
});

// punti P e Q
const P = ell(212);
const Q = ell(22);
circle(P, 0.07, { fill: ptCol, stroke: null });
circle(Q, 0.07, { fill: ptCol, stroke: null });

// etichette
label("$P$", P, { anchor: "below", dx: -0.04, dy: -0.14, color: ptCol });
label("$Q$", Q, { anchor: "above-right", dx: 0.14, dy: 0.08, color: ptCol });
label("$gamma_1$", ell(310, 0.2), { anchor: "below-right", dx: 0.06, dy: -0.06, color: g1Col });
label("$gamma_2$", ell(146, 0.2), { anchor: "left", dx: -0.1, color: g2Col });
label("$overline(gamma)_2$", ell(134, -0.75), {
  anchor: "below-right",
  dx: 0.04,
  dy: -0.04,
  color: invCol,
});
```)