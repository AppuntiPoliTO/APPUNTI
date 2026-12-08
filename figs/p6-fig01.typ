// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili condivisi ---
const R = 1.15;
const rx = 0.52;
const xO = -3.84;
const xOp = -0.40;
const xC = 3.62;

const ST_MAIN = { stroke: "black", width: 1.05 };
const ST_CYL = { stroke: "black", width: 1.25 };
const ST_THIN = { stroke: "#222222", width: 0.55 };
const ST_RAD = { stroke: "#444444", width: 0.55 };
const ST_AXIS = { stroke: "#333333", width: 0.45, dash: "dash-dotted" };

const COL_RED = "#e50909";
const COL_BLUE = "#0000cc";
const COL_GREEN = "#009a4a";

// --- Helper geometrici ---
function rotatedSquare(center, side, degAngle, opts) {
  const h = side / 2;
  const c = Math.cos(rad(degAngle));
  const s = Math.sin(rad(degAngle));
  const corners = [
    [-h, -h],
    [h, -h],
    [h, h],
    [-h, h],
  ].map(([ux, uy]) => [
    center[0] + ux * c - uy * s,
    center[1] + ux * s + uy * c,
  ]);
  return polygon(corners, opts);
}

// =========================================================================
// VISTA SINISTRA: Cilindro soggetto a torsione
// =========================================================================

// --- Contorno del cilindro ---
ellipse(xO, 0, rx, R, { ...ST_MAIN, fill: "white" });
ellipse(xOp, 0, rx, R, { ...ST_MAIN, fill: "white" });
line(xO, R, xOp, R, ST_CYL);
line(xO, -R, xOp, -R, ST_CYL);

// --- Assi di simmetria ---
line(xO, -R - 0.30, xO, R + 0.34, ST_AXIS);
line(xOp, -R - 0.30, xOp, R + 0.34, ST_AXIS);
line(xO - 0.40, 0, -1.78, 0, ST_AXIS);
line(-1.32, 0, xOp + 0.78, 0, ST_AXIS);
arrow(xOp + 0.80, 0, xOp + 1.52, 0, {
  stroke: "black",
  width: 0.75,
  headSize: 0.16,
  headAngle: 26,
});

// --- Momento torcente Mt ---
arcArrow(xO + 0.65, 0, 1.38, 186, 150, {
  stroke: "black",
  width: 0.75,
  headSize: 0.14,
  headAngle: 24,
});

// --- Punti A0, B0, B e generatrici ---
const O = [xO, 0];
const Op = [xOp, 0];
const A0 = [xO - 0.22, -0.26];
const B0 = [xOp - 0.22, -0.26];
const B = [xOp - 0.14, -0.58];

line(O, A0, ST_RAD);
line(Op, B0, ST_RAD);
line(Op, B, ST_RAD);

line(A0, B0, { stroke: COL_RED, width: 1.35 });
line(A0, B, { stroke: COL_BLUE, width: 1.35 });

// --- Angolo gamma_1 ---
const angB = deg(Math.atan2(B[1] - A0[1], B[0] - A0[0]));
const rGamma = 1.44;
arc(A0[0], A0[1], rGamma, angB, 0, ST_THIN);
arcArrow(A0[0], A0[1], rGamma, 12, 0, {
  ...ST_THIN,
  headSize: 0.11,
  headAngle: 22,
});
arcArrow(A0[0], A0[1], rGamma, angB - 13, angB, {
  ...ST_THIN,
  headSize: 0.11,
  headAngle: 22,
});

// --- Angolo theta nella vista sinistra ---
const angOpB0 = deg(Math.atan2(B0[1] - Op[1], B0[0] - Op[0])) + 360;
const angOpB = deg(Math.atan2(B[1] - Op[1], B[0] - Op[0])) + 360;
arc(Op[0], Op[1], 0.24, angOpB0, angOpB, ST_THIN);

// --- Marcatori dei punti ---
circle(A0, 0.072, { fill: "black", stroke: null });
circle(B0, 0.072, { fill: COL_RED, stroke: null });
circle(B, 0.072, { fill: COL_BLUE, stroke: null });

// =========================================================================
// VISTA DESTRA: Sezione trasversale nel piano (z, y)
// =========================================================================

const R_sec = 1.48;
const xCs = 4.05;
const C = [xCs, 0];
const r1 = 1.12;
const a0 = 196;
const a1 = 236;
const r2 = 1.02;
const a2 = -18;

const P_B0 = polar(r1, a0, C);
const P_B = polar(r1, a1, C);
const P_2 = polar(r2, a2, C);

// --- Circonferenza di sezione ---
circle(C, R_sec, { stroke: "#222222", width: 0.85, fill: "white" });

