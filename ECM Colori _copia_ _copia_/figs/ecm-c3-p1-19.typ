// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const Ao = 3.0;
const Gamma = 59;
const gamma = 90 - Gamma;
const F = 0.88;
const a0 = 0.14;
const cl = 0.055;
const d0 = a0 + cl;

const O = [0, 0];
const DG_half = Ao * Math.sin(rad(Gamma));
const yP = -Ao * Math.cos(rad(Gamma));
const PL = [-DG_half, yP];
const PR = [DG_half, yP];
const PP_top = [Ao * Math.cos(rad(gamma)), Ao * Math.sin(rad(gamma))];

const CG = [0, -Ao / Math.cos(rad(Gamma))];
const CP = [Ao / Math.cos(rad(gamma)), 0];
const rb = Ao * Math.tan(rad(Gamma));
const rbp = Ao * Math.tan(rad(gamma));

// --- Stili condivisi ---
const ST_GEAR_BODY = { stroke: "#1e293b", width: 0.95, fill: "#dce4ee", join: "round" };
const ST_PIN_BODY = { stroke: "#1e293b", width: 0.95, fill: "#ebe5dc", join: "round" };
const ST_TOOTH = { stroke: "#1e293b", width: 0.95, fill: "#ffffff", join: "round" };
const ST_MAIN = { stroke: "#1e293b", width: 0.95 };
const ST_EQ_ARC = { stroke: "#475569", width: 0.50 };
const ST_EQ_PITCH = { stroke: "#2563eb", width: 0.55, dash: [6, 2.2, 1.2, 2.2] };
const ST_DIM = { stroke: "#334155", width: 0.50 };
const ST_AXIS = { stroke: "#64748b", width: 0.45, dash: [6.5, 2.2, 1.2, 2.2] };
const ST_RED = { stroke: "#c81e1e", width: 1.7, cap: "round" };
const ST_RED_THIN = { stroke: "#c81e1e", width: 0.7 };

// --- Helper geometrici ---
function conePt(angDeg, s, h, side = 1) {
  const ar = rad(angDeg);
  const ux = Math.cos(ar);
  const uy = Math.sin(ar);
  const nx = -side * uy;
  const ny = side * ux;
  return [s * ux + h * nx, s * uy + h * ny];
}

function aAt(s) { return a0 * (s / Ao); }
function dAt(s) { return a0 * (s / Ao) + cl; }

function mirrorX(pts) {
  return pts.map(([x, y]) => [-x, y]);
}

function mirrorY(pts) {
  return pts.map(([x, y]) => [x, -y]);
}

function whiteMask(cx, cy, w, h) {
  rect(cx - w / 2, cy - h / 2, w, h, { fill: "white", stroke: null });
}

function drawRoundedPoly(pts, rCorner, opts) {
  const n = pts.length;
  const p = path(opts);
  for (let i = 0; i < n; i++) {
    const prev = pts[(i - 1 + n) % n];
    const curr = pts[i];
    const next = pts[(i + 1) % n];
    const r = Array.isArray(rCorner) ? rCorner[i] : rCorner;
    if (r <= 0) {
      if (i === 0) p.moveTo(curr[0], curr[1]);
      else p.lineTo(curr[0], curr[1]);
    } else {
      const v1 = vsub(prev, curr);
      const v2 = vsub(next, curr);
      const d1 = Math.min(r, vlen(v1) * 0.45);
      const d2 = Math.min(r, vlen(v2) * 0.45);
      const p1 = vadd(curr, vmul(vnorm(v1), d1));
      const p2 = vadd(curr, vmul(vnorm(v2), d2));
      if (i === 0) p.moveTo(p1[0], p1[1]);
      else p.lineTo(p1[0], p1[1]);
      p.quadTo(curr[0], curr[1], p2[0], p2[1]);
    }
  }
  p.close();
}

