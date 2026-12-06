// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1.5cm, ```js
const BLACK = "#000000";
const FLOW = "#8c3824";
const SEC = "#1f4e8c";
const FORCE = "#2e6b3e";
const AUX = "#666666";
const BAND = "#efefef";
const GUIDE = "#999999";

function arrowHead(x, y, ang, color, ah, aw) {
  const ca = Math.cos(ang), sa = Math.sin(ang);
  const bx = x - ah * ca, by = y - ah * sa;
  const nx = -sa * aw, ny = ca * aw;
  polygon(
    [[x, y], [bx + nx, by + ny], [bx - nx, by - ny]],
    { fill: color, stroke: null }
  );
}

function arrow(x1, y1, x2, y2, color, width, ah = 0.12, aw = 0.042) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const ex = x2 - ah * 0.75 * Math.cos(ang);
  const ey = y2 - ah * 0.75 * Math.sin(ang);
  line(x1, y1, ex, ey, { stroke: color, width });
  arrowHead(x2, y2, ang, color, ah, aw);
}

function doubleArrow(x1, y1, x2, y2, color, width, ah = 0.09, aw = 0.032) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const dx = ah * 0.75 * Math.cos(ang);
  const dy = ah * 0.75 * Math.sin(ang);
  line(x1 + dx, y1 + dy, x2 - dx, y2 - dy, { stroke: color, width });
  arrowHead(x2, y2, ang, color, ah, aw);
  arrowHead(x1, y1, ang + Math.PI, color, ah, aw);
}

function dot(cx, cy, r, fillColor) {
  const pts = [];
  const n = 16;
  for (let i = 0; i < n; i++) {
    const a = (2 * Math.PI * i) / n;
    pts.push([cx + r * Math.cos(a), cy + r * Math.sin(a)]);
  }
  polygon(pts, { fill: fillColor, stroke: null });
}

function makeSignal(ox, xEnd, yMean, sigH, comps, s0, nPts) {
  const raw = [];
  for (let i = 0; i <= nPts; i++) {
    const s = i / nPts;
    let v = 0;
    for (let k = 0; k < comps.length; k++) {
      const [a, f, targetAtS0] = comps[k];
      const phase = targetAtS0 - 2 * Math.PI * f * s0;
      v += a * Math.sin(2 * Math.PI * f * s + phase);
    }
    raw.push(v);
  }
  let mean = 0;
  for (let i = 0; i <= nPts; i++) mean += raw[i];
  mean /= (nPts + 1);
  let varSum = 0;
  for (let i = 0; i <= nPts; i++) {
    const d = raw[i] - mean;
    varSum += d * d;
  }
  const std = Math.sqrt(varSum / (nPts + 1));

  const pts = [];
  for (let i = 0; i <= nPts; i++) {
    const s = i / nPts;
    const x = lerp(ox, xEnd, s);
    const y = yMean + ((raw[i] - mean) / std) * sigH;
    pts.push([x, y]);
  }
  return pts;
}

// Geometria comune ai tre pannelli sovrapposti
const ox = 1.05;
const xSigEnd = 5.60;
const xGuideEnd = 5.88;
const xSigma = 5.82;
const xAxisEnd = 6.02;

const panelH = 1.70;
const panelStep = 2.02;
const meanOffset = 0.82;
const sigH = 0.34;

const nPts = 240;
const idx0 = Math.round(0.44 * nPts);
const s0 = idx0 / nPts;
const x0 = lerp(ox, xSigEnd, s0);

// Configurazione delle tre realizzazioni (dall'alto verso il basso)
const panels = [
  {
    oy: 0.60 + 2 * panelStep,
    color: FLOW,
    name: "$u^((1))$",
    comps: [
      [0.45, 2.2, 1.3],
      [0.32, 4.7, 1.1],
      [0.22, 9.3, 0.3],
      [0.14, 16.1, -0.6],
    ],
  },
  {
    oy: 0.60 + panelStep,
    color: SEC,
    name: "$u^((2))$",
    comps: [
      [0.43, 1.85, -0.3],
      [0.33, 5.25, 0.4],
      [0.21, 10.6, -0.5],
      [0.15, 17.8, 0.1],
    ],
  },
  {
    oy: 0.60,
    color: FORCE,
    name: "$u^((3))$",
    comps: [
      [0.45, 2.65, -1.4],
      [0.31, 4.15, -1.0],
      [0.22, 8.45, -0.2],
      [0.14, 14.9, 0.5],
    ],
  },
];

// 1. Fasce ombreggiate +/- sigma_u
for (const p of panels) {
  const yMean = p.oy + meanOffset;
  const yLo = yMean - sigH;
  const yHi = yMean + sigH;
  polygon(
    [[ox, yLo], [xSigEnd, yLo], [xSigEnd, yHi], [ox, yHi]],
    { fill: BAND, stroke: null }
  );
}

// 2. Linea verticale di confronto allo stesso istante t_0
const oyBottom = panels[2].oy;
const yTopAll = panels[0].oy + panelH - 0.12;
line(x0, oyBottom, x0, yTopAll, { stroke: GUIDE, width: 0.45, dash: "dashed" });

// 3. Linee statistiche, segnali, assi, punti a t_0 e quote per ciascun pannello
for (const p of panels) {
  const yMean = p.oy + meanOffset;
  const yLo = yMean - sigH;
  const yHi = yMean + sigH;
  const yTop = p.oy + panelH;

  // Media temporale e limiti +/- sigma_u
  line(ox, yHi, xGuideEnd, yHi, { stroke: AUX, width: 0.45, dash: "dotted" });
  line(ox, yLo, xGuideEnd, yLo, { stroke: AUX, width: 0.45, dash: "dotted" });
  line(ox, yMean, xGuideEnd, yMean, { stroke: AUX, width: 0.6, dash: "dashed" });

  // Segnale istantaneo normalizzato (stessa media e stessa deviazione standard)
  const pts = makeSignal(ox, xSigEnd, yMean, sigH, p.comps, s0, nPts);
  polyline(pts, { stroke: p.color, width: 0.95, cap: "round", join: "round" });

  // Assi cartesiani del pannello
  arrow(ox, p.oy, xAxisEnd, p.oy, BLACK, 0.85);
  arrow(ox, p.oy, ox, yTop, BLACK, 0.85);

  // Tacca della media sull'asse verticale
  line(ox - 0.05, yMean, ox + 0.05, yMean, { stroke: BLACK, width: 0.6 });

  // Punto istantaneo al tempo t_0
  const yAt0 = pts[idx0][1];
  dot(x0, yAt0, 0.062, "#ffffff");
  dot(x0, yAt0, 0.042, p.color);

  // Quota verticale sigma_u
  doubleArrow(xSigma, yMean, xSigma, yHi, BLACK, 0.55);

  // Etichette del pannello
  label(p.name, ox - 0.16, yTop - 0.10, { anchor: "left", size: 13, color: p.color });
  label("$overline(u)$", ox - 0.16, yMean, { anchor: "left", size: 12.5 });
  label("$sigma_u$", xSigma + 0.13, (yMean + yHi) / 2, { anchor: "right", size: 12.5 });
}

// Tacca ed etichette sull'asse temporale inferiore
line(x0, oyBottom - 0.05, x0, oyBottom + 0.05, { stroke: BLACK, width: 0.6 });
label("$t_0$", x0, oyBottom - 0.18, { anchor: "below", size: 12.5 });
label("$t$", xAxisEnd, oyBottom - 0.18, { anchor: "below", size: 13 });
```)
