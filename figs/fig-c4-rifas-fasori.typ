// figura jsdraw (niente @preview/cetz: qui)
#import "_helpers.typ": circuit-draw
#circuit-draw(unit: 1cm, ```js
const O = [0, 0];
const V = [4.6, 0];
const I = polar(4.2, -45);      // [2.97, -2.97]
const IC = [0, 1.95];
const Ip = [I[0], I[1] + IC[1]]; // [2.97, -1.02]

const phiDeg = -45;
const phiPDeg = deg(Math.atan2(Ip[1], Ip[0]));

// Costruzioni tratteggiate
line(I, Ip, { stroke: COL_AUX, width: 0.65, dash: "dashed" });
line(IC, Ip, { stroke: COL_AUX, width: 0.65, dash: "dashed" });

// Archi degli sfasamenti
const rPhi = 1.15;
const rPhiP = 1.90;
arcArrow(0, 0, rPhi, 0, phiDeg, { stroke: COL_I, width: 0.55, headSize: 0.13 });
arcArrow(0, 0, rPhiP, 0, phiPDeg, { stroke: COL_WAVE, width: 0.55, headSize: 0.13 });

// Fasori
arrow(O, V, { stroke: COL_V, width: 0.95, headSize: 0.16, headAngle: 24 });
arrow(O, I, { stroke: COL_I, width: 0.95, headSize: 0.16, headAngle: 24 });
arrow(O, IC, { stroke: COL_WAVE, width: 0.95, headSize: 0.16, headAngle: 24 });
arrow(O, Ip, { stroke: COL_WAVE, width: 0.95, headSize: 0.16, headAngle: 24 });

// Etichette
label("$overline(V)$", [V[0], 0], { anchor: "right", dx: 0.14, size: 9, color: COL_V });
label("$overline(I)_C$", [0, IC[1] * 0.55], { anchor: "left", dx: -0.16, size: 9, color: COL_WAVE });
label("$overline(I)_C$", [I[0], (I[1] + Ip[1]) / 2], { anchor: "right", dx: 0.16, size: 8.5, color: COL_AUX });
label("$overline(I)$", [I[0] * 0.55, I[1] * 0.55], { anchor: "below-left", dx: -0.06, dy: -0.06, size: 9, color: COL_I });
label("$overline(I)' = overline(I) + overline(I)_C$", [Ip[0], Ip[1]], { anchor: "right", dx: 0.14, size: 9, color: COL_WAVE });
label("$phi$", polar(rPhi + 0.25, phiDeg * 0.62), { anchor: "center", size: 8.5, color: COL_I });
label("$phi'$", polar(rPhiP + 0.25, phiPDeg * 0.52), { anchor: "center", size: 8.5, color: COL_WAVE });
```)