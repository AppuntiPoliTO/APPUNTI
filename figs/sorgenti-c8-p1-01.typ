// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Due pannelli: sinistra = rotore a gabbia di scoiattolo con skewing; destra = morsettiera Y e Delta
const C_BLK = "#000000";
const C_BLUE = "#1f4e8c";
const C_RED = "#8c3824";
const C_GREEN = "#2e6b3e";
const C_GRAY = "#666666";
const C_CORE = "#e6e6e6";
const C_BAR = "#d0e1f9";
const C_BG = "#f8fafc";

// ==========================================================
// PANNELLO SINISTRO: Rotore a gabbia di scoiattolo (skewing)
// ==========================================================
const xL = 1.15;
const xR = 4.65;
const yC = 2.05;
const ry = 1.18;
const rx = 0.38;

// Albero
rect(xL - 0.95, yC - 0.22, 0.95, 0.44, { fill: "#d8dee9", stroke: C_BLK, width: 0.8 });
rect(xR, yC - 0.22, 0.95, 0.44, { fill: "#d8dee9", stroke: C_BLK, width: 0.8 });
line(xL - 1.15, yC, xR + 1.15, yC, { stroke: C_GRAY, width: 0.5, dash: "dash-dotted" });

// Corpo cilindrico stilizzato (ellisse destra + fascia)
function ellipsePts(cx, cy, a, b, deg0, deg1, n) {
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const t = rad(lerp(deg0, deg1, i / n));
    pts.push([cx + a * Math.cos(t), cy + b * Math.sin(t)]);
  }
  return pts;
}

// Anello posteriore destro
polygon(ellipsePts(xR, yC, rx, ry, 0, 360, 48), { fill: C_BAR, stroke: C_BLUE, width: 1.0 });
polygon(ellipsePts(xR, yC, rx * 0.55, ry * 0.58, 0, 360, 36), { fill: "#ffffff", stroke: C_BLUE, width: 0.7 });

// Sbarre inclinate (skewing) tra anello sinistro e destro
const barAngles = [-72, -46, -20, 6, 32, 58, 82];
for (const a of barAngles) {
  const a1 = rad(a);
  const a2 = rad(a + 14); // inclinazione assiale (skewing)
  const p1 = [xL + rx * Math.cos(a1), yC + ry * Math.sin(a1)];
  const p2 = [xR + rx * Math.cos(a2), yC + ry * Math.sin(a2)];
  const w = 0.085;
  polygon([
    [p1[0], p1[1] - w],
    [p2[0], p2[1] - w],
    [p2[0], p2[1] + w],
    [p1[0], p1[1] + w]
  ], { fill: C_BAR, stroke: C_BLUE, width: 0.85 });
}

// Anello anteriore sinistro (in primo piano)
polygon(ellipsePts(xL, yC, rx, ry, 0, 360, 48), { fill: C_BAR, stroke: C_BLUE, width: 1.05 });
polygon(ellipsePts(xL, yC, rx * 0.52, ry * 0.55, 0, 360, 36), { fill: "#d8dee9", stroke: C_BLK, width: 0.8 });

// Quote e didascalie pannello sinistro
label("Rotore a gabbia di scoiattolo", (xL + xR) / 2, 3.85, { anchor: "center", size: 9, color: C_BLK });

arrow([1.65, 0.55], [xL + 0.05, yC - ry + 0.10], { stroke: C_BLUE, width: 0.65, headSize: 0.12 });
label("Anelli di cortocircuito", 2.05, 0.35, { anchor: "center", size: 8.5, color: C_BLUE });

arrow([3.20, 3.30], [2.85, yC + 0.65], { stroke: C_RED, width: 0.65, headSize: 0.12 });
label("Sbarre inclinate (skewing)", 3.25, 3.48, { anchor: "center", size: 8, color: C_RED });

label("Albero", xR + 0.62, yC - 0.54, { anchor: "center", size: 8, color: C_GRAY });

// Separatore verticale discreto
line(6.15, 0.20, 6.15, 4.00, { stroke: "#cbd5e1", width: 0.6, dash: "dashed" });

// ==========================================================
// PANNELLO DESTRO: Morsettiera statorica Y e Delta
// ==========================================================
function drawTerminalBoard(x0, y0, title, mode) {
  const W = 2.65, H = 1.90;
  rect(x0, y0, W, H, { fill: C_BG, stroke: C_BLK, width: 0.8 });
  label(title, x0 + W / 2, y0 + H + 0.36, { anchor: "center", size: 8.5, color: C_BLK });

  const xs = [x0 + 0.50, x0 + W / 2, x0 + W - 0.50];
  const yTop = y0 + 1.38;
  const yBot = y0 + 0.52;

  // Barrette in rame (prima dei morsetti)
  if (mode === "Y") {
    rect(xs[0] - 0.11, yTop - 0.11, xs[2] - xs[0] + 0.22, 0.22, { fill: "#f6d5c8", stroke: C_RED, width: 0.9 });
  } else {
    for (const x of xs) {
      rect(x - 0.11, yBot - 0.11, 0.22, yTop - yBot + 0.22, { fill: "#f6d5c8", stroke: C_RED, width: 0.9 });
    }
  }

  // Linee di alimentazione L1, L2, L3 dal basso
  const phases = ["L_1", "L_2", "L_3"];
  for (let i = 0; i < 3; i++) {
    line(xs[i], yBot - 0.12, xs[i], y0 - 0.42, { stroke: C_BLUE, width: 0.9 });
    label("$" + phases[i] + "$", xs[i], y0 - 0.58, { anchor: "center", size: 8, color: C_BLUE });
  }

  // 6 morsetti
  const topNames = ["W_2", "U_2", "V_2"];
  const botNames = ["U_1", "V_1", "W_1"];
  for (let i = 0; i < 3; i++) {
    circle(xs[i], yTop, 0.10, { fill: "white", stroke: C_BLK, width: 0.9 });
    circle(xs[i], yBot, 0.10, { fill: "white", stroke: C_BLK, width: 0.9 });
    label("$" + topNames[i] + "$", xs[i], yTop + 0.27, { anchor: "center", size: 8, color: C_BLK });
    label("$" + botNames[i] + "$", xs[i] + 0.25, yBot - 0.22, { anchor: "center", size: 7.8, color: C_BLK });
  }
}

label("Morsettiera statorica (6 morsetti)", 9.75, 3.85, { anchor: "center", size: 9, color: C_BLK });
drawTerminalBoard(6.65, 1.15, "Stella ($Y$): $V_f = V / sqrt(3)$", "Y");
drawTerminalBoard(10.05, 1.15, "Triangolo ($Delta$): $V_f = V$", "D");
```)
