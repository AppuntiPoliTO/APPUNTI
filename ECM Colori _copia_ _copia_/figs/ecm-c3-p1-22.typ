// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici condivisi ---
const yW = 0;
const rOutW = 0.78;
const rPitchW = 0.65;
const rRootW = 0.54;
const rBoreW = 0.29;

const yG = -3.15;
const rPitchG = (-rPitchW) - yG;
const wGear = 0.84;
const hBoreG = 1.16;
const yBotCenter = yG - rPitchG - rPitchW;

const pxW = 0.36;
const wLeft = -3.35;
const wRight = -1.35;

// Cilindro primitivo ed elica (a destra)
const cylLeft = 1.15;
const cylRight = 3.20;
const leadL = 0.56;
const lambdaDeg = 14;
const xH0 = 1.84;

// --- Stili condivisi ---
const ST_BODY = { stroke: "black", width: 0.80, fill: "#d4d4d4", join: "round" };
const ST_GEAR = { stroke: "black", width: 0.75, fill: "#cccccc", join: "round" };
const ST_MAIN = { stroke: "black", width: 0.80 };
const ST_THIN = { stroke: "#222222", width: 0.55 };
const ST_DIM = { stroke: "#222222", width: 0.48 };
const ST_AXIS = { stroke: "#333333", width: 0.45, dash: [7.0, 2.2, 1.2, 2.2] };
const ST_DASH = { stroke: "#333333", width: 0.50, dash: [3.2, 1.8] };
const ST_HELIX = { stroke: "black", width: 1.30, cap: "round" };

// --- Livello 1: Ruota elicoidale (vista centrale inferiore) ---
const halfW = wGear * 0.5;
const angEdge = deg(Math.asin(halfW / rRootW));
const yBotThroat = yBotCenter + Math.sqrt(rRootW * rRootW - halfW * halfW);
const yBotOuter = yBotCenter + Math.sqrt(rOutW * rOutW - halfW * halfW);

// Corpo grigio della ruota elicoidale (con gola concava in basso)
const gearPath = path(ST_GEAR);
gearPath
  .moveTo(-halfW, -rRootW)
  .lineTo(halfW, -rRootW)
  .lineTo(halfW, yBotThroat)
  .arc(0, yBotCenter, rRootW, 90 - angEdge, 90 + angEdge)
  .close();

// Arco esterno inferiore della dentatura della ruota
const angOut = deg(Math.asin(halfW / rOutW));
arc(0, yBotCenter, rOutW, 90 - angOut, 90 + angOut, ST_THIN);
// Arco primitivo inferiore (tratto-punto)
arc(0, yBotCenter, rPitchW, 90 - 46, 90 + 46, ST_AXIS);
// Raggi dal centro della gola inferiore
line([0, yBotCenter], polar(rPitchW + 0.16, 90 - angEdge, [0, yBotCenter]), ST_DASH);
line([0, yBotCenter], polar(rPitchW + 0.16, 90 + angEdge, [0, yBotCenter]), ST_DASH);
line([-0.14, yBotCenter], [0.14, yBotCenter], ST_THIN);

// Foro centrale della ruota elicoidale (bianco)
rect(-halfW, yG - hBoreG * 0.5, wGear, hBoreG, { fill: "white", stroke: "black", width: 0.75 });
line([-halfW - 0.28, yG], [halfW + 0.28, yG], ST_AXIS);

// --- Livello 2: Vista assiale della vite senza fine (centro in alto) ---
circle(0, yW, rOutW, ST_BODY);
circle(0, yW, rRootW, { stroke: "black", width: 0.65, fill: null });
circle(0, yW, rPitchW, { ...ST_AXIS, fill: null });

// Foro centrale con cava per linguetta
const kw = 0.065;
const kh = 0.085;
const angKey = deg(Math.asin(kw / rBoreW));
const borePath = path({ fill: "white", stroke: "black", width: 0.75, join: "miter" });
borePath
  .moveTo(kw, -Math.sqrt(rBoreW * rBoreW - kw * kw))
  .arc(0, yW, rBoreW, -90 + angKey, 270 - angKey)
  .lineTo(-kw, -rBoreW - kh)
  .lineTo(kw, -rBoreW - kh)
  .close();

// --- Livello 3: Vista laterale della vite senza fine (in alto a sinistra) ---
// Corpo cilindrico di fondo
rect(wLeft, -rRootW, wRight - wLeft, 2 * rRootW, { fill: "#d4d4d4", stroke: "black", width: 0.75 });

// 5 filetti elicoidali inclinati
const slantX = 0.26;
const crestW = 0.11;
const rootW = 0.22;
const xThreadStart = wLeft + 0.04;
const toothBottomCenters = [];

