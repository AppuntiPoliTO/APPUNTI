// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
axes(-3.6, 4.4, -2.3, 2.7, {
  xStep: false,
  yStep: false,
  stroke: "#222222",
  width: 0.75,
  headSize: 0.15
});

style({ stroke: "#1d4ed8", width: 1.0, cap: "round", join: "round" });

// rette per l'origine
line(polar(2.2, 245), polar(2.6, 65));
line(polar(2.2, 221), polar(3.4, 41));
line(polar(1.8, 202), polar(4.0, 22));
line(polar(1.7, 132), polar(1.4, -48));

// curva per l'origine
parametric(
  t => [
    t,
    t < 0
      ? -0.22 * t + 0.01 * t * t
      : -0.22 * t - 0.14 * Math.sin(3.2 * t) * (1 - Math.exp(-3 * t))
  ],
  -1.8,
  2.45,
  { samples: 160 }
);
```)
