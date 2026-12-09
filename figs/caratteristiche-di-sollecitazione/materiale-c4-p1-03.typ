// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_FORCE = "#8c3824";
const C_AXIS = "#666666";
const C_FILL = "#e6e6e6";

const W_BODY = 1.0;
const W_VEC = 0.9;
const W_THIN = 0.5;
const HEAD_SIZE = 0.14;
const HEAD_ANGLE = 24;
const LABEL_SIZE = 9;

// Geometria del concio (cm)
const W = 4.2;
const H = 1.44;
const xL = -W / 2;
const xR = W / 2;
const yB = -H / 2;
const yT = H / 2;

// Carico distribuito q
const hQ = 0.56;
const nQ = 10;

// Posizioni delle caratteristiche di sollecitazione
const gap = 0.16;
const xFL = xL - gap;
const xFR = xR + gap;
const lenN = 1.55;
const lenT = 1.48;
const rM = 0.45;
const cxML = xFL - 0.60;
const cxMR = xFR + 0.60;

// --- Livello 1: Corpo del concio ---
rect(xL, yB, W, H, { fill: C_FILL, stroke: C_BLACK, width: W_BODY });

// --- Livello 2: Asse longitudinale ---
line(xL, 0, xR, 0, { stroke: C_AXIS, width: W_THIN, dash: "dash-dotted" });

// --- Livello 3: Segni facce "-" e "+" ---
label("$-$", [xL + 0.26, yT - 0.24], { anchor: "center", size: LABEL_SIZE, color: C_BLACK });
label("$+$", [xR - 0.26, yT - 0.24], { anchor: "center", size: LABEL_SIZE, color: C_BLACK });

// --- Livello 4: Carico distribuito q verso l'alto ---
line(xL, yT, xL, yT + hQ, { stroke: C_FORCE, width: W_THIN });
line(xR, yT, xR, yT + hQ, { stroke: C_FORCE, width: W_THIN });
line(xL, yT + hQ, xR, yT + hQ, { stroke: C_FORCE, width: W_THIN });
for (let i = 1; i <= nQ; i++) {
  const xi = lerp(xL, xR, i / (nQ + 1));
  arrow([xi, yT], [xi, yT + hQ], {
    stroke: C_FORCE,
    width: W_THIN,
    headSize: HEAD_SIZE,
    headAngle: HEAD_ANGLE
  });
}

// --- Livello 5: Quota lunghezza dx ---
const yDim = yB - 0.88;
arrow([xL, yDim], [xR, yDim], {
  head: "both",
  stroke: C_BLACK,
  width: W_THIN,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});

// --- Livello 5: Caratteristiche di sollecitazione (faccia sinistra "-") ---
arrow([xFL, 0], [xFL - lenN, 0], {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});
arrow([xFL, 0], [xFL, lenT], {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});
arcArrow(cxML, 0, rM, 305, 55, {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});

// --- Livello 5: Caratteristiche di sollecitazione (faccia destra "+") ---
arrow([xFR, 0], [xFR + lenN, 0], {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});
arrow([xFR, 0], [xFR, -lenT], {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});
arcArrow(cxMR, 0, rM, -125, 125, {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});

// --- Livello 6: Etichette ---
label("$q$", [0, yT + hQ], { anchor: "above", dy: 0.15, size: LABEL_SIZE, color: C_FORCE });
label("$dif x$", [0, yDim], { anchor: "above", dy: 0.14, size: LABEL_SIZE, color: C_BLACK });

label("$N$", [xFL - lenN + 0.10, 0], { anchor: "below", dy: -0.18, size: LABEL_SIZE, color: C_FORCE });
label("$T$", [xFL, lenT - 0.06], { anchor: "left", dx: -0.18, size: LABEL_SIZE, color: C_FORCE });
label("$M_f$", [cxML - 0.22, rM], { anchor: "above-left", dx: -0.06, dy: 0.12, size: LABEL_SIZE, color: C_FORCE });

label("$N$", [xFR + lenN - 0.10, 0], { anchor: "below", dy: -0.18, size: LABEL_SIZE, color: C_FORCE });
label("$T + dif T$", [xFR, -lenT + 0.30], { anchor: "right", dx: 0.18, size: LABEL_SIZE, color: C_FORCE });
label("$M_f + dif M_f$", [cxMR + 0.06, rM], { anchor: "above-right", dx: 0.04, dy: 0.14, size: LABEL_SIZE, color: C_FORCE });
```)
