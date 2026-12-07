#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Serie di Fourier

Le *serie di Fourier* sono serie di funzioni utilizzate per rappresentare segnali periodici e fenomeni oscillatori mediante la sovrapposizione di armoniche elementari. A differenza delle serie di Taylor, basate su potenze di $x$, esse impiegano funzioni trigonometriche elementari $cos(n x)$ e $sin(n x)$ con $n in NN$.

== Funzioni periodiche, ortogonalità e coefficienti di Fourier

=== Motivazione e confronto con le serie di Taylor

Un fenomeno oscillatorio periodico $f$ può essere descritto come somma (eventualmente infinita) di oscillazioni elementari di tipo $cos(n x)$ e $sin(n x)$, pesate da opportuni coefficienti reali. L'obiettivo è ricostruire l'intero andamento periodico combinando sole onde sinusoidali e cosinusoidali.

#v(0.8em)

Le serie di Taylor non bastano a rappresentare molte funzioni periodiche di interesse applicativo, poiché richiedono che $f$ sia di classe $C^infinity$. Un'onda triangolare periodica, ad esempio, presenta punti angolosi in cui la derivata non esiste: non essendo nemmeno $C^1$, non ammette sviluppo di Taylor.

#v(0.8em)

Nelle applicazioni compaiono spesso funzioni addirittura discontinue, come un *segnale digitale* (onda quadra) che alterna periodicamente i valori $0$ e $1$ rispetto al tempo $t$. Le serie di Fourier nascono proprio per estendere la rappresentazione in serie anche a funzioni non regolari o discontinue a tratti.

=== Richiami sulle funzioni periodiche

Una funzione $f: RR -> RR$ si dice *periodica di periodo $T > 0$* (o *$T$-periodica*) se soddisfa:

$ f(x + T) = f(x) quad forall x in RR $

Geometricamente, il grafico di $f$ si ripete identico dopo ogni intervallo di ampiezza $T$ lungo l'asse delle ascisse.

#v(0.8em)

*Multipli del periodo.* Se $f$ è $T$-periodica, allora è anche $n T$-periodica per ogni $n in NN$ ($n >= 1$). Nel caso $n = 2$, infatti, applicando due volte la definizione si ottiene:

$ f(x + 2 T) = f(x + T + T) = f(x + T) = f(x) quad forall x in RR $

Iterando lo stesso passaggio si verifica la periodicità per qualunque multiplo intero positivo $n T$.

#v(0.8em)

*Riscalamento dell'argomento.* Se $f$ è $T$-periodica e $alpha in RR$ con $alpha > 0$, la funzione $g(x) = f(alpha x)$ è $(T / alpha)$-periodica. Infatti, per ogni $x in RR$ vale:

$ g(x + T / alpha) = f(alpha (x + T / alpha)) = f(alpha x + T) = f(alpha x) = g(x) $

Poiché $sin x$ e $cos x$ hanno periodo $2 pi$, le funzioni $sin(n x)$ e $cos(n x)$ ($n in NN$, $n >= 1$) hanno periodo $2 pi / n$. Per la proprietà sui multipli interi del periodo, prendendo $n dot (2 pi / n) = 2 pi$, tutte le funzioni $sin(n x)$ e $cos(n x)$ risultano quindi anche *$2 pi$-periodiche*.

=== Polinomi trigonometrici

Si chiama *polinomio trigonometrico di grado $N$* una combinazione lineare finita delle funzioni costanti, coseno e seno fino alla frequenza $N$:

$ f(x) = a_0 + sum_(n=1)^N (a_n cos(n x) + b_n sin(n x)), quad a_0, a_n, b_n in RR $

Il grado $N$ è il massimo coefficiente della $x$ che compare effettivamente (con coefficiente non nullo) in $cos(n x)$ o $sin(n x)$. Ad esempio, $f(x) = sqrt(2) - 1/2 cos(3 x) + 5 / sqrt(3) sin(7 x)$ è un polinomio trigonometrico di grado $7$.

#v(0.8em)

Così come un polinomio algebrico $sum_(n=0)^N a_n x^n$ è combinazione lineare di potenze di $x$, il polinomio trigonometrico gode di analoghe proprietà di chiusura algebrica:

- *Somme e differenze.* La somma o la differenza di due polinomi trigonometrici è ancora un polinomio trigonometrico.
- *Prodotti.* Moltiplicando due polinomi trigonometrici compaiono potenze o prodotti incrociati (come $cos^2 x$ o $cos(n x) cos(k x)$), che si riconducono a somme di seni e coseni di grado $1$ tramite le formule di Werner:

$ cos^2 x = (1 + cos(2 x)) / 2 = 1/2 + 1/2 cos(2 x) $

