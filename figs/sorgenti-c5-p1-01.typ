// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici (1 unita = 1 cm) ---
const R_rot = 1.35;
const gap = 0.22;
const R_shoe = R_rot + gap;
const alphaShoe = 52;
const xBack = 2.00;
const yShoeBack = 0.94;
const xShoeTip = 1.22;

const hCore = 0.62;
const W_out = 3.15;
const H_out = 2.85;
const tYoke = 0.45;
const cOut = 1.25;

const aOut = W_out - cOut;
const bOut = H_out - cOut;
const W_in = W_out - tYoke;
const H_in = H_out - tYoke;
const kDiag = Math.SQRT2 - 1;
const aIn = aOut - tYoke * kDiag;
const bIn = bOut - tYoke * kDiag;

// Linea media del giogo per il percorso del flusso
const W_mid = W_out - tYoke / 2;
const H_mid = H_out - tYoke / 2;
const aMid = aOut - (tYoke / 2) * kDiag;
const bMid = bOut - (tYoke / 2) * kDiag;

// --- Palette e stili ---
const COL_MAIN = "#000000";
const COL_CORE = "#e6e6e6";
const COL_CURR = "#1f4e8c";
const COL_FLUX = "#5b3a8c";
const COL_POLE = "#8c3824";

const HEAD = { headSize: 0.16, headAngle: 24 };

// --- Livello 1: Giogo statorico e nuclei polari ---
const outerOct = [
  [aOut, H_out],
  [-aOut, H_out],
  [-W_out, bOut],
  [-W_out, -bOut],
  [-aOut, -H_out],
  [aOut, -H_out],
  [W_out, -bOut],
  [W_out, bOut],
];

const innerStator = [
  [aIn, H_in],
  [-aIn, H_in],
  [-W_in, bIn],
  [-W_in, hCore],
  [-xBack, hCore],
  [-xBack, -hCore],
  [-W_in, -hCore],
  [-W_in, -bIn],
  [-aIn, -H_in],
  [aIn, -H_in],
  [W_in, -bIn],
  [W_in, -hCore],
  [xBack, -hCore],
  [xBack, hCore],
  [W_in, hCore],
  [W_in, bIn],
];

const stator = path({
  fill: COL_CORE,
  stroke: COL_MAIN,
  width: 1.0,
  fillRule: "evenodd",
  join: "miter",
});
stator.moveTo(outerOct[0][0], outerOct[0][1]);
for (let i = 1; i < outerOct.length; i++) {
  stator.lineTo(outerOct[i][0], outerOct[i][1]);
}
stator.close();
stator.moveTo(innerStator[0][0], innerStator[0][1]);
for (let i = 1; i < innerStator.length; i++) {
  stator.lineTo(innerStator[i][0], innerStator[i][1]);
}
stator.close();

// --- Livello 2: Espansioni polari N e S, rotore ---
const pBotR = polar(R_shoe, -alphaShoe);
const pTopR = polar(R_shoe, alphaShoe);

const shoeS = path({
  fill: COL_CORE,
  stroke: COL_MAIN,
  width: 1.0,
  join: "round",
});
shoeS
  .moveTo(pBotR[0], pBotR[1])
  .arc(0, 0, R_shoe, -alphaShoe, alphaShoe)
  .lineTo(xShoeTip, pTopR[1])
  .lineTo(xBack, yShoeBack)
  .lineTo(xBack, -yShoeBack)
  .lineTo(xShoeTip, pBotR[1])
  .close();

const pTopL = polar(R_shoe, 180 - alphaShoe);
const pBotL = polar(R_shoe, 180 + alphaShoe);

const shoeN = path({
  fill: COL_CORE,
  stroke: COL_MAIN,
  width: 1.0,
  join: "round",
});
shoeN
  .moveTo(pTopL[0], pTopL[1])
  .arc(0, 0, R_shoe, 180 - alphaShoe, 180 + alphaShoe)
  .lineTo(-xShoeTip, pBotL[1])
  .lineTo(-xBack, -yShoeBack)
  .lineTo(-xBack, yShoeBack)
  .lineTo(-xShoeTip, pTopL[1])
  .close();

circle(0, 0, R_rot, { fill: COL_CORE, stroke: COL_MAIN, width: 1.0 });

// --- Livello 3: Avvolgimenti di eccitazione e conduttori ---
const yCoil = hCore + 0.09;
const tilt = 0.08;
const xTurnsL = [-2.50, -2.34, -2.18];
const xTurnsR = [2.18, 2.34, 2.50];

for (const xc of xTurnsL) {
  line([xc - tilt, yCoil], [xc + tilt, -yCoil], {
    stroke: COL_CURR,
    width: 1.0,
    cap: "round",
  });
}
for (const xc of xTurnsR) {
  line([xc - tilt, yCoil], [xc + tilt, -yCoil], {
    stroke: COL_CURR,
    width: 1.0,
    cap: "round",
  });
}

