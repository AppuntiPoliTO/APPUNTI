// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const BLACK = "#000000";
const SEC = "#1f4e8c";
const AUX = "#666666";
const FLUID = "#d0e1f9";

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

// Parametri della gaussiana
const ox = 0.8, oy = 0.8;
const xEnd = ox + 5.2;
const yEnd = oy + 3.2;
const mu = 3.2;
const sigma = 0.8;
const yPeak = 3.5;
const H = yPeak - oy;
const tick = 0.08;

function pdfY(x) {
  const z = (x - mu) / sigma;
  return oy + H * Math.exp(-0.5 * z * z);
}

// Striscia di probabilità tra u_0 e u_0 + Delta u
const xU0 = 3.85;
const xU1 = 4.45;
const stripPts = [[xU0, oy]];
const nStrip = 40;
for (let i = 0; i <= nStrip; i++) {
  const x = lerp(xU0, xU1, i / nStrip);
  stripPts.push([x, pdfY(x)]);
}
stripPts.push([xU1, oy]);
polygon(stripPts, { fill: FLUID, stroke: null });
line(xU0, oy, xU0, pdfY(xU0), { stroke: SEC, width: 0.6 });
line(xU1, oy, xU1, pdfY(xU1), { stroke: SEC, width: 0.6 });

// Linea verticale tratteggiata della media
line(mu, oy, mu, yPeak, { stroke: AUX, width: 0.5, dash: "dashed" });

// Curva gaussiana f(u)
const curvePts = [];
const nCurve = 160;
for (let i = 0; i <= nCurve; i++) {
  const x = lerp(1.0, 5.4, i / nCurve);
  curvePts.push([x, pdfY(x)]);
}
polyline(curvePts, { stroke: SEC, width: 1.0, cap: "round", join: "round" });

// Assi cartesiani e tacca della media
arrow(ox, oy, xEnd, oy, BLACK, 0.9);
arrow(ox, oy, ox, yEnd, BLACK, 0.9);
line(mu, oy - tick, mu, oy + tick, { stroke: BLACK, width: 0.9 });

// Quota orizzontale sigma_u
const ySig = 2.45;
doubleArrow(mu, ySig, mu + sigma, ySig, BLACK, 0.5);

// Etichette
label("$u$", xEnd, oy - 0.18, { anchor: "below", size: 9 });
label("$f(u)$", ox - 0.16, yEnd - 0.05, { anchor: "left", size: 9 });
label("$chevron.l u chevron.r$", mu, oy - 0.18, { anchor: "below", size: 9 });
label("$u_0$", xU0, oy - 0.18, { anchor: "below", size: 9 });
label("$u_0 + Delta u$", xU1 - 0.08, oy - 0.18, { anchor: "below-right", size: 9 });
label("$sigma_u$", mu + sigma * 0.48, ySig + 0.08, { anchor: "above", size: 9 });
```)
