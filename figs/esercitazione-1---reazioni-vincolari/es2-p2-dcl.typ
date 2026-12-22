// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const a = 1.95;
const b = 2.85;
const c = 2.10;
const L = a + b + c;
const xA = 0;
const x1 = a;
const x2 = a + b;
const xB = L;
const yBeam = 0;

const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_POINT = { fill: "#000000", stroke: "#000000", width: 0.6 };
const ST_DIM = { stroke: "#000000", width: 0.55, headSize: 0.12, gap: 0.08, extension: 0.10, labelOpts: { size: 8.5 } };
const ST_REACTION = { stroke: "#1f4e8c", width: 1.0, headSize: 0.16, headAngle: 25 };
const ST_FORCE = { stroke: "#8c3824", width: 1.0, headSize: 0.16, headAngle: 25 };

// --- Quote inferiori a, c, l ---
dimension([xA, yBeam], [x1, yBeam], "$a$", { ...ST_DIM, offset: -1.55 });
dimension([x2, yBeam], [xB, yBeam], "$c$", { ...ST_DIM, offset: -1.55 });
dimension([xA, yBeam], [xB, yBeam], "$l$", { ...ST_DIM, offset: -2.10 });

// --- Maschere per stacco netto sotto le code di V_A e V_B ---
rect(xA - 0.05, -1.18, 0.10, 1.18, { fill: "white", stroke: null });
rect(xB - 0.05, -1.18, 0.10, 1.18, { fill: "white", stroke: null });

// --- Asta orizzontale e punti A, B ---
line(xA, yBeam, xB, yBeam, ST_BEAM);
circle(xA, yBeam, 0.055, ST_POINT);
circle(xB, yBeam, 0.055, ST_POINT);

// --- Reazioni vincolari ---
arrow([xA, -1.10], [xA, -0.035], ST_REACTION);
arrow([xA + 0.05, 0.16], [xA + 0.92, 0.16], ST_REACTION);
arrow([xB, -1.10], [xB, -0.035], ST_REACTION);

// --- Carichi attivi F1, F2 ---
arrow([x1, 1.20], [x1, 0.03], ST_FORCE);
arrow([x2, 1.20], [x2, 0.03], ST_FORCE);

// --- Etichette ---
label("$A$", [xA, yBeam], { anchor: "left", dx: -0.14, size: 8.5 });
label("$B$", [xB, yBeam], { anchor: "right", dx: 0.14, size: 8.5 });
label("$V_A$", [xA, -0.60], { anchor: "left", dx: -0.14, size: 8.5, color: "#1f4e8c" });
label("$O_A$", [xA + 0.48, 0.18], { anchor: "above", dy: 0.08, size: 8.5, color: "#1f4e8c" });
label("$V_B$", [xB, -0.60], { anchor: "left", dx: -0.14, size: 8.5, color: "#1f4e8c" });
label("$F_1$", [x1, 0.80], { anchor: "left", dx: -0.14, size: 8.5, color: "#8c3824" });
label("$F_2$", [x2, 0.80], { anchor: "left", dx: -0.14, size: 8.5, color: "#8c3824" });
```)
