#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Connessione dei carichi e circuito Y-Y

I carichi trifase si realizzano collegando tre impedenze secondo due configurazioni fondamentali:

- *connessione a stella* (Y): ciascuna impedenza $overline(Z)_1$, $overline(Z)_2$, $overline(Z)_3$ è collegata tra uno dei morsetti $1$, $2$, $3$ e un nodo comune $O'$, detto *centro stella del carico*;
- *connessione a triangolo* ($Delta$): le tre impedenze sono chiuse ad anello tra le coppie di morsetti $(1, 2)$, $(2, 3)$ e $(3, 1)$, senza centro stella.

Un carico trifase si dice *equilibrato* quando le tre impedenze sono uguali in modulo e fase ($overline(Z)_1 = overline(Z)_2 = overline(Z)_3 = overline(Z)$); in caso contrario è *squilibrato*.

#fig-safe(include "../../figs/slide-c5-p2-03.typ") /* figura slide-c5-p2-03, pagina 17: Schemi delle connessioni a stella (Y) e a triangolo (Delta) dei carichi trifase */

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Collegando una terna di generatori a stella (centro stella $O$) a un carico a stella (centro stella $O'$) si ottiene il *circuito Y-Y*. La rete consiste in tre rami di fase in parallelo tra $O$ e $O'$, ciascuno con generatore $overline(E)_k$ e impedenza $overline(Z)_k$ ($k = 1, 2, 3$). In generale, per un carico squilibrato o una terna dissimmetrica, tra i due centri stella insiste una tensione $overline(V)_(O' O) != 0$.
  ],
  [
    #fig-safe(include "../../figs/slide-c5-p2-01.typ") /* figura slide-c5-p2-01, pagina 3: Mostrare lo schema del circuito trifase Y-Y con i generatori $overline(E)_1$, $overline(E) */
  ],
)

Applicando il teorema di Millman tra i nodi $O'$ e $O$, si ricava lo spostamento del centro stella:

$ overline(V)_(O' O) = (overline(E)_1 / overline(Z)_1 + overline(E)_2 / overline(Z)_2 + overline(E)_3 / overline(Z)_3) / (1 / overline(Z)_1 + 1 / overline(Z)_2 + 1 / overline(Z)_3) $

Dalla LKT su ciascun ramo di fase ($overline(E)_k - overline(Z)_k overline(I)_k - overline(V)_(O' O) = 0$) seguono la tensione effettiva sul carico $overline(E)'_k$ e la corrente di linea $overline(I)_k$:

$ overline(E)'_k = overline(E)_k - overline(V)_(O' O) ==> overline(I)_k = overline(E)'_k / overline(Z)_k = (overline(E)_k - overline(V)_(O' O)) / overline(Z)_k, quad k = 1, 2, 3 $

#domanda-esame(numero: 22)[Carico equilibrato a stella e a triangolo: correnti di fase e di linea, $overline(Z)_Delta = 3 overline(Z)_Y$, circuito monofase equivalente.]
== Carichi equilibrati e circuito monofase equivalente

Se l'alimentazione è simmetrica e i carichi sono equilibrati, la simmetria della rete consente di ricondurre l'analisi trifase a un solo circuito monofase.

=== Circuito Y-Y simmetrico ed equilibrato

Nell'ipotesi di #ipotesi[terna simmetrica di generatori e carico a stella equilibrato] ($overline(Z)_1 = overline(Z)_2 = overline(Z)_3 = overline(Z)_Y = Z_Y e^(j phi)$), la formula di Millman fornisce:

