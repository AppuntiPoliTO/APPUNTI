// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const W = 6.4;
const AM = 3;
const yScale = 0.7;
const yMax = AM * yScale;
const sx = W / (2 * Math.PI);

const C_GRID = "#d9d9d9";
const C_AXIS = "#000000";
const C_PHI0 = "#2e6b3e";
const C_PHIP = "#8c3824";
const C_PHIM = "#1f4e8c";

const ST_GRID = { stroke: C_GRID, width: 0.35 };
const ST_AXIS = { stroke: C_AXIS, width: 0.5 };

// --- Griglia ---
for (let k = 1; k <= 3; k++) {
  const x = (k * W) / 4;
  line(x, -yMax, x, yMax, ST_GRID);
}
for (const val of [-2, -1, 1, 2]) {
  const y = val * yScale;
  line(0, y, W, y, ST_GRID);
}

// --- Riquadro assi e linea di zero ---
line(0, 0, W, 0, ST_AXIS);
rect(0, -yMax, W, 2 * yMax, { stroke: C_AXIS, width: 0.5, fill: null });

// --- Tacche ---
const tickLen = 0.08;
for (let k = 0; k <= 4; k++) {
  const x = (k * W) / 4;
  line(x, -yMax, x, -yMax + tickLen, ST_AXIS);
}
for (let v = -AM; v <= AM; v++) {
  const y = v * yScale;
  line(0, y, tickLen, y, ST_AXIS);
}

// --- Sinusoidi ---
plot(x => yScale * AM * Math.sin(x / sx + Math.PI / 2), 0, W, {
  samples: 240, stroke: C_PHIP, width: 0.9
});
plot(x => yScale * AM * Math.sin(x / sx - Math.PI / 2), 0, W, {
  samples: 240, stroke: C_PHIM, width: 0.9
});
plot(x => yScale * AM * Math.sin(x / sx), 0, W, {
  samples: 240, stroke: C_PHI0, width: 0.9
});

// --- Quote A_M e T ---
const xPeak = W / 4;
arrow(xPeak, 0, xPeak, yMax, {
  head: "both", headSize: 0.12, stroke: C_AXIS, width: 0.5
});
dimension([0, yMax], [W, yMax], "$T$", {
  offset: 0.38, extension: 0.1, gap: 0.06, headSize: 0.12,
  stroke: C_AXIS, width: 0.5, labelOpts: { size: 9 }
});

// --- Legenda ---
const lx = W + 0.25;
const lw = 2.0;
const lh = 1.5;
const ly = yMax - lh;
rect(lx, ly, lw, lh, { fill: "white", stroke: C_AXIS, width: 0.5 });

const legendItems = [
  { color: C_PHI0, text: "$phi = 0$", y: yMax - 0.29 },
  { color: C_PHIP, text: "$phi = pi/2$", y: yMax - 0.75 },
  { color: C_PHIM, text: "$phi = -pi/2$", y: yMax - 1.21 }
];
for (const item of legendItems) {
  line(lx + 0.14, item.y, lx + 0.54, item.y, { stroke: item.color, width: 0.9 });
  label(item.text, lx + 0.54, item.y, { anchor: "right", dx: 0.14, size: 9 });
}

// --- Etichette assi e ampiezza ---
const xTicks = [
  [0, "$0$"],
  [W / 4, "$pi/2$"],
  [W / 2, "$pi$"],
  [(3 * W) / 4, "$3pi/2$"],
  [W, "$2pi$"]
];
for (const [x, txt] of xTicks) {
  label(txt, x, -yMax, { anchor: "below", dy: -0.15, size: 8.5 });
}
for (let v = -AM; v <= AM; v++) {
  label("$" + v + "$", 0, v * yScale, { anchor: "left", dx: -0.15, size: 8.5 });
}

label("$omega t$", W / 2, -yMax - 0.65, { anchor: "below", size: 9 });
label("$a$", -0.68, 0, { anchor: "left", size: 9 });
label("$A_M$", xPeak, 1.38, { anchor: "right", dx: 0.15, size: 9 });
```)
