// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const x0 = 1.2;
const y3 = 2.4;

function fLeft(x) {
  const t = (x + 3.4) / 4.6;
  return 1.0 + 3.0 * (0.05 * t + 1.75 * t * t - 0.8 * t * t * t);
}

function fRight(x) {
  const s = x - x0;
  return 1.48 - 0.68 * Math.cos(3.05 * s) * Math.exp(-0.32 * s);
}

function partialSum(x, k, omega, amp, damp) {
  const sig = 1 / (1 + Math.exp(-k * (x - x0)));
  const base = (1 - sig) * fLeft(x) + sig * fRight(x);
  const osc = -amp * Math.sin(omega * (x - x0)) / (1 + damp * Math.abs(x - x0));
  return base + osc;
}

// assi cartesiani
axes(-3.8, 4.0, -0.6, 4.7, {
  xStep: false,
  yStep: false,
  headSize: 0.15,
  stroke: "#222",
  width: 0.7,
});

// curva limite a tratti
plot(fLeft, -3.4, x0, { samples: 200, stroke: "#1f4e99", width: 1.3 });
plot(fRight, x0, 3.6, { samples: 200, stroke: "#1f4e99", width: 1.3 });

// somme parziali oscillanti
plot(x => partialSum(x, 10, 4.6, 0.24, 0.18), -3.4, 3.6, {
  samples: 400,
  stroke: "#5b92e5",
  width: 0.65,
});

plot(x => partialSum(x, 24, 9.5, 0.22, 0.18), -3.4, 3.6, {
  samples: 400,
  stroke: "#2563eb",
  width: 0.75,
});

// punto medio del salto
circle(x0, y3, 0.08, { fill: "#1f4e99", stroke: null });
```)
