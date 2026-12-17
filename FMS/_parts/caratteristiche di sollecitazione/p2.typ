#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Procedura operativa per i diagrammi

Il tracciamento dei diagrammi di sforzo normale $N$, taglio $T$ e momento flettente $M_f$ per travi e telai isostatici piani si basa sull'equilibrio di tronchi isolati nei tratti privi di discontinuità di carico o geometria.

#nota-metodo(titolo: "Procedura — Diagrammi delle caratteristiche di sollecitazione")[
  + Calcolare le reazioni vincolari esterne (e quelle interne separando le sottostrutture) e riportarne i versi effettivi sullo schema.
  + Individuare i punti di discontinuità (vincoli, carichi concentrati, estremi di carichi distribuiti, nodi) che suddividono la struttura in tratti regolari.
  + In ogni tratto, scegliere una sezione $S$ a distanza $x$ (o $xi$) da un estremo, isolare il tronco più semplice e disegnare $N$, $T$ e $M_f$ con i versi positivi coerenti con la faccia ($S^+$ o $S^-$).
  + Imporre le tre equazioni di equilibrio del tronco per ottenere $N (x)$, $T (x)$ e $M_f (x)$ e valutarle agli estremi (e dove $T = 0$).
  + Tracciare i diagrammi ($M_f$ dalla parte delle fibre tese) verificando $dif T \/ dif x = plus.minus q$, $dif M_f \/ dif x = T$, i salti di $N$ e $T$ sotto forze concentrate, la continuità di $M_f$ nei nodi rigidi e il suo annullamento nelle cerniere.
]

== Trave appoggiata con tratto a sbalzo

Applichiamo la procedura a una trave rettilinea isostatica di lunghezza $3 a$, con carrello in $A$, cerniera in $B$ e sbalzo a destra di $B$.

#figrid(
  [
    I dati geometrici e di carico sono $a = 400 "mm"$, $F_1 = 2000 "N"$, $F_2 = 2000 "N"$ e $F_3 = 30 thin 000 "N"$. Le forze verticali $F_1$ e $F_2$ sono dirette verso il basso, rispettivamente a distanza $a$ da $A$ e all'estremità libera dello sbalzo, dove agisce anche la forza assiale $F_3$ diretta verso destra.
  ],
  [
    #include "../../figs/caratteristiche-di-sollecitazione/materiale-c4-p2-01.typ" /* figura materiale-c4-p2-01, pagina 1: Schema della trave appoggiata con tratto a sbalzo: carrello in $A$, cerniera in $B$, caric */
  ],
)

Dall'equilibrio globale della trave (traslazioni e rotazione rispetto ad $A$) si ricavano le reazioni vincolari:

$
  F_3 - H_B &= 0 &&==> H_B = 30 thin 000 "N" \
  2 a V_B - a F_1 - 3 a F_2 &= 0 &&==> V_B = 4000 "N" \
  V_A + V_B - F_1 - F_2 &= 0 &&==> V_A = 0 "N"
$

Quindi $H_B$ è diretta verso sinistra, $V_B$ verso l'alto e il carrello in $A$ è scarico. Le discontinuità in $F_1$ e $B$ individuano tre tratti regolari: $A$-$F_1$ (scarico perché $V_A = 0$), $F_1$-$B$ con sezione $S_1^+$ a distanza $x in [0, a]$ da $F_1$ (tronco sinistro) e lo sbalzo con sezione $S_2^-$ a distanza $zeta in [0, a]$ dall'estremità libera (tronco destro). Le caratteristiche risultano:

