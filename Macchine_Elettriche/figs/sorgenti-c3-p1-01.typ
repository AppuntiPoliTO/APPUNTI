// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_CORE = "#e6e6e6";
const C_BLUE = "#1f4e8c";
const C_RED = "#8c3824";
const C_FLUX = "#5b3a8c";

const HEAD = 0.15;
const rTerm = 0.065;
const rCoil = 0.065;

// Nucleo magnetico
const xCoreL = 2.50;
const xCoreR = 6.10;
const yCoreB = 0.00;
const yCoreT = 4.00;
const tCore = 0.72;
const xWinL = xCoreL + tCore;
const xWinR = xCoreR - tCore;
const yWinB = yCoreB + tCore;
const yWinT = yCoreT - tCore;

// Avvolgimento primario (sinistra, blu)
const n1 = 7;
const pitch1 = 0.29;
const yTop1 = 3.02;
const yLast1 = yTop1 - (n1 - 1) * pitch1;
const yBot1 = yLast1 - 2 * rCoil;
const yMid1 = (yTop1 + yBot1) / 2;
const xTerm1 = 1.25;
const xE1 = 1.95;

// Avvolgimento secondario (destra, rosso)
const n2 = 5;
const pitch2 = 0.30;
const yTop2 = 2.75;
const yLast2 = yTop2 - (n2 - 1) * pitch2;
const yBot2 = yLast2 - 2 * rCoil;
const yMid2 = (yTop2 + yBot2) / 2;
const xE2 = 6.52;
const xTerm2 = 7.25;

// Carico
const xLoad = 8.45;
const wLoad = 0.34;
const hLoad = 0.78;

// Percorso flusso principale
const xFL = xCoreL + tCore / 2;
const xFR = xCoreR - tCore / 2;
const yFB = yCoreB + tCore / 2;
const yFT = yCoreT - tCore / 2;
const xMid = (xCoreL + xCoreR) / 2;

// --- Livello 1: Nucleo ferromagnetico ---
rect(xCoreL, yCoreB, xCoreR - xCoreL, yCoreT - yCoreB, {
  fill: C_CORE, stroke: C_BLACK, width: 1.0
});
rect(xWinL, yWinB, xWinR - xWinL, yWinT - yWinB, {
  fill: "white", stroke: C_BLACK, width: 1.0
});
line(xCoreL, yWinT, xWinL, yWinT, { stroke: C_BLACK, width: 0.55 });
line(xWinR, yWinT, xCoreR, yWinT, { stroke: C_BLACK, width: 0.55 });
line(xCoreL, yWinB, xWinL, yWinB, { stroke: C_BLACK, width: 0.55 });
line(xWinR, yWinB, xCoreR, yWinB, { stroke: C_BLACK, width: 0.55 });

// --- Livello 2: Percorso tratteggiato del flusso principale ---
rect(xFL, yFB, xFR - xFL, yFT - yFB, {
  fill: null, stroke: C_FLUX, width: 0.9, dash: [4.2, 2.6]
});
arrow([xMid - 0.18, yFT], [xMid + 0.18, yFT], {
  stroke: C_FLUX, width: 0.9, headSize: HEAD
});
arrow([xMid + 0.18, yFB], [xMid - 0.18, yFB], {
  stroke: C_FLUX, width: 0.9, headSize: HEAD
});

// --- Livello 3: Avvolgimenti e circuito esterno ---
// Primario (blu)
const stPrim = { stroke: C_BLUE, width: 1.1, cap: "round" };
line(xTerm1 + rTerm, yTop1, xWinL, yTop1, stPrim);
arc(xWinL, yTop1 - rCoil, rCoil, 90, -90, stPrim);
for (let k = 1; k < n1; k++) {
  const yk = yTop1 - k * pitch1;
  arc(xCoreL, yk + rCoil, rCoil, 90, 270, stPrim);
  line(xCoreL, yk, xWinL, yk, stPrim);
  arc(xWinL, yk - rCoil, rCoil, 90, -90, stPrim);
}
line(xTerm1 + rTerm, yBot1, xCoreL, yBot1, stPrim);

