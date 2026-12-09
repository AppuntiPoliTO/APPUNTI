// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici (cm) ---
const xc = -0.66;
const xL = -4.68;
const xR = 3.36;
const xHeadL = -3.43;
const xHeadR = 2.11;
const xLcL = -2.795;
const xLcR = 1.475;
const xL0L = -2.32;
const xL0R = 1.00;
const xS0 = -1.18;

const y1 = 3.17;
const y2 = 0.0;
const y3 = -3.54;

const hHead = 0.575;
const r0 = 0.387;
const aRect = 0.22;

// Provino inferiore (allungato con strizione)
const xL3 = xL;
const xHeadL3 = xHeadL;
const xLcL3 = -2.75;
const xLcR3 = 2.23;
const xHeadR3 = 2.91;
const xR3 = 4.26;
const xLuL = -2.39;
const xLuR = 1.96;
const xNeck = (xLuL + xLuR) / 2;
const xSu = -1.46;

const hHead3 = 0.61;
const ruBar = 0.272;
const ruNeck = 0.145;
const wNeck = 0.62;

// --- Stili condivisi ---
const ST_MAIN = { stroke: "black", width: 1.0, join: "round", cap: "round" };
const ST_BODY = { stroke: "black", width: 1.0, fill: "white", join: "round" };
const ST_AXIS = { stroke: "#333333", width: 0.45, dash: [7, 2.2, 1.2, 2.2] };
const ST_THIN = { stroke: "#111111", width: 0.52 };
const ST_HATCH = { stroke: "#222222", width: 0.4 };
const ST_DIM_LG = { stroke: "black", width: 0.58, head: "both", headSize: 0.26, headAngle: 15 };
const ST_DIM_SM = { stroke: "black", width: 0.55, head: "both", headSize: 0.17, headAngle: 17 };
const ST_LEAD = { stroke: "black", width: 0.55, head: "end", headSize: 0.16, headAngle: 18 };

// --- Helper geometrici ---
function drawStraightSpecimen(yc) {
  const dxF = xLcL - xHeadL;
  const dyF = hHead - r0;
  const R = (dxF * dxF + dyF * dyF) / (2 * dyF);
  const alpha = deg(Math.asin(dxF / R));

  const p = path(ST_BODY);
  p.moveTo(xL, yc + hHead)
    .lineTo(xHeadL, yc + hHead)
    .arc(xLcL, yc + r0 + R, R, 270 - alpha, 270)
    .lineTo(xLcR, yc + r0)
    .arc(xLcR, yc + r0 + R, R, 270, 270 + alpha)
    .lineTo(xR, yc + hHead)
    .lineTo(xR, yc - hHead)
    .lineTo(xHeadR, yc - hHead)
    .arc(xLcR, yc - r0 - R, R, 90 - alpha, 90)
    .lineTo(xLcL, yc - r0)
    .arc(xLcL, yc - r0 - R, R, 90, 90 + alpha)
    .lineTo(xL, yc - hHead)
    .close();

  line(xHeadL, yc - hHead, xHeadL, yc + hHead, ST_MAIN);
  line(xHeadR, yc - hHead, xHeadR, yc + hHead, ST_MAIN);
}

function neckRadius(x) {
  const dx = Math.abs(x - xNeck);
  if (dx >= wNeck) return ruBar;
  return ruBar - (ruBar - ruNeck) * 0.5 * (1 + Math.cos(Math.PI * dx / wNeck));
}

function drawNeckedSpecimen(yc) {
  const dxF = xLcL3 - xHeadL3;
  const dyF = hHead3 - ruBar;
  const R = (dxF * dxF + dyF * dyF) / (2 * dyF);
  const alpha = deg(Math.asin(dxF / R));

  const nNeck = 48;
  const xN0 = xNeck - wNeck;
  const xN1 = xNeck + wNeck;

  const p = path(ST_BODY);
  p.moveTo(xL3, yc + hHead3)
    .lineTo(xHeadL3, yc + hHead3)
    .arc(xLcL3, yc + ruBar + R, R, 270 - alpha, 270)
    .lineTo(xN0, yc + ruBar);

  for (let i = 1; i <= nNeck; i++) {
    const x = lerp(xN0, xN1, i / nNeck);
    p.lineTo(x, yc + neckRadius(x));
  }

  p.lineTo(xLcR3, yc + ruBar)
    .arc(xLcR3, yc + ruBar + R, R, 270, 270 + alpha)
    .lineTo(xR3, yc + hHead3)
    .lineTo(xR3, yc - hHead3)
    .lineTo(xHeadR3, yc - hHead3)
    .arc(xLcR3, yc - ruBar - R, R, 90 - alpha, 90)
    .lineTo(xN1, yc - ruBar);

  for (let i = 1; i <= nNeck; i++) {
    const x = lerp(xN1, xN0, i / nNeck);
    p.lineTo(x, yc - neckRadius(x));
  }

  p.lineTo(xLcL3, yc - ruBar)
    .arc(xLcL3, yc - ruBar - R, R, 90, 90 + alpha)
    .lineTo(xL3, yc - hHead3)
    .close();

  line(xHeadL3, yc - hHead3, xHeadL3, yc + hHead3, ST_MAIN);
  line(xHeadR3, yc - hHead3, xHeadR3, yc + hHead3, ST_MAIN);
}

