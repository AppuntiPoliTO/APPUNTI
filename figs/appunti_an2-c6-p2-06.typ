// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const col = "#1d4ea3";
style({ stroke: col, cap: "round", join: "round" });

// assi 3D
const O = [2.4, 2.0];
arrow(O, [2.4, 5.2], { width: 0.8, headSize: 0.18 });
line(O, [6.0, 2.0], { width: 0.8 });
line(O, polar(2.8, 223, O), { width: 0.8 });

// geometria della retta obliqua e centro delle ellissi
const lineDeg = 24;
const Pcross = [2.4, 2.75];
const Pleft = polar(2.5, lineDeg + 180, Pcross);
const C = polar(2.85, lineDeg, Pcross);
const Pright = polar(3.0, lineDeg, C);

// ellissi concentriche
const rings = [
  { rx: 0.37, ry: 1.02 },
  { rx: 0.225, ry: 0.62 },
  { rx: 0.10, ry: 0.28 },
  { rx: 0.04, ry: 0.10 }
];
for (const r of rings) {
  ellipse(C, r.rx, r.ry, { width: 0.75 });
}

// retta obliqua passante per il centro
line(polar(0.025, lineDeg, C), polar(0.55, lineDeg, C), {
  stroke: "white",
  width: 2.8,
  cap: "butt"
});
line(Pleft, Pright, { width: 1.05 });
```)