$ cos(n x) cos(k x) = 1/2 cos((n + k) x) + 1/2 cos((n - k) x) $

Il prodotto di due polinomi trigonometrici è quindi ancora un polinomio trigonometrico; in particolare, moltiplicando termini di grado $n$ e $k$ si ottiene grado $n + k$, esattamente come avviene per le potenze $x^n dot x^k = x^(n+k)$.

#v(0.8em)

*Limiti dei polinomi trigonometrici.* Essendo somme finite di funzioni $2 pi$-periodiche e infinitamente derivabili, tutti i polinomi trigonometrici sono $2 pi$-periodici e di classe $C^infinity (RR)$. Di conseguenza, funzioni periodiche non $C^1$ o discontinue non possono mai essere scritte come polinomi trigonometrici, ma richiedono serie infinite.

=== Relazioni di ortogonalità

Per qualunque coppia di interi $n, k >= 1$, valgono su $[-pi, pi]$ le tre identità integrali fondamentali di ortogonalità:

$ integral_(-pi)^pi cos(n x) cos(k x) dif x = cases(0 & "se " k != n, pi & "se " k = n) $

$ integral_(-pi)^pi sin(n x) sin(k x) dif x = cases(0 & "se " k != n, pi & "se " k = n) $

$ integral_(-pi)^pi cos(n x) sin(k x) dif x = 0 quad forall n, k >= 1 $

*Verifica della prima identità.* Trasformando il prodotto mediante la formula trigonometrica si ha:

$ integral_(-pi)^pi cos(n x) cos(k x) dif x = integral_(-pi)^pi (1/2 cos((n + k) x) + 1/2 cos((n - k) x)) dif x $

- *Caso $n != k$.* Entrambi i coefficienti $(n + k)$ e $(n - k)$ sono non nulli, quindi la primitiva è immediata:
  $ [ (sin((n + k) x)) / (2(n + k)) + (sin((n - k) x)) / (2(n - k)) ]_(-pi)^pi = 0 $
  poiché il seno si annulla in tutti i multipli interi di $pi$.
- *Caso $n = k$.* Il termine $(n - k) x$ vale $0$ e $cos(0) = 1$, perciò l'integrale diventa:
  $ integral_(-pi)^pi (1/2 cos(2 n x) + 1/2) dif x = [ (sin(2 n x)) / (4 n) ]_(-pi)^pi + 1/2 dot 2 pi = 0 + pi = pi $

Le altre due relazioni di ortogonalità si dimostrano in modo del tutto analogo mediante le corrispondenti formule prodotto-somma.

=== Coefficienti e serie di Fourier

==== Derivazione dei coefficienti (formule di Eulero-Fourier)

Supponiamo, in via euristica, che una funzione $f(x)$ sia rappresentabile tramite una serie trigonometrica convergente per ogni $x in RR$ e che sia lecito scambiare il segno di integrale con la somma della serie ($integral sum = sum integral$):

$ f(x) = a_0 + sum_(n=1)^infinity (a_n cos(n x) + b_n sin(n x)), quad a_0, a_n, b_n in RR $

Come nella serie di Taylor i coefficienti $c_n = f^((n))(0) / n!$ sono univocamente legati a $f$, le relazioni di ortogonalità consentono di ricavare $a_0, a_n, b_n$ in funzione di $f$:

1. *Calcolo di $a_0$.* Integrando entrambi i membri su $[-pi, pi]$ e scambiando serie e integrale:
   $ integral_(-pi)^pi f(x) dif x = integral_(-pi)^pi a_0 dif x + sum_(n=1)^infinity ( a_n integral_(-pi)^pi cos(n x) dif x + b_n integral_(-pi)^pi sin(n x) dif x ) = 2 pi a_0 $
   Poiché gli integrali di $cos(n x)$ e $sin(n x)$ su un intero periodo $[-pi, pi]$ sono nulli per ogni $n >= 1$, si ricava $a_0 = 1 / (2 pi) integral_(-pi)^pi f(x) dif x$, ovvero il *valore medio* di $f$ su $[-pi, pi]$.

2. *Calcolo di $a_k$ ($k >= 1$).* Moltiplicando la serie per $cos(k x)$ e integrando su $[-pi, pi]$:
   $ integral_(-pi)^pi f(x) cos(k x) dif x = a_0 integral_(-pi)^pi cos(k x) dif x + sum_(n=1)^infinity ( a_n integral_(-pi)^pi cos(n x) cos(k x) dif x + b_n integral_(-pi)^pi sin(n x) cos(k x) dif x ) $
   Il termine con $a_0$ e tutti gli integrali misti $sin(n x) cos(k x)$ si annullano; per ortogonalità sopravvive il solo addendo $n = k$, che fornisce $a_k pi$.

