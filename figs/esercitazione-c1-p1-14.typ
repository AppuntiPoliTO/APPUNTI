// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e proiezione 3D ---
const UX = [0.97, -0.24];
const UY = [0.0, 1.0];
const UZ = [-0.76, -0.44];

const P = (x, y, z) => [
  x * UX[0] + y * UY[0] + z * UZ[0],
  x * UX[1] + y * UY[1] + z * UZ[1]
];

const xStart = -0.55;
const xA = 0.0;
const xW = 2.6;
const xB = 5.8;
const xEnd = 6.35;
const r = 1.15;
const xC = 4.35;
const rC = 0.34;

// --- Stili e colori ---
const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";
const COL_REACT = "#1f4e8c";

const ST_SHAFT = { stroke: COL_MAIN, width: 1.2, cap: "round" };
const ST_DISK = { stroke: COL_MAIN, width: 1.2, fill: "white" };
const ST_DIM = { stroke: COL_MAIN, width: 0.55 };
const ST_LOAD = { stroke: COL_LOAD, width: 1.0, headSize: 0.16, headAngle: 24 };
const ST_REACT = { stroke: COL_REACT, width: 1.0, headSize: 0.16, headAngle: 24 };
const ST_TRIAD = { stroke: COL_MAIN, width: 0.65, headSize: 0.12, headAngle: 24 };

// --- Punti notevoli ---
const S_start = P(xStart, 0, 0);
const A = P(xA, 0, 0);
const W = P(xW, 0, 0);
const T = P(xW, r, 0);
const W_bot = P(xW, -r, 0);
const B = P(xB, 0, 0);
const S_end = P(xEnd, 0, 0);

// --- Livello 1: semialbero posteriore ---
line(S_start, W, ST_SHAFT);

// --- Livello 2: disco ruota e quota raggio ---
parametric(
  (t) => P(xW, r * Math.cos(t), r * Math.sin(t)),
  0,
  2 * Math.PI,
  { samples: 120, closed: true, ...ST_DISK }
);

const R_rim = P(xW, r * Math.cos(rad(125)), r * Math.sin(rad(125)));
arrow(W, R_rim, { ...ST_DIM, head: "end", headSize: 0.11, headAngle: 24 });

// --- Livello 3: semialbero anteriore e vincoli ---
line(W, S_end, ST_SHAFT);

const drawSupport = (xPos) => {
  const pt = P(xPos, 0, 0);
  const halfLen = 0.14;
  const offY = 0.08;
  for (const s of [-1, 1]) {
    line(
      P(xPos - halfLen, s * offY, 0),
      P(xPos + halfLen, s * offY, 0),
      { stroke: COL_MAIN, width: 0.9 }
    );
  }
  circle(pt, 0.05, { fill: COL_MAIN, stroke: null });
};

drawSupport(xA);
drawSupport(xB);

// --- Livello 4: quote a, l ---
const yDimA = -1.55;
const yDimL = -1.98;
const extGap = 0.18;
const extOver = 0.11;

const pA_a = P(xA, yDimA, 0);
const pW_a = P(xW, yDimA, 0);
const pA_l = P(xA, yDimL, 0);
const pB_l = P(xB, yDimL, 0);

line(P(xA, -extGap, 0), P(xA, yDimL - extOver, 0), ST_DIM);
line(P(xW, -r - 0.10, 0), P(xW, yDimA - extOver, 0), ST_DIM);
line(P(xB, -extGap, 0), P(xB, yDimL - extOver, 0), ST_DIM);

arrow(pA_a, pW_a, { ...ST_DIM, head: "both", headSize: 0.11, headAngle: 24 });
arrow(pA_l, pB_l, { ...ST_DIM, head: "both", headSize: 0.11, headAngle: 24 });

// --- Livello 5: carichi e reazioni ---
const L_load = 1.05;
const Ft_end = P(xW, r, L_load);
const Fr_end = P(xW, r - 0.90, 0);
const Fa_end = P(xW + L_load, r, 0);

