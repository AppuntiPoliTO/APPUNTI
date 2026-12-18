#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Bilancio di potenza e coppia elettromagnetica

Nel circuito equivalente monofase dell'asincrono, la corrente a vuoto $I_0$ vale il $30% - 60%$ di $I_N$ per la presenza del traferro: non è quindi lecito spostare il ramo trasversale ai morsetti di ingresso (circuito a L).

La potenza attiva assorbita dallo statore trifase è $P_s = 3 V_(s, "fase") I_s cos phi_s = sqrt(3) V_s I_s cos phi_s$, con $V_s$ tensione concatenata e $I_s$ corrente di linea. Detratte le perdite Joule statoriche $P_(j s) = 3 R_s I_s^2$ e le perdite nel ferro di statore $P_"fe" = 3 E_s^2 \/ R_"fe"$, si ottiene la *potenza trasmessa al traferro* $P_t$:
$ P_t = P_s - P_(j s) - P_"fe" = 3 R'_r / s (I'_r)^2 $
#ipotesi[Allo scorrimento nominale ($s_N approx 3% - 5%$) le perdite nel ferro di rotore sono piccole e trascurabili rispetto a quelle di statore], poiché la frequenza rotorica vale $f_r = s f << f$.

Sul rotore, la resistenza $R'_r \/ s = R'_r + R'_r (1 - s) \/ s$ ripartisce $P_t$ linearmente con lo scorrimento tra *perdite Joule rotoriche* $P_(j r)$ e *potenza elettromeccanica convertita* $P_m$:
$ P_(j r) = 3 R'_r (I'_r)^2 = s P_t, quad P_m = 3 R'_r (1 - s) / s (I'_r)^2 = (1 - s) P_t $
A rotore bloccato ($s = 1$) tutta $P_t$ si dissipa nel rotore ($P_(j r) = P_t$, $P_m = 0$). Essendo la velocità rotorica $Omega = (1 - s) Omega_s$, la *coppia elettromagnetica* convertita vale:
$ C_m = P_m / Omega = ((1 - s) P_t) / ((1 - s) Omega_s) = P_t / Omega_s = 3 / Omega_s dot R'_r / s (I'_r)^2 $
La coppia $C_m$ è quindi proporzionale a $P_t$ tramite la costante $Omega_s = omega \/ p$, indipendentemente dalla velocità del rotore ($P_t = C_m Omega_s$).

#nota-attenzione(titolo: "Attenzione — Potenza al traferro e perdite a vuoto")[
  La coppia elettromagnetica è $C_m = P_t \/ Omega_s$ (non $P_m \/ Omega_s$ né $P_t \/ Omega$). Inoltre $P_"fe"$ è alimentata dallo statore a monte del traferro e non genera coppia frenante a vuoto: la coppia residua a vuoto compensa le sole perdite meccaniche $P_"av"$.
]

Nel funzionamento da motore, detratte le *perdite meccaniche di attrito e ventilazione* $P_"av"$, la potenza e la coppia utili all'albero sono $P_u = P_m - P_"av"$ e $C_u = C_m - C_"av"$. Nei dati di targa, la potenza nominale $P_N$ è la potenza utile continuativa all'albero (servizio S1): $P_N = C_N Omega_N = eta_N sqrt(3) V_(s N) I_(s N) cos phi_N$.

#fig-safe(include "../../figs/me-c8-p2-03.typ", caption: [Diagramma di flusso delle potenze nella macchina asincrona in funzionamento da motore, con i rispettivi rami di perdita.])

#nota-metodo(titolo: "Procedura — Bilancio di potenza dell'asincrono")[
  + Calcolare $P_s = sqrt(3) V_s I_s cos phi_s$ e ricavare la potenza al traferro $P_t = P_s - P_(j s) - P_"fe"$.
  + Ripartire $P_t$ sul rotore: $P_(j r) = s P_t$ e $P_m = (1 - s) P_t$.
  + Calcolare la coppia elettromagnetica $C_m = P_t \/ Omega_s$ (con $Omega_s = 2 pi f \/ p$).
  + Sottrarre $P_"av"$ per ottenere $P_u = P_m - P_"av"$, $C_u = P_u \/ Omega$ e rendimento $eta = P_u \/ P_s$.
]

