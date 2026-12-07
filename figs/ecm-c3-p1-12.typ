// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici e proiezione 3D ---
const m = 1.25;
const z = 22;
const alpha = rad(20);

const Rp = (m * z) / 2;
const a = 1.0 * m;
const d = 1.25 * m;
const c = 0.25 * m;
const Ra = Rp + a;
const Rf = Rp - d;
const Rc = Rf + c;
const Rb = Rp * Math.cos(alpha);

const O = [0, -Rp];
const pitchAng = 360 / z;
const inv = (phi) => Math.tan(phi) - phi;
const halfToothPitch = 90 / z;
const halfToothBase = halfToothPitch + deg(inv(alpha));
const rhoF = 0.42;
const rFilletStart = Rf + rhoF;
const filletAng = deg(rhoF / Rf);

const tc1 = 93.0;
const tc2 = tc1 - pitchAng;
const thetaCutR = 71.2;
const thetaArcL = 106.2;
const thetaArcR = 71.2;

const zVec = [1.85, 1.75];
const angZ = deg(Math.atan2(zVec[1], zVec[0]));
const extrude = (p, t = 1) => [p[0] + zVec[0] * t, p[1] + zVec[1] * t];

// --- Stili condivisi ---
const ST_EDGE = { stroke: "#222222", width: 0.78, cap: "round", join: "round" };
const ST_EDGE_SUB = { stroke: "#555555", width: 0.55, cap: "round", join: "round" };
const ST_CIRCLE = { stroke: "#222222", width: 0.45, dash: [6.5, 2.0, 1.2, 2.0] };
const ST_EXT = { stroke: "#222222", width: 0.42 };
const ST_ARROW_BOTH = { stroke: "#111111", width: 0.5, head: "both", headSize: 0.13, headAngle: 20 };
const ST_ARROW_END = { stroke: "#111111", width: 0.5, head: "end", headSize: 0.13, headAngle: 20 };

// --- Helper profilo evolvente e raccordi ---
function halfAngleAtR(r) {
  if (r <= Rb) return halfToothBase;
  const phi = Math.acos(clamp(Rb / r, -1, 1));
  return halfToothBase - deg(inv(phi));
}

function sampleCubic(p0, c1, c2, p1, n) {
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const t = i / n;
    const u = 1 - t;
    pts.push([
      u * u * u * p0[0] + 3 * u * u * t * c1[0] + 3 * u * t * t * c2[0] + t * t * t * p1[0],
      u * u * u * p0[1] + 3 * u * u * t * c1[1] + 3 * u * t * t * c2[1] + t * t * t * p1[1]
    ]);
  }
  return pts;
}

function sampleArcPts(r, a1, a2, n) {
  return linspace(a1, a2, n).map((ang) => polar(r, ang, O));
}

function leftFlankPts(tc) {
  const k = 0.5523;
  const angB = tc + halfToothBase;
  const angF = angB + filletAng;
  const pF = polar(Rf, angF, O);
  const pS = polar(rFilletStart, angB, O);
  const c1 = vadd(pF, polar(k * rhoF, angF - 90));
  const c2 = vadd(pS, polar(k * rhoF, angB + 180));
  const pts = sampleCubic(pF, c1, c2, pS, 10);
  if (rFilletStart < Rb) {
    pts.push(polar(Rb, angB, O));
  }
  for (const r of linspace(Math.max(Rb, rFilletStart), Ra, 16).slice(1)) {
    pts.push(polar(r, tc + halfAngleAtR(r), O));
  }
  return pts;
}

function rightFlankPts(tc) {
  const k = 0.5523;
  const angB = tc - halfToothBase;
  const angF = angB - filletAng;
  const pts = [];
  for (const r of linspace(Ra, Math.max(Rb, rFilletStart), 16)) {
    pts.push(polar(r, tc - halfAngleAtR(r), O));
  }
  if (rFilletStart < Rb) {
    pts.push(polar(rFilletStart, angB, O));
  }
  const pS = polar(rFilletStart, angB, O);
  const pF = polar(Rf, angF, O);
  const c1 = vadd(pS, polar(k * rhoF, angB + 180));
  const c2 = vadd(pF, polar(k * rhoF, angF + 90));
  pts.push(...sampleCubic(pS, c1, c2, pF, 10).slice(1));
  return pts;
}

const halfTip = halfAngleAtR(Ra);
const t1Left = leftFlankPts(tc1);
const t1Top = sampleArcPts(Ra, tc1 + halfTip, tc1 - halfTip, 8);
const t1Right = rightFlankPts(tc1);
const rootBridge = sampleArcPts(Rf, tc1 - halfToothBase - filletAng, tc2 + halfToothBase + filletAng, 8);
const t2Left = leftFlankPts(tc2);
const t2Top = sampleArcPts(Ra, tc2 + halfTip, Math.max(tc2 - halfTip, thetaCutR), 6);

// --- Livello 1: Superfici 3D estruse (sfondo, Z-order) ---
// Fondo del vano (superficie di piede estrusa)
const rootBack = rootBridge.map((p) => extrude(p));
polygon([...rootBridge, ...rootBack.slice().reverse()], {
  fill: "#cccccc",
  stroke: "#555555",
  width: 0.45
});

