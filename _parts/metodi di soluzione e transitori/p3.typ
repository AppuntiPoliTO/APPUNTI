#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#domanda-esame(numero: 11)[Reti dinamiche del primo ordine: variabile di stato, grandezze continue e discontinue, comportamento di condensatore e induttore a regime.]
== Reti dinamiche del primo ordine e variabili di stato

Le reti resistive hanno comportamento _adinamico_: le equazioni costitutive sono algebriche ($v = R i$) e la risposta a ogni istante dipende solo dagli ingressi allo stesso istante. La presenza di condensatori o induttori introduce invece termini derivativi nelle equazioni costitutive:

$ i_C (t) = C (dif v_C) / (dif t), wide v_L (t) = L (dif i_L) / (dif t) $

La risposta diventa quindi _dinamica_ e il passaggio tra due stati stazionari avviene attraverso un *transitorio*. Le variazioni brusche di topologia o alimentazione si modellano tramite il *tasto* (interruttore ideale), che commuta istantaneamente tra circuito aperto e cortocircuito a $t = 0$, dividendo l'analisi in due circuiti distinti per $t < 0$ e $t > 0$ (si distinguono gli istanti $t = 0^-$ e $t = 0^+$, mentre $t = 0$ non è definito).

Le grandezze legate all'energia immagazzinata nei bipoli dinamici — la tensione $v_C$ sul condensatore ($W_C = 1 / 2 C v_C^2$) e la corrente $i_L$ nell'induttore ($W_L = 1 / 2 L i_L^2$) — sono le *variabili di stato*. Poiché con potenze finite l'energia non può variare istantaneamente, le variabili di stato sono *continue* attraverso la commutazione:

$ v_C (0^+) = v_C (0^-), wide i_L (0^+) = i_L (0^-) $

Una rete lineare con un solo elemento dinamico (o più elementi riducibili a un unico $C_"eq"$ o $L_"eq"$) è una *rete dinamica del primo ordine*. Tutte le altre grandezze di rete ($i_C$, $v_L$, tensioni e correnti sui resistori o sull'interruttore) *possono essere discontinue* in $t = 0$. In particolare, in $t = 0^+$ un condensatore scarico ($v_C (0^+) = 0$) si comporta come un cortocircuito e un induttore scarico ($i_L (0^+) = 0$) come un circuito aperto.

#nota-attenzione(titolo: "Attenzione — Continuità solo sulle variabili di stato")[
  La continuità in $t = 0$ vale esclusivamente per $v_C$ e $i_L$: non va mai imposta a $i_C$, $v_L$ o alle grandezze sui resistori, che possono presentare salti alla commutazione.
]

In *regime stazionario* in corrente continua ($t = 0^-$ a regime oppure $t arrow.r +infinity$) tutte le grandezze sono costanti, quindi $dif v_C \/ dif t = 0$ e $dif i_L \/ dif t = 0$:
- il *condensatore* ha $i_C = 0$ ed equivale a un *circuito aperto*;
- l'*induttore* ha $v_L = 0$ ed equivale a un *cortocircuito*.

#domanda-esame(numero: 12)[Soluzione $x (t) = (x (0^+) - x_infinity) e^(-t \/ tau) + x_infinity$: per quali grandezze vale e come si calcola la costante di tempo.]
== ODE, soluzione generale e costante di tempo

Per una #ipotesi[rete lineare tempo-invariante del primo ordine con generatori costanti per $t > 0$], leggi di Kirchhoff ed equazioni costitutive conducono a un'equazione differenziale ordinaria (ODE) lineare del primo ordine a coefficienti costanti nella variabile di stato $x (t)$:

$
  cases(
    tau (dif x) / (dif t) + x = x_infinity,
    x (0^+) = x_0
  )
$

La soluzione somma la *soluzione omogenea* (risposta naturale $x_"om" (t) = K e^(-t \/ tau)$) e la *soluzione particolare* (risposta forzata $x_p = x_infinity$, valore di regime). Imponendo $x (0^+) = x_0$ si trova $K = x_0 - x_infinity$, da cui l'integrale complessivo:

$ x (t) = (x (0^+) - x_infinity) e^(-t \/ tau) + x_infinity = x_0 e^(-t \/ tau) + x_infinity (1 - e^(-t \/ tau)) $

