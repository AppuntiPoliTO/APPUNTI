// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Analogia idrodinamica: (a) sezione rettangolare a x b; (b) sezione aperta a parete sottile
const ST_BOX  = { stroke: "#cbd5e1", width: 0.6, fill: "#f8fafc" };
const ST_WALL = { stroke: "black", width: 1.35, fill: "white", join: "miter" };
const ST_FLOW = { stroke: "#2e6b3e", width: 0.95, fill: null };
const ST_TAU  = { stroke: "#2e6b3e", width: 1.3, headSize: 0.14, headAngle: 22 };
const ST_MT   = { stroke: "#8c3824", width: 1.2, headSize: 0.15, headAngle: 22 };
const ST_DIM  = { stroke: "black", width: 0.65, head: "both", headSize: 0.11, headAngle: 22 };
const ST_EXT  = { stroke: "#475569", width: 0.5 };
const ST_DIV  = { stroke: "#64748b", width: 0.7, dash: [3, 2.5] };

// =========================================================================
// PANNELLO (a): Sezione rettangolare (a > b)
// =========================================================================
const cxA = -3.35;
const cyA = 0.25;
const b = 1.45;
const a = 2.65;
const xL = cxA - b / 2, xR = cxA + b / 2;
const yB = cyA - a / 2, yT = cyA + a / 2;

rect(-6.20, -2.70, 5.90, 5.45, ST_BOX);
rect(xL, yB, b, a, ST_WALL);

// Linee di flusso chiuse concentriche (due anelli ampi per lasciare spazio centrale leggibile)
for (const k of [0.82, 0.56]) {
  const hw = (b / 2) * k;
  const hh = (a / 2) * k;
  const cr = Math.min(hw, hh) * 0.45;
  const x0 = cxA - hw, x1 = cxA + hw, y0 = cyA - hh, y1 = cyA + hh;
  path(ST_FLOW)
    .moveTo(x0 + cr, y0).lineTo(x1 - cr, y0)
    .curveTo(x1, y0, x1, y0, x1, y0 + cr).lineTo(x1, y1 - cr)
    .curveTo(x1, y1, x1, y1, x1 - cr, y1).lineTo(x0 + cr, y1)
    .curveTo(x0, y1, x0, y1, x0, y1 - cr).lineTo(x0, y0 + cr)
    .curveTo(x0, y0, x0, y0, x0 + cr, y0).close();
}

// Frecce di verso sui lati lunghi (tau_max nei punti medi dei lati lunghi a)
arrow([xR - 0.11, cyA - 0.36], [xR - 0.11, cyA + 0.36], ST_TAU);
arrow([xL + 0.11, cyA + 0.36], [xL + 0.11, cyA - 0.36], ST_TAU);
label("$tau_\"max\"$", [xR + 0.52, cyA + 0.20], { anchor: "center", size: 9.2, color: "#2e6b3e" });
label("$tau_\"max\"$", [xL - 0.48, cyA + 0.20], { anchor: "center", size: 9.2, color: "#2e6b3e" });

// Punti di tensione nulla (centro + spigoli)
circle([cxA, cyA + 0.14], 0.052, { fill: "black", stroke: null });
label("$tau = 0$", [cxA, cyA - 0.14], { anchor: "center", size: 8.2 });
for (const [px, py] of [[xL, yT], [xR, yT], [xL, yB], [xR, yB]]) {
  circle([px, py], 0.045, { fill: "#2e6b3e", stroke: null });
}
label("$tau = 0$", [xR + 0.72, yT - 0.02], { anchor: "center", size: 7.8, color: "#475569" });
label("(spigoli)", [xR + 0.72, yT - 0.28], { anchor: "center", size: 7.8, color: "#475569" });

// Momento torcente Mt sopra il rettangolo (nessuna sovrapposizione con le linee di flusso)
arcArrow(cxA, yT + 0.52, 0.28, -20, 230, ST_MT);
label("$M_t$", [cxA + 0.52, yT + 0.56], { anchor: "center", size: 9.5, color: "#8c3824" });

// Quote a e b ben distanziate dalle altre etichette
line([xL, yB], [xL, yB - 0.42], ST_EXT);
line([xR, yB], [xR, yB - 0.42], ST_EXT);
arrow([xL, yB - 0.30], [xR, yB - 0.30], ST_DIM);
label("$b$", [cxA, yB - 0.56], { anchor: "center", size: 9.5 });

line([xL, yB], [xL - 1.05, yB], ST_EXT);
line([xL, yT], [xL - 1.05, yT], ST_EXT);
arrow([xL - 0.92, yB], [xL - 0.92, yT], ST_DIM);
label("$a$", [xL - 1.15, cyA], { anchor: "center", size: 9.5 });

