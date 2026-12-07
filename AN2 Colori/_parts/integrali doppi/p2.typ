#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi sulle formule di riduzione

=== Esercizi sulle formule di riduzione

Il calcolo degli integrali doppi su domini elementari poggia sulle due formule di riduzione (*per verticali* e *per orizzontali*). Poiché le funzioni integrande risultano in genere semplici, la difficoltà principale consiste nel *rappresentare graficamente $D$*, individuarne i bordi e scegliere la direzione che evita spezzamenti superflui o primitive non elementari.

#nota-metodo(titolo: "Strategia in 3 passi — Riduzione negli integrali doppi")[
  1. *Disegna $D$ e trova le intersezioni:* individua le curve che delimitano la regione e i relativi punti di taglio.
  2. *Scegli la direzione:* preferisci *verticali* o *orizzontali* in modo da non spezzare il dominio e da ottenere un'integranda con *primitiva elementare* nella variabile interna.
  3. *Controlla i bordi:* verifica sempre qual è la funzione *inferiore/sinistra* e quale la *superiore/destra* su tutto l'intervallo di proiezione.
]

==== Integrazione diretta per verticali

Si calcoli $integral_D (3y + e^x) dif x dif y$, dove $D$ è la regione compresa tra le curve $y = x^2 - 1$ e $y = 1 - x^2$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Disegno e descrizione del dominio.* Le due parabole si intersecano risolvendo $x^2 - 1 = 1 - x^2$, cioè per $x = plus.minus 1$. Il dominio $D$ è verticalmente convesso con proiezione $[-1, 1]$ sull'asse $x$, bordo inferiore $alpha(x) = x^2 - 1$ e bordo superiore $beta(x) = 1 - x^2$:

    $ D = {(x, y) in RR^2 | -1 <= x <= 1, \ x^2 - 1 <= y <= 1 - x^2} $
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p2-01.typ") /* figura appunti_an2-c3-p2-01, pagina 2: Piano cartesiano (x, y) con il dominio D compreso tra il bordo inferiore alpha(x) = x^2 -  */
  ],
)

#v(0.8em)

*2. Riduzione e calcolo.* Applicando l'integrazione per verticali, si integra prima in $y$ trattando $e^x$ come costante rispetto a $y$:

$ integral_D (3y + e^x) dif x dif y &= integral_(-1)^1 (integral_(x^2 - 1)^(1 - x^2) (3y + e^x) dif y) dif x = integral_(-1)^1 [3/2 y^2 + e^x y]_(x^2 - 1)^(1 - x^2) dif x \
&= integral_(-1)^1 [3/2 (1 - x^2)^2 + e^x (1 - x^2) - 3/2 (x^2 - 1)^2 - e^x (x^2 - 1)] dif x \
&= 2 integral_(-1)^1 (1 - x^2) e^x dif x = 2 integral_(-1)^1 e^x dif x - 2 integral_(-1)^1 x^2 e^x dif x = 8 / e $

I termini quadratici $(1 - x^2)^2$ e $(x^2 - 1)^2$ coincidono e si elidono; l'integrale residuo $integral_(-1)^1 x^2 e^x dif x$ si risolve integrando per parti due volte.

==== Calcolo di un'area e legame con Analisi 1

Si calcoli l'area dell'insieme $D = {(x, y) in RR^2 | 0 <= x <= 2, quad e^(-x) <= y <= 2 - x^2 / 4}$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Verifica dei bordi.* Il dominio è già scritto in forma verticalmente convessa sull'intervallo $[0, 2]$. Per accertare che la parabola non scenda sotto l'esponenziale, si valutano i due bordi agli estremi: in $x = 0$ si ha $2 > 1 = e^0$, mentre in $x = 2$ la parabola vale $2 - 2^2 / 4 = 1 > e^(-2)$. Quindi $e^(-x) <= 2 - x^2 / 4$ su tutto $[0, 2]$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p2-02.typ") /* figura appunti_an2-c3-p2-02, pagina 3: Piano cartesiano (x, y) con il dominio D sull'intervallo [0, 2] dell'asse x, delimitato in */
  ],
)

