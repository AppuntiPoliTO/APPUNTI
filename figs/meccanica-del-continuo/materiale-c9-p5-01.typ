// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ST_AX = { stroke: "black", width: 0.85, headSize: 0.18, headAngle: 20 };
const ST_EL = { stroke: "#1f4e8c", width: 1.7 };
const ST_PL = { stroke: "#64748b", width: 1.15, dash: [4, 2.5] };
const ST_TRI = { stroke: "#8c3824", width: 0.85 };

const xO = -1.6;
const yO = -1.1;
const ptO = [xO, yO];
const ptA = [-0.85, 0.75];

arrow([xO, yO - 0.3], [xO, 1.85], ST_AX);
arrow([xO - 0.3, yO], [2.45, yO], ST_AX);

// Tratto elastico lineare O-A
line(ptO, ptA, ST_EL);
// Prosecuzione plastica tratteggiata
path(ST_PL)
  .moveTo(ptA[0], ptA[1])
  .curveTo(-0.55, 0.90, 0.35, 1.35, 1.55, 1.38)
  .curveTo(1.90, 1.36, 2.10, 1.25, 2.20, 1.15);

// Triangolo della pendenza E = sigma / epsilon
const xT = -1.10;
const yT = yO + (ptA[1] - yO) * (xT - xO) / (ptA[0] - xO);
line([xO, yT], [xT, yT], { stroke: "#94a3b8", width: 0.5, dash: [2.5, 2] });
line([xT, yO], [xT, yT], ST_TRI);
line([xO, yO], [xT, yO], ST_TRI);

circle(ptA, 0.05, { fill: "#1f4e8c", stroke: null });

label("$sigma$", [xO - 0.22, 1.75], { anchor: "center", size: 10.5 });
label("$epsilon$", [2.35, yO - 0.24], { anchor: "center", size: 10.5 });
label("$O$", [xO - 0.16, yO - 0.18], { anchor: "center", size: 9.5 });
label("$A$", [ptA[0] - 0.16, ptA[1] + 0.12], { anchor: "center", size: 9.5, color: "#1f4e8c" });
label("$E = sigma / epsilon$", [-0.20, -0.05], { anchor: "center", size: 9.5, color: "#8c3824" });
```)
