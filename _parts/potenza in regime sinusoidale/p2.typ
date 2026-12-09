#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#domanda-esame(numero: 18)[Potenza complessa $overline(S) = overline(V) overline(I)^*$: potenza attiva, reattiva, apparente, fattore di potenza e loro segno per un'impedenza passiva.]
== Potenza complessa e triangolo delle potenze

In _regime sinusoidale_, la potenza attiva $P$ e la potenza reattiva $Q$ assorbite da un bipolo dipendono dai valori efficaci $V$ e $I$ e dallo sfasamento $phi = phi_V - phi_I$ tra tensione e corrente. Per racchiudere entrambe le grandezze in un unico numero complesso, esprimiamo i fasori in forma polare $overline(V) = V e^(j phi_V)$ e $overline(I) = I e^(j phi_I)$ (con complesso coniugato $overline(I)^* = I e^(-j phi_I)$) e ne calcoliamo il prodotto:

$ overline(S) = overline(V) overline(I)^* = V e^(j phi_V) I e^(-j phi_I) = V I e^(j (phi_V - phi_I)) = V I (cos phi + j sin phi) = P + j Q $

Definiamo *potenza complessa* il numero complesso $overline(S) = P + j Q$, la cui parte reale è la potenza attiva $P = V I cos phi$ (in $"W"$) e la cui parte immaginaria è la potenza reattiva $Q = V I sin phi$ (in $"var"$). Il modulo di $overline(S)$ è la *potenza apparente*, misurata in volt-ampere ($"VA"$):

$ S = |overline(S)| = V I = sqrt(P^2 + Q^2) $

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nel piano complesso, $P$, $Q$ ed $S$ formano i lati del *triangolo delle potenze*. L'angolo $phi$ compreso tra il cateto $P$ e l'ipotenusa $S$ coincide con lo sfasamento $phi_V - phi_I$ tra i fasori di tensione e corrente, per cui valgono $P = S cos phi$, $Q = S sin phi$ e $phi = arctan (Q \/ P)$. Il rapporto $cos phi = P \/ S$ prende il nome di *fattore di potenza* del bipolo.
  ],
  [
    #fig-safe(include "../../figs/slide-c4-p2-01.typ") /* figura slide-c4-p2-01, pagina 3: Triangolo rettangolo delle potenze con cateto orizzontale $P$, cateto verticale $Q$, ipote */
  ],
)

=== Potenza complessa in un'impedenza

Consideriamo un'#ipotesi[impedenza lineare passiva] $overline(Z) = R + j X$ (con $R gt.eq 0$) descritta in convenzione degli utilizzatori, per la quale vale $overline(V) = overline(Z) overline(I)$. Sostituendo $overline(V)$ nella definizione di potenza complessa otteniamo l'espressione di $overline(S)$ in funzione della corrente:

$ overline(S) = overline(V) overline(I)^* = overline(Z) overline(I) overline(I)^* = overline(Z) I^2 = R I^2 + j X I^2 $

Separando parte reale e parte immaginaria si ricavano $P = R I^2$ e $Q = X I^2$, con potenza apparente $S = Z I^2$ dove $Z = |overline(Z)| = sqrt(R^2 + X^2)$. Esprimendo invece $overline(I) = overline(V) \/ overline(Z)$ in funzione della tensione ai morsetti, si ottiene:

$ overline(S) = overline(V) (overline(V) / overline(Z))^* = V^2 / overline(Z)^* = V^2 / Z^2 overline(Z) = V^2 / Z^2 R + j V^2 / Z^2 X = V^2 / Z cos phi + j V^2 / Z sin phi $

dove $cos phi = R \/ Z$ e $sin phi = X \/ Z$. Poiché per un'impedenza passiva risulta sempre $R gt.eq 0$, i segni delle grandezze di potenza sono univocamente determinati:

- la potenza attiva è sempre non negativa ($P = R I^2 gt.eq 0$), quindi anche la potenza apparente $S gt.eq 0$ e il fattore di potenza $cos phi = R \/ Z gt.eq 0$, ovvero $phi in [-pi \/ 2, pi \/ 2]$;
- la potenza reattiva $Q = X I^2$ ha lo stesso segno della reattanza $X$: è positiva per un carico _induttivo_ ($X > 0$, $phi > 0$), negativa per un carico _capacitivo_ ($X < 0$, $phi < 0$) e nulla per un carico puramente _resistivo_ ($X = 0$, $phi = 0$).

La tabella seguente riassume le relazioni costitutive e di potenza dei bipoli fondamentali in regime sinusoidale, tutti in convenzione degli utilizzatori.

