// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Griglia 2x2 dei 4 schemi fondamentali dell'asta di Eulero con deformata e punti di flesso
const ST_BOX = { stroke: "#cbd5e1", width: 0.65, fill: "#f8fafc" };
const ST_BAR = { stroke: "#334155", width: 1.0 };
const ST_DEF = { stroke: "#1f4e8c", width: 1.4, dash: [4.5, 2.5] };
const ST_SUP = { stroke: "black", width: 0.9, fill: "white" };
const ST_HATCH = { stroke: "#334155", width: 0.55 };
const ST_LOAD = { stroke: "#8c3824", width: 1.35, headSize: 0.17, headAngle: 22 };
const ST_DIM = { stroke: "#1f4e8c", width: 0.7, head: "both", headSize: 0.12, headAngle: 20 };
const ST_EXT = { stroke: "#94a3b8", width: 0.5, dash: [2, 2] };

function drawGround(x, y0, y1, sideRight) {
  line(x, y0, x, y1, { stroke: "black", width: 1.0 });
  const n = 5;
  const dx = sideRight ? 0.15 : -0.15;
  const dy = -0.12;
  for (let i = 0; i <= n; i++) {
    const yy = y0 + (y1 - y0) * (i / n);
    line(x, yy, x + dx, yy + dy, ST_HATCH);
  }
}

function drawRoller(cx, cy) {
  circle([cx, cy], 0.06, ST_SUP);
  polygon([[cx, cy - 0.06], [cx - 0.14, cy - 0.25], [cx + 0.14, cy - 0.25]], ST_SUP);
  line(cx - 0.20, cy - 0.30, cx + 0.20, cy - 0.30, { stroke: "black", width: 0.85 });
  for (let i = -1; i <= 1; i++) {
    line(cx + i * 0.12, cy - 0.30, cx + i * 0.12 - 0.08, cy - 0.40, ST_HATCH);
  }
}

function drawPin(cx, cy) {
  circle([cx, cy], 0.06, ST_SUP);
  polygon([[cx, cy - 0.06], [cx - 0.14, cy - 0.27], [cx + 0.14, cy - 0.27]], ST_SUP);
  line(cx - 0.20, cy - 0.27, cx + 0.20, cy - 0.27, { stroke: "black", width: 0.85 });
  for (let i = -1; i <= 1; i++) {
    line(cx + i * 0.12, cy - 0.27, cx + i * 0.12 - 0.08, cy - 0.37, ST_HATCH);
  }
}

function drawDoublePendulum(cx, cy) {
  // Doppio pendolo orizzontale (impedisce v e rotazione, permette traslazione assiale x)
  line(cx, cy - 0.20, cx, cy + 0.20, { stroke: "black", width: 0.95 });
  line(cx - 0.24, cy + 0.12, cx, cy + 0.12, { stroke: "black", width: 0.8 });
  line(cx - 0.24, cy - 0.12, cx, cy - 0.12, { stroke: "black", width: 0.8 });
  circle([cx - 0.24, cy + 0.12], 0.045, ST_SUP);
  circle([cx - 0.24, cy - 0.12], 0.045, ST_SUP);
  circle([cx, cy + 0.12], 0.045, ST_SUP);
  circle([cx, cy - 0.12], 0.045, ST_SUP);
  line(cx - 0.26, cy - 0.22, cx - 0.26, cy + 0.22, { stroke: "black", width: 0.85 });
  for (let i = -1; i <= 1; i++) {
    line(cx - 0.26, cy + i * 0.14, cx - 0.38, cy + i * 0.14 - 0.08, ST_HATCH);
  }
}

function drawCurve(pts, st) {
  polyline(pts, st);
}

const W = 6.2;
const H = 3.25;
const gapX = 0.5;
const gapY = 0.45;

// Coordinate centri dei 4 riquadri
const panels = [
  { cx: -(W / 2 + gapX / 2), cy:  (H / 2 + gapY / 2), id: 1 },
  { cx:  (W / 2 + gapX / 2), cy:  (H / 2 + gapY / 2), id: 2 },
  { cx: -(W / 2 + gapX / 2), cy: -(H / 2 + gapY / 2), id: 3 },
  { cx:  (W / 2 + gapX / 2), cy: -(H / 2 + gapY / 2), id: 4 },
];

