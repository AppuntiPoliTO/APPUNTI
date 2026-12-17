// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const W = 7.2;
const yScale = 1.1;
const yMax = 2 * yScale;
const sx = W / (2 * Math.PI);
const A = Math.SQRT2;

const C_GRID = "#d9d9d9";
const C_AXIS = "#000000";
const C_AUX = "#666666";
const C_S = "#8c3824";
const C_C = "#2e6b3e";
const C_R = "#1f4e8c";

const ST_GRID = { stroke: C_GRID, width: 0.35 };
const ST_AXIS = { stroke: C_AXIS, width: 0.5 };
const ST_AUX = { stroke: C_AUX, width: 0.5, dash: "dashed" };

// --- Griglia ---
for (let k = 1; k <= 3; k++) {
  const x = (k * W) / 4;
  line(x, -yMax, x, yMax, ST_GRID);
}
for (const v of [-1, 1]) {
  line(0, v * yScale, W, v * yScale, ST_GRID);
}

// --- Linee di costruzione picchi ---
line(0, A * yScale, W / 4, A * yScale, ST_AUX);
line(W / 8, 0, W / 8, yMax, ST_AUX);

// --- Riquadro assi e linea di zero ---
line(0, 0, W, 0, ST_AXIS);
rect(0, -yMax, W, 2 * yMax, { stroke: C_AXIS, width: 0.5, fill: null });

// --- Tacche ---
const tickLen = 0.08;
const xTickPos = [0, W / 8, W / 4, W / 2, (3 * W) / 4, W];
for (const x of xTickPos) {
  line(x, -yMax, x, -yMax + tickLen, ST_AXIS);
}
const yTickVals = [-2, -1, 0, 1, A, 2];
for (const v of yTickVals) {
  line(0, v * yScale, tickLen, v * yScale, ST_AXIS);
}

// --- Curve ---
plot(x => yScale * A * Math.cos(x / sx), 0, W, {
  samples: 240, stroke: C_C, width: 0.9
});
plot(x => yScale * A * Math.sin(x / sx), 0, W, {
  samples: 240, stroke: C_S, width: 0.9
});
plot(x => yScale * 2 * Math.sin(x / sx + Math.PI / 4), 0, W, {
  samples: 240, stroke: C_R, width: 0.9
});

// --- Etichette curve ---
label("$r(t) = s(t) + c(t)$", 2.05, 1.88, {
  anchor: "right", size: 9, color: C_R
});
label("$s(t)$", 3.35, 0.55, {
  anchor: "right", dx: 0.12, size: 9, color: C_S
});
label("$c(t)$", 2.15, -0.65, {
  anchor: "left", dx: -0.15, size: 9, color: C_C
});

// --- Etichette assi ---
const xTicks = [
  [0, "$0$"],
  [W / 8, "$pi/4$"],
  [W / 4, "$pi/2$"],
  [W / 2, "$pi$"],
  [(3 * W) / 4, "$3pi/2$"],
  [W, "$2pi$"]
];
for (const [x, txt] of xTicks) {
  label(txt, x, -yMax, { anchor: "below", dy: -0.15, size: 8.5 });
}

const yTicks = [
  [-2, "$-2$"],
  [-1, "$-1$"],
  [0, "$0$"],
  [1, "$1$"],
  [A, "$sqrt(2)$"],
  [2, "$2$"]
];
for (const [v, txt] of yTicks) {
  label(txt, 0, v * yScale, { anchor: "left", dx: -0.15, size: 8.5 });
}

label("$omega t$", W / 2, -yMax - 0.65, { anchor: "below", size: 9 });
```)
