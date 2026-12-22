#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Reazioni vincolari

== Richiami teorici: formule, metodi e derivazioni

*Metodi risolutivi, ipotesi e convenzioni.* Le strutture analizzate in questa esercitazione sono modellate come *sistemi di corpi rigidi* in regime statico, nell'ipotesi di piccoli spostamenti (equilibrio scritto nella configurazione indeformata). La procedura risolutiva prevede quattro passi: (i) verifica cinematica di *isostaticità* ($"g.d.l." = "g.d.v."$ e corretta disposizione geometrica dei vincoli); (ii) tracciamento del *diagramma di corpo libero* (DCL) con esplicitazione delle reazioni vincolari incognite; (iii) risoluzione delle *equazioni cardinali della statica* (sull'intera struttura e, in presenza di cerniere interne, sulle singole sottostrutture; per alberi spaziali, disaccoppiando il problema sui due piani ortogonali $x y$ e $x z$); (iv) *verifica indipendente* tramite un'equazione di equilibrio alla rotazione rispetto a un polo non impiegato. Nel piano si adotta la convenzione FMS: asse $x$ orizzontale verso destra, asse $y$ verticale verso l'alto, momenti *antiorari positivi*; nello spazio si adotta una terna cartesiana destrorsa $(x, y, z)$.

*Piccole derivazioni fondamentali.*
- *Trasporto di una forza e teorema di Varignon:* volendo spostare una forza $bold(F)$ dal punto $P$ al polo $O$, si aggiungono in $O$ due forze uguali e opposte $+bold(F)$ e $-bold(F)$ (sistema a risultante e momento nulli). La forza $+bold(F)$ in $O$ rappresenta la forza trasportata, mentre la coppia formata da $+bold(F)$ in $P$ e $-bold(F)$ in $O$ genera il *momento di trasporto* $bold(M)_("tr") = bold(r)_(O P) times bold(F)$ (nel piano, $M_("tr") = F dot d$ con $d$ braccio ortogonale). Per un sistema di forze parallele $F_i$ applicate in $X_i$, imponendo che la risultante $R = sum F_i$ in $X^*$ produca lo stesso momento rispetto all'origine $O$ si ottiene il *teorema di Varignon*: $R dot X^* = sum F_i X_i ==> X^* = (sum F_i X_i) / R$.
- *Isostaticità e arco a tre cerniere:* un corpo rigido libero nel piano possiede $3 "g.d.l."$ (traslazioni $u_x, u_y$ e rotazione $phi_z$), mentre nello spazio ne possiede $6$. Un sistema di $n$ corpi è cinematicamente isostatico se $"g.d.v." = 3 n$ (condizione necessaria) e i vincoli sono ben disposti (nessun centro di istantanea rotazione ammissibile). Per un *arco a tre cerniere* ($n = 2 ==> 6 "g.d.l."$ e $3 times 2 = 6 "g.d.v."$), l'assenza di labilità equivale alla *non allineatezza* delle tre cerniere.
#nota-metodo(titolo: "Formule da usare e significato dei simboli — Reazioni vincolari", breakable: true)[
  #v(0.35em)
  - *Equazioni cardinali della statica nel piano (2D):*
    $ sum F_x = 0 , quad sum F_y = 0 , quad sum M_P = 0 $
    dove $F_x, F_y$ [$ "N" $] sono le componenti delle forze attive e reattive e $M_P$ [$ "N" dot "m" $ o $ "N" dot "mm" $] i momenti rispetto a un polo arbitrario $P$.
  - *Equazioni cardinali nello spazio (3D):*
    $ sum bold(F) = bold(0) , quad sum bold(M)_O = sum (bold(r)_(O i) times bold(F)_i + bold(C)_i) = bold(0) $
    con $bold(r)_(O i)$ [$ "m" $] vettore posizione dal polo $O$ al punto di applicazione di $bold(F)_i$ e $bold(C)_i$ [$ "N" dot "m" $] coppie concentrate.
  - *Carico distribuito uniforme* $q$ [$ "N/m" $] su lunghezza $l$ [$ "m" $]: risultante equivalente $Q = q l$ [$ "N" $] applicata nel baricentro del tratto (mezzeria $l / 2$).
  - *Composizione ortogonale su alberi/cuscinetti:* $ |R| = sqrt(R_(x y)^2 + R_(x z)^2) $ [$ "N" $], con reazione assiale $R_a$ [$ "N" $] sopportata dal solo supporto bloccato assialmente.
  #v(0.25em)
  #table(
    columns: (1.2fr, 0.7fr, 1.5fr, 1.6fr),
    inset: 4.5pt,
    stroke: 0.4pt + rgb("#cbd5e1"),
    fill: (x, y) => if y == 0 { rgb("#e2e8f0") } else { none },
    [*Vincolo (2D)*], [*g.d.v.*], [*Reazioni trasmesse*], [*Condizione di buona disposizione*],
    [Carrello (appoggio)], [$1$], [Forza $V$ (o $O$) $perp$ piano di scorrimento], [Retta d'azione non passante per il polo opposto],
    [Cerniera a terra], [$2$], [Due componenti ortogonali $O, V$], [Fissa un polo di rotazione nel piano],
    [Cerniera interna], [$2 (m - 1)$], [Coppie azione-reazione $plus.minus O_P, plus.minus V_P$], [Non allineata con le altre due cerniere ($m$ aste)],
    [Incastro a terra], [$3$], [Forze $O, V$ e coppia reattiva $M$], [Blocca interamente 1 corpo nel piano ($6$ g.d.v. in 3D)],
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
#nota-attenzione(titolo: "Attenzione — Errori frequenti")[
  (1) Se una reazione risulta negativa, il verso reale è *opposto* a quello ipotizzato sul DCL: mantenere coerenza di segno nelle equazioni successive e nella verifica. (2) Nelle cerniere interne le reazioni sui due tronchi sono *uguali e opposte* (principio di azione e reazione). (3) Nel trasporto di una forza eccentrica (es. forza assiale $F_a$ su ruota dentata) non dimenticare mai il momento di trasporto $M_("tr") = F_a r$.
]
    Si consideri nel piano $X Y$ un sistema composto da tre forze verticali parallele applicate lungo l'asse $X$ alle ascisse $X_1$, $X_2$ e $X_3$ misurate dall'origine $O$: $F_1$ ed $F_3$ sono dirette verso l'alto, mentre $F_2$ è diretta verso il basso.

    *Dati:*
    - Forze: $F_1 = 500 "N"$ ($arrow.t$), $F_2 = 800 "N"$ ($arrow.b$), $F_3 = 1000 "N"$ ($arrow.t$)
    - Ascisse: $X_1 = 5 "m"$, $X_2 = 7 "m"$, $X_3 = 8 "m"$

    *Quesiti:*
    + Determinare modulo e verso della forza risultante $R$.
    + Determinare l'ascissa $X^*$ della retta d'azione di $R$ rispetto all'origine $O$ e verificare l'equivalenza statica.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-01.typ") /* figura esercitazione-c1-p1-01, pagina 1: Dimensioni target: 8.5 x 4.8 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sis */
  ],
)

