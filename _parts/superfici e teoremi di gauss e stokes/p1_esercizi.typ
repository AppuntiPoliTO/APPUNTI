#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi svolti su superfici e flussi

=== Integrale su un paraboloide (prima specie)

Si calcoli $integral_Sigma x dif sigma$, dove $Sigma = {(x, y, z) in RR^3 | x^2 + y^2 <= 2, quad z = x^2 + y^2}$.

La superficie $Sigma$ è il *grafico* di $g(x, y) = x^2 + y^2$ sul disco $D = {(x, y) in RR^2 | x^2 + y^2 <= 2}$ di raggio $sqrt(2)$. A causa dell'uguaglianza $z = x^2 + y^2$, il disco piatto superiore a quota $z = 2$ *non appartiene* a $Sigma$.

*1. Valutazione di $abs(N)$ e della funzione su $Sigma$.* Calcolando il gradiente $nabla g(x, y) = (2x, 2y)$ si ricava il modulo del vettore normale, mentre $f(x, y, z) = x$ non contiene $z$ e resta invariata su $Sigma$:

$ abs(N(x, y)) = sqrt(1 + abs(nabla g(x, y))^2) = sqrt(1 + 4 x^2 + 4 y^2), quad f(x, y, g(x, y)) = x $

*2. Riduzione a integrale doppio e coordinate polari.* Applicando la definizione su $D$ e passando in coordinate polari ($rho in [0, sqrt(2)]$, $theta in [0, 2 pi]$, Jacobiano $rho$):

$ integral_Sigma x dif sigma &= integral_D x sqrt(1 + 4 x^2 + 4 y^2) dif x dif y \
&= integral_0^(2 pi) integral_0^sqrt(2) (rho cos theta) sqrt(1 + 4 rho^2) rho dif rho dif theta \
&= (integral_0^(2 pi) cos theta dif theta) dot (integral_0^sqrt(2) rho^2 sqrt(1 + 4 rho^2) dif rho) = 0 $

Il risultato nullo *non* indica che $Sigma$ abbia area nulla: la funzione integranda $x$ assume valori opposti sui due semilati simmetrici del paraboloide rispetto al piano $y z$, compensandosi esattamente.

#tag-esame("Esami 2019–2025")

=== Calcolo di un flusso (seconda specie)

Si calcoli il flusso di $F(x, y, z) = (0, z, y)$ attraverso $Sigma = {(x, y, z) in RR^3 | z = 1 - x^2 - y^2, quad z >= 0}$ nella direzione del versore normale $arrow(n)$ che punta *verso l'alto*.

*1. Scrittura come grafico e dominio $D$.* La condizione $z >= 0$ impone $1 - x^2 - y^2 >= 0$, ossia $x^2 + y^2 <= 1$. Pertanto $Sigma$ è il grafico della funzione $g(x, y) = 1 - x^2 - y^2$ sul disco unitario $D = {(x, y) in RR^2 | x^2 + y^2 <= 1}$ (il disco di base $D$ non fa parte di $Sigma$).

*2. Vettore normale e controllo dell'orientazione.* Derivando $g(x, y) = 1 - x^2 - y^2$ si ottiene:

$ N(x, y) = (- (partial g)/(partial x), - (partial g)/(partial y), 1) = (2x, 2y, 1) $

La terza componente vale $1 > 0$, quindi $N$ punta già verso l'alto in ogni punto e concorda con il versore $arrow(n)$ richiesto.

*3. Prodotto scalare e impostazione dell'integrale.* Sostituendo $z = g(x, y) = 1 - x^2 - y^2$ nel campo $F(x, y, z) = (0, z, y)$ si ha $F(x, y, g(x, y)) = (0, 1 - x^2 - y^2, y)$, da cui il prodotto scalare con $N(x, y)$:

$ F(x, y, g(x, y)) dot N(x, y) &= (0, 1 - x^2 - y^2, y) dot (2x, 2y, 1) \
&= 2y - 2 x^2 y - 2 y^3 + y = 3y - 2 x^2 y - 2 y^3 $

Applicando la formula operativa si ottiene l'integrale doppio sul disco unitario $D$:

$ integral_Sigma F dot arrow(n) dif sigma = integral_D (3y - 2 x^2 y - 2 y^3) dif x dif y = 0 $

(il valore finale si annulla per disparità dell'integranda rispetto a $y$ sul dominio simmetrico $D$).

#tag-esame("Esami 2019–2025")
