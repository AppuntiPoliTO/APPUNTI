// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
// --- Parametri ---
const xAxisMin = -0.35;
const xAxisMax = 6.6;
const yAxisMin = -0.35;
const yAxisMax = 4.6;

const xMinMeas = 1.25;
const xNom = 5.0;
const xConstMax = 5.45;
const xCurveMax = 5.42;

const yAv = 1.4;
const yNom = 3.9;
const yMinMeasTop = 2.75;
const yNomTop = 4.45;

const braceX = -0.05;
const braceW = 0.28;

const ST_AXIS = { stroke: "#000000", width: 0.5, head: "end", headSize: 0.13, headAngle: 24 };
const ST_CONST_DASH = { stroke: "#666666", width: 0.5, dash: "dashed" };
const ST_CONST_DASHDOT = { stroke: "#666666", width: 0.5, dash: "dash-dotted" };
const ST_BRACE = { stroke: "#000000", width: 0.5 };
const ST_CURVE = { stroke: "#2e6b3e", width: 0.9, dash: "dashed" };
const ST_DOT = { fill: "#8c3824", stroke: "#8c3824", width: 0.5 };

// --- Helper ---
function leftBrace(xRight, y0, y1, w, opts) {
  const xLeft = xRight - w;
  const xm = xRight - w * 0.5;
  const ym = (y0 + y1) * 0.5;
  const r = Math.min(0.14, (y1 - y0) * 0.16);
  const p = path(opts);
  p.moveTo(xRight, y0)
   .curveTo(xm, y0, xm, y0 + r * 0.35, xm, y0 + r)
   .lineTo(xm, ym - r)
   .curveTo(xm, ym - r * 0.35, xLeft, ym, xLeft, ym)
   .curveTo(xLeft, ym, xm, ym + r * 0.35, xm, ym + r)
   .lineTo(xm, y1 - r)
   .curveTo(xm, y1 - r * 0.35, xm, y1, xRight, y1);
  return p;
}

const pLoss = (x) => yAv + (yNom - yAv) * Math.pow(x / xNom, 2.6);
const dotXs = [xMinMeas, 1.72, 2.45, 3.15, 3.80, 4.30, 4.68, xNom, 5.26];

// --- Linee di costruzione ---
line(0, yAv, xConstMax, yAv, ST_CONST_DASHDOT);
line(0, yNom, xConstMax, yNom, ST_CONST_DASHDOT);
line(xMinMeas, 0, xMinMeas, yMinMeasTop, ST_CONST_DASH);
line(xNom, 0, xNom, yNomTop, ST_CONST_DASH);

// --- Assi ---
arrow(xAxisMin, 0, xAxisMax, 0, ST_AXIS);
arrow(0, yAxisMin, 0, yAxisMax, ST_AXIS);

// --- Curva caratteristica e punti sperimentali ---
plot(pLoss, 0, xCurveMax, { ...ST_CURVE, samples: 180 });
for (const xd of dotXs) {
  circle(xd, pLoss(xd), 0.065, ST_DOT);
}

// --- Graffe quote perdite ---
leftBrace(braceX, 0, yAv, braceW, ST_BRACE);
leftBrace(braceX, yAv, yNom, braceW, ST_BRACE);

// --- Etichette ---
label('$P space ["W"]$', [0, yAxisMax - 0.04], { anchor: "right", dx: 0.14, size: 9.5, color: "#000000" });
label("$0$", [0.16, 0], { anchor: "below", dy: -0.15, size: 9.5, color: "#000000" });
label("$V_(s 0)$", [xAxisMax - 0.06, 0], { anchor: "above-left", dx: -0.05, dy: 0.16, size: 9.5, color: "#000000" });
label('$V_(s 0, "min")$', [xMinMeas, 0], { anchor: "below", dy: -0.16, size: 9, color: "#475569" });
label('$V_(s N, "fase") = V_(s N) slash sqrt(3)$', [xNom, 0], { anchor: "below", dy: -0.16, size: 9.5, color: "#000000" });
label('$P_("av")$', [braceX - braceW, yAv * 0.5], { anchor: "left", dx: -0.16, size: 9.5, color: "#8c3824" });
label('$P_("fe,nom")$', [braceX - braceW, (yAv + yNom) * 0.5], { anchor: "left", dx: -0.16, size: 9.5, color: "#8c3824" });
label('$P_("av") + P_("fe")$', [2.55, 2.95], { anchor: "center", size: 9.5, color: "#2e6b3e" });
```)
