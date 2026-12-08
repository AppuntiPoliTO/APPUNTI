// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e proiezione 3D ---
const P3 = (x, y, z) => [x + 0.62 * y, z + 0.45 * y];

const dx = 2.6;
const dy = 2.2;
const dz = 2.5;
const hx = dx / 2;
const hy = dy / 2;
const hz = dz / 2;

const O = P3(0, 0, 0);

// Vertici del cubetto
const FBL = P3(-hx, -hy, -hz);
const FBR = P3( hx, -hy, -hz);
const FTR = P3( hx, -hy,  hz);
const FTL = P3(-hx, -hy,  hz);
const BBL = P3(-hx,  hy, -hz);
const BBR = P3( hx,  hy, -hz);
const BTR = P3( hx,  hy,  hz);
const BTL = P3(-hx,  hy,  hz);

// Centri delle facce
const Cl   = P3(-hx,  0,   0);
const Cr   = P3( hx,  0,   0);
const Cf   = P3( 0, -hy,   0);
const Cb   = P3( 0,  hy,   0);
const Cbot = P3( 0,   0, -hz);
const Ct   = P3( 0,   0,  hz);

// --- Stili condivisi ---
const COL_BLACK  = "#000000";
const COL_LOAD   = "#8c3824";
const COL_STRESS = "#2e6b3e";
const COL_AUX    = "#666666";
const COL_FILL   = "#e6e6e6";

const ST_EDGE   = { stroke: COL_BLACK, width: 1.0, join: "round", cap: "round" };
const ST_HIDDEN = { stroke: COL_AUX, width: 0.65, dash: [3.5, 2.5], cap: "round" };
const ST_LEADER = { stroke: COL_AUX, width: 0.5, cap: "round" };

const ARROW_AXIS   = { stroke: COL_BLACK,  width: 0.85, headSize: 0.15, headAngle: 22 };
const ARROW_STRESS = { stroke: COL_STRESS, width: 0.9,  headSize: 0.15, headAngle: 22 };
const ARROW_LOAD   = { stroke: COL_LOAD,   width: 0.9,  headSize: 0.15, headAngle: 22 };

// --- Livello 1: riempimento tenue delle facce visibili ---
polygon([FBL, FBR, FTR, FTL], { fill: COL_FILL, fillOpacity: 0.25, stroke: null });
polygon([FBR, BBR, BTR, FTR], { fill: COL_FILL, fillOpacity: 0.45, stroke: null });
polygon([FTL, FTR, BTR, BTL], { fill: COL_FILL, fillOpacity: 0.35, stroke: null });

// --- Livello 2: spigoli nascosti e vettori interni / posteriori ---
line(BBL, FBL, ST_HIDDEN);
line(BBL, BBR, ST_HIDDEN);
line(BBL, BTL, ST_HIDDEN);

// Faccia posteriore (y = +dy/2): tau_yx + d(tau_yx)/dy dy (+x)
const tyPosStart = [Cb[0] - 0.50, Cb[1]];
const tyPosEnd   = [Cb[0] + 0.95, Cb[1]];
arrow(tyPosStart, tyPosEnd, ARROW_STRESS);

// Faccia inferiore (z = -dz/2): tau_zx (-x)
const tzNegStart = [Cbot[0] + 0.45, Cbot[1]];
const tzNegEnd   = [Cbot[0] - 1.00, Cbot[1]];
arrow(tzNegStart, tzNegEnd, ARROW_STRESS);

// Punto P e forza di volume Phi_Vx (+x)
circle(O, 0.065, { fill: COL_BLACK, stroke: null });
const phiEnd = [0.92, 0];
arrow(O, phiEnd, ARROW_LOAD);

// --- Livello 3: spigoli visibili del cubetto ---
polygon([FBL, FBR, FTR, FTL], { fill: null, ...ST_EDGE });
polyline([FBR, BBR, BTR, BTL, FTL], ST_EDGE);
line(FTR, BTR, ST_EDGE);