=== Soluzione

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *1) Calcolo della forza risultante $R$.*
    Assumendo positivo il verso dell'asse $Y$ ($arrow.t$), la risultante è la somma algebrica delle tre forze parallele:
    $ R = F_1 - F_2 + F_3 = 500 - 800 + 1000 = 700 "N" quad (arrow.t) $

    *2) Punto di applicazione $X^*$ (teorema di Varignon) e verifica.*
    Imponendo che il momento della risultante rispetto all'origine $O$ eguagli la somma dei momenti delle singole forze (antiorari positivi):
    $ M_O = F_1 X_1 - F_2 X_2 + F_3 X_3 = 500 dot 5 - 800 dot 7 + 1000 dot 8 = 4900 "N" dot "m" $
    $ R dot X^* = M_O ==> X^* = frac(4900, 700) = 7 "m" quad "(misurata da " O ")" $
    *Verifica:* il momento del sistema originario rispetto al punto $X^* = 7 "m"$ deve risultare nullo:
    $ M_(X^*) = F_1 (X_1 - X^*) - F_2 (X_2 - X^*) + F_3 (X_3 - X^*) = 500 dot (-2) - 800 dot 0 + 1000 dot 1 = 0 . $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es1-ris.typ") /* figura es1-ris: Dimensioni target: 7.8 x 4.5 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 2 — Struttura piana a T

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Una struttura piana rigida a T è costituita da un montante verticale di altezza $2 l$ incernierato a terra in $A$, collegato in sommità a uno sbalzo sinistro di lunghezza $l$ e a un tratto orizzontale destro di lunghezza $2 l$ vincolato in $B$ da un carrello a scorrimento verticale. All'estremità dello sbalzo sinistro è applicata una forza verticale $F$ diretta verso il basso.

    *Dati:*
    - Lunghezza caratteristica: $l = 0.5 "m"$
    - Carico concentrato: $F = 4000 "N"$ ($arrow.b$)

    *Quesiti:*
    + Verificare l'isostaticità della struttura.
    + Calcolare le reazioni vincolari in $A$ e in $B$.
    + Controllare i risultati mediante una quarta equazione di equilibrio.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-02.typ") /* figura esercitazione-c1-p1-02, pagina 1: Dimensioni target: 8.5 x 5.2 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Str */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura è formata da un unico corpo rigido nel piano ($3 "g.d.l."$). I vincoli esterni forniscono $2 "g.d.v."$ dalla cerniera in $A$ e $1 "g.d.v."$ dal carrello in $B$, per un totale di $3 "g.d.v." = 3 "g.d.l."$. Poiché la retta d'azione orizzontale del carrello in $B$ (a quota $2 l$) non passa per la cerniera $A$ (a quota $0$), i vincoli sono ben disposti e la struttura è *isostatica*.

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *2) Equilibrio statico e reazioni vincolari.*
    Ipotizzando sul diagramma di corpo libero $O_A arrow.r$, $V_A arrow.t$ e $O_B arrow.r$ (momenti antiorari positivi):
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> O_A + O_B = 0,
      sum F_y = 0 ==> V_A - F = 0,
      sum M_A = 0 ==> F dot l - O_B dot 2 l = 0
    ) $
    Risolvendo ordinatamente dalla seconda e dalla terza equazione:
    $ V_A = F = 4000 "N" quad (arrow.t) $
    $ O_B = frac(F dot l, 2 l) = frac(F, 2) = 2000 "N" quad (arrow.r) $
    $ O_A = -O_B = -2000 "N" ==> |O_A| = 2000 "N" quad (arrow.l) $

    *3) Verifica con quarta equazione (polo in $B$).*
    Impiegando i versi effettivi delle reazioni:
    $ sum M_B = F dot 3 l - V_A dot 2 l - |O_A| dot 2 l = 4000 dot 1.5 - 4000 dot 1 - 2000 dot 1 = 6000 - 4000 - 2000 = 0 . $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es2-dcl.typ") /* figura es2-dcl: Dimensioni target: 7.8 x 4.8 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 3 — Portale zoppo con sbalzo

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Una struttura piana a L rovesciata è formata da un montante verticale di altezza $3 l$ incernierato a terra in $A$, da un traverso orizzontale lungo $2 l$ fino a un carrello a terra $B$ (a scorrimento orizzontale) e da uno sbalzo destro di lunghezza $l$. Allo spigolo superiore sinistro agisce una forza orizzontale $F_1$ verso destra; all'estremità dello sbalzo agisce una forza verticale $F_2$ verso il basso.

    *Dati:*
    - Lunghezza caratteristica: $l = 1 "m"$
    - Carichi concentrati: $F_1 = 3000 "N"$ ($arrow.r$), $F_2 = 2000 "N"$ ($arrow.b$)

    *Quesiti:*
    + Verificare l'isostaticità della struttura.
    + Determinare le reazioni vincolari in $A$ e in $B$.
    + Verificare i risultati con una quarta equazione di equilibrio.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-03.typ") /* figura esercitazione-c1-p1-03, pagina 2: Dimensioni target: 8.5 x 5.2 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Str */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
