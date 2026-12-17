// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xCoreL = 3.2;
const xCoreR = 7.4;
const yCoreBot = 0.0;
const yCoreTop = 3.8;
const tCore = 0.85;

const xWinL = xCoreL + tCore;
const xWinR = xCoreR - tCore;
const yWinBot = yCoreBot + tCore;
const yWinTop = yCoreTop - tCore;

const xFluxL = xCoreL + tCore / 2;
const xFluxR = xCoreR - tCore / 2;
const yFluxBot = yCoreBot + tCore / 2;
const yFluxTop = yCoreTop - tCore / 2;

const yTurns = [2.35, 2.05, 1.75, 1.45];
const yTopWire = yTurns[0];
const yBotWire = 1.30;
const xTerm = 1.95;

const xGen = 0.55;
const yGen = (yTopWire + yBotWire) / 2;
const rGen = 0.36;

const C_BLACK = "#000000";
const C_CORE = "#e6e6e6";
const C_CURR = "#1f4e8c";
const C_VOLT = "#8c3824";
const C_FLUX = "#5b3a8c";
const HEAD_SIZE = 0.13;

// --- Livello 1: nucleo ferromagnetico rettangolare ---
rect(xCoreL, yWinTop, xCoreR - xCoreL, tCore, { fill: C_CORE, stroke: C_BLACK, width: 1.0 });
rect(xCoreL, yCoreBot, xCoreR - xCoreL, tCore, { fill: C_CORE, stroke: C_BLACK, width: 1.0 });
rect(xCoreL, yWinBot, tCore, yWinTop - yWinBot, { fill: C_CORE, stroke: C_BLACK, width: 1.0 });
rect(xWinR, yWinBot, tCore, yWinTop - yWinBot, { fill: C_CORE, stroke: C_BLACK, width: 1.0 });

// --- Livello 2: percorso tratteggiato del flusso Phi(t) ---
rect(xFluxL, yFluxBot, xFluxR - xFluxL, yFluxTop - yFluxBot, {
  stroke: C_FLUX, width: 0.9, dash: "dashed", fill: null
});
arrow([4.95, yFluxTop + 0.20], [5.65, yFluxTop + 0.20], {
  stroke: C_FLUX, width: 0.9, headSize: HEAD_SIZE, headAngle: 25
});

// --- Livello 3: bobina di N spire e collegamenti ---
line(xTerm, yTopWire, xWinL, yTopWire, { stroke: C_BLACK, width: 1.25, cap: "round" });
line(xTerm, yBotWire, xCoreL, yBotWire, { stroke: C_BLACK, width: 1.25, cap: "round" });

for (let i = 0; i < yTurns.length; i++) {
  const y = yTurns[i];
  if (i > 0) {
    line(xCoreL, y, xWinL, y, { stroke: C_BLACK, width: 1.25, cap: "round" });
    arc(xCoreL, y + 0.075, 0.075, 90, 270, { stroke: C_BLACK, width: 1.25, cap: "round" });
  }
  arc(xWinL, y - 0.075, 0.075, -90, 90, { stroke: C_BLACK, width: 1.25, cap: "round" });
}

// --- Livello 4: generatore e morsetti ---
polyline([[xGen, yGen + rGen], [xGen, yTopWire], [xTerm, yTopWire]], {
  stroke: C_BLACK, width: 1.0
});
polyline([[xGen, yGen - rGen], [xGen, yBotWire], [xTerm, yBotWire]], {
  stroke: C_BLACK, width: 1.0
});
circle(xGen, yGen, rGen, { fill: "white", stroke: C_BLACK, width: 1.0 });
line(xGen, yGen - rGen, xGen, yGen + rGen, { stroke: C_BLACK, width: 1.0 });

circle(xTerm, yTopWire, 0.06, { fill: "white", stroke: C_BLACK, width: 0.9 });
circle(xTerm, yBotWire, 0.06, { fill: "white", stroke: C_BLACK, width: 0.9 });

// --- Livello 5: frecce di corrente e tensione ---
arrow([0.95, yTopWire + 0.20], [1.55, yTopWire + 0.20], {
  stroke: C_CURR, width: 0.9, headSize: HEAD_SIZE, headAngle: 25
});
arrow([xTerm, yBotWire + 0.16], [xTerm, yTopWire - 0.16], {
  stroke: C_VOLT, width: 0.9, headSize: HEAD_SIZE, headAngle: 25
});

// --- Livello 6: etichette ---
label("$i(t)$", [1.25, yTopWire + 0.22], {
  anchor: "above", dy: 0.14, size: 9, color: C_CURR
});
label("$v(t) = e(t)$", [1.85, yBotWire - 0.12], {
  anchor: "below", dy: -0.14, size: 9, color: C_VOLT
});
label("$N$", [xWinL + 0.55, 1.78], {
  anchor: "center", size: 9, color: C_BLACK
});
label("$Phi(t)$", [(xCoreL + xCoreR) / 2, yCoreTop], {
  anchor: "above", dy: 0.16, size: 9, color: C_FLUX
});
```)
