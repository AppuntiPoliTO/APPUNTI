// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
axes(-0.5, 8.0, -0.35, 2.6, {
  xStep: false,
  yStep: false,
  headSize: 0.14,
  stroke: "#222222",
  width: 0.6,
});

const f = (x) => {
  const base = 0.30 / x + 0.42 / (1 + 0.55 * x);
  const env = 1 - Math.exp(-1.8 * x * x);
  const phase = 2 * Math.PI * (0.62 * x + 0.11 * x * x - 0.06);
  return base * (1 + 0.58 * env * Math.sin(phase));
};

plot(f, 0.17, 7.7, {
  samples: 500,
  yMinClip: 0,
  yMaxClip: 2.35,
  stroke: "#1d4ed8",
  width: 1.0,
});
```)
