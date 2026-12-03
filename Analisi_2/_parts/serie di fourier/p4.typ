#import "../../figs/_helpers.typ": fig-safe, img-flag
// --- SOLO ESERCIZI ---

== Riepilogo operativo per gli esercizi

Per risolvere gli esercizi sulle serie di Fourier occorrono tre strumenti essenziali già introdotti nella teoria:

- *Coefficienti di Fourier:* le formule integrali di Eulero-Fourier per $a_0$, $a_n$ e $b_n$, da semplificare ogni volta che $f$ possiede simmetrie di parità ($f$ *pari* $==>$ soli coseni, $b_n = 0$; $f$ *dispari* $==>$ soli seni, $a_0 = a_n = 0$).
- *Uguaglianza di Bessel-Parseval:* lega la norma quadratica $norm(f)_2^2$ alla somma dei quadrati dei coefficienti, consentendo di calcolare $norm(f)_2^2$ anche quando è nota soltanto la serie.
- *Teorema di convergenza puntuale:* per funzioni *regolari a tratti*, la serie converge a $f(x_0)$ nei punti di continuità e alla semisomma dei limiti destro e sinistro nei punti di salto.

== Esercizio 1: serie di Fourier dell'onda quadra

Scrivere la serie di Fourier della funzione $2 pi$-periodica definita su $[-pi, pi]$ da:

$ f(x) = cases(1 & "se " x in (0, pi], 0 & "se " x in [-pi, 0]) $

ed estesa per periodicità a tutto $RR$ (*onda quadra*). La funzione non è né pari né dispari, pertanto occorre calcolare tutti i coefficienti $a_0$, $a_n$ e $b_n$.

Poiché $f(x) = 0$ su $[-pi, 0]$, tutti gli integrali su $[-pi, pi]$ si riducono all'intervallo $[0, pi]$, dove $f(x) = 1$:

$ a_0 = 1 / (2 pi) integral_(-pi)^pi f(x) dif x = 1 / (2 pi) integral_0^pi 1 dif x = pi / (2 pi) = 1 / 2 $

$ a_n = 1 / pi integral_(-pi)^pi f(x) cos(n x) dif x = 1 / pi integral_0^pi cos(n x) dif x = 1 / pi [ sin(n x) / n ]_0^pi = 0 quad (n >= 1) $

Per i coefficienti dei seni si integra $sin(n x)$ su $[0, pi]$ e si sostituisce $cos(n pi) = (-1)^n$:

$ b_n &= 1 / pi integral_(-pi)^pi f(x) sin(n x) dif x = 1 / pi integral_0^pi sin(n x) dif x = 1 / pi [ - cos(n x) / n ]_0^pi \
      &= - 1 / (n pi) (cos(n pi) - 1) = 1 / (n pi) (1 - (-1)^n) = cases(0 & "se " n " pari", 2 / (n pi) & "se " n " dispari") $

Indicando i soli indici dispari con $2 n - 1$ ($n >= 1$), si hanno $a_0 = 1 / 2$, $a_n = 0$, $b_(2 n) = 0$ e $b_(2 n - 1) = 2 / ((2 n - 1) pi)$. La serie di Fourier dell'onda quadra è dunque:

$ 1 / 2 + sum_(n=1)^infinity 2 / ((2 n - 1) pi) sin((2 n - 1) x) $

== Esercizio 2: onda triangolare e studio della convergenza

Scrivere la serie di Fourier della funzione $f: RR -> RR$ definita su $[-pi, pi]$ da:

$ f(x) = pi / 2 - abs(x) quad (x in [-pi, pi]) $

ed estesa per $2 pi$-periodicità a tutto $RR$. Poiché $f(-x) = pi / 2 - abs(-x) = f(x)$, la funzione è *pari* e la sua serie contiene *soli coseni* ($b_n = 0$ per ogni $n >= 1$).

Sfruttando la parità su $[-pi, pi]$, si dimezza l'intervallo di integrazione raddoppiando l'integrale su $[0, pi]$, dove $abs(x) = x$:

$ a_0 = 1 / (2 pi) integral_(-pi)^pi (pi / 2 - abs(x)) dif x = 1 / pi integral_0^pi (pi / 2 - x) dif x = 1 / pi [ - 1 / 2 (pi / 2 - x)^2 ]_0^pi = 1 / pi (- pi^2 / 8 + pi^2 / 8) = 0 $

La funzione ha media nulla. Anche il prodotto $f(x) cos(n x)$ è pari; spezzando l'integrale e osservando che $integral_0^pi (pi / 2) cos(n x) dif x = [ (pi / (2 n)) sin(n x) ]_0^pi = 0$, si integra per parti il termine restante:

$ a_n &= 1 / pi integral_(-pi)^pi (pi / 2 - abs(x)) cos(n x) dif x = 2 / pi integral_0^pi (pi / 2 - x) cos(n x) dif x = - 2 / pi integral_0^pi x cos(n x) dif x \
      &= - 2 / pi ( [ x / n sin(n x) ]_0^pi - 1 / n integral_0^pi sin(n x) dif x ) = 2 / (n pi) [ - cos(n x) / n ]_0^pi \
      &= 2 / (n^2 pi) (1 - cos(n pi)) = 2 / (n^2 pi) (1 - (-1)^n) = cases(0 & "se " n " pari", 4 / (n^2 pi) & "se " n " dispari") $