$ overline(V)_(O' O) = ((overline(E)_1 + overline(E)_2 + overline(E)_3) / overline(Z)_Y) / (3 / overline(Z)_Y) = (overline(E)_1 + overline(E)_2 + overline(E)_3) / 3 = 0 $

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Poiché $overline(V)_(O' O) = 0$, ogni centro stella $O'$ di carico equilibrato è equipotenziale con $O$ ($O' equiv O$): su ciascuna impedenza agisce la tensione del rispettivo generatore ($overline(E)'_k = overline(E)_k$) e le tre fasi sono elettricamente disaccoppiate. Ciascuna fase si studia tramite il *circuito monofase equivalente*, formato dal generatore $overline(E)_1$ chiuso su $overline(Z)_Y$ (e l'eventuale impedenza di linea $overline(Z)_l$) tra il morsetto $1$ e il riferimento $O equiv O'$.
  ],
  [
    #fig-safe(include "../../figs/fig-c5-monofase-eq.typ")
  ],
)

Per una terna diretta ($overline(E)_1 = E e^(j 0)$), le correnti di linea coincidono con quelle di fase e valgono:

$ overline(I)_1 = E / Z_Y e^(-j phi), quad overline(I)_2 = E / Z_Y e^(j (- (2 pi) / 3 - phi)), quad overline(I)_3 = E / Z_Y e^(j ((2 pi) / 3 - phi)) $

Esse formano una terna simmetrica diretta sfasata di $-phi$ rispetto alle tensioni di fase, di valore efficace comune $I = E \/ Z_Y = V \/ (sqrt(3) Z_Y)$. Se più carichi equilibrati a stella sono in parallelo sulla stessa linea, tutti i loro centri stella sono allo stesso potenziale di $O$ e le rispettive impedenze risultano in parallelo nel circuito monofase equivalente.

=== Circuito Y-Δ e trasformazione stella-triangolo

Consideriamo ora una terna simmetrica di generatori a stella collegata a un carico a triangolo.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nel *circuito Y-$Delta$*, ogni impedenza del carico è sottoposta alla tensione concatenata ($overline(V)_(1 2)$, $overline(V)_(2 3)$, $overline(V)_(3 1)$). Le correnti nei lati del triangolo sono le *correnti di fase* ($overline(I)_(1 2)$, $overline(I)_(2 3)$, $overline(I)_(3 1)$), distinte dalle *correnti di linea* ($overline(I)_1$, $overline(I)_2$, $overline(I)_3$) sui conduttori di alimentazione.
  ],
  [
    #fig-safe(include "../../figs/slide-c5-p2-02.typ") /* figura slide-c5-p2-02, pagina 12: Mostrare lo schema del circuito trifase Y-$Delta$ con i generatori $overline(E)_1$, $overl */
  ],
)

Le correnti di fase sono date da $overline(I)_(1 2) = overline(V)_(1 2) \/ overline(Z)_1$, $overline(I)_(2 3) = overline(V)_(2 3) \/ overline(Z)_2$ e $overline(I)_(3 1) = overline(V)_(3 1) \/ overline(Z)_3$, mentre la LKC ai vertici del triangolo fornisce le correnti di linea:

$ overline(I)_1 = overline(I)_(1 2) - overline(I)_(3 1), quad overline(I)_2 = overline(I)_(2 3) - overline(I)_(1 2), quad overline(I)_3 = overline(I)_(3 1) - overline(I)_(2 3) $

Nell'ipotesi di #ipotesi[terna simmetrica e carico a triangolo equilibrato] ($overline(Z)_1 = overline(Z)_2 = overline(Z)_3 = overline(Z)_Delta = Z_Delta e^(j phi)$), le correnti di fase formano una terna simmetrica di valore efficace $I_f = V \/ Z_Delta$ in ritardo di $phi$ rispetto alle tensioni concatenate. Ciascuna corrente di linea è differenza di due fasori di modulo $I_f$ sfasati di $120 degree$: le correnti di linea formano quindi una terna simmetrica in ritardo di $30 degree$ rispetto alle correnti di fase, con valore efficace:

$ I = sqrt(3) I_f = (sqrt(3) V) / Z_Delta $

Poiché $overline(V)_(1 2)$ anticipa $overline(E)_1$ di $30 degree$ e $overline(I)_1$ ritarda $overline(I)_(1 2)$ di $30 degree$, lo sfasamento tra $overline(I)_1$ ed $overline(E)_1$ vale esattamente $-phi$, come nel carico a stella. Uguagliando le correnti di linea assorbite a parità di $V$ ($V \/ (sqrt(3) overline(Z)_Y) = sqrt(3) V \/ overline(Z)_Delta$) si ottiene l'*equivalenza stella-triangolo*:

$ overline(Z)_Delta = 3 overline(Z)_Y quad <==> quad overline(Z)_Y = overline(Z)_Delta / 3 $

#nota-attenzione(titolo: "Attenzione — Trasformazione stella-triangolo")[
  L'impedenza a triangolo è il triplo di quella a stella ($overline(Z)_Delta = 3 overline(Z)_Y$), non il contrario. La relazione $I = sqrt(3) I_f$ vale solo per carichi a triangolo equilibrati con terna simmetrica; nei carichi a stella si ha invece $I_f = I$.
]