label("(a) Sezione rettangolare ($a gt.eq b$)", [-3.25, -2.42], { anchor: "center", size: 8.8 });

// =========================================================================
// PANNELLO (b): Sezione aperta a parete sottile (scomposizione in a_i x b_i)
// =========================================================================
const cxB = 3.15;
rect(0.25, -2.70, 5.80, 5.45, ST_BOX);

const t = 0.44;
const xW0 = cxB - 1.25;
const xW1 = xW0 + t;
const xFE = cxB + 1.45;
const yOB = -1.25, yOT = 1.75;
const yIB = yOB + t, yIT = yOT - t;
const cyB = (yOB + yOT) / 2;

// Profilo a C aperto
polygon([
  [xW0, yOB], [xFE, yOB], [xFE, yIB], [xW1, yIB],
  [xW1, yIT], [xFE, yIT], [xFE, yOT], [xW0, yOT]
], ST_WALL);

// Linee di separazione concettuale tra i 3 rettangoli
line([xW1, yIT], [xW0, yIT], ST_DIV);
line([xW1, yIB], [xW0, yIB], ST_DIV);

// Flusso chiuso in ciascun tratto rettangolare
function miniLoop(x0, y0, w, h) {
  const padX = Math.min(0.11, w * 0.25);
  const padY = Math.min(0.11, h * 0.25);
  const lx0 = x0 + padX, lx1 = x0 + w - padX;
  const ly0 = y0 + padY, ly1 = y0 + h - padY;
  const cr = Math.min(lx1 - lx0, ly1 - ly0) * 0.45;
  path(ST_FLOW)
    .moveTo(lx0 + cr, ly0).lineTo(lx1 - cr, ly0)
    .curveTo(lx1, ly0, lx1, ly0, lx1, ly0 + cr).lineTo(lx1, ly1 - cr)
    .curveTo(lx1, ly1, lx1, ly1, lx1 - cr, ly1).lineTo(lx0 + cr, ly1)
    .curveTo(lx0, ly1, lx0, ly1, lx0, ly1 - cr).lineTo(lx0, ly0 + cr)
    .curveTo(lx0, ly0, lx0, ly0, lx0 + cr, ly0).close();
  if (w >= h) {
    arrow([(lx0 + lx1) / 2 - 0.22, ly1], [(lx0 + lx1) / 2 + 0.24, ly1], { stroke: "#2e6b3e", width: 1.0, headSize: 0.11, headAngle: 22 });
    arrow([(lx0 + lx1) / 2 + 0.24, ly0], [(lx0 + lx1) / 2 - 0.22, ly0], { stroke: "#2e6b3e", width: 1.0, headSize: 0.11, headAngle: 22 });
  } else {
    arrow([lx1, (ly0 + ly1) / 2 - 0.22], [lx1, (ly0 + ly1) / 2 + 0.24], { stroke: "#2e6b3e", width: 1.0, headSize: 0.11, headAngle: 22 });
    arrow([lx0, (ly0 + ly1) / 2 + 0.24], [lx0, (ly0 + ly1) / 2 - 0.22], { stroke: "#2e6b3e", width: 1.0, headSize: 0.11, headAngle: 22 });
  }
}

miniLoop(xW1, yIT, xFE - xW1, t);  // Ala superiore
miniLoop(xW0, yIB, t, yIT - yIB);  // Anima centrale
miniLoop(xW1, yOB, xFE - xW1, t);  // Ala inferiore

// Quote a_i, b_i sul tratto superiore
line([xW1, yOT], [xW1, yOT + 0.36], ST_EXT);
line([xFE, yOT], [xFE, yOT + 0.36], ST_EXT);
arrow([xW1, yOT + 0.24], [xFE, yOT + 0.24], ST_DIM);
label("$a_1$", [(xW1 + xFE) / 2, yOT + 0.48], { anchor: "center", size: 9.2 });

line([xFE, yIT], [xFE + 0.36, yIT], ST_EXT);
line([xFE, yOT], [xFE + 0.36, yOT], ST_EXT);
arrow([xFE + 0.24, yIT], [xFE + 0.24, yOT], ST_DIM);
label("$b_1$", [xFE + 0.52, (yIT + yOT) / 2], { anchor: "center", size: 9.2 });

// Etichette tratti 2 e 3
label("$a_2, b_2$", [xW0 - 0.62, cyB], { anchor: "center", size: 9.0 });
label("$a_3, b_3$", [(xW1 + xFE) / 2, yOB - 0.34], { anchor: "center", size: 9.0 });

label("(b) Sezione aperta ($I_t = sum_i 1/3 thin a_i b_i^3$)", [3.15, -2.42], { anchor: "center", size: 8.8 });
```)