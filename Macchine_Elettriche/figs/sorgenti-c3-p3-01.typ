// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
// --- Parametri e stili ---
const C_VOLT = "#8c3824";
const C_CURR = "#1f4e8c";
const C_FLUX = "#5b3a8c";
const C_CONST = "#666666";
const C_BLK = "#000000";

const HEAD = { headSize: 0.14, headAngle: 24 };
const ST_VOLT = { stroke: C_VOLT, width: 0.9, ...HEAD };
const ST_CURR = { stroke: C_CURR, width: 0.9, ...HEAD };
const ST_FLUX = { stroke: C_FLUX, width: 0.9, ...HEAD };
const ST_DASH = { stroke: C_CONST, width: 0.5, dash: "dashed" };
const ST_AUX = { stroke: C_BLK, width: 0.5 };
const LBL = { size: 9 };

// --- Geometria diagramma principale (sinistra) ---
const O = [0, 0];
const lenPhi = 2.4;
const hE1 = 5.45;
const hE2 = 3.45;

const angI2 = 54;
const lenI2 = 2.65;
const lenI2p = 1.45;
const angI0 = 20;
const lenI0 = 0.90;

const P_phi = [lenPhi, 0];
const P_E1 = [0, hE1];
const P_E2 = [0, hE2];
const P_I2 = polar(lenI2, angI2, O);
const P_I2p = polar(lenI2p, angI2, O);
const P_I10 = polar(lenI0, angI0, O);
const P_I1 = vadd(P_I2p, P_I10);
const angI1 = deg(Math.atan2(P_I1[1], P_I1[0]));

// Triangolo cadute secondarie: V2 + R2*I2 + jX2*I2 = E2
const dR2 = 0.48;
const dX2 = 0.68;
const vR2 = polar(dR2, angI2);
const vX2 = polar(dX2, angI2 + 90);
const P_C2 = vsub(P_E2, vX2);
const P_V2 = vsub(P_C2, vR2);
const angV2 = deg(Math.atan2(P_V2[1], P_V2[0]));

// Triangolo cadute primarie: E1 + R1*I1 + jX1*I1 = V1
const dR1 = 0.48;
const dX1 = 1.75;
const vR1 = polar(dR1, angI1);
const vX1 = polar(dX1, angI1 + 90);
const P_C1 = vadd(P_E1, vR1);
const P_V1 = vadd(P_C1, vX1);
const angV1 = deg(Math.atan2(P_V1[1], P_V1[0]));

// --- Geometria dettaglio corrente a vuoto (destra) ---
const Od = [5.1, 1.5];
const lenIm = 1.35;
const lenIfe = lenIm * Math.tan(rad(angI0));
const P_dPhi = vadd(Od, [2.35, 0]);
const P_dIm = vadd(Od, [lenIm, 0]);
const P_dIfe = vadd(Od, [0, lenIfe]);
const P_dI10 = vadd(Od, [lenIm, lenIfe]);

// --- Helper freccia di raccordo ---
function blockArrow(p1, p2, shaftHalf, headHalf, headLen) {
  const u = vnorm(vsub(p2, p1));
  const n = [-u[1], u[0]];
  const base = vsub(p2, vmul(u, headLen));
  const pts = [
    vadd(p1, vmul(n, shaftHalf)),
    vadd(base, vmul(n, shaftHalf)),
    vadd(base, vmul(n, headHalf)),
    p2,
    vsub(base, vmul(n, headHalf)),
    vsub(base, vmul(n, shaftHalf)),
    vsub(p1, vmul(n, shaftHalf)),
  ];
  polygon(pts, { stroke: C_BLK, width: 0.7, fill: "white" });
}

// --- Livello 1: linee di costruzione e archi angoli ---
line(P_I2p, P_I1, ST_DASH);
line(P_I10, P_I1, ST_DASH);
line(P_I1, polar(4.85, angI1, O), ST_DASH);

const rPhi1 = 4.30;
arcArrow(0, 0, rPhi1, angV1, angI1, { ...ST_AUX, head: "end", headSize: 0.12, headAngle: 24 });

const rPhi2 = 1.85;
arcArrow(0, 0, rPhi2, angV2, angI2, { ...ST_AUX, head: "end", headSize: 0.12, headAngle: 24 });

// Dettaglio destro: asse verticale e proiezioni
line(Od, vadd(Od, [0, 1.65]), ST_DASH);
line(P_dIfe, P_dI10, ST_DASH);
line(P_dIm, P_dI10, ST_DASH);

// --- Livello 2: fasori diagramma principale ---
arrow(O, P_phi, ST_FLUX);

// Correnti
arrow(O, P_I2, ST_CURR);
arrow(O, P_I2p, ST_CURR);
arrow(O, P_I10, ST_CURR);
arrow(O, P_I1, ST_CURR);

// Tensioni e f.e.m.
arrow(O, P_E1, ST_VOLT);
arrow(O, P_E2, ST_VOLT);
arrow(O, P_V2, ST_VOLT);
arrow(O, P_V1, ST_VOLT);