const xLeadL = xTurnsL[0] + tilt;
const xJumpL = xTurnsL[2] + tilt;
const xJumpR = xTurnsR[0] + tilt;
const xLeadR = xTurnsR[2] + tilt;
const yJump = -1.82;
const yLeadBot = -3.38;

// Conduttore di ingresso sinistro
line([xLeadL, yLeadBot], [xLeadL, -yCoil], { stroke: COL_CURR, width: 1.0 });
arrow([xLeadL, -3.12], [xLeadL, -2.68], {
  stroke: COL_CURR,
  width: 1.0,
  ...HEAD,
});

// Collegamento in serie tra le due bobine
polyline(
  [
    [xJumpL, -yCoil],
    [xJumpL, yJump],
    [xJumpR, yJump],
    [xJumpR, -yCoil],
  ],
  { stroke: COL_CURR, width: 1.0, join: "miter" }
);

// Conduttore di uscita destro
line([xLeadR, -yCoil], [xLeadR, yLeadBot], { stroke: COL_CURR, width: 1.0 });
arrow([xLeadR, -2.52], [xLeadR, -2.96], {
  stroke: COL_CURR,
  width: 1.0,
  ...HEAD,
});

// --- Livello 4: Assi (asse neutro e asse polare) ---
const yAxisBot = -3.38;
const yAxisTop = 3.55;
const xAxisL = -3.45;
const xAxisR = 4.25;

line([0, yAxisBot], [0, yAxisTop - 0.12], {
  stroke: COL_MAIN,
  width: 0.5,
  dash: "dash-dotted",
});
arrow([0, yAxisTop - 0.25], [0, yAxisTop], {
  stroke: COL_MAIN,
  width: 0.65,
  ...HEAD,
});

line([xAxisL, 0], [xAxisR - 0.12, 0], {
  stroke: COL_MAIN,
  width: 0.5,
  dash: "dash-dotted",
});
arrow([xAxisR - 0.25, 0], [xAxisR, 0], {
  stroke: COL_MAIN,
  width: 0.65,
  ...HEAD,
});

// --- Livello 5: Linea di campo magnetico e coordinata angolare alpha ---
const fluxLoop = [
  [-W_mid, 0],
  [W_mid, 0],
  [W_mid, bMid],
  [aMid, H_mid],
  [-aMid, H_mid],
  [-W_mid, bMid],
];

polygon(fluxLoop, {
  stroke: COL_FLUX,
  width: 0.9,
  dash: [4.5, 2.5],
  fill: null,
  join: "miter",
});

arrow([-0.22, 0], [0.22, 0], { stroke: COL_FLUX, width: 0.9, ...HEAD });
arrow([0.22, H_mid], [-0.22, H_mid], { stroke: COL_FLUX, width: 0.9, ...HEAD });

// Richiamo linea di campo
const pFluxRef = [-1.15, H_mid];
line([-1.58, 3.16], pFluxRef, { stroke: COL_FLUX, width: 0.5 });
circle(pFluxRef, 0.04, { fill: COL_FLUX, stroke: null });

// Arco coordinata angolare alpha
const R_alpha = 1.88;
arcArrow(0, 0, R_alpha, 94, 116, {
  stroke: COL_MAIN,
  width: 0.7,
  headSize: 0.14,
  headAngle: 24,
});

// --- Livello 6: Etichette ---
label("Asse\nneutro", [0, 3.24], {
  anchor: "right",
  dx: 0.16,
  size: 9,
  color: COL_MAIN,
});
label("$alpha = 0$", [0, 3.12], {
  anchor: "left",
  dx: -0.16,
  size: 9,
  color: COL_MAIN,
});
label("Linea di campo\nmagnetico", [-1.66, 3.28], {
  anchor: "left",
  size: 8.5,
  color: COL_FLUX,
});
label("$alpha$", polar(R_alpha, 120), {
  anchor: "left",
  dx: -0.12,
  size: 9,
  color: COL_MAIN,
});

label("Asse\npolare", [3.76, -0.16], {
  anchor: "below",
  size: 9,
  color: COL_MAIN,
});

label("*N*", [-2.12, 1.28], { anchor: "center", size: 10, color: COL_POLE });
label("*S*", [2.12, 1.28], { anchor: "center", size: 10, color: COL_POLE });

label("Rotore", [-0.66, 0.52], { anchor: "center", size: 9, color: COL_MAIN });
label("Statore", [0.18, -H_mid], {
  anchor: "right",
  size: 8.5,
  color: COL_MAIN,
});

label("$N_e$", [-W_out, 0.42], {
  anchor: "left",
  dx: -0.16,
  size: 9,
  color: COL_CURR,
});
label("$N_e$", [W_out, 0.42], {
  anchor: "right",
  dx: 0.16,
  size: 9,
  color: COL_CURR,
});

label("$I_e$", [xLeadL, -2.92], {
  anchor: "left",
  dx: -0.16,
  size: 9,
  color: COL_CURR,
});
label("$I_e$", [xLeadR, -2.92], {
  anchor: "right",
  dx: 0.16,
  size: 9,
  color: COL_CURR,
});
```)
