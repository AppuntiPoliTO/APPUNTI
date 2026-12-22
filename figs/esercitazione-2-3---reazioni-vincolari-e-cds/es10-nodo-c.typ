// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C = [0, 0];
const L_top = 1.40;
const L_bot = 1.40;
const L_right = 3.40;
const L_force = 1.15;
const R_mom = 0.42;

const COLOR_FORCE = "#2e6b3e";
const COLOR_MOMENT = "#1f4e8c";

const ST_BAR = { stroke: "black", width: 1.5, cap: "butt" };
const ST_FORCE = { stroke: COLOR_FORCE, width: 1.05, headSize: 0.16, headAngle: 25 };
const ST_MOMENT = { stroke: COLOR_MOMENT, width: 0.95, headSize: 0.14, headAngle: 26 };

const B_cut = [0, L_top];
const A_cut = [0, -L_bot];
const D_cut = [L_right, 0];

// --- Monconi e nodo C ---
line(C, B_cut, ST_BAR);
line(C, A_cut, ST_BAR);
line(C, D_cut, ST_BAR);
circle(C, 0.06, { fill: "black", stroke: null });

// --- Azioni interne: forze (N, T) ---
const fTopNEnd = [0, L_top + L_force];
const fTopTEnd = [-L_force, L_top];
const fBotTEnd = [L_force, -L_bot];
const fRightTEnd = [L_right, -L_force];

arrow(B_cut, fTopNEnd, ST_FORCE);
arrow(B_cut, fTopTEnd, ST_FORCE);
arrow(A_cut, fBotTEnd, ST_FORCE);
arrow(D_cut, fRightTEnd, ST_FORCE);

// --- Azioni interne: momenti ---
const mTopCenter = [0, 0.92];
const mBotCenter = [0, -0.92];
const mRightCenter = [L_right - 0.65, 0];

arcArrow(mTopCenter[0], mTopCenter[1], R_mom, -58, 58, ST_MOMENT);
arcArrow(mBotCenter[0], mBotCenter[1], R_mom, 122, 238, ST_MOMENT);
arcArrow(mRightCenter[0], mRightCenter[1], R_mom, 150, 30, ST_MOMENT);

// --- Etichette ---
label("$C$", C, { anchor: "left", dx: -0.14, size: 8.5, color: "black" });

label('$3000 "N"$', mid(B_cut, fTopNEnd, 0.52), { anchor: "right", dx: 0.12, size: 8.5, color: COLOR_FORCE });
label('$1000 "N"$', fTopTEnd, { anchor: "left", dx: -0.10, size: 8.5, color: COLOR_FORCE });
label('$1000 "N"$', fBotTEnd, { anchor: "right", dx: 0.10, size: 8.5, color: COLOR_FORCE });
label('$3000 "N"$', mid(D_cut, fRightTEnd, 0.52), { anchor: "right", dx: 0.12, size: 8.5, color: COLOR_FORCE });

label('$2000 "Nm"$', polar(R_mom, 0, mTopCenter), { anchor: "right", dx: 0.12, size: 8.5, color: COLOR_MOMENT });
label('$1000 "Nm"$', polar(R_mom, 180, mBotCenter), { anchor: "left", dx: -0.12, size: 8.5, color: COLOR_MOMENT });
label('$3000 "Nm"$', polar(R_mom, 90, mRightCenter), { anchor: "above", dy: 0.10, size: 8.5, color: COLOR_MOMENT });
```)
