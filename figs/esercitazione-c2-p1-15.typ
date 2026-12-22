// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 2.25;
const H = 2.55;
const HR = H / 2;

const X1 = 0;
const X2 = 3.25;
const X3 = 7.15;

const COL_MAIN = "#000000";
const COL_NT = "#2e6b3e";
const COL_M = "#1f4e8c";
const COL_FILL = "#d0e1f9";

const ST_FRAME = { stroke: COL_MAIN, width: 1.2, join: "miter", cap: "round" };
const ST_NT_AREA = { stroke: COL_NT, width: 0.9, fill: COL_FILL, fillOpacity: 0.65, join: "round" };
const ST_M_AREA = { stroke: COL_M, width: 0.9, fill: COL_FILL, fillOpacity: 0.65, join: "round" };
const ST_REF = { stroke: COL_MAIN, width: 0.6, fill: "white" };
const ST_AXIS = { stroke: "#444444", width: 0.45, dash: "dash-dotted" };

const PAD = 0.25;
const LBL = { size: 8.5, color: COL_MAIN };
const LBL_TITLE = { size: 9.5, color: COL_MAIN };
const Y_TITLE = H + 1.25;

// --- Helper grafici ---
function drawPortalFrame(x0) {
  polyline([[x0, 0], [x0, H], [x0 + L, H], [x0 + L, H - HR]], ST_FRAME);
}

function drawSign(x, y, signChar, strokeCol, r = 0.105) {
  circle(x, y, r, { fill: "white", stroke: strokeCol, width: 0.6 });
  label(signChar, [x, y], { anchor: "center", size: 7.5, color: strokeCol });
}

// --- Pannello (a): Diagramma N ---
const wN60 = 0.80;
const wN25 = 0.36;
const wN10 = 0.21;

polygon([[X1, 0], [X1 + wN60, 0], [X1 + wN60, H], [X1, H]], ST_NT_AREA);
polygon([[X1, H], [X1 + L, H], [X1 + L, H - wN25], [X1, H - wN25]], ST_NT_AREA);
polygon([[X1 + L, H - HR], [X1 + L - wN10, H - HR], [X1 + L - wN10, H], [X1 + L, H]], ST_NT_AREA);
drawPortalFrame(X1);

drawSign(X1 + wN60 / 2, 0.44 * H, "$-$", COL_NT);
drawSign(X1 + 1.40, H - wN25 / 2, "$-$", COL_NT);
drawSign(X1 + L - wN10 / 2, H - 0.36 * HR, "$-$", COL_NT, 0.085);

label("$N$", [X1 + L / 2, Y_TITLE], { ...LBL_TITLE, anchor: "above" });
label("$A$", [X1, 0], { ...LBL, anchor: "below", dy: -PAD });
label("$B$", [X1 + L, H - HR], { ...LBL, anchor: "below", dy: -PAD });
label('$-60 "N"$', [X1 + wN60, 0.22 * H], { ...LBL, anchor: "right", dx: PAD });
label('$-25 "N"$', [X1 + L / 2, H], { ...LBL, anchor: "above", dy: PAD });
label('$-10 "N"$', [X1 + L - wN10, H - 0.72 * HR], { ...LBL, anchor: "left", dx: -PAD });

// --- Pannello (b): Diagramma T ---
const wT25 = 0.36;
const hT60 = 0.80;
const hT10 = 0.20;
const tZeroT = 6 / 7;
const xZeroT = X2 + tZeroT * L;

polygon([[X2, 0], [X2 + wT25, 0], [X2 + wT25, H], [X2, H]], ST_NT_AREA);
polygon([[X2, H], [X2, H + hT60], [xZeroT, H]], ST_NT_AREA);
polygon([[xZeroT, H], [X2 + L, H - hT10], [X2 + L, H]], ST_NT_AREA);
drawPortalFrame(X2);

drawSign(X2 + wT25 / 2, 0.44 * H, "$-$", COL_NT);
drawSign(X2 + 0.52, H + 0.28, "$+$", COL_NT);
drawSign(X2 + L - 0.11, H - 0.075, "$-$", COL_NT, 0.075);

