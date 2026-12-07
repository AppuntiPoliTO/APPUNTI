// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const W = 7.4;
const H = 6.6;
const zMin = 6;
const zMax = 60;

const xOf = (z) => W * Math.log10(z / zMin);
const yOf = (t) => (H * (t + 1)) / 2;

const zMinCurve = (t, thetaDeg) => {
  const s2 = Math.sin(rad(thetaDeg)) ** 2;
  return (2 * (Math.sqrt(1 + t * (2 + t) * s2) + 1)) / ((2 + t) * s2);
};

const ST_FRAME = { stroke: "black", width: 0.8 };
const ST_GRID = { stroke: "#999999", width: 0.35 };
const ST_GRID_MAJOR = { stroke: "#555555", width: 0.5 };
const ST_ZERO = { stroke: "black", width: 0.7 };
const ST_CURVE = { stroke: "black", width: 0.95 };

// --- Griglia verticale (scala logaritmica) ---
const zGrid = [6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 25, 30, 35, 40, 45, 50, 60];
const zLabeled = [6, 7, 8, 9, 10, 15, 20, 25, 30, 35, 40, 45, 50, 60];
const zMajor = new Set([10, 15, 20, 30, 40, 50]);

for (const z of zGrid) {
  if (z === zMin || z === zMax) continue;
  const x = xOf(z);
  line(x, 0, x, H, zMajor.has(z) ? ST_GRID_MAJOR : ST_GRID);
}

// --- Griglia orizzontale (rapporto di trasmissione) ---
for (let i = -9; i <= 9; i++) {
  const t = i / 10;
  const y = yOf(t);
  const st = i === 0 ? ST_ZERO : i % 5 === 0 ? ST_GRID_MAJOR : ST_GRID;
  line(0, y, W, y, st);
}

// --- Cornice esterna ---
rect(0, 0, W, H, { stroke: "black", width: 0.85, fill: null });

// --- Curve di Giovannozzi ---
const curves = [
  { deg: 30, txt: "$30 degree$", pillW: 0.38 },
  { deg: 27.5, txt: "$27 degree 30'$", pillW: 0.56 },
  { deg: 25, txt: "$25 degree$", pillW: 0.38 },
  { deg: 22.5, txt: "$22 degree 30'$", pillW: 0.56 },
  { deg: 20, txt: "$20 degree$", pillW: 0.38 },
  { deg: 17.5, txt: "$17 degree 30'$", pillW: 0.56 },
  { deg: 15, txt: "$alpha = 15 degree$", pillW: 0.78 },
];

for (const c of curves) {
  parametric((t) => [xOf(zMinCurve(t, c.deg)), yOf(t)], -1, 1, {
    samples: 140,
    stroke: ST_CURVE.stroke,
    width: ST_CURVE.width,
  });
}

// --- Etichette angoli di pressione ---
const tLbl = 0.05;
const yLbl = yOf(tLbl);
const pillH = 0.24;

for (let i = 0; i < curves.length; i++) {
  const xCurr = xOf(zMinCurve(tLbl, curves[i].deg));
  let xPos;
  if (i < curves.length - 1) {
    const xNext = xOf(zMinCurve(tLbl, curves[i + 1].deg));
    xPos = (xCurr + xNext) / 2;
  } else {
    xPos = xCurr + 0.50;
  }
  const pw = curves[i].pillW;
  rect(xPos - pw / 2, yLbl - pillH / 2, pw, pillH, { fill: "white", stroke: null });
  label(curves[i].txt, [xPos, yLbl], { anchor: "center", size: 6.2 });
}

// --- Tacche numeriche asse x (alto e basso) ---
for (const z of zLabeled) {
  const x = xOf(z);
  label(String(z), [x, H], { anchor: "above", dy: 0.08, size: 7.2 });
  label(String(z), [x, 0], { anchor: "below", dy: -0.08, size: 7.2 });
}

// --- Tacche numeriche asse y (sinistra) ---
for (let i = -10; i <= 10; i++) {
  const t = i / 10;
  const val = Math.abs(t).toFixed(2).replace(".", ",");
  label(val, [0, yOf(t)], { anchor: "left", dx: -0.09, size: 7.0 });
}

// --- Titoli degli assi ---
label("Numero minimo dei denti", [W / 2, -0.44], { anchor: "below", size: 8.5 });
label("Rapporto $|tau| = z_1 / z_2$", [-1.05, yOf(0)], { anchor: "center", angle: 90, size: 7.8 });
label("Ruote esterne", [-1.05, yOf(0.78)], { anchor: "center", angle: 90, size: 7.4 });
label("Ruote interne", [-1.05, yOf(-0.78)], { anchor: "center", angle: 90, size: 7.4 });
```)
