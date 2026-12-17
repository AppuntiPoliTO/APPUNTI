// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e coordinate (1 unità = 1 cm) ---
const xL = -1.79;
const xR = 0.85;
const b = xR - xL;
const xC = (xL + xR) / 2;

const yTop = 2.118;
const yBot = -2.118;
const h = yTop - yBot;
const hHalf = h / 2;

const yCut = 0.79;
const yArrBot = 0.28;
const yG0 = (yCut + yTop) / 2;

const xDiag = 2.955;
const tauMax = 1.80;
const tauAt = (y) => tauMax * (1 - (y / hHalf) * (y / hHalf));

const xDimH = -4.384;
const xDimY0 = -3.383;
const xDimY = -2.331;
const yDimB = -3.17;

// --- Stili condivisi ---
const COL_BLUE = "#2e6b3e";
const COL_BLUE_TEXT = "#2e6b3e";
const COL_RED = "#8c3824";

const ST_SECTION = { stroke: "black", width: 1.5, fill: null };
const ST_THIN = { stroke: "#222222", width: 0.5 };
const ST_HATCH = { stroke: "#222222", width: 0.45 };
const ST_DIAG_HATCH = { stroke: "#444444", width: 0.42 };
const ST_AXIS = { stroke: "#333333", width: 0.45, dash: [7, 2.4, 1.2, 2.4] };
const ST_DIM = { stroke: "#222222", width: 0.5 };

// --- Helper geometrico per campitura a +45° ---
function hatchRect(x0, y0, x1, y1, step, opts) {
  const dc = step * Math.SQRT2;
  for (let c = y0 - x1 + dc * 0.5; c < y1 - x0; c += dc) {
    const xa = Math.max(x0, y0 - c);
    const xb = Math.min(x1, y1 - c);
    if (xb - xa > 1e-4) {
      line(xa, xa + c, xb, xb + c, opts);
    }
  }
}

// --- Livello 1: Corpo sezione e campitura S_z(y) ---
rect(xL, yBot, b, h, { fill: "white", stroke: null });
hatchRect(xL, yCut, xR, yTop, 0.105, ST_HATCH);

// --- Livello 2: Banda azzurra tensioni tau_xy nella sezione ---
line(xL, yCut, xR, yCut, { stroke: "black", width: 0.85, dash: [4.5, 2.5] });
line(xL, yCut, xR, yCut, { stroke: COL_BLUE, width: 0.7 });
line(xL, yArrBot, xR, yArrBot, { stroke: COL_BLUE, width: 0.7 });

const nArrows = 13;
const arrMargin = 0.10;
const arrXs = linspace(xL + arrMargin, xR - arrMargin, nArrows);
for (const ax of arrXs) {
  arrow(ax, yCut, ax, yArrBot, {
    stroke: COL_BLUE,
    width: 0.65,
    headSize: 0.13,
    headAngle: 24
  });
}

// --- Livello 3: Contorno sezione e baricentro G_0 ---
rect(xL, yBot, b, h, ST_SECTION);
rect(xC + 0.10, yG0 - 0.18, 0.58, 0.46, { fill: "white", stroke: null });
circle(xC, yG0, 0.065, { fill: "white", stroke: "black", width: 1.25 });

// --- Livello 4: Diagramma parabolico delle tensioni tau_xy(y) ---
line(xR, yTop, xDiag, yTop, ST_THIN);
line(xR, yBot, xDiag, yBot, ST_THIN);
line(xDiag, yBot, xDiag, yTop, ST_THIN);

const dyHatch = 0.317;
for (let k = -6; k <= 6; k++) {
  if (k === 0) continue;
  const yh = k * dyHatch;
  if (Math.abs(yh) < yTop - 0.05) {
    line(xDiag, yh, xDiag + tauAt(yh), yh, ST_DIAG_HATCH);
  }
}

parametric((t) => [xDiag + tauAt(t), t], yBot, yTop, {
  samples: 180,
  stroke: "#222222",
  width: 0.65
});

// --- Livello 5: Assi di simmetria y e z ---
line(xC, -2.65, xC, 2.40, ST_AXIS);
arrow(xC, 2.28, xC, 2.66, {
  stroke: "black",
  width: 0.8,
  headSize: 0.24,
  headAngle: 18
});