Si ha $1$ corpo rigido ($3 "g.d.l."$) vincolato da una cerniera in $A$ ($2 "g.d.v."$) e un carrello in $B$ ($1 "g.d.v."$), per un totale di $3 "g.d.v." = 3 "g.d.l."$. La retta d'azione verticale del carrello $B$ dista $2 l$ dalla cerniera $A$ e non passa per essa: struttura *isostatica*.

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *2) Equilibrio statico e reazioni vincolari.*
    Ipotizzando $O_A arrow.r$, $V_A arrow.t$ e $V_B arrow.t$:
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> O_A + F_1 = 0,
      sum F_y = 0 ==> V_A + V_B - F_2 = 0,
      sum M_A = 0 ==> -F_1 dot 3 l + V_B dot 2 l - F_2 dot 3 l = 0
    ) $
    Dalla prima equazione si ricava immediatamente $O_A$:
    $ O_A = -F_1 = -3000 "N" ==> |O_A| = 3000 "N" quad (arrow.l) $
    Dalla terza equazione si ottiene $V_B$, e dalla seconda $V_A$:
    $ V_B = frac(3, 2) (F_1 + F_2) = frac(3, 2) (3000 + 2000) = 7500 "N" quad (arrow.t) $
    $ V_A = F_2 - V_B = 2000 - 7500 = -5500 "N" ==> |V_A| = 5500 "N" quad (arrow.b) $

    *3) Verifica con quarta equazione (polo in $B$).*
    $ sum M_B = |V_A| dot 2 l - |O_A| dot 3 l - F_2 dot l = 5500 dot 2 - 3000 dot 3 - 2000 dot 1 = 11000 - 9000 - 2000 = 0 . $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es3-dcl.typ") /* figura es3-dcl: Dimensioni target: 7.8 x 4.8 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 4 — Trave appoggiata soggetta a coppia concentrata

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Una trave orizzontale di luce $l$ è vincolata mediante una cerniera a terra nell'estremità sinistra $A$ e un carrello a terra nell'estremità destra $B$. Sulla trave agisce una coppia concentrata antioraria $C$ applicata a distanza $a$ da $A$ (e $b = l - a$ da $B$).

    *Dati:*
    - Luce della trave: $l = 80 "mm"$
    - Posizione della coppia: $a = 50 "mm"$ ($b = 30 "mm"$)
    - Coppia concentrata: $C = 4000 "N" dot "mm"$ (antioraria)

    *Quesiti:*
    + Verificare l'isostaticità della trave.
    + Calcolare le reazioni vincolari in $A$ e in $B$ e verificare il risultato.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-04.typ") /* figura esercitazione-c1-p1-04, pagina 2: Dimensioni target: 8.5 x 4.2 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Tra */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
La trave è un singolo corpo rigido ($3 "g.d.l."$) vincolato da cerniera in $A$ ($2 "g.d.v."$) e carrello in $B$ ($1 "g.d.v."$): $3 "g.d.l." = 3 "g.d.v."$. L'asse verticale del carrello $B$ non passa per $A$, quindi la struttura è *isostatica*.

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *2) Equilibrio statico e verifica.*
    Ipotizzando $O_A arrow.r$, $V_A arrow.t$ e $V_B arrow.t$:
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> O_A = 0 "N",
      sum F_y = 0 ==> V_A + V_B = 0,
      sum M_A = 0 ==> C + V_B dot l = 0
    ) $
    Una coppia concentrata può essere equilibrata solo da una coppia di reazioni opposte di braccio $l$, indipendenti dalla posizione $a$:
    $ V_B = -frac(C, l) = -frac(4000, 80) = -50 "N" ==> |V_B| = 50 "N" quad (arrow.b) $
    $ V_A = -V_B = 50 "N" quad (arrow.t) $
    *Verifica (polo in $B$):*
    $ sum M_B = C - V_A dot l = 4000 - 50 dot 80 = 0 . $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es4-dcl.typ") /* figura es4-dcl: Dimensioni target: 7.8 x 4.0 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 5 — Struttura a gradino

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Una struttura piana a gradino è costituita da un tratto orizzontale sinistro lungo $l$ vincolato in $A$ da un carrello a terra (a scorrimento orizzontale), un tratto verticale di altezza $h$ e un tratto orizzontale superiore lungo $2 l$ incernierato a terra in $B$. Allo spigolo inferiore è applicata una forza orizzontale $F$ diretta verso destra.

    *Dati:*
    - Lunghezze: $l = 2 "m"$, $h = 0.5 "m"$
    - Carico concentrato: $F = 2000 "N"$ ($arrow.r$)

    *Quesiti:*
    + Verificare l'isostaticità della struttura.
    + Calcolare le reazioni vincolari in $A$ e in $B$.
    + Controllare il risultato mediante una quarta equazione di equilibrio.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-05.typ") /* figura esercitazione-c1-p1-05, pagina 3: Dimensioni target: 8.5 x 4.8 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Str */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
