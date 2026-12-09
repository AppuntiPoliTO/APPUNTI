// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_FIELD = "#5b3a8c";
const C_EMF = "#8c3824";
const C_VEL = "#2e6b3e";
const C_CONSTR = "#666666";

const HEAD = { headSize: 0.12, headAngle: 22 };
const ST_COND = { stroke: C_BLACK, width: 1.0, join: "round", cap: "round" };
const ST_FIELD = { stroke: C_FIELD, width: 0.9, ...HEAD };
const ST_EMF = { stroke: C_EMF, width: 0.9, ...HEAD };
const ST_VEL = { stroke: C_VEL, width: 0.9, ...HEAD };
const ST_AXIS = { stroke: C_BLACK, width: 0.5, dash: "dash-dotted" };
const ST_DASH = { stroke: C_CONSTR, width: 0.5, dash: "dashed" };
const ST_THIN = { stroke: C_BLACK, width: 0.5 };

// --- Geometria vista sinistra (3D) ---
const alpha = 32;
const uL = [Math.cos(rad(alpha)), Math.sin(rad(alpha))];
const Lproj = 1.60;
const H = 2.20;
const xF = 1.65;
const yFmid = 1.40;
const gapH = 0.24;
const Llead = 0.68;

const pTopF = [xF, yFmid + H / 2];
const pBotF = [xF, yFmid - H / 2];
const pTopR = vadd(pTopF, vmul(uL, Lproj));
const pBotR = vadd(pBotF, vmul(uL, Lproj));
const pGapTop = [xF, yFmid + gapH];
const pGapBot = [xF, yFmid - gapH];
const pTermTop = vsub(pGapTop, vmul(uL, Llead));
const pTermBot = vsub(pGapBot, vmul(uL, Llead));
const pLoopC = mid(pTopF, pBotR);

const nB = 7;
const yB0 = 0.90;
const yBstep = 0.27;
const yBmid = yB0 + ((nB - 1) / 2) * yBstep;

// --- Geometria vista destra (sezione trasversale) ---
const beta = 33;
const C = [8.45, yBmid];
const Rloop = 1.15;
const rCond = 0.13;
const pA = polar(Rloop, 90 + beta, C);
const pBcond = polar(Rloop, -90 + beta, C);
const pVend = polar(0.72, 180 + beta, pA);
const pVext = polar(0.78, beta, pA);
const pBref = [pA[0] + 0.85, pA[1]];

// --- Livello 1: linee di campo magnetico B ---
for (let i = 0; i < nB; i++) {
  const y = yB0 + i * yBstep;
  arrow(0.45, y, 2.65, y, ST_FIELD);
  arrow(5.45, y, 7.20, y, ST_FIELD);
}

// --- Livello 2: linee di costruzione e piano spira ---
line(pA, pBcond, ST_DASH);
line(pA, pVext, ST_DASH);
line(C, [C[0], C[1] + 0.78], ST_THIN);

// --- Livello 3: spira 3D e morsetti ---
polyline([pTermTop, pGapTop, pTopF, pTopR, pBotR, pBotF, pGapBot, pTermBot], ST_COND);
circle(pTermTop, 0.055, { fill: "white", stroke: C_BLACK, width: 0.9 });
circle(pTermBot, 0.055, { fill: "white", stroke: C_BLACK, width: 0.9 });

// --- Livello 3: sezione conduttori e asse (vista destra) ---
circle(C, rCond, { fill: "white", stroke: C_BLACK, width: 0.8 });
line(C[0] - 0.075, C[1], C[0] + 0.075, C[1], ST_THIN);
line(C[0], C[1] - 0.075, C[0], C[1] + 0.075, ST_THIN);

circle(pA, rCond, { fill: "white", stroke: C_BLACK, width: 0.9 });
circle(pA, 0.055, { fill: C_BLACK, stroke: null });

