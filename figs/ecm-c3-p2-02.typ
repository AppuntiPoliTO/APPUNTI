// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R = 2.15;
const phi = 20;
const Ft = 2.65;
const Fr = Ft * Math.tan(rad(phi));

const O = [0, 0];
const P = [0, R];

const ST_PITCH = { stroke: "black", width: 0.65, dash: [14, 3, 2.5, 3] };
const ST_LINE = { stroke: "#222222", width: 0.55 };
const ST_DASH = { stroke: "#222222", width: 0.55, dash: "dashed" };
const ST_COMP = { stroke: "black", width: 1.9, headSize: 0.22, headAngle: 20 };
const ST_RES = { stroke: "#111111", width: 0.65, headSize: 0.18, headAngle: 20 };
const ST_TORQUE = { stroke: "black", width: 1.5, headSize: 0.20, headAngle: 22 };
const ST_ROT = { stroke: "#222222", width: 0.6, headSize: 0.15, headAngle: 22 };

// --- Cerchio primitivo e assi ---
circle(O, R, ST_PITCH);
line([0, -R - 0.38], P, ST_LINE);
line([-Ft - 0.35, 0], [R + 0.35, 0], ST_LINE);

// --- Quota diametro primitivo d2 ---
const pDim1 = polar(R, -135);
const pDim2 = polar(R, 45);
dimension(pDim1, pDim2, "$D_2$", {
  offset: -(R + 0.52),
  extension: 0.14,
  gap: 0.0,
  headSize: 0.16,
  stroke: "#222222",
  width: 0.55,
  labelOpts: { size: 9.0 }
});

// --- Scomposizione forza F32 sul punto primitivo ---
const f32Tail = [Ft, R + Fr];
line([0, R + Fr], f32Tail, ST_DASH);
line([Ft, R], f32Tail, ST_DASH);

arrow(f32Tail, P, ST_RES);
arrow([Ft, R], P, ST_COMP);
arrow([0, R + Fr], P, ST_COMP);
arcArrow(P[0], P[1], 1.52, 0, phi, { stroke: "#222222", width: 0.48, head: "both", headSize: 0.11 });
label("$alpha$", polar(1.72, phi / 2, P), { anchor: "right", dx: 0.04, size: 8.8 });

// --- Scomposizione reazione Fa2 sul centro a ---
const fa2Tail = [-Ft, -Fr];
line([-Ft, 0], fa2Tail, ST_DASH);
line(fa2Tail, [0, -Fr], ST_DASH);

arrow(fa2Tail, O, ST_RES);
arrow([-Ft, 0], O, ST_COMP);
arrow([0, -Fr], O, ST_COMP);

// --- Coppia Ta2 e rotazione n2 ---
arcArrow(0, 0, 1.12, 72, 24, ST_TORQUE);
arcArrow(0, 0, R + 0.38, 160, 128, ST_ROT);

// --- Etichette ---
label("$F_(32,r)$", [0, R + Fr * 0.62], { anchor: "left", dx: -0.14, size: 9.0 });
label("$F_(32)$", f32Tail, { anchor: "right", dx: 0.14, size: 9.0 });
label("$F_(32,t)$", [Ft - 0.22, R], { anchor: "below", dy: -0.14, size: 9.0 });

label("$F_(a 2,t)$", [-Ft * 0.54, 0], { anchor: "above", dy: 0.14, size: 9.0 });
label("$F_(a 2,r)$", [0, -Fr * 0.56], { anchor: "right", dx: 0.14, size: 9.0 });
label("$F_(a 2)$", fa2Tail, { anchor: "below", dy: -0.14, size: 9.0 });

label("$M_(a 2)$", polar(1.20, 52), { anchor: "above-right", dx: 0.04, dy: 0.04, size: 9.0 });
label("$n_2$", polar(R + 0.48, 144), { anchor: "above-left", dx: -0.04, dy: 0.04, size: 9.0 });
label("$a$", O, { anchor: "above-right", dx: 0.10, dy: 0.08, size: 9.0 });
label("2", polar(R + 0.16, -20), { anchor: "right", dx: 0.04, size: 9.0 });
```)
