// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.2cm, ```js
// --- Parametri e stili ---
const W = 7.6;
const H = 4.8;
const xMax = 2 * Math.PI;
const yMin = -1.2;
const yMax = 2.45;
const sy = H / (yMax - yMin);

const xMap = th => (th / xMax) * W;
const yMap = val => (val - yMin) * sy;
const yZero = yMap(0);

const COL_AXIS = "#000000";
const COL_P = "#2e6b3e";
const COL_PA = "#8c3824";
const COL_PR = "#1f4e8c";

const phiI = Math.PI / 4;
const phi = -Math.PI / 4;
const paFn = th => Math.cos(phi) * (1 - Math.cos(2 * (th + phiI)));
const prFn = th => Math.sin(phi) * Math.sin(2 * (th + phiI));
const pFn = th => paFn(th) + prFn(th);

// --- Assi e tacche ---
line([0, 0], [0, H], { stroke: COL_AXIS, width: 0.5 });
line([0, 0], [W, 0], { stroke: COL_AXIS, width: 0.5 });
line([0, yZero], [W, yZero], { stroke: COL_AXIS, width: 0.85 });

line([0, yZero], [-0.10, yZero], { stroke: COL_AXIS, width: 0.5 });
label("$0$", [-0.10, yZero], { anchor: "left", dx: -0.15, size: 9, color: COL_AXIS });

const ticks = [
  [0, "0"],
  [Math.PI / 2, "pi / 2"],
  [Math.PI, "pi"],
  [3 * Math.PI / 2, "3 pi / 2"],
  [2 * Math.PI, "2 pi"]
];

for (const [th, txt] of ticks) {
  const x = xMap(th);
  line([x, 0], [x, -0.10], { stroke: COL_AXIS, width: 0.5 });
  label("$" + txt + "$", [x, -0.10], { anchor: "below", dy: -0.15, size: 9, color: COL_AXIS });
}

label("$omega t$", [W / 2, -0.98], { anchor: "below", size: 9, color: COL_AXIS });

// --- Curve ---
parametric(th => [xMap(th), yMap(paFn(th))], 0, xMax, { samples: 240, stroke: COL_PA, width: 0.9 });
parametric(th => [xMap(th), yMap(prFn(th))], 0, xMax, { samples: 240, stroke: COL_PR, width: 0.9 });
parametric(th => [xMap(th), yMap(pFn(th))], 0, xMax, { samples: 240, stroke: COL_P, width: 0.9 });

// --- Legenda ---
const legX = 2.15;
const legY = 3.45;
const legW = 1.75;
const legH = 1.24;

rect(legX, legY, legW, legH, { fill: "white", stroke: COL_AXIS, width: 0.5 });

const legItems = [
  [COL_P, "$p (t)$", legY + 0.99],
  [COL_PA, "$p_a (t)$", legY + 0.62],
  [COL_PR, "$p_r (t)$", legY + 0.25]
];

for (const [col, txt, y] of legItems) {
  line([legX + 0.16, y], [legX + 0.60, y], { stroke: col, width: 0.9 });
  label(txt, [legX + 0.60, y], { anchor: "right", dx: 0.15, size: 9, color: COL_AXIS });
}
```)
