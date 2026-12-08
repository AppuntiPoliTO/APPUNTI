// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ST_AX = { stroke: "black", width: 0.85, headSize: 0.16, headAngle: 22 };
const ST_CIR = { stroke: "#1f4e8c", width: 1.35, fill: null };
const ST_RAD = { stroke: "#8c3824", width: 1.1 };
const ST_PROJ = { stroke: "#64748b", width: 0.65, dash: [3.5, 2.5] };
const ST_ARC = { stroke: "#8c3824", width: 0.9 };

// Centro C e raggio R nel piano (sigma, tau)
const xc = 1.45;
const R = 1.55;
const s2 = xc - R; // -0.10 -> spostiamo tutto a destra dell'asse tau: xc = 2.05
const xc2 = 2.05;
const s2x = xc2 - R; // 0.50
const s1x = xc2 + R; // 3.60

// Assi sigma (orizzontale) e tau (verticale)
arrow([-0.4, 0], [4.35, 0], ST_AX);
arrow([0, -2.0], [0, 2.15], ST_AX);

// Cerchio di Mohr
circle([xc2, 0], R, ST_CIR);

// Punto P sulla circonferenza ad angolo 2*alpha = 52°
const twoAlpha = 52;
const P = [xc2 + R * Math.cos(rad(twoAlpha)), R * Math.sin(rad(twoAlpha))];

line([xc2, 0], P, ST_RAD);
line(P, [P[0], 0], ST_PROJ);
line([0, P[1]], P, ST_PROJ);
arc(xc2, 0, 0.45, 0, twoAlpha, ST_ARC);

// Marcatori
circle([s2x, 0], 0.05, { fill: "black", stroke: null });
circle([xc2, 0], 0.05, { fill: "black", stroke: null });
circle([s1x, 0], 0.05, { fill: "black", stroke: null });
circle(P, 0.055, { fill: "#8c3824", stroke: null });

// Etichette
label("$sigma$", [4.25, -0.24], { anchor: "center", size: 10.5 });
label("$tau$", [-0.24, 2.05], { anchor: "center", size: 10.5 });
label("$O$", [-0.18, -0.22], { anchor: "center", size: 9.5 });
label("$sigma_2$", [s2x - 0.24, -0.26], { anchor: "center", size: 9.8 });
label("$C$", [xc2, -0.25], { anchor: "center", size: 9.8 });
label("$sigma_1$", [s1x + 0.16, -0.26], { anchor: "center", size: 9.8 });
label("$P(sigma, tau)$", [P[0] + 0.48, P[1] + 0.20], { anchor: "center", size: 9.5, color: "#8c3824" });
label("$r$", [mid([xc2, 0], P, 0.55)[0] - 0.16, mid([xc2, 0], P, 0.55)[1] + 0.14], { anchor: "center", size: 9.5, color: "#8c3824" });
label("$2 alpha$", [xc2 + 0.68, 0.25], { anchor: "center", size: 9.2, color: "#8c3824" });
label("$sigma$", [P[0], -0.24], { anchor: "center", size: 9.2, color: "#475569" });
label("$tau$", [-0.24, P[1]], { anchor: "center", size: 9.2, color: "#475569" });
```)
