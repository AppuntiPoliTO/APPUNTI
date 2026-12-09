// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici (1 unità = 1 cm) ---
const xC = -2.43;
const B = 3.40;
const H = 3.40;
const hB = B / 2;
const hH = H / 2;
const tf = 0.255;
const tw = 0.16;

const xL = xC - hB;
const xR = xC + hB;
const yBot = -hH;
const yTop = hH;
const yWebTop = hH - tf;
const yWebBot = -hH + tf;
const xWebL = xC - tw / 2;
const xWebR = xC + tw / 2;

// Diagrammi triangolari delle tensioni nelle ali (tau_xz)
const yTriTopBase = yTop + 0.38;
const yTriBotBase = yBot - 0.72;
const hTri = 0.58;
const yTriTopPeak = yTriTopBase + hTri;
const yTriBotPeak = yTriBotBase - hTri;
const nTriHalf = 12;

// Diagramma parabolico delle tensioni nell'anima (tau_xy)
const xDiagL = 0.58;
const wMax = 2.20;
const wBase = wMax * (55.9 / 62.5);
const nWebHalf = 9;

// Quote
const xDimLeft = xL - 0.53;
const yDimBot = yBot - 0.36;
const xDimTf = xR + 0.44;
const xZTip = xL + 0.16;

// --- Stili condivisi ---
const ST_PROFILE = { stroke: "black", width: 1.15, fill: "white", join: "miter" };
const ST_DIAG_FILL = { stroke: null, fill: "#e6f4ea" };
const ST_DIAG_OUTLINE = { stroke: "#2e6b3e", width: 0.95, fill: null, join: "miter" };
const ST_DIAG_LINE = { stroke: "#2e6b3e", width: 0.55 };
const ST_PROJ = { stroke: "#64748b", width: 0.55, dash: [3.2, 2.4] };
const ST_AXIS = { stroke: "black", width: 0.7, headSize: 0.12, headAngle: 24 };
const ST_DIM = { stroke: "black", width: 0.6 };
const ST_DIM_ARROW = { stroke: "black", width: 0.65, headSize: 0.12, headAngle: 24 };
const ST_CALLOUT = { stroke: "black", width: 0.65, headSize: 0.11, headAngle: 24 };

// --- Livello 1: Linee di proiezione tratteggiate blu ---
line(xL, yTop, xL, yTriTopBase, ST_PROJ);
line(xR, yTop, xR, yTriTopBase, ST_PROJ);
line(xR, yWebTop, xDiagL, yWebTop, ST_PROJ);
line(xR, yWebBot, xDiagL, yWebBot, ST_PROJ);
line(xWebR, 0, xDiagL, 0, ST_PROJ);
line(xDiagL + wMax, 0, xDiagL + wMax + 0.38, 0, ST_PROJ);

// --- Livello 2: Diagramma triangolare superiore (tau_xz) ---
const topTriPts = [
  [xL, yTriTopBase],
  [xC, yTriTopPeak],
  [xR, yTriTopBase]
];
polygon(topTriPts, ST_DIAG_FILL);
for (let i = -nTriHalf + 1; i <= nTriHalf - 1; i++) {
  const x = xC + (i / nTriHalf) * hB;
  const h = hTri * (1 - Math.abs(i) / nTriHalf);
  line(x, yTriTopBase, x, yTriTopBase + h, ST_DIAG_LINE);
}
polygon(topTriPts, ST_DIAG_OUTLINE);

// --- Livello 2: Diagramma triangolare inferiore (tau_xz) ---
const botTriPts = [
  [xL, yTriBotBase],
  [xC, yTriBotPeak],
  [xR, yTriBotBase]
];
polygon(botTriPts, ST_DIAG_FILL);
for (let i = -nTriHalf + 1; i <= nTriHalf - 1; i++) {
  const x = xC + (i / nTriHalf) * hB;
  const h = hTri * (1 - Math.abs(i) / nTriHalf);
  line(x, yTriBotBase, x, yTriBotBase - h, ST_DIAG_LINE);
}
polygon(botTriPts, ST_DIAG_OUTLINE);

// --- Livello 2: Diagramma parabolico destro (tau_xy) ---
function xWebDiag(y) {
  const t = y / yWebTop;
  return xDiagL + wMax - (wMax - wBase) * t * t;
}

const webPolyPts = [[xDiagL, yWebBot]];
const nSamples = 60;
for (let i = 0; i <= nSamples; i++) {
  const y = lerp(yWebBot, yWebTop, i / nSamples);
  webPolyPts.push([xWebDiag(y), y]);
}
webPolyPts.push([xDiagL, yWebTop]);

polygon(webPolyPts, ST_DIAG_FILL);
for (let i = -nWebHalf + 1; i <= nWebHalf - 1; i++) {
  const y = (i / nWebHalf) * yWebTop;
  line(xDiagL, y, xWebDiag(y), y, ST_DIAG_LINE);
}
polygon(webPolyPts, ST_DIAG_OUTLINE);

