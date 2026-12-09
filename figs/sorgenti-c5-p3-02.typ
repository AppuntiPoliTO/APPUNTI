// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_AXIS = "#000000";
const COL_C1 = "#8c3824";
const COL_C2 = "#1f4e8c";
const COL_PROJ = "#666666";

const HEAD = 0.13;
const R_PT = 0.065;

const xMin = -0.35;
const xMax = 3.65;
const yMin = -0.5;
const yMax = 4.15;

const w01 = 3.15;
const w02 = 1.95;
const cSp1 = 2.15;
const cSp2 = (cSp1 * w01) / w02;
const iSp = 2.75;

const mC1 = -cSp1 / w01;
const mC2 = -cSp2 / w02;
const mI1 = -iSp / w01;
const mI2 = -iSp / w02;

// Curva di carico Cr(w) = a0 + a1*w + a2*w^2
const a0 = 0.14;
const a1 = 0.04;
const a2 = 0.06;
const Cr = (w) => a0 + a1 * w + a2 * w * w;

function solveQuad(qa, qb, qc) {
  return (-qb + Math.sqrt(qb * qb - 4 * qa * qc)) / (2 * qa);
}

const w1 = solveQuad(a2, a1 - mC1, a0 - cSp1);
const c1 = Cr(w1);
const w2 = solveQuad(a2, a1 - mC2, a0 - cSp2);
const c2 = Cr(w2);

const xR = 4.95;

// --- Pannello sinistro: C(omega) ---
group(() => {
  axes(xMin, xMax, yMin, yMax, {
    xStep: false,
    yStep: false,
    width: 0.5,
    stroke: COL_AXIS,
    headSize: HEAD
  });

  // Caratteristiche C(omega)
  const x1L = -0.22;
  const x1R = 3.5;
  line([x1L, cSp1 + mC1 * x1L], [x1R, cSp1 + mC1 * x1R], {
    width: 0.9,
    stroke: COL_C1
  });

  const x2L = -0.18;
  const x2R = 2.18;
  line([x2L, cSp2 + mC2 * x2L], [x2R, cSp2 + mC2 * x2R], {
    width: 0.9,
    stroke: COL_C2
  });

  // Curva di carico Cr
  const xCrEnd = 2.75;
  plot(Cr, 0, xCrEnd, { width: 0.9, stroke: COL_AXIS, samples: 120 });

  // Proiezioni dei punti di lavoro
  line([w1, c1], [w1, 0], { width: 0.5, stroke: COL_PROJ, dash: "dashed" });
  line([w2, c2], [w2, 0], { width: 0.5, stroke: COL_PROJ, dash: "dashed" });

  // Frecce corte per omega_02 e omega_01
  arrow([w02, -0.72], [w02, -0.13], { width: 0.5, stroke: COL_AXIS, headSize: HEAD });
  arrow([w01, -0.72], [w01, -0.13], { width: 0.5, stroke: COL_AXIS, headSize: HEAD });

  // Punti notevoli
  for (const p of [[0, cSp1], [0, cSp2], [w01, 0], [w02, 0], [w1, c1], [w2, c2]]) {
    circle(p, R_PT, { fill: "white", stroke: COL_AXIS, width: 0.75 });
  }

  // Etichette
  label("$C$", [0, yMax], { anchor: "right", dx: 0.15, size: 9, color: COL_AXIS });
  label("$omega$", [xMax, 0], { anchor: "right", dx: 0.15, size: 9, color: COL_AXIS });
  label("$0$", [0, 0], { anchor: "below-left", dx: -0.14, dy: -0.14, size: 9, color: COL_AXIS });

  label('$C_("sp" 2)$', [0, cSp2], { anchor: "below-left", dx: -0.14, dy: -0.04, size: 9, color: COL_C2 });
  label('$C_("sp" 1)$', [0, cSp1], { anchor: "below-left", dx: -0.14, dy: -0.04, size: 9, color: COL_C1 });

  label("$Phi_2$", perp([0, cSp2], [w02, 0], 0.22, 0.28), {
    anchor: "above-right",
    size: 9,
    color: COL_C2
  });
  label("$Phi_1$", perp([0, cSp1], [w01, 0], 0.22, 0.56), {
    anchor: "above-right",
    size: 9,
    color: COL_C1
  });
  label("$C_r$", [xCrEnd, Cr(xCrEnd)], {
    anchor: "above-right",
    dx: 0.08,
    dy: 0.08,
    size: 9,
    color: COL_AXIS
  });

  label("$omega_2$", [w2, 0], { anchor: "below-left", dx: -0.05, dy: -0.15, size: 9, color: COL_C2 });
  label("$omega_1$", [w1, 0], { anchor: "below-right", dx: 0.06, dy: -0.15, size: 9, color: COL_C1 });
  label("$omega_(0 2)$", [w02, -0.75], { anchor: "below", dy: -0.1, size: 9, color: COL_C2 });
  label("$omega_(0 1)$", [w01, -0.75], { anchor: "below", dy: -0.1, size: 9, color: COL_C1 });
});

// --- Pannello destro: I_a(omega) ---
group(() => {
  translate(xR, 0);

  axes(xMin, xMax, yMin, yMax, {
    xStep: false,
    yStep: false,
    width: 0.5,
    stroke: COL_AXIS,
    headSize: HEAD
  });

  // Caratteristiche I_a(omega)
  const x1L = -0.22;
  const x1R = 3.45;
  line([x1L, iSp + mI1 * x1L], [x1R, iSp + mI1 * x1R], {
    width: 0.9,
    stroke: COL_C1
  });

  const x2L = -0.2;
  const x2R = 2.22;
  line([x2L, iSp + mI2 * x2L], [x2R, iSp + mI2 * x2R], {
    width: 0.9,
    stroke: COL_C2
  });

  // Punti notevoli
  for (const p of [[0, iSp], [w01, 0], [w02, 0]]) {
    circle(p, R_PT, { fill: "white", stroke: COL_AXIS, width: 0.75 });
  }

  // Etichette
  label("$I_a$", [0, yMax], { anchor: "right", dx: 0.15, size: 9, color: COL_AXIS });
  label("$omega$", [xMax, 0], { anchor: "right", dx: 0.15, size: 9, color: COL_AXIS });
  label("$0$", [0, 0], { anchor: "below-left", dx: -0.14, dy: -0.14, size: 9, color: COL_AXIS });

  label('$I_("sp" 1) = I_("sp" 2)$', [0, iSp], {
    anchor: "above-right",
    dx: 0.16,
    dy: 0.14,
    size: 9,
    color: COL_AXIS
  });

  label("$Phi_1$", perp([0, iSp], [w01, 0], 0.22, 0.56), {
    anchor: "above-right",
    size: 9,
    color: COL_C1
  });
  label("$Phi_2$", perp([0, iSp], [w02, 0], -0.22, 0.62), {
    anchor: "below-left",
    size: 9,
    color: COL_C2
  });

  label("$omega_(0 2)$", [w02, 0], { anchor: "below-left", dx: -0.05, dy: -0.16, size: 9, color: COL_C2 });
  label("$omega_(0 1)$", [w01, 0], { anchor: "below-left", dx: -0.05, dy: -0.16, size: 9, color: COL_C1 });
});
```)
