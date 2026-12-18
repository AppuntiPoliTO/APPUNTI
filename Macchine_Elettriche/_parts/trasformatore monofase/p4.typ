#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Determinazione sperimentale dei parametri

I quattro parametri del circuito equivalente a L ($R_"fe"$, $X_m$, $R_"cc"$, $X_"cc"$) si determinano dai dati di targa mediante tre prove convenzionali che non richiedono carico esterno: misura della resistenza degli avvolgimenti, prova a vuoto e prova in cortocircuito.

=== Misura della resistenza degli avvolgimenti

Le resistenze $R_1$ e $R_2$ si misurano con metodo volt-amperometrico in *corrente continua* su un avvolgimento alla volta ($R_"avv" = V_"prova" \/ I_"prova"$), evitando così l'intervento delle reattanze in alternata. La prova si esegue #ipotesi[a macchina fredda] (avvolgimenti a temperatura ambiente $theta_"amb"$) con una corrente inferiore a quella nominale (al più $10\%$–$20\%$ di $I_N$, spesso $< 1\%$: al $10\%$ di $I_N$ le perdite Joule sono l'$1\%$ di quelle nominali) per impedire il riscaldamento durante la misura. Questa prova consente di separare $R_1$ da $R_2$ e valutare l'effetto pelle rispetto alla misura in alternata.

=== Prova a vuoto

La *prova a vuoto* determina i parametri trasversali $R_"fe"$ (perdite nel ferro) e $X_m$, reattanza che modellizza il *flusso magnetizzante*. Si alimenta un avvolgimento alla tensione e frequenza nominali lasciando l'altro aperto: la prova può essere eseguita su uno qualsiasi dei due lati, scegliendo in pratica il lato a tensione minore per sicurezza e strumentazione. La prova si effettua alimentando tramite un *variatore di tensione (Variac)* e misurando sul lato alimentato tensione $V_(1 "prova") = V_(1 N)$ (voltmetro), corrente $I_(1 0)$ (amperometro) e potenza attiva $P_0$ (wattmetro); un secondo voltmetro sul lato aperto rileva $V_(2 0)$ per verificare $t = V_(1 N) \/ V_(2 0)$.

#figrid(
  [
    Variando $V_(1 "prova")$ si rilevano gli andamenti di $I_(1 0)$ e $P_0$. A tensione nominale risultano tipicamente $I_(0 \%) = 2\%$–$5\%$ di $I_(1 N)$ e $P_(0 \%) = 1\%$–$3\%$ di $S_N$. Superando $V_(1 N)$ il nucleo magnetico satura: la permeabilità $mu$ cala più che linearmente, la riluttanza $cal(R)$ aumenta, $L_m$ crolla e la corrente magnetizzante $I_m = V_1 \/ (omega L_m)$ cresce bruscamente con forte distorsione armonica (terza e quinta armonica), rischiando di superare i limiti termici anche a vuoto.
  ],
  [
    #include "../../figs/sorgenti-c3-p4-01.typ" /* figura sorgenti-c3-p4-01, pagina 11: Grafico cartesiano dei risultati della prova a vuoto: in ascissa V_(1 prova) [V] con tacca */
  ],
)

Poiché $I_(1 0)$ è piccola rispetto a $I_(1 N)$ e al secondario aperto $I_2 = 0$, #ipotesi[i parametri longitudinali sono trascurabili]: caduta su $overline(Z)_1$ e perdite Joule primarie risultano trascurabili e $P_0$ coincide con le perdite nel ferro. Il circuito si riduce al parallelo $R_"fe" parallel j X_m$ sottoposto a $V_(1 N)$; con $S_0 = V_(1 N) I_(1 0)$, $Q_0 = sqrt(S_0^2 - P_0^2)$ e $cos phi_0 = P_0 \/ S_0$ si ottiene:
$ R_"fe" = V_(1 N)^2 / P_0 = V_(1 N) / (I_(1 0) cos phi_0) , quad X_m = V_(1 N)^2 / Q_0 = V_(1 N) / (I_(1 0) sin phi_0) $

Esprimendo i risultati in forma percentuale, $I_(0 \%) = (I_(0, "lato") \/ I_(N, "lato")) dot 100$ e $P_(0 \%) = (P_0 \/ S_N) dot 100$, i valori risultano indipendenti dal lato alimentato: denormalizzando rispetto al lato desiderato si calcolano direttamente $R_"fe"$ e $X_m$ su quel lato.

#nota-attenzione(titolo: "Attenzione — Modello parallelo e precisione numerica")[
  A vuoto il circuito è un parallelo a tensione nota: si usano $R_"fe" = V_(1 N)^2 \/ P_0$ e $X_m = V_(1 N)^2 \/ Q_0$ (mai $P_0 \/ I_(1 0)^2$, valida solo per il ramo serie in cortocircuito). Nei calcoli su $R_"cc"$ e $X_"cc"$ occorre mantenere almeno quattro cifre significative per evitare errori rilevanti sulle perdite.
]

