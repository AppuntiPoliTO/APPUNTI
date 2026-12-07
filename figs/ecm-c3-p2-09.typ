// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili condivisi ---
const ST_THICK = { stroke: "black", width: 1.7, join: "miter" };
const ST_PROFILE = { stroke: "black", width: 1.25, cap: "round", join: "round" };
const ST_THIN = { stroke: "#222222", width: 0.55 };
const ST_DASH = { stroke: "#222222", width: 0.55, dash: [4.2, 2.2] };
const ST_CENTER = { stroke: "#222222", width: 0.5, dash: [10, 2.5, 2.0, 2.5] };
const ST_VEC = { stroke: "black", width: 1.65, headSize: 0.22, headAngle: 22 };
const ST_DIM = { stroke: "#222222", width: 0.55, headSize: 0.15, headAngle: 22 };

// --- Pannello superiore: mensola incastrata ---
const xWall = 0.60;
const wWall = 0.55;
const Lbeam = 4.90;
const Hbeam = 1.10;
const yBeam0 = 6.20;
const yBeam1 = yBeam0 + Hbeam;
const xBeamEnd = xWall + Lbeam;

const xSec0 = xWall + 1.30;
const bSec = 1.62;
const xSec1 = xSec0 + bSec;

// Parete d'incastro
rect(xWall - wWall, yBeam0 - 1.15, wWall, Hbeam + 2.30, { fill: "#cccccc", stroke: null });
line(xWall, yBeam0 - 1.15, xWall, yBeam1 + 1.15, ST_THICK);

// Corpo mensola e sezione ribaltata
rect(xWall, yBeam0, Lbeam, Hbeam, { fill: "white", stroke: "black", width: 1.7 });
rect(xSec0, yBeam0, bSec, Hbeam, { fill: "#a6a6a6", stroke: "black", width: 1.6 });

// Forza Ft in sommità
const yFtTop = yBeam1 + 1.48;
arrow([xBeamEnd, yFtTop], [xBeamEnd, yBeam1 + 0.04], ST_VEC);
label("$F_t$", [xBeamEnd, yFtTop - 0.18], { anchor: "right", dx: 0.14, size: 10.5 });

// Quota b
const yDimB = yBeam1 + 0.62;
line(xSec0, yBeam1 + 0.08, xSec0, yDimB + 0.24, ST_THIN);
line(xSec1, yBeam1 + 0.08, xSec1, yDimB + 0.24, ST_THIN);
arrow([xSec0 + 0.48, yDimB], [xSec0 + 0.03, yDimB], ST_DIM);
arrow([xSec1 - 0.48, yDimB], [xSec1 - 0.03, yDimB], ST_DIM);
label("$b$", [(xSec0 + xSec1) / 2, yDimB], { anchor: "center", size: 10 });

// Quota t interna
const xDimT = xSec1 + 0.90;
const yMidBeam = (yBeam0 + yBeam1) / 2;
arrow([xDimT, yMidBeam + 0.22], [xDimT, yBeam1 - 0.04], ST_DIM);
arrow([xDimT, yMidBeam - 0.22], [xDimT, yBeam0 + 0.04], ST_DIM);
label("$t_0$", [xDimT, yMidBeam], { anchor: "center", size: 9.5 });

// Quota l0 inferiore
const yDimL = yBeam0 - 0.72;
line(xBeamEnd, yBeam0 - 0.08, xBeamEnd, yDimL - 0.22, ST_THIN);
arrow([xWall + 0.03, yDimL], [xBeamEnd - 0.03, yDimL], { ...ST_DIM, head: "both" });
rect((xWall + xBeamEnd) / 2 - 0.22, yDimL - 0.16, 0.44, 0.32, { fill: "white", stroke: null });
label("$l_0$", [(xWall + xBeamEnd) / 2, yDimL], { anchor: "center", size: 9.5 });

