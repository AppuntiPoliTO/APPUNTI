#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Diagramma fasoriale del trasformatore reale

In regime sinusoidale permanente il trasformatore reale si analizza nel dominio dei fasori dal circuito a T con carico resistivo-induttivo ($R$-$L$) di impedenza $overline(Z)_c$. Partendo dal secondario con $overline(V)_2$ e $overline(I)_2$ in ritardo di $phi_2$, sommando la caduta resistiva $R_2 overline(I)_2$ (in fase con $overline(I)_2$) e reattiva $j X_2 overline(I)_2$ (in anticipo di $90 degree$) si ottiene:
$ overline(E)_2 = overline(V)_2 + (R_2 + j X_2) overline(I)_2 = overline(V)_2 + Delta overline(V)_2 $
Il trasformatore ideale non introduce sfasamenti: $overline(E)_1 = t overline(E)_2$ e $overline(I)_2' = overline(I)_2 \/ t$. Per Faraday $overline(Phi)$ è in quadratura in ritardo su $overline(E)_1$; con $overline(I)_m = overline(E)_1 \/ (j X_m)$ in fase con $overline(Phi)$ e $overline(I)_"fe" = overline(E)_1 \/ R_"fe"$ in fase con $overline(E)_1$ si ha $overline(I)_(1 0) = overline(I)_m + overline(I)_"fe"$, quindi $overline(I)_1 = overline(I)_2' + overline(I)_(1 0)$ e $overline(V)_1 = overline(E)_1 + (R_1 + j X_1) overline(I)_1 = overline(E)_1 + Delta overline(V)_1$.

#fig-safe(include "../../figs/sorgenti-c3-p3-01.typ", caption: [Diagramma fasoriale del trasformatore reale con carico $R$-$L$ e scomposizione di $overline(I)_(1 0)$.]) /* figura sorgenti-c3-p3-01, pagina 4: Tenere il diagramma fasoriale del trasformatore reale con carico R-L a sinistra e il detta */

Poiché i parametri parassiti sono resistivo-induttivi, risulta $phi_1 > phi_2$; nei trasformatori reali le cadute di tensione (1%–2% di $V_N$) e $I_(1 0)$ (2%–5% di $I_(1 N)$) sono molto minori che nel diagramma.

== Dal circuito a T al circuito equivalente a L

Nel circuito a T le impedenze longitudinali $overline(Z)_1 = R_1 + j X_1$ e $overline(Z)_2 = R_2 + j X_2$ sono separate dal ramo trasversale $overline(Z)_0 = R_"fe" parallel j X_m$. #ipotesi[Ipotizzando i parametri longitudinali al primario molto minori di quelli trasversali] ($|overline(Z)_1| << |overline(Z)_0|$), a vuoto risulta $|overline(E)_1| approx |overline(V)_1|$ e $overline(Z)_0$ si sposta a monte di $overline(Z)_1$, in parallelo a $overline(V)_1$.

Trasferendo poi $overline(Z)_1$ al secondario per conservazione delle potenze ($R_1 (I_2')^2 = R_1'' I_2^2$ con $I_2' \/ I_2 = 1 \/ t$), i parametri primari riportati al secondario risultano inversamente proporzionali a $t^2$:
$ R_1'' = R_1 / t^2 , quad X_1'' = X_1 / t^2 $
Dualmente, riportando $overline(Z)_2$ al primario si moltiplica per $t^2$: $R_2' = t^2 R_2$, $X_2' = t^2 X_2$.

#figrid(
  [
    Sommando $overline(Z)_1''$ e $overline(Z)_2$ al secondario si ottiene l'*impedenza di cortocircuito* al secondario:
    $ overline(Z)_"cc"'' = R_"cc"'' + j X_"cc"'' = (R_1'' + R_2) + j (X_1'' + X_2) $
    (al primario vale $overline(Z)_"cc"' = t^2 overline(Z)_"cc"''$). Il *circuito equivalente a L* dipende da soli quattro parametri ($R_"fe", X_m, R_"cc", X_"cc"$) e disaccoppia le correnti:
    $ overline(I)_(1 0) = overline(V)_1 / overline(Z)_0 , quad overline(I)_2 = overline(V)_1 / (t (overline(Z)_"cc"'' + overline(Z)_c)) $
    In cortocircuito ($overline(Z)_c = 0$) la corrente è limitata solo da $overline(Z)_"cc"''$: $I_"cc" = E_2 \/ |overline(Z)_"cc"''|$.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c3-p3-02.typ") /* figura sorgenti-c3-p3-02, pagina 11: Circuito equivalente a L del trasformatore monofase con impedenza di cortocircuito riporta */
  ],
)

#nota-attenzione(titolo: "Attenzione — Verso del riporto e precisione numerica")[
  Il lato ad alta tensione ha corrente minore e impedenza riportata maggiore: da bassa ad alta tensione si moltiplica per $t^2$, viceversa si divide per $t^2$. Nei calcoli tenere almeno quattro cifre significative.
]

== Dati di targa del trasformatore

=== Tensioni e frequenza nominali

Le *tensioni nominali* $V_(1 N)$ e $V_(2 N)$ di targa sono definite e misurate #ipotesi[a vuoto]: alimentando il primario a $V_(1 N)$ con secondario aperto si misura $V_(2 0) = V_(2 N)$. Esse fissano $t = V_(1 N) \/ V_(2 N) approx N_1 \/ N_2$ e il flusso massimo nominale nel nucleo:
$ Phi_M approx V_(1 N) / (4.44 f_N N_1) = V_(2 N) / (4.44 f_N N_2) $
Poiché $Phi_M prop V \/ f$, ridurre $f$ sotto la frequenza nominale $f_N$ a tensione invariata porta il nucleo in saturazione con corrente magnetizzante e perdite eccessive; inoltre $R_"fe"$ e $X_m$ sono costanti solo a tensione e frequenza nominali.

=== Potenza apparente e correnti nominali

La *potenza nominale* $S_N$ (in $"VA"$ o $"kVA"$) è la potenza apparente convenzionale di targa:
$ S_N = V_(1 N) I_(1 N) = V_(2 N) I_(2 N) $
Note $S_N$ e le tensioni nominali si ricavano direttamente le *correnti nominali* $I_(1 N) = S_N \/ V_(1 N)$ e $I_(2 N) = S_N \/ V_(2 N)$ ($I_(2 N) \/ I_(1 N) = t$): in particolare $S_N$ e $V_(2 N)$ danno subito la corrente nominale assorbita dal carico di riferimento al secondario, che fissa il limite termico continuativo. Si dichiara $S_N$ in $"VA"$ e non la potenza attiva in $"W"$ perché questa dipende dal $cos phi$ del carico, mentre le perdite dipendono da $I^2$ (rame) e $V$ (ferro); $S_N$ è quindi la massima potenza attiva a corrente nominale con $cos phi = 1$.

#nota-esame(titolo: "Quiz d'esame")[
  - *32.* Nella schematizzazione di un trasformatore monofase con circuito ad L, la reattanza primaria riportata al secondario è: → _inversamente proporzionale al quadrato di $t$ rispetto alla reattanza originaria_;
  - *33.* La tensione nominale $V_N$ riportata sulla targa di un trasformatore monofase è misurata: → _a vuoto_.
]
