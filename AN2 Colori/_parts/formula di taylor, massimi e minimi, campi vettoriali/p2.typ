#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Massimi, minimi e punti critici

=== Massimi e minimi in più variabili

Le definizioni di estremo si formulano per funzioni $f: D subset.eq RR^2 -> RR$, ma restano invariate in $RR^3$ e in $RR^n$ sostituendo il disco $B_r(P_0)$ con la rispettiva palla aperta.

*Definizioni (minimo globale e locale).* Sia $P_0 in D$. Il punto $P_0$ si dice di:
- *minimo globale* (o *assoluto*) per $f$ se $f(P) >= f(P_0)$ per ogni $P in D$;
- *minimo locale* (o *relativo*) per $f$ se esiste un intorno $B_r(P_0)$ tale che $f(P) >= f(P_0)$ per ogni $P in B_r(P_0) inter D$.

Le definizioni di *massimo globale* e *massimo locale* si ottengono invertendo le disuguaglianze ($f(P) <= f(P_0)$).

*Esempio 1 (minimo globale).* La funzione $f(x, y) = x^2 + y^2$ vale $f(0, 0) = 0$ nell'origine e soddisfa $f(x, y) > 0$ per ogni $(x, y) != (0, 0)$. Pertanto $(0, 0)$ è un punto di *minimo globale*.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Esempio 2 (minimo locale non globale).* Sia $f(x, y) = x^2 + y^2 - (x^2 + y^2)^2$. Essendo radiale, il suo grafico ruota attorno all'asse $z$ il profilo ristretto all'asse $y$, ossia $f(0, y) = y^2 - y^4$. Raccogliendo $x^2 + y^2$ si ottiene:

    $ f(x, y) = (x^2 + y^2)(1 - (x^2 + y^2)) $

    Per $0 < x^2 + y^2 < 1$ (cioè nel disco unitario $B_1(0, 0)$ esclusa l'origine) risulta $f(x, y) > 0 = f(0, 0)$: quindi $(0, 0)$ è *minimo locale*. Non è però globale, poiché sui punti con $x^2 + y^2 = 10$ vale $f(x, y) = 10 - 100 = -90 < 0$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c2-p2-03.typ") /* figura appunti_an2-c2-p2-03, pagina 2: Grafico 2D della restrizione z = f(0, y) = y^2 - y^4 nel piano (y, z): zeri in y = -1, y = */
  ],
)

=== Punti critici e teorema di Fermat

Per individuare i candidati estremi interni al dominio si annulla il gradiente, estendendo l'analisi delle derivate prime da una a più variabili.

*Definizione (punto critico).* Siano $D subset.eq RR^2$, $f: D -> RR$ di classe $C^1$ e $P_0$ un punto *interno* a $D$. Si dice che $P_0$ è un *punto critico* (o *stazionario*) per $f$ se si annulla il gradiente:

$ nabla f(P_0) = (0, 0), quad "cioè" quad (partial f) / (partial x)(P_0) = 0 = (partial f) / (partial y)(P_0) $

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Teorema (Fermat).* Siano $D subset.eq RR^2$, $f: D -> RR$ #ipotesi[di classe $C^1$] e #ipotesi[$P_0 = (x_0, y_0)$ interno a $D$]. Se $P_0$ è un punto di minimo o di massimo locale per $f$, allora $P_0$ è critico:

    $ nabla f(P_0) = (0, 0) $

    Geometricamente, il piano tangente al grafico di $f$ in $(P_0, f(P_0))$ è orizzontale. L'enunciato vale identicamente in $RR^n$ per ogni numero di variabili; l'ipotesi di punto interno garantisce l'esistenza di un intorno interamente contenuto in $D$ su cui calcolare gli incrementi delle derivate parziali.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c2-p2-04.typ") /* figura appunti_an2-c2-p2-04, pagina 3: Grafico 3D nello spazio (x, y, z) della superficie z = f(x, y) sopra il dominio D con mass */
  ],
)

#v(0.8em)

*Dimostrazione (caso $P_0$ minimo locale).* Poiché $P_0$ è minimo locale e interno a $D$, esiste un intorno $B_r(P_0) subset.eq D$ su cui $f(P) >= f(P_0)$. Restringendo $f$ a qualunque retta passante per $P_0$, i punti della retta vicini a $P_0$ appartengono a $B_r(P_0)$, quindi $P_0$ resta un minimo locale per la restrizione.

