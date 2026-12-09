#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Metodi di soluzione e transitori

== Metodo algebrico e bilancio delle equazioni

Risolvere un circuito elettrico significa determinare tutte le *variabili di rete*, cioè la tensione e la corrente su ciascuno dei suoi lati. Per una rete con $l$ lati e $n$ nodi, le incognite complessive sono una tensione e una corrente per ogni lato, ovvero $2 l$ incognite.

Il *metodo algebrico* fornisce un sistema di $2 l$ equazioni linearmente indipendenti, valido per qualsiasi rete, combinando relazioni di natura *fisica* e *topologica*:
- $l$ *equazioni costitutive* (fisiche), una per lato, che legano tensione e corrente del singolo elemento o lato composto e riducono le incognite libere da $2 l$ a $l$;
- $n - 1$ *leggi di Kirchhoff alle correnti (LKC)* (topologiche), scritte su $n - 1$ nodi distinti;
- $l - n + 1$ *leggi di Kirchhoff alle tensioni (LKT)* (topologiche), scritte su altrettante maglie indipendenti.

Il bilancio complessivo delle equazioni pareggia quindi esattamente il numero di incognite:
$
  underbrace(l, "costitutive") + underbrace(n - 1, "LKC") + underbrace(l - n + 1, "LKT") = 2 l
$

Le equazioni costitutive possono essere scritte sia per singoli bipoli sia per *lati composti* che raggruppano più elementi tra due nodi. Adottando sul lato la *convenzione dei generatori* (corrente $I_k$ uscente dal morsetto positivo di $V_k$), ricorrono spesso due casi:
- *generatore ideale di tensione $E_k$ in serie a $R_k$:* $V_k = E_k - R_k I_k$ (con il polo positivo di $E_k$ verso quello di $V_k$);
- *generatore ideale di corrente $A_k$ in parallelo a $R_k$:* $V_k = R_k A_k - R_k I_k$ (con $A_k$ concorde a $I_k$).

#figrid(
  [
    *Esempio applicativo.* Consideriamo la rete resistiva in figura, formata da $n = 2$ nodi ($A$ e $B$) e $l = 3$ lati. Le $2 l = 6$ incognite ($V_1, V_2, V_3, I_1, I_2, I_3$) sono determinate da $3$ equazioni costitutive, $n - 1 = 1$ LKC al nodo $A$ e $l - n + 1 = 2$ LKT sulle maglie $1$ e $2$. Si osservi che i rami attivi $1$ e $2$ sono orientati con la convenzione dei generatori, mentre il ramo passivo $3$ con quella degli utilizzatori.
  ],
  [
    #include "../../figs/metodi-di-soluzione-e-transitori/slide-c2-p1-01.typ"
  ],
)

Impostando le relazioni costitutive e topologiche della rete si ottiene il sistema di $6$ equazioni:

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  [
    _Equazioni costitutive_ ($l = 3$):
    $
      V_1 &= E_1 - R_1 I_1 \
      V_2 &= E_2 - R_2 I_2 \
      V_3 &= R_3 I_3
    $
  ],
  [
    _Equazioni topologiche_ ($1$ LKC, $2$ LKT):
    $
      I_1 + I_2 - I_3 &= 0 quad && "(nodo " A ")" \
      V_1 - V_3 &= 0 quad && "(maglia 1)" \
      V_2 - V_3 &= 0 quad && "(maglia 2)"
    $
  ],
)

Sostituendo le equazioni costitutive nelle due LKT ($V_1 = V_3$ e $V_2 = V_3$) si eliminano le tensioni e si esprimono $I_1$ e $I_2$ in funzione di $I_3$:
$
  I_1 = (E_1 - R_3 I_3) / R_1,
  quad
  I_2 = (E_2 - R_3 I_3) / R_2
$
#lead[Inserendo queste espressioni nella LKC ($I_1 + I_2 = I_3$) e risolvendo rispetto a $I_3$, si ricava la corrente nel ramo centrale:]
$
  I_3 = (R_2 E_1 + R_1 E_2) / (R_1 R_2 + R_2 R_3 + R_3 R_1)
$
Nota $I_3$, si ricavano immediatamente $I_1$, $I_2$ e, tramite le equazioni costitutive, tutte le tensioni di lato.

#nota[
  Il metodo algebrico è del tutto generale e costituisce la base degli algoritmi di soluzione numerica al calcolatore. Per via analitica, tuttavia, risolvere un sistema di $2 l$ equazioni diventa rapidamente oneroso appena $l$ supera poche unità: per questo si ricorre ai _teoremi di rete_, che sfruttano la linearità del circuito per semplificare il calcolo.
]

== Linearità delle reti

Un bipolo o una rete sono *lineari* quando soddisfano contemporaneamente due proprietà fondamentali: l'*omogeneità*, secondo cui moltiplicando l'ingresso per una costante $k$ anche l'uscita risulta moltiplicata per $k$, e l'*additività*, secondo cui la risposta alla somma di più ingressi è uguale alla somma delle risposte ottenute applicando ciascun ingresso separatamente. Per un resistore di resistenza $R$, ad esempio, l'omogeneità implica $R (k i) = k v$ e l'additività garantisce che a $i = i_1 + i_2$ corrisponda $v = R (i_1 + i_2) = R i_1 + R i_2 = v^((i_1)) + v^((i_2))$. Le stesse proprietà valgono per condensatori e induttori con #ipotesi[parametri $R$, $C$ ed $L$ costanti e tempo-invarianti] (per un condensatore la linearità della derivata assicura che $i (t) = C dif v (t) \/ dif t$ sia omogenea e additiva), nonché per i generatori ideali. Una rete composta esclusivamente da tali elementi è un *circuito lineare*, la cui risposta complessiva è lineare e consente l'impiego sistematico dei metodi semplificati di soluzione.
