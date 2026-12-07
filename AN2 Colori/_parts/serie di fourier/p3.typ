#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Bessel-Parseval, convergenza puntuale e forma complessa

La convergenza in norma quadratica ($lim_(N -> infinity) norm(f - S_N)_2 = 0$) assicura che l'area dello scarto quadratico tra $f$ e la ridotta $S_N$ si riduca a zero al crescere di $N$. A differenza delle serie di Taylor, che richiedono $f in C^infinity$, questa convergenza *in media* vale per ogni funzione #ipotesi[$2 pi$-periodica e integrabile su $[-pi, pi]$].

=== Uguaglianza di Bessel-Parseval

Dal calcolo esplicito di $norm(f - S_N)_2^2$ svolto nella parte precedente vale, per ogni $N >= 1$, l'identità:

$ 2 pi a_0^2 + pi sum_(n=1)^N (a_n^2 + b_n^2) = norm(f)_2^2 - norm(f - S_N)_2^2 $

Poiché per il teorema di convergenza in norma quadratica risulta $lim_(N -> infinity) norm(f - S_N)_2^2 = 0$, passando al limite per $N -> infinity$ si ottiene l'*uguaglianza di Bessel-Parseval*:

$ 2 pi a_0^2 + pi sum_(n=1)^infinity (a_n^2 + b_n^2) = norm(f)_2^2 = integral_(-pi)^pi abs(f(x))^2 dif x $

L'uguaglianza assume un duplice valore teorico e pratico:

- *Bilancio energetico:* nelle applicazioni fisiche $norm(f)_2^2$ misura l'energia complessiva del segnale periodico, che coincide con la somma delle energie associate alle singole armoniche elementari.
- *Calcolo di serie e norme:* permette di trovare la somma di $sum (a_n^2 + b_n^2)$ da $f$, o di ricavare $norm(f)_2^2$ dai soli coefficienti.

#nota-esame(titolo: [Disuguaglianza di Bessel e stima su $a_0$])[
  Poiché tutti i termini $a_n^2 + b_n^2 >= 0$, da Parseval segue subito *$2 pi a_0^2 <= norm(f)_2^2$*, cioè *$abs(a_0) <= norm(f)_2 / sqrt(2 pi)$* (e troncando la somma si ottiene la stima inferiore $2 pi a_0^2 + pi sum_(n=1)^N (a_n^2 + b_n^2) <= norm(f)_2^2$, usata nei temi d'esame 2022–2025).
]

=== Convergenza puntuale della serie di Fourier

La convergenza in norma quadratica garantisce un avvicinamento *in media* su $[-pi, pi]$, ma non assicura che in un punto fissato $x_0 in [-pi, pi]$ si abbia $S_N (x_0) -> f(x_0)$ (*convergenza puntuale*). Poter scrivere l'uguaglianza puntuale $f(x) = a_0 + sum_(n=1)^infinity (a_n cos(n x) + b_n sin(n x))$ dipende dalle proprietà di *regolarità* di $f$.

==== Funzioni regolari a tratti

*Definizione.* Sia $f: RR -> RR$ una funzione $2 pi$-periodica e integrabile su $[-pi, pi]$. Si dice che $f$ è *regolare a tratti* se esiste un numero finito di punti

$ -pi = x_0 < x_1 < x_2 < dots.c < x_m = pi $

tali che:
1. in ciascun sottointervallo aperto $(x_i, x_(i+1))$, la funzione $f$ è di classe $C^1$ (derivabile con derivata continua);
2. in ogni nodo $x_i$ esistono finiti tutti i limiti laterali della funzione e della derivata:
   $ lim_(x -> x_i^-) f(x), quad lim_(x -> x_i^+) f(x), quad lim_(x -> x_i^-) f'(x), quad lim_(x -> x_i^+) f'(x) $

In altri termini, una funzione regolare a tratti ammette su $[-pi, pi]$ al più un numero finito di punti di discontinuità, e sia $f$ sia $f'$ presentano unicamente *discontinuità a salto* (limiti destri e sinistri eventualmente distinti, ma sempre finiti).

*Esempio (continua ma non regolare a tratti).* Consideriamo su $[-pi, pi]$ la funzione (estesa per $2 pi$-periodicità):

$ f(x) = cases(-x & "se " -pi <= x < 0, sqrt(x) & "se " 0 <= x <= pi) $

