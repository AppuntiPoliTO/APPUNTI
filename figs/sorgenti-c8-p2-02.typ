// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_CURVE = "#2e6b3e";
const C_GEN = "#1f4e8c";
const C_DASH = "#666666";

const ST_AXIS = { stroke: C_BLACK, width: 0.55, headSize: 0.14, headAngle: 24 };
const ST_DASH = { stroke: C_DASH, width: 0.5, dash: "dashed" };
const ST_CURVE = { stroke: C_CURVE, width: 1.0, samples: 220 };
const ST_DOT = { fill: "white", stroke: C_BLACK, width: 0.9 };

// Sistema di coordinate (1 unità = 1 cm)
const x0 = 2.30;
const y0 = 2.40;
const Sx = 2.90;
const Sy = 1.45;

// Parametri normalizzati della caratteristica (Rs > 0)
const Rs = 0.12;
const Rr = 0.25;
const Xcc = 0.70;
const sMax = Rr / Math.hypot(Rs, Xcc);
const Cnorm = (sMax * Rr) / ((Rs * sMax + Rr) ** 2 + (Xcc * sMax) ** 2);

function torqueNorm(wRatio) {
  const s = 1 - wRatio;
  return ((s * Rr) / ((Rs * s + Rr) ** 2 + (Xcc * s) ** 2)) / Cnorm;
}

const pt = (wRatio, cRatio) => [x0 + wRatio * Sx, y0 + cRatio * Sy];

// Punti notevoli
const wMin = -0.56;
const wMax = 2.32;
const wM = 1 - sMax;
const pAvv = pt(0, torqueNorm(0));
const pM = pt(wM, 1);
const pWs = pt(1, 0);

const xAxisMin = 0.25;
const xAxisMax = 8.95;
const yAxisBot = 0.10;
const yAxisTop = 4.65;
const yGapTop = 5.10;

// --- Livello 1: Assi e linee di costruzione ---
arrow([xAxisMin, y0], [xAxisMax, y0], ST_AXIS);
arrow([x0, yAxisBot], [x0, yAxisTop], ST_AXIS);

line([pWs[0], yAxisBot], [pWs[0], yGapTop], ST_DASH);
line([x0, pM[1]], pM, ST_DASH);

// --- Livello 2: Curva caratteristica coppia-velocità ---
parametric(
  t => pt(t, torqueNorm(t)),
  wMin, wMax, ST_CURVE
);

// --- Livello 3: Punti notevoli ---
for (const p of [pAvv, pM, pWs]) {
  circle(p, 0.055, ST_DOT);
}

// --- Livello 4: Frecce di zona e richiamo ---
arrow([x0 + 0.08, 4.38], [pWs[0] - 0.08, 4.38], {
  stroke: C_CURVE, width: 0.75, head: "both", headSize: 0.13, headAngle: 24
});
arrow([5.55, 4.24], [pM[0] + 0.07, pM[1] + 0.02], {
  stroke: C_BLACK, width: 0.7, headSize: 0.13, headAngle: 24
});
arrow([pWs[0] + 0.06, 0.85], [pWs[0] + 0.88, 0.85], {
  stroke: C_GEN, width: 0.8, headSize: 0.13, headAngle: 24
});

// --- Livello 5: Etichette ---
label("$C_m$", [x0 - 0.12, yAxisTop - 0.02], { anchor: "left", size: 9, color: C_BLACK });
label("$omega_r$", [xAxisMax, y0 + 0.15], { anchor: "above", size: 9, color: C_BLACK });
label("$0$", [x0 + 0.10, y0 - 0.12], { anchor: "below-right", size: 9, color: C_BLACK });
label("$C_max$", [x0 - 0.12, pM[1]], { anchor: "left", size: 9, color: C_BLACK });
label("$M$", [pM[0] - 0.04, pM[1] + 0.13], { anchor: "above", size: 9, color: C_BLACK });
label("$omega_s = omega / p$", [pWs[0] - 0.10, y0 - 0.14], { anchor: "below-left", size: 8.5, color: C_BLACK });

label("Coppia massima", [5.60, 4.26], { anchor: "above-right", size: 9, color: C_BLACK });

const xMotMid = (x0 + pWs[0]) / 2;
label("Funzionamento da motore", [xMotMid, 4.78], { anchor: "above", size: 8.5, color: C_CURVE });
label("(iposincrono)", [xMotMid, 4.48], { anchor: "above", size: 8.5, color: C_CURVE });

const xGenMid = 7.05;
label("Funzionamento da generatore", [xGenMid, 2.25], { anchor: "below", size: 8.5, color: C_GEN });
label("frenatura rigenerativa", [xGenMid, 1.95], { anchor: "below", size: 8.5, color: C_GEN });
label("(ipersincrono)", [xGenMid, 1.65], { anchor: "below", size: 8.5, color: C_GEN });
```)
