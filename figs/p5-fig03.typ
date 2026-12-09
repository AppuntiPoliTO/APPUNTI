// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Sezione generica asimmetrica (a T) soggetta a flessione retta M_fz > 0
const ST_WALL  = { stroke: "black", width: 1.35, fill: "#f8fafc", join: "miter" };
const ST_PROJ  = { stroke: "#64748b", width: 0.65, dash: [3, 2.5] };
const ST_DIM   = { stroke: "black", width: 0.65, head: "both", headSize: 0.11, headAngle: 22 };
const ST_EXT   = { stroke: "#475569", width: 0.5 };
const ST_MT    = { stroke: "#8c3824", width: 1.25, headSize: 0.16, headAngle: 22 };

// Sezione a T asimmetrica rispetto all'asse baricentrico z (yG = 0 -> yTop minore, yBot maggiore)
const xC = -1.65;
const bf = 2.60;
const bw = 0.58;
const tf = 0.48;
const yTop = 1.05;      // |y'_max| = 1.05 (zona compressa superiore)
const yBot = -1.95;     // |y''_max| = 1.95 (zona tesa inferiore)
const yFlangeBot = yTop - tf;

polygon([
  [xC - bf / 2, yTop],
  [xC + bf / 2, yTop],
  [xC + bf / 2, yFlangeBot],
  [xC + bw / 2, yFlangeBot],
  [xC + bw / 2, yBot],
  [xC - bw / 2, yBot],
  [xC - bw / 2, yFlangeBot],
  [xC - bf / 2, yFlangeBot],
], ST_WALL);

// Assi centrali principali y (alto) e z (sinistra)
arrow([xC, yBot - 0.35], [xC, yTop + 0.55], { stroke: "black", width: 0.8, headSize: 0.14, headAngle: 22 });
arrow([xC + bf / 2 + 0.35, 0], [xC - bf / 2 - 0.55, 0], { stroke: "black", width: 0.8, headSize: 0.14, headAngle: 22 });
line([xC - bf / 2 - 0.25, 0], [xC + bf / 2 + 0.25, 0], { stroke: "#1f4e8c", width: 1.0, dash: [4, 2] });
circle([xC, 0], 0.055, { fill: "black", stroke: null });

label("$y$", [xC + 0.20, yTop + 0.45], { anchor: "center", size: 9.8 });
label("$z$", [xC - bf / 2 - 0.60, -0.24], { anchor: "center", size: 9.2, color: "#1f4e8c" });
label("$G$", [xC - 0.22, -0.22], { anchor: "center", size: 9.0 });

// Quote y'_max e y''_max sul lato sinistro
const xQ = xC - bf / 2 - 0.32;
line([xC - bf / 2, yTop], [xQ - 0.12, yTop], ST_EXT);
line([xC - bw / 2, 0], [xQ - 0.12, 0], ST_EXT);
line([xC - bw / 2, yBot], [xQ - 0.12, yBot], ST_EXT);
arrow([xQ, 0], [xQ, yTop], ST_DIM);
arrow([xQ, yBot], [xQ, 0], ST_DIM);
label("$|y'_\"max\"|$", [xQ - 0.54, yTop / 2 + 0.08], { anchor: "center", size: 8.8 });
label("$|y''_\"max\"|$", [xQ - 0.56, yBot / 2], { anchor: "center", size: 8.8 });

// Momento flettente M_fz
arcArrow(xC + 1.05, 0, 0.45, -70, 70, ST_MT);
label("$M_(f z)$", [xC + 1.72, 0.45], { anchor: "center", size: 9.5, color: "#8c3824" });

// =========================================================================
// DIAGRAMMA A FARFALLA ASIMMETRICO DI sigma_xx (DESTRA)
// =========================================================================
const x0 = 1.65;
const kSig = 0.72; // scala tensione: x = x0 - kSig * y (compressione a sx per y>0, trazione a dx per y<0)
const xTopSig = x0 - kSig * yTop;
const xBotSig = x0 - kSig * yBot;

// Proiezioni orizzontali
line([xC + bf / 2, yTop], [xTopSig, yTop], ST_PROJ);
line([xC + bf / 2, 0], [x0 + 0.45, 0], ST_PROJ);
line([xC + bw / 2, yBot], [xBotSig, yBot], ST_PROJ);

// Triangolo superiore compresso (rosso mattone / rosa)
polygon([[x0, 0], [x0, yTop], [xTopSig, yTop]], { stroke: "#8c3824", width: 1.05, fill: "#f8d7da", fillOpacity: 0.75 });
// Triangolo inferiore teso (verde tensioni)
polygon([[x0, 0], [x0, yBot], [xBotSig, yBot]], { stroke: "#2e6b3e", width: 1.05, fill: "#e6f4ea", fillOpacity: 0.85 });

// Linea neutra verticale di riferimento e retta inclinata delle sigma
line([x0, yBot - 0.15], [x0, yTop + 0.15], { stroke: "black", width: 1.1 });
line([xTopSig, yTop], [xBotSig, yBot], { stroke: "#2e6b3e", width: 1.1 });

// Frecce rappresentative di compressione (verso sx) e trazione (verso dx)
arrow([xTopSig, yTop], [x0, yTop], { stroke: "#8c3824", width: 1.15, headSize: 0.14, headAngle: 22 });
arrow([x0, yBot], [xBotSig, yBot], { stroke: "#2e6b3e", width: 1.15, headSize: 0.14, headAngle: 22 });

// Segni e valori estremi
circle([x0 - 0.35, yTop - 0.32], 0.13, { stroke: "#8c3824", width: 0.75, fill: "white" });
label("$-$", [x0 - 0.35, yTop - 0.32], { anchor: "center", size: 8.5, color: "#8c3824" });
circle([x0 + 0.56, yBot + 0.46], 0.13, { stroke: "#2e6b3e", width: 0.75, fill: "white" });
label("$+$", [x0 + 0.56, yBot + 0.46], { anchor: "center", size: 8.5, color: "#2e6b3e" });
label("$sigma'_\"max\"$", [xTopSig - 0.42, yTop + 0.24], { anchor: "center", size: 9.5, color: "#8c3824" });
label("$sigma''_\"max\"$", [xBotSig + 0.48, yBot - 0.24], { anchor: "center", size: 9.5, color: "#2e6b3e" });
label("a.n.", [x0 + 0.48, -0.22], { anchor: "center", size: 8.2, color: "#1f4e8c" });
```)