Risultano dunque $a_0 = 0$, $b_n = 0$, $a_(2 n) = 0$ e $a_(2 n - 1) = 4 / ((2 n - 1)^2 pi)$ per ogni $n >= 1$. La serie di Fourier di $f$ è:

$ sum_(n=1)^infinity 4 / ((2 n - 1)^2 pi) cos((2 n - 1) x) $

*Analisi della convergenza:*
1. *Norma quadratica:* essendo $f$ $2 pi$-periodica e integrabile su $[-pi, pi]$, la convergenza in norma quadratica è sempre garantita:
   $ lim_(N -> infinity) integral_(-pi)^pi abs(pi / 2 - abs(x) - sum_(n=1)^N 4 / ((2 n - 1)^2 pi) cos((2 n - 1) x))^2 dif x = 0 $
2. *Convergenza puntuale:* $f$ è composta da segmenti rettilinei (quindi *regolare a tratti*) ed è *continua* su tutto $RR$. La serie converge pertanto puntualmente a $f(x)$ ovunque (*sviluppo in serie di Fourier*):
   $ pi / 2 - abs(x) = sum_(n=1)^infinity 4 / ((2 n - 1)^2 pi) cos((2 n - 1) x) quad forall x in [-pi, pi] $

== Esercizio 3: sviluppo di $x^2$ e somma di $sum_(n=1)^infinity 1 / n^2$

Scrivere la serie di Fourier di $f(x) = x^2$ su $[-pi, pi]$, estesa per $2 pi$-periodicità a tutto $RR$. Poiché $f$ è *pari*, tutti i coefficienti dei seni si annullano ($b_n = 0$ per ogni $n >= 1$) e la serie è di soli coseni.

Sfruttando la parità su $[-pi, pi]$, il valore medio $a_0$ vale:

$ a_0 = 1 / (2 pi) integral_(-pi)^pi x^2 dif x = 1 / pi integral_0^pi x^2 dif x = 1 / pi [ x^3 / 3 ]_0^pi = pi^2 / 3 $

Per $a_n$ ($n >= 1$) l'integranda $x^2 cos(n x)$ è ancora pari; si riduce l'intervallo a $[0, pi]$ e si integra due volte per parti, annullando i termini con $sin(n x)$ agli estremi:

$ a_n &= 1 / pi integral_(-pi)^pi x^2 cos(n x) dif x = 2 / pi integral_0^pi x^2 cos(n x) dif x \
      &= 2 / pi ( [ x^2 / n sin(n x) ]_0^pi - 2 / n integral_0^pi x sin(n x) dif x ) = - 4 / (n pi) integral_0^pi x sin(n x) dif x \
      &= - 4 / (n pi) ( [ - x / n cos(n x) ]_0^pi + 1 / n integral_0^pi cos(n x) dif x ) = 4 / (n^2 pi) [ x cos(n x) ]_0^pi = 4 / n^2 (-1)^n $

La serie di Fourier cercata è pertanto:

$ pi^2 / 3 + sum_(n=1)^infinity (-1)^n 4 / n^2 cos(n x) $

*Convergenza puntuale e calcolo di $sum_(n=1)^infinity 1 / n^2$.* La funzione $f$ è *regolare a tratti* (derivabile ovunque eccetto nei punti angolosi di saldatura $x = plus.minus pi, plus.minus 3 pi, dots$) ed è *continua* su tutto $RR$ poiché $(-\pi)^2 = \pi^2$. Per il teorema di convergenza puntuale vale dunque l'uguaglianza su tutto $[-pi, pi]$:

$ x^2 = pi^2 / 3 + sum_(n=1)^infinity (-1)^n 4 / n^2 cos(n x) quad forall x in [-pi, pi] $

Valutando l'identità in $x = pi$ e utilizzando $cos(n pi) = (-1)^n$, si ottiene $(-1)^n cos(n pi) = (-1)^(2 n) = 1$:

$ pi^2 = pi^2 / 3 + sum_(n=1)^infinity (-1)^n 4 / n^2 (-1)^n quad ==> quad (2 pi^2) / 3 = sum_(n=1)^infinity 4 / n^2 $

Dividendo per $4$ si ricava la somma esatta della serie armonica generalizzata di esponente $2$:

$ sum_(n=1)^infinity 1 / n^2 = pi^2 / 6 $

== Esercizi rapidi da tema d'esame

=== Riconoscimento di simmetria e termine medio

*Esercizio 4.* Sia $f$ definita su $[-pi, pi]$ ed estesa per $2 pi$-periodicità a tutto $RR$ da:

$ f(x) = cases(pi^2 cos x & "se " x in (-pi / 2, pi / 2), abs(x) - pi / 2 & "se " x in (-pi, pi] without (-pi / 2, pi / 2)) $