Un corpo rigido nel piano ($3 "g.d.l."$) vincolato da carrello in $A$ ($1 "g.d.v."$) e cerniera in $B$ ($2 "g.d.v."$) ha $3 "g.d.v." = 3 "g.d.l."$. La retta d'azione verticale del carrello $A$ dista $3 l$ dalla cerniera $B$: vincoli ben disposti, struttura *isostatica*.

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *2) Equilibrio statico e reazioni vincolari.*
    Ipotizzando $V_A arrow.t$, $O_B arrow.r$ e $V_B arrow.t$:
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> F + O_B = 0,
      sum F_y = 0 ==> V_A + V_B = 0,
      sum M_B = 0 ==> -V_A dot 3 l + F dot h = 0
    ) $
    Risolvendo il sistema:
    $ O_B = -F = -2000 "N" ==> |O_B| = 2000 "N" quad (arrow.l) $
    $ V_A = frac(F h, 3 l) = frac(2000 dot 0.5, 3 dot 2) = frac(500, 3) approx 166.7 "N" quad (arrow.t) $
    $ V_B = -V_A = -frac(500, 3) approx -166.7 "N" ==> |V_B| approx 166.7 "N" quad (arrow.b) $

    *3) Verifica con quarta equazione (polo in $A$).*
    $ sum M_A = |O_B| dot h - |V_B| dot 3 l = 2000 dot 0.5 - frac(500, 3) dot 6 = 1000 - 1000 = 0 . $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es5-dcl.typ") /* figura es5-dcl: Dimensioni target: 7.8 x 4.5 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 6 — Portale asimmetrico con carico distribuito

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Un portale piano asimmetrico è costituito da un montante sinistro di altezza $l$ incernierato a terra in $A$, un traverso orizzontale di luce $l$ soggetto a un carico distribuito uniforme $q$ diretto verso il basso e un montante destro di altezza $l / 2$ vincolato in $B$ da un carrello a terra (a scorrimento orizzontale). Allo spigolo superiore destro è applicata una forza orizzontale $F$ diretta verso sinistra.

    *Dati:*
    - Lunghezza caratteristica: $l = 1 "m"$
    - Forza concentrata: $F = 25 "N"$ ($arrow.l$)
    - Carico distribuito uniforme: $q = 70 "N/m"$ ($arrow.b$)

    *Quesiti:*
    + Verificare l'isostaticità della struttura.
    + Determinare le reazioni vincolari in $A$ e in $B$.
    + Eseguire la verifica con una quarta equazione di equilibrio.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-06.typ") /* figura esercitazione-c1-p1-06, pagina 3: Dimensioni target: 8.5 x 5.2 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Por */
  ],
)

=== Soluzione

*1) Verifica di isostaticità.*
Un corpo rigido nel piano ($3 "g.d.l."$), vincolato da cerniera in $A$ ($2 "g.d.v."$) e carrello in $B$ ($1 "g.d.v."$), soddisfa $3 "g.d.l." = 3 "g.d.v."$. L'asse verticale del carrello $B$ non passa per $A$: struttura *isostatica*.

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *2) Equilibrio statico e reazioni vincolari.*
    Per il calcolo delle reazioni esterne si sostituisce il carico distribuito con la risultante equivalente $Q = q l = 70 dot 1 = 70 "N"$ ($arrow.b$) applicata in mezzeria del traverso (a distanza $l / 2$ da entrambi i montanti). Ipotizzando $O_A arrow.r$, $V_A arrow.t$ e $V_B arrow.t$:
    $ cases(
      gap: #0.8em,
      sum F_x = 0 ==> O_A - F = 0,
      sum F_y = 0 ==> V_A + V_B - Q = 0,
      sum M_A = 0 ==> F dot l - Q dot frac(l, 2) + V_B dot l = 0
    ) $
    Risolvendo:
    $ O_A = F = 25 "N" quad (arrow.r) $
    $ V_B = frac(Q, 2) - F = frac(70, 2) - 25 = 10 "N" quad (arrow.t) $
    $ V_A = Q - V_B = 70 - 10 = 60 "N" quad (arrow.t) $

    *3) Verifica con quarta equazione (polo in $B$).*
    $ sum M_B = O_A dot frac(l, 2) - V_A dot l + F dot frac(l, 2) + Q dot frac(l, 2) = 12.5 - 60 + 12.5 + 35 = 0 . $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es6-dcl.typ") /* figura es6-dcl: Dimensioni target: 7.8 x 4.8 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 7 — Struttura articolata a due aste inclinate

Una struttura piana articolata è composta da due aste inclinate a $45 degree$: un'asta continua $A B C$ incernierata a terra in $A$, avente proiezioni orizzontali e verticali pari a $l$ sia nel tratto $A B$ sia nel tratto $B C$, e una seconda asta $B D$ incernierata internamente in $B$ e a terra in $D$, avente proiezioni orizzontali e verticali pari a $l$. All'estremità superiore $C$ è applicata una forza verticale $F$ diretta verso il basso.

*Dati:*
- Lunghezza di riferimento: $l = 1 "m"$
- Carico concentrato in $C$: $F = 2000 "N"$ ($arrow.b$)

*Quesiti:*
+ Verificare l'isostaticità della struttura.
+ Calcolare le reazioni vincolari esterne in $A$ e $D$ e le reazioni interne nella cerniera $B$.
+ Verificare i risultati ottenuti.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-07.typ", max-h: 9.5cm) /* figura esercitazione-c1-p1-07, pagina 4: Dimensioni target: 12.5 x 6.0 cm (unit: 1cm). Layout: piena larghezza centrata. Struttura  */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura è composta da $n = 2$ corpi rigidi nel piano ($3 n = 6 "g.d.l."$), vincolati da due cerniere a terra ($A$ e $D$, $2 + 2 = 4 "g.d.v."$) e una cerniera interna ($B$, $2 "g.d.v."$), per un totale di $6 "g.d.v." = 6 "g.d.l."$. Poiché le tre cerniere $A$, $B$ e $D$ non sono allineate, si tratta di un *arco a tre cerniere isostatico*.

#block(breakable: false)[
  *2) Equilibrio globale e scomposizione nelle sottostrutture $A B C$ e $B D$.*
  Si apre la cerniera interna $B$ evidenziando le coppie di reazioni uguali e opposte $(O_B, V_B)$ sui due tronchi. Si ipotizzano $O_A arrow.r$, $V_A arrow.t$, $O_D arrow.l$, $V_D arrow.t$.

  #align(center)[
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es7-dcl.typ", max-h: 9.5cm) /* figura es7-dcl: Dimensioni target: 14.5 x 6.2 cm (unit: 1cm). Layout: piena larghezza centrata (due sottos */
  ]
]
#v(0.6em)