// --- Pannello inferiore: dente e costruzione di Lewis ---
const xc = 3.25;
const ya = 1.15;
const lTooth = 2.60;
const y0 = ya + lTooth;
const yTip = y0 + 0.14;
const tTooth = 2.48;
const halfT = tTooth / 2;
const xLewis = (halfT * halfT) / lTooth;
const rf = 0.64;

const D = Math.hypot(halfT, lTooth);
const nx = lTooth / D;
const ny = halfT / D;

// Centro e geometria del raccordo destro
const crX = xc + halfT + rf * nx;
const crY = ya + rf * ny;
const thJoin = rad(168);
const thRoot = rad(264);

const pTopR = [xc + 0.36, yTip];
const pJoinR = [crX + rf * Math.cos(thJoin), crY + rf * Math.sin(thJoin)];
const tJoinR = [-Math.sin(thJoin), Math.cos(thJoin)];
const c2R = [pJoinR[0] - 0.85 * tJoinR[0], pJoinR[1] - 0.85 * tJoinR[1]];
const c1R = [xc + 0.88, y0 - 0.55];

const mirrorX = (pt) => [2 * xc - pt[0], pt[1]];

// Campionamento profilo destro (cresta -> fianco -> raccordo)
const cubicPt = (p0, p1, p2, p3, u) => {
  const m = 1 - u;
  return [
    m * m * m * p0[0] + 3 * m * m * u * p1[0] + 3 * m * u * u * p2[0] + u * u * u * p3[0],
    m * m * m * p0[1] + 3 * m * m * u * p1[1] + 3 * m * u * u * p2[1] + u * u * u * p3[1]
  ];
};

const rightFlank = [];
for (let i = 0; i <= 24; i++) {
  rightFlank.push(cubicPt(pTopR, c1R, c2R, pJoinR, i / 24));
}
for (let i = 1; i <= 20; i++) {
  const th = lerp(thJoin, thRoot, i / 20);
  rightFlank.push([crX + rf * Math.cos(th), crY + rf * Math.sin(th)]);
}
const pRootEndR = rightFlank[rightFlank.length - 1];
const pRootOutR = [pRootEndR[0] + 0.28, pRootEndR[1] - 0.03];
rightFlank.push(pRootOutR);

const leftFlank = rightFlank.slice().reverse().map(mirrorX);
const toothOutline = [...leftFlank, ...rightFlank];

// Bordo inferiore ondulato (rottura) per il riempimento del dente
const yBreak = ya - 0.86;
const breakPts = [];
const xBreakL = leftFlank[0][0];
const xBreakR = pRootOutR[0];
for (let i = 0; i <= 24; i++) {
  const u = i / 24;
  const x = lerp(xBreakR, xBreakL, u);
  const y = yBreak + 0.09 * Math.sin(u * 2.5 * Math.PI + 0.4) - 0.14 * Math.sin(u * Math.PI);
  breakPts.push([x, y]);
}
polygon([...toothOutline, [xBreakR, yBreak + 0.06], ...breakPts, [xBreakL, yBreak + 0.06]], {
  fill: "#dfdfdf",
  stroke: null
});
polyline(toothOutline, ST_PROFILE);

// Circonferenza primitiva (arco tratteggiato)
const R_pitch = 9.0;
const yPitchTop = ya + 1.18;
const cyPitch = yPitchTop - R_pitch;
arc(xc, cyPitch, R_pitch, 75, 105, { stroke: "#333333", width: 0.5, dash: [14, 3.2] });

// Asse di simmetria verticale
line(xc, yTip + 0.15, xc, ya - 1.38, ST_CENTER);

// Punti notevoli di Lewis
const P0 = [xc, y0];
const aL = [xc - halfT, ya];
const aR = [xc + halfT, ya];
const Q = [xc, ya - xLewis];

