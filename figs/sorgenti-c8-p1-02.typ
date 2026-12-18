// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0.0;
const yTop = 2.60;

const xVs = 0.0;
const xTerm = 0.38;
const xIs = 0.66;
const xRs1 = 0.94;
const xRs2 = 1.58;
const xXs1 = 1.80;
const xXs2 = 2.54;

const xNode = 2.94;
const ySplitBot = 0.32;
const ySplitTop = 2.02;
const xRfe = 2.42;
const xXm = 3.46;
const xEs = 3.96;

const xIr = 3.68;
const xGap = 4.68;
const xXr1 = 5.02;
const xXr2 = 5.76;
const xRr1 = 6.02;
const xRr2 = 6.66;
const xLoad = 7.12;

const COL_CURR = "#1f4e8c";
const COL_VOLT = "#8c3824";
const COL_DASH = "#666666";

const ST_WIRE = { width: 1.0, stroke: "black", cap: "round", join: "round" };
const ST_RES = { width: 1.0, stroke: "black", fill: "white" };
const ST_COIL = { width: 1.0, stroke: "black", cap: "round", join: "round" };
const ARROW_OPTS = { width: 0.9, headSize: 0.14, headAngle: 24 };

// --- Helper componenti ---
function drawResistorH(cx, cy, w, h) {
  return rect(cx - w / 2, cy - h / 2, w, h, ST_RES);
}

function drawResistorV(cx, cy, w, h) {
  return rect(cx - w / 2, cy - h / 2, w, h, ST_RES);
}

function drawInductor(p1, p2) {
  const d = vsub(p2, p1);
  const L = vlen(d);
  const u = vnorm(d);
  const n = [-u[1], u[0]];
  const t0 = 0.20;
  const t1 = 3.80;
  const ampX = 0.26;
  const ampY = 0.11;
  const rawX = (t) => t - ampX * Math.sin(2 * Math.PI * t);
  const xStart = rawX(t0);
  const xEnd = rawX(t1);
  const yBase = ampY * (1 - Math.cos(2 * Math.PI * t0));
  const pts = [];
  const samples = 120;
  for (let i = 0; i <= samples; i++) {
    const t = lerp(t0, t1, i / samples);
    const lx = ((rawX(t) - xStart) / (xEnd - xStart)) * L;
    const ly = ampY * (1 - Math.cos(2 * Math.PI * t)) - yBase;
    pts.push(vadd(p1, vadd(vmul(u, lx), vmul(n, ly))));
  }
  polyline(pts, ST_COIL);
}

function drawCurrentOnWire(cx, cy, dx, dy) {
  arrow([cx - dx / 2, cy - dy / 2], [cx + dx / 2, cy + dy / 2], {
    ...ARROW_OPTS,
    stroke: COL_CURR
  });
}

function drawNode(x, y) {
  circle(x, y, 0.045, { fill: "black", stroke: null });
}

function drawTerminal(x, y) {
  circle(x, y, 0.05, { fill: "white", stroke: "black", width: 0.9 });
}

// --- Linea di costruzione traferro (Livello 1) ---
line([xGap, yBot - 0.28], [xGap, yTop + 0.44], {
  width: 0.6,
  stroke: COL_DASH,
  dash: "dashed"
});

// --- Conduttori (Livello 2) ---
polyline([[xTerm, yTop], [xRs1, yTop]], ST_WIRE);
line([xRs2, yTop], [xXs1, yTop], ST_WIRE);
line([xXs2, yTop], [xXr1, yTop], ST_WIRE);
line([xXr2, yTop], [xRr1, yTop], ST_WIRE);
polyline([[xRr2, yTop], [xLoad, yTop], [xLoad, yBot], [xTerm, yBot]], ST_WIRE);

line([xNode, yTop], [xNode, ySplitTop], ST_WIRE);
line([xNode, ySplitBot], [xNode, yBot], ST_WIRE);
polyline([[xRfe, ySplitTop], [xXm, ySplitTop]], ST_WIRE);
polyline([[xRfe, ySplitBot], [xXm, ySplitBot]], ST_WIRE);
line([xRfe, ySplitTop], [xRfe, ySplitBot], ST_WIRE);
line([xXm, ySplitTop], [xXm, 1.44], ST_WIRE);
line([xXm, 0.72], [xXm, ySplitBot], ST_WIRE);

