// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
// Analogia idrodinamica: (a) sezione rettangolare a x b; (b) sezione aperta a parete sottile
const ST_WALL      = { stroke: "#1e293b", width: 1.35, fill: "#f4f5f7", join: "miter" };
const ST_FLOW      = { stroke: "#1d5b8a", width: 0.95, fill: null };
const ST_FLOW_ARR  = { stroke: "#1d5b8a", width: 1.05, headSize: 0.125, headAngle: 24 };
const ST_TAU_FILL  = { stroke: "#1d5b8a", width: 0.95, fill: "#dbeafe" };
const ST_HATCH     = { stroke: "#60a5fa", width: 0.45 };
const ST_HATCH_MAX = { stroke: "#1d5b8a", width: 1.0 };
const ST_MT        = { stroke: "#8c1d34", width: 1.25, headSize: 0.14, headAngle: 23 };
const ST_DIM       = { stroke: "#334155", width: 0.6, head: "both", headSize: 0.10, headAngle: 22 };
const ST_DIM_ONE   = { stroke: "#334155", width: 0.6, headSize: 0.10, headAngle: 22 };
const ST_EXT       = { stroke: "#94a3b8", width: 0.45 };
const ST_LEAD      = { stroke: "#64748b", width: 0.55 };
const ST_DIV       = { stroke: "#64748b", width: 0.75, dash: [2.5, 2] };

// =========================================================================
// PANNELLO (a): Sezione rettangolare (a >= b)
// =========================================================================
const cxA = -3.30;
const cyA = -0.10;
const b = 1.44;
const a = 2.40;
const xL = cxA - b / 2, xR = cxA + b / 2;
const yB = cyA - a / 2, yT = cyA + a / 2;

// 1) Lobi di distribuzione di tau sul lato lungo (tau_max) e sul lato corto (tau_B < tau_max)
const hMax = 0.56;
const ptsR = [];
for (let i = 0; i <= 40; i++) {
  const u = -1 + (2 * i) / 40;
  const dx = hMax * (1 - Math.pow(Math.abs(u), 2.5));
  ptsR.push([xR + dx, cyA + u * (a / 2)]);
}
polygon(ptsR, ST_TAU_FILL);
for (const u of [-0.75, -0.5, -0.25, 0, 0.25, 0.5, 0.75]) {
  const dx = hMax * (1 - Math.pow(Math.abs(u), 2.5));
  const y = cyA + u * (a / 2);
  line([xR, y], [xR + dx, y], u === 0 ? ST_HATCH_MAX : ST_HATCH);
}

const hTop = 0.28;
const ptsT = [];
for (let i = 0; i <= 32; i++) {
  const u = -1 + (2 * i) / 32;
  const dy = hTop * (1 - Math.pow(Math.abs(u), 2.2));
  ptsT.push([cxA + u * (b / 2), yT + dy]);
}
polygon(ptsT, ST_TAU_FILL);
for (const u of [-0.65, -0.32, 0, 0.32, 0.65]) {
  const dy = hTop * (1 - Math.pow(Math.abs(u), 2.2));
  const x = cxA + u * (b / 2);
  line([x, yT], [x, yT + dy], u === 0 ? ST_HATCH_MAX : ST_HATCH);
}

// 2) Contorno della sezione rettangolare (sopra i lobi per bordo netto)
rect(xL, yB, b, a, ST_WALL);

// 3) Linee di flusso idrodinamiche (superellissi: rettangolari arrotondate fuori, ovali al centro)
function superEllipse(cx, cy, hw, hh, exp, style) {
  const N = 84;
  let p = path(style);
  for (let i = 0; i < N; i++) {
    const th = (2 * Math.PI * i) / N;
    const ct = Math.cos(th), st = Math.sin(th);
    const x = cx + hw * Math.sign(ct) * Math.pow(Math.abs(ct), 2 / exp);
    const y = cy + hh * Math.sign(st) * Math.pow(Math.abs(st), 2 / exp);
    p = (i === 0) ? p.moveTo(x, y) : p.lineTo(x, y);
  }
  p.close();
}

const hw0 = (b / 2) * 0.84, hh0 = (a / 2) * 0.84;
superEllipse(cxA, cyA, hw0, hh0, 4.6, ST_FLOW);
superEllipse(cxA, cyA, (b / 2) * 0.58, (a / 2) * 0.58, 2.5, ST_FLOW);

// Frecce di verso ESATTAMENTE sulla linea di flusso esterna (senso antiorario)
arrow([cxA + hw0, cyA - 0.12], [cxA + hw0, cyA + 0.14], ST_FLOW_ARR);
arrow([cxA - hw0, cyA + 0.12], [cxA - hw0, cyA - 0.14], ST_FLOW_ARR);
arrow([cxA + 0.12, cyA + hh0], [cxA - 0.14, cyA + hh0], ST_FLOW_ARR);
arrow([cxA - 0.12, cyA - hh0], [cxA + 0.14, cyA - hh0], ST_FLOW_ARR);

