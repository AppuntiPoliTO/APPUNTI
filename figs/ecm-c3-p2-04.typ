// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 0.8cm, ```js
// Geometria principale: scatola delle forze (proiezione obliqua)
const P = [1.92, 0.05];
const Lx = 6.68;
const Ly = 2.67;
const d = [2.08, 2.11];

const FBR = P;
const FBL = [P[0] - Lx, P[1]];
const FTL = [FBL[0], FBL[1] + Ly];
const FTR = [FBR[0], FBR[1] + Ly];
const BBR = [FBR[0] + d[0], FBR[1] + d[1]];
const BBL = [FBL[0] + d[0], FBL[1] + d[1]];
const BTL = [FTL[0] + d[0], FTL[1] + d[1]];
const BTR = [FTR[0] + d[0], FTR[1] + d[1]];

// Geometria cilindro primitivo
const C = [1.32, -2.70];
const R = 2.12;
const dCyl = [1.15, 1.15];
const Cback = [C[0] + dCyl[0], C[1] + dCyl[1]];

// Funzioni di supporto
function pt(c, r, degAng) {
  const a = rad(degAng);
  return [c[0] + r * Math.cos(a), c[1] + r * Math.sin(a)];
}

function arrowHead(tx, ty, angleDeg, len, halfW, color = "black") {
  const a = rad(angleDeg);
  const ca = Math.cos(a), sa = Math.sin(a);
  const bx = tx - len * ca, by = ty - len * sa;
  const nx = -sa, ny = ca;
  const notchX = tx - len * 0.78 * ca;
  const notchY = ty - len * 0.78 * sa;
  polygon([
    [tx, ty],
    [bx + halfW * nx, by + halfW * ny],
    [notchX, notchY],
    [bx - halfW * nx, by - halfW * ny],
  ], { fill: color, stroke: null });
}

function drawVector(p0, p1, w = 2.1, headLen = 0.34, headHalfW = 0.092) {
  const dx = p1[0] - p0[0], dy = p1[1] - p0[1];
  const dist = Math.hypot(dx, dy);
  const ang = deg(Math.atan2(dy, dx));
  const ux = dx / dist, uy = dy / dist;
  const ex = p1[0] - headLen * 0.72 * ux;
  const ey = p1[1] - headLen * 0.72 * uy;
  line(p0[0], p0[1], ex, ey, { stroke: "black", width: w, cap: "butt" });
  arrowHead(p1[0], p1[1], ang, headLen, headHalfW, "black");
}

function quadPoint(p0, pc, p1, t) {
  const mt = 1 - t;
  return [
    mt * mt * p0[0] + 2 * mt * t * pc[0] + t * t * p1[0],
    mt * mt * p0[1] + 2 * mt * t * pc[1] + t * t * p1[1],
  ];
}

function drawQuadSegment(p0, pc, p1, t0, t1, opts) {
  const pts = [];
  const n = 20;
  for (let i = 0; i <= n; i++) {
    pts.push(quadPoint(p0, pc, p1, lerp(t0, t1, i / n)));
  }
  polyline(pts, opts);
}

// Cilindro primitivo: generatrici tangenti e arco posteriore
const cylDash = [11, 2.5, 2, 2.5];
const tTopF = pt(C, R, 135);
const tTopB = pt(Cback, R, 135);
const tBotF = pt(C, R, -45);
const tBotB = pt(Cback, R, -45);

arc(Cback[0], Cback[1], R, -45, 135, { stroke: "#222", width: 0.6, dash: cylDash });
line(tTopF[0], tTopF[1], tTopB[0], tTopB[1], { stroke: "#222", width: 0.6, dash: cylDash });
line(tBotF[0], tBotF[1], tBotB[0], tBotB[1], { stroke: "#222", width: 0.6, dash: cylDash });

// Denti elicoidali (3 denti sul quadrante superiore destro del cilindro primitivo)
const Rr = 1.92;
const Ra = 2.34;
const dThetaH = -11.5;
const toothCenters = [73, 53, 33];

function helixPt(s, thetaDeg, r) {
  const a = rad(thetaDeg + s * dThetaH);
  return [
    C[0] + s * dCyl[0] + r * Math.cos(a),
    C[1] + s * dCyl[1] + r * Math.sin(a),
  ];
}

