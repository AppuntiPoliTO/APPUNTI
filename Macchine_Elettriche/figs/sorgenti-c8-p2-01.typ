// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_CURR = "#1f4e8c";
const C_VOLT = "#8c3824";
const C_POW = "#1f4e8c";
const C_LOSS = "#8c3824";
const C_DASH = "#666666";
const C_SANKEY = "#fff5cc";

const ST_WIRE = { stroke: C_BLACK, width: 1.0 };
const ST_COMP = { stroke: C_BLACK, width: 1.0, fill: "white" };
const ST_DASH = { stroke: C_DASH, width: 0.5, dash: "dashed" };
const ST_ARR_I = { stroke: C_CURR, width: 0.9, headSize: 0.14, headAngle: 24 };
const ST_ARR_V = { stroke: C_VOLT, width: 0.9, headSize: 0.14, headAngle: 24 };

// Quote principali (cm)
const yTop = 4.65;
const yBot = 2.55;
const ySplit = 4.08;
const yJoin = 2.82;
const yBranchMid = 3.30;

const xSankeyStart = 0.30;
const xTerm = 0.65;
const xRs1 = 1.28, xRs2 = 1.98;
const xXs1 = 2.24, xXs2 = 3.00;
const xNode = 3.45;
const xFe = 2.90, xXm = 4.00;
const xEs = 4.52;
const xGap = 5.20;
const xXr1 = 5.50, xXr2 = 6.26;
const xRr1 = 6.54, xRr2 = 7.24;
const xRight = 7.75;
const xMech = 8.05;

// Quote Sankey
const ySankeyTop = 2.15;
const h0 = 1.10;
const w1 = 0.20, w2 = 0.18, w3 = 0.18, w4 = 0.14;
const yBot0 = ySankeyTop - h0;
const yBot1 = yBot0 + w1;
const yBot2 = yBot1 + w2;
const yBot3 = yBot2 + w3;
const yBot4 = yBot3 + w4;
const xHeadBase = 8.95, xHeadTip = 9.48;

const losses = [
  { x0: 1.40, dxTop: 0.12, yLo: yBot0, yHi: yBot1, cx: 1.90, cy: 0.68, txt: "$P_(j s)$" },
  { x0: 2.65, dxTop: 0.12, yLo: yBot1, yHi: yBot2, cx: 3.15, cy: 0.88, txt: '$P_("fe")$' },
  { x0: 6.65, dxTop: 0.12, yLo: yBot2, yHi: yBot3, cx: 7.15, cy: 1.06, txt: "$P_(j r)$" },
  { x0: 8.05, dxTop: 0.10, yLo: yBot3, yHi: yBot4, cx: 8.48, cy: 1.24, txt: '$P_("av")$' }
];

// --- Helper geometrici ---
function coilH(x1, x2, y, n, a, b) {
  const L = x2 - x1;
  const tMax = 2 * Math.PI * n;
  const v = L / tMax;
  return parametric(
    t => [x1 + v * t + a * Math.sin(t), y + b * (1 - Math.cos(t))],
    0, tMax, { samples: 160, stroke: C_BLACK, width: 1.0 }
  );
}

function coilV(x, y1, y2, n, a, b) {
  const L = y2 - y1;
  const tMax = 2 * Math.PI * n;
  const v = L / tMax;
  return parametric(
    t => [x + b * (1 - Math.cos(t)), y1 + v * t + a * Math.sin(t)],
    0, tMax, { samples: 160, stroke: C_BLACK, width: 1.0 }
  );
}

function blockArrow(p1, p2, shaftW, headW, headLen) {
  const d = vsub(p2, p1);
  const len = vlen(d);
  const u = vnorm(d);
  const n = [-u[1], u[0]];
  const neck = vadd(p1, vmul(u, len - headLen));
  const sw = shaftW / 2;
  const hw = headW / 2;
  polygon([
    vadd(p1, vmul(n, sw)),
    vadd(neck, vmul(n, sw)),
    vadd(neck, vmul(n, hw)),
    p2,
    vsub(neck, vmul(n, hw)),
    vsub(neck, vmul(n, sw)),
    vsub(p1, vmul(n, sw))
  ], { fill: C_SANKEY, stroke: C_BLACK, width: 0.75, join: "miter" });
}