Consideriamo la retta orizzontale $y = y_0$ passante per $P_0$ e definiamo la funzione di una variabile $g(x) = f(x, y_0)$. Essa ha un minimo locale in $x_0$, dunque per il teorema di Fermat in una variabile vale $g'(x_0) = 0$. Per definizione di derivata parziale, $g'(x) = (partial f)/(partial x)(x, y_0)$, perciò:

$ 0 = g'(x_0) = (partial f) / (partial x)(x_0, y_0) $

Ripetendo il ragionamento lungo la retta verticale $x = x_0$ si ricava $(partial f)/(partial y)(x_0, y_0) = 0$, ossia $nabla f(P_0) = (0, 0)$. Il caso di massimo locale è analogo.

*Esempio (ricerca dei punti critici).* Per $f(x, y) = x^2 - 2x + 2y^2$, i punti critici soddisfano $nabla f(x, y) = (0, 0)$:

$ cases((partial f)/(partial x)(x, y) = 2x - 2 = 0, (partial f)/(partial y)(x, y) = 4y = 0) => cases(x = 1, y = 0) $

La funzione possiede un unico punto critico $P_0 = (1, 0)$. In generale, l'equazione $nabla f(x, y) = (0, 0)$ produce un *sistema di due equazioni in due incognite* tipicamente non lineare (può contenere esponenziali, logaritmi o potenze miste), la cui risoluzione algebrica rappresenta la parte più delicata degli esercizi.

=== Classificazione dei punti critici in due variabili

In una variabile la natura di un punto critico si determina studiando il segno di $f'$ o quello di $f''(x_0)$. In più variabili il primo metodo *non ha senso*: da un punto escono infinite direzioni e non esiste il concetto di funzione monotona crescente o decrescente. La classificazione dipende quindi interamente dalla «derivata seconda», cioè dalla *matrice Hessiana* $H f(P_0)$.

Da questo punto in avanti i risultati si riferiscono specificamente a funzioni di *due variabili*.

*Teorema (classificazione dei punti critici).* Siano $D subset.eq RR^2$, $f: D -> RR$ #ipotesi[di classe $C^2$] e $P_0$ un #ipotesi[punto critico interno] per $f$ ($nabla f(P_0) = (0, 0)$):
1. se $det H f(P_0) > 0$, allora $P_0$ è un estremo locale; in particolare:
  - se $(partial^2 f)/(partial x^2)(P_0) > 0$, $P_0$ è un *minimo locale*;
  - se $(partial^2 f)/(partial x^2)(P_0) < 0$, $P_0$ è un *massimo locale*;
2. se $det H f(P_0) < 0$, $P_0$ non è né massimo né minimo, ed è detto *punto di sella*;
3. se $det H f(P_0) = 0$, il criterio è *inconcludente*: nulla si può stabilire dal solo Hessiano.

==== Caso inconcludente ($det H f(P_0) = 0$)

Quando il determinante dell'Hessiana si annulla possono verificarsi tutte le eventualità, come mostrano tre funzioni che condividono $P_0 = (0, 0)$ come unico punto critico e $H f(0, 0) = mat(0, 0; 0, 0)$ con $det H f(0, 0) = 0$:
- *Minimo globale:* $f(x, y) = x^4 + y^4$ ha $nabla f(x, y) = (4x^3, 4y^3)$ e $H f(x, y) = mat(12x^2, 0; 0, 12y^2)$; nell'origine vale $0$ ed è positiva altrove.
- *Massimo globale:* $f(x, y) = -x^4 - y^4$ ha $f(0, 0) = 0$ ed è negativa fuori dall'origine.
- *Né massimo né minimo:* $f(x, y) = x^4 - y^4$ vale $f(0, 0) = 0$, ma lungo l'asse $x$ assume valori strettamente positivi ($f(x, 0) = x^4 > 0$) e lungo l'asse $y$ assume valori strettamente negativi ($f(0, y) = -y^4 < 0$). Ogni intorno dell'origine contiene punti con valori sia maggiori sia minori di $f(0, 0)$.

==== Punti di sella e curve di livello