Per linearità delle leggi di Kirchhoff e dei resistori, questa espressione vale con la *stessa forma e la stessa costante di tempo $tau$* non solo per la variabile di stato, ma per *qualsiasi tensione o corrente della rete* per $t > 0$; per le grandezze non di stato occorre però calcolare $x (0^+)$ sulla rete in $t = 0^+$ (non coincide in generale con $x (0^-)$). La formula non vale invece direttamente per le potenze, che sono quadratiche nelle tensioni e correnti.

La durata del transitorio dipende da $tau$: partendo da $x_0 = 0$, la risposta raggiunge il $98%$ di $x_infinity$ a $t = tau ln 50 approx 4 tau$ e supera il $99%$ a $t = 5 tau$, per cui il regime si considera raggiunto in $4 tau div 5 tau$.

#fig-safe(include "../../figs/slide-c2-p3-01.typ") /* figura slide-c2-p3-01, pagina 6: Grafico della risposta esponenziale del primo ordine nel piano $(t, x)$: curva crescente d */

Per calcolare la *costante di tempo* $tau$, si applica Thevenin ai morsetti dell'elemento dinamico nella #ipotesi[rete passivata nella configurazione per $t > 0$], determinando la resistenza equivalente $R_"eq"$ vista da $C$ o da $L$:

$ tau = R_"eq" C quad ("circuito " R C), wide tau = L / R_"eq" quad ("circuito " R L) $

#nota-metodo(titolo: "Procedura — Transitorio del primo ordine")[
  + Risolvere la rete a regime per $t = 0^-$ ($C$ aperto, $L$ in cortocircuito) per trovare $v_C (0^-)$ o $i_L (0^-)$.
  + Imporre la continuità in $t = 0^+$: $v_C (0^+) = v_C (0^-)$ oppure $i_L (0^+) = i_L (0^-)$.
  + Risolvere la rete a regime per $t arrow.r +infinity$ nella configurazione $t > 0$ per trovare $x_infinity$.
  + Passivare i generatori nella configurazione $t > 0$, calcolare $R_"eq"$ ai morsetti di $C$ o $L$ e ricavare $tau = R_"eq" C$ oppure $tau = L \/ R_"eq"$.
  + Scrivere $x (t) = (x (0^+) - x_infinity) e^(-t \/ tau) + x_infinity$ e ricavare le altre grandezze tramite LKC, LKT ed equazioni costitutive.
]

== Circuiti $R C$, $R L$ ed evoluzione libera

Applichiamo il modello del primo ordine alla carica di $C$ e di $L$, all'evoluzione libera e al bilancio energetico.

=== Carica di un condensatore (circuito $R C$)

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Consideriamo $R$ e $C$ in parallelo alimentati da un generatore di corrente costante $A$ tramite un tasto $S$ inizialmente chiuso che si apre a $t = 0$. Per $t < 0$ il tasto $S$ chiuso cortocircuita $A$, $R$ e $C$, per cui tutta la corrente scorre nel cortocircuito e $v (t) = 0$. Per continuità della variabile di stato risulta $v (0^+) = v (0^-) = 0$.
  ],
  [
    #fig-safe(include "../../figs/slide-c2-p3-02.typ") /* figura slide-c2-p3-02, pagina 8: Circuito R C parallelo con tasto: quattro rami verticali in parallelo, da sinistra a destr */
  ],
)

Per $t > 0$ il tasto è aperto; dalla LKC ($A = i_R + i_C$) con $i_R = v \/ R$ e $i_C = C dif v \/ dif t$ si ottiene:

$ C (dif v) / (dif t) + v / R = A ==> R C (dif v) / (dif t) + v = R A $

Con $tau = R C$, $v_infinity = R A$ e $v (0^+) = 0$, la tensione sul condensatore e le correnti nei due rami valgono:

$ v (t) = R A (1 - e^(-t \/ tau)), wide i_C (t) = A e^(-t \/ tau), wide i_R (t) = A (1 - e^(-t \/ tau)) $

Mentre $v (t)$ è continua, $i_C (t)$ salta da $0$ in $0^-$ ad $A$ in $0^+$ (il condensatore scarico si comporta da cortocircuito) per poi decadere a zero.

