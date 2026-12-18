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

const yMid = 2.35;
const boxH = 0.88;
const yLossEnd = 0.55;

// --- Linea del traferro ---
const xGap = 5.45;
line([xGap, 0.20], [xGap, 3.65], { stroke: C_DASH, width: 0.7, dash: "dashed" });
label("Traferro", [xGap, 3.78], { anchor: "center", size: 8.5, color: C_DASH });

// --- Etichette sezioni Statore / Rotore ---
label("STATORE", [2.65, 3.65], { anchor: "center", size: 8.5, color: C_MAIN });
label("ROTORE E ALBERO", [8.85, 3.65], { anchor: "center", size: 8.5, color: C_MECH });

// --- Blocchi lungo la catena principale ---
function drawStage(cx, w, fill, stroke, topText, botText) {
  rect(cx - w / 2, yMid - boxH / 2, w, boxH, { fill: fill, stroke: stroke, width: 0.95 });
  label(topText, [cx, yMid + 0.16], { anchor: "center", size: 9, color: C_BLK });
  label(botText, [cx, yMid - 0.19], { anchor: "center", size: 7.8, color: stroke });
}

drawStage(1.15, 2.20, C_BG_S, C_MAIN, "$P_s$", "$sqrt(3) V_s I_s cos phi_s$");
drawStage(5.45, 2.05, "#ffffff", C_BLK, "$P_t$", "$C_m Omega_s = 3 (R'_r \/ s) (I'_r)^2$");
drawStage(8.85, 1.95, C_BG_R, C_MECH, "$P_m$", "$(1 - s) P_t = C_m Omega$");
drawStage(12.05, 1.95, C_BG_R, C_MECH, "$P_u$", "$P_m - P_\"av\" = C_u Omega$");

// --- Frecce principali orizzontali ---
const arrMain = { stroke: C_MAIN, width: 1.1, headSize: 0.14, headAngle: 24 };
const arrMech = { stroke: C_MECH, width: 1.1, headSize: 0.14, headAngle: 24 };
arrow([2.25, yMid], [4.42, yMid], arrMain);
arrow([6.48, yMid], [7.87, yMid], arrMech);
arrow([9.83, yMid], [11.07, yMid], arrMech);

// --- Rami di perdita verso il basso ---
const arrLoss = { stroke: C_LOSS, width: 0.95, headSize: 0.13, headAngle: 24 };

// P_js e P_fe tra Statore e Traferro
const xPjs = 2.85;
const xPfe = 3.85;
circle(xPjs, yMid, 0.055, { fill: C_LOSS, stroke: null });
circle(xPfe, yMid, 0.055, { fill: C_LOSS, stroke: null });
arrow([xPjs, yMid], [xPjs, yLossEnd], arrLoss);
arrow([xPfe, yMid], [xPfe, yLossEnd], arrLoss);
label('$P_(j s) = 3 R_s I_s^2$', [xPjs - 0.08, yLossEnd - 0.24], { anchor: "center", size: 8, color: C_LOSS });
label('$P_"fe"$', [xPfe + 0.08, yLossEnd - 0.24], { anchor: "center", size: 8, color: C_LOSS });

// P_jr tra P_t e P_m
const xPjr = 7.18;
circle(xPjr, yMid, 0.055, { fill: C_LOSS, stroke: null });
arrow([xPjr, yMid], [xPjr, yLossEnd], arrLoss);
label('$P_(j r) = s P_t$', [xPjr, yLossEnd - 0.24], { anchor: "center", size: 8, color: C_LOSS });
label('$= 3 R\'_r (I\'_r)^2$', [xPjr, yLossEnd - 0.56], { anchor: "center", size: 7.5, color: C_LOSS });

// P_av tra P_m e P_u
const xPav = 10.45;
circle(xPav, yMid, 0.055, { fill: C_LOSS, stroke: null });
arrow([xPav, yMid], [xPav, yLossEnd], arrLoss);
label('$P_"av"$', [xPav, yLossEnd - 0.24], { anchor: "center", size: 8, color: C_LOSS });
label("(attrito e vent.)", [xPav, yLossEnd - 0.54], { anchor: "center", size: 7.2, color: C_LOSS });
```)
