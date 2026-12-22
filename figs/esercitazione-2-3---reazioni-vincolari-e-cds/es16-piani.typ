// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xA = 0.0;
const xD = 2.0;
const xB = 6.0;
const y1 = 2.4;
const y2 = 0.0;

const xT = -1.45;
const lenT = 0.55;
const FS = 8.5;

const ST_SHAFT = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_AXIS = { stroke: "#000000", width: 0.65 };
const ST_PROJ = { stroke: "#666666", width: 0.45, dash: "dotted" };
const ST_REAC = { stroke: "#1f4e8c", width: 1.0, headSize: 0.15 };
const ST_FORCE = { stroke: "#8c3824", width: 1.0, headSize: 0.15 };
const ST_ARC = { stroke: "#8c3824", width: 0.95, headSize: 0.13 };

// --- Linee di proiezione tra i piani ---
for (const x of [xA, xD, xB]) {
  line([x, y1 - 0.95], [x, y2 + 0.35], ST_PROJ);
}

// --- Piano xy (superiore) ---
const yT1 = y1 + 0.45;
arrow([xT, yT1], [xT + lenT, yT1], { ...ST_AXIS, headSize: 0.11 });
arrow([xT, yT1], [xT, yT1 + lenT], { ...ST_AXIS, headSize: 0.11 });

line([xA, y1], [xB, y1], ST_SHAFT);
for (const x of [xA, xD, xB]) {
  circle([x, y1], 0.045, { fill: "#000000", stroke: null });
}

const pOA0 = [xA - 0.88, y1];
const pOA1 = [xA - 0.07, y1];
arrow(pOA0, pOA1, ST_REAC);

const pVA1_0 = [xA, y1 - 0.85];
const pVA1_1 = [xA, y1 - 0.07];
arrow(pVA1_0, pVA1_1, ST_REAC);

const pVB1_0 = [xB, y1 - 0.85];
const pVB1_1 = [xB, y1 - 0.07];
arrow(pVB1_0, pVB1_1, ST_REAC);

const pFa0 = [xD + 1.15, y1 + 0.12];
const pFa1 = [xD + 0.25, y1 + 0.12];
arrow(pFa0, pFa1, ST_FORCE);

const pFr0 = [xD, y1 - 0.07];
const pFr1 = [xD, y1 - 0.85];
arrow(pFr0, pFr1, ST_FORCE);

arcArrow(xD, y1, 0.34, 45, 215, ST_ARC);

// --- Piano xz (inferiore) ---
const yT2 = y2 + 0.45;
arrow([xT, yT2], [xT + lenT, yT2], { ...ST_AXIS, headSize: 0.11 });
arrow([xT, yT2], [xT, yT2 - lenT], { ...ST_AXIS, headSize: 0.11 });

line([xA, y2], [xB, y2], ST_SHAFT);
for (const x of [xA, xD, xB]) {
  circle([x, y2], 0.045, { fill: "#000000", stroke: null });
}

const pVA2_0 = [xA, y2 - 0.85];
const pVA2_1 = [xA, y2 - 0.07];
arrow(pVA2_0, pVA2_1, ST_REAC);

const pVB2_0 = [xB, y2 - 0.85];
const pVB2_1 = [xB, y2 - 0.07];
arrow(pVB2_0, pVB2_1, ST_REAC);

const pFt0 = [xD, y2 - 0.07];
const pFt1 = [xD, y2 - 0.85];
arrow(pFt0, pFt1, ST_FORCE);

// --- Etichette ---
label("piano $x y$", [xB, y1 + 0.65], { anchor: "left", size: FS });
label("$x$", [xT + lenT, yT1], { anchor: "right", dx: 0.08, size: FS });
label("$y$", [xT, yT1 + lenT], { anchor: "above", dy: 0.08, size: FS });

label("$A$", [xA, y1], { anchor: "above", dy: 0.12, size: FS });
label("$B$", [xB, y1], { anchor: "above", dy: 0.12, size: FS });
label("$D$", [xD, y1], { anchor: "below-right", dx: 0.12, dy: -0.10, size: FS });

label("$O_A$", mid(pOA0, pOA1), { anchor: "above", dy: 0.10, size: FS, color: "#1f4e8c" });
label("$V_(A, x y)$", mid(pVA1_0, pVA1_1), { anchor: "left", dx: -0.12, size: FS, color: "#1f4e8c" });
label("$V_(B, x y)$", mid(pVB1_0, pVB1_1), { anchor: "right", dx: 0.12, size: FS, color: "#1f4e8c" });

label("$F_a$", mid(pFa0, pFa1), { anchor: "above", dy: 0.10, size: FS, color: "#8c3824" });
label("$F_r$", mid(pFr0, pFr1), { anchor: "right", dx: 0.12, size: FS, color: "#8c3824" });
label('$M_("Fa")$', polar(0.34, 125, [xD, y1]), { anchor: "above", dy: 0.10, size: FS, color: "#8c3824" });

label("piano $x z$", [xB, y2 + 0.55], { anchor: "left", size: FS });
label("$x$", [xT + lenT, yT2], { anchor: "right", dx: 0.08, size: FS });
label("$z$", [xT, yT2 - lenT], { anchor: "below", dy: -0.08, size: FS });

label("$A$", [xA, y2], { anchor: "above", dy: 0.12, size: FS });
label("$D$", [xD, y2], { anchor: "above", dy: 0.12, size: FS });
label("$B$", [xB, y2], { anchor: "above", dy: 0.12, size: FS });

label("$V_(A, x z)$", mid(pVA2_0, pVA2_1), { anchor: "left", dx: -0.12, size: FS, color: "#1f4e8c" });
label("$V_(B, x z)$", mid(pVB2_0, pVB2_1), { anchor: "right", dx: 0.12, size: FS, color: "#1f4e8c" });
label("$F_t$", mid(pFt0, pFt1), { anchor: "right", dx: 0.12, size: FS, color: "#8c3824" });
```)