=== Carica di un induttore (circuito $R L$)

In forma duale, un generatore ideale di tensione $E$ è collegato in serie a un tasto $S$, un resistore $R$ e un induttore $L$; il tasto si chiude a $t = 0$. Per $t < 0$ il circuito è aperto, quindi $i (0^+) = i (0^-) = 0$. Per $t > 0$ la LKT fornisce:

$ E - R i - L (dif i) / (dif t) = 0 ==> L / R (dif i) / (dif t) + i = E / R $

Con $tau = L \/ R$, $i_infinity = E \/ R$ e $i (0^+) = 0$, la corrente nella maglia e la tensione sull'induttore risultano:

$ i (t) = E / R (1 - e^(-t \/ tau)), wide v_L (t) = L (dif i) / (dif t) = E e^(-t \/ tau) $

La tensione $v_L (t)$ salta da $0$ in $0^-$ a $E$ in $0^+$ (induttore scarico equivalente a circuito aperto) e si annulla a regime.

=== Evoluzione libera e rendimento di carica

In assenza di generatori ($x_infinity = 0$), l'*evoluzione libera* è sostenuta dalla sola energia iniziale. Chiudendo a $t = 0$ un condensatore $C$ carico a $v (0^+) = V_0$ (energia $W_0 = 1 / 2 C V_0^2$) su un resistore $R$, la LKT $R C dif v \/ dif t + v = 0$ fornisce $v (t) = V_0 e^(-t \/ (R C))$ e, in convenzione degli utilizzatori sul condensatore, $i (t) = - (V_0 \/ R) e^(-t \/ (R C))$. L'energia dissipata su $R$ per $t > 0$ eguaglia esattamente quella iniziale:

$ W_d = integral_0^(+infinity) R i^2 (t) dif t = integral_0^(+infinity) V_0^2 / R e^(-2 t \/ (R C)) dif t = 1 / 2 C V_0^2 = W_0 $

Nel circuito $R C$ serie alimentato da $E$ (con $v_C (0^+) = 0$), si ha $v_C (t) = E (1 - e^(-t \/ (R C)))$ e $i_C (t) = (E \/ R) e^(-t \/ (R C))$. Il generatore eroga $W_"gen" = integral_0^(+infinity) E i_C (t) dif t = C E^2$, mentre il condensatore accumula $W_C = 1 / 2 C E^2$ (l'altra metà si dissipa su $R$); il *rendimento di carica* è quindi $eta = W_C \/ W_"gen" = 1 / 2 = 50%$, indipendente da $R$ e $C$.

#esempio-esame[Transitorio di una rete $R C$ con due condensatori][
  Applichiamo la procedura del primo ordine a una rete $R C$ che all'apertura dell'interruttore si separa in due maglie indipendenti.

  #grid(
    columns: (1.1fr, 0.9fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      Nel circuito in figura sono assegnati $E = 12 #u("V")$, $R_1 = R_2 = 270 #u("kΩ")$ e $C_1 = C_2 = 330 #u("nF")$. L'interruttore si apre a $t = 0 #u("s")$ da condizioni stazionarie. Calcolare: l'energia totale $W_C$ nei due condensatori prima dell'apertura; la potenza $p_1 (t)$ dissipata da $R_1$ e la tensione $v_S (t)$ sull'interruttore durante il transitorio.
    ],
    [
      #fig-safe(include "../../figs/slide-c2-p3-04.typ") /* figura slide-c2-p3-04, pagina 1: Circuito dell'esercizio d'esame da pagina 1 degli appunti: due conduttori orizzontali con  */
    ],
  )

  *Energia immagazzinata a $t = 0^-$.* A regime con interruttore chiuso $C_1$ e $C_2$ sono circuiti aperti in parallelo a $R_2$. Per partitore resistivo si ha $v_1 (0^-) = v_2 (0^-) = E R_2 \/ (R_1 + R_2) = E \/ 2 = 6 #u("V")$, da cui l'energia totale ($C_"eq" = C_1 + C_2 = 660 #u("nF")$):

  $ W_C = 1 / 2 C_1 v_1 (0^-)^2 + 1 / 2 C_2 v_2 (0^-)^2 = 1 / 2 (C_1 + C_2) (E / 2)^2 = 11.88 #u("μJ") $

  *Potenza dissipata da $R_1$ per $t > 0$.* Aprendo l'interruttore si formano due sottocircuiti indipendenti — la carica $E$–$R_1$–$C_1$ e la scarica $C_2$–$R_2$ — con la medesima costante di tempo:

  $ tau = R_1 C_1 = R_2 C_2 = 270 dot 10^3 dot 330 dot 10^(-9) = 89.1 #u("ms") $

  Per continuità vale $v_1 (0^+) = v_2 (0^+) = E \/ 2 = 6 #u("V")$, mentre a regime si ha $v_(1,infinity) = E = 12 #u("V")$ e $v_(2,infinity) = 0$, quindi:

  $
    v_1 (t) &= (E / 2 - E) e^(-t \/ tau) + E = E - E / 2 e^(-t \/ tau) \
    v_2 (t) &= E / 2 e^(-t \/ tau)
  $

  Dalla LKT sulla maglia sinistra ($E - R_1 i_1 (t) - v_1 (t) = 0$) si ricava $i_1 (t) = (E \/ (2 R_1)) e^(-t \/ tau)$, e quindi la potenza dissipata da $R_1$:

  $ p_1 (t) = R_1 i_1^2 (t) = E^2 / (4 R_1) e^(-2 t \/ tau) = 133.33 e^(-2 t \/ tau) #u("μW") $

  *Tensione sull'interruttore per $t > 0$.* Dalla LKT sulla maglia $C_1$–interruttore–$C_2$ ($v_S (t) - v_1 (t) + v_2 (t) = 0$) si ottiene infine:

  $ v_S (t) = v_1 (t) - v_2 (t) = E - E / 2 e^(-t \/ tau) - E / 2 e^(-t \/ tau) = 12 (1 - e^(-t \/ tau)) #u("V") $
]

