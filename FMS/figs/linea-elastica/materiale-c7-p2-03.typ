// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Tre pannelli affiancati per la sovrapposizione degli effetti su trave appoggiata con sbalzo ABC
const ST_BOX = { stroke: "#cbd5e1", width: 0.6, fill: "#f8fafc" };
const ST_BAR = { stroke: "#64748b", width: 0.85 };
const ST_DEF = { stroke: "#1f4e8c", width: 1.45 };
const ST_RIGID = { stroke: "#1f4e8c", width: 1.45, dash: [4, 2] };
const ST_SUP = { stroke: "black", width: 0.8, fill: "white" };
const ST_LOAD = { stroke: "#8c3824", width: 1.2, headSize: 0.14, headAngle: 22 };
const ST_DIM = { stroke: "#2e6b3e", width: 0.75, head: "both", headSize: 0.11, headAngle: 20 };

function drawRoller(cx, cy) {
  circle([cx, cy], 0.05, ST_SUP);
  polygon([[cx, cy - 0.05], [cx - 0.12, cy - 0.22], [cx + 0.12, cy - 0.22]], ST_SUP);
  line(cx - 0.17, cy - 0.27, cx + 0.17, cy - 0.27, { stroke: "black", width: 0.75 });
}
function drawPin(cx, cy) {
  circle([cx, cy], 0.05, ST_SUP);
  polygon([[cx, cy - 0.05], [cx - 0.12, cy - 0.24], [cx + 0.12, cy - 0.24]], ST_SUP);
  line(cx - 0.17, cy - 0.24, cx + 0.17, cy - 0.24, { stroke: "black", width: 0.75 });
}
function drawWall(x, y) {
  line(x, y - 0.30, x, y + 0.30, { stroke: "black", width: 0.95 });
  for (let i = 0; i <= 4; i++) {
    const yy = y - 0.28 + 0.56 * (i / 4);
    line(x, yy, x - 0.12, yy - 0.09, { stroke: "#334155", width: 0.5 });
  }
}

const W = 4.4, H = 2.65, gap = 0.35;
const cxs = [-(W + gap), 0, (W + gap)];
const y0 = 0.05;

// --- Pannello 1: Solo F1 in mezzeria di AB ---
{
  const cx = cxs[0];
  rect(cx - W / 2, -H / 2, W, H, ST_BOX);
  const xA = cx - 1.75, xB = cx + 0.55, xC = cx + 1.70;
  line(xA, y0, xC, y0, ST_BAR);
  drawRoller(xA, y0); drawPin(xB, y0);

  const xM = (xA + xB) / 2;
  arrow([xM, y0 + 0.68], [xM, y0 + 0.04], ST_LOAD);
  label("$F_1$", [xM + 0.24, y0 + 0.50], { anchor: "center", size: 9, color: "#8c3824" });

  // Deformata AB (verso il basso, pendenza positiva in B -> sbalzo BC rettilineo in alto)
  const pts = [];
  for (let i = 0; i <= 32; i++) {
    const u = i / 32;
    const yy = y0 - 0.42 * Math.sin(Math.PI * u);
    pts.push([xA + u * (xB - xA), yy]);
  }
  polyline(pts, ST_DEF);
  const yC1 = y0 + 0.52;
  line(xB, y0, xC, yC1, ST_RIGID);
  arrow([xC, y0], [xC, yC1], ST_DIM);

  label("$A$", [xA - 0.14, y0 + 0.22], { anchor: "center", size: 8.5 });
  label("$B$", [xB - 0.05, y0 - 0.42], { anchor: "center", size: 8.5 });
  label("$C$", [xC + 0.15, y0 - 0.14], { anchor: "center", size: 8.5 });
  label("$v_1$", [xC + 0.22, (y0 + yC1) / 2], { anchor: "center", size: 9, color: "#2e6b3e" });
  label("(1) Solo $F_1$ ($theta_(B,1)$)", [cx, -H / 2 + 0.28], { anchor: "center", size: 8.6 });
}

// --- Pannello 2: Coppia di trasporto MB = F2*a su AB ---
{
  const cx = cxs[1];
  rect(cx - W / 2, -H / 2, W, H, ST_BOX);
  const xA = cx - 1.75, xB = cx + 0.55, xC = cx + 1.70;
  line(xA, y0, xC, y0, ST_BAR);
  drawRoller(xA, y0); drawPin(xB, y0);

  // Coppia oraria MB in B
  arcArrow(xB, y0, 0.34, 145, 25, ST_LOAD);
  label("$M_B$", [xB - 0.32, y0 + 0.48], { anchor: "center", size: 8.8, color: "#8c3824" });

  // Deformata AB verso l'alto, sbalzo BC rettilineo in basso
  const pts = [];
  for (let i = 0; i <= 32; i++) {
    const u = i / 32;
    const yy = y0 + 0.35 * (u - Math.pow(u, 3)) * 2.6;
    pts.push([xA + u * (xB - xA), yy]);
  }
  polyline(pts, ST_DEF);
  const yC2 = y0 - 0.58;
  line(xB, y0, xC, yC2, ST_RIGID);
  arrow([xC, y0], [xC, yC2], ST_DIM);

  label("$A$", [xA - 0.14, y0 + 0.22], { anchor: "center", size: 8.5 });
  label("$B$", [xB - 0.22, y0 - 0.38], { anchor: "center", size: 8.5 });
  label("$C$", [xC + 0.15, y0 + 0.16], { anchor: "center", size: 8.5 });
  label("$v_2$", [xC + 0.22, (y0 + yC2) / 2], { anchor: "center", size: 9, color: "#2e6b3e" });
  label("(2) Coppia $M_B = F_2 a$ ($theta_(B,2)$)", [cx, -H / 2 + 0.28], { anchor: "center", size: 8.6 });
}

// --- Pannello 3: Sbalzo BC come mensola con F2 ---
{
  const cx = cxs[2];
  rect(cx - W / 2, -H / 2, W, H, ST_BOX);
  const xB = cx - 0.85, xC = cx + 1.15;
  line(xB, y0, xC, y0, ST_BAR);
  drawWall(xB, y0);

  arrow([xC, y0 + 0.65], [xC, y0 + 0.04], ST_LOAD);
  label("$F_2$", [xC + 0.26, y0 + 0.45], { anchor: "center", size: 9, color: "#8c3824" });

  const pts = [];
  for (let i = 0; i <= 24; i++) {
    const u = i / 24;
    const yy = y0 - 0.58 * (3 * u * u - u * u * u) / 2;
    pts.push([xB + u * (xC - xB), yy]);
  }
  polyline(pts, ST_DEF);
  const yC3 = y0 - 0.58;
  arrow([xC, y0], [xC, yC3], ST_DIM);

  label("$B$", [xB - 0.26, y0 + 0.36], { anchor: "center", size: 8.5 });
  label("$C$", [xC - 0.18, y0 + 0.18], { anchor: "center", size: 8.5 });
  label("$v_3$", [xC + 0.26, (y0 + yC3) / 2], { anchor: "center", size: 9, color: "#2e6b3e" });
  label("(3) Mensola $B C$ con $F_2$", [cx, -H / 2 + 0.28], { anchor: "center", size: 8.6 });
}
```)
