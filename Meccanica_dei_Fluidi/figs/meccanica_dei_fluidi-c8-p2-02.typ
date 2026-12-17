// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Palette
const COL_WALL = "#000000";
const COL_FLOW = "#8c3824";
const COL_SEP = "#1f4e8c";
const COL_GRAD = "#2e6b3e";
const COL_AUX = "#666666";

// Punta di freccia unica, piena e piccola
const ARR_LEN = 0.12;
const ARR_HW = 0.045;

function arrowHead(x, y, angRad, color) {
  const bx = x - ARR_LEN * Math.cos(angRad);
  const by = y - ARR_LEN * Math.sin(angRad);
  const nx = -Math.sin(angRad) * ARR_HW;
  const ny = Math.cos(angRad) * ARR_HW;
  polygon(
    [
      [x, y],
      [bx + nx, by + ny],
      [bx - nx, by - ny],
    ],
    { fill: color, stroke: null }
  );
}

function arrowLine(x1, y1, x2, y2, opts) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const ex = x2 - (ARR_LEN * 0.75) * Math.cos(ang);
  const ey = y2 - (ARR_LEN * 0.75) * Math.sin(ang);
  line(x1, y1, ex, ey, opts);
  arrowHead(x2, y2, ang, opts.stroke || COL_WALL);
}

// Parete curva leggermente convessa verso l'alto da (0.5, 0.9) a (6.5, 0.7), passante per (2.6, 0.9)
function wallY(x) {
  const t = (x - 0.5) / 6.0;
  const c = -4 / 13;
  const b = -0.35 * c;
  return 0.9 + b * t + c * t * t;
}

// Disegno parete solida e tratteggio a 45° rivolto verso il basso
const wallPts = [];
for (const x of linspace(0.5, 6.5, 80)) {
  wallPts.push([x, wallY(x)]);
}
polyline(wallPts, { stroke: COL_WALL, width: 1 });

const hatchLen = 0.16;
const hatchDx = hatchLen * Math.cos(rad(45));
const hatchDy = hatchLen * Math.sin(rad(45));
for (let x = 0.6; x <= 6.45; x += 0.2) {
  const y = wallY(x);
  line(x, y, x - hatchDx, y - hatchDy, { stroke: COL_WALL, width: 0.5 });
}

// Linea di corrente di separazione da (2.6, 0.9) a (6.4, 2.7)
function sepY(x) {
  const s = (x - 2.6) / 3.8;
  return 0.9 + 1.8 * (0.72 * s + 0.28 * s * s);
}

const sepPts = [];
for (const x of linspace(2.6, 6.4, 60)) {
  sepPts.push([x, sepY(x)]);
}
polyline(sepPts, { stroke: COL_SEP, width: 0.9 });
const sp1 = sepPts[sepPts.length - 2];
const sp2 = sepPts[sepPts.length - 1];
arrowHead(sp2[0], sp2[1], Math.atan2(sp2[1] - sp1[1], sp2[0] - sp1[0]), COL_SEP);

// Profili di velocità u(y) e linee verticali di riferimento
function drawProfile(xBase, delta, uFunc, arrowEtas) {
  const y0 = wallY(xBase);
  line(xBase, y0, xBase, y0 + delta + 0.12, { stroke: COL_AUX, width: 0.5 });

  const pts = [];
  for (const eta of linspace(0, 1, 60)) {
    pts.push([xBase + uFunc(eta), y0 + eta * delta]);
  }
  polyline(pts, { stroke: COL_FLOW, width: 0.9 });

  for (const eta of arrowEtas) {
    const u = uFunc(eta);
    const y = y0 + eta * delta;
    if (Math.abs(u) >= ARR_LEN + 0.02) {
      arrowLine(xBase, y, xBase + u, y, { stroke: COL_FLOW, width: 0.9 });
    }
  }
}

// Profilo 1 (x = 1.2): pieno, senza flesso
drawProfile(
  1.2,
  1.65,
  (eta) => 0.75 * (1 - Math.pow(1 - eta, 2.6)),
  [0.18, 0.36, 0.54, 0.72, 0.92]
);

// Profilo 2 (x = 2.6): punto di distacco, flesso e tangente verticale alla parete
drawProfile(
  2.6,
  1.95,
  (eta) => 0.75 * (3 * eta * eta - 2 * eta * eta * eta),
  [0.32, 0.48, 0.64, 0.8, 0.94]
);

// Profilo 3 (x = 4.2): riflusso vicino alla parete e flusso positivo in alto
drawProfile(
  4.2,
  2.05,
  (eta) =>
    0.76 * (3 * eta * eta - 2 * eta * eta * eta - 4.2 * eta * Math.pow(1 - eta, 5)),
  [0.09, 0.18, 0.46, 0.63, 0.79, 0.94]
);

// Profilo 4 (x = 5.6): riflusso più marcato vicino alla parete e flusso positivo in alto
drawProfile(
  5.6,
  2.7,
  (eta) =>
    0.72 * (3 * eta * eta - 2 * eta * eta * eta - 4.5 * eta * Math.pow(1 - eta, 3)),
  [0.09, 0.19, 0.29, 0.54, 0.69, 0.84, 0.96]
);

// Freccia gradiente di pressione avverso
arrowLine(4.5, 3.9, 2.9, 3.9, { stroke: COL_GRAD, width: 0.9 });

// Freccia sottile verso il punto di distacco (2.6, 0.9)
arrowLine(2.26, 0.44, 2.58, 0.87, { stroke: COL_AUX, width: 0.5 });

// Etichette
label("$(partial p) / (partial x) > 0$", 3.7, 4.2, {
  anchor: "center",
  size: 9,
  color: COL_GRAD,
});
label("distacco", 2.2, 0.3, { anchor: "center", size: 9, color: COL_WALL });
label("flusso di ritorno", 4.9, 0.3, {
  anchor: "center",
  size: 9,
  color: COL_WALL,
});
```)