function drawHatchedCircle(cx, cy, r, step) {
  circle(cx, cy, r, { fill: "white", stroke: null });
  const dc = step * Math.SQRT2;
  const lim = r * Math.SQRT2;
  for (let c = -lim + dc * 0.5; c < lim; c += dc) {
    const disc = 2 * r * r - c * c;
    if (disc > 1e-6) {
      const d = Math.sqrt(disc) / 2;
      const u1 = -c / 2 - d;
      const u2 = -c / 2 + d;
      line(cx + u1, cy + u1 + c, cx + u2, cy + u2 + c, ST_HATCH);
    }
  }
  circle(cx, cy, r, { fill: null, stroke: "black", width: 0.95 });
}

function drawHatchedRect(x, y, w, h, step) {
  rect(x, y, w, h, { fill: "white", stroke: null });
  const dc = step * Math.SQRT2;
  for (let c = -w + dc * 0.5; c < h; c += dc) {
    const t0 = Math.max(0, -c);
    const t1 = Math.min(w, h - c);
    if (t1 - t0 > 1e-6) {
      line(x + t0, y + t0 + c, x + t1, y + t1 + c, ST_HATCH);
    }
  }
  rect(x, y, w, h, { fill: null, stroke: "black", width: 0.95 });
}

// --- Livello 1: Corpi dei tre provini ---
drawStraightSpecimen(y1);
drawStraightSpecimen(y2);
drawNeckedSpecimen(y3);

// --- Livello 2: Assi di simmetria ---
line(xL - 0.25, y1, xR + 0.18, y1, ST_AXIS);
line(xL - 0.25, y2, xR + 0.18, y2, ST_AXIS);
line(xL3 - 0.25, y3, xR3 + 0.35, y3, ST_AXIS);

// --- Livello 3: Sezioni campite S0 e Su ---
drawHatchedCircle(xS0, y1, r0, 0.085);
drawHatchedRect(xS0 - aRect / 2, y2 - r0, aRect, 2 * r0, 0.075);

// Linee tangenti alla strizione verso Su
line(xSu - 0.34, y3 + ruNeck, xNeck, y3 + ruNeck, ST_THIN);
line(xSu - 0.34, y3 - ruNeck, xNeck, y3 - ruNeck, ST_THIN);
drawHatchedCircle(xSu, y3, ruNeck, 0.065);

// --- Livello 4: Tacche di riferimento e sezione di strizione ---
const tickH = 0.20;
line(xL0L, y1 - tickH, xL0L, y1 + tickH, ST_MAIN);
line(xL0R, y1 - tickH, xL0R, y1 + tickH, ST_MAIN);
line(xL0L, y2 - tickH, xL0L, y2 + tickH, ST_MAIN);
line(xL0R, y2 - tickH, xL0R, y2 + tickH, ST_MAIN);
line(xLuL, y3 - tickH, xLuL, y3 + tickH, ST_MAIN);
line(xLuR, y3 - tickH, xLuR, y3 + tickH, ST_MAIN);
line(xNeck, y3 - 0.43, xNeck, y3 + 0.43, ST_MAIN);

// --- Livello 5: Linee di proiezione, quote e richiami ---
// Quota L0 (tra provino superiore e centrale)
const yDimL0 = 2.17;
line(xL0L, y1 - 0.28, xL0L, y2 + 0.28, ST_THIN);
line(xL0R, y1 - 0.28, xL0R, y2 + 0.28, ST_THIN);
arrow(xL0L, yDimL0, xL0R, yDimL0, ST_DIM_LG);

