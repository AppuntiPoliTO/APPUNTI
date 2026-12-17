// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1cm, ```js
// Palette stile simulazione CFD (vorticità + linee di corrente)
const COL_INK = "#1a1d24";
const COL_AUX = "#7a8599";
const COL_WAKE_BG = "#f2f5f9";
const COL_STREAM = "#637a94";
const COL_INFLOW = "#274c77";
const COL_CW_LINE = "#9e3522";
const COL_CCW_LINE = "#235a8a";
const COL_UP = "#b8291e";

const CW_CONTOURS = ["#f5e8e4", "#f0d2c9", "#e7b5a6", "#db937e", "#cc6f56"];
const CCW_CONTOURS = ["#e4eef5", "#cbe0ef", "#aacce6", "#84b4db", "#5d98cc"];

const ARROW_L = 0.125;
const ARROW_W = 0.040;

function arrowHead(x, y, angleDeg, color, scale = 1.0) {
  const a = rad(angleDeg);
  const ca = Math.cos(a), sa = Math.sin(a);
  const L = ARROW_L * scale;
  const W = ARROW_W * scale;
  const bx = x - L * ca;
  const by = y - L * sa;
  const nx = -W * sa;
  const ny = W * ca;
  polygon(
    [[x, y], [bx + nx, by + ny], [bx - nx, by - ny]],
    { fill: color, stroke: null }
  );
}

function arrow(x1, y1, x2, y2, color, width, scale = 1.0) {
  const dx = x2 - x1, dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  const ang = deg(Math.atan2(dy, dx));
  const trim = Math.min(ARROW_L * scale * 0.72, len * 0.45);
  const ux = dx / len, uy = dy / len;
  line(x1, y1, x2 - ux * trim, y2 - uy * trim, {
    stroke: color, width, cap: "butt", dash: null
  });
  arrowHead(x2, y2, ang, color, scale);
}

function arcArrow(cx, cy, r, startDeg, endDeg, color, width, scale = 0.88) {
  const ccw = endDeg > startDeg;
  const trimDeg = deg((ARROW_L * scale * 0.70) / r);
  const shaftEnd = ccw ? endDeg - trimDeg : endDeg + trimDeg;
  arc(cx, cy, r, startDeg, shaftEnd, {
    stroke: color, width, cap: "butt", dash: null
  });
  const ea = rad(endDeg);
  const tx = cx + r * Math.cos(ea);
  const ty = cy + r * Math.sin(ea);
  const tangDeg = ccw ? endDeg + 90 : endDeg - 90;
  arrowHead(tx, ty, tangDeg, color, scale);
}

function polyline(pts, opts) {
  for (let i = 0; i < pts.length - 1; i++) {
    line(pts[i][0], pts[i][1], pts[i + 1][0], pts[i + 1][1], opts);
  }
}

function filledEllipse(cx, cy, rx, ry, fill, n = 44) {
  const pts = [];
  for (let i = 0; i < n; i++) {
    const t = (2 * Math.PI * i) / n;
    pts.push([cx + rx * Math.cos(t), cy + ry * Math.sin(t)]);
  }
  polygon(pts, { fill, stroke: null });
}

function dimLine(x1, y1, x2, y2, scale = 0.85) {
  const dx = x2 - x1, dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  const ang = deg(Math.atan2(dy, dx));
  const trim = ARROW_L * scale * 0.72;
  const ux = dx / len, uy = dy / len;
  line(
    x1 + ux * trim, y1 + uy * trim,
    x2 - ux * trim, y2 - uy * trim,
    { stroke: COL_INK, width: 0.55, dash: null }
  );
  arrowHead(x2, y2, ang, COL_INK, scale);
  arrowHead(x1, y1, ang + 180, COL_INK, scale);
}

// Geometria principale: cilindro D = 1.30 cm (r = 0.65 cm)
const cx = 2.00, cy = 2.30, rC = 0.65;
const xMin = 0.15, xWakeEnd = 7.35;

// Semilarghezza della scia turbolenta (crescita ~ sqrt(x - cx))
function wakeHalfWidth(x) {
  if (x <= cx) return rC;
  return rC + 0.30 * Math.sqrt(x - cx);
}

// 1. Sfondo morbido della scia turbolenta
{
  const upper = [];
  const lower = [];
  const steps = 40;
  for (let i = 0; i <= steps; i++) {
    const x = cx + (xWakeEnd - cx) * (i / steps);
    const h = wakeHalfWidth(x);
    upper.push([x, cy + h]);
    lower.push([x, cy - h]);
  }
  lower.reverse();
  polygon(upper.concat(lower), { fill: COL_WAKE_BG, stroke: null });
}