// --- Livello 3: Sezione a doppio T ---
const ibeamPts = [
  [xL, yBot],
  [xR, yBot],
  [xR, yWebBot],
  [xWebR, yWebBot],
  [xWebR, yWebTop],
  [xR, yWebTop],
  [xR, yTop],
  [xL, yTop],
  [xL, yWebTop],
  [xWebL, yWebTop],
  [xWebL, yWebBot],
  [xL, yWebBot]
];
polygon(ibeamPts, ST_PROFILE);

// --- Livello 4: Assi baricentrici y e z ---
arrow([xC, 0], [xC, yTriTopBase], ST_AXIS);
arrow([xC, 0], [xZTip, 0], ST_AXIS);

// --- Livello 5: Quote ---
// Altezza totale 200 (sinistra)
line(xL, yTop, xDimLeft - 0.08, yTop, ST_DIM);
line(xL, yBot, xDimLeft - 0.08, yBot, ST_DIM);
arrow([xDimLeft, 0.24], [xDimLeft, yTop], ST_DIM_ARROW);
arrow([xDimLeft, -0.24], [xDimLeft, yBot], ST_DIM_ARROW);

// Larghezza totale 200 (basso)
line(xL, yBot, xL, yDimBot - 0.08, ST_DIM);
line(xR, yBot, xR, yDimBot - 0.08, ST_DIM);
arrow([xC - 0.34, yDimBot], [xL, yDimBot], ST_DIM_ARROW);
arrow([xC + 0.34, yDimBot], [xR, yDimBot], ST_DIM_ARROW);

// Spessore ala 15 (basso a destra)
line(xR, yBot, xDimTf + 0.08, yBot, ST_DIM);
line(xR, yWebBot, xDimTf + 0.08, yWebBot, ST_DIM);
arrow([xDimTf, yBot], [xDimTf, yWebBot], {
  stroke: "black",
  width: 0.65,
  head: "both",
  headSize: 0.09,
  headAngle: 26
});

// Spessore anima 9 (centro)
arrow([xWebL - 0.32, 0], [xWebL, 0], ST_DIM_ARROW);
arrow([xWebR + 0.38, 0], [xWebR, 0], ST_DIM_ARROW);
rect(xWebR + 0.34, -0.14, 0.24, 0.28, { fill: "white", stroke: null });

// Coordinata xi sull'ala superiore dal bordo libero destro
line(xR, yWebTop, xR, yWebTop - 0.24, ST_DIM);
arrow([xR, yWebTop - 0.16], [xR - 0.85, yWebTop - 0.16], { stroke: "#1f4e8c", width: 0.8, headSize: 0.12, headAngle: 22 });

// --- Livello 5: Frecce di richiamo per i valori delle tensioni ---
const pCallTopEnd = [xC + 0.65, yTriTopPeak];
arrow([xC + 0.03, yTriTopPeak], pCallTopEnd, ST_CALLOUT);

const pCallWebBStart = [xDiagL + wBase + 0.04, yWebTop + 0.02];
const pCallWebBEnd = [xDiagL + wBase + 0.44, yWebTop + 0.30];
arrow(pCallWebBStart, pCallWebBEnd, ST_CALLOUT);

const pCallWebCStart = [xDiagL + wMax + 0.04, -0.02];
const pCallWebCEnd = [xDiagL + wMax + 0.44, -0.30];
arrow(pCallWebCStart, pCallWebCEnd, ST_CALLOUT);

// --- Livello 6: Etichette ---
label("$y$", xC, (yTop + yTriTopBase) / 2, { anchor: "right", dx: 0.14, size: 9.5 });
label("$z$", xZTip, 0, { anchor: "below", dy: -0.12, size: 9.5 });

label("200", xDimLeft, 0, { anchor: "center", size: 9.5 });
label("200", xC, yDimBot, { anchor: "center", size: 9.5 });
label("15", xDimTf, (yBot + yWebBot) / 2, { anchor: "right", dx: 0.14, size: 9.5 });
label("9", xWebR + 0.38, 0, { anchor: "right", dx: 0.04, size: 9.5 });

label("$xi$", [xR - 0.42, yWebTop - 0.36], { anchor: "center", size: 9.5, color: "#1f4e8c" });

label('$tau_(x z) = 16.8 " MPa"$', pCallTopEnd, { anchor: "right", dx: 0.10, size: 9.5, color: "#2e6b3e" });
label('$tau_(x y, b) = 55.9 " MPa"$', pCallWebBEnd, { anchor: "right", dx: 0.08, size: 9.5, color: "#2e6b3e" });
label('$tau_(x y, c) = 62.5 " MPa"$', pCallWebCEnd, { anchor: "right", dx: 0.08, size: 9.5, color: "#2e6b3e" });
```)
