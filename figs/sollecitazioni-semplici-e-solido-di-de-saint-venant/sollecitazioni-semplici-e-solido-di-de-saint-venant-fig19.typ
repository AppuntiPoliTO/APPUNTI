// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Nodo superiore della sezione a doppio T: equilibrio dei flussi tangenziali
const ST_WALL_FILL = { stroke: null, fill: "#f4f5f7" };
const ST_WALL_EDGE = { stroke: "#1e293b", width: 1.35, fill: null, join: "miter" };
const ST_BREAK     = { stroke: "#64748b", width: 0.75, fill: null };
const ST_CTRL      = { stroke: "#64748b", width: 0.85, dash: [3, 2.2], fill: null };
const ST_FLOW      = { stroke: "#1d5b8a", width: 0.85, fill: null };
const ST_FLOW_ARR  = { stroke: "#1d5b8a", width: 0.90, headSize: 0.095, headAngle: 20 };
const ST_TY        = { stroke: "#8c1d34", width: 1.35, headSize: 0.15, headAngle: 23 };
const ST_DIM       = { stroke: "#334155", width: 0.6, head: "both", headSize: 0.10, headAngle: 22 };
const ST_EXT       = { stroke: "#94a3b8", width: 0.45 };

// Geometria a parete sottile (anima leggermente più sottile delle ali)
const b1 = 0.50;
const b2 = 0.50;
const b3 = 0.48;
const xL = -2.40, xR = 2.40;
const yTop = 0.70;
const yBot = yTop - b1;    //  0.20
const yMidF = (yTop + yBot) / 2; // 0.45
const xWebL = -b3 / 2;     // -0.24
const xWebR =  b3 / 2;     //  0.24
const yWebEnd = -1.55;

// 1) Riempimento profilo a T con taglio a zigzag in basso (prosegue verso l'ala inferiore)
polygon([
  [xL, yTop], [xR, yTop], [xR, yBot], [xWebR, yBot],
  [xWebR, yWebEnd], [0.07, yWebEnd], [0.02, yWebEnd - 0.08],
  [-0.02, yWebEnd + 0.08], [-0.07, yWebEnd], [xWebL, yWebEnd],
  [xWebL, yBot], [xL, yBot],
], ST_WALL_FILL);

// Contorno esterno (aperto sul taglio inferiore dell'anima)
path(ST_WALL_EDGE)
  .moveTo(xWebL, yWebEnd)
  .lineTo(xWebL, yBot).lineTo(xL, yBot).lineTo(xL, yTop)
  .lineTo(xR, yTop).lineTo(xR, yBot).lineTo(xWebR, yBot)
  .lineTo(xWebR, yWebEnd);

// Linea di rottura sull'anima verticale
path(ST_BREAK)
  .moveTo(xWebL - 0.09, yWebEnd).lineTo(-0.07, yWebEnd)
  .lineTo(-0.02, yWebEnd + 0.08).lineTo(0.02, yWebEnd - 0.08)
  .lineTo(0.07, yWebEnd).lineTo(xWebR + 0.09, yWebEnd);

// 2) Linee di flusso idrodinamiche (2 da sinistra + 2 da destra -> 4 nell'anima)
const y1 = 0.56, y2 = 0.34;
const x1 = 0.06, x2 = 0.175;
const r1 = 0.34, k1 = 0.5523 * r1;
const r2 = 0.16, k2 = 0.5523 * r2;
const xStart = 2.15, yEnd = -1.36;

for (const s of [-1, 1]) {
  // Linea esterna (superiore nell'ala -> interna nell'anima)
  path(ST_FLOW)
    .moveTo(s * xStart, y1)
    .lineTo(s * (x1 + r1), y1)
    .curveTo(s * (x1 + r1 - k1), y1, s * x1, y1 - r1 + k1, s * x1, y1 - r1)
    .lineTo(s * x1, yEnd);

  // Linea interna (inferiore nell'ala -> esterna nell'anima)
  path(ST_FLOW)
    .moveTo(s * xStart, y2)
    .lineTo(s * (x2 + r2), y2)
    .curveTo(s * (x2 + r2 - k2), y2, s * x2, y2 - r2 + k2, s * x2, y2 - r2)
    .lineTo(s * x2, yEnd);

  // Frecce sulle semiali (entranti nel nodo)
  arrow([s * 1.65, y1], [s * 1.30, y1], ST_FLOW_ARR);
  arrow([s * 1.65, y2], [s * 1.30, y2], ST_FLOW_ARR);

  // Frecce sull'anima (uscenti dal nodo verso il basso)
  arrow([s * x1, -0.62], [s * x1, -0.96], ST_FLOW_ARR);
  arrow([s * x2, -0.62], [s * x2, -0.96], ST_FLOW_ARR);
}

// 3) Cerchio tratteggiato del nodo (regione di controllo pulita, senza sbavature sui bordi)
circle([0, 0.42], 0.58, ST_CTRL);
label("nodo", [0, 1.16], { anchor: "center", size: 8.2, color: "#475569" });

// 4) Sforzo di taglio T_y a lato
arrow([-1.25, -0.35], [-1.25, -1.25], ST_TY);
label("$T_y$", [-1.56, -0.80], { anchor: "center", size: 10.0, color: "#8c1d34" });

// 5) Etichette tensioni
label("$tau_1$", [-1.48, yTop + 0.28], { anchor: "center", size: 9.8, color: "#1d5b8a" });
label("$tau_2$", [ 1.48, yTop + 0.28], { anchor: "center", size: 9.8, color: "#1d5b8a" });
label("$tau_3$", [ 0.64, -0.80],       { anchor: "center", size: 9.8, color: "#1d5b8a" });

// 6) Quote spessori b_1, b_2, b_3
line([xL, yTop], [xL - 0.36, yTop], ST_EXT);
line([xL, yBot], [xL - 0.36, yBot], ST_EXT);
arrow([xL - 0.24, yBot], [xL - 0.24, yTop], ST_DIM);
label("$b_1$", [xL - 0.52, yMidF], { anchor: "center", size: 9.4 });

line([xR, yTop], [xR + 0.36, yTop], ST_EXT);
line([xR, yBot], [xR + 0.36, yBot], ST_EXT);
arrow([xR + 0.24, yBot], [xR + 0.24, yTop], ST_DIM);
label("$b_2$", [xR + 0.52, yMidF], { anchor: "center", size: 9.4 });

line([xWebL, yWebEnd], [xWebL, yWebEnd - 0.40], ST_EXT);
line([xWebR, yWebEnd], [xWebR, yWebEnd - 0.40], ST_EXT);
arrow([xWebL, yWebEnd - 0.28], [xWebR, yWebEnd - 0.28], ST_DIM);
label("$b_3$", [0, yWebEnd - 0.54], { anchor: "center", size: 9.4 });
```)