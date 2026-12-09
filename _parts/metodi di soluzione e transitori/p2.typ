#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#domanda-esame(numero: 8)[Sovrapposizione degli effetti: come si passivano i generatori e perché non si sovrappongono le potenze.]
== Teorema di sovrapposizione degli effetti

Il *teorema di sovrapposizione degli effetti* traduce in forma circuitale la proprietà di linearità di una rete. Per una #ipotesi[rete lineare contenente $N_g$ generatori indipendenti], ogni tensione e ogni corrente di lato è uguale alla somma algebrica di $N_g$ contributi parziali, ciascuno calcolato risolvendo la rete in cui agisce un solo generatore alla volta mentre tutti gli altri sono _passivati_.

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    *Passivare* un generatore significa annullarne l'effetto sulla rete imponendo un valore nullo alla sola grandezza da esso fissata, come illustrato in figura:
    - un generatore ideale di tensione $e (t)$ viene portato a $e (t) = 0$, quindi sostituito da un *cortocircuito* (tensione nulla tra i morsetti, corrente libera);
    - un generatore ideale di corrente $a (t)$ viene portato a $a (t) = 0$, quindi sostituito da un *circuito aperto* (corrente nulla nel ramo, tensione libera).
  ],
  [
    #fig-safe(include "../../figs/slide-c2-p2-01.typ") /* figura slide-c2-p2-01, pagina 3: Schema di passivazione delle sorgenti ideali su due righe: in alto generatore ideale di te */
  ],
)

Consideriamo la rete a due maglie introdotta nella sezione precedente, alimentata dai generatori $E_1$ ed $E_2$ con resistori $R_1$, $R_2$ nei rami laterali ed $R_3$ nel ramo centrale. Per determinare la tensione $V_3$ ai capi di $R_3$ e la corrente $I_3 = V_3 \/ R_3$, esprimiamo la risposta complessiva come somma dei due contributi $V_3 = V_3^((E_1)) + V_3^((E_2))$ e $I_3 = I'_3 + I''_3$, mantenendo in ciascun sottocircuito gli stessi versi di riferimento della rete originale.

Passivando $E_2$ (cortocircuito), $R_2$ ed $R_3$ risultano in parallelo con resistenza $R_(p 1) = R_2 R_3 \/ (R_2 + R_3)$ in serie a $R_1$; per il partitore di tensione:

$ V_3^((E_1)) = E_1 R_(p 1) / (R_1 + R_(p 1)) ==> I'_3 = V_3^((E_1)) / R_3 = (E_1 R_2) / (R_1 R_2 + R_1 R_3 + R_2 R_3) $

Simmetricamente, passivando $E_1$ (cortocircuito) e lasciando attivo $E_2$, si ha $R_(p 2) = R_1 R_3 \/ (R_1 + R_3)$ in serie a $R_2$:

$ V_3^((E_2)) = E_2 R_(p 2) / (R_2 + R_(p 2)) ==> I''_3 = V_3^((E_2)) / R_3 = (E_2 R_1) / (R_1 R_2 + R_1 R_3 + R_2 R_3) $

Sommando i due contributi si ritrova la soluzione esatta:

$ I_3 = I'_3 + I''_3 = (E_1 R_2 + E_2 R_1) / (R_1 R_2 + R_1 R_3 + R_2 R_3) $

Ogni sottocircuito ha un'unica sorgente attiva e si risolve con riduzioni serie-parallelo e partitori; per contro, occorre risolvere tanti sottocircuiti quanti sono i generatori.

=== Sovrapposizione e potenza

La potenza elettrica è una grandezza *quadratica* nelle variabili di rete ($P = V I = R I^2 = V^2 \/ R$) e quindi _non lineare_. Di conseguenza il teorema di sovrapposizione non può essere applicato direttamente alle potenze. Sul resistore $R_3$, dove la corrente totale è $I_3 = I'_3 + I''_3$, la potenza effettivamente assorbita vale:

