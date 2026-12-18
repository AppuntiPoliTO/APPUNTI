// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_CORE = "#e6e6e6";
const COL_I = "#1f4e8c";
const COL_FLUX = "#5b3a8c";

const ST_WIRE = { stroke: COL_MAIN, width: 1.0, cap: "round", join: "miter" };
const ST_COMP = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_FLUX_DASH = { stroke: COL_FLUX, width: 0.55, dash: [3.2, 2.2] };
const ST_FLUX_ARR = { stroke: COL_FLUX, width: 0.9, headSize: 0.14 };
const ST_I_ARR = { stroke: COL_I, width: 0.9, headSize: 0.14 };

// Geometria nucleo a C (sinistra)
const xTerm = 0.0;
const cx0 = 0.75;
const cw = 2.60;
const ch = 3.10;
const cx1 = cx0 + cw;
const cy0 = 0.0;
const cy1 = ch;
const t = 0.65;
const ix0 = cx0 + t;
const ix1 = cx1 - t;
const iy0 = cy0 + t;
const iy1 = cy1 - t;
const yMid = ch / 2;
const gapH = 0.36;
const gy0 = yMid - gapH / 2;
const gy1 = yMid + gapH / 2;

// Linea media del nucleo
const mx0 = cx0 + t / 2;
const mx1 = cx1 - t / 2;
const my0 = cy0 + t / 2;
const my1 = cy1 - t / 2;

// Avvolgimento di N spire
const nTurns = 4;
const pitch = 0.36;
const yTopLead = yMid + 1.5 * pitch + 0.09;
const yBotLead = yTopLead - nTurns * pitch;

// Circuito equivalente (destra)
const rx0 = 6.50;
const rx1 = 8.50;
const ry0 = 0.15;
const ry1 = 2.95;
const rxMid = (rx0 + rx1) / 2;
const rGen = 0.30;
const resL = 0.80;
const resW = 0.28;
const rPhi = 0.48;

// --- Nucleo ferromagnetico a C con traferro ---
polygon([
  [cx1, gy1], [cx1, cy1], [cx0, cy1], [cx0, cy0],
  [cx1, cy0], [cx1, gy0], [ix1, gy0], [ix1, iy0],
  [ix0, iy0], [ix0, iy1], [ix1, iy1], [ix1, gy1]
], { stroke: COL_MAIN, width: 1.0, fill: COL_CORE, join: "miter" });

// --- Linea media tratteggiata e frecce del flusso ---
const mxMid = (mx0 + mx1) / 2;
rect(mx0, my0, mx1 - mx0, my1 - my0, ST_FLUX_DASH);
arrow([mxMid - 0.28, my1], [mxMid + 0.28, my1], ST_FLUX_ARR);
arrow([mx1, gy1 + 0.06], [mx1, gy0 - 0.06], ST_FLUX_ARR);
arrow([mxMid + 0.28, my0], [mxMid - 0.28, my0], ST_FLUX_ARR);

// Quota traferro l_t sul lato destro del nucleo
line([cx1 + 0.06, gy1], [cx1 + 0.24, gy1], { stroke: COL_MAIN, width: 0.5 });
line([cx1 + 0.06, gy0], [cx1 + 0.24, gy0], { stroke: COL_MAIN, width: 0.5 });
arrow([cx1 + 0.16, gy0], [cx1 + 0.16, gy1], { head: "both", stroke: COL_MAIN, width: 0.5, headSize: 0.09 });

// --- Avvolgimento sulla colonna sinistra ---
line([xTerm, yTopLead], [ix0, yTopLead], ST_WIRE);
for (let k = 0; k < nTurns; k++) {
  const yk = yTopLead - k * pitch;
  const yBack = yk - pitch / 2;
  bezier(ix0, yk, ix0 + 0.14, yk, ix0 + 0.14, yBack, ix0, yBack, ST_WIRE);
  if (k < nTurns - 1) {
    const yNext = yk - pitch;
    bezier(cx0, yBack, cx0 - 0.14, yBack, cx0 - 0.14, yNext, cx0, yNext, ST_WIRE);
    line([cx0, yNext], [ix0, yNext], ST_WIRE);
  } else {
    line([cx0, yBack], [xTerm, yBack], ST_WIRE);
  }
}

// Morsetti e corrente I
circle([xTerm, yTopLead], 0.065, ST_COMP);
circle([xTerm, yTopLead - (nTurns - 0.5) * pitch], 0.065, ST_COMP);
arrow([0.16, yTopLead], [0.56, yTopLead], ST_I_ARR);

// --- Freccia di equivalenza centrale ---
polygon([
  [4.27, yMid + 0.13], [4.92, yMid + 0.13], [4.92, yMid + 0.26],
  [5.22, yMid],
  [4.92, yMid - 0.26], [4.92, yMid - 0.13], [4.27, yMid - 0.13]
], { stroke: COL_MAIN, width: 0.95, fill: "white", join: "miter" });

// --- Circuito magnetico equivalente ---
rect(rx0, ry0, rx1 - rx0, ry1 - ry0, ST_WIRE);

// Generatore di f.m.m. NI
circle([rx0, yMid], rGen, ST_COMP);
label("$+$", [rx0, yMid + 0.13], { anchor: "center", size: 8.5, color: COL_FLUX });
label("$-$", [rx0, yMid - 0.13], { anchor: "center", size: 8.5, color: COL_FLUX });

// Riluttanza del ferro R_f (in serie, ramo superiore)
rect(rxMid - resL / 2, ry1 - resW / 2, resL, resW, ST_COMP);

// Riluttanza del traferro R_t (in serie, ramo destro)
rect(rx1 - resW / 2, yMid - resL / 2, resW, resL, ST_COMP);

// Flusso circolante Phi
arcArrow(rxMid, yMid, rPhi, 145, -135, ST_FLUX_ARR);

// --- Etichette ---
label("$I$", [0.36, yTopLead], { anchor: "above", dy: 0.16, size: 9, color: COL_I });
label("$Phi$", [mxMid, cy1], { anchor: "above", dy: 0.12, size: 9, color: COL_FLUX });
label("$l_t$", [cx1 + 0.24, yMid], { anchor: "right", dx: 0.08, size: 8.5, color: COL_MAIN });
label("$N$", [ix0 + 0.26, yMid], { anchor: "right", size: 9, color: COL_MAIN });
label("$N I$", [rx0 - rGen, yMid], { anchor: "left", dx: -0.16, size: 9, color: COL_FLUX });
label("$cal(R)_f$", [rxMid, ry1 + resW / 2], { anchor: "above", dy: 0.16, size: 9, color: COL_MAIN });
label("$cal(R)_t$", [rx1 + resW / 2, yMid], { anchor: "right", dx: 0.16, size: 9, color: COL_MAIN });
label("$Phi$", [rxMid, yMid], { anchor: "center", size: 9, color: COL_FLUX });
```)
