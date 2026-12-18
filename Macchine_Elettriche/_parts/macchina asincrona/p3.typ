#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Prove di caratterizzazione del circuito equivalente

I parametri del circuito equivalente monofase si determinano sperimentalmente tramite tre prove: misura in corrente continua della resistenza di statore, prova a rotore bloccato e prova a vuoto. Indipendentemente dal collegamento effettivo dello statore (stella o triangolo), i parametri ottenuti si riferiscono sempre a un *circuito equivalente a stella* con le medesime prestazioni ai morsetti.

=== Misura in corrente continua della resistenza di statore

La resistenza di fase $R_s$ si misura con metodo volt-amperometrico in c.c. tra due morsetti di statore a temperatura ambiente $theta_c$ e si riporta alla temperatura di riferimento $theta_"rif" = 75 degree "C"$ tramite il fattore termico del rame:
$ R_s = 0.5 dot V_"dc" / I_"dc", quad K_"rif" = (234.5 + theta_"rif") / (234.5 + theta_c) $
La relazione $R_s = 0.5 \, V_"dc" \/ I_"dc"$ vale per entrambi i collegamenti statorici: a stella la resistenza vista tra due morsetti è $2 R_s$, mentre a triangolo è $(2 \/ 3) R_Delta$, sicché $0.5 dot (2 \/ 3) R_Delta = R_Delta \/ 3$ fornisce comunque la resistenza di fase della *stella equivalente*.

=== Prova a rotore bloccato

Le prove in c.a. (rotore bloccato e vuoto) si eseguono con alimentatore trifase regolabile, voltmetro concatenato, amperometro di linea e due wattmetri in *inserzione Aaron* per la misura della potenza attiva trifase. Con rotore bloccato ($s = 1$), lo statore è alimentato a frequenza nominale con tensione ridotta $V_(s "cc")$ tale da imporre la corrente nominale $I_(s "cc") = I_(s N)$. #ipotesi[Poiché la tensione ridotta rende trascurabili le perdite nel ferro e $X_m >> |overline(Z)_s + overline(Z)'_r|$, il ramo trasversale si trascura], riducendo il circuito alla serie $R_"cc" = R_s + R'_r$ e $X_"cc" = X_(d s) + X'_(d r)$. Da potenza attiva $P_"cc"$, corrente $I_(s "cc")$ e tensione stellata $V_(s "cc") = V_("cc, conc") \/ sqrt(3)$ si ricavano:
$ R_"cc" = P_"cc" / (3 I_(s "cc")^2), quad S_"cc" = 3 V_(s "cc") I_(s "cc"), quad Q_"cc" = sqrt(S_"cc"^2 - P_"cc"^2), quad X_"cc" = Q_"cc" / (3 I_(s "cc")^2) $
Nota $R_s$, si ottiene $R'_r = R_"cc" - R_s$; in mancanza di dati costruttivi si assume $X_(d s) = X'_(d r) = 0.5 dot X_"cc"$. Stimata la temperatura media di prova $theta_c$, si riportano a $theta_"rif" = 75 degree "C"$ le grandezze resistive — $R_"cc" (theta_"rif") = K_"rif" R_"cc" (theta_c)$, $P_"cc" (theta_"rif") = K_"rif" P_"cc" (theta_c)$ e $V_(s "cc") (theta_"rif") = I_(s "cc") sqrt(X_"cc"^2 + R_"cc" (theta_"rif")^2)$ — mentre $X_"cc"$ resta invariata.

=== Prova a vuoto e separazione delle perdite

