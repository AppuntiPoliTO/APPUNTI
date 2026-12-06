// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.2cm, ```js
const BLACK = "#000000";
const FLOW = "#8c3824";
const SEC = "#1f4e8c";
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

function doubleArrow(x1, y1, x2, y2, color, width) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const dx = AH * 0.75 * Math.cos(ang);
  const dy = AH * 0.75 * Math.sin(ang);
  line(x1 + dx, y1 + dy, x2 - dx, y2 - dy, { stroke: color, width });
  arrowHead(x2, y2, ang, color);
  arrowHead(x1, y1, ang + Math.PI, color);
}

// Coordinate principali
const ox = 0.9, oy = 0.7;
const xEnd = ox + 5.4;
const yEnd = oy + 3.5;
const yMean = 2.45;
const yHi = 3.25;
const yLo = 1.65;
const xSigEnd = 5.7;
const xSigma = 5.9;

// Linee ausiliarie: media e fascia +/- sigma_u
line(ox, yMean, 5.96, yMean, { stroke: AUX, width: 0.5, dash: "dashed" });
line(ox, yHi, 5.96, yHi, { stroke: AUX, width: 0.5, dash: "dotted" });
line(ox, yLo, 5.96, yLo, { stroke: AUX, width: 0.5, dash: "dotted" });

// Tre realizzazioni indipendenti u^(1), u^(2), u^(3)
const nPts = 220;
const pts1 = [], pts2 = [], pts3 = [];
for (let i = 0; i <= nPts; i++) {
  const s = i / nPts;
  const x = lerp(ox, xSigEnd, s);
  const y1 = yMean
    + 0.44 * Math.sin(2 * Math.PI * 2.2 * s + 0.3)
    + 0.32 * Math.sin(2 * Math.PI * 4.7 * s + 3.4)
    + 0.22 * Math.sin(2 * Math.PI * 9.3 * s + 0.6)
    + 0.14 * Math.sin(2 * Math.PI * 16.1 * s + 2.1);
  const y2 = yMean
    + 0.42 * Math.sin(2 * Math.PI * 1.85 * s + 5.74)
    + 0.33 * Math.sin(2 * Math.PI * 5.25 * s + 1.6)
    + 0.21 * Math.sin(2 * Math.PI * 10.6 * s + 2.5)
    + 0.15 * Math.sin(2 * Math.PI * 17.8 * s + 1.0);
  const y3 = yMean
    + 0.45 * Math.sin(2 * Math.PI * 2.65 * s + 0.63)
    + 0.30 * Math.sin(2 * Math.PI * 4.15 * s + 3.77)
    + 0.22 * Math.sin(2 * Math.PI * 8.45 * s + 1.9)
    + 0.14 * Math.sin(2 * Math.PI * 14.9 * s + 5.1);
  pts1.push([x, y1]);
  pts2.push([x, y2]);
  pts3.push([x, y3]);
}

polyline(pts3, { stroke: FORCE, width: 0.8, cap: "round", join: "round" });
polyline(pts2, { stroke: SEC, width: 0.8, cap: "round", join: "round" });
polyline(pts1, { stroke: FLOW, width: 0.9, cap: "round", join: "round" });

// Assi cartesiani
arrow(ox, oy, xEnd, oy, BLACK, 0.9);
arrow(ox, oy, ox, yEnd, BLACK, 0.9);

// Quota verticale sigma_u
doubleArrow(xSigma, yMean, xSigma, yHi, BLACK, 0.5);

// Richiami ai tre segnali vicino al bordo destro
const y1End = pts1[nPts][1];
const y2End = pts2[nPts][1];
const y3End = pts3[nPts][1];

line(xSigEnd, y1End, 5.96, 3.55, { stroke: FLOW, width: 0.5 });
line(xSigEnd, y2End, 5.96, 1.98, { stroke: SEC, width: 0.5 });
line(xSigEnd, y3End, 5.96, 1.34, { stroke: FORCE, width: 0.5 });

// Etichette
label("$t$", xEnd, oy - 0.16, { anchor: "below", size: 9 });
label("$u$", ox - 0.16, yEnd - 0.05, { anchor: "left", size: 9 });
label("$overline(u)$", 6.04, yMean, { anchor: "right", size: 9 });
label("$sigma_u$", xSigma + 0.12, (yMean + yHi) / 2, { anchor: "right", size: 9 });
label("$u^((1))$", 6.02, 3.55, { anchor: "right", size: 9, color: FLOW });
label("$u^((2))$", 6.02, 1.98, { anchor: "right", size: 9, color: SEC });
label("$u^((3))$", 6.02, 1.34, { anchor: "right", size: 9, color: FORCE });
```)
