// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const L = 7.1;
const a = 4.5;
const b = 1.5;
const xA = 0;
const xB = a;
const xF = a + b;
const xEnd = L;
const yBeam = 0;

const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_POINT = { fill: "#000000", stroke: "#000000", width: 0.6 };
const ST_DIM = { stroke: "#000000", width: 0.55, headSize: 0.12, gap: 0.08, extension: 0.10, labelOpts: { size: 8.5 } };
const ST_REACTION = { stroke: "#1f4e8c", width: 1.0, headSize: 0.16, headAngle: 25 };
const ST_FORCE = { stroke: "#8c3824", width: 1.0, headSize: 0.16, headAngle: 25 };
const ST_AXIS = { stroke: "#333333", width: 0.6, headSize: 0.11, headAngle: 25 };

// --- Sistema di assi x, y in alto a sinistra ---
const axX = 0.0;
const axY = 1.35;
const axLen = 0.65;
arrow([axX, axY], [axX + axLen, axY], ST_AXIS);
arrow([axX, axY], [axX, axY + axLen], ST_AXIS);
label("$x$", [axX + axLen, axY], { anchor: "right", dx: 0.08, size: 8.5 });
label("$y$", [axX, axY + axLen], { anchor: "above", dy: 0.08, size: 8.5 });

// --- Quote a, b ---
dimension([xA, yBeam], [xB, yBeam], "$a$", { ...ST_DIM, offset: 0.75 });
dimension([xB, yBeam], [xF, yBeam], "$b$", { ...ST_DIM, offset: 0.75 });

// --- Asta orizzontale e punti A, B ---
line(xA, yBeam, xEnd, yBeam, ST_BEAM);
circle(xA, yBeam, 0.055, ST_POINT);
circle(xB, yBeam, 0.055, ST_POINT);

// --- Reazioni vincolari ---
arrow([xA, -1.20], [xA, -0.035], ST_REACTION);
arrow([xB, -1.20], [xB, -0.035], ST_REACTION);
arrow([xB + 0.05, 0.16], [xB + 0.92, 0.16], ST_REACTION);

// --- Carico attivo F ---
arrow([xF, -1.20], [xF, -0.035], ST_FORCE);

// --- Etichette ---
label("$A$", [xA, yBeam], { anchor: "left", dx: -0.14, size: 8.5 });
label("$B$", [xB, yBeam], { anchor: "above-left", dx: -0.09, dy: 0.10, size: 8.5 });
label("$V_A$", [xA, -0.65], { anchor: "left", dx: -0.14, size: 8.5, color: "#1f4e8c" });
label("$V_B$", [xB, -0.65], { anchor: "left", dx: -0.14, size: 8.5, color: "#1f4e8c" });
label("$O_B$", [xB + 0.48, 0.18], { anchor: "above", dy: 0.08, size: 8.5, color: "#1f4e8c" });
label("$F$", [xF, -0.65], { anchor: "left", dx: -0.14, size: 8.5, color: "#8c3824" });
```)
