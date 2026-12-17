// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
const ST_FACE_F = { stroke: "black", width: 1.15, fill: "#f8fafc" };
const ST_FACE_S = { stroke: "black", width: 1.05, fill: "#e2e8f0" };
const ST_FACE_T = { stroke: "black", width: 1.05, fill: "#f1f5f9" };
const ST_AX = { stroke: "#475569", width: 0.7, headSize: 0.14, headAngle: 22 };
const ST_SIG = { stroke: "#8c3824", width: 1.15, headSize: 0.16, headAngle: 22 };
const ST_TAU = { stroke: "#1f4e8c", width: 1.15, headSize: 0.16, headAngle: 22 };

// Cubetto 3D assonometrico: faccia frontale (normale +z), destra (normale +x), superiore (normale +y)
const L = 1.5;
const dx = 0.65;
const dy = 0.45;

// Faccia frontale (normale +z, scarica!)
const F0 = [-0.95, -0.85];
const F1 = [F0[0] + L, F0[1]];
const F2 = [F0[0] + L, F0[1] + L];
const F3 = [F0[0], F0[1] + L];

const B1 = [F1[0] + dx, F1[1] + dy];
const B2 = [F2[0] + dx, F2[1] + dy];
const B3 = [F3[0] + dx, F3[1] + dy];

polygon([F0, F1, F2, F3], ST_FACE_F);
polygon([F1, B1, B2, F2], ST_FACE_S);
polygon([F3, F2, B2, B3], ST_FACE_T);

// Centri facce destra (x), superiore (y), frontale (z)
const Cx = [(F1[0] + B1[0] + B2[0] + F2[0]) / 4, (F1[1] + B1[1] + B2[1] + F2[1]) / 4];
const Cy = [(F3[0] + F2[0] + B2[0] + B3[0]) / 4, (F3[1] + F2[1] + B2[1] + B3[1]) / 4];
const Cz = [(F0[0] + F2[0]) / 2, (F0[1] + F2[1]) / 2];

// Assi x, y, z
arrow(Cx, [Cx[0] + 1.15, Cx[1]], ST_AX);
arrow(Cy, [Cy[0], Cy[1] + 1.10], ST_AX);
arrow(Cz, [Cz[0] - 0.72, Cz[1] - 0.50], ST_AX);
label("$x$", [Cx[0] + 1.25, Cx[1] - 0.16], { anchor: "center", size: 9.5 });
label("$y$", [Cy[0] - 0.22, Cy[1] + 1.02], { anchor: "center", size: 9.5 });
label("$z$", [Cz[0] - 0.96, Cz[1] - 0.62], { anchor: "center", size: 9.5 });

// Tensioni sulla faccia destra (+x): sigma_xx, tau_xy
arrow([Cx[0] + 0.05, Cx[1] + 0.12], [Cx[0] + 0.82, Cx[1] + 0.12], ST_SIG);
arrow([Cx[0] - 0.10, Cx[1] - 0.38], [Cx[0] - 0.10, Cx[1] + 0.42], ST_TAU);
label("$sigma_(x x)$", [Cx[0] + 0.78, Cx[1] + 0.36], { anchor: "center", size: 9.2, color: "#8c3824" });
label("$tau_(x y)$", [Cx[0] + 0.65, Cx[1] - 0.56], { anchor: "center", size: 9.2, color: "#1f4e8c" });

// Tensioni sulla faccia superiore (+y): sigma_yy, tau_yx
arrow([Cy[0] + 0.18, Cy[1] + 0.05], [Cy[0] + 0.18, Cy[1] + 0.78], ST_SIG);
arrow([Cy[0] - 0.45, Cy[1] - 0.08], [Cy[0] + 0.42, Cy[1] - 0.08], ST_TAU);
label("$sigma_(y y)$", [Cy[0] + 0.56, Cy[1] + 0.65], { anchor: "center", size: 9.2, color: "#8c3824" });
label("$tau_(y x)$", [Cy[0] - 0.72, Cy[1] + 0.26], { anchor: "center", size: 9.2, color: "#1f4e8c" });

// Faccia z scarica
label("$sigma_(z z) = tau_(x z) = tau_(y z) = 0$", [0.05, -1.35], { anchor: "center", size: 8.8, color: "#475569" });
```)
