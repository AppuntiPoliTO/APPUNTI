// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const yTop = 2.4;
const yBot = 0.4;
const xTerm = 0.8;
const rTerm = 0.06;

const xV = 0.62;
const xReq0 = 1.4;
const xReq1 = 2.4;
const xXeq0 = 2.75;
const xXeq1 = 3.85;
const xGap = 4.6;
const xXr0 = 5.65;
const xXr1 = 6.75;
const xRr0 = 7.15;
const xRr1 = 8.15;
const xEnd = 8.7;

const hRes = 0.36;
const colCond = "#000000";
const colCurr = "#1f4e8c";
const colVolt = "#8c3824";
const colDash = "#666666";

function drawCoil(x1, y, x2) {
  const n = 4;
  const s = 0.04;
  const a = 0.09;
  const r = 0.115;
  const u0 = 1.22;
  const uMin = u0;
  const uMax = 2 * Math.PI * n - u0;
  const rawX0 = s * uMin - a * Math.sin(uMin);
  const rawX1 = s * uMax - a * Math.sin(uMax);
  const scaleX = (x2 - x1) / (rawX1 - rawX0);
  const cos0 = Math.cos(uMin);
  parametric(
    u => [
      x1 + (s * u - a * Math.sin(u) - rawX0) * scaleX,
      y + r * (cos0 - Math.cos(u))
    ],
    uMin,
    uMax,
    { samples: 160, stroke: colCond, width: 1 }
  );
}

rect(1.15, 1.98, 2.95, 1.28, { fill: null, stroke: colDash, width: 0.5, dash: "dashed" });

line(xGap, 0.05, xGap, 3.3, { stroke: colDash, width: 0.5, dash: "dashed" });

line(xTerm + rTerm, yTop, xReq0, yTop, { stroke: colCond, width: 1 });
line(xReq1, yTop, xXeq0, yTop, { stroke: colCond, width: 1 });
line(xXeq1, yTop, xXr0, yTop, { stroke: colCond, width: 1 });
line(xXr1, yTop, xRr0, yTop, { stroke: colCond, width: 1 });
polyline([[xRr1, yTop], [xEnd, yTop], [xEnd, yBot], [xTerm + rTerm, yBot]], {
  stroke: colCond,
  width: 1
});

rect(xReq0, yTop - hRes / 2, xReq1 - xReq0, hRes, {
  fill: "white",
  stroke: colCond,
  width: 1
});
drawCoil(xXeq0, yTop, xXeq1);
drawCoil(xXr0, yTop, xXr1);
rect(xRr0, yTop - hRes / 2, xRr1 - xRr0, hRes, {
  fill: "white",
  stroke: colCond,
  width: 1
});

circle(xTerm, yTop, rTerm, { fill: "white", stroke: colCond, width: 1 });
circle(xTerm, yBot, rTerm, { fill: "white", stroke: colCond, width: 1 });

arrow([xV, yBot + 0.14], [xV, yTop - 0.14], {
  stroke: colVolt,
  width: 0.9,
  headSize: 0.14
});
arrow([4.92, yTop], [5.28, yTop], {
  stroke: colCurr,
  width: 0.9,
  headSize: 0.14
});

label('$overline(V)_("eq")$', xV, (yTop + yBot) / 2, {
  anchor: "left",
  dx: -0.15,
  size: 9,
  color: colVolt
});
label('$R_("eq")$', (xReq0 + xReq1) / 2, yTop + hRes / 2, {
  anchor: "above",
  dy: 0.16,
  size: 9,
  color: colCond
});
label('$X_("eq")$', (xXeq0 + xXeq1) / 2, yTop + hRes / 2, {
  anchor: "above",
  dy: 0.16,
  size: 9,
  color: colCond
});
label('$overline(Z)_("eq")$', 2.625, 1.98, {
  anchor: "below",
  dy: -0.15,
  size: 9,
  color: colCond
});
label("traferro", xGap, 1.2, {
  anchor: "right",
  dx: 0.15,
  size: 9,
  color: colDash
});
label("$overline(I)'_r$", 5.1, yTop, {
  anchor: "above",
  dy: 0.22,
  size: 9,
  color: colCurr
});
label("$X'_(d r)$", (xXr0 + xXr1) / 2, yTop + hRes / 2, {
  anchor: "above",
  dy: 0.16,
  size: 9,
  color: colCond
});
label("$R'_r / s$", (xRr0 + xRr1) / 2, yTop + hRes / 2, {
  anchor: "above",
  dy: 0.16,
  size: 9,
  color: colCond
});
```)