arrow(T, Ft_end, ST_LOAD);
arrow(T, Fr_end, ST_LOAD);
arrow(T, Fa_end, ST_LOAD);
circle(T, 0.045, { fill: COL_LOAD, stroke: null });

const torquePt = (degVal) => P(xC, rC * Math.cos(rad(degVal)), rC * Math.sin(rad(degVal)));
parametric(
  (degVal) => torquePt(degVal),
  190,
  -25,
  { samples: 60, stroke: COL_LOAD, width: 1.0 }
);
arrow(torquePt(-17), torquePt(-25), { ...ST_LOAD, headSize: 0.13 });

const L_react = 1.05;
const R1xy_end = P(xA, L_react, 0);
const R1xz_end = P(xA, 0, -L_react);
const R2xy_end = P(xB, L_react, 0);
const R2xz_end = P(xB, 0, -L_react);
const RBa_start = P(xEnd + 1.05, 0, 0);
const RBa_end = P(xEnd + 0.12, 0, 0);

arrow(A, R1xy_end, ST_REACT);
arrow(A, R1xz_end, ST_REACT);
arrow(B, R2xy_end, ST_REACT);
arrow(B, R2xz_end, ST_REACT);
arrow(RBa_start, RBa_end, ST_REACT);

// --- Terna di riferimento ---
const O = [7.15, -3.10];
const L_ax = 0.72;
const Ox = vadd(O, vmul(UX, L_ax));
const Oy = vadd(O, vmul(UY, L_ax));
const Oz = vadd(O, vmul(UZ, L_ax));

arrow(O, Ox, ST_TRIAD);
arrow(O, Oy, ST_TRIAD);
arrow(O, Oz, ST_TRIAD);
circle(O, 0.035, { fill: COL_MAIN, stroke: null });

// --- Livello 6: etichette ---
label("$A$", A, { anchor: "below-left", dx: -0.09, dy: -0.06, size: 8.5 });
label("$B$", B, { anchor: "below-left", dx: -0.09, dy: -0.06, size: 8.5 });

label("$F_t$", Ft_end, { anchor: "above-left", dx: -0.04, dy: 0.04, size: 8.5, color: COL_LOAD });
label("$F_r$", mid(T, Fr_end, 0.56), { anchor: "right", dx: 0.09, size: 8.5, color: COL_LOAD });
label("$F_a$", Fa_end, { anchor: "above-right", dx: 0.04, dy: 0.02, size: 8.5, color: COL_LOAD });
label("$C$", torquePt(5), { anchor: "above", dy: 0.08, size: 8.5, color: COL_LOAD });

label('$R_("1xy")$', R1xy_end, { anchor: "right", dx: 0.08, dy: -0.03, size: 8.5, color: COL_REACT });
label('$R_("1xz")$', R1xz_end, { anchor: "right", dx: 0.07, dy: 0.02, size: 8.5, color: COL_REACT });
label('$R_("2xy")$', R2xy_end, { anchor: "above", dy: 0.06, size: 8.5, color: COL_REACT });
label('$R_("2xz")$', R2xz_end, { anchor: "above-right", dx: 0.05, dy: 0.03, size: 8.5, color: COL_REACT });
label('$R_("Ba")$', mid(RBa_start, RBa_end, 0.45), { anchor: "above-right", dx: 0.04, dy: 0.09, size: 8.5, color: COL_REACT });

label("$r$", perp(W, R_rim, -0.14, 0.55), { anchor: "above-left", size: 8.5 });
label("$a$", perp(pA_a, pW_a, -0.12), { anchor: "below", dy: -0.03, size: 8.5 });
label("$l$", perp(pA_l, pB_l, -0.12), { anchor: "below", dy: -0.03, size: 8.5 });

label("$x$", Ox, { anchor: "above-right", dx: 0.04, dy: 0.02, size: 8.5 });
label("$y$", Oy, { anchor: "above", dy: 0.04, size: 8.5 });
label("$z$", Oz, { anchor: "below-left", dx: -0.04, dy: -0.02, size: 8.5 });
```)