#domanda-esame(numero: 13)[Generatore reale di tensione: caratteristica esterna, punto di lavoro e condizione di massimo trasferimento di potenza.]
== Generatore reale di tensione e adattamento del carico

Un *generatore reale di tensione* è formato da un generatore ideale $E$ in serie a una resistenza interna $R$. In convenzione dei generatori ai morsetti $A$ e $B$, la LKT fornisce la *caratteristica esterna* $V = E - R I$, una retta nel piano $(I, V)$ tra il funzionamento a *circuito aperto* ($I = 0$, $V = E$) e quello in *cortocircuito* ($V = 0$, $I = I_"cc" = E \/ R$).

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Collegando un carico resistivo $R_u$ ($V = R_u I$), il *punto di lavoro* è l'intersezione tra le due caratteristiche:

    $ I = E / (R + R_u), wide V = E R_u / (R + R_u) $
  ],
  [
    #fig-safe(include "../../figs/slide-c2-p3-03.typ") /* figura slide-c2-p3-03, pagina 31: Piano cartesiano $(I, V)$ con caratteristica esterna del generatore reale di tensione $V = */
  ],
)

La potenza assorbita dal carico vale $P_u (R_u) = R_u I^2 = R_u (E \/ (R + R_u))^2$ e si annulla sia per $R_u = 0$ sia per $R_u arrow.r +infinity$. Imponendo $(dif P_u) / (dif R_u) = 0$ si ottiene la *condizione di massimo trasferimento di potenza* (_adattamento del carico_):

$ (dif P_u) / (dif R_u) = E^2 (R^2 - R_u^2) / (R + R_u)^4 = 0 ==> R_u = R $

Il trasferimento massimo di potenza si ha dunque per $R_u = R$ e vale $P_(u,"max") = E^2 \/ (4 R)$. In condizione di adattamento del carico metà della potenza erogata dal generatore ideale si dissipa sulla resistenza interna $R$, pertanto il rendimento vale $eta = P_u \/ P_"gen" = R_u \/ (R + R_u) = 50%$. Per una rete lineare generica rappresentata dal suo equivalente di Thevenin ($E_"th"$ in serie a $R_"th"$), l'adattamento si ottiene per $R_u = R_"th"$ e fornisce $P_(u,"max") = E_"th"^2 \/ (4 R_"th")$.
