// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const yBeam = 0;
const sDist = 1.40;
const lbDist = 2.75;
const bDist = 1.75;
const L = sDist + lbDist + bDist;

const x2a = 0.0;
const xAa = x2a + sDist;
const x3a = xAa + lbDist;
const xBa = x3a + bDist;

const gap = 1.20;
const x2b = xBa + 0.57 + gap;
const xAb = x2b + sDist;
const x3b = xAb + lbDist;
const xBb = x3b + bDist;

const fLen = 0.84;
const fOff = 0.06;
const rCouple = 0.35;
const yExt = -0.96;
const dimOff = -0.52;

// --- Stili ---
const COL_BEAM = "#000000";
const COL_LOAD = "#8c3824";
const COL_REAC = "#1f4e8c";
const COL_AX = "#222222";

const ST_BEAM = { stroke: COL_BEAM, width: 1.2, cap: "butt" };
const ST_NODE = { fill: COL_BEAM, stroke: null };
const ST_LOAD = { stroke: COL_LOAD, width: 1.0, headSize: 0.13 };
const ST_REAC = { stroke: COL_REAC, width: 1.0, headSize: 0.13 };
const ST_AX = { stroke: COL_AX, width: 0.75, headSize: 0.11 };
const ST_DIM_LINE = { stroke: COL_BEAM, width: 0.50 };
const ST_DIM = {
  extension: 0.10,
  gap: 0.06,
  headSize: 0.10,
  stroke: COL_BEAM,
  width: 0.50,
  labelOpts: { size: 8.5, color: COL_BEAM }
};

// --- Helper ---
function drawAxes2D(ox, oy, labelX, labelY) {
  const len = 0.52;
  arrow([ox, oy], [ox + len, oy], ST_AX);
  arrow([ox, oy], [ox, oy + len], ST_AX);
  label(labelX, [ox + len, oy], { anchor: "right", dx: 0.07, size: 8.5, color: COL_AX });
  label(labelY, [ox, oy + len], { anchor: "above", dy: 0.07, size: 8.5, color: COL_AX });
}

function drawSpans(x2, xA, x3, xB) {
  dimension([x2, yExt], [xA, yExt], "$s$", { ...ST_DIM, offset: dimOff });
  dimension([xA, yExt], [x3, yExt], "$l - b$", { ...ST_DIM, offset: dimOff });
  dimension([x3, yExt], [xB, yExt], "$b$", { ...ST_DIM, offset: dimOff });
}

// --- Pannello (a): Piano xy ---
line(x2a, yBeam, xBa, yBeam, ST_BEAM);
for (const x of [x2a, xAa, x3a, xBa]) {
  circle(x, yBeam, 0.04, ST_NODE);
}

drawAxes2D(xAa + 0.90, 0.62, "$x$", "$y$");

arrow([x2a, yBeam + fOff + fLen], [x2a, yBeam + fOff], ST_LOAD);
arcArrow(x2a, yBeam, rCouple, 235, 125, ST_LOAD);

arrow([x3a, yBeam + fOff + fLen], [x3a, yBeam + fOff], ST_LOAD);
arcArrow(x3a, yBeam, rCouple, 125, 235, ST_LOAD);

arrow([xAa + 0.04, yBeam + 0.13], [xAa + 0.76, yBeam + 0.13], ST_REAC);
arrow([xAa, yBeam - fOff - fLen], [xAa, yBeam - fOff], ST_REAC);
arrow([xBa, yBeam - fOff - fLen], [xBa, yBeam - fOff], ST_REAC);

line([x2a, yBeam - 0.08], [x2a, yExt], ST_DIM_LINE);
line([x3a, yBeam - 0.08], [x3a, yExt], ST_DIM_LINE);
drawSpans(x2a, xAa, x3a, xBa);

// --- Pannello (b): Piano xz ---
line(x2b, yBeam, xBb, yBeam, ST_BEAM);
for (const x of [x2b, xAb, x3b, xBb]) {
  circle(x, yBeam, 0.04, ST_NODE);
}

drawAxes2D(xAb + 0.90, 0.62, "$x$", "$z$");

arrow([x2b, yBeam + fOff], [x2b, yBeam + fOff + fLen], ST_LOAD);
arrow([x3b, yBeam - fOff], [x3b, yBeam - fOff - fLen + 0.06], ST_LOAD);

arrow([xAb, yBeam - fOff - fLen], [xAb, yBeam - fOff], ST_REAC);
arrow([xBb, yBeam - fOff - fLen], [xBb, yBeam - fOff], ST_REAC);

line([x2b, yBeam - 0.08], [x2b, yExt], ST_DIM_LINE);
drawSpans(x2b, xAb, x3b, xBb);

// --- Etichette ---
label("$(a)$", [(x2a + xBa) / 2, 1.65], { anchor: "above", size: 8.5 });
label("$(b)$", [(x2b + xBb) / 2, 1.65], { anchor: "above", size: 8.5 });

label("$A$", [xAa, yBeam], { anchor: "below-left", dx: -0.08, dy: -0.08, size: 8.5 });
label("$B$", [xBa, yBeam], { anchor: "above", dy: 0.10, size: 8.5 });

label('$F_("r2")$', [x2a, yBeam + 0.68], { anchor: "right", dx: 0.09, size: 8.5, color: COL_LOAD });
label("$M_2$", [x2a - rCouple, yBeam], { anchor: "left", dx: -0.09, size: 8.5, color: COL_LOAD });

label('$F_("r3")$', [x3a, yBeam + 0.68], { anchor: "right", dx: 0.09, size: 8.5, color: COL_LOAD });
label("$M_3$", [x3a - rCouple, yBeam], { anchor: "left", dx: -0.09, size: 8.5, color: COL_LOAD });

label('$F_("A,x")$', [xAa + 0.44, yBeam + 0.13], { anchor: "above", dy: 0.08, size: 8.5, color: COL_REAC });
label('$F_("A,y")$', [xAa, yBeam - 0.48], { anchor: "right", dx: 0.09, size: 8.5, color: COL_REAC });
label('$F_("B,y")$', [xBa, yBeam - 0.48], { anchor: "right", dx: 0.09, size: 8.5, color: COL_REAC });

label("$A$", [xAb, yBeam], { anchor: "above", dy: 0.10, size: 8.5 });
label("$B$", [xBb, yBeam], { anchor: "above", dy: 0.10, size: 8.5 });

label('$F_("t2")$', [x2b, yBeam + 0.68], { anchor: "right", dx: 0.09, size: 8.5, color: COL_LOAD });
label('$F_("t3")$', [x3b, yBeam - 0.54], { anchor: "left", dx: -0.09, size: 8.5, color: COL_LOAD });

label('$F_("A,z")$', [xAb, yBeam - 0.48], { anchor: "right", dx: 0.09, size: 8.5, color: COL_REAC });
label('$F_("B,z")$', [xBb, yBeam - 0.48], { anchor: "right", dx: 0.09, size: 8.5, color: COL_REAC });
```)