Sebbene $f$ sia continua in $x = 0$, non è regolare a tratti perché la derivata destra diverge:

$ lim_(x -> 0^+) f'(x) = lim_(x -> 0^+) 1 / (2 sqrt(x)) = +infinity $

*Esempio (discontinua ma regolare a tratti).* Consideriamo su $[-pi, pi]$ la funzione (estesa per $2 pi$-periodicità):

$ f(x) = cases(x + 1 & "se " -pi <= x < 0, x^2 & "se " 0 <= x <= pi) $

La funzione presenta discontinuità a salto in $x = 0$ e in $x = plus.minus pi$. Tuttavia la sua derivata $f'(x)$ vale $1$ per $x < 0$ e $2 x$ per $x > 0$: tutti i limiti laterali di $f$ e $f'$ sono finiti, quindi $f$ è *regolare a tratti*.

==== Teorema di convergenza puntuale

*Teorema (convergenza puntuale della serie di Fourier).* Sia $f$ una funzione #ipotesi[$2 pi$-periodica, integrabile su $[-pi, pi]$ e regolare a tratti]. Allora la serie di Fourier di $f$ converge in ogni punto $x_0 in RR$ al valore:

$ lim_(N -> infinity) S_N (x_0) = 1 / 2 ( lim_(x -> x_0^-) f(x) + lim_(x -> x_0^+) f(x) ) $

Il teorema fornisce una classificazione completa del comportamento puntuale:

- *Convergenza ovunque:* per qualunque funzione regolare a tratti, la serie di Fourier non diverge né oscilla mai in alcun punto di $RR$.
- *Punti di continuità:* se $f$ è continua in $x_0$, i due limiti laterali coincidono con $f(x_0)$ e la serie converge esattamente a $f(x_0)$.
- *Punti di salto:* se $f$ presenta una discontinuità a salto in $x_0$, la serie converge al *punto medio del salto*.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Esempio grafico.* Per la funzione regolare a tratti illustrata a lato, con un salto in $x_0$ tra il limite sinistro $5$ e il limite destro $1$, la serie di Fourier converge a $f(x)$ in ogni punto di continuità (come $x = -1$) e al valore $1 / 2 (5 + 1) = 3$ nel punto di salto $x_0$.
  ],
  [
    #img-flag("appunti_an2-c10-p3-05", pagina: 7, src: "page_6_chart_0.jpg", kind: "diagram", desc: "Piano cartesiano con assi x e y: grafico di una funzione 2pi-periodica regolare a tratti y = f(x). Nel punto di continuità x = -1 è evidenziato il punto (-1, f(-1)) a cui converge la serie di Fourier. Nel punto di salto x_0 la funzione presenta discontinuità a salto con limite sinistro 5 (estremo aperto in (x_0, 5)) e limite destro 1 (estremo aperto in (x_0, 1)); in corrispondenza di x_0 è evidenziato con punto pieno il valore 1/2 (5 + 1) = 3, punto medio del salto a cui converge la serie di Fourier.")
  ],
)

#v(0.8em)

*Comportamento delle ridotte al salto.* Ogni somma parziale $S_N$ è un polinomio trigonometrico continuo di classe $C^infinity$, quindi non può compiere un salto istantaneo. Avvicinandosi a $f$ sul resto dell'intervallo, le curve $S_N$ attraversano rapidamente la discontinuità e convergono al limite esattamente sul punto medio del salto.

*Esempio (onda quadra).* Consideriamo il segnale digitale periodico definito su $[-pi, pi)$ ed esteso per $2 pi$-periodicità a tutto $RR$:

$ f(x) = cases(1 & "se " x in [0, pi), 0 & "se " x in [-pi, 0)) $

La funzione è regolare a tratti e presenta discontinuità a salto di ampiezza unitaria in tutti i multipli $x = k pi$ ($k in ZZ$). Applicando il teorema, la sua serie di Fourier converge ovunque a:

$ cases(f(x) & "se " x != k pi, 1 / 2 & "se " x = k pi) quad (k in ZZ) $

indipendentemente dal valore assunto da $f$ esattamente nei punti di salto.

#nota-attenzione(titolo: [Trappola d'esame — Saldatura periodica agli estremi ($-pi$ e $pi$)])[
  Quando l'esercizio chiede quanto vale la serie in $x = pi$ (oppure $x = -pi$), *non guardare solo un estremo*! Per $2 pi$-periodicità, il ramo subito a destra di $pi$ è la replica del ramo subito a destra di $-pi$:
  $ S(pi) = S(-pi) = 1 / 2 ( lim_(x -> pi^-) f(x) + lim_(x -> (-pi)^+) f(x) ) $
]

