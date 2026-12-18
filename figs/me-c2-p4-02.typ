// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1cm, ```js
// Caratteristica di smagnetizzazione nel II quadrante B_m(H_m) e ciclo irreversibile a -> b -> a'
const C_AXIS = "#000000";
const C_CURVE = "#1f4e8c";
const C_LOAD = "#2e6b3e";
const C_SHIFT = "#8c3824";
const C_DASH = "#666666";
const C_REC = "#5b3a8c";

const xMin = -6.6;
const xMax = 0.75;
const yMin = -0.55;
const yMax = 4.65;

// Curva di smagnetizzazione nel II quadrante: plateau lineare fino al ginocchio Hk, poi discesa verso -Hc
const Br = 3.70;
const Hc = 5.45;
const slope = 0.28; // permeabilita incrementale mu_m ~ mu_0
const Hk = -3.75;   // ginocchio

function Bm(H) {
  // H in [-Hc, 0]: tratto lineare Br + slope*H smussato oltre il ginocchio fino a Bm(-Hc)=0
  const lin = Br + slope * H;
  if (H >= Hk + 0.55) return lin;
  // Drop morbido oltre il ginocchio
  const t = Math.max(0, (Hk + 0.55 - H) / (Hk + 0.55 + Hc));
  const Bknee = Br + slope * (Hk + 0.55);
  return Math.max(0, lin - (Br - slope * Hc) * Math.pow(t, 2.55));
}

// Retta di carico a vuoto (NI = 0): B = -m * H
const mLoad = 1.15;
function findInter(fnLine) {
  let lo = -Hc, hi = 0;
  for (let i = 0; i < 50; i++) {
    const mid = 0.5 * (lo + hi);
    if (Bm(mid) - fnLine(mid) > 0) hi = mid;
    else lo = mid;
  }
  const h = 0.5 * (lo + hi);
  return [h, Bm(h)];
}

// Punto a (a vuoto, sul plateau reversibile)
const ptA = findInter(H => -mLoad * H);

// Retta traslata con corrente smagnetizzante NI < 0: B = -mLoad * (H - Hshift), con Hshift < 0
const Hshift = -2.45;
const ptB = findInter(H => -mLoad * (H - Hshift));

// Retta di ritorno (recoil line) da ptB con pendenza = slope: B_rec(H) = ptB[1] + slope * (H - ptB[0])
const BrPrime = ptB[1] - slope * ptB[0];
// Intersezione retta di ritorno con retta di carico a vuoto (-mLoad * H = BrPrime + slope * H)
const hAp = -BrPrime / (mLoad + slope);
const ptAp = [hAp, -mLoad * hAp];

// --- Livello 1: assi ---
arrow([xMin, 0], [xMax, 0], { stroke: C_AXIS, width: 0.7, headSize: 0.14 });
arrow([0, yMin], [0, yMax], { stroke: C_AXIS, width: 0.7, headSize: 0.14 });

// --- Livello 2: rette di carico ---
// A vuoto (NI = 0)
const hTopA = -4.20 / mLoad;
line([0, 0], [hTopA, 4.20], { stroke: C_LOAD, width: 0.9 });

// Traslata (NI < 0, sovraccarico)
const hTopB = Hshift - 3.65 / mLoad;
line([Hshift, 0], [Math.max(xMin + 0.25, hTopB), -mLoad * (Math.max(xMin + 0.25, hTopB) - Hshift)], {
  stroke: C_SHIFT,
  width: 0.9,
  dash: "dashed"
});

// Proiezioni ginocchio e Br'
const ptKnee = [Hk, Bm(Hk)];
line([Hk, 0], ptKnee, { stroke: C_DASH, width: 0.5, dash: "dashed" });

// --- Livello 3: curva di smagnetizzazione ---
plot(Bm, -Hc, 0, { samples: 200, stroke: C_CURVE, width: 1.25 });

// Retta di ritorno (recoil line) da ptB fino all'asse B (0, BrPrime)
line(ptB, [0, BrPrime], { stroke: C_REC, width: 1.05, dash: "dash-dotted" });

// Frecce del percorso a -> b -> a'
arrow(mid(ptA, ptKnee, 0.35), mid(ptA, ptKnee, 0.72), { stroke: C_SHIFT, width: 0.85, headSize: 0.12 });
arrow(mid(ptB, ptAp, 0.35), mid(ptB, ptAp, 0.72), { stroke: C_REC, width: 0.85, headSize: 0.12 });

// --- Livello 4: punti notevoli ---
circle(0, Br, 0.06, { fill: C_CURVE, stroke: null });
circle(0, BrPrime, 0.06, { fill: C_REC, stroke: null });
circle(-Hc, 0, 0.06, { fill: C_CURVE, stroke: null });
circle(Hshift, 0, 0.055, { fill: C_SHIFT, stroke: null });
circle(ptKnee, 0.055, { fill: "white", stroke: C_DASH, width: 0.85 });

circle(ptA, 0.075, { fill: "white", stroke: C_LOAD, width: 1.0 });
circle(ptB, 0.075, { fill: "white", stroke: C_SHIFT, width: 1.0 });
circle(ptAp, 0.075, { fill: "white", stroke: C_REC, width: 1.0 });

// --- Livello 5: etichette ---
label("$H_m$", [xMax, 0], { anchor: "right", dx: 0.10, size: 9, color: C_AXIS });
label("$B_m$", [0, yMax - 0.05], { anchor: "right", dx: 0.14, size: 9, color: C_AXIS });
label("$0$", [0.16, -0.18], { anchor: "center", size: 8.5, color: C_AXIS });

label("$B_r$", [0, Br], { anchor: "right", dx: 0.14, size: 9, color: C_CURVE });
label("$B'_r$", [0, BrPrime], { anchor: "right", dx: 0.14, size: 9, color: C_REC });
label("$-H_c$", [-Hc, 0], { anchor: "below", dy: -0.14, size: 9, color: C_CURVE });
label("$(N I) / l_m$", [Hshift, 0], { anchor: "below", dy: -0.14, size: 8.5, color: C_SHIFT });

label("$a$", ptA, { anchor: "above", dx: 0.04, dy: 0.14, size: 9, color: C_LOAD });
label("$b$", ptB, { anchor: "above-left", dx: -0.12, dy: 0.06, size: 9, color: C_SHIFT });
label("$a'$", ptAp, { anchor: "below-right", dx: 0.16, dy: -0.10, size: 9, color: C_REC });

label("Plateau (reversibile)", [-1.45, 3.92], { anchor: "center", size: 8, color: C_CURVE });
label("Ginocchio", [Hk - 0.10, ptKnee[1] + 0.44], { anchor: "center", size: 8, color: C_DASH });

label("Retta di carico ($N I = 0$)", [-3.65, 4.30], { anchor: "right", dx: 0.10, size: 8, color: C_LOAD });
label("Sovraccarico ($N I < 0$)", [-4.65, 3.92], { anchor: "left", dx: -0.06, size: 8, color: C_SHIFT });
label("Retta di ritorno", [-2.80, 1.95], { anchor: "center", size: 8, color: C_REC });
```)
