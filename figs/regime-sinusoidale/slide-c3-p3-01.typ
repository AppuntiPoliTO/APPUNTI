// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.2cm, ```js
// --- Parametri di layout ---
const W = 3.6;
const H = 2.8;
const gap = 1.4;
const x1 = 0;
const x2 = W + gap;

// --- Stili condivisi ---
const ST_FRAME = { stroke: "#000000", width: 0.9, fill: null };
const ST_GRID_MAJ = { stroke: "#aaaaaa", width: 0.45 };
const ST_GRID_MIN = { stroke: "#e0e0e0", width: 0.35 };
const ST_ASYMP = { stroke: "#666666", width: 0.5, dash: "dashed" };
const ST_CURVE = { stroke: "#2e6b3e", width: 1.0, cap: "round", join: "round" };
const ST_DOT = { fill: "#2e6b3e", stroke: "white", width: 0.4 };

// --- Trasformazioni dati -> disegno ---
const mx = (x0, uLog) => x0 + ((uLog + 2) / 4) * W;
const myMag = (db) => ((db + 40) / 50) * H;
const myPhase = (phi) => ((phi + Math.PI / 2) / (Math.PI / 2)) * H;

// --- Helper griglia logaritmica verticale ---
function drawLogXGrid(x0) {
  for (let d = -2; d < 2; d++) {
    for (let m = 2; m <= 9; m++) {
      const x = mx(x0, d + Math.log10(m));
      line(x, 0, x, H, ST_GRID_MIN);
    }
  }
  for (let d = -1; d <= 1; d++) {
    const x = mx(x0, d);
    line(x, 0, x, H, ST_GRID_MAJ);
  }
}

// --- Pannello sinistro: Modulo |H| in dB ---
drawLogXGrid(x1);
for (const db of [-30, -20, -10, 0]) {
  const y = myMag(db);
  line(x1, y, x1 + W, y, ST_GRID_MAJ);
}

// Asintoto -20 dB/decade
line(mx(x1, 0), myMag(0), mx(x1, 2), myMag(-40), ST_ASYMP);

rect(x1, 0, W, H, ST_FRAME);

const magPts = linspace(-2, 2, 200).map((uLog) => {
  const u = Math.pow(10, uLog);
  const db = Math.max(-40, -10 * Math.log10(1 + u * u));
  return [mx(x1, uLog), myMag(db)];
});
polyline(magPts, ST_CURVE);
circle(mx(x1, 0), myMag(-10 * Math.log10(2)), 0.055, ST_DOT);

// --- Pannello destro: Fase arg(H) ---
drawLogXGrid(x2);
line(x2, myPhase(-Math.PI / 4), x2 + W, myPhase(-Math.PI / 4), ST_GRID_MAJ);

rect(x2, 0, W, H, ST_FRAME);

const phasePts = linspace(-2, 2, 200).map((uLog) => {
  const u = Math.pow(10, uLog);
  const phi = -Math.atan(u);
  return [mx(x2, uLog), myPhase(phi)];
});
polyline(phasePts, ST_CURVE);
circle(mx(x2, 0), myPhase(-Math.PI / 4), 0.055, ST_DOT);

// --- Etichette ---
const xTicks = [
  [-2, "$10^(-2)$"],
  [-1, "$10^(-1)$"],
  [0, "$10^0$"],
  [1, "$10^1$"],
  [2, "$10^2$"],
];

for (const x0 of [x1, x2]) {
  for (const [d, txt] of xTicks) {
    label(txt, mx(x0, d), 0, { anchor: "below", dy: -0.14, size: 8 });
  }
  label("$omega \\/ omega_0$", x0 + W / 2, 0, { anchor: "below", dy: -0.58, size: 9 });
}

for (const db of [-40, -30, -20, -10, 0, 10]) {
  label(`$${db}$`, x1, myMag(db), { anchor: "left", dx: -0.14, size: 8 });
}

label("$-pi / 2$", x2, myPhase(-Math.PI / 2), { anchor: "left", dx: -0.14, size: 8 });
label("$-pi / 4$", x2, myPhase(-Math.PI / 4), { anchor: "left", dx: -0.14, size: 8 });
label("$0$", x2, myPhase(0), { anchor: "left", dx: -0.14, size: 8 });

label('$|overline(H)|_("dB")$', x1 + W / 2, H, { anchor: "above", dy: 0.16, size: 9.5 });
label("$angle overline(H)$", x2 + W / 2, H, { anchor: "above", dy: 0.16, size: 9.5 });
```)
