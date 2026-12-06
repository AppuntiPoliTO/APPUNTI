// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1.1cm, ```js
// Parametri e palette
const COL_BLACK = "#1a202c";
const COL_AUX = "#52606d";
const COL_FRAME = "#829ab1";
const COL_VEL = "#9c3522";
const COL_STREAM = "#6384a8";
const COL_PARTICLE = "#f4f1ea";
const COL_BG_LOW = "#eaf2fc";
const COL_BG_HIGH = "#bad4f4";

const ARROW_L = 0.13;
const ARROW_W = 0.042;

function lerpColor(hex1, hex2, t) {
  t = Math.max(0, Math.min(1, t));
  const r1 = parseInt(hex1.slice(1, 3), 16);
  const g1 = parseInt(hex1.slice(3, 5), 16);
  const b1 = parseInt(hex1.slice(5, 7), 16);
  const r2 = parseInt(hex2.slice(1, 3), 16);
  const g2 = parseInt(hex2.slice(3, 5), 16);
  const b2 = parseInt(hex2.slice(5, 7), 16);
  const r = Math.round(r1 + (r2 - r1) * t);
  const g = Math.round(g1 + (g2 - g1) * t);
  const b = Math.round(b1 + (b2 - b1) * t);
  return "#" + [r, g, b].map(v => v.toString(16).padStart(2, "0")).join("");
}

function arrowHead(x, y, angleDeg, color, len = ARROW_L, halfW = ARROW_W) {
  const a = rad(angleDeg);
  const ca = Math.cos(a), sa = Math.sin(a);
  const bx = x - len * ca;
  const by = y - len * sa;
  const nx = -halfW * sa;
  const ny = halfW * ca;
  polygon(
    [[x, y], [bx + nx, by + ny], [bx - nx, by - ny]],
    { fill: color, stroke: null }
  );
}

function arrow(x1, y1, x2, y2, color, width, headL = ARROW_L, headW = ARROW_W) {
  const dx = x2 - x1, dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  if (len < 1e-4) return;
  const ang = deg(Math.atan2(dy, dx));
  const trim = Math.min(headL * 0.75, len * 0.5);
  const ux = dx / len, uy = dy / len;
  line(x1, y1, x2 - ux * trim, y2 - uy * trim, { stroke: color, width, cap: "butt" });
  arrowHead(x2, y2, ang, color, headL, headW);
}

function dimLine(x1, y1, x2, y2) {
  const dx = x2 - x1, dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  const ang = deg(Math.atan2(dy, dx));
  const trim = ARROW_L * 0.75;
  const ux = dx / len, uy = dy / len;
  line(
    x1 + ux * trim, y1 + uy * trim,
    x2 - ux * trim, y2 - uy * trim,
    { stroke: COL_BLACK, width: 0.55 }
  );
  arrowHead(x2, y2, ang, COL_BLACK, 0.11, 0.036);
  arrowHead(x1, y1, ang + 180, COL_BLACK, 0.11, 0.036);
}

// Geometria dei due domini di simulazione
const W = 3.05, H = 3.05;
const lx0 = 0.25, ly0 = 0.70, lx1 = lx0 + W, ly1 = ly0 + H;
const rx0 = 3.70, ry0 = 0.70, rx1 = rx0 + W, ry1 = ry0 + H;
const yMid = ly0 + H / 2;

// ============================================================
// PANNELLO SINISTRO: Simulazione microscopica (dinamica molecolare)
// ============================================================

// Gradiente verticale continuo del fluido (strato superiore più veloce, inferiore più lento)
const nStrips = 32;
for (let i = 0; i < nStrips; i++) {
  const t = (i + 0.5) / nStrips;
  const sy = ly0 + (i / nStrips) * H;
  const sh = H / nStrips + 0.008;
  rect(lx0, sy, W, Math.min(sh, ly1 - sy), {
    fill: lerpColor(COL_BG_LOW, COL_BG_HIGH, t),
    stroke: null
  });
}

