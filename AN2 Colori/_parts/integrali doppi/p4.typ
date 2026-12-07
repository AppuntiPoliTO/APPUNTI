#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi con cambio di variabili e introduzione ai fili

=== Esercizi svolti con cambio di variabili

Il cambio di variabili trasforma domini curvi o ruotati in rettangoli e, tramite il fattore jacobiano, sblocca integrali altrimenti non risolubili in forma chiusa nelle coordinate cartesiane.

#nota-metodo(titolo: "Strategia in 3 passi — Cambio di variabili in 2D")[
  1. *Leggi la geometria di $D$:* cerchi/corone -> *polari* (eventualmente traslate); ellissi -> *polari asimmetriche* ($a b rho$); rombi/lati obliqui paralleli -> cambio *lineare*.
  2. *Determina gli estremi di $D'$:* fissa prima il raggio $rho$ e poi l'angolo $theta$ (verificando i segni di $x, y$ sul disegno!).
  3. *Inserisci $|det J Phi|$:* controlla di aver moltiplicato per $rho$, $a b rho$ oppure $|det J Phi|$ prima di integrare.
]

==== Semicerchio e integranda gaussiana

Si calcoli $integral_D e^(-x^2 - y^2) dif x dif y$, dove $D = {(x, y) in RR^2 | x^2 + y^2 <= 4, quad x >= 0}$.

#v(0.8em)

*1. Scelta delle coordinate polari.* La disequazione $x^2 + y^2 <= 4$ descrive il *cerchio di raggio $2$ centrato nell'origine*, mentre $x >= 0$ ne seleziona la metà destra. In coordinate cartesiane occorrerebbe integrare $e^(-x^2)$ o $e^(-y^2)$, funzioni *prive di primitiva elementare*: il passaggio alle coordinate polari è quindi indispensabile.

#v(0.8em)

*2. Estremi polari e calcolo.* Il cerchio di raggio $2$ impone $0 <= rho <= 2$. Poiché $x = rho cos theta$ e $rho >= 0$, la condizione $x >= 0$ equivale a $cos theta >= 0$, cioè $-pi / 2 <= theta <= pi / 2$. Sostituendo $x^2 + y^2 = rho^2$ e includendo lo jacobiano $rho$, la presenza di $rho$ rende immediata la primitiva rispetto a $rho$:

$ integral_D e^(-x^2 - y^2) dif x dif y &= integral_(-pi/2)^(pi/2) (integral_0^2 e^(-rho^2) rho dif rho) dif theta = integral_(-pi/2)^(pi/2) [-1/2 e^(-rho^2)]_0^2 dif theta \
&= integral_(-pi/2)^(pi/2) 1/2 (1 - e^(-4)) dif theta = pi / 2 (1 - e^(-4)) $

==== Settore di corona circolare

Si calcoli $integral_D x dif x dif y$, dove $D = {(x, y) in RR^2 | 1 <= x^2 + y^2 <= 4, quad sqrt(3) / 3 x <= y <= sqrt(3) x, quad x >= 0, quad y >= 0}$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Disegno del dominio.* La doppia disuguaglianza $1 <= x^2 + y^2 <= 4$ seleziona i punti a distanza dall'origine compresa tra $1$ e $2$, ossia una corona circolare. Le condizioni $x >= 0$ e $y >= 0$ restringono l'insieme al primo quadrante, tra la retta inferiore $y = sqrt(3) / 3 x$ e la retta superiore $y = sqrt(3) x$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p4-02.typ") /* figura appunti_an2-c3-p4-02, pagina 2: Piano cartesiano (x, y): settore di corona circolare D evidenziato nel primo quadrante (x  */
  ],
)

#v(0.8em)

*2. Limite delle coordinate cartesiane.* Integrando per verticali nel piano $(x, y)$, i bordi inferiore e superiore cambiano espressione lungo $x$ (passando da arco a retta e viceversa). La formula di riduzione obbligherebbe quindi a spezzare $D$ in tre sottodomini distinti.

#v(0.8em)

*3. Rettangolo polare $D'$.* La corona fornisce $1 <= rho <= 2$. I coefficienti angolari delle due rette rappresentano la tangente degli angoli formati con l'asse $x$: $tan alpha = sqrt(3) / 3 => alpha = pi / 6$ e $tan beta = sqrt(3) => beta = pi / 3$. Il dominio diventa il rettangolo $D' = [1, 2] times [pi / 6, pi / 3]$.

#v(0.8em)

*4. Calcolo dell'integrale.* Sostituendo $x = rho cos theta$ e moltiplicando per lo jacobiano $rho$, si ottiene un unico integrale a variabili separabili:

$ integral_D x dif x dif y &= integral_(pi/6)^(pi/3) (integral_1^2 (rho cos theta) rho dif rho) dif theta = integral_(pi/6)^(pi/3) cos theta [1/3 rho^3]_1^2 dif theta \
&= 7/3 integral_(pi/6)^(pi/3) cos theta dif theta = 7/3 [sin theta]_(pi/6)^(pi/3) = 7/3 (sqrt(3) / 2 - 1 / 2) = 7/6 (sqrt(3) - 1) $

