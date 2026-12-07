// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 0.8cm, ```js
// parametri geometrici e colori
const L = 8.5;
const DELTA_L = 2.2;
const X_AXIS_END = 10.0;
const Y_AXIS_END = 3.8;

const COL_VEL = "#8c3824";
const COL_BL = "#1f4e8c";
const COL_AUX = "#666666";
const COL_BL_FILL = "#1f4e8c12";

const delta = (x) => DELTA_L * Math.sqrt(x / L);
const velProfile = (eta) => 1.5 * eta - 0.5 * eta * eta * eta;

function arrow(x1, y1, x2, y2, opts = {}) {
  const color = opts.color ?? "black";
  const width = opts.width ?? 0.8;
  const baseHeadLen = opts.headLen ?? 0.17;
  const baseHeadWidth = opts.headWidth ?? 0.095;
  const both = opts.both ?? false;

  const dx = x2 - x1;
  const dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  if (len < 1e-4) return;

  const ux = dx / len;
  const uy = dy / len;
  const nx = -uy;
  const ny = ux;

  const maxRatio = both ? 0.35 : 0.45;
  const hl = Math.min(baseHeadLen, len * maxRatio);
  const hw = baseHeadWidth * (hl / baseHeadLen);

  const sx = both ? x1 + ux * hl * 0.85 : x1;
  const sy = both ? y1 + uy * hl * 0.85 : y1;
  const ex = x2 - ux * hl * 0.85;
  const ey = y2 - uy * hl * 0.85;

  line(sx, sy, ex, ey, { stroke: color, width, cap: "butt" });

  // punta finale
  polygon(
    [
      [x2, y2],
      [x2 - ux * hl + nx * hw * 0.5, y2 - uy * hl + ny * hw * 0.5],
      [x2 - ux * hl - nx * hw * 0.5, y2 - uy * hl - ny * hw * 0.5],
    ],
    { fill: color, stroke: null }
  );

  // punta iniziale (se doppia freccia)
  if (both) {
    polygon(
      [
        [x1, y1],
        [x1 + ux * hl + nx * hw * 0.5, y1 + uy * hl + ny * hw * 0.5],
        [x1 + ux * hl - nx * hw * 0.5, y1 + uy * hl - ny * hw * 0.5],
      ],
      { fill: color, stroke: null }
    );
  }
}

// regione dello strato limite (riempimento leggero)
const blCurve = linspace(0, 1, 90).map((t) => [L * t * t, DELTA_L * t]);
polygon([...blCurve, [L, 0]], { fill: COL_BL_FILL, stroke: null });

// assi cartesiani
arrow(0, 0, X_AXIS_END, 0, { color: "black", width: 0.9, headLen: 0.2, headWidth: 0.11 });
arrow(0, 0, 0, Y_AXIS_END, { color: "black", width: 0.9, headLen: 0.2, headWidth: 0.11 });
label("$x$", X_AXIS_END, -0.16, { anchor: "below", size: 10 });
label("$y$", 0.16, Y_AXIS_END - 0.04, { anchor: "right", size: 10 });

// lastra piana e tratteggio inferiore
const hatchStep = 0.25;
const hatchH = 0.16;
const hatchDx = 0.13;
for (let x = 0.15; x <= L; x += hatchStep) {
  line(x, 0, Math.max(0, x - hatchDx), -hatchH, { stroke: "#555555", width: 0.45 });
}
line(0, 0, L, 0, { stroke: "black", width: 2.0, cap: "butt" });

// dicitura parete fissa
label("Parete fissa: $u = v = 0$", L / 2, -0.25, { anchor: "below", size: 9 });

// quota lunghezza lastra L
const yDimL = -0.85;
line(0, -0.2, 0, yDimL - 0.1, { stroke: "black", width: 0.5 });
line(L, -0.2, L, yDimL - 0.1, { stroke: "black", width: 0.5 });
arrow(0, yDimL, L, yDimL, {
  color: "black",
  width: 0.65,
  headLen: 0.16,
  headWidth: 0.085,
  both: true,
});
label("$L$", L / 2, yDimL - 0.09, { anchor: "below", size: 10 });

// flusso indisturbato a monte (x = -1.8 .. -0.4)
const xInStart = -1.8;
const xInEnd = -0.4;
const yInTop = 3.35;
line(xInStart, 0, xInStart, yInTop, { stroke: COL_AUX, width: 0.5, dash: "dashed" });
line(xInEnd, 0, xInEnd, yInTop, { stroke: COL_VEL, width: 0.9 });
for (const y of linspace(0.28, 3.16, 7)) {
  arrow(xInStart, y, xInEnd, y, {
    color: COL_VEL,
    width: 0.8,
    headLen: 0.16,
    headWidth: 0.085,
  });
}
label("$U_infinity$", xInStart - 0.15, 1.72, { anchor: "left", color: COL_VEL, size: 10 });

// curva superiore dello strato limite delta(x)
polyline(blCurve, { stroke: COL_BL, width: 1.5, cap: "round", join: "round" });
const xLblDelta = 3.55;
label("$delta(x)$", xLblDelta, delta(xLblDelta) + 0.14, {
  anchor: "above-left",
  color: COL_BL,
  size: 10,
});

// stazioni longitudinali e profili di velocità
const stations = [
  { x: 2.0, nArrows: 4 },
  { x: 5.0, nArrows: 5 },
  { x: 7.8, nArrows: 5 },
];
const V_SCALE = 0.8;

for (const st of stations) {
  const d = delta(st.x);

  // linea verticale ausiliaria tratteggiata
  line(st.x, 0, st.x, d, { stroke: COL_AUX, width: 0.55, dash: "dashed" });

  // profilo curvo u(y)
  const profPts = linspace(0, 1, 32).map((eta) => [
    st.x + V_SCALE * velProfile(eta),
    eta * d,
  ]);
  polyline(profPts, { stroke: COL_VEL, width: 1.15, cap: "round", join: "round" });

  // frecce orizzontali interne al profilo
  const etas = linspace(1 / st.nArrows, 1, st.nArrows);
  for (const eta of etas) {
    const y = eta * d;
    const uLen = V_SCALE * velProfile(eta);
    arrow(st.x, y, st.x + uLen, y, {
      color: COL_VEL,
      width: 0.72,
      headLen: 0.14,
      headWidth: 0.075,
    });
  }
}

// frecce nella regione esterna sopra la curva di bordo
const extArrows = [
  [1.1, 1.95],
  [1.1, 2.6],
  [1.1, 3.25],
  [4.1, 2.6],
  [4.1, 3.25],
  [7.0, 2.6],
  [7.0, 3.25],
];
const EXT_LEN = 1.15;
for (const [x0, y0] of extArrows) {
  arrow(x0, y0, x0 + EXT_LEN, y0, {
    color: COL_VEL,
    width: 0.8,
    headLen: 0.16,
    headWidth: 0.085,
  });
}
label("$U_infinity$", 4.1 + EXT_LEN / 2, 3.4, {
  anchor: "above",
  color: COL_VEL,
  size: 10,
});

// quota verticale delta(L) al bordo d'uscita
const xDimDelta = 8.8;
line(L, DELTA_L, xDimDelta + 0.12, DELTA_L, {
  stroke: COL_AUX,
  width: 0.5,
  dash: "dashed",
});
arrow(xDimDelta, 0, xDimDelta, DELTA_L, {
  color: "black",
  width: 0.7,
  headLen: 0.16,
  headWidth: 0.085,
  both: true,
});
label("$delta(L)$", xDimDelta + 0.14, DELTA_L / 2, { anchor: "right", size: 10 });
```)
