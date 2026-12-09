// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili condivisi ---
const COL_AXIS = "#000000";
const COL_RED = "#8c3824";
const COL_BLUE = "#1f4e8c";
const COL_GREEN = "#2e6b3e";
const COL_PURPLE = "#5b3a8c";
const COL_PROJ = "#666666";

const HEAD = 0.13;

const xMin = -0.25;
const xAxisEnd = 7.45;
const xB = 3.0;
const xMaxVal = 6.7;

const yTop0 = 4.55;

// --- Pannello superiore: C(omega) ---
group(() => {
  translate(0, yTop0);

  const yMin = -0.25;
  const yMax = 3.45;
  const cStar = 2.05;
  const cHyp = (w) => (cStar * xB) / w;

  axes(xMin, xAxisEnd, yMin, yMax, {
    xStep: false,
    yStep: false,
    width: 0.5,
    stroke: COL_AXIS,
    headSize: HEAD
  });

  // Famiglia di rette blu (V_a aumenta)
  const mBlue = -3.8;
  for (const xk of [0, 0.75, 1.5, 2.25, xB]) {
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

  // Rette verdi (Phi_u diminuisce)
  const wG1 = 4.25;
  const mG1 = -1.65;
  const yG1 = cHyp(wG1);
  line([wG1 + (2.9 - yG1) / mG1, 2.9], [wG1 + (-0.15 - yG1) / mG1, -0.15], {
    width: 0.5,
    stroke: COL_GREEN,
    dash: "dashed"
  });

  const wG2 = 5.5;
  const mG2 = -0.62;
  const yG2 = cHyp(wG2);
  line([3.65, yG2 + mG2 * (3.65 - wG2)], [7.0, yG2 + mG2 * (7.0 - wG2)], {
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
  line([0, cStar], [xB, cStar], { width: 1.0, stroke: COL_RED });
  plot(cHyp, xB, xMaxVal, { width: 1.0, stroke: COL_RED, samples: 120 });

  // Frecce di variazione parametri
  arrow([0.85, 3.18], [2.15, 3.18], {
    width: 0.65,
    stroke: COL_BLUE,
    headSize: HEAD
  });
  arcArrow(4.55, 1.75, 1.32, -84, -22, {
    width: 0.65,
    stroke: COL_GREEN,
    headSize: HEAD
  });

  // Etichette
  label("$C$", [0, yMax], { anchor: "left", dx: -0.15, size: 9, color: COL_RED });
  label("$C^*$", [0, cStar], {
    anchor: "below-left",
    dx: -0.15,
    dy: -0.02,
    size: 9,
    color: COL_RED
  });
  label("$C^(**)$", [xB, cStar], {
    anchor: "above-right",
    dx: 0.2,
    dy: 0.08,
    size: 9,
    color: COL_RED
  });
  label("$V_a$ aumenta", [1.5, 3.18], {
    anchor: "above",
    dy: 0.1,
    size: 9,
    color: COL_BLUE
  });
  label("$Phi_u$ diminuisce", [5.78, 1.5], {
    anchor: "above",
    dy: 0.12,
    size: 9,
    color: COL_GREEN
  });

  label("$0$", [0, 0], {
    anchor: "below-left",
    dx: -0.14,
    dy: -0.14,
    size: 9,
    color: COL_AXIS
  });
  label("$omega_b$", [xB, 0], { anchor: "below", dy: -0.16, size: 9, color: COL_AXIS });
  label('$omega_"max"$', [xMaxVal, 0], {
    anchor: "below",
    dy: -0.16,
    size: 9,
    color: COL_AXIS
  });
  label("$omega$", [xAxisEnd, 0], {
    anchor: "right",
    dx: 0.15,
    size: 9,
    color: COL_AXIS
  });
});

// --- Pannello inferiore: P, I_a, V_a, Phi_u ---
group(() => {
  const yMin = -0.25;
  const yMax = 3.55;
  const yGuideTop = 3.35;
  const yInt = 3.05;

  const yP = 2.75;
  const yIa = 2.35;
  const yVa = 1.9;
  const yPhi = 1.55;
  const phiCurve = (w) => (yPhi * xB) / w;

  axes(xMin, xAxisEnd, yMin, yMax, {
    xStep: false,
    yStep: false,
    width: 0.5,
    stroke: COL_AXIS,
    headSize: HEAD
  });

  // Linee guida verticali
  line([xB, 0], [xB, yGuideTop], { width: 0.5, stroke: COL_PROJ, dash: "dashed" });
  line([xMaxVal, 0], [xMaxVal, yGuideTop], {
    width: 0.5,
    stroke: COL_PROJ,
    dash: "dashed"
  });

  // Intervalli di funzionamento
  arrow([0, yInt], [xB, yInt], {
    head: "both",
    width: 0.5,
    stroke: COL_AXIS,
    headSize: HEAD
  });
  arrow([xB, yInt], [xMaxVal, yInt], {
    head: "both",
    width: 0.5,
    stroke: COL_AXIS,
    headSize: HEAD
  });

  // Andamenti P, I_a, V_a, Phi_u
  polyline([[0, 0], [xB, yP], [xMaxVal, yP]], { width: 0.9, stroke: COL_RED });
  line([0, yIa], [xMaxVal, yIa], { width: 0.9, stroke: COL_PURPLE });
  polyline([[0, 0], [xB, yVa], [xMaxVal, yVa]], { width: 0.9, stroke: COL_GREEN });
  line([0, yPhi], [xB, yPhi], { width: 0.9, stroke: COL_BLUE });
  plot(phiCurve, xB, xMaxVal, { width: 0.9, stroke: COL_BLUE, samples: 120 });

  // Etichette intervalli
  label("Coppia costante", [xB / 2, yInt], {
    anchor: "above",
    dy: 0.1,
    size: 8.5,
    color: COL_AXIS
  });
  label("Potenza costante", [(xB + xMaxVal) / 2, yInt], {
    anchor: "above",
    dy: 0.1,
    size: 8.5,
    color: COL_AXIS
  });

  // Etichette curve
  label("$P$", [xMaxVal, yP], { anchor: "right", dx: 0.16, size: 9, color: COL_RED });
  label("$I_a$", [0, yIa], { anchor: "left", dx: -0.16, size: 9, color: COL_PURPLE });
  label("$I_a$", [xMaxVal, yIa], { anchor: "right", dx: 0.16, size: 9, color: COL_PURPLE });
  label("$V_a$", [xMaxVal, yVa], { anchor: "right", dx: 0.16, size: 9, color: COL_GREEN });
  label("$V_a$", perp([0, 0], [xB, yVa], -0.22, 0.45), {
    anchor: "below-right",
    size: 9,
    color: COL_GREEN
  });
  label("$Phi_u$", [0, yPhi], { anchor: "left", dx: -0.16, size: 9, color: COL_BLUE });
  label("$Phi_u$", [4.5, phiCurve(4.5)], {
    anchor: "above-right",
    dx: 0.15,
    dy: 0.15,
    size: 9,
    color: COL_BLUE
  });

  // Etichette asse omega
  label("$0$", [0, 0], {
    anchor: "below-left",
    dx: -0.14,
    dy: -0.14,
    size: 9,
    color: COL_AXIS
  });
  label("$omega_b$", [xB, 0], { anchor: "below", dy: -0.16, size: 9, color: COL_AXIS });
  label('$omega_"max"$', [xMaxVal, 0], {
    anchor: "below",
    dy: -0.16,
    size: 9,
    color: COL_AXIS
  });
  label("$omega$", [xAxisEnd, 0], {
    anchor: "right",
    dx: 0.15,
    size: 9,
    color: COL_AXIS
  });
});
```)