// Profilo di taglio medio discreto sul bordo sinistro (frecce tenui)
for (let i = 0; i < 6; i++) {
  const frac = (i + 0.5) / 6;
  const py = ly0 + 0.20 + frac * (H - 0.40);
  const plen = 0.14 + 0.24 * frac;
  arrow(lx0 + 0.07, py, lx0 + 0.07 + plen, py, "#84a4c7", 0.55, 0.075, 0.025);
}

// Piano di scambio orizzontale (sinistra)
line(lx0, yMid, lx1, yMid, { stroke: COL_AUX, width: 0.6, dash: "dashed" });

// Percorsi erratici evidenziati (2 attraversano il piano di scambio)
const paths = [
  [[0.62, 2.86], [0.98, 2.70], [0.85, 3.24]],
  [[0.70, 1.54], [1.10, 1.80], [0.95, 2.12], [1.24, 2.46]],
  [[1.48, 1.84], [1.92, 2.04], [1.62, 2.36], [1.84, 2.66]],
  [[2.54, 3.30], [2.98, 3.06], [2.68, 2.62], [3.02, 2.30], [2.76, 1.90]],
  [[1.42, 1.32], [1.96, 1.32], [2.30, 1.64]],
  [[2.50, 0.96], [2.96, 1.08], [2.86, 1.50]]
];

// Ensemble molecolare di sfondo (PRNG deterministico)
let seed = 4219;
function rand() {
  seed = (seed * 1664525 + 1013904223) >>> 0;
  return seed / 4294967296;
}

const bgMolecules = [];
for (let attempt = 0; attempt < 360 && bgMolecules.length < 44; attempt++) {
  const mx = lx0 + 0.22 + rand() * (W - 0.36);
  const my = ly0 + 0.14 + rand() * (H - 0.28);

  // Evita sovrapposizioni con etichette v_m, l_m e frecce di taglio
  if (mx > 1.46 && mx < 2.36 && my > 2.55 && my < 3.40) continue;
  if (mx > 1.28 && mx < 2.12 && my > 0.76 && my < 1.44) continue;
  if (mx < lx0 + 0.48) continue;

  let tooClose = false;
  for (const pts of paths) {
    for (let i = 0; i < pts.length; i++) {
      const minD = i === pts.length - 1 ? 0.22 : 0.15;
      if (Math.hypot(mx - pts[i][0], my - pts[i][1]) < minD) { tooClose = true; break; }
    }
    if (tooClose) break;
  }
  if (tooClose) continue;
  for (const b of bgMolecules) {
    if (Math.hypot(mx - b.x, my - b.y) < 0.23) { tooClose = true; break; }
  }
  if (tooClose) continue;

  bgMolecules.push({ x: mx, y: my });
}

// Particelle molecolari di sfondo (sfere pulite con leggero riflesso, senza scie)
for (const m of bgMolecules) {
  const t = (m.y - ly0) / H;
  const colDot = lerpColor("#7b9bb8", "#3f6082", t);
  const colRim = lerpColor("#5a7c9c", "#2c4663", t);
  const colHi = lerpColor("#d6e6f5", "#9ab5d1", t);
  circle(m.x, m.y, 0.042, { fill: colDot, stroke: colRim, width: 0.35 });
  circle(m.x - 0.012, m.y + 0.012, 0.013, { fill: colHi, stroke: null });
}

// Traiettorie balistiche evidenziate con nodi di collisione
style({ stroke: "#43505e", width: 0.7, dash: "solid", join: "round" });
for (const pts of paths) {
  polyline(pts);
  for (let i = 1; i < pts.length - 1; i++) {
    circle(pts[i][0], pts[i][1], 0.024, { fill: "#43505e", stroke: null });
  }
}

// Molecole evidenziate (con piccolo riflesso per effetto particellare)
for (const pts of paths) {
  const [mx, my] = pts[pts.length - 1];
  circle(mx, my, 0.06, { fill: COL_BLACK, stroke: null });
  circle(mx - 0.018, my + 0.018, 0.016, { fill: "#8b98a8", stroke: null });
}

