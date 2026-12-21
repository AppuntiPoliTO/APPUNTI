#import "../../figs/_helpers.typ": fig-safe, img-flag

= Fondamenti di Meccanica Strutturale — Esercitazione 1 — Integrazione: Reazioni vincolari

== Richiami teorici: formule, metodi e derivazioni

*Metodi risolutivi, ipotesi e convenzioni.* Gli esercizi di questa raccolta integrativa applicano la *statica dei sistemi di corpi rigidi* (ipotesi di piccoli spostamenti) a travi con sbalzi o carrelli inclinati, strutture articolate piane (archi a tre cerniere, telai, sistemi con bielle scariche) e alberi spaziali di riduttori. La procedura operativa segue quattro fasi: (i) verifica cinematica di *isostaticità* ($"g.d.l." = "g.d.v."$ e corretta disposizione geometrica dei vincoli); (ii) tracciamento del *diagramma di corpo libero* (DCL) globale o *esploso* per sottostrutture in presenza di cerniere interne; (iii) soluzione delle equazioni cardinali della statica (per alberi 3D, disaccoppiando l'equilibrio nei due piani ortogonali $x y$ e $x z$); (iv) *verifica indipendente* di momento rispetto a un polo non utilizzato. Convenzioni FMS: nel piano, asse $x$ verso destra, asse $y$ verso l'alto, momenti *antiorari positivi*; nello spazio, terna destrorsa $(x, y, z)$ con asse $x$ lungo l'albero.

*Piccole derivazioni fondamentali.*
- *Biella scarica (asta a due cerniere):* si consideri un'asta rettilinea $D B$ priva di carichi esterni intermedi, vincolata alle estremità da due cerniere senza attrito. Scrivendo l'equilibrio alla rotazione rispetto a $D$ ($sum M_D = 0$), il braccio della forza risultante $bold(R)_B$ rispetto a $D$ deve annullarsi: la retta d'azione di $bold(R)_B$ passa dunque per $D$. Analogamente $sum M_B = 0$ impone che $bold(R)_D$ passi per $B$ e $sum bold(F) = bold(0)$ impone $bold(R)_D = -bold(R)_B$. Ne segue che una biella scarica inclinata di $alpha$ trasmette esclusivamente una forza assiale lungo $D B$, per cui $O / V = 1 / tan alpha$.
- *Scomposizione di un carrello inclinato:* un carrello privo di attrito con piano di scorrimento inclinato di $alpha$ rispetto all'orizzontale reagisce con una forza $bold(R)$ ortogonale al piano di scorrimento (inclinata di $alpha$ rispetto alla verticale). Proiettandola lungo gli assi globali si ottiene $V = R cos alpha$ e $O = R sin alpha$ (per $alpha = 45°$, $|O| = |V| = R / sqrt(2)$), riducendo le due componenti a una sola incognita scalare.
- *Disaccoppiamento 3D su alberi con ruote dentate elicoidali:* una forza assiale $F_a$ applicata sul dente a distanza radiale $r$ dall'asse dell'albero viene trasportata sull'asse aggiungendo una coppia di forze $+F_a, -F_a$ sull'asse stesso; ciò produce una forza assiale $F_a$ centrata (sopportata dal solo cuscinetto assialmente bloccato) e un *momento flettente di trasporto* $M_("tr") = F_a r$ nel piano meridiano $x y$. Poiché i carichi radiali e i momenti di trasporto agiscono in $x y$ mentre le forze tangenziali agiscono in $x z$ (e si equilibrano alla torsione: $F_("t2") r_2 = F_("t3") r_3$), le sei equazioni cardinali 3D si separano in un'equazione assiale e due sistemi piani indipendenti.

#block(
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 2.2pt + rgb("#1e3a5f"), rest: 0.45pt + rgb("#cbd5e1")),
  inset: 9pt,
  radius: (right: 3pt),
  breakable: true,
)[
  #text(weight: "bold", fill: rgb("#1e3a5f"))[Formule da usare e significato dei simboli — Strutture piane e alberi 3D]
  #v(0.35em)
  - *Equilibrio nel piano (2D) per corpo rigido o sottostruttura:*
    $ sum F_x = 0 , quad sum F_y = 0 , quad sum M_P = 0 $
    con $F_x, F_y$ [$ "N" $] componenti di forze attive/reattive e $M_P$ [$ "N" dot "mm" $ o $ "N" dot "m" $] momenti rispetto al polo $P$.
  - *Criterio cinematico di isostaticità (piano):* $3 n = "g.d.v."_("ext") + "g.d.v."_("int")$ (con $n$ numero di corpi rigidi), accompagnato dalla buona disposizione geometrica dei vincoli (assenza di centri di istantanea rotazione).
  - *Trasporto di una forza eccentrica* $F$ [$ "N" $] a braccio $h$ o $r$ [$ "mm" $]: $M_("tr") = F dot h$ (o $F_a dot r$) [$ "N" dot "mm" $], con segno dato dalla regola della mano destra.
  - *Equilibrio alla torsione e composizione radiale su alberi 3D:*
    $ sum M_x = 0 ==> F_("t2") r_2 = F_("t3") r_3 , quad |R_("rad")| = sqrt(F_y^2 + F_z^2) $
    dove $F_t, F_r, F_a$ [$ "N" $] sono le componenti tangenziale, radiale e assiale sul dente e $r_2, r_3$ [$ "mm" $] i raggi primitivi delle ruote.
  #v(0.25em)
  #table(
    columns: (1.25fr, 0.75fr, 1.45fr, 1.55fr),
    inset: 4.5pt,
    stroke: 0.4pt + rgb("#cbd5e1"),
    fill: (x, y) => if y == 0 { rgb("#e2e8f0") } else { none },
    [*Elemento / Vincolo*], [*g.d.v.*], [*Reazioni trasmesse*], [*Proprietà operativa*],
    [Carrello inclinato ($alpha$)], [$1$], [$R perp$ piano ($V = R cos alpha$, $O = R sin alpha$)], [Una sola incognita scalare $R$],
    [Cerniera interna ($m$ aste)], [$2 (m - 1)$], [Azioni uguali e opposte $plus.minus O, plus.minus V$], [Azzera il momento flettente interno ($M = 0$)],
    [Biella scarica (inclinata $alpha$)], [$-$], [Forza assiale lungo l'asse ($O = V / tan alpha$)], [Equivale a un pendolo semplice],
    [Cuscinetto bloccato / libero (3D)], [$3$ / $2$], [$(F_x, F_y, F_z)$ / $(F_y, F_z)$], [Il solo supporto bloccato assorbe la spinta $F_x$],
  )
]

