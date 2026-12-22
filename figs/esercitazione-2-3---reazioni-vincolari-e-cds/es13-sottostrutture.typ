// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const L = 1.8;
const gap = 1.5;

const xA = 0;
const xD1 = L;
const xD2 = xD1 + gap;
const xB = xD2 + L;
const xC = xD2 + 2 * L;

const yBeam = 0;
const rNode = 0.045;
const rHinge = 0.06;

const yLoadTop = 0.72;
const yLoadBot = 0.14;
const nLoad1 = 6;
const nLoad2 = 12;

const yForceTop = -0.10;
const yForceBot = -0.95;

// --- Stili ---
const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_NODE = { fill: "#000000", stroke: null };
const ST_HINGE = { stroke: "#000000", width: 0.9, fill: "white" };
const ST_LOAD = { stroke: "#8c3824", width: 0.9, head: "end", headSize: 0.14, headAngle: 26 };
const ST_FORCE = { stroke: "#1f4e8c", width: 1.0, head: "end", headSize: 0.16, headAngle: 26 };

// --- Travi (sottostrutture AD e DBC) ---
line(xA, yBeam, xD1, yBeam, ST_BEAM);
line(xD2, yBeam, xC, yBeam, ST_BEAM);

circle(xA, yBeam, rNode, ST_NODE);
circle(xB, yBeam, rNode, ST_NODE);
circle(xC, yBeam, rNode, ST_NODE);
circle(xD1, yBeam, rHinge, ST_HINGE);
circle(xD2, yBeam, rHinge, ST_HINGE);

// --- Carico distribuito q ---
for (let i = 0; i <= nLoad1; i++) {
  const x = xA + (xD1 - xA) * (i / nLoad1);
  arrow(x, yLoadTop, x, yLoadBot, ST_LOAD);
}
for (let i = 0; i <= nLoad2; i++) {
  const x = xD2 + (xC - xD2) * (i / nLoad2);
  arrow(x, yLoadTop, x, yLoadBot, ST_LOAD);
}

// --- Azioni e reazioni V ---
arrow(xA, yForceBot, xA, yForceTop, ST_FORCE);
arrow(xD1, yForceBot, xD1, yForceTop, ST_FORCE);

arrow(xD2, yForceTop, xD2, yForceBot, ST_FORCE);
arrow(xB, yForceBot, xB, yForceTop, ST_FORCE);
arrow(xC, yForceTop, xC, yForceBot, ST_FORCE);

// --- Etichette ---
label("$q$", [(xA + xD1) / 2, yLoadTop], { anchor: "above", dy: 0.25, size: 8.5, color: "#8c3824" });
label("$q$", [(xD2 + xC) / 2, yLoadTop], { anchor: "above", dy: 0.25, size: 8.5, color: "#8c3824" });

label("$A$", [xA, yBeam], { anchor: "left", dx: -0.25, size: 8.5, color: "#000000" });
label("$D$", [xD1, yBeam], { anchor: "right", dx: 0.25, size: 8.5, color: "#000000" });
label("$D$", [xD2, yBeam], { anchor: "left", dx: -0.25, size: 8.5, color: "#000000" });
label("$B$", [xB, yBeam], { anchor: "below-right", dx: 0.26, dy: -0.26, size: 8.5, color: "#000000" });
label("$C$", [xC, yBeam], { anchor: "right", dx: 0.25, size: 8.5, color: "#000000" });

label("$V_A$", [xA, yForceBot], { anchor: "below", dy: -0.25, size: 8.5, color: "#1f4e8c" });
label("$V_D$", [xD1, yForceBot], { anchor: "below", dy: -0.25, size: 8.5, color: "#1f4e8c" });
label("$V_D$", [xD2, yForceBot], { anchor: "below", dy: -0.25, size: 8.5, color: "#1f4e8c" });
label("$V_B$", [xB, yForceBot], { anchor: "below", dy: -0.25, size: 8.5, color: "#1f4e8c" });
label("$V_C$", [xC, yForceBot], { anchor: "below", dy: -0.25, size: 8.5, color: "#1f4e8c" });
```)