// Vettore velocità molecolare v_m
const vmX = 1.84, vmY = 2.66;
const vmLen = 0.62, vmAng = 52;
const vmEx = vmX + vmLen * Math.cos(rad(vmAng));
const vmEy = vmY + vmLen * Math.sin(rad(vmAng));
arrow(vmX, vmY, vmEx, vmEy, COL_VEL, 1.05);

// Quota cammino libero medio l_m
line(1.42, 1.32, 1.42, 1.06, { stroke: COL_BLACK, width: 0.5 });
line(1.96, 1.32, 1.96, 1.06, { stroke: COL_BLACK, width: 0.5 });
dimLine(1.42, 1.11, 1.96, 1.11);

// Cornice dominio sinistro
rect(lx0, ly0, W, H, { fill: null, stroke: COL_FRAME, width: 0.6 });


// ============================================================
// PANNELLO DESTRO: Simulazione macroscopica (campo turbolento 2D)
// ============================================================

// Campo di velocità solenoidale da funzione di corrente psi(x, y)
// Due vortici principali controrotanti a cavallo del piano di scambio + vortici secondari
const vortices = [
  { x: 4.66, y: 2.26, s: 0.55, g: -1.25 }, // vortice principale sx (orario)
  { x: 5.80, y: 2.20, s: 0.55, g:  1.25 }, // vortice principale dx (antiorario)
  { x: 4.06, y: 3.38, s: 0.34, g:  0.34 }, // vortice secondario alto-sx
  { x: 6.38, y: 3.38, s: 0.34, g: -0.34 }, // vortice secondario alto-dx
  { x: 4.10, y: 1.06, s: 0.34, g: -0.34 }, // vortice secondario basso-sx
  { x: 6.36, y: 1.06, s: 0.34, g:  0.34 }  // vortice secondario basso-dx
];

function velocityAt(x, y) {
  let u = 0, v = 0;
  for (const vt of vortices) {
    const dx = x - vt.x;
    const dy = y - vt.y;
    const s2 = vt.s * vt.s;
    const e = Math.exp(-(dx * dx + dy * dy) / (2 * s2));
    const factor = (vt.g / s2) * e;
    // u = dpsi/dy, v = -dpsi/dx
    u += -dy * factor;
    v +=  dx * factor;
  }
  return [u, v];
}

// Campo scalare avvettato (mescolamento convettivo tipo DNS/CFD)
const gridN = 24;
const cellW = W / gridN;
const cellH = H / gridN;
for (let ix = 0; ix < gridN; ix++) {
  for (let iy = 0; iy < gridN; iy++) {
    const cx = rx0 + (ix + 0.5) * cellW;
    const cy = ry0 + (iy + 0.5) * cellH;
    // Tracciamento semi-Lagrangiano all'indietro per arrotolamento dei due strati
    let bx = cx, by = cy;
    const dt = 0.085;
    for (let k = 0; k < 5; k++) {
      const [u1, v1] = velocityAt(bx, by);
      const mx = bx - 0.5 * dt * u1;
      const my = by - 0.5 * dt * v1;
      const [u2, v2] = velocityAt(mx, my);
      bx -= dt * u2;
      by -= dt * v2;
    }
    const t = Math.max(0, Math.min(1, (by - ry0) / H));
    rect(
      rx0 + ix * cellW,
      ry0 + iy * cellH,
      cellW + 0.008,
      cellH + 0.008,
      { fill: lerpColor(COL_BG_LOW, COL_BG_HIGH, t), stroke: null }
    );
  }
}

// Piano di scambio orizzontale (destra)
line(rx0, yMid, rx1, yMid, { stroke: COL_AUX, width: 0.6, dash: "dashed" });