#v(0.8em)

*2. Calcolo dell'area.* Per definizione, l'area di $D$ coincide con l'integrale doppio della funzione costante $1$ (volume del cilindro di base $D$ e altezza $1$):

$ "area"(D) &= integral_D dif x dif y = integral_0^2 (integral_(e^(-x))^(2 - x^2 / 4) dif y) dif x = integral_0^2 (2 - x^2 / 4 - e^(-x)) dif x \
&= [2x - x^3 / 12 + e^(-x)]_0^2 = 4 - 8 / 12 + e^(-2) - e^0 = 7/3 + e^(-2) $

#v(0.8em)

*Osservazione (confronto con Analisi 1).* Sia $D = {(x, y) in RR^2 | a <= x <= b, quad f(x) <= y <= g(x)}$ la regione compresa tra i grafici di $f$ e $g$. Riducendo per verticali l'integrale della funzione $1$, si ottiene:
$ "area"(D) &= integral_a^b (integral_(f(x))^(g(x)) dif y) dif x \
&= integral_a^b (g(x) - f(x)) dif x $
La formula di Analisi 2 si riconduce in un solo passaggio a quella nota in una variabile.

=== Scelta della direzione di integrazione

Quando un dominio è sia verticalmente sia orizzontalmente convesso, entrambe le formule di riduzione sono applicabili, ma una direzione può descrivere i bordi con una sola coppia di funzioni mentre l'altra costringe a spezzare l'integrale.

==== Inversione dei bordi: integrazione per orizzontali

Si calcoli $integral_D 2x dif x dif y$, dove $D = {(x, y) in RR^2 | y >= 0, quad y <= x + 1, quad y <= 1 - x^2}$.

#v(0.8em)

*1. Scelta della direzione.* I punti di $D$ stanno nel semipiano superiore ($y >= 0$) contemporaneamente sotto la retta $y = x + 1$ e sotto la parabola $y = 1 - x^2$, che si incontrano in $(0, 1)$. Per verticali il bordo superiore cambia definizione in $x = 0$ ($x + 1$ per $x <= 0$, $1 - x^2$ per $x >= 0$), richiedendo due integrali. Conviene quindi integrare *per orizzontali*, mantenendo un unico bordo sinistro (la retta) e un unico bordo destro (la parabola).

#v(0.8em)

*2. Inversione delle curve.* La proiezione di $D$ sull'asse $y$ è $[0, 1]$. Per esprimere i bordi come funzioni di $y$ si invertono le due equazioni:
- *Bordo sinistro (retta):* da $y = x + 1$ segue immediatamente $gamma(y) = x = y - 1$.
- *Bordo destro (parabola):* da $y = 1 - x^2$ si ricava $x^2 = 1 - y$, cioè $x = plus.minus sqrt(1 - y)$. Poiché l'arco destro della parabola appartiene al semipiano $x >= 0$, si seleziona il ramo positivo $delta(y) = sqrt(1 - y)$.

Il dominio diventa $D = {(x, y) in RR^2 | 0 <= y <= 1, quad y - 1 <= x <= sqrt(1 - y)}$ e l'integrale si riduce a un unico calcolo:

$ integral_D 2x dif x dif y &= integral_0^1 (integral_(y - 1)^sqrt(1 - y) 2x dif x) dif y = integral_0^1 [x^2]_(y - 1)^sqrt(1 - y) dif y \
&= integral_0^1 [1 - y - (y - 1)^2] dif y = integral_0^1 (y - y^2) dif y = [1/2 y^2 - 1/3 y^3]_0^1 = 1/6 $

==== Proiezione per intersezione e scelta dei bordi

