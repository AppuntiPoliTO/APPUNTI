#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Cambio di variabili e coordinate polari

=== Cambio di variabili negli integrali doppi

A differenza delle formule di riduzione cartesiane, il cambio di variabili negli integrali doppi non serve tanto a semplificare la funzione integranda $f(x, y)$, quanto a *trasformare un dominio $D$ curvo o ruotato* in una regione $D'$ elementare (tipicamente un *rettangolo*).

==== Richiamo: integrazione per sostituzione in una variabile

Per calcolare $integral_a^b f(x) dif x$ si introduce una nuova variabile $t$ tramite $x = phi.alt(t)$, con $phi.alt: [a', b'] -> [a, b]$ di classe $C^1$ e $phi.alt'(t) != 0$ (condizione che garantisce l'iniettività). Sostituendo $dif x = phi.alt'(t) dif t$ e trasformando gli estremi in $a' = phi.alt^(-1)(a)$ e $b' = phi.alt^(-1)(b)$, si ottiene:

$ integral_a^b f(x) dif x = integral_(a')^(b') f(phi.alt(t)) phi.alt'(t) dif t $

In una variabile il dominio resta comunque un intervallo e la sostituzione mira a semplificare la ricerca della primitiva. Il fattore $phi.alt'(t)$ compensa però la variazione di lunghezza dell'intervallo di integrazione.

*Esempio di compensazione.* Si consideri $integral_0^(pi/2) sin(2x) dif x$, corrispondente all'area sotto $sin(2x)$ su $[0, pi/2]$. Ponendo $x = phi.alt(t) = t/2$, si ha $dif x = 1/2 dif t$, mentre gli estremi diventano $t = 0$ e $t = pi$:
$ integral_0^(pi/2) sin(2x) dif x = integral_0^pi sin t dot 1/2 dif t $

*Ruolo di $phi.alt'(t)$.* Nel nuovo integrale l'intervallo di integrazione raddoppia passando da $[0, pi/2]$ a $[0, pi]$. Il fattore costante $phi.alt'(t) = 1/2$ dimezza l'altezza integrata, ristabilendo l'uguaglianza delle due aree. Negli integrali doppi un fattore analogo correggerà la deformazione delle aree.

==== Formula generale in due variabili e matrice jacobiana

In $RR^2$ si esprimono le coordinate cartesiane $(x, y)$ in funzione di due nuove variabili $(u, v)$ mediante un campo vettoriale $Phi: RR^2 -> RR^2$:

$ cases(x = x(u, v), y = y(u, v)) quad <==> quad (x, y) = Phi(u, v) $

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Cambio di coordinate ammissibile.* La trasformazione $Phi: D'_(u v) -> D_(x y)$ è utilizzabile se soddisfa tre condizioni:
    - #ipotesi[Biettività:] corrispondenza biunivoca tra $D'$ e $D$ (salvo al più bordi di area nulla).
    - #ipotesi[Regolarità $C^1$:] le componenti $x(u, v)$ e $y(u, v)$ hanno derivate parziali prime continue.
    - #ipotesi[Jacobiano non nullo:] $det J Phi(u, v) != 0$ su $D'$ (salvo insiemi di area nulla).
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p3-03.typ") /* figura appunti_an2-c3-p3-03, pagina 2: Due piani cartesiani affiancati: a sinistra il piano con assi u, v contenente la regione e */
  ],
)

#v(0.8em)

La *matrice jacobiana* di $Phi$ raccoglie lungo le righe i gradienti delle due componenti $x(u, v)$ e $y(u, v)$, e il suo determinante è detto brevemente *jacobiano*:

$ J Phi(u, v) = mat((partial x) / (partial u), (partial x) / (partial v); (partial y) / (partial u), (partial y) / (partial v)) , quad det J Phi(u, v) != 0 $

Sia $f: D -> RR$ integrabile su $D subset.eq RR^2$ e sia $Phi: D'_(u v) -> D_(x y)$ un cambio di coordinate ammissibile. Vale allora la *formula di cambiamento di variabili*:

$ integral_(D_(x y)) f(x, y) dif x dif y = integral_(D'_(u v)) f(x(u, v), y(u, v)) abs(det J Phi(u, v)) dif u dif v $

Il valore assoluto dello jacobiano $abs(det J Phi(u, v))$ estende il fattore correttivo $phi.alt'(t)$ al caso bidimensionale, compensando la dilatazione o contrazione locale delle aree operata da $Phi$. Salvo suggerimento esplicito nel testo dell'esercizio, non si inventano trasformazioni arbitrarie ma ci si riconduce alle varianti standard delle coordinate polari.

=== Coordinate polari nel piano

==== Definizione, jacobiano e settori circolari

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Parametrizzazione polare.* Un punto $P = (x, y)$ del piano è individuato dalla distanza dall'origine $rho = norm(O P) >= 0$ e dall'angolo $theta$ formato dal vettore $O P$ con il semiasse positivo delle ascisse:
    $ cases(x = rho cos theta, y = rho sin theta) , quad Phi(rho, theta) = (rho cos theta, rho sin theta) $
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p3-04.typ") /* figura appunti_an2-c3-p3-04, pagina 4: Piano cartesiano con assi x, y e origine O: punto P = (x, y) nel primo quadrante collegato */
  ],
)

#v(0.8em)

*Calcolo dello jacobiano.* Derivando $x = rho cos theta$ e $y = rho sin theta$ rispetto a $rho$ e $theta$, il determinante della matrice jacobiana vale:

$ J Phi(rho, theta) = mat(cos theta, -rho sin theta; sin theta, rho cos theta) => det J Phi(rho, theta) = rho cos^2 theta + rho sin^2 theta = rho >= 0 $

Poiché $rho >= 0$, si ha $abs(det J Phi(rho, theta)) = rho$. La perdita di biettività e l'annullamento dello jacobiano in $rho = 0$ riguardano soltanto l'origine, cioè un insieme di area nulla che non altera la validità dell'integrale.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Da rettangoli a settori circolari.* Nel piano $(rho, theta)$ il rettangolo $D' = [a, b] times [alpha, beta]$ impone distanza dall'origine $a <= rho <= b$ (corona circolare) e direzione $alpha <= theta <= beta$. La mappa $Phi$ trasforma quindi $D'$ in un settore di corona circolare nel piano $(x, y)$. In particolare, un cerchio di raggio $R$ centrato nell'origine si scrive come $0 <= rho <= R$, $0 <= theta <= 2 pi$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p3-05.typ") /* figura appunti_an2-c3-p3-05, pagina 5: Due piani affiancati collegati dalla freccia Phi: a sinistra il piano con assi rho, theta  */
  ],
)

#v(0.8em)

*Vantaggio rispetto alle cartesiane.* Integrare per verticali su un settore circolare in coordinate $(x, y)$ obbliga a spezzare il dominio in tre regioni $D_1, D_2, D_3$ perché cambiano le espressioni dei bordi inferiore e superiore. In coordinate polari lo stesso insieme diventa il rettangolo $D'$ a estremi costanti.

*Formula operativa in coordinate polari.* Sostituendo $x$, $y$ e il *fattore jacobiano $rho$*, l'integrale su $D$ si riduce a:

$ integral_D f(x, y) dif x dif y = integral_(D') f(rho cos theta, rho sin theta) dot rho dif rho dif theta $

#nota-attenzione(titolo: "Trappola d'esame — Dimenticare lo jacobiano o i semiassi")[
  Omettere $rho$ (in polari standard/traslate) oppure scrivere $rho$ invece di *$a b rho$* nelle *polari ellittiche* ($x = a rho cos theta, y = b rho sin theta$) rende il risultato errato anche con estremi di $D'$ perfetti. Ricorda inoltre il *valore assoluto* $|det J Phi|$ nelle trasformazioni lineari con determinante negativo!
]

==== Esempio: integrazione su un quarto di cerchio

Si calcoli $integral_D x dif x dif y$, dove $D = {(x, y) in RR^2 | x >= 0, quad y >= 0, quad x^2 + y^2 <= 1}$.

