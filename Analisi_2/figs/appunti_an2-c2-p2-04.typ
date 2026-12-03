// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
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
  stroke: "#1565c0",
  width: 1.2,
});

polygon([fl, fr, br, bl], {
  stroke: "#222222",
  width: 0.85,
  fill: "#dbeafe",
  fillOpacity: 0.45,
});

const pBottom = [x0, -1.65];
line([x0, y0], pBottom, { stroke: "#222222", width: 0.7 });
circle(x0, y0, 0.08, { fill: "#1565c0", stroke: null });

label("$P_0$", pBottom, { anchor: "below", dy: -0.08 });
```)