- *sforzo normale* $N$: nullo su $A B$ e costante di trazione sullo sbalzo, $N = F_3 = 30 thin 000 "N"$, con salto in $B$ pari a $H_B$;
- *sforzo di taglio* $T$: nullo su $A$-$F_1$, costante $T = -F_1 = -2000 "N"$ su $F_1$-$B$ e $T = F_2 = 2000 "N"$ sullo sbalzo, con salto positivo in $B$ pari a $4000 "N" = V_B$;
- *momento flettente* $M_f$: nullo su $A$-$F_1$ e lineare negativo su entrambi i tratti adiacenti a $B$ ($M_f (x) = -F_1 x$ su $F_1$-$B$, $M_f (zeta) = -F_2 zeta$ sullo sbalzo), con fibre tese superiori e picco in $B$:

  $ M_(f, B) = -F_1 a = -F_2 a = -800 thin 000 "N mm" = -800 "N m" $

#fig-safe(
  include "../../figs/caratteristiche-di-sollecitazione/materiale-c4-p2-05.typ",
  max-h: 5.0cm,
  caption: [Diagrammi finali di sforzo normale $N$, taglio $T$ e momento flettente $M_f$ (lato fibre tese) per la trave appoggiata con sbalzo.],
)

== Portale con vincoli interni

Consideriamo un portale piano isostatico formato da due sottostrutture collegate da una cerniera interna in $C$.

#figrid(
  [
    La sottostruttura 1 ($A F B C$) è vincolata a terra con una cerniera in $A$ e un carrello in $B$; la sottostruttura 2 ($C D E$) è appoggiata a terra tramite il carrello in $E$. I nodi $F$ e $D$ sono incastri interni rigidi. I dati geometrici e di carico sono $L = 2 "m"$ (con $A F = F B = B C = D E = L$ e $C D = 2 L$) e carico distribuito uniforme $q = 1000 "N/m"$, verticale verso il basso lungo $B D$ e orizzontale verso destra sul ritto $D E$.
  ],
  [
    #include "../../figs/caratteristiche-di-sollecitazione/materiale-c4-p2-02.typ" /* figura materiale-c4-p2-02, pagina 9: Schema del portale piano $A F B C D E$ con cerniera in $A$, carrelli in $B$ ed $E$, cernie */
  ],
)

*1. Reazioni vincolari.* Separando il portale nella cerniera interna $C$, si risolve prima la sottostruttura 2 ($C D E$, assumendo $H_C$ a sinistra, $V_C$ e $V_E$ verso l'alto) e poi la sottostruttura 1 ($A F B C$, dove in $C$ agiscono le azioni opposte $H_C$ a destra e $V_C$ verso il basso, con $H_A$ a sinistra, $V_A$ verso il basso e $V_B$ verso l'alto):

$
  &"Sottostruttura 2" (C D E): quad &&cases(
    -H_C + q L = 0 &quad ==> H_C = 2000 "N",
    2 L V_E - q (2 L) L + q L dot L / 2 = 0 &quad ==> V_E = 1500 "N",
    V_C + V_E - q (2 L) = 0 &quad ==> V_C = 2500 "N",
  ) \
  &"Sottostruttura 1" (A F B C): quad &&cases(
    -H_A + H_C = 0 &quad ==> H_A = 2000 "N",
    V_A L - H_A L - q L dot L / 2 - V_C L = 0 &quad ==> V_A = 5500 "N",
    V_B - V_A - q L - V_C = 0 &quad ==> V_B = 10 thin 000 "N",
  )
$

Poiché tutti i valori risultano positivi, i versi effettivi coincidono con quelli assunti.

*2. Caratteristiche di sollecitazione.* Percorrendo il portale in senso orario ($A -> F -> B -> C -> D -> E$) con fibre interne assunte come inferiori ($M_f > 0$ tende le fibre interne), i vincoli e i nodi individuano cinque tratti regolari.

#figrid(
  columns: (1.2fr, 0.8fr),
  gutter: 1.2em,
  [
    Sui ritti verticali la terna locale $(x, y)$ ruota solidalmente all'asse della trave: sul ritto $A F$ ($x$ verso l'alto), le fibre interne del portale stanno a destra (corrispondenti alle fibre inferiori $y < 0$ della trave orizzontale), per cui $N > 0$ è verso l'alto, $T > 0$ è verso destra e $M_f > 0$ tende le fibre interne. Nei tratti con faccia positiva ($S_1^+$, $S_2^+$, $S_4^+$) $xi$ cresce nel verso di percorrenza ($dif M_f \/ dif xi = T$); nei tratti con faccia negativa ($S_3^-$, $S_5^-$) si isola il tronco a valle e $xi$ cresce in senso opposto ($dif M_f \/ dif xi = -T$):
  ],
  [
    #include "../../figs/caratteristiche-di-sollecitazione/materiale-c4-p2-04.typ"
  ],
)