#block(
  width: 100%,
  fill: rgb("#fdf8f8"),
  stroke: (left: 2pt + rgb("#881337")),
  inset: 8pt,
  radius: (right: 3pt),
  breakable: false,
)[
  #text(weight: "bold", fill: rgb("#881337"))[Attenzione — Errori frequenti.]
  (1) Nelle strutture articolate con cerniera interna, invertire sempre i versi delle componenti interne ($O_Q, V_Q$) passando da un tronco all'altro. (2) Quando una forza è applicata *direttamente sul perno* di una cerniera interna, assegnarla a un solo tronco (o ripartirla per simmetria) senza conteggiarla due volte. (3) Negli alberi 3D, verificare sempre il segno dei momenti rispetto a $y$ nella terna destrorsa: $(x bold(i)) times (F_z bold(k)) = -x F_z bold(j)$.
]

== Esercizio 1 — Trave con sbalzo e carico verticale

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si consideri la trave rettilinea con tratto a sbalzo rappresentata in figura, vincolata a terra tramite un carrello in $A$ e una cerniera in $B$.

    *Dati:*
    - $l = 140 "mm"$, $a = 100 "mm"$, $b = 30 "mm"$;
    - $F = 150 "N"$ (verticale verso l'alto sullo sbalzo, a distanza $b$ da $B$).

    + Verificare il grado di iperstaticità della struttura.
    + Calcolare le reazioni vincolari nei supporti $A$ e $B$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-c1-p2-01.typ") /* figura esercitazione-c1-p2-01, pagina 1: Dimensioni target: 8.2 x 4.4 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura è composta da un solo corpo rigido nel piano ($n = 1 ==> 3 "g.d.l."$). I vincoli a terra forniscono $1 "g.d.v."$ (carrello $A$) $+ 2 "g.d.v."$ (cerniera $B$) $= 3 "g.d.v."$. Poiché la retta d'azione della reazione del carrello $A$ (verticale) non passa per il centro di rotazione fissato dalla cerniera $B$ ($a = 100 "mm" != 0$), i vincoli sono ben disposti e la struttura è *isostatica*.

*2) Calcolo delle reazioni vincolari.*
Sostituendo i vincoli con le reazioni incognite $V_A$ (ipotizzata verso l'alto), $O_B$ (verso destra) e $V_B$ (verso l'alto), si imposta il diagramma di corpo libero e il sistema di equilibrio nel piano:

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> O_B = 0 "N",
      sum M_B = 0 ==> -V_A dot a + F dot b = 0,
      sum F_y = 0 ==> V_A + V_B + F = 0
    ) $
    Dalla seconda equazione si ricava immediatamente $V_A$:
    $ V_A = frac(F b, a) = frac(150 dot 30, 100) = +45 "N" quad (arrow.t) . $
    Sostituendo nella terza equazione:
    $ V_B = -V_A - F = -45 - 150 = -195 "N" ==> |V_B| = 195 "N" quad (arrow.b) . $
  ],
  [
    #fig-safe(include "../../figs/es1-p2-dcl.typ") /* figura es1-p2-dcl: Dimensioni target: 7.8 x 4.2 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

*Verifica indipendente* (equilibrio alla rotazione rispetto ad $A$):
$ sum M_A = V_B dot a + F dot (a + b) = (-195) dot 100 + 150 dot 130 = -19500 + 19500 = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 2 — Trave appoggiata con due forze concentrate

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si determinino il grado di iperstaticità e le reazioni vincolari della trave appoggiata in figura, soggetta a due forze verticali concentrate.

    *Dati:*
    - $l = 150 "mm"$, $a = 60 "mm"$, $c = 45 "mm"$ (tratto intermedio $b = l - a - c = 45 "mm"$);
    - $F_1 = 100 "N"$ ($arrow.b$), $F_2 = 200 "N"$ ($arrow.b$).

    + Verificare l'isostaticità della trave.
    + Calcolare le reazioni vincolari nei supporti $A$ e $B$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-c1-p2-02.typ") /* figura esercitazione-c1-p2-02, pagina 1: Dimensioni target: 8.2 x 4.4 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
La trave ha $3 "g.d.l."$ ed è vincolata da una cerniera in $A$ ($2 "g.d.v."$) e da un carrello in $B$ ($1 "g.d.v."$): $"g.d.l." = "g.d.v." = 3$. La retta d'azione verticale del carrello $B$ non passa per la cerniera $A$, per cui la struttura è *isostatica*.

*2) Calcolo delle reazioni vincolari.*
Dal diagramma di corpo libero si scrivono le tre equazioni cardinali della statica:

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> O_A = 0 "N",
      sum M_A = 0 ==> -F_1 a - F_2 (l - c) + V_B l = 0,
      sum F_y = 0 ==> V_A + V_B - F_1 - F_2 = 0
    ) $
    Con $l - c = 150 - 45 = 105 "mm"$, si ricavano:
    $ V_B = frac(100 dot 60 + 200 dot 105, 150) = frac(6000 + 21000, 150) = +180 "N" quad (arrow.t) , $
    $ V_A = F_1 + F_2 - V_B = 100 + 200 - 180 = +120 "N" quad (arrow.t) . $
  ],
  [
    #fig-safe(include "../../figs/es2-p2-dcl.typ") /* figura es2-p2-dcl: Dimensioni target: 7.8 x 4.2 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

*Verifica indipendente* (equilibrio alla rotazione rispetto a $B$, con $l - a = 90 "mm"$):
$ sum M_B = -V_A dot l + F_1 (l - a) + F_2 dot c = -120 dot 150 + 100 dot 90 + 200 dot 45 = -18000 + 9000 + 9000 = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 3 — Trave appoggiata con carico orizzontale eccentrico

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si determinino il grado di iperstaticità e le reazioni vincolari della trave appoggiata in figura, caricata da una forza orizzontale eccentrica $F_1$ e da una forza verticale $F_2$.

    *Dati:*
    - $l = 150 "mm"$, $a = 30 "mm"$, $c = 60 "mm"$, $h = 5 "mm"$;
    - $F_1 = 150 "N"$ ($arrow.l$, a quota $+h$ sopra l'asse), $F_2 = 300 "N"$ ($arrow.b$).

    + Verificare l'isostaticità della struttura.
    + Calcolare le reazioni vincolari in $A$ e $B$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-c1-p2-03.typ") /* figura esercitazione-c1-p2-03, pagina 1: Dimensioni target: 8.4 x 4.6 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
Un corpo rigido nel piano ($3 "g.d.l."$) vincolato da cerniera in $A$ ($2 "g.d.v."$) e carrello verticale in $B$ ($1 "g.d.v."$) con asse non passante per $A$: la struttura è *isostatica*.

*2) Calcolo delle reazioni vincolari.*
Trasportando la forza orizzontale eccentrica $F_1$ (diretta verso sinistra a quota $+h$) sull'asse della trave si introduce la forza assiale $F_1$ ($arrow.l$) e una *coppia di trasporto antioraria* di intensità:
$ M_("tr") = F_1 dot h = 150 dot 5 = 750 "N" dot "mm" quad "(antioraria)" . $

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Le equazioni di equilibrio sul DCL equivalente diventano:
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> O_A - F_1 = 0,
      sum M_A = 0 ==> M_("tr") - F_2 (l - c) + V_B l = 0,
      sum F_y = 0 ==> V_A + V_B - F_2 = 0
    ) $
    Risolvendo con $l - c = 150 - 60 = 90 "mm"$:
    $ O_A = F_1 = +150 "N" quad (arrow.r) , $
    $ V_B = frac(F_2 (l - c) - F_1 h, l) = frac(300 dot 90 - 750, 150) = frac(26250, 150) = +175 "N" quad (arrow.t) , $
    $ V_A = F_2 - V_B = 300 - 175 = +125 "N" quad (arrow.t) . $
  ],
  [
    #fig-safe(include "../../figs/es3-p2-dcl.typ") /* figura es3-p2-dcl: Dimensioni target: 7.8 x 4.4 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

*Verifica indipendente* (equilibrio alla rotazione rispetto a $B$):
$ sum M_B = -V_A dot l + M_("tr") + F_2 dot c = -125 dot 150 + 750 + 300 dot 60 = -18750 + 750 + 18000 = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 4 — Mensola incastrata con forza e coppia

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si determinino il grado di iperstaticità e le reazioni vincolari nell'incastro $A$ della mensola orizzontale rappresentata in figura.

    *Dati:*
    - $l = 300 "mm"$, $a = 120 "mm"$ (distanza dall'estremità libera);
    - $F = 80 "N"$ ($arrow.t$), $C = 1200 "N" dot "mm"$ (coppia concentrata antioraria).

    + Verificare l'isostaticità della mensola.
    + Calcolare le reazioni vincolari nell'incastro $A$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-c1-p2-04.typ") /* figura esercitazione-c1-p2-04, pagina 1: Dimensioni target: 8.2 x 4.4 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
La mensola costituisce un unico corpo rigido nel piano ($3 "g.d.l."$) vincolato interamente dall'incastro a terra in $A$ ($3 "g.d.v."$): la struttura è *isostatica*.

*2) Calcolo delle reazioni vincolari.*
Indicando con $O_A$ (verso destra), $V_A$ (verso l'alto) e $M_A$ (antiorario) le componenti reattive ipotizzate nell'incastro $A$, la distanza del punto di applicazione $P$ da $A$ vale $l - a = 300 - 120 = 180 "mm"$.

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> O_A = 0 "N",
      sum F_y = 0 ==> V_A + F = 0,
      sum M_A = 0 ==> M_A + F (l - a) + C = 0
    ) $
    Dalla seconda e dalla terza equazione si ottiene:
    $ V_A = -F = -80 "N" ==> |V_A| = 80 "N" quad (arrow.b) , $
    $ M_A = -80 dot 180 - 1200 = -15600 "N" dot "mm" , $
    ovvero $|M_A| = 15600 "N" dot "mm"$ con verso *orario*.
  ],
  [
    #fig-safe(include "../../figs/es4-p2-dcl.typ") /* figura es4-p2-dcl: Dimensioni target: 7.8 x 4.2 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

*Verifica indipendente* (equilibrio alla rotazione rispetto al punto $P$):
$ sum M_P = M_A - V_A (l - a) + C = -15600 - (-80) dot 180 + 1200 = -15600 + 14400 + 1200 = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 5 — Struttura articolata a T con due coppie

Si consideri la struttura articolata piana formata da due corpi rigidi collegati dalla cerniera interna $Q$: l'asta orizzontale $P Q R$ (incernierata a terra in $P$, con tratto $overline(P Q) = 2 l$ e sbalzo $overline(Q R) = l$) e l'asta verticale $Q S$ (di lunghezza $overline(Q S) = l$, incernierata a terra in $S$ al di sopra di $Q$).

*Dati:*
- Geometria: $overline(P Q) = 2 l$, $overline(Q R) = l$, $overline(Q S) = l$;
- Carichi: coppia concentrata oraria $C$ all'estremità $R$ e coppia concentrata antioraria $C$ nella cerniera a terra $S$.

+ Verificare il grado di iperstaticità della struttura.
+ Calcolare in forma letterale tutte le reazioni vincolari esterne ($P$, $S$) e interne ($Q$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-c1-p2-05.typ") /* figura esercitazione-c1-p2-05, pagina 1: Dimensioni target: 12.2 x 5.2 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura è formata da $n = 2$ corpi rigidi nel piano ($6 "g.d.l."$) vincolati da due cerniere a terra in $P$ e $S$ ($4 "g.d.v."$) e una cerniera interna in $Q$ ($2 "g.d.v."$), per un totale di $6 "g.d.v."$. Poiché le tre cerniere $P$, $Q$, $S$ non sono allineate (formano un triangolo rettangolo con angolo retto in $Q$), il sistema costituisce un *arco a tre cerniere isostatico*.

*2) Scomposizione in sottostrutture e calcolo delle reazioni.*
Separando la struttura in corrispondenza della cerniera interna $Q$, si esplicitano le coppie di azione e reazione $(O_Q, V_Q)$ (ipotizzate verso destra e verso l'alto sull'asta $P Q R$, e dunque verso sinistra e verso il basso sull'asta $Q S$).

#align(center)[
  #fig-safe(include "../../figs/es5-p2-dcl.typ") /* figura es5-p2-dcl: Dimensioni target: 14.5 x 5.2 cm (unit: 1cm). Layout: piena larghezza centrata (due sottos */
]
#v(0.6em)

- *Equilibrio del tratto orizzontale $P Q R$:*
  $ cases(
    gap: #0.8em,
    sum M_Q^((P Q R)) = 0 ==> -V_P dot 2 l - C = 0 ==> V_P = -frac(C, 2 l) quad (|V_P| = frac(C, 2 l) \, arrow.b),
    sum F_y^((P Q R)) = 0 ==> V_P + V_Q = 0 ==> V_Q = +frac(C, 2 l) quad (arrow.t " su " P Q R \, arrow.b " su " Q S),
    sum F_x^((P Q R)) = 0 ==> O_P + O_Q = 0 ==> O_P = -O_Q
  ) $

- *Equilibrio dell'asta verticale $Q S$:*
  $ cases(
    gap: #0.8em,
    sum F_y^((Q S)) = 0 ==> V_S - V_Q = 0 ==> V_S = +frac(C, 2 l) quad (arrow.t),
    sum M_S^((Q S)) = 0 ==> C - O_Q dot l = 0 ==> O_Q = +frac(C, l) quad (arrow.r " su " P Q R \, arrow.l " su " Q S),
    sum F_x^((Q S)) = 0 ==> O_S - O_Q = 0 ==> O_S = +frac(C, l) quad (arrow.r)
  ) $

Sostituendo $O_Q = C / l$ nell'equazione orizzontale di $P Q R$ si chiude il sistema:
$ O_P = -frac(C, l) ==> |O_P| = frac(C, l) quad (arrow.l) . $

*Verifica indipendente* (equilibrio globale alla rotazione rispetto a $P$):
$ sum M_P = -C + C + V_S dot 2 l - O_S dot l = 0 + frac(C, 2 l) dot 2 l - frac(C, l) dot l = C - C = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 6 — Arco a tre cerniere con carico distribuito e coppia

Si consideri l'arco a tre cerniere $D E F$ costituito da un tratto orizzontale I ($overline(D E) = 2 l$, incernierato a terra in $D$) e da un tratto inclinato II ($E F$, di proiezione orizzontale $l$ e proiezione verticale $l$ verso l'alto fino alla cerniera a terra $F$), collegati dalla cerniera interna $E$.

