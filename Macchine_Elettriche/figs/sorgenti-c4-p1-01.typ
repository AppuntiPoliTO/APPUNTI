// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const wLimb = 0.90;
const hYoke = 0.90;
const wWin = 1.65;
const hWin = 2.80;

const W = 3 * wLimb + 2 * wWin;
const H = hWin + 2 * hYoke;

const xCoreL = -W / 2;
const xCoreR = W / 2;
const xWinL0 = -wLimb / 2 - wWin;
const xWinL1 = -wLimb / 2;
const xWinR0 = wLimb / 2;
const xWinR1 = wLimb / 2 + wWin;

const yWin0 = hYoke;
const yWin1 = hYoke + hWin;

const gapCore = 0.10;
const wN2 = 0.28;
const gapCoil = 0.12;
const wN1 = 0.20;
const wFrame = gapCore + wN2 + gapCoil;

const marginWinY = 0.20;
const yCoil0 = yWin0 + marginWinY;
const yCoil1 = yWin1 - marginWinY;
const hN1 = yCoil1 - yCoil0;

const padN2Y = 0.18;
const yN2_0 = yCoil0 + padN2Y;
const hN2 = (yCoil1 - padN2Y) - yN2_0;

const xFluxL = xCoreL + wLimb / 2;
const xFluxC = 0;
const xFluxR = xCoreR - wLimb / 2;
const yFluxBot = hYoke / 2;
const yFluxTop = H - hYoke / 2;
const rNode = 0.10;
const nodeGap = 0.18;

// --- Stili e palette ---
const C_BLACK = "#000000";
const C_CORE = "#e6e6e6";
const C_BLUE = "#1f4e8c";
const C_RED = "#8c3824";
const C_FLUX = "#5b3a8c";

const ST_CORE = { stroke: C_BLACK, width: 1.0, fill: C_CORE, fillRule: "evenodd" };
const ST_COIL_BOX = { stroke: C_BLACK, width: 0.65, fill: "white" };
const ST_FLUX_LINE = { stroke: C_FLUX, width: 0.9, dash: [4.5, 1.8, 1.0, 1.8] };
const ST_LEADER = { stroke: C_BLACK, width: 0.55 };
const ARROW_HEAD = { head: "end", headSize: 0.13, headAngle: 24 };

// --- Helper campitura rettangolare ---
function hatchRect(x, y, w, h, step, dir, opts) {
  if (dir >= 0) {
    const cMin = y - (x + w) + step * 0.5;
    const cMax = (y + h) - x;
    for (let c = cMin; c < cMax; c += step) {
      const x1 = Math.max(x, y - c);
      const x2 = Math.min(x + w, y + h - c);
      if (x2 > x1 + 1e-4) {
        line(x1, x1 + c, x2, x2 + c, opts);
      }
    }
  } else {
    const cMin = x + y + step * 0.5;
    const cMax = x + w + y + h;
    for (let c = cMin; c < cMax; c += step) {
      const x1 = Math.max(x, c - (y + h));
      const x2 = Math.min(x + w, c - y);
      if (x2 > x1 + 1e-4) {
        line(x1, c - x1, x2, c - x2, opts);
      }
    }
  }
}

// --- Helper sezione bobine concentriche (N2 interna rossa, N1 esterna blu) ---
function drawCoilSide(xLimbEdge, side) {
  const xFrame = side > 0 ? xLimbEdge : xLimbEdge - wFrame;
  const xN2 = side > 0 ? xLimbEdge + gapCore : xLimbEdge - gapCore - wN2;
  const xN1 = side > 0 ? xLimbEdge + wFrame : xLimbEdge - wFrame - wN1;

  rect(xFrame, yCoil0, wFrame, hN1, ST_COIL_BOX);

  rect(xN2, yN2_0, wN2, hN2, { stroke: C_RED, width: 0.65, fill: "white" });
  hatchRect(xN2, yN2_0, wN2, hN2, 0.16, 1, { stroke: C_RED, width: 0.38 });
  hatchRect(xN2, yN2_0, wN2, hN2, 0.16, -1, { stroke: C_RED, width: 0.38 });
  rect(xN2, yN2_0, wN2, hN2, { stroke: C_RED, width: 0.65, fill: null });

  rect(xN1, yCoil0, wN1, hN1, { stroke: C_BLUE, width: 0.65, fill: "white" });
  hatchRect(xN1, yCoil0, wN1, hN1, 0.14, -1, { stroke: C_BLUE, width: 0.38 });
  rect(xN1, yCoil0, wN1, hN1, { stroke: C_BLUE, width: 0.65, fill: null });
}

// --- Livello 1: Nucleo ferromagnetico planare a tre colonne ---
const corePath = path(ST_CORE);
corePath
  .moveTo(xCoreL, 0).lineTo(xCoreR, 0).lineTo(xCoreR, H).lineTo(xCoreL, H).close()
  .moveTo(xWinL0, yWin0).lineTo(xWinL1, yWin0).lineTo(xWinL1, yWin1).lineTo(xWinL0, yWin1).close()
  .moveTo(xWinR0, yWin0).lineTo(xWinR1, yWin0).lineTo(xWinR1, yWin1).lineTo(xWinR0, yWin1).close();

// --- Livello 2: Avvolgimenti concentrici sulle tre colonne ---
drawCoilSide(xCoreL, -1);
drawCoilSide(xWinL0, 1);
drawCoilSide(xWinL1, -1);
drawCoilSide(xWinR0, 1);
drawCoilSide(xWinR1, -1);
drawCoilSide(xCoreR, 1);