// --- Livello 4: terna cartesiana x, y, z a sinistra ---
const To = [-3.65, 0.85];
const Tx = vadd(To, [0.85, 0]);
const Tz = vadd(To, [0, 0.85]);
const Ty = vadd(To, vmul(P3(0, 1, 0), 0.85));

arrow(To, Tx, ARROW_AXIS);
arrow(To, Ty, ARROW_AXIS);
arrow(To, Tz, ARROW_AXIS);

// --- Livello 5: vettori sulle facce visibili e linee di richiamo ---
// Faccia sinistra (x = -dx/2): sigma_xx (-x)
const sxNegEnd = [Cl[0] - 1.40, Cl[1]];
arrow(Cl, sxNegEnd, ARROW_STRESS);

// Faccia destra (x = +dx/2): sigma_xx + d(sigma_xx)/dx dx (+x)
const sxPosEnd = [Cr[0] + 1.35, Cr[1]];
arrow(Cr, sxPosEnd, ARROW_STRESS);

// Faccia anteriore (y = -dy/2): tau_yx (-x)
const tyNegStart = [-0.10, Cf[1]];
const tyNegEnd   = [-1.38, Cf[1]];
arrow(tyNegStart, tyNegEnd, ARROW_STRESS);

// Faccia superiore (z = +dz/2): tau_zx + d(tau_zx)/dz dz (+x)
const tzPosStart = [Ct[0] - 0.40, Ct[1]];
const tzPosEnd   = [Ct[0] + 1.10, Ct[1]];
arrow(tzPosStart, tzPosEnd, ARROW_STRESS);

// Linea di richiamo per etichetta faccia posteriore (evita collisione con sigma_xx + ...)
const tyPosLeadA = [1.35, Cb[1] + 0.08];
const tyPosLeadB = [2.15, 0.94];
line(tyPosLeadA, tyPosLeadB, ST_LEADER);

// --- Livello 6: etichette ---
// Terna
label("$x$", Tx, { anchor: "right", dx: 0.14, size: 9, color: COL_BLACK });
label("$y$", Ty, { anchor: "above-right", dx: 0.10, dy: 0.08, size: 9, color: COL_BLACK });
label("$z$", Tz, { anchor: "above", dy: 0.14, size: 9, color: COL_BLACK });

// Spigoli dx, dy, dz e punto P
label("$dif x$", mid(FBL, FBR, 0.5), { anchor: "below", dy: -0.16, size: 9, color: COL_BLACK });
label("$dif y$", perp(FBR, BBR, -0.22, 0.5), { anchor: "below-right", size: 9, color: COL_BLACK });
label("$dif z$", mid(FBL, FTL, 0.25), { anchor: "left", dx: -0.16, size: 9, color: COL_BLACK });
label("$P$", O, { anchor: "above-left", dx: -0.10, dy: 0.10, size: 9, color: COL_BLACK });

// Forza di volume
label("$Phi_(V x)$", [0.26, -0.15], { anchor: "below", size: 9, color: COL_LOAD });

// Componenti di tensione lungo x
label("$sigma_(x x)$", sxNegEnd, { anchor: "left", dx: -0.15, size: 9, color: COL_STRESS });
label("$sigma_(x x) + (partial sigma_(x x)) / (partial x) dif x$", sxPosEnd, { anchor: "right", dx: 0.16, size: 9, color: COL_STRESS });

label("$tau_(y x)$", [mid(tyNegStart, tyNegEnd)[0], Cf[1] + 0.16], { anchor: "above", size: 9, color: COL_STRESS });
label("$tau_(y x) + (partial tau_(y x)) / (partial y) dif y$", tyPosLeadB, { anchor: "right", dx: 0.14, size: 9, color: COL_STRESS });

label("$tau_(z x)$", tzNegStart, { anchor: "right", dx: 0.14, size: 9, color: COL_STRESS });
label("$tau_(z x) + (partial tau_(z x)) / (partial z) dif z$", [0.55, BTR[1] + 0.18], { anchor: "above", size: 9, color: COL_STRESS });
```)
