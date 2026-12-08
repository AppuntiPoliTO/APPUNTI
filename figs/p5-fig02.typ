// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ST_SEC = { stroke: "black", width: 1.4, fill: "#f8fafc" };
const ST_AX = { stroke: "#334155", width: 0.7, headSize: 0.16, headAngle: 22 };
const ST_DASH = { stroke: "#475569", width: 0.7, dash: [4, 3] };
const ST_NA = { stroke: "#0c5a78", width: 1.0, dash: [5, 2.5] };
const ST_COMP = { stroke: "#8c3824", width: 1.15, fill: "#f8d7da" };
const ST_TENS = { stroke: "#1f4e8c", width: 1.15, fill: "#d0e1f9" };
const ST_ARW_C = { stroke: "#8c3824", width: 0.85, headSize: 0.14, headAngle: 22 };
const ST_ARW_T = { stroke: "#1f4e8c", width: 0.85, headSize: 0.14, headAngle: 22 };

const H = 3.2;
const yTop = H / 2;
const yBot = -H / 2;

// 0) Sezione rettangolare a sinistra
const xSec = -4.6;
const Wsec = 1.3;
rect(xSec - Wsec / 2, yBot, Wsec, H, ST_SEC);
arrow([xSec, yBot - 0.35], [xSec, yTop + 0.55], ST_AX);
arrow([xSec + 0.85, 0], [xSec - 0.95, 0], ST_AX);
circle([xSec, 0], 0.055, { fill: "black", stroke: null });
label("$G$", [xSec + 0.14, -0.18], { anchor: "center", size: 9.5 });
label("$y$", [xSec + 0.18, yTop + 0.45], { anchor: "center", size: 9.5 });
label("$z$", [xSec - 0.92, 0.22], { anchor: "center", size: 9.5 });

// 1) Diagramma uniforme N/A (< 0, compressione)
const x1 = -2.25;
const w1 = 0.65;
polygon([[x1, yBot], [x1 + w1, yBot], [x1 + w1, yTop], [x1, yTop]], ST_COMP);
line(x1, yBot - 0.2, x1, yTop + 0.2, { stroke: "#334155", width: 0.7 });
for (const yy of [-1.2, -0.4, 0.4, 1.2]) {
  arrow([x1 + w1, yy], [x1 + 0.05, yy], ST_ARW_C);
}
label("$-$", [x1 + w1 / 2, yTop + 0.28], { anchor: "center", size: 11, color: "#8c3824" });
label("$N / A$", [x1 + w1 / 2, yBot - 0.40], { anchor: "center", size: 9.5 });

// Simbolo +
label("$+$", [-0.95, 0], { anchor: "center", size: 12 });

// 2) Diagramma flessione retta -(Mfz/Iz) y
const x2 = 0.25;
const w2 = 0.95;
polygon([[x2, 0], [x2, yTop], [x2 + w2, yTop]], ST_COMP);
polygon([[x2, 0], [x2, yBot], [x2 - w2, yBot]], ST_TENS);
line(x2, yBot - 0.2, x2, yTop + 0.2, { stroke: "#334155", width: 0.7 });
line(x2 - w2 - 0.15, 0, x2 + w2 + 0.15, 0, ST_DASH);
arrow([x2 + w2, 1.25], [x2 + 0.05, 1.25], ST_ARW_C);
arrow([x2 + w2 * 0.55, 0.70], [x2 + 0.05, 0.70], ST_ARW_C);
arrow([x2 - w2 * 0.55, -0.70], [x2 - 0.05, -0.70], ST_ARW_T);
arrow([x2 - w2, -1.25], [x2 - 0.05, -1.25], ST_ARW_T);
label("$-$", [x2 + w2 * 0.6, yTop + 0.28], { anchor: "center", size: 11, color: "#8c3824" });
label("$+$", [x2 - w2 * 0.6, yBot - 0.28], { anchor: "center", size: 11, color: "#1f4e8c" });
label("$- (M_(f z) / I_z) y$", [x2 + 0.15, yBot - 0.55], { anchor: "center", size: 9.2 });

// Simbolo =
label("$=$", [1.75, 0], { anchor: "center", size: 12 });

// 3) Diagramma risultante presso-flessione (asse neutro traslato a yn < 0)
const x3 = 3.20;
const yn = -0.68; // asse neutro traslato verso la zona tesa
const wTop = w1 + w2;         // 1.60 compressione aumentata
const wBot = w2 - w1;         // 0.30 trazione ridotta
polygon([[x3, yn], [x3, yTop], [x3 + wTop, yTop]], ST_COMP);
polygon([[x3, yn], [x3, yBot], [x3 - wBot, yBot]], ST_TENS);
line(x3, yBot - 0.2, x3, yTop + 0.2, { stroke: "#334155", width: 0.7 });

// Linea G (y = 0) e linea asse neutro (y = yn)
line(x3 - 0.55, 0, x3 + 1.15, 0, ST_DASH);
line(x3 - 0.65, yn, x3 + 1.45, yn, ST_NA);

arrow([x3 + wTop, 1.30], [x3 + 0.05, 1.30], ST_ARW_C);
arrow([x3 + wTop * 0.55, 0.35], [x3 + 0.05, 0.35], ST_ARW_C);
arrow([x3 - wBot, -1.35], [x3 - 0.05, -1.35], ST_ARW_T);

// Quota yn tra y=0 e y=yn
const xQ = x3 - 0.50;
arrow([xQ, 0], [xQ, yn], { stroke: "#0c5a78", width: 0.65, head: "both", headSize: 0.12, headAngle: 20 });
label("$y_n$", [xQ - 0.28, yn / 2], { anchor: "center", size: 9.5, color: "#0c5a78" });
label("asse neutro", [x3 + 1.50, yn], { anchor: "left", dx: 0.05, size: 8.8, color: "#0c5a78" });

label("$-$", [x3 + wTop * 0.6, yTop + 0.28], { anchor: "center", size: 11, color: "#8c3824" });
label("$+$", [x3 - wBot * 0.7, yBot - 0.28], { anchor: "center", size: 11, color: "#1f4e8c" });
label("$sigma_(x x)$", [x3 + 0.35, yBot - 0.50], { anchor: "center", size: 9.8 });
```)
