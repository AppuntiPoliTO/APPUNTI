// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili condivisi ---
const COL_BLK = "#000000";
const COL_CUR = "#1f4e8c";
const COL_VOL = "#8c3824";
const COL_SIG = "#2e6b3e";
const COL_AUX = "#666666";

const HEAD = 0.12;
const H_ANG = 24;
const LBL_SIZE = 9;

const ST_WIRE = { stroke: COL_BLK, width: 1.0 };
const ST_COMP = { stroke: COL_BLK, width: 1.0, fill: "white" };
const ST_DASH = { stroke: COL_AUX, width: 0.5, dash: "dashed" };
const ST_CURR = { stroke: COL_CUR, width: 0.9, headSize: HEAD, headAngle: H_ANG };
const ST_VOLT = { stroke: COL_VOL, width: 0.9, headSize: HEAD, headAngle: H_ANG };

// --- Helper geometrici ---
function drawPowerFlowArrow(cx, cy) {
  const x0 = cx - 0.24;
  const x1 = cx + 0.06;
  const amp = 0.045;
  parametric(
    t => [lerp(x0, x1, t), cy + amp * Math.sin(2 * Math.PI * t)],
    0, 1,
    { samples: 40, stroke: COL_BLK, width: 0.9 }
  );
  arrow([x1 - 0.01, cy], [cx + 0.25, cy], {
    stroke: COL_BLK, width: 0.9, headSize: HEAD, headAngle: H_ANG
  });
}

// ==========================================
// 1. TRIANGOLO DELLE POTENZE (sinistra)
// ==========================================
const O = [0, 0];
const xP = 2.9;
const yQ = 2.2;
const yQp = 0.78;

const ptP = [xP, 0];
const ptQ = [xP, yQ];
const ptQp = [xP, yQp];

const phiDeg = deg(Math.atan2(yQ, xP));
const phiPDeg = deg(Math.atan2(yQp, xP));

// Lati del triangolo delle potenze
line(O, ptP, { stroke: COL_SIG, width: 0.9 });
line(ptP, ptQp, { stroke: COL_SIG, width: 0.9 });
line(ptQp, ptQ, { stroke: COL_VOL, width: 0.9 });
line(O, ptQp, { stroke: COL_SIG, width: 0.9 });
line(O, ptQ, { stroke: COL_CUR, width: 0.9 });

// Tacche di delimitazione per Q_c
line(xP - 0.06, yQp, xP + 0.06, yQp, { stroke: COL_VOL, width: 0.6 });
line(xP - 0.06, yQ, xP + 0.06, yQ, { stroke: COL_VOL, width: 0.6 });

// Barra laterale di riferimento per Q
const xQBar = xP + 0.16;
line(xQBar, 0, xQBar, yQ, { stroke: COL_CUR, width: 0.5 });
line(xQBar - 0.04, 0, xQBar + 0.04, 0, { stroke: COL_CUR, width: 0.5 });
line(xQBar - 0.04, yQ, xQBar + 0.04, yQ, { stroke: COL_CUR, width: 0.5 });

// Archi degli angoli phi e phi'
const rPhi = 0.95;
const rPhiP = 1.48;
arcArrow(0, 0, rPhi, 0, phiDeg, {
  stroke: COL_CUR, width: 0.5, headSize: HEAD, headAngle: H_ANG
});
arcArrow(0, 0, rPhiP, 0, phiPDeg, {
  stroke: COL_SIG, width: 0.5, headSize: HEAD, headAngle: H_ANG
});

// Etichette triangolo delle potenze
label("$P$", [xP / 2, 0], { anchor: "below", dy: -0.15, size: LBL_SIZE, color: COL_SIG });
label("$S$", [xP - 0.10, yQ], { anchor: "above-left", dx: -0.05, dy: 0.10, size: LBL_SIZE, color: COL_CUR });
label("$S'$", [xP - 0.22, yQp * 0.72], { anchor: "below", dy: -0.10, size: LBL_SIZE, color: COL_SIG });
label("$Q_c$", [xP, (yQp + yQ) / 2], { anchor: "left", dx: -0.15, size: LBL_SIZE, color: COL_VOL });
label("$Q$", [xQBar, (yQp + yQ) / 2], { anchor: "right", dx: 0.15, size: LBL_SIZE, color: COL_CUR });
label("$Q' = Q + Q_c$", [xQBar, yQp / 2], { anchor: "right", dx: 0.15, size: LBL_SIZE, color: COL_SIG });
label("$phi.alt$", polar(rPhi + 0.15, (phiDeg + phiPDeg) / 2), {
  anchor: "right", dx: 0.05, size: LBL_SIZE, color: COL_CUR
});
label("$phi.alt'$", polar(rPhiP + 0.15, phiPDeg * 0.52), {
  anchor: "right", dx: 0.05, size: LBL_SIZE, color: COL_SIG
});

