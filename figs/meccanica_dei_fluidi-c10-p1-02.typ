// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const BLACK = "#000000";
const FLOW = "#8c3824";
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

// Coordinate principali
const ox = 0.9, oy = 0.7;
const xEnd = ox + 5.1;
const yEnd = oy + 3.1;
const xW0 = 2.6;
const yA = 3.1;
const tick = 0.08;

// Linea ausiliaria orizzontale tratteggiata
line(ox, yA, xW0, yA, { stroke: AUX, width: 0.5, dash: "dashed" });

// Assi cartesiani e tacche
arrow(ox, oy, xEnd, oy, BLACK, 0.9);
arrow(ox, oy, ox, yEnd, BLACK, 0.9);
line(xW0, oy - tick, xW0, oy + tick, { stroke: BLACK, width: 0.9 });
line(ox - tick, yA, ox + tick, yA, { stroke: BLACK, width: 0.9 });

// Riga spettrale e sommità
line(xW0, oy, xW0, yA, { stroke: FLOW, width: 1.2 });
circle(xW0, yA, 0.06, { fill: FLOW, stroke: null });

// Etichette
label("$omega$", xEnd, oy - 0.16, { anchor: "below", size: 9 });
label("$A(omega)$", ox - 0.16, yEnd - 0.05, { anchor: "left", size: 9 });
label("$0$", ox - 0.14, oy - 0.14, { anchor: "below-left", size: 9 });
label("$omega_0$", xW0, oy - tick - 0.12, { anchor: "below", size: 9 });
label("$A$", ox - tick - 0.10, yA, { anchor: "left", size: 9 });
```)
