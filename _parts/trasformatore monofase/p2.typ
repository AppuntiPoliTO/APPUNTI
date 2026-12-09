#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Rimozione delle idealità e ramo di magnetizzazione

Per modellare il *trasformatore reale* a parametri concentrati si rimuovono una alla volta le quattro ipotesi di idealità: riluttanza del nucleo non nulla ($mu_"fe" != infinity$), flussi dispersi, resistenze degli avvolgimenti ($R_1, R_2 != 0$) e perdite nel ferro.

Rimuovendo la prima ipotesi, la permeabilità finita del ferro e i giunti del nucleo producono una riluttanza $cal(R)_p != 0$. Dalla legge di Hopkinson le f.m.m. primaria e secondaria non si bilanciano più esattamente:
$ N_1 i_1 - N_2 i_2 = cal(R)_p Phi_p != 0 $
La f.m.m. necessaria a sostenere il flusso principale definisce la *corrente magnetizzante* $i_m$, grandezza che #ipotesi[viene definita solo nel caso del trasformatore reale] (nel trasformatore ideale $cal(R)_p = 0$ e $i_m = 0$). Ponendo $cal(R)_p Phi_p = N_1 i_m$, si ottiene:
$ i_m = i_1 - (N_2 / N_1) i_2 = i_1 - i'_2, quad i'_2 = i_2 / t $
dove $i'_2$ è la corrente secondaria riportata al primario. A vuoto ($i_2 = 0$), il primario assorbe $i_m$ attraverso l'*induttanza di magnetizzazione* $L_m = N_1^2 \/ cal(R)_p$ in parallelo al trasformatore ideale, con $e_1 = L_m (dif i_m \/ dif t)$. Per contenere $i_m$ occorrono alta permeabilità e traferri minimi.

#figrid(
  [
    In regime sinusoidale a frequenza $f$ ($omega = 2 pi f$), tensioni e correnti si rappresentano con fasori in valore efficace, mentre per il flusso si usa il valore di picco $Phi_M$, legato a $B_M = Phi_M \/ S_p$ rispetto al ginocchio di saturazione. La reattanza di magnetizzazione $X_m = omega L_m$ assorbe $overline(I)_m = overline(E)_1 \/ (j X_m)$ e la potenza reattiva $Q_m = E_1^2 \/ X_m$.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c3-p2-01.typ") /* figura sorgenti-c3-p2-01, pagina 12: Circuito equivalente in fasori con la sola reattanza di magnetizzazione X_m in parallelo a */
  ],
)

Per la non linearità del ferro, $L_m (I_m)$ cala oltre il ginocchio di saturazione. Poiché $V_1 approx E_1 = 4.44 f N_1 Phi_M$, il flusso di picco è proporzionale a $V_1 \/ f$: pertanto, #ipotesi[alimentando il trasformatore a una frequenza minore di quella nominale è necessario cambiare (ridurre) anche la tensione], altrimenti $Phi_M$ cresce portando il nucleo in saturazione. Per tollerare le variazioni di rete ($plus.minus 10\%$), il nucleo è dimensionato per non saturare fino a $+10\%$ della tensione nominale.

== Flussi dispersi, resistenze e perdite nel ferro

=== Flussi dispersi e reattanze di dispersione

Poiché $mu_"fe" \/ mu_0$ è finito ($10^3$--$10^4$), parte delle linee di campo si richiude in aria attorno al singolo avvolgimento. Tali *flussi dispersi* ($Phi_(d 1)$ al primario, $Phi_(d 2)$ al secondario) *non contribuiscono all'accoppiamento magnetico tra primario e secondario*.

#figrid(
  [
    Al primario il flusso concatenato è $lambda_1 = N_1 (Phi_p + Phi_(d 1))$, con $Phi_(d 1) = N_1 i_1 \/ cal(R)_(d 1)$. Derivando rispetto al tempo compare un'*induttanza di dispersione* in serie $L_(d 1) = N_1^2 \/ cal(R)_(d 1)$ (e analogamente $L_(d 2) = N_2^2 \/ cal(R)_(d 2)$ al secondario). Poiché il percorso disperso è prevalentemente in aria, le *reattanze di dispersione* $X_1 = omega L_(d 1)$ e $X_2 = omega L_(d 2)$ sono #ipotesi[lineari e indipendenti dalla saturazione].
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c3-p2-02.typ") /* figura sorgenti-c3-p2-02, pagina 15: Schema superiore del trasformatore con flusso principale Phi_p nel nucleo e linee di fluss */
  ],
)

=== Resistenze degli avvolgimenti

