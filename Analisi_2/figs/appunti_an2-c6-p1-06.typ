// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const curveColor = "#1b4f9c";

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

// curva chiusa principale (gamma_1 + gamma_2)
group(() => {
  translate(C[0], C[1]);
  rotate(alpha);
  ellipse(0, 0, a, b, { stroke: curveColor, width: 1.0 });
});

// frecce di orientazione antioraria su gamma_1 e gamma_2
arrow(ell(304), ell(306), {
  stroke: curveColor,
  width: 1.0,
  headSize: 0.22,
  headAngle: 28,
});
arrow(ell(131), ell(133), {
  stroke: curveColor,
  width: 1.0,
  headSize: 0.22,
  headAngle: 28,
});

// arco interno gamma_2 barrata (verso opposto, da P verso Q)
const drIn = -0.38;
parametric((s) => ell(lerp(186, 84, s), drIn), 0, 1, {
  samples: 80,
  stroke: curveColor,
  width: 0.9,
});
arrow(ell(86, drIn), ell(84, drIn), {
  stroke: curveColor,
  width: 0.9,
  headSize: 0.2,
  headAngle: 26,
});

// punti P e Q
const P = ell(212);
const Q = ell(22);
circle(P, 0.065, { fill: curveColor, stroke: null });
circle(Q, 0.065, { fill: curveColor, stroke: null });

// etichette
label("$P$", P, { anchor: "below", dx: -0.04, dy: -0.14 });
label("$Q$", Q, { anchor: "above-right", dx: 0.14, dy: 0.08 });
label("$gamma_1$", ell(310, 0.2), { anchor: "below-right", dx: 0.06, dy: -0.06 });
label("$gamma_2$", ell(146, 0.2), { anchor: "left", dx: -0.1 });
label("$overline(gamma)_2$", ell(134, -0.75), {
  anchor: "below-right",
  dx: 0.04,
  dy: -0.04,
});
```)