3. *Calcolo di $b_k$ ($k >= 1$).* Moltiplicando analogamente per $sin(k x)$ e integrando su $[-pi, pi]$, per ortogonalità sopravvive unicamente il termine $n = k$, che dà $b_k pi$.

Si ottengono così i *coefficienti di Fourier* di $f$ (formule di Eulero-Fourier):

$ a_0 = 1 / (2 pi) integral_(-pi)^pi f(x) dif x, quad a_n = 1 / pi integral_(-pi)^pi f(x) cos(n x) dif x, quad b_n = 1 / pi integral_(-pi)^pi f(x) sin(n x) dif x quad (n >= 1) $

==== Definizione formale e proprietà di parità

*Definizione.* Sia $f: RR -> RR$ una funzione #ipotesi[$2 pi$-periodica e integrabile su $[-pi, pi]$] (es. continua a tratti). Si chiama *serie di Fourier di $f$* la serie trigonometrica:

$ a_0 + sum_(n=1)^infinity (a_n cos(n x) + b_n sin(n x)) $

dove $a_0, a_n, b_n$ sono i coefficienti di Fourier di $f$.

#v(0.8em)

*Avvertenza sulla convergenza.* La definizione associa formalmente una serie alla funzione $f$, ma non garantisce a priori che la serie converga né che la sua somma coincida con $f(x)$. Come avviene per la serie di Taylor, lo studio della convergenza richiede teoremi specifici.

#v(0.8em)

*Semplificazioni per simmetria.* Sfruttando la simmetria dell'intervallo $[-pi, pi]$, la parità di $f$ annulla metà dei coefficienti:

- *Funzione pari ($f(-x) = f(x)$).* Per ogni $n >= 1$ il prodotto $f(x) sin(n x)$ è dispari, quindi $b_n = 1 / pi integral_(-pi)^pi f(x) sin(n x) dif x = 0$. La serie contiene *soli coseni* (oltre all'eventuale costante $a_0$).
- *Funzione dispari ($f(-x) = -f(x)$).* Sia $f(x)$ sia $f(x) cos(n x)$ sono dispari, perciò $a_0 = 0$ e $a_n = 1 / pi integral_(-pi)^pi f(x) cos(n x) dif x = 0$ per ogni $n >= 1$. La serie contiene *soli seni*.

#nota-esame(titolo: "Nota d'esame — Simmetrie e integrali dei coefficienti")[
  Senza integrare $f$: se nella serie mancano i seni ($b_n = 0$) $f$ è *pari*; se mancano i coseni e $a_0 = 0$, $f$ è *dispari*. Inoltre $integral_(-pi)^pi f(x) dif x = 2 pi a_0$, $integral_(-pi)^pi f(x) cos(n x) dif x = pi a_n$ e $integral_(-pi)^pi f(x) sin(n x) dif x = pi b_n$.
]

=== Esempio: onda a dente di sega

Determiniamo la serie di Fourier della funzione $f(x) = x$ definita su $(-pi, pi)$ ed estesa per $2 pi$-periodicità a tutto $RR$, detta *onda a dente di sega*. Poiché $f$ è integrabile su $[-pi, pi]$ ed è *dispari*, tutti i coefficienti dei coseni si annullano ($a_0 = a_n = 0$ per ogni $n >= 1$) e la serie è di soli seni.

#v(0.8em)

Per il calcolo di $b_n$, osserviamo che su $(-pi, pi)$ l'integranda $x sin(n x)$ è il prodotto di due funzioni dispari ed è quindi *pari*; integrando su $[-pi, pi]$ possiamo ridurre l'intervallo a $[0, pi]$ raddoppiando il risultato e integrare per parti:

$ b_n = 1 / pi integral_(-pi)^pi x sin(n x) dif x = 2 / pi integral_0^pi x sin(n x) dif x = 2 / pi ( [ -(x cos(n x)) / n ]_0^pi + 1 / n integral_0^pi cos(n x) dif x ) $

Il secondo integrale vale $[sin(n x) / n^2]_0^pi = 0$. Nel termine di bordo il contributo in $x = 0$ è nullo, mentre in $x = pi$ resta:

$ b_n = 2 / pi (- (pi cos(n pi)) / n) = - 2 / n cos(n pi) $

Ricordando che $cos(n pi) = (-1)^n$, si ha $-cos(n pi) = (-1)^(n+1)$ e dunque $b_n = (-1)^(n+1) 2 / n$. La serie di Fourier dell'onda a dente di sega è pertanto:

$ sum_(n=1)^infinity (-1)^(n+1) 2 / n sin(n x) = 2 sin x - sin(2 x) + 2 / 3 sin(3 x) - 1 / 2 sin(4 x) + dots.c $
