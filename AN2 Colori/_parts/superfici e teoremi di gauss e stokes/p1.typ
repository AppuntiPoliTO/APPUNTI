#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Superfici e teoremi di Gauss e Stokes

Gli *integrali di superficie* completano il quadro del calcolo integrale estendendo la nozione di integrale a domini bidimensionali curvi nello spazio $RR^3$. Essi generalizzano simultaneamente gli integrali doppi (passando da un dominio piano a una superficie curva) e gli integrali curvilinei (passando da una traiettoria 1D a una superficie 2D).

Nel seguito ci si limita alle *superfici cartesiane*, evitando la teoria generale delle superfici parametriche. Come per le curve, esistono due famiglie di integrali di superficie: quelli di *prima specie* (per funzioni scalari) e quelli di *seconda specie* o *integrali di flusso* (per campi vettoriali).

== Superfici cartesiane e integrali di superficie

=== Superfici cartesiane e vettore normale

==== Definizione di superficie cartesiana

Una *superficie cartesiana* $Sigma subset.eq RR^3$ è il grafico di una funzione scalare di due variabili $g: D -> RR$, con $D subset.eq RR^2$:

$ Sigma = {(x, y, z) in RR^3 | (x, y) in D, quad z = g(x, y)} $

Il dominio $D$ giace sul piano $x y$, mentre la quota $z$ è vincolata esattamente al valore $g(x, y)$. È essenziale notare l'uguaglianza $z = g(x, y)$: una disuguaglianza ($z <= g(x, y)$ oppure $z >= g(x, y)$) descriverebbe un *solido* tridimensionale anziché una superficie bidimensionale.

*Superfici non cartesiane.* Non tutte le superfici in $RR^3$ sono grafici globali di una singola funzione. Ad esempio, una sfera intera richiede di essere spezzata in due calotte ($z = plus.minus sqrt(R^2 - x^2 - y^2)$) per risultare localmente cartesiana, mentre un toro (ciambella) non è mai esprimibile come unico grafico.

==== Piano tangente e vettore normale

Sia $Sigma$ il grafico di $g: D -> RR$ #ipotesi[di classe $C^1$]. In un punto $(x_0, y_0, g(x_0, y_0)) in Sigma$, il *piano tangente* ha equazione:

$ z = g(x_0, y_0) + (partial g)/(partial x)(x_0, y_0)(x - x_0) + (partial g)/(partial y)(x_0, y_0)(y - y_0) $

Portando i termini con le derivate parziali a primo membro si ottiene la forma cartesiana del piano:

$ - (partial g)/(partial x)(x_0, y_0)(x - x_0) - (partial g)/(partial y)(x_0, y_0)(y - y_0) + z = g(x_0, y_0) $

I coefficienti di $x$, $y$ e $z$ individuano direttamente le componenti di un vettore perpendicolare al piano tangente, detto *vettore normale* a $Sigma$ nel punto $(x_0, y_0, g(x_0, y_0))$:

$ N(x_0, y_0) = (- (partial g)/(partial x)(x_0, y_0), - (partial g)/(partial y)(x_0, y_0), 1) $

Poiché la terza componente vale $1$, il prodotto scalare con il versore dell'asse $z$ è $N dot arrow(k) = 1 > 0$: il vettore $N(x, y)$ punta sempre *verso l'alto*. Il suo modulo euclideo in un punto generico $(x, y) in D$ vale:

$ abs(N(x, y)) = sqrt((- (partial g)/(partial x))^2 + (- (partial g)/(partial y))^2 + 1) = sqrt(1 + abs(nabla g(x, y))^2) $

==== Area di una superficie cartesiana

Sia $Sigma subset.eq RR^3$ il grafico di una funzione $g: D -> RR$ con $D subset.eq RR^2$ e $g in C^1$. Si definisce *area* della superficie $Sigma$ l'integrale doppio su $D$ del modulo del vettore normale:

$ "Area"(Sigma) = integral_D abs(N(x, y)) dif x dif y = integral_D sqrt(1 + abs(nabla g(x, y))^2) dif x dif y $

*Giustificazione geometrica.* Per motivare la comparsa di $abs(N(x, y))$, si suddivide il dominio $D$ in quadratini elementari di lato $delta_n$ (con $delta_n -> 0$ per $n -> oo$). Un singolo quadratino $[x, x + delta] times [y, y + delta] subset.eq D$ viene trasformato da $g$ in una porzione curva $R subset.eq Sigma$ compresa tra i punti $(x, y, g(x, y))$, $(x + delta, y, g(x + delta, y))$ e $(x, y + delta, g(x, y + delta))$.

I lati curvi di $R$ uscenti da $(x, y, g(x, y))$ sono approssimati al primo ordine dai due vettori corda:

$ arrow(a) &= (delta, 0, g(x + delta, y) - g(x, y)) approx (delta, 0, (partial g)/(partial x)(x, y) delta) \
   arrow(b) &= (0, delta, g(x, y + delta) - g(x, y)) approx (0, delta, (partial g)/(partial y)(x, y) delta) $

Per $delta$ piccolo, l'area di $R$ equivale all'area del parallelogramma generato da $arrow(a)$ e $arrow(b)$, data da $abs(arrow(a) times arrow(b))$.

Calcolando il prodotto vettoriale si ritrova esattamente il vettore normale scalato per $delta^2$:

$ arrow(a) times arrow(b) = det mat(arrow(i), arrow(j), arrow(k); delta, 0, (partial g)/(partial x) delta; 0, delta, (partial g)/(partial y) delta) = delta^2 (- (partial g)/(partial x), - (partial g)/(partial y), 1) = delta^2 N(x, y) $

Ne segue $"Area"(R) approx abs(arrow(a) times arrow(b)) = abs(N(x, y)) delta^2$. Sommando su tutti i quadratini $(x_i, y_j)$ di lato $delta_n$ e passando al limite per $n -> oo$ si riconosce la somma di Riemann dell'integrale doppio di $abs(N(x, y))$ su $D$:

$ lim_(n -> oo) sum_(i, j) abs(N(x_i, y_j)) delta_n^2 = integral_D abs(N(x, y)) dif x dif y = "Area"(Sigma) $

=== Integrali di superficie di prima specie

==== Definizione e significato fisico

Siano $Sigma subset.eq RR^3$ una superficie cartesiana grafico di $g: D -> RR$ ($D subset.eq RR^2$, $g in C^1$) e $f: RR^3 -> RR$ una funzione continua (almeno sui punti di $Sigma$). Si definisce *integrale di superficie di prima specie* di $f$ su $Sigma$ l'integrale doppio:

$ integral_Sigma f(x, y, z) dif sigma = integral_D f(x, y, g(x, y)) abs(N(x, y)) dif x dif y $

A sinistra compare la notazione sintetica con il differenziale di superficie $dif sigma$; a destra compare un ordinario integrale doppio su $D$ della funzione valutata sulla superficie moltiplicata per $abs(N(x, y)) = sqrt(1 + abs(nabla g)^2)$. La struttura è analoga all'integrale curvilineo di prima specie, dove il modulo del vettore tangente $abs(gamma'(t))$ viene sostituito dal modulo del vettore normale $abs(N(x, y))$.

- *Area della superficie ($f equiv 1$).* Ponendo $f(x, y, z) = 1$ su tutto $Sigma$, l'integrale restituisce l'area geometrica della superficie: $integral_Sigma dif sigma = integral_D abs(N(x, y)) dif x dif y = "Area"(Sigma)$.
- *Quantità totale da una densità.* Se $f(x, y, z)$ rappresenta una *densità superficiale* (di massa o di carica elettrica distribuita su una lamina), $integral_Sigma f dif sigma$ fornisce la massa o la carica totale di $Sigma$.

=== Integrali di superficie di seconda specie (integrali di flusso)

==== Significato fisico: flusso di un campo vettoriale

Il *flusso* misura la quantità di grandezza (ad esempio la portata di un fluido di campo di velocità $F$) che attraversa una superficie nell'unità di tempo secondo una direzione normale assegnata $arrow(n)$.

*Campo costante su regione piana $A$.* Se $F$ è costante nello spazio e attraversa una porzione piana $A$ dotata di versore normale $arrow(n)$, il flusso è definito da:

$ Phi = "Area"(A) (F dot arrow(n)) $

Se $F = F_0 arrow(n)$ è parallelo a $arrow(n)$, vale $Phi = "Area"(A) F_0$. Nel caso obliquo conta solo la componente $(F dot arrow(n)) arrow(n)$ parallela a $arrow(n)$ (perpendicolare ad $A$), mentre la componente tangente ad $A$ non produce attraversamento.

*Caso generale.* Quando la superficie $Sigma$ è curva e il campo $F$ varia da punto a punto, il prodotto globale lascia il posto all'integrale su $Sigma$ della componente normale locale $F dot arrow(n)$.

==== Definizione e formula operativa

Siano $Sigma subset.eq RR^3$ una superficie cartesiana grafico di $g: D -> RR$ ($D subset.eq RR^2$, $g in C^1$), $F: RR^3 -> RR^3$ un campo vettoriale continuo e $arrow(n)$ un versore normale assegnato su $Sigma$. Si definisce *integrale di superficie di seconda specie* (o *flusso di $F$ attraverso $Sigma$ nella direzione $arrow(n)$*) l'integrale di prima specie della componente normale $F dot arrow(n)$:

$ integral_Sigma F dot arrow(n) dif sigma = integral_D F(x, y, g(x, y)) dot (N(x, y))/abs(N(x, y)) abs(N(x, y)) dif x dif y $

Il fattore $abs(N(x, y))$ si elide esattamente (come accade negli integrali curvilinei di seconda specie), fornendo la formula operativa con il vettore normale non normalizzato $N(x, y)$:

$ integral_Sigma F dot arrow(n) dif sigma = integral_D F(x, y, g(x, y)) dot N(x, y) dif x dif y $

*Scelta dell'orientazione.* Su ogni superficie cartesiana esistono due possibili versori normali opposti: $arrow(n) = N / abs(N)$ (terza componente positiva, verso l'alto) e $-arrow(n) = -N / abs(N)$ (verso il basso).

#nota-attenzione(titolo: "Trappola d'esame — Verso del vettore normale N")[
  Il vettore standard $N = (-g_x, -g_y, 1)$ ha sempre terza componente $+1 > 0$, ossia punta *verso l'alto* ($N dot arrow(k) > 0$). Se la traccia chiede invece la normale che forma un *angolo ottuso* con l'asse $z$ (o diretta *verso il basso*, $arrow(n) dot arrow(k) < 0$), devi usare $-N = (g_x, g_y, -1)$!
]
