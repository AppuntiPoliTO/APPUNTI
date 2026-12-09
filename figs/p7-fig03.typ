// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Nodo della sezione a doppio T: equilibrio dei flussi tangenziali (tau_1 b_1 + tau_2 b_2 + tau_3 b_3 = 0)
const ST_WALL = { stroke: "black", width: 1.35, fill: "#f8fafc", join: "miter" };
const ST_CTRL = { stroke: "#64748b", width: 0.9, dash: [3.5, 2.5], fill: "#e6f4ea", fillOpacity: 0.35 };
const ST_FLOW = { stroke: "#2e6b3e", width: 1.55, headSize: 0.19, headAngle: 22 };
const ST_TY   = { stroke: "#8c3824", width: 1.25, headSize: 0.16, headAngle: 22 };
const ST_DIM  = { stroke: "black", width: 0.65, head: "both", headSize: 0.12, headAngle: 22 };
const ST_EXT  = { stroke: "#475569", width: 0.5 };

const b1 = 0.65;
const b2 = 0.65;
const b3 = 0.72;
const xL = -2.35;
const xR = 2.35;
const yTop = 0.70;
const yBot = yTop - b1; // 0.05
const xWebL = -b3 / 2;  // -0.36
const xWebR =  b3 / 2;  //  0.36
const yWebEnd = -1.85;

// Contorno T superiore della sezione a doppio T
polygon([
  [xL, yTop],
  [xR, yTop],
  [xR, yBot],
  [xWebR, yBot],
  [xWebR, yWebEnd],
  [xWebL, yWebEnd],
  [xWebL, yBot],
  [xL, yBot],
], ST_WALL);

// Volumetto di controllo attorno al nodo
const xCL = xWebL - 0.55;
const xCR = xWebR + 0.55;
const yCB = yBot - 0.50;
rect(xCL, yCB, xCR - xCL, yTop - yCB + 0.04, ST_CTRL);

// Flussi nelle semiali (entranti nel nodo) e nell'anima (uscente verso il basso)
const yMidF = (yTop + yBot) / 2;
arrow([xL + 0.25, yMidF], [xCL - 0.12, yMidF], ST_FLOW);
arrow([xR - 0.25, yMidF], [xCR + 0.12, yMidF], ST_FLOW);
arrow([0, yCB - 0.12], [0, yWebEnd + 0.20], ST_FLOW);

// Indicatore concorde con T_y a lato
arrow([-1.30, -0.55], [-1.30, -1.55], ST_TY);
label("$T_y$", [-1.58, -1.05], { anchor: "center", size: 10.5, color: "#8c3824" });

// Quote spessori b_1, b_2, b_3
// b_1 a sinistra
line([xL, yTop], [xL - 0.35, yTop], ST_EXT);
line([xL, yBot], [xL - 0.35, yBot], ST_EXT);
arrow([xL - 0.24, yBot], [xL - 0.24, yTop], ST_DIM);
label("$b_1$", [xL - 0.52, yMidF], { anchor: "center", size: 9.8 });

// b_2 a destra
line([xR, yTop], [xR + 0.35, yTop], ST_EXT);
line([xR, yBot], [xR + 0.35, yBot], ST_EXT);
arrow([xR + 0.24, yBot], [xR + 0.24, yTop], ST_DIM);
label("$b_2$", [xR + 0.52, yMidF], { anchor: "center", size: 9.8 });

// b_3 nell'anima inferiore
line([xWebL, yWebEnd], [xWebL, yWebEnd - 0.34], ST_EXT);
line([xWebR, yWebEnd], [xWebR, yWebEnd - 0.34], ST_EXT);
arrow([xWebL, yWebEnd - 0.22], [xWebR, yWebEnd - 0.22], ST_DIM);
label("$b_3$", [0, yWebEnd - 0.48], { anchor: "center", size: 9.8 });

// Etichette tensioni
label("$tau_1$", [-1.55, yTop + 0.28], { anchor: "center", size: 10.2, color: "#2e6b3e" });
label("$tau_2$", [1.55, yTop + 0.28], { anchor: "center", size: 10.2, color: "#2e6b3e" });
label("$tau_3$", [0.72, -1.18], { anchor: "center", size: 10.2, color: "#2e6b3e" });
label("nodo", [0, yMidF], { anchor: "center", size: 8.2, color: "#334155" });
```)