==== Ellisse parametrica con coordinate polari asimmetriche

Si calcoli $integral_D sqrt(1 - x^2 / a^2 - y^2 / b^2) dif x dif y$, dove $D = {(x, y) in RR^2 | x^2 / a^2 + y^2 / b^2 <= 1}$ con parametri $a, b > 0$.

#v(0.8em)

*1. Coordinate polari asimmetriche.* Il dominio $D$ è l'ellisse piena centrata nell'origine di semiassi $a$ e $b$. Conviene introdurre la trasformazione scalata:
$ cases(x = a rho cos theta, y = b rho sin theta) , quad det J Phi(rho, theta) = a b rho $
Poiché i semiassi $a$ e $b$ sono già inglobati nelle coordinate, qualunque ellisse di questo tipo si riduce al disco unitario $0 <= rho <= 1$, con $0 <= theta <= 2 pi$.

#v(0.8em)

*2. Calcolo dell'integrale.* Poiché $x / a = rho cos theta$ e $y / b = rho sin theta$, risulta $x^2 / a^2 + y^2 / b^2 = rho^2$. Anche in questo caso lo jacobiano $a b rho$ fornisce il fattore $rho$ necessario a integrare direttamente la radice:

$ integral_D sqrt(1 - x^2 / a^2 - y^2 / b^2) dif x dif y &= integral_0^(2 pi) (integral_0^1 sqrt(1 - rho^2) dot a b rho dif rho) dif theta \
&= a b integral_0^(2 pi) [-1/3 (1 - rho^2)^(3/2)]_0^1 dif theta = a b integral_0^(2 pi) 1/3 dif theta = (2 pi) / 3 a b $

#tag-esame("Frequente agli esami")

==== Cambio di variabili non standard: il quadrato ruotato

Si calcoli $integral_D e^(x + y) dif x dif y$, dove $D = {(x, y) in RR^2 | abs(x) + abs(y) <= 1}$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Individuazione del dominio.* Il dominio può essere ricostruito in due modi:
    - *Analisi per quadranti:* sciogliendo i valori assoluti nei quattro casi di segno si ottengono le rette $y <= 1 - x$, $y >= x - 1$, $y <= x + 1$ e $y >= -x - 1$.
    - *Simmetria:* poiché $abs(-x) = abs(x)$ e $abs(-y) = abs(y)$, se $(x, y) in D$ allora anche $(-x, y)$, $(x, -y)$ e $(-x, -y)$ appartengono a $D$; basta quindi riflettere $y <= 1 - x$ dal primo quadrante.
    In entrambi i casi $D$ è il quadrato di vertici $(plus.minus 1, 0)$ e $(0, plus.minus 1)$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p4-06.typ") /* figura appunti_an2-c3-p4-06, pagina 6: Piano cartesiano (x, y): quadrato ruotato D definito da |x| + |y| <= 1 con vertici (1, 0), */
  ],
)

#v(0.8em)

*2a. Metodo cartesiano (spezzamento).* Le coordinate polari non semplificano i bordi rettilinei. Integrando per verticali in $(x, y)$, i bordi inferiore e superiore cambiano espressione in $x = 0$, costringendo a dividere $D$ in $D_1$ ($-1 <= x <= 0$, $-1 - x <= y <= x + 1$) e $D_2$ ($0 <= x <= 1$, $x - 1 <= y <= 1 - x$).

#v(0.8em)

Calcolando separatamente i due integrali doppi per verticali si ottiene:

$ integral_D e^(x + y) dif x dif y &= integral_(-1)^0 (integral_(-1 - x)^(1 + x) e^(x + y) dif y) dif x + integral_0^1 (integral_(x - 1)^(1 - x) e^(x + y) dif y) dif x \
&= integral_(-1)^0 (e^(2x + 1) - e^(-1)) dif x + integral_0^1 (e - e^(2x - 1)) dif x = e - 1 / e $

#v(0.8em)

