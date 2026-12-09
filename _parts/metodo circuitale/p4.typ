#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#domanda-esame(numero: 6)[Resistenza equivalente vista da una coppia di morsetti; partitori di tensione e di corrente.]
== Connessioni serie e parallelo e partitori

In _regime stazionario_ (grandezze costanti nel tempo), i condensatori equivalgono a circuiti aperti ($i = C dif v \/ dif t = 0$) e gli induttori a cortocircuiti ($v = L dif i \/ dif t = 0$), riducendo le reti passive a sole resistenze. Molti sottocircuiti si semplificano sostituendo gruppi di bipoli in serie o in parallelo con un unico *resistore equivalente* $R_"eq" = v_(A B) \/ i$ visto da una coppia di morsetti $A$–$B$. Le relazioni topologiche seguenti valgono per qualsiasi bipolo lineare.

=== Connessione in serie e partitore di tensione

Due o più bipoli sono in *serie* se percorsi dalla stessa corrente. Per due resistori $R_1$ e $R_2$ in serie tra i morsetti $A$ e $B$ (in convenzione degli utilizzatori), la LKC nel nodo intermedio impone $i = i_1 = i_2$; combinando la LKT lungo la maglia esterna con la legge di Ohm si ottiene, per due e in generale per $N$ resistori in serie:

$ v_(A B) = v_1 + v_2 = (R_1 + R_2) i quad ==> quad R_"eq" = v_(A B) / i = sum_(k=1)^N R_k $

Sostituendo la corrente comune $i = v_(A B) \/ R_"eq"$ in $v_k = R_k i$ si ottiene la regola del *partitore di tensione*, che ripartisce $v_(A B)$ in modo direttamente proporzionale alla resistenza di ciascun elemento. Per due e per $N$ resistori in serie:

$ v_1 = R_1 / (R_1 + R_2) v_(A B) quad quad v_2 = R_2 / (R_1 + R_2) v_(A B) $

$ v_k = R_k / (sum_(j=1)^N R_j) v_(A B) $

#block(breakable: false)[
  === Connessione in parallelo e partitore di corrente

  Due o più bipoli sono in *parallelo* se fanno capo alla stessa coppia di nodi, risultando sottoposti alla medesima tensione.

  #grid(
    columns: (1.15fr, 0.85fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      Consideriamo due resistori $R_1$ e $R_2$ in parallelo tra i morsetti $A$ e $B$. Per la LKT le tensioni coincidono, $v_(A B) = v_1 = v_2$, mentre la LKC al nodo superiore impone $i = i_1 + i_2$. Applicando la legge di Ohm a ciascun ramo si ricava la corrente totale in funzione di $v_(A B)$.
    ],
    [
      #fig-safe(include "../../figs/slide-c1-p4-01.typ") /* figura slide-c1-p4-01, pagina 8: Mostrare lo schema pulito dei due resistori $R_1$ e $R_2$ in parallelo tra i morsetti $A$  */
    ],
  )
]

Sostituendo $i_1 = v_(A B) \/ R_1$ e $i_2 = v_(A B) \/ R_2$ nella LKC si ricava la resistenza equivalente di due resistori in parallelo:

$ i = v_(A B) (1 / R_1 + 1 / R_2) quad ==> quad R_"eq" = v_(A B) / i = (R_1 R_2) / (R_1 + R_2) $

Per $N$ resistori in parallelo conviene usare le conduttanze $G_k = 1 \/ R_k$, che si sommano direttamente:

$ G_"eq" = 1 / R_"eq" = sum_(k=1)^N G_k quad ==> quad R_"eq" = (sum_(k=1)^N 1 / R_k)^(-1) $

Sostituendo $v_(A B) = R_"eq" i$ in $i_k = v_(A B) \/ R_k$ si ottiene la regola del *partitore di corrente*. Per due resistori ciascuna corrente è proporzionale alla resistenza dell'altro ramo; per $N$ resistori la corrente si ripartisce proporzionalmente alla conduttanza del singolo ramo:

$ i_1 = R_2 / (R_1 + R_2) i quad quad i_2 = R_1 / (R_1 + R_2) i $

$ i_k = G_k / G_"eq" i = R_"eq" / R_k i $

#nota[
  In una serie $R_"eq"$ è sempre maggiore del resistore più grande e la caduta maggiore cade sul resistore maggiore. In un parallelo $R_"eq"$ è sempre minore del resistore più piccolo e la corrente maggiore scorre nel ramo di resistenza minore.
]

