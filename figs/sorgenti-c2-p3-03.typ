// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_CORE = "#e6e6e6";
const COL_I = "#1f4e8c";
const COL_V = "#8c3824";
const COL_FLUX = "#5b3a8c";

const HEAD = 0.13;
const ST_WIRE = { stroke: COL_MAIN, width: 1.0, cap: "round", join: "miter" };
const ST_TERM = { stroke: COL_MAIN, width: 0.9, fill: "white" };
const ST_I = { stroke: COL_I, width: 0.9, headSize: HEAD };
const ST_V = { stroke: COL_V, width: 0.9, headSize: HEAD };
const ST_FLUX = { stroke: COL_FLUX, width: 0.85, dash: [4.5, 2.5] };
const ST_FLUX_ARR = { stroke: COL_FLUX, width: 0.9, headSize: HEAD };
const ST_LEAK = { stroke: COL_FLUX, width: 0.55, dash: [2.2, 1.8], strokeOpacity: 0.85 };
const ST_LEAK_ARR = { stroke: COL_FLUX, width: 0.65, headSize: HEAD };

// Geometria nucleo ferromagnetico chiuso
const cx0 = 2.20;
const cx1 = 6.40;
const cy0 = 0.0;
const cy1 = 4.20;
const t = 0.78;
const ix0 = cx0 + t;
const ix1 = cx1 - t;
const iy0 = cy0 + t;
const iy1 = cy1 - t;
const xCenter = (cx0 + cx1) / 2;
const yMid = (cy0 + cy1) / 2;

// Geometria avvolgimenti e morsetti
const xTermL = 0.88;
const xTermR = 7.72;
const pitch = 0.34;
const n1 = 6;
const n2 = 5;
const yTop1 = yMid + ((n1 - 1) / 2) * pitch + 0.08;
const yBot1 = yTop1 - (n1 - 0.5) * pitch;
const yTop2 = yMid + ((n2 - 1) / 2) * pitch + 0.08;
const yBot2 = yTop2 - (n2 - 0.5) * pitch;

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
path({ stroke: COL_MAIN, width: 1.0, fill: COL_CORE, fillRule: "evenodd", join: "miter" })
  .moveTo(cx0, cy0).lineTo(cx1, cy0).lineTo(cx1, cy1).lineTo(cx0, cy1).close()
  .moveTo(ix0, iy0).lineTo(ix1, iy0).lineTo(ix1, iy1).lineTo(ix0, iy1).close();

// --- Flusso principale Phi_p nel nucleo ---
const d1 = 0.24;
const d2 = 0.54;
roundedRect(cx0 + d1, cy0 + d1, cx1 - d1, cy1 - d1, 0.28, ST_FLUX);
roundedRect(cx0 + d2, cy0 + d2, cx1 - d2, cy1 - d2, 0.18, ST_FLUX);

arrow([xCenter - 0.22, cy1 - d1], [xCenter + 0.22, cy1 - d1], ST_FLUX_ARR);
arrow([xCenter - 0.22, cy1 - d2], [xCenter + 0.22, cy1 - d2], ST_FLUX_ARR);
arrow([xCenter + 0.22, cy0 + d1], [xCenter - 0.22, cy0 + d1], ST_FLUX_ARR);
arrow([xCenter + 0.22, cy0 + d2], [xCenter - 0.22, cy0 + d2], ST_FLUX_ARR);

// --- Flussi dispersi Phi_d1 e Phi_d2 ---
// Primario (sinistra e finestra)
ellipse(cx0, yMid, 0.40, 1.05, ST_LEAK);
ellipse(cx0 - 0.05, yMid, 0.65, 1.32, ST_LEAK);
ellipse(ix0, yMid, 0.40, 1.05, ST_LEAK);
ellipse(ix0 + 0.05, yMid, 0.65, 1.32, ST_LEAK);