#block(breakable: false)[
  #set text(size: 10pt)
  #table(
    columns: (auto, auto, auto, auto, 1fr),
    align: (left, left, center, left, left),
    fill: (_, row) => if row == 0 { c-tabella-head } else if calc.odd(row) { white } else { c-tabella-stripe },
    table.header(
      text(fill: c-tabella-head-text, weight: "bold")[Tratto],
      text(fill: c-tabella-head-text, weight: "bold")[Sezione e $xi$],
      text(fill: c-tabella-head-text, weight: "bold")[$N$ [N]],
      text(fill: c-tabella-head-text, weight: "bold")[$T (xi)$ [N]],
      text(fill: c-tabella-head-text, weight: "bold")[$M_f (xi)$ [N m] e valori notevoli],
    ),
    [*Ritto* $A F$], [$S_1^+$, $[0, L]$ da $A$ a $F$], [$+5500$ \ _(traz.)_], [$+2000$], [$H_A xi$: lineare da $0$ ($A$) a $+4000$ ($F$)],
    [*Tratto* $F B$], [$S_2^+$, $[0, L]$ da $F$ a $B$], [$+2000$ \ _(traz.)_], [$-5500$], [$H_A L - V_A xi$: lineare da $+4000$ ($F$) a $-7000$ ($B$); nullo a $xi_0 = 8 \/ 11 "m" approx 0.73 "m"$ da $F$],
    [*Tratto* $B C$], [$S_3^-$, $[0, L]$ da $C$ a $B$], [$+2000$ \ _(traz.)_], [$V_C + q xi$ \ ($+2500 -> +4500$)], [$-V_C xi - q xi^2 \/ 2$: parabolico da $0$ ($C$) a $-7000$ ($B$)],
    [*Tratto* $C D$], [$S_4^+$, $[0, 2 L]$ da $C$ a $D$], [$+2000$ \ _(traz.)_], [$V_C - q xi$ \ ($+2500 -> -1500$)], [$V_C xi - q xi^2 \/ 2$: parabolico da $0$ ($C$) a $+2000$ ($D$); $T = 0$ a $xi^* = 2.5 "m"$ con $M_(f, "max") = +3125$],
    [*Ritto* $D E$], [$S_5^-$, $[0, L]$ da $E$ a $D$], [$-1500$ \ _(compr.)_], [$-q xi$ \ ($0 -> -2000$)], [$q xi^2 \/ 2$: parabolico da $0$ ($E$) a $+2000$ ($D$)],
  )
]

#fig-safe(include "../../figs/caratteristiche-di-sollecitazione/materiale-c4-p2-03.typ", caption: [Diagramma del momento flettente $M_f$ del portale, tracciato dalla parte delle fibre tese.]) /* figura materiale-c4-p2-03, pagina 19: Mostrare soltanto il diagramma inferiore del momento flettente $M_f$ del portale $A F B C  */

#nota[
  Il diagramma di $M_f$ consente verifiche immediate: si annulla in tutte le cerniere e negli appoggi di estremità ($A$, $C$, $E$) e resta continuo in modulo e lato teso nei nodi rigidi $F$ ($4000 "N m"$) e $D$ ($2000 "N m"$), ribaltandosi attorno allo spigolo. In $B$ presenta una cuspide ($M_f (B) = -7000 "N m"$, fibre superiori tese) corrispondente al salto di taglio $Delta T_B = 4500 - (-5500) = 10 thin 000 "N" = V_B$, mentre su $C D$ raggiunge il massimo relativo esattamente dove $T = 0$.
]