Scrivendo le equazioni di equilibrio globale (poiché $A$ e $D$ sono alla stessa quota $y = 0$, $O_A$ e $O_D$ non danno momento rispetto ad $A$):
$ cases(
  gap: #0.8em,
  sum M_A = 0 ==> V_D dot 2 l - F dot 2 l = 0,
  sum F_y = 0 ==> V_A + V_D - F = 0,
  sum F_x = 0 ==> O_A - O_D = 0
) $
Da cui si ricavano immediatamente le componenti verticali esterne:
$ V_D = F = 2000 "N" quad (arrow.t) , quad V_A = F - V_D = 0 "N" . $
L'asta $B D$ è una *biella scarica* inclinata a $45 degree$ (soggetta alle sole reazioni alle estremità $B$ e $D$). Imponendo l'equilibrio alla rotazione della sottostruttura $B D$ attorno a $B$:
$ sum M_B^((B D)) = 0 ==> V_D dot l - O_D dot l = 0 ==> O_D = V_D = 2000 "N" quad (arrow.l) $
Dall'equilibrio orizzontale globale segue:
$ O_A = O_D = 2000 "N" quad (arrow.r) . $
Infine, dalle equazioni di traslazione sulla sottostruttura $B D$ si determinano le reazioni interne nella cerniera $B$:
$ cases(
  gap: #0.8em,
  sum F_x^((B D)) = 0 ==> O_B^((B D)) - O_D = 0 ==> O_B^((B D)) = 2000 "N" quad (arrow.r " su " B D, " " arrow.l " su " A B C),
  sum F_y^((B D)) = 0 ==> V_D - V_B^((B D)) = 0 ==> V_B^((B D)) = 2000 "N" quad (arrow.b " su " B D, " " arrow.t " su " A B C)
) $

*3) Verifica (sottostruttura $A B C$, polo in $B$).*
$ sum M_B^((A B C)) = O_A dot l - V_A dot l - F dot l = 2000 dot 1 - 0 - 2000 dot 1 = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 8 — Trave Gerber

Una trave orizzontale Gerber di lunghezza complessiva $5 l$ è suddivisa in due tronchi da una cerniera interna $P$: il tratto sinistro $A P$ (lungo $2 l$) è vincolato da un carrello a terra in $A$ ed è caricato da una forza orizzontale $2 F$ diretta verso sinistra in $A$ e da una coppia concentrata antioraria $M$ applicata immediatamente a sinistra di $P$; il tratto destro $P B C$ (lungo $3 l$) è vincolato da un carrello a terra in $B$ (a distanza $l$ da $P$) e da una cerniera a terra in $C$ (a distanza $2 l$ da $B$), ed è soggetto a una forza verticale $F$ diretta verso il basso in mezzeria del tratto $B C$.

*Dati:*
- Lunghezza di riferimento: $l = 1 "m"$
- Carico concentrato: $F = 1000 "N"$
- Coppia concentrata (a sinistra di $P$): $M = 500 "N" dot "m"$ (antioraria)

*Quesiti:*
+ Verificare l'isostaticità della trave Gerber.
+ Calcolare le reazioni vincolari esterne ($A$, $B$, $C$) e interne ($P$).
+ Eseguire la verifica globale di equilibrio.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-08.typ", max-h: 9.5cm) /* figura esercitazione-c1-p1-08, pagina 4: Dimensioni target: 14.5 x 4.8 cm (unit: 1cm). Layout: piena larghezza centrata. Trave Gerb */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità.*
La struttura è costituita da $n = 2$ tronchi ($6 "g.d.l."$). I vincoli esterni ed interni forniscono: carrello in $A$ ($1$), cerniera interna in $P$ ($2$), carrello in $B$ ($1$), cerniera a terra in $C$ ($2$), per un totale di $6 "g.d.v." = 6 "g.d.l."$. Dal punto di vista cinematico, il tronco $P B C$ è isostatico (cerniera $C$ + carrello $B$ ad asse non passante per $C$) e rende fisso il punto $P$, fungendo da *tratto portante*; il tronco $A P$ (*tratto portato*) è appoggiato in $P$ e sul carrello $A$ ed è a sua volta isostatico.

#block(breakable: false)[
  *2) Scomposizione in tratto portato $A P$ e tratto portante $P B C$.*
  Si risolve dapprima il tratto portato $A P$ e si trasferiscono quindi le azioni interne $(O_P, V_P)$, cambiate di verso, sul tratto portante $P B C$.

  #align(center)[
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es8-dcl.typ", max-h: 9.5cm) /* figura es8-dcl: Dimensioni target: 15.0 x 5.0 cm (unit: 1cm). Layout: piena larghezza centrata (due sottos */
  ]
]
#v(0.6em)

*Equilibrio del tratto portato $A P$:*
$ cases(
  gap: #0.8em,
  sum F_x^((A P)) = 0 ==> O_P^((A P)) - 2 F = 0,
  sum M_P^((A P)) = 0 ==> -V_A dot 2 l + M = 0,
  sum F_y^((A P)) = 0 ==> V_A - V_P^((A P)) = 0
) $
Risolvendo si ottengono le reazioni in $A$ e nella cerniera interna $P$:
$ O_P^((A P)) = 2 F = 2000 "N" quad (arrow.r " su " A P, " quindi " arrow.l " su " P B C) $
$ V_A = frac(M, 2 l) = frac(500, 2 dot 1) = 250 "N" quad (arrow.t) $
$ V_P^((A P)) = V_A = 250 "N" quad (arrow.b " su " A P, " quindi " arrow.t " su " P B C) $

