// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const w = 6.8, h = 4.6;
const cGreen = "#15803d";
const cAmber = "#475569";
const cBlue = "#1d4ed8";
const cRed = "#b91c1c";

// regioni colorate semanticamente
rect(0, 0, w / 2, h, { fill: "#dcfce7", fillOpacity: 0.65, stroke: null });
rect(w / 2, h / 2, w / 2, h / 2, { fill: "#f1f5f9", fillOpacity: 0.65, stroke: null });
rect(w / 2, 0, w / 4, h / 2, { fill: "#dbeafe", fillOpacity: 0.65, stroke: null });
rect(3 * w / 4, h / 4, w / 4, h / 4, { fill: "#fee2e2", fillOpacity: 0.65, stroke: null });

const outer = rect(0, 0, w, h, { stroke: "#334155", width: 1.05 });

const pTop1 = mid(outer.nw, outer.ne);
const pBot1 = mid(outer.sw, outer.se);
line(pTop1, pBot1, { stroke: "#334155", width: 0.9 });

line(outer.center, outer.east, { stroke: "#334155", width: 0.9 });

const pMid2 = mid(outer.center, outer.east);
const pBot2 = mid(pBot1, outer.se);
line(pMid2, pBot2, { stroke: "#334155", width: 0.9 });

const pLeft3 = mid(pMid2, pBot2);
const pRight3 = mid(outer.east, outer.se);
line(pLeft3, pRight3, { stroke: "#334155", width: 0.9 });

const c2 = mid(outer.west, outer.center);
const c4 = mid(pTop1, outer.east);
const c8 = mid(outer.center, pBot2);
const c16 = mid(pLeft3, outer.se);

label("$1/2$", c2, { color: cGreen });
label("$1/4$", c4, { color: cAmber });
label("$1/8$", c8, { color: cBlue });

const pLabel16 = [pBot2[0] + 0.35, -0.85];
line(pLabel16, c16, { stroke: cRed, width: 0.75 });
label("$1/16$", pLabel16, { anchor: "below", dy: -0.1, color: cRed });
```)