line(-1.60, 0, xDiag + tauMax + 0.22, 0, ST_AXIS);
arrow(-1.60, 0, -3.02, 0, {
  stroke: "black",
  width: 0.8,
  headSize: 0.16,
  headAngle: 24
});

// --- Livello 6: Vettori T_y, tau_xy e tau_xy,max ---
arrow(xC, 0, xC, -1.26, {
  stroke: COL_RED,
  width: 3.1,
  headSize: 0.34,
  headAngle: 26
});

arrow(xDiag - 0.04, yCut, xDiag + tauAt(yCut), yCut, {
  stroke: COL_BLUE,
  width: 2.7,
  headSize: 0.25,
  headAngle: 24
});

arrow(xDiag - 0.04, 0, xDiag + tauMax, 0, {
  stroke: COL_BLUE,
  width: 2.7,
  headSize: 0.25,
  headAngle: 24
});

// --- Livello 7: Quote (h, y_0, y, b) e richiamo S_z(y) ---
// Quota h
line(xL, yTop, xDimH - 0.22, yTop, ST_DIM);
line(xL, yBot, xDimH - 0.22, yBot, ST_DIM);
arrow(xDimH, yBot, xDimH, yTop, {
  ...ST_DIM,
  head: "both",
  headSize: 0.26,
  headAngle: 17
});

// Quota y_0
line(xC - 0.065, yG0, xDimY0 - 0.26, yG0, ST_DIM);
line(-3.02, 0, xDimY0 - 0.26, 0, ST_DIM);
arrow(xDimY0, 0, xDimY0, yG0, {
  ...ST_DIM,
  head: "both",
  headSize: 0.24,
  headAngle: 17
});

// Quota y (frecce esterne)
line(xL, yCut, xDimY - 0.22, yCut, ST_DIM);
line(xDimY, 0, xDimY, yCut, ST_DIM);
arrow(xDimY, yCut + 0.56, xDimY, yCut, {
  ...ST_DIM,
  head: "end",
  headSize: 0.24,
  headAngle: 17
});
arrow(xDimY, -0.58, xDimY, 0, {
  ...ST_DIM,
  head: "end",
  headSize: 0.24,
  headAngle: 17
});

// Quota b
line(xL, yBot, xL, yDimB - 0.26, ST_DIM);
line(xR, yBot, xR, yDimB - 0.26, ST_DIM);
arrow(xL, yDimB, xR, yDimB, {
  ...ST_DIM,
  head: "both",
  headSize: 0.26,
  headAngle: 17
});

// Richiamo curvo per S_z(y)
bezier(-1.44, 2.50, -1.16, 2.50, -1.10, 2.34, -0.88, 1.68, {
  stroke: "black",
  width: 0.65
});

// --- Livello 8: Etichette ---
label("$S_z(y)$", [-1.50, 2.50], { anchor: "left", size: 11 });
label("$y$", [xC - 0.16, 2.58], { anchor: "left", size: 10.5 });
label("$G_0$", [xC + 0.15, yG0 + 0.03], { anchor: "right", size: 10.5 });
label("$z$", [-3.18, -0.26], { anchor: "center", size: 10.5, color: "black" });
label("$T_y$", [xC + 0.22, -1.32], { anchor: "right", size: 11.5, color: COL_RED });
label("$tau_(x y)$", [xR + 0.15, 0.50], { anchor: "right", size: 11, color: COL_BLUE_TEXT });

label("$tau_(x y)$", [xDiag + 0.72, yCut + 0.22], {
  anchor: "above",
  size: 11,
  color: COL_BLUE_TEXT
});
label('$tau_(x y, "max")$', [xDiag + 0.92, 0.50], {
  anchor: "center",
  size: 11,
  color: COL_BLUE_TEXT
});

label("$h$", [xDimH - 0.26, 0], { anchor: "center", angle: 90, size: 10.5 });
label("$y_0$", [xDimY0 - 0.28, yG0 / 2], { anchor: "center", angle: 90, size: 10 });
label("$y$", [xDimY - 0.22, yCut / 2], { anchor: "center", angle: 90, size: 10 });
label("$b$", [xC, yDimB + 0.08], { anchor: "above", size: 10.5 });
```)