*Equilibrio del tratto portante $P B C$:*
Trasferendo in $P$ le azioni $O_P^((P B C)) = 2000 "N" (arrow.l)$ e $V_P^((P B C)) = 250 "N" (arrow.t)$:
$ cases(
  gap: #0.8em,
  sum F_x^((P B C)) = 0 ==> O_C - O_P^((P B C)) = 0,
  sum M_C^((P B C)) = 0 ==> -V_P^((P B C)) dot 3 l - V_B dot 2 l + F dot l = 0,
  sum F_y^((P B C)) = 0 ==> V_P^((P B C)) + V_B + V_C - F = 0
) $
Risolvendo ordinatamente:
$ O_C = 2000 "N" quad (arrow.r) $
$ V_B = frac(F dot l - V_P^((P B C)) dot 3 l, 2 l) = frac(1000 - 250 dot 3, 2) = frac(250, 2) = 125 "N" quad (arrow.t) $
$ V_C = F - V_P^((P B C)) - V_B = 1000 - 250 - 125 = 625 "N" quad (arrow.t) . $

*3) Verifica globale (polo in $B$ sull'intera struttura).*
$ sum M_B = -V_A dot 3 l + M - F dot l + V_C dot 2 l = -250 dot 3 + 500 - 1000 dot 1 + 625 dot 2 = -750 + 500 - 1000 + 1250 = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 9 — Arco a tre cerniere con carico distribuito

Un portale simmetrico a tre cerniere $A B C D E$ è costituito da due montanti verticali $A B$ e $D E$ di altezza $h$, incernierati a terra in $A$ ed $E$, e da un traverso orizzontale $B C D$ di luce totale $2 l$ dotato di una cerniera interna in mezzeria $C$. Lungo l'intero traverso agisce un carico distribuito uniforme $q$ diretto verticalmente verso il basso.

*Dati:*
- Semi-luce del traverso: $l = 3 "m"$ (luce totale $2 l = 6 "m"$)
- Altezza dei montanti: $h = 2 "m"$
- Carico distribuito uniforme: $q = 20 "N/m"$ ($arrow.b$)

*Quesiti:*
+ Verificare l'isostaticità della struttura.
+ Calcolare tutte le reazioni vincolari esterne ($A$, $E$) e interne ($C$).
+ Eseguire la verifica globale di equilibrio.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-09.typ", max-h: 9.5cm) /* figura esercitazione-c1-p1-09, pagina 5: Dimensioni target: 13.0 x 5.5 cm (unit: 1cm). Layout: piena larghezza centrata. Portale si */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità.*
Due corpi rigidi ($A B C$ e $C D E$, $6 "g.d.l."$) vincolati da tre cerniere ($A$ ed $E$ a terra, $C$ interna, $6 "g.d.v."$). Le tre cerniere $A$, $C$, $E$ non sono allineate ($h > 0$): *arco a tre cerniere isostatico*.

#block(breakable: false)[
  *2) Equilibrio globale e dei due semitelai.*
  Il carico distribuito complessivo ha risultante $Q_("tot") = 2 q l = 2 dot 20 dot 3 = 120 "N"$ ($arrow.b$) applicata sulla verticale di $C$; ciascun semitraverso sopporta una risultante parziale $Q_1 = q l = 60 "N"$ applicata a distanza $l / 2$ da $C$.

  #align(center)[
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es9-dcl.typ", max-h: 9.5cm) /* figura es9-dcl: Dimensioni target: 14.5 x 5.6 cm (unit: 1cm). Layout: piena larghezza centrata (due semite */
  ]
]
#v(0.6em)

Per simmetria geometrica e di carico, le reazioni verticali esterne sono uguali e la componente verticale interna in $C$ è nulla:
$ V_A = V_E = frac(Q_("tot"), 2) = q l = 20 dot 3 = 60 "N" quad (arrow.t) , quad V_C = 0 "N" . $
Imponendo l'equilibrio del semitelaio sinistro $A B C$ (con $O_A arrow.r$ e $O_C^((A B C)) arrow.l$):
$ cases(
  gap: #0.8em,
  sum M_C^((A B C)) = 0 ==> -V_A dot l + O_A dot h + (q l) dot frac(l, 2) = 0,
  sum F_x^((A B C)) = 0 ==> O_A - O_C^((A B C)) = 0
) $
Sostituendo $V_A = q l$ nella prima equazione si ricava la spinta orizzontale dell'arco:
$ O_A dot h = q l^2 - frac(q l^2, 2) = frac(q l^2, 2) ==> O_A = frac(q l^2, 2 h) = frac(20 dot 3^2, 2 dot 2) = 45 "N" quad (arrow.r) . $
Per equilibrio orizzontale interno e globale si ottiene infine:
$ |O_C| = O_A = 45 "N" quad (arrow.l " su " A B C, " " arrow.r " su " C D E) , quad O_E = 45 "N" quad (arrow.l) . $

*3) Verifica globale (polo in $A$).*
$ sum M_A = V_E dot 2 l - (2 q l) dot l = 60 dot 6 - 120 dot 3 = 360 - 360 = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 10 — Arco a tre cerniere con carico concentrato in chiave

Il portale simmetrico a tre cerniere $A B C D E$ dell'Esercizio 9 (montanti di altezza $h$, traverso di luce totale $2 l$, cerniere a terra in $A$ ed $E$ e cerniera interna in mezzeria $C$) è caricato da una forza concentrata verticale $F$ diretta verso il basso applicata in corrispondenza della cerniera in chiave $C$.

*Dati:*
- Semi-luce del traverso: $l = 3 "m"$
- Altezza dei montanti: $h = 2 "m"$
- Carico concentrato in $C$: $F = 12000 "N"$ ($arrow.b$)

*Quesiti:*
+ Verificare l'isostaticità della struttura.
+ Calcolare le reazioni vincolari esterne in $A$ ed $E$ (e le azioni trasmesse attraverso il perno $C$).
+ Controllare il risultato mediante verifica globale.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-10.typ", max-h: 9.5cm) /* figura esercitazione-c1-p1-10, pagina 5: Dimensioni target: 13.0 x 5.5 cm (unit: 1cm). Layout: piena larghezza centrata. Portale si */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità.*
La geometria e i vincoli coincidono con quelli dell'Esercizio 9: $6 "g.d.l." = 6 "g.d.v."$ con tre cerniere $A$, $C$, $E$ non allineate, dunque struttura *isostatica*.

