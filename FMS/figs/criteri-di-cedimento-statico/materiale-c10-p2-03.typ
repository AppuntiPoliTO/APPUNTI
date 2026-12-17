// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e proiezione 3D ---
const a = 3.0;
const kx = 0.40;
const ky = -0.34;
const P = (x, y, z) => [x + kx * y, z + ky * y];

const ST_EDGE = { stroke: "#000000", width: 1.0, join: "round" };
const ST_STRESS = { stroke: "#2e6b3e", width: 0.95, headSize: 0.16 };
const ST_AXIS = { stroke: "#666666", width: 0.65, dash: "dash-dotted" };

// --- Vertici del cubetto ---
const BBL = P(0, 0, 0);
const BTL = P(0, 0, a);
const BTR = P(a, 0, a);
const FBL = P(0, a, 0);
const FBR = P(a, a, 0);
const FTR = P(a, a, a);
const FTL = P(0, a, a);

// --- Facce visibili ---
polygon([BBL, FBL, FTL, BTL], { ...ST_EDGE, fill: "#dcdcdc" });
polygon([FTL, FTR, BTR, BTL], { ...ST_EDGE, fill: "#e6e6e6" });
polygon([FBL, FBR, FTR, FTL], { ...ST_EDGE, fill: "#f2f2f2" });

// --- Direzione principale verticale ---
const topCenter = P(a / 2, a / 2, a);
const axisTop = [topCenter[0], topCenter[1] + 1.65];
line(topCenter, axisTop, ST_AXIS);

// --- Tensioni tangenziali tau ---
const tauFrontStart = P(0.22 * a, a, 0.57 * a);
const tauFrontEnd = P(0.78 * a, a, 0.57 * a);
arrow(tauFrontStart, tauFrontEnd, ST_STRESS);

const tauLeftStart = P(0, 0.82 * a, 0.46 * a);
const tauLeftEnd = P(0, 0.18 * a, 0.46 * a);
arrow(tauLeftStart, tauLeftEnd, ST_STRESS);

// --- Tensione normale uscente sigma ---
const sigmaStart = P(0.50 * a, a, 0.40 * a);
const nLen = Math.hypot(kx, ky);
const sigmaEnd = [
  sigmaStart[0] + 2.75 * (kx / nLen),
  sigmaStart[1] + 2.75 * (ky / nLen)
];
arrow(sigmaStart, sigmaEnd, ST_STRESS);

// --- Etichette ---
label("dir. princ.", [topCenter[0], topCenter[1] + 1.15], {
  anchor: "right", dx: 0.20, size: 9, color: "#000000"
});

label("$tau$", mid(tauFrontStart, tauFrontEnd), {
  anchor: "above", dy: 0.16, size: 9, color: "#2e6b3e"
});

label("$tau$", mid(tauLeftStart, tauLeftEnd), {
  anchor: "above", dy: 0.24, size: 9, color: "#2e6b3e"
});

label("$sigma = sigma_f$", [FBR[0] + 0.35, FBR[1] + 0.55], {
  anchor: "right", dx: 0.15, size: 9, color: "#2e6b3e"
});
```)