// 2. Campi di vorticità (scia di von Kármán: 3 vortici alternati)
const vortices = [
  { x: 3.60, y: 2.62, r: 0.56, cw: true },
  { x: 5.15, y: 1.96, r: 0.62, cw: false },
  { x: 6.70, y: 2.64, r: 0.65, cw: true }
];

const contourRadii = [1.10, 0.88, 0.66, 0.45, 0.24];
for (const v of vortices) {
  const palette = v.cw ? CW_CONTOURS : CCW_CONTOURS;
  for (let i = 0; i < contourRadii.length; i++) {
    const f = contourRadii[i];
    filledEllipse(v.x, v.y, v.r * f * 1.07, v.r * f, palette[i]);
  }
}

// 3. Asse di simmetria orizzontale tratto-punto
line(xMin, cy, 7.45, cy, { stroke: COL_AUX, width: 0.45, dash: "dash-dotted" });

// 4. Bordi della scia tratteggiati (profilo parabolico divergente)
{
  const upperB = [];
  const lowerB = [];
  const xStart = cx + 0.55;
  const steps = 32;
  for (let i = 0; i <= steps; i++) {
    const x = xStart + (xWakeEnd - xStart) * (i / steps);
    const h = wakeHalfWidth(x);
    upperB.push([x, cy + h]);
    lowerB.push([x, cy - h]);
  }
  polyline(upperB, { stroke: COL_AUX, width: 0.55, dash: "dashed" });
  polyline(lowerB, { stroke: COL_AUX, width: 0.55, dash: "dashed" });
}

// 5. Linee di corrente continue (flusso potenziale a monte + deflessione su scia a valle)
function potentialOffset(dx, d, R) {
  if (d === 0) return 0;
  const sgn = d > 0 ? 1 : -1;
  const ad = Math.abs(d);
  let lo = dx * dx < R * R ? Math.sqrt(R * R - dx * dx) + 1e-4 : 1e-4;
  let hi = ad + R + 1.0;
  for (let k = 0; k < 24; k++) {
    const mid = 0.5 * (lo + hi);
    const psi = mid * (1 - (R * R) / (dx * dx + mid * mid));
    if (psi < ad) lo = mid;
    else hi = mid;
  }
  return sgn * 0.5 * (lo + hi);
}

const streamOffsets = [-0.96, -0.48, 0.48, 0.96];
for (const d of streamOffsets) {
  const pts = [];
  const xStart = 0.80;
  const steps = 70;
  const sAtCyl = potentialOffset(0, d, rC);
  const sgn = d > 0 ? 1 : -1;
  for (let i = 0; i <= steps; i++) {
    const x = xStart + (xWakeEnd - xStart) * (i / steps);
    let yOff;
    if (x <= cx) {
      yOff = potentialOffset(x - cx, d, rC);
    } else {
      const dx = x - cx;
      const wakeGrow = (wakeHalfWidth(x) - rC) * Math.exp(-Math.abs(d) / 1.35);
      const ramp = 1 - Math.exp(-dx / 0.75);
      const wave = 0.08 * Math.exp(-Math.abs(d) / 1.15) * ramp * Math.sin((2 * Math.PI * (x - 2.825)) / 3.10);
      yOff = sAtCyl + sgn * wakeGrow + wave;
    }
    pts.push([x, cy + yOff]);
  }
  polyline(pts, { stroke: COL_STREAM, width: 0.48, dash: null, cap: "round" });
}

// Linea di corrente di ristagno anteriore
line(0.80, cy, cx - rC, cy, { stroke: COL_STREAM, width: 0.48, dash: null });

// Linea di corrente centrale ondulata nella scia (tra i vortici alternati)
{
  const wakeLine = [];
  const x0 = 2.75, x1 = 7.30;
  const steps = 60;
  for (let i = 0; i <= steps; i++) {
    const x = x0 + (x1 - x0) * (i / steps);
    const env = 0.24 * (1 - Math.exp(-(x - x0) / 0.90));
    const y = cy + env * Math.sin((2 * Math.PI * (x - 2.825)) / 3.10);
    wakeLine.push([x, y]);
  }
  polyline(wakeLine, { stroke: "#8d9db0", width: 0.45, dash: null, cap: "round" });
}

