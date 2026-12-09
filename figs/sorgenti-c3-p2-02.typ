// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_CORE = "#e6e6e6";
const C_CURR = "#1f4e8c";
const C_VOLT = "#8c3824";
const C_FLUX = "#5b3a8c";

const ST_WIRE = { stroke: C_BLACK, width: 1.0, cap: "round", join: "round" };
const ST_CURR = { stroke: C_CURR, width: 0.9, headSize: 0.15, headAngle: 24 };
const ST_VOLT = { stroke: C_VOLT, width: 0.9, headSize: 0.15, headAngle: 24 };
const ST_FLUX = { stroke: C_FLUX, width: 0.9, cap: "round", join: "round" };
const ST_FLUX_DASH = { stroke: C_FLUX, width: 0.7, dash: [3.2, 2.0], cap: "round" };
const ST_FLUX_ARR = { stroke: C_FLUX, width: 0.9, headSize: 0.15, headAngle: 24 };

const cx = 4.0;

// --- Helper geometrici ---
function roundedRect(x0, y0, x1, y1, r, opts) {
  const rr = Math.min(r, (x1 - x0) / 2, (y1 - y0) / 2);
  const p = path(opts);
  p.moveTo(x0 + rr, y0)
    .lineTo(x1 - rr, y0)
    .arc(x1 - rr, y0 + rr, rr, -90, 0)
    .lineTo(x1, y1 - rr)
    .arc(x1 - rr, y1 - rr, rr, 0, 90)
    .lineTo(x0 + rr, y1)
    .arc(x0 + rr, y1 - rr, rr, 90, 180)
    .lineTo(x0, y0 + rr)
    .arc(x0 + rr, y0 + rr, rr, 180, 270)
    .close();
  return p;
}

function drawWinding(xCenter, yBot, yTop, nTurns, wCol, side, xTerm) {
  const xL = xCenter - wCol / 2 - 0.09;
  const xR = xCenter + wCol / 2 + 0.09;
  const pitch = (yTop - yBot) / (nTurns - 1);
  const rCap = pitch * 0.28;

  for (let k = 0; k < nTurns; k++) {
    const y = yTop - k * pitch;
    line(xL, y, xR, y, ST_WIRE);
    if (k < nTurns - 1) {
      arc(xR, y - rCap, rCap, 90, -90, ST_WIRE);
      arc(xL, y - pitch + rCap, rCap, 90, 270, ST_WIRE);
    }
  }
  if (side === "left") {
    line(xTerm, yTop, xL, yTop, ST_WIRE);
    line(xTerm, yBot, xL, yBot, ST_WIRE);
  } else {
    line(xR, yTop, xTerm, yTop, ST_WIRE);
    line(xR, yBot, xTerm, yBot, ST_WIRE);
  }
}

// =========================================================
// SCHEMA SUPERIORE: TRASFORMATORE E FLUSSI
// =========================================================
const coreW = 4.4;
const coreH = 4.2;
const xCore0 = cx - coreW / 2;
const xCore1 = cx + coreW / 2;
const yCore0 = 4.8;
const yCore1 = yCore0 + coreH;

const tCol = 0.86;
const tYoke = 0.72;
const xWin0 = xCore0 + tCol;
const xWin1 = xCore1 - tCol;
const yWin0 = yCore0 + tYoke;
const yWin1 = yCore1 - tYoke;

const xCol1 = xCore0 + tCol / 2;
const xCol2 = xCore1 - tCol / 2;
const yYokeBot = yCore0 + tYoke / 2;
const yYokeTop = yCore1 - tYoke / 2;

// --- Nucleo ferromagnetico ---
const core = path({ fill: C_CORE, fillRule: "evenodd", stroke: C_BLACK, width: 1.0 });
core.moveTo(xCore0, yCore0).lineTo(xCore1, yCore0).lineTo(xCore1, yCore1).lineTo(xCore0, yCore1).close();
core.moveTo(xWin0, yWin0).lineTo(xWin1, yWin0).lineTo(xWin1, yWin1).lineTo(xWin0, yWin1).close();

// --- Flusso principale Phi_p nel nucleo ---
roundedRect(xCol1, yYokeBot, xCol2, yYokeTop, 0.34, ST_FLUX);
roundedRect(xCol1 - 0.16, yYokeBot - 0.15, xCol2 + 0.16, yYokeTop + 0.15, 0.44, {
  stroke: C_FLUX, width: 0.55, opacity: 0.75
});
roundedRect(xCol1 + 0.16, yYokeBot + 0.15, xCol2 - 0.16, yYokeTop - 0.15, 0.24, {
  stroke: C_FLUX, width: 0.55, opacity: 0.75
});
arrow(cx - 0.20, yYokeTop, cx + 0.22, yYokeTop, ST_FLUX_ARR);
arrow(cx + 0.20, yYokeBot, cx - 0.22, yYokeBot, ST_FLUX_ARR);

