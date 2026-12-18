// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Due pannelli affiancati orizzontalmente: sinistra C(omega), destra P, I_a, V_a, Phi_u
const COL_AXIS = "#000000";
const COL_RED = "#8c3824";
const COL_BLUE = "#1f4e8c";
const COL_GREEN = "#2e6b3e";
const COL_PURPLE = "#5b3a8c";
const COL_PROJ = "#666666";

const HEAD = 0.13;

const xMin = -0.25;
const xAxisEnd = 6.95;
const xB = 2.80;
const xMaxVal = 6.20;
const xPanel2 = 8.45;

// ======================================================
// PANNELLO SINISTRO: Inviluppo di coppia limite C(omega)
// ======================================================
group(() => {
  const yMin = -0.25;
  const yMax = 3.55;
  const cStar = 2.05;
  const cHyp = (w) => (cStar * xB) / w;

  axes(xMin, xAxisEnd, yMin, yMax, {
    xStep: false,
    yStep: false,
    width: 0.55,
    stroke: COL_AXIS,
    headSize: HEAD
  });

  // Famiglia di rette blu (V_a aumenta)
  const mBlue = -3.8;
  for (const xk of [0, 0.70, 1.40, 2.10, xB]) {
    const yTop = 2.95;
    const yBot = -0.15;
    const xTop = xk + (yTop - cStar) / mBlue;
    const xBot = xk + (yBot - cStar) / mBlue;
    line([xTop, yTop], [xBot, yBot], {
      width: 0.5,
      stroke: COL_BLUE,
      dash: "dashed"
    });
  }

  // Rette verdi (Phi_u diminuisce) — leggermente spostate a destra per liberare C**
  const wG1 = 4.25;
  const mG1 = -1.65;
  const yG1 = cHyp(wG1);
  line([wG1 + (2.75 - yG1) / mG1, 2.75], [wG1 + (-0.15 - yG1) / mG1, -0.15], {
    width: 0.5,
    stroke: COL_GREEN,
    dash: "dashed"
  });

  const wG2 = 5.35;
  const mG2 = -0.62;
  const yG2 = cHyp(wG2);
  line([3.65, yG2 + mG2 * (3.65 - wG2)], [6.55, yG2 + mG2 * (6.55 - wG2)], {
    width: 0.5,
    stroke: COL_GREEN,
    dash: "dashed"
  });

  // Linee guida verticali
  line([xB, cStar], [xB, 0], { width: 0.5, stroke: COL_PROJ, dash: "dashed" });
  line([xMaxVal, cHyp(xMaxVal)], [xMaxVal, 0], {
    width: 0.5,
    stroke: COL_PROJ,
    dash: "dashed"
  });

  // Inviluppo di coppia limite C(omega)
  line([0, cStar], [xB, cStar], { width: 1.05, stroke: COL_RED });
  plot(cHyp, xB, xMaxVal, { width: 1.05, stroke: COL_RED, samples: 120 });

  // Frecce di variazione parametri
  arrow([0.75, 3.18], [2.05, 3.18], {
    width: 0.65,
    stroke: COL_BLUE,
    headSize: HEAD
  });
  arcArrow(4.55, 1.70, 1.28, -84, -22, {
    width: 0.65,
    stroke: COL_GREEN,
    headSize: HEAD
  });

  // Etichette
  label("$C$", [0, yMax], { anchor: "left", dx: -0.14, size: 9, color: COL_RED });
  label("$C^*$", [0, cStar], {
    anchor: "below-left",
    dx: -0.14,
    dy: -0.02,
    size: 9,
    color: COL_RED
  });
  label("$C^(**)$", [xB + 0.14, cStar + 0.16], {
    anchor: "above-right",
    size: 9,
    color: COL_RED
  });
  label("$V_a$ aumenta", [1.40, 3.20], {
    anchor: "above",
    dy: 0.08,
    size: 8.5,
    color: COL_BLUE
  });
  label("$Phi_u$ diminuisce", [5.65, 1.52], {
    anchor: "above",
    dy: 0.10,
    size: 8.5,
    color: COL_GREEN
  });

  label("$0$", [0, 0], { anchor: "below-left", dx: -0.12, dy: -0.14, size: 8.5, color: COL_AXIS });
  label("$omega_b$", [xB, 0], { anchor: "below", dy: -0.15, size: 9, color: COL_AXIS });
  label('$omega_"max"$', [xMaxVal, 0], { anchor: "below", dy: -0.15, size: 9, color: COL_AXIS });
  label("$omega$", [xAxisEnd, 0], { anchor: "right", dx: 0.12, size: 9, color: COL_AXIS });
});

