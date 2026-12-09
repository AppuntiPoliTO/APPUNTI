// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.4cm, ```js
// --- Parametri e stili ---
const L = 4.6;
const x0 = 1.60;
const x1 = x0 + L;
const xMid = (x0 + x1) / 2;
const xCirc = 8.45;
const rCirc = 0.34;

const yT = 3.95;
const hT = 0.95;

const yM = 1.20;
const hMTop = 1.10;
const hMBot = hMTop / 2;

const C_MAIN = "#000000";
const C_DIAG_T = "#2e6b3e";
const C_FILL_T = "#e6f4ea";
const C_DIAG_M = "#1f4e8c";
const C_FILL_M = "#d0e1f9";
const C_REAC = "#1f4e8c";

const ST_BEAM = { stroke: C_MAIN, width: 1.5, cap: "butt" };
const ST_DIAG_T = { stroke: C_DIAG_T, width: 0.95, join: "round" };
const ST_FILL_T = { fill: C_FILL_T, stroke: null };
const ST_DIAG_M = { stroke: C_DIAG_M, width: 0.95, join: "round" };
const ST_FILL_M = { fill: C_FILL_M, stroke: null };
const ST_REAC = { stroke: C_REAC, width: 0.9, head: "end", headSize: 0.11, headAngle: 22 };
const ST_DIM = { stroke: C_MAIN, width: 0.5, head: "both", headSize: 0.11, headAngle: 22 };
const ST_LEAD = { stroke: C_MAIN, width: 0.5, head: "end", headSize: 0.11, headAngle: 22 };
const ST_CIRC = { stroke: C_MAIN, width: 0.6, fill: "white" };

// --- Diagramma del taglio T ---
polygon([[x0, yT], [x0, yT + hT], [xMid, yT]], ST_FILL_T);
polygon([[xMid, yT], [x1, yT - hT], [x1, yT]], ST_FILL_T);
line(x0, yT + hT, x1, yT - hT, ST_DIAG_T);
line(x0, yT, x1, yT, ST_BEAM);

// Quota luce l
const yDim = yT - 0.22;
arrow(x0 + 0.04, yDim, x1 - 0.05, yDim, ST_DIM);
label("$l$", xMid, yDim, { anchor: "below", dy: -0.15, size: 9, color: C_MAIN });

// Reazioni di taglio agli estremi
arrow(x0, yT, x0, yT + hT, ST_REAC);
arrow(x1, yT - hT, x1, yT, ST_REAC);

// Etichette taglio T
label("$+$", x0 + 0.18 * L, yT + 0.34 * hT, { anchor: "center", size: 9, color: C_MAIN });
label("$-$", x1 - 0.16 * L, yT - 0.50 * hT, { anchor: "center", size: 9, color: C_MAIN });
label("$(q l)/2$", x0, yT + hT / 2, { anchor: "left", dx: -0.16, size: 12, color: C_REAC });
label("$(q l)/2$", x1, yT - hT / 2, { anchor: "right", dx: 0.16, size: 12, color: C_REAC });

circle(xCirc, yT + 0.50, rCirc, ST_CIRC);
label("$T$", xCirc, yT + 0.50, { anchor: "center", size: 9, color: C_MAIN });

// --- Diagramma del momento flettente M ---
const mPts = [[x0, yM]];
for (const u of linspace(0, 1, 100)) {
  const x = x0 + u * L;
  const y = yM + hMTop * (1 - 6 * u * (1 - u));
  mPts.push([x, y]);
}
mPts.push([x1, yM]);

polygon(mPts, ST_FILL_M);
polyline(mPts, ST_DIAG_M);
line(x0, yM, x1, yM, ST_BEAM);

// Momenti di incastro agli estremi
const rArc = 0.82;
const yArc = yM + 0.28;
arcArrow(x0 + 0.12, yArc, rArc, 118, 238, ST_REAC);
arcArrow(x1 - 0.12, yArc, rArc, 62, -58, ST_REAC);

label("$(q l^2)/12$", x0 + 0.12 - rArc, yArc, { anchor: "left", dx: -0.16, size: 12, color: C_REAC });
label("$(q l^2)/12$", x1 - 0.12 + rArc, yArc, { anchor: "right", dx: 0.16, size: 12, color: C_REAC });

// Massimo momento in mezzeria
const pMax = [xMid, yM - hMBot];
const pLead = [xMid + 0.78, yM - hMBot - 0.26];
arrow(pMax, pLead, ST_LEAD);
circle(pMax, 0.055, { fill: C_MAIN, stroke: null });
label("$(q l^2)/24$", pLead, { anchor: "right", dx: 0.15, size: 12, color: C_MAIN });

circle(xCirc, yM + 0.72, rCirc, ST_CIRC);
label("$M$", xCirc, yM + 0.72, { anchor: "center", size: 9, color: C_MAIN });
```)