function toothProfilePts(tc) {
  return [
    [tc + 10.0, Rr],
    [tc + 7.2, Rr + 0.04],
    [tc + 4.8, R],
    [tc + 3.0, Ra],
    [tc + 1.0, Ra + 0.015],
    [tc - 1.0, Ra + 0.015],
    [tc - 3.0, Ra],
    [tc - 4.8, R],
    [tc - 7.2, Rr + 0.04],
    [tc - 10.0, Rr],
  ];
}

function buildStrip(th1, r1, th2, r2, s0 = 0, s1 = 1) {
  const pts = [];
  const n = 10;
  for (let i = 0; i <= n; i++) pts.push(helixPt(lerp(s0, s1, i / n), th1, r1));
  for (let i = n; i >= 0; i--) pts.push(helixPt(lerp(s0, s1, i / n), th2, r2));
  return pts;
}

// Sfondo di rottura sotto le radici dei denti
const breakPts = [];
for (let a = 84; a >= 22; a -= 3) {
  breakPts.push(helixPt(0, a, Rr + 0.02));
}
for (let i = 0; i <= 6; i++) {
  const s = i / 6;
  const rWave = Rr - 0.16 - 0.04 * Math.sin(s * Math.PI * 2);
  breakPts.push(helixPt(s, 22, rWave));
}
for (let a = 22; a <= 84; a += 4) {
  const wave = 0.06 * Math.sin(rad((a - 22) * 5.8)) + 0.03 * Math.cos(rad((a - 22) * 11));
  breakPts.push(helixPt(0, a, Rr - 0.30 + wave));
}
polygon(breakPts, {
  fill: linearGradient(["#e4e4e4", "#cfcfcf"], { angle: -45 }),
  stroke: null,
});

// Estrusione dei 3 denti elicoidali (dal superiore all'inferiore)
for (const tc of toothCenters) {
  const prof = toothProfilePts(tc);

  // Fianco destro (lato in ombra)
  polygon(buildStrip(tc - 3.0, Ra, tc - 7.2, Rr + 0.04), {
    fill: linearGradient(["#b8b8b8", "#8f8f8f"], { angle: -55 }),
    stroke: "#222",
    width: 0.45,
    join: "round",
  });

  // Fondo valle destra
  polygon(buildStrip(tc - 7.2, Rr + 0.04, tc - 10.0, Rr), {
    fill: "#b4b4b4",
    stroke: null,
  });

  // Fianco sinistro (illuminato)
  polygon(buildStrip(tc + 10.0, Rr, tc + 3.0, Ra), {
    fill: linearGradient(["#efefef", "#cfcfcf"], { angle: -60 }),
    stroke: "#222",
    width: 0.55,
    join: "round",
  });

  // Sommità del dente
  polygon(buildStrip(tc + 3.0, Ra, tc - 3.0, Ra), {
    fill: linearGradient(["#dcdcdc", "#b8b8b8"], { angle: -60 }),
    stroke: "#111",
    width: 0.65,
    join: "round",
  });

  // Profilo posteriore del dente
  const backPts = prof.map(([th, r]) => helixPt(1, th, r));
  polyline(backPts.slice(1, 9), { stroke: "#111", width: 0.65, join: "round" });

  // Spigoli longitudinali principali
  const topL = [], topR = [], rootL = [];
  for (let i = 0; i <= 10; i++) {
    const s = i / 10;
    topL.push(helixPt(s, tc + 3.0, Ra));
    topR.push(helixPt(s, tc - 3.0, Ra));
    rootL.push(helixPt(s, tc + 7.2, Rr + 0.04));
  }
  polyline(topL, { stroke: "#111", width: 0.65 });
  polyline(topR, { stroke: "#111", width: 0.65 });
  polyline(rootL, { stroke: "#444", width: 0.45 });
}

// Faccia anteriore continua dei 3 denti
const frontFace = [];
frontFace.push(helixPt(0, 84, Rr - 0.14));
for (const tc of toothCenters) {
  for (const [th, r] of toothProfilePts(tc)) {
    frontFace.push(helixPt(0, th, r));
  }
}
frontFace.push(helixPt(0, 22, Rr - 0.14));
for (let a = 24; a <= 82; a += 4) {
  const wave = 0.05 * Math.sin(rad((a - 22) * 5.8));
  frontFace.push(helixPt(0, a, Rr - 0.20 + wave));
}
polygon(frontFace, {
  fill: "#dddddd",
  stroke: null,
});

// Contorno netto della faccia anteriore dei denti
const frontOutline = [];
for (const tc of toothCenters) {
  for (const [th, r] of toothProfilePts(tc)) {
    frontOutline.push(helixPt(0, th, r));
  }
}
polyline(frontOutline, { stroke: "#111", width: 0.75, join: "round" });