// ======================================================
// PANNELLO DESTRO: Andamenti di P, I_a, V_a, Phi_u
// ======================================================
group(() => {
  translate(xPanel2, 0);

  const yMin = -0.25;
  const yMax = 3.55;
  const yGuideTop = 3.35;
  const yInt = 3.05;

  const yP = 2.72;
  const yIa = 2.30;
  const yVa = 1.86;
  const yPhi = 1.50;
  const phiCurve = (w) => (yPhi * xB) / w;

  axes(xMin, xAxisEnd, yMin, yMax, {
    xStep: false,
    yStep: false,
    width: 0.55,
    stroke: COL_AXIS,
    headSize: HEAD
  });

  // Linee guida verticali
  line([xB, 0], [xB, yGuideTop], { width: 0.5, stroke: COL_PROJ, dash: "dashed" });
  line([xMaxVal, 0], [xMaxVal, yGuideTop], { width: 0.5, stroke: COL_PROJ, dash: "dashed" });

  // Intervalli di funzionamento
  arrow([0.04, yInt], [xB - 0.04, yInt], { head: "both", width: 0.55, stroke: COL_AXIS, headSize: HEAD });
  arrow([xB + 0.04, yInt], [xMaxVal - 0.04, yInt], { head: "both", width: 0.55, stroke: COL_AXIS, headSize: HEAD });

  // Andamenti P, I_a, V_a, Phi_u
  polyline([[0, 0], [xB, yP], [xMaxVal, yP]], { width: 0.95, stroke: COL_RED });
  line([0, yIa], [xMaxVal, yIa], { width: 0.95, stroke: COL_PURPLE });
  polyline([[0, 0], [xB, yVa], [xMaxVal, yVa]], { width: 0.95, stroke: COL_GREEN });
  line([0, yPhi], [xB, yPhi], { width: 0.95, stroke: COL_BLUE });
  plot(phiCurve, xB, xMaxVal, { width: 0.95, stroke: COL_BLUE, samples: 120 });

  // Etichette intervalli
  label("Coppia costante", [xB / 2, yInt], { anchor: "above", dy: 0.10, size: 8.5, color: COL_AXIS });
  label("Potenza costante", [(xB + xMaxVal) / 2, yInt], { anchor: "above", dy: 0.10, size: 8.5, color: COL_AXIS });

  // Etichette curve
  label("$P$", [xMaxVal, yP], { anchor: "right", dx: 0.14, size: 9, color: COL_RED });
  label("$I_a$", [0, yIa], { anchor: "left", dx: -0.14, size: 9, color: COL_PURPLE });
  label("$I_a$", [xMaxVal, yIa], { anchor: "right", dx: 0.14, size: 9, color: COL_PURPLE });
  label("$V_a$", [xMaxVal, yVa], { anchor: "right", dx: 0.14, size: 9, color: COL_GREEN });
  label("$V_a$", perp([0, 0], [xB, yVa], -0.22, 0.45), { anchor: "below-right", size: 9, color: COL_GREEN });
  label("$Phi_u$", [0, yPhi], { anchor: "left", dx: -0.14, size: 9, color: COL_BLUE });
  label("$Phi_u$", [4.35, phiCurve(4.35)], { anchor: "above-right", dx: 0.14, dy: 0.14, size: 9, color: COL_BLUE });

  // Etichette asse omega
  label("$0$", [0, 0], { anchor: "below-left", dx: -0.12, dy: -0.14, size: 8.5, color: COL_AXIS });
  label("$omega_b$", [xB, 0], { anchor: "below", dy: -0.15, size: 9, color: COL_AXIS });
  label('$omega_"max"$', [xMaxVal, 0], { anchor: "below", dy: -0.15, size: 9, color: COL_AXIS });
  label("$omega$", [xAxisEnd, 0], { anchor: "right", dx: 0.12, size: 9, color: COL_AXIS });
});
```)
