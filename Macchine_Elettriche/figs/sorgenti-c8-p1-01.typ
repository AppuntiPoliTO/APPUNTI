// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1cm, ```js
// Due pannelli: sinistra = rotore a gabbia di scoiattolo 3D con skewing; destra = morsettiera Y e Delta
const C_BLK = "#000000";
const C_BLUE = "#1f4e8c";
const C_BLUE_BACK = "#6b8bb5";
const C_RED = "#8c3824";
const C_GRAY = "#666666";
const C_SHAFT = "#d8dee9";
const C_SHAFT_CAP = "#c4cddb";
const C_BAR_FRONT = "#d0e1f9";
const C_BAR_BACK = "#e5eef9";
const C_RING_FACE = "#c5dbf7";
const C_RING_SIDE = "#a8c5eb";
const C_RING_BORE = "#9ab8e0";
const C_BG = "#f8fafc";

// ==========================================================
// PANNELLO SINISTRO: Rotore a gabbia di scoiattolo (skewing)
// ==========================================================
const xL = 1.25;       // faccia esterna anello sinistro
const tRing = 0.22;    // spessore assiale anelli di cortocircuito
const xR = 4.45;       // faccia interna anello destro
const yC = 2.05;       // asse del rotore
const R_out = 1.12;    // raggio esterno anelli
const R_in = 0.72;     // raggio interno anelli
const R_bar = 0.92;    // raggio posizionamento sbarre (interno agli anelli)
const rShaft = 0.20;   // raggio albero
const kProj = 0.34;    // fattore proiezione assonometrica (vista da sinistra-fronte)

const xShaftL = 0.42;
const xShaftR = 5.55;

function proj(x, y, z) {
  return [x + kProj * z, yC + y];
}

function ringPt(x, r, deg) {
  const t = rad(deg);
  return proj(x, r * Math.sin(t), r * Math.cos(t));
}

function arcPts(x, r, deg0, deg1, n) {
  const pts = [];
  for (let i = 0; i <= n; i++) {
    pts.push(ringPt(x, r, lerp(deg0, deg1, i / n)));
  }
  return pts;
}

function strokePath(pts, style) {
  for (let i = 0; i < pts.length - 1; i++) {
    line(pts[i][0], pts[i][1], pts[i + 1][0], pts[i + 1][1], style);
  }
}

// Disegna una fascia cilindrica tra x0 e x1 a raggio r per deg in [deg0, deg1]
function drawCylBand(x0, x1, r, deg0, deg1, fillCol, strokeCol, w) {
  const n = 24;
  const p0 = arcPts(x0, r, deg0, deg1, n);
  const p1 = arcPts(x1, r, deg1, deg0, n);
  polygon(p0.concat(p1), { fill: fillCol, stroke: fillCol, width: 0.2 });
  strokePath(p0, { stroke: strokeCol, width: w });
  strokePath(p1, { stroke: strokeCol, width: w });
  line(p0[0][0], p0[0][1], p1[p1.length - 1][0], p1[p1.length - 1][1], { stroke: strokeCol, width: w });
  line(p0[p0.length - 1][0], p0[p0.length - 1][1], p1[0][0], p1[0][1], { stroke: strokeCol, width: w });
}

// Disegna metà corona circolare piana ad ascissa x tra R_in e R_out
function drawAnnulusHalf(x, deg0, deg1, fillCol, strokeCol, w) {
  const n = 24;
  const outer = arcPts(x, R_out, deg0, deg1, n);
  const inner = arcPts(x, R_in, deg1, deg0, n);
  polygon(outer.concat(inner), { fill: fillCol, stroke: fillCol, width: 0.2 });
  strokePath(outer, { stroke: strokeCol, width: w });
  strokePath(inner, { stroke: strokeCol, width: w });
}

// Disegna una sbarra elicoidale (skewed) sulla superficie cilindrica di raggio R_bar
function drawSkewBar(deg1, deg2, x0, x1, halfW, fillCol, strokeCol, w) {
  const m = 12;
  const center = [];
  for (let i = 0; i <= m; i++) {
    const u = i / m;
    const x = lerp(x0, x1, u);
    const t = rad(lerp(deg1, deg2, u));
    center.push(proj(x, R_bar * Math.sin(t), R_bar * Math.cos(t)));
  }
  const upper = [];
  const lower = [];
  for (let i = 0; i <= m; i++) {
    const pPrev = center[Math.max(0, i - 1)];
    const pNext = center[Math.min(m, i + 1)];
    const dx = pNext[0] - pPrev[0];
    const dy = pNext[1] - pPrev[1];
    const len = Math.hypot(dx, dy) || 1;
    const nx = -dy / len;
    const ny = dx / len;
    upper.push([center[i][0] + nx * halfW, center[i][1] + ny * halfW]);
    lower.push([center[i][0] - nx * halfW, center[i][1] - ny * halfW]);
  }
  lower.reverse();
  polygon(upper.concat(lower), { fill: fillCol, stroke: strokeCol, width: w });
}