// Circonferenza primitiva anteriore (passa sulla faccia anteriore dei denti)
circle(C[0], C[1], R, { stroke: "#111", width: 0.65, dash: cylDash });

// Assi x, y, z del cilindro
line(-1.22, C[1], 3.78, C[1], { stroke: "#111", width: 0.65 });
line(C[0], -5.12, C[0], -0.44, { stroke: "#111", width: 0.65 });
line(C[0], C[1], C[0] - 1.12, C[1] - 1.12, { stroke: "#111", width: 0.65 });

// Generatrice superiore ed elemento del dente (angolo psi sul cilindro)
const genEnd = [P[0] - 1.24, P[1] - 1.24];
line(P[0], P[1], genEnd[0], genEnd[1], { stroke: "#222", width: 0.6 });

const elSlope = 0.58;
const elLenX = 1.94;
const elEnd = [P[0] - elLenX, P[1] - elLenX * elSlope];
line(P[0], P[1], elEnd[0], elEnd[1], { stroke: "#222", width: 0.6 });

// Quota angolo psi sul cilindro (due frecce esterne)
const psiLeftTip = [0.22, P[1] - (P[0] - 0.22) * elSlope];
line(psiLeftTip[0] - 0.36, psiLeftTip[1] + 0.24, psiLeftTip[0], psiLeftTip[1], { stroke: "#111", width: 0.55 });
arrowHead(psiLeftTip[0], psiLeftTip[1], -33.7, 0.20, 0.052, "#111");

const psiRightTip = [0.88, P[1] - (P[0] - 0.88)];
line(psiRightTip[0] + 0.44, psiRightTip[1], psiRightTip[0], psiRightTip[1], { stroke: "#111", width: 0.55 });
arrowHead(psiRightTip[0], psiRightTip[1], 180, 0.20, 0.052, "#111");

// Richiamo "Elemento del dente"
const elHitY = -0.27;
const elHitX = P[0] - (P[1] - elHitY) / elSlope;
line(0.02, elHitY, elHitX - 0.04, elHitY, { stroke: "#111", width: 0.55 });
arrowHead(elHitX - 0.02, elHitY, 0, 0.20, 0.052, "#111");

// Richiamo "Cilindro primitivo"
const cylTip = [3.60, -3.06];
const cylTail = [3.84, -3.86];
line(cylTail[0], cylTail[1], cylTip[0], cylTip[1], { stroke: "#111", width: 0.55 });
arrowHead(cylTip[0], cylTip[1], deg(Math.atan2(cylTip[1] - cylTail[1], cylTip[0] - cylTail[0])), 0.21, 0.055, "#111");

// Parallelepipedo delle forze: spigoli nascosti (tratteggiati)
const hiddenDash = [6, 3.5];
line(BTL[0], BTL[1], BBL[0], BBL[1], { stroke: "#222", width: 0.6, dash: hiddenDash });
line(BBL[0], BBL[1], FBL[0], FBL[1], { stroke: "#222", width: 0.6, dash: hiddenDash });
line(BBL[0], BBL[1], BBR[0], BBR[1], { stroke: "#222", width: 0.6, dash: hiddenDash });

// Diagonali di costruzione (tratto lungo)
const diagDash = [13, 3.5];
line(FTL[0], FTL[1], FBR[0], FBR[1], { stroke: "#222", width: 0.55, dash: diagDash });
line(BBL[0], BBL[1], FBR[0], FBR[1], { stroke: "#222", width: 0.55, dash: diagDash });

// Parallelepipedo delle forze: spigoli visibili (continui sottili)
style({ stroke: "#111", width: 0.68 });
line(FBL[0], FBL[1], FTL[0], FTL[1]);
line(FTL[0], FTL[1], FTR[0], FTR[1]);
line(FTL[0], FTL[1], BTL[0], BTL[1]);
line(BTL[0], BTL[1], BTR[0], BTR[1]);
line(FTR[0], FTR[1], BTR[0], BTR[1]);
line(BTR[0], BTR[1], BBR[0], BBR[1]);

// Archi degli angoli phi_t, phi_n, psi nella scatola delle forze
const angFTL = deg(Math.atan2(FTL[1] - P[1], FTL[0] - P[0]));
const angBBL = deg(Math.atan2(BBL[1] - P[1], BBL[0] - P[0]));
const angBTL = deg(Math.atan2(BTL[1] - P[1], BTL[0] - P[0]));

