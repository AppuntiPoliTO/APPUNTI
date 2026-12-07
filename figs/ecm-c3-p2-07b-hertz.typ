// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Stili monocromatici ---
const ST_BODY = { stroke: "black", width: 0.85, fill: "#ececec" };
const ST_CURVE = { stroke: "black", width: 1.25, cap: "round" };
const ST_AXIS = { stroke: "#222222", width: 0.6, headSize: 0.13, headAngle: 22 };
const ST_DASH = { stroke: "#555555", width: 0.48, dash: "dashed" };
const ST_DIM = { stroke: "#222222", width: 0.48, headSize: 0.11, headAngle: 22 };
const ST_FORCE = { stroke: "black", width: 1.4, headSize: 0.17, headAngle: 20 };

// =========================================================
// PANNELLO SINISTRO: Contatto hertziano tra due cilindri equivalenti
// =========================================================
const cxL = 0;
const yCont = 0;
const R1 = 1.65;
const R2 = 2.40;
const a = 0.78; // semi-larghezza impronta di contatto

// Archi dei due cilindri equivalenti (appiattiti sulla zona [-a, a])
const topCyl = [];
for (let i = 0; i <= 28; i++) {
  const x = lerp(-1.55, 1.55, i / 28);
  const y = Math.abs(x) <= a ? 0.02 : (x * x - a * a) / (2 * R1) + 0.02;
  topCyl.push([cxL + x, y]);
}
topCyl.push([cxL + 1.55, 1.65], [cxL - 1.55, 1.65]);
polygon(topCyl, { fill: "#f0f0f0", stroke: null });
polyline(topCyl.slice(0, 29), { stroke: "black", width: 0.95 });

const botCyl = [];
for (let i = 0; i <= 28; i++) {
  const x = lerp(-1.55, 1.55, i / 28);
  const y = Math.abs(x) <= a ? 0 : -(x * x - a * a) / (2 * R2);
  botCyl.push([cxL + x, y]);
}
botCyl.push([cxL + 1.55, -1.35], [cxL - 1.55, -1.35]);
polygon(botCyl, { fill: "#e4e4e4", stroke: null });
polyline(botCyl.slice(0, 29), { stroke: "black", width: 0.95 });

// Zona di contatto evidenziata
line(cxL - a, 0.01, cxL + a, 0.01, { stroke: "black", width: 1.8 });

// Distribuzione semi-ellittica della pressione p(x) sopra il contatto
const p0H = 1.05;
const pressPts = [];
for (let i = 0; i <= 40; i++) {
  const u = lerp(-1, 1, i / 40);
  const x = u * a;
  const py = p0H * Math.sqrt(Math.max(0, 1 - u * u));
  pressPts.push([cxL + x, py]);
}
polygon(pressPts, { fill: "#d2d2d2", stroke: "black", width: 0.85, fillOpacity: 0.65 });
for (const u of [-0.65, -0.32, 0, 0.32, 0.65]) {
  const py = p0H * Math.sqrt(1 - u * u);
  arrow([cxL + u * a, py], [cxL + u * a, 0.04], { stroke: "#333333", width: 0.45, headSize: 0.09 });
}

// Forza normale F e raggi di curvatura locali
arrow([cxL, 1.85], [cxL, 1.15], ST_FORCE);
line(cxL, 0.02, cxL, -1.35, { stroke: "#666666", width: 0.42, dash: "dash-dotted" });

// Quota semi-larghezza a
line(cxL - a, 0.0, cxL - a, -0.46, ST_DASH);
line(cxL + a, 0.0, cxL + a, -0.46, ST_DASH);
arrow([cxL + 0.02, -0.36], [cxL + a - 0.02, -0.36], { ...ST_DIM, head: "both" });
label("$a$", [cxL + a / 2, -0.52], { anchor: "below", size: 8.2 });

label("$F$", [cxL + 0.14, 1.56], { anchor: "right", size: 8.8 });
label("$p_0$", [cxL - 0.16, p0H + 0.06], { anchor: "left", size: 8.2 });
label("$rho_1$", [cxL - 1.18, 1.15], { anchor: "center", size: 8.5 });
label("$rho_2$", [cxL - 1.18, -0.88], { anchor: "center", size: 8.5 });
label("*Impronta di contatto hertziana*", [cxL, -2.05], { anchor: "center", size: 8.5 });

// =========================================================
// PANNELLO DESTRO: Tensione tangenziale sub-superficiale tau_max(z)
// =========================================================
const ox = 3.20;
const oy = 1.35; // superficie del fianco (z = 0)
const Wplot = 2.85;
const Hplot = 2.65;

