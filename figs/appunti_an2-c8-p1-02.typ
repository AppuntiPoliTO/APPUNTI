// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cAxis = "#334155";
const cBlue = "#1d4ed8";
const r = rect(0, 0, 6.5, 4.5, { fill: "#dbeafe", fillOpacity: 0.45, stroke: cAxis, width: 1.05 });
label("$1$", r.south, { anchor: "below", dy: -0.25, color: cBlue });
```)