// Rette tangenti al raccordo da P0
const extTan = 0.42;
const endTanR = [aR[0] + extTan * (halfT / D), aR[1] - extTan * (lTooth / D)];
const endTanL = mirrorX(endTanR);
line(P0, endTanR, ST_THIN);
line(P0, endTanL, ST_THIN);

// Segmento perpendicolare da aR all'asse in Q
line(aR, Q, ST_THIN);

// Linea orizzontale della sezione critica
const xDimL = xc + 1.85;
line(xc - 0.62, ya, xc + 0.25, ya, ST_THIN);
line(xc + 0.36, ya, aR[0] - 0.08, ya, ST_THIN);
line(aR[0] + 0.06, ya, xDimL + 0.24, ya, ST_THIN);

// Forze F, Ft, Fr in sommità
const FtLen = 2.38;
const FrLen = 0.88;
const Ftail = [xc + FtLen, y0 + FrLen];
const FtTail = [xc + FtLen, y0];
const FrTail = [xc, y0 + FrLen];

line(FrTail, Ftail, ST_DASH);
line(FtTail, [FtTail[0], y0 + 0.42], ST_DASH);

arrow(FrTail, [xc, y0 + 0.04], ST_VEC);
arrow(FtTail, [xc + 0.04, y0], ST_VEC);
arrow(Ftail, [xc + 0.05, y0 + 0.02], ST_VEC);

label("$F_r$", [xc, y0 + FrLen * 0.72], { anchor: "left", dx: -0.18, size: 10.5 });
label("$F_t$", [xc + FtLen * 0.56, y0], { anchor: "below", dy: -0.22, size: 10.5 });
label("$F$", Ftail, { anchor: "right", dx: 0.14, size: 11 });

// Quota l0 a destra del dente
arrow([xDimL, y0 - 0.03], [xDimL, ya + 0.03], { ...ST_DIM, head: "both" });
rect(xDimL - 0.20, (y0 + ya) / 2 - 0.18, 0.40, 0.36, { fill: "white", stroke: null });
label("$l_0$", [xDimL, (y0 + ya) / 2], { anchor: "center", size: 9.5 });

// Quota x a sinistra dell'asse
const xDimX = xc - 0.46;
line(xc - 0.62, Q[1], xc - 0.08, Q[1], ST_THIN);
arrow([xDimX, ya + 0.42], [xDimX, ya + 0.03], ST_DIM);
arrow([xDimX, Q[1] - 0.42], [xDimX, Q[1] - 0.03], ST_DIM);
label("$x$", [xDimX, (ya + Q[1]) / 2], { anchor: "center", size: 9.5 });

// Quota t0 in basso
const yDimT = ya - 1.06;
line(aL[0], ya - 0.06, aL[0], yDimT - 0.22, ST_THIN);
line(aR[0], ya - 0.06, aR[0], yDimT - 0.22, ST_THIN);
arrow([aL[0] + 0.03, yDimT], [aR[0] - 0.03, yDimT], { ...ST_DIM, head: "both" });
rect(xc + 0.36 - 0.20, yDimT - 0.15, 0.40, 0.30, { fill: "white", stroke: null });
label("$t_0$", [xc + 0.36, yDimT], { anchor: "center", size: 9.5 });

// Etichette a--a e raggio di raccordo r_f
label("$a$", aL, { anchor: "above-left", dx: -0.07, dy: 0.06, size: 9.5 });
label("$a$", aR, { anchor: "above-right", dx: 0.07, dy: 0.06, size: 9.5 });

const clX = 2 * xc - crX;
const clY = crY;
const thRf = rad(-34);
const pRfTarget = [clX + rf * Math.cos(thRf), clY + rf * Math.sin(thRf)];
const pRfStart = [pRfTarget[0] - 0.78, pRfTarget[1] + 0.56];
arrow(pRfStart, pRfTarget, ST_DIM);
label("$r_f$", pRfStart, { anchor: "above-left", dx: -0.04, dy: 0.03, size: 9.5 });
```)