for (const p of panels) {
  rect(p.cx - W / 2, p.cy - H / 2, W, H, ST_BOX);
  const yBar = p.cy + 0.22;
  const x0 = p.cx - 1.55;
  const L = 3.35;
  const x1 = x0 + L;

  // Asta indeformata e carico P_cr a sinistra
  line(x0, yBar, x1, yBar, ST_BAR);
  arrow([x0 - 0.92, yBar], [x0 - 0.12, yBar], ST_LOAD);
  label("$P_\"cr\"$", [x0 - 0.72, yBar + 0.32], { anchor: "center", size: 9.2, color: "#8c3824" });

  // Deformata tratteggiata e vincoli specifici
  const pts = [];
  const N = 48;
  const amp = 0.56;

  if (p.id === 1) {
    // 1) Appoggio e cerniera: l0 = l
    for (let i = 0; i <= N; i++) {
      const u = i / N;
      pts.push([x0 + u * L, yBar + amp * Math.sin(Math.PI * u)]);
    }
    drawCurve(pts, ST_DEF);
    drawRoller(x0, yBar);
    drawPin(x1, yBar);
    circle([x0, yBar], 0.055, { fill: "#1f4e8c", stroke: null });
    circle([x1, yBar], 0.055, { fill: "#1f4e8c", stroke: null });

    // Quota l0 = l
    const yQ = yBar + 0.85;
    line(x0, yBar, x0, yQ + 0.12, ST_EXT);
    line(x1, yBar, x1, yQ + 0.12, ST_EXT);
    arrow([x0, yQ], [x1, yQ], ST_DIM);
    label("$l_0 = l$", [(x0 + x1) / 2, yQ + 0.26], { anchor: "center", size: 9.2, color: "#1f4e8c" });

    label("1. Appoggio e cerniera", [p.cx, p.cy - 0.55], { anchor: "center", size: 9.5 });
    label("$l_0 = l , quad P_\"cr\" = (pi^2 E I_z) / l^2$", [p.cx, p.cy - 1.12], { anchor: "center", size: 9.5 });
  }

  if (p.id === 2) {
    // 2) Incastro ed estremo libero: l0 = 2l
    for (let i = 0; i <= N; i++) {
      const u = i / N;
      pts.push([x0 + u * L, yBar + amp * (1 - Math.sin((Math.PI / 2) * u))]);
    }
    drawCurve(pts, ST_DEF);
    drawGround(x1, yBar - 0.36, yBar + 0.36, true);
    circle([x0, yBar + amp], 0.055, { fill: "#1f4e8c", stroke: null });

    // Quota l
    const yQ = yBar + 0.85;
    line(x0, yBar + amp, x0, yQ + 0.12, ST_EXT);
    line(x1, yBar, x1, yQ + 0.12, ST_EXT);
    arrow([x0, yQ], [x1, yQ], ST_DIM);
    label("$l = l_0 / 2$", [(x0 + x1) / 2, yQ + 0.26], { anchor: "center", size: 9.2, color: "#1f4e8c" });

    label("2. Incastro ed estremo libero", [p.cx, p.cy - 0.55], { anchor: "center", size: 9.5 });
    label("$l_0 = 2 l , quad P_\"cr\" = (pi^2 E I_z) / (4 l^2)$", [p.cx, p.cy - 1.12], { anchor: "center", size: 9.5 });
  }

  if (p.id === 3) {
    // 3) Appoggio e incastro: l0 = l / sqrt(2)
    const k = 4.493409;
    const raw = [];
    let maxVal = 0;
    for (let i = 0; i <= N; i++) {
      const u = i / N;
      const val = Math.sin(k * u) - k * u * Math.cos(k);
      if (Math.abs(val) > maxVal) maxVal = Math.abs(val);
      raw.push([u, val]);
    }
    for (const [u, val] of raw) {
      pts.push([x0 + u * L, yBar + (amp * val) / maxVal]);
    }
    drawCurve(pts, ST_DEF);
    drawRoller(x0, yBar);
    drawGround(x1, yBar - 0.36, yBar + 0.36, true);

    // Punti di flesso: u = 0 e u = pi / k (~ 0.699)
    const uF = Math.PI / k;
    const xF = x0 + uF * L;
    const yF = yBar + (amp * (-k * uF * Math.cos(k))) / maxVal;
    circle([x0, yBar], 0.055, { fill: "#1f4e8c", stroke: null });
    circle([xF, yF], 0.055, { fill: "#1f4e8c", stroke: null });

    const yQ = yBar + 0.85;
    line(x0, yBar, x0, yQ + 0.12, ST_EXT);
    line(xF, yF, xF, yQ + 0.12, ST_EXT);
    arrow([x0, yQ], [xF, yQ], ST_DIM);
    label("$l_0 approx l / sqrt(2)$", [(x0 + xF) / 2, yQ + 0.26], { anchor: "center", size: 9.0, color: "#1f4e8c" });

    label("3. Appoggio e incastro", [p.cx, p.cy - 0.55], { anchor: "center", size: 9.5 });
    label("$l_0 approx l / sqrt(2) , quad P_\"cr\" approx (2 pi^2 E I_z) / l^2$", [p.cx, p.cy - 1.12], { anchor: "center", size: 9.5 });
  }

  if (p.id === 4) {
    // 4) Doppio pendolo e incastro: l0 = l / 2
    for (let i = 0; i <= N; i++) {
      const u = i / N;
      pts.push([x0 + u * L, yBar + (amp / 2) * (1 - Math.cos(2 * Math.PI * u))]);
    }
    drawCurve(pts, ST_DEF);
    drawDoublePendulum(x0, yBar);
    drawGround(x1, yBar - 0.36, yBar + 0.36, true);

    // Punti di flesso a u = 0.25 e u = 0.75
    const xF1 = x0 + 0.25 * L;
    const xF2 = x0 + 0.75 * L;
    const yF = yBar + amp / 2;
    circle([xF1, yF], 0.055, { fill: "#1f4e8c", stroke: null });
    circle([xF2, yF], 0.055, { fill: "#1f4e8c", stroke: null });

    const yQ = yBar + 0.85;
    line(xF1, yF, xF1, yQ + 0.12, ST_EXT);
    line(xF2, yF, xF2, yQ + 0.12, ST_EXT);
    arrow([xF1, yQ], [xF2, yQ], ST_DIM);
    label("$l_0 = l / 2$", [(xF1 + xF2) / 2, yQ + 0.26], { anchor: "center", size: 9.2, color: "#1f4e8c" });

    label("4. Doppio pendolo e incastro", [p.cx, p.cy - 0.55], { anchor: "center", size: 9.5 });
    label("$l_0 = l / 2 , quad P_\"cr\" = (4 pi^2 E I_z) / l^2$", [p.cx, p.cy - 1.12], { anchor: "center", size: 9.5 });
  }
}
```)
