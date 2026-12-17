// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici e stili ---
const W = 2.1;
const D = 1.1;
const H = 2.8;
const kdx = 0.45;
const kdy = 0.42;

const oxL = 1.1;
const oxR = 5.4;
const oy = 0.0;

const C_EDGE = "#000000";
const C_FRONT = "#e6e6e6";
const C_TOP = "#d6d6d6";
const C_SIDE = "#c4c4c4";
const C_FLUX = "#5b3a8c";
const C_CURR = "#1f4e8c";
const C_NO = "#8c3824";
const C_SI = "#2e6b3e";

// --- Proiezione assonometrica obliqua ---
function P(ox, x, y, z) {
  return [ox + x + kdx * y, oy + z + kdy * y];
}

function drawBox(ox, x0, x1, y0, y1, z0, z1) {
  const f00 = P(ox, x0, y0, z0);
  const f10 = P(ox, x1, y0, z0);
  const f11 = P(ox, x1, y0, z1);
  const f01 = P(ox, x0, y0, z1);
  const b10 = P(ox, x1, y1, z0);
  const b11 = P(ox, x1, y1, z1);
  const b01 = P(ox, x0, y1, z1);

  const edge = { stroke: C_EDGE, width: 0.7, join: "round" };
  polygon([f10, b10, b11, f11], { fill: C_SIDE, ...edge });
  polygon([f01, f11, b11, b01], { fill: C_TOP, ...edge });
  polygon([f00, f10, f11, f01], { fill: C_FRONT, ...edge });
}

// --- Pacco sinistro: lamierini verticali paralleli a Phi(t) ---
const nV = 7;
const gV = 0.075;
const tV = (W - (nV - 1) * gV) / nV;
for (let i = 0; i < nV; i++) {
  const x0 = i * (tV + gV);
  drawBox(oxL, x0, x0 + tV, 0, D, 0, H);
}

// --- Pacco destro: lamierini orizzontali ortogonali a Phi(t) ---
const nH = 9;
const gH = 0.07;
const tH = (H - (nH - 1) * gH) / nH;
for (let j = 0; j < nH; j++) {
  const z0 = j * (tH + gH);
  drawBox(oxR, 0, W, 0, D, z0, z0 + tH);
}

// --- Circuiti delle correnti parassite sulla faccia superiore ---
const rx = 0.72;
const ry = 0.34;
const cx = W / 2;
const cy = D / 2;

parametric(
  t => P(oxL, cx + rx * Math.cos(t), cy + ry * Math.sin(t), H),
  0,
  2 * Math.PI,
  { samples: 90, closed: true, stroke: C_CURR, width: 0.9, dash: [3.5, 2.2] }
);

parametric(
  t => P(oxR, cx + rx * Math.cos(t), cy + ry * Math.sin(t), H),
  0,
  2 * Math.PI,
  { samples: 90, closed: true, stroke: C_CURR, width: 0.9 }
);

// --- Vettori del flusso verticale Phi(t) ---
const topL = P(oxL, cx, cy, H);
const topR = P(oxR, cx, cy, H);
const hFlux = 1.35;

arrow(topL, [topL[0], topL[1] + hFlux], {
  stroke: C_FLUX,
  width: 0.9,
  headSize: 0.16
});

arrow(topR, [topR[0], topR[1] + hFlux], {
  stroke: C_FLUX,
  width: 0.9,
  headSize: 0.16
});

// --- Croce di sbarramento sul pacco destro ---
const xCross0 = oxR - 0.05;
const xCross1 = oxR + W + 0.25;
const yCross0 = oy + 0.28;
const yCross1 = oy + H - 0.28;
const ST_CROSS = { stroke: C_NO, width: 2.2, cap: "round" };
line([xCross0, yCross0], [xCross1, yCross1], ST_CROSS);
line([xCross0, yCross1], [xCross1, yCross0], ST_CROSS);

// --- Etichette ---
label("$Phi(t)$", [topL[0], topL[1] + 0.72], {
  anchor: "right",
  dx: 0.18,
  size: 9,
  color: C_FLUX
});

label("$Phi(t)$", [topR[0], topR[1] + 0.72], {
  anchor: "right",
  dx: 0.18,
  size: 9,
  color: C_FLUX
});

label('$bold("SÌ")$', [oxL, oy + H / 2], {
  anchor: "left",
  dx: -0.24,
  size: 9.5,
  color: C_SI
});

label('$bold("NO")$', [oxR + W + kdx * D, oy + H / 2], {
  anchor: "right",
  dx: 0.24,
  size: 9.5,
  color: C_NO
});
```)