Stabilire la forma della sua serie di Fourier tra:
*(A)* $1 + sum_(n=1)^infinity a_n cos(n x)$, *(B)* $pi^2 + sum_(n=1)^infinity a_n cos(n x)$,
*(C)* $(9 pi) / 8 + sum_(n=1)^infinity a_n cos(n x)$, *(D)* $sum_(n=1)^infinity b_n sin(n x)$.

Dalla definizione ($cos x$ e $abs(x)$ sono funzioni pari), $f$ risulta *pari*: la serie è di *soli coseni*, il che esclude immediatamente l'opzione *(D)*. Le tre opzioni restanti differiscono unicamente per $a_0$; sfruttando la parità e spezzando l'integrale su $[0, pi / 2]$ e $[pi / 2, pi]$ (dove $abs(x) = x$) si calcola:

$ a_0 &= 1 / (2 pi) integral_(-pi)^pi f(x) dif x = 1 / pi integral_0^pi f(x) dif x = 1 / pi ( integral_0^(pi / 2) pi^2 cos x dif x + integral_(pi / 2)^pi (x - pi / 2) dif x ) \
      &= 1 / pi ( [ pi^2 sin x ]_0^(pi / 2) + [ 1 / 2 (x - pi / 2)^2 ]_(pi / 2)^pi ) = 1 / pi (pi^2 + 1 / 2 pi^2 / 4) = 1 / pi (9 pi^2) / 8 = (9 pi) / 8 $

La risposta corretta è quindi la *(C)*.

=== Valutazione puntuale della somma della serie

*Esercizio 5.* Sia $f(x) = 4 pi^2 - x^2$ definita su $[0, 2 pi]$ ed estesa per $2 pi$-periodicità a tutto $RR$, e sia $S(x) = lim_(N -> infinity) S_N (x)$ la somma della sua serie di Fourier. Determinare $S(0)$ e $S(pi)$ tra:
*(A)* $S(0) = 0, S(pi) = 3 pi^2$;
*(B)* $S(0) = 4 pi^2, S(pi) = 3 pi^2$;
*(C)* $S(0) = 2 pi^2, S(pi) = 0$;
*(D)* $S(0) = 2 pi^2, S(pi) = 3 pi^2$.

Poiché $f$ è *regolare a tratti*, vale il teorema di convergenza puntuale: $S(x_0)$ coincide con $f(x_0)$ nei punti di continuità e con la semisomma dei limiti laterali nei punti di salto.

- *In $x = 0$:* per periodicità, il ramo a sinistra di $0$ ripete il tratto finale su $[0, 2 pi]$, quindi $lim_(x -> 0^-) f(x) = 4 pi^2 - (2 pi)^2 = 0$, mentre $lim_(x -> 0^+) f(x) = 4 pi^2$. La funzione ha un salto e la serie converge al punto medio:
  $ S(0) = 1 / 2 ( lim_(x -> 0^-) f(x) + lim_(x -> 0^+) f(x) ) = 1 / 2 (0 + 4 pi^2) = 2 pi^2 $
- *In $x = pi$:* punto interno a $(0, 2 pi)$ in cui $f$ è continua, quindi $S(pi) = f(pi) = 4 pi^2 - pi^2 = 3 pi^2$.

La risposta corretta è dunque la *(D)*.

=== Calcolo della norma quadratica via Bessel-Parseval

*Esercizio 6.* Sia $f$ una funzione $2 pi$-periodica e integrabile su $[-pi, pi]$ avente serie di Fourier:

$ S(x) = sqrt(3) + sum_(n=1)^infinity (sqrt(2) / sqrt(3))^n cos(n x) $

Determinare $norm(f)_2^2$ tra: *(A)* $5 pi$, *(B)* $9 pi$, *(C)* $5$, *(D)* $8 pi$.

Pur non conoscendo l'espressione esplicita di $f$, l'*uguaglianza di Bessel-Parseval* fornisce direttamente la norma quadratica a partire dai coefficienti $a_0 = sqrt(3)$, $a_n = (sqrt(2) / sqrt(3))^n$ e $b_n = 0$:

$ norm(f)_2^2 = 2 pi a_0^2 + pi sum_(n=1)^infinity (a_n^2 + b_n^2) = 2 pi (sqrt(3))^2 + pi sum_(n=1)^infinity (sqrt(2) / sqrt(3))^(2 n) = 6 pi + pi sum_(n=1)^infinity (2 / 3)^n $

La serie risultante è una *serie geometrica* di ragione $2 / 3$ che parte da $n = 1$; per applicare la formula della somma $1 / (1 - q)$ occorre far partire l'indice da $n = 0$ sottraendo il primo termine $(2 / 3)^0 = 1$:

$ norm(f)_2^2 = 6 pi + pi ( sum_(n=0)^infinity (2 / 3)^n - 1 ) = 6 pi + pi ( 1 / (1 - 2 / 3) - 1 ) = 6 pi + pi (3 - 1) = 8 pi $

La risposta corretta è quindi la *(D)*.