// Fianco destro e raccordo del dente sinistro (superficie 3D visibile)
const t1RightBack = t1Right.map((p) => extrude(p));
polygon([...t1Right, ...t1RightBack.slice().reverse()], {
  fill: linearGradient([["#d6d6d6", 0], ["#e3e3e3", 0.5], ["#c8c8c8", 1]], { angle: 125 }),
  stroke: "#222222",
  width: 0.65,
  join: "round"
});

// Linea primitiva lungo il fianco 3D del dente sinistro
const pPitch1R = polar(Rp, tc1 - halfToothPitch, O);
line(pPitch1R, extrude(pPitch1R), { stroke: "#333333", width: 0.45, dash: [6.0, 2.0, 1.2, 2.0] });

// Tratteggio del raccordo al piede lungo l'estrusione
const filletPts = t1Right.slice(-11);
for (const t of linspace(0.03, 0.96, 22)) {
  const shifted = filletPts.map((p) => extrude(p, t));
  polyline(shifted, { stroke: "#555555", width: 0.35, opacity: 0.8 });
}

// Superficie di testa del dente sinistro
const t1TopBack = t1Top.map((p) => extrude(p));
polygon([...t1Top, ...t1TopBack.slice().reverse()], {
  fill: "#f5f5f5",
  stroke: "#222222",
  width: 0.68,
  join: "round"
});

// Superficie di testa del dente destro (tagliata al bordo destro)
const t2TopBack = t2Top.map((p) => extrude(p));
polygon([...t2Top, ...t2TopBack.slice().reverse()], {
  fill: "#f5f5f5",
  stroke: "#222222",
  width: 0.65,
  join: "round"
});

// --- Livello 2: Faccia frontale della corona e dei due denti ---
const leftRimStart = polar(Rf, tc1 + halfToothBase + filletAng + 3.2, O);
const frontProfile = [
  leftRimStart,
  ...t1Left,
  ...t1Top.slice(1),
  ...t1Right.slice(1),
  ...rootBridge.slice(1, -1),
  ...t2Left,
  ...t2Top.slice(1)
];

// Bordo inferiore ondulato della corona (rottura convenzionale)
const pRightCutBot = polar(Rf - 1.15, thetaCutR, O);
const pLeftCutBot = polar(Rf - 0.85, tc1 + halfToothBase + filletAng + 3.2, O);
const rimBottomPts = [
  pRightCutBot,
  [3.0, -2.85],
  [1.2, -2.55],
  [-0.8, -2.72],
  [-2.3, -2.25],
  pLeftCutBot
];

polygon([...frontProfile, ...rimBottomPts], {
  fill: "#e6e6e6",
  stroke: null
});

// Contorni frontali dei denti
polyline([leftRimStart, ...t1Left], ST_EDGE);
polyline(t1Top, { stroke: "#ffffff", width: 0.7 });
polyline(t1Right, { stroke: "#ffffff", width: 0.6 });
polyline(rootBridge, ST_EDGE_SUB);
polyline(t2Left, ST_EDGE);
polyline(t2Top, { stroke: "#ffffff", width: 0.65 });

// --- Livello 3: Circonferenze caratteristiche (faccia frontale) ---
arc(O[0], O[1], Ra, thetaArcR + 2.5, thetaArcL, ST_CIRCLE);
arc(O[0], O[1], Rp, thetaArcR, thetaArcL, ST_CIRCLE);
arc(O[0], O[1], Rc, thetaArcR, tc1 + halfToothBase + filletAng + 2.2, ST_CIRCLE);
arc(O[0], O[1], Rf, thetaArcR, thetaArcL, ST_CIRCLE);

// --- Livello 4: Quote e linee di richiamo ---
// 1. Larghezza di dentatura
const pTL_f = t1Top[0];
const pTL_b = t1TopBack[0];
const extH = 0.78;
line(pTL_f, [pTL_f[0], pTL_f[1] + extH], ST_EXT);
line(pTL_b, [pTL_b[0], pTL_b[1] + extH], ST_EXT);
const dStart = [pTL_f[0], pTL_f[1] + 0.56];
const dEnd = [pTL_b[0], pTL_b[1] + 0.56];
arrow(dStart, dEnd, ST_ARROW_BOTH);

// 2. Addendum e Dedendum (lato sinistro)
const thetaDimL = 104.2;
const pLa = polar(Ra, thetaDimL, O);
const pLp = polar(Rp, thetaDimL, O);
const pLf = polar(Rf, thetaDimL, O);
arrow(mid(pLp, pLa, 0.68), pLa, ST_ARROW_END);
arrow(mid(pLp, pLa, 0.32), pLp, ST_ARROW_END);
arrow(mid(pLf, pLp, 0.65), pLp, ST_ARROW_END);
arrow(mid(pLf, pLp, 0.35), pLf, ST_ARROW_END);