*Dati:*
- Geometria: $overline(D E) = 2 l$; tratto inclinato $E F$ con proiezioni $Delta x = l$ e $Delta y = l$;
- Carichi: carico distribuito uniforme $p$ ($arrow.b$) lungo tutto il tratto I; coppia concentrata antioraria $C$ applicata in $F$.

+ Verificare il grado di iperstaticità della struttura.
+ Calcolare in forma letterale tutte le reazioni vincolari esterne ($D$, $F$) e interne ($E$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-c1-p2-06.typ") /* figura esercitazione-c1-p2-06, pagina 2: Dimensioni target: 12.8 x 5.4 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura è composta da $n = 2$ corpi rigidi ($6 "g.d.l."$) vincolati da tre cerniere $D$, $E$, $F$ ($6 "g.d.v."$) non allineate tra loro: si tratta di un *arco a tre cerniere isostatico*.

*2) Scomposizione in sottostrutture e calcolo delle reazioni.*
Sul tratto I il carico distribuito uniforme $p$ è staticamente equivalente a una risultante concentrata $P = 2 p l$ ($arrow.b$) applicata in mezzeria (a distanza $l$ sia da $D$ sia da $E$). Separando i due tronchi in $E$, si ipotizzano $(O_E, V_E)$ verso destra e verso l'alto sul tratto I (e opposte sul tratto II).

