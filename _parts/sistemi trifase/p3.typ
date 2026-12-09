#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#domanda-esame(numero: 23)[Potenze di un carico trifase equilibrato ($P$, $Q$, $S$ in funzione di $V$, $I$ e dell'impedenza) e rifasamento trifase.]
== Potenze e rifasamento nei sistemi trifase

Un carico trifase senza neutro costituisce un *tripolo* con correnti di linea tali che $overline(I)_1 + overline(I)_2 + overline(I)_3 = 0$. Fissato un nodo di riferimento $O$, la *potenza complessa* assorbita è la somma dei contributi delle tre fasi:

$ overline(S) = overline(E)_1 overline(I)_1^* + overline(E)_2 overline(I)_2^* + overline(E)_3 overline(I)_3^* = P + j Q $

Scegliendo come riferimento il morsetto $3$, l'espressione si riduce a $overline(S) = overline(V)_(1 3) overline(I)_1^* + overline(V)_(2 3) overline(I)_2^*$; infatti, anche a carico squilibrato senza neutro, vale $sum overline(E)'_k overline(I)_k^* = sum (overline(E)_k - overline(V)_(O' O)) overline(I)_k^* = sum overline(E)_k overline(I)_k^*$ poiché $sum overline(I)_k = 0$. Per il teorema di Boucherot valgono sempre $P = P_1 + P_2 + P_3$ e $Q = Q_1 + Q_2 + Q_3$.

=== Potenza di un carico equilibrato

In una rete con #ipotesi[alimentazione simmetrica e carico equilibrato], le tre fasi hanno uguali valori efficaci di tensione e corrente e identico sfasamento $phi$. In un *carico a stella* ($overline(Z)_Y = R_Y + j X_Y$) ogni fase è sottoposta a $E = V \/ sqrt(3)$ ed è percorsa da $I$; in un *carico a triangolo* ($overline(Z)_Delta = R_Delta + j X_Delta$) ogni lato è sottoposto a $V$ ed è percorso da $I_f = I \/ sqrt(3)$. In entrambi i collegamenti le potenze attiva e reattiva coincidono:

$
  P &= 3 E I cos phi = 3 V I_f cos phi = sqrt(3) V I cos phi \
  Q &= 3 E I sin phi = 3 V I_f sin phi = sqrt(3) V I sin phi
$

La potenza complessa e la *potenza apparente* risultano pertanto:

$ overline(S) = sqrt(3) V I e^(j phi) = P + j Q, quad S = sqrt(P^2 + Q^2) = sqrt(3) V I $

In funzione dell'impedenza di fase, le potenze valgono:

- carico a stella ($overline(Z)_Y = R_Y + j X_Y$, corrente di linea $I$): $P = 3 R_Y I^2$, $Q = 3 X_Y I^2$, $S = 3 |overline(Z)_Y| I^2$;
- carico a triangolo ($overline(Z)_Delta = R_Delta + j X_Delta$, corrente di fase $I_f = I \/ sqrt(3)$): $P = 3 R_Delta I_f^2 = R_Delta I^2$, $Q = 3 X_Delta I_f^2 = X_Delta I^2$, $S = 3 |overline(Z)_Delta| I_f^2 = |overline(Z)_Delta| I^2$.

Poiché $overline(Z)_Delta = 3 overline(Z)_Y$ e $I_f^2 = I^2 \/ 3$, le due espressioni sono equivalenti. Per il metodo di Boucherot, note $P$, $Q$ e $V$ a una sezione, la corrente di linea è $I = sqrt(P^2 + Q^2) \/ (sqrt(3) V)$.

=== Rifasamento trifase

Per portare il fattore di potenza di un carico equilibrato induttivo da $cos phi$ a $cos phi' > cos phi$ (a parità di $P$ e $V$), si collega in parallelo al carico una terna equilibrata di condensatori che assorbe la potenza reattiva $Q_C = Q' - Q = P (tan phi' - tan phi) < 0$. Collegando i condensatori a stella ($E = V \/ sqrt(3)$) si ha $Q_C = -3 omega C_Y E^2 = -omega C_Y V^2$; collegandoli a triangolo (tensione concatenata $V$) si ha $Q_C = -3 omega C_Delta V^2$. Le capacità richieste valgono dunque:

$ C_Y = - Q_C / (omega V^2) = (P (tan phi - tan phi')) / (omega V^2), quad C_Delta = - Q_C / (3 omega V^2) = (P (tan phi - tan phi')) / (3 omega V^2) = C_Y / 3 $

Il collegamento a triangolo è preferito nella pratica perché richiede capacità pari a un terzo rispetto alla stella.

#nota-attenzione(titolo: "Attenzione — Potenza attiva nel rifasamento")[
  Il rifasamento non modifica la potenza attiva $P$ assorbita dal carico né la tensione $V$ ai suoi morsetti: riduce soltanto $Q' = P tan phi'$, la corrente di linea $I'$ e le perdite Joule lungo la linea.
]

#esempio-esame[Rifasamento e tensione a inizio linea][
  #grid(
    columns: (1.15fr, 0.85fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      Nel circuito trifase simmetrico ed equilibrato in figura ($V = 400 #u("V")$, $overline(Z)_l = (0.15 + j 0.05) #u("Ω")$, $overline(Z)_1 = (2 + j 3) #u("Ω")$, $f = 50 #u("Hz")$), calcolare: (a) il valore efficace $I_1$ della corrente assorbita dal carico $overline(Z)_1$; (b) la capacità $C_Delta$ di una terna di condensatori a triangolo che rifasa il carico $1$ a $cos phi' = 0.95$; (c) la tensione concatenata efficace $V_g$ a inizio linea con il carico rifasato.
    ],
    [
      #fig-safe(include "../../figs/slide-c5-p3-01.typ") /* figura slide-c5-p3-01, pagina 1: Mostrare lo schema pulito del circuito trifase dell'esercizio d'esame: a sinistra i tre ge */
    ],
  )

  _(a) Corrente $I_1$._ Sul carico equilibrato a stella agisce la tensione di fase $E_1 = V \/ sqrt(3)$, per cui:

  $ I_1 = (V \/ sqrt(3)) / (|overline(Z)_1|) = (400 \/ sqrt(3)) / sqrt(2^2 + 3^2) = 64.05 #u("A") $

  _(b) Capacità $C_Delta$._ Le potenze del carico $1$ valgono $P_1 = 3 R_1 I_1^2 = 24.62 #u("kW")$ e $Q_1 = 3 X_1 I_1^2 = 36.92 #u("kvar")$, con $tan phi_1 = 1.5$. Da $cos phi' = 0.95$ segue $tan phi' = 0.3287$ e $Q_C = P_1 (tan phi' - tan phi_1) = -28.83 #u("kvar")$. Con $omega = 2 pi f = 100 pi #u("rad/s")$:

  $ C_Delta = - Q_C / (3 omega V^2) = (28.83 dot 10^3) / (3 dot 100 pi dot 400^2) = 191.201 #u("μF") $

  _(c) Tensione $V_g$ a inizio linea._ A carico rifasato si hanno $P' = P_1 = 24.62 #u("kW")$ e $Q' = P' tan phi' = 8.091 #u("kvar")$, quindi la corrente di linea è $I' = sqrt(P'^2 + Q'^2) \/ (sqrt(3) V) = 37.40 #u("A")$. Le potenze sulla linea valgono $P_l = 3 R_l I'^2 = 0.629 #u("kW")$ e $Q_l = 3 X_l I'^2 = 0.210 #u("kvar")$; per Boucherot, $P_g = P' + P_l = 25.24 #u("kW")$ e $Q_g = Q' + Q_l = 8.300 #u("kvar")$, da cui:

  $ V_g = sqrt(P_g^2 + Q_g^2) / (sqrt(3) I') = (10^3 sqrt(25.24^2 + 8.300^2)) / (sqrt(3) dot 37.40) = 410.24 #u("V") $
]

== Vantaggi della trasmissione trifase e neutro

La diffusione dei sistemi trifase nella trasmissione dell'energia e negli impianti industriali deriva dal risparmio di conduttore, dalla costanza della potenza istantanea e dall'efficacia nelle macchine rotanti.

=== Confronto con la linea monofase

Confrontiamo una linea monofase (due conduttori di sezione $S_m$, $R_m = rho L \/ S_m$, $I_m = P \/ (V cos phi)$) e una trifase (tre conduttori di sezione $S_t$, $R_t = rho L \/ S_t$, $I_t = P \/ (sqrt(3) V cos phi)$) a parità di lunghezza $L$, resistività $rho$, tensione $V$, potenza attiva $P$ e $cos phi$. Le perdite Joule totali valgono:

$ P_(J m) = 2 R_m I_m^2 = 2 rho L / S_m (P / (V cos phi))^2, quad P_(J t) = 3 R_t I_t^2 = rho L / S_t (P / (V cos phi))^2 $

Imponendo $P_(J m) = P_(J t)$ si ricava $S_m = 2 S_t$. Confrontando i volumi di conduttore $V_(c m) = 2 S_m L = 4 S_t L$ e $V_(c t) = 3 S_t L$, il rapporto è $V_(c t) \/ V_(c m) = 3 \/ 4$: la linea trifase consente un risparmio del $25%$ di materiale conduttore.

=== Potenza istantanea costante e conduttore di neutro

In un #ipotesi[sistema trifase simmetrico ed equilibrato], la componente attiva della potenza istantanea è la somma delle componenti attive delle tre fasi:

$ p_a (t) = E I cos phi [ (1 - cos (2 omega t)) + (1 - cos (2 omega t - (4 pi) / 3)) + (1 - cos (2 omega t + (4 pi) / 3)) ] = 3 E I cos phi = P $

I tre termini pulsanti a pulsazione $2 omega$ formano infatti una terna simmetrica a somma nulla, e lo stesso accade per le componenti reattive istantanee: la potenza istantanea complessiva $p (t) = P$ è costante nel tempo, garantendo coppia costante nei motori trifase.

In presenza di carichi squilibrati o di utenze monofase derivate tra fase e centro stella, tra $O$ e $O'$ insorge una tensione $overline(V)_(O' O) != 0$ che altera le tensioni di fase sui carichi. Aggiungendo un quarto conduttore (*conduttore di neutro*) tra $O$ e $O'$ si vincolano i centri stella allo stesso potenziale ($overline(V)_(O' O) = 0$, $overline(E)'_k = overline(E)_k$) offrendo il percorso alla corrente di squilibrio $overline(I)_N = overline(I)_1 + overline(I)_2 + overline(I)_3$, ma rinunciando al risparmio del $25%$ di rame.

#fig-safe(include "../../figs/fig-c5-neutro.typ")