function drawSpurTooth(center, rPitch, angDeg, outwardSign, fillColor) {
  const s = outwardSign;
  const rAdd = rPitch + s * a0;
  const rDed = rPitch - s * d0;
  const rRim = rDed - s * 0.22;
  const daTip = (0.058 / rPitch) * (180 / Math.PI);
  const daPitch = (0.105 / rPitch) * (180 / Math.PI);
  const daRoot = (0.150 / rPitch) * (180 / Math.PI);
  const daRim = (0.245 / rPitch) * (180 / Math.PI);

  const pt = (r, da) => polar(r, angDeg + da, center);
  const p = path({ stroke: "#334155", width: 0.70, fill: fillColor, join: "round" });

  const dedL = pt(rDed, daRoot);
  const pitL = pt(rPitch, daPitch);
  const tipL = pt(rAdd, daTip);
  const tipR = pt(rAdd, -daTip);
  const pitR = pt(rPitch, -daPitch);
  const dedR = pt(rDed, -daRoot);
  const rootEndR = pt(rDed, -daRim);
  const rimR = pt(rRim, -daRim);
  const rimMid = pt(rRim, 0);
  const rimL = pt(rRim, daRim);
  const rootEndL = pt(rDed, daRim);

  p.moveTo(rootEndL[0], rootEndL[1])
   .lineTo(dedL[0], dedL[1])
   .quadTo(pitL[0], pitL[1], tipL[0], tipL[1])
   .lineTo(tipR[0], tipR[1])
   .quadTo(pitR[0], pitR[1], dedR[0], dedR[1])
   .lineTo(rootEndR[0], rootEndR[1])
   .lineTo(rimR[0], rimR[1])
   .quadTo(rimMid[0], rimMid[1], rimL[0], rimL[1])
   .close();
}

// --- Livello 1: Archi delle ruote cilindriche equivalenti (Tredgold) ---
const angPR_G = deg(Math.atan2(PR[1] - CG[1], PR[0] - CG[0]));
const angPR_P = deg(Math.atan2(PR[1] - CP[1], PR[0] - CP[0]));

// Ruota equivalente (centro CG)
arc(CG[0], CG[1], rb + a0, angPR_G - 32, angPR_G + 2, ST_EQ_ARC);
arc(CG[0], CG[1], rb - d0, angPR_G - 32, angPR_G + 2, ST_EQ_ARC);
arc(CG[0], CG[1], rb, angPR_G - 34, angPR_G + 3, ST_EQ_PITCH);
drawSpurTooth(CG, rb, angPR_G - 15, 1, "#cbd5e1");

// Pignone equivalente (centro CP)
arc(CP[0], CP[1], rbp + a0, angPR_P - 3, angPR_P + 74, ST_EQ_ARC);
arc(CP[0], CP[1], rbp - d0, angPR_P - 3, angPR_P + 74, ST_EQ_ARC);
arc(CP[0], CP[1], rbp, angPR_P - 4, angPR_P + 78, ST_EQ_PITCH);
drawSpurTooth(CP, rbp, angPR_P + 46, 1, "#ddd5c7");

// --- Livello 2: Corpi e denti della ruota conica (in basso) ---
const sIn = Ao - F;
const rBoreG = 0.44;
const xHubG = 0.96;
const yWebBot = -2.24;
const yHubBot = -3.02;

const gearRootOut = conePt(-gamma, Ao, -dAt(Ao), 1);
const gearRootIn = conePt(-gamma, sIn, -dAt(sIn), 1);
const hWebStep = (yP - gearRootIn[1]) / (-Math.cos(rad(gamma)));
const gearWebMeet = conePt(-gamma, sIn, -dAt(sIn) - hWebStep, 1);
const hBackRim = (yWebBot - gearRootOut[1]) / (-Math.cos(rad(gamma)));
const gearRimBot = conePt(-gamma, Ao, -dAt(Ao) - hBackRim, 1);

const gearHalfPts = [
  [rBoreG, yP],
  gearWebMeet,
  gearRootIn,
  gearRootOut,
  gearRimBot,
  [xHubG, yWebBot],
  [xHubG, yHubBot],
  [rBoreG, yHubBot]
];
const gearRadii = [0, 0.16, 0, 0, 0.14, 0.18, 0.12, 0];

drawRoundedPoly(gearHalfPts, gearRadii, ST_GEAR_BODY);
drawRoundedPoly(mirrorX(gearHalfPts), gearRadii, ST_GEAR_BODY);