== Equivalente di Thevenin e caratteristica meccanica

Per ricavare $C_m (s)$ a tensione e frequenza impresse, sostituiamo il circuito a monte del traferro ($overline(Z)_s = R_s + j X_(d s)$ e $overline(Z)_0 = j R_"fe" X_m \/ (R_"fe" + j X_m)$) con il generatore equivalente di Thevenin:
$ overline(V)_"eq" = overline(Z)_0 / (overline(Z)_s + overline(Z)_0) overline(V)_(s, "fase"), quad overline(Z)_"eq" = (overline(Z)_s overline(Z)_0) / (overline(Z)_s + overline(Z)_0) = R_"eq" + j X_"eq" $

#figrid(
  [
    Dal circuito equivalente di Thevenin visto dal traferro, il modulo della corrente rotorica in funzione dello scorrimento risulta:
    $ I'_r (s) = V_"eq" / sqrt((R_"eq" + R'_r / s)^2 + (X_"eq" + X'_(d r))^2) $
    e si annulla al sincronismo ($s = 0$), dove la resistenza $R'_r \/ s$ diverge.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c8-p2-01.typ") /* figura sorgenti-c8-p2-01, pagina 13: Circuito equivalente monofase di Thevenin della macchina asincrona: generatore di tensione */
  ],
)

