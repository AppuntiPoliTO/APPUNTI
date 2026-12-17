// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili condivisi ---
const xa = 2.60;
const hh = 1.28;
const l0 = 3.05;
const xV = xa + l0;

const thetaDeg = 29;
const thetaRad = rad(thetaDeg);
const yTipC = 0.80;
const xTipC = xV + yTipC * Math.tan(thetaRad);

const Fy = 2.95;
const Sx = Fy * Math.tan(thetaRad);

const ST_PROFILE = { stroke: "black", width: 1.15, cap: "round", join: "round" };
const ST_THIN = { stroke: "#222222", width: 0.5 };
const ST_DASH = { stroke: "#444444", width: 0.55, dash: [4.2, 2.2] };
const ST_CENTER = { stroke: "#444444", width: 0.48, dash: [10, 2.5, 2.0, 2.5] };
const ST_DIM = { stroke: "#222222", width: 0.5, headSize: 0.14, headAngle: 22 };
const ST_VEC_P = { stroke: "black", width: 1.65, headSize: 0.24, headAngle: 20 };
const ST_VEC_COMP = { stroke: "#b5b5b5", width: 2.1, headSize: 0.28, headAngle: 20 };
const ST_PARA = { stroke: "#d01c1c", width: 1.35, dash: [5.5, 3.0] };

// --- Profilo del dente (simmetrico rispetto a y = 0) ---
const mirrorY = (pts) => pts.map(([x, y]) => [x, -y]);

const cubicPts = (p0, p1, p2, p3, n = 20) => {
  const out = [];
  for (let i = 0; i <= n; i++) {
    const u = i / n;
    const m = 1 - u;
    out.push([
      m * m * m * p0[0] + 3 * m * m * u * p1[0] + 3 * m * u * u * p2[0] + u * u * u * p3[0],
      m * m * m * p0[1] + 3 * m * m * u * p1[1] + 3 * m * u * u * p2[1] + u * u * u * p3[1]
    ]);
  }
  return out;
};

// Semiprofilo superiore: corona -> raccordo -> fianco -> cresta
const rimTop = [[1.96, 3.00], [2.15, 1.50]];
const filletTop = cubicPts([2.15, 1.50], [2.18, 1.30], [2.32, hh], [xa, hh], 14);
const flankTop = cubicPts([xa, hh], [xa + 0.95, hh + 0.30], [xTipC - 1.15, hh + 0.08], [xTipC, yTipC], 24);
const tipArc = cubicPts([xTipC, yTipC], [xTipC + 0.10, 0.28], [xTipC + 0.10, -0.28], [xTipC, -yTipC], 16);

const upperHalf = [...rimTop, ...filletTop.slice(1), ...flankTop.slice(1)];
const lowerHalf = mirrorY(upperHalf).reverse();
const fullProfile = [...upperHalf, ...tipArc.slice(1), ...lowerHalf.slice(1)];

polyline(fullProfile, ST_PROFILE);

// --- Asse di simmetria e sezione critica aa ---
line(1.66, 0, xTipC + 1.25, 0, ST_CENTER);
line(xa, -hh, xa, hh, { stroke: "black", width: 0.75 });

// --- Parabola di uniforme resistenza inscritta ---
const paraTop = [];
const nPara = 36;
for (let i = 0; i <= nPara; i++) {
  const t = i / nPara;
  const y = hh * (1 - t);
  const x = xV - l0 * (1 - t) * (1 - t);
  paraTop.push([x, y]);
}
const paraBot = mirrorY(paraTop).reverse();
const paraAll = [...paraTop, ...paraBot.slice(1)];

polyline(paraAll, { stroke: "#777777", width: 0.45, dash: [3.5, 2.2] });
polyline(paraAll, ST_PARA);

// --- Vettori di forza P, F, S e costruzione angolo theta ---
const V = [xV, 0];
const pTipBot = [xTipC, -yTipC];
const pPtail = [xV - Sx, Fy];
const pFtip = [xV, Fy];
const pStip = [xV - Sx, 0];

// Retta d'azione e forza P applicata allo spigolo inferiore della cresta
const LpExt = 2.45;
const pPextStart = [pTipBot[0] + LpExt * Math.sin(thetaRad), pTipBot[1] - LpExt * Math.cos(thetaRad)];
line(pTipBot, V, ST_THIN);
arrow(pPextStart, pTipBot, ST_VEC_P);

