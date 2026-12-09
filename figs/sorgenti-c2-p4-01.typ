// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_BLACK = "#000000";
const COL_CORE = "#e6e6e6";
const COL_BOX = "#f4f4f4";
const COL_DASH = "#666666";
const COL_FLUX = "#5b3a8c";
const COL_VOLT = "#8c3824";

const ST_COMP = { stroke: COL_BLACK, width: 1.0, fill: "white" };
const ST_WIRE = { stroke: COL_BLACK, width: 1.0, fill: null };
const ST_CORE = { stroke: COL_BLACK, width: 1.0, fill: COL_CORE };
const ST_FLUX_ARROW = { stroke: COL_FLUX, width: 0.9, headSize: 0.14, headAngle: 25 };
const ST_VOLT_ARROW = { stroke: COL_VOLT, width: 0.9, headSize: 0.14, headAngle: 25 };

// --- Geometria circuito magnetico (sinistra) ---
const xCore0 = 0.80, xCore1 = 3.20;
const yCore0 = 0.40, yCore1 = 3.20;
const tCore = 0.44;
const xWin0 = xCore0 + tCore, xWin1 = xCore1 - tCore;
const yWin0 = yCore0 + tCore, yWin1 = yCore1 - tCore;
const yMid = (yCore0 + yCore1) / 2;

const yMag0 = yMid - 0.68, yMag1 = yMid + 0.68;
const yGap0 = yMid - 0.12, yGap1 = yMid + 0.12;

const xPath0 = xCore0 + tCore / 2, xPath1 = xCore1 - tCore / 2;
const yPath0 = yCore0 + tCore / 2, yPath1 = yCore1 - tCore / 2;

// --- Geometria freccia doppia centrale ---
const xEq = 3.78;

// --- Geometria circuito equivalente (destra) ---
const xBox0 = 4.35, xBox1 = 5.95;
const yBox0 = 0.25, yBox1 = 3.35;
const yTop = 2.82, yBot = 0.62;
const yMidEq = (yTop + yBot) / 2;

const xBrL = 5.38;
const xTerm = 7.15;
const xBrR = 8.15;

const rW = 0.30, rH = 0.72;
const yRm = 2.22;
const gR = 0.32, yF0 = 1.18;

const xTBox0 = 7.68, xTBox1 = 9.05;
const yTBox0 = 0.92, yTBox1 = 2.52;

// --- Livello 1: Sfondi blocchi circuito equivalente ---
rect(xBox0, yBox0, xBox1 - xBox0, yBox1 - yBox0, {
  fill: COL_BOX, stroke: COL_BLACK, width: 0.8
});
rect(xTBox0, yTBox0, xTBox1 - xTBox0, yTBox1 - yTBox0, {
  fill: null, stroke: COL_DASH, width: 0.5, dash: "dashed"
});

// --- Livello 2: Nucleo ferromagnetico ---
polygon([
  [xCore0, yMag1], [xCore0, yCore1], [xCore1, yCore1],
  [xCore1, yGap1], [xWin1, yGap1], [xWin1, yWin1],
  [xWin0, yWin1], [xWin0, yMag1]
], ST_CORE);

polygon([
  [xCore0, yMag0], [xWin0, yMag0], [xWin0, yWin0],
  [xWin1, yWin0], [xWin1, yGap0], [xCore1, yGap0],
  [xCore1, yCore0], [xCore0, yCore0]
], ST_CORE);

// --- Livello 3: Magnete permanente, freccia doppia e conduttori ---
const magGrad = linearGradient(
  [["#f2b8b5", 0], ["#ffffff", 0.5], ["#f2b8b5", 1]],
  { angle: 90 }
);
rect(xCore0, yMag0, tCore, yMag1 - yMag0, {
  fill: magGrad, stroke: COL_BLACK, width: 1.0
});