Sostituendo $I'_r (s)$ e $Omega_s = omega \/ p$ in $C_m = P_t \/ Omega_s$ si ottiene la *caratteristica coppia-scorrimento*:
$ C_m (s) = (3 p) / omega dot (R'_r / s) / ((R_"eq" + R'_r / s)^2 + (X_"eq" + X'_(d r))^2) V_"eq"^2 $
A tensione e frequenza costanti, $C_m$ ha lo stesso segno di $s$, si annulla al sincronismo ($s = 0$, $Omega = Omega_s$, *coppia motrice nulla*) e per $s -> infinity$, ed è proporzionale a $V_"eq"^2$ (un calo del $10%$ di $V_s$ riduce la coppia di circa il $20%$). Per $s -> 0$ la caratteristica è *lineare* ($C_m approx (3 p \/ omega) (V_"eq"^2 \/ R'_r) s$), mentre per $s -> infinity$ decresce come $1 \/ s$. Ribaltando l'asse degli scorrimenti si ottiene la caratteristica meccanica $C_m (Omega)$ con i tre regimi di funzionamento.

#fig-safe(include "../../figs/sorgenti-c8-p2-02.typ", caption: [Caratteristica meccanica $C_m (Omega)$ della macchina asincrona e regimi di funzionamento.]) /* figura sorgenti-c8-p2-02, pagina 18: Caratteristica coppia-velocità C_m (Omega) della macchina asincrona: asse orizzontale velo */

- *Motore (iposincrono, $0 < Omega < Omega_s$, $0 < s < 1$)*: $C_m > 0$, la macchina assorbe potenza elettrica ed eroga potenza meccanica. A vuoto senza perdite $s = 0$; per vincere $P_"av"$ si ha $s_0 approx 0.001$. In condizioni nominali opera nel tratto lineare ($s_N approx 3% - 5%$, es. $1450 "rpm"$ per $n_s = 1500 "rpm"$).
- *Generatore o frenatura rigenerativa (ipersincrono, $Omega > Omega_s$, $s < 0$)*: trascinato oltre il sincronismo, il rotore ha scorrimento e coppia negativi e cede potenza elettrica alla rete (es. a $1525 "rpm"$ da generatore si opera appena sopra $n_s = 1500 "rpm"$, cioè $f = 50 "Hz"$ e $p = 2$ paia poli).
- *Freno in controcorrente ($Omega < 0$, $s > 1$)*: il rotore gira contro il campo rotante e tutta la potenza (elettrica e meccanica) è dissipata in calore nel rotore.

=== Coppia massima e scorrimento critico

La coppia massima $C_"max"$ si ha per massimo trasferimento di potenza al traferro (adattamento d'impedenza, equivalente a $dif C_m \/ dif s = 0$). #ipotesi[Assumendo $X_"eq" approx X_(d s)$ e $R_"eq" << X_(d t) = X_(d s) + X'_(d r)$] (reattanza di dispersione totale), lo *scorrimento critico* e la *coppia massima* risultano:
$ s_(C_"max") = plus.minus R'_r / sqrt(R_"eq"^2 + (X_"eq" + X'_(d r))^2) approx plus.minus R'_r / X_(d t), quad C_"max" approx (3 p) / omega dot V_"eq"^2 / (2 X_(d t)) $
Così $s_(C_"max")$ è proporzionale a $R'_r$, mentre $C_"max"$ dipende inversamente da $X_(d t)$ ed è indipendente da $R'_r$. Il rapporto $C_"max" \/ C_N$ (*sovraccaricabilità*, tipicamente $1.5 - 2.5$) misura il margine di carico: il punto di equilibrio $C_m (Omega) = C_r (Omega)$ è *stabile* quando $(dif C_r) \/ (dif Omega) > (dif C_m) \/ (dif Omega)$ (soddisfatto nel tratto $0 < s < s_(C_"max")$ a pendenza negativa); oltre $C_"max"$ il rotore perde il passo e si ferma.

#fig-safe(include "../../figs/me-c8-p2-04.typ", caption: [Famiglia di caratteristiche meccaniche $C_m (Omega)$ al variare di $R'_r$ (sinistra: $C_"max"$ costante, $s_(C_"max") prop R'_r$) e di $V_s$ (destra: $s_(C_"max")$ costante, $C_m prop V_s^2$).])

== Spunto e metodi di avviamento

Allo spunto ($s = 1$, $Omega = 0$), il motore sviluppa coppia non nulla ed è *autoavviante*:
$ I'_r |_(s = 1) = V_"eq" / sqrt((R_"eq" + R'_r)^2 + (X_"eq" + X'_(d r))^2), quad C_"avv" = (3 p) / omega dot (R'_r V_"eq"^2) / ((R_"eq" + R'_r)^2 + (X_"eq" + X'_(d r))^2) $
Poiché a carico nominale $R'_r \/ s_N approx (20 - 33) R'_r$, allo spunto l'impedenza è molto bassa e la corrente raggiunge $5 - 10$ volte $I_N$ (con $P_(j r) = P_t$). Per non far intervenire le protezioni di rete sulle grandi macchine si usano:
- *Impedenze temporanee*: reattanze in serie allo statore o resistenze rotoriche (solo rotore avvolto), escluse a regime.
- *Avviamento stella-triangolo ($Y \/ Delta$)*: un motore previsto per funzionare a triangolo ($Delta$) viene avviato a stella ($Y$) e commutato a $Delta$ dopo lo spunto. A parità di tensione di linea $V_s$, il collegamento $Y$ riduce la tensione di fase di $sqrt(3)$ e triplica l'impedenza vista dalla rete: sia la corrente di linea sia la coppia allo spunto si riducono a $1 \/ 3$ (es. da $100 "A"$ a $33.3 "A"$).
- *Softstarter*: convertitore c.a.-c.a. con tiristori (SCR) in antiparallelo che parzializza a rampa il valore efficace della tensione a frequenza costante, fino al bypass a regime.

=== Dati di targa e grado di protezione IP

La targa di un motore asincrono trifase riporta i dati nominali (servizio continuo S1), legati da $P_N = C_N Omega_N = eta_N sqrt(3) V_(s N) I_(s N) cos phi_N$:

#table(
  columns: (auto, 1fr, auto, 1fr),
  table.header([*Simbolo*], [*Grandezza*], [*Simbolo*], [*Grandezza*]),
  [$P_N$ ($"W"$, $"kW"$)], [Potenza meccanica utile all'albero], [$C_N$ ($"N·m"$)], [Coppia utile nominale ($P_N \/ Omega_N$)],
  [$V_(s N)$ ($"V"$)], [Tensione concatenata di statore ($Delta \/ Y$)], [$I_(s N)$ ($"A"$)], [Corrente di linea assorbita a $P_N$],
  [$f_N$ ($"Hz"$)], [Frequenza nominale di rete], [$eta_N$], [Rendimento nominale ($P_N \/ P_("ass", N)$)],
  [$n_N$ ($"rpm"$)], [Velocità rotorica a carico nominale], [$cos phi_N$], [Fattore di potenza ai morsetti a $P_N$],
)