// 4) Punti notevoli e etichette di tensione
circle([cxA, cyA], 0.045, { fill: "#1e293b", stroke: null });
label("$tau = 0$", [cxA, cyA - 0.27], { anchor: "center", size: 8.0, color: "#1e293b" });

circle([xR, cyA], 0.046, { fill: "#1d5b8a", stroke: null });
label("$tau_\"max\"$", [xR + hMax + 0.42, cyA], { anchor: "center", size: 9.0, color: "#1d5b8a" });
label("$tau_B$", [cxA, yT + hTop + 0.19], { anchor: "center", size: 8.6, color: "#1d5b8a" });

for (const [px, py] of [[xL, yT], [xR, yT], [xL, yB], [xR, yB]]) {
  circle([px, py], 0.042, { fill: "#475569", stroke: null });
}
line([xR + 0.05, yT + 0.05], [xR + 0.44, yT + 0.34], ST_LEAD);
line([xR + 0.44, yT + 0.34], [xR + 0.64, yT + 0.34], ST_LEAD);
label("$tau = 0$", [xR + 1.10, yT + 0.40], { anchor: "center", size: 7.6, color: "#475569" });
label("(spigoli)", [xR + 1.10, yT + 0.16], { anchor: "center", size: 7.6, color: "#475569" });

// 5) Momento torcente Mt (antiorario)
arcArrow(cxA, 1.98, 0.24, -25, 215, ST_MT);
label("$M_t$", [cxA + 0.46, 2.00], { anchor: "center", size: 9.2, color: "#8c1d34" });

// 6) Quote a e b completamente libere da sovrapposizioni
line([xL, yB], [xL, yB - 0.44], ST_EXT);
line([xR, yB], [xR, yB - 0.44], ST_EXT);
arrow([xL, yB - 0.32], [xR, yB - 0.32], ST_DIM);
label("$b$", [cxA, yB - 0.58], { anchor: "center", size: 9.2 });

line([xL, yB], [xL - 0.62, yB], ST_EXT);
line([xL, yT], [xL - 0.62, yT], ST_EXT);
arrow([xL - 0.48, yB], [xL - 0.48, yT], ST_DIM);
label("$a$", [xL - 0.72, cyA], { anchor: "center", size: 9.2 });

label("(a) Sezione rettangolare ($a gt.eq b$)", [-3.10, -2.42], { anchor: "center", size: 8.8 });

// =========================================================================
// PANNELLO (b): Sezione aperta a parete sottile (b_1 > b_2 > b_3)
// =========================================================================
const xW0 = 1.55;
const b2  = 0.36;           // spessore anima (intermedio)
const xW1 = xW0 + b2;       // 1.91
const xFE = 4.35;           // lunghezza complessiva ali: 2.80
const yOB = -1.30;          // allineato con yB del pannello (a)
const yOT =  1.25;
const b1  = 0.48;           // ala superiore: tratto più spesso -> tau_max
const b3  = 0.28;           // ala inferiore: tratto più sottile
const yIT = yOT - b1;       // 0.77
const yIB = yOB + b3;       // -1.02
const cyWeb = (yIB + yIT) / 2;

// 1) Profilo a C aperto
polygon([
  [xW0, yOB], [xFE, yOB], [xFE, yIB], [xW1, yIB],
  [xW1, yIT], [xFE, yIT], [xFE, yOT], [xW0, yOT]
], ST_WALL);

// Linee di scomposizione nei 3 tratti rettangolari (nessuno spigolo perso)
line([xW0, yIT], [xW1, yIT], ST_DIV);
line([xW0, yIB], [xW1, yIB], ST_DIV);

// 2) Linea di flusso idrodinamica continua, rigorosamente antioraria in tutti i tratti
const xOutL   = xW0 + 0.09,  xInR   = xW1 - 0.09;
const yTopOut = yOT - 0.10,  yTopIn = yIT + 0.10, xTopTip = xFE - 0.11;
const yBotOut = yOB + 0.075, yBotIn = yIB - 0.075, xBotTip = xFE - 0.09;
const rTip1 = (yTopOut - yTopIn) / 2;
const rTip3 = (yBotIn - yBotOut) / 2;
const rTL = 0.16, rBL = 0.14, rBI = 0.08, rTI = 0.09;

path(ST_FLOW)
  .moveTo(xTopTip - rTip1, yTopOut)
  .lineTo(xOutL + rTL, yTopOut)
  .curveTo(xOutL, yTopOut, xOutL, yTopOut, xOutL, yTopOut - rTL)
  .lineTo(xOutL, yBotOut + rBL)
  .curveTo(xOutL, yBotOut, xOutL, yBotOut, xOutL + rBL, yBotOut)
  .lineTo(xBotTip - rTip3, yBotOut)
  .curveTo(xBotTip + 0.333 * rTip3, yBotOut, xBotTip + 0.333 * rTip3, yBotIn, xBotTip - rTip3, yBotIn)
  .lineTo(xInR + rBI, yBotIn)
  .curveTo(xInR, yBotIn, xInR, yBotIn, xInR, yBotIn + rBI)
  .lineTo(xInR, yTopIn - rTI)
  .curveTo(xInR, yTopIn, xInR, yTopIn, xInR + rTI, yTopIn)
  .lineTo(xTopTip - rTip1, yTopIn)
  .curveTo(xTopTip + 0.333 * rTip1, yTopIn, xTopTip + 0.333 * rTip1, yTopOut, xTopTip - rTip1, yTopOut)
  .close();