label("$T$", [X2 + L / 2, Y_TITLE], { ...LBL_TITLE, anchor: "above" });
label("$A$", [X2, 0], { ...LBL, anchor: "below", dy: -PAD });
label("$B$", [X2 + L, H - HR], { ...LBL, anchor: "below", dy: -PAD });
label('$-25 "N"$', [X2 + wT25, 0.22 * H], { ...LBL, anchor: "right", dx: PAD });
label('$60 "N"$', [X2, H + hT60], { ...LBL, anchor: "above", dy: PAD });
label('$-10 "N"$', [X2 + L, H], { ...LBL, anchor: "above", dy: PAD });

// --- Pannello (c): Diagramma M_f ---
const wM25 = 0.52;
const hM25 = 0.80;
const tZeroM = 0.37;
const fM = t => hM25 * (1 - t) * (1 - t / tZeroM);

polygon([[X3, 0], [X3, H], [X3 - wM25, H]], ST_M_AREA);

const ptsNeg = [[X3, H]];
for (const t of linspace(0, tZeroM, 40)) {
  ptsNeg.push([X3 + t * L, H + fM(t)]);
}
ptsNeg.push([X3 + tZeroM * L, H]);
polygon(ptsNeg, ST_M_AREA);

const ptsPos = [[X3 + tZeroM * L, H]];
for (const t of linspace(tZeroM, 1, 50)) {
  ptsPos.push([X3 + t * L, H + fM(t)]);
}
ptsPos.push([X3 + L, H]);
polygon(ptsPos, ST_M_AREA);

drawPortalFrame(X3);

drawSign(X3 - 0.18, 0.72 * H, "$-$", COL_M, 0.095);
drawSign(X3 + 0.16, H + 0.26, "$-$", COL_M, 0.095);
drawSign(X3 + 0.685 * L, H - 0.105, "$+$", COL_M, 0.08);

// Concio verticale di riferimento
const xRef = X3 + 0.56 * L;
const yRef0 = 0.32;
const yRef1 = 1.08;
const wRef = 0.26;
rect(xRef - wRef / 2, yRef0, wRef, yRef1 - yRef0, ST_REF);
line(xRef, yRef0 - 0.08, xRef, yRef1 + 0.08, ST_AXIS);
arrow(xRef, yRef1, xRef, yRef1 + 0.34, { stroke: COL_MAIN, width: 0.7, headSize: 0.09 });
arrow(xRef, yRef1, xRef + 0.34, yRef1, { stroke: COL_MAIN, width: 0.7, headSize: 0.09 });
arcArrow(xRef, yRef1, 0.18, 35, 165, { stroke: COL_MAIN, width: 0.65, headSize: 0.08 });
arrow(xRef, yRef0, xRef, yRef0 - 0.34, { stroke: COL_MAIN, width: 0.7, headSize: 0.09 });
arrow(xRef, yRef0, xRef - 0.34, yRef0, { stroke: COL_MAIN, width: 0.7, headSize: 0.09 });
arcArrow(xRef, yRef0, 0.18, -35, -165, { stroke: COL_MAIN, width: 0.65, headSize: 0.08 });
label("$+$", [xRef - wRef / 2 + 0.055, yRef1 - 0.07], { anchor: "center", size: 6, color: COL_MAIN });
label("$-$", [xRef - wRef / 2 + 0.055, yRef0 + 0.07], { anchor: "center", size: 6, color: COL_MAIN });

label("$M_f$", [X3 + L / 2, Y_TITLE], { ...LBL_TITLE, anchor: "above" });
label("$A$", [X3, 0], { ...LBL, anchor: "below", dy: -PAD });
label("$B$", [X3 + L, H - HR], { ...LBL, anchor: "below", dy: -PAD });
label('$0 "Nm"$', [X3, 0.08], { ...LBL, anchor: "right", dx: PAD });
label('$-25 "Nm"$', [X3, H + hM25], { ...LBL, anchor: "left", dx: -PAD });
label('$0 "Nm"$', [X3 + L, H], { ...LBL, anchor: "above", dy: PAD });
```)
