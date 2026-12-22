// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yTop = 2.60;
const xA = 0;
const xM = 2.40;
const xCut1 = 4.20;
const hQ = 0.65;
const yAxisTop = yTop - 0.92;

const yBot = 0.45;
const xCut2 = 3.00;
const xC = 5.80;
const yAxisBot = yBot - 0.58;

const rMoment = 0.34;
const rSecMoment = 0.28;

const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_TICK = { stroke: "#000000", width: 0.6, cap: "round" };
const ST_AXIS = { stroke: "#000000", width: 0.6, headSize: 0.13, headAngle: 24 };
const ST_REACT = { stroke: "#1f4e8c", width: 1.0, headSize: 0.15, headAngle: 25 };
const ST_LOAD = { stroke: "#8c3824", width: 0.95, cap: "round" };
const ST_SHEAR = { stroke: "#2e6b3e", width: 0.95, headSize: 0.14, headAngle: 25 };
const ST_MOMENT_INT = { stroke: "#1f4e8c", width: 0.95, headSize: 0.14, headAngle: 26 };

// --- Livello 3: Concio superiore (tratto II da A) ---
line(xA, yTop, xCut1, yTop, ST_BEAM);
line(xM, yTop - 0.06, xM, yTop + 0.06, ST_TICK);

// --- Livello 5: Reazione V_A, carico q, azioni interne e ascissa x ---
arrow([xA, yTop - 0.72], [xA, yTop - 0.03], ST_REACT);

line(xM, yTop + hQ, xCut1, yTop + hQ, ST_LOAD);
for (const x of linspace(xM, xCut1, 5)) {
  arrow([x, yTop + hQ], [x, yTop + 0.03], {
    stroke: "#8c3824",
    width: 0.9,
    headSize: 0.13,
    headAngle: 24,
  });
}

arrow([xCut1, yTop], [xCut1, yTop - 0.62], ST_SHEAR);
arcArrow(xCut1 + 0.36, yTop, rSecMoment, -110, 110, ST_MOMENT_INT);

line(xA, yAxisTop - 0.07, xA, yAxisTop + 0.07, ST_TICK);
arrow([xA, yAxisTop], [xCut1, yAxisTop], ST_AXIS);

// --- Livello 3: Concio inferiore (sbalzo CB da C) ---
line(xCut2, yBot, xC, yBot, ST_BEAM);

// --- Livello 5: Coppia M, azioni interne e ascissa x' ---
arcArrow(xC, yBot, rMoment, -50, 115, {
  stroke: "#8c3824",
  width: 1.0,
  headSize: 0.15,
  headAngle: 26,
});

arrow([xCut2, yBot], [xCut2, yBot + 0.62], ST_SHEAR);
arcArrow(xCut2 - 0.36, yBot, rSecMoment, 290, 70, ST_MOMENT_INT);

line(xC, yAxisBot - 0.07, xC, yAxisBot + 0.07, ST_TICK);
arrow([xC, yAxisBot], [xCut2, yAxisBot], ST_AXIS);

// --- Livello 6: Etichette ---
label("$A$", [xA, yTop], { anchor: "above", dy: 0.12, size: 8.5 });
label("$V_A$", [xA, yTop - 0.38], { anchor: "left", dx: -0.12, size: 8.5, color: "#1f4e8c" });
label("$q$", [0.5 * (xM + xCut1), yTop + hQ], { anchor: "above", dy: 0.10, size: 8.5 });
label("$T$", [xCut1, yTop - 0.42], { anchor: "left", dx: -0.12, size: 8.5, color: "#2e6b3e" });
label("$M_f$", [xCut1 + 0.36 + rSecMoment, yTop], { anchor: "right", dx: 0.12, size: 8.5, color: "#1f4e8c" });
label("$x$", mid([xA, yAxisTop], [xCut1, yAxisTop]), { anchor: "above", dy: 0.08, size: 8.5 });

label("$C$", [xC, yBot], { anchor: "below-left", dx: -0.10, dy: -0.12, size: 8.5 });
label("$M$", polar(rMoment + 0.06, 36, [xC, yBot]), { anchor: "above-right", dx: 0.05, dy: 0.04, size: 8.5 });
label("$T$", [xCut2, yBot + 0.42], { anchor: "right", dx: 0.12, size: 8.5, color: "#2e6b3e" });
label("$M_f$", [xCut2 - 0.36 - rSecMoment, yBot], { anchor: "left", dx: -0.12, size: 8.5, color: "#1f4e8c" });
label("$x'$", mid([xC, yAxisBot], [xCut2, yAxisBot]), { anchor: "below", dy: -0.10, size: 8.5 });
```)
