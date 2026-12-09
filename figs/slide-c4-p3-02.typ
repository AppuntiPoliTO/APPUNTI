// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili condivisi ---
const COL_BLK = "#000000";
const COL_CUR = "#1f4e8c";
const COL_VOL = "#8c3824";
const COL_AUX = "#666666";

const HEAD = 0.12;
const H_ANG = 24;
const LBL_SIZE = 9;

const ST_WIRE = { stroke: COL_BLK, width: 1.0 };
const ST_COMP = { stroke: COL_BLK, width: 1.0, fill: "white" };
const ST_TERM = { stroke: COL_BLK, width: 1.0, fill: "white" };
const ST_DASH = { stroke: COL_AUX, width: 0.5, dash: "dashed" };
const ST_CAP_DASH = { stroke: COL_AUX, width: 0.9, dash: "dashed" };
const ST_CURR = { stroke: COL_CUR, width: 0.9, headSize: HEAD, headAngle: H_ANG };
const ST_VOLT = { stroke: COL_VOL, width: 0.9, headSize: HEAD, headAngle: H_ANG };

// --- Quote di layout ---
const yBot = 0.55;
const yTop = 2.55;
const yMid = (yTop + yBot) / 2;

const xIn = 1.05;
const xZ = 2.15;
const wZ = 0.80;
const hZ = 0.36;

const xCap = 3.70;
const capW = 0.56;
const capGap = 0.20;

const xV = 4.95;
const xLoad2 = 5.95;
const xLoad1 = 7.35;
const wLoad = 0.40;
const hLoad = 0.86;

// --- Condensatore tratteggiato C in parallelo a V (livello 1) ---
line(xCap, yTop, xCap, yMid + capGap / 2, ST_DASH);
line(xCap, yMid - capGap / 2, xCap, yBot, ST_DASH);
line(xCap - capW / 2, yMid + capGap / 2, xCap + capW / 2, yMid + capGap / 2, ST_CAP_DASH);
line(xCap - capW / 2, yMid - capGap / 2, xCap + capW / 2, yMid - capGap / 2, ST_CAP_DASH);

// --- Conduttori principali ---
line(xIn, yTop, xLoad1, yTop, ST_WIRE);
line(xIn, yBot, xLoad1, yBot, ST_WIRE);
line(xLoad2, yTop, xLoad2, yBot, ST_WIRE);
line(xLoad1, yTop, xLoad1, yBot, ST_WIRE);

// --- Componenti (impedenza serie e due carichi in parallelo) ---
rect(xZ - wZ / 2, yTop - hZ / 2, wZ, hZ, ST_COMP);
rect(xLoad2 - wLoad / 2, yMid - hLoad / 2, wLoad, hLoad, ST_COMP);
rect(xLoad1 - wLoad / 2, yMid - hLoad / 2, wLoad, hLoad, ST_COMP);

// --- Morsetti di ingresso e nodi ---
circle(xIn, yTop, 0.055, ST_TERM);
circle(xIn, yBot, 0.055, ST_TERM);
circle(xCap, yTop, 0.045, { fill: COL_AUX, stroke: null });
circle(xCap, yBot, 0.045, { fill: COL_AUX, stroke: null });
circle(xLoad2, yTop, 0.045, { fill: COL_BLK, stroke: null });
circle(xLoad2, yBot, 0.045, { fill: COL_BLK, stroke: null });

// --- Frecce di corrente (#1f4e8c) ---
const xIp0 = 2.75;
const xIp1 = 3.35;
arrow([xIp0, yTop + 0.16], [xIp1, yTop + 0.16], ST_CURR);

const xIt0 = 4.10;
const xIt1 = 4.70;
arrow([xIt0, yTop + 0.16], [xIt1, yTop + 0.16], ST_CURR);

// --- Frecce di tensione (#8c3824) ---
const rArc = 1.48;
const eCx = xIn + 1.25;
arcArrow(eCx, yMid, rArc, 214, 146, ST_VOLT);

const vCx = xV + 1.25;
arcArrow(vCx, yMid, rArc, 214, 146, ST_VOLT);

// --- Etichette ---
label("$overline(E)$", [eCx - rArc, yMid], {
  anchor: "left", dx: -0.15, size: LBL_SIZE, color: COL_VOL
});
label("$overline(Z)$", [xZ, yTop + hZ / 2], {
  anchor: "above", dy: 0.15, size: LBL_SIZE, color: COL_BLK
});
label("$overline(I)'_T$", [(xIp0 + xIp1) / 2, yTop + 0.16], {
  anchor: "above", dy: 0.15, size: LBL_SIZE, color: COL_CUR
});
label("$C$", [xCap - capW / 2, yMid], {
  anchor: "left", dx: -0.15, size: LBL_SIZE, color: COL_AUX
});
label("$overline(I)_T$", [(xIt0 + xIt1) / 2, yTop + 0.16], {
  anchor: "above", dy: 0.15, size: LBL_SIZE, color: COL_CUR
});
label("$overline(V)$", [vCx - rArc, yMid], {
  anchor: "left", dx: -0.15, size: LBL_SIZE, color: COL_VOL
});
label("$P_2, Q_2$", [xLoad2, yBot], {
  anchor: "below", dy: -0.16, size: LBL_SIZE, color: COL_BLK
});
label("$P_1, cos phi.alt_1$", [xLoad1 + wLoad / 2, yMid + 0.16], {
  anchor: "right", dx: 0.16, size: LBL_SIZE, color: COL_BLK
});
label("(induttivo)", [xLoad1 + wLoad / 2, yMid - 0.16], {
  anchor: "right", dx: 0.16, size: 8.5, color: COL_BLK
});
```)
