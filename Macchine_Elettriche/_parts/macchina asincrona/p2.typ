#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Bilancio di potenza e coppia elettromagnetica

Poiché la corrente a vuoto $I_0$ vale $30%$–$60%$ della corrente nominale, il circuito equivalente a L introduce errori inaccettabili: il bilancio energetico va condotto sul circuito monofase completo a T, moltiplicando per $3$ le potenze della singola fase.

#figrid(
  [
    Dalla potenza elettrica attiva assorbita dallo statore $P_s$ si sottraggono le perdite Joule statoriche $P_(j s)$ e le perdite nel ferro di statore $P_"fe"$. Ciò che attraversa il traferro costituisce la *potenza trasmessa* $P_t$, che nel rotore si ripartisce tra perdite Joule rotoriche $P_(j r)$ e potenza elettromeccanica convertita $P_m$; detratte le perdite meccaniche per attrito e ventilazione $P_"av"$, si ottiene la potenza utile all'albero $P_u$.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c8-p2-01.typ") /* figura sorgenti-c8-p2-01, pagina 5: Circuito equivalente monofase a T della macchina asincrona sovrapposto al diagramma di flu */
  ],
)

Indicando con $V_s$ la tensione concatenata di linea, $I_s$ la corrente di fase (coincidente con quella di linea a stella) e $cos phi_s$ il fattore di potenza di statore, le grandezze del lato statorico valgono:
$ P_s = 3 V_(s,"fase") I_s cos phi_s = sqrt(3) V_s I_s cos phi_s, quad P_(j s) = 3 R_s I_s^2, quad P_"fe" = 3 E_s^2 / R_"fe" $
Allo scorrimento nominale la frequenza delle grandezze rotoriche $f_r = s f$ è molto bassa ($2%$–$5%$ di $f$): di conseguenza #ipotesi[le perdite nel ferro di rotore sono piccole e trascurabili rispetto a quelle di statore]. La potenza trasmessa al traferro vale quindi $P_t = P_s - P_(j s) - P_"fe"$ ed è pari alla potenza attiva assorbita dalla resistenza fittizia $R'_r \/ s$:
$ P_t = 3 (R'_r / s) (I'_r)^2 = underbrace(3 R'_r (I'_r)^2, P_(j r) = s P_t) + underbrace(3 (1 - s) / s R'_r (I'_r)^2, P_m = (1 - s) P_t) $
Lo scorrimento governa la ripartizione di $P_t$: a rotore bloccato ($s = 1$) tutta la potenza trasmessa è dissipata nel rotore ($P_t = P_(j r)$, $P_m = 0$), mentre in moto le perdite rotoriche sono la frazione $s$ di $P_t$ e la potenza meccanica convertita è la frazione $(1 - s)$.

Ricordando che la velocità angolare del rotore è $Omega = (1 - s) Omega_s$, la *coppia elettromagnetica* convertita risulta proporzionale alla sola potenza trasmessa:
$ C_m = P_m / Omega = ((1 - s) P_t) / ((1 - s) Omega_s) = P_t / Omega_s $

#nota-attenzione(titolo: "Attenzione — Potenza trasmessa e perdite")[
  La coppia elettromagnetica si calcola con $C_m = P_t \/ Omega_s$ (velocità di sincronismo, non del rotore) oppure con $C_m = P_m \/ Omega$. Le perdite nel ferro $P_"fe"$ gravano sullo statore e non riducono $P_m$, mentre le perdite meccaniche $P_"av"$ decurtano $P_m$ prima dell'albero.
]

Nel funzionamento da motore, detraendo $P_"av"$, la potenza e la coppia utili all'albero valgono $P_u = P_m - P_"av"$ e $C_u = C_m - C_"av" = P_u \/ Omega$, con rendimento $eta = P_u \/ P_s$.

#nota-metodo(titolo: "Procedura — Bilancio di potenza dell'asincrono")[
  + Calcolare $P_s = sqrt(3) V_s I_s cos phi_s$ e sottrarre $P_(j s) = 3 R_s I_s^2$ e $P_"fe"$ per ottenere $P_t$.
  + Ricavare $s = (n_s - n) \/ n_s$ con $n_s = 60 f \/ p$, quindi $P_(j r) = s P_t$ e $P_m = (1 - s) P_t$.
  + Calcolare $C_m = P_t \/ Omega_s$ (con $Omega_s = 2 pi n_s \/ 60$).
  + Sottrarre $P_"av"$ per ottenere $P_u = P_m - P_"av"$, $C_u = P_u \/ Omega$ e $eta = P_u \/ P_s$.
]

== Equivalente di Thevenin e caratteristica coppia-velocità