#block(breakable: false)[
  *2) Equilibrio globale e scomposizione dei semitelai.*
  Il carico $F$ agisce sul perno della cerniera $C$: per simmetria esso si ripartisce equamente tra i due semitelai ($F / 2$ ciascuno), determinando reazioni verticali uguali agli appoggi.

  #align(center)[
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es10-dcl.typ", max-h: 9.5cm) /* figura es10-dcl: Dimensioni target: 14.5 x 5.6 cm (unit: 1cm). Layout: piena larghezza centrata (due semite */
  ]
]
#v(0.6em)

Dall'equilibrio globale (e per simmetria):
$ sum M_A = 0 ==> V_E dot 2 l - F dot l = 0 ==> V_E = frac(F, 2) = 6000 "N" quad (arrow.t) $
$ sum F_y = 0 ==> V_A = F - V_E = 6000 "N" quad (arrow.t) . $
Poiché il semitelaio sinistro $A B C$ è privo di carichi lungo i suoi tratti, l'equilibrio alla rotazione attorno alla cerniera $C$ fornisce direttamente la spinta orizzontale $O_A$:
$ sum M_C^((A B C)) = 0 ==> -V_A dot l + O_A dot h = 0 ==> O_A = V_A frac(l, h) = 6000 dot frac(3, 2) = 9000 "N" quad (arrow.r) . $
Dall'equilibrio orizzontale globale e di tronco seguono:
$ O_E = O_A = 9000 "N" quad (arrow.l) , quad |O_C| = 9000 "N" . $

*3) Verifica globale (polo in $E$).*
$ sum M_E = -V_A dot 2 l + F dot l = -6000 dot 6 + 12000 dot 3 = -36000 + 36000 = 0 . $

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 11 — Montante spaziale di un trasportatore aereo monorotaia

La via di corsa di un trasportatore aereo monorotaia è sospesa mediante un montante metallico tridimensionale incastrato a terra alla base $D$. Con riferimento a una terna destrorsa $(x, y, z)$ con origine nell'incastro $D$, la struttura si sviluppa con una colonna verticale $D C$ lungo $+z$, un braccio orizzontale $C B$ lungo $-x$ e un tratto verticale di sospensione $B A$ lungo $-z$. All'estremità $A$ agiscono due forze ortogonali: $F_y$ lungo $+y$ e $F_z$ lungo $-z$.

*Dati:*
- Geometria: $overline(D C) = 3.0 "m"$, $overline(C B) = 1.5 "m"$, $overline(B A) = 0.5 "m"$
- Carichi in $A$: $F_y = 5000 "N"$ (verso $+y$), $F_z = 10000 "N"$ (verso $-z$)

*Quesiti:*
+ Verificare l'isostaticità spaziale della struttura.
+ Determinare le sei componenti di reazione vincolare (tre forze e tre momenti) nell'incastro alla base $D$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-11.typ", max-h: 9.5cm) /* figura esercitazione-c1-p1-11, pagina 6: Dimensioni target: 12.5 x 6.5 cm (unit: 1cm). Layout: piena larghezza centrata. Vista asso */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità nello spazio.*
Un corpo rigido libero nello spazio ha $6 "g.d.l."$ (3 traslazioni e 3 rotazioni); l'incastro tridimensionale in $D$ sottrae tutti i $6 "g.d.v."$ ($R_("D,x"), R_("D,y"), R_("D,z"), M_("D,x"), M_("D,y"), M_("D,z")$). La struttura è *isostatica*.

*2) Calcolo delle sei componenti di reazione nell'incastro $D$.*
Nel sistema di riferimento con origine in $D = (0, 0, 0)$, le coordinate del punto di applicazione $A$ e le componenti del vettore forza agente $bold(F)$ sono:
$ bold(r)_(D A) = (-1.5, 0, 3.0 - 0.5) "m" = (-1.5, 0, 2.5) "m" , quad bold(F) = (0, 5000, -10000) "N" . $

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Equilibrio alla traslazione* ($bold(R)_D + bold(F) = bold(0)$):
    $ cases(
      gap: #0.8em,
      R_("D,x") + 0 = 0 ==> R_("D,x") = 0 "N",
      R_("D,y") + 5000 = 0 ==> R_("D,y") = -5000 "N",
      R_("D,z") - 10000 = 0 ==> R_("D,z") = 10000 "N"
    ) $

    *Equilibrio alla rotazione* ($bold(M)_D + bold(r)_(D A) times bold(F) = bold(0)$):
    Si calcola il momento delle forze esterne rispetto al polo $D$ mediante il prodotto vettoriale:
    $ bold(r)_(D A) times bold(F) = mat(delim: "|", bold(i), bold(j), bold(k); -1.5, 0, 2.5; 0, 5000, -10000) $
    Sviluppando lungo le tre componenti:
    - lungo $x$: $0 dot (-10000) - 2.5 dot 5000 = -12500 "N" dot "m"$
    - lungo $y$: $-[(-1.5) dot (-10000) - 2.5 dot 0] = -15000 "N" dot "m"$
    - lungo $z$: $(-1.5) dot 5000 - 0 dot 0 = -7500 "N" dot "m"$

    Imponendo $bold(M)_D = -(bold(r)_(D A) times bold(F))$ si ottengono i tre momenti reattivi nell'incastro $D$:
    $ M_("D,x") = 12500 "N" dot "m" , quad M_("D,y") = 15000 "N" dot "m" , quad M_("D,z") = 7500 "N" dot "m" . $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es11-dcl.typ", max-h: 9.5cm) /* figura es11-dcl: Dimensioni target: 8.2 x 6.2 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Dia */
  ],
)

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 12 — Albero con ruota dentata a denti elicoidali

