// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1.6cm, ```js
const ST_CUBE = { stroke: "black", width: 1.2, fill: "#f8fafc" };
const ST_AX = { stroke: "#475569", width: 0.7, headSize: 0.14, headAngle: 22 };
const ST_TAU_Y = { stroke: "#1f4e8c", width: 1.2, headSize: 0.16, headAngle: 22 };
const ST_TAU_Z = { stroke: "#8c3824", width: 1.2, headSize: 0.16, headAngle: 22 };

const dy = 1.6;
const dz = 1.6;
rect(-dy / 2, -dz / 2, dy, dz, ST_CUBE);

// Assi y (orizzontale) e z (verticale) dal centro P
arrow([0, 0], [1.25, 0], ST_AX);
arrow([0, 0], [0, 1.25], ST_AX);
circle([0, 0], 0.05, { fill: "black", stroke: null });
label("$P$", [-0.18, -0.18], { anchor: "center", size: 9.5 });
label("$y$", [1.32, -0.22], { anchor: "center", size: 9.5 });
label("$z$", [-0.26, 1.26], { anchor: "center", size: 9.5 });

// Facce normali a y (+dy/2 e -dy/2): tau_yz
arrow([dy / 2 + 0.16, -0.55], [dy / 2 + 0.16, 0.55], ST_TAU_Y);
arrow([-dy / 2 - 0.16, 0.55], [-dy / 2 - 0.16, -0.55], ST_TAU_Y);
label("$tau_(y z)$", [dy / 2 + 0.60, 0.42], { anchor: "center", size: 10, color: "#1f4e8c" });
label("$tau_(y z)$", [-dy / 2 - 0.58, -0.15], { anchor: "center", size: 10, color: "#1f4e8c" });

// Facce normali a z (+dz/2 e -dz/2): tau_zy
arrow([-0.55, dz / 2 + 0.16], [0.55, dz / 2 + 0.16], ST_TAU_Z);
arrow([0.55, -dz / 2 - 0.16], [-0.55, -dz / 2 - 0.16], ST_TAU_Z);
label("$tau_(z y)$", [0.55, dz / 2 + 0.44], { anchor: "center", size: 10, color: "#8c3824" });
label("$tau_(z y)$", [-0.15, -dz / 2 - 0.44], { anchor: "center", size: 10, color: "#8c3824" });
```)