// Triangoli di caduta
arrow(P_V2, P_C2, ST_VOLT);
arrow(P_C2, P_E2, ST_VOLT);
arrow(P_V2, P_E2, ST_VOLT);

arrow(P_E1, P_C1, ST_VOLT);
arrow(P_C1, P_V1, ST_VOLT);
arrow(P_E1, P_V1, ST_VOLT);

// --- Livello 3: fasori dettaglio destro e freccia di raccordo ---
arrow(Od, P_dPhi, ST_FLUX);
arrow(Od, P_dIm, ST_CURR);
arrow(Od, P_dIfe, ST_CURR);
arrow(Od, P_dI10, ST_CURR);

blockArrow([2.35, 0.88], [4.22, 1.32], 0.08, 0.19, 0.38);

// --- Livello 4: linee di richiamo per Delta V1 e Delta V2 ---
const mDV1 = mid(P_E1, P_V1, 0.55);
const L_DV1 = [-1.18, 6.15];
bezier(L_DV1[0], L_DV1[1], -0.85, 6.15, -0.75, 6.32, mDV1[0] - 0.04, mDV1[1], ST_AUX);
circle(mDV1, 0.03, { fill: C_BLK, stroke: null });

const mDV2 = mid(P_V2, P_E2, 0.52);
const L_DV2 = [-0.62, 2.95];
bezier(L_DV2[0], L_DV2[1], -0.32, 2.95, -0.22, 3.22, mDV2[0] - 0.04, mDV2[1], ST_AUX);
circle(mDV2, 0.03, { fill: C_BLK, stroke: null });

// --- Livello 5: etichette ---
// Flusso
label("$overline(Phi)$", P_phi, { ...LBL, anchor: "right", dx: 0.16, color: C_FLUX });
label("$overline(Phi)$", P_dPhi, { ...LBL, anchor: "right", dx: 0.16, color: C_FLUX });

// Correnti sinistra
label("$overline(I)_(1 0)$", P_I10, { ...LBL, anchor: "right", dx: 0.16, dy: 0.02, color: C_CURR });
label("$overline(I)_1$", P_I1, { ...LBL, anchor: "right", dx: 0.16, dy: -0.04, color: C_CURR });
label("$overline(I)'_2$", P_I2p, { ...LBL, anchor: "above-left", dx: -0.10, dy: 0.08, color: C_CURR });
label("$overline(I)_2$", P_I2, { ...LBL, anchor: "right", dx: 0.15, dy: 0.04, color: C_CURR });

// Correnti dettaglio destro
label("$overline(I)_m$", mid(Od, P_dIm), { ...LBL, anchor: "below", dy: -0.16, color: C_CURR });
label('$overline(I)_("fe")$', mid(Od, P_dIfe), { ...LBL, anchor: "left", dx: -0.16, color: C_CURR });
label("$overline(I)_(1 0)$", P_dI10, { ...LBL, anchor: "above-right", dx: 0.10, dy: 0.10, color: C_CURR });

// Tensioni e cadute sinistra
label("$overline(V)_2$", mid(O, P_V2, 0.86), { ...LBL, anchor: "right", dx: 0.16, color: C_VOLT });
label("$overline(E)_2$", [-0.46, hE2], { ...LBL, anchor: "left", dx: -0.12, color: C_VOLT });
label("$R_2 overline(I)_2$", mid(P_V2, P_C2), { ...LBL, anchor: "right", dx: 0.18, dy: -0.06, color: C_VOLT });
label("$j X_2 overline(I)_2$", mid(P_C2, P_E2), { ...LBL, anchor: "above-right", dx: 0.12, dy: 0.10, color: C_VOLT });
label("$Delta overline(V)_2$", L_DV2, { ...LBL, anchor: "left", dx: -0.10, color: C_VOLT });

label("$overline(E)_1$", [0, hE1 - 0.45], { ...LBL, anchor: "right", dx: 0.16, color: C_VOLT });
label("$overline(V)_1$", P_V1, { ...LBL, anchor: "left", dx: -0.16, color: C_VOLT });
label("$R_1 overline(I)_1$", mid(P_E1, P_C1), { ...LBL, anchor: "right", dx: 0.22, dy: -0.06, color: C_VOLT });
label("$j X_1 overline(I)_1$", mid(P_C1, P_V1), { ...LBL, anchor: "above-right", dx: 0.12, dy: 0.10, color: C_VOLT });
label("$Delta overline(V)_1$", L_DV1, { ...LBL, anchor: "left", dx: -0.10, color: C_VOLT });

// Angoli
label("$phi_1$", polar(rPhi1 + 0.30, (angV1 + angI1) / 2, O), { ...LBL, anchor: "center", color: C_BLK });
label("$phi_2$", polar(rPhi2 + 0.30, (angV2 + angI2) / 2, O), { ...LBL, anchor: "center", color: C_BLK });
```)
