// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Stili monocromatici ---
const ST_PITCH = { stroke: "black", width: 0.75, dash: [8, 2.5, 1.5, 2.5] };
const ST_CIRCLE = { stroke: "#555555", width: 0.55 };
const ST_RIM = { stroke: "#333333", width: 0.5, dash: [4, 2] };
const ST_AXIS = { stroke: "#444444", width: 0.45, dash: [8, 2.5, 1.5, 2.5] };
const ST_DIM = { stroke: "#222222", width: 0.5, headSize: 0.13, headAngle: 22 };
const ST_ROT = { stroke: "black", width: 0.75, headSize: 0.15, headAngle: 22 };
const ST_DOT = { fill: "black", stroke: null };

// =========================================================
// PANNELLO SINISTRO: Ruote dentate esterne
// =========================================================
const r1E = 0.85;
const r2E = 1.35;
const O1E = [-2.20, 0];
const O2E = [0.00, 0];
const PE = [-1.35, 0]; // O1E + r1E = -1.35 = O2E - r2E

// Anelli di dentatura schematici (sfondo grigio tenue tra piede e testa)
circle(O1E, r1E + 0.14, { fill: "#ececec", stroke: null });
circle(O1E, r1E - 0.16, { fill: "white", stroke: null });
circle(O2E, r2E + 0.14, { fill: "#ececec", stroke: null });
circle(O2E, r2E - 0.16, { fill: "white", stroke: null });

// Circonferenze caratteristiche
circle(O1E, r1E + 0.14, ST_RIM);
circle(O1E, r1E - 0.16, ST_CIRCLE);
circle(O1E, r1E, ST_PITCH);

circle(O2E, r2E + 0.14, ST_RIM);
circle(O2E, r2E - 0.16, ST_CIRCLE);
circle(O2E, r2E, ST_PITCH);

// Linea dei centri e centri
line(O1E[0] - r1E - 0.35, 0, O2E[0] + r2E + 0.35, 0, ST_AXIS);
line(O1E[0], -r1E - 0.35, O1E[0], r1E + 0.35, ST_AXIS);
line(O2E[0], -r2E - 0.35, O2E[0], r2E + 0.35, ST_AXIS);

circle(O1E, 0.055, ST_DOT);
circle(O2E, 0.055, ST_DOT);
circle(PE, 0.055, ST_DOT);

// Raggi primitivi (nel semipiano inferiore per non sovrapporsi alle frecce di rotazione)
const pR1E = polar(r1E, -135, O1E);
arrow(O1E, pR1E, { ...ST_DIM, headSize: 0.12 });
const pR2E = polar(r2E, -45, O2E);
arrow(O2E, pR2E, { ...ST_DIM, headSize: 0.12 });

// Versi di rotazione discordi (in P entrambi verso +y)
arcArrow(O1E[0], O1E[1], 0.48, 55, 165, ST_ROT);   // antiorario
arcArrow(O2E[0], O2E[1], 0.85, 125, 25, ST_ROT);   // orario

// Quota interasse I = r1 + r2
const yDimE = -1.85;
line(O1E[0], -0.15, O1E[0], yDimE - 0.12, ST_CIRCLE);
line(O2E[0], -0.15, O2E[0], yDimE - 0.12, ST_CIRCLE);
arrow([O1E[0] + 0.03, yDimE], [O2E[0] - 0.03, yDimE], { ...ST_DIM, head: "both" });
rect((O1E[0] + O2E[0]) / 2 - 0.72, yDimE - 0.16, 1.44, 0.32, { fill: "white", stroke: null });
label("$I = r_1 + r_2$", [(O1E[0] + O2E[0]) / 2, yDimE], { anchor: "center", size: 8.5 });

// Etichette sinistro
label("*Ruote esterne*", [-0.90, 1.95], { anchor: "center", size: 9.2 });
label("$O_1$", O1E, { anchor: "below-right", dx: 0.06, dy: -0.06, size: 8.5 });
label("$O_2$", O2E, { anchor: "above-right", dx: 0.06, dy: 0.06, size: 8.5 });
label("$P$", PE, { anchor: "above-right", dx: 0.06, dy: 0.08, size: 8.5 });
label("$r_1$", mid(O1E, pR1E, 0.56), { anchor: "below-right", dx: 0.04, dy: -0.02, size: 8.2 });
label("$r_2$", mid(O2E, pR2E, 0.54), { anchor: "below-left", dx: -0.04, dy: -0.02, size: 8.2 });
label("$omega_1$", polar(r1E + 0.34, 128, O1E), { anchor: "above-left", size: 8.5 });
label("$omega_2$", polar(1.02, 72, O2E), { anchor: "above", dy: 0.03, size: 8.5 });
label("$tau < 0$ (versi discordi)", [-0.90, -2.42], { anchor: "center", size: 8.5 });