#align(center)[
  #fig-safe(include "../../figs/es6-p2-dcl.typ") /* figura es6-p2-dcl: Dimensioni target: 14.8 x 5.4 cm (unit: 1cm). Layout: piena larghezza centrata (due sottos */
]
#v(0.6em)

- *Equilibrio del tratto I ($D E$):*
  $ cases(
    gap: #0.8em,
    sum M_E^("I") = 0 ==> -V_D dot 2 l + (2 p l) dot l = 0 ==> V_D = +p l quad (arrow.t),
    sum F_y^("I") = 0 ==> V_D + V_E - 2 p l = 0 ==> V_E = +p l quad (arrow.t " su I" \, arrow.b " su II"),
    sum F_x^("I") = 0 ==> O_D + O_E = 0 ==> O_D = -O_E
  ) $

- *Equilibrio del tratto II ($E F$):*
  $ cases(
    gap: #0.8em,
    sum F_y^("II") = 0 ==> V_F - V_E = 0 ==> V_F = +p l quad (arrow.t),
    sum M_F^("II") = 0 ==> V_E dot l + C - O_E dot l = 0 ==> O_E = p l + frac(C, l),
    sum F_x^("II") = 0 ==> O_F - O_E = 0 ==> O_F = +(p l + frac(C, l)) quad (arrow.r)
  ) $

Dall'equazione orizzontale sul tratto I segue infine la spinta in $D$:
$ O_D = -O_E = -(p l + frac(C, l)) ==> |O_D| = p l + frac(C, l) quad (arrow.l) . $

*Verifica indipendente* (equilibrio globale alla rotazione rispetto a $D$):
$ sum M_D = -(2 p l) dot l + V_F dot 3 l + C - O_F dot l = -2 p l^2 + 3 p l^2 + C - (p l + frac(C, l)) l = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 7 — Elemento a L sostenuto da biella inclinata

