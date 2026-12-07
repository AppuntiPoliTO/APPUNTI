#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi svolti su derivate direzionali e piano tangente

#nota-metodo(titolo: "Strategia in 3 passi — Derivate direzionali e piano tangente")[
  + *Differenziabilità:* verifica che $f in C^1$ attorno a $P_0$ (derivate parziali continue) prima di usare $nabla f$.
  + *Normalizzazione:* per la derivata direzionale trasforma sempre il vettore direzione $arrow(u)$ nel *versore* $arrow(v) = arrow(u) / (|arrow(u)|)$.
  + *Valutazione:* calcola $nabla f(P_0)$ e applica $(partial f)/(partial arrow(v))(P_0) = nabla f(P_0) dot arrow(v)$ oppure $z = f(P_0) + nabla f(P_0) dot (P - P_0)$.
]

=== Esercizio 1 — Derivata direzionale da vettore non unitario

*Testo.* Calcolare la derivata direzionale di $f(x, y) = e^(x + 2y)$ in $P_0 = (0, 0)$ nella direzione del vettore $arrow(u) = (1, 1)$.

Il vettore $arrow(u)$ ha norma $|arrow(u)| = sqrt(1^2 + 1^2) = sqrt(2) != 1$: occorre prima normalizzarlo per ottenere il *versore* associato:

$ arrow(v) = arrow(u) / (|arrow(u)|) = (1 / sqrt(2), 1 / sqrt(2)) $

Le derivate parziali $(partial f) / (partial x) = e^(x + 2y)$ e $(partial f) / (partial y) = 2 e^(x + 2y)$ sono *continue* su tutto $RR^2$, quindi $f$ è *differenziabile* ovunque per il criterio $C^1$. Valutando il *gradiente* in $P_0$: $nabla f(0, 0) = (1, 2)$, da cui per la *formula del gradiente*:

$ (partial f) / (partial arrow(v))(0, 0) = nabla f(0, 0) dot arrow(v) = (1, 2) dot (1 / sqrt(2), 1 / sqrt(2)) = 1 / sqrt(2) + 2 / sqrt(2) = 3 / sqrt(2) $

=== Esercizio 2 — Derivata direzionale lungo un segmento orientato

*Testo.* Data $f(x, y) = x^3 y^2 - 2 x^2 y + x - y$, calcolare $(partial f) / (partial arrow(v))(1, 1)$ nella direzione che congiunge $A = (2, 4)$ a $B = (3, 2)$.

Il *vettore orientato* da $A$ a $B$ è $arrow(u) = B - A = (1, -2)$, di norma $|arrow(u)| = sqrt(1^2 + (-2)^2) = sqrt(5)$. Normalizzandolo si ricava il *versore*:

$ arrow(v) = arrow(u) / (|arrow(u)|) = (1 / sqrt(5), -2 / sqrt(5)) $

Essendo un polinomio, $f in C^1(RR^2)$ è differenziabile ovunque, con *gradiente*:

$ nabla f(x, y) = (3 x^2 y^2 - 4 x y + 1, 2 x^3 y - 2 x^2 - 1) $

In $P_0 = (1, 1)$ si ha $nabla f(1, 1) = (3 - 4 + 1, 2 - 2 - 1) = (0, -1)$, quindi:

$ (partial f) / (partial arrow(v))(1, 1) = nabla f(1, 1) dot arrow(v) = (0, -1) dot (1 / sqrt(5), -2 / sqrt(5)) = 2 / sqrt(5) $

=== Esercizio 3 — Piano tangente e vettore normale al grafico

*Testo.* Scrivere l'equazione del piano tangente al grafico di $f(x, y) = x y^2 + x^2 y$ nel punto $(1, 2, f(1, 2))$ e determinare un vettore normale alla superficie in tale punto.

Poiché $f in C^1(RR^2)$ è differenziabile, l'equazione del *piano tangente* è $z = f(P_0) + nabla f(P_0) dot (P - P_0)$. Si valutano quota e derivate parziali in $P_0 = (1, 2)$:

$ f(1, 2) &= 1 dot 2^2 + 1^2 dot 2 = 6 \
(partial f) / (partial x)(x, y) &= y^2 + 2 x y ==> (partial f) / (partial x)(1, 2) = 4 + 4 = 8 \
(partial f) / (partial y)(x, y) &= 2 x y + x^2 ==> (partial f) / (partial y)(1, 2) = 4 + 1 = 5 $

Sostituendo e portando tutti i termini a primo membro si ottiene l'equazione implicita del piano:

$ z = 6 + 8(x - 1) + 5(y - 2) quad <==> quad 8x + 5y - z - 12 = 0 $

*Vettore normale.* I coefficienti $(a, b, c)$ dell'equazione implicita forniscono direttamente un *vettore normale* al grafico di $f$ in $(1, 2, 6)$ (orientato verso il basso per la terza componente $-1$):

$ arrow(n) = (8, 5, -1) $

#tag-esame("Esame 16 feb 2023")

=== Esercizio 4 — Derivata direzionale massima e funzione composta

*Testo.* Sia $f(x, y) = 1 / 3 x^3 - 3 y + 1 / 2 (y + 3)^2$. (a) Per quale $theta in [0, 2 pi)$ la derivata direzionale di $f$ in $P_0 = (0, -3)$ lungo $arrow(v) = (cos theta, sin theta)$ è massima? (b) Posto $h(t) = (t, t - 3)$ e $g(t) = f(h(t))$, calcolare $g'(0)$ e stabilire se $g$ cresce o decresce vicino a $t = 0$.

- *(a) Direzione di massima crescita:* essendo $f in C^1(RR^2)$, il gradiente è $nabla f(x, y) = (x^2, -3 + y + 3) = (x^2, y)$, quindi $nabla f(0, -3) = (0, -3)$. La derivata direzionale è massima quando $arrow(v)$ è *parallelo e concorde* a $nabla f(0, -3)$, ossia nella direzione $(0, -1)$: corrisponde a $cos theta = 0, sin theta = -1$, cioè *$theta$* $= (3 pi) / 2$ (con valore massimo $|nabla f(0, -3)| = 3$).
- *(b) Regola della catena:* si ha $h(0) = (0, -3) = P_0$ e $h'(t) = (1, 1)$. Applicando la *derivata della funzione composta*:

  $ g'(0) = nabla f(h(0)) dot h'(0) = (0, -3) dot (1, 1) = -3 < 0 $

  Poiché $g'(0) < 0$, la funzione $g(t)$ è *localmente decrescente* in un intorno di $t = 0$.

#tag-esame("Esame 2022–2025")
