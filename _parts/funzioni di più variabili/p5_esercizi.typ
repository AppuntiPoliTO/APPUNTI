#import "../../figs/_helpers.typ": fig-safe, img-flag

== Esercizi svolti

=== Derivate direzionali

Per calcolare $(partial f) / (partial arrow(v))(P_0)$ tramite la formula del gradiente $(partial f) / (partial arrow(v))(P_0) = nabla f(P_0) dot arrow(v)$, occorre che $arrow(v)$ sia un *versore* ($|arrow(v)| = 1$) e che $f$ sia *differenziabile* in $P_0$.

*Esercizio 1.* Calcolare la derivata direzionale di $f(x, y) = e^(x + 2y)$ in $P_0 = (0, 0)$ nella direzione del vettore $arrow(u) = (1, 1)$.

Il vettore $arrow(u)$ ha norma $|arrow(u)| = sqrt(1^2 + 1^2) = sqrt(2) != 1$; dividendolo per il suo modulo si ottiene il versore:

$ arrow(v) = arrow(u) / |arrow(u)| = (1 / sqrt(2), 1 / sqrt(2)) $

Le derivate parziali $(partial f) / (partial x) = e^(x + 2y)$ e $(partial f) / (partial y) = 2 e^(x + 2y)$ sono continue su tutto $RR^2$, quindi $f$ è differenziabile ovunque per il criterio di differenziabilità. Valutando $nabla f(0, 0) = (1, 2)$, risulta:

$ (partial f) / (partial arrow(v))(0, 0) = nabla f(0, 0) dot arrow(v) = (1, 2) dot (1 / sqrt(2), 1 / sqrt(2)) = 1 / sqrt(2) + 2 / sqrt(2) = 3 / sqrt(2) $

*Esercizio 2.* Data $f(x, y) = x^3 y^2 - 2 x^2 y + x - y$, calcolare $(partial f) / (partial arrow(v))(1, 1)$ nella direzione che congiunge $A = (2, 4)$ a $B = (3, 2)$.

Il vettore orientato da $A$ a $B$ è $arrow(u) = B - A = (1, -2)$, di norma $|arrow(u)| = sqrt(1^2 + (-2)^2) = sqrt(5)$. Normalizzandolo si ricava il versore:

$ arrow(v) = arrow(u) / |arrow(u)| = (1 / sqrt(5), -2 / sqrt(5)) $

Essendo un polinomio, $f in C^1(RR^2)$ è differenziabile ovunque, con gradiente:

$ nabla f(x, y) = (3 x^2 y^2 - 4 x y + 1, 2 x^3 y - 2 x^2 - 1) $

Nel punto $P_0 = (1, 1)$ si ha $nabla f(1, 1) = (3 - 4 + 1, 2 - 2 - 1) = (0, -1)$, da cui segue:

$ (partial f) / (partial arrow(v))(1, 1) = nabla f(1, 1) dot arrow(v) = (0, -1) dot (1 / sqrt(5), -2 / sqrt(5)) = 2 / sqrt(5) $

=== Piano tangente e vettore normale

*Esercizio 3.* Scrivere l'equazione del piano tangente al grafico di $f(x, y) = x y^2 + x^2 y$ nel punto $(1, 2, f(1, 2))$ e determinare un vettore normale alla superficie in tale punto.

Poiché $f$ è differenziabile su $RR^2$, l'equazione del piano tangente è $z = f(P_0) + nabla f(P_0) dot (P - P_0)$. Si calcolano la quota e le due derivate parziali in $P_0 = (1, 2)$:

$ f(1, 2) &= 1 dot 2^2 + 1^2 dot 2 = 6 \
(partial f) / (partial x)(x, y) &= y^2 + 2 x y ==> (partial f) / (partial x)(1, 2) = 4 + 4 = 8 \
(partial f) / (partial y)(x, y) &= 2 x y + x^2 ==> (partial f) / (partial y)(1, 2) = 4 + 1 = 5 $

Sostituendo nella formula del piano tangente e portando tutti i termini a primo membro si ottiene:

$ z = 6 + 8(x - 1) + 5(y - 2) quad <==> quad 8x + 5y - z - 12 = 0 $

*Vettore normale.* I coefficienti di $(x, y, z)$ nell'equazione implicita $8x + 5y - z - 12 = 0$ forniscono direttamente un vettore ortogonale al piano tangente, quindi normale alla superficie grafico di $f$ nel punto $(1, 2, 6)$:

$ arrow(n) = (8, 5, -1) $