// --- Livello 3: Linee di flusso magnetico e nodi sui gioghi ---
// Flusso colonna sinistra (Phi_R)
polyline(
  [[xFluxC, yFluxBot], [xFluxL, yFluxBot], [xFluxL, yFluxTop], [xFluxC - nodeGap - 0.10, yFluxTop]],
  ST_FLUX_LINE
);
arrow([xFluxC - nodeGap - 0.14, yFluxTop], [xFluxC - nodeGap, yFluxTop], {
  stroke: C_FLUX, width: 0.9, ...ARROW_HEAD
});

// Flusso colonna centrale (Phi_S)
line([xFluxC, yFluxBot], [xFluxC, yFluxTop - nodeGap - 0.10], ST_FLUX_LINE);
arrow([xFluxC, yFluxTop - nodeGap - 0.14], [xFluxC, yFluxTop - nodeGap], {
  stroke: C_FLUX, width: 0.9, ...ARROW_HEAD
});

// Flusso colonna destra (Phi_T)
polyline(
  [[xFluxC, yFluxBot], [xFluxR, yFluxBot], [xFluxR, yFluxTop], [xFluxC + nodeGap + 0.10, yFluxTop]],
  ST_FLUX_LINE
);
arrow([xFluxC + nodeGap + 0.14, yFluxTop], [xFluxC + nodeGap, yFluxTop], {
  stroke: C_FLUX, width: 0.9, ...ARROW_HEAD
});

// Tre freccette di verso visibili a metà delle tre colonne (Phi_R + Phi_S + Phi_T = 0 ai nodi)
const yLimbArr = yWin0 + hWin * 0.50;
arrow([xFluxL, yLimbArr - 0.22], [xFluxL, yLimbArr + 0.22], { stroke: C_FLUX, width: 1.0, ...ARROW_HEAD });
arrow([xFluxC, yLimbArr - 0.22], [xFluxC, yLimbArr + 0.22], { stroke: C_FLUX, width: 1.0, ...ARROW_HEAD });
arrow([xFluxR, yLimbArr - 0.22], [xFluxR, yLimbArr + 0.22], { stroke: C_FLUX, width: 1.0, ...ARROW_HEAD });

// Nodi neri sui gioghi
circle(xFluxC, yFluxTop, rNode, { fill: C_BLACK, stroke: C_BLACK, width: 0.5 });
circle(xFluxC, yFluxBot, rNode, { fill: C_BLACK, stroke: C_BLACK, width: 0.5 });

// --- Livello 4: Linee di richiamo ---
// Giogo superiore e giogo inferiore
arrow([-1.42, H + 0.56], [-1.15, H + 0.06], { ...ST_LEADER, ...ARROW_HEAD });
arrow([-2.40, -0.58], [-2.12, -0.06], { ...ST_LEADER, ...ARROW_HEAD });

// Richiami bobine N2 (rossa) e N1 (blu)
const xN2RightMid = xCoreR + gapCore + wN2 / 2;
const xN1RightOuter = xCoreR + wFrame + wN1;
polyline([[xN2RightMid, yN2_0 + hN2], [3.95, 4.05], [4.45, 4.05]], { stroke: C_RED, width: 0.55 });
polyline([[xN1RightOuter, 2.75], [4.05, 3.25], [4.45, 3.25]], { stroke: C_BLUE, width: 0.55 });

// Richiami flussi Phi_R, Phi_S, Phi_T
const yFluxLbl = -0.82;

polyline([[-1.12, yFluxLbl], [-1.36, yFluxLbl], [-1.88, yFluxBot - 0.09]], ST_LEADER);
arrow([-1.78, yFluxBot - 0.34], [-1.88, yFluxBot - 0.09], { ...ST_LEADER, ...ARROW_HEAD });

polyline([[0.72, yFluxLbl], [0.46, yFluxLbl], [0.05, 1.85]], ST_LEADER);
arrow([0.08, 1.66], [0.05, 1.85], { ...ST_LEADER, ...ARROW_HEAD });

polyline([[2.42, yFluxLbl], [2.16, yFluxLbl], [1.75, yFluxBot - 0.09]], ST_LEADER);
arrow([1.84, yFluxBot - 0.36], [1.75, yFluxBot - 0.09], { ...ST_LEADER, ...ARROW_HEAD });

// --- Livello 5: Etichette ---
label("Giogo superiore", [-1.20, H + 0.48], { anchor: "right", dx: 0.12, size: 9, color: C_BLACK });
label("Giogo", [-2.48, -0.78], { anchor: "center", size: 9, color: C_BLACK });
label("inferiore", [-2.48, -1.12], { anchor: "center", size: 9, color: C_BLACK });

label("$N_2$", [4.45, 4.05], { anchor: "right", dx: 0.14, size: 9, color: C_RED });
label("$N_1$", [4.45, 3.25], { anchor: "right", dx: 0.14, size: 9, color: C_BLUE });

label("$Phi_R$", [-1.12, yFluxLbl], { anchor: "right", dx: 0.12, size: 9, color: C_FLUX });
label("$Phi_S$", [0.72, yFluxLbl], { anchor: "right", dx: 0.12, size: 9, color: C_FLUX });
label("$Phi_T$", [2.42, yFluxLbl], { anchor: "right", dx: 0.12, size: 9, color: C_FLUX });
```)
