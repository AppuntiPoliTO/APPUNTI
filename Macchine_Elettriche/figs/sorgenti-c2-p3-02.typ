// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_CURVE = "#2e6b3e";
const COL_FLUX = "#5b3a8c";
const COL_PT = "#8c3824";
const COL_AUX = "#666666";

const HEAD = 0.13;
const ST_AXIS = { stroke: COL_MAIN, width: 0.9, headSize: HEAD };
const ST_CURVE = { stroke: COL_CURVE, width: 1.0 };
const ST_AIRGAP = { stroke: COL_AUX, width: 0.65, dash: [3.5, 2.2] };
const ST_PROJ = { stroke: COL_AUX, width: 0.5, dash: [3.0, 2.0] };
const ST_QUOTE = { stroke: COL_MAIN, width: 0.55, head: "both", headSize: HEAD };
const ST_LEADER = { stroke: COL_AUX, width: 0.5, headSize: HEAD };
const ST_NODE = { fill: "white", stroke: COL_MAIN, width: 0.75 };

// Modello caratteristica magnetica: x(Phi) = Phi / m + x_f(Phi)
const m = 1.65;
const y0 = 2.55;
const yCurveMax = 3.15;
const yLineMax = 3.70;
const xAxisMax = 6.80;
const yAxisMax = 3.95;

const xAir = (y) => y / m;
const xReal = (y) => y / m + 0.04 * y + 1.25 * Math.pow(y / y0, 5.5);

const xT0 = xAir(y0);
const xR0 = xReal(y0);

const pY = [0, y0];
const pT = [xT0, y0];
const pR = [xR0, y0];
const pX = [xR0, 0];

// --- Assi cartesiani ---
arrow([0, 0], [0, yAxisMax], ST_AXIS);
arrow([0, 0], [xAxisMax, 0], ST_AXIS);

// --- Retta di traferro e caratteristica reale ---
line([0, 0], [xAir(yLineMax), yLineMax], ST_AIRGAP);
parametric((y) => [xReal(y), y], 0, yCurveMax, { samples: 160, stroke: COL_CURVE, width: 1.0 });

// --- Proiezioni e quote al flusso Phi ---
line([xR0, y0 - 0.06], [xR0, 0.06], ST_PROJ);
arrow([0.07, y0], [xT0 - 0.07, y0], ST_QUOTE);
arrow([xT0 + 0.07, y0], [xR0 - 0.07, y0], ST_QUOTE);

dimension([0, 0], pX, "$N I$", {
  offset: -0.38,
  extension: 0.10,
  gap: 0.06,
  headSize: HEAD,
  stroke: COL_MAIN,
  width: 0.5,
  labelOpts: { size: 9, color: COL_MAIN }
});

// Punti notevoli
circle(pY, 0.055, ST_NODE);
circle(pT, 0.055, ST_NODE);
circle(pX, 0.055, ST_NODE);
circle(pR, 0.065, { fill: COL_PT, stroke: "white", width: 0.5 });

// --- Linee di richiamo ---
const yLeadAir = 3.55;
const xLeadAir = xAir(yLeadAir);
arrow([xLeadAir + 0.55, yLeadAir + 0.10], [xLeadAir + 0.06, yLeadAir + 0.01], ST_LEADER);

const yLeadCur = 2.76;
const xLeadCur = xReal(yLeadCur);
arrow([xLeadCur + 0.34, yLeadCur - 0.58], [xLeadCur + 0.04, yLeadCur - 0.08], ST_LEADER);

// --- Etichette ---
label("$Phi$ [Wb]", [0, yAxisMax], { anchor: "above", dy: 0.10, size: 9, color: COL_MAIN });
label("$N I$ [A-spire]", [xAxisMax, 0], { anchor: "below-left", dy: -0.18, size: 9, color: COL_MAIN });
label("$Phi$", pY, { anchor: "left", dx: -0.16, size: 9, color: COL_FLUX });
label("$H_t l_t$", [xT0 / 2, y0], { anchor: "above", dy: 0.16, size: 9, color: COL_MAIN });
label("$H_f l_f$", [(xT0 + xR0) / 2 + 0.08, y0], { anchor: "above", dy: 0.16, size: 9, color: COL_MAIN });
label("Retta di traferro ($N I approx cal(R)_t Phi$)", [xLeadAir + 0.55, yLeadAir + 0.10], {
  anchor: "right",
  dx: 0.12,
  size: 8.5,
  color: COL_MAIN
});
label("$N I = cal(R)_t Phi + cal(R)_f (Phi) Phi$", [xLeadCur - 0.25, yLeadCur - 0.78], {
  anchor: "right",
  size: 8.5,
  color: COL_MAIN
});
```)
