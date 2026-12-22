// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e geometria ---
const L = 2.2;
const D = [0, 0];
const E = [2 * L, 0];
const F = [3 * L, L];

const rHinge = 0.085;
const hSup = 0.25;
const wHalf = 0.20;
const wGround = 0.36;

const yLoadTop = 0.95;
const yLoadBot = 0.14;
const nArrows = 6;
const rCouple = 0.40;

const yDimH = -0.50;
const xDimV = F[0] + 0.52;

// --- Stili ---
const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_SUP = { stroke: "#000000", width: 0.9, cap: "round", join: "round" };
const ST_HATCH = { stroke: "#000000", width: 0.55 };
const ST_HINGE = { fill: "white", stroke: "#000000", width: 1.0 };
const ST_LOAD_BAR = { stroke: "#8c3824", width: 1.0, cap: "round" };
const ST_LOAD_ARR = { stroke: "#8c3824", width: 1.0, headSize: 0.14, headAngle: 25 };
const ST_DIM = {
  offset: -0.55,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.12,
  width: 0.55,
  stroke: "#000000",
  labelOpts: { size: 9, color: "#000000" }
};

// --- Vincoli a terra ---
polyline([[-wHalf, -hSup], D, [wHalf, -hSup]], ST_SUP);
line(-wGround, -hSup, wGround, -hSup, ST_SUP);
for (let hx = -0.28; hx <= 0.32; hx += 0.12) {
  line(hx, -hSup, hx - 0.11, -hSup - 0.11, ST_HATCH);
}

polyline(
  [[F[0] + hSup, F[1] - wHalf], F, [F[0] + hSup, F[1] + wHalf]],
  ST_SUP
);
line(F[0] + hSup, F[1] - wGround, F[0] + hSup, F[1] + wGround, ST_SUP);
for (let hy = F[1] - 0.24; hy <= F[1] + 0.32; hy += 0.11) {
  line(F[0] + hSup, hy, F[0] + hSup + 0.11, hy - 0.11, ST_HATCH);
}

// --- Struttura principale e cerniere ---
line(D, E, ST_BEAM);
line(E, F, ST_BEAM);

circle(D, rHinge, ST_HINGE);
circle(E, rHinge, ST_HINGE);
circle(F, rHinge, ST_HINGE);

// --- Carichi ---
line(0, yLoadTop, E[0], yLoadTop, ST_LOAD_BAR);
for (const x of linspace(0, E[0], nArrows)) {
  arrow([x, yLoadTop], [x, yLoadBot], ST_LOAD_ARR);
}
arcArrow(F[0], F[1], rCouple, 125, 260, ST_LOAD_ARR);

// --- Quote ---
dimension([D[0], yDimH], [E[0], yDimH], "$2 l$", ST_DIM);
dimension([E[0], yDimH], [F[0], yDimH], "$l$", ST_DIM);
dimension([xDimV, E[1]], [xDimV, F[1]], "$l$", ST_DIM);

// --- Etichette ---
label("$D$", [D[0] - 0.16, D[1] + 0.04], { anchor: "left", size: 9, color: "#000000" });
label("$E$", [E[0], E[1] - 0.15], { anchor: "below", size: 9, color: "#000000" });
label("$F$", [F[0] + hSup + 0.14, F[1] + 0.18], { anchor: "above-right", size: 9, color: "#000000" });

label("$p$", [0.55 * L, yLoadTop + 0.10], { anchor: "above", size: 9, color: "#8c3824" });
label("$I$", [1.15 * L, yLoadTop + 0.10], { anchor: "above", size: 9, color: "#000000" });
label("$I I$", perp(E, F, -0.22), { anchor: "below-right", size: 9, color: "#000000" });
label("$C$", polar(rCouple + 0.12, 155, F), { anchor: "above-left", size: 9, color: "#8c3824" });
```)
