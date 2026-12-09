// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const xDecade = 1.65;
const yScale = 0.03;
const logMin = 2;
const logMax = 6;
const tMin = 100;
const tMax = 250;

const X = (logT) => (logT - logMin) * xDecade;
const Y = (temp) => (temp - tMin) * yScale;

const xEnd = X(logMax) + 0.75;
const yEnd = Y(tMax) + 0.25;

const log20k = Math.log10(20000);
const x20k = X(log20k);
const slope = -30;

const tempB = (logT) => 130 + slope * (logT - log20k);
const tempH = (logT) => 180 + slope * (logT - log20k);

const pB0 = [X(2.3), Y(tempB(2.3))];
const pB1 = [X(5.25), Y(tempB(5.25))];
const pH0 = [X(2.3), Y(tempH(2.3))];
const pH1 = [X(6.0), Y(tempH(6.0))];

const ptB = [x20k, Y(130)];
const ptH = [x20k, Y(180)];
const yDashTop = Y(215);

// --- Stili ---
const ST_AXIS = { width: 0.5, stroke: "#000000" };
const ST_CURVE = { width: 0.9, stroke: "#2e6b3e" };
const ST_DASH = { width: 0.5, stroke: "#666666", dash: "dashed" };
const ST_DOT = { fill: "#8c3824", stroke: null };

// --- Linee ausiliarie a 20000 h ---
line([x20k, 0], [x20k, yDashTop], ST_DASH);
line([0, ptB[1]], ptB, ST_DASH);
line([0, ptH[1]], ptH, ST_DASH);

// --- Assi e tacche ---
arrow([-0.25, 0], [xEnd, 0], { ...ST_AXIS, headSize: 0.14, headAngle: 22 });
arrow([0, -0.25], [0, yEnd], { ...ST_AXIS, headSize: 0.14, headAngle: 22 });

const tickHalf = 0.08;
for (let p = logMin; p <= logMax; p++) {
  const x = X(p);
  if (p > logMin) {
    line([x, -tickHalf], [x, tickHalf], ST_AXIS);
  }
  label(`$10^${p}$`, [x, 0], { anchor: "below", dy: -0.22, size: 9, color: "#000000" });
}

for (const temp of [100, 150, 200]) {
  const y = Y(temp);
  if (temp > tMin) {
    line([-tickHalf, y], [tickHalf, y], ST_AXIS);
  }
  label(`$${temp}$`, [0, y], { anchor: "left", dx: -0.2, size: 9, color: "#000000" });
}

for (const temp of [130, 180]) {
  const y = Y(temp);
  line([-0.05, y], [0.05, y], { width: 0.5, stroke: "#666666" });
  label(`$${temp}$`, [0, y], { anchor: "left", dx: -0.2, size: 8, color: "#666666" });
}

// --- Rette di invecchiamento ---
line(pB0, pB1, ST_CURVE);
line(pH0, pH1, ST_CURVE);

// --- Punti a 20000 h ---
circle(ptB, 0.055, ST_DOT);
circle(ptH, 0.055, ST_DOT);

// --- Etichette ---
label("Temperatura [°C]", [0, yEnd], { anchor: "right", dx: 0.18, dy: -0.04, size: 9, color: "#000000" });
label("Vita utile attesa [h]", [X(4), -0.72], { anchor: "below", size: 9, color: "#000000" });
label("20000 h", [x20k, yDashTop], { anchor: "above", dy: 0.15, size: 8.5, color: "#666666" });
label("*B*", perp(pB0, pB1, 0.18, 0.34), { anchor: "above-right", size: 9, color: "#2e6b3e" });
label("*H*", perp(pH0, pH1, 0.18, 0.28), { anchor: "above-right", size: 9, color: "#2e6b3e" });
```)
