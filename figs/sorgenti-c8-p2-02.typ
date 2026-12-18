// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const xMin = -2.3;
const xMax = 7.4;
const yMin = -2.15;
const yMax = 2.75;
const xSync = 3.4;

const Req = 0.08;
const Xtot = 0.40;
const Rr = 0.14;
const sk = Rr / Math.hypot(Req, Xtot);
const xM = xSync * (1 - sk);
const yPeak = 1.45;
const fPeak = (Rr / sk) / ((Req + Rr / sk) ** 2 + Xtot ** 2);

function torque(x) {
  const s = 1 - x / xSync;
  if (Math.abs(s) < 1e-6) return 0;
  const r = Rr / s;
  return (yPeak * (r / ((Req + r) ** 2 + Xtot ** 2))) / fPeak;
}

const yAvv = torque(0);
const colBlack = "#000000";
const colCurve = "#2e6b3e";
const colDash = "#666666";
const colRed = "#8c3824";
const colBlue = "#1f4e8c";

// Linee di costruzione
line(0, yPeak, xM, yPeak, { stroke: colDash, width: 0.5, dash: "dashed" });
line(xM, 0, xM, yPeak, { stroke: colDash, width: 0.5, dash: "dashed" });
line(xSync, yMin - 0.55, xSync, yMax, { stroke: colDash, width: 0.5, dash: "dashed" });

// Assi principali
arrow([xMin, 0], [xMax, 0], { stroke: colBlack, width: 0.65, headSize: 0.14 });
arrow([0, yMin], [0, yMax], { stroke: colBlack, width: 0.65, headSize: 0.14 });

// Secondo asse orizzontale: scorrimento s (invertito rispetto a Omega)
const yS = -2.62;
arrow([xMax - 0.15, yS], [xMin + 0.10, yS], { stroke: colBlue, width: 0.6, headSize: 0.13 });
line([0, yS - 0.08], [0, yS + 0.08], { stroke: colBlue, width: 0.65 });
line([xM, yS - 0.08], [xM, yS + 0.08], { stroke: colBlue, width: 0.65 });
line([xSync, yS - 0.08], [xSync, yS + 0.08], { stroke: colBlue, width: 0.65 });
label("$s$", xMin + 0.02, yS, { anchor: "left", dx: -0.10, size: 9, color: colBlue });
label("$s = 1$", 0, yS, { anchor: "below", dy: -0.12, size: 8.5, color: colBlue });
label('$s_(C_"max")$', xM, yS, { anchor: "below", dy: -0.12, size: 8.5, color: colBlue });
label("$s = 0$", xSync, yS, { anchor: "below", dy: -0.12, size: 8.5, color: colBlue });
label("$s > 1$", -1.35, yS, { anchor: "below", dy: -0.12, size: 8, color: colBlue });
label("$s < 0$", 5.45, yS, { anchor: "below", dy: -0.12, size: 8, color: colBlue });

// Curva caratteristica
plot(torque, -1.95, 7.15, {
  samples: 240,
  yMinClip: yMin,
  yMaxClip: 2.0,
  stroke: colCurve,
  width: 1.05
});

// Punti notevoli
circle(0, yAvv, 0.065, { fill: "white", stroke: colRed, width: 0.9 });
circle(xM, yPeak, 0.065, { fill: "white", stroke: colBlack, width: 0.9 });
circle(xSync, 0, 0.065, { fill: "white", stroke: colBlack, width: 0.9 });

// Frecce zone di funzionamento
arrow([-1.95, 1.98], [-0.10, 1.98], {
  head: "end",
  stroke: colRed,
  width: 0.6,
  headSize: 0.13
});
arrow([0.08, 1.98], [xSync - 0.08, 1.98], {
  head: "both",
  stroke: colBlack,
  width: 0.6,
  headSize: 0.13
});
arrow([xSync + 0.08, -1.35], [xSync + 1.15, -1.35], {
  stroke: colBlack,
  width: 0.6,
  headSize: 0.13
});

// Etichette assi e punti
label("$C_m$", 0, 2.65, { anchor: "left", dx: -0.14, size: 9, color: colBlack });
label('$C_"max"$', 0, yPeak, { anchor: "left", dx: -0.14, size: 9, color: colBlack });
label('$C_"avv"$', 0, yAvv, { anchor: "below-right", dx: 0.14, dy: -0.06, size: 9, color: colRed });
label("$M$", xM, yPeak, { anchor: "above", dy: 0.14, size: 9, color: colBlack });
label("$0$", 0, 0, { anchor: "below-right", dx: 0.12, dy: -0.12, size: 8.5, color: colBlack });
label("$Omega_s = omega / p$", xSync, 0, {
  anchor: "below-left",
  dx: -0.12,
  dy: -0.14,
  size: 8.5,
  color: colBlack
});
label("$Omega$", 7.35, 0, { anchor: "above", dy: 0.14, size: 9, color: colBlack });

// Etichette regimi
label("Freno in", -1.15, 2.42, { anchor: "center", size: 8.5, color: colRed });
label("controcorrente", -1.15, 2.16, { anchor: "center", size: 8.5, color: colRed });

label("Funzionamento da motore", xSync / 2, 2.42, { anchor: "center", size: 8.5, color: colBlack });
label("(iposincrono)", xSync / 2, 2.16, { anchor: "center", size: 8.5, color: colBlack });

label("Funzionamento da generatore", 5.45, -0.35, { anchor: "center", size: 8.5, color: colBlack });
label("frenatura rigenerativa", 5.45, -0.65, { anchor: "center", size: 8.5, color: colBlack });
label("(ipersincrono)", 5.45, -0.95, { anchor: "center", size: 8.5, color: colBlack });
```)
