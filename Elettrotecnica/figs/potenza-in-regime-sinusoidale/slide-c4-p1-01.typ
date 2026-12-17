// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.2cm, ```js
// --- Parametri e stili ---
const W = 7.6;
const H = 4.8;
const yMin = -3.8;
const yMax = 5.8;
const sy = H / (yMax - yMin);

const xMap = u => u * W;
const yMap = val => (val - yMin) * sy;
const yZero = yMap(0);

const COL_AXIS = "#000000";
const COL_V = "#8c3824";
const COL_I = "#1f4e8c";
const COL_P = "#2e6b3e";

const Vm = 2 * Math.SQRT2;
const Im = 1.5 * Math.SQRT2;
const phi = -Math.PI / 4;

const vFn = u => Vm * Math.sin(2 * Math.PI * u);
const iFn = u => Im * Math.sin(2 * Math.PI * u - phi);
const pFn = u => vFn(u) * iFn(u);

// --- Assi e tacche ---
line([0, 0], [0, H], { stroke: COL_AXIS, width: 0.5 });
line([0, 0], [W, 0], { stroke: COL_AXIS, width: 0.5 });
line([0, yZero], [W, yZero], { stroke: COL_AXIS, width: 0.85 });

line([0, yZero], [-0.10, yZero], { stroke: COL_AXIS, width: 0.5 });
label("$0$", [-0.10, yZero], { anchor: "left", dx: -0.15, size: 9, color: COL_AXIS });

const ticks = [
  [0, "0"],
  [0.2, "0.2"],
  [0.4, "0.4"],
  [0.6, "0.6"],
  [0.8, "0.8"],
  [1, "1"]
];

for (const [u, txt] of ticks) {
  const x = xMap(u);
  line([x, 0], [x, -0.10], { stroke: COL_AXIS, width: 0.5 });
  label("$" + txt + "$", [x, -0.10], { anchor: "below", dy: -0.15, size: 9, color: COL_AXIS });
}

label("$t / T$", [W / 2, -0.68], { anchor: "below", size: 9, color: COL_AXIS });

// --- Curve ---
parametric(u => [xMap(u), yMap(vFn(u))], 0, 1, { samples: 240, stroke: COL_V, width: 0.9 });
parametric(u => [xMap(u), yMap(iFn(u))], 0, 1, { samples: 240, stroke: COL_I, width: 0.9 });
parametric(u => [xMap(u), yMap(pFn(u))], 0, 1, { samples: 240, stroke: COL_P, width: 0.9 });

// --- Legenda ---
const legX = 0.25;
const legY = 0.22;
const legW = 1.75;
const legH = 1.30;

rect(legX, legY, legW, legH, { fill: "white", stroke: COL_AXIS, width: 0.5 });

const legItems = [
  [COL_V, "$v(t)$", legY + 1.03],
  [COL_I, "$i(t)$", legY + 0.65],
  [COL_P, "$p(t)$", legY + 0.27]
];

for (const [col, txt, y] of legItems) {
  line([legX + 0.16, y], [legX + 0.62, y], { stroke: col, width: 0.9 });
  label(txt, [legX + 0.62, y], { anchor: "right", dx: 0.16, size: 9, color: COL_AXIS });
}
```)