// Preparazione delle 12 sbarre equispaziate con skewing di 22°
const N_BARS = 12;
const SKEW_DEG = 22;
const backBars = [];
const frontBars = [];
for (let i = 0; i < N_BARS; i++) {
  const a1 = -75 + i * (360 / N_BARS);
  const a2 = a1 + SKEW_DEG;
  const zMid = Math.cos(rad((a1 + a2) / 2));
  const item = { a1, a2, zMid };
  if (zMid < 0) backBars.push(item);
  else frontBars.push(item);
}
backBars.sort((a, b) => a.zMid - b.zMid);
frontBars.sort((a, b) => a.zMid - b.zMid);

// 1. Metà posteriore dell'anello destro (z <= 0)
drawCylBand(xR, xR + tRing, R_in, 90, 270, C_RING_BORE, C_BLUE, 0.75);
drawAnnulusHalf(xR, 90, 270, C_RING_FACE, C_BLUE, 0.9);

// 2. Sbarre posteriori (dietro l'albero)
for (const b of backBars) {
  drawSkewBar(b.a1, b.a2, xL + tRing * 0.55, xR + tRing * 0.05, 0.058, C_BAR_BACK, C_BLUE_BACK, 0.7);
}

// 3. Albero centrale e tratto sporgente destro (continuo, davanti alle sbarre posteriori)
const rightCap = arcPts(xShaftR, rShaft, -90, 90, 16);
const shaftBodyR = [[xL, yC - rShaft]].concat(rightCap).concat([[xL, yC + rShaft]]);
polygon(shaftBodyR, { fill: C_SHAFT, stroke: C_SHAFT, width: 0.2 });
line(xL, yC + rShaft, xShaftR, yC + rShaft, { stroke: C_BLK, width: 0.85 });
line(xL, yC - rShaft, xShaftR, yC - rShaft, { stroke: C_BLK, width: 0.85 });
strokePath(rightCap, { stroke: C_BLK, width: 0.85 });

// 4. Metà anteriore dell'anello destro (z >= 0, davanti all'albero)
drawCylBand(xR, xR + tRing, R_out, -90, 90, C_RING_SIDE, C_BLUE, 0.9);
drawAnnulusHalf(xR, -90, 90, C_RING_FACE, C_BLUE, 0.95);

// 5. Sbarre anteriori (davanti all'albero, intestate sulla faccia interna dell'anello destro)
for (const b of frontBars) {
  drawSkewBar(b.a1, b.a2, xL + tRing * 0.55, xR, 0.062, C_BAR_FRONT, C_BLUE, 0.85);
}

// 6. Metà posteriore dell'anello sinistro (z <= 0, dietro al tratto sinistro dell'albero)
drawCylBand(xL, xL + tRing, R_in, 90, 270, C_RING_BORE, C_BLUE, 0.75);
drawAnnulusHalf(xL, 90, 270, C_RING_FACE, C_BLUE, 0.95);

// 7. Tratto sporgente sinistro dell'albero (si raccorda senza cuciture all'albero centrale)
polygon([
  [xShaftL, yC - rShaft],
  [xL + 0.08, yC - rShaft],
  [xL + 0.08, yC + rShaft],
  [xShaftL, yC + rShaft]
], { fill: C_SHAFT, stroke: C_SHAFT, width: 0.2 });
line(xShaftL, yC + rShaft, xL + 0.08, yC + rShaft, { stroke: C_BLK, width: 0.85 });
line(xShaftL, yC - rShaft, xL + 0.08, yC - rShaft, { stroke: C_BLK, width: 0.85 });
polygon(arcPts(xShaftL, rShaft, 0, 360, 24), { fill: C_SHAFT_CAP, stroke: C_BLK, width: 0.85 });

// 8. Metà anteriore dell'anello sinistro (z >= 0, in primo piano)
drawCylBand(xL, xL + tRing, R_out, -90, 90, C_RING_SIDE, C_BLUE, 0.95);
drawAnnulusHalf(xL, -90, 90, C_RING_FACE, C_BLUE, 1.0);