// Foro centrale ruota
line([-rBoreG, yP], [rBoreG, yP], ST_MAIN);
line([-rBoreG, yHubBot], [rBoreG, yHubBot], ST_MAIN);

// Denti della ruota (destro e sinistro)
const gearToothR = [
  conePt(-gamma, sIn, -dAt(sIn), 1),
  conePt(-gamma, sIn, aAt(sIn), 1),
  conePt(-gamma, Ao, aAt(Ao), 1),
  conePt(-gamma, Ao, -dAt(Ao), 1)
];
polygon(gearToothR, ST_TOOTH);
polygon(mirrorX(gearToothR), ST_TOOTH);

// --- Livello 3: Corpi e denti del pignone (a destra) ---
const rBoreP = 0.40;
const yHubP = 0.72;
const xHubLeftP = 2.16;
const xHubRightP = 3.64;

const pinRootOut = conePt(gamma, Ao, -dAt(Ao), 1);
const pinRootIn = conePt(gamma, sIn, -dAt(sIn), 1);
const hPinIn = (xHubLeftP - pinRootIn[0]) / Math.sin(rad(gamma));
const pinFrontMeet = conePt(gamma, sIn, -dAt(sIn) - hPinIn, 1);
const hPinBack = (pinRootOut[1] - yHubP) / Math.cos(rad(gamma));
const pinBackMeet = conePt(gamma, Ao, -dAt(Ao) - hPinBack, 1);

const pinHalfPts = [
  [xHubLeftP, rBoreP],
  pinFrontMeet,
  pinRootIn,
  pinRootOut,
  pinBackMeet,
  [xHubRightP, yHubP],
  [xHubRightP, rBoreP]
];
const pinRadii = [0, 0.12, 0, 0, 0.12, 0.08, 0];

drawRoundedPoly(pinHalfPts, pinRadii, ST_PIN_BODY);
drawRoundedPoly(mirrorY(pinHalfPts), pinRadii, ST_PIN_BODY);

// Foro centrale pignone
line([xHubLeftP, -rBoreP], [xHubLeftP, rBoreP], ST_MAIN);
line([xHubRightP, -rBoreP], [xHubRightP, rBoreP], ST_MAIN);

// Denti del pignone (superiore e inferiore)
const pinToothTop = [
  conePt(gamma, sIn, -dAt(sIn), 1),
  conePt(gamma, sIn, aAt(sIn), 1),
  conePt(gamma, Ao, aAt(Ao), 1),
  conePt(gamma, Ao, -dAt(Ao), 1)
];
polygon(pinToothTop, ST_TOOTH);
polygon(mirrorY(pinToothTop), ST_TOOTH);

// --- Livello 4: Assi e generatrici dei coni ---
// Asse verticale ruota e croce al vertice CG
line([0, 0.55], [0, CG[1] - 0.35], ST_AXIS);
line([-0.20, CG[1]], [0.20, CG[1]], ST_DIM);

// Asse orizzontale pignone
line([-0.45, 0], [xHubRightP + 0.38, 0], ST_AXIS);

// Generatrici dei coni primitivi
const angL = -180 + gamma;
line(O, conePt(gamma, Ao + 0.42, 0), ST_AXIS);
line(O, conePt(-gamma, Ao + 0.42, 0), ST_AXIS);
line(O, conePt(angL, Ao + 0.42, 0), ST_AXIS);

// Generatrici dei coni complementari
line(CG, PL, ST_AXIS);
line(CG, CP, ST_AXIS);
const uBackTop = vnorm(vsub(CP, PP_top));
line(PP_top, vadd(CP, vmul(uBackTop, 0.25)), ST_AXIS);
const uBackBot = vnorm(vsub(CP, PR));
line(PR, vadd(CP, vmul(uBackBot, 0.25)), ST_AXIS);

// Simbolo angolo retto tra cono primitivo e cono complementare in PR
const uPR_O = vnorm(vsub(O, PR));
const uPR_CG = vnorm(vsub(CG, PR));
const sqP = 0.20;
const rp1 = vadd(PR, vmul(uPR_O, sqP));
const rp2 = vadd(rp1, vmul(uPR_CG, sqP));
const rp3 = vadd(PR, vmul(uPR_CG, sqP));
polyline([rp1, rp2, rp3], { stroke: "#64748b", width: 0.55 });