Per esprimere la coppia in funzione dello scorrimento a tensione e frequenza impresse, sostituiamo la parte statorica a monte del traferro con l'equivalente di Thevenin. Posti $overline(Z)_s = R_s + j X_s$ e $overline(Z)_0 = R_"fe" parallel j X_m$, si ricavano:
$ overline(V)_"eq" = overline(Z)_0 / (overline(Z)_s + overline(Z)_0) overline(V)_(s,"fase"), quad overline(Z)_"eq" = overline(Z)_s parallel overline(Z)_0 = R_"eq" + j X_"eq" $
La corrente rotorica vale $I'_r = V_"eq" \/ sqrt((R_"eq" + R'_r \/ s)^2 + (X_"eq" + X'_r)^2)$. Sostituendo in $C_m = P_t \/ Omega_s$ con $Omega_s = omega \/ p$ si ottiene la *caratteristica meccanica*:
$ C_m (s) = (3 p) / omega (R'_r / s) / ((R_"eq" + R'_r / s)^2 + (X_"eq" + X'_r)^2) V_"eq"^2 $

Dall'espressione di $C_m (s)$ discendono quattro proprietà fondamentali:
- $C_m$ ha lo stesso segno di $s$ ed è #ipotesi[nulla al sincronismo ($s = 0$, $Omega = Omega_s$)] e per $s -> infinity$;
- $C_m$ è proporzionale al quadrato della tensione di alimentazione (una variazione del $plus.minus 10%$ altera la coppia di circa $plus.minus 20%$);
- per piccoli scorrimenti ($s -> 0$) il termine $(R'_r \/ s)^2$ domina a denominatore e la coppia è lineare in $s$: $C_m approx (3 p \/ omega) (V_"eq"^2 \/ R'_r) s$; in condizioni nominali ($s_N = 3%$–$5%$) il motore lavora in questo tratto stabile;
- per elevati scorrimenti ($s -> infinity$) la coppia decresce in modo inversamente proporzionale a $s$.

#fig-safe(include "../../figs/sorgenti-c8-p2-02.typ", caption: [Caratteristica coppia-velocità $C_m (Omega)$ della macchina asincrona con regimi iposincrono e ipersincrono.]) /* figura sorgenti-c8-p2-02, pagina 18: Grafico della caratteristica coppia-velocità C_m in ordinata e Omega in ascissa: curva ros */

Ribaltando la curva nel piano $(Omega, C_m)$ si distinguono tre regimi di funzionamento:
- *motore (iposincrono)*: $0 < Omega < Omega_s$, $0 < s < 1$, $C_m > 0$; assorbe potenza elettrica e cede potenza meccanica;
- *generatore o frenatura rigenerativa (ipersincrono)*: $Omega > Omega_s$, $s < 0$, $C_m < 0$; il rotore è trascinato oltre il sincronismo (es. a $1525 "rpm"$ con $f = 50 "Hz"$ e $p = 2$, dove $n_s = 1500 "rpm"$), la coppia si oppone al moto e la macchina restituisce potenza attiva alla rete;
- *freno in controcorrente*: $Omega < 0$, $s > 1$, $C_m > 0$ opposta al verso di rotazione, con forte dissipazione nel rotore.

Imponendo $partial C_m \/ partial s = 0$ (o l'adattamento d'impedenza $|R'_r \/ s| = |overline(Z)_"eq" + j X'_r|$) si ricava lo *scorrimento di coppia massima* (o *critico*). Poiché di norma $X_"eq" approx X_s$ e $R_"eq" << X_s + X'_r = X_(d t)$ (reattanza di dispersione totale), valgono le relazioni approssimate:
$ s_(C_"max") = plus.minus R'_r / sqrt(R_"eq"^2 + (X_"eq" + X'_r)^2) approx plus.minus R'_r / X_(d t), quad C_"max" approx (3 p) / omega V_"eq"^2 / (2 X_(d t)) $
La coppia massima è quindi pressoché indipendente da $R'_r$ e inversamente proporzionale a $X_(d t)$. Il rapporto $C_"max" \/ C_N$ definisce la *sovraccaricabilità* (tipicamente $1.5$–$2.5$): fra $Omega_s$ e la velocità di coppia massima il funzionamento è stabile, mentre se la coppia resistente supera $C_"max"$ il rotore rallenta fino all'arresto (*stallo*).

== Funzionamento a vuoto, avviamento e dati di targa

*Funzionamento a vuoto.* Senza carico meccanico, per vincere attrito e ventilazione $P_"av"$ (non $P_"fe"$, sostenute dallo statore) il motore lavora con uno scorrimento residuo minimo ($s_0 approx 0.001$). Le correnti rotoriche sono quasi nulle, mentre la corrente statorica $I_0$ resta elevata ($30%$–$60%$ di $I_N$) per sostenere il flusso al traferro.