Sulla targa compaiono inoltre la *classe di isolamento* (es. F o H) e il *grado di protezione IP* (*Ingress Protection*), formato da due cifre: la *prima cifra* ($0$–$6$) indica la protezione contro l'ingresso di corpi solidi e polveri (es. $5$ = protetto contro la polvere, $6$ = ermetico), mentre la *seconda cifra* ($0$–$8$) indica la protezione contro i liquidi (es. $4$ = spruzzi, $5$ = getti d'acqua, $7$–$8$ = immersione). I motori industriali standard sono tipicamente IP54 o IP55.

#esempio-esame[Motore asincrono a 8 poli — circuito equivalente e coppia massima][
  Un motore asincrono trifase a $8$ poli ($p = 4$), collegato a stella ($Y$), in condizioni nominali assorbe $I_s = 22.72 #u("A")$ e $P_s = 7743 #u("W")$ con $cos phi = 0.8944$, ruotando a $n = 1152 #u("rpm")$. Noti $R'_r = 0.2 #u("Ω")$, $f = 80 #u("Hz")$ e trascurando perdite statoriche, nel ferro e meccaniche (circuito monofase serie $X_(d t)$ e $R'_r \/ s$), determinare:

  #lead[*a) Reattanza di dispersione totale $X_(d t)$.*] Dalla potenza reattiva $Q_s = P_s tan(arccos(cos phi))$:
  $ Q_s = 7743 dot tan(arccos(0.8944)) = 3872.0 #u("var") quad => quad X_(d t) = Q_s / (3 I_s^2) = 3872.0 / (3 dot 22.72^2) = 2.5004 #u("Ω") $

  #lead[*b) Tensione concatenata di alimentazione $V_s$.*]
  $ V_s = P_s / (sqrt(3) I_s cos phi) = 7743 / (sqrt(3) dot 22.72 dot 0.8944) = 219.99 #u("V") $

  #lead[*c) Potenza trasmessa al traferro $P_t$.*] Trascurando le perdite di statore: $P_t = P_s = 7743 #u("W")$.

  #lead[*d) Coppia nominale $C_N$.*] Con $n_s = 60 f \/ p = 60 dot 80 \/ 4 = 1200 #u("rpm")$ ($Omega_s = (pi \/ 30) n_s = 125.66 #u("rad/s")$) e $P_"av" = 0$:
  $ C_N = P_t / Omega_s = 7743 / ((pi / 30) dot 1200) = 61.62 #u("N·m") $

  #lead[*e) Scorrimento di coppia massima $s_(C_"max")$.*] $s_(C_"max") = R'_r \/ X_(d t) = 0.2 \/ 2.5004 = 0.0800$.

  #lead[*f) Rapporto $C_"max" \/ C_N$.*] Corrente e coppia allo scorrimento critico valgono:
  $ I_(C_"max") = (V_s / sqrt(3)) / sqrt(X_(d t)^2 + (R'_r / s_(C_"max"))^2) = 35.92 #u("A"), quad C_"max" = 3 (R'_r / s_(C_"max")) I_(C_"max")^2 / Omega_s = 77.01 #u("N·m") $
  da cui il rapporto di sovraccaricabilità $C_"max" \/ C_N = 77.01 \/ 61.62 = 1.2499 approx 1.25$.
]

#nota-esame(titolo: "Quiz d'esame")[
  - *89.* La coppia motrice di un motore ad induzione che opera alla velocità di sincronismo è: → _nulla_;
  - *98.* Una macchina asincrona trifase opera da generatore alla velocità di $1525 "rpm"$. Frequenza di alimentazione e numero di poli sono: → _$50 "Hz"$ e $2$ paia poli_;
  - *99.* Un motore asincrono trifase $400 "V" (Y) \/ 230 "V" (Delta)$, alimentato a triangolo a tensione nominale, assorbe $100 "A"$ allo spunto. Con avviamento stella-triangolo la corrente di spunto vale: → _$33.3 "A"$_.
]