// Linea verticale di riferimento e angolo theta in basso a destra
line(pTipBot[0], pTipBot[1], pTipBot[0], pPextStart[1] + 0.25, ST_THIN);
const rThBot = 1.65;
arcArrow(pTipBot[0], pTipBot[1], rThBot, -90, -90 + thetaDeg, { ...ST_DIM, head: "both" });
const pThBotMid = polar(rThBot, -90 + thetaDeg / 2, pTipBot);
rect(pThBotMid[0] - 0.16, pThBotMid[1] - 0.14, 0.32, 0.28, { fill: "white", stroke: null });
label("$alpha$", pThBotMid, { anchor: "center", size: 9 });

// Componenti Ft e Fr, rettangolo tratteggiato e risultante F in V
line(pStip, pPtail, ST_DASH);
line(pPtail, pFtip, ST_DASH);

arrow(V, pFtip, ST_VEC_COMP);
arrow(V, pStip, ST_VEC_COMP);
arrow(V, pPtail, ST_VEC_P);
circle(V, 0.055, { fill: "black", stroke: null });

// Angolo alpha in alto tra Ft e F
const rThTop = 1.85;
arcArrow(V[0], V[1], rThTop, 90, 90 + thetaDeg, { ...ST_DIM, head: "both" });
const pThTopMid = polar(rThTop, 90 + thetaDeg / 2, V);
rect(pThTopMid[0] - 0.16, pThTopMid[1] - 0.15, 0.32, 0.30, { fill: "white", stroke: null });
label("$alpha$", pThTopMid, { anchor: "center", size: 9 });

// --- Quote t0, t(x), l0 e asse x ---
// Quota t0 = K1 · mn a sinistra
const xDimH = 0.85;
line(xa - 0.48, hh, xDimH - 0.18, hh, ST_THIN);
line(xa - 0.48, -hh, xDimH - 0.18, -hh, ST_THIN);
arrow([xDimH, -hh + 0.03], [xDimH, hh - 0.03], { ...ST_DIM, head: "both" });
rect(xDimH - 0.82, -0.22, 1.64, 0.44, { fill: "white", stroke: null });
label("$t_0 = K_1 dot.c m_n$", [xDimH, 0], { anchor: "center", size: 9.2 });

// Quota interna t(x)
const xDimY = xa + 0.50;
const yParAtDim = hh * Math.sqrt((xV - xDimY) / l0);
arrow([xDimY, -yParAtDim + 0.03], [xDimY, yParAtDim - 0.03], { ...ST_DIM, head: "both" });
rect(xDimY + 0.04, -0.22, 0.58, 0.36, { fill: "white", stroke: null });
label("$t(x)$", [xDimY, -0.04], { anchor: "right", dx: 0.08, size: 8.8 });

// Quota l0 = K2 · mn in basso
const yDimL0 = -2.32;
line(xa, -hh - 0.06, xa, yDimL0 - 0.18, ST_THIN);
line(xV, -0.06, xV, -3.02, { stroke: "#222222", width: 0.65 });
arrow([xa + 0.03, yDimL0], [xV - 0.03, yDimL0], { ...ST_DIM, head: "both" });
const xMidL0 = (xa + xV) / 2;
rect(xMidL0 - 0.96, yDimL0 - 0.20, 1.92, 0.40, { fill: "white", stroke: null });
label("$l_0 = K_2 dot.c m_n$", [xMidL0, yDimL0], { anchor: "center", size: 9.2 });

// Asse x in basso
const yAxisX = -3.02;
arrow([xV, yAxisX], [xa + 0.55, yAxisX], { stroke: "black", width: 0.75, headSize: 0.18, headAngle: 22 });
label("$x$", [xV - 0.95, yAxisX], { anchor: "above", dy: 0.08, size: 9.5 });

// --- Etichette punti e vettori ---
label("$bold(a)$", [xa, hh], { anchor: "above-left", dx: -0.04, dy: 0.06, size: 9.5 });
label("$bold(a)$", [xa, -hh], { anchor: "above-left", dx: -0.06, dy: 0.08, size: 9.5 });
label("$F$", pPtail, { anchor: "right", dx: 0.30, dy: -0.22, size: 10 });
label("$F_t$", [xV, Fy - 0.62], { anchor: "right", dx: 0.14, size: 10 });
label("$F_r$", [xV - Sx * 0.68, 0], { anchor: "above", dy: 0.16, size: 10 });
label("$F$", pPextStart, { anchor: "above-right", dx: 0.08, dy: 0.28, size: 10 });
```)