// 6. Profilo uniforme di corrente indisturbata U_oo a sinistra
line(xMin, cy - 1.06, xMin, cy + 1.06, { stroke: COL_AUX, width: 0.45, dash: null });
for (const d of [-0.96, -0.48, 0, 0.48, 0.96]) {
  arrow(xMin, cy + d, 0.80, cy + d, COL_INFLOW, 0.85, 0.92);
}

// 7. Linee di rotazione nei vortici (frecce curve continue)
// Vortice 1: orario (lascia spazio libero attorno alla particella a pAng = 25°)
{
  const v = vortices[0];
  arcArrow(v.x, v.y, v.r, 155, 52, COL_CW_LINE, 0.78);
  arcArrow(v.x, v.y, v.r, -20, -110, COL_CW_LINE, 0.78);
  arcArrow(v.x, v.y, v.r, -135, -195, COL_CW_LINE, 0.78);
  arcArrow(v.x, v.y, v.r * 0.50, 125, -105, COL_CW_LINE, 0.65, 0.78);
}

// Vortice 2: antiorario
{
  const v = vortices[1];
  arcArrow(v.x, v.y, v.r, -25, 78, COL_CCW_LINE, 0.78);
  arcArrow(v.x, v.y, v.r, 102, 202, COL_CCW_LINE, 0.78);
  arcArrow(v.x, v.y, v.r, 226, 315, COL_CCW_LINE, 0.78);
  arcArrow(v.x, v.y, v.r * 0.50, -55, 175, COL_CCW_LINE, 0.65, 0.78);
}

// Vortice 3: orario
{
  const v = vortices[2];
  arcArrow(v.x, v.y, v.r, 150, 48, COL_CW_LINE, 0.78);
  arcArrow(v.x, v.y, v.r, 22, -80, COL_CW_LINE, 0.78);
  arcArrow(v.x, v.y, v.r, -106, -195, COL_CW_LINE, 0.78);
  arcArrow(v.x, v.y, v.r * 0.50, 125, -105, COL_CW_LINE, 0.65, 0.78);
}

// 8. Cilindro solido con leggera sfumatura radiale (maschera l'asse interno)
circle(cx, cy, rC, { fill: "#dce1e8", stroke: null });
circle(cx - 0.13, cy + 0.13, rC * 0.66, { fill: "#ebf0f5", stroke: null });
circle(cx - 0.22, cy + 0.22, rC * 0.30, { fill: "#f7f9fc", stroke: null });
circle(cx, cy, rC, { fill: null, stroke: COL_INK, width: 1.05, dash: null });

// Quota interna del diametro D (pulita, senza sovrapposizioni con le linee di corrente)
{
  const gap = 0.16;
  arrow(cx, cy + gap, cx, cy + rC - 0.02, COL_INK, 0.55, 0.80);
  arrow(cx, cy - gap, cx, cy - rC + 0.02, COL_INK, 0.55, 0.80);
}

// 9. Particella fluida sul fianco del primo vortice e velocità fluttuante trasversale u'
const pAng = 25;
const px = vortices[0].x + vortices[0].r * Math.cos(rad(pAng));
const py = vortices[0].y + vortices[0].r * Math.sin(rad(pAng));
const upLen = 0.78;
const upAng = pAng - 90; // tangente oraria: spostamento trasversale verso il basso-destra
const upEx = px + upLen * Math.cos(rad(upAng));
const upEy = py + upLen * Math.sin(rad(upAng));

arrow(px, py, upEx, upEy, COL_UP, 1.05, 1.05);
circle(px, py, 0.085, { fill: "#ffffff", stroke: null });
circle(px, py, 0.062, { fill: COL_INK, stroke: null });

// 10. Quota verticale della scala turbolenta l_t ~ D sul terzo vortice
{
  const v = vortices[2];
  const qLx = 7.62;
  line(v.x + 0.08, v.y + v.r, qLx + 0.06, v.y + v.r, { stroke: COL_INK, width: 0.45, dash: null });
  line(v.x + 0.08, v.y - v.r, qLx + 0.06, v.y - v.r, { stroke: COL_INK, width: 0.45, dash: null });
  dimLine(qLx, v.y - v.r, qLx, v.y + v.r, 0.85);
}

// 11. Etichette
label("$U_(oo)$", 0.48, 3.55, { size: 9.5, anchor: "center" });
label("$D$", cx, cy, { size: 9.5, anchor: "center" });
label("$u'$", 4.42, 2.66, { size: 9.5, anchor: "west" });
label("$l_t tilde.op D$", 7.75, vortices[2].y, { size: 9.5, anchor: "west" });
```)
