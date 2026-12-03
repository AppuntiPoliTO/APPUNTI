// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ink = "#164488";

const O = [2.60, 1.50];
const R = 1.75;
const ry = 0.56;
const H = 2.65;
const TopC = [O[0], O[1] + H];

// disco di base D nel piano xy
ellipse(O[0], O[1], R, ry, {
  stroke: ink,
  width: 0.9,
  fill: "#eaf3fc",
  fillOpacity: 0.55,
});

// assi cartesiani
line(O, [5.35, 1.50], { stroke: ink, width: 0.75 });
line(O, polar(3.10, 218, O), { stroke: ink, width: 0.75 });

// linee di proiezione verticali tra D e il disco superiore
line([O[0] - R, O[1]], [TopC[0] - R, TopC[1]], {
  stroke: ink,
  width: 0.65,
  dash: "dashed",
});
line([O[0] + R, O[1]], [TopC[0] + R, TopC[1]], {
  stroke: ink,
  width: 0.65,
});

// punti di tangenza delle generatrici del cono con l'ellisse superiore
const sinA = -ry / H;
const degR = deg(Math.asin(sinA));
const degL = 180 - degR;
const pR = [TopC[0] + R * Math.cos(rad(degR)), TopC[1] + ry * Math.sin(rad(degR))];
const pL = [TopC[0] + R * Math.cos(rad(degL)), TopC[1] + ry * Math.sin(rad(degL))];

// corpo conico Omega
const coneBody = path({
  stroke: null,
  fill: linearGradient(["#dcebfa", "#f3f8fe"], { angle: 0 }),
  fillOpacity: 0.65,
});
coneBody.moveTo(O[0], O[1]);
coneBody.lineTo(pL[0], pL[1]);
for (let d = degL; d <= 360 + degR; d += 4) {
  coneBody.lineTo(TopC[0] + R * Math.cos(rad(d)), TopC[1] + ry * Math.sin(rad(d)));
}
coneBody.lineTo(pR[0], pR[1]);
coneBody.close();

// disco superiore z = 1
ellipse(TopC[0], TopC[1], R, ry, {
  stroke: ink,
  width: 1.0,
  fill: "#d8e9fb",
  fillOpacity: 0.72,
});

// generatrici laterali estese oltre z = 1
const dirL = vnorm(vsub(pL, O));
const dirR = vnorm(vsub(pR, O));
line(O, vadd(pL, vmul(dirL, 0.75)), { stroke: ink, width: 1.0 });
line(O, vadd(pR, vmul(dirR, 0.75)), { stroke: ink, width: 1.0 });

// asse z e quota 1
line(O, [O[0], 5.85], { stroke: ink, width: 0.75 });
circle(TopC, 0.045, { fill: ink, stroke: null });
label("$1$", TopC, { anchor: "above-right", dx: 0.08, dy: 0.06, color: ink });

// etichetta dominio Omega
label("$Omega$", [2.95, 3.25], { color: ink });

// normali uscenti su dOmega
const nTopBase = [2.05, 4.18];
arrow(nTopBase, vadd(nTopBase, [0, 1.15]), {
  stroke: ink,
  width: 1.0,
  headSize: 0.18,
  headAngle: 25,
});

const nL = [-dirL[1], dirL[0]];
const nLBase = [2.05, 2.75];
arrow(nLBase, vadd(nLBase, vmul(nL, 1.15)), {
  stroke: ink,
  width: 1.0,
  headSize: 0.18,
  headAngle: 25,
});

const nR = [dirR[1], -dirR[0]];
const nRBase = [3.22, 2.88];
arrow(nRBase, vadd(nRBase, vmul(nR, 1.15)), {
  stroke: ink,
  width: 1.0,
  headSize: 0.18,
  headAngle: 25,
});

// richiamo ed etichetta D
const dEnd = [3.85, 0.72];
bezier(3.25, 1.25, 3.30, 0.88, dEnd[0], dEnd[1], { stroke: ink, width: 0.65 });
label("$D$", dEnd, { anchor: "right", dx: 0.08, color: ink });

// etichetta dOmega con due frecce di richiamo
function curvedArrow(p0, pc, p1, opts) {
  const tCut = 0.93;
  const u = 1 - tCut;
  const pCut = [
    u * u * p0[0] + 2 * u * tCut * pc[0] + tCut * tCut * p1[0],
    u * u * p0[1] + 2 * u * tCut * pc[1] + tCut * tCut * p1[1],
  ];
  const cSub = mid(p0, pc, tCut);
  bezier(p0[0], p0[1], cSub[0], cSub[1], pCut[0], pCut[1], {
    stroke: opts.stroke,
    width: opts.width,
  });
  arrow(pCut, p1, opts);
}

const dOmegaPos = [6.35, 5.25];
label("$partial Omega$", dOmegaPos, { anchor: "above-right", dx: 0.05, dy: 0.02, color: ink });

curvedArrow([6.18, 5.38], [5.10, 5.75], [3.52, 4.18], {
  stroke: ink,
  width: 0.65,
  headSize: 0.16,
  headAngle: 24,
});

curvedArrow([6.65, 5.05], [6.35, 3.35], [3.70, 3.05], {
  stroke: ink,
  width: 0.65,
  headSize: 0.16,
  headAngle: 24,
});
```)