for (let i = 0; i < 5; i++) {
  const xt = xThreadStart + i * pxW;
  const xb = xt + slantX;
  toothBottomCenters.push(xb + crestW * 0.5);

  const pThread = [
    [xt, rOutW],
    [xt + crestW, rOutW],
    [xt + crestW + (rootW - crestW) * 0.5, rRootW],
    [xb + crestW + (rootW - crestW) * 0.5, -rRootW],
    [xb + crestW, -rOutW],
    [xb, -rOutW],
    [xb - (rootW - crestW) * 0.5, -rRootW],
    [xt - (rootW - crestW) * 0.5, rRootW]
  ];
  polygon(pThread, { fill: "#d8d8d8", stroke: "black", width: 0.70, join: "round" });
  // Linea di cresta frontale
  line([xt + crestW, rOutW], [xb + crestW, -rOutW], { stroke: "#333333", width: 0.45 });
}

// Linee primitive superiore e inferiore della vite
line([wLeft - 0.14, rPitchW], [wRight + 0.14, rPitchW], ST_AXIS);
line([wLeft - 0.14, -rPitchW], [wRight + 0.14, -rPitchW], ST_AXIS);

// --- Livello 4: Cilindro primitivo ed elica (in alto a destra) ---
rect(cylLeft, -rPitchW, cylRight - cylLeft, 2 * rPitchW, { ...ST_AXIS, fill: null });

const dxHalf = rPitchW * Math.tan(rad(lambdaDeg));
const hP0 = [xH0, 0];
const hBot = [xH0 + dxHalf, -rPitchW];
const hTop = [xH0 + leadL - dxHalf, rPitchW];
const hP1 = [xH0 + leadL, 0];

// Tratto posteriore dell'elica (tratteggiato)
line(hBot, hTop, ST_DASH);
// Tratti anteriori dell'elica (spessi)
line(hP0, hBot, ST_HELIX);
line(hTop, hP1, ST_HELIX);

// --- Livello 5: Assi principali ---
line([wLeft - 0.22, yW], [cylRight + 0.65, yW], ST_AXIS);
line([0, rOutW + 0.24], [0, yBotCenter - 0.22], ST_AXIS);

// --- Livello 6: Quote, angoli e linee di richiamo ---
// 1. Diametro primitivo dw (sopra la vista centrale)
const yDimDw = 1.24;
line([-rPitchW, 0.08], [-rPitchW, yDimDw + 0.14], ST_DIM);
line([rPitchW, 0.08], [rPitchW, yDimDw + 0.14], ST_DIM);
arrow([0, yDimDw], [-rPitchW, yDimDw], { ...ST_DIM, headSize: 0.12 });
arrow([0, yDimDw], [rPitchW, yDimDw], { ...ST_DIM, headSize: 0.12 });
polyline([[-0.35, 1.72], [0, 1.72], [0, yDimDw]], ST_DIM);

// 2. Diametro interno (tra vista sinistra e vista centrale)
const xDimInt = -1.10;
line([xDimInt - 0.10, rRootW], [-0.15, rRootW], ST_DIM);
line([xDimInt - 0.10, -rRootW], [-0.15, -rRootW], ST_DIM);
arrow([xDimInt, 0], [xDimInt, rRootW], { ...ST_DIM, headSize: 0.11 });
arrow([xDimInt, 0], [xDimInt, -rRootW], { ...ST_DIM, headSize: 0.11 });
polyline([[-1.58, 1.18], [xDimInt, 1.18], [xDimInt, rRootW]], ST_DIM);

// 3. Passo assiale px (sotto la vite senza fine)
const xPx1 = toothBottomCenters[1];
const xPx2 = toothBottomCenters[2];
const yDimPx = -1.18;
line([xPx1, -rOutW - 0.06], [xPx1, yDimPx - 0.12], ST_DIM);
line([xPx2, -rOutW - 0.06], [xPx2, yDimPx - 0.12], ST_DIM);
arrow([xPx1 - 0.32, yDimPx], [xPx1, yDimPx], { ...ST_DIM, headSize: 0.10 });
arrow([xPx2 + 0.32, yDimPx], [xPx2, yDimPx], { ...ST_DIM, headSize: 0.10 });
line([xPx1, yDimPx], [xPx2, yDimPx], ST_DIM);
polyline([[(xPx1 + xPx2) * 0.5, yDimPx], [(xPx1 + xPx2) * 0.5 + 0.10, -1.62], [-2.12, -1.62]], ST_DIM);

// 4. Richiamo "Vite senza fine"
arrow([-3.04, -1.42], [-3.04, -rOutW - 0.04], { ...ST_DIM, headSize: 0.11 });