// --- Assi y e z ---
line(xCs, -R_sec - 0.34, xCs, R_sec, ST_AXIS);
arrow(xCs, R_sec, xCs, R_sec + 0.75, {
  stroke: "black",
  width: 0.75,
  headSize: 0.16,
  headAngle: 26,
});

line(xCs - R_sec, 0, xCs + R_sec + 0.25, 0, ST_AXIS);
arrow(xCs - R_sec, 0, xCs - R_sec - 0.78, 0, {
  stroke: "black",
  width: 0.75,
  headSize: 0.16,
  headAngle: 26,
});

// --- Raggi r1, r2 ---
line(C, polar(r1 + 0.18, a0, C), ST_RAD);
line(C, polar(r1 + 0.18, a1, C), ST_RAD);
line(C, P_2, ST_RAD);

// --- Angolo theta nella sezione ---
const rTh = 0.56;
arc(C[0], C[1], rTh, a0, a1, ST_THIN);
arcArrow(C[0], C[1], rTh, 166, a0, {
  ...ST_THIN,
  headSize: 0.11,
  headAngle: 22,
});
arcArrow(C[0], C[1], rTh, 256, a1, {
  ...ST_THIN,
  headSize: 0.11,
  headAngle: 22,
});

// --- Elementi dA1, dA2 e forze tangenziali dF1, dF2 ---
rotatedSquare(P_B, 0.23, a1, { stroke: "#333333", width: 0.6, fill: "white" });
rotatedSquare(P_2, 0.22, a2, { stroke: "#333333", width: 0.6, fill: "white" });

const F1_end = polar(0.62, a1 + 90, P_B);
const F2_end = polar(0.62, a2 + 90, P_2);
arrow(P_B, F1_end, { stroke: "black", width: 0.7, headSize: 0.13, headAngle: 22 });
arrow(P_2, F2_end, { stroke: "black", width: 0.7, headSize: 0.13, headAngle: 22 });

// --- Marcatori dei punti nella sezione ---
circle(P_B0, 0.072, { fill: COL_RED, stroke: null });
circle(P_B, 0.072, { fill: COL_BLUE, stroke: null });
circle(P_2, 0.072, { fill: COL_GREEN, stroke: null });

// =========================================================================
// ETICHETTE
// =========================================================================

// --- Etichette vista sinistra ---
label("$M_t$", [-4.58, 0.72], { anchor: "left", dx: -0.04, size: 10 });
label("$O$", O, { anchor: "above-right", dx: 0.08, dy: 0.07, size: 9.5 });
label("$A_0$", A0, { anchor: "below", dy: -0.10, size: 9.5 });
label("$l$", [-1.55, 0], { anchor: "center", size: 9.5 });
label("$gamma_1$", [-2.62, -0.58], { anchor: "right", dx: 0.08, size: 10 });
label("$O'$", Op, { anchor: "above-right", dx: 0.07, dy: 0.07, size: 9.5 });
label("$B_0$", [xOp - 0.24, 0.04], { anchor: "above-left", dx: -0.02, dy: 0.02, size: 9.5 });
label("$B$", B, { anchor: "below-right", dx: 0.08, dy: -0.02, size: 9.5 });
label("$theta$", [xOp + 0.05, -0.34], { anchor: "right", dx: 0.03, size: 9.5 });
label("$x$", [xOp + 1.38, -0.10], { anchor: "below", dy: -0.05, size: 10 });

// --- Etichette vista destra ---
label("$y$", [xCs + 0.22, R_sec + 0.68], { anchor: "center", size: 10.5 });
label("$z$", [xCs - R_sec - 0.68, -0.16], { anchor: "center", size: 10.5 });
label("$theta$", [xCs - 0.72, -0.42], { anchor: "center", size: 9.5 });
label("$B_0$", [P_B0[0] - 0.32, P_B0[1] - 0.08], { anchor: "center", size: 9.5 });
label("$B$", [P_B[0] - 0.34, P_B[1] + 0.06], { anchor: "center", size: 9.5 });
label("$r_1$", [mid(C, P_B, 0.44)[0] + 0.18, mid(C, P_B, 0.44)[1] - 0.10], { anchor: "center", size: 9.5 });
label("$d A_1$", [P_B[0] + 0.42, P_B[1] + 0.14], { anchor: "center", size: 9.5 });
label("$d F_1$", [F1_end[0] + 0.28, F1_end[1] - 0.26], { anchor: "center", size: 9.5 });
label("$r_2$", mid(C, P_2, 0.52), { anchor: "above", dy: 0.09, size: 9.5 });
label("$d A_2$", [P_2[0] + 0.12, P_2[1] - 0.34], { anchor: "center", size: 9.5 });
label("$d F_2$", [F2_end[0] + 0.36, F2_end[1] + 0.14], { anchor: "center", size: 9.5 });
```)