// Assi: orizzontale = tau_max / p0, verticale verso il basso = z / a
arrow([ox, oy], [ox + Wplot, oy], ST_AXIS);
arrow([ox, oy], [ox, oy - Hplot], ST_AXIS);

// Curva analitica Hertziana: tau_max/p0(zeta) con picco ~0.30 a zeta = z/a ~ 0.78
// zeta in [0, 2.4] -> y = oy - zeta * (Hplot / 2.5)
// tauRatio(zeta) approx (zeta / (1 + zeta^2)) * 0.60 ? No:
// formula classica in contatto lineare cilindrico:
// tau_max/p0 = zeta * (1 - zeta / sqrt(1 + zeta^2))? Let's check:
// sigma_z = -p0 / sqrt(1 + zeta^2), sigma_x = -p0 * ((1+2*zeta^2)/sqrt(1+zeta^2) - 2*zeta)
// (sigma_z - sigma_x)/2 = p0 * (zeta * (1 + zeta^2)^(-1/2) * ...):
// actually (sigma_z - sigma_x)/2 = p0 * (zeta^2 / sqrt(1+zeta^2) - zeta + ...), exact formula:
// |(sigma_z - sigma_x)/2| = p0 * zeta * (1 / sqrt(1+zeta^2) - 1 + ...)? Wait:
// Let's check exact plane-strain Hertzian line contact (nu = 0.3):
// sigma_z = -p0 / sqrt(1 + zeta^2)
// sigma_x = -p0 * ((1 + 2*zeta^2)/sqrt(1 + zeta^2) - 2*zeta)
// sigma_y = 2*nu * p0 * (zeta - sqrt(1 + zeta^2))  (since sigma_y = nu*(sigma_x + sigma_z))
// tau_max = max(|sigma_1 - sigma_2|, |sigma_2 - sigma_3|, |sigma_1 - sigma_3|) / 2
// At zeta=0: sigma_z=-p0, sigma_x=-p0, sigma_y=-0.6 p0 -> tau_max/p0 = 0.20!
// At zeta=0.786: sigma_z=-0.786 p0, sigma_x=-0.185 p0 -> |(sigma_z - sigma_x)/2|/p0 = 0.300!
const xScale = Wplot * 2.45; // 0.35 -> 0.86 * Wplot
const zScale = Hplot / 2.45;
const curvePts = [];
let zPeak = 0, tauPeak = 0;

for (let i = 0; i <= 60; i++) {
  const zeta = lerp(0, 2.25, i / 60);
  const s = Math.sqrt(1 + zeta * zeta);
  const sz = -1 / s;
  const sx = -(1 + 2 * zeta * zeta) / s + 2 * zeta;
  const sy = 0.3 * (sx + sz);
  const tau = Math.max(Math.abs(sz - sx), Math.abs(sz - sy), Math.abs(sx - sy)) / 2;
  if (tau > tauPeak) { tauPeak = tau; zPeak = zeta; }
  curvePts.push([ox + tau * xScale, oy - zeta * zScale]);
}
polyline(curvePts, ST_CURVE);

// Evidenzia il picco sub-superficiale
const pxPeak = ox + tauPeak * xScale;
const pyPeak = oy - zPeak * zScale;
line(ox, pyPeak, pxPeak, pyPeak, ST_DASH);
line(pxPeak, oy, pxPeak, pyPeak, ST_DASH);
circle([pxPeak, pyPeak], 0.06, { fill: "black", stroke: null });

// Area di innesco cricca sub-superficiale
circle([pxPeak, pyPeak], 0.16, { stroke: "black", width: 0.65, dash: "dotted", fill: null });

// Etichette pannello destro
label("$tau_max / p_0$", [ox + Wplot, oy + 0.12], { anchor: "above-left", size: 8.5 });
label("$z / a$ (profondità)", [ox + 0.06, oy - Hplot - 0.10], { anchor: "below", size: 8.0 });
label("$0$", [ox - 0.10, oy + 0.08], { anchor: "above-left", size: 7.8 });
label("$0.78$", [ox - 0.10, pyPeak], { anchor: "left", size: 7.8 });
label("$0.30$", [pxPeak, oy + 0.10], { anchor: "above", size: 7.8 });

const pPeakLbl = [pxPeak + 0.25, pyPeak - 0.42];
arrow(pPeakLbl, [pxPeak + 0.12, pyPeak - 0.12], { ...ST_DIM, headSize: 0.11 });
label("#align(left)[Picco sub-superficiale \\ (innesco _pitting_)]", pPeakLbl, {
  anchor: "below-right", dx: -0.25, dy: -0.02, size: 7.8
});
label("*Profilo tensionale sotto il fianco*", [ox + Wplot / 2, -2.05], { anchor: "center", size: 8.5 });
```)