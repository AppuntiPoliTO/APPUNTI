// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_CORE_STROKE = "#222222";
const COL_CORE = "#eef0f3";
const COL_I = "#1f4e8c";
const COL_V = "#8c3824";
const COL_FLUX = "#5b3a8c";
const COL_LEAK = "#16796f";

const HEAD = 0.14;
const ST_WIRE = { stroke: COL_MAIN, width: 1.3, cap: "round", join: "miter" };
const ST_TERM = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_I = { stroke: COL_I, width: 1.0, headSize: HEAD };
const ST_V = { stroke: COL_V, width: 1.0, headSize: HEAD };
const ST_FLUX = { stroke: COL_FLUX, width: 1.2, dash: [5.5, 3.0] };
const ST_FLUX_ARR = { stroke: COL_FLUX, width: 1.2, headSize: HEAD };
const ST_LEAK = { stroke: COL_LEAK, width: 0.85, dash: [3.0, 2.2] };
const ST_LEAK_ARR = { stroke: COL_LEAK, width: 0.9, headSize: 0.12 };

// Geometria nucleo ferromagnetico chiuso
const cx0 = 2.30;
const cx1 = 7.10;
const cy0 = 0.0;
const cy1 = 4.60;
const t = 0.84;
const ix0 = cx0 + t;
const ix1 = cx1 - t;
const iy0 = cy0 + t;
const iy1 = cy1 - t;
const xCenter = (cx0 + cx1) / 2;
const yMid = (cy0 + cy1) / 2;

// Geometria avvolgimenti e morsetti (centrati verticalmente)
const xTermL = 0.85;
const xTermR = 8.55;
const pitch = 0.34;
const n1 = 6;
const n2 = 5;
const yTop1 = yMid + ((n1 - 0.5) / 2) * pitch;
const yBot1 = yMid - ((n1 - 0.5) / 2) * pitch;
const yTop2 = yMid + ((n2 - 0.5) / 2) * pitch;
const yBot2 = yMid - ((n2 - 0.5) / 2) * pitch;

// Helper rettangolo arrotondato
function roundedRect(x0, y0, x1, y1, r, opts) {
  path(opts)
    .moveTo(x0 + r, y0)
    .lineTo(x1 - r, y0)
    .arc(x1 - r, y0 + r, r, -90, 0)
    .lineTo(x1, y1 - r)
    .arc(x1 - r, y1 - r, r, 0, 90)
    .lineTo(x0 + r, y1)
    .arc(x0 + r, y1 - r, r, 90, 180)
    .lineTo(x0, y0 + r)
    .arc(x0 + r, y0 + r, r, 180, 270)
    .close();
}

// --- Nucleo ferromagnetico ---
path({ stroke: COL_CORE_STROKE, width: 0.95, fill: COL_CORE, fillRule: "evenodd", join: "miter" })
  .moveTo(cx0, cy0).lineTo(cx1, cy0).lineTo(cx1, cy1).lineTo(cx0, cy1).close()
  .moveTo(ix0, iy0).lineTo(ix1, iy0).lineTo(ix1, iy1).lineTo(ix0, iy1).close();

// --- Flusso principale Phi_p (linea singola lungo l'asse del nucleo) ---
const dMid = t / 2;
roundedRect(cx0 + dMid, cy0 + dMid, cx1 - dMid, cy1 - dMid, 0.28, ST_FLUX);

arrow([xCenter - 0.28, cy1 - dMid], [xCenter + 0.28, cy1 - dMid], ST_FLUX_ARR);
arrow([xCenter + 0.28, cy0 + dMid], [xCenter - 0.28, cy0 + dMid], ST_FLUX_ARR);

// --- Flussi dispersi Phi_d1 e Phi_d2 (separati dall'asse di Phi_p) ---
const rxLeak = 0.42;
const xOffLeak = 0.18;
const ryLeak1 = 1.22;
const ryLeak2 = 1.06;

// Primario (esterno a sinistra e interno nella finestra)
ellipse(cx0 - xOffLeak, yMid, rxLeak, ryLeak1, ST_LEAK);
ellipse(ix0 + xOffLeak, yMid, rxLeak, ryLeak1, ST_LEAK);
arrow([cx0 - xOffLeak - rxLeak, yMid + 0.18], [cx0 - xOffLeak - rxLeak, yMid - 0.18], ST_LEAK_ARR);
arrow([ix0 + xOffLeak + rxLeak, yMid + 0.18], [ix0 + xOffLeak + rxLeak, yMid - 0.18], ST_LEAK_ARR);