// Frecce di verso antiorario su ogni singolo tratto (tutte coerenti con Mt)
arrow([3.22, yTopOut], [2.92, yTopOut], ST_FLOW_ARR);        // ala sup. bordo est. (<-)
arrow([2.92, yTopIn],  [3.22, yTopIn],  ST_FLOW_ARR);        // ala sup. bordo int. (->)
arrow([xOutL, cyWeb + 0.15], [xOutL, cyWeb - 0.15], ST_FLOW_ARR); // anima est. (v)
arrow([xInR,  cyWeb - 0.15], [xInR,  cyWeb + 0.15], ST_FLOW_ARR); // anima int. (^)
arrow([3.22, yBotIn],  [2.92, yBotIn],  ST_FLOW_ARR);        // ala inf. bordo int. (<-)
arrow([2.92, yBotOut], [3.22, yBotOut], ST_FLOW_ARR);        // ala inf. bordo est. (->)

// 3) Momento torcente Mt (antiorario) all'interno della C
arcArrow(3.32, 0.02, 0.28, -30, 220, ST_MT);
label("$M_t$", [3.86, 0.02], { anchor: "center", size: 9.2, color: "#8c1d34" });

// 4) Quote complete e coerenti per tutti i tratti (a_1, b_1; a_2, b_2; a_3, b_3)
// Tratto 1 (ala superiore, più spessa)
line([xW0, yOT], [xW0, yOT + 0.44], ST_EXT);
line([xFE, yOT], [xFE, yOT + 0.44], ST_EXT);
arrow([xW0, yOT + 0.32], [xFE, yOT + 0.32], ST_DIM);
label("$a_1$", [(xW0 + xFE) / 2, yOT + 0.56], { anchor: "center", size: 9.2 });

line([xFE, yIT], [xFE + 0.42, yIT], ST_EXT);
line([xFE, yOT], [xFE + 0.42, yOT], ST_EXT);
arrow([xFE + 0.30, yIT], [xFE + 0.30, yOT], ST_DIM);
label("$b_1$", [xFE + 0.70, (yIT + yOT) / 2 + 0.11], { anchor: "center", size: 9.2 });
label("($tau_\"max\"$)", [xFE + 0.70, (yIT + yOT) / 2 - 0.17], { anchor: "center", size: 7.6, color: "#1d5b8a" });

// Tratto 2 (anima verticale)
line([xW0, yIB], [xW0 - 0.64, yIB], ST_EXT);
line([xW0, yIT], [xW0 - 0.64, yIT], ST_EXT);
arrow([xW0 - 0.52, yIB], [xW0 - 0.52, yIT], ST_DIM);
label("$a_2$", [xW0 - 0.78, cyWeb], { anchor: "center", size: 9.2 });

const yB2 = -0.58;
arrow([xW0 - 0.36, yB2], [xW0, yB2], ST_DIM_ONE);
arrow([xW1 + 0.36, yB2], [xW1, yB2], ST_DIM_ONE);
label("$b_2$", [xW1 + 0.54, yB2], { anchor: "center", size: 9.2 });

// Tratto 3 (ala inferiore, più sottile: frecce esterne per quota stretta)
line([xW0, yOB], [xW0, yOB - 0.44], ST_EXT);
line([xFE, yOB], [xFE, yOB - 0.44], ST_EXT);
arrow([xW0, yOB - 0.32], [xFE, yOB - 0.32], ST_DIM);
label("$a_3$", [(xW0 + xFE) / 2, yOB - 0.58], { anchor: "center", size: 9.2 });

line([xFE, yOB], [xFE + 0.42, yOB], ST_EXT);
line([xFE, yIB], [xFE + 0.42, yIB], ST_EXT);
line([xFE + 0.30, yOB], [xFE + 0.30, yIB], { stroke: "#334155", width: 0.6 });
arrow([xFE + 0.30, yIB + 0.30], [xFE + 0.30, yIB], ST_DIM_ONE);
arrow([xFE + 0.30, yOB - 0.30], [xFE + 0.30, yOB], ST_DIM_ONE);
label("$b_3$", [xFE + 0.62, (yOB + yIB) / 2], { anchor: "center", size: 9.2 });

label("(b) Sezione aperta ($I_t = sum_i 1/3 thin a_i b_i^3$)", [3.05, -2.42], { anchor: "center", size: 8.8 });
```)