=== Resistenza equivalente vista da una coppia di morsetti

Per calcolare $R_"eq"$ vista dai morsetti $A$–$B$, si individuano prima i nodi equipotenziali: due nodi uniti da un cortocircuito ($R = 0$) hanno lo stesso potenziale ($v_(A C) = 0 ==> A equiv C$) e formano un unico nodo topologico. Si riducono poi iterativamente serie e paralleli partendo dai rami più lontani da $A$–$B$ fino a ottenere un unico resistore $R_"eq" = v_(A B) \/ i$. Il valore di $R_"eq"$ non è una proprietà intrinseca della rete, ma dipende sempre dalla coppia di morsetti $A$–$B$ scelta.

#nota-attenzione(titolo: "Attenzione — Riconoscimento di serie e paralleli")[
  Due resistori sono in serie solo se al nodo comune non converge alcun altro ramo; sono in parallelo solo se condividono entrambi i nodi estremi. Nel partitore di corrente a due resistori al numeratore di $i_1$ compare $R_2$ (non $R_1$), mentre $i_k = (G_k \/ G_"eq") i$ vale per un numero qualsiasi di rami.
]

#block(breakable: false)[
  == Serie e parallelo di generatori

  Le leggi di Kirchhoff stabiliscono quali connessioni tra generatori ideali siano ammissibili e il generatore equivalente ai morsetti $A$–$B$:

  - *Generatori di tensione in serie*: sempre ammesso; per la LKT equivale a un generatore $E_"eq" = E_1 + E_2$ (polarità concordi) o $E_"eq" = E_1 - E_2$ (discordi);
  - *Generatori di tensione in parallelo*: ammesso solo se #ipotesi[impongono la stessa tensione con polarità concorde] ($E_1 = E_2$), altrimenti viola la LKT;
  - *Generatori di corrente in parallelo*: sempre ammesso; per la LKC equivale a un generatore $A_"eq" = A_1 + A_2$ (versi concordi) o $A_"eq" = A_1 - A_2$ (discordi);
  - *Generatori di corrente in serie*: ammesso solo se #ipotesi[impongono la stessa corrente con verso concorde] ($A_1 = A_2$), altrimenti viola la LKC.
]

#domanda-esame(numero: 7)[Trasformazione stella-triangolo di un carico equilibrato: relazione tra le resistenze (impedenze).]
== Trasformazione stella-triangolo

Le reti non riducibili con sole serie e paralleli (come i ponti) si semplificano estendendo l'equivalenza esterna a sottoreti a tre morsetti $A, B, C$, trasformando una *stella* ($Y$) in un *triangolo* ($Delta$) o viceversa senza alterare tensioni tra morsetti e correnti entranti nel resto del circuito.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nella connessione a stella tre resistori $R_A$, $R_B$ e $R_C$ convergono nel centro stella $O$; nella connessione a triangolo tre resistori $R_(A B)$, $R_(B C)$ e $R_(C A)$ collegano a due a due i morsetti esterni $A$, $B$ e $C$.
  ],
  [
    #fig-safe(include "../../figs/slide-c1-p4-02.typ") /* figura slide-c1-p4-02, pagina 16: Mostrare fianco a fianco lo schema pulito della stella a sinistra (morsetti $A$, $B$, $C$, */
  ],
)

=== Trasformazione da stella a triangolo

Imponendo l'uguaglianza delle resistenze viste tra ciascuna coppia di morsetti con il terzo aperto, ogni resistenza del triangolo è la somma dei prodotti a due a due della stella divisa per la resistenza di stella opposta:

$
  R_(A B) &= (R_A R_B + R_B R_C + R_C R_A) / R_C \
  R_(B C) &= (R_A R_B + R_B R_C + R_C R_A) / R_A \
  R_(C A) &= (R_A R_B + R_B R_C + R_C R_A) / R_B
$

=== Trasformazione da triangolo a stella

Viceversa, ciascuna resistenza della stella è il prodotto delle due resistenze del triangolo adiacenti al morsetto, diviso per la somma delle tre resistenze del triangolo:

$
  R_A &= (R_(A B) R_(C A)) / (R_(A B) + R_(B C) + R_(C A)) \
  R_B &= (R_(A B) R_(B C)) / (R_(A B) + R_(B C) + R_(C A)) \
  R_C &= (R_(B C) R_(C A)) / (R_(A B) + R_(B C) + R_(C A))