// Secondario (interno nella finestra e esterno a destra)
ellipse(ix1 - xOffLeak, yMid, rxLeak, ryLeak2, ST_LEAK);
ellipse(cx1 + xOffLeak, yMid, rxLeak, ryLeak2, ST_LEAK);
arrow([ix1 - xOffLeak - rxLeak, yMid + 0.18], [ix1 - xOffLeak - rxLeak, yMid - 0.18], ST_LEAK_ARR);
arrow([cx1 + xOffLeak + rxLeak, yMid + 0.18], [cx1 + xOffLeak + rxLeak, yMid - 0.18], ST_LEAK_ARR);

// --- Avvolgimento primario (sinistra) ---
line([xTermL, yTop1], [ix0, yTop1], ST_WIRE);
for (let k = 0; k < n1; k++) {
  const yk = yTop1 - k * pitch;
  const yBack = yk - pitch / 2;
  bezier(ix0, yk, ix0 + 0.14, yk, ix0 + 0.14, yBack, ix0, yBack, ST_WIRE);
  if (k < n1 - 1) {
    const yNext = yk - pitch;
    bezier(cx0, yBack, cx0 - 0.14, yBack, cx0 - 0.14, yNext, cx0, yNext, ST_WIRE);
    line([cx0, yNext], [ix0, yNext], ST_WIRE);
  } else {
    line([cx0, yBack], [xTermL, yBack], ST_WIRE);
  }
}

// --- Avvolgimento secondario (destra) ---
line([ix1, yTop2], [xTermR, yTop2], ST_WIRE);
for (let k = 0; k < n2; k++) {
  const yk = yTop2 - k * pitch;
  const yBack = yk - pitch / 2;
  bezier(ix1, yk, ix1 - 0.14, yk, ix1 - 0.14, yBack, ix1, yBack, ST_WIRE);
  if (k < n2 - 1) {
    const yNext = yk - pitch;
    bezier(cx1, yBack, cx1 + 0.14, yBack, cx1 + 0.14, yNext, cx1, yNext, ST_WIRE);
    line([ix1, yNext], [cx1, yNext], ST_WIRE);
  } else {
    line([cx1, yBack], [xTermR, yBack], ST_WIRE);
  }
}

// --- Morsetti, correnti e tensioni ---
circle([xTermL, yTop1], 0.07, ST_TERM);
circle([xTermL, yBot1], 0.07, ST_TERM);
circle([xTermR, yTop2], 0.07, ST_TERM);
circle([xTermR, yBot2], 0.07, ST_TERM);

arrow([0.15, yTop1], [0.67, yTop1], ST_I);
arrow([xTermL, yBot1 + 0.16], [xTermL, yTop1 - 0.16], ST_V);

arrow([8.73, yTop2], [9.25, yTop2], ST_I);
arrow([xTermR, yBot2 + 0.16], [xTermR, yTop2 - 0.16], ST_V);

// --- Etichette ---
label("$i_1$", [0.41, yTop1], { anchor: "above", dy: 0.14, size: 10, color: COL_I });
label("$v_1$", [xTermL, yMid], { anchor: "left", dx: -0.16, size: 10, color: COL_V });
label("$i_2$", [8.99, yTop2], { anchor: "above", dy: 0.14, size: 10, color: COL_I });
label("$v_2$", [xTermR, yMid], { anchor: "right", dx: 0.16, size: 10, color: COL_V });
label("$Phi_p$", [xCenter, cy1], { anchor: "above", dy: 0.14, size: 10, color: COL_FLUX });
label("$Phi_(d 1)$", [cx0 - 0.42, yMid + ryLeak1], { anchor: "above-left", dx: -0.04, dy: 0.08, size: 10, color: COL_LEAK });
label("$Phi_(d 2)$", [cx1 + 0.42, yMid + ryLeak2], { anchor: "above-right", dx: 0.04, dy: 0.08, size: 10, color: COL_LEAK });
```)
