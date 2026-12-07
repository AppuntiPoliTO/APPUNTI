// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const Rp = 15.0;
const Rf = 13.90;
const Ri = 14.32;
const Re = 15.92;
const Ra = 16.05;
const O = [0, -Rp];

const ST_ARC = { stroke: "#222222", width: 0.65 };
const ST_PITCH = { stroke: "#222222", width: 0.65, dash: [4.2, 2.4] };
const ST_TOOTH = { stroke: "black", width: 0.85, join: "round" };
const ST_ARROW = { stroke: "#222222", width: 0.58, headSize: 0.22, headAngle: 16 };

// --- Archi circonferenziali caratteristici ---
arc(O[0], O[1], Ra, 73.0, 101.0, ST_ARC);
arc(O[0], O[1], Re, 75.5, 101.0, ST_ARC);
arc(O[0], O[1], Rp, 80.5, 100.5, ST_PITCH);
arc(O[0], O[1], Ri, 78.5, 98.5, ST_ARC);
arc(O[0], O[1], Rf, 80.5, 100.0, ST_ARC);

// --- Profilo simmetrico del dente ---
function ptAt(r, dAng) {
  return polar(r, 90 - dAng, O);
}

const pTipR = ptAt(Ra, 1.22);
const pReR = ptAt(Re, 1.56);
const pRpR = ptAt(Rp, 2.95);
const pRiR = ptAt(Ri, 3.72);
const pRfR = ptAt(Rf, 5.85);

const pTipL = ptAt(Ra, -1.22);
const pReL = ptAt(Re, -1.56);
const pRpL = ptAt(Rp, -2.95);
const pRiL = ptAt(Ri, -3.72);
const pRfL = ptAt(Rf, -5.85);

// Fianco destro (dal piede alla testa)
const toothR = path(ST_TOOTH);
toothR
  .moveTo(pRfR[0], pRfR[1])
  .curveTo(pRfR[0] - 0.36, pRfR[1] + 0.04, pRiR[0] + 0.06, pRiR[1] - 0.28, pRiR[0], pRiR[1])
  .curveTo(pRiR[0] - 0.06, pRiR[1] + 0.28, pRpR[0] + 0.09, pRpR[1] - 0.30, pRpR[0], pRpR[1])
  .curveTo(pRpR[0] - 0.08, pRpR[1] + 0.32, pReR[0] + 0.14, pReR[1] - 0.28, pReR[0], pReR[1])
  .quadTo(pReR[0] - 0.04, pTipR[1], pTipR[0], pTipR[1]);

// Fianco sinistro (riflesso esatto)
const toothL = path(ST_TOOTH);
toothL
  .moveTo(pRfL[0], pRfL[1])
  .curveTo(pRfL[0] + 0.36, pRfL[1] + 0.04, pRiL[0] - 0.06, pRiL[1] - 0.28, pRiL[0], pRiL[1])
  .curveTo(pRiL[0] + 0.06, pRiL[1] + 0.28, pRpL[0] - 0.09, pRpL[1] - 0.30, pRpL[0], pRpL[1])
  .curveTo(pRpL[0] + 0.08, pRpL[1] + 0.32, pReL[0] - 0.14, pReL[1] - 0.28, pReL[0], pReL[1])
  .quadTo(pReL[0] + 0.04, pTipL[1], pTipL[0], pTipL[1]);

// Cresta di testa
arc(O[0], O[1], Ra, 90 - 1.22, 90 + 1.22, ST_TOOTH);

// --- Frecce radiali dei raggi ---
function radialArrow(r, angDeg, len) {
  const start = polar(r - len, angDeg, O);
  const end = polar(r, angDeg, O);
  arrow(start, end, ST_ARROW);
  return { start, end };
}

const arrR = radialArrow(Rp, 99.5, 1.50);
const arrRf = radialArrow(Rf, 82.5, 1.38);
const arrRi = radialArrow(Ri, 80.0, 1.45);
const arrRe = radialArrow(Re, 77.0, 1.55);
const arrRa = radialArrow(Ra, 74.5, 1.55);

// --- Etichette ---
label("$R = r = D slash 2$", arrR.start, { anchor: "below", dy: -0.10, size: 9.2 });
label("$R_f$", mid(arrRf.start, arrRf.end, 0.24), { anchor: "left", dx: -0.14, size: 9.5 });
label("$R_i$", mid(arrRi.start, arrRi.end, 0.16), { anchor: "right", dx: 0.14, size: 9.5 });
label("$R_e$", mid(arrRe.start, arrRe.end, 0.68), { anchor: "left", dx: -0.14, size: 9.5 });
label("$R_a$", mid(arrRa.start, arrRa.end, 0.18), { anchor: "right", dx: 0.14, size: 9.5 });
```)
