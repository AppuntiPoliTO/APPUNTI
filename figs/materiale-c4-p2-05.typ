// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Diagrammi finali N, T, M_f per trave appoggiata in A, B con carico F1 in mezzeria e sbalzo BC con F2, F3
const ST_AXIS   = { stroke: "black", width: 1.0 };
const ST_GUIDE  = { stroke: "#cbd5e1", width: 0.65, dash: [3, 2.5] };
const ST_DIAG_G = { stroke: "#2e6b3e", width: 1.05, fill: "#e6f4ea" };
const ST_DIAG_B = { stroke: "#1f4e8c", width: 1.05, fill: "#d0e1f9" };
const ST_LOAD   = { stroke: "#8c3824", width: 1.0, headSize: 0.13, headAngle: 22 };

const xA = -3.45, xF = -1.15, xB = 1.15, xC = 3.45;
const yTopG = 2.95, yBotG = -2.45;

// Guide verticali per i punti di discontinuità A, F1, B, C
for (const xx of [xA, xF, xB, xC]) {
  line([xx, yBotG], [xx, yTopG], ST_GUIDE);
}

// Etichette sezioni notevoli in alto
label("$A$", [xA, yTopG + 0.16], { anchor: "center", size: 8.8 });
label("$F_1$", [xF, yTopG + 0.16], { anchor: "center", size: 8.8, color: "#8c3824" });
label("$B$", [xB, yTopG + 0.16], { anchor: "center", size: 8.8 });
label("$C$", [xC, yTopG + 0.16], { anchor: "center", size: 8.8 });

// --- 1. Diagramma sforzo normale N(x) ---
const yN = 2.05;
polygon([[xB, yN], [xB, yN + 0.56], [xC, yN + 0.56], [xC, yN]], ST_DIAG_G);
line([xA, yN], [xC, yN], ST_AXIS);
label("$N$", [xA - 0.55, yN + 0.12], { anchor: "center", size: 10.0, color: "#2e6b3e" });
label("$+30 thin \"kN\"$", [(xB + xC) / 2, yN + 0.76], { anchor: "center", size: 8.6, color: "#2e6b3e" });
label("$+$", [(xB + xC) / 2, yN + 0.28], { anchor: "center", size: 8.5, color: "#2e6b3e" });
label("$0$", [(xA + xB) / 2, yN + 0.20], { anchor: "center", size: 8.2, color: "#64748b" });

// --- 2. Diagramma taglio T(x) ---
const yT = 0.05;
const hT = 0.48;
polygon([[xF, yT], [xF, yT - hT], [xB, yT - hT], [xB, yT]], ST_DIAG_G);
polygon([[xB, yT], [xB, yT + hT], [xC, yT + hT], [xC, yT]], ST_DIAG_G);
line([xA, yT], [xC, yT], ST_AXIS);
label("$T$", [xA - 0.55, yT + 0.05], { anchor: "center", size: 10.0, color: "#2e6b3e" });
label("$0$", [(xA + xF) / 2, yT + 0.20], { anchor: "center", size: 8.2, color: "#64748b" });
label("$-2 thin \"kN\"$", [(xF + xB) / 2, yT - hT - 0.24], { anchor: "center", size: 8.6, color: "#2e6b3e" });
label("$+2 thin \"kN\"$", [(xB + xC) / 2, yT + hT + 0.24], { anchor: "center", size: 8.6, color: "#2e6b3e" });
label("$-$", [(xF + xB) / 2, yT - hT / 2], { anchor: "center", size: 8.5, color: "#2e6b3e" });
label("$+$", [(xB + xC) / 2, yT + hT / 2], { anchor: "center", size: 8.5, color: "#2e6b3e" });

// --- 3. Diagramma momento flettente M_f(x) (lato fibre tese: sopra se M_f < 0) ---
const yM = -2.15;
const hM = 0.88;
polygon([[xF, yM], [xB, yM + hM], [xC, yM]], ST_DIAG_B);
line([xA, yM], [xC, yM], ST_AXIS);
label("$M_f$", [xA - 0.55, yM + 0.22], { anchor: "center", size: 10.0, color: "#1f4e8c" });
label("$0$", [(xA + xF) / 2, yM + 0.20], { anchor: "center", size: 8.2, color: "#64748b" });
label("$-800 thin \"N m\"$", [xB, yM + hM + 0.26], { anchor: "center", size: 8.8, color: "#1f4e8c" });
label("$-$", [xB - 0.34, yM + 0.32], { anchor: "center", size: 8.5, color: "#1f4e8c" });
label("$-$", [xB + 0.34, yM + 0.32], { anchor: "center", size: 8.5, color: "#1f4e8c" });
```)