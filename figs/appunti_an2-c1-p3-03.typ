// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const col = "#1d4ed8";
const hw = 0.42;
const yBase = -2.05;

// dominio esterno e intorno di (x_0, y_0)
ellipse(-0.6, 0.15, 2.1, 1.45, { stroke: col, width: 0.9 });
circle(0, 0, 0.85, { stroke: col, width: 0.85 });

// segmento orizzontale nell'intorno e centro (x_0, y_0)
line(-hw, 0, hw, 0, { stroke: col, width: 2.2, cap: "butt" });
for (const s of [-1, 1]) {
  line(s * hw, -0.09, s * hw, 0.09, { stroke: col, width: 0.85 });
}
circle(0, 0, 0.055, { fill: col, stroke: null });

// proiezione su y_0
const yLine = line(-hw, 0, -3.7, 0, { stroke: col, width: 0.6 });
label("$y_0$", yLine.west, { anchor: "left", dx: -0.1, color: col });

// proiezione sull'asse x e intervallo aperto intorno a x_0
line(-1.8, yBase, 2.4, yBase, { stroke: col, width: 0.65 });
line(0, 0, 0, yBase, { stroke: col, width: 0.6 });
line(0, yBase - 0.1, 0, yBase + 0.1, { stroke: col, width: 0.75 });
line(-hw, yBase, hw, yBase, { stroke: col, width: 2.2, cap: "butt" });
for (const s of [-1, 1]) {
  bezier(
    s * (hw - 0.04),
    yBase - 0.14,
    s * (hw + 0.05),
    yBase,
    s * (hw - 0.04),
    yBase + 0.14,
    { stroke: col, width: 0.85 }
  );
}
label("$x_0$", [0, yBase - 0.1], { anchor: "below", dy: -0.08, color: col });

// richiamo per (x, y_0)
const pCallout = [1.55, 1.28];
bezier(pCallout[0], pCallout[1], 0.55, 1.05, -0.18, 0.02, {
  stroke: col,
  width: 0.6
});
label("$(x, y_0)$", pCallout, { anchor: "right", dx: 0.1, color: col });
```)