Si consideri la struttura piana formata da un elemento a L $A B C$ (tratto orizzontale $overline(A B) = 2 l$ incernierato a terra in $A$ e tratto verticale $overline(B C) = l$ rivolto verso l'alto) sostenuto in $B$ da una biella inclinata $D B$ incernierata a terra in $D$.

*Dati:*
- Geometria: $overline(A B) = 2 l$, $overline(B C) = l$; asta $D B$ inclinata di $30°$ sull'orizzontale con proiezione orizzontale $l$ (quindi $D$ si trova a quota $-l tan 30° = -l / sqrt(3)$ sotto $A B$);
- Carichi: forza orizzontale $F$ ($arrow.r$) applicata in $C$.

+ Verificare il grado di iperstaticità della struttura.
+ Calcolare in forma letterale tutte le reazioni vincolari esterne ($A$, $D$) e interne ($B$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-c1-p2-07.typ") /* figura esercitazione-c1-p2-07, pagina 2: Dimensioni target: 12.8 x 5.8 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura comprende $n = 2$ corpi ($6 "g.d.l."$) vincolati da tre cerniere non allineate $A$, $B$, $D$ ($6 "g.d.v."$): la struttura è *isostatica*.

*2) Equilibrio dell'elemento $A B C$ e della biella scarica $D B$.*
L'asta $D B$ è priva di carichi intermedi e vincolata da due cerniere: si tratta di una *biella scarica*, pertanto la forza scambiata alle estremità $D$ e $B$ è diretta esclusivamente lungo l'asse $D B$ (inclinato di $30°$ sull'orizzontale).

#align(center)[
  #fig-safe(include "../../figs/es7-p2-dcl.typ") /* figura es7-p2-dcl: Dimensioni target: 14.8 x 5.6 cm (unit: 1cm). Layout: piena larghezza centrata (due sottos */
]
#v(0.6em)

- *Equilibrio alla rotazione e verticale dell'elemento $A B C$:*
  $ cases(
    gap: #0.8em,
    sum M_B^((A B C)) = 0 ==> -V_A dot 2 l - F dot l = 0 ==> V_A = -frac(F, 2) quad (|V_A| = frac(F, 2) \, arrow.b),
    sum F_y^((A B C)) = 0 ==> V_A + V_B = 0 ==> V_B = +frac(F, 2) quad (arrow.t " su " A B C \, arrow.b " su " D B)
  ) $

- *Equilibrio della biella $D B$ (inclinata di $30°$):*
  $ sum F_y^((D B)) = 0 ==> V_D - V_B = 0 ==> V_D = +frac(F, 2) quad (arrow.t) . $
  Poiché la reazione in $D$ è diretta lungo l'asse $D B$ (compressione nella biella), la sua componente orizzontale soddisfa:
  $ O_D = frac(V_D, tan 30°) = frac(F / 2, 1 / sqrt(3)) = frac(sqrt(3), 2) F quad (arrow.r) , $
  e per equilibrio orizzontale della biella ($sum F_x^((D B)) = 0$) risulta:
  $ O_B = O_D = frac(sqrt(3), 2) F quad (arrow.l " su " D B \, arrow.r " su " A B C) . $

- *Chiusura orizzontale sull'elemento $A B C$:*
  $ sum F_x^((A B C)) = 0 ==> O_A + F + O_B = 0 ==> O_A = -(1 + frac(sqrt(3), 2)) F quad (|O_A| = (frac(sqrt(3), 2) + 1) F \, arrow.l) . $

*Verifica indipendente* (equilibrio globale alla rotazione rispetto ad $A$, con $D = (l, -l / sqrt(3))$):
$ sum M_A = -F dot l + V_D dot l + O_D dot frac(l, sqrt(3)) = -F l + frac(F, 2) l + frac(sqrt(3), 2) F dot frac(l, sqrt(3)) = -F l + frac(F l, 2) + frac(F l, 2) = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 8 — Telaio triangolare chiuso appoggiato

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si consideri la struttura triangolare chiusa isoscele $A B C$ composta da tre aste incernierate ai vertici, vincolata a terra da una cerniera in $A$ e un carrello in $B$.

    *Dati:*
    - Geometria: base $overline(A B) = l$, altezza $h = l$ (triangolo isoscele);
    - Carichi: forza verticale $F$ ($arrow.b$) applicata nel vertice superiore $C$.

    + Calcolare il grado di iperstaticità della struttura.
    + Se isostatica, determinare le reazioni vincolari esterne in $A$ e $B$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-c1-p2-08.typ") /* figura esercitazione-c1-p2-08, pagina 2: Dimensioni target: 8.2 x 5.0 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
Il sistema è composto da $n = 3$ aste ($3 times 3 = 9 "g.d.l."$). Le tre cerniere interne ai vertici, ciascuna collegante $m = 2$ aste, introducono $3 times 2 (2 - 1) = 6 "g.d.v. interni"$, rendendo il triangolo un anello indeformabile (corpo rigido equivalente con $9 - 6 = 3 "g.d.l."$ residui). I vincoli esterni (cerniera $A$ e carrello $B$ ad asse verticale non passante per $A$) forniscono i restanti $3 "g.d.v. esterni"$ ben disposti: la struttura è *isostatica*.

*2) Calcolo delle reazioni vincolari esterne.*
Trattando il triangolo chiuso come un unico corpo rigido per l'equilibrio esterno:

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> O_A = 0,
      sum M_A = 0 ==> -F dot frac(l, 2) + V_B dot l = 0 ==> V_B = +frac(F, 2) quad (arrow.t),
      sum F_y = 0 ==> V_A + V_B - F = 0 ==> V_A = +frac(F, 2) quad (arrow.t)
    ) $
    Il risultato rispecchia la perfetta simmetria geometrica e di carico rispetto all'asse verticale passante per $C$.
  ],
  [
    #fig-safe(include "../../figs/es8-p2-dcl.typ") /* figura es8-p2-dcl: Dimensioni target: 7.8 x 4.8 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

*Verifica indipendente* (equilibrio alla rotazione rispetto a $B$):
$ sum M_B = -V_A dot l + F dot frac(l, 2) = -frac(F, 2) l + frac(F, 2) l = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 9 — Arco triangolare a tre cerniere

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    A differenza dell'esercizio precedente, si rimuove l'asta inferiore e si vincolano a terra entrambi i piedi con due cerniere $A$ e $B$, mantenendo la cerniera interna al vertice $C$.

    *Dati:*
    - Geometria: due aste inclinate $A C$ e $B C$, luce totale $l$, altezza $l$;
    - Carichi: forza verticale $F$ ($arrow.b$) applicata sulla cerniera interna $C$.

    + Calcolare il grado di iperstaticità della struttura.
    + Se isostatica, determinare tutte le reazioni vincolari esterne ($A$, $B$) e interne ($C$).
  ],
  [
    #fig-safe(include "../../figs/esercitazione-c1-p2-09.typ") /* figura esercitazione-c1-p2-09, pagina 2: Dimensioni target: 8.2 x 5.0 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura è costituita da $n = 2$ aste ($6 "g.d.l."$) vincolate da tre cerniere non allineate $A$, $B$, $C$ ($6 "g.d.v."$): è un *arco a tre cerniere isostatico*.

*2) Calcolo delle reazioni vincolari esterne e interne.*
Per equilibrio globale e simmetria rispetto all'asse verticale di $C$, le componenti verticali in $A$ e $B$ sono uguali:
$ sum M_A = 0 ==> -F dot frac(l, 2) + V_B dot l = 0 ==> V_B = +frac(F, 2) quad (arrow.t) , quad sum F_y = 0 ==> V_A = +frac(F, 2) quad (arrow.t) . $