circle(pBcond, rCond, { fill: "white", stroke: C_BLACK, width: 0.9 });
const dCross1 = polar(rCond * 0.92, 90 + beta, [0, 0]);
const dCross2 = polar(rCond * 0.92, beta, [0, 0]);
line(vsub(pBcond, dCross1), vadd(pBcond, dCross1), ST_THIN);
line(vsub(pBcond, dCross2), vadd(pBcond, dCross2), ST_THIN);

// --- Livello 4: asse di rotazione (vista sinistra) ---
const pAxis1 = vsub(pLoopC, vmul(uL, 1.45));
const pAxis2 = vadd(pLoopC, vmul(uL, 1.98));
line(pAxis1, pAxis2, ST_AXIS);

// --- Livello 5: vettori, archi e quote ---
arrow([pTermBot[0] - 0.16, pTermBot[1]], [pTermTop[0] - 0.16, pTermTop[1]], ST_EMF);

const pOmegaC = vadd(pLoopC, vmul(uL, 1.66));
arcArrow(pOmegaC[0], pOmegaC[1], 0.30, -50, 125, { stroke: C_BLACK, width: 0.9, ...HEAD });

dimension(pBotR, pTopR, "$d$", {
  offset: -0.26,
  extension: 0.10,
  gap: 0.06,
  width: 0.5,
  stroke: C_BLACK,
  ...HEAD,
  labelOpts: { size: 9, anchor: "right", dx: 0.10, dy: -0.22 }
});

dimension(pBotF, pBotR, "$l$", {
  offset: -0.56,
  extension: 0.10,
  gap: 0.06,
  width: 0.5,
  stroke: C_BLACK,
  ...HEAD,
  labelOpts: { size: 9 }
});

arrow(pA, pBref, { stroke: C_BLACK, width: 0.9, ...HEAD });
arrow(pA, pVend, ST_VEL);

arc(C[0], C[1], 0.42, 90, 90 + beta, ST_THIN);
arc(pA[0], pA[1], 0.44, 0, beta, ST_THIN);
arcArrow(pA[0], pA[1], 0.32, 180 + beta, 357, { stroke: C_BLACK, width: 0.65, ...HEAD });

// --- Livello 6: etichette ---
label("$B$", [0.30, yBmid], { anchor: "left", size: 9, color: C_FIELD });
label("$B$", [5.30, yBmid], { anchor: "left", size: 9, color: C_FIELD });

label("$E$", [pTermBot[0] - 0.26, pTermBot[1] - 0.08], { anchor: "left", size: 9, color: C_EMF });
label("$+$", perp(pTopF, pTopR, 0.17, 0.08), { anchor: "center", size: 9, color: C_EMF });
label("$-$", perp(pTopF, pTopR, 0.17, 0.88), { anchor: "center", size: 9, color: C_EMF });
label("$E'$", perp(pTopF, pTopR, 0.26, 0.48), { anchor: "center", size: 9, color: C_EMF });

label("$-$", perp(pBotF, pBotR, -0.17, 0.10), { anchor: "center", size: 9, color: C_EMF });
label("$+$", perp(pBotF, pBotR, -0.17, 0.90), { anchor: "center", size: 9, color: C_EMF });
label("$E''$", perp(pBotF, pBotR, -0.25, 0.48), { anchor: "center", size: 9, color: C_EMF });

label("$Omega$", [pOmegaC[0] + 0.38, pOmegaC[1] - 0.04], { anchor: "right", size: 9, color: C_BLACK });

label("$v$", perp(pA, pVend, -0.22, 0.48), { anchor: "center", size: 9, color: C_VEL });
label("$beta$", polar(0.60, beta / 2, pA), { anchor: "center", size: 9, color: C_BLACK });
label("$beta$", polar(0.58, 90 + beta / 2, C), { anchor: "center", size: 9, color: C_BLACK });
label("$beta = Omega dot t$", [pBcond[0] - 0.24, pBcond[1] - 0.04], { anchor: "left", size: 9, color: C_BLACK });
```)
