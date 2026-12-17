// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Parametri geometrici della galleria e del cilindro
const L = 12.0;
const H = 4.0;
const cx = 6.0;
const cy = 2.0;
const D = 2.4;
const R = D / 2;

const colorVel = "#8c3824";
const colorStream = "#1f4e8c";
const colorAux = "#666666";
const colorCyl = "#e6e6e6";

// Funzione di aiuto per disegnare una punta di freccia piena
function arrowHead(x, y, angleDeg, len, halfW, color) {
  const a = rad(angleDeg);
  const ca = Math.cos(a);
  const sa = Math.sin(a);
  const bx = x - len * ca;
  const by = y - len * sa;
  const px = -halfW * sa;
  const py = halfW * ca;
  polygon(
    [
      [x, y],
      [bx + px, by + py],
      [bx - px, by - py],
    ],
    { fill: color, stroke: null }
  );
}

// Funzione di aiuto per disegnare un segmento con freccia in punta
function arrow(x1, y1, x2, y2, opts) {
  const col = opts.color || "black";
  const w = opts.width || 0.8;
  const headLen = opts.headLen || 0.22;
  const headHalfW = opts.headHalfW || 0.08;
  const dx = x2 - x1;
  const dy = y2 - y1;
  const dist = Math.hypot(dx, dy);
  const angle = Math.atan2(dy, dx) * (180 / Math.PI);
  const ux = dx / dist;
  const uy = dy / dist;
  line(x1, y1, x2 - ux * headLen * 0.8, y2 - uy * headLen * 0.8, {
    stroke: col,
    width: w,
    cap: "butt",
  });
  arrowHead(x2, y2, angle, headLen, headHalfW, col);
}

// Tratteggio esterno delle pareti solide (superiore e inferiore)
const hatchH = 0.35;
const hatchStep = 0.28;
style({ stroke: "#333333", width: 0.45 });
for (let s = -hatchH; s <= L + hatchH; s += hatchStep) {
  // Parete superiore: da (x, H) verso (x + hatchH, H + hatchH)
  const x1Top = Math.max(0, s);
  const x2Top = Math.min(L, s + hatchH);
  if (x2Top > x1Top) {
    line(x1Top, H + (x1Top - s), x2Top, H + (x2Top - s));
  }
  // Parete inferiore: da (x, 0) verso (x - hatchH, -hatchH)
  const x1Bot = Math.max(0, s - hatchH);
  const x2Bot = Math.min(L, s);
  if (x2Bot > x1Bot) {
    line(x1Bot, x1Bot - s, x2Bot, x2Bot - s);
  }
}

// Pareti piane orizzontali della galleria
style({ stroke: "black", width: 1.2 });
line(0, 0, L, 0);
line(0, H, L, H);

// Profilo di velocità uniforme a monte (x = 0.5..2.0)
const xVelStart = 0.5;
const xVelEnd = 2.0;
const yLevels = [1, 2, 3, 4, 5].map((k) => (H * k) / 6);

line(xVelStart, 0.35, xVelStart, H - 0.35, { stroke: colorVel, width: 0.7 });
for (const y of yLevels) {
  arrow(xVelStart, y, xVelEnd, y, {
    color: colorVel,
    width: 0.9,
    headLen: 0.22,
    headHalfW: 0.08,
  });
}
label("$U_infinity$", xVelStart - 0.18, cy, {
  anchor: "right",
  size: 10.5,
  color: colorVel,
});

// Cinque linee di corrente equidistanti con accelerazione nei meati
const xStreamStart = 2.3;
const xStreamEnd = 11.7;
const sigma = 1.32;

function blockHeight(x) {
  const dx = x - cx;
  return R * Math.exp(-(dx * dx) / (2 * sigma * sigma));
}

function streamlineY(x, y0) {
  const b = blockHeight(x);
  if (y0 > cy) {
    const eta = (H - y0) / (H / 2);
    return H - eta * (H / 2 - b);
  } else if (y0 < cy) {
    const eta = y0 / (H / 2);
    return eta * (H / 2 - b);
  }
  return cy;
}

function streamlineAngle(x, y0) {
  const eps = 0.01;
  const dy = streamlineY(x + eps, y0) - streamlineY(x - eps, y0);
  return Math.atan2(dy, 2 * eps) * (180 / Math.PI);
}

const nPts = 140;
const xs = linspace(xStreamStart, xStreamEnd, nPts);

// Linee superiori e inferiori (4 linee)
for (const y0 of [yLevels[0], yLevels[1], yLevels[3], yLevels[4]]) {
  const pts = xs.map((x) => [x, streamlineY(x, y0)]);
  polyline(pts, { stroke: colorStream, width: 0.85 });

  // Frecce di direzione: a monte, nel meato stretto e a valle
  for (const xa of [3.4, 6.0, 8.6, 10.8]) {
    const ya = streamlineY(xa, y0);
    const ang = streamlineAngle(xa, y0);
    arrowHead(xa, ya, ang, 0.2, 0.068, colorStream);
  }
}

// Linea di corrente centrale (ristagno anteriore e scia posteriore)
line(xStreamStart, cy, cx - R, cy, { stroke: colorStream, width: 0.85 });
arrowHead(3.4, cy, 0, 0.2, 0.068, colorStream);
line(cx + R, cy, xStreamEnd, cy, { stroke: colorStream, width: 0.85 });
arrowHead(8.6, cy, 0, 0.2, 0.068, colorStream);
arrowHead(10.8, cy, 0, 0.2, 0.068, colorStream);

// Cilindro centrale
circle(cx, cy, R, { fill: colorCyl, stroke: "black", width: 1.0 });

// Quota verticale interna del diametro D
const dimArrowLen = 0.2;
const dimArrowHalfW = 0.07;
line(cx, cy - R + dimArrowLen * 0.8, cx, cy + R - dimArrowLen * 0.8, {
  stroke: "black",
  width: 0.65,
});
arrowHead(cx, cy + R, 90, dimArrowLen, dimArrowHalfW, "black");
arrowHead(cx, cy - R, -90, dimArrowLen, dimArrowHalfW, "black");
label("$D$", cx + 0.16, cy, { anchor: "left", size: 10, color: "black" });

// Etichetta ausiliaria per l'effetto Venturi / bloccaggio
const labelX = cx;
const labelY = H + 0.92;
label("Effetto Venturi / bloccaggio", labelX, labelY, {
  anchor: "south",
  size: 9.5,
  color: colorAux,
});
arrow(labelX, labelY - 0.06, cx + 0.42, H - 0.18, {
  color: colorAux,
  width: 0.55,
  headLen: 0.16,
  headHalfW: 0.055,
});
```)
