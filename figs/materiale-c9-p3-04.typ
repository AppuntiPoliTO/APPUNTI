// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
const ST_AX = { stroke: "black", width: 0.75, headSize: 0.14, headAngle: 22 };
const ST_BIG = { stroke: "#1f4e8c", width: 1.3, fill: null };
const ST_SUB = { stroke: "#64748b", width: 0.9, fill: null };
const ST_MAX = { stroke: "#8c3824", width: 0.9, dash: [3.5, 2.5] };

// --- Pannello (a) Flesso-torsione (sigma_1 > 0, sigma_2 = 0, sigma_3 < 0) ---
const cx1 = -3.4;
arrow([cx1 - 2.1, 0], [cx1 + 2.4, 0], ST_AX);
arrow([cx1 - 0.35, -1.65], [cx1 - 0.35, 1.75], ST_AX);
label("$sigma$", [cx1 + 2.35, -0.22], { anchor: "center", size: 9.5 });
label("$tau$", [cx1 - 0.58, 1.65], { anchor: "center", size: 9.5 });

const s3a = cx1 - 1.25;
const s2a = cx1 - 0.35;
const s1a = cx1 + 1.55;
const cBigA = (s1a + s3a) / 2;
const rBigA = (s1a - s3a) / 2;

circle([cBigA, 0], rBigA, ST_BIG);
circle([(s2a + s3a) / 2, 0], (s2a - s3a) / 2, ST_SUB);
circle([(s1a + s2a) / 2, 0], (s1a - s2a) / 2, ST_SUB);
line(cBigA, 0, cBigA, rBigA, ST_MAX);

circle([s3a, 0], 0.045, { fill: "black", stroke: null });
circle([s2a, 0], 0.045, { fill: "black", stroke: null });
circle([s1a, 0], 0.045, { fill: "black", stroke: null });

label("$sigma_3$", [s3a - 0.16, -0.24], { anchor: "center", size: 9 });
label("$sigma_2 = 0$", [s2a + 0.48, -0.26], { anchor: "center", size: 8.8 });
label("$sigma_1$", [s1a + 0.18, -0.24], { anchor: "center", size: 9 });
label("$tau_\"max\"$", [cBigA + 0.34, rBigA * 0.55], { anchor: "center", size: 9, color: "#8c3824" });
label("(a) Flesso-torsione", [cx1 + 0.1, -1.95], { anchor: "center", size: 9.2 });

// --- Pannello (b) Stato piano con sigma_1, sigma_2 > 0 concordi (sigma_3 = 0) ---
const cx2 = 2.6;
arrow([cx2 - 0.7, 0], [cx2 + 3.55, 0], ST_AX);
arrow([cx2, -1.65], [cx2, 1.75], ST_AX);
label("$sigma$", [cx2 + 3.48, -0.24], { anchor: "center", size: 9.5 });
label("$tau$", [cx2 - 0.22, 1.65], { anchor: "center", size: 9.5 });

const s3b = cx2; // 0
const s2b = cx2 + 1.05;
const s1b = cx2 + 2.65;
const cBigB = (s1b + s3b) / 2;
const rBigB = (s1b - s3b) / 2;

circle([cBigB, 0], rBigB, ST_BIG);
circle([(s2b + s3b) / 2, 0], (s2b - s3b) / 2, ST_SUB);
circle([(s1b + s2b) / 2, 0], (s1b - s2b) / 2, ST_SUB);
line(cBigB, 0, cBigB, rBigB, ST_MAX);

circle([s3b, 0], 0.045, { fill: "black", stroke: null });
circle([s2b, 0], 0.045, { fill: "black", stroke: null });
circle([s1b, 0], 0.045, { fill: "black", stroke: null });

label("$sigma_3 = 0$", [s3b - 0.52, -0.24], { anchor: "center", size: 8.8 });
label("$sigma_2$", [s2b + 0.22, -0.34], { anchor: "center", size: 9 });
label("$sigma_1$", [s1b + 0.20, -0.24], { anchor: "center", size: 9 });
label("$tau_\"max\"$", [cBigB + 0.34, rBigB * 0.55], { anchor: "center", size: 9, color: "#8c3824" });
label("(b) Stato piano ($sigma_1, sigma_2 > 0$)", [cx2 + 1.25, -1.95], { anchor: "center", size: 9.2 });
```)
