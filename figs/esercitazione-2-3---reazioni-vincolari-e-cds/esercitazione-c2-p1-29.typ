// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const L = 2.5;
const xA = 0;
const xD = L;
const xB = 2 * L;
const xC = 3 * L;

const yT = 0;
const hT = 0.50;

const hMpos = 0.34;
const hMneg = 1.55;
const gapDiag = 1.00;
const yM = yT - 3 * hT - gapDiag - hMneg;

const xLabelLeft = xA - 1.15;
const nCurve = 40;

// --- Stili ---
const ST_AXIS = { stroke: "#000000", width: 0.9, cap: "butt" };
const ST_FILL = { fill: "#d0e1f9", stroke: null };
const ST_T = { stroke: "#2e6b3e", width: 1.15, join: "round" };
const ST_T_THIN = { stroke: "#2e6b3e", width: 0.75 };
const ST_M = { stroke: "#1f4e8c", width: 1.15, join: "round" };
const ST_M_THIN = { stroke: "#1f4e8c", width: 0.75 };
const ST_BRACE = { stroke: "#000000", width: 0.75 };
const ST_SIGN = { fill: "white", stroke: "#000000", width: 0.6 };

// --- Helper ---
function drawSign(cx, cy, sym) {
  circle(cx, cy, 0.105, ST_SIGN);
  label(sym, [cx, cy], { anchor: "center", size: 7.5, color: "#000000" });
}

// --- Diagramma del taglio T ---
const xZeroT = xA + 0.5 * L;

polygon([[xA, yT], [xA, yT + hT], [xZeroT, yT]], ST_FILL);
polygon([[xZeroT, yT], [xB, yT - 3 * hT], [xB, yT]], ST_FILL);
polygon([[xB, yT], [xB, yT + 3 * hT], [xC, yT + hT], [xC, yT]], ST_FILL);

line(xA, yT, xC, yT, ST_AXIS);

line(xD, yT, xD, yT - hT, ST_T_THIN);
polyline([[xA, yT], [xA, yT + hT], [xB, yT - 3 * hT], [xB, yT + 3 * hT], [xC, yT + hT], [xC, yT]], ST_T);

const xBraceRight = xB - 0.14;
const xBraceMid = xB - 0.26;
const xBraceTip = xB - 0.38;
const rC = 0.12;
const yBTop = yT + 3 * hT;
const yBBot = yT - 3 * hT;
path(ST_BRACE)
  .moveTo(xBraceRight, yBTop)
  .quadTo(xBraceMid, yBTop, xBraceMid, yBTop - rC)
  .lineTo(xBraceMid, yT + rC)
  .quadTo(xBraceMid, yT, xBraceTip, yT)
  .quadTo(xBraceMid, yT, xBraceMid, yT - rC)
  .lineTo(xBraceMid, yBBot + rC)
  .quadTo(xBraceMid, yBBot, xBraceRight, yBBot);

drawSign(xA + 0.14 * L, yT + 0.30 * hT, "$+$");
drawSign(xD + 0.42 * L, yT - 0.90 * hT, "$-$");
drawSign(xB + 0.50 * L, yT + 1.00 * hT, "$+$");

// --- Diagramma del momento flettente Mf ---
const ptsAD = [];
for (let i = 0; i <= nCurve; i++) {
  const t = i / nCurve;
  ptsAD.push([xA + t * L, yM - 4 * hMpos * t * (1 - t)]);
}
const ptsDB = [];
for (let i = 0; i <= nCurve; i++) {
  const t = i / nCurve;
  ptsDB.push([xD + t * L, yM + 0.5 * hMneg * (t + t * t)]);
}
const ptsBC = [];
for (let i = 0; i <= nCurve; i++) {
  const t = i / nCurve;
  ptsBC.push([xC - t * L, yM + 0.5 * hMneg * (t + t * t)]);
}

polygon([...ptsAD, [xD, yM], [xA, yM]], ST_FILL);
polygon([...ptsDB, [xB, yM], [xD, yM]], ST_FILL);
polygon([...ptsBC, [xB, yM], [xC, yM]], ST_FILL);

line(xA, yM, xC, yM, ST_AXIS);

line(xA + 0.5 * L, yM, xA + 0.5 * L, yM - hMpos, ST_M_THIN);
line(xB, yM, xB, yM + hMneg, ST_M_THIN);

polyline(ptsAD, ST_M);
polyline(ptsDB, ST_M);
polyline(ptsBC, ST_M);

drawSign(xA + 0.50 * L, yM - 0.50 * hMpos, "$+$");
drawSign(xD + 0.62 * L, yM + 0.24 * hMneg, "$-$");
drawSign(xC - 0.62 * L, yM + 0.24 * hMneg, "$-$");

// --- Etichette ---
label("$T$", [xLabelLeft, yT], { anchor: "left", size: 8.5, color: "#2e6b3e" });
label("$M_f$", [xLabelLeft, yM], { anchor: "left", size: 8.5, color: "#1f4e8c" });

label("$A$", [xA, yT], { anchor: "below", dy: -0.25, size: 8.5, color: "#000000" });
label("$B$", [xB, yT], { anchor: "below-right", dx: 0.25, dy: -0.25, size: 8.5, color: "#000000" });
label("$C$", [xC, yT], { anchor: "below", dy: -0.25, size: 8.5, color: "#000000" });

label("$q l / 2$", [xA, yT + 0.5 * hT], { anchor: "left", dx: -0.25, size: 8.5, color: "#000000" });
label("$q l / 2$", [xD, yT - 0.45 * hT], { anchor: "right", dx: 0.25, size: 8.5, color: "#000000" });
label("$q l / 2$", [xC, yT + 0.5 * hT], { anchor: "right", dx: 0.25, size: 8.5, color: "#000000" });
label("$3 q l / 2$", [xB, yT + 1.8 * hT], { anchor: "right", dx: 0.25, size: 8.5, color: "#000000" });
label("$3 q l / 2$", [xB, yT - 1.8 * hT], { anchor: "right", dx: 0.25, size: 8.5, color: "#000000" });
label("$3 q l$", [xBraceTip, yT], { anchor: "above-left", dx: -0.25, dy: 0.25, size: 8.5, color: "#000000" });

label("$A$", [xA, yM], { anchor: "below", dy: -0.25, size: 8.5, color: "#000000" });
label("$B$", [xB, yM], { anchor: "below", dy: -0.25, size: 8.5, color: "#000000" });
label("$C$", [xC, yM], { anchor: "below", dy: -0.25, size: 8.5, color: "#000000" });
label("$q l^2 / 8$", [xA + 0.5 * L, yM - hMpos], { anchor: "below", dy: -0.25, size: 8.5, color: "#000000" });
label("$q l^2$", [xB, yM + 0.55 * hMneg], { anchor: "right", dx: 0.25, size: 8.5, color: "#000000" });
```)