$

=== Caso di carico equilibrato

Per un #ipotesi[carico equilibrato] ($R_A = R_B = R_C = R_Y$ oppure $R_(A B) = R_(B C) = R_(C A) = R_Delta$), le formule si riducono a un semplice fattore $3$. Poiché la trasformazione discende solo da linearità e leggi di Kirchhoff, le stesse relazioni valgono in _regime sinusoidale_ per le impedenze complesse:

$ R_Delta = 3 R_Y quad <==> quad R_Y = R_Delta / 3 $

$ overline(Z)_Delta = 3 overline(Z)_Y quad <==> quad overline(Z)_Y = overline(Z)_Delta / 3 $

#nota-attenzione(titolo: "Attenzione — Fattore 3 nella trasformazione stella-triangolo")[
  Nel carico equilibrato il triangolo ha sempre resistenza (o impedenza) tripla rispetto alla stella ($R_Delta = 3 R_Y$, $overline(Z)_Delta = 3 overline(Z)_Y$). Verifica rapida: tra due morsetti della stella si vede $2 R_Y$, nel triangolo $R_Delta$ in parallelo a $2 R_Delta$, cioè $(2 \/ 3) R_Delta$; uguagliando $2 R_Y = (2 \/ 3) R_Delta$ segue $R_Delta = 3 R_Y$.
]

#esempio-esame[Resistenza equivalente, trasformazione $Delta$–$Y$ e partitori][
  Una rete a ponte tra i morsetti $A$ e $B$ è formata a sinistra dal triangolo $(A, C, D)$ con $R_1 = R_(A C) = 6 #u("Ω")$, $R_2 = R_(A D) = 6 #u("Ω")$ e $R_3 = R_(C D) = 6 #u("Ω")$, chiuso verso $B$ dai resistori $R_4 = 4 #u("Ω")$ (tra $C$ e $B$) e $R_5 = 10 #u("Ω")$ (tra $D$ e $B$). Alimentando la coppia $A$–$B$ con $V_(A B) = 18 #u("V")$, calcolare la resistenza equivalente $R_(A B)$, la corrente totale $I$, la tensione $V_(O B)$ al centro stella equivalente e le correnti $I_4$, $I_5$.

  #fig-safe(include "../../figs/fig-c1-ex-ponte.typ", max-h: 4.5cm)

  *Trasformazione $Delta arrow.r Y$ e resistenza equivalente.* Poiché nessuno dei resistori è in serie o in parallelo rispetto ad $A$–$B$, trasformiamo il triangolo equilibrato $(A, C, D)$ nella stella equivalente di centro $O$:

  $ R_A = R_C = R_D = R_Delta / 3 = 6 / 3 = 2 #u("Ω") $

  I due rami tra $O$ e $B$ risultano ora in serie ($R_C + R_4 = 2 + 4 = 6 #u("Ω")$ e $R_D + R_5 = 2 + 10 = 12 #u("Ω")$) e in parallelo tra loro:

  $ R_(O B) = ((R_C + R_4) (R_D + R_5)) / ((R_C + R_4) + (R_D + R_5)) = (6 dot 12) / (6 + 12) = 4 #u("Ω") $

  Sommando in serie $R_A$ si ottengono la resistenza equivalente vista da $A$–$B$ e la corrente totale assorbita:

  $ R_(A B) = R_A + R_(O B) = 2 + 4 = 6 #u("Ω"), wide I = V_(A B) / R_(A B) = 18 / 6 = 3 #u("A") $

  *Partitori di tensione e di corrente.* Applicando il partitore di tensione alla serie $R_A$–$R_(O B)$ e il partitore di corrente al parallelo tra $O$ e $B$:

  $ V_(O B) = R_(O B) / (R_A + R_(O B)) V_(A B) = 4 / (2 + 4) dot 18 = 12 #u("V") $

  $ I_4 = 12 / (6 + 12) dot 3 = 2 #u("A"), wide I_5 = 6 / (6 + 12) dot 3 = 1 #u("A") $

  _Osservazione:_ cambiando la coppia di morsetti (ad esempio calcolando $R_(C D)$), la topologia vista dall'esterno cambia e in generale $R_(C D) != R_(A B)$.
]
