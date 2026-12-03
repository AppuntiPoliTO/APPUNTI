// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const rOut = 3.2;
const rIn = 1.15;

// riempimento delle due semicorone
const d2 = path({ fill: "#dbeafe", stroke: null });
d2.moveTo(rOut, 0)
  .arc(0, 0, rOut, 0, 180)
  .lineTo(-rIn, 0)
  .arc(0, 0, rIn, 180, 0)
  .close();

const d1 = path({ fill: "#eff6ff", stroke: null });
d1.moveTo(rOut, 0)
  .arc(0, 0, rOut, 0, -180)
  .lineTo(-rIn, 0)
  .arc(0, 0, rIn, -180, 0)
  .close();

// contorni della corona e taglio orizzontale
circle(0, 0, rOut, { stroke: "#1d4ed8", width: 0.95 });
circle(0, 0, rIn, { stroke: "#1d4ed8", width: 0.95 });
line([-rOut, 0], [-rIn, 0], { stroke: "#1d4ed8", width: 0.85 });
line([rIn, 0], [rOut, 0], { stroke: "#1d4ed8", width: 0.85 });

// etichette dei due sottodomini
const yMid = 0.5 * (rIn + rOut);
label("$D_2$", 0, yMid, { anchor: "center", size: 11, color: "#1e3a8a" });
label("$D_1$", 0, -yMid, { anchor: "center", size: 11, color: "#1e3a8a" });
```)
