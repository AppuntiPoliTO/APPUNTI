// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 0.75cm, ```js
// Flusso strisciante (Stokes / basso Re) attorno a un cilindro circolare
const X0 = -3.6, X1 = 3.6;
const Y0 = -2.6, Y1 = 2.6;
const W = X1 - X0;

// Piano verticale di ingresso da cui parte la velocità U∞
const X_PLANE = -4.5;
const ARROW_LEN = 0.68;

// Cilindro circolare
const CX = -1.15, CY = 0.0, R = 0.80;

// Helper per disegnare una freccia usando solo line e polyline
function drawArrow(x1, y1, x2, y2, color, width = 0.9, headLen = 0.16, headHalfW = 0.065) {
  line(x1, y1, x2, y2, { stroke: color, width, cap: "round" });
  const dx = x2 - x1;
  const dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  if (len < 1e-6) return;
  const ux = dx / len, uy = dy / len;
  const px = -uy, py = ux;
  const bx = x2 - ux * headLen;
  const by = y2 - uy * headLen;
  polyline([
    [bx + px * headHalfW, by + py * headHalfW],
    [x2, y2],
    [bx - px * headHalfW, by - py * headHalfW]
  ], { stroke: color, width, cap: "round", join: "round" });
}

// Funzione di corrente di Lamb (flusso strisciante)
function psiVal(dx, dy) {
  const r = Math.hypot(dx, dy);
  if (r <= R) return 0;
  const u = r / R;
  const f = u * (2 * Math.log(u) - 1) + 1 / u;
  return (dy / r) * f;
}

function solveY(dx, targetPsi) {
  const yMin = Math.abs(dx) < R ? Math.sqrt(R * R - dx * dx) + 1e-4 : 1e-4;
  let lo = yMin, hi = 10.0;
  for (let i = 0; i < 28; i++) {
    const mid = 0.5 * (lo + hi);
    if (psiVal(dx, mid) < targetPsi) lo = mid;
    else hi = mid;
  }
  return 0.5 * (lo + hi);
}

// Ritaglio di una polilinea entro [Y0, Y1]
function clipPolylineY(pts) {
  const segs = [];
  let cur = [];
  for (let i = 0; i < pts.length; i++) {
    const [x, y] = pts[i];
    const inside = y >= Y0 && y <= Y1;
    if (i > 0) {
      const [px, py] = pts[i - 1];
      const pInside = py >= Y0 && py <= Y1;
      if (inside !== pInside) {
        const bound = (inside ? py : y) > Y1 ? Y1 : Y0;
        const t = (bound - py) / (y - py);
        const ix = px + t * (x - px);
        if (pInside) {
          cur.push([ix, bound]);
          if (cur.length >= 2) segs.push(cur);
          cur = [];
        } else {
          cur = [[ix, bound]];
        }
      }
    }
    if (inside) cur.push([x, y]);
  }
  if (cur.length >= 2) segs.push(cur);
  return segs;
}

// Piano di riferimento a monte da cui parte la velocità uniforme U∞
line(X_PLANE, Y0, X_PLANE, Y1, {
  stroke: "#000000",
  width: 1.2
});

// Profilo uniforme di velocità U∞ in partenza dal piano
const nArrows = 7;
for (let i = 0; i < nArrows; i++) {
  const y = Y0 + 0.35 + ((Y1 - Y0 - 0.7) * i) / (nArrows - 1);
  drawArrow(X_PLANE, y, X_PLANE + ARROW_LEN, y, "#8c3824", 0.95, 0.16, 0.065);
}

// Etichetta U∞ a sinistra del piano
label("$U_infinity$", X_PLANE - 0.50, CY, { color: "#000000" });

// Campionamento orizzontale per le linee di corrente
const nSamples = 120;
const xs = [];
for (let i = 0; i <= nSamples; i++) {
  xs.push(X0 + (W * i) / nSamples);
}

// Linea di ristagno centrale (asse di simmetria del flusso)
line(X0, CY, CX - R, CY, { stroke: "#666666", width: 0.75, dash: [3.5, 2.5] });
line(CX + R, CY, X1, CY, { stroke: "#666666", width: 0.75, dash: [3.5, 2.5] });

// Livelli di psi (densità ridotta e spaziatura più equilibrata)
const psiLevels = [];
const nLevels = 8;
for (let k = 1; k <= nLevels; k++) {
  const t = k / nLevels;
  psiLevels.push(0.18 + 11.2 * Math.pow(t, 1.75));
}

// Tracciamento delle linee di corrente
for (let idx = 0; idx < psiLevels.length; idx++) {
  const p = psiLevels[idx];
  const basePts = xs.map(x => [x, solveY(x - CX, p)]);

  for (const sign of [1, -1]) {
    const pts = basePts.map(([x, dy]) => [x, CY + sign * dy]);
    const clipped = clipPolylineY(pts);

    for (const seg of clipped) {
      if (seg.length < 14) continue;
      polyline(seg, {
        stroke: "#8c3824",
        width: 0.75,
        cap: "round",
        join: "round"
      });

      // Piccole frecce direzionali lungo alcune linee di corrente
      if (idx % 2 === 1 && seg.length > 24) {
        const m = Math.floor(seg.length * 0.72);
        const [x1, y1] = seg[m - 1];
        const [x2, y2] = seg[m];
        drawArrow(x1, y1, x2, y2, "#8c3824", 0.75, 0.14, 0.055);
      }
    }
  }
}

// Cilindro circolare (stile diagramma tecnico su sfondo chiaro)
circle(CX, CY, R, {
  fill: "#e6e6e6",
  stroke: "#000000",
  width: 1.5
});
```)