// --- Livello 5: Evidenziazioni in rosso (DG/2 e rb) ---
line([0, yP], PR, ST_RED);
line(CG, PR, ST_RED);

// Simbolo angolo retto rosso tra asse verticale e DG/2
const sqR = 0.20;
polyline([[0, yP - sqR], [sqR, yP - sqR], [sqR, yP]], ST_RED_THIN);

// --- Livello 6: Quote, archi angolari e linee di richiamo ---
// 1. Quota Lunghezza della generatrice del cono Ao (in alto a sinistra)
const nAo = [-Math.sin(rad(gamma)), Math.cos(rad(gamma))];
const extO_end = vadd(O, vmul(nAo, 1.30));
const extPL_end = vadd(PL, vmul(nAo, 1.30));
line(vadd(O, vmul(nAo, 0.10)), extO_end, ST_DIM);
line(vadd(PL, vmul(nAo, 0.10)), extPL_end, ST_DIM);

const dimAo_L = vadd(PL, vmul(nAo, 1.12));
const dimAo_R = vadd(O, vmul(nAo, 1.12));
line(dimAo_L, dimAo_R, ST_DIM);
arrow(mid(dimAo_L, dimAo_R, 0.18), dimAo_L, { ...ST_DIM, headSize: 0.12 });
arrow(mid(dimAo_L, dimAo_R, 0.82), dimAo_R, { ...ST_DIM, headSize: 0.12 });

// 2. Quota Larghezza di dentatura b
const toothTipInL = conePt(angL, sIn, -aAt(sIn), 1);
const extFin_end = vadd(conePt(angL, sIn, 0, 1), vmul(nAo, 0.68));
line(vadd(toothTipInL, vmul(nAo, 0.06)), extFin_end, ST_DIM);

const dimF_L = vadd(PL, vmul(nAo, 0.52));
const dimF_R = vadd(conePt(angL, sIn, 0, 1), vmul(nAo, 0.52));
line(dimF_L, dimF_R, ST_DIM);
arrow(mid(dimF_L, dimF_R, 0.35), dimF_L, { ...ST_DIM, headSize: 0.10 });
arrow(mid(dimF_L, dimF_R, 0.65), dimF_R, { ...ST_DIM, headSize: 0.10 });
arrow([-3.22, -1.12], dimF_L, { ...ST_DIM, headSize: 0.10 });

// 3. Angolo gamma (semiangolo del cono primitivo del pignone)
const rGamma = 1.42;
arcArrow(0, 0, rGamma, gamma / 2, gamma, { ...ST_DIM, headSize: 0.11 });
arcArrow(0, 0, rGamma, gamma / 2, 0, { ...ST_DIM, headSize: 0.11 });
arrow([0.96, 1.44], polar(rGamma, 23), { ...ST_DIM, headSize: 0.10 });

// 4. Angolo Gamma (semiangolo del cono primitivo della ruota)
const rCapG = 0.76;
const midCapG = (-90 + angL) / 2;
arcArrow(0, 0, rCapG, midCapG, -90, { ...ST_DIM, headSize: 0.10 });
arcArrow(0, 0, rCapG, midCapG, angL, { ...ST_DIM, headSize: 0.10 });
line([-0.74, -1.03], polar(rCapG, -128), ST_DIM);

// 5. Gioco uniforme (frecce opposte al bordo interno del dente + richiamo nell'area libera)
const clPtBase = conePt(-gamma, sIn, aAt(sIn), 1);
const clPtTop = conePt(-gamma, sIn, dAt(sIn), 1);
const nMesh = [Math.sin(rad(gamma)), Math.cos(rad(gamma))];
arrow(vadd(clPtTop, vmul(nMesh, 0.28)), clPtTop, { ...ST_DIM, headSize: 0.085 });
arrow(vsub(clPtBase, vmul(nMesh, 0.28)), clPtBase, { ...ST_DIM, headSize: 0.085 });
polyline([[1.48, -0.40], [1.68, -0.40], vadd(clPtTop, vmul(nMesh, 0.12))], ST_DIM);

