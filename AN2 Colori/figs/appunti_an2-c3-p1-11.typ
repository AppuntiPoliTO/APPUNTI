// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const rOut = 3.2;
const rIn = 1.15;

// riempimento delle due semicorone
const d2 = path({ fill: "#dcfce7", stroke: null });
d2.moveTo(rOut, 0)
  .arc(0, 0, rOut, 0, 180)
  .lineTo(-rIn, 0)
  .arc(0, 0, rIn, 180, 0)
  .close();

const d1 = path({ fill: "#dbeafe", stroke: null });
d1.moveTo(rOut, 0)
  .arc(0, 0, rOut, 0, -180)
  .lineTo(-rIn, 0)
  .arc(0, 0, rIn, -180, 0)
  .close();

// contorni della corona e taglio orizzontale
circle(0, 0, rOut, { stroke: "#1d4ed8", width: 1.0 });
circle(0, 0, rIn, { stroke: "#15803d", width: 1.0 });
line([-rOut, 0], [-rIn, 0], { stroke: "#b91c1c", width: 1.25 });
line([rIn, 0], [rOut, 0], { stroke: "#b91c1c", width: 1.25 });

// etichette dei due sottodomini
const yMid = 0.5 * (rIn + rOut);
label("$D_2$", 0, yMid, { anchor: "center", size: 11, color: "#15803d" });
label("$D_1$", 0, -yMid, { anchor: "center", size: 11, color: "#1d4ed8" });
```)