Separando le due aste al vertice $C$ (e ripartendo per simmetria la forza $F$ sul perno in $F / 2$ su ciascuna asta), si tracciano i DCL delle singole aste:

#align(center)[
  #fig-safe(include "../../figs/es9-p2-dcl.typ") /* figura es9-p2-dcl: Dimensioni target: 14.6 x 5.2 cm (unit: 1cm). Layout: piena larghezza centrata (due aste s */
]
#v(0.6em)

- *Equilibrio dell'asta $A C$:*
  $ cases(
    gap: #0.8em,
    sum M_C^((A C)) = 0 ==> -V_A dot frac(l, 2) + O_A dot l = 0 ==> O_A = frac(V_A, 2) = +frac(F, 4) quad (arrow.r),
    sum F_x^((A C)) = 0 ==> O_A - O_C = 0 ==> O_C = frac(F, 4) quad (arrow.l " su " A C \, arrow.r " su " B C),
    sum F_y^((A C)) = 0 ==> V_A - V_C = 0 ==> V_C = frac(F, 2) quad (arrow.b " su ciascuna asta")
  ) $

- *Chiusura orizzontale sull'asta $B C$ (o globale):*
  $ sum F_x = 0 ==> O_A - O_B = 0 ==> |O_B| = frac(F, 4) quad (arrow.l) . $

*Verifica fisica:* entrambe le aste $A C$ e $B C$ sono bielle scariche di pendenza $l / (l / 2) = 2$; coerentemente, il rapporto $V_A / O_A = (F / 2) / (F / 4) = 2$ conferma che le reazioni sono puramente assiali lungo le aste.

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 10 — Trave con sbalzo e carrello inclinato

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si consideri la trave orizzontale di lunghezza $2 l$ incernierata a terra in $A$ e appoggiata in mezzeria $B$ su un carrello con piano di scorrimento inclinato di $45°$.

    *Dati:*
    - Geometria: $overline(A B) = l$, sbalzo destro lungo $l$ (lunghezza totale $2 l$); inclinazione del piano di scorrimento in $B$: $45°$;
    - Carichi: forza verticale $F$ ($arrow.b$) all'estremità destra.

    + Calcolare il grado di iperstaticità della struttura.
    + Se isostatica, determinare le reazioni vincolari in $A$ e $B$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-c1-p2-10.typ") /* figura esercitazione-c1-p2-10, pagina 3: Dimensioni target: 8.4 x 4.8 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
La trave ha $3 "g.d.l."$ e $3 "g.d.v."$ (cerniera $A$ + carrello $B$). La retta d'azione della reazione $R_B$ (inclinata a $45°$ e passante per $B$) non passa per la cerniera $A$: i vincoli sono ben disposti e la struttura è *isostatica*.

*2) Calcolo delle reazioni vincolari.*
La reazione $R_B$ del carrello è ortogonale al piano di scorrimento inclinato di $45°$ (punta verso l'alto e verso sinistra); scomponendola lungo gli assi globali si ottiene $V_B = R_B cos 45° = (sqrt(2) / 2) R_B$ ($arrow.t$) e $O_B = R_B sin 45° = (sqrt(2) / 2) R_B$ ($arrow.l$), da cui la relazione geometrica $O_B = V_B$.

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    $ cases(
      gap: #0.8em,
      sum M_A = 0 ==> V_B dot l - F dot 2 l = 0,
      sum F_x = 0 ==> O_A - O_B = 0,
      sum F_y = 0 ==> V_A + V_B - F = 0
    ) $
    Risolvendo in sequenza:
    $ V_B = +2 F quad (arrow.t) , quad O_B = V_B = 2 F quad (arrow.l) , $
    $ |R_B| = sqrt(V_B^2 + O_B^2) = 2 sqrt(2) F quad ("a " 45°) , $
    $ O_A = O_B = +2 F quad (arrow.r) , $
    $ V_A = F - V_B = -F ==> |V_A| = F quad (arrow.b) . $
  ],
  [
    #fig-safe(include "../../figs/es10-p2-dcl.typ") /* figura es10-p2-dcl: Dimensioni target: 7.8 x 4.6 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

*Verifica indipendente* (equilibrio alla rotazione rispetto a $B$):
$ sum M_B = -V_A dot l - F dot l = -(-F) dot l - F dot l = +F l - F l = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 11 — Portale alto a tre cerniere

Si consideri il portale piano a tre cerniere di luce $l$ e altezza $2 l$, incernierato a terra nei piedi $A$ e $B$ e dotato di una cerniera interna $C$ in mezzeria del traverso superiore.

*Dati:*
- Geometria: luce $overline(A B) = l$, altezza dei montanti $2 l$, cerniera interna $C$ in mezzeria del traverso;
- Carichi: forza verticale $F$ ($arrow.b$) applicata in $C$ e forza orizzontale $F$ ($arrow.r$) applicata a metà altezza del montante sinistro (quota $l$).

+ Calcolare il grado di iperstaticità della struttura.
+ Se isostatica, determinare le reazioni vincolari esterne in $A$ e $B$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-c1-p2-11.typ", max-h: 9.5cm) /* figura esercitazione-c1-p2-11, pagina 3: Dimensioni target: 12.0 x 6.2 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura è formata da $n = 2$ corpi a L ($6 "g.d.l."$) vincolati da tre cerniere non allineate $A$, $B$, $C$ ($6 "g.d.v."$): è un *portale a tre cerniere isostatico*.

*2) Calcolo delle reazioni vincolari esterne.*
Le due componenti verticali esterne $V_A$ e $V_B$ si ricavano immediatamente dall'equilibrio globale del portale (poiché $A$ e $B$ giacciono alla stessa quota, le spinte orizzontali $H_A, H_B$ hanno braccio nullo rispetto ad $A$):
$ cases(
  gap: #0.8em,
  sum M_A = 0 ==> -F dot l - F dot frac(l, 2) + V_B dot l = 0 ==> V_B = +frac(3, 2) F quad (arrow.t),
  sum F_y = 0 ==> V_A + V_B - F = 0 ==> V_A = -frac(F, 2) quad (|V_A| = frac(F, 2) \, arrow.b)
) $