// Freccia doppia di equivalenza
const eqHalfL = 0.40, eqHeadL = 0.19, eqHeadH = 0.23, eqShaftH = 0.095;
polygon([
  [xEq - eqHalfL, yMid],
  [xEq - eqHalfL + eqHeadL, yMid + eqHeadH],
  [xEq - eqHalfL + eqHeadL, yMid + eqShaftH],
  [xEq + eqHalfL - eqHeadL, yMid + eqShaftH],
  [xEq + eqHalfL - eqHeadL, yMid + eqHeadH],
  [xEq + eqHalfL, yMid],
  [xEq + eqHalfL - eqHeadL, yMid - eqHeadH],
  [xEq + eqHalfL - eqHeadL, yMid - eqShaftH],
  [xEq - eqHalfL + eqHeadL, yMid - eqShaftH],
  [xEq - eqHalfL + eqHeadL, yMid - eqHeadH]
], { fill: "white", stroke: COL_BLACK, width: 0.85 });

// Conduttori del circuito equivalente
polyline([[xBrL, yBot], [xBrL, yTop], [xBrR, yTop], [xBrR, yBot], [xBrL, yBot]], ST_WIRE);

// --- Livello 4: Componenti, morsetti e linea media ---
// Riluttanza magnete R_m
rect(xBrL - rW / 2, yRm - rH / 2, rW, rH, ST_COMP);

// Generatore di f.m.m. F_0
circle(xBrL, yF0, gR, ST_COMP);

// Riluttanza di traferro R_t
rect(xBrR - rW / 2, yMidEq - rH / 2, rW, rH, ST_COMP);

// Morsetti A e B
circle(xTerm, yTop, 0.065, ST_COMP);
circle(xTerm, yBot, 0.065, ST_COMP);

// Linea media tratteggiata del flusso
rect(xPath0, yPath0, xPath1 - xPath0, yPath1 - yPath0, {
  fill: null, stroke: COL_FLUX, width: 0.55, dash: "dashed"
});

// --- Livello 5: Frecce di flusso e tensione magnetica ---
arrow(1.75, yPath1, 2.35, yPath1, ST_FLUX_ARROW);
arrow(6.25, yTop, 6.80, yTop, ST_FLUX_ARROW);
arrow(xTerm, yBot + 0.18, xTerm, yTop - 0.18, ST_VOLT_ARROW);

// --- Livello 6: Etichette ---
// Circuito magnetico sinistro
label("N", xCore0 + tCore / 2, yMag1 - 0.20, { anchor: "center", size: 8.5, color: COL_BLACK });
label("S", xCore0 + tCore / 2, yMag0 + 0.20, { anchor: "center", size: 8.5, color: COL_BLACK });
label("$S_m, l_m$", xCore0, yMid, { anchor: "left", dx: -0.16, size: 9, color: COL_BLACK });
label("$S_t, l_t$", xWin1, yMid, { anchor: "left", dx: -0.16, size: 9, color: COL_BLACK });
label("$Phi$", 2.05, yCore1, { anchor: "above", dy: 0.15, size: 9, color: COL_FLUX });
label('$mu_("Fe") => infinity$', (xCore0 + xCore1) / 2, yCore0, {
  anchor: "below", dy: -0.16, size: 9, color: COL_BLACK
});

// Circuito equivalente destro
label("Magnete", (xBox0 + xBox1) / 2, 3.09, { anchor: "center", size: 9, color: COL_BLACK });
label("$cal(R)_m$", xBrL - rW / 2, yRm, { anchor: "left", dx: -0.16, size: 9, color: COL_BLACK });
label("$F_0$", xBrL - gR, yF0, { anchor: "left", dx: -0.16, size: 9, color: COL_FLUX });
label("$+$", xBrL, yF0 + 0.14, { anchor: "center", size: 8.5, color: COL_BLACK });

label("$Phi$", 6.53, yTop, { anchor: "above", dy: 0.16, size: 9, color: COL_FLUX });
label("A", xTerm, yTop, { anchor: "above", dy: 0.16, size: 9, color: COL_BLACK });
label("B", xTerm, yBot, { anchor: "below", dy: -0.16, size: 9, color: COL_BLACK });
label("$V_(A B)$", xTerm, yMidEq, { anchor: "left", dx: -0.16, size: 9, color: COL_VOLT });

label("$cal(R)_t$", xBrR + rW / 2, yMidEq, { anchor: "right", dx: 0.15, size: 9, color: COL_BLACK });
label("Traferro", (xTBox0 + xTBox1) / 2, yTop, { anchor: "above", dy: 0.16, size: 9, color: COL_BLACK });
```)
