// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 3.4;
const hWallTop = 0.52;
const hWallBot = 0.46;
const hQ = 0.48;
const dimOff = 0.28;
const hatchStep = 0.20;
const hatchLen = 0.16;
const dh = hatchLen * Math.SQRT1_2;

const xL0 = 0.25;
const xL1 = xL0 + L;
const xR0 = 4.95;
const xR1 = xR0 + L;

const y1 = 5.40;
const y2 = 3.40;
const y3 = 1.60;
const y4 = -0.25;
const yL = 2.60;

const C_MAIN = "#000000";
const C_LOAD = "#8c3824";
const C_REAC = "#1f4e8c";

const ST_BEAM = { stroke: C_MAIN, width: 1.5, cap: "butt" };
const ST_WALL = { stroke: C_MAIN, width: 1.0 };
const ST_HATCH = { stroke: C_MAIN, width: 0.5 };
const ST_DIM = { stroke: C_MAIN, width: 0.5, head: "both", headSize: 0.11, headAngle: 22 };
const ST_Q_BAR = { stroke: C_LOAD, width: 0.8 };
const ST_Q_ARR = { stroke: C_LOAD, width: 0.65, head: "end", headSize: 0.11, headAngle: 22 };
const ST_REAC = { stroke: C_REAC, width: 0.9, head: "end", headSize: 0.11, headAngle: 22 };

// --- Helper geometrici ---
function drawClamp(x, y, side) {
  const yBot = y - hWallBot;
  const yTop = y + hWallTop;
  line(x, yBot, x, yTop, ST_WALL);
  const dir = side === "left" ? -1 : 1;
  for (let yh = yBot + 0.04; yh <= yTop - dh + 0.01; yh += hatchStep) {
    line(x, yh, x + dir * dh, yh + dh, ST_HATCH);
  }
}

function drawDistributedLoad(x0, x1, y, nArrows, includeRightEnd) {
  const yTop = y + hQ;
  line(x0, yTop, x1, yTop, ST_Q_BAR);
  const xStart = x0 + 0.14;
  const xEnd = includeRightEnd ? x1 : x1 - 0.14;
  const xs = linspace(xStart, xEnd, nArrows);
  for (const x of xs) {
    arrow(x, yTop, x, y + 0.03, ST_Q_ARR);
  }
  label("$q$", (x0 + x1) / 2, yTop, { anchor: "above", dy: 0.15, size: 9, color: C_LOAD });
}

function drawSpanDimension(x0, x1, y, rightPad) {
  const yd = y - dimOff;
  arrow(x0 + 0.04, yd, x1 - rightPad, yd, ST_DIM);
  label("$l$", (x0 + x1) / 2, yd, { anchor: "below", dy: -0.15, size: 9, color: C_MAIN });
}

// --- Trave doppiamente incastrata (sinistra) ---
drawClamp(xL0, yL, "left");
drawClamp(xL1, yL, "right");
line(xL0, yL, xL1, yL, ST_BEAM);
drawDistributedLoad(xL0, xL1, yL, 12, false);
drawSpanDimension(xL0, xL1, yL, 0.04);
label("$A$", xL0, yL + hWallTop, { anchor: "above", dy: 0.15, size: 9, color: C_MAIN });
label("$B$", xL1, yL + hWallTop, { anchor: "above", dy: 0.15, size: 9, color: C_MAIN });

// --- Sistema 1: mensola con carico distribuito q ---
drawClamp(xR0, y1, "left");
line(xR0, y1, xR1, y1, ST_BEAM);
drawDistributedLoad(xR0, xR1, y1, 12, true);
drawSpanDimension(xR0, xR1, y1, 0.02);

// --- Segno + (1 -> 2) ---
label("$+$", (xR0 + xR1) / 2, 4.30, { anchor: "center", size: 9.5, color: C_MAIN });

// --- Sistema 2: mensola con V_B ---
drawClamp(xR0, y2, "left");
line(xR0, y2, xR1, y2, ST_BEAM);
drawSpanDimension(xR0, xR1, y2, 0.06);
arrow(xR1, y2 - 0.85, xR1, y2 - 0.03, ST_REAC);
label("$V_B$", xR1, y2 - 0.46, { anchor: "right", dx: 0.16, size: 9, color: C_REAC });

// --- Segno + (2 -> 3) ---
label("$+$", (xR0 + xR1) / 2, 2.42, { anchor: "center", size: 9.5, color: C_MAIN });

// --- Sistema 3: mensola con O_B ---
drawClamp(xR0, y3, "left");
line(xR0, y3, xR1, y3, ST_BEAM);
drawSpanDimension(xR0, xR1, y3, 0.02);
arrow(xR1 + 0.85, y3, xR1 + 0.04, y3, ST_REAC);
label("$O_B$", xR1 + 0.45, y3, { anchor: "below", dy: -0.16, size: 9, color: C_REAC });

// --- Segno + (3 -> 4) ---
label("$+$", (xR0 + xR1) / 2, 0.56, { anchor: "center", size: 9.5, color: C_MAIN });

// --- Sistema 4: mensola con M_B ---
const rM = 0.42;
drawClamp(xR0, y4, "left");
line(xR0, y4, xR1, y4, ST_BEAM);
drawSpanDimension(xR0, xR1, y4, 0.02);
arcArrow(xR1, y4, rM, -68, 68, ST_REAC);
label("$M_B$", polar(rM, -42, [xR1, y4]), { anchor: "below-right", dx: 0.14, dy: -0.10, size: 9, color: C_REAC });
```)