// Secondario (rosso)
const stSec = { stroke: C_RED, width: 1.1, cap: "round" };
line(xTerm2 - rTerm, yTop2, xWinR, yTop2, stSec);
arc(xWinR, yTop2 - rCoil, rCoil, 90, 270, stSec);
for (let k = 1; k < n2; k++) {
  const yk = yTop2 - k * pitch2;
  arc(xCoreR, yk + rCoil, rCoil, 90, -90, stSec);
  line(xCoreR, yk, xWinR, yk, stSec);
  arc(xWinR, yk - rCoil, rCoil, 90, 270, stSec);
}
line(xCoreR, yBot2, xTerm2 - rTerm, yBot2, stSec);

// Conduttori e blocco Carico
polyline([
  [xTerm2 + rTerm, yTop2],
  [xLoad, yTop2],
  [xLoad, yMid2 + hLoad / 2]
], { stroke: C_BLACK, width: 1.0 });
polyline([
  [xTerm2 + rTerm, yBot2],
  [xLoad, yBot2],
  [xLoad, yMid2 - hLoad / 2]
], { stroke: C_BLACK, width: 1.0 });
rect(xLoad - wLoad / 2, yMid2 - hLoad / 2, wLoad, hLoad, {
  fill: "white", stroke: C_BLACK, width: 1.0
});

// Morsetti
circle(xTerm1, yTop1, rTerm, { fill: "white", stroke: C_BLUE, width: 1.0 });
circle(xTerm1, yBot1, rTerm, { fill: "white", stroke: C_BLUE, width: 1.0 });
circle(xTerm2, yTop2, rTerm, { fill: "white", stroke: C_RED, width: 1.0 });
circle(xTerm2, yBot2, rTerm, { fill: "white", stroke: C_RED, width: 1.0 });

// --- Livello 4: Frecce di correnti, tensioni e f.e.m. ---
// Correnti
arrow([0.25, yTop1], [xTerm1 - rTerm - 0.10, yTop1], {
  stroke: C_BLUE, width: 0.9, headSize: HEAD
});
arrow([xTerm2 + 0.30, yTop2], [xTerm2 + 0.85, yTop2], {
  stroke: C_BLUE, width: 0.9, headSize: HEAD
});

// Tensioni e f.e.m.
arrow([xTerm1, yBot1 + 0.18], [xTerm1, yTop1 - 0.18], {
  stroke: C_RED, width: 0.9, headSize: HEAD
});
arrow([xE1, yBot1 + 0.18], [xE1, yTop1 - 0.18], {
  stroke: C_RED, width: 0.9, headSize: HEAD
});
arrow([xE2, yBot2 + 0.16], [xE2, yTop2 - 0.16], {
  stroke: C_RED, width: 0.9, headSize: HEAD
});
arrow([xTerm2, yBot2 + 0.16], [xTerm2, yTop2 - 0.16], {
  stroke: C_RED, width: 0.9, headSize: HEAD
});

// --- Livello 5: Etichette ---
label("$i_1$", [0.66, yTop1], { anchor: "above", dy: 0.15, size: 9, color: C_BLUE });
label("$i_2$", [xTerm2 + 0.58, yTop2], { anchor: "above", dy: 0.15, size: 9, color: C_BLUE });

label("$+$", [xTerm1, yTop1], { anchor: "above", dy: 0.14, size: 9, color: C_BLACK });
label("$+$", [xTerm2, yTop2], { anchor: "above", dy: 0.14, size: 9, color: C_BLACK });

label("$v_1$", [xTerm1, yMid1], { anchor: "left", dx: -0.16, size: 9, color: C_RED });
label("$e_1$", [xE1, yMid1], { anchor: "left", dx: -0.15, size: 9, color: C_RED });
label("$e_2$", [xE2, yMid2], { anchor: "right", dx: 0.15, size: 9, color: C_RED });
label("$v_2$", [xTerm2, yMid2], { anchor: "right", dx: 0.16, size: 9, color: C_RED });

label("$N_1$", [xWinL + rCoil, yMid1], { anchor: "right", dx: 0.16, size: 9, color: C_BLUE });
label("$N_2$", [xWinR - rCoil, yMid2], { anchor: "left", dx: -0.16, size: 9, color: C_RED });

label("$Phi_p$", [xMid, yWinT - 0.30], { anchor: "center", size: 9, color: C_FLUX });
label("Carico", [xLoad + wLoad / 2, yMid2], { anchor: "right", dx: 0.16, size: 9, color: C_BLACK });
```)
