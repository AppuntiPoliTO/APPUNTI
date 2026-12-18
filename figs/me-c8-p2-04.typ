// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Famiglia di caratteristiche C_m(Omega): sinistra al variare di R'_r, destra al variare di V_s
const C_AXIS = "#000000";
const C_BLUE = "#1f4e8c";
const C_GREEN = "#2e6b3e";
const C_RED = "#8c3824";
const C_DASH = "#666666";

const W = 4.65;
const H = 3.15;
const xSync = 3.95;
const yPeak = 2.35;

// Formula di Kloss normalizzata: C(x) = yMax * 2 / (s/sk + sk/s)
function kloss(x, sk, yMax) {
  const s = 1 - x / xSync;
  if (s <= 1e-4) return 0;
  return yMax * (2 / (s / sk + sk / s));
}

// ======================================================
// PANNELLO SINISTRO: variazione di R'_r (V_s costante)
// ======================================================
{
  const x0 = 0.0;
  label("Variazione di $R'_r$ ($V_s = \"cost.\"$)", [x0 + W / 2, H + 0.45], { anchor: "center", size: 9, color: C_AXIS });
  arrow([x0 - 0.20, 0], [x0 + W + 0.15, 0], { stroke: C_AXIS, width: 0.65, headSize: 0.13 });
  arrow([x0, -0.22], [x0, H + 0.12], { stroke: C_AXIS, width: 0.65, headSize: 0.13 });

  // Linea orizzontale C_max = costante
  line([x0, yPeak], [x0 + xSync, yPeak], { stroke: C_DASH, width: 0.55, dash: "dashed" });

  const sks = [
    [0.18, C_BLUE, "$R'_(r 1)$"],
    [0.42, C_GREEN, "$R'_(r 2)$"],
    [0.82, C_RED, "$R'_(r 3)$"]
  ];
  for (const [sk, col] of sks) {
    plot(x => kloss(x - x0, sk, yPeak), x0, x0 + xSync, { samples: 160, stroke: col, width: 1.05 });
    const xm = x0 + xSync * (1 - sk);
    circle(xm, yPeak, 0.055, { fill: "white", stroke: col, width: 0.9 });
  }

  // Freccia aumento R'_r
  arrow([x0 + 3.25, yPeak + 0.34], [x0 + 0.85, yPeak + 0.34], { stroke: C_RED, width: 0.75, headSize: 0.12 });
  label("$R'_r$ crescente ($R'_(r 1) < R'_(r 2) < R'_(r 3)$)", [x0 + 2.15, yPeak + 0.58], { anchor: "center", size: 7.6, color: C_RED });

  // Etichette curve
  label("$R'_(r 1)$", [x0 + 3.58, 1.48], { anchor: "right", dx: 0.08, size: 8, color: C_BLUE });
  label("$R'_(r 2)$", [x0 + 2.32, 1.98], { anchor: "center", size: 8, color: C_GREEN });
  label("$R'_(r 3)$", [x0 + 0.65, 1.50], { anchor: "center", size: 8, color: C_RED });

  label("$C_m$", [x0 - 0.12, H + 0.04], { anchor: "left", size: 9, color: C_AXIS });
  label('$C_"max"$', [x0 - 0.10, yPeak], { anchor: "left", size: 8.5, color: C_AXIS });
  label("$Omega$", [x0 + W + 0.12, -0.18], { anchor: "center", size: 9, color: C_AXIS });
  label("$0$", [x0 - 0.10, -0.18], { anchor: "center", size: 8, color: C_AXIS });
  label("$Omega_s$", [x0 + xSync, -0.22], { anchor: "center", size: 8.5, color: C_AXIS });
}

// ======================================================
// PANNELLO DESTRO: variazione di V_s (R'_r costante)
// ======================================================
{
  const x0 = 6.25;
  const skFix = 0.22;
  const xm = x0 + xSync * (1 - skFix);

  label("Variazione di $V_s$ ($R'_r = \"cost.\"$)", [x0 + W / 2, H + 0.45], { anchor: "center", size: 9, color: C_AXIS });
  arrow([x0 - 0.20, 0], [x0 + W + 0.15, 0], { stroke: C_AXIS, width: 0.65, headSize: 0.13 });
  arrow([x0, -0.22], [x0, H + 0.12], { stroke: C_AXIS, width: 0.65, headSize: 0.13 });

  // Linea verticale s_Cmax = costante
  line([xm, 0], [xm, yPeak + 0.35], { stroke: C_DASH, width: 0.55, dash: "dashed" });

  const vsList = [
    [1.00, C_BLUE, "$V_(s 1)$"],
    [0.80, C_GREEN, "$V_(s 2)$"],
    [0.60, C_RED, "$V_(s 3)$"]
  ];
  for (const [kv, col] of vsList) {
    const pk = yPeak * kv * kv;
    plot(x => kloss(x - x0, skFix, pk), x0, x0 + xSync, { samples: 160, stroke: col, width: 1.05 });
    circle(xm, pk, 0.055, { fill: "white", stroke: col, width: 0.9 });
  }

  // Etichette curve
  label("$V_(s 1)$", [x0 + 2.35, 2.38], { anchor: "center", size: 8, color: C_BLUE });
  label("$V_(s 2)$", [x0 + 2.25, 1.56], { anchor: "center", size: 8, color: C_GREEN });
  label("$V_(s 3)$", [x0 + 2.15, 0.96], { anchor: "center", size: 8, color: C_RED });
  label("$C_m prop V_s^2$", [x0 + 1.05, 2.55], { anchor: "center", size: 8, color: C_BLUE });
  label('$s_(C_"max") = "cost."$', [xm, yPeak + 0.50], { anchor: "center", size: 7.8, color: C_DASH });

  label("$C_m$", [x0 - 0.12, H + 0.04], { anchor: "left", size: 9, color: C_AXIS });
  label("$Omega$", [x0 + W + 0.12, -0.18], { anchor: "center", size: 9, color: C_AXIS });
  label("$0$", [x0 - 0.10, -0.18], { anchor: "center", size: 8, color: C_AXIS });
  label("$Omega_s$", [x0 + xSync, -0.22], { anchor: "center", size: 8.5, color: C_AXIS });
}
```)