Per determinare le componenti orizzontali $H_A$ e $H_B$ si separa il portale nella cerniera interna $C$ e si considera il semitelaio destro $B C$, che risulta scarico lungo tutto il proprio sviluppo:

#align(center)[
  #fig-safe(include "../../figs/es11-p2-dcl.typ", max-h: 9.5cm) /* figura es11-p2-dcl: Dimensioni target: 14.5 x 6.2 cm (unit: 1cm). Layout: piena larghezza centrata (due semite */
]
#v(0.6em)

- *Equilibrio alla rotazione del semitelaio destro $B C$ attorno a $C$* (con $H_B$ ipotizzata verso sinistra):
  $ sum M_C^((B C)) = 0 ==> V_B dot frac(l, 2) - H_B dot 2 l = 0 ==> H_B = frac(V_B, 4) = frac(3, 8) F quad (arrow.l) . $

- *Equilibrio globale orizzontale* (con $H_A$ ipotizzata verso sinistra):
  $ sum F_x = 0 ==> F - H_A - H_B = 0 ==> H_A = F - frac(3, 8) F = frac(5, 8) F quad (arrow.l) . $

*Verifica indipendente* (equilibrio alla rotazione del semitelaio sinistro $A C$ attorno a $C$):
$ sum M_C^((A C)) = V_A dot (-frac(l, 2)) - H_A dot 2 l + F dot l = (-frac(F, 2)) (-frac(l, 2)) - frac(5, 8) F dot 2 l + F l = frac(F l, 4) - frac(5 F l, 4) + F l = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 12 — Telaio a L rovesciata con incastro e cerniera interna

Si consideri la struttura articolata composta da un tratto orizzontale $A C$ (di lunghezza $l$, incastrato a terra in $A$) collegato tramite la cerniera interna $C$ a un elemento a L $C B$ (braccio orizzontale lungo $l$, montante verticale discendente lungo $l$, appoggiato a terra in $B$ con un carrello a scorrimento orizzontale).

*Dati:*
- Geometria: $overline(A C) = l$, braccio orizzontale di $C B$ lungo $l$, montante verticale lungo $l$;
- Carichi: coppia concentrata oraria $M$ applicata allo spigolo superiore destro.

+ Calcolare il grado di iperstaticità della struttura.
+ Se isostatica, determinare le reazioni vincolari in $A$ e $B$ (e le azioni interne in $C$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-c1-p2-12.typ") /* figura esercitazione-c1-p2-12, pagina 3: Dimensioni target: 12.6 x 5.4 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura è formata da $n = 2$ corpi rigidi ($6 "g.d.l."$). I vincoli forniscono $3 "g.d.v."$ (incastro $A$) $+ 2 "g.d.v."$ (cerniera interna $C$) $+ 1 "g.d.v."$ (carrello $B$) $= 6 "g.d.v."$. L'incastro $A$ blocca interamente il tratto $A C$, trasformando $C$ in un punto fisso per il tratto $C B$; quest'ultimo è vincolato isostaticamente dalla cerniera $C$ e dal carrello $B$ (retta d'azione verticale non passante per $C$). La struttura è dunque *isostatica*.

*2) Scomposizione e calcolo delle reazioni vincolari.*
Separando i due corpi in $C$ si risolve dapprima il tratto $C B$ (isostaticamente determinato) e successivamente il tratto incastrato $A C$:

#align(center)[
  #fig-safe(include "../../figs/es12-p2-dcl.typ") /* figura es12-p2-dcl: Dimensioni target: 14.5 x 5.4 cm (unit: 1cm). Layout: piena larghezza centrata (due sottos */
]
#v(0.6em)

- *Equilibrio del tratto a L $C B$:*
  $ cases(
    gap: #0.8em,
    sum F_x^((C B)) = 0 ==> H_C = 0,
    sum M_C^((C B)) = 0 ==> V_B dot l - M = 0 ==> V_B = +frac(M, l) quad (arrow.t),
    sum F_y^((C B)) = 0 ==> V_B - V_C = 0 ==> V_C = +frac(M, l) quad (arrow.b " su " C B \, arrow.t " su " A C)
  ) $

- *Equilibrio del tratto orizzontale $A C$:*
  $ cases(
    gap: #0.8em,
    sum F_x^((A C)) = 0 ==> H_A = H_C = 0,
    sum F_y^((A C)) = 0 ==> V_A + V_C = 0 ==> V_A = -frac(M, l) quad (|V_A| = frac(M, l) \, arrow.b),
    sum M_A^((A C)) = 0 ==> M_A + V_C dot l = 0 ==> M_A = -M quad (|M_A| = M \, "verso orario")
  ) $

*Verifica indipendente* (equilibrio globale alla rotazione rispetto ad $A$):
$ sum M_A = M_A - M + V_B dot 2 l = -M - M + frac(M, l) dot 2 l = -2 M + 2 M = 0 . $
_(Nota: nella traccia originale il verso di $M_A$ è indicato come «antiorario» per un refuso di segno; l'equilibrio globale conferma il verso orario.)_

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 13 — Albero intermedio di un riduttore con due ruote dentate elicoidali

Si consideri l'albero intermedio di un riduttore ad assi paralleli montato su due cuscinetti: il supporto $A$ è una cerniera spaziale (cuscinetto assialmente bloccato), mentre il supporto $B$ è un carrello spaziale (cuscinetto assialmente libero). Si adotti la terna cartesiana destrorsa $(x, y, z)$ con origine in $A$, asse $x$ lungo l'asse dell'albero verso destra, asse $y$ verticale verso l'alto e asse $z$ uscente dal foglio.

*Dati:*
- Geometria: raggi primitivi $r_2 = 50 "mm"$, $r_3 = 75 "mm"$; posizioni assiali $s = 40 "mm"$ (ruota 2 a sbalzo a sinistra di $A$), $l = 200 "mm"$ (luce tra i supporti $A$ e $B$), $b = 50 "mm"$ (ruota 3 a sinistra di $B$, quindi a distanza $l - b = 150 "mm"$ da $A$).
- Forze sui denti della ruota 2 (applicata a quota $+r_2$ lungo $y$): $F_("t2") = 3000 "N"$ ($+z$), $F_("r2") = 1130 "N"$ ($-y$), $F_("a2") = 804 "N"$ ($+x$).
- Forze sui denti della ruota 3 (applicata a quota $+r_3$ lungo $y$): $F_("t3") = 2000 "N"$ ($-z$), $F_("r3") = 753 "N"$ ($-y$), $F_("a3") = 536 "N"$ ($-x$).

+ Verificare l'equilibrio alla torsione dell'albero.
+ Calcolare tutte le componenti cartesiane delle reazioni vincolari nei supporti $A$ e $B$ e i moduli delle reazioni radiali risultanti.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-c1-p2-13.typ", max-h: 9.5cm) /* figura esercitazione-c1-p2-13, pagina 4: Dimensioni target: 14.2 x 6.4 cm (unit: 1cm). Layout: piena larghezza centrata. Schema spa */
]
#v(0.6em)

