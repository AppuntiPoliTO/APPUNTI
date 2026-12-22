// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const a = 1.25;
const b = 2.00;
const gap = 2.80;
const L_vert = 1.35;
const L_horiz = 0.85;

const xA = 0.00;
const xF1 = xA + 2 * a;
const xB1 = xF1 + 2 * a;

const xB2 = xB1 + gap;
const xC = xB2 + a;
const xF2 = xC + b;
const xD = xF2 + b;

const COLOR_BEAM = "#000000";
const COLOR_REACT = "#1f4e8c";
const COLOR_FORCE = "#8c3824";

const ST_BEAM = { stroke: COLOR_BEAM, width: 1.2, cap: "butt" };
const ST_REACT = { stroke: COLOR_REACT, width: 0.95, headSize: 0.17, headAngle: 25 };
const ST_FORCE = { stroke: COLOR_FORCE, width: 1.0, headSize: 0.18, headAngle: 25 };

// --- Travi separate in B ---
line([xA, 0], [xB1, 0], ST_BEAM);
line([xB2, 0], [xD, 0], ST_BEAM);

// --- Sottostruttura sinistra: tratto AB ---
arrow([xA, -L_vert], [xA, 0], ST_REACT);
arrow([xF1, L_vert], [xF1, 0], ST_FORCE);
arrow([xB1, -L_vert], [xB1, 0], ST_REACT);
arrow([xB1, 0], [xB1 + L_horiz, 0], ST_REACT);

// --- Sottostruttura destra: tratto BCD ---
arrow([xB2, L_vert], [xB2, 0], ST_REACT);
arrow([xB2, 0], [xB2 - L_horiz, 0], ST_REACT);
arrow([xC, -L_vert], [xC, 0], ST_REACT);
arrow([xC + 0.08, -0.16], [xC + 0.08 + L_horiz, -0.16], ST_REACT);
arrow([xF2, L_vert], [xF2, 0], ST_FORCE);
arrow([xD, -L_vert], [xD, 0], ST_REACT);

// --- Etichette tratto AB ---
label("$A$", [xA, 0], { anchor: "above", dy: 0.14, size: 8.5, color: COLOR_BEAM });
label("$B$", [xB1, 0], { anchor: "above-left", dx: -0.06, dy: 0.14, size: 8.5, color: COLOR_BEAM });
label("$V_A$", [xA, -0.82], { anchor: "right", dx: 0.12, size: 8.5, color: COLOR_REACT });
label("$F$", [xF1, 0.88], { anchor: "right", dx: 0.12, size: 8.5, color: COLOR_FORCE });
label("$V_B$", [xB1, -0.82], { anchor: "left", dx: -0.12, size: 8.5, color: COLOR_REACT });
label("$O_B$", [xB1 + L_horiz / 2, 0], { anchor: "above", dy: 0.12, size: 8.5, color: COLOR_REACT });

// --- Etichette tratto BCD ---
label("$B$", [xB2, 0], { anchor: "above-right", dx: 0.12, dy: 0.12, size: 8.5, color: COLOR_BEAM });
label("$C$", [xC, 0], { anchor: "above", dy: 0.14, size: 8.5, color: COLOR_BEAM });
label("$D$", [xD, 0], { anchor: "above", dy: 0.14, size: 8.5, color: COLOR_BEAM });
label("$V_B$", [xB2, 0.88], { anchor: "right", dx: 0.12, size: 8.5, color: COLOR_REACT });
label("$O_B$", [xB2 - L_horiz / 2, 0], { anchor: "below", dy: -0.12, size: 8.5, color: COLOR_REACT });
label("$V_C$", [xC, -0.82], { anchor: "left", dx: -0.12, size: 8.5, color: COLOR_REACT });
label("$O_C$", [xC + 0.08 + L_horiz / 2, -0.16], { anchor: "below", dy: -0.10, size: 8.5, color: COLOR_REACT });
label("$F$", [xF2, 0.88], { anchor: "right", dx: 0.12, size: 8.5, color: COLOR_FORCE });
label("$V_D$", [xD, -0.82], { anchor: "left", dx: -0.12, size: 8.5, color: COLOR_REACT });
```)