*Spunto e avviamento.* A rotore fermo ($s = 1$) la coppia di spunto positiva $C_"avv" = C_m (1)$ consente l'autoavviamento. Tuttavia, mentre a carico nominale $R'_r \/ s_N$ vale $20$–$33$ volte $R'_r$, allo spunto si riduce a $R'_r$: l'impedenza crolla e la corrente di spunto $I_"avv"$ raggiunge $5$–$10$ volte $I_N$. Per limitarla si ricorre a:
- inserzione temporanea di reattanze statoriche o di resistenze rotoriche (solo per rotore avvolto);
- *avviamento stella-triangolo ($Y \/ Delta$)*: un motore progettato per operare a triangolo alla tensione di rete (es. $400 "V"$ $Y$ / $230 "V"$ $Delta$ su rete a $230 "V"$) viene avviato a stella e commutato a triangolo a regime; la tensione di fase si riduce di $sqrt(3)$ e la corrente di linea allo spunto (così come $C_"avv"$) si riduce a *un terzo* ($1 \/ 3$);
- *soft starter* (a tiristori/SCR): parzializza la tensione a frequenza fissa con una rampa graduale, poi viene escluso in bypass.

*Dati di targa.* La targa riporta la potenza nominale $P_N$ (sempre potenza *meccanica utile all'albero* in servizio S1, salvo diversa indicazione), tensione concatenata $V_(s N)$, frequenza $f_N$, velocità $n_N$, corrente di linea $I_(s N)$, fattore di potenza $cos phi_N$ e rendimento $eta_N$, legati da $P_N = eta_N sqrt(3) V_(s N) I_(s N) cos phi_N = C_N Omega_N$. La sigla *IP* indica la protezione della carcassa da solidi ($0$–$6$) e liquidi ($0$–$8$).

#esempio-esame[Motore asincrono a 8 poli (circuito equivalente)][
  Un motore asincrono trifase a $8$ poli ($p = 4$), collegato a stella, assorbe in condizioni nominali $I_s = 22.72 #u("A")$ e $P_s = 7743 #u("W")$ con $cos phi = 0.8944$, ruotando a $n = 1152 #u("rpm")$ con alimentazione a $f = 80 #u("Hz")$. Noti $R'_r = 0.2 #u("Ω")$ e adottando il circuito equivalente semplificato formato dalla sola serie di $X_(d t)$ e $R'_r \/ s$ (perdite meccaniche, nel ferro e nel rame di statore trascurabili), si determinino $X_(d t)$, $V_s$, $P_t$, $C_N$, $s_(C_"max")$ e $C_"max" \/ C_N$.

  #lead[*a) Reattanza di dispersione totale.*] Dalla potenza reattiva assorbita $Q_s = P_s tan (arccos (cos phi))$ si ricava:
  $ Q_s = 7743 dot tan (arccos (0.8944)) = 3871.8 #u("var"), quad X_(d t) = Q_s / (3 I_s^2) = 3871.8 / (3 dot 22.72^2) = 2.5004 #u("Ω") $

  #lead[*b) Tensione concatenata di alimentazione.*] Invertendo la potenza attiva trifase:
  $ V_s = P_s / (sqrt(3) I_s cos phi) = 7743 / (sqrt(3) dot 22.72 dot 0.8944) = 219.99 #u("V") $

  #lead[*c) Potenza trasmessa e d) coppia nominale.*] Essendo nulle le perdite di statore, $P_t = P_s = 7743 #u("W")$. La velocità di sincronismo è $n_s = 60 f \/ p = 60 dot 80 \/ 4 = 1200 #u("rpm")$ ($Omega_s = pi n_s \/ 30 = 125.66 #u("rad/s")$), da cui:
  $ C_N = P_t / Omega_s = 7743 / ((pi / 30) dot 1200) = 61.62 #u("Nm") $

  #lead[*e) Scorrimento di coppia massima e f) rapporto $C_"max" \/ C_N$.*] Trascurando $R_s$, lo scorrimento critico e la corrispondente corrente valgono:
  $ s_(C_"max") = R'_r / X_(d t) = 0.2 / 2.5004 = 0.0800, quad I_(C_"max") = (V_s / sqrt(3)) / sqrt(X_(d t)^2 + (R'_r / s_(C_"max"))^2) = 35.92 #u("A") $
  La coppia massima e la sovraccaricabilità risultano infine:
  $ C_"max" = (3 (R'_r / s_(C_"max")) I_(C_"max")^2) / Omega_s = 77.02 #u("Nm") arrow.r.double C_"max" / C_N = 77.02 / 61.62 = 1.2499 $
]

#nota-esame(titolo: "Quiz d'esame")[
  - *89.* La coppia motrice di un motore ad induzione che opera alla velocità di sincronismo è: → _Nulla_;
  - *98.* Una macchina asincrona trifase opera da generatore a $1525 "rpm"$. Frequenza di alimentazione e numero di poli? → _$50 "Hz"$ e $2$ paia poli_;
  - *99.* Motore asincrono trifase $400 "V"$ ($Y$) / $230 "V"$ ($Delta$), alimentato a triangolo a tensione nominale, assorbe $100 "A"$ allo spunto. Corrente con avviamento stella-triangolo? → _$33.3 "A"$_;
]