// --- Componenti (Livello 3) ---
const rsBox = drawResistorH((xRs1 + xRs2) / 2, yTop, xRs2 - xRs1, 0.22);
drawInductor([xXs1, yTop], [xXs2, yTop]);

const rfeBox = drawResistorV(xRfe, 1.08, 0.22, 0.68);
drawInductor([xXm, 1.44], [xXm, 0.72]);

drawInductor([xXr1, yTop], [xXr2, yTop]);
const rrBox = drawResistorH((xRr1 + xRr2) / 2, yTop, xRr2 - xRr1, 0.22);
const loadBox = drawResistorV(xLoad, 1.30, 0.22, 0.72);

// --- Nodi e morsetti (Livello 4) ---
drawNode(xNode, yTop);
drawNode(xNode, yBot);
drawNode(xNode, ySplitTop);
drawNode(xNode, ySplitBot);
drawTerminal(xTerm, yTop);
drawTerminal(xTerm, yBot);

// --- Frecce di tensione e corrente (Livello 5) ---
arrow([xVs, yBot + 0.14], [xVs, yTop - 0.14], { ...ARROW_OPTS, stroke: COL_VOLT });
arrow([xEs, yBot + 0.14], [xEs, yTop - 0.14], { ...ARROW_OPTS, stroke: COL_VOLT });

drawCurrentOnWire(xIs, yTop, 0.22, 0);
drawCurrentOnWire(xNode, 2.31, 0, -0.22);
drawCurrentOnWire(xRfe, 1.77, 0, -0.22);
drawCurrentOnWire(xXm, 1.77, 0, -0.22);
drawCurrentOnWire(xIr, yTop, 0.22, 0);

// --- Etichette (Livello 6) ---
label('$overline(V)_(s,"fase")$', [xVs, (yBot + yTop) / 2 + 0.24], { anchor: "left", dx: -0.14, size: 8.5, color: COL_VOLT });
label('$= overline(V)_s / sqrt(3)$', [xVs, (yBot + yTop) / 2 - 0.24], { anchor: "left", dx: -0.14, size: 8, color: COL_VOLT });
label("$overline(I)_s$", [xIs, yTop], { anchor: "above", dy: 0.16, size: 9, color: COL_CURR });
label("$R_s$", rsBox.north, { anchor: "above", dy: 0.12, size: 9, color: "black" });
label("$X_(d s)$", [(xXs1 + xXs2) / 2, yTop + 0.14], { anchor: "above", dy: 0.12, size: 9, color: "black" });

label("$overline(I)_0$", [xNode, 2.31], { anchor: "right", dx: 0.14, size: 9, color: COL_CURR });
label('$overline(I)_("fe")$', [xRfe, 1.77], { anchor: "left", dx: -0.13, size: 9, color: COL_CURR });
label('$R_("fe")$', rfeBox.west, { anchor: "left", dx: -0.13, size: 9, color: "black" });
label("$overline(I)_m$", [xXm, 1.77], { anchor: "left", dx: -0.13, size: 9, color: COL_CURR });
label("$X_m$", [xXm - 0.08, 1.08], { anchor: "left", dx: -0.13, size: 9, color: "black" });
label("$overline(E)_s$", [xEs, (yBot + yTop) / 2], { anchor: "right", dx: 0.13, size: 9, color: COL_VOLT });

label("$overline(I)'_r$", [xIr, yTop], { anchor: "above", dy: 0.16, size: 9, color: COL_CURR });
label("traferro", [xGap, yTop + 0.48], { anchor: "above", dy: 0.08, size: 9, color: "black" });
label("$X'_(d r)$", [(xXr1 + xXr2) / 2, yTop + 0.14], { anchor: "above", dy: 0.12, size: 9, color: "black" });
label("$R'_r$", rrBox.north, { anchor: "above", dy: 0.12, size: 9, color: "black" });
label("$R'_r (1 - s)/s$", loadBox.east, { anchor: "right", dx: 0.14, size: 9, color: "black" });
```)
