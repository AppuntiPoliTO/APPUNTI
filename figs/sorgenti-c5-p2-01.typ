// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_MAIN = "#000000";
const C_CURR = "#1f4e8c";
const C_VOLT = "#8c3824";
const C_FILL = "#e6e6e6";

const ST_WIRE = { stroke: C_MAIN, width: 1.0 };
const ST_COMP = { stroke: C_MAIN, width: 1.0, fill: "white" };
const ST_BRUSH_ARM = { stroke: C_MAIN, width: 1.0, fill: C_MAIN };
const ST_BRUSH_CIR = { stroke: C_MAIN, width: 1.0, fill: C_FILL };
const ST_TERM = { stroke: C_MAIN, width: 1.0, fill: "white" };
const ST_ARR_I = { stroke: C_CURR, width: 0.9, headSize: 0.14, headAngle: 25 };
const ST_ARR_V = { stroke: C_VOLT, width: 0.9, headSize: 0.14, headAngle: 25 };
const ST_ARR_TR = { stroke: C_MAIN, width: 0.9, headSize: 0.14, headAngle: 25 };

const yBot = 0.0;
const yTop = 3.6;
const yMid = 1.8;

const rTerm = 0.065;
const wR = 0.26;
const hR = 0.68;
const rE = 0.33;
const yE = 0.82;

// Posizioni orizzontali dei tre schemi
const x1L = 0.55;
const x1C = 1.85;
const rArm = 0.80;

const x2L = 4.00;
const x2Brush = 4.78;
const x2R = 5.65;

const x3L = 7.90;
const x3R = 9.25;

// --- Helper componenti ---
function drawTerminal(x, y) {
  circle(x, y, rTerm, ST_TERM);
}

function drawVoltageArrow(x, side) {
  arrow(x, yBot + 0.16, x, yTop - 0.16, ST_ARR_V);
  const dx = side === "left" ? -0.17 : 0.17;
  label("$V_a$", [x, yMid], { anchor: side, dx, size: 9, color: C_VOLT });
}

function drawCurrentArrow(x, y) {
  arrow(x - 0.18, y, x + 0.18, y, ST_ARR_I);
  label("$I_a$", [x, y], { anchor: "above", dy: 0.16, size: 9, color: C_CURR });
}

function drawResistor(x, y, lbl) {
  rect(x - wR / 2, y - hR / 2, wR, hR, ST_COMP);
  label(lbl, [x - wR / 2, y], { anchor: "left", dx: -0.16, size: 9, color: C_MAIN });
}

function drawInductor(x, yTopL, nCoils, hL, lbl) {
  const d = hL / nCoils;
  const r = d / 2;
  for (let i = 0; i < nCoils; i++) {
    const cy = yTopL - (i + 0.5) * d;
    arc(x, cy, r, 90, -90, ST_WIRE);
  }
  label(lbl, [x, yTopL - hL / 2], { anchor: "left", dx: -0.18, size: 9, color: C_MAIN });
}

function drawVoltageSource(x, y, lbl) {
  circle(x, y, rE, ST_COMP);
  line(x, y - rE, x, y + rE, ST_WIRE);
  label("$+$", [x + 0.14, y + rE + 0.03], { anchor: "above-right", size: 8.5, color: C_VOLT });
  label(lbl, [x - rE, y], { anchor: "left", dx: -0.16, size: 9, color: C_VOLT });
}

// --- 1. Simbolo dell'armatura con spazzole ---
const bArmW = 0.42;
const bArmH = 0.13;

polyline([[x1L, yTop], [x1C, yTop], [x1C, yMid + rArm + bArmH]], ST_WIRE);
polyline([[x1L, yBot], [x1C, yBot], [x1C, yMid - rArm - bArmH]], ST_WIRE);

circle(x1C, yMid, rArm, ST_COMP);
rect(x1C - bArmW / 2, yMid + rArm, bArmW, bArmH, ST_BRUSH_ARM);
rect(x1C - bArmW / 2, yMid - rArm - bArmH, bArmW, bArmH, ST_BRUSH_ARM);

drawTerminal(x1L, yTop);
drawTerminal(x1L, yBot);
drawVoltageArrow(x1L, "left");
drawCurrentArrow(1.20, yTop);
label("Armatura", [x1C, yMid], { anchor: "center", size: 8.5, color: C_MAIN });

// --- Freccia di equivalenza ---
arrow(2.88, yMid, 3.52, yMid, { ...ST_ARR_TR, head: "both" });

// --- 2. Circuito equivalente dinamico ---
const yR2 = 2.95;
const yL2Top = 2.36;
const hL2 = 0.88;
const yL2Bot = yL2Top - hL2;
const bCirW = 0.18;
const bCirH = 0.38;

polyline([[x2L, yTop], [x2R, yTop], [x2R, yR2 + hR / 2]], ST_WIRE);
line(x2R, yR2 - hR / 2, x2R, yL2Top, ST_WIRE);
line(x2R, yL2Bot, x2R, yE + rE, ST_WIRE);
polyline([[x2R, yE - rE], [x2R, yBot], [x2L, yBot]], ST_WIRE);

rect(x2Brush - bCirW / 2, yTop - bCirH / 2, bCirW, bCirH, ST_BRUSH_CIR);
rect(x2Brush - bCirW / 2, yBot - bCirH / 2, bCirW, bCirH, ST_BRUSH_CIR);

drawResistor(x2R, yR2, "$R_a$");
drawInductor(x2R, yL2Top, 4, hL2, "$L_a$");
drawVoltageSource(x2R, yE, "$E$");

drawTerminal(x2L, yTop);
drawTerminal(x2L, yBot);
label("$+$", [x2L, yTop], { anchor: "left", dx: -0.17, size: 9, color: C_VOLT });
label("$-$", [x2L, yBot], { anchor: "left", dx: -0.17, size: 9, color: C_VOLT });
drawVoltageArrow(x2L, "right");
drawCurrentArrow(4.36, yTop);

// --- Freccia verso il regime ---
arrow(6.22, yMid, 7.42, yMid, ST_ARR_TR);
label('$I_a = "cost."$', [6.82, yMid], { anchor: "below", dy: -0.18, size: 9, color: C_MAIN });

// --- 3. Circuito equivalente a regime ---
const yR3 = 2.55;

polyline([[x3L, yTop], [x3R, yTop], [x3R, yR3 + hR / 2]], ST_WIRE);
line(x3R, yR3 - hR / 2, x3R, yE + rE, ST_WIRE);
polyline([[x3R, yE - rE], [x3R, yBot], [x3L, yBot]], ST_WIRE);

drawResistor(x3R, yR3, "$R_a$");
drawVoltageSource(x3R, yE, "$E$");

drawTerminal(x3L, yTop);
drawTerminal(x3L, yBot);
label("$+$", [x3L, yTop], { anchor: "left", dx: -0.17, size: 9, color: C_VOLT });
label("$-$", [x3L, yBot], { anchor: "left", dx: -0.17, size: 9, color: C_VOLT });
drawVoltageArrow(x3L, "right");
drawCurrentArrow(8.58, yTop);
```)
