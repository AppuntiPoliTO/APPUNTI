// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
const ST_AX = { stroke: "black", width: 0.75, headSize: 0.14, headAngle: 22 };
const ST_CUBE = { stroke: "black", width: 1.2, fill: "#f8fafc" };
const ST_SIG = { stroke: "#8c3824", width: 1.1, headSize: 0.15, headAngle: 22 };
const ST_TAU = { stroke: "#1f4e8c", width: 1.1, headSize: 0.15, headAngle: 22 };
const ST_CIR = { stroke: "#1f4e8c", width: 1.25, fill: null };
const ST_DIAM = { stroke: "#8c3824", width: 1.05 };
const ST_PROJ = { stroke: "#64748b", width: 0.55, dash: [3, 2.5] };

// --- PANNELLO SINISTRO: Cubetto elementare nel piano (x, y) ---
const cx = -3.45;
const cy = 0.0;
const s = 1.45;
rect(cx - s / 2, cy - s / 2, s, s, ST_CUBE);

// Assi x, y e rotazione positiva alpha attorno a z
arrow([cx, cy], [cx + 1.25, cy], ST_AX);
arrow([cx, cy], [cx, cy + 1.25], ST_AX);
arcArrow(cx + 0.45, cy + 0.45, 0.35, -30, 110, { stroke: "#2e6b3e", width: 0.9, headSize: 0.12, headAngle: 20 });
label("$x$", [cx + 1.18, cy - 0.18], { anchor: "center", size: 9.5 });
label("$y$", [cx - 0.28, cy + 1.22], { anchor: "center", size: 9.5 });
label("$alpha$", [cx + 0.85, cy + 0.88], { anchor: "center", size: 9.2, color: "#2e6b3e" });

// Tensioni normali sigma_xx, sigma_yy
arrow([cx + s / 2, cy], [cx + s / 2 + 0.65, cy], ST_SIG);
arrow([cx - s / 2, cy], [cx - s / 2 - 0.65, cy], ST_SIG);
arrow([cx, cy + s / 2], [cx, cy + s / 2 + 0.65], ST_SIG);
arrow([cx, cy - s / 2], [cx, cy - s / 2 - 0.65], ST_SIG);
label("$sigma_(x x)$", [cx + s / 2 + 0.72, cy + 0.22], { anchor: "center", size: 9.2, color: "#8c3824" });
label("$sigma_(y y)$", [cx + 0.42, cy + s / 2 + 0.56], { anchor: "center", size: 9.2, color: "#8c3824" });

// Tensioni tangenziali tau_xy (faccia x -> verso +y => coppia antioraria = concorde con alpha -> tau < 0)
arrow([cx + s / 2 + 0.14, cy - 0.45], [cx + s / 2 + 0.14, cy + 0.45], ST_TAU);
arrow([cx - s / 2 - 0.14, cy + 0.45], [cx - s / 2 - 0.14, cy - 0.45], ST_TAU);
arrow([cx - 0.45, cy + s / 2 + 0.14], [cx + 0.45, cy + s / 2 + 0.14], ST_TAU);
arrow([cx + 0.45, cy - s / 2 - 0.14], [cx - 0.45, cy - s / 2 - 0.14], ST_TAU);
label("$tau_(x y)$", [cx + s / 2 + 0.52, cy - 0.52], { anchor: "center", size: 9.2, color: "#1f4e8c" });

// --- PANNELLO DESTRO: Cerchio di Mohr (costruzione inversa) ---
const ox = 0.35;
arrow([ox - 0.35, 0], [ox + 4.65, 0], ST_AX);
arrow([ox, -1.75], [ox, 1.85], ST_AX);
label("$sigma$", [ox + 4.58, -0.24], { anchor: "center", size: 9.8 });
label("$tau$", [ox - 0.22, 1.75], { anchor: "center", size: 9.8 });

const sc = ox + 2.35;
const radM = 1.32;
circle([sc, 0], radM, ST_CIR);

const ang = 42; // 2*alpha
const ptX = [sc + radM * Math.cos(rad(-ang)), radM * Math.sin(rad(-ang))];
const ptY = [sc - radM * Math.cos(rad(-ang)), -radM * Math.sin(rad(-ang))];
const sp3 = sc - radM;
const sp2 = sc + radM;

line(ptX, ptY, ST_DIAM);
line(ptX, [ptX[0], 0], ST_PROJ);
line(ptY, [ptY[0], 0], ST_PROJ);
arcArrow(sc, 0, 0.48, -ang, 0, { stroke: "#2e6b3e", width: 0.95, headSize: 0.11, headAngle: 22 });

circle(ptX, 0.05, { fill: "#8c3824", stroke: null });
circle(ptY, 0.05, { fill: "#8c3824", stroke: null });
circle([sc, 0], 0.045, { fill: "black", stroke: null });
circle([sp3, 0], 0.045, { fill: "black", stroke: null });
circle([sp2, 0], 0.045, { fill: "black", stroke: null });

label("$P_x (sigma_(x x), -tau_(x y))$", [ptX[0] + 0.62, ptX[1] - 0.42], { anchor: "center", size: 8.5, color: "#8c3824" });
label("$P_y (sigma_(y y), +tau_(x y))$", [ptY[0] + 0.10, ptY[1] + 0.64], { anchor: "center", size: 8.5, color: "#8c3824" });
label("$sigma_C$", [sc - 0.12, -0.28], { anchor: "center", size: 8.8 });
label("$sigma_(p 3)$", [sp3 - 0.22, -0.26], { anchor: "center", size: 8.8 });
label("$sigma_(p 2)$", [sp2 + 0.26, -0.26], { anchor: "center", size: 8.8 });
label("$2 alpha$", [sc + 0.72, -0.20], { anchor: "center", size: 8.8, color: "#2e6b3e" });
```)
