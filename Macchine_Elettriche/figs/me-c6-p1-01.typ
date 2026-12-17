// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const xL = 0, xM = 2.6, xR = 7.4;
const y0 = 0, y1 = 3.4;
const cy = 1.4, rSrc = 0.48;
const capW = 0.72, capGap = 0.24;
const resW = 1.1, resH = 0.40, xRes = 4.8;
const cWire = "#000000", cCurr = "#1f4e8c", cVolt = "#8c3824";
const arrOpts = { width: 0.9, headSize: 0.16, headAngle: 24 };

style({ stroke: cWire, width: 1 });

const srcI = circle(xL, cy, rSrc);
line(srcI.west, srcI.east);

const srcV = circle(xR, cy, rSrc);
line(srcV.north, srcV.south);
label("$+$", polar(rSrc + 0.08, 45, srcV.center), { anchor: "above-right", dx: 0.04, dy: 0.04, size: 9, color: cWire });

const yCtop = cy + capGap / 2, yCbot = cy - capGap / 2;
line([xM - capW / 2, yCtop], [xM + capW / 2, yCtop]);
line([xM - capW / 2, yCbot], [xM + capW / 2, yCbot]);

const res = rect(xRes - resW / 2, y1 - resH / 2, resW, resH);

line([xL, y0], [xR, y0]);
line([xL, y0], srcI.south);
line(srcI.north, [xL, y1]);
line([xL, y1], [xM, y1]);
line([xM, y1], [xM, yCtop]);
line([xM, yCbot], [xM, y0]);
line([xM, y1], res.west);
line(res.east, [xR, y1]);
line([xR, y1], srcV.north);
line(srcV.south, [xR, y0]);

circle(xM, y1, 0.065, { fill: cWire, stroke: null });
circle(xM, y0, 0.065, { fill: cWire, stroke: null });

arrow([xL, 2.48], [xL, 2.80], { ...arrOpts, stroke: cCurr });
arrow([xM, 2.95], [xM, 2.63], { ...arrOpts, stroke: cCurr });
arrow([3.02, y1], [3.34, y1], { ...arrOpts, stroke: cCurr });

const rTh = 2.4, cxTh = xM + 0.30 - rTh * Math.cos(rad(32)), cyTh = 1.60;
arcArrow(cxTh, cyTh, rTh, -32, 32, { ...arrOpts, stroke: cVolt });

const rDt = 2.1, cxDt = xRes, cyDt = 3.05 + rDt * Math.cos(rad(35));
arcArrow(cxDt, cyDt, rDt, -55, -125, { ...arrOpts, stroke: cVolt });

label("$P_d$", [xL, 2.64], { anchor: "left", dx: -0.16, size: 9, color: cCurr });
label("$P_\"accum\"$", [xM, 2.79], { anchor: "left", dx: -0.16, size: 9, color: cCurr });
label("$P_\"scamb\"$", [3.18, y1], { anchor: "above", dy: 0.16, size: 9, color: cCurr });
label("$C_\"th\"$", [xM - capW / 2, cy], { anchor: "left", dx: -0.16, size: 9, color: cWire });
label("$R_\"th\"$", res.north, { anchor: "above", dy: 0.16, size: 9, color: cWire });
label("$theta(t)$", [cxTh + rTh, cyTh], { anchor: "right", dx: 0.16, size: 9, color: cVolt });
label("$Delta theta(t)$", [cxDt, cyDt - rDt], { anchor: "below", dy: -0.16, size: 9, color: cVolt });
label("$theta_a$", srcV.west, { anchor: "left", dx: -0.16, size: 9, color: cVolt });
```)