=== Prova in cortocircuito e riporto in temperatura

La *prova in cortocircuito* determina i parametri serie $R_"cc"$ e $X_"cc"$. Si cortocircuita un avvolgimento e si alimenta l'altro con una #ipotesi[tensione ridotta] $V_"cc"$ (tipicamente $5\%$–$15\%$ di $V_N$) fino a raggiungere la corrente nominale in entrambi gli avvolgimenti; si alimenta tramite *Variac* con sezione di misura (voltmetro, amperometro, wattmetro) sul solo lato alimentato, di norma dal lato ad alta tensione per operare con corrente minore e tensione comunque bassa (in laboratorio, per macchine MT/BT come $10 "kV" \/ 400 "V"$, si può preferire anche il lato BT per ragioni di sicurezza e strumentazione). La caratteristica tensione-corrente è lineare, poiché $R_"cc"$ è lineare a temperatura fissata e i flussi dispersi in aria non saturano.

Essendo $V_"cc" << V_N$, flusso nel nucleo, corrente a vuoto ($I_m$, $I_"fe"$) e perdite nel ferro sono trascurabili: il ramo trasversale $overline(Z)_0$ si considera aperto e $P_"cc"$ coincide con le perdite Joule nominali. Riferendo i parametri al secondario (con $S_"cc" = V_(2 "cc") I_(2 N)$, $Q_"cc" = sqrt(S_"cc"^2 - P_"cc"^2)$ e $cos phi_"cc" = P_"cc" \/ S_"cc"$):
$ R''_"cc" = P_"cc" / I_(2 N)^2 = V_(2 "cc") / I_(2 N) cos phi_"cc" , quad X''_"cc" = Q_"cc" / I_(2 N)^2 = V_(2 "cc") / I_(2 N) sin phi_"cc" = R''_"cc" tan phi_"cc" $

Anche i valori percentuali di cortocircuito sono indipendenti dal lato di prova:
$ v_"cc" % = V_(1 "cc") / V_(1 N) dot 100 = V_(2 "cc") / V_(2 0) dot 100 , quad P_"cc" % = P_"cc" / S_N dot 100 , quad cos phi_"cc" = (P_"cc" %) / (v_"cc" %) $

Poiché la misura DC e la prova in cortocircuito avvengono a freddo ($theta_"amb"$), $R_"cc"$ e $P_"cc"$ vanno riportate alla temperatura di lavoro (o allo standard $75 degree "C"$) secondo la legge della resistività del rame:
$ R (theta_2) = R (theta_1) (234.5 + theta_2) / (234.5 + theta_1) $

#nota-metodo(titolo: "Procedura — Parametri del circuito a L dalle prove")[
  + Dai dati di targa calcolare $t = V_(1 N) \/ V_(2 N)$, $I_(1 N) = S_N \/ V_(1 N)$ e $I_(2 N) = S_N \/ V_(2 N)$.
  + Dalla prova a vuoto (a tensione nominale) ricavare $I_(1 0)$ e $P_0$, quindi $Q_0 = sqrt((V_(1 N) I_(1 0))^2 - P_0^2)$, $R_"fe" = V_(1 N)^2 \/ P_0$ e $X_m = V_(1 N)^2 \/ Q_0$ al primario.
  + Dalla prova in cortocircuito (a corrente nominale) ricavare $V_(2 "cc") = (v_"cc" % \/ 100) V_(2 0)$ e $P_"cc" = (P_"cc" % \/ 100) S_N$, quindi $R''_"cc" = P_"cc" \/ I_(2 N)^2$ e $X''_"cc" = R''_"cc" tan (arccos (cos phi_"cc"))$ al secondario (con $cos phi_"cc" = P_"cc" % \/ v_"cc" %$).
  + Se richiesto, riportare $R''_"cc"$ alla temperatura di esercizio con $(234.5 + theta_2) \/ (234.5 + theta_1)$.
]

== Caduta di tensione da vuoto a carico

La *caduta di tensione da vuoto a carico* è la differenza scalare tra il modulo della tensione secondaria a vuoto e quello a carico, misurabili con un voltmetro:
$ Delta V = |overline(V)_(2 0)| - |overline(V)_2| != |overline(V)_(2 0) - overline(V)_2| = |Delta overline(V)| $
Essa non coincide quindi con il modulo del fasore caduta $Delta overline(V) = overline(Z)''_"cc" overline(I)_2$.

#figrid(
  [
    Nel circuito a L con impedenza di cortocircuito al secondario vale $overline(V)_(2 0) = overline(V)_2 + R''_"cc" overline(I)_2 + j X''_"cc" overline(I)_2$. Riportando $O P = O D = V_(2 0)$ su $overline(V)_2$, la caduta esatta è $A D$. Proiettando ortogonalmente $P$ in $C$ su $O D$ e #ipotesi[trascurando $C D$] (valido per $Delta V < 10\%$–$15\%$ e $cos phi_2 > 0.8$–$0.9$), si ottiene $Delta V approx A C = A B + B C$:
    $ Delta V approx I_2 (R''_"cc" cos phi_2 + X''_"cc" sin phi_2) $
  ],
  [
    #include "../../figs/sorgenti-c3-p4-02.typ"/* figura sorgenti-c3-p4-02, pagina 32: Diagramma fasoriale per il calcolo approssimato della caduta di tensione da vuoto a carico */
  ],
)