*Definizione (punto di sella).* Un punto critico $P_0$ si dice *punto di sella* se in ogni intorno di $P_0$ esistono sia punti $P$ con $f(P) > f(P_0)$ sia punti $P$ con $f(P) < f(P_0)$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Significato geometrico.* Il fenomeno è tipico delle dimensioni $n >= 2$ (non esiste in una variabile). In un punto di sella il piano tangente è orizzontale, ma la superficie sale lungo certe direzioni e scende lungo altre, esattamente come un passo di montagna (o la forma di una patatina *Pringles*).
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c2-p2-08.typ") /* figura appunti_an2-c2-p2-08, pagina 8: Superficie 3D z = f(x, y) a sella nello spazio (x, y, z) con punto critico P_0: piano tang */
  ],
)

*Esempio ($f(x, y) = x y$).* Il gradiente $nabla f(x, y) = (y, x)$ si annulla solo in $(0, 0)$, dove $f(0, 0) = 0$. La matrice Hessiana costante è:

$ H f(x, y) = mat(0, 1; 1, 0) => det H f(0, 0) = -1 < 0 $

L'origine è un *punto di sella*: la funzione è positiva nel primo e nel terzo quadrante e negativa nel secondo e nel quarto, prendendo entrambi i segni in ogni intorno di $(0, 0)$.

#v(0.8em)

*Curve di livello vicino ai punti critici.* L'andamento delle linee di livello distingue nettamente gli estremi locali dai punti di sella:
- vicino a un *massimo* o a un *minimo locale*, le curve di livello sono *curve chiuse concentriche* attorno al punto critico (quote decrescenti verso l'esterno per un massimo, crescenti per un minimo);
- vicino a un *punto di sella*, due curve di livello $f(P_0)$ si incrociano nel punto critico dividendo il piano in quattro settori alternati con quote maggiori (verde) e minori (bordeaux) rispetto a $f(P_0)$.

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 0.8em,
  align: (center + bottom, center + bottom, center + bottom),
  [ #fig-safe(include "../../figs/appunti_an2-c2-p2-10.typ", max-h: 3.6cm, caption: [Massimo locale.]) ],
  [ #fig-safe(include "../../figs/appunti_an2-c2-p2-11.typ", max-h: 3.6cm, caption: [Minimo locale.]) ],
  [ #fig-safe(include "../../figs/appunti_an2-c2-p2-12.typ", max-h: 3.6cm, caption: [Punto di sella.]) ],
)

==== Esempio svolto: ricerca e classificazione

Si trovino e si classifichino i punti critici di:

$ f(x, y) = 1/3 x^3 + 1/3 y^3 - 3/2 x^2 - y^2 + 2x - 3y $

*1. Ricerca dei punti critici.* Imponiamo $nabla f(x, y) = (0, 0)$:

$ cases((partial f)/(partial x) = x^2 - 3x + 2 = 0, (partial f)/(partial y) = y^2 - 2y - 3 = 0) $

Il sistema è *disaccoppiato* (ogni equazione dipende da una sola variabile):

$ x = (3 plus.minus sqrt(9 - 8)) / 2 => x_1 = 1, quad x_2 = 2 $

$ y = (2 plus.minus sqrt(4 + 12)) / 2 => y_1 = -1, quad y_2 = 3 $

Combinando ogni soluzione di $x$ con ciascuna soluzione di $y$ si ottengono $4$ punti critici:

$ P_1 = (1, 3), quad P_2 = (1, -1), quad P_3 = (2, 3), quad P_4 = (2, -1) $

*2. Matrice Hessiana e determinante.* Derivando ancora il gradiente si ricava l'Hessiana generica e il relativo determinante:

$ H f(x, y) = mat(2x - 3, 0; 0, 2y - 2) => det H f(x, y) = (2x - 3)(2y - 2) $

*3. Classificazione dei singoli punti:*
- in $P_1 = (1, 3)$: $det H f(1, 3) = (2 - 3)(6 - 2) = -4 < 0 => P_1$ è un *punto di sella*;
- in $P_2 = (1, -1)$: $det H f(1, -1) = (2 - 3)(-2 - 2) = 4 > 0$ e $(partial^2 f)/(partial x^2)(1, -1) = 2 - 3 = -1 < 0 => P_2$ è un *massimo locale*;
- in $P_3 = (2, 3)$: $det H f(2, 3) = (4 - 3)(6 - 2) = 4 > 0$ e $(partial^2 f)/(partial x^2)(2, 3) = 4 - 3 = 1 > 0 => P_3$ è un *minimo locale*;
- in $P_4 = (2, -1)$: $det H f(2, -1) = (4 - 3)(-2 - 2) = -4 < 0 => P_4$ è un *punto di sella*.
