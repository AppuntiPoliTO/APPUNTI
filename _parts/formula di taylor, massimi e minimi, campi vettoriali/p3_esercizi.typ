#import "../../figs/_helpers.typ": fig-safe, img-flag

== Esercizi svolti

=== Piano tangente parallelo a un vettore

Sia $f(x, y) = x^2 + 2 y^2 + alpha x - 2$. Si determini il parametro $alpha$ affinché il piano tangente al grafico di $f$ nel punto $(1, 2, f(1, 2))$ sia parallelo al vettore $arrow(u) = (2, 0, 4)$.

Calcoliamo il valore di $f$ e le sue derivate parziali in $P_0 = (1, 2)$:

$ f(1, 2) = 1^2 + 2 dot 2^2 + alpha - 2 = 7 + alpha $

$ (partial f) / (partial x)(x, y) = 2x + alpha => (partial f) / (partial x)(1, 2) = 2 + alpha, quad (partial f) / (partial y)(x, y) = 4y => (partial f) / (partial y)(1, 2) = 8 $

L'equazione del piano tangente in $(1, 2, 7 + alpha)$ è quindi:

$ z = 7 + alpha + (2 + alpha)(x - 1) + 8(y - 2) $

Portando tutti i termini a primo membro nella forma cartesiana $a x + b y + c z + d = 0$, si leggono le componenti del vettore normale al piano, $arrow(v) = (2 + alpha, 8, -1)$. Il piano è parallelo a $arrow(u)$ se e solo se $arrow(v)$ è ortogonale a $arrow(u)$:

$ arrow(v) dot arrow(u) = (2 + alpha, 8, -1) dot (2, 0, 4) = 4 + 2 alpha - 4 = 2 alpha = 0 => alpha = 0 $

=== Polinomio di Taylor di grado $2$

Si scriva il polinomio di Taylor di grado $2$ centrato in $P_0 = (1, 3)$ della funzione $f(x, y) = sqrt(x + y)$.

Valutiamo la funzione e le derivate parziali prime e seconde in $P_0 = (1, 3)$:

$ f(1, 3) = sqrt(1 + 3) = 2 $

$ (partial f) / (partial x)(x, y) = (partial f) / (partial y)(x, y) = 1 / (2 sqrt(x + y)) => (partial f) / (partial x)(1, 3) = (partial f) / (partial y)(1, 3) = 1 / (2 dot 2) = 1/4 $

Derivando nuovamente, per simmetria rispetto allo scambio di $x$ e $y$ tutte le derivate seconde coincidono:

$ (partial^2 f) / (partial x^2)(x, y) = (partial^2 f) / (partial y^2)(x, y) = (partial^2 f) / (partial x partial y)(x, y) = - 1 / (4 (x + y)^(3/2)) $

$ => (partial^2 f) / (partial x^2)(1, 3) = (partial^2 f) / (partial y^2)(1, 3) = (partial^2 f) / (partial x partial y)(1, 3) = - 1 / (4 dot 4^(3/2)) = - 1/32 $

Applicando il fattore $1/2$ alle sole derivate pure, il polinomio di Taylor risulta:

$ T(x, y) = 2 + 1/4 (x - 1) + 1/4 (y - 3) - 1/64 (x - 1)^2 - 1/32 (x - 1)(y - 3) - 1/64 (y - 3)^2 $

Vale pertanto lo sviluppo $sqrt(x + y) = T(x, y) + o((x - 1)^2 + (y - 3)^2)$ per $(x, y) -> (1, 3)$.

=== Punti critici con sistema disaccoppiato

Si trovino e si classifichino i punti critici di $f(x, y) = x + x^6 / 6 + y^4 - y^2$, di classe $C^2$ su tutto $RR^2$.

*1. Ricerca dei punti critici.* Imponiamo $nabla f(x, y) = (0, 0)$:

$ cases((partial f) / (partial x) = 1 + x^5 = 0, (partial f) / (partial y) = 4 y^3 - 2 y = 0) => cases(x^5 = -1 => x = -1, 2 y (2 y^2 - 1) = 0 => y = 0 "oppure" y = plus.minus 1 / sqrt(2)) $

Il sistema è disaccoppiato e fornisce tre punti critici:

$ P_1 = (-1, 0), quad P_2 = (-1, 1/sqrt(2)), quad P_3 = (-1, -1/sqrt(2)) $