=== Estensione a funzioni di periodo generico $T$

Nelle applicazioni fisiche i fenomeni periodici hanno in genere un periodo $T > 0$ arbitrario anziché $2 pi$. Consideriamo quindi $f: [-T / 2, T / 2] -> RR$ integrabile ed estesa per $T$-periodicità su $RR$ (o su qualunque intervallo di ampiezza $T$, come $[0, T]$).

Per costruire la serie mediante armoniche $T$-periodiche si riscalano le funzioni base ponendo la pulsazione fondamentale $omega = (2 pi) / T$:

$ cos((2 pi) / T n x) = cos(n omega x), quad sin((2 pi) / T n x) = sin(n omega x) $

I *coefficienti di Fourier* su $[-T / 2, T / 2]$ assumono la forma:

$ a_0 = 1 / T integral_(-T / 2)^(T / 2) f(x) dif x, quad a_n = 2 / T integral_(-T / 2)^(T / 2) f(x) cos((2 pi) / T n x) dif x, quad b_n = 2 / T integral_(-T / 2)^(T / 2) f(x) sin((2 pi) / T n x) dif x $

Corrispondentemente, l'*uguaglianza di Bessel-Parseval* per funzioni $T$-periodiche diventa:

$ norm(f)_2^2 = integral_(-T / 2)^(T / 2) abs(f(x))^2 dif x = T a_0^2 + T / 2 sum_(n=1)^infinity (a_n^2 + b_n^2) $

Per $T = 2 pi$ (cioè $omega = 1$) si ritrovano esattamente tutte le formule del caso standard; anche i risultati di convergenza in norma quadratica e puntuale restano invariati sostituendo $[-pi, pi]$ con $[-T / 2, T / 2]$.

=== Serie di Fourier in forma complessa

In molti testi scientifici e applicativi la serie di Fourier è scritta in forma compatta mediante esponenziali complessi (argomento complementare rispetto al programma d'esame):

$ sum_(n=-infinity)^(+infinity) c_n e^(i n x), quad c_n in CC, quad i = sqrt(-1) $

dove la ridotta $N$-esima simmetrica è definita da $S_N (x) = sum_(n=-N)^N c_n e^(i n x)$, sommando cioè dall'indice $0$ verso gli interi positivi e negativi fino a $plus.minus N$.

*Equivalenza con la forma reale.* Ricordando le *formule di Eulero* $e^(i theta) = cos theta + i sin theta$ ed $e^(-i theta) = cos theta - i sin theta$ ($theta in RR$), si esprimono coseno e seno come:

$ cos theta = (e^(i theta) + e^(-i theta)) / 2, quad sin theta = (e^(i theta) - e^(-i theta)) / (2 i) $

Sostituendo $theta = n x$ nella serie reale $a_0 + sum_(n=1)^infinity (a_n cos(n x) + b_n sin(n x))$ e utilizzando $1 / i = -i$, si raccolgono i termini in $e^(i n x)$ ed $e^(-i n x)$:

$ a_0 + sum_(n=1)^infinity ( a_n (e^(i n x) + e^(-i n x)) / 2 + b_n (e^(i n x) - e^(-i n x)) / (2 i) ) = a_0 + sum_(n=1)^infinity ( (a_n - i b_n) / 2 e^(i n x) + (a_n + i b_n) / 2 e^(-i n x) ) $

Definendo i coefficienti complessi:

$ c_0 = a_0 in RR, quad c_n = (a_n - i b_n) / 2, quad c_(-n) = (a_n + i b_n) / 2 quad (n >= 1) $

la somma sui termini con $e^(-i n x)$ ($n >= 1$) può essere riscritta con indice negativo da $-infinity$ a $-1$; inglobando anche $c_0$ per $n = 0$ si ottiene la serie bilatera:

$ c_0 + sum_(n=1)^infinity c_n e^(i n x) + sum_(n=1)^infinity c_(-n) e^(-i n x) = sum_(n=-infinity)^(+infinity) c_n e^(i n x) $

Poiché $a_n, b_n in RR$, i coefficienti di indice opposto soddisfano la relazione di simmetria coniugata $overline(c_n) = c_(-n)$.
