#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi svolti su Taylor e punti critici

#nota-metodo(titolo: "Strategia in 3 passi — Studio dei punti critici")[
  + *Dominio e gradiente:* individua subito il dominio $D$ (per scartare soluzioni spurie) e imponi $nabla f(x, y) = (0, 0)$.
  + *Risoluzione algebrica:* se il sistema è *disaccoppiato*, risolvi separatamente e incrocia tutte le coppie $(x_i, y_j)$; se è *accoppiato*, isola un'incognita o fattorizza senza dividere per fattori che possono annullarsi.
  + *Classificazione:* valuta $det H f(P_0)$ e $partial_(x x) f(P_0)$ (passando al segno di $f(P) - f(P_0)$ se $det H f(P_0) = 0$).
]

=== Piano tangente parallelo a un vettore

*Testo.* Sia $f(x, y) = x^2 + 2 y^2 + alpha x - 2$. Determinare $alpha$ affinché il *piano tangente* al grafico di $f$ in $(1, 2, f(1, 2))$ sia parallelo al vettore $arrow(u) = (2, 0, 4)$.

Calcoliamo quota e derivate parziali in $P_0 = (1, 2)$:

$ f(1, 2) = 1^2 + 2 dot 2^2 + alpha - 2 = 7 + alpha $

$ (partial f) / (partial x)(x, y) = 2x + alpha => (partial f) / (partial x)(1, 2) = 2 + alpha, quad (partial f) / (partial y)(x, y) = 4y => (partial f) / (partial y)(1, 2) = 8 $

L'equazione del piano tangente in $(1, 2, 7 + alpha)$ è $z = 7 + alpha + (2 + alpha)(x - 1) + 8(y - 2)$. In forma implicita $a x + b y + c z + d = 0$ si legge il *vettore normale* al piano, $arrow(v) = (2 + alpha, 8, -1)$. Il piano è *parallelo* a $arrow(u)$ se e solo se $arrow(v)$ è *ortogonale* a $arrow(u)$:

$ arrow(v) dot arrow(u) = (2 + alpha, 8, -1) dot (2, 0, 4) = 4 + 2 alpha - 4 = 2 alpha = 0 => alpha = 0 $

=== Polinomio di Taylor di grado $2$

*Testo.* Scrivere il *polinomio di Taylor* di grado $2$ centrato in $P_0 = (1, 3)$ di $f(x, y) = sqrt(x + y)$.

Valutiamo funzione e *derivate parziali prime* in $P_0 = (1, 3)$:

$ f(1, 3) = 2, quad (partial f) / (partial x)(x, y) = (partial f) / (partial y)(x, y) = 1 / (2 sqrt(x + y)) => (partial f) / (partial x)(1, 3) = (partial f) / (partial y)(1, 3) = 1/4 $

Per simmetria in $x$ e $y$, tutte le *derivate seconde* coincidono:

$ (partial^2 f) / (partial x^2)(x, y) = (partial^2 f) / (partial y^2)(x, y) = (partial^2 f) / (partial x partial y)(x, y) = - 1 / (4 (x + y)^(3/2)) => - 1/32 " in " (1, 3) $

Applicando il fattore $1/2$ *solo alle derivate pure* (non al termine misto), risulta:

$ T(x, y) = 2 + 1/4 (x - 1) + 1/4 (y - 3) - 1/64 (x - 1)^2 - 1/32 (x - 1)(y - 3) - 1/64 (y - 3)^2 $

Vale quindi $sqrt(x + y) = T(x, y) + o((x - 1)^2 + (y - 3)^2)$ per $(x, y) -> (1, 3)$.

#tag-esame("Esame 2020–2025")

=== Punti critici con sistema disaccoppiato

*Testo.* Trovare e classificare i punti critici di $f(x, y) = x + x^6 / 6 + y^4 - y^2$, di classe $C^2$ su tutto $RR^2$.

*1. Ricerca dei punti critici.* Imponiamo $nabla f(x, y) = (0, 0)$:

$ cases((partial f) / (partial x) = 1 + x^5 = 0, (partial f) / (partial y) = 4 y^3 - 2 y = 0) => cases(x = -1, 2 y (2 y^2 - 1) = 0 => y = 0 "oppure" y = plus.minus 1 / sqrt(2)) $

Il *sistema disaccoppiato* fornisce tre punti critici: $P_1 = (-1, 0)$ e $P_(2, 3) = (-1, plus.minus 1/sqrt(2))$.

*2. Classificazione.* La *matrice Hessiana* e il suo determinante valgono:

$ H f(x, y) = mat(5 x^4, 0; 0, 12 y^2 - 2) => det H f(x, y) = 5 x^4 (12 y^2 - 2) $