// Integrazione RK2 delle linee di corrente
function traceStreamline(sx, sy, maxSteps, stepSize, dir = 1) {
  const pts = [[sx, sy]];
  let x = sx, y = sy;
  let closed = false;
  const pad = 0.06;
  for (let i = 0; i < maxSteps; i++) {
    const [u1, v1] = velocityAt(x, y);
    const sp1 = Math.hypot(u1, v1);
    if (sp1 < 1e-3) break;
    const mx = x + dir * 0.5 * stepSize * (u1 / sp1);
    const my = y + dir * 0.5 * stepSize * (v1 / sp1);
    const [u2, v2] = velocityAt(mx, my);
    const sp2 = Math.hypot(u2, v2);
    if (sp2 < 1e-3) break;
    x += dir * stepSize * (u2 / sp2);
    y += dir * stepSize * (v2 / sp2);
    if (x < rx0 + pad || x > rx1 - pad || y < ry0 + pad || y > ry1 - pad) break;
    pts.push([x, y]);
    if (i > 20 && Math.hypot(x - sx, y - sy) < stepSize * 1.35) {
      pts.push([sx, sy]);
      closed = true;
      break;
    }
  }
  return { pts, closed };
}

function drawStreamline(pts, color, width, arrowFracs, headL = 0.095, headW = 0.031) {
  if (pts.length < 3) return;
  polyline(pts, { stroke: color, width, join: "round" });
  for (const f of arrowFracs) {
    const idx = Math.max(1, Math.min(pts.length - 2, Math.floor(f * (pts.length - 1))));
    const [ax, ay] = pts[idx];
    const [u, v] = velocityAt(ax, ay);
    const ang = deg(Math.atan2(v, u));
    arrowHead(ax, ay, ang, color, headL, headW);
  }
}

// Linee di corrente secondarie / di campo (stile CFD)
const bgSeeds = [
  { x: 5.23, y: 3.46, steps: 90, dir: 1, arrows: [0.35, 0.72] },
  { x: 5.23, y: 0.98, steps: 90, dir: -1, arrows: [0.35, 0.72] },
  { x: 4.06, y: 3.38 + 0.22, steps: 90, dir: 1, arrows: [0.25, 0.75] },
  { x: 6.38, y: 3.38 + 0.22, steps: 90, dir: 1, arrows: [0.25, 0.75] },
  { x: 4.10, y: 1.06 + 0.22, steps: 90, dir: 1, arrows: [0.25, 0.75] },
  { x: 6.36, y: 1.06 + 0.22, steps: 90, dir: 1, arrows: [0.25, 0.75] },
  { x: 3.84, y: 2.22, steps: 95, dir: 1, arrows: [0.45] },
  { x: 3.84, y: 2.22, steps: 95, dir: -1, arrows: [0.45] },
  { x: 6.61, y: 2.22, steps: 95, dir: 1, arrows: [0.45] },
  { x: 6.61, y: 2.22, steps: 95, dir: -1, arrows: [0.45] }
];

for (const s of bgSeeds) {
  const tr = traceStreamline(s.x, s.y, s.steps, 0.05, s.dir);
  drawStreamline(tr.pts, COL_STREAM, 0.55, s.arrows, 0.08, 0.026);
}

// Linee di corrente dei due vortici principali (scala turbolenta l_t)
const e1Outer = traceStreamline(4.62, 2.26 + 0.58, 160, 0.045, 1);
const e1Inner = traceStreamline(4.66, 2.26 + 0.30, 120, 0.04, 1);
const e2Outer = traceStreamline(5.84, 2.20 + 0.58, 160, 0.045, 1);
const e2Inner = traceStreamline(5.80, 2.20 + 0.30, 120, 0.04, 1);

drawStreamline(e1Outer.pts, COL_VEL, 0.95, [0.16, 0.48, 0.78], 0.105, 0.034);
drawStreamline(e1Inner.pts, COL_VEL, 0.80, [0.30, 0.80], 0.09, 0.029);
drawStreamline(e2Outer.pts, COL_VEL, 0.95, [0.16, 0.50, 0.82], 0.105, 0.034);
drawStreamline(e2Inner.pts, COL_VEL, 0.80, [0.30, 0.80], 0.09, 0.029);

