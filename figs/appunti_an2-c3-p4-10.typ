// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const y1 = 1.55;
const h = 2.15;
const zApex = 3.6;
const blue = "#1a4d8f";
const axisColor = "#334155";

const A = [0, zApex];
const L_bot = [-y1, 0];
const R_bot = [y1, 0];
const L_top = [-y1, h];
const R_top = [y1, h];

// riempimento e tratteggio orizzontale della sezione
polygon([L_bot, R_bot, R_top, A, L_top], { fill: "#1a4d8f14", stroke: null });

const dz = 0.30;
for (let z = dz; z < zApex - 0.12; z += dz) {
  const halfW = z <= h ? y1 : y1 * (zApex - z) / (zApex - h);
  if (halfW > 0.05) {
    line([-halfW, z], [halfW, z], { stroke: blue, width: 0.5 });
  }
}

// assi y e z
axes(-3.3, 3.6, -0.8, 4.5, {
  xStep: false,
  yStep: false,
  xLabel: "$y$",
  yLabel: "$z$",
  stroke: axisColor,
  width: 0.65,
  headSize: 0.14
});

// pareti verticali e lati obliqui del cono
style({ stroke: blue, width: 1.0, cap: "round" });
line(L_bot, L_top);
line(R_bot, R_top);
line(A, mid(A, L_top, 1.55));
line(A, mid(A, R_top, 1.55));

// tacche e punti di riferimento
line([-y1, -0.08], [-y1, 0.08], { stroke: blue, width: 0.85 });
line([y1, -0.08], [y1, 0.08], { stroke: blue, width: 0.85 });
circle(A, 0.065, { fill: blue, stroke: null });

// etichette
label("$-1$", [-y1, 0], { anchor: "below", dy: -0.14, color: blue });
label("$1$", [y1, 0], { anchor: "below", dy: -0.14, color: blue });
label("$4$", A, { anchor: "above-left", dx: -0.1, dy: 0.08, color: blue });
```)
