// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// assi cartesiani
axes(-2.0, 2.7, -1.8, 2.3, {
  xStep: false,
  yStep: false,
  headSize: 0.14,
  stroke: "#333333",
  width: 0.7,
});

// punto nell'origine
circle(0, 0, 0.08, { fill: "#1b4f9c", stroke: null });

// curve chiuse annidate attorno all'origine
const loop = (cx, cy, rx, ry, rotDeg, deformFn, opts = {}) =>
  group(() => {
    translate(cx, cy);
    rotate(rotDeg);
    parametric(
      (t) => {
        const r = deformFn(t);
        return [rx * r * Math.cos(t), ry * r * Math.sin(t)];
      },
      0,
      2 * Math.PI,
      { samples: 200, closed: true, ...opts },
    );
  });

style({ stroke: "#1b4f9c", width: 0.85 });

loop(0.04, 0.02, 0.25, 0.21, 12, () => 1.0);
loop(0.14, 0.08, 0.49, 0.41, 18, (t) => 1.0 + 0.04 * Math.cos(t));
loop(0.26, 0.18, 0.79, 0.67, 22, (t) => 1.0 + 0.05 * Math.cos(t) - 0.03 * Math.sin(2 * t));
loop(0.36, 0.28, 1.16, 1.00, 25, (t) => 1.0 + 0.06 * Math.cos(2 * t - 0.6) + 0.04 * Math.sin(3 * t));

// freccia di transizione
arcArrow(4.2, -2.8, 4.8, 118, 97, {
  stroke: "#1b4f9c",
  width: 0.9,
  headSize: 0.16,
});

// ellisse e rette trasversali a destra
const rCenter = [5.3, 2.2];

group(() => {
  translate(rCenter[0], rCenter[1]);
  rotate(18);
  ellipse(0, 0, 0.78, 0.46, {
    stroke: "#1b4f9c",
    width: 0.9,
  });
});

style({ stroke: "#333333", width: 0.7 });
line(polar(1.35, 160, rCenter), polar(1.35, -20, rCenter));
line(polar(0.95, 238, rCenter), polar(0.95, 58, rCenter));
```)