function sankeyCurveData(b) {
  const w = b.yHi - b.yLo;
  const u = [Math.SQRT1_2, -Math.SQRT1_2];
  const n = [Math.SQRT1_2, Math.SQRT1_2];
  const flare = 0.065;
  const headL = 0.16;
  const Lneck = [b.cx - 0.5 * w * n[0], b.cy - 0.5 * w * n[1]];
  const Rneck = [b.cx + 0.5 * w * n[0], b.cy + 0.5 * w * n[1]];
  const Lwing = [b.cx - (0.5 * w + flare) * n[0], b.cy - (0.5 * w + flare) * n[1]];
  const Rwing = [b.cx + (0.5 * w + flare) * n[0], b.cy + (0.5 * w + flare) * n[1]];
  const Tip = [b.cx + headL * u[0], b.cy + headL * u[1]];
  const dxSpan = b.cx - b.x0;
  const c1 = [b.x0 + 0.55 * dxSpan, b.yLo];
  const c2 = [Lneck[0] - 0.35 * dxSpan * u[0], Lneck[1] - 0.35 * dxSpan * u[1]];
  const d1 = [b.x0 + b.dxTop + 0.48 * (b.cx - (b.x0 + b.dxTop)), b.yHi];
  const d2 = [Rneck[0] - 0.32 * dxSpan * u[0], Rneck[1] - 0.32 * dxSpan * u[1]];
  return { Lneck, Rneck, Lwing, Rwing, Tip, c1, c2, d1, d2 };
}

// --- Livello 1: Diagramma di flusso delle potenze (Sankey) ---
const yPuMid = (yBot4 + ySankeyTop) / 2;
polygon([
  [xSankeyStart, yBot0],
  [losses[0].x0, yBot0], [losses[0].x0, yBot1],
  [losses[1].x0, yBot1], [losses[1].x0, yBot2],
  [losses[2].x0, yBot2], [losses[2].x0, yBot3],
  [losses[3].x0, yBot3], [losses[3].x0, yBot4],
  [xHeadBase, yBot4],
  [xHeadBase, yBot4 - 0.13],
  [xHeadTip, yPuMid],
  [xHeadBase, ySankeyTop + 0.13],
  [xHeadBase, ySankeyTop],
  [xSankeyStart, ySankeyTop]
], { fill: C_SANKEY, stroke: null });

for (const b of losses) {
  const g = sankeyCurveData(b);
  path({ fill: C_SANKEY, stroke: null })
    .moveTo(b.x0, b.yLo)
    .curveTo(g.c1[0], g.c1[1], g.c2[0], g.c2[1], g.Lneck[0], g.Lneck[1])
    .lineTo(g.Lwing[0], g.Lwing[1])
    .lineTo(g.Tip[0], g.Tip[1])
    .lineTo(g.Rwing[0], g.Rwing[1])
    .lineTo(g.Rneck[0], g.Rneck[1])
    .curveTo(g.d2[0], g.d2[1], g.d1[0], g.d1[1], b.x0 + b.dxTop, b.yHi)
    .lineTo(b.x0, b.yHi)
    .close();
}

polyline([
  [xSankeyStart, yBot0],
  [xSankeyStart, ySankeyTop],
  [xHeadBase, ySankeyTop],
  [xHeadBase, ySankeyTop + 0.13],
  [xHeadTip, yPuMid],
  [xHeadBase, yBot4 - 0.13],
  [xHeadBase, yBot4],
  [losses[3].x0 + losses[3].dxTop, yBot4]
], { stroke: C_BLACK, width: 0.9, join: "miter" });

line([xSankeyStart, yBot0], [losses[0].x0, yBot0], { stroke: C_BLACK, width: 0.9 });
line([losses[0].x0 + losses[0].dxTop, yBot1], [losses[1].x0, yBot1], { stroke: C_BLACK, width: 0.9 });
line([losses[1].x0 + losses[1].dxTop, yBot2], [losses[2].x0, yBot2], { stroke: C_BLACK, width: 0.9 });
line([losses[2].x0 + losses[2].dxTop, yBot3], [losses[3].x0, yBot3], { stroke: C_BLACK, width: 0.9 });

