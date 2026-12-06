#import "../style.typ": c-tabella-head, c-tabella-head-text, c-tabella-stripe, c-tabella-stroke

#pagebreak(weak: true)
#v(0.2cm)
#block(width: 100%, below: 0.6em, sticky: true, {
  text(size: 8.5pt, fill: black, weight: "semibold", tracking: 0.1em)[APPENDICE D'ESAME]
  v(0.08em)
  show heading.where(level: 1): set text(size: 16pt, weight: "bold", fill: black)
  heading(level: 1, numbering: none, outlined: true)[Mappa sinottica dei teoremi chiave (Cap. 1–10)]
  v(-0.2em)
  line(length: 100%, stroke: 0.8pt + black)
})

#set par(justify: false, leading: 0.45em)
#set text(size: 8.6pt)

#table(
  columns: (0.95fr, 1.15fr, 1.45fr, 1.2fr),
  stroke: 0.45pt + c-tabella-stroke,
  inset: (x: 4.5pt, y: 3.6pt),
  fill: (x, y) => if y == 0 { c-tabella-head } else if calc.rem(y, 2) == 1 { c-tabella-stripe } else { white },
  table.header(
    text(fill: c-tabella-head-text, weight: "bold")[Teorema / Strumento],
    text(fill: c-tabella-head-text, weight: "bold")[Ipotesi essenziali],
    text(fill: c-tabella-head-text, weight: "bold")[Tesi / Formula operativa],
    text(fill: c-tabella-head-text, weight: "bold")[Trappola d'esame],
  ),
  [*1. Differenziale & gradiente*], [$f$ diff. in $P_0$ ($C^1$ suff.)], [$z = f(P_0) + nabla f(P_0) dot (P - P_0)$ \ $partial_v f = nabla f dot arrow(v)$], [Normalizzare sempre $arrow(v) = arrow(u) / (abs(arrow(u)))$; deriv. parziali non implicano diff.],
  [*2. Punti critici & Hessiana*], [$f in C^2$, $nabla f(P_0) = 0$], [$D = det H_f$: $D > 0, f_(x x) > 0 =>$ min; $D > 0, f_(x x) < 0 =>$ max; $D < 0 =>$ sella], [Se $det H_f = 0$ (es. $plus.minus y^2$), studia $Delta f = f - f(P_0)$ localmente!],
  [*3. Riduzione 2D & Jacobiano*], [$D$ convesso; $Phi$ biettiva $C^1$], [$dif x dif y = abs(det J Phi) dif u dif v$ \ polari: $rho$; ellissi: $a b rho$], [Mai dimenticare $rho$ (o $a b rho$); scambiare ordine per $e^(plus.minus y^2)$],
  [*4. Integrali 3D (fili/strati)*], [$Omega$ chiuso/limitato, $f in C^0$], [Cilindriche: $rho$ \ Sferiche: $rho^2 sin phi.alt$ ($z = rho cos phi.alt$)], [$rho$ cilindrica $!=$ sferica; $phi.alt in [0, pi]$ dal semiasse $+z$],
  [*5. Lavoro & Conservativi*], [$Omega$ aperto connesso; $F in C^1$ \ $Omega$ *sempl. connesso*], [$F = nabla U => integral_gamma F dif ell = U(B) - U(A)$ \ $"rot" F = 0 =>$ cons. su sempl. conn.], [$"rot" F = 0$ su $RR^2 without {(0,0)}$ *non* implica cons. (verifica buco)],
  [*6. Teorema di Green (2D)*], [$D$ Jordan, $partial D$ reg. a tratti, $F in C^1(D)$], [$integral.cont_(partial D^+) F dif ell = integral_D (partial_x F_2 - partial_y F_1) dif x dif y$], [Bordo esterno *antiorario*, buchi *orari*; segno $-$ se orario],
  [*7. Gauss (Divergenza 3D)*], [$Omega$ solido reg., $partial Omega$ *chiusa*, $F in C^1$], [$integral_(partial Omega) F dot arrow(n) dif sigma = integral_Omega op("div") F dif x dif y dif z$], [Solo su superfici *chiuse*: se manca un tappo, chiudi e sottrai!],
  [*8. Stokes (Rotore 3D)*], [$Sigma$ grafico $C^1$, $F in C^1$], [$integral_Sigma "rot" F dot arrow(n) dif sigma = integral.cont_(partial Sigma) F dot dif ell$], [$arrow(n)$ verso l'alto $<=>$ $partial Sigma$ antiorario; cambia segno se $arrow(n) dot arrow(k) < 0$],
  [*9. Serie numeriche & Leibniz*], [Positivi; per Leibniz: $a_n > 0$, $a_n arrow.r 0$, $a_n$ decr.], [Confronto asintotico/Taylor; $sum 1/n^alpha$ conv. $<=>$ $alpha > 1$], [$a_n arrow.r 0$ è solo necessaria; mai spezzare serie non convergenti],
  [*10. Serie di potenze & Taylor*], [$R = 1 / lim root(n, abs(a_n))$], [Conv. assoluta in $(x_0 - R, x_0 + R)$; derivabile/integrabile termine a termine], [Studia sempre gli estremi $x_0 plus.minus R$; per $f(x)^n$ sostituisci $t = f(x)$],
  [*11. Fourier, Parseval & Dirichlet*], [$f$ $2 pi$-per. reg. a tratti], [$S(x_0) = 1/2 (f(x_0^-) + f(x_0^+))$ \ $norm(f)_2^2 = 2 pi a_0^2 + pi sum (a_n^2 + b_n^2)$], [In $x = plus.minus pi$ confronta $pi^-$ con $(-pi)^+$; Bessel: $abs(a_0) <= norm(f)_2 / sqrt(2 pi)$],
)
