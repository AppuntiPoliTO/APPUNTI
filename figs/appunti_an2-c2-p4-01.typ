// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const O = [0, 0];

// assi cartesiani 3D
style({ stroke: "#333333", width: 0.75, cap: "round" });
line(O, [0, 3.4]);
line(O, [4.4, 0]);
line(O, polar(2.2, 225, O));

// vettori secondari del campo
const fieldColor = "#1f5fa8";
const secondary = [
  { base: [-0.7, 2.0], len: 1.3, deg: 104 },
  { base: [0.85, 2.0], len: 1.3, deg: 62 },
  { base: [0.75, -0.9], len: 1.0, deg: 162 },
];

for (const v of secondary) {
  const tip = polar(v.len, v.deg, v.base);
  circle(v.base, 0.045, { fill: fieldColor, stroke: null });
  arrow(v.base, tip, {
    stroke: fieldColor,
    width: 0.95,
    headSize: 0.17,
    headAngle: 22,
  });
}

// vettore principale
const pMain = [2.3, 2.0];
const tipMain = polar(2.8, 30, pMain);
circle(pMain, 0.055, { fill: fieldColor, stroke: null });
arrow(pMain, tipMain, {
  stroke: fieldColor,
  width: 1.15,
  headSize: 0.2,
  headAngle: 22,
});

// richiamo ed etichette
const cStart = perp(pMain, tipMain, -0.18, 0.56);
const cEnd = vadd(cStart, [0.42, -0.22]);
bezier(cStart[0], cStart[1], cStart[0] + 0.06, cEnd[1], cEnd[0], cEnd[1], {
  stroke: "#444444",
  width: 0.55,
  cap: "round",
});

label("$(x, y, z)$", pMain, { anchor: "below", dy: -0.14 });
label("$F(x, y, z)$", cEnd, { anchor: "right", dx: 0.08 });
```)