Le perdite Joule si rappresentano con le resistenze serie in corrente alternata $R_1$ e $R_2$ (l'effetto pelle è trascurabile a $50$--$60 "Hz"$ con conduttori adeguati o in lamina). Le equazioni istantanee di maglia, con convenzione degli utilizzatori al primario e dei generatori al secondario, sono:
$ v_1 = e_1 + R_1 i_1 + L_(d 1) (dif i_1) / (dif t), quad v_2 = e_2 - R_2 i_2 - L_(d 2) (dif i_2) / (dif t) $
Per ripartire equamente le perdite ($R_1 I_1^2 approx R_2 I_2^2$), l'avvolgimento a tensione inferiore ha resistenza molto più bassa ($R_2 approx R_1 \/ t^2$).

=== Perdite nel ferro e resistenza equivalente

La magnetizzazione alternata del nucleo genera *perdite nel ferro* per isteresi e correnti parassite:
$ P_"fe" = K_i B_M^eta f + K_"cp" B_M^2 f^2 $
con $eta approx 1.6$--$2$. In prima approssimazione ($eta approx 2$, assimilando la dipendenza in frequenza a $f^2$), le perdite nel ferro sono *direttamente proporzionali al quadrato dell'induzione magnetica*:
$ P_"fe" prop f^2 B_M^2 prop f^2 Phi_M^2 prop E_1^2 $
A frequenza fissa si modellano con una *resistenza fittizia* $R_"fe"$ in parallelo a $X_m$, percorsa da $overline(I)_"fe" = overline(E)_1 \/ R_"fe"$:
$ P_"fe" = E_1^2 / R_"fe" $
$R_"fe"$ è il parametro più approssimato del modello. Poiché a vuoto la caduta primaria è minima ($E_1 approx V_1$), $P_"fe"$ è massima a vuoto e pressoché costante col carico.

#nota[
  La legge $P_"fe" prop f^2$ vale #ipotesi[solo a induzione $B_M$ costante]: a tensione $V_1$ costante, raddoppiare $f$ dimezza $B_M$, lasciando invariato $f B_M$, per cui le perdite nel ferro non quadruplicano (le correnti parassite restano circa costanti e l'isteresi diminuisce).
]

== Circuito equivalente completo a T e proprietà pratiche

A frequenza fissa si ottiene il *circuito equivalente completo a T*, descritto in fasori da:
$ overline(V)_1 = overline(E)_1 + (R_1 + j X_1) overline(I)_1 = overline(E)_1 + Delta overline(V)_1, quad overline(V)_2 = overline(E)_2 - (R_2 + j X_2) overline(I)_2 = overline(E)_2 - Delta overline(V)_2 $
con $overline(E)_2 = overline(E)_1 \/ t$ e $overline(I)'_2 = overline(I)_2 \/ t$. Le *cadute di tensione* interne $Delta overline(V)_1$ e $Delta overline(V)_2$ fanno differire $V_1 \/ V_2$ a carico dal rapporto spire $t$.

#fig-safe(include "../../figs/sorgenti-c3-p2-03.typ", caption: [Circuito equivalente completo a T del trasformatore monofase a frequenza fissa.]) /* figura sorgenti-c3-p2-03, pagina 24: Circuito equivalente completo a T del trasformatore monofase a frequenza fissa chiuso sul  */

Al primario $overline(I)_1 = overline(I)_"fe" + overline(I)_m + overline(I)'_2$. A vuoto ($overline(I)_2 = 0$), il trasformatore assorbe la *corrente a vuoto* $overline(I)_(1 0)$, somma vettoriale in quadratura di $overline(I)_"fe"$ (in fase con $overline(E)_1$) e $overline(I)_m$ (in ritardo di $90 degree$):
$ overline(I)_(1 0) = overline(I)_"fe" + overline(I)_m, quad I_(1 0) = sqrt(I_"fe"^2 + I_m^2) $

#nota-attenzione(titolo: "Attenzione — Parametri serie e parallelo")[
  Negli esercizi non vanno mai confusi i rami serie con i rami parallelo: nei parametri longitudinali si usano le correnti ($P_j = R I^2$, $Q_d = X I^2$), mentre nei parametri trasversali si usa la tensione ($P_"fe" = E_1^2 \/ R_"fe"$, $Q_m = E_1^2 \/ X_m$). Nei calcoli vanno mantenute $3$--$4$ cifre significative.
]

Nei trasformatori reali: $R_"fe"$ e $X_m$ sono molto grandi (ordine dei $"k"Omega$ in alta tensione), sicché $I_(1 0)$ è pochi percento della corrente nominale e a carico $overline(I)_1 approx overline(I)'_2$; $X_1$ e $X_2$ sono $2$--$3$ ordini di grandezza minori di $X_m$; le cadute interne valgono $1$--$6\%$ delle tensioni nominali, per cui $V_1 approx E_1 = 4.44 f N_1 Phi_M$ e la macchina lavora a flusso pressoché costante.

#nota-esame(titolo: "Quiz d'esame")[
  - *29.* Un trasformatore reale monofase con funzionamento a vuoto è caratterizzato da una corrente al primario $I_(1 0)$: → _Pari alla somma della corrente di magnetizzazione $I_m$ e di $I_"fe"$_;
  - *30.* I flussi dispersi di un trasformatore monofase reale: → _Non contribuiscono all'accoppiamento magnetico tra primario e secondario_;
  - *47.* Alimentando il trasformatore ad una frequenza minore di quella nominale: → _È necessario cambiare anche la tensione_.
]
