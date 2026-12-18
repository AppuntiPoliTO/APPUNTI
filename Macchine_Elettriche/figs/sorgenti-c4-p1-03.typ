// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.4cm, ```js
// --- Parametri geometrici ---
const yBot = 0.0;
const yTop = 2.60;
const yMid = (yBot + yTop) / 2;

const xIn = 0.0;
const xShunt = 0.85;
const xT1 = 1.85;
const xT2 = 2.40;
const xV20 = 2.68;
const xZcc = 4.00;
const xOut = 5.05;
const xLoad = 7.25;

const rTr = 0.42;
const wZvert = 0.36;
const hZvert = 1.00;
const yZ0Mid = 1.12;
const wZhor = 0.92;
const hZhor = 0.34;

const rTerm = 0.075;
const rNode = 0.065;

// --- Stili e palette ---
const C_BLACK = "#000000";
const C_CURR = "#1f4e8c";
const C_VOLT = "#8c3824";

const ST_WIRE = { stroke: C_BLACK, width: 1.0 };
const ST_COMP = { stroke: C_BLACK, width: 1.0, fill: "white" };
const ARROW_HEAD = { head: "end", headSize: 0.13, headAngle: 24 };

// --- Livello 1: Conduttori ---
// Lato primario
line(xIn, yTop, xT1, yTop, ST_WIRE);
line(xIn, yBot, xT1, yBot, ST_WIRE);
line(xShunt, yBot, xShunt, yTop, ST_WIRE);

// Trasformatore ideale (collegamenti verticali e due archi intrecciati)
line(xT1, yTop, xT1, yMid + rTr, ST_WIRE);
line(xT1, yBot, xT1, yMid - rTr, ST_WIRE);
arc(xT1, yMid, rTr, -90, 90, ST_WIRE);

line(xT2, yTop, xT2, yMid + rTr, ST_WIRE);
line(xT2, yBot, xT2, yMid - rTr, ST_WIRE);
arc(xT2, yMid, rTr, 90, 270, ST_WIRE);

// Lato secondario
line(xT2, yTop, xLoad, yTop, ST_WIRE);
line(xT2, yBot, xLoad, yBot, ST_WIRE);
line(xLoad, yBot, xLoad, yTop, ST_WIRE);

// --- Livello 2: Impedenze (rettangoli vuoti) ---
rect(xShunt - wZvert / 2, yZ0Mid - hZvert / 2, wZvert, hZvert, ST_COMP);
rect(xZcc - wZhor / 2, yTop - hZhor / 2, wZhor, hZhor, ST_COMP);
rect(xLoad - wZvert / 2, yMid - hZvert / 2, wZvert, hZvert, ST_COMP);

// --- Livello 3: Frecce di corrente e tensione ---
// Correnti
arrow([0.22, yTop], [0.56, yTop], { stroke: C_CURR, width: 0.9, ...ARROW_HEAD });
arrow([xShunt, 2.34], [xShunt, 1.94], { stroke: C_CURR, width: 0.9, ...ARROW_HEAD });
arrow([1.18, yTop], [1.54, yTop], { stroke: C_CURR, width: 0.9, ...ARROW_HEAD });
arrow([2.72, yTop], [3.08, yTop], { stroke: C_CURR, width: 0.9, ...ARROW_HEAD });

// Tensioni
arrow([xIn, yBot + 0.14], [xIn, yTop - 0.14], { stroke: C_VOLT, width: 0.9, ...ARROW_HEAD });
arrow([xV20, yBot + 0.12], [xV20, yTop - 0.12], { stroke: C_VOLT, width: 0.9, ...ARROW_HEAD });
arrow([xOut, yBot + 0.14], [xOut, yTop - 0.14], { stroke: C_VOLT, width: 0.9, ...ARROW_HEAD });

// --- Livello 4: Morsetti e nodi ---
for (const [tx, ty] of [[xIn, yTop], [xIn, yBot], [xOut, yTop], [xOut, yBot]]) {
  circle(tx, ty, rTerm, { stroke: C_BLACK, width: 0.85, fill: "white" });
}
for (const [nx, ny] of [[xShunt, yTop], [xShunt, yBot]]) {
  circle(nx, ny, rNode, { stroke: C_BLACK, width: 0.5, fill: C_BLACK });
}

// --- Livello 5: Etichette ---
label('$overline(V)_(1 f) = overline(V)_1 slash sqrt(3)$', [xIn, yMid], {
  anchor: "left", dx: -0.16, size: 9, color: C_VOLT
});

label('$overline(I)_1$', [0.40, yTop], {
  anchor: "above", dy: 0.18, size: 9, color: C_CURR
});

label('$overline(I)_0$', [xShunt, 2.12], {
  anchor: "right", dx: 0.16, size: 9, color: C_CURR
});

label('$overline(Z)_0$', [xShunt + wZvert / 2, yZ0Mid], {
  anchor: "right", dx: 0.16, size: 9, color: C_BLACK
});

label('$overline(I)\'_2$', [1.36, yTop], {
  anchor: "above", dy: 0.18, size: 9, color: C_CURR
});

label('$t$', [(xT1 + xT2) / 2, yBot], {
  anchor: "below", dy: -0.16, size: 9, color: C_BLACK
});

label('$overline(I)_2$', [2.90, yTop], {
  anchor: "above", dy: 0.18, size: 9, color: C_CURR
});

label('$overline(Z)\'\'_("cc")$', [xZcc, yTop + hZhor / 2], {
  anchor: "above", dy: 0.16, size: 9, color: C_BLACK
});

label('$overline(V)_(2 0 f) = overline(V)_(2 0) slash sqrt(3)$', [xV20, yMid], {
  anchor: "right", dx: 0.14, size: 8.8, color: C_VOLT
});

label('$overline(V)_(2 c) = overline(V)_2 slash sqrt(3)$', [xOut, yMid], {
  anchor: "right", dx: 0.14, size: 8.8, color: C_VOLT
});

label('$overline(Z)_c$', [xLoad + wZvert / 2, yMid], {
  anchor: "right", dx: 0.16, size: 9, color: C_BLACK
});
```)
