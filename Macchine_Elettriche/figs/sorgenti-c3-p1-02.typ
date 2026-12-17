// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_BLUE = "#1f4e8c";
const C_RED = "#8c3824";

const HEAD = 0.15;
const rTerm = 0.065;

const yBot = 0.00;
const yTop = 3.00;
const yMid = (yBot + yTop) / 2;

const xTermL = -2.80;
const xTermR = 2.80;
const xE1 = -0.84;
const xE2 = 0.84;

// Semicerchi intersecati del trasformatore ideale
const rC = 0.48;
const xC1 = -0.32;
const xC2 = 0.32;

// --- Conduttori e simbolo del trasformatore ideale ---
const stWire = { stroke: C_BLACK, width: 1.0 };

// Lato primario
polyline([
  [xTermL + rTerm, yTop],
  [xC1, yTop],
  [xC1, yMid + rC]
], stWire);
arc(xC1, yMid, rC, 90, -90, stWire);
polyline([
  [xC1, yMid - rC],
  [xC1, yBot],
  [xTermL + rTerm, yBot]
], stWire);

// Lato secondario
polyline([
  [xTermR - rTerm, yTop],
  [xC2, yTop],
  [xC2, yMid + rC]
], stWire);
arc(xC2, yMid, rC, 90, 270, stWire);
polyline([
  [xC2, yMid - rC],
  [xC2, yBot],
  [xTermR - rTerm, yBot]
], stWire);

// Morsetti
circle(xTermL, yTop, rTerm, { fill: "white", stroke: C_BLACK, width: 1.0 });
circle(xTermL, yBot, rTerm, { fill: "white", stroke: C_BLACK, width: 1.0 });
circle(xTermR, yTop, rTerm, { fill: "white", stroke: C_BLACK, width: 1.0 });
circle(xTermR, yBot, rTerm, { fill: "white", stroke: C_BLACK, width: 1.0 });

// --- Frecce di correnti, tensioni e f.e.m. ---
arrow([xTermL - 0.85, yTop], [xTermL - rTerm - 0.10, yTop], {
  stroke: C_BLUE, width: 0.9, headSize: HEAD
});
arrow([xTermR + rTerm + 0.10, yTop], [xTermR + 0.85, yTop], {
  stroke: C_BLUE, width: 0.9, headSize: HEAD
});

const yArrB = yBot + 0.20;
const yArrT = yTop - 0.20;
arrow([xTermL, yArrB], [xTermL, yArrT], { stroke: C_RED, width: 0.9, headSize: HEAD });
arrow([xE1, yArrB], [xE1, yArrT], { stroke: C_RED, width: 0.9, headSize: HEAD });
arrow([xE2, yArrB], [xE2, yArrT], { stroke: C_RED, width: 0.9, headSize: HEAD });
arrow([xTermR, yArrB], [xTermR, yArrT], { stroke: C_RED, width: 0.9, headSize: HEAD });

// --- Etichette ---
label("$+$", [xTermL, yTop], { anchor: "above", dy: 0.14, size: 9, color: C_BLACK });
label("$+$", [xTermR, yTop], { anchor: "above", dy: 0.14, size: 9, color: C_BLACK });

label("$i_1$", [xTermL - 0.85, yTop], { anchor: "left", dx: -0.14, size: 9, color: C_BLUE });
label("$i_2$", [xTermR + 0.85, yTop], { anchor: "right", dx: 0.14, size: 9, color: C_BLUE });

label("$v_1$", [xTermL, yMid], { anchor: "left", dx: -0.16, size: 9, color: C_RED });
label("$e_1$", [xE1, yMid], { anchor: "left", dx: -0.16, size: 9, color: C_RED });
label("$e_2$", [xE2, yMid], { anchor: "right", dx: 0.16, size: 9, color: C_RED });
label("$v_2$", [xTermR, yMid], { anchor: "right", dx: 0.16, size: 9, color: C_RED });

label("$t$", [0, yBot], { anchor: "center", size: 9, color: C_BLACK });
label("$p_1 = v_1 i_1$", [(xTermL + xC1) / 2, yBot], { anchor: "below", dy: -0.22, size: 9, color: C_BLACK });
label("$p_2 = v_2 i_2$", [(xTermR + xC2) / 2, yBot], { anchor: "below", dy: -0.22, size: 9, color: C_BLACK });
```)