for (const b of losses) {
  const g = sankeyCurveData(b);
  path({ stroke: C_BLACK, width: 0.9, join: "round" })
    .moveTo(b.x0, b.yLo)
    .curveTo(g.c1[0], g.c1[1], g.c2[0], g.c2[1], g.Lneck[0], g.Lneck[1])
    .lineTo(g.Lwing[0], g.Lwing[1])
    .lineTo(g.Tip[0], g.Tip[1])
    .lineTo(g.Rwing[0], g.Rwing[1])
    .lineTo(g.Rneck[0], g.Rneck[1])
    .curveTo(g.d2[0], g.d2[1], g.d1[0], g.d1[1], b.x0 + b.dxTop, b.yHi);
}

// --- Livello 2: Conduttori circuito equivalente ---
line([xTerm, yTop], [xRs1, yTop], ST_WIRE);
line([xRs2, yTop], [xXs1, yTop], ST_WIRE);
line([xXs2, yTop], [xXr1, yTop], ST_WIRE);
line([xXr2, yTop], [xRr1, yTop], ST_WIRE);
polyline([[xRr2, yTop], [xRight, yTop], [xRight, yBot], [xTerm, yBot]], ST_WIRE);

// Ramo magnetizzante in parallelo
line([xNode, yTop], [xNode, ySplit], ST_WIRE);
polyline([[xFe, yJoin], [xFe, ySplit], [xXm, ySplit], [xXm, yJoin]], ST_WIRE);
line([xFe, yJoin], [xXm, yJoin], ST_WIRE);
line([xNode, yJoin], [xNode, yBot], ST_WIRE);

// --- Livello 3: Componenti, nodi, morsetti e traferro ---
// Resistori (norma europea)
rect(xRs1, yTop - 0.13, xRs2 - xRs1, 0.26, ST_COMP);
rect(xFe - 0.12, yBranchMid - 0.32, 0.24, 0.64, ST_COMP);
rect(xRr1, yTop - 0.13, xRr2 - xRr1, 0.26, ST_COMP);
rect(xRight - 0.13, (yTop + yBot) / 2 - 0.37, 0.26, 0.74, ST_COMP);

// Reattanze (avvolgimenti)
coilH(xXs1, xXs2, yTop, 4, 0.052, 0.08);
coilV(xFe < xXm ? xXm : xFe, yBranchMid - 0.34, yBranchMid + 0.34, 4, 0.048, 0.075);
coilH(xXr1, xXr2, yTop, 4, 0.052, 0.08);

// Nodi e morsetti
for (const pt of [[xNode, yTop], [xNode, ySplit], [xNode, yJoin], [xNode, yBot]]) {
  circle(pt, 0.045, { fill: C_BLACK, stroke: null });
}
for (const pt of [[xTerm, yTop], [xTerm, yBot]]) {
  circle(pt, 0.055, { fill: "white", stroke: C_BLACK, width: 0.95 });
}

// Traferro (lasciato bianco, delimitato da tratteggio) e linea meccanica
rect(xGap - 0.04, yBot2 - 0.08, 0.08, 5.12 - (yBot2 - 0.08), { fill: "white", stroke: null });
line([xGap - 0.04, yBot2 - 0.08], [xGap - 0.04, 5.12], ST_DASH);
line([xGap + 0.04, yBot2 - 0.08], [xGap + 0.04, 5.12], ST_DASH);
line([xMech, yBot3 - 0.12], [xMech, 5.12], ST_DASH);

// --- Livello 4: Frecce di corrente, tensione e perdite ---
arrow([0.82, yTop], [1.10, yTop], ST_ARR_I);
arrow([xNode, 4.50], [xNode, 4.22], ST_ARR_I);
arrow([xFe, 3.98], [xFe, 3.72], ST_ARR_I);
arrow([xXm, 3.98], [xXm, 3.72], ST_ARR_I);
arrow([4.05, yTop], [4.45, yTop], ST_ARR_I);