Con $R''_"cc" = Z''_"cc" cos phi_"cc"$, $X''_"cc" = Z''_"cc" sin phi_"cc"$ e il *fattore di carico* $alpha = I_2 \/ I_(2 N)$, dividendo per $V_(2 0)$ si ottiene la forma percentuale:
$ Delta V_% = v_"cc" % dot alpha (cos phi_"cc" cos phi_2 + sin phi_"cc" sin phi_2) $

Per un carico *induttivo* ($cos phi_2 > 0$, $sin phi_2 > 0$) risulta sempre $Delta V > 0$, quindi $V_2 < V_(2 0)$ (a corrente nominale $Delta V$ è dell'ordine di pochi percento di $V_(2 N)$). Per un carico *capacitivo* ($cos phi_2 > 0$, $sin phi_2 < 0$) il termine $X''_"cc" sin phi_2$ è negativo: $Delta V$ può annullarsi o diventare negativa, per cui la tensione secondaria a carico può superare la tensione nominale $V_(2 N)$. La formula approssimata si usa quando sono noti corrente (o potenza) e $cos phi_2$ del carico; se è nota l'impedenza $overline(Z)_c$, si risolve direttamente il circuito a L.

#esempio-esame[Trasformatore monofase: prova in cortocircuito e funzionamento a carico][
  Trasformatore monofase da $S_N = 10 "kVA"$, $V_(1 N) = 400 "V"$ ($50 "Hz"$), $V_(2 N) = V_(2 0) = 230 "V"$; dalla prova in cortocircuito a corrente nominale: $v_"cc" % = 6\%$, $P_"cc" % = 3\%$. Alimentato a $V_1 = 390 "V"$, alimenta un carico ad impedenza costante di targa $P_(N, c) = 6 "kW"$, $cos phi_c = 0.6$ (induttivo), $V_(N, c) = 220 "V"$. Nel circuito a L al secondario, determinare:

  #lead[*a) Parametri di cortocircuito.*] Da $I_(2 N) = S_N \/ V_(2 0) = 43.4783 #u("A")$, $P_"cc" = 0.03 S_N = 300 #u("W")$ e $cos phi_"cc" = P_"cc" % \/ v_"cc" % = 0.5$:
  $ R''_"cc" = P_"cc" / I_(2 N)^2 = 0.1587 #u("Ω") , quad X''_"cc" = R''_"cc" tan (arccos (0.5)) = 0.2749 #u("Ω") $

  #lead[*b) Impedenza del carico.*] Con $I_(N, c) = P_(N, c) \/ (V_(N, c) cos phi_c) = 45.4545 #u("A")$:
  $ R_c = P_(N, c) / I_(N, c)^2 = 2.9040 #u("Ω") , quad X_c = R_c tan (arccos (0.6)) = 3.8720 #u("Ω") $

  #lead[*c) Corrente erogata.*] Con $t = V_(1 N) \/ V_(2 0) = 1.7391$ e $E_2 = V_1 \/ t = 224.25 #u("V")$:
  $ I_2 = (V_1 \/ t) / sqrt((R''_"cc" + R_c)^2 + (X''_"cc" + X_c)^2) = 43.50 #u("A") $

  #lead[*d) Tensione sul carico e e) potenza resa.*] Con $Z_c = sqrt(R_c^2 + X_c^2) = 4.8400 #u("Ω")$:
  $ V_2 = Z_c I_2 = 210.54 #u("V") , quad P_2 = V_2 I_2 cos phi_c = 5495 #u("W") = 5.495 #u("kW") $

  #lead[*f) Corrente primaria con cortocircuito al secondario ($V_1 = 390 "V"$).*] Trascurando $I_(1 0)$ e ponendo $overline(Z)_c = 0$:
  $ I_(2 "cto") = (V_1 \/ t) / sqrt((R''_"cc")^2 + (X''_"cc")^2) = 706.52 #u("A") , quad I_(1 "cto") = I_(2 "cto") / t = 406.25 #u("A") $
]

#nota-esame(titolo: "Quiz d'esame")[
  - *38.* La tensione al secondario di un trasformatore monofase reale a cui è collegato un carico: → _può essere superiore alla tensione nominale $V_(2 N)$_;
  - *48.* Durante la prova a vuoto quali semplificazioni si possono assumere? → _parametri longitudinali trascurabili_;
  - *95.* In un trasformatore, la reattanza determinabile con la prova a vuoto modellizza: → _il flusso magnetizzante_.
]