#block(breakable: false)[
  #table(
    columns: (0.40fr, 0.95fr, 1.30fr, 1.85fr),
    table.header([*Bipolo*], [*Sfasamento*], [*Relazione fasoriale*], [*Potenza complessa $overline(S) = overline(V) overline(I)^*$*]),
    [$R$], [$phi = 0$], [$overline(V) = R overline(I)$], [$R I^2 = V^2 \/ R = P gt.eq 0$, $Q = 0$],
    [$C$], [$phi = -pi \/ 2$], [$overline(V) = j X_C overline(I)$, $X_C = -1 \/ (omega C)$], [$j X_C I^2 = j V^2 \/ X_C = j Q_C$ ($Q_C lt.eq 0$, $P = 0$)],
    [$L$], [$phi = pi \/ 2$], [$overline(V) = j X_L overline(I)$, $X_L = omega L$], [$j X_L I^2 = j V^2 \/ X_L = j Q_L$ ($Q_L gt.eq 0$, $P = 0$)],
    [$overline(Z)$], [$phi = arctan (X \/ R)$], [$overline(V) = overline(Z) overline(I)$], [$overline(Z) I^2 = V^2 \/ overline(Z)^* = P + j Q$],
  )
]

#nota-attenzione(titolo: "Attenzione — Coniugato e somma delle potenze apparenti")[
  Nella definizione $overline(S) = overline(V) overline(I)^*$ il coniugato va applicato al fasore della corrente: ometterlo o applicarlo alla tensione inverte il segno della potenza reattiva $Q$. Inoltre la potenza apparente $S$ non si somma algebricamente tra bipoli diversi: per un insieme di carichi si sommano prima le potenze attive $P$ e le potenze reattive $Q$, e solo dopo si calcola $S_"tot" = sqrt(P_"tot"^2 + Q_"tot"^2)$.
]

=== Descrizione di un carico ai morsetti

Un carico industriale o civile è generalmente caratterizzato tramite la potenza assorbita alla propria _tensione nominale_, piuttosto che tramite un'impedenza equivalente. Ai morsetti di un carico si individuano sei grandezze: $V$, $I$, $P$, $Q$, $S$ e $cos phi$ (o $phi$). Poiché queste quantità sono legate dalle relazioni del triangolo delle potenze e da $S = V I$, nota $V$ (oppure $I$) è sufficiente conoscere due altre grandezze indipendenti — ad esempio $P$ e $Q$, oppure $P$ e $cos phi$ — per determinare univocamente tutte le rimanenti.

#domanda-esame(numero: 19)[Teorema di Boucherot e metodo delle potenze.]
== Teorema di Boucherot e metodo delle potenze

In una #ipotesi[rete lineare in regime sinusoidale isofrequenziale] composta da $N_"sou"$ sorgenti (descritte con la convenzione dei generatori) e $N_"load"$ utilizzatori (descritti con la convenzione degli utilizzatori), vale il *teorema di Boucherot*, che stabilisce la conservazione della potenza complessa:

$ sum_(k=1)^(N_"sou") overline(S)_k = sum_(n=1)^(N_"load") overline(S)_n ==> cases(sum_(k=1)^(N_"sou") P_k = sum_(n=1)^(N_"load") P_n, sum_(k=1)^(N_"sou") Q_k = sum_(n=1)^(N_"load") Q_n) $

Il teorema impone che la potenza attiva totale erogata dai generatori eguagli la somma delle potenze attive assorbite da tutti gli utilizzatori, e che lo stesso bilancio valga separatamente per la potenza reattiva.

#nota[
  Mentre le potenze attive dei carichi passivi sono tutte non negative e si sommano sempre con lo stesso segno, le potenze reattive possono avere segno opposto (induttive $Q > 0$, capacitive $Q < 0$). Di conseguenza la somma $sum_(n=1)^(N_"load") Q_n$ può risultare nulla anche se i singoli bipoli scambiano potenza reattiva: è il principio fisico su cui si fonda il rifasamento.
]

Il teorema di Boucherot fornisce un efficace strumento di risoluzione circuitale, detto *metodo delle potenze*, applicabile a #ipotesi[reti a flusso unidirezionale (topologia radiale)] in cui i carichi sono noti tramite le rispettive potenze e sia assegnata la tensione (o la corrente) in una sezione. Procedendo da una sezione trasversale all'altra della rete — dai carichi verso il generatore o viceversa — il metodo permette di determinare valori efficaci di tensioni e correnti lavorando solo con scalari, senza risolvere sistemi fasoriali complessi.

