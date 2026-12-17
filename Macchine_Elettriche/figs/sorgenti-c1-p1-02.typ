// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const RxOut = 1.95;
const RyOut = 2.75;
const xHole = 0.22;
const RxIn = 0.42;
const RyIn = 1.48;

const xLine = 0.0;
const RxLine = 1.15;
const RyLine = 2.12;

const yS2 = -0.15;
const x2L = -RxOut * Math.sqrt(1 - (yS2 / RyOut) ** 2);
const x2R = xHole - RxIn * Math.sqrt(1 - (yS2 / RyIn) ** 2);
const cx2 = (x2L + x2R) / 2;
const rx2 = (x2R - x2L) / 2;
const ry2 = 0.34;

const yS1 = -0.35;
const x1L = xHole + RxIn * Math.sqrt(1 - (yS1 / RyIn) ** 2);
const x1R = RxOut * Math.sqrt(1 - (yS1 / RyOut) ** 2);
const cx1 = (x1L + x1R) / 2;
const rx1 = (x1R - x1L) / 2;
const ry1 = 0.27;

const xB2 = xLine - RxLine * Math.sqrt(1 - (yS2 / RyLine) ** 2);
const xB1 = xLine + RxLine * Math.sqrt(1 - (yS1 / RyLine) ** 2);
const pB2 = [xB2, yS2];
const pB1 = [xB1, yS1];

const C_BLACK = "#000000";
const C_FIELD = "#5b3a8c";
const C_TUBE = "#e6e6e6";
const C_SEC = "#d0e1f9";
const HEAD_SIZE = 0.13;

// --- Helper geometrici ---
function addEllipseToPath(p, cx, cy, rx, ry) {
  const k = 0.55228475;
  const kx = rx * k;
  const ky = ry * k;
  p.moveTo(cx + rx, cy)
    .curveTo(cx + rx, cy + ky, cx + kx, cy + ry, cx, cy + ry)
    .curveTo(cx - kx, cy + ry, cx - rx, cy + ky, cx - rx, cy)
    .curveTo(cx - rx, cy - ky, cx - kx, cy - ry, cx, cy - ry)
    .curveTo(cx + kx, cy - ry, cx + rx, cy - ky, cx + rx, cy)
    .close();
}

function drawSection(cx, cy, rx, ry) {
  ellipse(cx, cy, rx, ry, { fill: C_SEC, fillOpacity: 0.88, stroke: null });
  parametric(t => [cx + rx * Math.cos(t), cy + ry * Math.sin(t)], 0, Math.PI, {
    samples: 60, stroke: C_BLACK, width: 0.55, dash: "densely-dashed"
  });
  parametric(t => [cx + rx * Math.cos(t), cy + ry * Math.sin(t)], Math.PI, 2 * Math.PI, {
    samples: 60, stroke: C_BLACK, width: 0.8
  });
}

// --- Livello 1: tubo di flusso chiuso ---
const tube = path({ fill: C_TUBE, fillRule: "evenodd", stroke: C_BLACK, width: 1.0 });
addEllipseToPath(tube, 0, 0, RxOut, RyOut);
addEllipseToPath(tube, xHole, 0, RxIn, RyIn);

// --- Livello 2: linea di induzione interna tratteggiata ---
ellipse(xLine, 0, RxLine, RyLine, {
  stroke: C_FIELD, width: 0.9, dash: "dashed", fill: null
});

// --- Livello 3: sezioni ortogonali S1 e S2 ---
drawSection(cx2, yS2, rx2, ry2);
drawSection(cx1, yS1, rx1, ry1);

// --- Livello 4: vettori B1 e B2 ---
circle(pB1, 0.055, { fill: C_FIELD, stroke: null });
arrow(pB1, [pB1[0], pB1[1] + 1.15], {
  stroke: C_FIELD, width: 0.95, headSize: HEAD_SIZE, headAngle: 25
});

circle(pB2, 0.055, { fill: C_FIELD, stroke: null });
arrow(pB2, [pB2[0], pB2[1] - 0.85], {
  stroke: C_FIELD, width: 0.95, headSize: HEAD_SIZE, headAngle: 25
});

// --- Livello 5: linee di richiamo ---
const pInd = [xLine + RxLine * Math.cos(rad(60)), RyLine * Math.sin(rad(60))];
polyline([pInd, [1.25, 2.45], [1.90, 2.45]], {
  stroke: C_FIELD, width: 0.5
});

const pCont = [RxOut * Math.cos(rad(-36)), RyOut * Math.sin(rad(-36))];
polyline([pCont, [2.15, -2.15], [2.60, -2.15]], {
  stroke: C_BLACK, width: 0.5
});

// --- Livello 6: etichette ---
label("$S_2$", [-0.65, yS2], { anchor: "center", size: 9, color: C_BLACK });
label("$S_1$", [1.54, yS1], { anchor: "center", size: 9, color: C_BLACK });

label("$B_1$", [pB1[0], pB1[1] + 0.72], {
  anchor: "right", dx: 0.14, size: 9, color: C_FIELD
});
label("$B_2$", [pB2[0], pB2[1] - 0.68], {
  anchor: "right", dx: 0.14, size: 9, color: C_FIELD
});

label("linea di induzione", [1.90, 2.45], {
  anchor: "right", dx: 0.14, size: 9, color: C_FIELD
});
label("contorno $c$", [2.60, -2.15], {
  anchor: "right", dx: 0.14, size: 9, color: C_BLACK
});
```)