arrow([xTerm, yBot + 0.12], [xTerm, yTop - 0.12], ST_ARR_V);
arrow([xEs, yBot + 0.12], [xEs, ySplit], ST_ARR_V);

blockArrow([(xRs1 + xRs2) / 2, yTop + 0.20], [(xRs1 + xRs2) / 2 + 0.24, yTop + 0.62], 0.11, 0.22, 0.14);
blockArrow([xFe - 0.20, yBranchMid - 0.14], [xFe - 0.64, yBranchMid - 0.40], 0.11, 0.22, 0.14);
blockArrow([(xRr1 + xRr2) / 2, yTop + 0.20], [(xRr1 + xRr2) / 2 + 0.24, yTop + 0.62], 0.11, 0.22, 0.14);

// --- Livello 5: Etichette ---
label('$V_(s,"fase")$', [xTerm + 0.13, (yTop + yBot) / 2], { anchor: "right", size: 9, color: C_VOLT });
label("$E_s$", [xEs + 0.12, (yBot + ySplit) / 2], { anchor: "right", size: 9, color: C_VOLT });

label("$I_s$", [0.96, yTop + 0.16], { anchor: "above", size: 9, color: C_CURR });
label("$I_0$", [xNode + 0.12, 4.36], { anchor: "right", size: 9, color: C_CURR });
label('$I_("fe")$', [xFe - 0.12, 3.85], { anchor: "left", size: 9, color: C_CURR });
label("$I_m$", [xXm - 0.12, 3.85], { anchor: "left", size: 9, color: C_CURR });
label("$I'_r$", [4.25, yTop + 0.16], { anchor: "above", size: 9, color: C_CURR });

label("$R_s$", [(xRs1 + xRs2) / 2, yTop - 0.28], { anchor: "below", size: 9, color: C_BLACK });
label("$X_s$", [(xXs1 + xXs2) / 2, yTop + 0.30], { anchor: "above", size: 9, color: C_BLACK });
label('$R_("fe")$', [xFe - 0.22, yBranchMid + 0.14], { anchor: "left", size: 9, color: C_BLACK });
label("$X_m$", [xXm - 0.15, yBranchMid], { anchor: "left", size: 9, color: C_BLACK });
label("$X'_r$", [(xXr1 + xXr2) / 2, yTop + 0.30], { anchor: "above", size: 9, color: C_BLACK });
label("$R'_r$", [(xRr1 + xRr2) / 2, yTop - 0.28], { anchor: "below", size: 9, color: C_BLACK });
label("$R'_r (1 - s) / s$", [xMech + 0.12, (yTop + yBot) / 2], { anchor: "right", size: 9, color: C_BLACK });

label("traferro", [xGap, 5.18], { anchor: "above", size: 8.5, color: C_BLACK });

label("$P_(j s)$", [(xRs1 + xRs2) / 2 + 0.28, yTop + 0.65], { anchor: "above-right", size: 9, color: C_LOSS });
label('$P_("fe")$', [xFe - 0.72, yBranchMid - 0.42], { anchor: "left", size: 9, color: C_LOSS });
label("$P_(j r)$", [(xRr1 + xRr2) / 2 + 0.28, yTop + 0.65], { anchor: "above-right", size: 9, color: C_LOSS });

label("$P_s$", [0.85, (yBot0 + ySankeyTop) / 2], { anchor: "center", size: 9, color: C_POW });
label("$P_t$", [4.15, (yBot2 + ySankeyTop) / 2], { anchor: "center", size: 9, color: C_POW });
label("$P_m$", [7.45, (yBot3 + ySankeyTop) / 2], { anchor: "center", size: 9, color: C_POW });
label("$P_u$", [8.70, yPuMid], { anchor: "center", size: 9, color: C_POW });

for (const b of losses) {
  const g = sankeyCurveData(b);
  label(b.txt, [g.Tip[0] + 0.04, g.Tip[1] - 0.06], { anchor: "below-right", size: 9, color: C_LOSS });
}
```)
