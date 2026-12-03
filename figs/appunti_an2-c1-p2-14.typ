// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const O = [0, 0];
const blue = "#1a5fb4";

// assi cartesiani
line([-3.4, 0], [3.6, 0], { stroke: "#333333", width: 0.7 });
line([0, -2.7], [0, 2.7], { stroke: "#333333", width: 0.7 });

// frecce lungo gli assi (+x e -y)
arrow([2.5, 0], [2.0, 0], { stroke: blue, width: 0.85, headSize: 0.16 });
arrow([0, -1.8], [0, -1.3], { stroke: blue, width: 0.85, headSize: 0.16 });

// raggi convergenti verso l'origine
const rays = [
  [3.5, 26],
  [2.6, 55],
  [2.4, 122],
  [2.5, 158],
  [2.4, 206],
  [2.3, 238],
  [2.4, 298],
  [2.7, 332],
];

for (const [len, deg] of rays) {
  const pOut = polar(len, deg, O);
  line(pOut, O, { stroke: blue, width: 0.85 });
  arrow(mid(pOut, O, 0.35), mid(pOut, O, 0.50), {
    stroke: blue,
    width: 0.85,
    headSize: 0.16,
  });
}

// origine
circle(O, 0.11, { fill: blue, stroke: null });

// etichette
const p26 = polar(3.5, 26, O);
const p55 = polar(2.6, 55, O);
const p332 = polar(2.7, 332, O);

label("cost", p55, { anchor: "above-right", dx: 0.05, dy: 0.05, color: blue });
label("cost", perp(O, p26, 0.12, 0.68), { anchor: "above", color: blue });
label("$1$", perp(O, p26, -0.12, 0.90), { anchor: "below-right", color: blue });
label("$0$", [1.9, 0], { anchor: "below", dy: -0.12, color: blue });
label("$0$", perp(O, p332, -0.12, 0.72), { anchor: "below", color: blue });
```)
