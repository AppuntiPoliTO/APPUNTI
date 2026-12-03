// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const curveColor = "#1d4ed8";
const vecColor = "#0f172a";

// curva liscia gamma(t)
const y = (x) => 0.32 * ((x * x * x) / 3 - 2.9 * x * x + 7.41 * x);
const dy = (x) => 0.32 * (x * x - 5.8 * x + 7.41);

plot(y, 0.1, 5.5, { samples: 200, stroke: curveColor, width: 1.15 });

// verso di percorrenza
const xDir = 0.65;
const pDir = [xDir, y(xDir)];
const dDir = vnorm([1, dy(xDir)]);
const pDirOff = perp(pDir, vadd(pDir, dDir), -0.35, 0);
arrow(vsub(pDirOff, vmul(dDir, 0.35)), vadd(pDirOff, vmul(dDir, 0.35)), {
  stroke: curveColor,
  width: 0.85,
  head: "end",
  headSize: 0.16,
  headAngle: 24,
});

// primo punto gamma(t) e vettore tangente gamma'(t)
const x1 = 1.2;
const P1 = [x1, y(x1)];
const d1 = vnorm([1, dy(x1)]);
const T1 = vadd(P1, vmul(d1, 2.45));

arrow(P1, T1, {
  stroke: vecColor,
  width: 0.95,
  head: "end",
  headSize: 0.17,
  headAngle: 24,
});
circle(P1, 0.065, { fill: curveColor, stroke: null });
label("$gamma'(t)$", perp(P1, T1, 0.14, 0.72), {
  anchor: "above-left",
  dx: -0.02,
  dy: 0.04,
});

// richiamo verso gamma(t)
const ptrStart = vadd(P1, [0.22, -0.20]);
const ptrEnd = [2.8, 0.52];
arrow(ptrStart, ptrEnd, {
  stroke: curveColor,
  width: 0.75,
  head: "end",
  headSize: 0.15,
  headAngle: 24,
});
label("$gamma(t)$", ptrEnd, { anchor: "right", dx: 0.10, dy: -0.04 });

// secondo punto e vettore tangente gamma'
const x2 = 4.35;
const P2 = [x2, y(x2)];
const d2 = vnorm([1, dy(x2)]);
const T2 = vadd(P2, vmul(d2, 2.05));

arrow(P2, T2, {
  stroke: vecColor,
  width: 0.95,
  head: "end",
  headSize: 0.17,
  headAngle: 24,
});
circle(P2, 0.06, { fill: curveColor, stroke: null });
label("$gamma'$", T2, { anchor: "right", dx: 0.12, dy: -0.03 });
```)
