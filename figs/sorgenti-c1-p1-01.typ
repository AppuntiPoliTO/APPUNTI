// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xSolL = 0.4;
const xSolR = 5.6;
const ySolBot = 0.4;
const ySolTop = 1.9;
const yMid = (ySolBot + ySolTop) / 2;

const nCoils = 15;
const dxCoil = 0.32;
const rCoil = 0.135;
const xCoilStart = (xSolL + xSolR) / 2 - ((nCoils - 1) / 2) * dxCoil;
const yTopCoil = ySolTop + rCoil + 0.035;
const yBotCoil = ySolBot - rCoil - 0.035;

const xPathL = xCoilStart + 0.5 * dxCoil;
const xPathR = xCoilStart + (nCoils - 1.5) * dxCoil;
const yPathBot = 1.40;
const yPathTop = 2.75;

const xLeg = 6.55;
const yLegOut = 4.05;
const yLegIn = 3.60;

const C_BLACK = "#000000";
const C_PATH = "#1f4e8c";
const C_FIELD = "#5b3a8c";
const HEAD_SIZE = 0.13;

// --- Helper simboli di corrente ---
function drawCurrentOut(cx, cy, r) {
  circle(cx, cy, r, { stroke: C_BLACK, width: 0.75, fill: "white" });
  circle(cx, cy, r * 0.34, { stroke: null, fill: C_BLACK });
}

function drawCurrentIn(cx, cy, r) {
  circle(cx, cy, r, { stroke: C_BLACK, width: 0.75, fill: "white" });
  const d = r * 0.707;
  line(cx - d, cy - d, cx + d, cy + d, { stroke: C_BLACK, width: 0.7 });
  line(cx - d, cy + d, cx + d, cy - d, { stroke: C_BLACK, width: 0.7 });
}

function drawBreakCurve(x, dir) {
  const dx = 0.22 * dir;
  bezier(x, ySolTop, x + dx, ySolTop - 0.28, x + dx, yMid + 0.22, x, yMid, {
    stroke: C_BLACK, width: 0.9
  });
  bezier(x, yMid, x - dx, yMid - 0.22, x - dx, ySolBot + 0.28, x, ySolBot, {
    stroke: C_BLACK, width: 0.9
  });
  bezier(x, yMid, x + dx, yMid - 0.22, x + dx, ySolBot + 0.28, x, ySolBot, {
    stroke: C_BLACK, width: 0.9
  });
}

// --- Livello 1: linee di campo interne ---
for (const yLine of [0.65, 0.90, 1.15, 1.40, 1.65]) {
  line(xSolL - 0.28, yLine, xSolR + 0.30, yLine, {
    stroke: C_FIELD, width: 0.45, dash: "densely-dotted", strokeOpacity: 0.75
  });
}

// --- Livello 2: contorno solenoide e rotture cilindriche ---
line(xSolL, ySolTop, xSolR, ySolTop, { stroke: C_BLACK, width: 1.0 });
line(xSolL, ySolBot, xSolR, ySolBot, { stroke: C_BLACK, width: 1.0 });
drawBreakCurve(xSolL, -1);
drawBreakCurve(xSolR, 1);

// --- Livello 3: percorso rettangolare di integrazione ---
rect(xPathL, yPathBot, xPathR - xPathL, yPathTop - yPathBot, {
  stroke: C_PATH, width: 0.9, dash: "dashed", fill: null
});

// --- Livello 4: conduttori superiori e inferiori ---
for (let i = 0; i < nCoils; i++) {
  const cx = xCoilStart + i * dxCoil;
  drawCurrentOut(cx, yTopCoil, rCoil);
  drawCurrentIn(cx, yBotCoil, rCoil);
}

// --- Livello 5: vettore campo H, quota e richiamo ---
arrow([xPathL + 0.55, yPathBot], [xPathR - 0.25, yPathBot], {
  stroke: C_FIELD, width: 0.95, headSize: HEAD_SIZE, headAngle: 25
});

dimension([xPathL, yPathTop], [xPathR, yPathTop], "$Delta ell$", {
  offset: 0.55,
  extension: 0.12,
  gap: 0.08,
  width: 0.5,
  stroke: C_BLACK,
  headSize: HEAD_SIZE,
  labelOpts: { size: 9, color: C_BLACK }
});

arrow([5.95, 3.05], [xPathR + 0.08, yPathTop - 0.10], {
  stroke: C_PATH, width: 0.65, headSize: HEAD_SIZE, headAngle: 25
});

// --- Livello 6: legenda simboli di corrente ed etichette ---
drawCurrentOut(xLeg, yLegOut, rCoil);
label("corrente uscente", [xLeg + rCoil, yLegOut], {
  anchor: "right", dx: 0.16, size: 9, color: C_BLACK
});

drawCurrentIn(xLeg, yLegIn, rCoil);
label("corrente entrante", [xLeg + rCoil, yLegIn], {
  anchor: "right", dx: 0.16, size: 9, color: C_BLACK
});

label("$ell$", [5.95, 3.05], {
  anchor: "above-right", dx: 0.06, dy: 0.04, size: 9, color: C_PATH
});

label("$H$", [(xPathL + xPathR) / 2 + 0.15, yPathBot], {
  anchor: "above", dy: 0.14, size: 9, color: C_FIELD
});
```)
