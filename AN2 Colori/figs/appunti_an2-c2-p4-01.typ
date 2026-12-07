// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const O = [0, 0];
const cAxis  = "#334155";
const cSec   = "#1d4ed8";
const cMain  = "#b91c1c";
const cParam = "#475569";

// assi cartesiani 3D (grafite)
style({ stroke: cAxis, width: 0.75, cap: "round" });
line(O, [0, 3.4]);
line(O, [4.4, 0]);
line(O, polar(2.2, 225, O));

// vettori secondari del campo (blu)
const secondary = [
  { base: [-0.7, 2.0], len: 1.3, deg: 104 },
  { base: [0.85, 2.0], len: 1.3, deg: 62 },
  { base: [0.75, -0.9], len: 1.0, deg: 162 },
];

for (const v of secondary) {
  const tip = polar(v.len, v.deg, v.base);
  circle(v.base, 0.045, { fill: cSec, stroke: null });
  arrow(v.base, tip, {
    stroke: cSec,
    width: 0.95,
    headSize: 0.17,
    headAngle: 22,
  });
}

// vettore principale (bordeaux) e punto di applicazione (ambra)
const pMain = [2.3, 2.0];
const tipMain = polar(2.8, 30, pMain);
arrow(pMain, tipMain, {
  stroke: cMain,
  width: 1.25,
  headSize: 0.2,
  headAngle: 22,
});
circle(pMain, 0.065, { fill: cParam, stroke: "white", width: 0.6 });

// richiamo ed etichette abbinate ai colori
const cStart = perp(pMain, tipMain, -0.18, 0.56);
const cEnd = vadd(cStart, [0.42, -0.22]);
bezier(cStart[0], cStart[1], cStart[0] + 0.06, cEnd[1], cEnd[0], cEnd[1], {
  stroke: cMain,
  width: 0.55,
  cap: "round",
});

label("$(x, y, z)$", pMain, { anchor: "below", dy: -0.14, color: cParam });
label("$F(x, y, z)$", cEnd, { anchor: "right", dx: 0.08, color: cMain });
```)