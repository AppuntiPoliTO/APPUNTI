// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Diagramma di flusso delle potenze nella macchina asincrona (motore): P_s -> P_t -> P_m -> P_u
const C_BLK = "#000000";
const C_MAIN = "#1f4e8c";
const C_LOSS = "#8c3824";
const C_MECH = "#2e6b3e";
const C_DASH = "#666666";
const C_BG_S = "#e9f1fb";
const C_BG_R = "#eef7f1";

const yMid = 2.40;
const boxH = 1.00;
const yLossEnd = 0.58;

// --- Linea del traferro (spezzata attorno al box P_t per non tagliare il testo) ---
const xGap = 5.75;
line([xGap, 0.20], [xGap, yMid - boxH / 2], { stroke: C_DASH, width: 0.7, dash: "dashed" });
line([xGap, yMid + boxH / 2], [xGap, 3.72], { stroke: C_DASH, width: 0.7, dash: "dashed" });
label("Traferro", [xGap, 3.86], { anchor: "center", size: 8.5, color: C_DASH });

// --- Etichette sezioni Statore / Rotore ---
label("STATORE", [2.75, 3.72], { anchor: "center", size: 8.5, color: C_MAIN });
label("ROTORE E ALBERO", [9.65, 3.72], { anchor: "center", size: 8.5, color: C_MECH });

// --- Blocchi lungo la catena principale ---
function drawStage(cx, w, fill, stroke, topText, botText) {
  rect(cx - w / 2, yMid - boxH / 2, w, boxH, { fill: fill, stroke: stroke, width: 0.95 });
  label(topText, [cx, yMid + 0.20], { anchor: "center", size: 9, color: C_BLK });
  label(botText, [cx, yMid - 0.18], { anchor: "center", size: 7.4, color: stroke });
}

drawStage(1.25, 2.40, C_BG_S, C_MAIN, "$P_s$", "$sqrt(3) V_s I_s cos phi_s$");
drawStage(5.75, 2.75, "#ffffff", C_BLK, "$P_t$", "$C_m Omega_s = 3 (R'_r / s) (I'_r)^2$");
drawStage(9.55, 2.35, C_BG_R, C_MECH, "$P_m$", "$(1 - s) P_t = C_m Omega$");
drawStage(13.15, 2.35, C_BG_R, C_MECH, "$P_u$", "$P_m - P_\"av\" = C_u Omega$");

// --- Frecce principali orizzontali ---
const arrMain = { stroke: C_MAIN, width: 1.1, headSize: 0.14, headAngle: 24 };
const arrMech = { stroke: C_MECH, width: 1.1, headSize: 0.14, headAngle: 24 };
arrow([2.45, yMid], [4.37, yMid], arrMain);
arrow([7.13, yMid], [8.37, yMid], arrMech);
arrow([10.73, yMid], [11.97, yMid], arrMech);

// --- Rami di perdita verso il basso ---
const arrLoss = { stroke: C_LOSS, width: 0.95, headSize: 0.13, headAngle: 24 };

// P_js e P_fe tra Statore e Traferro
const xPjs = 2.95;
const xPfe = 3.92;
circle(xPjs, yMid, 0.055, { fill: C_LOSS, stroke: null });
circle(xPfe, yMid, 0.055, { fill: C_LOSS, stroke: null });
arrow([xPjs, yMid], [xPjs, yLossEnd], arrLoss);
arrow([xPfe, yMid], [xPfe, yLossEnd], arrLoss);
label('$P_(j s) = 3 R_s I_s^2$', [xPjs - 0.12, yLossEnd - 0.25], { anchor: "center", size: 7.8, color: C_LOSS });
label('$P_"fe"$', [xPfe + 0.06, yLossEnd - 0.25], { anchor: "center", size: 7.8, color: C_LOSS });

// P_jr tra P_t e P_m
const xPjr = 7.75;
circle(xPjr, yMid, 0.055, { fill: C_LOSS, stroke: null });
arrow([xPjr, yMid], [xPjr, yLossEnd], arrLoss);
label('$P_(j r) = s P_t$', [xPjr, yLossEnd - 0.24], { anchor: "center", size: 7.8, color: C_LOSS });
label('$= 3 R\'_r (I\'_r)^2$', [xPjr, yLossEnd - 0.56], { anchor: "center", size: 7.3, color: C_LOSS });

// P_av tra P_m e P_u
const xPav = 11.35;
circle(xPav, yMid, 0.055, { fill: C_LOSS, stroke: null });
arrow([xPav, yMid], [xPav, yLossEnd], arrLoss);
label('$P_"av"$', [xPav, yLossEnd - 0.24], { anchor: "center", size: 7.8, color: C_LOSS });
label("(attrito e vent.)", [xPav, yLossEnd - 0.54], { anchor: "center", size: 7.2, color: C_LOSS });
```)
