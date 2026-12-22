// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xA = 0.0;
const xW = 2.2;
const xB = 4.9;
const r = 0.95;

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";
const COL_REACT = "#1f4e8c";

const ST_MAIN = { stroke: COL_MAIN, width: 1.2, cap: "round" };
const ST_SUP = { stroke: COL_MAIN, width: 0.85, fill: "white", join: "round" };
const ST_HATCH = { stroke: COL_MAIN, width: 0.5 };
const ST_DIM = { stroke: COL_MAIN, width: 0.55 };
const ST_LOAD = { stroke: COL_LOAD, width: 1.0, headSize: 0.16, headAngle: 24 };
const ST_REACT = { stroke: COL_REACT, width: 1.0, headSize: 0.16, headAngle: 24 };

// --- Livello 1: vincoli (carrello in A, cerniera in B) ---
const yTri = -0.45;
const rRoller = 0.085;
const yGround = yTri - 2 * rRoller;

const drawGround = (cx, yG, halfW) => {
  line(cx - halfW, yG, cx + halfW, yG, { stroke: COL_MAIN, width: 0.85 });
  const n = 5;
  for (let i = 0; i < n; i++) {
    const x0 = lerp(cx - halfW + 0.08, cx + halfW - 0.02, i / (n - 1));
    line(x0, yG, x0 - 0.12, yG - 0.12, ST_HATCH);
  }
};

// Carrello in A
polygon([[xA, 0], [xA - 0.34, yTri], [xA + 0.34, yTri]], ST_SUP);
circle(xA - 0.15, yTri - rRoller, rRoller, ST_SUP);
circle(xA + 0.15, yTri - rRoller, rRoller, ST_SUP);
drawGround(xA, yGround, 0.44);

// Cerniera in B
polygon([[xB, 0], [xB - 0.36, yGround], [xB + 0.36, yGround]], ST_SUP);
drawGround(xB, yGround, 0.44);

// --- Livello 2: asse albero e ruota ---
line(xA, 0, xB, 0, ST_MAIN);
line(xW, -r, xW, r, ST_MAIN);
line(xW - 0.16, r, xW + 0.16, r, ST_MAIN);
line(xW - 0.16, -r, xW + 0.16, -r, ST_MAIN);

circle(xA, 0, 0.065, { fill: COL_MAIN, stroke: null });
circle(xB, 0, 0.065, { fill: COL_MAIN, stroke: null });

// --- Livello 3: quote r, a, l ---
const xDimR = xW - 0.56;
line(xW - 0.22, -r, xDimR - 0.08, -r, ST_DIM);
line(xW - 0.22, 0, xDimR - 0.08, 0, ST_DIM);
arrow([xDimR, -r], [xDimR, 0], { ...ST_DIM, head: "both", headSize: 0.11, headAngle: 24 });

const yDimA = -1.32;
const yDimL = -1.78;
line(xA, yGround - 0.18, xA, yDimL - 0.10, ST_DIM);
line(xW, -r - 0.08, xW, yDimA - 0.10, ST_DIM);
line(xB, yGround - 0.18, xB, yDimL - 0.10, ST_DIM);

arrow([xA, yDimA], [xW, yDimA], { ...ST_DIM, head: "both", headSize: 0.11, headAngle: 24 });
arrow([xA, yDimL], [xB, yDimL], { ...ST_DIM, head: "both", headSize: 0.11, headAngle: 24 });

// --- Livello 4: carichi e reazioni ---
const Fa_start = [xW, r];
const Fa_end = [xW + 1.25, r];
const Fr_start = [xW - 0.08, r];
const Fr_end = [xW - 0.08, 0.08];

arrow(Fa_start, Fa_end, ST_LOAD);
arrow(Fr_start, Fr_end, ST_LOAD);

const R1xy_start = [xA, 0.07];
const R1xy_end = [xA, 1.05];
const R2xy_start = [xB, 0.07];
const R2xy_end = [xB, 1.05];
const RBa_start = [xB + 1.15, 0];
const RBa_end = [xB + 0.10, 0];

arrow(R1xy_start, R1xy_end, ST_REACT);
arrow(R2xy_start, R2xy_end, ST_REACT);
arrow(RBa_start, RBa_end, ST_REACT);

// --- Livello 5: etichette ---
label("$A$", [xA, 0], { anchor: "above-right", dx: 0.11, dy: 0.09, size: 8.5 });
label("$B$", [xB, 0], { anchor: "above-left", dx: -0.11, dy: 0.09, size: 8.5 });

label("$F_a$", mid(Fa_start, Fa_end), { anchor: "above", dy: 0.06, size: 8.5, color: COL_LOAD });
label("$F_r$", mid(Fr_start, Fr_end, 0.52), { anchor: "left", dx: -0.09, size: 8.5, color: COL_LOAD });

label('$R_("1xy")$', mid(R1xy_start, R1xy_end, 0.56), { anchor: "left", dx: -0.08, size: 8.5, color: COL_REACT });
label('$R_("2xy")$', mid(R2xy_start, R2xy_end, 0.56), { anchor: "right", dx: 0.08, size: 8.5, color: COL_REACT });
label('$R_("Ba")$', mid(RBa_start, RBa_end, 0.45), { anchor: "below", dy: -0.09, size: 8.5, color: COL_REACT });

label("$r$", [xDimR, -r / 2], { anchor: "right", dx: 0.08, size: 8.5 });
label("$a$", [xW / 2, yDimA], { anchor: "above", dy: 0.05, size: 8.5 });
label("$l$", [xB / 2, yDimL], { anchor: "above", dy: 0.05, size: 8.5 });
```)