$ P_(R 3) = R_3 I_3^2 = R_3 (I'_3 + I''_3)^2 = R_3 (I'_3)^2 + R_3 (I''_3)^2 + 2 R_3 I'_3 I''_3 $

Il termine misto $2 R_3 I'_3 I''_3$, in generale diverso da zero, rende $P_(R 3) != P'_(R 3) + P''_(R 3)$.

#nota-attenzione(titolo: "Attenzione — La potenza non si sovrappone")[
  Per calcolare la potenza assorbita o erogata da un bipolo mediante sovrapposizione degli effetti, si sommano prima i contributi parziali di tensione e corrente fino a ottenere le grandezze totali $V$ e $I$, e solo alla fine si calcola $P = V I$ (oppure $R I^2$). Sommare le potenze calcolate nei singoli sottocircuiti trascura il doppio prodotto ed è sempre errato.
]

#esempio-esame[Sovrapposizione degli effetti in una rete resistiva][
  #grid(
    columns: (1.1fr, 0.9fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      Nel circuito in figura sono assegnati $E_1 = 15 #u("V")$, $A_1 = 2 #u("A")$, $A_2 = 5 #u("A")$, $R_1 = 45 #u("Ω")$, $R_2 = 15 #u("Ω")$, $R_3 = 18 #u("Ω")$ e $R_4 = 12 #u("Ω")$. Calcolare la corrente $I_2$ mediante sovrapposizione degli effetti, la tensione $V_1$ ai capi di $R_1$ e la potenza erogata dal generatore $A_1$.
    ],
    [
      #fig-safe(include "../../figs/slide-c2-p2-04.typ") /* figura slide-c2-p2-04, pagina 1: Circuito dell'esercizio d'esame da pagina 1 degli appunti: due conduttori orizzontali con  */
    ],
  )

  *Calcolo di $I_2$ per sovrapposizione.* Scriviamo $I_2 = I'_2 + I''_2 + I'''_2$ attivando un generatore alla volta:
  - _contributo di $A_1$_ ($E_1$ cortocircuito, $A_2$ circuito aperto): il cortocircuito al posto di $E_1$ chiude a massa il nodo centrale, cortocircuitando $R_3$ ed $R_4$ e ponendo $R_1$ ed $R_2$ in parallelo rispetto ad $A_1$; per il partitore di corrente $I'_2 = A_1 R_1 \/ (R_1 + R_2) = 2 dot 45 \/ (45 + 15) = 1.5 #u("A")$;
  - _contributo di $E_1$_ ($A_1$ e $A_2$ circuiti aperti): nella maglia sinistra $R_1$ ed $R_2$ sono in serie ai capi di $E_1$, che spinge corrente verso sinistra (opposta a $I_2$), quindi $I''_2 = - E_1 \/ (R_1 + R_2) = - 15 \/ (45 + 15) = - 0.25 #u("A")$;
  - _contributo di $A_2$_ ($E_1$ cortocircuito, $A_1$ circuito aperto): il cortocircuito centrale cortocircuita la sottorete sinistra ($R_1$, $R_2$), quindi $I'''_2 = 0 #u("A")$.

  Sommando i tre contributi:

  $ I_2 = I'_2 + I''_2 + I'''_2 = 1.5 - 0.25 + 0 = 1.25 #u("A") $

  *Calcolo di $V_1$ e della potenza erogata da $A_1$.* Dalla LKT alla maglia formata da $R_1$, $R_2$ ed $E_1$:

  $ V_1 = E_1 + R_2 I_2 = 15 + 15 dot 1.25 = 33.75 #u("V") $

  Poiché $A_1$ è in parallelo a $R_1$ con la corrente uscente dal morsetto positivo di $V_1$ (convenzione dei generatori), la potenza erogata da $A_1$ vale:

  $ P_(A 1) = V_1 A_1 = 33.75 dot 2 = 67.5 #u("W") $
]