=== Soluzione

*1) Verifica dell'equilibrio alla torsione e schema statico equivalente.*
L'albero ruota a velocità angolare costante (regime stazionario), quindi la somma dei momenti torcenti intorno all'asse $x$ deve annullarsi. Poiché le forze tangenziali $F_("t2")$ ($+z$) e $F_("t3")$ ($-z$) agiscono a quota $+r_2$ e $+r_3$ con versi opposti:
$ M_("t2") = F_("t2") dot r_2 = 3000 dot 50 = 150000 "N" dot "mm" = 150 "N" dot "m" , $
$ M_("t3") = F_("t3") dot r_3 = 2000 dot 75 = 150000 "N" dot "mm" = 150 "N" dot "m" . $
I due momenti torcenti si equilibrano esattamente ($sum M_x = -M_("t2") + M_("t3") = 0$). Si schematizza quindi l'albero come una trave con bracci rigidi verticali $r_2$ e $r_3$ e si disaccoppia il problema 3D lungo l'asse $x$ e nei due piani ortogonali $x y$ e $x z$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-c1-p2-14.typ") /* figura esercitazione-c1-p2-14, pagina 4: Dimensioni target: 13.5 x 5.4 cm (unit: 1cm). Layout: piena larghezza centrata. Schema sta */
]
#v(0.6em)

*2) Calcolo delle componenti di reazione nei supporti $A$ e $B$.*

- *Equilibrio assiale (asse $x$):* la spinta assiale netta è sopportata integralmente dal solo cuscinetto assialmente bloccato $A$:
  $ sum F_x = 0 ==> F_("A,x") + F_("a2") - F_("a3") = 0 ==> F_("A,x") = 536 - 804 = -268 "N" quad ("verso " -x) . $

#align(center)[
  #fig-safe(include "../../figs/es13-p2-xy-xz.typ") /* figura es13-p2-xy-xz: Dimensioni target: 15.5 x 5.0 cm (unit: 1cm). Layout: piena larghezza centrata (due pannel */
]
#v(0.6em)

- *Equilibrio nel piano $x y$ (forze radiali e momenti di trasporto assiali):* trasportando sull'asse le forze assiali $F_("a2")$ e $F_("a3")$ nascono due momenti flettenti concentrati:
  $ M_2 = F_("a2") dot r_2 = 804 dot 50 = 40200 "N" dot "mm" quad ("orario, " -z) , $
  $ M_3 = F_("a3") dot r_3 = 536 dot 75 = 40200 "N" dot "mm" quad ("antiorario, " +z) . $
  Si osserva che $M_2$ e $M_3$ hanno pari intensità e verso opposto, compensandosi nell'equilibrio globale del piano $x y$:
  $ cases(
    gap: #0.8em,
    sum M_("A,z") = 0 ==> F_("r2") dot s - M_2 - F_("r3") dot (l - b) + M_3 + F_("B,y") dot l = 0,
    sum F_y = 0 ==> F_("A,y") + F_("B,y") - F_("r2") - F_("r3") = 0
  ) $
  Con $s = 40 "mm"$, $l - b = 150 "mm"$ e $l = 200 "mm"$:
  $ F_("B,y") = frac(753 dot 150 - 1130 dot 40, 200) = frac(112950 - 45200, 200) = frac(67750, 200) = +338.75 "N" , $
  $ F_("A,y") = 1130 + 753 - 338.75 = +1544.25 "N" . $

- *Equilibrio nel piano $x z$ (forze tangenziali):* tenendo conto delle ascisse $x_2 = -s = -40 "mm"$, $x_3 = l - b = 150 "mm"$ e $x_B = l = 200 "mm"$, l'equilibrio attorno all'asse $y$ in $A$ (nella terna destrorsa $(x bold(i)) times (F_z bold(k)) = -x F_z bold(j)$) fornisce:
  $ cases(
    gap: #0.8em,
    sum M_("A,y") = 0 ==> (-s) dot F_("t2") + (l - b) dot (-F_("t3")) + l dot F_("B,z") = 0,
    sum F_z = 0 ==> F_("A,z") + F_("B,z") + F_("t2") - F_("t3") = 0
  ) $
  Risolvendo:
  $ F_("B,z") = frac(40 dot 3000 + 150 dot 2000, 200) = frac(120000 + 300000, 200) = frac(420000, 200) = +2100 "N" , $
  $ F_("A,z") = -2100 - 3000 + 2000 = -3100 "N" . $

*Verifica indipendente* (equilibrio alla rotazione rispetto a $B$ nei due piani):
$ sum M_("B,z") = -1544.25 dot 200 + 1130 dot 240 - 40200 + 753 dot 50 + 40200 = -308850 + 271200 + 37650 = 0 , $
$ (-200) F_("A,z") + (-240) F_("t2") + (-50)(-F_("t3")) = +620000 - 720000 + 100000 = 0 . $

*Moduli delle reazioni radiali risultanti sui cuscinetti:*
$ |R_("A,rad")| = sqrt(F_("A,y")^2 + F_("A,z")^2) = sqrt(1544.25^2 + (-3100)^2) approx 3463.3 "N" quad ("oltre a " |F_("A,x")| = 268 "N") , $
$ |R_("B,rad")| = sqrt(F_("B,y")^2 + F_("B,z")^2) = sqrt(338.75^2 + 2100^2) approx 2127.1 "N" . $
