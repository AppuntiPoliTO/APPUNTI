// figura jsdraw (niente @preview/cetz: qui)
#import "_helpers.typ": circuit-draw
#circuit-draw(unit: 1cm, ```js
// --- Ponte (sinistra) ---
const yMid = 1.4;
const yC = 2.6;
const yD = 0.2;

const xA1 = 0.0;
const xC1 = 1.65;
const xB1 = 3.55;
const rTerm = 0.065;
const rNode = 0.055;

const pA1 = [xA1, yMid];
const pC1 = [xC1, yC];
const pD1 = [xC1, yD];
const pB1 = [xB1, yMid];

resistorZBetween(pA1, pC1, 0.88, 0.15);
resistorZBetween(pA1, pD1, 0.88, 0.15);
resistorZBetween(pC1, pD1, 0.95, 0.16);
resistorZBetween(pC1, pB1, 0.92, 0.15);
resistorZBetween(pD1, pB1, 0.92, 0.15);

circle(pA1, rTerm, ST_COMP);
circle(pB1, rTerm, ST_COMP);
circle(pC1, rNode, ST_NODE);
circle(pD1, rNode, ST_NODE);

label("$A$", pA1, { anchor: "left", dx: -0.15, size: 9 });
label("$B$", pB1, { anchor: "right", dx: 0.15, size: 9 });
label("$C$", pC1, { anchor: "above", dy: 0.15, size: 9 });
label("$D$", pD1, { anchor: "below", dy: -0.15, size: 9 });

label("$R_1$", perp(pA1, pC1, 0.30), { anchor: "above-left", size: 8.5 });
label("$R_2$", perp(pA1, pD1, -0.30), { anchor: "below-left", size: 8.5 });
label("$R_3$", [xC1 + 0.22, yMid], { anchor: "right", dx: 0.10, size: 8.5 });
label("$R_4$", perp(pC1, pB1, 0.30), { anchor: "above-right", size: 8.5 });
label("$R_5$", perp(pD1, pB1, -0.30), { anchor: "below-right", size: 8.5 });

// --- Freccia trasformazione Delta -> Y ---
arrow([4.25, yMid], [5.15, yMid], { stroke: COL_NET, width: 1.0, headSize: 0.16 });
label("$Delta arrow.r Y$", [4.70, yMid + 0.18], { anchor: "above", size: 8.5 });

// --- Stella equivalente (destra) ---
const xA2 = 5.75;
const xO2 = 7.15;
const xC2 = 8.15;
const xB2 = 10.05;

const pA2 = [xA2, yMid];
const pO2 = [xO2, yMid];
const pC2 = [xC2, yC];
const pD2 = [xC2, yD];
const pB2 = [xB2, yMid];

resistorZBetween(pA2, pO2, 0.80, 0.15);
resistorZBetween(pO2, pC2, 0.86, 0.15);
resistorZBetween(pO2, pD2, 0.86, 0.15);
resistorZBetween(pC2, pB2, 0.92, 0.15);
resistorZBetween(pD2, pB2, 0.92, 0.15);

circle(pA2, rTerm, ST_COMP);
circle(pB2, rTerm, ST_COMP);
circle(pO2, rNode, ST_NODE);
circle(pC2, rNode, ST_NODE);
circle(pD2, rNode, ST_NODE);

// Correnti I, I_4, I_5
arrow([xA2 + 0.10, yMid + 0.26], [xA2 + 0.56, yMid + 0.26], ST_CURR);
label("$I$", [xA2 + 0.33, yMid + 0.28], { anchor: "above", dy: 0.10, size: 8.5, color: COL_I });

const ptLerp = (a, b, t) => [lerp(a[0], b[0], t), lerp(a[1], b[1], t)];

const pI4a = ptLerp(pC2, pB2, 0.12);
const pI4b = ptLerp(pC2, pB2, 0.34);
arrow(vadd(pI4a, [0.08, 0.14]), vadd(pI4b, [0.08, 0.14]), ST_CURR);
label("$I_4$", mid(vadd(pI4a, [0.16, 0.28]), vadd(pI4b, [0.16, 0.28])), { anchor: "above-right", size: 8.5, color: COL_I });

const pI5a = ptLerp(pD2, pB2, 0.12);
const pI5b = ptLerp(pD2, pB2, 0.34);
arrow(vadd(pI5a, [0.08, -0.14]), vadd(pI5b, [0.08, -0.14]), ST_CURR);
label("$I_5$", mid(vadd(pI5a, [0.16, -0.28]), vadd(pI5b, [0.16, -0.28])), { anchor: "below-right", size: 8.5, color: COL_I });

label("$A$", pA2, { anchor: "left", dx: -0.15, size: 9 });
label("$B$", pB2, { anchor: "right", dx: 0.15, size: 9 });
label("$O$", [xO2, yMid + 0.16], { anchor: "above", dy: 0.08, size: 9 });
label("$C$", pC2, { anchor: "above", dy: 0.15, size: 9 });
label("$D$", pD2, { anchor: "below", dy: -0.15, size: 9 });

label("$R_A$", [(xA2 + xO2) / 2, yMid - 0.22], { anchor: "below", dy: -0.08, size: 8.5 });
label("$R_C$", perp(pO2, pC2, 0.30), { anchor: "above-left", size: 8.5 });
label("$R_D$", perp(pO2, pD2, -0.30), { anchor: "below-left", size: 8.5 });
label("$R_4$", perp(pC2, pB2, -0.28), { anchor: "below-left", size: 8.5 });
label("$R_5$", perp(pD2, pB2, 0.28), { anchor: "above-left", size: 8.5 });
```)