// --- Linee di flusso disperso Phi_(d 1) e Phi_(d 2) ---
const yLeakMid = (yWin0 + yWin1) / 2;

// Primario: lato sinistro e finestra
roundedRect(1.48, 5.72, 2.08, 8.08, 0.30, ST_FLUX_DASH);
roundedRect(1.18, 5.56, 2.08, 8.24, 0.44, ST_FLUX_DASH);
arrow(1.48, yLeakMid + 0.16, 1.48, yLeakMid - 0.18, ST_FLUX_ARR);
arrow(1.18, yLeakMid + 0.16, 1.18, yLeakMid - 0.18, ST_FLUX_ARR);

roundedRect(2.38, 5.72, 3.12, 8.08, 0.36, ST_FLUX_DASH);
roundedRect(2.38, 5.56, 3.46, 8.24, 0.50, ST_FLUX_DASH);
arrow(3.12, yLeakMid + 0.16, 3.12, yLeakMid - 0.18, ST_FLUX_ARR);
arrow(3.46, yLeakMid + 0.16, 3.46, yLeakMid - 0.18, ST_FLUX_ARR);

// Secondario: finestra e lato destro
roundedRect(4.88, 5.72, 5.62, 8.08, 0.36, ST_FLUX_DASH);
roundedRect(4.54, 5.56, 5.62, 8.24, 0.50, ST_FLUX_DASH);
arrow(4.88, yLeakMid + 0.16, 4.88, yLeakMid - 0.18, ST_FLUX_ARR);
arrow(4.54, yLeakMid + 0.16, 4.54, yLeakMid - 0.18, ST_FLUX_ARR);

roundedRect(5.92, 5.72, 6.52, 8.08, 0.30, ST_FLUX_DASH);
roundedRect(5.92, 5.56, 6.82, 8.24, 0.44, ST_FLUX_DASH);
arrow(6.52, yLeakMid + 0.16, 6.52, yLeakMid - 0.18, ST_FLUX_ARR);
arrow(6.82, yLeakMid + 0.16, 6.82, yLeakMid - 0.18, ST_FLUX_ARR);

// --- Avvolgimenti primario e secondario ---
const xT1 = 0.65;
const xT2 = 7.35;
const yW1Bot = 5.95;
const yW1Top = 7.85;
const yW2Bot = 6.20;
const yW2Top = 7.60;

drawWinding(xCol1, yW1Bot, yW1Top, 7, tCol, "left", xT1);
drawWinding(xCol2, yW2Bot, yW2Top, 5, tCol, "right", xT2);

// Morsetti
const rTerm = 0.065;
for (const pt of [[xT1, yW1Top], [xT1, yW1Bot], [xT2, yW2Top], [xT2, yW2Bot]]) {
  circle(pt, rTerm, { fill: "white", stroke: C_BLACK, width: 1.0 });
}

// Correnti e tensioni elettriche
arrow(xT1 - 0.56, yW1Top, xT1 - 0.14, yW1Top, ST_CURR);
arrow(xT1, yW1Bot + 0.22, xT1, yW1Top - 0.22, ST_VOLT);

arrow(xT2 + 0.14, yW2Top, xT2 + 0.56, yW2Top, ST_CURR);
arrow(xT2, yW2Bot + 0.22, xT2, yW2Top - 0.22, ST_VOLT);

// Etichette schema superiore
label("$i_1$", [xT1 - 0.36, yW1Top], { anchor: "above", dy: 0.16, size: 9, color: C_CURR });
label("$v_1$", [xT1, (yW1Bot + yW1Top) / 2], { anchor: "left", dx: -0.16, size: 9, color: C_VOLT });
label("$i_2$", [xT2 + 0.36, yW2Top], { anchor: "above", dy: 0.16, size: 9, color: C_CURR });
label("$v_2$", [xT2, (yW2Bot + yW2Top) / 2], { anchor: "right", dx: 0.16, size: 9, color: C_VOLT });

label("$Phi_(d 1)$", [1.30, 8.28], { anchor: "above", dy: 0.12, size: 9, color: C_FLUX });
label("$Phi_(d 2)$", [6.70, 8.28], { anchor: "above", dy: 0.12, size: 9, color: C_FLUX });
label("$Phi_p$", [5.65, yCore0], { anchor: "below", dy: -0.14, size: 9, color: C_FLUX });

// =========================================================
// FRECCIA VERTICALE DI COLLEGAMENTO
// =========================================================
const yArrBot = 3.45;
const yArrTop = 4.40;
const hwShaft = 0.13;
const hwHead = 0.29;
const hHead = 0.24;