Una ruota dentata a denti elicoidali di raggio primitivo $r$ è calettata, a distanza $a$ dal supporto sinistro, su un albero di luce $l$ sostenuto da due cuscinetti orientabili a rulli: il supporto sinistro $A$ (Supporto 1) è assialmente libero (*carrello*), mentre il supporto destro $B$ (Supporto 2) è bloccato assialmente (*cerniera*). Sul dente in presa agiscono le tre componenti della forza di ingranamento: tangenziale $F_t$ (lungo $z$), radiale $F_r$ (lungo $-y$) e assiale $F_a$ (lungo $+x$). Il momento torcente $F_t dot r$ è equilibrato dalla coppia $C$ applicata sull'albero.

*Dati:*
- Forza tangenziale: $F_t = 2667 "N"$
- Forza radiale: $F_r = 970 "N"$
- Forza assiale: $F_a = 1132 "N"$

*Quesiti:*
+ Realizzare lo schema semplificato delle forze agenti sul dente e scrivere le equazioni di equilibrio per il calcolo delle reazioni vincolari nei due supporti.
+ Individuare il cuscinetto più caricato componendo le reazioni radiali nei due piani ortogonali $x y$ e $x z$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-12.typ", max-h: 9.5cm) /* figura esercitazione-c1-p1-12, pagina 6: Dimensioni target: 13.5 x 5.8 cm (unit: 1cm). Layout: piena larghezza centrata. Schema cos */
]
#v(0.6em)

=== Soluzione

#block(breakable: false)[
  *1) Schema 3D semplificato e scomposizione nei piani ortogonali.*
  I cuscinetti orientabili a rulli consentono piccole rotazioni flessionali e non trasmettono momenti flettenti; lo schema statico equivalente dell'albero è quindi una trave appoggiata con *carrello spaziale* nel Supporto 1 ($A$, reazioni $R_("1xy")$ e $R_("1xz")$) e *cerniera spaziale* nel Supporto 2 ($B$, reazioni $R_("2xy")$, $R_("2xz")$ e $R_("Ba")$). Lungo l'asse $x$, l'equilibrio alla rotazione torsionale è assicurato dalla coppia $C = F_t dot r$.

  #align(center)[
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-14.typ", max-h: 9.5cm) /* figura esercitazione-c1-p1-14, pagina 7: Dimensioni target: 13.5 x 6.0 cm (unit: 1cm). Layout: piena larghezza centrata. Schema 3D  */
  ]
]
#v(0.6em)

Il problema flessionale tridimensionale si disaccoppia in due problemi piani indipendenti:

#block(breakable: false)[
  - *Piano $x y$ (forze $F_r$ e $F_a$):* la forza assiale $F_a$ è applicata a distanza $r$ dall'asse dell'albero. Trasportando $F_a$ sull'asse $x$ occorre introdurre il *momento flettente di trasporto* $M = F_a dot r$ (orario nel piano $x y$).

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.4em,
    align: (center + horizon, center + horizon),
    [
      #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-15.typ") /* figura esercitazione-c1-p1-15, pagina 8: Dimensioni target: 7.8 x 4.8 cm (unit: 1cm). Layout: griglia 2 colonne (1fr, 1fr). Schema  */
    ],
    [
      #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/esercitazione-c1-p1-16.typ") /* figura esercitazione-c1-p1-16, pagina 8: Dimensioni target: 7.8 x 4.8 cm (unit: 1cm). Layout: griglia 2 colonne (1fr, 1fr). Schema  */
    ],
  )
]
#v(0.6em)

Scrivendo le equazioni di equilibrio nel piano $x y$:
$ cases(
  gap: #0.8em,
  sum F_x = 0 ==> F_a - R_("Ba") = 0 ==> R_("Ba") = F_a = 1132 "N",
  sum M_A = 0 ==> -F_r dot a - F_a dot r + R_("2xy") dot l = 0 ==> R_("2xy") = frac(F_r a + F_a r, l),
  sum F_y = 0 ==> R_("1xy") + R_("2xy") - F_r = 0 ==> R_("1xy") = F_r frac(l - a, l) - frac(F_a r, l)
) $

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    - *Piano $x z$ (sola forza tangenziale $F_t$):*
    Le forze $F_r$ e $F_a$ giacciono nel piano ortogonale $x y$ e non danno contributo in $x z$. Le equazioni di equilibrio forniscono:
    $ cases(
      gap: #0.8em,
      sum M_A = 0 ==> -F_t dot a + R_("2xz") dot l = 0 ==> R_("2xz") = F_t frac(a, l),
      sum F_z = 0 ==> R_("1xz") + R_("2xz") - F_t = 0 ==> R_("1xz") = F_t frac(l - a, l)
    ) $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-1---reazioni-vincolari/es12-xz.typ") /* figura es12-xz: Dimensioni target: 7.8 x 4.0 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)

*2) Composizione delle reazioni radiali e individuazione del cuscinetto più caricato.*
Componendo ortogonalmente le reazioni nei due piani $x y$ e $x z$ si ricavano i moduli delle reazioni radiali complessive sui due supporti:
$ |R_A| = sqrt(R_("1xy")^2 + R_("1xz")^2) = 672 "N" , quad |R_B| = sqrt(R_("2xy")^2 + R_("2xz")^2) = 2257 "N" , quad |R_("Ba")| = 1132 "N" . $
_(Nota: i valori numerici finali delle reazioni radiali corrispondono alle quote costruttive $a$, $l$ e al raggio primitivo $r$ riportati nel disegno esecutivo della dispensa.)_

Dal confronto emerge che il cuscinetto più sollecitato è il *supporto $B$ (Supporto 2)*, il quale sopporta sia la reazione radiale maggiore ($2257 "N"$ contro $672 "N"$ in $A$) sia l'intero carico assiale ($1132 "N"$).