Con albero libero e alimentazione a frequenza nominale, la macchina ruota quasi al sincronismo ($s approx 0$, $overline(I)'_(r 0) approx 0$), permettendo di ricavare $R_"fe"$ e $X_m$. Si misurano $I_(s 0)$ e $P_0$ a tensione decrescente dal $110%$ di quella nominale fino a $V_(s 0, "min")$, sotto la quale la corrente risale perché il motore perde il sincronismo.

La potenza a vuoto copre le perdite Joule di statore $P_(j s 0) = 3 R_s I_(s 0)^2$, le perdite nel ferro $P_"fe"$ (crescenti con la tensione) e le perdite meccaniche $P_"av"$ (costanti a $s approx 0$). Dalla curva $P_"fe" + P_"av" = P_0 - 3 R_s I_(s 0)^2$ in funzione di $V_(s 0)$, estrapolata fino a $V_(s 0) = 0$, si legge $P_"av"$ e si ricava $P_("fe", N) = P_(0, N) - P_(j s 0, N) - P_"av"$.

#fig-safe(include "../../figs/sorgenti-c8-p3-01.typ", max-h: 7.5cm, caption: [Separazione grafica delle perdite meccaniche $P_"av"$ e delle perdite nel ferro $P_("fe", N)$ dalla curva $P_"av" + P_"fe"$ in funzione della tensione di prova a vuoto $V_(s 0)$.])

Con $V_(s N, "fase") = V_(s N) \/ sqrt(3)$ e $cos phi_0 = P_(0, N) \/ (3 V_(s N, "fase") I_(s 0, N))$, la caduta statorica non è trascurabile: $overline(E)_(s 0, N) = overline(V)_(s N, "fase") - (R_s + j X_(d s)) overline(I)_(s 0, N)$, di modulo $E_(s 0, N) = sqrt(A^2 + B^2)$ con $A = V_(s N, "fase") - (R_s cos phi_0 + X_(d s) sin phi_0) I_(s 0, N)$ e $B = (X_(d s) cos phi_0 - R_s sin phi_0) I_(s 0, N)$. I parametri trasversali (da valutare a tensione nominale poiché saturazione magnetica riduce $R_"fe"$ e soprattutto $X_m$ al crescere della tensione) risultano:
$ R_"fe" = (3 E_(s 0, N)^2) / P_("fe", N), quad I_"fe" = E_(s 0, N) / R_"fe", quad I_m = sqrt(I_(s 0, N)^2 - I_"fe"^2), quad X_m = E_(s 0, N) / I_m $

== Prova a carico e rendimento

La prova a carico verifica la potenza di targa e determina il rendimento $eta = P_"utile" \/ P_"ass"$ accoppiando l'albero a un freno regolabile con torsiometro e sensore di velocità. Portato il motore a regime termico in condizioni nominali, si varia rapidamente la coppia resistente per rilevare grandezze elettriche e meccaniche (nei motori industriali il rendimento massimo si colloca in genere intorno a $3 \/ 4$ del carico nominale e cresce con la taglia). Nel bilancio energetico reale intervengono anche le *perdite addizionali* $P_"add"$ (dovute alle armoniche spaziali del campo al traferro e non presenti nel circuito equivalente):
$ eta = P_"utile" / (P_"utile" + P_(j s) + P_(j r) + P_"fe" + P_"av" + P_"add") $
con $P_"fe"$ e $P_"av"$ assunte costanti e pari ai valori a vuoto, e $P_"add"$ ottenuta per differenza.

#esempio-esame[Motore asincrono a 6 poli — prove a vuoto e a carico][
  Motore asincrono trifase a $2 p = 6$ poli ($V_(s N) = 380 "V"$, $f_N = 50 "Hz"$): a carico nominale $P_("ass", N) = 23.2 "kW"$, $cos phi_N = 0.88$, $n_(r N) = 960 "rpm"$; a vuoto $P_0 = 1.1 "kW"$, $I_(s 0) = 13.5 "A"$, $P_"av" = P_0 \/ 3$; in c.c. tra due fasi dello statore a stella $I_"dc" = 1 "A"$, $V_"dc" = 0.54 "V"$. Assumendo $P_"fe"$ costante tra vuoto e carico nominale:

  #lead[*a) Corrente nominale:*]
  $ I_(s N) = P_("ass", N) / (sqrt(3) V_(s N) cos phi_N) = (23.2 dot 10^3) / (sqrt(3) dot 380 dot 0.88) = 40.06 #u("A") $

  #lead[*b) Resistenza di statore:*] $R_s = 0.5 dot V_"dc" / I_"dc" = 0.5 dot 0.54 / 1 = 0.27 #u("Ω")$.

  #lead[*c) Perdite Joule di rotore nominali:*] dalla prova a vuoto si hanno $P_"av" = P_0 \/ 3 = 366.7 #u("W")$, $P_(j s 0) = 3 R_s I_(s 0)^2 = 3 dot 0.27 dot 13.5^2 = 147.6 #u("W")$ e $P_"fe" = P_0 - P_"av" - P_(j s 0) = 585.7 #u("W")$. Con $p = 3$, $n_s = 60 f_N \/ p = 1000 #u("rpm")$ e $s_N = (n_s - n_(r N)) \/ n_s = 0.04$, la potenza al traferro e le perdite rotoriche valgono:
  $ P_t = P_("ass", N) - 3 R_s I_(s N)^2 - P_"fe" = 23200 - 3 dot 0.27 dot 40.055^2 - 585.7 = 21.315 #u("kW") $
  $ P_(j r N) = s_N P_t = 0.04 dot 21315 = 852.6 #u("W") $

  #lead[*d) Potenza nominale:*] $P_N = P_t - P_(j r N) - P_"av" = 21315 - 852.6 - 366.7 = 20.10 #u("kW")$.

  #lead[*e) Coppia nominale:*] con $Omega_(r N) = pi n_(r N) \/ 30 = 100.53 #u("rad/s")$, $C_N = P_N \/ Omega_(r N) = 20095 \/ 100.53 = 199.89 #u("N·m")$.

  #lead[*f) Rendimento nominale:*] $eta_N = P_N \/ P_("ass", N) = 20095 \/ 23200 = 0.8662 = 86.62%$.

  #lead[*g) Coppia a vuoto:*] con $s_0 approx 0$ ($Omega_s = pi n_s \/ 30 = 104.72 #u("rad/s")$), $C_0 = P_"av" \/ Omega_s = 366.7 \/ 104.72 = 3.50 #u("N·m")$.
]
