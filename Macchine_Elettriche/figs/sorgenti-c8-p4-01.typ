// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const xBase = 2.85;
const yBase = 1.45;
const yMax = 2.75;
const x1 = xBase * (yMax / yBase);
const y1 = yBase * (xBase / x1);
const xAxisEnd = 8.55;
const yAxisEnd = 3.65;
const yTop = 3.16;
const xArrowLeft = -0.45;
const HEAD = 0.12;

const COL_RED = "#c0392b";
const COL_BLUE = "#1f4e8c";
const COL_GREEN = "#2e6b3e";
const COL_DASH = "#444444";

const ST_DASH = { stroke: COL_DASH, width: 0.5, dash: "dashed" };
const ST_AXIS = { stroke: "black", width: 1.0, headSize: HEAD };

// --- Helper curva asincrona (formula di Kloss) ---
function drawKloss(xs, dw, cPeak, color) {
  plot(
    x => {
      const s = (xs - x) / dw;
      return s > 0 ? cPeak * 2 / (s + 1 / s) : 0;
    },
    0,
    xs,
    { samples: 140, stroke: color, width: 0.9 }
  );
}

// --- Livello 1: Linee di costruzione tratteggiate ---
line(xArrowLeft - 0.05, yBase, 0, yBase, ST_DASH);
line(xArrowLeft - 0.05, yMax, 0, yMax, ST_DASH);

line(xBase, 0.05, xBase, 3.50, ST_DASH);
line(x1, 0.05, x1, y1 + 0.36, ST_DASH);

line(0, -0.35, 0, -1.88, ST_DASH);
line(xBase, -0.86, xBase, -1.88, ST_DASH);
line(x1, -0.86, x1, -1.88, ST_DASH);

// --- Livello 2: Famiglia di curve caratteristiche ---
const dw = 0.30;
const curvesConstTorque = [
  [0.65, "#d97706"],
  [1.20, "#2e6b3e"],
  [1.75, "#7c2d12"],
  [2.30, "#1f4e8c"],
  [xBase, "#c0392b"]
];
for (const [xs, col] of curvesConstTorque) {
  drawKloss(xs, dw, yMax, col);
}

const curvesFieldWeak = [
  [3.48, "#5b3a8c"],
  [4.12, "#555555"],
  [4.76, "#0891b2"]
];
for (const [xs, col] of curvesFieldWeak) {
  const cPeak = yMax * (xBase / xs) ** 2;
  drawKloss(xs, dw, cPeak, col);
}

// --- Livello 3: Limiti C_max (rosso tratteggiato) e C_base (nero) ---
line(0, yMax, xBase, yMax, { stroke: COL_RED, width: 1.0, dash: "dashed" });
plot(x => yMax * (xBase / x) ** 2, xBase, 7.80, {
  samples: 120,
  stroke: COL_RED,
  width: 1.0,
  dash: "dashed"
});

line(0, yBase, xBase, yBase, { stroke: "black", width: 1.15 });
plot(x => yBase * (xBase / x), xBase, 5.85, {
  samples: 100,
  stroke: "black",
  width: 1.15
});

// --- Livello 4: Assi principali e indicatori sugli assi ---
arrow(-0.28, 0, xAxisEnd, 0, ST_AXIS);
arrow(0, -0.22, 0, yAxisEnd, ST_AXIS);

arrow(xBase, -0.28, xBase, -0.02, { stroke: "black", width: 0.65, headSize: HEAD });
arrow(x1, -0.28, x1, -0.02, { stroke: "black", width: 0.65, headSize: HEAD });

circle(xBase, yBase, 0.06, { fill: "white", stroke: "black", width: 0.9 });
circle(x1, y1, 0.06, { fill: "white", stroke: "black", width: 0.9 });

// --- Livello 5: Frecce di livello, campi di regolazione e richiami ---
arrow(xArrowLeft, 0.02, xArrowLeft, yBase - 0.02, {
  stroke: "black",
  width: 0.75,
  head: "both",
  headSize: HEAD
});
arrow(xArrowLeft, yBase + 0.02, xArrowLeft, yMax - 0.02, {
  stroke: COL_BLUE,
  width: 0.75,
  head: "both",
  headSize: HEAD
});

arrow(0.03, yTop, xBase - 0.03, yTop, {
  stroke: COL_RED,
  width: 0.75,
  head: "both",
  headSize: HEAD
});
arrow(xBase + 1.50, yTop, xBase + 0.03, yTop, {
  stroke: COL_BLUE,
  width: 0.75,
  headSize: HEAD
});

arrow(4.75, 2.55, 3.60, 1.78, { stroke: COL_RED, width: 0.7, headSize: HEAD });
arrow(5.85, 1.62, 4.75, 0.90, { stroke: "black", width: 0.7, headSize: HEAD });

arrow(0.04, -1.72, xBase - 0.04, -1.72, {
  stroke: COL_BLUE,
  width: 0.75,
  head: "both",
  headSize: HEAD
});
arrow(xBase + 0.04, -1.72, x1 - 0.04, -1.72, {
  stroke: COL_RED,
  width: 0.75,
  head: "both",
  headSize: HEAD
});
arrow(xAxisEnd, -1.72, x1 + 0.04, -1.72, {
  stroke: COL_GREEN,
  width: 0.75,
  headSize: HEAD
});

// --- Livello 6: Etichette ---
label("$C_m$", -0.14, 3.55, { anchor: "left", size: 9 });
label("$Omega$", xAxisEnd + 0.08, 0, { anchor: "right", size: 9 });
label("$0$", -0.10, 0.10, { anchor: "above-left", size: 8.5 });

label('$C_("base")$', xArrowLeft - 0.12, yBase / 2, { anchor: "left", size: 9 });
label("Sovraccarico", xArrowLeft - 0.12, (yBase + yMax) / 2, {
  anchor: "left",
  size: 9,
  color: COL_BLUE
});

label('$V_(s,"fase") < V_("base")$', xBase / 2, yTop + 0.14, {
  anchor: "above",
  size: 9,
  color: COL_RED
});
label('$V_(s,"fase") = V_("base")$', xBase + 0.88, yTop + 0.14, {
  anchor: "above",
  size: 9,
  color: COL_BLUE
});

label('$C_("max") prop 1 / omega^2$', 4.85, 2.58, {
  anchor: "right",
  size: 9,
  color: COL_RED
});
label('$C_("base") dot omega_("base") / omega$', 5.94, 1.66, {
  anchor: "right",
  size: 9
});

label('$omega_("base") / p$', xBase, -0.34, { anchor: "below", size: 9 });
label('$omega_1 / p$', x1, -0.34, { anchor: "below", size: 9 });

label("Regolazione a", xBase / 2, -1.12, { anchor: "center", size: 7.5, color: COL_BLUE });
label("coppia costante", xBase / 2, -1.42, { anchor: "center", size: 7.5, color: COL_BLUE });

label("Regolazione a", (xBase + x1) / 2, -1.12, { anchor: "center", size: 7.5, color: COL_RED });
label("potenza costante", (xBase + x1) / 2, -1.42, { anchor: "center", size: 7.5, color: COL_RED });

label("Regolazione a", (x1 + xAxisEnd) / 2, -1.12, { anchor: "center", size: 7.5, color: COL_GREEN });
label("potenza decrescente", (x1 + xAxisEnd) / 2, -1.42, { anchor: "center", size: 7.5, color: COL_GREEN });
```)