arrow([cx0 - 0.70, yMid + 0.14], [cx0 - 0.70, yMid - 0.14], ST_LEAK_ARR);
arrow([cx0 - 0.40, yMid + 0.14], [cx0 - 0.40, yMid - 0.14], ST_LEAK_ARR);
arrow([ix0 + 0.40, yMid + 0.14], [ix0 + 0.40, yMid - 0.14], ST_LEAK_ARR);
arrow([ix0 + 0.70, yMid + 0.14], [ix0 + 0.70, yMid - 0.14], ST_LEAK_ARR);

// Secondario (finestra e destra)
ellipse(ix1, yMid, 0.40, 0.96, ST_LEAK);
ellipse(ix1 - 0.05, yMid, 0.65, 1.22, ST_LEAK);
ellipse(cx1, yMid, 0.40, 0.96, ST_LEAK);
ellipse(cx1 + 0.05, yMid, 0.65, 1.22, ST_LEAK);

arrow([ix1 - 0.70, yMid + 0.14], [ix1 - 0.70, yMid - 0.14], ST_LEAK_ARR);
arrow([ix1 - 0.40, yMid + 0.14], [ix1 - 0.40, yMid - 0.14], ST_LEAK_ARR);
arrow([cx1 + 0.40, yMid + 0.14], [cx1 + 0.40, yMid - 0.14], ST_LEAK_ARR);
arrow([cx1 + 0.70, yMid + 0.14], [cx1 + 0.70, yMid - 0.14], ST_LEAK_ARR);

// --- Avvolgimento primario (sinistra) ---
line([xTermL, yTop1], [ix0, yTop1], ST_WIRE);
for (let k = 0; k < n1; k++) {
  const yk = yTop1 - k * pitch;
  const yBack = yk - pitch / 2;
  bezier(ix0, yk, ix0 + 0.13, yk, ix0 + 0.13, yBack, ix0, yBack, ST_WIRE);
  if (k < n1 - 1) {
    const yNext = yk - pitch;
    bezier(cx0, yBack, cx0 - 0.13, yBack, cx0 - 0.13, yNext, cx0, yNext, ST_WIRE);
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
  bezier(ix1, yk, ix1 - 0.13, yk, ix1 - 0.13, yBack, ix1, yBack, ST_WIRE);
  if (k < n2 - 1) {
    const yNext = yk - pitch;
    bezier(cx1, yBack, cx1 + 0.13, yBack, cx1 + 0.13, yNext, cx1, yNext, ST_WIRE);
    line([ix1, yNext], [cx1, yNext], ST_WIRE);
  } else {
    line([cx1, yBack], [xTermR, yBack], ST_WIRE);
  }
}

// --- Morsetti, correnti e tensioni ---
circle([xTermL, yTop1], 0.065, ST_TERM);
circle([xTermL, yBot1], 0.065, ST_TERM);
circle([xTermR, yTop2], 0.065, ST_TERM);
circle([xTermR, yBot2], 0.065, ST_TERM);

arrow([0.22, yTop1], [0.72, yTop1], ST_I);
arrow([xTermL, yBot1 + 0.16], [xTermL, yTop1 - 0.16], ST_V);

arrow([7.88, yTop2], [8.38, yTop2], ST_I);
arrow([xTermR, yBot2 + 0.16], [xTermR, yTop2 - 0.16], ST_V);

// --- Etichette ---
label("$i_1$", [0.47, yTop1], { anchor: "above", dy: 0.15, size: 9, color: COL_I });
label("$v_1$", [xTermL, yMid], { anchor: "left", dx: -0.16, size: 9, color: COL_V });
label("$i_2$", [8.13, yTop2], { anchor: "above", dy: 0.15, size: 9, color: COL_I });
label("$v_2$", [xTermR, yMid], { anchor: "right", dx: 0.16, size: 9, color: COL_V });
label("$Phi_p$", [xCenter, cy0], { anchor: "below", dy: -0.16, size: 9, color: COL_FLUX });
label("$Phi_(d 1)$", [1.68, 3.46], { anchor: "above-left", dx: -0.05, dy: 0.08, size: 9, color: COL_FLUX });
label("$Phi_(d 2)$", [6.92, 3.38], { anchor: "above-right", dx: 0.05, dy: 0.08, size: 9, color: COL_FLUX });
```)
