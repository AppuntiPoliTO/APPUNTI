// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const xAB = 1.65;
const yB = 1.05;
const b = 2.7;
const yA = yB + b;
const yF2 = yB + b / 3;

const xB2 = 3.65;
const a = 4.0;
const xC = xB2 + a;
const xM = (xB2 + xC) / 2;
const yBeam = (yA + yB) / 2;

const COL_STRUCT = "#000000";
const COL_REACT = "#1f4e8c";
const COL_FORCE = "#8c3824";
const FONT_SIZE = 8.5;

const ST_STRUCT = { width: 1.2, stroke: COL_STRUCT, cap: "butt" };
const ST_HINGE = { width: 0.85, stroke: COL_STRUCT, fill: "white" };
const ST_REACT = { width: 1.0, stroke: COL_REACT, headSize: 0.16 };
const ST_FORCE = { width: 1.0, stroke: COL_FORCE, headSize: 0.16 };

// --- Sottostruttura sinistra: montante AB ---
line(xAB, yB, xAB, yA, ST_STRUCT);
circle(xAB, yB, 0.06, ST_HINGE);

// Reazioni d'incastro in A
arrow(xAB - 0.04, yA, xAB - 0.96, yA, ST_REACT);
arrow(xAB, yA + 0.04, xAB, yA + 0.92, ST_REACT);
arcArrow(xAB, yA, 0.42, 70, -20, { ...ST_REACT, headSize: 0.13 });

// Forza F2 e reazione V_B su AB
arrow(xAB - 0.96, yF2, xAB - 0.04, yF2, ST_FORCE);
arrow(xAB, yB - 0.06, xAB, yB - 0.92, ST_REACT);

// Etichette montante AB
label("$A$", xAB, yA, { anchor: "below-left", dx: -0.12, dy: -0.12, size: FONT_SIZE });
label("$B$", xAB, yB, { anchor: "above-right", dx: 0.12, dy: 0.10, size: FONT_SIZE });
label("$O_A$", xAB - 0.52, yA, { anchor: "above", dy: 0.12, size: FONT_SIZE, color: COL_REACT });
label("$V_A$", xAB, yA + 0.92, { anchor: "above", dy: 0.10, size: FONT_SIZE, color: COL_REACT });
const pMA = polar(0.42, 25, [xAB, yA]);
label("$M_A$", pMA[0], pMA[1], { anchor: "above-right", dx: 0.10, dy: 0.06, size: FONT_SIZE, color: COL_REACT });
label("$F_2$", xAB - 0.52, yF2, { anchor: "above", dy: 0.12, size: FONT_SIZE, color: COL_FORCE });
label("$V_B$", xAB, yB - 0.52, { anchor: "right", dx: 0.12, size: FONT_SIZE, color: COL_REACT });

// --- Sottostruttura destra: traverso BC ---
line(xB2, yBeam, xC, yBeam, ST_STRUCT);
circle(xB2, yBeam, 0.06, ST_HINGE);
circle(xC, yBeam, 0.06, ST_HINGE);

// Forze e reazioni su BC
arrow(xB2, yBeam - 0.92, xB2, yBeam - 0.06, ST_REACT);
arrow(xM, yBeam + 0.94, xM, yBeam + 0.04, ST_FORCE);
arrow(xC, yBeam - 0.92, xC, yBeam - 0.06, ST_REACT);

// Etichette traverso BC
label("$B$", xB2, yBeam, { anchor: "above", dy: 0.14, size: FONT_SIZE });
label("$C$", xC, yBeam, { anchor: "above", dy: 0.14, size: FONT_SIZE });
label("$V_B$", xB2, yBeam - 0.52, { anchor: "right", dx: 0.12, size: FONT_SIZE, color: COL_REACT });
label("$F_1$", xM, yBeam + 0.52, { anchor: "left", dx: -0.12, size: FONT_SIZE, color: COL_FORCE });
label("$V_C$", xC, yBeam - 0.52, { anchor: "left", dx: -0.12, size: FONT_SIZE, color: COL_REACT });
```)
