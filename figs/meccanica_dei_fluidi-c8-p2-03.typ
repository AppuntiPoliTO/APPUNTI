// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Palette
const COL_AXIS = "#000000";
const COL_REAL = "#8c3824";
const COL_POT = "#1f4e8c";
const COL_GRAD = "#2e6b3e";
const COL_AUX = "#666666";

// Punta di freccia unica, piena e piccola
const ARR_LEN = 0.13;
const ARR_HW = 0.048;

function arrowHead(x, y, angRad, color) {
  const bx = x - ARR_LEN * Math.cos(angRad);
  const by = y - ARR_LEN * Math.sin(angRad);
  const nx = -Math.sin(angRad) * ARR_HW;
  const ny = Math.cos(angRad) * ARR_HW;
  polygon(
    [
      [x, y],
      [bx + nx, by + ny],
      [bx - nx, by - ny],
    ],
    { fill: color, stroke: null }
  );
}

function arrowLine(x1, y1, x2, y2, opts) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const ex = x2 - (ARR_LEN * 0.75) * Math.cos(ang);
  const ey = y2 - (ARR_LEN * 0.75) * Math.sin(ang);
  line(x1, y1, ex, ey, opts);
  arrowHead(x2, y2, ang, opts.stroke || COL_AXIS);
}

function doubleArrowLine(x1, y1, x2, y2, opts) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const dx = (ARR_LEN * 0.75) * Math.cos(ang);
  const dy = (ARR_LEN * 0.75) * Math.sin(ang);
  line(x1 + dx, y1 + dy, x2 - dx, y2 - dy, opts);
  arrowHead(x2, y2, ang, opts.stroke || COL_AXIS);
  arrowHead(x1, y1, ang + Math.PI, opts.stroke || COL_AXIS);
}

// Coordinate chiave
const ox = 1.1;
const oy = 0.8;
const xHalfPi = 3.9;
const xSep = 4.6;
const xPi = 6.7;
const pMaxY = 3.8;
const pMinPotY = 1.2;
const pSepY = 1.65;

// Assi ortogonali
arrowLine(ox, oy, 6.9, oy, { stroke: COL_AXIS, width: 0.9 });
arrowLine(ox, oy, ox, 4.4, { stroke: COL_AXIS, width: 0.9 });

// Tacche asse theta
for (const tx of [ox, xHalfPi, xSep, xPi]) {
  line(tx, oy - 0.06, tx, oy + 0.06, { stroke: COL_AXIS, width: 0.7 });
}

// Linea verticale tratteggiata a theta_s
line(xSep, oy, xSep, 3.85, { stroke: COL_AUX, width: 0.5, dash: "dashed" });

// Curva pressione a potenziale (tratteggiata)
function pPot(x) {
  const th = (Math.PI * (x - ox)) / (xPi - ox);
  return 0.5 * (pMaxY + pMinPotY) + 0.5 * (pMaxY - pMinPotY) * Math.cos(2 * th);
}

const potPts = [];
for (const x of linspace(ox, xPi, 120)) {
  potPts.push([x, pPot(x)]);
}
polyline(potPts, { stroke: COL_POT, width: 0.9, dash: "dashed" });

// Curva pressione reale (continua)
const potAtSep = pPot(xSep);
const dSep = pSepY - potAtSep;
const realPts = [];
for (const x of linspace(ox, xSep, 80)) {
  const s = (x - ox) / (xSep - ox);
  const offset = dSep * (3 * s * s - 2 * s * s * s) + 0.18 * s * s * (1 - s);
  realPts.push([x, pPot(x) + offset]);
}
realPts.push([xPi, pSepY]);
polyline(realPts, { stroke: COL_REAL, width: 1 });

// Pallino pieno al punto di distacco (4.6, 1.65)
circle(xSep, pSepY, 0.055, { fill: COL_REAL, stroke: null });

// Doppia freccia verticale verde per Delta p
doubleArrowLine(xPi, pSepY, xPi, pMaxY, { stroke: COL_GRAD, width: 0.9 });

// Etichette
label("$p$", 0.85, 4.3, { anchor: "left", size: 9, color: COL_AXIS });
label("$theta$", 7.02, 0.64, { anchor: "below-right", size: 9, color: COL_AXIS });
label("$0$", ox, 0.64, { anchor: "below", size: 9, color: COL_AXIS });
label("$pi / 2$", xHalfPi, 0.64, { anchor: "below", size: 9, color: COL_AXIS });
label("$theta_s$", xSep, 0.64, { anchor: "below", size: 9, color: COL_AXIS });
label("$pi$", xPi, 0.64, { anchor: "below", size: 9, color: COL_AXIS });
label("potenziale", 4.75, 3.65, { anchor: "right", size: 9, color: COL_POT });
label("reale", 5.6, 1.9, { anchor: "center", size: 9, color: COL_REAL });
label("$Delta p$", 7.0, 2.7, { anchor: "center", size: 9, color: COL_GRAD });
```)