// Ricerca di un punto sulla linea esterna del vortice sx (~135°) e dx (~-55°)
function pickPointAtAngle(pts, cx, cy, targetDeg) {
  const ta = rad(targetDeg);
  let best = pts[0], bestDiff = 1e9;
  for (const p of pts) {
    const a = Math.atan2(p[1] - cy, p[0] - cx);
    let d = Math.abs(Math.atan2(Math.sin(a - ta), Math.cos(a - ta)));
    if (d < bestDiff) { bestDiff = d; best = p; }
  }
  return best;
}

const [p1x, p1y] = pickPointAtAngle(e1Outer.pts, 4.66, 2.26, 138);
const [p2x, p2y] = pickPointAtAngle(e2Outer.pts, 5.80, 2.20, -52);

// Vettore velocità turbolenta u' (tangente al campo di velocità sulla particella 1)
const [u1p, v1p] = velocityAt(p1x, p1y);
const sp1p = Math.hypot(u1p, v1p);
const ux1 = u1p / sp1p, uy1 = v1p / sp1p;
const upLen = 0.86;
const upEx = p1x + upLen * ux1;
const upEy = p1y + upLen * uy1;

// Due particelle fluide macroscopiche
circle(p1x, p1y, 0.105, { fill: COL_PARTICLE, stroke: COL_BLACK, width: 0.95 });
circle(p1x - 0.025, p1y + 0.025, 0.025, { fill: "#ffffff", stroke: null });

circle(p2x, p2y, 0.105, { fill: COL_PARTICLE, stroke: COL_BLACK, width: 0.95 });
circle(p2x - 0.025, p2y + 0.025, 0.025, { fill: "#ffffff", stroke: null });

// Disegna il vettore u' sopra la particella 1 (partendo dal bordo)
arrow(p1x + 0.07 * ux1, p1y + 0.07 * uy1, upEx, upEy, COL_VEL, 1.15, 0.135, 0.044);

// Cornice dominio destro
rect(rx0, ry0, W, H, { fill: null, stroke: COL_FRAME, width: 0.6 });

// Quota verticale scala turbolenta l_t (calcolata sugli estremi reali del vortice dx)
let e2Ymin = 1e9, e2Ymax = -1e9, e2Xbot = 5.80, e2Xtop = 5.80;
for (const [px, py] of e2Outer.pts) {
  if (py < e2Ymin) { e2Ymin = py; e2Xbot = px; }
  if (py > e2Ymax) { e2Ymax = py; e2Xtop = px; }
}
const qx = rx1 + 0.18;
line(e2Xtop, e2Ymax, qx + 0.06, e2Ymax, { stroke: COL_BLACK, width: 0.5 });
line(e2Xbot, e2Ymin, qx + 0.06, e2Ymin, { stroke: COL_BLACK, width: 0.5 });
dimLine(qx, e2Ymin, qx, e2Ymax);

// Linea di separazione verticale tra i due pannelli
line(3.50, 0.25, 3.50, 4.44, { stroke: COL_AUX, width: 0.5, dash: "dashed" });

// Etichette
label("Scala microscopica", lx0 + W / 2, 4.32, { size: 9.2, anchor: "center" });
label("Diffusione molecolare", lx0 + W / 2, 4.00, { size: 6.4, color: COL_AUX, anchor: "center" });

label("Scala macroscopica", rx0 + W / 2, 4.32, { size: 9.2, anchor: "center" });
label("Trasporto convettivo turbolento", rx0 + W / 2, 4.00, { size: 6.4, color: COL_AUX, anchor: "center" });

label("$v_m$", 1.99, 2.97, { size: 9, anchor: "south-east" });
label("$l_m$", 1.69, 0.91, { size: 9, anchor: "center" });
label("$u'$", p1x + 0.44 * ux1 - 0.11 * uy1, p1y + 0.44 * uy1 + 0.11 * ux1, { size: 9, anchor: "south-east" });
label("$l_t$", qx + 0.10, 0.5 * (e2Ymin + e2Ymax), { size: 9, anchor: "west" });

label("$nu tilde.op v_m dot l_m$", lx0 + W / 2, 0.34, { size: 9, anchor: "center" });
label("$nu_t tilde.op u' dot l_t$", rx0 + W / 2, 0.34, { size: 9, anchor: "center" });
```)