#domanda-esame(numero: 9)[Equivalenti di Thevenin e di Norton: come si calcolano $E_"th"$, $R_"th"$ e $A_"no"$.]
== Equivalenti di Thevenin e di Norton

I teoremi di Thevenin e di Norton estendono il concetto di equivalenza esterna a una qualunque rete lineare vista da una coppia di morsetti $A$ e $B$, risultando particolarmente efficaci quando si studia un singolo ramo o carico al variare dei suoi parametri. Sebbene qui enunciati per reti resistive, valgono per qualsiasi rete lineare, anche dinamica o in regime sinusoidale.

=== Teorema di Thevenin

Consideriamo una #ipotesi[rete lineare alla sinistra dei morsetti $A$ e $B$, priva di accoppiamenti con il carico collegato ai morsetti stessi], senza alcuna ipotesi di linearità sul carico. Il *teorema di Thevenin* stabilisce che, rispetto al comportamento elettrico ai morsetti $A$ e $B$, l'intera rete lineare può essere sostituita da un generatore ideale di tensione $E_"th"$ in serie a un resistore $R_"th"$.

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    I due parametri del circuito equivalente di Thevenin si determinano sulla rete lineare isolata dal carico:
    - la *tensione di Thevenin* $E_"th"$ è la tensione a vuoto $V_(A B)$ misurata tra i morsetti $A$ e $B$ lasciati aperti (a carico rimosso, quando la corrente ai morsetti è nulla);
    - la *resistenza equivalente di Thevenin* $R_"th"$ è la resistenza misurata ai morsetti $A$ e $B$ della rete lineare resa _passiva_, cioè dopo aver passivato tutti i generatori indipendenti al suo interno.
  ],
  [
    #fig-safe(include "../../figs/slide-c2-p2-02.typ") /* figura slide-c2-p2-02, pagina 9: Equivalenza di Thevenin: a sinistra blocco «Rete lineare» collegato tramite i morsetti $A$ */
  ],
)

Aprendo il circuito ai morsetti $A$ e $B$ del bipolo equivalente, la corrente in $R_"th"$ è nulla e la LKT impone $E_"th" - V_(A B) = 0$, ossia $E_"th" = V_(A B)$. Passivando la rete originale (e dunque ponendo $E_"th" = 0$ nell'equivalente), il rapporto $V \/ I$ visto ai morsetti $A$ e $B$ coincide esattamente con $R_"th"$.

#nota-metodo(titolo: "Procedura — Equivalente di Thevenin")[
  + Individuare i morsetti $A$ e $B$ che separano la rete lineare dal carico e rimuovere il carico.
  + Calcolare la tensione a vuoto $V_(A B)$ ai morsetti aperti (con LKT/LKC, sovrapposizione o Millman): si pone $E_"th" = V_(A B)$, con il morsetto positivo orientato verso $A$.
  + Passivare tutti i generatori indipendenti della rete lineare (cortocircuito per i generatori di tensione, circuito aperto per quelli di corrente) e calcolare $R_"th" = R_(A B)$ vista dai morsetti $A$ e $B$ mediante riduzioni serie-parallelo.
  + Ricollegare il carico ai morsetti $A$ e $B$ del circuito serie $E_"th"$–$R_"th"$ e risolvere la singola maglia risultante.
]

=== Teorema di Norton

In forma duale, sotto le stesse ipotesi di linearità e assenza di accoppiamenti con il carico, il *teorema di Norton* afferma che la rete lineare vista dai morsetti $A$ e $B$ è equivalente a un generatore ideale di corrente $A_"no"$ in parallelo a un resistore $R_"no"$:
- la *corrente di Norton* $A_"no"$ è la corrente di cortocircuito che scorre da $A$ verso $B$ quando i morsetti $A$ e $B$ della rete lineare sono collegati in cortocircuito (con il generatore $A_"no"$ orientato verso $A$);
- la *resistenza equivalente di Norton* coincide con quella di Thevenin, $R_"no" = R_"th"$, calcolata ai morsetti $A$ e $B$ della rete passivata.