// 5. Diametro primitivo dG (a destra della ruota elicoidale)
const xDimDG = 0.86;
const yTopPitchG = -rPitchW;
const yBotPitchG = yG - rPitchG;
line([0.22, yTopPitchG], [xDimDG + 0.14, yTopPitchG], ST_DIM);
line([0.22, yBotPitchG], [xDimDG + 0.14, yBotPitchG], ST_DIM);
arrow([xDimDG, yG + 1.18], [xDimDG, yTopPitchG], { ...ST_DIM, headSize: 0.12 });
arrow([xDimDG, yG - 1.18], [xDimDG, yBotPitchG], { ...ST_DIM, headSize: 0.12 });

// 6. Richiamo "Ruota elicoidale"
arrow([-0.82, -4.55], [-halfW - 0.02, -4.64], { ...ST_DIM, headSize: 0.11 });

// 7. Richiami "Cilindro primitivo" ed "Elica"
arrow([1.48, 0.94], [1.34, rPitchW + 0.02], { ...ST_DIM, headSize: 0.11 });
polyline([[3.02, 0.92], [2.78, 0.92], [hTop[0] + 0.08, 0.38]], ST_DIM);
arrow([2.78, 0.92], [hTop[0] + 0.07, 0.40], { ...ST_DIM, headSize: 0.11 });

// 8. Passo L, Angolo di passo lambda e Angolo d'elica psiW (sotto il cilindro primitivo)
const yDimL = -1.42;
const rArcHelix = 1.42;
line([xH0, -0.06], [xH0, yDimL - 0.14], ST_DIM);
line([xH0 + leadL, -0.06], [xH0 + leadL, yDimL - 0.14], ST_DIM);
arrow([xH0 + leadL * 0.5, yDimL], [xH0, yDimL], { ...ST_DIM, headSize: 0.11 });
arrow([xH0 + leadL * 0.5, yDimL], [xH0 + leadL, yDimL], { ...ST_DIM, headSize: 0.11 });
polyline([[xH0 + leadL * 0.5, yDimL], [xH0 + leadL * 0.5, -1.96], [xH0 + leadL * 0.5 + 0.18, -1.96]], ST_DIM);

// Prolungamento della tangente dell'elica per gli archi di lambda e psiW
const angHelixLine = -90 + lambdaDeg;
line(hP1, polar(rArcHelix + 0.16, angHelixLine, hP1), ST_DIM);

// Arco di lambda (tra verticale -90 e tangente elica -76)
arc(hP1[0], hP1[1], rArcHelix, -90, angHelixLine, ST_DIM);
const pMidLambda = polar(rArcHelix, -90 + lambdaDeg * 0.5, hP1);
polyline([pMidLambda, vadd(pMidLambda, [0.16, -0.26]), [2.88, -1.68]], ST_DIM);

// Arco di psiW (tra tangente elica -76 e asse orizzontale 0)
arcArrow(hP1[0], hP1[1], rArcHelix, angHelixLine, 0, { ...ST_DIM, head: "both", headSize: 0.12 });

// --- Livello 7: Etichette ---
label("#align(center)[Diametro \\ primitivo $d_w$]", [-0.98, 1.74], { anchor: "center", size: 7.6 });
label("Diametro interno", [-1.62, 1.18], { anchor: "left", size: 7.6 });

label("#align(center)[Vite senza \\ fine]", [-3.04, -1.48], { anchor: "below", size: 7.6 });
label("#align(center)[Passo \\ assiale $p_x$]", [-2.06, -1.62], { anchor: "right", size: 7.6 });

label("#align(center)[Ruota \\ elicoidale]", [-0.88, -4.55], { anchor: "left", size: 7.6 });
label("Diametro primitivo $d_G$", [xDimDG, yG], { anchor: "center", angle: 90, size: 7.6 });

label("#align(center)[Cilindro \\ primitivo]", [1.56, 1.00], { anchor: "above", size: 7.6 });
label("Elica", [3.08, 0.92], { anchor: "right", size: 7.6 });

const pMidPsi = polar(rArcHelix, angHelixLine * 0.5, hP1);
const psiLblPt = [4.08, -0.58];
polyline([pMidPsi, [pMidPsi[0] + 0.22, -0.58], [psiLblPt[0] - 0.06, -0.58]], ST_DIM);
label("$psi_w$, Angolo d'elica", psiLblPt, { anchor: "right", size: 7.6 });

label("Angolo di passo $lambda$", [2.94, -1.68], { anchor: "right", size: 7.6 });
label("Passo $L$", [xH0 + leadL * 0.5 + 0.24, -1.96], { anchor: "right", size: 7.6 });
```)