#v(0.8em)

*1. Disegno e limiti delle cartesiane.* Le disequazioni selezionano la parte del cerchio unitario contenuta nel primo quadrante. Integrando per verticali in coordinate cartesiane, il bordo superiore è $y = sqrt(1 - x^2)$, che introduce una radice scomoda nei calcoli successivi.

#v(0.8em)

*2. Descrizione polare $D'$.* In coordinate polari il cerchio unitario corrisponde a $0 <= rho <= 1$, mentre la restrizione al primo quadrante fissa l'angolo tra $0$ e $pi/2$. Il dominio trasformato è il rettangolo $D' = [0, 1] times [0, pi/2]$.

*3. Riduzione e calcolo.* Applicando la formula con $x = rho cos theta$ e lo jacobiano $rho$, si integra sul rettangolo $D'$:

$ integral_D x dif x dif y &= integral_(D') (rho cos theta) dot rho dif rho dif theta = integral_0^(pi/2) (integral_0^1 rho^2 cos theta dif rho) dif theta \
&= integral_0^(pi/2) [1/3 rho^3 cos theta]_0^1 dif theta = 1/3 integral_0^(pi/2) cos theta dif theta = [1/3 sin theta]_0^(pi/2) = 1/3 $

=== Varianti standard delle coordinate polari

==== Coordinate polari traslate

*Spostamento del polo.* Se il dominio è un cerchio di centro $P_0 = (x_0, y_0) != (0, 0)$ e raggio $R$, ossia $(x - x_0)^2 + (y - y_0)^2 <= R^2$, le polari centrate nell'origine complicano l'equazione del bordo. Si posiziona invece il polo in $P_0$, misurando da esso la distanza $rho$ e l'angolo $theta$:
$ cases(x = x_0 + rho cos theta, y = y_0 + rho sin theta) $

#v(0.8em)

Con questa scelta il cerchio torna a essere il rettangolo $0 <= rho <= R$, $0 <= theta <= 2 pi$. Derivando rispetto a $rho$ e $theta$, le costanti additive $x_0$ e $y_0$ si annullano: la matrice jacobiana coincide con quella delle polari standard e vale ancora $det J Phi(rho, theta) = rho$.

*Esempio (semicerchio traslato).* Si calcoli $integral_D y dif x dif y$, dove $D = {(x, y) in RR^2 | (x - 3)^2 + y^2 <= 9, quad y >= 0}$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Impostazione.* L'equazione $(x - 3)^2 + y^2 <= 9$ individua il cerchio di centro $(3, 0)$ e raggio $R = 3$; la condizione $y >= 0$ seleziona il semicerchio superiore. Si adottano le polari traslate con $x_0 = 3$ e $y_0 = 0$:
    $ cases(x = 3 + rho cos theta, y = rho sin theta) , quad det J Phi(rho, theta) = rho $
    La distanza dal centro varia in $0 <= rho <= 3$ e gli angoli coprono la metà superiore in $0 <= theta <= pi$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p3-10.typ") /* figura appunti_an2-c3-p3-10, pagina 8: Piano cartesiano con assi x, y: semicerchio superiore D ombreggiato per y >= 0 di centro ( */
  ],
)

#v(0.8em)

Sostituendo $y = rho sin theta$ e moltiplicando per lo jacobiano $rho$, si calcola l'integrale sul rettangolo $[0, 3] times [0, pi]$:

$ integral_D y dif x dif y &= integral_(D') (rho sin theta) dot rho dif rho dif theta = integral_0^pi (integral_0^3 rho^2 sin theta dif rho) dif theta \
&= integral_0^pi [rho^3 / 3 sin theta]_0^3 dif theta = 9 integral_0^pi sin theta dif theta = 9 [-cos theta]_0^pi = 18 $

==== Coordinate polari asimmetriche (ellittiche)

*Riduzione di un'ellisse a cerchio unitario.* Un'ellisse centrata nell'origine di semiassi $a, b > 0$ ha equazione $x^2 / a^2 + y^2 / b^2 <= 1$. Scalando le due coordinate con i rispettivi semiassi si ottengono le *coordinate polari asimmetriche* (spesso dette impropriamente *ellittiche*):
$ cases(x = a rho cos theta, y = b rho sin theta) $

#v(0.8em)

Sostituendo nella disequazione dell'ellisse, i semiassi $a$ e $b$ si semplificano e l'insieme si riduce al rettangolo $0 <= rho <= 1$, $0 <= theta <= 2 pi$:

$ (a^2 rho^2 cos^2 theta) / a^2 + (b^2 rho^2 sin^2 theta) / b^2 <= 1 quad ==> quad rho^2 (cos^2 theta + sin^2 theta) <= 1 quad ==> quad rho <= 1 $

*Jacobiano.* Il determinante della matrice jacobiana contiene ora il prodotto dei due semiassi:

$ det J Phi(rho, theta) = mat(delim: "|", a cos theta, -a rho sin theta; b sin theta, b rho cos theta) = a b rho cos^2 theta + a b rho sin^2 theta = a b rho >= 0 $

Poiché $a, b > 0$ e $rho >= 0$, nell'integrale si inserisce $a b rho$: trascurare i fattori $a$ e $b$ è l'errore più frequente nell'uso di queste coordinate.

==== Coordinate polari asimmetriche traslate

Quando l'ellisse ha centro $(x_0, y_0)$ e semiassi $a, b > 0$, la sua equazione canonica è $(x - x_0)^2 / a^2 + (y - y_0)^2 / b^2 <= 1$. Si combinano traslazione e riscalamento:

$ cases(x = x_0 + a rho cos theta, y = y_0 + b rho sin theta) , quad det J Phi(rho, theta) = a b rho $

Le costanti $x_0, y_0$ scompaiono nella derivazione, lasciando invariato lo jacobiano $a b rho$, mentre l'intera ellisse resta descritta da $0 <= rho <= 1$ e $0 <= theta <= 2 pi$.

*Esempio (semiellisse traslata).* Si calcoli $integral_D y^2 dif x dif y$, dove $D = {(x, y) in RR^2 | 4(x - 3)^2 + 9(y - 2)^2 <= 36, quad y >= 2}$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Forma canonica e cambio di variabili.* Dividendo la prima disequazione per $36$ si ottiene $(x - 3)^2 / 9 + (y - 2)^2 / 4 <= 1$: è la semiellisse superiore ($y >= 2$) di centro $(3, 2)$ e semiassi $a = 3$, $b = 2$. Si pone:
    $ cases(x = 3 + 3 rho cos theta, y = 2 + 2 rho sin theta) , quad det J Phi(rho, theta) = 3 dot 2 dot rho = 6 rho $
    La semiellisse corrisponde a $D' = [0, 1] times [0, pi]$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p3-12.typ") /* figura appunti_an2-c3-p3-12, pagina 11: Piano cartesiano con assi x, y: semiellisse superiore D ombreggiata nella regione y >= 2,  */
  ],
)

#v(0.8em)

*2. Calcolo dell'integrale.* Sostituendo $y = 2 + 2 rho sin theta$ e moltiplicando per lo jacobiano $6 rho$:

$ integral_D y^2 dif x dif y &= integral_(D') (2 + 2 rho sin theta)^2 dot 6 rho dif rho dif theta \
&= 6 integral_0^pi (integral_0^1 (4 rho + 8 rho^2 sin theta + 4 rho^3 sin^2 theta) dif rho) dif theta \
&= 6 integral_0^pi [2 rho^2 + 8/3 rho^3 sin theta + rho^4 sin^2 theta]_0^1 dif theta \
&= 6 integral_0^pi (2 + 8/3 sin theta + sin^2 theta) dif theta \
&= 6 (2 pi + 16/3 + pi/2) = 12 pi + 3 pi + 32 = 15 pi + 32 $

Nell'ultimo passaggio si sfrutta l'identità $integral_0^pi sin^2 theta dif theta = integral_0^pi (1 - cos(2 theta)) / 2 dif theta = pi / 2$.