Si calcoli $integral_D (x + 2y) dif x dif y$, dove $D = {(x, y) in RR^2 | y >= 2x, quad y <= 3 - x^2, quad x >= 0, quad y >= 0}$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Disegno e proiezione.* Le condizioni $x >= 0$ e $y >= 0$ confinano il dominio al primo quadrante, sopra la retta $y = 2x$ e sotto la parabola $y = 3 - x^2$. L'estremo destro dell'intervallo in $x$ è l'intersezione tra le due curve nel primo quadrante:
    $ 2x = 3 - x^2 => x^2 + 2x - 3 = 0 => x = (-2 plus.minus 4) / 2 in {-3, 1} $
    Scartato $x = -3$ (esterno a $x >= 0$), si ottiene la proiezione $x in [0, 1]$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p2-05.typ") /* figura appunti_an2-c3-p2-05, pagina 7: Piano cartesiano (x, y) nel primo quadrante (x >= 0, y >= 0) con il dominio D compreso tra */
  ],
)

#v(0.8em)

*2. Integrazione per verticali.* Con $D = {(x, y) in RR^2 | 0 <= x <= 1, quad 2x <= y <= 3 - x^2}$, l'integrale doppio si riduce a un solo integrale polinomiale in $x$:

$ integral_D (x + 2y) dif x dif y &= integral_0^1 (integral_(2x)^(3 - x^2) (x + 2y) dif y) dif x = integral_0^1 [x y + y^2]_(2x)^(3 - x^2) dif x \
&= integral_0^1 [x(3 - x^2) + (3 - x^2)^2 - 2x^2 - 4x^2] dif x \
&= integral_0^1 (x^4 - x^3 - 12x^2 + 3x + 9) dif x = 129/20 $

#v(0.8em)

*Perché evitare l'integrazione per orizzontali.* Nonostante $D$ sia anche orizzontalmente convesso, il bordo destro si spezza a quota $y = 2$: per $0 <= y <= 2$ è dato dalla retta $x = y / 2$, mentre per $2 <= y <= 3$ è dato dal ramo parabolico $x = sqrt(3 - y)$. La riduzione per orizzontali richiederebbe quindi due integrali distinti anziché uno solo.

=== Suddivisione del dominio e ordine obbligato

In alcuni esercizi nessuna delle due direzioni permette di scrivere i bordi con una sola espressione analitica, oppure una direzione blocca il calcolo perché conduce a integrali privi di primitiva elementare.

==== Suddivisione necessaria: dominio con valore assoluto

Si calcoli $integral_D (1 + x) dif x dif y$, dove $D = {(x, y) in RR^2 | y >= abs(x), quad y <= 1/2 x + 2}$.

#v(0.8em)

*1. Necessità dello spezzamento.* Il dominio è il triangolo compreso sopra $y = abs(x)$ e sotto la retta $y = 1/2 x + 2$. Per verticali il bordo inferiore cambia formula in $x = 0$ (passando da $-x$ a $x$); per orizzontali cambia invece il bordo sinistro (tra $y = -x$ in basso e la retta obliqua in alto). Non potendo evitare il doppio tratto, conviene integrare per verticali spezzando $D$ lungo $x = 0$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *2. Intersezioni e partizione.* Risolvendo il sistema tra $y = abs(x)$ e $y = 1/2 x + 2$ nei due segni di $x$ si trovano i vertici laterali:
    - per $x >= 0$: $x = 1/2 x + 2 => x = 4$;
    - per $x < 0$: $-x = 1/2 x + 2 => 3/2 x = -2 => x = -4/3$.

    Il dominio si divide in $D = D_1 union D_2$ lungo l'asse $y$ (intersezione di area nulla).
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p2-08.typ") /* figura appunti_an2-c3-p2-08, pagina 10: Piano cartesiano (x, y) con il dominio triangolare D delimitato inferiormente da y = |x| ( */
  ],
)

#v(0.8em)