// ==========================================
// 2. SCHEMA CIRCUITALI DI RIFASAMENTO (destra)
// ==========================================
const yBot = 0.42;
const yTop = 2.28;
const yMid = (yTop + yBot) / 2;

const xIn = 5.05;
const xZI = 6.00;
const wZI = 0.70;
const hZI = 0.34;

const xSec1 = 6.68;
const xCap = 7.45;
const xSec2 = 8.28;
const xLoad = 9.15;

const wZU = 0.34;
const hZU = 0.74;
const yZU = 1.22;

const capW = 0.52;
const capGap = 0.18;

// Sezioni verticali tratteggiate (livello 1)
line(xSec1, yBot - 0.36, xSec1, yTop + 0.42, ST_DASH);
line(xSec2, yBot - 0.36, xSec2, yTop + 0.42, ST_DASH);

// Conduttori orizzontali e verticali
line(xIn, yTop, xLoad, yTop, ST_WIRE);
line(xIn, yBot, xLoad, yBot, ST_WIRE);

// Ramo condensatore
line(xCap, yTop, xCap, yMid + capGap / 2, ST_WIRE);
line(xCap, yMid - capGap / 2, xCap, yBot, ST_WIRE);
line(xCap - capW / 2, yMid + capGap / 2, xCap + capW / 2, yMid + capGap / 2, ST_WIRE);
line(xCap - capW / 2, yMid - capGap / 2, xCap + capW / 2, yMid - capGap / 2, ST_WIRE);

// Ramo carico Z_U
line(xLoad, yTop, xLoad, yBot, ST_WIRE);

// Componenti (impedenze opache con fill bianco)
rect(xZI - wZI / 2, yTop - hZI / 2, wZI, hZI, ST_COMP);
rect(xLoad - wZU / 2, yZU - hZU / 2, wZU, hZU, ST_COMP);

// Nodi di connessione
circle(xCap, yTop, 0.045, { fill: COL_BLK, stroke: null });
circle(xCap, yBot, 0.045, { fill: COL_BLK, stroke: null });

// Frecce di corrente (#1f4e8c)
arrow([xIn + 0.08, yTop + 0.16], [xZI - wZI / 2 - 0.10, yTop + 0.16], ST_CURR);
arrow([xCap + 0.16, yTop - 0.14], [xCap + 0.16, yTop - 0.58], ST_CURR);
arrow([xLoad + 0.16, yTop - 0.10], [xLoad + 0.16, yZU + hZU / 2 + 0.12], ST_CURR);

// Freccia di tensione curva su Z_U (#8c3824)
const rV = 0.68;
const vCx = xLoad + 0.30;
arcArrow(vCx, yZU, rV, 215, 145, ST_VOLT);

// Frecce ondulate di flusso di potenza alle sezioni
const yFlow = yBot - 0.22;
drawPowerFlowArrow(xSec1, yFlow);
drawPowerFlowArrow(xSec2, yFlow);

// Etichette circuito
label("$overline(I)'$", [(xIn + 0.08 + xZI - wZI / 2 - 0.10) / 2, yTop + 0.16], {
  anchor: "above", dy: 0.15, size: LBL_SIZE, color: COL_CUR
});
label('$overline(Z)_"I"$', [xZI, yTop + hZI / 2], {
  anchor: "above", dy: 0.15, size: LBL_SIZE, color: COL_BLK
});
label("$C$", [xCap - capW / 2, yMid], {
  anchor: "left", dx: -0.15, size: LBL_SIZE, color: COL_BLK
});
label('$overline(I)_"C"$', [xCap + 0.16, yTop - 0.36], {
  anchor: "right", dx: 0.15, size: LBL_SIZE, color: COL_CUR
});
label("$overline(I)$", [xLoad + 0.16, (yTop - 0.10 + yZU + hZU / 2 + 0.12) / 2], {
  anchor: "right", dx: 0.15, size: LBL_SIZE, color: COL_CUR
});
label("$overline(V)$", [vCx - rV, yZU], {
  anchor: "left", dx: -0.10, size: LBL_SIZE, color: COL_VOL
});
label('$overline(Z)_"U"$', [xLoad + wZU / 2, yZU], {
  anchor: "right", dx: 0.15, size: LBL_SIZE, color: COL_BLK
});
label("$P', Q'$", [xSec1, yFlow - 0.06], {
  anchor: "below", dy: -0.15, size: LBL_SIZE, color: COL_BLK
});
label("$P, Q$", [xSec2, yFlow - 0.06], {
  anchor: "below", dy: -0.15, size: LBL_SIZE, color: COL_BLK
});
```)