*2. Classificazione.* La matrice Hessiana e il suo determinante valgono:

$ H f(x, y) = mat(5 x^4, 0; 0, 12 y^2 - 2) => det H f(x, y) = 5 x^4 (12 y^2 - 2) $

- In $P_1 = (-1, 0)$: $det H f(-1, 0) = 5(-2) = -10 < 0 => P_1$ è un *punto di sella*.
- In $P_2, P_3 = (-1, plus.minus 1/sqrt(2))$: $det H f(-1, plus.minus 1/sqrt(2)) = 5(12 dot 1/2 - 2) = 20 > 0$ e $(partial^2 f)/(partial x^2)(-1, plus.minus 1/sqrt(2)) = 5 > 0 => P_2$ e $P_3$ sono *minimi locali*.

=== Punti critici con sistema accoppiato e dominio ristretto

Si classifichino i punti critici della funzione $f(x, y) = x/y + 8/x - y$, definita sul dominio $D = {(x, y) in RR^2 : x != 0, y != 0}$ (vanno scartate eventuali soluzioni sugli assi).

*1. Ricerca dei punti critici.* Annulliamo il gradiente su $D$:

$ cases((partial f) / (partial x) = 1/y - 8/x^2 = 0, (partial f) / (partial y) = - x/y^2 - 1 = 0) $

Il sistema è accoppiato e si risolve per sostituzione. Dalla prima equazione si ricava $1/y = 8/x^2$; sostituendo nella seconda:

$ - x (8/x^2)^2 - 1 = 0 => - 64/x^3 = 1 => x^3 = -64 => x = -4 $

Da $y = x^2 / 8$ si ottiene $y = 16/8 = 2$. L'unico punto critico è $P_0 = (-4, 2) in D$.

*2. Classificazione.* Calcoliamo l'Hessiana generica e il relativo determinante:

$ H f(x, y) = mat(16/x^3, -1/y^2; -1/y^2, (2x)/y^3) => det H f(x, y) = 32 / (x^2 y^3) - 1/y^4 $

Valutando nel punto critico $P_0 = (-4, 2)$ si ottiene:

$ det H f(-4, 2) = 32 / (16 dot 8) - 1/16 = 1/4 - 1/16 = 3/16 > 0, quad (partial^2 f) / (partial x^2)(-4, 2) = 16 / (-4)^3 = -1/4 < 0 $

Pertanto $P_0 = (-4, 2)$ è un *massimo locale*.

=== Problema di ottimizzazione geometrica

Si costruisca una scatola a forma di parallelepipedo rettangolo avente *volume $V = 1$* e *superficie totale minima*.

Indicati con $x, y, z > 0$ gli spigoli della scatola, la superficie totale è $S = 2 x y + 2 y z + 2 x z$. Il vincolo sul volume $V = x y z = 1$ impone $z = 1/(x y)$ (escludendo spigoli nulli). Sostituendo $z$, il problema si riduce alla minimizzazione su $x, y > 0$ della funzione:

$ f(x, y) = 2 x y + 2 y dot 1/(x y) + 2 x dot 1/(x y) = 2 x y + 2/x + 2/y $

*1. Ricerca dei punti critici.* Imponiamo $nabla f(x, y) = (0, 0)$:

$ cases((partial f) / (partial x) = 2 y - 2/x^2 = 0, (partial f) / (partial y) = 2 x - 2/y^2 = 0) $

Dalla prima equazione segue $y = 1/x^2$; sostituendo nella seconda si ricava:

$ 2 x - 2 / (1/x^4) = 0 => x - x^4 = 0 => x(1 - x^3) = 0 $

La soluzione $x = 0$ va scartata perché esterna al dominio ($x, y > 0$); rimane $x = 1$, da cui $y = 1$. L'unico punto critico è $P_0 = (1, 1)$.

*2. Classificazione e conclusione.* La matrice Hessiana è:

$ H f(x, y) = mat(4/x^3, 2; 2, 4/y^3) => det H f(x, y) = 16 / (x^3 y^3) - 4 $

In $P_0 = (1, 1)$ risultano $det H f(1, 1) = 16 - 4 = 12 > 0$ e $(partial^2 f)/(partial x^2)(1, 1) = 4 > 0$: $P_0$ è un *minimo locale* (nonché globale sul primo quadrante). Dal vincolo segue $z = 1/(1 dot 1) = 1$: la scatola di superficie minima è il *cubo* di lato unitario.
