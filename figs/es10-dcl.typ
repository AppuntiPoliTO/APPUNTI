// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const l = 2.7;
const h = 2.5;
const gapCenter = 1.45;

const xA = 0;
const xCL = xA + l;
const xPin = xCL + gapCenter;
const xCR = xPin + gapCenter;
const xE = xCR + l;

const A = [xA, 0];
const B = [xA, h];
const CL = [xCL, h];
const Pin = [xPin, h];
const CR = [xCR, h];
const D = [xE, h];
const E = [xE, 0];

const rJoint = 0.075;
const rPin = 0.105;
const gapV = 0.12;
const gapPinV = 0.14;
const vecH = 0.85;
const vecV = 0.85;
const vecF = 1.15;

const C_FRAME = "#000000";
const C_BLUE = "#1f4e8c";
const C_RED = "#8c3824";

const ST_FRAME = { stroke: C_FRAME, width: 1.2, join: "miter", cap: "round" };
const ST_JOINT = { fill: "white", stroke: C_FRAME, width: 0.95 };
const ST_BLUE_VEC = { stroke: C_BLUE, width: 1.0, headSize: 0.16, headAngle: 24 };
const ST_RED_VEC = { stroke: C_RED, width: 1.15, headSize: 0.18, headAngle: 24 };

// --- Semitelai scarichi ---
polyline([A, B, CL], ST_FRAME);
polyline([CR, D, E], ST_FRAME);

circle(A, rJoint, ST_JOINT);
circle(CL, rJoint, ST_JOINT);
circle(CR, rJoint, ST_JOINT);
circle(E, rJoint, ST_JOINT);

// --- Perno centrale C evidenziato ---
circle(Pin, rPin, { fill: "#f7e2dc", stroke: C_RED, width: 1.2 });
circle(Pin, 0.032, { fill: C_RED, stroke: null });

// --- Vettori semitelaio sinistro ---
const pOA1 = [xA + gapV, 0];
const pOA2 = [xA + gapV + vecH, 0];
const pVA1 = [xA, -gapV - vecV];
const pVA2 = [xA, -gapV];
const pOCL1 = [xCL + gapV + vecH, h];
const pOCL2 = [xCL + gapV, h];
const pFL1 = [xCL, h - gapV];
const pFL2 = [xCL, h - gapV - vecV];

arrow(pOA1, pOA2, ST_BLUE_VEC);
arrow(pVA1, pVA2, ST_BLUE_VEC);
arrow(pOCL1, pOCL2, ST_BLUE_VEC);
arrow(pFL1, pFL2, ST_BLUE_VEC);

// --- Vettore sul perno centrale ---
const pF1 = [xPin, h - gapPinV];
const pF2 = [xPin, h - gapPinV - vecF];
arrow(pF1, pF2, ST_RED_VEC);

// --- Vettori semitelaio destro ---
const pOCR1 = [xCR - gapV - vecH, h];
const pOCR2 = [xCR - gapV, h];
const pFR1 = [xCR, h - gapV];
const pFR2 = [xCR, h - gapV - vecV];
const pOE1 = [xE - gapV, 0];
const pOE2 = [xE - gapV - vecH, 0];
const pVE1 = [xE, -gapV - vecV];
const pVE2 = [xE, -gapV];

arrow(pOCR1, pOCR2, ST_BLUE_VEC);
arrow(pFR1, pFR2, ST_BLUE_VEC);
arrow(pOE1, pOE2, ST_BLUE_VEC);
arrow(pVE1, pVE2, ST_BLUE_VEC);

// --- Quote ---
push();
style({ stroke: C_FRAME, width: 0.55 });
dimension(A, B, "$h$", {
  offset: 0.60,
  extension: 0.12,
  gap: 0.06,
  headSize: 0.11,
  labelOpts: { size: 8.5, color: C_FRAME }
});
dimension(B, CL, "$l$", {
  offset: 0.52,
  extension: 0.12,
  gap: 0.06,
  headSize: 0.11,
  labelOpts: { size: 8.5, color: C_FRAME }
});
pop();

// --- Etichette nodi ---
label("$A$", A, { anchor: "above-left", dx: -0.13, dy: 0.08, size: 8.5, color: C_FRAME });
label("$B$", B, { anchor: "below-right", dx: 0.13, dy: -0.12, size: 8.5, color: C_FRAME });
label("$C$", CL, { anchor: "below-left", dx: -0.13, dy: -0.12, size: 8.5, color: C_FRAME });
label("$C$", [xPin, h + rPin], { anchor: "above", dy: 0.08, size: 9, color: C_FRAME });
label("$C$", CR, { anchor: "below-right", dx: 0.13, dy: -0.12, size: 8.5, color: C_FRAME });
label("$D$", D, { anchor: "below-left", dx: -0.13, dy: -0.12, size: 8.5, color: C_FRAME });
label("$E$", E, { anchor: "above-right", dx: 0.13, dy: 0.08, size: 8.5, color: C_FRAME });

// --- Etichette forze ---
label("$O_A$", mid(pOA1, pOA2), { anchor: "above", dy: 0.09, size: 8.5, color: C_BLUE });
label("$V_A$", mid(pVA1, pVA2), { anchor: "left", dx: -0.10, size: 8.5, color: C_BLUE });
label("$O_C$", mid(pOCL1, pOCL2), { anchor: "above", dy: 0.09, size: 8.5, color: C_BLUE });
label("$F/2$", mid(pFL1, pFL2), { anchor: "left", dx: -0.10, size: 8.5, color: C_BLUE });

label("$F$", mid(pF1, pF2), { anchor: "right", dx: 0.10, size: 9, color: C_RED });

label("$O_C$", mid(pOCR1, pOCR2), { anchor: "above", dy: 0.09, size: 8.5, color: C_BLUE });
label("$F/2$", mid(pFR1, pFR2), { anchor: "right", dx: 0.10, size: 8.5, color: C_BLUE });
label("$O_E$", mid(pOE1, pOE2), { anchor: "above", dy: 0.09, size: 8.5, color: C_BLUE });
label("$V_E$", mid(pVE1, pVE2), { anchor: "right", dx: 0.10, size: 8.5, color: C_BLUE });
```)