// Quota Lc (estesa dal provino superiore fino a sotto il centrale)
const yDimLc = -1.00;
line(xLcL, y1 + 0.55, xLcL, yDimLc - 0.24, ST_THIN);
line(xLcR, y1 + 0.55, xLcR, yDimLc - 0.24, ST_THIN);
arrow(xLcL, yDimLc, xLcR, yDimLc, ST_DIM_LG);

// Quota Lt (sotto Lc)
const yDimLt = -1.69;
line(xL, y2 - hHead, xL, yDimLt - 0.22, ST_THIN);
line(xR, y2 - hHead, xR, yDimLt - 0.22, ST_THIN);
arrow(xL, yDimLt, xR, yDimLt, ST_DIM_LG);

// Quote d (destra provino superiore) e b (destra provino centrale)
const xDimDB = 4.08;
line(xHeadR, y1 + r0, xDimDB + 0.16, y1 + r0, ST_THIN);
line(xHeadR, y1 - r0, xDimDB + 0.16, y1 - r0, ST_THIN);
arrow(xDimDB, y1 - r0, xDimDB, y1 + r0, ST_DIM_SM);

line(xHeadR, y2 + r0, xDimDB + 0.16, y2 + r0, ST_THIN);
line(xHeadR, y2 - r0, xDimDB + 0.16, y2 - r0, ST_THIN);
arrow(xDimDB, y2 - r0, xDimDB, y2 + r0, ST_DIM_SM);

// Quota a (sopra la sezione rettangolare S0)
const xRectL = xS0 - aRect / 2;
const xRectR = xS0 + aRect / 2;
const yDimA = 0.80;
line(xRectL, y2 + r0, xRectL, yDimA + 0.14, ST_THIN);
line(xRectR, y2 + r0, xRectR, yDimA + 0.14, ST_THIN);
line(xRectL, yDimA, xRectR, yDimA, ST_THIN);
arrow(xRectL - 0.42, yDimA, xRectL, yDimA, ST_LEAD);
arrow(xRectR + 0.42, yDimA, xRectR, yDimA, ST_LEAD);

// Quota Lu (sotto il provino inferiore)
const yDimLu = -4.47;
line(xLuL, y3 - tickH, xLuL, yDimLu - 0.16, ST_THIN);
line(xLuR, y3 - tickH, xLuR, yDimLu - 0.16, ST_THIN);
arrow(xLuL, yDimLu, xLuR, yDimLu, ST_DIM_LG);

// Frecce di richiamo S0 (alto), S0 (centro), Su (basso), teste di serraggio
const pS0TopStart = [-0.52, 3.88];
arrow(pS0TopStart, polar(r0, 40, [xS0, y1]), ST_LEAD);

const pS0MidStart = [-0.62, 0.72];
arrow(pS0MidStart, [xRectR, y2 + 0.22], ST_LEAD);

const pSuStart = [-0.94, -2.93];
arrow(pSuStart, polar(ruNeck, 48, [xSu, y3]), ST_LEAD);

arrow([2.65, 1.84], [2.40, y1 - hHead], ST_LEAD);
arrow([2.68, 1.42], [2.40, y2 + hHead], ST_LEAD);

// --- Livello 6: Etichette ---
label("$S_0$", pS0TopStart, { anchor: "right", dx: 0.04, dy: 0.02, size: 10 });
label("$L_0$", [xc, yDimL0], { anchor: "above", dy: 0.06, size: 10 });
label("$d$", [3.84, y1], { anchor: "center", angle: 90, size: 10 });

label("teste di serraggio", [1.94, 1.62], { anchor: "right", size: 9.5 });

label("$a$", [xS0, yDimA + 0.12], { anchor: "above", dy: 0.02, size: 9.5 });
label("$S_0$", pS0MidStart, { anchor: "right", dx: 0.04, dy: 0.04, size: 10 });
label("$b$", [3.84, y2], { anchor: "center", angle: 90, size: 10 });
label("$L_c$", [xc, yDimLc], { anchor: "above", dy: 0.06, size: 10 });
label("$L_t$", [xc, yDimLt], { anchor: "above", dy: 0.06, size: 10 });

label("$S_u$", pSuStart, { anchor: "right", dx: 0.04, dy: 0.02, size: 10 });
label("$L_u$", [xNeck, yDimLu], { anchor: "above", dy: 0.06, size: 10 });
```)