Sostituendo ogni carico equilibrato a triangolo con la propria stella equivalente, qualunque rete trifase simmetrica ed equilibrata si riconduce al solo circuito monofase equivalente.

#nota-metodo(titolo: "Procedura — Circuito monofase equivalente")[
  + Verificare la simmetria dei generatori e l'equilibrio di tutti i carichi.
  + Convertire ogni carico a triangolo nella stella equivalente $overline(Z)_Y = overline(Z)_Delta \/ 3$.
  + Disegnare il circuito monofase della fase $1$ con generatore stellato $overline(E)_1$ ($E = V \/ sqrt(3)$), impedenze di linea in serie e carichi a stella connessi al riferimento $O equiv O'$.
  + Calcolare $overline(I)_1$ e le tensioni di fase con i metodi monofase; le fasi $2$ e $3$ seguono per rotazione di $-120 degree$ e $+120 degree$.
  + Se richiesto, risalire alle tensioni concatenate ($V = sqrt(3) E$) e alle correnti di fase nei carichi a triangolo ($I_f = I \/ sqrt(3)$).
]

#esempio-esame[Carichi equilibrati in parallelo][
  #grid(
    columns: (1.15fr, 0.85fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      Nel circuito trifase simmetrico ed equilibrato in figura sono in parallelo un carico $1$ a stella ($overline(Z)_1 = (8 + j 6) #u("Ω")$) e un carico $2$ a triangolo con $P_2 = 14.4 #u("kW")$, $Q_2 = 6 #u("kvar")$ e corrente di fase $I_(f 2) = 20 #u("A")$. Calcolare: (a) l'impedenza $overline(Z)_2$; (b) le potenze $P_1$ e $Q_1$ del carico $1$; (c) la corrente in ingresso $I_"in"$.
    ],
    [
      #fig-safe(include "../../figs/fig-c5-ex-par.typ")
    ],
  )

  _(a) Impedenza $overline(Z)_2$._ Nel carico $2$ equilibrato ciascuna impedenza $overline(Z)_2 = R_2 + j X_2$ è percorsa da $I_(f 2)$, sicché $P_2 = 3 R_2 I_(f 2)^2$ e $Q_2 = 3 X_2 I_(f 2)^2$. Invertendo le relazioni si ottiene:

  $ R_2 = P_2 / (3 I_(f 2)^2) = 12 #u("Ω"), quad X_2 = Q_2 / (3 I_(f 2)^2) = 5 #u("Ω") ==> overline(Z)_2 = (12 + j 5) #u("Ω") $

  _(b) Potenze $P_1$ e $Q_1$ del carico $1$._ Ogni impedenza del carico $2$ a triangolo è sottoposta alla tensione concatenata $V_2 = Z_2 I_(f 2) = sqrt(R_2^2 + X_2^2) I_(f 2) = 260 #u("V")$. Poiché i due carichi sono in parallelo senza impedenze di linea, si ha $V_1 = V_2 = 260 #u("V")$. Sul carico $1$ a stella agisce la tensione stellata $V_1 \/ sqrt(3)$, per cui la corrente di linea vale:

  $ I_1 = (V_1 \/ sqrt(3)) / sqrt(R_1^2 + X_1^2) = (260 \/ sqrt(3)) / sqrt(8^2 + 6^2) = 15.01 #u("A") $

  Le potenze attiva e reattiva assorbite dal carico $1$ risultano:

  $ P_1 = 3 R_1 I_1^2 = 5.408 #u("kW"), quad Q_1 = 3 X_1 I_1^2 = 4.056 #u("kvar") $

  _(c) Corrente in ingresso $I_"in"$._ Alla sezione di ingresso la tensione concatenata è $V_3 = V_2 = V_1 = 260 #u("V")$ e, per il teorema di Boucherot, le potenze totali valgono $P_3 = P_1 + P_2 = 19.808 #u("kW")$ e $Q_3 = Q_1 + Q_2 = 10.056 #u("kvar")$. Dalla potenza apparente trifase $S_3 = sqrt(3) V_3 I_"in" = sqrt(P_3^2 + Q_3^2)$ segue:

  $ I_"in" = sqrt(P_3^2 + Q_3^2) / (sqrt(3) V_3) = (10^3 sqrt(19.808^2 + 10.056^2)) / (sqrt(3) dot 260) = 49.33 #u("A") $
]
