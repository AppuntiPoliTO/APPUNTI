// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_CURR = "#1f4e8c";
const C_VOLT = "#8c3824";
const C_DASH = "#666666";

const Y_TOP = 2.60;
const Y_BOT = 0.00;
const Y_SPLIT_TOP = 2.08;
const Y_SPLIT_BOT = 0.34;
const Y_SHUNT_MID = 1.04;

const X_TERM = 0.00;
const X_RS = 1.15;
const X_XS = 2.25;
const X_NODE = 3.15;
const X_FE = 2.55;
const X_M = 3.75;
const X_ES = 4.20;
const X_AIR = 4.98;
const X_XR = 5.70;
const X_RR = 6.82;
const X_RIGHT = 7.65;

const R_W = 0.76;
const R_H = 0.28;
const L_RAD_H = 0.10;
const L_RAD_V = 0.095;

// --- Helper componenti ---
function drawHResistor(cx, cy) {
  rect(cx - R_W / 2, cy - R_H / 2, R_W, R_H, {
    fill: "white",
    stroke: C_BLACK,
    width: 1.0
  });
}

function drawVResistor(cx, cy) {
  rect(cx - R_H / 2, cy - R_W / 2, R_H, R_W, {
    fill: "white",
    stroke: C_BLACK,
    width: 1.0
  });
}

function drawHInductor(cx, cy, r, nLoops) {
  const xStart = cx - nLoops * r;
  for (let i = 0; i < nLoops; i++) {
    arc(xStart + (2 * i + 1) * r, cy, r, 180, 0, {
      stroke: C_BLACK,
      width: 1.0
    });
  }
}

function drawVInductor(cx, cy, r, nLoops) {
  const yStart = cy - nLoops * r;
  for (let i = 0; i < nLoops; i++) {
    arc(cx, yStart + (2 * i + 1) * r, r, 90, -90, {
      stroke: C_BLACK,
      width: 1.0
    });
  }
}

// --- Livello 1: linea traferro ---
line([X_AIR, -0.25], [X_AIR, 3.05], {
  stroke: C_DASH,
  width: 0.7,
  dash: "dashed"
});

// --- Livello 2: conduttori orizzontali e verticali ---
const stWire = { stroke: C_BLACK, width: 1.0 };

// Ramo superiore sinistro e destro (interrotti in corrispondenza delle induttanze)
line([X_TERM, Y_TOP], [X_XS - 4 * L_RAD_H, Y_TOP], stWire);
line([X_XS + 4 * L_RAD_H, Y_TOP], [X_XR - 4 * L_RAD_H, Y_TOP], stWire);
line([X_XR + 4 * L_RAD_H, Y_TOP], [X_RIGHT, Y_TOP], stWire);

// Ramo inferiore e montante destro
line([X_TERM, Y_BOT], [X_RIGHT, Y_BOT], stWire);
line([X_RIGHT, Y_BOT], [X_RIGHT, Y_TOP], stWire);

// Ramo trasversale
line([X_NODE, Y_TOP], [X_NODE, Y_SPLIT_TOP], stWire);
line([X_NODE, Y_SPLIT_BOT], [X_NODE, Y_BOT], stWire);
line([X_FE, Y_SPLIT_TOP], [X_M, Y_SPLIT_TOP], stWire);
line([X_FE, Y_SPLIT_BOT], [X_M, Y_SPLIT_BOT], stWire);

line([X_FE, Y_SPLIT_BOT], [X_FE, Y_SPLIT_TOP], stWire);
line([X_M, Y_SPLIT_TOP], [X_M, Y_SHUNT_MID + 4 * L_RAD_V], stWire);
line([X_M, Y_SHUNT_MID - 4 * L_RAD_V], [X_M, Y_SPLIT_BOT], stWire);

// --- Livello 3: componenti ---
drawHResistor(X_RS, Y_TOP);
drawHInductor(X_XS, Y_TOP, L_RAD_H, 4);
drawVResistor(X_FE, Y_SHUNT_MID);
drawVInductor(X_M, Y_SHUNT_MID, L_RAD_V, 4);
drawHInductor(X_XR, Y_TOP, L_RAD_H, 4);
drawHResistor(X_RR, Y_TOP);
drawVResistor(X_RIGHT, 1.30);

// Nodi e morsetti
for (const pt of [
  [X_NODE, Y_TOP],
  [X_NODE, Y_SPLIT_TOP],
  [X_NODE, Y_SPLIT_BOT],
  [X_NODE, Y_BOT]
]) {
  circle(pt, 0.055, { fill: C_BLACK, stroke: null });
}
for (const pt of [
  [X_TERM, Y_TOP],
  [X_TERM, Y_BOT]
]) {
  circle(pt, 0.065, { fill: "white", stroke: C_BLACK, width: 1.0 });
}

// --- Livello 4: frecce di corrente e tensione ---
const arrCurr = { stroke: C_CURR, width: 0.9, headSize: 0.14, headAngle: 24 };
const arrVolt = { stroke: C_VOLT, width: 0.9, headSize: 0.14, headAngle: 24 };

arrow([0.20, Y_TOP], [0.55, Y_TOP], arrCurr);
arrow([X_NODE, 2.48], [X_NODE, 2.22], arrCurr);
arrow([X_FE, 1.98], [X_FE, 1.66], arrCurr);
arrow([X_M, 1.98], [X_M, 1.66], arrCurr);
arrow([3.70, Y_TOP], [4.10, Y_TOP], arrCurr);

arrow([X_TERM, 0.22], [X_TERM, 2.38], arrVolt);
arrow([X_ES, 0.25], [X_ES, 2.35], arrVolt);

// --- Livello 5: etichette ---
label("$V_s$", [X_TERM + 0.16, 1.30], { anchor: "right", size: 9, color: C_VOLT });
label("$E_s$", [X_ES + 0.15, 1.30], { anchor: "right", size: 9, color: C_VOLT });

label("$I_s$", [0.38, Y_TOP + 0.16], { anchor: "above", size: 9, color: C_CURR });
label("$I_0$", [X_NODE + 0.15, 2.35], { anchor: "right", size: 9, color: C_CURR });
label('$I_("fe")$', [X_FE - 0.15, 1.82], { anchor: "left", size: 9, color: C_CURR });
label("$I_m$", [X_M - 0.15, 1.82], { anchor: "left", size: 9, color: C_CURR });
label("$I'_r$", [3.90, Y_TOP + 0.16], { anchor: "above", size: 9, color: C_CURR });

label("$R_s$", [X_RS, Y_TOP + 0.24], { anchor: "above", size: 9, color: C_BLACK });
label("$X_s$", [X_XS, Y_TOP + 0.24], { anchor: "above", size: 9, color: C_BLACK });
label('$R_("fe")$', [X_FE - 0.24, Y_SHUNT_MID], { anchor: "left", size: 9, color: C_BLACK });
label("$X_m$", [X_M - 0.16, Y_SHUNT_MID], { anchor: "left", size: 9, color: C_BLACK });

label("traferro", [X_AIR, 3.16], { anchor: "above", size: 9, color: C_BLACK });

label("$X'_r$", [X_XR, Y_TOP + 0.24], { anchor: "above", size: 9, color: C_BLACK });
label("$R'_r$", [X_RR, Y_TOP + 0.24], { anchor: "above", size: 9, color: C_BLACK });
label("$R'_r (1 - s) / s$", [X_RIGHT + 0.25, 1.30], { anchor: "right", size: 9, color: C_BLACK });
```)