// Arco phi_t (tra W_t e diagonale frontale FTL-P)
const rPhiT = 5.02;
const midPhiT = 0.5 * (180 + angFTL);
arc(P[0], P[1], rPhiT, 180, midPhiT + 2.9, { stroke: "#111", width: 0.55 });
arc(P[0], P[1], rPhiT, midPhiT - 2.9, angFTL, { stroke: "#111", width: 0.55 });
const pPhiT0 = pt(P, rPhiT, 180);
const pPhiT1 = pt(P, rPhiT, angFTL);
arrowHead(pPhiT0[0], pPhiT0[1] + 0.04, -90, 0.21, 0.052, "#111");
arrowHead(pPhiT1[0], pPhiT1[1], angFTL - 90, 0.21, 0.052, "#111");

// Arco phi_n (tra diagonale inferiore BBL-P e forza W)
const rPhiN = 3.92;
const midPhiN = 0.5 * (angBBL + angBTL);
arc(P[0], P[1], rPhiN, angBBL, midPhiN + 3.4, { stroke: "#111", width: 0.55 });
arc(P[0], P[1], rPhiN, midPhiN - 3.4, angBTL, { stroke: "#111", width: 0.55 });
const pPhiN0 = pt(P, rPhiN, angBBL);
const pPhiN1 = pt(P, rPhiN, angBTL);
arrowHead(pPhiN0[0], pPhiN0[1], angBBL + 90, 0.21, 0.052, "#111");
arrowHead(pPhiN1[0], pPhiN1[1], angBTL - 90, 0.21, 0.052, "#111");

// Arco psi nel piano inferiore (tra W_t e diagonale inferiore BBL-P)
const psiA = [-1.85, P[1] + 0.04];
const psiB = [lerp(P[0], BBL[0], 0.52), lerp(P[1], BBL[1], 0.52)];
const psiCtrl = [-1.34, 0.72];
drawQuadSegment(psiA, psiCtrl, psiB, 0, 0.36, { stroke: "#111", width: 0.55 });
drawQuadSegment(psiA, psiCtrl, psiB, 0.64, 1.0, { stroke: "#111", width: 0.55 });
arrowHead(psiA[0], psiA[1], deg(Math.atan2(psiA[1] - psiCtrl[1], psiA[0] - psiCtrl[0])), 0.21, 0.052, "#111");
arrowHead(psiB[0], psiB[1], deg(Math.atan2(psiB[1] - psiCtrl[1], psiB[0] - psiCtrl[0])), 0.21, 0.052, "#111");

// Vettori delle forze (tratto marcato)
drawVector(FBL, FBR, 2.2, 0.35, 0.092);
drawVector(FTR, FBR, 2.2, 0.35, 0.092);
drawVector(BBR, FBR, 2.2, 0.35, 0.092);
drawVector(BTL, FBR, 2.2, 0.35, 0.092);

// Etichette
label("$W$", -1.55, 3.88, { anchor: "above-right", size: 10.5 });
label("$W_r$", 2.08, 1.72, { anchor: "right", size: 10.5 });
label("$W_a$", 3.60, 1.48, { anchor: "below-right", size: 10.5 });
label("$W_t$", -3.95, -0.10, { anchor: "below", size: 10.5 });

const lPhiT = pt(P, rPhiT, midPhiT);
label("$phi_t$", lPhiT[0], lPhiT[1], { anchor: "center", size: 10.5 });

const lPhiN = pt(P, rPhiN, midPhiN);
label("$phi_n$", lPhiN[0], lPhiN[1], { anchor: "center", size: 10.5 });

const lPsiTop = quadPoint(psiA, psiCtrl, psiB, 0.5);
label("$psi$", lPsiTop[0], lPsiTop[1], { anchor: "center", size: 10.5 });

label("Elemento del dente", -0.06, elHitY, { anchor: "left", size: 9.5 });
label("$psi$", 0.56, -1.03, { anchor: "center", size: 10.5 });

label("$x$", 3.86, C[1], { anchor: "right", size: 10 });
label("$y$", C[0] + 0.16, -1.10, { anchor: "right", size: 10 });
label("$z$", C[0] - 1.15, C[1] - 1.15, { anchor: "below-left", size: 10 });

label("Cilindro", 3.52, -4.06, { anchor: "right", size: 9.5 });
label("primitivo", 3.52, -4.44, { anchor: "right", size: 9.5 });
```)
