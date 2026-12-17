// Figura js17 — Confronto rigidezza al momento flettente M_f: configurazione X vs O
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width * 0.80 / 9.2, 0.72cm)
  jsdraw(unit: u, ```js
// Confronto X vs O: tapered roller pairs under bending moment M_f, reaction forces F, lever arms h_1 vs h_2
const C_CAVITY = "#dfe4e8";
const C_BLUE   = "#6894c4";
const C_RED    = "#e60000";
const C_INK    = "#111111";

const GRAD_ROLLER = linearGradient(
  ["#98a2ac", "#f4f7fa", "#dce2e9", "#8ea1b8", "#57759a", "#2f507a"],
  { angle: -90 }
);

const W_MAIN = 0.85;
const W_THIN = 0.55;
const W_AXIS = 0.60;

function drawThickRedArrow(x1, y1, x2, y2) {
  line(x1, y1, x2, y2, { stroke: C_RED, width: 2.6, cap: "butt" });
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const hl = 0.34, sp = rad(24);
  polygon([
    [x2, y2],
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { fill: C_RED, stroke: null });
}

function drawThinRedArrow(x1, y1, x2, y2) {
  line(x1, y1, x2, y2, { stroke: C_RED, width: 1.0 });
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const hl = 0.22, sp = rad(22);
  polyline([
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2, y2],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { stroke: C_RED, width: 1.0, cap: "round", join: "round" });
}

function drawDimH(x1, x2, y, lbl, outside) {
  const hl = 0.16, sp = rad(22);
  if (!outside) {
    const xm = 0.5 * (x1 + x2);
    line(x1, y, xm - 0.22, y, { width: 0.65 });
    line(xm + 0.22, y, x2, y, { width: 0.65 });
    polygon([[x1, y], [x1 + hl, y + hl * Math.tan(sp)], [x1 + hl, y - hl * Math.tan(sp)]], { fill: C_INK, stroke: null });
    polygon([[x2, y], [x2 - hl, y + hl * Math.tan(sp)], [x2 - hl, y - hl * Math.tan(sp)]], { fill: C_INK, stroke: null });
    label(lbl, xm, y, { anchor: "center", size: 9 });
  } else {
    const xm = 0.5 * (x1 + x2);
    line(x1 - 0.36, y, x1, y, { width: 0.65 });
    line(x2, y, x2 + 0.36, y, { width: 0.65 });
    polygon([[x1, y], [x1 - hl, y + hl * Math.tan(sp)], [x1 - hl, y - hl * Math.tan(sp)]], { fill: C_INK, stroke: null });
    polygon([[x2, y], [x2 + hl, y + hl * Math.tan(sp)], [x2 + hl, y - hl * Math.tan(sp)]], { fill: C_INK, stroke: null });
    label(lbl, xm, y, { anchor: "center", size: 9 });
  }
}

function drawMomentArrow(x0, y0, r, labelPos) {
  arc(x0, y0, r, 10, 82, { stroke: C_RED, fill: null, width: 1.8 });
  const aEnd = rad(10);
  const ex = x0 + r * Math.cos(aEnd), ey = y0 + r * Math.sin(aEnd);
  // Downward tangent at 10 deg
  const tx = Math.sin(aEnd), ty = -Math.cos(aEnd);
  const ang = Math.atan2(ty, tx);
  const hl = 0.26, sp = rad(28);
  polyline([
    [ex - hl * Math.cos(ang - sp), ey - hl * Math.sin(ang - sp)],
    [ex, ey],
    [ex - hl * Math.cos(ang + sp), ey - hl * Math.sin(ang + sp)],
  ], { stroke: C_RED, width: 1.8, cap: "round", join: "round" });
  label("$M_f$", labelPos[0], labelPos[1], { anchor: "west", size: 11, color: C_RED });
}

function drawTaperedUnit(xMid, yMid, mode) {
  const wHalf = 1.15, rIn = 1.28, rOut = 2.16, gap = 0.14;
  const xL1 = xMid - wHalf, xR2 = xMid + wHalf;
  // Bearing bore background + shaft stub on right
  rect(xL1, yMid - rIn, 2 * wHalf, 2 * rIn, { fill: C_CAVITY, width: W_MAIN });
  rect(xR2, yMid - rIn, 2.60, 2 * rIn, { fill: "#d4d8dc", width: 1.1 });
  line(xMid, yMid - rIn, xMid, yMid + rIn, { width: W_THIN });

  function oneTaper(x1, x2, side, ySign) {
    const sy = (r) => yMid + ySign * r;
    const xm = 0.5 * (x1 + x2), rm = 0.5 * (rIn + rOut);
    const slopeSign = (mode === "O") ? side : -side;
    const tilt = slopeSign * ySign * 16;
    const tr = rad(tilt);
    const ux = Math.cos(tr), uy = Math.sin(tr);
    const nx = -Math.sin(tr), ny = Math.cos(tr);
    const L = (x2 - x1) * 0.76, H = (rOut - rIn) * 0.42;
    const pt = (u, v) => [xm + u * ux + v * nx, sy(rm) + u * uy + v * ny];
    const lineY = (px, py, x) => py + (uy / ux) * (x - px);

    const c1 = pt(0,  H / 2), c2 = pt(0, -H / 2);
    const outerC = (Math.abs(c1[1] - yMid) > Math.abs(c2[1] - yMid)) ? c1 : c2;
    const innerC = (outerC === c1) ? c2 : c1;

    polygon([
      [x1, sy(rOut)], [x2, sy(rOut)],
      [x2, lineY(outerC[0], outerC[1], x2)],
      [x1, lineY(outerC[0], outerC[1], x1)],
    ], { fill: C_BLUE, width: W_MAIN });
    polygon([
      [x1, sy(rIn)], [x2, sy(rIn)],
      [x2, lineY(innerC[0], innerC[1], x2)],
      [x1, lineY(innerC[0], innerC[1], x1)],
    ], { fill: C_BLUE, width: W_MAIN });
    polygon([
      pt(-L/2, -H/2), pt(L/2, -H/2), pt(L/2, H/2), pt(-L/2, H/2),
    ], { fill: GRAD_ROLLER, width: W_MAIN });
  }
  for (const ys of [1, -1]) {
    oneTaper(xL1, xMid - gap, -1, ys);
    oneTaper(xMid + gap, xR2,  1, ys);
  }
  // Centerline
  line(xL1 - 0.20, yMid, xR2 + 3.60, yMid, { width: W_AXIS, dash: "dash-dotted" });

  // Exact pressure lines (angle 16 deg from vertical -> slope dx/dy = tan(16 deg))
  const xmL = 0.5 * (xL1 + (xMid - gap)), xmR = 0.5 * ((xMid + gap) + xR2);
  const rm = 0.5 * (rIn + rOut);
  const dx = rm * Math.tan(rad(16));
  const hitL = (mode === "O") ? (xmL - dx) : (xmL + dx);
  const hitR = (mode === "O") ? (xmR + dx) : (xmR - dx);
  for (const ys of [1, -1]) {
    line(xmL - (hitL - xmL) * 0.26, yMid + ys * (rm * 1.26), hitL, yMid, { width: 0.65 });
    line(xmR - (hitR - xmR) * 0.26, yMid + ys * (rm * 1.26), hitR, yMid, { width: 0.65 });
  }
  return { xmL, xmR, rm, hitL, hitR, xL1, xR2 };
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// =========================================================================
// 1. TOP UNIT: X ARRANGEMENT (yMid = 3.15)
// =========================================================================
const topU = drawTaperedUnit(-1.10, 3.15, "X");
label("*X*", 1.22, 5.74, { anchor: "center", size: 12 });
drawMomentArrow(2.15, 3.18, 2.55, [3.95, 5.10]);

// Dimension L (small, inside)
line(topU.hitL, 3.15, topU.hitL, 4.02, { width: 0.55 });
line(topU.hitR, 3.15, topU.hitR, 4.02, { width: 0.55 });
drawDimH(topU.hitL, topU.hitR, 3.88, "$L$", true);

// Force F top-left (pointing down-right along left pressure line!)
// Line direction from (xmL, yMid + rm) to (hitL, yMid)
const xAng = Math.atan2(-topU.rm, topU.hitL - topU.xmL);
const uxX = Math.cos(xAng), uyX = Math.sin(xAng);
const nxX = -Math.sin(xAng), nyX = Math.cos(xAng); // perpendicular to line of action

const pTopL = [topU.xmL, 3.15 + topU.rm];
drawThickRedArrow(pTopL[0] - 1.55 * uxX, pTopL[1] - 1.55 * uyX, pTopL[0] - 0.15 * uxX, pTopL[1] - 0.15 * uyX);
label("$F$", pTopL[0] - 1.15, pTopL[1] + 0.78, { anchor: "center", size: 11, color: C_RED });

// Dashed extension of left pressure line down past bottom bearing
line(pTopL[0], pTopL[1], topU.hitL + 2.95 * uxX, 3.15 + 2.95 * uyX, {
  stroke: C_RED, width: 1.1, dash: [6, 4],
});

// Opposing force F bottom-right (pointing up-left along right bottom pressure line!)
const pBotR = [topU.xmR, 3.15 - topU.rm];
// Right bottom line goes from (xmR, yMid - rm) toward (hitR, yMid) — parallel to left top line!
drawThickRedArrow(pBotR[0] + 1.55 * uxX, pBotR[1] + 1.55 * uyX, pBotR[0] + 0.15 * uxX, pBotR[1] + 0.15 * uyX);
label("$F$", pBotR[0] + 0.96, pBotR[1] - 1.02, { anchor: "center", size: 11, color: C_RED });

// Lever arm h_1 between the two parallel red force lines!
const refX = topU.hitL + 2.65 * uxX, refY = 3.15 + 2.65 * uyX;
// Perpendicular distance between parallel lines passing through (hitL, 3.15) and (hitR, 3.15)
const dH1 = (topU.hitR - topU.hitL) * Math.cos(rad(16));
const ref2X = refX + dH1 * Math.cos(rad(16)), ref2Y = refY + dH1 * Math.sin(rad(16));
drawThinRedArrow(refX - 1.35 * Math.cos(rad(16)), refY - 1.35 * Math.sin(rad(16)), refX, refY);
drawThinRedArrow(ref2X + 1.35 * Math.cos(rad(16)), ref2Y + 1.35 * Math.sin(rad(16)), ref2X, ref2Y);
label("$h_1$", refX - 1.75, refY - 0.18, { anchor: "center", size: 11, color: C_RED });

// =========================================================================
// 2. BOTTOM UNIT: O ARRANGEMENT (yMid = -3.15)
// =========================================================================
const botU = drawTaperedUnit(-1.10, -3.15, "O");
label("*O*", 1.28, -0.35, { anchor: "center", size: 12 });
drawMomentArrow(2.30, -3.12, 2.55, [4.10, -0.82]);

// Dimension l (between roller centers) and L (wide, between pressure centers)
line(botU.xmL, -3.15 + botU.rm, botU.xmL, -0.45, { width: 0.55 });
line(botU.xmR, -3.15 + botU.rm, botU.xmR, -0.45, { width: 0.55 });
drawDimH(botU.xmL, botU.xmR, -0.58, "$l$", false);
line(botU.hitL, -3.15, botU.hitL, -2.28, { width: 0.55 });
line(botU.hitR, -3.15, botU.hitR, -2.28, { width: 0.55 });
drawDimH(botU.hitL, botU.hitR, -2.40, "$L$", false);

// Force F top-left (pointing down-left along left pressure line of O!)
const oAng = Math.atan2(-botU.rm, botU.hitL - botU.xmL);
const uxO = Math.cos(oAng), uyO = Math.sin(oAng);
const pOTopL = [botU.xmL, -3.15 + botU.rm];
drawThickRedArrow(pOTopL[0] - 1.50 * uxO, pOTopL[1] - 1.50 * uyO, pOTopL[0] - 0.15 * uxO, pOTopL[1] - 0.15 * uyO);
label("$F$", pOTopL[0] - 0.72, pOTopL[1] + 0.55, { anchor: "center", size: 11, color: C_RED });

// Dashed extension down-left past bottom bearing
line(pOTopL[0], pOTopL[1], botU.hitL + 2.35 * uxO, -3.15 + 2.35 * uyO, {
  stroke: C_RED, width: 1.1, dash: [6, 4],
});

// Opposing force F bottom-right (pointing up-right along right bottom pressure line!)
const pOBotR = [botU.xmR, -3.15 - botU.rm];
drawThickRedArrow(pOBotR[0] + 1.45 * uxO, pOBotR[1] + 1.45 * uyO, pOBotR[0] + 0.15 * uxO, pOBotR[1] + 0.15 * uyO);
label("$F$", pOBotR[0] + 0.85, pOBotR[1] - 0.60, { anchor: "center", size: 11, color: C_RED });

// Lever arm h_2 (MUCH WIDER than h_1!)
const oRef1X = botU.hitL + 1.98 * uxO, oRef1Y = -3.15 + 1.98 * uyO;
const dH2 = (botU.hitR - botU.hitL) * Math.cos(rad(16));
const oRef2X = oRef1X + dH2 * Math.cos(rad(-16)), oRef2Y = oRef1Y + dH2 * Math.sin(rad(-16));
line(oRef1X, oRef1Y, oRef2X, oRef2Y, { stroke: C_RED, width: 1.0, dash: [5, 4] });
drawThinRedArrow(oRef1X - 1.65 * Math.cos(rad(-16)), oRef1Y - 1.65 * Math.sin(rad(-16)), oRef1X, oRef1Y);
drawThinRedArrow(oRef2X + 1.35 * Math.cos(rad(-16)), oRef2Y + 1.35 * Math.sin(rad(-16)), oRef2X, oRef2Y);
label("$h_2$", oRef1X - 1.05, oRef1Y + 0.85, { anchor: "center", size: 11, color: C_RED });
  ```)
})
