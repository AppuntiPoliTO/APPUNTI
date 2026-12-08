// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const L = 2.0;
const a = L * Math.SQRT2;
const b = L * Math.sqrt(2 / 3);
const ext = 0.55;

const xMin = -L - 0.85;
const xMax = L + 1.25;
const yMin = -L - 0.75;
const yMax = L + 1.15;

const xLegStart = L + 1.25;
const xLegEnd = L + 2.20;
const yLeg1 = L + 0.45;
const yLeg2 = L - 0.12;

const ST_AXIS = { stroke: "#000000", width: 0.75, headSize: 0.15 };
const ST_TRESCA = { stroke: "#000000", width: 1.0, fill: null };
const ST_MISES = { stroke: "#1f4e8c", width: 1.0, dash: [4, 2.5], fill: null };
const ST_EXT = { stroke: "#c0392b", width: 0.5, dash: [5, 3] };

// --- Reti di costruzione (prolungamenti lati Tresca) ---
line(-ext, L, L + ext, L, ST_EXT);
line(-L - ext, -L, ext, -L, ST_EXT);
line(L, -ext, L, L + ext, ST_EXT);
line(-L, -L - ext, -L, ext + 0.15, ST_EXT);
line(-L - ext, -ext, ext * 0.8, L + ext * 0.8, ST_EXT);
line(-ext * 0.8, -L - ext * 0.8, L + ext, ext, ST_EXT);

// --- Assi coordinati ---
arrow([xMin, 0], [xMax, 0], ST_AXIS);
arrow([0, yMin], [0, yMax], ST_AXIS);

// --- Ellisse di von Mises ---
group(() => {
  rotate(45);
  ellipse(0, 0, a, b, ST_MISES);
});

// --- Esagono di Tresca ---
polygon([
  [L, 0],
  [L, L],
  [0, L],
  [-L, 0],
  [-L, -L],
  [0, -L]
], ST_TRESCA);

// --- Legenda ---
line([xLegStart, yLeg1], [xLegEnd, yLeg1], ST_MISES);
line([xLegStart, yLeg2], [xLegEnd, yLeg2], ST_TRESCA);

// --- Etichette ---
label("$sigma_1$", [xMax, 0], { anchor: "below", dy: -0.18, size: 9 });
label("$sigma_2$", [0, yMax], { anchor: "right", dx: 0.15, dy: -0.05, size: 9 });

label("$sigma_l$", [0, L], { anchor: "above-left", dx: -0.15, dy: 0.15, size: 9 });
label("$sigma_l$", [L, 0], { anchor: "below-right", dx: 0.15, dy: -0.15, size: 9 });
label("$-sigma_l$", [-L, 0], { anchor: "above-left", dx: -0.15, dy: 0.15, size: 9 });
label("$-sigma_l$", [0, -L], { anchor: "below-right", dx: 0.15, dy: -0.15, size: 9 });

label("von Mises", [xLegEnd, yLeg1], { anchor: "right", dx: 0.18, size: 9 });
label("Tresca", [xLegEnd, yLeg2], { anchor: "right", dx: 0.18, size: 9 });
```)