*2b. Cambio di variabili lineare (non standard).* Per evitare lo spezzamento si ruotano le coordinate ponendo $u = x + y$ e $v = x - y$ (trasformazione in genere suggerita nei temi d'esame). Invertendo il sistema si ricava la mappa $Phi$:
$ cases(x = (u + v) / 2, y = (u - v) / 2) , quad Phi(u, v) = ((u + v) / 2, (u - v) / 2) $
Le quattro disequazioni $plus.minus x plus.minus y <= 1$ diventano $-1 <= u <= 1$ e $-1 <= v <= 1$, ossia il quadrato $D' = [-1, 1]^2$.

#v(0.8em)

*Jacobiano e calcolo.* La matrice jacobiana di $Phi$ è costante e il suo determinante è negativo, perciò nella formula di trasformazione occorre prenderne il *valore assoluto*:

$ J Phi(u, v) = mat(1/2, 1/2; 1/2, -1/2) => det J Phi(u, v) = -1/4 - 1/4 = -1/2 => abs(det J Phi(u, v)) = 1/2 $

Con $e^(x + y) = e^u$, l'integrale sul quadrato $D' = [-1, 1]^2$ si risolve in un solo passaggio:

$ integral_D e^(x + y) dif x dif y = integral_(-1)^1 (integral_(-1)^1 e^u dot 1/2 dif u) dif v = 1/2 integral_(-1)^1 [e^u]_(-1)^1 dif v = 1/2 (e - 1 / e) dot 2 = e - 1 / e $

=== Integrazione per fili negli integrali tripli

Un integrale triplo su un solido limitato tra due superfici grafico si riduce a un integrale semplice nella variabile verticale seguito da un integrale doppio sulla base.

Si calcoli $integral_Omega x^2 dif x dif y dif z$, dove $Omega = {(x, y, z) in RR^3 | x^2 + y^2 <= 1, quad 0 <= z <= 4 - sqrt(x^2 + y^2)}$.

#v(0.8em)

*1. Geometria del solido $Omega$.* La condizione $x^2 + y^2 <= 1$ fissa la base $D$ nel cerchio unitario. Poiché $z = sqrt(x^2 + y^2)$ è la falda superiore di un cono, la superficie $z = 4 - sqrt(x^2 + y^2)$ rappresenta un cono rovesciato con vertice in $(0, 0, 4)$. Il solido $Omega$ è quindi un cilindro di raggio $1$ sormontato da un tetto conico.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *2. Sezione per solidi di rotazione.* Quando una superficie non è subito riconoscibile ma dipende solo da $x^2 + y^2$ e $z$, il dominio è un *solido di rotazione* attorno all'asse $z$. Ponendo $x = 0$ si proietta sul piano $y z$, ottenendo $-1 <= y <= 1$ e $0 <= z <= 4 - abs(y)$: ruotando tale profilo attorno a $z$ si ricostruisce $Omega$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p4-10.typ") /* figura appunti_an2-c3-p4-10, pagina 10: Piano (y, z) con x = 0: sezione del solido di rotazione Omega attorno all'asse z, definita */
  ],
)

#v(0.8em)

*3. Riduzione per fili e coordinate polari.* Il dominio $Omega$ è già espresso nella forma per fili paralleli all'asse $z$, con $(x, y) in D$ e $0 <= z <= 4 - sqrt(x^2 + y^2)$. Integrando prima in $z$ (rispetto a cui $x^2$ è costante) e passando poi alle coordinate polari su $D$ ($0 <= rho <= 1$, $0 <= theta <= 2 pi$, $x = rho cos theta$, jacobiano $rho$), si ha:

$ integral_Omega x^2 dif x dif y dif z &= integral_D (integral_0^(4 - sqrt(x^2 + y^2)) x^2 dif z) dif x dif y = integral_D x^2 (4 - sqrt(x^2 + y^2)) dif x dif y \
&= integral_0^(2 pi) (integral_0^1 rho^2 cos^2 theta (4 - rho) rho dif rho) dif theta = integral_0^(2 pi) cos^2 theta (integral_0^1 (4 rho^3 - rho^4) dif rho) dif theta \
&= integral_0^(2 pi) cos^2 theta [rho^4 - 1/5 rho^5]_0^1 dif theta = 4/5 integral_0^(2 pi) cos^2 theta dif theta = (4 pi) / 5 $

==== Regola rapida per gli integrali di $cos^2 theta$ e $sin^2 theta$

Se $alpha$ è un multiplo di $pi / 2$ (in particolare $pi / 2$, $pi$, $(3 pi) / 2$, $2 pi$), vale la formula diretta senza calcolo esplicito di primitive:

$ integral_0^alpha cos^2 theta dif theta = integral_0^alpha sin^2 theta dif theta = alpha / 2 $

Per l'integrale precedente con $alpha = 2 pi$, si ottiene immediatamente $integral_0^(2 pi) cos^2 theta dif theta = (2 pi) / 2 = pi$.

*Giustificazione per simmetria.* Sull'intervallo $[0, pi / 2]$ i grafici di $sin^2 theta$ e $cos^2 theta$ sono speculari rispetto al punto medio $pi / 4$ e sottendono la stessa area, per cui $integral_0^(pi/2) sin^2 theta dif theta = integral_0^(pi/2) cos^2 theta dif theta$. Sommando i due integrali si ricava:

$ integral_0^(pi/2) (sin^2 theta + cos^2 theta) dif theta = integral_0^(pi/2) 1 dif theta = pi / 2 quad ==> quad integral_0^(pi/2) sin^2 theta dif theta = integral_0^(pi/2) cos^2 theta dif theta = pi / 4 $

Poiché la stessa simmetria si ripete su ogni quadrante di ampiezza $pi / 2$, la regola vale su tutti i *multipli di $pi / 2$*, mentre decade su angoli generici.

#ponte[La combinazione tra riduzione per fili e coordinate polari nel piano di base $D$ costituisce il passaggio naturale alle *coordinate cilindriche* (Cap. 4), mentre lo stesso principio torna nel flusso attraverso superfici (Cap. 7).]
