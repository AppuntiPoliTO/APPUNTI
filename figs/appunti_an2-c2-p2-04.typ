// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cDom = "#1d4ed8";
const cSurf = "#15803d";
const cMax = "#b91c1c";
const cParam = "#475569";

const w = 5.4;
const dx = 2.0;
const dy = 1.4;
const fl = [-w / 2 - dx / 2, 0];
const fr = [w / 2 - dx / 2, 0];
const br = [fr[0] + dx, dy];
const bl = [fl[0] + dx, dy];

const x0 = 0;
const y0 = dy / 2;
const k = 1.15;
const xSpan = 1.38;

plot(x => y0 - k * (x - x0) ** 2, -xSpan, xSpan, {
  samples: 160,
  stroke: cSurf,
  width: 1.3,
});

polygon([fl, fr, br, bl], {
  stroke: cDom,
  width: 0.85,
  fill: "#dbeafe",
  fillOpacity: 0.48,
});

const pBottom = [x0, -1.65];
line([x0, y0], pBottom, { stroke: cParam, width: 0.8, dash: "dashed" });
circle(x0, y0, 0.085, { fill: cMax, stroke: "white", width: 0.6 });
circle(pBottom[0], pBottom[1], 0.055, { fill: cParam, stroke: null });

label("$P_0$", pBottom, { anchor: "below", dy: -0.08, color: cParam });
```)