// 3. Passo circolare
const ang1L = tc1 + halfToothPitch;
const ang1R = tc1 - halfToothPitch;
const ang2L = tc2 + halfToothPitch;
const RpPasso = Rp + 0.42;
line(polar(Rp, ang1L, O), polar(RpPasso + 0.16, ang1L, O), ST_EXT);
line(polar(Rp, ang2L, O), polar(RpPasso + 0.16, ang2L, O), ST_EXT);
arcArrow(O[0], O[1], RpPasso, ang2L, ang1L, ST_ARROW_BOTH);

// 4. Spessore del dente e Larghezza del vano
const RpSpess = Rp - 0.64;
line(polar(Rp, ang1L, O), polar(RpSpess - 0.16, ang1L, O), ST_EXT);
line(polar(Rp, ang1R, O), polar(RpSpess - 0.16, ang1R, O), ST_EXT);
line(polar(Rp, ang2L, O), polar(RpSpess - 0.16, ang2L, O), ST_EXT);

arcArrow(O[0], O[1], RpSpess, tc1 + 2.55, ang1L, ST_ARROW_END);
arcArrow(O[0], O[1], RpSpess, tc1 - 2.55, ang1R, ST_ARROW_END);
arcArrow(O[0], O[1], RpSpess, ang2L, ang1R, ST_ARROW_BOTH);

// Linea di richiamo curva per Larghezza del vano
const pVanoMid = polar(RpSpess, (ang1R + ang2L) / 2, O);
bezier(pVanoMid[0], pVanoMid[1], pVanoMid[0] + 0.72, pVanoMid[1] + 0.42, pVanoMid[0] + 1.55, pVanoMid[1] - 0.25, ST_EXT);

// 5. Gioco
const angGioco = tc1;
arrow(polar(Rc + 0.34, angGioco, O), polar(Rc, angGioco, O), ST_ARROW_END);
arrow(polar(Rf - 0.34, angGioco, O), polar(Rf, angGioco, O), ST_ARROW_END);

// 6. Linee di richiamo con freccia
const pTopTarget = extrude(mid(t1Top[0], t1Top[t1Top.length - 1]), 0.65);
const pTopLbl = vadd(pTopTarget, [0.55, 0.58]);
arrow(pTopLbl, pTopTarget, ST_ARROW_END);

const pFlankTarget = extrude(polar(Rp + 0.2, tc1 - halfToothPitch * 0.85, O), 0.55);
const pFlankLbl = [pFlankTarget[0] + 1.25, pFlankTarget[1] + 0.35];
arrow(pFlankLbl, pFlankTarget, ST_ARROW_END);

const pCircA = polar(Ra, 81.2, O);
const pCircALbl = [pCircA[0] + 0.28, pCircA[1] + 0.72];
arrow(pCircALbl, pCircA, ST_ARROW_END);

const pFilletTarget = polar(Rf + 0.14, tc1 - halfToothBase - filletAng * 0.45, O);
const pFilletLbl = [-0.25, -2.38];
arrow(pFilletLbl, pFilletTarget, ST_ARROW_END);

const pPieTarget = polar(Rf, 79.2, O);
const pPieLbl = [1.85, -2.92];
arrow(pPieLbl, pPieTarget, ST_ARROW_END);

const pGioTarget = polar(Rc, 74.2, O);
const pGioLbl = [4.35, -2.42];
arrow(pGioLbl, pGioTarget, ST_ARROW_END);

// --- Livello 5: Etichette ---
label("Larghezza di\nfascia $b$", perp(dStart, dEnd, 0.08), {
  anchor: "above",
  angle: angZ,
  size: 7.5
});
label("Superficie di testa", pTopLbl, { anchor: "right", dx: 0.08, dy: 0.22, size: 8 });
label("Fianco", pFlankLbl, { anchor: "right", dx: 0.16, size: 8 });
label("Circonferenza\ndi testa $D_a$", pCircALbl, { anchor: "above", dy: 0.06, size: 8 });
label("$h_a$", mid(pLp, pLa), { anchor: "center", size: 8.5 });
label("$h_f$", mid(pLf, pLp), { anchor: "center", size: 8.5 });
label("Passo $p$", polar(RpPasso + 0.06, tc1 - 0.5, O), { anchor: "above", size: 7.8 });
const pSpessLbl = polar(RpSpess - 0.28, tc1, O);
label("Spessore $s$", pSpessLbl, { anchor: "below", size: 7.5 });
label("Cerchio primitivo $D$", polar(Rp + 0.14, 75.5, O), {
  anchor: "above",
  angle: -14.5,
  size: 7.5
});
label("Vano $e$", [pVanoMid[0] + 1.62, pVanoMid[1] - 0.25], {
  anchor: "right",
  dx: 0.05,
  size: 7.5
});
label("Gioco $c$", polar(Rf - 0.42, angGioco, O), { anchor: "below", size: 7.8 });
label("Raccordo al piede", pFilletLbl, { anchor: "below", dy: -0.05, size: 7.8 });
label("Circonferenza\ndi piede $D_f$", pPieLbl, { anchor: "below", dy: -0.05, size: 7.8 });
label("Circonferenza\ndel gioco", pGioLbl, { anchor: "right", dx: 0.06, size: 7.8 });
```)