- In $P_1 = (-1, 0)$: $det H f(-1, 0) = -10 < 0 => P_1$ è un *punto di sella*.
- In $P_2, P_3 = (-1, plus.minus 1/sqrt(2))$: $det H f = 20 > 0$ e $(partial^2 f)/(partial x^2) = 5 > 0 => P_2$ e $P_3$ sono *minimi locali*.

=== Punti critici con sistema accoppiato e dominio ristretto

*Testo.* Classificare i punti critici di $f(x, y) = x/y + 8/x - y$ sul dominio $D = {(x, y) in RR^2 : x != 0, y != 0}$.

*1. Ricerca dei punti critici.* Annulliamo il gradiente su $D$:

$ cases((partial f) / (partial x) = 1/y - 8/x^2 = 0, (partial f) / (partial y) = - x/y^2 - 1 = 0) $

Nel *sistema accoppiato* ricaviamo $1/y = 8/x^2$ dalla prima equazione e sostituiamo nella seconda:

$ - x (8/x^2)^2 - 1 = 0 => - 64/x^3 = 1 => x = -4, quad y = x^2 / 8 = 2 $

L'unico punto critico ammissibile in $D$ è $P_0 = (-4, 2)$.

*2. Classificazione.* Valutando la *matrice Hessiana* generica in $P_0 = (-4, 2)$:

$ H f(x, y) = mat(16/x^3, -1/y^2; -1/y^2, (2x)/y^3) => det H f(-4, 2) = 32 / (16 dot 8) - 1/16 = 3/16 > 0 $

Poiché $(partial^2 f) / (partial x^2)(-4, 2) = -1/4 < 0$, il punto $P_0 = (-4, 2)$ è un *massimo locale*.

=== Punti critici con parametro e caso degenere

*Testo.* Sia $f(x, y) = (1 - a y^2) / (1 + x) + x$ ($x > -1$, $a in RR$). Stabilire per quali valori di $a$ l'origine $(0, 0)$ è un punto critico e classificarla al variare di $a$.

*1. Verifica del gradiente in $(0, 0)$.* Le derivate parziali prime valgono:

$ (partial f)/(partial x) = -(1 - a y^2)/(1 + x)^2 + 1, quad (partial f)/(partial y) = -(2 a y)/(1 + x) $

In $(0, 0)$ si ha $nabla f(0, 0) = (-1 + 1, 0) = (0, 0)$ per *ogni $a in RR$*.

*2. Hessiana e caso degenere $a = 0$.* Calcolando le derivate seconde nell'origine:

$ H f(0, 0) = mat(2, 0; 0, -2 a) => det H f(0, 0) = -4 a, quad (partial^2 f)/(partial x^2)(0, 0) = 2 > 0 $

- Se $a < 0$: $det H f(0, 0) = -4 a > 0$ e $f_(x x)(0, 0) = 2 > 0 => (0, 0)$ è *minimo locale*.
- Se $a > 0$: $det H f(0, 0) = -4 a < 0 => (0, 0)$ è *punto di sella*.
- Se $a = 0$: $det H f(0, 0) = 0$ (*test inconcludente*). La funzione si riduce a $f(x, y) = 1/(1 + x) + x$, per cui $f(x, y) - f(0, 0) = x^2 / (1 + x) >= 0$ per $x > -1$: dunque $(0, 0)$ è un *minimo locale* (non stretto, costante lungo $x = 0$).

#tag-esame("Esame 16 feb 2023")

=== Problema di ottimizzazione geometrica

*Testo.* Costruire una scatola a parallelepipedo rettangolo avente *volume $V = 1$* e *superficie totale minima*.

Indicati con $x, y, z > 0$ gli spigoli, la superficie totale è $S = 2 x y + 2 y z + 2 x z$. Il *vincolo* $V = x y z = 1$ fornisce $z = 1/(x y)$, riducendo il problema alla minimizzazione su $x, y > 0$ di:

$ f(x, y) = 2 x y + 2/x + 2/y $

*1. Punti critici.* Imponendo $nabla f(x, y) = (0, 0)$, dalla prima equazione $2y - 2/x^2 = 0$ si ricava $y = 1/x^2$; sostituendo nella seconda $2x - 2/y^2 = 0$ segue $x(1 - x^3) = 0$. Scartando $x = 0$ (fuori dal dominio $x > 0$), si ottiene $P_0 = (1, 1)$.

*2. Classificazione.* L'Hessiana in $P_0 = (1, 1)$ è $H f(1, 1) = mat(4, 2; 2, 4)$, con $det H f(1, 1) = 12 > 0$ e $(partial^2 f)/(partial x^2)(1, 1) = 4 > 0$: $P_0$ è un *minimo locale* (e globale su $x, y > 0$). Con $z = 1/(1 dot 1) = 1$, la configurazione ottima è il *cubo* di spigolo unitario.
