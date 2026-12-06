// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const blue = "#1a4db3";
const planeFill = "#1a4db312";

style({ stroke: blue, width: 0.9, join: "round" });

// piano sinistro
const p1BL = [0, 0.2];
const p1BR = [1.0, 0.2];
const p1Slant = polar(1.9, 60);
const p1TR = vadd(p1BR, p1Slant);
const p1TL = vadd(p1BL, p1Slant);
polygon([p1BL, p1BR, p1TR, p1TL], { fill: planeFill });

// vettore nel piano sinistro
const c1 = mid(p1BL, p1TR);
arrow(
  vadd(c1, polar(0.45, 202)),
  vadd(c1, polar(0.45, 22)),
  { width: 1.0, headSize: 0.18, headAngle: 25 }
);

// vettore a destra del piano sinistro
const lOutStart = [1.8, 0.65];
const lOutEnd = vadd(lOutStart, polar(1.15, 0));
arrow(lOutStart, lOutEnd, { width: 1.0, headSize: 0.18, headAngle: 25 });

// piano destro
const p2BL = [4.3, 0.1];
const p2BR = [6.15, 0.1];
const p2Slant = polar(1.65, 38);
const p2TR = vadd(p2BR, p2Slant);
const p2TL = vadd(p2BL, p2Slant);
polygon([p2BL, p2BR, p2TR, p2TL], { fill: planeFill });

// vettore v
const c2 = mid(p2BL, p2TR);
const vTop = vadd(c2, polar(1.45, 90));
arrow(c2, vTop, { width: 1.0, headSize: 0.18, headAngle: 25 });
label("$overline(v)$", mid(c2, vTop, 0.85), { anchor: "right", dx: 0.1, color: blue });

// vettore u
const uStart = [7.15, 0.5];
const uEnd = vadd(uStart, polar(1.15, 0));
arrow(uStart, uEnd, { width: 1.0, headSize: 0.18, headAngle: 25 });
label("$overline(u)$", mid(uStart, uEnd, 0.55), { anchor: "below", dy: -0.1, color: blue });
```)
