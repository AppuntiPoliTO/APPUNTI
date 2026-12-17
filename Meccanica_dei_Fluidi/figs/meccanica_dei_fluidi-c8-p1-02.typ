// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Coordinate: origine assi (1.5, 1.0), 2.0 cm/decade su Re, 1.2 cm/decade su C_D
const x0 = 1.5, y0 = 1.0;
function mapX(re) {
  return x0 + 2.0 * (Math.log10(re) + 2);
}
function mapY(cd) {
  return y0 + 1.2 * (Math.log10(cd) + 1);
}

function arrowHead(x, y, angleDeg, color, len) {
  const hw = len * 0.32;
  const a = rad(angleDeg);
  const ca = Math.cos(a), sa = Math.sin(a);
  const bx = x - len * ca, by = y - len * sa;
  const px = -sa * hw, py = ca * hw;
  polygon([
    [x, y],
    [bx + px, by + py],
    [bx - px, by - py]
  ], { fill: color, stroke: null });
}

// Linea ausiliaria verticale Re = 1
line(mapX(1), y0, mapX(1), 5.8, { stroke: "#666666", width: 0.5, dash: "dashed" });

// Assi cartesiani con frecce da 0.3 cm
line(x0, y0, 9.8, y0, { stroke: "#000000", width: 0.9 });
arrowHead(10.0, y0, 0, "#000000", 0.3);

line(x0, y0, x0, 5.8, { stroke: "#000000", width: 0.9 });
arrowHead(x0, 6.0, 90, "#000000", 0.3);

// Tacche delle decadi
const reTicks = [1e-2, 1e-1, 1e0, 1e1, 1e2];
const reLabels = ["$10^(-2)$", "$10^(-1)$", "$10^0$", "$10^1$", "$10^2$"];
for (let i = 0; i < reTicks.length; i++) {
  const tx = mapX(reTicks[i]);
  line(tx, y0, tx, y0 - 0.12, { stroke: "#000000", width: 0.5 });
  label(reLabels[i], tx, y0 - 0.16, { anchor: "north", size: 9, color: "#000000" });
}

const cdTicks = [1e-1, 1e0, 1e1, 1e2, 1e3];
const cdLabels = ["$10^(-1)$", "$10^0$", "$10^1$", "$10^2$", "$10^3$"];
for (let i = 0; i < cdTicks.length; i++) {
  const ty = mapY(cdTicks[i]);
  line(x0, ty, x0 - 0.12, ty, { stroke: "#000000", width: 0.5 });
  const anc = i === cdTicks.length - 1 ? "below-left" : "east";
  label(cdLabels[i], x0 - 0.16, ty, { anchor: anc, size: 9, color: "#000000" });
}

// Curva teorica di Stokes C_D = 24 / Re
// Inizio al bordo superiore del grafico (y = 5.95 => Re ≈ 0.0181)
const reStart = 24 / Math.pow(10, (5.95 - y0) / 1.2 - 1);
line(mapX(reStart), mapY(24 / reStart), mapX(1), mapY(24), {
  stroke: "#1f4e8c",
  width: 0.9
});
line(mapX(1), mapY(24), mapX(100), mapY(0.24), {
  stroke: "#1f4e8c",
  width: 0.9,
  dash: "dashed"
});

// Curva sperimentale
function expCd(re) {
  if (re <= 1) return 24 / re;
  return (24 / re) * (1 + 0.12 * Math.pow(re - 1, 0.70));
}

const ptsExp = [];
const logRes = linspace(Math.log10(reStart), 2, 120);
for (const lr of logRes) {
  const re = Math.pow(10, lr);
  const offset = re <= 1 ? 0.025 : 0.025 * Math.exp(-3 * (re - 1));
  ptsExp.push([mapX(re), mapY(expCd(re)) + offset]);
}
polyline(ptsExp, { stroke: "#8c3824", width: 0.9 });

// Etichette
label("Re", 9.8, 0.7, { anchor: "west", size: 9, color: "#000000" });
label("$C_D$", 1.1, 5.8, { anchor: "above", size: 9, color: "#000000" });
label("$C_D = 24 / Re$", 3.2, 4.6, { anchor: "center", size: 9, color: "#1f4e8c" });
label("dati sperimentali", 7.8, 2.7, { anchor: "above-right", size: 9, color: "#8c3824" });
```)