polygon([
  [cx, yArrTop],
  [cx + hwHead, yArrTop - hHead],
  [cx + hwShaft, yArrTop - hHead],
  [cx + hwShaft, yArrBot + hHead],
  [cx + hwHead, yArrBot + hHead],
  [cx, yArrBot],
  [cx - hwHead, yArrBot + hHead],
  [cx - hwShaft, yArrBot + hHead],
  [cx - hwShaft, yArrTop - hHead],
  [cx - hwHead, yArrTop - hHead]
], { fill: C_CORE, stroke: C_BLACK, width: 0.85, join: "miter" });

// =========================================================
// SCHEMA INFERIORE: CIRCUITO MAGNETICO EQUIVALENTE
// =========================================================
const yCBot = 0.0;
const yCTop = 2.4;
const yCMid = (yCBot + yCTop) / 2;

const xRd1 = 1.0;
const xG1 = 2.4;
const xG2 = 5.6;
const xRd2 = 7.0;

const rW = 0.30;
const rL = 0.86;
const rGen = 0.38;
const rNode = 0.065;

// Conduttori del circuito magnetico
line(xRd1, yCTop, xRd2, yCTop, ST_WIRE);
line(xRd1, yCBot, xRd2, yCBot, ST_WIRE);
line(xRd1, yCBot, xRd1, yCTop, ST_WIRE);
line(xG1, yCBot, xG1, yCTop, ST_WIRE);
line(xG2, yCBot, xG2, yCTop, ST_WIRE);
line(xRd2, yCBot, xRd2, yCTop, ST_WIRE);

// Riluttanze (rettangoli vuoti, norma europea)
rect(xRd1 - rW / 2, yCMid - rL / 2, rW, rL, { fill: "white", stroke: C_BLACK, width: 1.0 });
rect(cx - rL / 2, yCTop - rW / 2, rL, rW, { fill: "white", stroke: C_BLACK, width: 1.0 });
rect(xRd2 - rW / 2, yCMid - rL / 2, rW, rL, { fill: "white", stroke: C_BLACK, width: 1.0 });

// Generatori di f.m.m. N_1 i_1 e N_2 i_2
circle(xG1, yCMid, rGen, { fill: "white", stroke: C_BLACK, width: 1.0 });
line(xG1, yCMid - rGen, xG1, yCMid + rGen, ST_WIRE);

circle(xG2, yCMid, rGen, { fill: "white", stroke: C_BLACK, width: 1.0 });
line(xG2, yCMid - rGen, xG2, yCMid + rGen, ST_WIRE);

// Nodi
for (const pt of [[xG1, yCTop], [xG1, yCBot], [xG2, yCTop], [xG2, yCBot]]) {
  circle(pt, rNode, { fill: C_BLACK, stroke: C_BLACK, width: 0.8 });
}

// Frecce di flusso sul circuito magnetico
const xFd1 = (xRd1 + xG1) / 2;
const xFp = (xG1 + (cx - rL / 2)) / 2;
const xFd2 = (xG2 + xRd2) / 2;

arrow(xFd1 + 0.22, yCTop, xFd1 - 0.22, yCTop, ST_FLUX_ARR);
arrow(xFp - 0.22, yCTop, xFp + 0.22, yCTop, ST_FLUX_ARR);
arrow(xFd2 - 0.22, yCTop, xFd2 + 0.22, yCTop, ST_FLUX_ARR);

// Etichette circuito magnetico
label("$Phi_(d 1)$", [xFd1, yCTop], { anchor: "above", dy: 0.16, size: 9, color: C_FLUX });
label("$Phi_p$", [xFp, yCTop], { anchor: "above", dy: 0.16, size: 9, color: C_FLUX });
label("$Phi_(d 2)$", [xFd2, yCTop], { anchor: "above", dy: 0.16, size: 9, color: C_FLUX });

label("$cal(R)_(d 1)$", [xRd1 - rW / 2, yCMid], { anchor: "left", dx: -0.16, size: 9, color: C_BLACK });
label("$cal(R)_p$", [cx, yCTop + rW / 2], { anchor: "above", dy: 0.15, size: 9, color: C_BLACK });
label("$cal(R)_(d 2)$", [xRd2 + rW / 2, yCMid], { anchor: "right", dx: 0.16, size: 9, color: C_BLACK });

label("$+$", [xG1 - 0.24, yCMid + rGen + 0.14], { anchor: "center", size: 8.5, color: C_BLACK });
label("$+$", [xG2 - 0.24, yCMid + rGen + 0.14], { anchor: "center", size: 8.5, color: C_BLACK });

label("$N_1 i_1$", [xG1 + rGen, yCMid], { anchor: "right", dx: 0.16, size: 9, color: C_FLUX });
label("$N_2 i_2$", [xG2 - rGen, yCMid], { anchor: "left", dx: -0.16, size: 9, color: C_FLUX });
```)
