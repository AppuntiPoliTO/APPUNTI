// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici (modulo m = 1 cm, z = 28, alpha = 20°) ---
const m = 1.0;
const z = 28;
const alpha = rad(20);

const Rp = (m * z) / 2;
const a = 1.0 * m;
const d = 1.25 * m;
const Ra = Rp + a;
const Rf = Rp - d;
const Rb = Rp * Math.cos(alpha);

const O = [0, -Rp];
const pitchAng = 360 / z;
const inv = (phi) => Math.tan(phi) - phi;
const halfToothPitch = 90 / z;
const halfToothBase = halfToothPitch + deg(inv(alpha));
const rho = Rb - Rf;
const filletAng = deg(rho / Rf);

const tcRight = 90;
const tcLeft = tcRight + pitchAng;
const thetaLeft = tcLeft + halfToothBase + filletAng + 2.2;
const thetaRight = 76.5;
const thetaRad = 81.0;

// --- Stili condivisi ---
const ST_TOOTH = { stroke: "black", width: 1.15, cap: "round", join: "round" };
const ST_CIRCLE = { stroke: "#333333", width: 0.5 };
const ST_EXT = { stroke: "#222222", width: 0.48 };
const ST_DIM_ARROW = {
  stroke: "#111111",
  width: 0.55,
  head: "both",
  headSize: 0.13,
  headAngle: 20
};

// --- Helper profilo evolvente e raccordi ---
function halfAngleAtR(r) {
  const phi = Math.acos(clamp(Rb / r, -1, 1));
  return halfToothBase - deg(inv(phi));
}

function sampleCubic(p0, c1, c2, p1, n) {
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const t = i / n;
    const u = 1 - t;
    const x =
      u * u * u * p0[0] +
      3 * u * u * t * c1[0] +
      3 * u * t * t * c2[0] +
      t * t * t * p1[0];
    const y =
      u * u * u * p0[1] +
      3 * u * u * t * c1[1] +
      3 * u * t * t * c2[1] +
      t * t * t * p1[1];
    pts.push([x, y]);
  }
  return pts;
}

function sampleArcPts(r, a1, a2, n) {
  return linspace(a1, a2, n).map((ang) => polar(r, ang, O));
}

function buildToothPoints(tc) {
  const pts = [];
  const k = 0.5523;
  const angBaseL = tc + halfToothBase;
  const angFilletL = angBaseL + filletAng;
  const angBaseR = tc - halfToothBase;
  const angFilletR = angBaseR - filletAng;
  const halfTip = halfAngleAtR(Ra);

  // Raccordo sinistro (da Rf a Rb)
  const pL1 = polar(Rf, angFilletL, O);
  const pL0 = polar(Rb, angBaseL, O);
  const cL1 = vadd(pL1, polar(k * rho, angFilletL - 90));
  const cL2 = vadd(pL0, polar(k * rho, angBaseL + 180));
  pts.push(...sampleCubic(pL1, cL1, cL2, pL0, 12));

  // Fianco sinistro ad evolvente (da Rb a Ra)
  for (const r of linspace(Rb, Ra, 16).slice(1)) {
    pts.push(polar(r, tc + halfAngleAtR(r), O));
  }

  // Testa del dente (arco su Ra)
  pts.push(...sampleArcPts(Ra, tc + halfTip, tc - halfTip, 8).slice(1));

  // Fianco destro ad evolvente (da Ra a Rb)
  for (const r of linspace(Ra, Rb, 16).slice(1)) {
    pts.push(polar(r, tc - halfAngleAtR(r), O));
  }

  // Raccordo destro (da Rb a Rf)
  const pR0 = polar(Rb, angBaseR, O);
  const pR1 = polar(Rf, angFilletR, O);
  const cR1 = vadd(pR0, polar(k * rho, angBaseR + 180));
  const cR2 = vadd(pR1, polar(k * rho, angFilletR + 90));
  pts.push(...sampleCubic(pR0, cR1, cR2, pR1, 12).slice(1));

  return pts;
}

