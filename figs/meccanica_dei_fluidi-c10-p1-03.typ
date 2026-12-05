// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.1cm, ```js
const BLACK = "#000000";
const FLOW = "#8c3824";
const FORCE = "#2e6b3e";
const AUX = "#666666";

const AH = 0.13;
const AW = 0.045;

function arrowHead(x, y, ang, color) {
  const ca = Math.cos(ang), sa = Math.sin(ang);
  const bx = x - AH * ca, by = y - AH * sa;
  const nx = -sa * AW, ny = ca * AW;
  polygon(
    [[x, y], [bx + nx, by + ny], [bx - nx, by - ny]],
    { fill: color, stroke: null }
  );
}

function arrow(x1, y1, x2, y2, color, width) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const ex = x2 - AH * 0.75 * Math.cos(ang);
  const ey = y2 - AH * 0.75 * Math.sin(ang);
  line(x1, y1, ex, ey, { stroke: color, width });
  arrowHead(x2, y2, ang, color);
}

// Pannello sinistro: segnale temporale turbolento u(t)
const lx0 = 0.7, ly0 = 0.8;
const axW = 4.7, axH = 3.8;
const yMean = 2.7;

arrow(lx0, ly0, lx0 + axW, ly0, BLACK, 0.9);
arrow(lx0, ly0, lx0, ly0 + axH, BLACK, 0.9);

line(lx0, yMean, 5.15, yMean, { stroke: AUX, width: 0.5, dash: "dashed" });

const sigPts = [];
const nSig = 260;
const xSigStart = 0.75, xSigEnd = 5.10;
for (let i = 0; i <= nSig; i++) {
  const s = i / nSig;
  const x = lerp(xSigStart, xSigEnd, s);
  const y = yMean
    + 0.48 * Math.sin(2 * Math.PI * 1.35 * s + 0.4)
    + 0.32 * Math.sin(2 * Math.PI * 3.1 * s + 1.7)
    + 0.24 * Math.sin(2 * Math.PI * 6.7 * s + 0.9)
    + 0.18 * Math.sin(2 * Math.PI * 13.4 * s + 2.5)
    + 0.14 * Math.sin(2 * Math.PI * 22.8 * s + 0.2)
    + 0.10 * Math.sin(2 * Math.PI * 37.5 * s + 1.3);
  sigPts.push([x, y]);
}
polyline(sigPts, { stroke: FLOW, width: 0.9, cap: "round", join: "round" });

label("$t$", lx0 + axW + 0.10, ly0, { anchor: "right", size: 9 });
label("$u(t)$", lx0 - 0.14, ly0 + axH - 0.05, { anchor: "left", size: 9 });
label("$overline(u)$", 5.25, yMean, { anchor: "right", size: 9 });

// Pannello destro: spettro continuo A(omega)
const rx0 = 7.1, ry0 = 0.8;
const xW0 = 8.0, yPeak = 4.0;
const xDiss = 10.7, yDiss = 1.9;
const tick = 0.08;

// Linee guida tratteggiate
line(xW0, ry0, xW0, yPeak, { stroke: AUX, width: 0.5, dash: "dashed" });
line(xDiss, ry0, xDiss, 3.9, { stroke: AUX, width: 0.5, dash: "dashed" });

// Assi e tacca omega_0
arrow(rx0, ry0, rx0 + axW, ry0, BLACK, 0.9);
arrow(rx0, ry0, rx0, ry0 + axH, BLACK, 0.9);
line(xW0, ry0 - tick, xW0, ry0 + tick, { stroke: BLACK, width: 0.9 });

// Curva spettrale continua con troncamento viscoso
const spec = path({ stroke: FLOW, width: 1.0, cap: "round", join: "round" });
spec
  .moveTo(7.25, 0.95)
  .curveTo(7.55, 1.35, 7.72, yPeak, xW0, yPeak)
  .curveTo(8.25, yPeak, 9.30, 2.45, xDiss, yDiss)
  .curveTo(11.00, 1.78, 11.15, 0.90, 11.40, 0.82);

// Freccia della cascata energetica
arrow(8.1, 4.30, 10.6, 4.30, FORCE, 0.9);

// Etichette pannello destro
label("$omega$", rx0 + axW + 0.10, ry0, { anchor: "right", size: 9 });
label("$A(omega)$", rx0 - 0.14, ry0 + axH - 0.05, { anchor: "left", size: 9 });
label("$omega_0$", xW0, ry0 - tick - 0.12, { anchor: "below", size: 9 });
label("grandi scale", xW0, 0.22, { anchor: "below", size: 9 });
label("piccole scale", 10.55, 0.22, { anchor: "below", size: 9 });
label("dissipazione", 10.85, 3.00, { anchor: "right", size: 9 });
label("viscosa", 10.85, 2.66, { anchor: "right", size: 9 });
```)