$ D_1 &= {(x, y) in RR^2 | -4/3 <= x <= 0, quad -x <= y <= 1/2 x + 2} \
D_2 &= {(x, y) in RR^2 | 0 <= x <= 4, quad x <= y <= 1/2 x + 2} $

#v(0.8em)

*3. Additività dell'integrale.* Sommando i contributi su $D_1$ e $D_2$ si ottiene la somma di due integrali polinomiali in $x$:

$ integral_D (1 + x) dif x dif y &= integral_(D_1) (1 + x) dif x dif y + integral_(D_2) (1 + x) dif x dif y \
&= integral_(-4/3)^0 (integral_(-x)^(1/2 x + 2) (1 + x) dif y) dif x + integral_0^4 (integral_x^(1/2 x + 2) (1 + x) dif y) dif x \
&= integral_(-4/3)^0 (1 + x)(3/2 x + 2) dif x + integral_0^4 (1 + x)(2 - 1/2 x) dif x = 272/27 $

==== Scelta obbligata per integrabilità della primitiva

Si calcoli $integral_D e^(-5 y^2 + 8y) dif x dif y$, dove $D = {(x, y) in RR^2 | 8 <= x <= 10, quad x / 10 <= y <= 1}$.

#v(0.8em)

*1. Fallimento dell'integrazione per verticali.* Il dominio è il triangolo già scritto in forma verticalmente convessa tra $y = x / 10$ e $y = 1$ su $[8, 10]$. Applicando la formula per verticali si arriva a:
$ integral_8^10 (integral_(x / 10)^1 e^(-5 y^2 + 8y) dif y) dif x $
Il calcolo si arresta all'integrale interno: analogamente a $e^(x^2)$, $e^(-x^2)$ o $(sin x) / x$, la funzione continua $e^(-5 y^2 + 8y)$ ammette primitiva, ma essa *non è esprimibile con un numero finito di funzioni elementari* (richiederebbe serie infinite).

#v(0.8em)

*2. Cambio di ordine: integrazione per orizzontali.* Invertendo la lettura del dominio, in $x = 8$ la retta obliqua assume quota $y = 8 / 10 = 4/5$, mentre superiormente vale $y = 1$. Il bordo sinistro è $x = 8$ e il bordo destro è $x = 10y$:
$ D = {(x, y) in RR^2 | 4/5 <= y <= 1, quad 8 <= x <= 10y} $

#v(0.8em)

*3. Sblocco del calcolo.* Integrando prima in $x$, il fattore $e^(-5 y^2 + 8y)$ funge da costante e produce il termine $(10y - 8)$, che coincide a meno del segno con la derivata dell'esponente ($(dif) / (dif y) (-5 y^2 + 8y) = -10y + 8$):

$ integral_D e^(-5 y^2 + 8y) dif x dif y &= integral_(4/5)^1 (integral_8^(10y) e^(-5 y^2 + 8y) dif x) dif y = integral_(4/5)^1 e^(-5 y^2 + 8y) [x]_8^(10y) dif y \
&= integral_(4/5)^1 e^(-5 y^2 + 8y) (10y - 8) dif y = [-e^(-5 y^2 + 8y)]_(4/5)^1 = -e^3 + e^(16/5) $

A differenza dei casi precedenti, in cui invertire l'ordine riduce soltanto il numero di integrali, qui il cambio di direzione è *obbligatorio*: l'impossibilità di trovare una primitiva elementare lungo una direzione impone di tentare l'altra formula di riduzione.

#tag-esame("Esame 2022–2025")

#nota-esame(titolo: "Trucco d'esame — Scambio dell'ordine di integrazione")[
  Se nell'integrale interno compare $e^(plus.minus y^2)$, $e^(plus.minus x^2)$, $(sin y)/y$ o simili senza il fattore derivata davanti, *inverti l'ordine tra $dif x$ e $dif y$*: l'integrale sulla variabile esterna farà comparire proprio il termine mancante (come $(10y - 8)$ nell'esempio sopra).
]
