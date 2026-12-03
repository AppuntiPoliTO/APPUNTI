// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const blue = "#1557b0";
const w = 6.8, h = 4.6;
const outer = rect(0, 0, w, h, { stroke: blue, width: 1 });

const pTop1 = mid(outer.nw, outer.ne);
const pBot1 = mid(outer.sw, outer.se);
line(pTop1, pBot1, { stroke: blue, width: 0.85 });

line(outer.center, outer.east, { stroke: blue, width: 0.85 });

const pMid2 = mid(outer.center, outer.east);
const pBot2 = mid(pBot1, outer.se);
line(pMid2, pBot2, { stroke: blue, width: 0.85 });

const pLeft3 = mid(pMid2, pBot2);
const pRight3 = mid(outer.east, outer.se);
line(pLeft3, pRight3, { stroke: blue, width: 0.85 });

const c2 = mid(outer.west, outer.center);
const c4 = mid(pTop1, outer.east);
const c8 = mid(outer.center, pBot2);
const c16 = mid(pLeft3, outer.se);

label("$1/2$", c2, { color: blue });
label("$1/4$", c4, { color: blue });
label("$1/8$", c8, { color: blue });

const pLabel16 = [pBot2[0] + 0.35, -0.85];
line(pLabel16, c16, { stroke: blue, width: 0.7 });
label("$1/16$", pLabel16, { anchor: "below", dy: -0.1, color: blue });
```)