Cortocircuitando i morsetti $A$ e $B$ dell'equivalente di Thevenin si ricava la relazione tra i due equivalenti:

$ A_"no" = E_"th" / R_"th" quad <==> quad E_"th" = R_"th" A_"no" $

#domanda-esame(numero: 10)[Formula di Millman: ipotesi e uso.]
== Formula di Millman

La *formula di Millman* (corollario di Millman) fornisce in forma chiusa la tensione tra due nodi in funzione dei soli parametri della rete. Essa si applica a una #ipotesi[rete lineare costituita da un numero qualunque di lati connessi in parallelo tra due soli nodi $A$ e $B$].

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Consideriamo la rete binodale in figura, con quattro rami in parallelo tra $A$ e $B$: un lato con $E_1$ (segno $+$ verso $A$) in serie a $R_1$, un lato con $E_2$ (segno $+$ verso $B$) in serie a $R_2$, un lato con generatore ideale di corrente $A_3$ (verso $A$) in serie a $R_3$ e un lato puramente resistivo $R_4$. Orientiamo la tensione incognita $V_(A B)$ da $B$ verso $A$.
  ],
  [
    #fig-safe(include "../../figs/slide-c2-p2-03.typ") /* figura slide-c2-p2-03, pagina 15: Rete a due nodi $A$ e $B$ per la formula di Millman con quattro rami in parallelo da sinis */
  ],
)

Esprimiamo la corrente di ciascun ramo in funzione di $V_(A B)$ tramite LKT e relazioni costitutive:

$
  I_1 &= (E_1 - V_(A B)) / R_1, &quad I_2 &= (E_2 + V_(A B)) / R_2 \
  I_3 &= A_3, &quad I_4 &= V_(A B) / R_4
$

Imponendo la LKC al nodo $A$, $I_1 - I_2 + I_3 - I_4 = 0$, si ottiene:

$ (E_1 - V_(A B)) / R_1 - (E_2 + V_(A B)) / R_2 + A_3 - V_(A B) / R_4 = 0 ==> V_(A B) = (E_1 / R_1 - E_2 / R_2 + A_3) / (1 / R_1 + 1 / R_2 + 1 / R_4) $

La formula si generalizza a una rete binodale con un numero arbitrario di rami in parallelo secondo tre regole:
- al numeratore compare la somma algebrica dei rapporti $E_k \/ R_k$ dei rami con generatore di tensione in serie a un resistore, con segno $+$ se la polarità di $E_k$ è concorde con $V_(A B)$ (segno $+$ verso $A$) e $-$ altrimenti;
- al numeratore si sommano le correnti $A_m$ dei rami con generatore ideale di corrente, con segno $+$ se la freccia entra in $A$ e $-$ se entra in $B$;
- al denominatore compare la somma delle conduttanze $1 \/ R_k$ dei rami resistivi e di quelli con generatore di tensione, _escludendo_ sempre i resistori in serie ai generatori ideali di corrente (come $R_3$).

Nota $V_(A B)$, le correnti di tutti i rami seguono immediatamente dalle relazioni di lato senza risolvere sistemi lineari.

#nota[
  Un resistore in serie a un generatore ideale di corrente non compare al denominatore della formula di Millman perché la corrente del ramo è imposta dal generatore indipendentemente da $V_(A B)$ (e passivando il generatore il ramo diventa un circuito aperto). La formula di Millman è inoltre il metodo più rapido per calcolare $E_"th" = V_(A B)$ quando la rete a vuoto ha due soli nodi.
]

#nota-attenzione(titolo: "Attenzione — Ramo con generatore ideale di tensione senza resistenza in serie")[
  Se tra i nodi $A$ e $B$ compare un ramo contenente un generatore ideale di tensione privo di resistenza in serie ($R = 0$), la formula di Millman non si applica (comparirebbe $1 \/ 0$): la tensione $V_(A B)$ è infatti già imposta direttamente dal generatore ideale.
]
