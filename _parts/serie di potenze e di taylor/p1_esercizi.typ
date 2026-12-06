#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi svolti sul raggio di convergenza

Ogni esercizio di determinazione dell'insieme di convergenza si articola in due fasi: calcolo del *raggio $R$* e studio diretto degli *estremi $x = plus.minus R$*.

=== Esercizio 1: serie $sum x^n / (n + 1)$

Determinare l'insieme di convergenza della serie:

$ sum_(n=0)^oo x^n / (n + 1) = 1 + x / 2 + x^2 / 3 + x^3 / 4 + dots quad (a_n = 1 / (n + 1)) $

*1. Raggio di convergenza.* Applicando la formula del rapporto si ottiene:

$ ell = lim_(n -> oo) abs(a_(n+1) / a_n) = lim_(n -> oo) (1 / (n + 2)) / (1 / (n + 1)) = lim_(n -> oo) (n + 1) / (n + 2) = 1 $

Pertanto $R = 1 / ell = 1$: la serie converge assolutamente in $(-1, 1)$ e non converge fuori da $[-1, 1]$.

*2. Studio degli estremi ($x = plus.minus 1$).*
- Per $x = 1$: si ottiene $sum_(n=0)^oo 1 / (n + 1)$, ossia la *serie armonica* (a indice traslato), che *diverge* a $+oo$.
- Per $x = -1$: si ottiene la serie a segni alterni $sum_(n=0)^oo (-1)^n / (n + 1)$. Poiché la successione $1 / (n + 1)$ è positiva, decrescente ($1 / (n + 2) < 1 / (n + 1)$) e tende a $0$ per $n -> oo$, la serie *converge* per il *criterio di Leibniz*.

L'insieme di convergenza è quindi l'intervallo semiaperto $[-1, 1)$.

#tag-esame("Esami 2016–2025")

=== Esercizio 2: serie $sum n^2 / 2^n x^n$

Determinare l'insieme di convergenza della serie:

$ sum_(n=0)^oo n^2 / 2^n x^n quad (a_n = n^2 / 2^n) $

*1. Raggio di convergenza.* Con la formula del rapporto (tutti i termini sono positivi):

$ ell = lim_(n -> oo) abs(a_(n+1) / a_n) = lim_(n -> oo) (n + 1)^2 / 2^(n+1) dot 2^n / n^2 = 1 / 2 lim_(n -> oo) ((n + 1) / n)^2 = 1 / 2 $

Quindi $R = 1 / (1 / 2) = 2$: la serie converge assolutamente in $(-2, 2)$ e non converge fuori da $[-2, 2]$.

*2. Studio degli estremi ($x = plus.minus 2$).*
- Per $x = 2$: la serie diventa $sum_(n=0)^oo n^2 / 2^n dot 2^n = sum_(n=0)^oo n^2$, che *diverge* a $+oo$.
- Per $x = -2$: isolando il segno $(-2)^n = (-1)^n 2^n$, si ottiene:
  $ sum_(n=0)^oo n^2 / 2^n (-2)^n = sum_(n=0)^oo (-1)^n n^2 $
  Il termine generale $(-1)^n n^2$ non tende a $0$ per $n -> oo$: è violata la *condizione necessaria di convergenza*, quindi la serie non converge.

L'insieme di convergenza è dunque l'intervallo aperto $(-2, 2)$.

#tag-esame("Esami 2016–2025")
