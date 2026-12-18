#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Campo rotante trifase

Alimentiamo le fasi statoriche $U$, $V$ e $W$ (sfasate di $2 pi \/ 3$) con #ipotesi[terna simmetrica di correnti sinusoidali] ($i_U (t) = hat(I) cos (omega t)$, $i_V, i_W$ a $plus.minus 2 pi \/ 3$). Ogni fase produce una f.m.m. pulsante $A_U (alpha, t) = N'_1 sin (alpha) i_U (t)$, somma di due onde controrotanti (*teorema di Galileo Ferraris*): le controrotanti, sfasate di $2 pi \/ 3$, si annullano, mentre le dirette danno $A_("tot") (alpha, t) = 3 \/ 2 N'_1 hat(I) sin (alpha - omega t)$; scambiando due fasi s'inverte il verso.

== Coppie polari e velocità di sincronismo

Con $p$ gruppi di bobine per fase al traferro si hanno $p$ *coppie polari* ($2 p$ poli alternati). Un periodo elettrico (una coppia Nord–Sud) copre $2 pi \/ p "rad"$ ($360 degree \/ p$ meccanici), ossia $180 degree$ meccanici per $4$ poli ($p = 2$).

#img-flag("me-c7-p2-01", pagina: 6, src: "page_5_image_5.jpg", kind: "diagram", caption: [Avvolgimento a $p = 2$ coppie polari ($4$ poli) e f.m.m. su un giro meccanico $2 pi$.], desc: "Schema a due pannelli per un avvolgimento a $p = 2$ coppie polari. A sinistra: sezione trasversale con quattro gruppi di conduttori al traferro (entranti in alto e in basso, uscenti a destra e a sinistra), poli rotorici alternati $N$, $S$, $N$, $S$, linee di campo tratteggiate e angolo $alpha$. A destra: f.m.m. in funzione di $alpha$ su un giro meccanico $2 pi$, con onda quadra rossa di periodo $2 pi / p = pi$ e ampiezza $(N_1 I) / (2 p)$ e fondamentale tratteggiata di ampiezza $2 / pi dot (N_1 I) / p$.")

Con l'*angolo elettrico* $p alpha$, #ipotesi[valgono le relazioni bipolari sostituendo $alpha$ con $p alpha$]; a traferro $l_t$ costante:
$ B_(t, "tot") (alpha, t) = 3 / 2 mu_0 (N'_1 hat(I)) / l_t sin (p alpha - omega t) $
L'onda ruota alla *velocità di sincronismo* meccanica $Omega_s$ ($"rad/s"$) o $n_s$ ($"rpm"$):
$ Omega_s = omega / p = (2 pi f) / p, wide n_s = (60 f) / p $
A $f = 50 "Hz"$ e $p = 2$ si ha $Omega_s = 50 pi approx 157 "rad/s"$ ($n_s = 1500 "rpm"$).

== Flusso di macchina e coefficiente di avvolgimento

Integrando la fondamentale di induzione su un passo polare ($0 <= alpha <= pi \/ p$), con raggio al traferro $R_t$ e lunghezza attiva $l_a$, si ricava il *flusso di macchina* (utile per polo):
$ hat(Phi)_u = integral_0^(pi / p) hat(B)_t sin (p alpha) R_t l_a dif alpha = (2 R_t l_a) / p hat(B)_t $
Distribuendo le $N_1$ spire di fase in $q$ cave per polo per fase ($N_"cave" = 6 p q$, passo angolare elettrico $beta = pi \/ (3 q)$), si definisce il *coefficiente di avvolgimento* (o di distribuzione) $K_d <= 1$:
$ K_d = (sin (q beta / 2)) / (q sin (beta / 2)) = (sin (pi / 6)) / (q sin (pi / (6 q))), wide N_1^* = K_d N_1, wide N'_1 = K_d dot 2 / pi dot N_1 / p $
dove $N_1^* = K_d N_1$ sono le *spire efficaci di fase* ai fini del concatenamento di flusso e delle f.e.m. indotte, distinte dalle *spire equivalenti di f.m.m.* per polo $N'_1$. Il flusso rotante induce così negli avvolgimenti fissi *f.e.m. mozionali*, con flussi concatenati sinusoidali a $120 degree$ elettrici: $lambda_a (t) = N_1^* hat(Phi)_u cos (omega t)$ (e $lambda_b, lambda_c$ a $-2 pi \/ 3, -4 pi \/ 3$).
Per $q = 3$ vale $K_d = 0.9598$: si attenuano le armoniche spaziali e la coppia è più regolare.

#nota-esame(titolo: "Quiz d'esame")[
  - *86.* Il periodo elettrico di una macchina ad induzione a 4 poli è: → _$180 degree$ meccanici_
  - *87.* La velocità di sincronismo di una macchina ad induzione con due paia poli a frequenza industriale è circa: → _$157 "rad/s"$_
]
