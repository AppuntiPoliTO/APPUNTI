// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici (1 unita = 1 cm) ---
const X360 = 7.20;
const degToX = (d) => (d / 360) * X360;
const X90 = degToX(90);
const X180 = degToX(180);
const X270 = degToX(270);

const B_max = 1.35;
const yAxisBot = -1.68;
const yAxisTop = 2.68;
const yNeutTop = 2.18;
const xAxisL = -0.35;
const xAxisR = X360 + 0.85;
const xDashR = X360 + 0.55;

// --- Palette e stili ---
const COL_MAIN = "#000000";
const COL_CORE = "#e6e6e6";
const COL_WAVE = "#2e6b3e";
const COL_POLE = "#8c3824";
const COL_AUX = "#666666";

const HEAD = { headSize: 0.16, headAngle: 24 };

// --- Helper profilo polare ---
function drawPoleProfile(xc) {
  const wCore = 0.50;
  const wSh = 0.78;
  const wTip = 1.00;
  const yTipBot = 1.75;
  const yTipTop = 1.92;
  const ySh = 2.32;
  const yTop = 2.82;
  const yArchCtrl = 2.46;

  const p = path({
    fill: COL_CORE,
    stroke: COL_MAIN,
    width: 1.0,
    join: "miter",
  });
  p.moveTo(xc - wTip, yTipBot)
    .lineTo(xc - wTip, yTipTop)
    .lineTo(xc - wSh, ySh)
    .lineTo(xc - wCore, ySh)
    .lineTo(xc - wCore, yTop)
    .lineTo(xc + wCore, yTop)
    .lineTo(xc + wCore, ySh)
    .lineTo(xc + wSh, ySh)
    .lineTo(xc + wTip, yTipTop)
    .lineTo(xc + wTip, yTipBot)
    .quadTo(xc, yArchCtrl, xc - wTip, yTipBot)
    .close();
}

// --- Helper distribuzione spaziale B_t(alpha) ---
function smoothstep5(t) {
  const u = clamp(t, 0, 1);
  return u * u * u * (u * (6 * u - 15) + 10);
}

function fieldB(degVal) {
  const d1 = 12;
  const d2 = 46;
  if (degVal <= 180) {
    const up = smoothstep5((degVal - d1) / (d2 - d1));
    const dn = smoothstep5((180 - degVal - d1) / (d2 - d1));
    return B_max * up * dn;
  }
  const u = degVal - 180;
  const up = smoothstep5((u - d1) / (d2 - d1));
  const dn = smoothstep5((180 - u - d1) / (d2 - d1));
  return -B_max * up * dn;
}

// --- Livello 1: Linee ausiliarie di inviluppo ---
line([0, B_max], [xDashR, B_max], {
  stroke: COL_AUX,
  width: 0.5,
  dash: "dashed",
});
line([0, -B_max], [xDashR, -B_max], {
  stroke: COL_AUX,
  width: 0.5,
  dash: "dashed",
});

// --- Livello 2: Profili polari N e S ---
drawPoleProfile(X90);
drawPoleProfile(X270);

// --- Livello 3: Assi e tacche ---
arrow([0, yAxisBot], [0, yAxisTop], { stroke: COL_MAIN, width: 0.75, ...HEAD });
arrow([xAxisL, 0], [xAxisR, 0], { stroke: COL_MAIN, width: 0.75, ...HEAD });
arrow([X180, yAxisBot], [X180, yNeutTop], {
  stroke: COL_MAIN,
  width: 0.65,
  ...HEAD,
});

const tickH = 0.08;
for (const degVal of [90, 180, 270, 360]) {
  const xt = degToX(degVal);
  line([xt, -tickH], [xt, tickH], { stroke: COL_MAIN, width: 0.65 });
}
line([-0.06, B_max], [0.06, B_max], { stroke: COL_MAIN, width: 0.6 });
line([-0.06, -B_max], [0.06, -B_max], { stroke: COL_MAIN, width: 0.6 });

// --- Livello 4: Forma d'onda B_t(alpha) ---
plot((x) => fieldB((x / X360) * 360), 0, X360, {
  samples: 240,
  stroke: COL_WAVE,
  width: 1.0,
  join: "round",
});

// --- Livello 5: Etichette ---
label("$B_t$", [0, yAxisTop - 0.14], {
  anchor: "left",
  dx: -0.16,
  size: 9,
  color: COL_MAIN,
});
label("$alpha$", [xAxisR - 0.12, 0], {
  anchor: "above",
  dy: 0.15,
  size: 9,
  color: COL_MAIN,
});
label("Asse\nneutro", [X180, yNeutTop], {
  anchor: "above",
  dy: 0.14,
  size: 9,
  color: COL_MAIN,
});

label("$0°$", [-0.14, -0.14], {
  anchor: "below-left",
  size: 9,
  color: COL_MAIN,
});
label("$90°$", [X90, -0.16], { anchor: "below", size: 9, color: COL_MAIN });
label("$180°$", [X180 - 0.14, -0.16], {
  anchor: "below-left",
  size: 9,
  color: COL_MAIN,
});
label("$270°$", [X270, -0.16], { anchor: "below", size: 9, color: COL_MAIN });
label("$360°$", [X360, -0.16], { anchor: "below", size: 9, color: COL_MAIN });

label("*N*", [X90, 0.68], { anchor: "center", size: 10, color: COL_POLE });
label("*S*", [X270, -0.88], { anchor: "center", size: 10, color: COL_POLE });
```)