// 6. Quota Diametro primitivo DG
const yDimDG = -3.48;
line([PL[0], yP - 0.10], [PL[0], yDimDG - 0.18], ST_DIM);
line([PR[0], yP - 0.10], [PR[0], yDimDG - 0.18], ST_DIM);
line([PL[0], yDimDG], [PR[0], yDimDG], ST_DIM);
arrow([-1.35, yDimDG], [PL[0], yDimDG], { ...ST_DIM, headSize: 0.12 });
arrow([1.35, yDimDG], [PR[0], yDimDG], { ...ST_DIM, headSize: 0.12 });

// 7. Arco Cono complementare (centrato in CG) + richiamo a sinistra
const rCompArc = 1.15;
arcArrow(CG[0], CG[1], rCompArc, 90, 90 + gamma, { ...ST_DIM, headSize: 0.11 });
arcArrow(CG[0], CG[1], rCompArc, 90, 90 - gamma, { ...ST_DIM, headSize: 0.11 });
arrow([-1.28, -4.74], polar(rCompArc, 90 + gamma, CG), { ...ST_DIM, headSize: 0.10 });

// 8. Freccia raggio del cono complementare rv
const angRbArrow = 33;
const pRbArc = polar(rb, angRbArrow, CG);
arrow(CG, pRbArc, { ...ST_DIM, headSize: 0.13 });

// --- Livello 7: Etichette (con maschere bianche dove necessario) ---
label("#align(center)[Semiangolo del \\ cono primitivo]", [0.88, 1.76], {
  anchor: "center", size: 7.5, color: "#0f172a"
});
const pGammaLbl = polar(rGamma, gamma / 2);
whiteMask(pGammaLbl[0], pGammaLbl[1], 0.28, 0.26);
label("$gamma$", pGammaLbl, { anchor: "center", size: 9.0, color: "#0f172a" });

label("#align(center)[Lunghezza della \\ generatrice del cono $A_0$]", vadd(mid(dimAo_L, dimAo_R, 0.5), vmul(nAo, 0.35)), {
  anchor: "center", angle: gamma, size: 7.5, color: "#0f172a"
});
label("$b$", vadd(mid(dimF_L, dimF_R, 0.5), vmul(nAo, 0.17)), {
  anchor: "center", size: 8.2, color: "#0f172a"
});
label("#align(center)[Larghezza \\ di dentatura]", [-3.82, -1.14], {
  anchor: "center", size: 7.4, color: "#0f172a"
});

const pCapGLbl = polar(rCapG, midCapG);
whiteMask(pCapGLbl[0], pCapGLbl[1], 0.28, 0.26);
label("$Gamma$", pCapGLbl, { anchor: "center", size: 9.0, color: "#0f172a" });
label("#align(center)[Semiangolo del \\ cono primitivo]", [-0.88, -1.24], {
  anchor: "center", size: 6.7, color: "#0f172a"
});

label("#align(center)[Gioco \\ uniforme]", [1.08, -0.38], {
  anchor: "center", size: 7.3, color: "#0f172a"
});

label("$D_G / 2$", [1.28, -1.88], { anchor: "center", size: 9.5, color: "#c81e1e" });
label("$r_v$", [2.02, -3.16], { anchor: "center", size: 10.5, color: "#c81e1e" });

whiteMask(0, yDimDG, 2.24, 0.30);
label("Diametro primitivo $D_G$", [0, yDimDG], { anchor: "center", size: 7.4, color: "#0f172a" });

label("#align(center)[Cono \\ complementare]", [-2.02, -4.74], {
  anchor: "center", size: 7.4, color: "#0f172a"
});

label("#align(center)[Raggio del cono \\ complementare $r_v$]", [3.10, -4.52], {
  anchor: "center", size: 7.5, color: "#0f172a"
});

label("#align(center)[Ruote cilindriche \\ equivalenti]", [4.58, -0.58], {
  anchor: "center", size: 6.9, color: "#475569"
});
```)
