// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const C = [2.01, -3.52];
const R_mid = 5.77;
const s = 0.78;
const R_in = R_mid - s / 2;
const R_out = R_mid + s / 2;

const theta1 = 160.2;
const theta2 = 134.3;
const thetaS = 136.5;

const P_O = [4.80, -1.73];

// Punti medi delle facce di estremità dell'elemento
const A = polar(R_mid, theta1, C);
const B = polar(R_mid, theta2, C);

// Direzione tangente (retta d'azione di dF) e proiezione ortogonale H di P_O
const u = vsub(B, A);
const tHat = vnorm(u);
const sH = (P_O[0] - A[0]) * tHat[0] + (P_O[1] - A[1]) * tHat[1];
const H = vadd(A, vmul(tHat, sH));

const lineStart = vadd(A, vmul(tHat, -2.25));
const lineEnd = vadd(H, vmul(tHat, 1.55));

// --- Stili condivisi ---
const ST_WALL = { stroke: "black", width: 1.0, fill: null, join: "round" };
const ST_AREA = { stroke: "black", width: 0.75, fill: "#d0e1f9", join: "round" };
const ST_LINE = { stroke: "black", width: 0.75 };
const ST_FORCE = { stroke: "#2e6b3e", width: 2.1, head: "end", headSize: 0.28, headAngle: 22 };
const ST_DELTA = { stroke: "black", width: 1.25, dash: [5.5, 3.0], cap: "butt" };
const ST_DIM = { stroke: "black", width: 0.9, headSize: 0.19, headAngle: 24 };
const ST_EXT = { stroke: "#222222", width: 0.55 };

// --- Livello 1: triangolo elementare dΩ ---
polygon([A, B, P_O], ST_AREA);

// --- Livello 2: elemento curvo di parete di spessore s e lunghezza dl ---
const out1 = polar(R_out, theta1, C);
const in2 = polar(R_in, theta2, C);
path(ST_WALL)
  .moveTo(out1[0], out1[1])
  .arc(C[0], C[1], R_out, theta1, theta2)
  .lineTo(in2[0], in2[1])
  .arc(C[0], C[1], R_in, theta2, theta1)
  .close();

// --- Livello 3: retta d'azione e braccio ortogonale δ ---
line(lineStart, lineEnd, ST_LINE);
line(H, P_O, ST_DELTA);

// --- Livello 4: vettore forza dF e quote s, dl ---
const dF_start = mid(A, B, 0.52);
const dF_end = vadd(A, vmul(tHat, -1.50));
arrow(dF_start, dF_end, ST_FORCE);

// Frecce dello spessore s
const sOutTip = polar(R_out, thetaS, C);
const sOutTail = polar(R_out + 1.35, thetaS, C);
const sInTip = polar(R_in, thetaS, C);
const sInTail = polar(R_in - 1.35, thetaS, C);
arrow(sOutTail, sOutTip, ST_DIM);
arrow(sInTail, sInTip, ST_DIM);

// Arco quotato dl e linea di estensione inferiore
const R_dl = R_out + 0.72;
line(polar(R_out + 0.06, theta1, C), polar(R_dl + 0.42, theta1, C), ST_EXT);
arcArrow(C[0], C[1], R_dl, theta1, thetaS, {
  stroke: "black",
  width: 0.85,
  head: "both",
  headSize: 0.20,
  headAngle: 24
});

// --- Livello 5: etichette ---
const thetaMid = (theta1 + thetaS) / 2;
label("$d l$", polar(R_dl + 0.30, thetaMid, C), { anchor: "left", size: 11 });
label("$s$", polar(R_out + 1.30, theta2 - 4.5, C), { anchor: "above-right", dx: 0.05, dy: 0.05, size: 11 });
label("$delta$", perp(H, P_O, 0.36, 0.42), { anchor: "above-right", size: 11 });
label("$d Omega$", [0.22, -1.06], { anchor: "center", size: 11 });
label("$d F$", perp(dF_start, dF_end, 0.30, 0.80), { anchor: "right", dx: 0.06, size: 11, color: "#2e6b3e" });
```)