// --- Livello 1: Circonferenze caratteristiche (testa, primitiva, base, piede) ---
arc(O[0], O[1], Ra, thetaRight, thetaLeft, ST_CIRCLE);
arc(O[0], O[1], Rp, thetaRight, thetaLeft, { stroke: "#333333", width: 0.55, dash: [8, 2.5, 1.5, 2.5] });
arc(O[0], O[1], Rb, thetaRight, thetaLeft, { stroke: "#555555", width: 0.45, dash: "dashed" });
arc(O[0], O[1], Rf, thetaRight, thetaLeft, ST_CIRCLE);

// --- Livello 2: Profilo continuo dei due denti ---
const leftTooth = buildToothPoints(tcLeft);
const rightTooth = buildToothPoints(tcRight);
const rootBridge = sampleArcPts(
  Rf,
  tcLeft - halfToothBase - filletAng,
  tcRight + halfToothBase + filletAng,
  8
);
const profilePts = [
  ...leftTooth,
  ...rootBridge.slice(1, -1),
  ...rightTooth
];
polyline(profilePts, ST_TOOTH);

// --- Livello 3: Quote circonferenziali (e, s, p) ---
const angLeftToothR = tcLeft - halfToothPitch;
const angRightToothL = tcRight + halfToothPitch;
const angRightToothR = tcRight - halfToothPitch;

// Vano e
arcArrow(O[0], O[1], Rp, angRightToothL, angLeftToothR, ST_DIM_ARROW);

// Spessore s
arcArrow(O[0], O[1], Rp, angRightToothR, angRightToothL, ST_DIM_ARROW);

// Passo p (con linee di estensione radiali dalla primitiva)
const RpDim = Rp - 0.62;
const RpExtEnd = RpDim - 0.24;
line(polar(Rp, angLeftToothR, O), polar(RpExtEnd, angLeftToothR, O), ST_EXT);
line(polar(Rp, angRightToothR, O), polar(RpExtEnd, angRightToothR, O), ST_EXT);
arcArrow(O[0], O[1], RpDim, angRightToothR, angLeftToothR, ST_DIM_ARROW);

// --- Livello 4: Quote radiali (a, d) ---
const pRa = polar(Ra, thetaRad, O);
const pRp = polar(Rp, thetaRad, O);
const pRf = polar(Rf, thetaRad, O);
arrow(pRp, pRa, ST_DIM_ARROW);
arrow(pRf, pRp, ST_DIM_ARROW);

// --- Livello 5: Etichette ---
const angMidE = (angLeftToothR + angRightToothL) / 2;
const angMidS = tcRight;

label("$e$", polar(Rp, angMidE, O), { anchor: "above", dy: 0.1, size: 9.5 });
label("$s$", polar(Rp, angMidS, O), { anchor: "above", dy: 0.1, size: 9.5 });
label("$p$", polar(RpDim, tcRight, O), { anchor: "below", dy: -0.1, size: 9.5 });
label("$h_a$", mid(pRp, pRa), { anchor: "right", dx: 0.16, size: 9.5 });
label("$h_f$", mid(pRf, pRp), { anchor: "right", dx: 0.16, size: 9.5 });

// Richiami delle 4 circonferenze caratteristiche sul lato destro
const angLblR = 77.2;
label("$D_a$ (testa)", polar(Ra, angLblR, O), { anchor: "right", dx: 0.14, size: 7.8 });
label("$D$ (primitiva)", polar(Rp, angLblR, O), { anchor: "right", dx: 0.14, size: 7.8 });
label("$D_b$ (base)", polar(Rb, angLblR, O), { anchor: "right", dx: 0.14, size: 7.8 });
label("$D_f$ (piede)", polar(Rf, angLblR - 0.3, O), { anchor: "right", dx: 0.14, dy: -0.22, size: 7.8 });
```)
