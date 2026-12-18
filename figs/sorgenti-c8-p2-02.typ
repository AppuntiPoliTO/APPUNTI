// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const xMin = -2.1;
const xMax = 7.3;
const yMin = -2.25;
const yMax = 2.75;
const xSync = 3.3;

const Req = 0.08;
const Xtot = 0.4;
const Rr = 0.14;
const sk = Rr / Math.hypot(Req, Xtot);
const xM = xSync * (1 - sk);
const yPeak = 1.3;
const fPeak = (Rr / sk) / ((Req + Rr / sk) ** 2 + Xtot ** 2);

function torque(x) {
  const s = 1 - x / xSync;
  if (Math.abs(s) < 1e-6) return 0;
  const r = Rr / s;
  return (yPeak * (r / ((Req + r) ** 2 + Xtot ** 2))) / fPeak;
}

const colBlack = "#000000";
const colCurve = "#2e6b3e";
const colDash = "#666666";

line(0, yPeak, xM, yPeak, { stroke: colDash, width: 0.5, dash: "dashed" });
line(xSync, yMin, xSync, yMax, { stroke: colDash, width: 0.5, dash: "dashed" });

arrow([xMin, 0], [xMax, 0], { stroke: colBlack, width: 0.5, headSize: 0.14 });
arrow([0, yMin], [0, yMax], { stroke: colBlack, width: 0.5, headSize: 0.14 });

plot(torque, -1.7, 7.1, {
  samples: 220,
  yMinClip: yMin,
  yMaxClip: 2.0,
  stroke: colCurve,
  width: 0.9
});

circle(0, torque(0), 0.06, { fill: "white", stroke: colBlack, width: 0.8 });
circle(xM, yPeak, 0.06, { fill: "white", stroke: colBlack, width: 0.8 });
circle(xSync, 0, 0.06, { fill: "white", stroke: colBlack, width: 0.8 });

arrow([0.08, 1.95], [xSync - 0.08, 1.95], {
  head: "both",
  stroke: colBlack,
  width: 0.6,
  headSize: 0.14
});
arrow([xSync + 0.08, -1.28], [xSync + 0.85, -1.28], {
  stroke: colBlack,
  width: 0.6,
  headSize: 0.14
});

label("$C_m$", 0, 2.65, { anchor: "left", dx: -0.15, size: 9, color: colBlack });
label('$C_("max")$', 0, yPeak, { anchor: "left", dx: -0.15, size: 9, color: colBlack });
label("$M$", xM, yPeak, { anchor: "above", dy: 0.16, size: 9, color: colBlack });
label("$0$", 0, 0, { anchor: "below-right", dx: 0.14, dy: -0.14, size: 9, color: colBlack });
label("$Omega_s = omega / p$", xSync, 0, {
  anchor: "below-left",
  dx: -0.15,
  dy: -0.14,
  size: 9,
  color: colBlack
});
label("$Omega$", 7.25, 0, { anchor: "above", dy: 0.15, size: 9, color: colBlack });

label("Funzionamento da motore", xSync / 2, 1.95, {
  anchor: "above",
  dy: 0.46,
  size: 9,
  color: colBlack
});
label("(iposincrono)", xSync / 2, 1.95, {
  anchor: "above",
  dy: 0.15,
  size: 9,
  color: colBlack
});

label("Funzionamento da generatore", 5.35, -0.32, {
  anchor: "center",
  size: 9,
  color: colBlack
});
label("frenatura rigenerativa", 5.35, -0.62, {
  anchor: "center",
  size: 9,
  color: colBlack
});
label("(ipersincrono)", 5.35, -0.92, {
  anchor: "center",
  size: 9,
  color: colBlack
});
```)
