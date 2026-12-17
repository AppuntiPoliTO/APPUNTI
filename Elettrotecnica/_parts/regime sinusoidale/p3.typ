#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Funzione di trasferimento

In _regime sinusoidale_ l'impedenza dei bipoli reattivi dipende dalla pulsazione $omega = 2 pi f$: mentre un resistore ha impedenza costante $overline(Z)_R = R$, per un induttore $|overline(Z)_L| = omega L$ cresce con $omega$ (cortocircuito per $omega arrow.r 0$, circuito aperto per $omega arrow.r infinity$) e per un condensatore $|overline(Z)_C| = 1 \/ (omega C)$ decresce con $omega$ (circuito aperto per $omega arrow.r 0$, cortocircuito per $omega arrow.r infinity$). La risposta di un circuito con elementi $L$ o $C$ varia quindi con la frequenza.

In un #ipotesi[circuito lineare] in _regime sinusoidale_, come un partitore di tensione formato da $overline(Z)_1$ e $overline(Z)_2$ alimentate da $overline(V)_"in"$ con uscita a vuoto $overline(V)_"out"$ ai capi di $overline(Z)_2$, si definisce *funzione di trasferimento* il rapporto tra il fasore di uscita e quello di ingresso:

$ overline(H) (j omega) = (overline(V)_"out") / (overline(V)_"in") = (overline(Z)_2) / (overline(Z)_1 + overline(Z)_2) $

Per linearità $overline(H) (j omega)$ dipende solo da $omega$ e dai parametri della rete: il modulo fornisce il rapporto tra le ampiezze ($V_"out" = |overline(H)| V_"in"$), l'argomento lo sfasamento ($angle overline(V)_"out" = angle overline(V)_"in" + angle overline(H)$). La risposta in frequenza si rappresenta con i *diagrammi di Bode*, che riportano il modulo in decibel $|overline(H)|_"dB" = 20 log_10 |overline(H)|$ e la fase $angle overline(H)$ in funzione della pulsazione in scala logaritmica.

== Filtri passa-basso RC e passa-alto CR

Con una coppia $R$ e $C$ in serie si ottengono i due filtri passivi elementari del primo ordine, entrambi con *pulsazione di taglio* $omega_0 = 1 \/ (R C)$ e *frequenza di taglio* $f_0 = 1 \/ (2 pi R C)$.

=== Filtro passa-basso RC

Ponendo $overline(Z)_1 = R$ e $overline(Z)_2 = overline(Z)_C = -j \/ (omega C)$ (uscita a vuoto sul condensatore), dal partitore di tensione con $omega_0 = 1 \/ (R C)$ si ricavano:

$ overline(H) (j omega) = 1 / (1 + j omega / omega_0), quad |overline(H)| = 1 / sqrt(1 + (omega / omega_0)^2), quad angle overline(H) = -arctan (omega / omega_0) $

#block(breakable: false)[
  Il comportamento nei tre regimi caratteristici è:

  - per $omega << omega_0$: $|overline(H)| approx 1$ ($|overline(H)|_"dB" approx 0 #u("dB")$), $angle overline(H) approx 0$;
  - per $omega = omega_0$: $|overline(H)| = 1 \/ sqrt(2)$ ($|overline(H)|_"dB" approx -3 #u("dB")$), $angle overline(H) = -pi \/ 4$;
  - per $omega >> omega_0$: $|overline(H)| approx omega_0 \/ omega$ ($|overline(H)|_"dB" approx -20 log_10 (omega \/ omega_0)$, pendenza $-20 #u("dB/decade")$), $angle overline(H) approx -pi \/ 2$.
]


  #figure(include "../../figs/regime-sinusoidale/slide-c3-p3-01.typ") /* figura slide-c3-p3-01, pagina 9: Mostra i due diagrammi di Bode affiancati di modulo $|overline(H)|$ in dB (asse verticale  */
  #v(-0.4em)
  #dida[_Diagrammi di Bode — Filtro passa-basso $R C$_]


=== Filtro passa-alto CR

Scambiando i bipoli ($overline(Z)_1 = overline(Z)_C = -j \/ (omega C)$, $overline(Z)_2 = R$, uscita a vuoto sul resistore), con la stessa $omega_0 = 1 \/ (R C)$ si ottiene:

$ overline(H) (j omega) = 1 / (1 - j omega_0 / omega), quad |overline(H)| = 1 / sqrt(1 + (omega_0 / omega)^2), quad angle overline(H) = arctan (omega_0 / omega) $

Il comportamento è complementare al caso passa-basso:

- per $omega << omega_0$: $|overline(H)| approx omega \/ omega_0$ ($|overline(H)|_"dB" approx 20 log_10 (omega \/ omega_0)$, pendenza $+20 #u("dB/decade")$), $angle overline(H) approx pi \/ 2$;
- per $omega = omega_0$: $|overline(H)| = 1 \/ sqrt(2)$ ($|overline(H)|_"dB" approx -3 #u("dB")$), $angle overline(H) = pi \/ 4$;
- per $omega >> omega_0$: $|overline(H)| approx 1$ ($|overline(H)|_"dB" approx 0 #u("dB")$), $angle overline(H) approx 0$.

  #figure(include "../../figs/regime-sinusoidale/fig-c3-bode-cr.typ")
  #v(-0.4em)
  #dida[_Diagrammi di Bode — Filtro passa-alto $C R$_]


#nota[
  In un circuito serie $R L C$ l'impedenza è $overline(Z) = R + j (omega L - 1 \/ (omega C))$. Per $omega < omega_0$ prevale la reattanza capacitiva ($X < 0$, comportamento ohmico-capacitivo), mentre per $omega > omega_0$ prevale quella induttiva ($X > 0$, comportamento ohmico-induttivo). Alla *pulsazione di risonanza* $omega_0 = 1 \/ sqrt(L C)$ le reattanze si compensano ($X = 0$): $|overline(Z)| = R$ è minima e $|overline(V)_R| \/ |overline(V)|$ presenta un massimo unitario, tendendo a zero per $omega << omega_0$ e per $omega >> omega_0$.
]

#figure(include "../../figs/regime-sinusoidale/fig-c3-rlc-res.typ")
