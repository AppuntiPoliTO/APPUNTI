// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// origine e parametri del dominio
const O1 = [0.65, 0.70];
const O2 = [7.85, 0.70];
const c = 0.35;
const d = 2.05;
const h = d - c;

const gamma = (t) => 0.85 + 0.15 * t + 0.32 * Math.sin(2 * Math.PI * t - 0.3);
const delta = (t) => 2.15 + 0.08 * t + 0.24 * Math.sin(2 * Math.PI * t + 0.5);
const toLeft = (u, v) => [O1[0] + u, O1[1] + v];
const toRight = (u, v) => [O2[0] - v, O2[1] + u];

// assi del diagramma sinistro
arrow([O1[0] - 0.20, O1[1]], [O1[0] + 2.75, O1[1]], { stroke: "#475569", width: 0.65, headSize: 0.11 });
arrow([O1[0], O1[1] - 0.20], [O1[0], O1[1] + 2.45], { stroke: "#475569", width: 0.65, headSize: 0.11 });
label("$x$", O1[0] + 2.75, O1[1], { anchor: "right", dx: 0.06, size: 9, color: "#334155" });
label("$y$", O1[0], O1[1] + 2.45, { anchor: "above", dy: 0.05, size: 9, color: "#334155" });

// linee orizzontali y = c e y = d
line([O1[0], O1[1] + c], toLeft(delta(0), c), { stroke: "#64748b", width: 0.6, dash: "dashed" });
line([O1[0], O1[1] + d], toLeft(delta(1), d), { stroke: "#64748b", width: 0.6, dash: "dashed" });
label("$c$", O1[0], O1[1] + c, { anchor: "left", dx: -0.08, size: 9, color: "#1e3a8a" });
label("$d$", O1[0], O1[1] + d, { anchor: "left", dx: -0.08, size: 9, color: "#1e3a8a" });

// dominio orizzontalmente convesso (sinistro)
const ts = linspace(0, 1, 80);
const localPts = [
  ...ts.map((t) => [gamma(t), c + t * h]),
  ...ts.slice().reverse().map((t) => [delta(t), c + t * h]),
];

polygon(localPts.map(([u, v]) => toLeft(u, v)), {
  fill: "#dbeafe",
  stroke: "#1d4ed8",
  width: 0.9,
});

// sezioni orizzontali interne e freccia di scansione
for (const t of [0.20, 0.38, 0.56]) {
  const v = c + t * h;
  line(toLeft(gamma(t), v), toLeft(delta(t), v), { stroke: "#2563eb", width: 0.65 });
}
arrow(toLeft(0.10, c + 0.42 * h), toLeft(0.62, c + 0.42 * h), {
  stroke: "#475569",
  width: 0.65,
  headSize: 0.11,
});

// etichette gamma(y), delta(y) e bordi
const tG = 0.80;
const pG = toLeft(gamma(tG), c + tG * h);
line(pG, [pG[0] + 0.18, pG[1]], { stroke: "#1e3a8a", width: 0.6 });
label("$gamma(y)$", pG[0] + 0.20, pG[1], { anchor: "right", dx: 0.03, size: 8.5, color: "#1e3a8a" });

const tD = 0.62;
const pD = toLeft(delta(tD), c + tD * h);
line(pD, [pD[0] + 0.16, pD[1] + 0.06], { stroke: "#1e3a8a", width: 0.6 });
label("$delta(y)$", pD[0] + 0.18, pD[1] + 0.06, { anchor: "above-right", dx: 0.02, dy: 0.01, size: 8.5, color: "#1e3a8a" });

arcArrow(3.00, 0.75, 1.45, 195, 152, { stroke: "#1e3a8a", width: 0.65, headSize: 0.12 });
label("#align(center)[bordo#linebreak()sinistro]", 1.60, 0.37, {
  anchor: "below",
  dy: -0.04,
  size: 8.5,
  color: "#1e3a8a",
});

arcArrow(1.80, 0.80, 1.50, -18, 22, { stroke: "#1e3a8a", width: 0.65, headSize: 0.12 });
label("#align(center)[bordo#linebreak()destro]", 3.23, 0.34, {
  anchor: "below",
  dy: -0.04,
  size: 8.5,
  color: "#1e3a8a",
});

// freccia curva centrale di rotazione
arcArrow(4.15, 1.75, 0.55, -70, 50, { stroke: "#1d4ed8", width: 0.9, headSize: 0.15 });

// assi ruotati del diagramma destro
arrow([O2[0] + 0.20, O2[1]], [O2[0] - 2.45, O2[1]], { stroke: "#475569", width: 0.65, headSize: 0.11 });
arrow([O2[0], O2[1] - 0.25], [O2[0], O2[1] + 2.65], { stroke: "#475569", width: 0.65, headSize: 0.11 });
label("$y$", O2[0] - 2.45, O2[1], { anchor: "below", dy: -0.06, size: 9, color: "#334155" });
label("$x$", O2[0], O2[1] + 2.65, { anchor: "right", dx: 0.08, size: 9, color: "#334155" });

// guide verticali e dominio ruotato
line([O2[0] - d, O2[1]], toRight(gamma(1), d), { stroke: "#64748b", width: 0.6, dash: "dashed" });
line([O2[0] - c, O2[1]], toRight(gamma(0), c), { stroke: "#64748b", width: 0.6, dash: "dashed" });

polygon(localPts.map(([u, v]) => toRight(u, v)), {
  fill: "#dbeafe",
  stroke: "#1d4ed8",
  width: 0.9,
});
```)
