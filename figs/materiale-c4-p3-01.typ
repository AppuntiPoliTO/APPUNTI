// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ST_SHAFT = { stroke: "black", width: 1.3, fill: "#f8fafc" };
const ST_GEAR = { stroke: "#334155", width: 1.2, fill: "#e2e8f0" };
const ST_AX = { stroke: "#475569", width: 0.7, dash: [6, 3, 1.5, 3] };
const ST_CAR = { stroke: "#8c3824", width: 1.3, headSize: 0.18, headAngle: 22 };
const ST_TR = { stroke: "#1f4e8c", width: 1.2, headSize: 0.16, headAngle: 22 };

// Asse dell'albero orizzontale (x)
rect(-3.6, -0.22, 6.8, 0.44, ST_SHAFT);
line(-4.1, 0, 3.8, 0, ST_AX);
arrow([3.2, 0], [3.95, 0], { stroke: "black", width: 0.75, headSize: 0.14, headAngle: 22 });
label("$x$", [3.85, -0.25], { anchor: "center", size: 10 });

// Ruota dentata elicoidale sul diametro primitivo di raggio r
const xG = -0.7;
const r = 1.45;
rect(xG - 0.25, -r, 0.50, 2 * r, ST_GEAR);
// Quota raggio r
arrow([xG - 0.55, 0], [xG - 0.55, r], { stroke: "#334155", width: 0.65, head: "both", headSize: 0.12, headAngle: 20 });
label("$r$", [xG - 0.80, r / 2], { anchor: "center", size: 10 });

// Forze sul dente superiore (raggio r): Fx assiale, Fr radiale
arrow([xG + 0.25, r], [xG + 1.45, r], ST_CAR);
arrow([xG, r + 0.85], [xG, r + 0.05], ST_CAR);
label("$F_x$", [xG + 1.30, r + 0.26], { anchor: "center", size: 9.8, color: "#8c3824" });
label("$F_r$", [xG + 0.28, r + 0.72], { anchor: "center", size: 9.8, color: "#8c3824" });
label("$F_t$ (entrante)", [xG - 0.35, r + 0.30], { anchor: "right", dx: -0.05, size: 8.8, color: "#8c3824" });

// Freccia di trasporto sull'asse -> Fx + coppia Mtr = Fx * r
label("$arrow.r.double$", [1.15, 0.72], { anchor: "center", size: 13, color: "#1f4e8c" });
arrow([1.65, 0], [2.65, 0], ST_TR);
arcArrow(1.95, 0, 0.65, 65, -65, ST_TR);
label("$F_x$", [2.45, -0.35], { anchor: "center", size: 9.5, color: "#1f4e8c" });
label("$M_\"tr\" = F_x r$", [2.35, 0.88], { anchor: "center", size: 9.5, color: "#1f4e8c" });
```)
