// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 2.0;
const ry = 0.65;
const H = 3.2;

const origin = [0, 0];
const xTip = polar(3.0, 215);
const yTip = [4.5, 0];
const zTip = [0, H + 1.05];

const cylColor = "#1a4fa0";
const axisColor = "#1e293b";

// corpo del cilindro
const botPts = linspace(Math.PI, 2 * Math.PI, 80).map(t => [R * Math.cos(t), ry * Math.sin(t)]);
const topPts = linspace(0, Math.PI, 80).map(t => [R * Math.cos(t), H + ry * Math.sin(t)]);
polygon([...botPts, ...topPts], {
  stroke: null,
  fill: linearGradient(
    [["rgba(37, 99, 235, 0.14)", 0], ["rgba(37, 99, 235, 0.04)", 0.45], ["rgba(37, 99, 235, 0.16)", 1]],
    { angle: 0 }
  )
});

// assi x e y (parte interna prima della superficie frontale)
line(origin, xTip, { stroke: axisColor, width: 0.75 });
arrow(origin, xTip, { stroke: axisColor, width: 0.75, headSize: 0.16 });
arrow(origin, yTip, { stroke: axisColor, width: 0.75, headSize: 0.16 });
line(origin, [0, H], { stroke: axisColor, width: 0.65, dash: "dashed" });

// base inferiore
parametric(t => [R * Math.cos(t), ry * Math.sin(t)], 0, Math.PI, {
  stroke: cylColor,
  width: 0.75,
  dash: "dashed"
});
parametric(t => [R * Math.cos(t), ry * Math.sin(t)], Math.PI, 2 * Math.PI, {
  stroke: cylColor,
  width: 1.0
});

// punti sulla circonferenza di base
for (const i of range(12)) {
  const a = rad(i * 30 + 15);
  circle(R * Math.cos(a), ry * Math.sin(a), 0.035, { fill: cylColor, stroke: null });
}
const pBotMark = [R * Math.cos(rad(-60)), ry * Math.sin(rad(-60))];
circle(pBotMark, 0.06, { fill: cylColor, stroke: null });

// generatrici e frecce verticali
line([-R, 0], [-R, H], { stroke: cylColor, width: 1.0 });
const flAng = rad(-135);
const flX = R * Math.cos(flAng);
const flY = ry * Math.sin(flAng);
arrow([flX, flY], [flX, H + flY], { stroke: cylColor, width: 0.85, headSize: 0.16 });
arrow([R, 0], [R, H], { stroke: cylColor, width: 1.0, headSize: 0.16 });

// base superiore
ellipse(0, H, R, ry, {
  stroke: cylColor,
  width: 1.0,
  fill: "rgba(37, 99, 235, 0.10)"
});
ellipse(0, H, R - 0.06, ry - 0.025, {
  stroke: cylColor,
  width: 0.55
});
circle(0.6 * R, H - 0.35 * ry, 0.06, { fill: cylColor, stroke: null });

// asse z sopra la base superiore
arrow([0, H], zTip, { stroke: axisColor, width: 0.75, headSize: 0.16 });
circle(0, H, 0.035, { fill: axisColor, stroke: null });

// etichette
label("$x$", xTip, { anchor: "below-right", dx: 0.05, dy: -0.02 });
label("$y$", yTip, { anchor: "below", dy: -0.1 });
label("$R$", [R + 0.45, -0.08], { anchor: "below", dy: -0.06 });
label("$4$", [0, H + 0.04], { anchor: "above-left", dx: -0.1, dy: 0.04 });
```)