// =========================================================
// PANNELLO DESTRO: Ruote dentate interne
// =========================================================
const r2I = 1.50;
const r1I = 0.80;
const O2I = [4.65, 0];
const PI = [O2I[0] + r2I, 0]; // 6.15
const O1I = [PI[0] - r1I, 0]; // 5.35

// Corona esterna schematica della ruota interna
circle(O2I, r2I + 0.24, { fill: "#e6e6e6", stroke: "#333333", width: 0.65 });
circle(O2I, r2I - 0.14, { fill: "white", stroke: "#555555", width: 0.55 });
circle(O2I, r2I + 0.14, ST_RIM);
circle(O2I, r2I, ST_PITCH);

// Pignone interno
circle(O1I, r1I + 0.12, { fill: "#ececec", stroke: null });
circle(O1I, r1I - 0.14, { fill: "white", stroke: "#555555", width: 0.5 });
circle(O1I, r1I + 0.12, ST_RIM);
circle(O1I, r1I, ST_PITCH);

// Assi e centri
line(O2I[0] - r2I - 0.38, 0, PI[0] + 0.42, 0, ST_AXIS);
line(O2I[0], -r2I - 0.35, O2I[0], r2I + 0.35, ST_AXIS);
line(O1I[0], -r1I - 0.35, O1I[0], r1I + 0.35, ST_AXIS);

circle(O2I, 0.055, ST_DOT);
circle(O1I, 0.055, ST_DOT);
circle(PI, 0.055, ST_DOT);

// Raggi primitivi
const pR2I = polar(r2I, 138, O2I);
arrow(O2I, pR2I, { ...ST_DIM, headSize: 0.12 });
const pR1I = polar(r1I, -52, O1I);
arrow(O1I, pR1I, { ...ST_DIM, headSize: 0.12 });

// Versi di rotazione concordi (entrambi antiorari)
arcArrow(O2I[0], O2I[1], 1.18, 175, 235, ST_ROT);
arcArrow(O1I[0], O1I[1], 0.44, 15, 115, ST_ROT);

// Quota interasse I = r2 - r1
const yDimI = -1.85;
line(O2I[0], -0.15, O2I[0], yDimI - 0.12, ST_CIRCLE);
line(O1I[0], -0.15, O1I[0], yDimI - 0.12, ST_CIRCLE);
arrow([O2I[0] - 0.42, yDimI], [O2I[0] - 0.02, yDimI], ST_DIM);
arrow([O1I[0] + 0.42, yDimI], [O1I[0] + 0.02, yDimI], ST_DIM);
line([O2I[0], yDimI], [O1I[0], yDimI], ST_CIRCLE);
label("$I = r_2 - r_1$", [O1I[0] + 0.48, yDimI], { anchor: "right", dx: 0.04, size: 8.5 });

// Etichette destro
label("*Ruote interne*", [O2I[0] + 0.25, 1.95], { anchor: "center", size: 9.2 });
label("$O_2$", O2I, { anchor: "below-left", dx: -0.05, dy: -0.06, size: 8.5 });
label("$O_1$", O1I, { anchor: "below-left", dx: -0.05, dy: -0.06, size: 8.5 });
label("$P$", PI, { anchor: "above-right", dx: 0.08, dy: 0.08, size: 8.5 });
label("$r_2$", mid(O2I, pR2I, 0.56), { anchor: "above-right", dx: 0.03, dy: 0.02, size: 8.2 });
label("$r_1$", mid(O1I, pR1I, 0.58), { anchor: "above-right", dx: 0.04, dy: 0.02, size: 8.2 });
label("$omega_2$", polar(1.18, 206, O2I), { anchor: "right", dx: 0.14, size: 8.5 });
label("$omega_1$", polar(0.56, 65, O1I), { anchor: "above-right", size: 8.2 });
label("$tau > 0$ (versi concordi)", [O2I[0] + 0.25, -2.42], { anchor: "center", size: 8.5 });
```)