#nota-metodo(titolo: "Procedura — Metodo delle potenze")[
  + Individuare le sezioni trasversali della rete che separano i carichi in parallelo e le impedenze di linea in serie.
  + Alla sezione in cui la tensione $V$ (o la corrente $I$) è nota, determinare le potenze complessive $P_"tot"$ e $Q_"tot"$ per somma algebrica e calcolare $S_"tot" = sqrt(P_"tot"^2 + Q_"tot"^2)$.
  + Ricavare la corrente $I = S_"tot" \/ V$ (oppure la tensione $V = S_"tot" \/ I$) e, se richiesto, lo sfasamento $phi = arctan (Q_"tot" \/ P_"tot")$.
  + Per ogni impedenza di linea in serie $overline(Z)_l = R_l + j X_l$ percorsa dalla corrente $I$, calcolare le potenze assorbite $P_l = R_l I^2$ e $Q_l = X_l I^2$.
  + Aggiornare il bilancio di $P$ e $Q$ alla sezione adiacente (sommando le potenze di linea se si procede verso il generatore, sottraendole se si procede verso il carico) e ripetere fino a determinare tutte le incognite.
]

#esempio-esame[Analisi di una rete con il metodo delle potenze][
  #grid(
    columns: (1.1fr, 0.9fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      Dato il circuito monofase in figura, con $V_"in" = 230 #u("V")$, $P_"in" = 5 #u("kW")$, $cos phi_"in" = 0.5$ (induttivo), $P_A = 3 #u("kW")$, $Q_A = 3 #u("kvar")$, $overline(Z)_L = (0.2 + j 0.25) #u("Ω")$ e $f = 50 #u("Hz")$, calcolare con il metodo delle potenze:
      - il valore efficace della corrente $I_A$ assorbita dal carico $A$;
      - la tensione $V_1$ ai morsetti del carico 1;
      - il valore dell'induttanza $L_1$ del carico 1.
    ],
    [
      #fig-safe(include "../../figs/slide-c4-p2-02.typ") /* figura slide-c4-p2-02, pagina 1: Circuito monofase dagli appunti d'esame (pag. 1), omettendo le annotazioni blu scritte a m */
    ],
  )

  *a) Corrente $I_A$ assorbita dal carico $A$.* Poiché il carico $A$ è collegato direttamente ai morsetti di ingresso alla tensione $V_"in"$, la corrente efficace si ricava dalla potenza apparente $S_A = sqrt(P_A^2 + Q_A^2)$:

  $ I_A = sqrt(P_A^2 + Q_A^2) / V_"in" = sqrt((3 dot 10^3)^2 + (3 dot 10^3)^2) / 230 = 18.45 #u("A") $

  *b) Tensione $V_1$ del carico 1.* Da $cos phi_"in" = 0.5$ segue $phi_"in" = 60 degree$ e $tan phi_"in" = sqrt(3)$, da cui la potenza reattiva entrante $Q_"in" = P_"in" tan phi_"in" = 5000 sqrt(3) approx 8660.25 #u("var")$. Applicando il teorema di Boucherot alla sezione a valle del carico $A$ (sezione 2, ancora a tensione $V_"in"$), si determinano le potenze $P_2$ e $Q_2$ dirette verso la linea e il carico 1:

  $ cases(P_2 = P_"in" - P_A = 5000 - 3000 = 2000 #u("W"), Q_2 = Q_"in" - Q_A = 8660.25 - 3000 = 5660.25 #u("var")) $

  La corrente $I_1$ che percorre l'impedenza di linea $overline(Z)_L = R_L + j X_L$ risulta quindi:

  $ I_1 = sqrt(P_2^2 + Q_2^2) / V_"in" = sqrt(2000^2 + 5660.25^2) / 230 approx 26.10 #u("A") $

  Le potenze attiva e reattiva assorbite dalla linea valgono $P_L = R_L I_1^2 = 0.2 dot 26.10^2 approx 136.25 #u("W")$ e $Q_L = X_L I_1^2 = 0.25 dot 26.10^2 approx 170.31 #u("var")$. Sottraendole da $P_2$ e $Q_2$ si ottengono le potenze alla sezione del carico 1:

  $ cases(P_1 = P_2 - P_L = 2000 - 136.25 = 1863.75 #u("W"), Q_1 = Q_2 - Q_L = 5660.25 - 170.31 = 5489.94 #u("var")) $

  Nota la corrente $I_1$ in ingresso al carico 1, la tensione efficace ai suoi morsetti è:

  $ V_1 = sqrt(P_1^2 + Q_1^2) / I_1 = sqrt(1863.75^2 + 5489.94^2) / 26.10 = 222.13 #u("V") $

  *c) Induttanza $L_1$ del carico 1.* Nel parallelo $R_1$–$L_1$ alimentato alla tensione $V_1$, il resistore assorbe l'intera potenza attiva $P_1$ mentre l'induttore assorbe l'intera potenza reattiva $Q_1 = V_1^2 \/ X_(L 1) = V_1^2 \/ (omega L_1)$, con $omega = 2 pi f = 100 pi #u("rad/s")$. Invertendo la relazione si ricava:

  $ L_1 = V_1^2 / (omega Q_1) = 222.13^2 / (100 pi dot 5489.94) = 28.6 #u("mH") $
]
