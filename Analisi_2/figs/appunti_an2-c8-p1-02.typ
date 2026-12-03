// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const blue = "#1557b0";
const r = rect(0, 0, 6.5, 4.5, { stroke: blue, width: 1 });
label("$1$", r.south, { anchor: "below", dy: -0.25, color: blue });
```)