// Asse di rotazione (tratto-punto)
line(xShaftL - 0.24, yC, xShaftR + 0.24, yC, { stroke: C_GRAY, width: 0.55, dash: "dash-dotted" });

// Titolo e didascalie pannello sinistro (ben distanziati, zero compenetrazioni)
label("Rotore a gabbia di scoiattolo", 2.95, 3.92, { anchor: "center", size: 9, color: C_BLK });

arrow([2.95, 3.36], [2.72, 2.95], { stroke: C_RED, width: 0.65, headSize: 0.11 });
label("Sbarre inclinate (skewing)", 3.05, 3.52, { anchor: "center", size: 8, color: C_RED });

arrow([2.35, 0.48], [1.42, 0.96], { stroke: C_BLUE, width: 0.65, headSize: 0.11 });
arrow([3.55, 0.48], [4.52, 0.96], { stroke: C_BLUE, width: 0.65, headSize: 0.11 });
label("Anelli di cortocircuito", 2.95, 0.30, { anchor: "center", size: 8.5, color: C_BLUE });

arrow([5.36, 2.66], [5.28, 2.28], { stroke: C_GRAY, width: 0.65, headSize: 0.10 });
label("Albero", 5.38, 2.82, { anchor: "center", size: 8, color: C_GRAY });

// Separatore verticale discreto
line(6.15, 0.20, 6.15, 4.00, { stroke: "#cbd5e1", width: 0.6, dash: "dashed" });

// ==========================================================
// PANNELLO DESTRO: Morsettiera statorica Y e Delta
// ==========================================================
function drawTerminalBoard(x0, y0, title, mode) {
  const W = 2.95;
  const H = 2.00;
  rect(x0, y0, W, H, { fill: C_BG, stroke: C_BLK, width: 0.85 });
  label(title, x0 + W / 2, y0 + H + 0.42, { anchor: "center", size: 8.5, color: C_BLK });

  const xs = [x0 + 0.57, x0 + 1.475, x0 + 2.38];
  const yTop = y0 + 1.40;
  const yBot = y0 + 0.58;

  // Barrette (ponticelli) in rame disegnate sotto i morsetti
  const bw = 0.26;
  if (mode === "Y") {
    rect(xs[0] - bw / 2, yTop - bw / 2, xs[2] - xs[0] + bw, bw, { fill: "#f5cfc0", stroke: C_RED, width: 0.9 });
  } else {
    for (const x of xs) {
      rect(x - bw / 2, yBot - bw / 2, bw, yTop - yBot + bw, { fill: "#f5cfc0", stroke: C_RED, width: 0.9 });
    }
  }

  // Linee di alimentazione L1, L2, L3 dal basso fino al centro dei morsetti inferiori
  const phases = ["L_1", "L_2", "L_3"];
  for (let i = 0; i < 3; i++) {
    line(xs[i], yBot, xs[i], y0 - 0.44, { stroke: C_BLUE, width: 0.95 });
    label("$" + phases[i] + "$", xs[i], y0 - 0.62, { anchor: "center", size: 8, color: C_BLUE });
  }

  // 6 morsetti con perno centrale
  const topNames = ["W_2", "U_2", "V_2"];
  const botNames = ["U_1", "V_1", "W_1"];
  for (let i = 0; i < 3; i++) {
    circle(xs[i], yTop, 0.105, { fill: "#ffffff", stroke: C_BLK, width: 0.9 });
    circle(xs[i], yTop, 0.032, { fill: C_BLK, stroke: C_BLK, width: 0.4 });

    circle(xs[i], yBot, 0.105, { fill: "#ffffff", stroke: C_BLK, width: 0.9 });
    circle(xs[i], yBot, 0.032, { fill: C_BLK, stroke: C_BLK, width: 0.4 });

    label("$" + topNames[i] + "$", xs[i], yTop + 0.30, { anchor: "center", size: 8, color: C_BLK });
    label("$" + botNames[i] + "$", xs[i] + 0.28, yBot - 0.25, { anchor: "center", size: 7.8, color: C_BLK });
  }
}

label("Morsettiera statorica (6 morsetti)", 9.85, 3.92, { anchor: "center", size: 9, color: C_BLK });
drawTerminalBoard(6.55, 1.04, "Stella ($Y$): $V_f = V / sqrt(3)$", "Y");
drawTerminalBoard(10.15, 1.04, "Triangolo ($Delta$): $V_f = V$", "D");
```)
