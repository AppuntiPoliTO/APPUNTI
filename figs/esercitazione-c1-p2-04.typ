// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const y0 = 0;
const xA = 0.65;
const l = 7.40;
const xB = xA + l;
const a = 2.85;
const xP = xB - a;

const wallW = 0.42;
const wallH = 1.10;
const hatchStep = 0.11;

const lenF = 1.50;
const rC = 0.42;

const C_BEAM = "#000000";
const C_LOAD = "#8c3824";
const C_HATCH = "#444444";

const ST_BEAM = { stroke: C_BEAM, width: 1.2 };
const ST_HATCH = { stroke: C_HATCH, width: 0.40 };
const ST_LOAD = { stroke: C_LOAD, width: 1.0, head: "end", headSize: 0.17 };
const ST_DIM = {
  stroke: C_BEAM,
  width: 0.55,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.12,
  labelOpts: { size: 8.5, color: C_BEAM }
};

// --- Incastro a sinistra ---
const xWallLeft = xA - wallW;
const yBot = y0 - wallH * 0.5;
const yTop = y0 + wallH * 0.5;
for (let d = yBot - xA + hatchStep * 0.5; d < yTop - xWallLeft; d += hatchStep) {
  const xStart = Math.max(xWallLeft, yBot - d);
  const xEnd = Math.min(xA, yTop - d);
  if (xStart < xEnd) {
    line(xStart, xStart + d, xEnd, xEnd + d, ST_HATCH);
  }
}
line([xA, yBot], [xA, yTop], ST_BEAM);

// --- Trave ---
line([xA, y0], [xB, y0], ST_BEAM);

// --- Quote ---
dimension([xP, y0], [xB, y0], "$a$", { ...ST_DIM, offset: 0.70 });
dimension([xA, y0], [xB, y0], "$l$", { ...ST_DIM, offset: 1.40 });

// --- Carichi attivi ---
arrow([xP, y0 - lenF], [xP, y0], ST_LOAD);
arcArrow(xP, y0, rC, -80, 110, { stroke: C_LOAD, width: 1.0, head: "end", headSize: 0.16 });

// --- Etichette ---
label("$A$", [xA + 0.12, y0 + 0.12], { anchor: "above-right", size: 8.5, color: C_BEAM });
label("$F$", [xP - 0.14, y0 - lenF * 0.62], { anchor: "left", size: 8.5, color: C_LOAD });
label("$C$", [xP + rC + 0.10, y0 - 0.24], { anchor: "right", size: 8.5, color: C_LOAD });
```)
