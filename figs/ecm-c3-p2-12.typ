// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Stili monocromatici per flowchart ---
const ST_BOX = { stroke: "black", width: 0.8, fill: "#f7f7f7" };
const ST_DEC = { stroke: "black", width: 0.85, fill: "#ebebeb" };
const ST_LOOP = { stroke: "black", width: 0.8, fill: "white" };
const ST_END = { stroke: "black", width: 1.0, fill: "#ececec" };
const ST_FLOW = { stroke: "black", width: 0.75, headSize: 0.14, headAngle: 22 };
const ST_LINE = { stroke: "black", width: 0.75 };

function drawBox(cx, cy, w, h, textStr, opts = ST_BOX, sz = 7.4) {
  rect(cx - w / 2, cy - h / 2, w, h, opts);
  label(textStr, [cx, cy], { anchor: "center", size: sz });
}

function drawDiamond(cx, cy, hw, hh, textStr, sz = 7.6) {
  polygon([
    [cx, cy + hh],
    [cx + hw, cy],
    [cx, cy - hh],
    [cx - hw, cy]
  ], ST_DEC);
  label(textStr, [cx, cy], { anchor: "center", size: sz });
}

const cx = 0;
const Wb = 8.9;

// 1. Specifiche
const y1 = 8.40;
drawBox(cx, y1, Wb, 0.72, "1. *Specifiche:* potenza $P$, velocità $omega_1$, rapporto $tau$, interasse $I$, materiali");

// 2. Diametri primitivi preliminari
const y2 = 7.12;
drawBox(cx, y2, Wb, 0.92, "#align(center)[2. *Diametri primitivi preliminari:* $D_1$ da verifica albero a torsione, \\ $D_2 = i D_1$ e verifica compatibilità con l'interasse $I$]");
arrow([cx, y1 - 0.36], [cx, y2 + 0.46], ST_FLOW);

// 3. Azioni sul dente
const y3 = 5.82;
drawBox(cx, y3, Wb, 0.74, "3. *Azioni sul dente:* coppia $M_1 = P / omega_1$ e forze $F_t = 2 M_1 / D_1$ (con $F_r, F_a$)");
arrow([cx, y2 - 0.46], [cx, y3 + 0.37], ST_FLOW);

// 4. Dentatura di tentativo
const y4 = 4.44;
drawBox(cx, y4, Wb, 0.96, '#align(center)[4. *Dentatura di tentativo:* scegli $alpha$, $z_(1,"min")$ (no interferenza), \\ modulo $m$ unificato e rapporto di fascia $psi_b = b / m in [9, 14]$]');
arrow([cx, y3 - 0.37], [cx, y4 + 0.48], ST_FLOW);

// 5. Decisione Flessione
const yD1 = 2.66;
const hw = 2.85;
const hh = 0.80;
drawDiamond(cx, yD1, hw, hh, '#align(center)[Verifica *flessione*? \\ $sigma_("max,fatica") <= sigma_("amm,fatica")$]');
arrow([cx, y4 - 0.48], [cx, yD1 + hh], ST_FLOW);

// 6. Decisione Pitting
const yD2 = 0.56;
drawDiamond(cx, yD2, hw, hh, '#align(center)[Verifica *pitting*? \\ $sigma_("max,usura") <= sigma_("amm,contatto")$]');
arrow([cx, yD1 - hh], [cx, yD2 + hh], ST_FLOW);
label("*Sì*", [cx - 0.24, (yD1 - hh + yD2 + hh) / 2], { anchor: "center", size: 7.6 });

// 7. Output finale
const yEnd = -1.16;
drawBox(cx, yEnd, Wb, 0.82, "5. *Geometria definitiva* ($m, z_1, z_2, b$) $arrow.r$ *Calcolo alberi e cuscinetti*", ST_END);
arrow([cx, yD2 - hh], [cx, yEnd + 0.41], ST_FLOW);
label("*Sì*", [cx - 0.24, (yD2 - hh + yEnd + 0.41) / 2], { anchor: "center", size: 7.6 });

// Ramo No + retroazione correttiva a destra
const xLoop = 6.05;
const wLoop = 3.10;
const hLoop = 1.65;
const yLoop = 1.61;

line([cx + hw, yD1], [xLoop, yD1], ST_LINE);
arrow([xLoop, yD1], [xLoop, yLoop + hLoop / 2], ST_FLOW);
label("*No*", [cx + hw + 0.36, yD1 + 0.16], { anchor: "center", size: 7.6 });

line([cx + hw, yD2], [xLoop, yD2], ST_LINE);
arrow([xLoop, yD2], [xLoop, yLoop - hLoop / 2], ST_FLOW);
label("*No*", [cx + hw + 0.36, yD2 + 0.16], { anchor: "center", size: 7.6 });

drawBox(xLoop, yLoop, wLoop, hLoop,
  "#align(left)[*Azione correttiva:* \\ 1. Aumenta larghezza $b$ \\ 2. Aumenta modulo $m$ \\ 3. Materiale più resistente]",
  ST_LOOP, 7.6);

const xRet = xLoop + wLoop / 2 + 0.42;
polyline([
  [xLoop + wLoop / 2, yLoop],
  [xRet, yLoop],
  [xRet, y4]
], ST_LINE);
arrow([xRet, y4], [cx + Wb / 2, y4], ST_FLOW);
```)